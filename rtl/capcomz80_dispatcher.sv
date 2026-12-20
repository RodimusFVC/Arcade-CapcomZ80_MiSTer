//============================================================================
//  capcomz80_dispatcher - CapcomZ80 shared pools and board select
//  Copyright (C) 2026 Rodimus
//============================================================================

module capcomz80_dispatcher
(
    input  logic        clk,
    input  logic        reset,
    input  logic        pause,
    input  logic  [7:0] variant,
    input  logic  [7:0] core_byte,
    input  logic  [7:0] game_flags2,
    input  logic [15:0][23:0] rom_base,
    output logic        ce_pix,

    input  logic [63:0] in_ports,

    input  logic [24:0] ioctl_addr,
    input  logic  [7:0] ioctl_dout,
    input  logic        ioctl_wr0,

    output logic        ddr_row_req,
    output logic [24:0] ddr_row_addr,
    input  logic [63:0] ddr_row_q,
    input  logic        ddr_row_rdy,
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
    input  logic        hs_access          // hiscore read / write in progress (boards with video RAM ranges)
);

localparam int NB = 11;
localparam int RAM_BLOCKS = 9;
localparam int PRG_AW = 18;
localparam int PROM_AW = 12;

wire is_tc = variant == 8'd0;
wire is_c1942 = variant >= 8'd1 && variant <= 8'd2;      // 1942 (_1942) / 1942p
wire is_vulgus = variant >= 8'd3 && variant <= 8'd4;      // Vulgus / 1942iti
wire is_exedexes = variant == 8'd5;                         // Exed Exes / Savage Bees
wire is_commando = variant == 8'd6;                         // Commando + Space Invasion sets
wire is_gunsmoke = variant == 8'd7;                         // Gun.Smoke
wire is_higemaru = variant == 8'd8;                         // Pirate Ship Higemaru
wire is_lwings = variant >= 8'd9 && variant <= 8'd14;     // Section Z / Legendary Wings / Trojan / Avengers / buraikenb / Fire Ball
wire is_blktiger = variant >= 8'd15 && variant <= 8'd16;    // Black Tiger (mcu / nomcu)
wire is_c1943 = variant >= 8'd17 && variant <= 8'd18;    // 1943 / 1943 Kai / 1943 Mk II (_1943 / _1943b)
wire is_sidearms = variant >= 8'd19 && variant <= 8'd22;    // Side Arms / Turtle Ship / Dyger / Twin Falcons + Whizz

logic [3:0] bsel;
always_comb begin
    bsel = 4'd0;
    if (is_c1942) bsel = 4'd1;
    if (is_vulgus) bsel = 4'd2;
    if (is_exedexes) bsel = 4'd3;
    if (is_commando) bsel = 4'd4;
    if (is_gunsmoke) bsel = 4'd5;
    if (is_higemaru) bsel = 4'd6;
    if (is_lwings) bsel = 4'd7;
    if (is_blktiger) bsel = 4'd8;
    if (is_c1943) bsel = 4'd9;
    if (is_sidearms) bsel = 4'd10;
end

// idle bus values: resets asserted, strobes inactive
chip_pool_pkg::z80r_i_t Z80R_IDLE;
chip_pool_pkg::mcs51_i_t MCS51_IDLE;
chip_pool_pkg::ym2203sv_i_t YM2203SV_IDLE;
chip_pool_pkg::ay8910_i_t AY8910_IDLE;
chip_pool_pkg::sn76489_i_t SN76489_IDLE;
chip_pool_pkg::ym2151_i_t YM2151_IDLE;
chip_pool_pkg::msm5205_i_t MSM5205_IDLE;
chip_pool_pkg::okim6295_i_t OKIM6295_IDLE;
always_comb begin
    Z80R_IDLE = '0;
    MCS51_IDLE = '0;
    MCS51_IDLE.rst = 1'b1;
    MCS51_IDLE.por = 1'b1;
    MCS51_IDLE.x_ack = 1'b1;
    YM2203SV_IDLE = '0;
    YM2203SV_IDLE.rst = 1'b1;
    YM2203SV_IDLE.ic_n = 1'b1;
    YM2203SV_IDLE.cs_n = 1'b1;
    YM2203SV_IDLE.we_n = 1'b1;
    YM2203SV_IDLE.rd_n = 1'b1;
    AY8910_IDLE = '0;
    AY8910_IDLE.rst = 1'b1;
    SN76489_IDLE = '0;
    SN76489_IDLE.rst = 1'b1;
    SN76489_IDLE.wr_n = 1'b1;
    SN76489_IDLE.cs_n = 1'b1;
    YM2151_IDLE = '0;
    YM2151_IDLE.rst = 1'b1;
    YM2151_IDLE.cs_n = 1'b1;
    YM2151_IDLE.we_n = 1'b1;
    YM2151_IDLE.rd_n = 1'b1;
    YM2151_IDLE.ic_n = 1'b1;
    MSM5205_IDLE = '0;
    MSM5205_IDLE.rst = 1'b1;
    OKIM6295_IDLE = '0;
    OKIM6295_IDLE.reset = 1'b1;
    OKIM6295_IDLE.pin7 = 1'b1;
end

