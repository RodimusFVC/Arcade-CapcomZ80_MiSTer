#!/usr/bin/env python3
"""Generate MRAs for the CapcomZ80 core straight from MAME source. Engine: RodimusCoresMaster_MiSTer/tools/mra_lib.py
(its docstring has the release layout, the ioctl index map and the game-ID block).

Usage:
    gen_mra.py <releases_dir> [set ...]      (no sets: every supported set)
    gen_mra.py --check                       every GAME() in DRIVERS accounted for, every ROM_START parsed
    gen_mra.py --rom-budget                  passaudit 5c: block-RAM pages the index-0 map touches vs max-game packing

Index-0 layout (index0() below; every window's load decode is address-only, the same for every variant):
    0x00000  PRG store (block RAM, PRG_SIZE): main CPU program (MAIN = region 0x0000-0xFFFF, MAINB = 0x10000.. rebased
             to 0), sound / ADPCM CPU programs, MCU program, packed per set
    0x29000  PROM block (block RAM, 4 KB, ROM_PARALLEL): every PROM region, packed in ROM_START order
    0x2A000  DDR3 area (ROM_OFFCHIP, read through ddr_rom): blktiger / 1943 banked main ROM (MAINB_DDR, Z80 WAIT),
             graphics, tile maps, starfield, OKI samples, packed
Each role starts 4 KB aligned. Game-ID core bytes (CFG_AT = 84 with PORT_SLOTS 8) = 16 roles x 3 bytes: the role's
index-0 base (big endian, 0xFFFFFF = none). Role order: ROLES (MAINB_DDR reports under MAINB).
"""
import re
import sys
sys.path.insert(0, "/Work/Projects/RodimusCoresMaster_MiSTer/tools")
import mra_lib

# role -> index in the game-ID base table
ROLES = ["MAIN", "MAINB", "SND", "SND2", "MCU", "CHR", "BG", "BG2", "SPR", "MAP", "OKI", "PROM", "STAR"]
PRG_ROLES = ("MAIN", "MAINB", "SND", "SND2", "MCU")      # block-RAM PRG store
DDR_ROLES = ("MAINB_DDR", "CHR", "BG", "BG2", "SPR", "MAP", "STAR", "OKI")
PRG_BASE, PRG_SIZE = 0x00000, 0x29000
PROM_BASE, PROM_SIZE = 0x29000, 0x1000
DDR_BASE = 0x2A000
ALIGN = 0x1000
BANK_AT = 0x10000                                        # maincpu region offset where MAINB starts
DDR_BANKED = ("capcom/blktiger.cpp", "capcom/1943.cpp")  # banked main ROM fetched from DDR3 (owner 2026-12-18)

_PROMS = {r: "PROM" for r in ("palproms", "charprom", "tileprom", "sprprom", "irqprom", "proms")}
_CPU = {"maincpu": "MAIN", "audiocpu": "SND", "soundcpu": "SND", "adpcmcpu": "SND2", "mcu": "MCU"}
# driver -> MAME region -> role (from each driver's GFXDECODE / video code)
ROLE_MAP = {
    "capcom/1942.cpp":     dict(gfx1="CHR", gfx2="BG", gfx3="SPR"),
    "capcom/vulgus.cpp":   dict(chars="CHR", tiles="BG", sprites="SPR"),
    "capcom/exedexes.cpp": {"chars": "CHR", "32x32tiles": "BG", "16x16tiles": "BG2", "sprites": "SPR", "tilerom": "MAP"},
    "capcom/commando.cpp": dict(chars="CHR", tiles="BG", sprites="SPR"),
    "capcom/gunsmoke.cpp": dict(chars="CHR", tiles="BG", sprites="SPR", bgtiles="MAP"),
    "capcom/higemaru.cpp": dict(chars="CHR", sprites="SPR"),
    "capcom/lwings.cpp":   dict(gfx1="CHR", gfx2="BG", gfx3="SPR", gfx4="BG2", gfx5="MAP", oki="OKI"),
    "capcom/blktiger.cpp": dict(chars="CHR", tiles="BG", sprites="SPR"),
    "capcom/1943.cpp":     dict(gfx1="CHR", gfx2="BG", gfx3="BG2", gfx4="SPR", tilerom="MAP"),
    "capcom/sidearms.cpp": dict(fgtiles="CHR", bgtiles="BG", sprites="SPR", bgtiles2="MAP", starfield="STAR"),
}


