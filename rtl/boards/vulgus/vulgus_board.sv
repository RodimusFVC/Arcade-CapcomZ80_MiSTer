//============================================================================
//
//  vulgus_board.sv - Capcom Vulgus board (CapcomZ80 variants 3 vulgus, 4 1942iti)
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
//  Based on MAME capcom/vulgus.cpp (Mirko Buffoni, BSD-3-Clause)
//
//============================================================================

module vulgus_board
(
    input  logic        clk,
    input  logic        reset,
    input  logic        pause,
    input  logic  [7:0] variant,
    input  logic [15:0][23:0] rom_base,

    input  logic [63:0] in_ports,

    output chip_pool_pkg::z80r_i_t      z80r_0_i,          // main Z80
    input  chip_pool_pkg::z80r_o_t      z80r_0_o,
    output chip_pool_pkg::z80r_i_t      z80r_1_i,          // sound Z80
    input  chip_pool_pkg::z80r_o_t      z80r_1_o,
    output chip_pool_pkg::ay8910_i_t    ay8910_0_i,
    input  chip_pool_pkg::ay8910_o_t    ay8910_0_o,
    output chip_pool_pkg::ay8910_i_t    ay8910_1_i,
    input  chip_pool_pkg::ay8910_o_t    ay8910_1_o,

    output logic [17:0] rom0_a,
    input  logic  [7:0] rom0_d,
    output logic [17:0] rom1_a,
    input  logic  [7:0] rom1_d,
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

    output ram_pool_pkg::pram_i_t [8:0] pr_i,
    input  ram_pool_pkg::pram_o_t [8:0] pr_o
);

// PROM block offsets (ROM_START order: irqprom, proms = R / G / B, char LUT, sprite LUT, tile LUT, timing)
localparam logic [11:0] P_IRQ = 12'h000, P_R = 12'h100, P_G = 12'h200, P_B = 12'h300, P_CHR = 12'h400,
                        P_SPR = 12'h500, P_TILE = 12'h600;

wire iti = variant == 8'd4;               // 1942iti: 1942 program on this board (bank window, 1942 sprite order)

//--------------------------------------------------------------------------- clocks

logic [4:0] cdiv;
always_ff @(posedge clk) cdiv <= reset ? 5'd0 : cdiv + 5'd1;
wire run = !pause;
wire mce = cdiv[3:0] == 4'd0 && run;      // 3 MHz
wire sce = cdiv[3:0] == 4'd8 && run;      // 3 MHz
wire ace = cdiv == 5'd4 && run;           // 1.5 MHz

//--------------------------------------------------------------------------- main CPU

wire [15:0] ma     = z80r_0_o.a;
wire        m_mreq = !z80r_0_o.mreq_n;
wire        m_wr   = !z80r_0_o.wr_n;
wire        m_inta = !z80r_0_o.m1_n && !z80r_0_o.iorq_n;
wire        m_mwr  = m_mreq && m_wr;

wire sel_rom = iti ? ma[15:14] != 2'b11 : ma < 16'hA000;
wire sel_in  = ma[15:3]  == 13'h1800;     // c000-c007
wire sel_reg = ma[15:4]  == 12'hC80;      // c800-c80f
wire sel_hi  = ma[15:4]  == 12'hC90;      // c900-c90f
wire sel_spr = ma[15:7]  == 9'h198;       // cc00-cc7f
wire sel_fg  = ma[15:11] == 5'b11010;     // d000-d7ff
wire sel_bg  = ma[15:11] == 5'b11011;     // d800-dfff
wire sel_ram = ma[15:12] == 4'hE;         // e000-efff

logic [7:0] latch0, latch1, scr_lo0, scr_lo1, scr_hi0, scr_hi1;
logic       flip_g;
logic [1:0] palbank, bank;
logic       m_int, s_int;
logic [1:0] m_vec;