// per-board buses (board side of every pool slot it uses)
chip_pool_pkg::z80r_i_t c1942_z80r_0_i;
chip_pool_pkg::z80r_i_t c1942_z80r_1_i;
chip_pool_pkg::ay8910_i_t c1942_ay8910_0_i;
chip_pool_pkg::ay8910_i_t c1942_ay8910_1_i;
ram_pool_pkg::pram_i_t [RAM_BLOCKS-1:0] c1942_pr_i;
chip_pool_pkg::z80r_i_t vulgus_z80r_0_i;
chip_pool_pkg::z80r_i_t vulgus_z80r_1_i;
chip_pool_pkg::ay8910_i_t vulgus_ay8910_0_i;
chip_pool_pkg::ay8910_i_t vulgus_ay8910_1_i;
ram_pool_pkg::pram_i_t [RAM_BLOCKS-1:0] vulgus_pr_i;
chip_pool_pkg::z80r_i_t exedexes_z80r_0_i;
chip_pool_pkg::z80r_i_t exedexes_z80r_1_i;
chip_pool_pkg::ay8910_i_t exedexes_ay8910_0_i;
chip_pool_pkg::sn76489_i_t exedexes_sn76489_0_i;
chip_pool_pkg::sn76489_i_t exedexes_sn76489_1_i;
ram_pool_pkg::pram_i_t [RAM_BLOCKS-1:0] exedexes_pr_i;
chip_pool_pkg::z80r_i_t commando_z80r_0_i;
chip_pool_pkg::z80r_i_t commando_z80r_1_i;
chip_pool_pkg::ym2203sv_i_t commando_ym2203_0_i;
chip_pool_pkg::ym2203sv_i_t commando_ym2203_1_i;
ram_pool_pkg::pram_i_t [RAM_BLOCKS-1:0] commando_pr_i;
chip_pool_pkg::z80r_i_t gunsmoke_z80r_0_i;
chip_pool_pkg::z80r_i_t gunsmoke_z80r_1_i;
chip_pool_pkg::ym2203sv_i_t gunsmoke_ym2203_0_i;
chip_pool_pkg::ym2203sv_i_t gunsmoke_ym2203_1_i;
ram_pool_pkg::pram_i_t [RAM_BLOCKS-1:0] gunsmoke_pr_i;
chip_pool_pkg::z80r_i_t higemaru_z80r_0_i;
chip_pool_pkg::ay8910_i_t higemaru_ay8910_0_i;
chip_pool_pkg::ay8910_i_t higemaru_ay8910_1_i;
ram_pool_pkg::pram_i_t [RAM_BLOCKS-1:0] higemaru_pr_i;
chip_pool_pkg::z80r_i_t lwings_z80r_0_i;
chip_pool_pkg::z80r_i_t lwings_z80r_1_i;
chip_pool_pkg::z80r_i_t lwings_z80r_2_i;
chip_pool_pkg::mcs51_i_t lwings_mcs51_0_i;
chip_pool_pkg::ym2203sv_i_t lwings_ym2203_0_i;
chip_pool_pkg::ym2203sv_i_t lwings_ym2203_1_i;
chip_pool_pkg::msm5205_i_t lwings_msm5205_0_i;
chip_pool_pkg::okim6295_i_t lwings_okim6295_0_i;
ram_pool_pkg::pram_i_t [RAM_BLOCKS-1:0] lwings_pr_i;
chip_pool_pkg::z80r_i_t blktiger_z80r_0_i;
chip_pool_pkg::z80r_i_t blktiger_z80r_1_i;
chip_pool_pkg::mcs51_i_t blktiger_mcs51_0_i;
chip_pool_pkg::ym2203sv_i_t blktiger_ym2203_0_i;
chip_pool_pkg::ym2203sv_i_t blktiger_ym2203_1_i;
ram_pool_pkg::pram_i_t [RAM_BLOCKS-1:0] blktiger_pr_i;
chip_pool_pkg::z80r_i_t c1943_z80r_0_i;
chip_pool_pkg::z80r_i_t c1943_z80r_1_i;
chip_pool_pkg::mcs51_i_t c1943_mcs51_0_i;
chip_pool_pkg::ym2203sv_i_t c1943_ym2203_0_i;
chip_pool_pkg::ym2203sv_i_t c1943_ym2203_1_i;
ram_pool_pkg::pram_i_t [RAM_BLOCKS-1:0] c1943_pr_i;
chip_pool_pkg::z80r_i_t sidearms_z80r_0_i;
chip_pool_pkg::z80r_i_t sidearms_z80r_1_i;
chip_pool_pkg::ym2203sv_i_t sidearms_ym2203_0_i;
chip_pool_pkg::ym2203sv_i_t sidearms_ym2203_1_i;
chip_pool_pkg::ym2151_i_t sidearms_ym2151_0_i;
ram_pool_pkg::pram_i_t [RAM_BLOCKS-1:0] sidearms_pr_i;
ram_pool_pkg::pram_i_t [RAM_BLOCKS-1:0] tc_pr_i;
ram_pool_pkg::pram_i_t [0:0] tc_pr_i0;

/////////////////////////////  Shared CPU / sound chip pool  /////////////////////////////

chip_pool_pkg::z80r_i_t z80r_0_i;
chip_pool_pkg::z80r_o_t z80r_0_o;
chip_pool_pkg::z80r_i_t z80r_1_i;
chip_pool_pkg::z80r_o_t z80r_1_o;
chip_pool_pkg::z80r_i_t z80r_2_i;
chip_pool_pkg::z80r_o_t z80r_2_o;
chip_pool_pkg::mcs51_i_t mcs51_0_i;
chip_pool_pkg::mcs51_o_t mcs51_0_o;
chip_pool_pkg::ym2203sv_i_t ym2203_0_i;
chip_pool_pkg::ym2203sv_o_t ym2203_0_o;
chip_pool_pkg::ym2203sv_i_t ym2203_1_i;
chip_pool_pkg::ym2203sv_o_t ym2203_1_o;
chip_pool_pkg::ay8910_i_t ay8910_0_i;
chip_pool_pkg::ay8910_o_t ay8910_0_o;
chip_pool_pkg::ay8910_i_t ay8910_1_i;
chip_pool_pkg::ay8910_o_t ay8910_1_o;
chip_pool_pkg::sn76489_i_t sn76489_0_i;
chip_pool_pkg::sn76489_o_t sn76489_0_o;
chip_pool_pkg::sn76489_i_t sn76489_1_i;
chip_pool_pkg::sn76489_o_t sn76489_1_o;
chip_pool_pkg::ym2151_i_t ym2151_0_i;
chip_pool_pkg::ym2151_o_t ym2151_0_o;
chip_pool_pkg::msm5205_i_t msm5205_0_i;
chip_pool_pkg::msm5205_o_t msm5205_0_o;
chip_pool_pkg::okim6295_i_t okim6295_0_i;
chip_pool_pkg::okim6295_o_t okim6295_0_o;

assign z80r_0_i = is_c1942 ? c1942_z80r_0_i : is_vulgus ? vulgus_z80r_0_i : is_exedexes ? exedexes_z80r_0_i : is_commando ? commando_z80r_0_i : is_gunsmoke ? gunsmoke_z80r_0_i : is_higemaru ? higemaru_z80r_0_i : is_lwings ? lwings_z80r_0_i : is_blktiger ? blktiger_z80r_0_i : is_c1943 ? c1943_z80r_0_i : is_sidearms ? sidearms_z80r_0_i : Z80R_IDLE;
assign z80r_1_i = is_c1942 ? c1942_z80r_1_i : is_vulgus ? vulgus_z80r_1_i : is_exedexes ? exedexes_z80r_1_i : is_commando ? commando_z80r_1_i : is_gunsmoke ? gunsmoke_z80r_1_i : is_lwings ? lwings_z80r_1_i : is_blktiger ? blktiger_z80r_1_i : is_c1943 ? c1943_z80r_1_i : is_sidearms ? sidearms_z80r_1_i : Z80R_IDLE;
assign z80r_2_i = is_lwings ? lwings_z80r_2_i : Z80R_IDLE;
assign mcs51_0_i = is_lwings ? lwings_mcs51_0_i : is_blktiger ? blktiger_mcs51_0_i : is_c1943 ? c1943_mcs51_0_i : MCS51_IDLE;
assign ym2203_0_i = is_commando ? commando_ym2203_0_i : is_gunsmoke ? gunsmoke_ym2203_0_i : is_lwings ? lwings_ym2203_0_i : is_blktiger ? blktiger_ym2203_0_i : is_c1943 ? c1943_ym2203_0_i : is_sidearms ? sidearms_ym2203_0_i : YM2203SV_IDLE;
assign ym2203_1_i = is_commando ? commando_ym2203_1_i : is_gunsmoke ? gunsmoke_ym2203_1_i : is_lwings ? lwings_ym2203_1_i : is_blktiger ? blktiger_ym2203_1_i : is_c1943 ? c1943_ym2203_1_i : is_sidearms ? sidearms_ym2203_1_i : YM2203SV_IDLE;
assign ay8910_0_i = is_c1942 ? c1942_ay8910_0_i : is_vulgus ? vulgus_ay8910_0_i : is_exedexes ? exedexes_ay8910_0_i : is_higemaru ? higemaru_ay8910_0_i : AY8910_IDLE;
assign ay8910_1_i = is_c1942 ? c1942_ay8910_1_i : is_vulgus ? vulgus_ay8910_1_i : is_higemaru ? higemaru_ay8910_1_i : AY8910_IDLE;
assign sn76489_0_i = is_exedexes ? exedexes_sn76489_0_i : SN76489_IDLE;
assign sn76489_1_i = is_exedexes ? exedexes_sn76489_1_i : SN76489_IDLE;
assign ym2151_0_i = is_sidearms ? sidearms_ym2151_0_i : YM2151_IDLE;
assign msm5205_0_i = is_lwings ? lwings_msm5205_0_i : MSM5205_IDLE;
assign okim6295_0_i = is_lwings ? lwings_okim6295_0_i : OKIM6295_IDLE;

