//============================================================================
//  board_template.sv - CapcomZ80 board template (NOT in files.qip, never compiled).
//  Copyright (C) 2026 Rodimus
//
//  Boards never instantiate a CPU, sound chip, ROM store or board RAM. Drive the pool ports. Copy this file to start a board.
//  Pools: rtl/capcomz80_dispatcher.sv (chip_pool_pkg slots, Shared ROM blocks, Shared RAM pool rpool).
//  Boards go in rtl/boards/<board>/; replace the board's tie-off in the dispatcher.
//  Keep only the pool ports the board uses (the dispatcher's per-board bus list = the slot users).
//  ROM: rom0 / rom1 = PRG store (main CPU program, sound / ADPCM CPU and MCU programs; rom1 is valid only while reset is
//  low), rom2 / rom3 = PROM block; everything else (blktiger / 1943 banked main ROM, graphics, tile maps, OKI) is in DDR3:
//  dr_* (6 row clients of the dispatcher's rom_rows: 64-bit rows, rtl/ram_rom/rom_rows.sv protocol) / ddr_byte_*. Address =
//  rom_base[role] + offset; roles (tools/gen_mra.py ROLES): 0 MAIN (main ROM 0x0000-0xFFFF), 1 MAINB (main ROM 0x10000..,
//  rebased; DDR3 on blktiger / 1943), 2 SND, 3 SND2, 4 MCU, 5 CHR, 6 BG, 7 BG2, 8 SPR, 9 MAP, 10 OKI, 11 PROM, 12 STAR
//  (0xFFFFFF = none). core_byte = read-path decode (gen_mra.py DECODE).
//  Video: every board uses the ONE shared tile / sprite engine (rtl/dispatcher/capvid_engine.sv, protocol in capvid_pkg.sv):
//  the board sets the raster and mode table, answers scan_go by pushing the line's items in painter order then it_eol,
//  and turns cv_o.pix into RGB (its colour PROMs / palette) at the next ce_pix. ce_pix, flip and CRT Flip are the
//  engine's (the dispatcher passes cv_o.ce_pix up). DDR3 row client 0 is the engine's; a board uses clients 1..5.
//  Example: rtl/boards/c1942/c1942_board.sv.
//  Clocks: CLK_SYS 48 MHz; every rate an integer divide except blktiger's 3.579545 MHz sound domain and the 1942p AY
//  1.25 MHz: chips-repo frac_cen (copied to rtl/rodimus/frac_cen/ with the first board using it), n / m = 105 / 704
//  cen[1] (3.579545 MHz), 5 / 192 cen[0] (1.25 MHz).
//  RAM pool block map: the comment above the dispatcher's rpool; B0 port B = hiscore.
//  CRT Flip is mandatory: crt_flip mirrors the picture 180 degrees inside the board (HDMI follows).
//============================================================================

module board_template
(
    input  logic        clk,
    input  logic        reset,
    input  logic        pause,
    input  logic  [7:0] variant,
    input  logic  [7:0] core_byte,
    input  logic [15:0][23:0] rom_base,
    output logic        ce_pix,

    input  logic [63:0] in_ports,

    output chip_pool_pkg::z80r_i_t      z80r_0_i,          // main Z80 (wait_n connected)
    input  chip_pool_pkg::z80r_o_t      z80r_0_o,
    output chip_pool_pkg::z80r_i_t      z80r_1_i,          // sound Z80
    input  chip_pool_pkg::z80r_o_t      z80r_1_o,
    output chip_pool_pkg::z80r_i_t      z80r_2_i,          // ADPCM / sample Z80
    input  chip_pool_pkg::z80r_o_t      z80r_2_o,
    output chip_pool_pkg::mcs51_i_t     mcs51_0_i,         // i8751
    input  chip_pool_pkg::mcs51_o_t     mcs51_0_o,
    output chip_pool_pkg::ym2203sv_i_t  ym2203_0_i,
    input  chip_pool_pkg::ym2203sv_o_t  ym2203_0_o,
    output chip_pool_pkg::ym2203sv_i_t  ym2203_1_i,
    input  chip_pool_pkg::ym2203sv_o_t  ym2203_1_o,
    output chip_pool_pkg::ay8910_i_t    ay8910_0_i,
    input  chip_pool_pkg::ay8910_o_t    ay8910_0_o,
    output chip_pool_pkg::ay8910_i_t    ay8910_1_i,
    input  chip_pool_pkg::ay8910_o_t    ay8910_1_o,
    output chip_pool_pkg::sn76489_i_t   sn76489_0_i,       // SN76489A (exedexes)
    input  chip_pool_pkg::sn76489_o_t   sn76489_0_o,
    output chip_pool_pkg::sn76489_i_t   sn76489_1_i,
    input  chip_pool_pkg::sn76489_o_t   sn76489_1_o,
    output chip_pool_pkg::ym2151_i_t    ym2151_0_i,        // twinfalc / whizz
    input  chip_pool_pkg::ym2151_o_t    ym2151_0_o,
    output chip_pool_pkg::msm5205_i_t   msm5205_0_i,
    input  chip_pool_pkg::msm5205_o_t   msm5205_0_o,
    output chip_pool_pkg::okim6295_i_t  okim6295_0_i,      // fball
    input  chip_pool_pkg::okim6295_o_t  okim6295_0_o,

    output logic [17:0] rom0_a,
    input  logic  [7:0] rom0_d,
    output logic [17:0] rom1_a,
    input  logic  [7:0] rom1_d,
    output logic [11:0] rom2_a,
    input  logic  [7:0] rom2_d,
    output logic [11:0] rom3_a,
    input  logic  [7:0] rom3_d,

    output logic  [5:0]       dr_req,              // DDR3 row clients (dispatcher rom_rows, N 6, INFL 4)
    output logic  [5:0][24:0] dr_addr,
    input  logic  [5:0]       dr_gnt,
    input  logic  [5:0]       dr_rdy,
    input  logic [63:0]       dr_q,
    output logic        ddr_byte_en,
    output logic [24:0] ddr_byte_addr,
    input  logic  [7:0] ddr_byte_q,
    input  logic        ddr_byte_rdy,

    input  logic        crt_flip,
    input  logic  [3:0] h_adj,
    input  logic  [3:0] v_adj,

    output logic  [7:0] video_r,
    output logic  [7:0] video_g,
    output logic  [7:0] video_b,
    output logic        video_hs,
    output logic        video_vs,
    output logic        video_hblank,
    output logic        video_vblank,

    output logic signed [15:0] audio_l,
    output logic signed [15:0] audio_r,

    input  logic [15:0] hs_address,
    input  logic  [7:0] hs_data_in,
    output logic  [7:0] hs_data_out,
    input  logic        hs_write,

    output capvid_pkg::capvid_i_t cv_i,             // shared video engine
    input  capvid_pkg::capvid_o_t cv_o,

    output ram_pool_pkg::pram_i_t [8:0] pr_i,
    input  ram_pool_pkg::pram_o_t [8:0] pr_o
);

endmodule
