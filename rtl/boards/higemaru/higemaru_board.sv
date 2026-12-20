//============================================================================
//
//  higemaru_board.sv - Capcom Pirate Ship Higemaru board (CapcomZ80 variant 8)
//  Copyright (C) 2026 Rodimus
//
//  Permission is hereby granted, free of charge, to any person obtaining a
//  copy of this software and associated documentation files (the "Software"),
//  to deal in the Software without restriction, including without limitation
//  the rights to use, copy, modify, merge, publish, distribute, sublicense,
//  and/or sell copies of the Software, and to permit persons to whom the
//  Software is furnished to do so, subject to the following conditions:
//
//  The above copyright notice and this permission notice shall be included in
//  all copies or substantial portions of the Software.
//
//  THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
//  IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
//  FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
//  AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
//  LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
//  FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER
//  DEALINGS IN THE SOFTWARE.
//
//============================================================================
//
//  Based on MAME capcom/higemaru.cpp (Mirko Buffoni, BSD-3-Clause)
//
//============================================================================

module higemaru_board
(
    input  logic        clk,
    input  logic        reset,
    input  logic        pause,
    input  logic [15:0][23:0] rom_base,

    input  logic [63:0] in_ports,

    output chip_pool_pkg::z80r_i_t      z80r_0_i,          // the Z80
    input  chip_pool_pkg::z80r_o_t      z80r_0_o,
    output chip_pool_pkg::ay8910_i_t    ay8910_0_i,
    input  chip_pool_pkg::ay8910_o_t    ay8910_0_o,
    output chip_pool_pkg::ay8910_i_t    ay8910_1_i,
    input  chip_pool_pkg::ay8910_o_t    ay8910_1_o,

    output logic [17:0] rom0_a,
    input  logic  [7:0] rom0_d,
    output logic [11:0] rom2_a,
    input  logic  [7:0] rom2_d,
    output logic [11:0] rom3_a,
    input  logic  [7:0] rom3_d,

    output capvid_pkg::capvid_i_t cv_i,
    input  capvid_pkg::capvid_o_t cv_o,

    output logic  [7:0] video_r,
    output logic  [7:0] video_g,
    output logic  [7:0] video_b,
    output logic        video_hs,
    output logic        video_vs,
    output logic        video_hblank,
    output logic        video_vblank,

    output logic signed [15:0] audio,

    input  logic [15:0] hs_address,
    input  logic  [7:0] hs_data_in,
    output logic  [7:0] hs_data_out,
    input  logic        hs_write,
    input  logic        hs_access,         // hiscore access in progress: d000-d7ff entries take B3 port B

    output ram_pool_pkg::pram_i_t [8:0] pr_i,
    input  ram_pool_pkg::pram_o_t [8:0] pr_o
);

// PROM block offsets (ROM_START order: irqprom, proms = palette 0x20, char LUT, sprite LUT, timing)
localparam logic [11:0] P_IRQ = 12'h000, P_PAL = 12'h100, P_CHR = 12'h120, P_SPR = 12'h220;

//--------------------------------------------------------------------------- clocks

logic [4:0] cdiv;
always_ff @(posedge clk) cdiv <= reset ? 5'd0 : cdiv + 5'd1;
wire run = !pause;
wire mce = cdiv[3:0] == 4'd0 && run;      // 3 MHz
wire ace = cdiv == 5'd4 && run;           // 1.5 MHz

//--------------------------------------------------------------------------- CPU

wire [15:0] ma     = z80r_0_o.a;
wire        m_mreq = !z80r_0_o.mreq_n;
wire        m_wr   = !z80r_0_o.wr_n;
wire        m_inta = !z80r_0_o.m1_n && !z80r_0_o.iorq_n;
wire        m_mwr  = m_mreq && m_wr;

wire sel_rom = !ma[15];
wire sel_in  = ma[15:3]  == 13'h1800;     // c000-c007
wire sel_ctl = ma == 16'hC800;
wire sel_ay0 = ma == 16'hC801 || ma == 16'hC802;
wire sel_ay1 = ma == 16'hC803 || ma == 16'hC804;
wire sel_vid = ma[15:11] == 5'b11010;     // d000-d7ff
wire sel_spr = ma >= 16'hD880 && ma < 16'hDA00;
wire sel_ram = ma[15:12] == 4'hE;         // e000-efff

logic       flip_g;
logic       m_int;
logic [1:0] m_vec;
always_ff @(posedge clk) begin
    if (m_mwr && sel_ctl) flip_g <= z80r_0_o.dout[7];
    if (reset) flip_g <= 1'b0;
end