// z80r_0: main Z80; users c1942, vulgus, exedexes, commando, gunsmoke, higemaru, lwings, blktiger, c1943, sidearms
logic [15:0] z80r_0_a;
logic  [7:0] z80r_0_dout;
logic        z80r_0_m1_n, z80r_0_mreq_n, z80r_0_iorq_n, z80r_0_rd_n, z80r_0_wr_n, z80r_0_rfsh_n;
t80sv #(.MODE(0), .T2WRITE(1), .IOWAIT(1), .BUS(0)) z80r_0 (
    .clk(clk), .reset_n(z80r_0_i.reset_n), .cen(z80r_0_i.ce), .cen_p(1'b0), .cen_n(1'b0), .wait_n(z80r_0_i.wait_n),
    .int_n(z80r_0_i.int_n), .nmi_n(z80r_0_i.nmi_n), .busrq_n(1'b1), .di(z80r_0_i.di), .out0(1'b0), .r800_mode(1'b0),
    .dirset(1'b0), .dir(212'd0), .i8080(1'b0), .i8085(1'b0), .rim_d(8'h00), .a(z80r_0_a), .dout(z80r_0_dout),
    .m1_n(z80r_0_m1_n), .mreq_n(z80r_0_mreq_n), .iorq_n(z80r_0_iorq_n), .rd_n(z80r_0_rd_n), .wr_n(z80r_0_wr_n),
    .rfsh_n(z80r_0_rfsh_n), .halt_n(), .busak_n(), .inte(), .stop(), .reg_o(), .sod(), .doe(), .bus_oe(), .dbin(),
    .sync(), .vait(), .hlda(), .rst55(1'b0), .rst65(1'b0), .rst75(1'b0), .trap(1'b0)
);
assign z80r_0_o.a      = z80r_0_a;
assign z80r_0_o.dout   = z80r_0_dout;
assign z80r_0_o.m1_n   = z80r_0_m1_n;
assign z80r_0_o.mreq_n = z80r_0_mreq_n;
assign z80r_0_o.iorq_n = z80r_0_iorq_n;
assign z80r_0_o.rd_n   = z80r_0_rd_n;
assign z80r_0_o.wr_n   = z80r_0_wr_n;
assign z80r_0_o.rfsh_n = z80r_0_rfsh_n;

// z80r_1: sound Z80; users c1942, vulgus, exedexes, commando, gunsmoke, lwings, blktiger, c1943, sidearms
t80sv_z80r #(.MODE(0), .T2WRITE(1), .IOWAIT(1)) z80r_1 (.clk(clk), .i(z80r_1_i), .o(z80r_1_o));

// z80r_2: ADPCM Z80 (trojan, avengers, buraikenb); users lwings
t80sv_z80r #(.MODE(0), .T2WRITE(1), .IOWAIT(1)) z80r_2 (.clk(clk), .i(z80r_2_i), .o(z80r_2_o));

// mcs51_0: i8751 MCU (avengers, blktiger / blkdrgon, 1943); users lwings, blktiger, c1943
mcs51sv_fleet mcs51_0 (.clk(clk), .i(mcs51_0_i), .o(mcs51_0_o));

// ym2203_0: YM2203 #1; users commando, gunsmoke, lwings, blktiger, c1943, sidearms
ym2203sv_fleet #(.QLOG2(4)) ym2203_0 (.clk(clk), .i(ym2203_0_i), .o(ym2203_0_o));

// ym2203_1: YM2203 #2; users commando, gunsmoke, lwings, blktiger, c1943, sidearms
ym2203sv_fleet #(.QLOG2(4)) ym2203_1 (.clk(clk), .i(ym2203_1_i), .o(ym2203_1_o));

// ay8910_0: AY-3-8910 #1; users c1942, vulgus, exedexes, higemaru
ay8910sv_fleet #(.TYPE(0)) ay8910_0 (.clk(clk), .i(ay8910_0_i), .o(ay8910_0_o));

// ay8910_1: AY-3-8910 #2; users c1942, vulgus, higemaru
ay8910sv_fleet #(.TYPE(0)) ay8910_1 (.clk(clk), .i(ay8910_1_i), .o(ay8910_1_o));

// sn76489_0: SN76489A #1; users exedexes
logic signed [10:0] sn76489_0_sound;
logic               sn76489_0_ready;
sn76489sv #(.VARIANT(1)) sn76489_0 (
    .rst(sn76489_0_i.rst), .clk(clk), .ce(sn76489_0_i.ce), .wr_n(sn76489_0_i.wr_n), .cs_n(sn76489_0_i.cs_n), .din(sn76489_0_i.din),
    .sound(sn76489_0_sound), .ready(sn76489_0_ready)
);
assign sn76489_0_o.sound = sn76489_0_sound;
assign sn76489_0_o.ready = sn76489_0_ready;

// sn76489_1: SN76489A #2; users exedexes
logic signed [10:0] sn76489_1_sound;
logic               sn76489_1_ready;
sn76489sv #(.VARIANT(1)) sn76489_1 (
    .rst(sn76489_1_i.rst), .clk(clk), .ce(sn76489_1_i.ce), .wr_n(sn76489_1_i.wr_n), .cs_n(sn76489_1_i.cs_n), .din(sn76489_1_i.din),
    .sound(sn76489_1_sound), .ready(sn76489_1_ready)
);
assign sn76489_1_o.sound = sn76489_1_sound;
assign sn76489_1_o.ready = sn76489_1_ready;

// ym2151_0: YM2151 (twinfalc / whizz); users sidearms
ym2151sv_fleet #(.QLOG2(4)) ym2151_0 (.clk(clk), .i(ym2151_0_i), .o(ym2151_0_o));

// msm5205_0: MSM5205 (trojan, avengers, buraikenb); users lwings
logic signed [11:0] msm5205_0_signal;
msm5205 msm5205_0 (.clk(clk), .step(msm5205_0_i.step), .rst(msm5205_0_i.rst), .data(msm5205_0_i.data), .signal(msm5205_0_signal));
assign msm5205_0_o.signal = msm5205_0_signal;