always_ff @(posedge clk) begin
    if (m_mwr && sel_reg) begin
        case (ma[2:0])
            3'd0: latch0  <= z80r_0_o.dout;
            3'd1: latch1  <= z80r_0_o.dout;
            3'd2: scr_lo0 <= z80r_0_o.dout;
            3'd3: scr_lo1 <= z80r_0_o.dout;
            3'd4: flip_g  <= z80r_0_o.dout[7];
            3'd5: palbank <= z80r_0_o.dout[1:0];
            3'd6: if (iti) bank <= z80r_0_o.dout[1:0];
            default: ;
        endcase
    end
    if (m_mwr && sel_hi && ma[3:0] == 4'd2) scr_hi0 <= z80r_0_o.dout;
    if (m_mwr && sel_hi && ma[3:0] == 4'd3) scr_hi1 <= z80r_0_o.dout;
    if (reset) begin
        latch0 <= 8'd0; latch1 <= 8'd0; scr_lo0 <= 8'd0; scr_lo1 <= 8'd0; scr_hi0 <= 8'd0; scr_hi1 <= 8'd0;
        flip_g <= 1'b0; palbank <= 2'd0; bank <= 2'd0;
    end
end

logic [7:0] in_d;
always_comb begin
    case (ma[2:0])
        3'd0:    in_d = in_ports[7:0];        // SYSTEM
        3'd1:    in_d = in_ports[15:8];       // P1
        3'd2:    in_d = in_ports[23:16];      // P2
        3'd3:    in_d = in_ports[31:24];      // DSW1
        3'd4:    in_d = in_ports[39:32];      // DSW2
        default: in_d = 8'hFF;
    endcase
end

logic [7:0] m_di;
always_comb begin
    if (m_inta)                                   m_di = {3'b110, m_vec, 3'b111};
    else if (sel_rom)                             m_di = rom0_d;
    else if (sel_in)                              m_di = in_d;
    else if (sel_reg && ma[3:0] == 4'd2)          m_di = scr_lo0;
    else if (sel_reg && ma[3:0] == 4'd3)          m_di = scr_lo1;
    else if (sel_hi && ma[3:0] == 4'd2)           m_di = scr_hi0;
    else if (sel_hi && ma[3:0] == 4'd3)           m_di = scr_hi1;
    else if (sel_fg)                              m_di = pr_o[3].a_q;
    else if (sel_bg)                              m_di = pr_o[5].a_q;
    else if (sel_ram)                             m_di = pr_o[0].a_q;
    else                                          m_di = 8'hFF;
end

wire [23:0] m_rom = (iti && ma[15]) ? rom_base[1] + {8'd0, bank, ma[13:0]} : rom_base[0] + {8'd0, ma};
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
wire        s_inta  = !z80r_1_o.m1_n && !z80r_1_o.iorq_n;

always_ff @(posedge clk) begin
    if (cv_o.ph == 4'd7) irq_next <= rom3_d[3:0];         // rom3 = irqprom[next line] at ph 6
    if (lstart && irq_next[3]) begin
        m_int <= 1'b1;
        m_vec <= irq_next[1:0];
    end
    if (lstart && irq_next[2]) s_int <= 1'b1;
    if (m_inta) m_int <= 1'b0;
    if (s_inta) s_int <= 1'b0;
    if (reset) begin
        m_int <= 1'b0;
        s_int <= 1'b0;
        m_vec <= 2'd0;
    end
end

//--------------------------------------------------------------------------- sound CPU, AYs

wire [15:0] sa     = z80r_1_o.a;
wire        s_mreq = !z80r_1_o.mreq_n;
wire        s_wr   = !z80r_1_o.wr_n;
wire        s_rom  = sa[15:14] == 2'b00;
wire        s_ram  = sa[15:11] == 5'b01000;
wire        s_lat  = sa[15:13] == 3'b011;            // 6000 / 6001
wire        s_ay0  = s_mreq && s_wr && sa[15:14] == 2'b10;
wire        s_ay1  = s_mreq && s_wr && sa[15:14] == 2'b11;

logic [7:0] s_di;
always_comb begin
    if (s_inta)     s_di = 8'hFF;
    else if (s_rom) s_di = rom1_d;
    else if (s_ram) s_di = pr_o[4].a_q;
    else if (s_lat) s_di = sa[0] ? latch1 : latch0;
    else            s_di = 8'hFF;
end

wire [23:0] s_rom_a = rom_base[2] + {10'd0, sa[13:0]};
assign rom1_a = s_rom_a[17:0];

assign z80r_1_i.reset_n = !reset;
assign z80r_1_i.ce      = sce;
assign z80r_1_i.wait_n  = 1'b1;
assign z80r_1_i.int_n   = !s_int;
assign z80r_1_i.nmi_n   = 1'b1;
assign z80r_1_i.di      = s_di;

assign ay8910_0_i.rst    = reset;
assign ay8910_0_i.ce     = ace;
assign ay8910_0_i.sel    = 1'b1;
assign ay8910_0_i.bdir   = s_ay0;
assign ay8910_0_i.bc2    = 1'b1;
assign ay8910_0_i.bc1    = s_ay0 && !sa[0];
assign ay8910_0_i.din    = z80r_1_o.dout;
assign ay8910_0_i.ioa_in = 8'hFF;
assign ay8910_0_i.iob_in = 8'hFF;
assign ay8910_0_i.ym     = 1'b0;

assign ay8910_1_i.rst    = reset;
assign ay8910_1_i.ce     = ace;
assign ay8910_1_i.sel    = 1'b1;
assign ay8910_1_i.bdir   = s_ay1;
assign ay8910_1_i.bc2    = 1'b1;
assign ay8910_1_i.bc1    = s_ay1 && !sa[0];
assign ay8910_1_i.din    = z80r_1_o.dout;
assign ay8910_1_i.ioa_in = 8'hFF;
assign ay8910_1_i.iob_in = 8'hFF;
assign ay8910_1_i.ym     = 1'b0;

// two AYs (legacy output, -12288..36864 each) summed, DC centred, / 4
wire signed [19:0] snd_sum = $signed({{2{ay8910_0_o.mix[17]}}, ay8910_0_o.mix}) +
                             $signed({{2{ay8910_1_o.mix[17]}}, ay8910_1_o.mix}) - 20'sd24576;
always_ff @(posedge clk) audio <= snd_sum[17:2];

//--------------------------------------------------------------------------- fg transparency table (char LUT == 15)

logic [255:0] fgt;
logic   [8:0] ti;                         // 0..255 = entry being read, 256 = done
always_ff @(posedge clk) begin
    if (cv_o.ph == 4'd6 && !ti[8]) begin  // rom2 = char LUT[ti] at ph 5
        fgt[ti[7:0]] <= rom2_d[3:0] == 4'hF;
        ti <= ti + 9'd1;
    end
    if (reset) ti <= 9'd0;
end

//--------------------------------------------------------------------------- video: scanner (items for the engine)

localparam logic [4:0] SC_IDLE = 5'd0, BG_A = 5'd1, BG_B = 5'd2, BG_C = 5'd3, BG_P0 = 5'd4, BG_P1 = 5'd5,
                       SP_A = 5'd6, SP_B = 5'd7, SP_C = 5'd8, SP_D = 5'd9, SP_E = 5'd10, SP_F = 5'd11,
                       SP_P0 = 5'd12, SP_P1 = 5'd13, FG_A = 5'd14, FG_B = 5'd15, FG_C = 5'd16, FG_P = 5'd17,
                       SC_EOL = 5'd18;
logic [4:0] sc;
logic [7:0] y;
logic [5:0] k;                            // bg tile 0..16 / sprite slot / fg column 0..31
logic [7:0] t_code, t_col, o0, o1, o2, o3;

// bg: 512 x 512 map, tile k covers screen x 16k - (scroll x & 15)
wire  [8:0] scx    = iti ? {scr_lo0[0], scr_lo1} : {scr_hi1[0], scr_lo1};
wire  [8:0] scy    = iti ? {scr_hi0[0], scr_hi1} : {scr_hi0[0], scr_lo0};
wire  [8:0] bmx    = scx + {k[4:0], 4'd0};
wire  [8:0] bmy    = scy + {1'b0, y};
wire  [9:0] bg_ca  = {bmx[8:4], bmy[8:4]};                     // code; colour at + 0x400
wire signed [10:0] bg_x = $signed({2'b00, k[4:0], 4'd0}) - $signed({7'd0, scx[3:0]});
wire        bg_fx  = t_col[5];
wire        bg_fy  = t_col[6];
wire  [3:0] bg_r   = bg_fy ? ~bmy[3:0] : bmy[3:0];

// sprites: vulgus slot k = sprite 31 - k (32); 1942iti 24 per line: 23..16 or 31..24 (line bit 7), then 15..0
wire  [7:0] sp_v   = y - 8'd1;
wire  [4:0] sp_last = sp_v[7] ? 5'd31 : 5'd23;
wire  [4:0] sp_idx = !iti ? 5'd31 - k[4:0] : (k < 6'd8 ? sp_last - k[4:0] : 5'd23 - k[4:0]);
wire  [5:0] sp_n   = iti ? 6'd24 : 6'd32;
wire  [8:0] sp_cd  = {o0[7], o1[5], o0[6:0]};
wire  [7:0] sp_o   = y - o2;                                    // line offset into the sprite
wire  [1:0] sp_vl  = o1[7:6];
wire        sp_in  = y >= o2 && (sp_vl == 2'd3 || (sp_vl == 2'd2 && sp_o < 8'd64) ||
                                 (sp_vl == 2'd1 && sp_o < 8'd32) || (sp_vl == 2'd0 && sp_o < 8'd16));
wire  [3:0] sp_msk = sp_vl == 2'd3 ? 4'hF : sp_vl == 2'd2 ? 4'h3 : sp_vl == 2'd1 ? 4'h1 : 4'h0;
wire  [8:0] sp_t   = {sp_cd[8:4], sp_cd[3:0] & ~sp_msk} + {5'd0, sp_o[7:4] & sp_msk};
wire signed [10:0] sp_x = $signed({3'b000, o3}) - $signed({2'b00, o1[4], 8'd0});

// fg: 32 columns of 8 x 8
wire  [9:0] fg_ca  = {y[7:3], k[4:0]};
wire  [5:0] fg_c   = t_col[5:0];

always_comb begin
    pr_i = '0;
    // work RAM e000-efff: A = main CPU, B = hiscore
    pr_i[0].a_addr = {4'd0, ma[11:0]};
    pr_i[0].a_d    = z80r_0_o.dout;
    pr_i[0].a_we   = m_mwr && sel_ram;
    pr_i[0].b_addr = {4'd0, hs_address[11:0]};
    pr_i[0].b_d    = hs_data_in;
    pr_i[0].b_we   = hs_write;
    // fg d000-d7ff
    pr_i[3].a_addr = {5'd0, ma[10:0]};
    pr_i[3].a_d    = z80r_0_o.dout;
    pr_i[3].a_we   = m_mwr && sel_fg;
    pr_i[3].b_addr = {5'd0, sc == FG_A ? {1'b0, fg_ca} : {1'b1, fg_ca}};
    // sound RAM 4000-47ff
    pr_i[4].a_addr = {5'd0, sa[10:0]};
    pr_i[4].a_d    = z80r_1_o.dout;
    pr_i[4].a_we   = s_mreq && s_wr && s_ram;
    // bg d800-dfff
    pr_i[5].a_addr = {5'd0, ma[10:0]};
    pr_i[5].a_d    = z80r_0_o.dout;
    pr_i[5].a_we   = m_mwr && sel_bg;
    pr_i[5].b_addr = {5'd0, sc == BG_A ? {1'b0, bg_ca} : {1'b1, bg_ca}};
    // sprites cc00-cc7f
    pr_i[7].a_addr = {9'd0, ma[6:0]};
    pr_i[7].a_d    = z80r_0_o.dout;
    pr_i[7].a_we   = m_mwr && sel_spr;
    pr_i[7].b_addr = {9'd0, sp_idx, sc == SP_A ? 2'd0 : sc == SP_B ? 2'd1 : sc == SP_C ? 2'd2 : 2'd3};
end

assign hs_data_out = pr_o[0].b_q;

// the item being pushed
capvid_pkg::item_t it_c;
capvid_pkg::raster_t r_c;
capvid_pkg::mode_t [7:0] md_c;
always_comb begin
    it_c = '0;
    case (sc)
        BG_P0, BG_P1: begin
            it_c.mode  = 3'd1;
            it_c.code  = {4'd0, t_col[7], t_code};
            it_c.row   = {1'b0, bg_r};
            it_c.col   = {1'b0, (sc == BG_P1) ^ bg_fx};
            it_c.flipx = bg_fx;
            it_c.x     = bg_x + (sc == BG_P1 ? 11'sd8 : 11'sd0);
            it_c.pal   = {2'd0, palbank, t_col[4:0]};
            it_c.layer = 3'd1;
        end
        SP_P0, SP_P1: begin
            it_c.mode    = 3'd2;
            it_c.code    = {4'd0, sp_t};
            it_c.row     = {1'b0, sp_o[3:0]};
            it_c.col     = {1'b0, sc == SP_P1};
            it_c.x       = sp_x + (sc == SP_P1 ? 11'sd8 : 11'sd0);
            it_c.pal     = {5'd0, o1[3:0]};
            it_c.layer   = 3'd2;
            it_c.tr_mask = 16'h8000;
        end
        default: begin                    // FG_P
            it_c.mode    = 3'd0;
            it_c.code    = {4'd0, t_col[7], t_code};
            it_c.row     = {2'b00, y[2:0]};
            it_c.x       = $signed({3'b000, k[4:0], 3'd0});
            it_c.pal     = {3'd0, fg_c};
            it_c.layer   = 3'd3;
            it_c.tr_mask = {12'd0, fgt[{fg_c, 2'd3}], fgt[{fg_c, 2'd2}], fgt[{fg_c, 2'd1}], fgt[{fg_c, 2'd0}]};
        end
    endcase
end

assign cv_i.it       = it_c;
assign cv_i.r        = r_c;
assign cv_i.modes    = md_c;
assign cv_i.flip     = flip_g;
assign cv_i.it_valid = sc == BG_P0 || sc == BG_P1 || sc == SP_P0 || sc == SP_P1 || sc == FG_P;
assign cv_i.it_eol   = sc == SC_EOL;

always_ff @(posedge clk) begin
    case (sc)
        SC_IDLE: if (cv_o.scan_go) begin
            y  <= cv_o.scan_y[7:0];
            k  <= 6'd0;
            sc <= BG_A;
        end
        BG_A: sc <= BG_B;                                         // code read
        BG_B: begin t_code <= pr_o[5].b_q; sc <= BG_C; end        // colour read
        BG_C: begin t_col  <= pr_o[5].b_q; sc <= BG_P0; end
        BG_P0: if (cv_o.it_ready) sc <= BG_P1;
        BG_P1: if (cv_o.it_ready) begin
            k  <= (k == 6'd16) ? 6'd0 : k + 6'd1;
            sc <= (k == 6'd16) ? SP_A : BG_A;
        end
        SP_A: sc <= SP_B;
        SP_B: begin o0 <= pr_o[7].b_q; sc <= SP_C; end
        SP_C: begin o1 <= pr_o[7].b_q; sc <= SP_D; end
        SP_D: begin o2 <= pr_o[7].b_q; sc <= SP_E; end
        SP_E: begin o3 <= pr_o[7].b_q; sc <= SP_F; end
        SP_F: if (sp_in) sc <= SP_P0;
              else begin
                  k  <= (k == sp_n - 6'd1) ? 6'd0 : k + 6'd1;
                  sc <= (k == sp_n - 6'd1) ? FG_A : SP_A;
              end
        SP_P0: if (cv_o.it_ready) sc <= SP_P1;
        SP_P1: if (cv_o.it_ready) begin
            k  <= (k == sp_n - 6'd1) ? 6'd0 : k + 6'd1;
            sc <= (k == sp_n - 6'd1) ? FG_A : SP_A;
        end
        FG_A: sc <= FG_B;
        FG_B: begin t_code <= pr_o[3].b_q; sc <= FG_C; end
        FG_C: begin t_col  <= pr_o[3].b_q; sc <= FG_P; end
        FG_P: if (cv_o.it_ready) begin
            k  <= k + 6'd1;
            sc <= (k == 6'd31) ? SC_EOL : FG_A;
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
    md_c[1].fmt    = capvid_pkg::FMT_T16X3;     // tiles: 3 x 0x4000
    md_c[1].base   = {1'b0, rom_base[6]};
    md_c[1].stride = 25'h04000;
    md_c[2].fmt    = capvid_pkg::FMT_S16X4;     // sprites: 2 x 0x8000
    md_c[2].base   = {1'b0, rom_base[8]};
    md_c[2].stride = 25'h08000;
end

//--------------------------------------------------------------------------- colour: lookup PROM -> RGB PROMs

// pix = {layer, pal, pen}: 1 bg {bank, colour}, 2 sprite colour, 3 fg colour
wire  [2:0] p_lay = cv_o.pix[15:13];
wire  [8:0] p_pal = cv_o.pix[12:4];
wire  [3:0] p_pen = cv_o.pix[3:0];
logic [11:0] lut_a;
always_comb begin
    case (p_lay)
        3'd1:    lut_a = P_TILE | {4'd0, p_pal[4:0], p_pen[2:0]};
        3'd2:    lut_a = P_SPR  | {4'd0, p_pal[3:0], p_pen};
        default: lut_a = P_CHR  | {4'd0, p_pal[5:0], p_pen[1:0]};
    endcase
end
logic [7:0] idx_c, idx_r;
always_comb begin
    case (p_lay)
        3'd1:    idx_c = {p_pal[6:5], 2'b00, rom2_d[3:0]};
        3'd2:    idx_c = {4'h1, rom2_d[3:0]};
        default: idx_c = {4'h2, rom2_d[3:0]};
    endcase
end

always_comb begin
    rom2_a = P_CHR | {4'd0, ti[7:0]};
    rom3_a = P_IRQ | {4'd0, vc_next[7:0]};
    case (cv_o.ph)
        4'd2: rom2_a = lut_a;
        4'd3: begin
            rom2_a = P_R | {4'd0, idx_c};
            rom3_a = P_G | {4'd0, idx_c};
        end
        4'd4: rom2_a = P_B | {4'd0, idx_r};
        default: ;
    endcase
end

function automatic logic [7:0] w4(input logic [3:0] v);
    w4 = (v[0] ? 8'h0E : 8'h00) + (v[1] ? 8'h1F : 8'h00) + (v[2] ? 8'h43 : 8'h00) + (v[3] ? 8'h8F : 8'h00);
endfunction

logic [3:0] cr, cg, cb;
logic       c_on;
always_ff @(posedge clk) begin
    if (cv_o.ph == 4'd3) begin
        idx_r <= idx_c;
        c_on  <= p_lay != 3'd0;
    end
    if (cv_o.ph == 4'd4) begin
        cr <= rom2_d[3:0];
        cg <= rom3_d[3:0];
    end
    if (cv_o.ph == 4'd5) cb <= rom2_d[3:0];
    if (cv_o.ce_pix) begin
        video_r      <= (c_on && !cv_o.pix_hb && !cv_o.pix_vb) ? w4(cr) : 8'd0;
        video_g      <= (c_on && !cv_o.pix_hb && !cv_o.pix_vb) ? w4(cg) : 8'd0;
        video_b      <= (c_on && !cv_o.pix_hb && !cv_o.pix_vb) ? w4(cb) : 8'd0;
        video_hblank <= cv_o.pix_hb;
        video_vblank <= cv_o.pix_vb;
        video_hs     <= cv_o.pix_hs;
        video_vs     <= cv_o.pix_vs;
    end
end

endmodule
