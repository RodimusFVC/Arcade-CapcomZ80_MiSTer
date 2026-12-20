#!/usr/bin/env python3
"""Measure the hiscore table init frame of one set per hiscore.dat layout in MAME (write taps on the layout's ranges,
   cold boot, no input, scratch cfg / nvram). Per set: init = last value change outside live counters (addresses
   written in > LIVE frames), plus the write clusters. One MAME at a time.
   hs_measure.py [set...]   (no sets: one per distinct layout among the core's MRAs)"""
import glob, subprocess, sys, tempfile
import xml.etree.ElementTree as ET
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
sys.path.insert(0, "/Work/Projects/RodimusCoresMaster_MiSTer/tools")
argv, sys.argv = sys.argv, sys.argv[:1]
import gen_mra as g
from mra_lib import parse_hiscores

MAME = "/CybertronMD/Mame/mame"
CORE = Path(__file__).resolve().parent.parent
ROMS = CORE / "games/mame"
FRAMES, LIVE, GAP = 1800, 100, 30

LUA = """local scr = manager.machine.screens[":screen"]
local sp = manager.machine.devices[":maincpu"].spaces["program"]
taps = {}
for _, r in ipairs({%s}) do
  taps[#taps + 1] = sp:install_write_tap(r[1], r[1] + r[2] - 1, "hs" .. r[1], function(o, d, m)
    print(string.format("W %%d %%04X %%02X", scr:frame_number(), o, d))
  end)
end
sub = emu.add_machine_frame_notifier(function() if scr:frame_number() >= %d then manager.machine:exit() end end)
"""


def measure(name, lines, tmp):
    ranges = [(int(l.split(",")[2], 16), int(l.split(",")[3], 16)) for l in lines if not l.startswith("@delay")]
    lua = Path(tmp) / f"{name}.lua"
    lua.write_text(LUA % (", ".join(f"{{{a}, {n}}}" for a, n in ranges), FRAMES))
    r = subprocess.run(["nice", "-n", "19", MAME, name, "-rompath", str(ROMS), "-video", "none", "-sound", "none",
                        "-nothrottle", "-noplugins", "-cfg_directory", f"{tmp}/cfg", "-nvram_directory", f"{tmp}/nv",
                        "-snapshot_directory", f"{tmp}/snap", "-autoboot_script", str(lua)],
                       capture_output=True, text=True, timeout=900)
    frames, val, changes = {}, {}, []
    for ln in r.stdout.splitlines():
        if not ln.startswith("W "):
            continue
        _, f, a, v = ln.split()
        f = int(f)
        frames.setdefault(a, set()).add(f)
        if val.get(a) != v:
            val[a] = v
            changes.append((f, a))
    if not frames:
        return f"{name:12s} NO WRITES ({r.stderr.strip().splitlines()[-1] if r.stderr.strip() else 'no output'})"
    live = {a for a, fs in frames.items() if len(fs) > LIVE}
    boot = sorted({f for a, fs in frames.items() if a not in live for f in fs})
    clusters, start = [], None
    for i, f in enumerate(boot):
        if start is None:
            start = f
        if i + 1 == len(boot) or boot[i + 1] - f > GAP:
            clusters.append(f"{start}-{f}" if f != start else f"{f}")
            start = None
    init = max((f for f, a in changes if a not in live), default=-1)
    return (f"{name:12s} init {init:4d}  last-write {boot[-1] if boot else -1:4d}  clusters {' '.join(clusters)}"
            + (f"  live {' '.join(sorted(live))}" if live else "") + ("  LATE" if init > 900 else ""))


if __name__ == "__main__":
    hs = parse_hiscores(g.Core.HISCORE_DAT)
    names = argv[1:]
    if not names:
        seen = {}
        for f in sorted(glob.glob(str(CORE / "releases/*.mra")) + glob.glob(str(CORE / "releases/_alternatives/*/*.mra"))):
            s = ET.parse(f).getroot().findtext("setname")
            lines = hs.get(s)
            if lines and tuple(lines) not in seen:
                seen[tuple(lines)] = s
        names = list(seen.values())
    with tempfile.TemporaryDirectory() as tmp:
        for name in names:
            lines = hs.get(name)
            print(measure(name, lines, tmp) if lines else f"{name:12s} no hiscore.dat entry", flush=True)