// okim6295_0: OKI M6295 (fball); users lwings
logic        [7:0] okim6295_0_dout;
logic              okim6295_0_idle, okim6295_0_rom_rd, okim6295_0_sample_ce;
logic       [17:0] okim6295_0_rom_addr;
logic signed [19:0] okim6295_0_sample;
okim6295 okim6295_0 (
    .clk(clk), .reset(okim6295_0_i.reset), .cen(okim6295_0_i.cen), .pin7(okim6295_0_i.pin7), .vrst(okim6295_0_i.vrst), .wr(okim6295_0_i.wr),
    .din(okim6295_0_i.din), .dout(okim6295_0_dout), .idle(okim6295_0_idle), .rom_addr(okim6295_0_rom_addr), .rom_rd(okim6295_0_rom_rd),
    .rom_data(okim6295_0_i.rom_data), .rom_ok(okim6295_0_i.rom_ok), .sample(okim6295_0_sample), .sample_ce(okim6295_0_sample_ce)
);
assign okim6295_0_o.dout      = okim6295_0_dout;
assign okim6295_0_o.idle      = okim6295_0_idle;
assign okim6295_0_o.rom_addr  = okim6295_0_rom_addr;
assign okim6295_0_o.rom_rd    = okim6295_0_rom_rd;
assign okim6295_0_o.sample    = okim6295_0_sample;
assign okim6295_0_o.sample_ce = okim6295_0_sample_ce;

/////////////////////////////  Shared ROM blocks  /////////////////////////////

// index-0 layout (tools/gen_mra.py): 0x00000 PRG store (164 KB), 0x29000 PROM block (4 KB), 0x2A000.. DDR3 only;
// rom_base[role] = the set's base of each role (game-ID core bytes).
// rom0 / rom2 = port B, rom1 / rom3 = port A (ioctl while reset is high, the board's second read port after).

logic [PRG_AW-1:0]  rom0_a, rom1_a;
logic        [7:0]  rom0_d, rom1_d;
logic [PROM_AW-1:0] rom2_a, rom3_a;
logic        [7:0]  rom2_d, rom3_d;
logic [NB-1:0][PRG_AW-1:0]  b_rom0_a, b_rom1_a;
logic [NB-1:0][PROM_AW-1:0] b_rom2_a, b_rom3_a;

assign rom0_a = b_rom0_a[bsel];
assign rom1_a = b_rom1_a[bsel];
assign rom2_a = b_rom2_a[bsel];
assign rom3_a = b_rom3_a[bsel];

wire        prg_ld  = ioctl_wr0 && ioctl_addr < 25'h29000;
wire        prom_ld = ioctl_wr0 && ioctl_addr[24:12] == 13'h029;
wire [17:0] prg_pa  = reset ? ioctl_addr[17:0] : rom1_a;
wire [11:0] prom_pa = reset ? ioctl_addr[11:0] : rom3_a;
wire        la_a    = !ioctl_addr[17];
wire        la_b    = ioctl_addr[17:15] == 3'b100;
wire        la_c    = ioctl_addr[17:12] == 6'b101000;
logic [7:0] prg_a_qa, prg_a_qb, prg_b_qa, prg_b_qb, prg_c_qa, prg_c_qb;
logic [1:0] sel_a, sel_b;                    // 0 prg_a, 1 prg_b, 2 prg_c (address of the read in flight)

always_ff @(posedge clk) begin
    sel_a <= !prg_pa[17] ? 2'd0 : prg_pa[15] ? 2'd2 : 2'd1;
    sel_b <= !rom0_a[17] ? 2'd0 : rom0_a[15] ? 2'd2 : 2'd1;
end

dpram_dc #(.widthad_a(17)) prg_a
(
    .clock_a(clk), .address_a(prg_pa[16:0]), .data_a(ioctl_dout), .wren_a(prg_ld && la_a), .q_a(prg_a_qa),
    .clock_b(clk), .address_b(rom0_a[16:0]), .data_b(8'd0), .wren_b(1'b0), .q_b(prg_a_qb)
);

dpram_dc #(.widthad_a(15)) prg_b
(
    .clock_a(clk), .address_a(prg_pa[14:0]), .data_a(ioctl_dout), .wren_a(prg_ld && la_b), .q_a(prg_b_qa),
    .clock_b(clk), .address_b(rom0_a[14:0]), .data_b(8'd0), .wren_b(1'b0), .q_b(prg_b_qb)
);

dpram_dc #(.widthad_a(12)) prg_c
(
    .clock_a(clk), .address_a(prg_pa[11:0]), .data_a(ioctl_dout), .wren_a(prg_ld && la_c), .q_a(prg_c_qa),
    .clock_b(clk), .address_b(rom0_a[11:0]), .data_b(8'd0), .wren_b(1'b0), .q_b(prg_c_qb)
);

assign rom1_d = sel_a == 2'd0 ? prg_a_qa : sel_a == 2'd1 ? prg_b_qa : prg_c_qa;
assign rom0_d = sel_b == 2'd0 ? prg_a_qb : sel_b == 2'd1 ? prg_b_qb : prg_c_qb;

dpram_dc #(.widthad_a(PROM_AW)) prom
(
    .clock_a(clk), .address_a(prom_pa), .data_a(ioctl_dout), .wren_a(prom_ld), .q_a(rom3_d),
    .clock_b(clk), .address_b(rom2_a), .data_b(8'd0), .wren_b(1'b0), .q_b(rom2_d)
);

// DDR3 rows: one arbiter for the running board's row clients (banked main ROM, layers, sprites, tile maps, starfield);
// the top level's ddr_rom ROW_INFL (4) >= INFL
localparam int DR_N = 6;
logic [DR_N-1:0]        dr_req, dr_gnt, dr_rdy;
logic [DR_N-1:0][24:0]  dr_addr;
logic [63:0]            dr_q;
logic [NB-1:0][DR_N-1:0]       b_dr_req;
logic [NB-1:0][DR_N-1:0][24:0] b_dr_addr;

// client 0 = the shared video engine; clients 1..5 = the running board's
logic        eng_req;
logic [24:0] eng_addr;
assign dr_req  = {b_dr_req[bsel][DR_N-1:1], eng_req};
assign dr_addr = {b_dr_addr[bsel][DR_N-1:1], eng_addr};

rom_rows #(.N(DR_N), .INFL(4)) ddr_rows
(
    .clk(clk), .reset(reset), .req(dr_req), .addr(dr_addr), .gnt(dr_gnt), .rdy(dr_rdy), .q(dr_q),
    .row_req(ddr_row_req), .row_addr(ddr_row_addr), .row_q(ddr_row_q), .row_rdy(ddr_row_rdy)
);

/////////////////////////////  Shared Capcom tile / sprite engine  /////////////////////////////

// one engine for every board: raster, DDR3 row cache, drawer, line buffer (rtl/dispatcher/)
capvid_pkg::capvid_i_t cv_i, c1942_cv_i, vulgus_cv_i, commando_cv_i, higemaru_cv_i, gunsmoke_cv_i, exedexes_cv_i, lwings_cv_i, blktiger_cv_i, c1943_cv_i, sidearms_cv_i;
capvid_pkg::capvid_o_t cv_o;
assign cv_i = is_c1942 ? c1942_cv_i : is_vulgus ? vulgus_cv_i : is_commando ? commando_cv_i : is_higemaru ? higemaru_cv_i : is_gunsmoke ? gunsmoke_cv_i : is_exedexes ? exedexes_cv_i : is_lwings ? lwings_cv_i : is_blktiger ? blktiger_cv_i : is_c1943 ? c1943_cv_i : is_sidearms ? sidearms_cv_i : '0;