class Core(mra_lib.Core):
    RBF = "CapcomZ80"
    PER_DRIVER = True
    DRIVERS = ["capcom/1942.cpp", "capcom/vulgus.cpp", "capcom/exedexes.cpp", "capcom/commando.cpp",
               "capcom/gunsmoke.cpp", "capcom/higemaru.cpp", "capcom/lwings.cpp", "capcom/blktiger.cpp",
               "capcom/1943.cpp", "capcom/sidearms.cpp"]
    MACRO_HEADERS = []
    CLK_HZ, FRAME_HZ = 48_000_000, 6_000_000 / (384 * 262)   # rtl/pll outclk_0; 6 MHz pixel, 384 x 262
    ART_NATIVE = (256, 224)
    ART_NATIVE_BY = {"lwings": (256, 240), "sidearms": (384, 224), "dyger": (384, 224)}
    REGIONS = {                                                # provisional windows; index0() repacks every set
        "maincpu": (0x000000, 0x50000), "audiocpu": (0x050000, 0x10000), "soundcpu": (0x060000, 0x10000),
        "adpcmcpu": (0x070000, 0x10000), "mcu": (0x080000, 0x1000),
        "palproms": (0x081000, 0x400), "charprom": (0x081400, 0x100), "tileprom": (0x081500, 0x100),
        "sprprom": (0x081600, 0x100), "irqprom": (0x081700, 0x100), "proms": (0x082000, 0x1000),
        "gfx1": (0x090000, 0x8000), "chars": (0x098000, 0x8000), "fgtiles": (0x0A0000, 0x8000),
        "gfx5": (0x0A8000, 0x8000), "16x16tiles": (0x0B0000, 0x8000), "32x32tiles": (0x0B8000, 0x4000),
        "bgtiles2": (0x0C0000, 0x8000), "starfield": (0x0C8000, 0x8000), "tilerom": (0x0D0000, 0x10000),
        "gfx2": (0x100000, 0x40000), "gfx3": (0x140000, 0x40000), "gfx4": (0x180000, 0x40000),
        "sprites": (0x1C0000, 0x40000), "tiles": (0x200000, 0x40000), "bgtiles": (0x280000, 0x80000),
        "oki": (0x300000, 0x100000),
    }
    IGNORED_REGIONS = {"plds"}
    ROM_PARALLEL = {"PROM": "colour / lookup / timing PROMs: read by the pixel pipeline every pixel, in the same clock "
                            "as the CPU / MCU fetches from the PRG store"}
    ROM_OFFCHIP = {"MAINB_DDR": "blktiger (256 KB) / 1943 (128 KB) banked main ROM, 0x8000-0xBFFF window: Z80 WAIT "
                                "fetch through ddr_rom rows (owner 2026-12-18); fixed 0x0000-0x7FFF stays in block RAM",
                   "CHR": "character graphics: line prefetch through ddr_rom rows (shared Capcom tile / sprite engine)",
                   "BG": "background tiles: line prefetch through ddr_rom rows",
                   "BG2": "second tile layer: line prefetch through ddr_rom rows",
                   "SPR": "sprites: line prefetch through ddr_rom rows",
                   "MAP": "tile map ROMs (tilerom / gfx5 / bgtiles / bgtiles2): read per tile through ddr_rom rows",
                   "STAR": "sidearms starfield ROM: read per line through ddr_rom rows",
                   "OKI": "fball OKI samples (1 MB): ddr_rom byte port"}

    # variant bytes (0 = test card). Board folders: c1942 1-2, vulgus 3-4, exedexes 5, commando 6, gunsmoke 7,
    # higemaru 8, lwings 9-14, blktiger 15-16, c1943 17-18, sidearms 19-22
    SUPPORTED = {
        ("capcom/1942.cpp", "_1942", "driver_init"): 1,
        ("capcom/1942.cpp", "_1942p", "driver_init"): 2,
        ("capcom/vulgus.cpp", "vulgus", "empty_init"): 3,
        ("capcom/exedexes.cpp", "exedexes", "empty_init"): 5,
        ("capcom/commando.cpp", "commando", "init_commando"): 6,
        ("capcom/commando.cpp", "commando", "init_spaceinv"): 6,
        ("capcom/gunsmoke.cpp", "gunsmoke", "empty_init"): 7,
        ("capcom/higemaru.cpp", "higemaru", "empty_init"): 8,
        ("capcom/lwings.cpp", "sectionz", "empty_init"): 9,
        ("capcom/lwings.cpp", "lwings", "empty_init"): 10,
        ("capcom/lwings.cpp", "trojan", "empty_init"): 11,
        ("capcom/lwings.cpp", "avengers", "empty_init"): 12,
        ("capcom/lwings.cpp", "buraikenb", "empty_init"): 13,
        ("capcom/lwings.cpp", "fball", "empty_init"): 14,
        ("capcom/blktiger.cpp", "mcu", "empty_init"): 15,
        ("capcom/blktiger.cpp", "nomcu", "empty_init"): 16,
        ("capcom/blktiger.cpp", "nomcu", "init_blktigerb3"): 16,
        ("capcom/1943.cpp", "_1943", "init_1943"): 17,
        ("capcom/1943.cpp", "_1943b", "init_1943"): 18,
        ("capcom/sidearms.cpp", "sidearms", "init_gameid<0>"): 19,
        ("capcom/sidearms.cpp", "turtship", "init_gameid<1>"): 20,
        ("capcom/sidearms.cpp", "turtship", "init_gameid<2>"): 21,
        ("capcom/sidearms.cpp", "whizz", "init_gameid<3>"): 22,
    }
    STATE_VARIANT = {"_1942iti_state": 4}                       # 1942 bootleg on Vulgus hardware: banked main ROM
    # core byte: read-path decodes (never at load). 1 / 2 commando opcode decrypt (2 = address 0 too), 3 blktigerb3
    # sound CPU address-line swap
    DECODE = {"init_commando": (1,), "init_spaceinv": (2,), "init_blktigerb3": (3,)}
    PORTS_BY_MACHINE = {
        **{m: [("SYSTEM",), ("P1",), ("P2",), ("DSWA",), ("DSWB",)] for m in ("_1942", "_1942p", "_1943", "_1943b")},
        **{m: [("SYSTEM",), ("P1",), ("P2",), ("DSW1",), ("DSW2",)] for m in ("vulgus", "commando", "gunsmoke")},
        "exedexes": [("SYSTEM",), ("P1",), ("P2",), ("DSW0",), ("DSW1",)],
        "higemaru": [("P1",), ("P2",), ("SYSTEM",), ("DSW1",), ("DSW2",)],
        **{m: [("SERVICE",), ("P1",), ("P2",), ("DSWA",), ("DSWB",)]
           for m in ("sectionz", "lwings", "trojan", "avengers", "buraikenb")},
        "fball": [("SERVICE",), ("P1",), ("P2",), ("DSWA",), ("P3",), ("P4",)],
        "mcu": [("IN0",), ("IN1",), ("IN2",), ("DSW0",), ("DSW1",), ("DSW2",)],
        "nomcu": [("IN0",), ("IN1",), ("IN2",), ("DSW0",), ("DSW1",), ("DSW2",)],
        "sidearms": [("SYSTEM",), ("P1",), ("P2",), ("DSW0",), ("DSW1",), ("DSW2",)],
        "turtship": [("SYSTEM",), ("P1",), ("P2",), ("DSW0",), ("DSW1",)],
        "whizz": [("DSW0",), ("DSW1",), ("DSW2",), ("IN0",), ("IN1",), ("IN2",), ("IN3",), ("IN4",)],
    }
    CATEGORY_BY_PARENT = {
        **{p: "Shooter" for p in ("1942", "vulgus", "exedexes", "commando", "gunsmoke", "sectionz", "lwings", "1943",
                                  "1943kai", "1943mii", "sidearms", "turtship", "dyger", "twinfalc")},
        **{p: "Platform" for p in ("blktiger", "fball")},
        **{p: "Fighter" for p in ("trojan", "avengers")},
        "higemaru": "Maze",
    }
    # hiscore table init: last boot-time value change on the hiscore.dat ranges, MAME frames (tools/hs_measure.py, cold
    # boot, no input; 2026-12-19). Sets with an identical layout use the same entry.
    HISCORE_INIT_FRAME = {
        "1942": 8, "1943kai": 8, "1943mii": 8, "avengers": 271, "commando": 5, "dyger": 2, "exedexes": 16, "fball": 2,
        "gunsmoke": 9, "sidearms": 29, "lwings": 2, "higemaru": 92, "sectionz": 4, "trojan": 4, "turtship": 200,
        "twinfalc": 29, "vulgus": 2, "savgbees": 16, "gunsmokej": 9, "sidearmsu": 29, "vulgusa": 2, "blktiger": 17, "blkdrgonb": 17,
    }
    # clones with no hiscore.dat line of their own: the layout of the set they drop into (buraikenb = buraiken's bootleg)
    HISCORE_FROM = {"1942iti": "1942", "1942h": "1942", "1943bj": "1943", "1943ua": "1943", "buraikenb": "buraiken",
                    "mercenario": "commando", "gunsmokeub": "gunsmoke", "gunsmokeuc": "gunsmoke", "trojanjo": "trojan",
                    "trojanlt": "trojan", "trojanra": "trojan", "whizz": "twinfalc"}
    # START_WAIT frames -> clocks at the board's own frame rate (CLK_HZ / FRAME_HZ above = the 384 x 262 boards)
    FRAME_HZ_BY_DRIVER = {"lwings.cpp": 6_000_000 / (384 * 282), "sidearms.cpp": 8_000_000 / (512 * 256)}

    def hiscore_xml(self, g):
        hz = next((v for k, v in self.FRAME_HZ_BY_DRIVER.items() if str(g["drv"]).endswith(k)), None)
        if hz is None:
            return super().hiscore_xml(g)
        keep, self.FRAME_HZ = self.FRAME_HZ, hz
        try:
            return super().hiscore_xml(g)
        finally:
            self.FRAME_HZ = keep
    # Gun.Smoke (all sets), the owner's layout: slots named after the top level's pad remap (A shoot right, X shoot up,
    # Y shoot left, B unused); MAME's input map and the positional defaults stay as they are
    BUTTONS_BY_MACHINE = {"gunsmoke": {1: "Shoot Right", 3: "Shoot Up", 4: "Shoot Left"}}
    FOUR_PLAYERS = True             # the top level feeds players 3 / 4 (joystick_2 / joystick_3, 7-bit control ids)
    PORT_SLOTS = 8                  # whizz reads 8 input / DIP bytes; top level NP = 8, core bytes at 84

    def port_fixup(self, g, ports):
        """higemaru: the Freeze toggle (IPT_OTHER, a service feature) idles released. whizz: IN0 bit 4 is a DIP
        (Allow Continue), a 4th DIP port: it moves to DSW2 bit 5 (an unknown bit), so the board reads IN0[4] from
        DSW2[5] (3 DIP bytes, as Main_MiSTer keeps)."""
        if g["machine"] == "higemaru":
            ports = dict(ports, SYSTEM=[dict(f, kind="unused") if f.get("type") == "OTHER" else f for f in ports["SYSTEM"]])
        if g["machine"] == "whizz":
            dip = next(f for f in ports["IN0"] if f["kind"] == "dip" and f["mask"] == 0x10)
            in0 = [f for f in ports["IN0"] if f is not dip] + [dict(mask=0x10, kind="unused", default=0x10,
                                                                    type="UNKNOWN", player=1, name=None, fourway=False)]
            dsw2 = [dict(f, mask=0xC0, default=0xC0) if f["mask"] == 0xE0 else f for f in ports["DSW2"]]
            dsw2.append(dict(dip, mask=0x20, default=dip["default"] << 1, settings=[(v << 1, n) for v, n in dip["settings"]]))
            ports = dict(ports, IN0=in0, DSW2=dsw2)
        return ports

    def index0(self, segs, g, variant):
        """placed segments (provisional REGIONS windows) -> the layout in the docstring + the role base table."""
        roles = {**_CPU, **_PROMS, **ROLE_MAP[g["drv"]]}
        win = {r: b for r, (b, _) in self.REGIONS.items()}
        by_role, order = {}, []
        for s in segs:
            region, off = s["region"], s["addr"] - win[s["region"]]
            if region not in roles:
                raise SystemExit(f'{g["name"]}: region {region} has no role (gen_mra.py ROLE_MAP)')
            pieces = [(s, off)]
            if roles[region] == "MAIN" and off < BANK_AT < off + s["len"]:          # split at the banked part
                k = BANK_AT - off
                pieces = [(dict(s, len=k), off), (dict(s, len=s["len"] - k, src=s["src"] + k, addr=s["addr"] + k), BANK_AT)]
            for p, o in pieces:
                role = roles[region]
                if role == "MAIN" and o >= BANK_AT:
                    role, o = ("MAINB_DDR" if g["drv"] in DDR_BANKED else "MAINB"), o - BANK_AT
                by_role.setdefault(role, {}).setdefault(region, []).append((p, o))
            if region not in order:
                order.append(region)
        base, out = {}, []

        def put(role, at):
            pos = at
            for region in [r for r in order if r in by_role[role]]:
                rs = by_role[role][region]
                for p, o in rs:
                    out.append(dict(p, region=role, addr=pos + o))
                pos += max(o + p["len"] for p, o in rs)
            return pos

        pos = PRG_BASE
        for role in PRG_ROLES:
            if role in by_role:
                base[role] = pos
                pos = -(-put(role, pos) // ALIGN) * ALIGN
        if pos > PRG_BASE + PRG_SIZE:
            raise SystemExit(f'{g["name"]}: PRG store {pos:#x} > {PRG_SIZE:#x}')
        if "PROM" in by_role:
            base["PROM"] = PROM_BASE
            if put("PROM", PROM_BASE) > PROM_BASE + PROM_SIZE:
                raise SystemExit(f'{g["name"]}: PROMs overrun the PROM block')
        pos = DDR_BASE
        for role in DDR_ROLES:
            if role in by_role:
                base["MAINB" if role == "MAINB_DDR" else role] = pos
                pos = -(-put(role, pos) // ALIGN) * ALIGN
        tail = []
        for role in ROLES + [None] * (16 - len(ROLES)):
            a = base.get(role, 0xFFFFFF)
            tail += [a >> 16 & 0xFF, a >> 8 & 0xFF, a & 0xFF]
        return sorted(out, key=lambda s: s["addr"]), tail


if __name__ == "__main__":
    Core().main(sys.argv)
