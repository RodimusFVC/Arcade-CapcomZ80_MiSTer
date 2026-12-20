//============================================================================
//  board_tb.sv - the real rtl/capcomz80_dispatcher.sv driven from C++ (common/mister_sim.h).
//============================================================================
`default_nettype none

module board_tb
(
    input  wire        clk,
    input  wire        reset,
    input  wire  [7:0] in0, in1, in2, in3, in4, in5, in6, in7,
    input  wire        crt_flip,
    input  wire  [7:0] variant,
    input  wire  [7:0] core_byte,
    input  wire  [7:0] flags2,
    input  wire [383:0] rom_base,

    input  wire [24:0] ioctl_addr,
    input  wire  [7:0] ioctl_dout,
    input  wire        ioctl_wr0,

    output wire  [7:0] video_r, video_g, video_b,
    output wire        video_hblank, video_vblank,
    output wire        ce_pix,
    output wire        video_hs, video_vs,
    output wire signed [15:0] audio,
    output wire signed [15:0] audio_r,

    output wire [15:0] cpu_addr,
    output wire        cpu_m1
);

    // main Z80 (pool z80r_0): --trace / --seq
    assign cpu_addr = dut.z80r_0_o.a;
    assign cpu_m1   = !dut.z80r_0_o.m1_n && !dut.z80r_0_o.mreq_n;

    // DDR3 index-0 image (top level ddr_rom, ROM_DDR = 1); harmless when the dispatcher ties its ddr_* ports off
    wire         row_req, row_rdy, byte_rdy;
    wire  [24:0] row_addr, byte_addr;
    wire  [63:0] row_q;
    wire   [7:0] byte_q;
    ddr_rom_sim ddr
    (
        .clk(clk), .ioctl_wr0(ioctl_wr0), .ioctl_addr(ioctl_addr), .ioctl_dout(ioctl_dout),
        .row_req(row_req), .row_addr(row_addr), .row_q(row_q), .row_rdy(row_rdy),
        .byte_addr(byte_addr), .byte_q(byte_q), .byte_rdy(byte_rdy)
    );

    capcomz80_dispatcher dut
    (
        .clk(clk), .reset(reset), .pause(1'b0), .variant(variant), .core_byte(core_byte), .game_flags2(flags2), .rom_base(rom_base),
        .ce_pix(ce_pix),
        .in_ports({in7, in6, in5, in4, in3, in2, in1, in0}),
        .ioctl_addr(ioctl_addr), .ioctl_dout(ioctl_dout), .ioctl_wr0(ioctl_wr0),
        .ddr_row_req(row_req), .ddr_row_addr(row_addr), .ddr_row_q(row_q), .ddr_row_rdy(row_rdy),
        .ddr_byte_en(), .ddr_byte_addr(byte_addr), .ddr_byte_q(byte_q), .ddr_byte_rdy(byte_rdy),
        .crt_flip(crt_flip), .h_adj(4'd0), .v_adj(4'd0),
        .video_r(video_r), .video_g(video_g), .video_b(video_b),
        .video_hs(video_hs), .video_vs(video_vs), .video_hblank(video_hblank), .video_vblank(video_vblank),
        .audio_l(audio), .audio_r(audio_r),
        .hs_address(16'd0), .hs_data_in(8'd0), .hs_data_out(), .hs_write(1'b0), .hs_access(1'b0)
    );

endmodule
`default_nettype wire