logic [7:0] in_d;
always_comb begin
    case (ma[2:0])
        3'd0:    in_d = in_ports[7:0];        // P1
        3'd1:    in_d = in_ports[15:8];       // P2
        3'd2:    in_d = in_ports[23:16];      // SYSTEM
        3'd3:    in_d = in_ports[31:24];      // DSW1
        3'd4:    in_d = in_ports[39:32];      // DSW2
        default: in_d = 8'hFF;
    endcase
end

logic [7:0] m_di;
always_comb begin
    if (m_inta)       m_di = {3'b110, m_vec, 3'b111};
    else if (sel_rom) m_di = rom0_d;
    else if (sel_in)  m_di = in_d;
    else if (sel_vid) m_di = pr_o[3].a_q;
    else if (sel_spr) m_di = pr_o[7].a_q;
    else if (sel_ram) m_di = pr_o[0].a_q;
    else              m_di = 8'hFF;
end

wire [23:0] m_rom = rom_base[0] + {8'd0, ma};
assign rom0_a = m_rom[17:0];

assign z80r_0_i.reset_n = !reset;
assign z80r_0_i.ce      = mce;
assign z80r_0_i.wait_n  = 1'b1;
assign z80r_0_i.int_n   = !m_int;
assign z80r_0_i.nmi_n   = 1'b1;
assign z80r_0_i.di      = m_di;

//--------------------------------------------------------------------------- IRQ timing PROM

logic [3:0] irq_next;
wire  [8:0] vc_next = (cv_o.vc == 9'd261) ? 9'd0 : cv_o.vc + 9'd1;
wire        lstart  = cv_o.ce_pix && cv_o.hc == 10'd0;

always_ff @(posedge clk) begin
    if (cv_o.ph == 4'd7) irq_next <= rom3_d[3:0];         // rom3 = irqprom[next line] at ph 6
    if (lstart && irq_next[3]) begin
        m_int <= 1'b1;
        m_vec <= irq_next[1:0];
    end
    if (m_inta) m_int <= 1'b0;
    if (reset) begin
        m_int <= 1'b0;
        m_vec <= 2'd0;
    end
end

//--------------------------------------------------------------------------- AYs (address at c801 / c803, data at c802 / c804)

wire w_ay0 = m_mwr && sel_ay0;
wire w_ay1 = m_mwr && sel_ay1;

assign ay8910_0_i.rst    = reset;
assign ay8910_0_i.ce     = ace;
assign ay8910_0_i.sel    = 1'b1;
assign ay8910_0_i.bdir   = w_ay0;
assign ay8910_0_i.bc2    = 1'b1;
assign ay8910_0_i.bc1    = w_ay0 && ma[0];
assign ay8910_0_i.din    = z80r_0_o.dout;
assign ay8910_0_i.ioa_in = 8'hFF;
assign ay8910_0_i.iob_in = 8'hFF;
assign ay8910_0_i.ym     = 1'b0;

assign ay8910_1_i.rst    = reset;
assign ay8910_1_i.ce     = ace;
assign ay8910_1_i.sel    = 1'b1;
assign ay8910_1_i.bdir   = w_ay1;
assign ay8910_1_i.bc2    = 1'b1;
assign ay8910_1_i.bc1    = w_ay1 && ma[0];
assign ay8910_1_i.din    = z80r_0_o.dout;
assign ay8910_1_i.ioa_in = 8'hFF;
assign ay8910_1_i.iob_in = 8'hFF;
assign ay8910_1_i.ym     = 1'b0;

// two AYs (legacy output, -12288..36864 each) summed, DC centred, / 4
wire signed [19:0] snd_sum = $signed({{2{ay8910_0_o.mix[17]}}, ay8910_0_o.mix}) +
                             $signed({{2{ay8910_1_o.mix[17]}}, ay8910_1_o.mix}) - 20'sd24576;
always_ff @(posedge clk) audio <= snd_sum[17:2];

//--------------------------------------------------------------------------- video: scanner (items for the engine)

localparam logic [4:0] SC_IDLE = 5'd0, CH_A = 5'd1, CH_B = 5'd2, CH_C = 5'd3, CH_P = 5'd4,
                       SP_A = 5'd5, SP_B = 5'd6, SP_C = 5'd7, SP_D = 5'd8, SP_E = 5'd9, SP_F = 5'd10,
                       SP_P0 = 5'd11, SP_P1 = 5'd12, SP_P2 = 5'd13, SP_P3 = 5'd14, SC_EOL = 5'd15;
logic [4:0] sc;
logic [7:0] y;
logic [4:0] k;                            // char column 0..31 / sprite slot 0..23
logic [7:0] t_code, t_col, o0, o1, o2, o3;

wire  [9:0] ch_ca  = {y[7:3], k};
wire        ch_fx  = t_col[5];
wire        ch_fy  = t_col[6];

// sprites: slot k = sprite 23 - k (back to front), bytes 0 code, 4 attr, 8 y, 12 x
wire  [4:0] sp_n   = 5'd23 - k;
wire  [8:0] sp_base = {sp_n, 4'd0} + 9'h080;                    // d880 - d800
wire  [7:0] sp_o   = y - o2;
wire        sp_in  = y >= o2 && sp_o < 8'd16;
wire        sp_fx  = o1[4];
wire        sp_fy  = o1[5];
wire        sp_wrap = o3 > 8'd240;

// hiscore entries in d000-d7ff (codes / colours RAM): B3 port B during the access (the scanner's reads give way)
wire hs_vid   = hs_address[15:11] == 5'b11010;
wire hs_vtake = hs_access && hs_vid;

always_comb begin
    pr_i = '0;
    // work RAM e000-efff: A = CPU, B = hiscore
    pr_i[0].a_addr = {4'd0, ma[11:0]};
    pr_i[0].a_d    = z80r_0_o.dout;
    pr_i[0].a_we   = m_mwr && sel_ram;
    pr_i[0].b_addr = {4'd0, hs_address[11:0]};
    pr_i[0].b_d    = hs_data_in;
    pr_i[0].b_we   = hs_write && !hs_vid;
    // codes / colours d000-d7ff
    pr_i[3].a_addr = {5'd0, ma[10:0]};
    pr_i[3].a_d    = z80r_0_o.dout;
    pr_i[3].a_we   = m_mwr && sel_vid;
    pr_i[3].b_addr = hs_vtake ? {5'd0, hs_address[10:0]} : {5'd0, sc == CH_A ? {1'b0, ch_ca} : {1'b1, ch_ca}};
    pr_i[3].b_d    = hs_data_in;
    pr_i[3].b_we   = hs_vtake && hs_write;
    // sprites d880-d9ff (offset from d800)
    pr_i[7].a_addr = {7'd0, ma[8:0]};
    pr_i[7].a_d    = z80r_0_o.dout;
    pr_i[7].a_we   = m_mwr && sel_spr;
    pr_i[7].b_addr = {7'd0, sp_base | {5'd0, sc == SP_A ? 4'd0 : sc == SP_B ? 4'd4 : sc == SP_C ? 4'd8 : 4'd12}};
end

assign hs_data_out = hs_vid ? pr_o[3].b_q : pr_o[0].b_q;

capvid_pkg::item_t it_c;
capvid_pkg::raster_t r_c;
capvid_pkg::mode_t [7:0] md_c;
wire signed [10:0] sp_xb = $signed({3'b000, o3}) - ((sc == SP_P2 || sc == SP_P3) ? 11'sd256 : 11'sd0);
wire               sp_hr = sc == SP_P1 || sc == SP_P3;         // right half
always_comb begin
    it_c = '0;
    if (sc == CH_P) begin
        it_c.mode  = 3'd0;
        it_c.code  = {4'd0, t_col[7], t_code};
        it_c.row   = {2'b00, ch_fy ? ~y[2:0] : y[2:0]};
        it_c.flipx = ch_fx;
        it_c.x     = $signed({3'b000, k, 3'd0});
        it_c.pal   = {4'd0, t_col[4:0]};
        it_c.layer = 3'd1;
    end else begin
        it_c.mode    = 3'd2;
        it_c.code    = {6'd0, o0[6:0]};
        it_c.row     = {1'b0, sp_fy ? ~sp_o[3:0] : sp_o[3:0]};
        it_c.col     = {1'b0, sp_hr ^ sp_fx};
        it_c.flipx   = sp_fx;
        it_c.x       = sp_xb + (sp_hr ? 11'sd8 : 11'sd0);
        it_c.pal     = {5'd0, o1[3:0]};
        it_c.layer   = 3'd2;
        it_c.tr_mask = 16'h8000;
    end
end

assign cv_i.it       = it_c;
assign cv_i.r        = r_c;
assign cv_i.modes    = md_c;
assign cv_i.flip     = flip_g;
assign cv_i.it_valid = sc == CH_P || sc == SP_P0 || sc == SP_P1 || sc == SP_P2 || sc == SP_P3;
assign cv_i.it_eol   = sc == SC_EOL;

always_ff @(posedge clk) begin
    case (sc)
        SC_IDLE: if (cv_o.scan_go) begin
            y  <= cv_o.scan_y[7:0];
            k  <= 5'd0;
            sc <= CH_A;
        end
        CH_A: sc <= CH_B;
        CH_B: begin t_code <= pr_o[3].b_q; sc <= CH_C; end
        CH_C: begin t_col  <= pr_o[3].b_q; sc <= CH_P; end
        CH_P: if (cv_o.it_ready) begin
            k  <= (k == 5'd31) ? 5'd0 : k + 5'd1;
            sc <= (k == 5'd31) ? SP_A : CH_A;
        end
        SP_A: sc <= SP_B;
        SP_B: begin o0 <= pr_o[7].b_q; sc <= SP_C; end
        SP_C: begin o1 <= pr_o[7].b_q; sc <= SP_D; end
        SP_D: begin o2 <= pr_o[7].b_q; sc <= SP_E; end
        SP_E: begin o3 <= pr_o[7].b_q; sc <= SP_F; end
        SP_F: if (sp_in) sc <= SP_P0;
              else begin
                  k  <= k + 5'd1;
                  sc <= (k == 5'd23) ? SC_EOL : SP_A;
              end
        SP_P0: if (cv_o.it_ready) sc <= SP_P1;
        SP_P1: if (cv_o.it_ready) begin
            if (sp_wrap) sc <= SP_P2;
            else begin
                k  <= k + 5'd1;
                sc <= (k == 5'd23) ? SC_EOL : SP_A;
            end
        end
        SP_P2: if (cv_o.it_ready) sc <= SP_P3;
        SP_P3: if (cv_o.it_ready) begin
            k  <= k + 5'd1;
            sc <= (k == 5'd23) ? SC_EOL : SP_A;
        end
        default: sc <= SC_IDLE;                                   // SC_EOL
    endcase
    if (reset) sc <= SC_IDLE;
end

//--------------------------------------------------------------------------- engine set-up

always_comb begin
    r_c.htot   = 10'd384;
    r_c.hvis   = 10'd256;
    r_c.hs0    = 10'd306;
    r_c.hs1    = 10'd334;
    r_c.vtot   = 9'd262;
    r_c.vs     = 9'd16;
    r_c.ve     = 9'd240;
    r_c.vs0    = 9'd251;
    r_c.vs1    = 9'd254;
    r_c.vmir   = 9'd255;
    r_c.pixdiv = 4'd8;
    md_c       = '0;
    md_c[0].fmt    = capvid_pkg::FMT_C8X2;      // chars
    md_c[0].base   = {1'b0, rom_base[5]};
    md_c[2].fmt    = capvid_pkg::FMT_S16X4;     // sprites: 2 x 0x2000
    md_c[2].base   = {1'b0, rom_base[8]};
    md_c[2].stride = 25'h02000;
end

//--------------------------------------------------------------------------- colour: LUT PROM -> 3-3-2 palette PROM

wire  [2:0] p_lay = cv_o.pix[15:13];
wire  [8:0] p_pal = cv_o.pix[12:4];
wire  [3:0] p_pen = cv_o.pix[3:0];
wire [11:0] lut_a = (p_lay == 3'd2) ? P_SPR | {4'd0, p_pal[3:0], p_pen} : P_CHR | {4'd0, 1'b0, p_pal[4:0], p_pen[1:0]};
wire  [4:0] idx_c = {p_lay == 3'd2, rom2_d[3:0]};

always_comb begin
    rom2_a = lut_a;
    rom3_a = P_IRQ | {4'd0, vc_next[7:0]};
    if (cv_o.ph == 4'd3) rom2_a = P_PAL | {7'd0, idx_c};
end

logic [7:0] pal_q;
logic       c_on;
always_ff @(posedge clk) begin
    if (cv_o.ph == 4'd3) c_on  <= p_lay != 3'd0;
    if (cv_o.ph == 4'd4) pal_q <= rom2_d;
    if (cv_o.ce_pix) begin
        video_r      <= (c_on && !cv_o.pix_hb && !cv_o.pix_vb) ?
                        (pal_q[0] ? 8'h21 : 8'h00) + (pal_q[1] ? 8'h47 : 8'h00) + (pal_q[2] ? 8'h97 : 8'h00) : 8'd0;
        video_g      <= (c_on && !cv_o.pix_hb && !cv_o.pix_vb) ?
                        (pal_q[3] ? 8'h21 : 8'h00) + (pal_q[4] ? 8'h47 : 8'h00) + (pal_q[5] ? 8'h97 : 8'h00) : 8'd0;
        video_b      <= (c_on && !cv_o.pix_hb && !cv_o.pix_vb) ?
                        (pal_q[6] ? 8'h47 : 8'h00) + (pal_q[7] ? 8'h97 : 8'h00) : 8'd0;
        video_hblank <= cv_o.pix_hb;
        video_vblank <= cv_o.pix_vb;
        video_hs     <= cv_o.pix_hs;
        video_vs     <= cv_o.pix_vs;
    end
end

endmodule