capvid_engine capvid
(
    .clk(clk), .reset(reset), .crt_flip(crt_flip), .h_adj(h_adj), .v_adj(v_adj),
    .i(cv_i), .o(cv_o),
    .dr_req(eng_req), .dr_addr(eng_addr), .dr_gnt(dr_gnt[0]), .dr_rdy(dr_rdy[0]), .dr_q(dr_q)
);

/////////////////////////////  Shared RAM pool  /////////////////////////////

//   block  size  c1942        vulgus   exedexes  commando  gunsmoke  higemaru  lwings    blktiger   c1943     sidearms
//   B0     8K    work 4K      work 4K  work 4K   work 8K   work 4K   work 4K   work 8K   work 8K    work 4K   work 4K     (port B: hiscore)
//   B1     8K    -            -        spr 4K    -         spr 4K    -         mcu 4K(a) bg 0-8K    spr 4K    spr 4K
//   B2     8K    -            -        sprbuf 4K -         sprbuf 4K -         -         bg 8-16K   sprbuf 4K sprbuf 4K
//   B3     2K    fg vid+col   fg 2K    vid+col   fg 2K     vid+col   vid+col   fg 2K     tx 2K      vid+col   vid 2K
//   B4     2K    sound        sound    sound     sound     sound     -         sound     sound      sound     sound
//   B5     2K    bg 1K        bg 2K    -         bg 2K     -         -         bg 2K     pal 2K     -         tx attr 2K
//   B6     2K    pal 1K (p)   -        -         -         -         -         pal 2K    bank data  bank data pal 2K
//   B7     1K    spr 128/512  spr 128  -         sprbuf    -         spr 384   sprbuf    sprbuf     -         star lines
//   B8     1K    -            -        -         -         -         -         -         bank tags  bank tags -
//   (p) = 1942p only, (a) = avengers only. The shared Capcom tile / sprite engine (rtl/dispatcher/) keeps its own
//   line buffer and row cache (not pool blocks).
//   Private: none.

ram_pool_pkg::pram_i_t [RAM_BLOCKS-1:0] pool_i;
ram_pool_pkg::pram_o_t [RAM_BLOCKS-1:0] pool_o;

assign pool_i = is_tc ? tc_pr_i : is_c1942 ? c1942_pr_i : is_vulgus ? vulgus_pr_i : is_exedexes ? exedexes_pr_i : is_commando ? commando_pr_i : is_gunsmoke ? gunsmoke_pr_i : is_higemaru ? higemaru_pr_i : is_lwings ? lwings_pr_i : is_blktiger ? blktiger_pr_i : is_c1943 ? c1943_pr_i : is_sidearms ? sidearms_pr_i : '0;

function automatic int ram_aw(input int n);
    ram_aw = n < 3 ? 13 : n < 7 ? 11 : 10;
endfunction

genvar pn;
generate
    for (pn = 0; pn < RAM_BLOCKS; pn = pn + 1) begin : rpool
        localparam int AW = ram_aw(pn);
        dpram_dc #(.widthad_a(AW)) ram
        (
            .clock_a(clk), .address_a(pool_i[pn].a_addr[AW-1:0]), .data_a(pool_i[pn].a_d), .wren_a(pool_i[pn].a_we),
            .q_a(pool_o[pn].a_q),
            .clock_b(clk), .address_b(pool_i[pn].b_addr[AW-1:0]), .data_b(pool_i[pn].b_d), .wren_b(pool_i[pn].b_we),
            .q_b(pool_o[pn].b_q)
        );
    end
endgenerate

/////////////////////////////  Boards  /////////////////////////////

logic [NB-1:0]       b_ce, b_hs, b_vs, b_hb, b_vb, b_byte_en;
logic [NB-1:0][7:0]  b_r, b_g, b_b, b_hs_d;
logic [NB-1:0][15:0] b_aud_l, b_aud_r;
logic [NB-1:0][24:0] b_byte_addr;

logic [11:0] tc_rom_a;
logic signed [15:0] tc_audio;

testcard_board testcard
(
    .clk(clk),
    .reset(reset | ~is_tc),
    .pause(pause),
    .ce_pix(b_ce[0]),
    .in_ports(in_ports[47:0]),
    .rom_a(tc_rom_a),
    .rom_d(rom0_d),
    .crt_flip(crt_flip),
    .h_adj(h_adj),
    .v_adj(v_adj),
    .video_r(b_r[0]),
    .video_g(b_g[0]),
    .video_b(b_b[0]),
    .video_hs(b_hs[0]),
    .video_vs(b_vs[0]),
    .video_hblank(b_hb[0]),
    .video_vblank(b_vb[0]),
    .audio(tc_audio),
    .hs_address(hs_address),
    .hs_data_in(hs_data_in),
    .hs_data_out(b_hs_d[0]),
    .hs_write(hs_write),
    .pr_i(tc_pr_i0),
    .pr_o(pool_o[0:0])
);

