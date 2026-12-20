// CapcomZ80 full-board sim. The shared driver (load, run, PPM capture, input map) is common/mister_sim.h;
// this file is the board_tb port wiring.
#include "Vboard_tb.h"
#include "common/mister_sim.h"

struct Core : ms::Board<Vboard_tb, Core> {
    static constexpr int  ports = 8, map_at = 20, W = 420, H = 270;   // PORT_SLOTS 8: map at 20, core bytes at 84
    static constexpr long clk_hz = 48000000;                  // rtl/pll: outclk_0
    // as on MiSTer: index 0 (ROMs) is downloaded before index 1 sets the variant, so load with variant 0
    void pre_load(Vboard_tb *t, const ms::Bytes &cfg)
    {
        t->variant = 0; t->core_byte = cfg[2]; t->flags2 = cfg[3];
        for (int w = 0; w < 12; w++) t->rom_base[w] = 0xFFFFFFFFu;    // game-ID bytes 84..131: 16 x 24-bit role bases
        for (int r = 0; r < 16; r++) {
            unsigned v = 0xFFFFFF;
            if ((int)cfg.size() >= 87 + 3 * r) v = cfg[84 + 3 * r] << 16 | cfg[85 + 3 * r] << 8 | cfg[86 + 3 * r];
            for (int b = 0; b < 24; b++) {
                int k = 24 * r + b;
                t->rom_base[k / 32] = (t->rom_base[k / 32] & ~(1u << (k % 32))) | ((v >> b & 1u) << (k % 32));
            }
        }
    }
    void post_load(Vboard_tb *t, const ms::Bytes &cfg) { t->variant = cfg[0]; }
    void in_ports(Vboard_tb *t, const int *p)
    {
        t->in0 = p[0]; t->in1 = p[1]; t->in2 = p[2]; t->in3 = p[3]; t->in4 = p[4]; t->in5 = p[5]; t->in6 = p[6]; t->in7 = p[7];
    }
};

int main(int argc, char **argv) { Core c; return ms::run<Vboard_tb>(argc, argv, "1942", c); }