assign tc_pr_i[0]  = tc_pr_i0[0];
assign tc_pr_i[RAM_BLOCKS-1:1] = '0;
assign b_rom0_a[0] = {{(PRG_AW-12){1'b0}}, tc_rom_a};
assign b_rom1_a[0] = '0;
assign b_rom2_a[0] = '0;
assign b_rom3_a[0] = '0;
assign b_aud_l[0]  = tc_audio;
assign b_aud_r[0]  = tc_audio;
assign b_dr_req[0]    = '0;
assign b_dr_addr[0]   = '0;
assign b_byte_en[0]   = 1'b0;
assign b_byte_addr[0] = '0;

// c1942: 1942 (_1942) / 1942p (variants 1..2)
logic signed [15:0] c1942_audio;
c1942_board c1942
(
    .clk(clk), .reset(reset | ~is_c1942), .pause(pause), .variant(variant), .rom_base(rom_base),
    .in_ports(in_ports),
    .z80r_0_i(c1942_z80r_0_i), .z80r_0_o(z80r_0_o), .z80r_1_i(c1942_z80r_1_i), .z80r_1_o(z80r_1_o),
    .ay8910_0_i(c1942_ay8910_0_i), .ay8910_0_o(ay8910_0_o), .ay8910_1_i(c1942_ay8910_1_i), .ay8910_1_o(ay8910_1_o),
    .rom0_a(b_rom0_a[1]), .rom0_d(rom0_d), .rom1_a(b_rom1_a[1]), .rom1_d(rom1_d),
    .rom2_a(b_rom2_a[1]), .rom2_d(rom2_d), .rom3_a(b_rom3_a[1]), .rom3_d(rom3_d),
    .cv_i(c1942_cv_i), .cv_o(cv_o),
    .video_r(b_r[1]), .video_g(b_g[1]), .video_b(b_b[1]), .video_hs(b_hs[1]), .video_vs(b_vs[1]),
    .video_hblank(b_hb[1]), .video_vblank(b_vb[1]),
    .audio(c1942_audio),
    .hs_address(hs_address), .hs_data_in(hs_data_in), .hs_data_out(b_hs_d[1]), .hs_write(hs_write),
    .pr_i(c1942_pr_i), .pr_o(pool_o)
);
assign b_ce[1]        = cv_o.ce_pix;
assign b_aud_l[1]     = c1942_audio;
assign b_aud_r[1]     = c1942_audio;
assign b_byte_en[1]   = 1'b0;
assign b_dr_req[1]    = '0;
assign b_dr_addr[1]   = '0;
assign b_byte_addr[1] = '0;

// vulgus: Vulgus / 1942iti (variants 3..4)
logic signed [15:0] vulgus_audio;
vulgus_board vulgus
(
    .clk(clk), .reset(reset | ~is_vulgus), .pause(pause), .variant(variant), .rom_base(rom_base),
    .in_ports(in_ports),
    .z80r_0_i(vulgus_z80r_0_i), .z80r_0_o(z80r_0_o), .z80r_1_i(vulgus_z80r_1_i), .z80r_1_o(z80r_1_o),
    .ay8910_0_i(vulgus_ay8910_0_i), .ay8910_0_o(ay8910_0_o), .ay8910_1_i(vulgus_ay8910_1_i), .ay8910_1_o(ay8910_1_o),
    .rom0_a(b_rom0_a[2]), .rom0_d(rom0_d), .rom1_a(b_rom1_a[2]), .rom1_d(rom1_d),
    .rom2_a(b_rom2_a[2]), .rom2_d(rom2_d), .rom3_a(b_rom3_a[2]), .rom3_d(rom3_d),
    .cv_i(vulgus_cv_i), .cv_o(cv_o),
    .video_r(b_r[2]), .video_g(b_g[2]), .video_b(b_b[2]), .video_hs(b_hs[2]), .video_vs(b_vs[2]),
    .video_hblank(b_hb[2]), .video_vblank(b_vb[2]),
    .audio(vulgus_audio),
    .hs_address(hs_address), .hs_data_in(hs_data_in), .hs_data_out(b_hs_d[2]), .hs_write(hs_write),
    .pr_i(vulgus_pr_i), .pr_o(pool_o)
);
assign b_ce[2]        = cv_o.ce_pix;
assign b_aud_l[2]     = vulgus_audio;
assign b_aud_r[2]     = vulgus_audio;
assign b_byte_en[2]   = 1'b0;
assign b_dr_req[2]    = '0;
assign b_dr_addr[2]   = '0;
assign b_byte_addr[2] = '0;

// exedexes: Exed Exes / Savage Bees (variant 5)
logic signed [15:0] exedexes_audio;
logic               exedexes_dr_req;
logic        [24:0] exedexes_dr_addr;
exedexes_board exedexes
(
    .clk(clk), .reset(reset | ~is_exedexes), .pause(pause), .rom_base(rom_base),
    .in_ports(in_ports),
    .z80r_0_i(exedexes_z80r_0_i), .z80r_0_o(z80r_0_o), .z80r_1_i(exedexes_z80r_1_i), .z80r_1_o(z80r_1_o),
    .ay8910_0_i(exedexes_ay8910_0_i), .ay8910_0_o(ay8910_0_o),
    .sn76489_0_i(exedexes_sn76489_0_i), .sn76489_0_o(sn76489_0_o), .sn76489_1_i(exedexes_sn76489_1_i), .sn76489_1_o(sn76489_1_o),
    .rom0_a(b_rom0_a[3]), .rom0_d(rom0_d), .rom1_a(b_rom1_a[3]), .rom1_d(rom1_d),
    .rom2_a(b_rom2_a[3]), .rom2_d(rom2_d), .rom3_a(b_rom3_a[3]), .rom3_d(rom3_d),
    .dr_req(exedexes_dr_req), .dr_addr(exedexes_dr_addr), .dr_gnt(dr_gnt[1]), .dr_rdy(dr_rdy[1]), .dr_q(dr_q),
    .cv_i(exedexes_cv_i), .cv_o(cv_o),
    .video_r(b_r[3]), .video_g(b_g[3]), .video_b(b_b[3]), .video_hs(b_hs[3]), .video_vs(b_vs[3]),
    .video_hblank(b_hb[3]), .video_vblank(b_vb[3]),
    .audio(exedexes_audio),
    .hs_address(hs_address), .hs_data_in(hs_data_in), .hs_data_out(b_hs_d[3]), .hs_write(hs_write),
    .pr_i(exedexes_pr_i), .pr_o(pool_o)
);
assign b_ce[3]        = cv_o.ce_pix;
assign b_aud_l[3]     = exedexes_audio;
assign b_aud_r[3]     = exedexes_audio;
assign b_byte_en[3]   = 1'b0;
assign b_dr_req[3]    = {4'd0, exedexes_dr_req, 1'b0};
assign b_dr_addr[3]   = {100'd0, exedexes_dr_addr, 25'd0};
assign b_byte_addr[3] = '0;

// commando: Commando + Space Invasion sets (variant 6)
logic signed [15:0] commando_audio;
commando_board commando
(
    .clk(clk), .reset(reset | ~is_commando), .pause(pause), .core_byte(core_byte), .rom_base(rom_base),
    .in_ports(in_ports),
    .z80r_0_i(commando_z80r_0_i), .z80r_0_o(z80r_0_o), .z80r_1_i(commando_z80r_1_i), .z80r_1_o(z80r_1_o),
    .ym2203_0_i(commando_ym2203_0_i), .ym2203_0_o(ym2203_0_o), .ym2203_1_i(commando_ym2203_1_i), .ym2203_1_o(ym2203_1_o),
    .rom0_a(b_rom0_a[4]), .rom0_d(rom0_d), .rom1_a(b_rom1_a[4]), .rom1_d(rom1_d),
    .rom2_a(b_rom2_a[4]), .rom2_d(rom2_d), .rom3_a(b_rom3_a[4]), .rom3_d(rom3_d),
    .cv_i(commando_cv_i), .cv_o(cv_o),
    .video_r(b_r[4]), .video_g(b_g[4]), .video_b(b_b[4]), .video_hs(b_hs[4]), .video_vs(b_vs[4]),
    .video_hblank(b_hb[4]), .video_vblank(b_vb[4]),
    .audio(commando_audio),
    .hs_address(hs_address), .hs_data_in(hs_data_in), .hs_data_out(b_hs_d[4]), .hs_write(hs_write),
    .pr_i(commando_pr_i), .pr_o(pool_o)
);
assign b_ce[4]        = cv_o.ce_pix;
assign b_aud_l[4]     = commando_audio;
assign b_aud_r[4]     = commando_audio;
assign b_byte_en[4]   = 1'b0;
assign b_dr_req[4]    = '0;
assign b_dr_addr[4]   = '0;
assign b_byte_addr[4] = '0;

// gunsmoke: Gun.Smoke (variant 7)
logic signed [15:0] gunsmoke_audio;
logic               gunsmoke_dr_req;
logic        [24:0] gunsmoke_dr_addr;
gunsmoke_board gunsmoke
(
    .clk(clk), .reset(reset | ~is_gunsmoke), .pause(pause), .rom_base(rom_base),
    .in_ports(in_ports),
    .z80r_0_i(gunsmoke_z80r_0_i), .z80r_0_o(z80r_0_o), .z80r_1_i(gunsmoke_z80r_1_i), .z80r_1_o(z80r_1_o),
    .ym2203_0_i(gunsmoke_ym2203_0_i), .ym2203_0_o(ym2203_0_o), .ym2203_1_i(gunsmoke_ym2203_1_i), .ym2203_1_o(ym2203_1_o),
    .rom0_a(b_rom0_a[5]), .rom0_d(rom0_d), .rom1_a(b_rom1_a[5]), .rom1_d(rom1_d),
    .rom2_a(b_rom2_a[5]), .rom2_d(rom2_d), .rom3_a(b_rom3_a[5]), .rom3_d(rom3_d),
    .dr_req(gunsmoke_dr_req), .dr_addr(gunsmoke_dr_addr), .dr_gnt(dr_gnt[1]), .dr_rdy(dr_rdy[1]), .dr_q(dr_q),
    .cv_i(gunsmoke_cv_i), .cv_o(cv_o),
    .video_r(b_r[5]), .video_g(b_g[5]), .video_b(b_b[5]), .video_hs(b_hs[5]), .video_vs(b_vs[5]),
    .video_hblank(b_hb[5]), .video_vblank(b_vb[5]),
    .audio(gunsmoke_audio),
    .hs_address(hs_address), .hs_data_in(hs_data_in), .hs_data_out(b_hs_d[5]), .hs_write(hs_write),
    .pr_i(gunsmoke_pr_i), .pr_o(pool_o)
);
assign b_ce[5]        = cv_o.ce_pix;
assign b_aud_l[5]     = gunsmoke_audio;
assign b_aud_r[5]     = gunsmoke_audio;
assign b_byte_en[5]   = 1'b0;
assign b_dr_req[5]    = {4'd0, gunsmoke_dr_req, 1'b0};
assign b_dr_addr[5]   = {100'd0, gunsmoke_dr_addr, 25'd0};
assign b_byte_addr[5] = '0;

// higemaru: Pirate Ship Higemaru (variant 8)
logic signed [15:0] higemaru_audio;
higemaru_board higemaru
(
    .clk(clk), .reset(reset | ~is_higemaru), .pause(pause), .rom_base(rom_base),
    .in_ports(in_ports),
    .z80r_0_i(higemaru_z80r_0_i), .z80r_0_o(z80r_0_o),
    .ay8910_0_i(higemaru_ay8910_0_i), .ay8910_0_o(ay8910_0_o), .ay8910_1_i(higemaru_ay8910_1_i), .ay8910_1_o(ay8910_1_o),
    .rom0_a(b_rom0_a[6]), .rom0_d(rom0_d), .rom2_a(b_rom2_a[6]), .rom2_d(rom2_d), .rom3_a(b_rom3_a[6]), .rom3_d(rom3_d),
    .cv_i(higemaru_cv_i), .cv_o(cv_o),
    .video_r(b_r[6]), .video_g(b_g[6]), .video_b(b_b[6]), .video_hs(b_hs[6]), .video_vs(b_vs[6]),
    .video_hblank(b_hb[6]), .video_vblank(b_vb[6]),
    .audio(higemaru_audio),
    .hs_address(hs_address), .hs_data_in(hs_data_in), .hs_data_out(b_hs_d[6]), .hs_write(hs_write), .hs_access(hs_access),
    .pr_i(higemaru_pr_i), .pr_o(pool_o)
);
assign b_ce[6]        = cv_o.ce_pix;
assign b_aud_l[6]     = higemaru_audio;
assign b_aud_r[6]     = higemaru_audio;
assign b_byte_en[6]   = 1'b0;
assign b_dr_req[6]    = '0;
assign b_dr_addr[6]   = '0;
assign b_byte_addr[6] = '0;
assign b_rom1_a[6]    = '0;

// lwings: Section Z / Legendary Wings / Trojan / Avengers / buraikenb / Fire Ball (variants 9..14)
logic signed [15:0] lwings_audio;
logic               lwings_dr_req;
logic        [24:0] lwings_dr_addr;
lwings_board lwings
(
    .clk(clk), .reset(reset | ~is_lwings), .pause(pause), .variant(variant), .rom_base(rom_base),
    .in_ports(in_ports),
    .z80r_0_i(lwings_z80r_0_i), .z80r_0_o(z80r_0_o), .z80r_1_i(lwings_z80r_1_i), .z80r_1_o(z80r_1_o),
    .z80r_2_i(lwings_z80r_2_i), .z80r_2_o(z80r_2_o), .mcs51_0_i(lwings_mcs51_0_i), .mcs51_0_o(mcs51_0_o),
    .ym2203_0_i(lwings_ym2203_0_i), .ym2203_0_o(ym2203_0_o), .ym2203_1_i(lwings_ym2203_1_i), .ym2203_1_o(ym2203_1_o),
    .msm5205_0_i(lwings_msm5205_0_i), .msm5205_0_o(msm5205_0_o), .okim6295_0_i(lwings_okim6295_0_i), .okim6295_0_o(okim6295_0_o),
    .rom0_a(b_rom0_a[7]), .rom0_d(rom0_d), .rom1_a(b_rom1_a[7]), .rom1_d(rom1_d),
    .dr_req(lwings_dr_req), .dr_addr(lwings_dr_addr), .dr_gnt(dr_gnt[1]), .dr_rdy(dr_rdy[1]), .dr_q(dr_q),
    .ddr_byte_en(b_byte_en[7]), .ddr_byte_addr(b_byte_addr[7]), .ddr_byte_q(ddr_byte_q), .ddr_byte_rdy(ddr_byte_rdy),
    .cv_i(lwings_cv_i), .cv_o(cv_o),
    .video_r(b_r[7]), .video_g(b_g[7]), .video_b(b_b[7]), .video_hs(b_hs[7]), .video_vs(b_vs[7]),
    .video_hblank(b_hb[7]), .video_vblank(b_vb[7]),
    .audio(lwings_audio),
    .hs_address(hs_address), .hs_data_in(hs_data_in), .hs_data_out(b_hs_d[7]), .hs_write(hs_write),
    .pr_i(lwings_pr_i), .pr_o(pool_o)
);
assign b_ce[7]        = cv_o.ce_pix;
assign b_aud_l[7]     = lwings_audio;
assign b_aud_r[7]     = lwings_audio;
assign b_dr_req[7]    = {4'd0, lwings_dr_req, 1'b0};
assign b_dr_addr[7]   = {100'd0, lwings_dr_addr, 25'd0};
assign b_rom2_a[7]    = '0;
assign b_rom3_a[7]    = '0;

// blktiger: Black Tiger (mcu / nomcu) (variants 15..16)
logic signed [15:0] blktiger_audio;
logic               blktiger_dr_req;
logic        [24:0] blktiger_dr_addr;
blktiger_board blktiger
(
    .clk(clk), .reset(reset | ~is_blktiger), .pause(pause), .variant(variant), .core_byte(core_byte),
    .rom_base(rom_base), .in_ports(in_ports),
    .z80r_0_i(blktiger_z80r_0_i), .z80r_0_o(z80r_0_o), .z80r_1_i(blktiger_z80r_1_i), .z80r_1_o(z80r_1_o),
    .mcs51_0_i(blktiger_mcs51_0_i), .mcs51_0_o(mcs51_0_o),
    .ym2203_0_i(blktiger_ym2203_0_i), .ym2203_0_o(ym2203_0_o), .ym2203_1_i(blktiger_ym2203_1_i), .ym2203_1_o(ym2203_1_o),
    .rom0_a(b_rom0_a[8]), .rom0_d(rom0_d), .rom1_a(b_rom1_a[8]), .rom1_d(rom1_d),
    .dr_req(blktiger_dr_req), .dr_addr(blktiger_dr_addr), .dr_gnt(dr_gnt[1]), .dr_rdy(dr_rdy[1]), .dr_q(dr_q),
    .cv_i(blktiger_cv_i), .cv_o(cv_o),
    .video_r(b_r[8]), .video_g(b_g[8]), .video_b(b_b[8]), .video_hs(b_hs[8]), .video_vs(b_vs[8]),
    .video_hblank(b_hb[8]), .video_vblank(b_vb[8]),
    .audio(blktiger_audio),
    .hs_address(hs_address), .hs_data_in(hs_data_in), .hs_data_out(b_hs_d[8]), .hs_write(hs_write),
    .pr_i(blktiger_pr_i), .pr_o(pool_o)
);
assign b_ce[8]        = cv_o.ce_pix;
assign b_aud_l[8]     = blktiger_audio;
assign b_aud_r[8]     = blktiger_audio;
assign b_dr_req[8]    = {4'd0, blktiger_dr_req, 1'b0};
assign b_dr_addr[8]   = {100'd0, blktiger_dr_addr, 25'd0};
assign b_byte_en[8]   = 1'b0;
assign b_byte_addr[8] = '0;
assign b_rom2_a[8]    = '0;
assign b_rom3_a[8]    = '0;

// c1943: 1943 / 1943 Kai / 1943 Mk II (_1943 / _1943b) (variants 17..18)
logic signed [15:0] c1943_audio;
logic               c1943_bk_req, c1943_mp_req;
logic        [24:0] c1943_bk_addr, c1943_mp_addr;
c1943_board c1943
(
    .clk(clk), .reset(reset | ~is_c1943), .pause(pause), .variant(variant), .rom_base(rom_base), .in_ports(in_ports),
    .z80r_0_i(c1943_z80r_0_i), .z80r_0_o(z80r_0_o), .z80r_1_i(c1943_z80r_1_i), .z80r_1_o(z80r_1_o),
    .mcs51_0_i(c1943_mcs51_0_i), .mcs51_0_o(mcs51_0_o),
    .ym2203_0_i(c1943_ym2203_0_i), .ym2203_0_o(ym2203_0_o), .ym2203_1_i(c1943_ym2203_1_i), .ym2203_1_o(ym2203_1_o),
    .rom0_a(b_rom0_a[9]), .rom0_d(rom0_d), .rom1_a(b_rom1_a[9]), .rom1_d(rom1_d),
    .rom2_a(b_rom2_a[9]), .rom2_d(rom2_d), .rom3_a(b_rom3_a[9]), .rom3_d(rom3_d),
    .bk_req(c1943_bk_req), .bk_addr(c1943_bk_addr), .bk_gnt(dr_gnt[1]), .bk_rdy(dr_rdy[1]),
    .mp_req(c1943_mp_req), .mp_addr(c1943_mp_addr), .mp_gnt(dr_gnt[2]), .mp_rdy(dr_rdy[2]), .dr_q(dr_q),
    .cv_i(c1943_cv_i), .cv_o(cv_o),
    .video_r(b_r[9]), .video_g(b_g[9]), .video_b(b_b[9]), .video_hs(b_hs[9]), .video_vs(b_vs[9]),
    .video_hblank(b_hb[9]), .video_vblank(b_vb[9]),
    .audio(c1943_audio),
    .hs_address(hs_address), .hs_data_in(hs_data_in), .hs_data_out(b_hs_d[9]), .hs_write(hs_write), .hs_access(hs_access),
    .pr_i(c1943_pr_i), .pr_o(pool_o)
);
assign b_ce[9]        = cv_o.ce_pix;
assign b_aud_l[9]     = c1943_audio;
assign b_aud_r[9]     = c1943_audio;
assign b_dr_req[9]    = {3'd0, c1943_mp_req, c1943_bk_req, 1'b0};
assign b_dr_addr[9]   = {75'd0, c1943_mp_addr, c1943_bk_addr, 25'd0};
assign b_byte_en[9]   = 1'b0;
assign b_byte_addr[9] = '0;

// sidearms: Side Arms / Turtle Ship / Dyger / Twin Falcons + Whizz (variants 19..22)
logic signed [15:0] sidearms_audio;
logic               sidearms_mp_req, sidearms_st_req;
logic        [24:0] sidearms_mp_addr, sidearms_st_addr;
sidearms_board sidearms
(
    .clk(clk), .reset(reset | ~is_sidearms), .pause(pause), .variant(variant), .rom_base(rom_base), .in_ports(in_ports),
    .z80r_0_i(sidearms_z80r_0_i), .z80r_0_o(z80r_0_o), .z80r_1_i(sidearms_z80r_1_i), .z80r_1_o(z80r_1_o),
    .ym2203_0_i(sidearms_ym2203_0_i), .ym2203_0_o(ym2203_0_o), .ym2203_1_i(sidearms_ym2203_1_i), .ym2203_1_o(ym2203_1_o),
    .ym2151_0_i(sidearms_ym2151_0_i), .ym2151_0_o(ym2151_0_o),
    .rom0_a(b_rom0_a[10]), .rom0_d(rom0_d),
    .mp_req(sidearms_mp_req), .mp_addr(sidearms_mp_addr), .mp_gnt(dr_gnt[1]), .mp_rdy(dr_rdy[1]),
    .st_req(sidearms_st_req), .st_addr(sidearms_st_addr), .st_gnt(dr_gnt[2]), .st_rdy(dr_rdy[2]), .dr_q(dr_q),
    .cv_i(sidearms_cv_i), .cv_o(cv_o),
    .video_r(b_r[10]), .video_g(b_g[10]), .video_b(b_b[10]), .video_hs(b_hs[10]), .video_vs(b_vs[10]),
    .video_hblank(b_hb[10]), .video_vblank(b_vb[10]),
    .audio(sidearms_audio),
    .hs_address(hs_address), .hs_data_in(hs_data_in), .hs_data_out(b_hs_d[10]), .hs_write(hs_write),
    .pr_i(sidearms_pr_i), .pr_o(pool_o)
);
assign b_ce[10]        = cv_o.ce_pix;
assign b_aud_l[10]     = sidearms_audio;
assign b_aud_r[10]     = sidearms_audio;
assign b_dr_req[10]    = {3'd0, sidearms_st_req, sidearms_mp_req, 1'b0};
assign b_dr_addr[10]   = {75'd0, sidearms_st_addr, sidearms_mp_addr, 25'd0};
assign b_byte_en[10]   = 1'b0;
assign b_byte_addr[10] = '0;
assign b_rom1_a[10]    = '0;
assign b_rom2_a[10]    = '0;
assign b_rom3_a[10]    = '0;

assign ce_pix        = b_ce[bsel];
assign video_r       = b_r[bsel];
assign video_g       = b_g[bsel];
assign video_b       = b_b[bsel];
assign video_hs      = b_hs[bsel];
assign video_vs      = b_vs[bsel];
assign video_hblank  = b_hb[bsel];
assign video_vblank  = b_vb[bsel];
assign audio_l       = b_aud_l[bsel];
assign audio_r       = b_aud_r[bsel];
assign hs_data_out   = b_hs_d[bsel];
assign ddr_byte_en   = b_byte_en[bsel];
assign ddr_byte_addr = b_byte_addr[bsel];

endmodule
