//============================================================================
//
//  gunsmoke_board.sv - Capcom Gun.Smoke board (CapcomZ80 variant 7)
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
//  Based on MAME capcom/gunsmoke.cpp (Paul Leaman, BSD-3-Clause)
//
//============================================================================

module gunsmoke_board
(
    input  logic        clk,
    input  logic        reset,
    input  logic        pause,
    input  logic [15:0][23:0] rom_base,

    input  logic [63:0] in_ports,

    output chip_pool_pkg::z80r_i_t      z80r_0_i,          // main Z80 (WAIT: sprite copy)
    input  chip_pool_pkg::z80r_o_t      z80r_0_o,
    output chip_pool_pkg::z80r_i_t      z80r_1_i,          // sound Z80
    input  chip_pool_pkg::z80r_o_t      z80r_1_o,
    output chip_pool_pkg::ym2203sv_i_t  ym2203_0_i,
    input  chip_pool_pkg::ym2203sv_o_t  ym2203_0_o,
    output chip_pool_pkg::ym2203sv_i_t  ym2203_1_i,
    input  chip_pool_pkg::ym2203sv_o_t  ym2203_1_o,

    output logic [17:0] rom0_a,
    input  logic  [7:0] rom0_d,
    output logic [17:0] rom1_a,
    input  logic  [7:0] rom1_d,
    output logic [11:0] rom2_a,
    input  logic  [7:0] rom2_d,
    output logic [11:0] rom3_a,
    input  logic  [7:0] rom3_d,

    output logic        dr_req,                            // DDR3 row client 1: tile map ROM
    output logic [24:0] dr_addr,
    input  logic        dr_gnt,
    input  logic        dr_rdy,
    input  logic [63:0] dr_q,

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

// PROM block offsets (ROM_START order: proms = R / G / B, text LUT, bg LUT lo / hi, sprite LUT lo / hi, ...)
localparam logic [11:0] P_R = 12'h000, P_G = 12'h100, P_B = 12'h200, P_CHR = 12'h300, P_BGL = 12'h400,
                        P_BGH = 12'h500, P_SPL = 12'h600, P_SPH = 12'h700;

//--------------------------------------------------------------------------- clocks

logic [4:0] cdiv;
always_ff @(posedge clk) cdiv <= reset ? 5'd0 : cdiv + 5'd1;
wire run = !pause;
wire mce = cdiv[3:0] == 4'd0 && run;      // 3 MHz
wire sce = cdiv[3:0] == 4'd8 && run;      // 3 MHz
wire yce = cdiv == 5'd4 && run;           // 1.5 MHz

//--------------------------------------------------------------------------- main CPU

wire [15:0] ma     = z80r_0_o.a;
wire        m_mreq = !z80r_0_o.mreq_n;
wire        m_wr   = !z80r_0_o.wr_n;
wire        m_inta = !z80r_0_o.m1_n && !z80r_0_o.iorq_n;
wire        m_mwr  = m_mreq && m_wr;

wire sel_rom = ma[15:14] != 2'b11;
wire sel_in  = ma[15:3]  == 13'h1800;     // c000-c007
wire sel_prt = ma >= 16'hC4C9 && ma <= 16'hC4CB;
wire sel_reg = ma[15:4]  == 12'hC80;      // c800-c80f
wire sel_vid = ma[15:11] == 5'b11010;     // d000-d7ff
wire sel_scr = ma[15:4]  == 12'hD80;      // d800-d80f
wire sel_ram = ma[15:12] == 4'hE;         // e000-efff
wire sel_spr = ma[15:12] == 4'hF;         // f000-ffff

logic [7:0] latch0, scx0, scx1, scy;
logic [1:0] bank;
logic [2:0] spr3bank;
logic       chon, objon, bgon, flip_g;

always_ff @(posedge clk) begin
    if (m_mwr && sel_reg && ma[3:0] == 4'h0) latch0 <= z80r_0_o.dout;
    if (m_mwr && sel_reg && ma[3:0] == 4'h4) begin
        bank   <= z80r_0_o.dout[3:2];
        flip_g <= z80r_0_o.dout[6];
        chon   <= z80r_0_o.dout[7];
    end
    if (m_mwr && sel_scr) begin
        case (ma[3:0])
            4'h0: scx0 <= z80r_0_o.dout;
            4'h1: scx1 <= z80r_0_o.dout;
            4'h2: scy  <= z80r_0_o.dout;
            4'h6: begin
                spr3bank <= z80r_0_o.dout[2:0];
                bgon     <= z80r_0_o.dout[4];
                objon    <= z80r_0_o.dout[5];
            end
            default: ;
        endcase
    end
    if (reset) begin
        latch0 <= 8'd0; scx0 <= 8'd0; scx1 <= 8'd0; scy <= 8'd0; bank <= 2'd0; spr3bank <= 3'd0;
        chon <= 1'b0; objon <= 1'b0; bgon <= 1'b0; flip_g <= 1'b0;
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
    if (m_inta)                         m_di = 8'hFF;
    else if (sel_rom)                   m_di = rom0_d;
    else if (sel_in)                    m_di = in_d;
    else if (sel_prt)                   m_di = (ma[1:0] == 2'b01) ? 8'hFF : 8'h00;    // c4c9 ff, c4ca / c4cb 00
    else if (sel_vid)                   m_di = pr_o[3].a_q;
    else if (sel_scr && ma[3:0] == 4'h0) m_di = scx0;
    else if (sel_scr && ma[3:0] == 4'h1) m_di = scx1;
    else if (sel_scr && ma[3:0] == 4'h2) m_di = scy;
    else if (sel_ram)                   m_di = pr_o[0].a_q;
    else if (sel_spr)                   m_di = pr_o[1].a_q;
    else                                m_di = 8'hFF;
end

// bank n = main ROM 0x8000 + 0x4000 n: n 0-1 in MAIN (0x8000-0xffff), n 2-3 in MAINB
wire [16:0] m_off = ma[15] ? 17'h08000 + {1'b0, bank, ma[13:0]} : {1'b0, ma};
wire [23:0] m_rom = m_off[16] ? rom_base[1] + {8'd0, m_off[15:0]} : rom_base[0] + {8'd0, m_off[15:0]};
assign rom0_a = m_rom[17:0];

// c806: f000-ffff -> buffer, the CPU held from the cycle's start until done
localparam logic [1:0] DMA_IDLE = 2'd0, DMA_RUN = 2'd1, DMA_DONE = 2'd2;
logic [1:0]  dma_st;
logic [11:0] dma_a, dma_wa;
logic        dma_wr;
wire         dma_req = m_mreq && z80r_0_o.rfsh_n && z80r_0_o.rd_n && ma == 16'hC806;
always_ff @(posedge clk) begin
    dma_wr <= 1'b0;
    case (dma_st)
        DMA_IDLE: if (dma_req) begin
            dma_st <= DMA_RUN;
            dma_a  <= 12'd0;
        end
        DMA_RUN: begin
            dma_wr <= 1'b1;
            dma_wa <= dma_a;
            dma_a  <= dma_a + 12'd1;
            if (dma_a == 12'hFFF) dma_st <= DMA_DONE;
        end
        default: if (!dma_req) dma_st <= DMA_IDLE;
    endcase
    if (reset) dma_st <= DMA_IDLE;
end
wire dma_busy = dma_st == DMA_RUN || dma_wr;

// main IRQ at vblank start (line 240), held until acknowledged
logic m_int;
wire  lstart = cv_o.ce_pix && cv_o.hc == 10'd0;
always_ff @(posedge clk) begin
    if (lstart && cv_o.vc == 9'd240) m_int <= 1'b1;
    if (m_inta || reset) m_int <= 1'b0;
end

assign z80r_0_i.reset_n = !reset;
assign z80r_0_i.ce      = mce;
assign z80r_0_i.wait_n  = !((dma_req && dma_st != DMA_DONE) || dma_busy);
assign z80r_0_i.int_n   = !m_int;
assign z80r_0_i.nmi_n   = 1'b1;
assign z80r_0_i.di      = m_di;

//--------------------------------------------------------------------------- sound CPU, YM2203s

wire [15:0] sa     = z80r_1_o.a;
wire        s_mreq = !z80r_1_o.mreq_n;
wire        s_wr   = !z80r_1_o.wr_n;
wire        s_inta = !z80r_1_o.m1_n && !z80r_1_o.iorq_n;
wire        s_rom  = !sa[15];
wire        s_ram  = sa[15:11] == 5'b11000;          // c000-c7ff
wire        s_lat  = sa[15:11] == 5'b11001;          // c800
wire        s_ym0  = s_mreq && s_wr && sa[15:13] == 3'b111 && !sa[1];
wire        s_ym1  = s_mreq && s_wr && sa[15:13] == 3'b111 && sa[1];

logic [7:0] s_di;
always_comb begin
    if (s_inta)     s_di = 8'hFF;
    else if (s_rom) s_di = rom1_d;
    else if (s_ram) s_di = pr_o[4].a_q;
    else if (s_lat) s_di = latch0;
    else            s_di = 8'hFF;
end

wire [23:0] s_rom_a = rom_base[2] + {9'd0, sa[14:0]};
assign rom1_a = s_rom_a[17:0];

// sound IRQ every 384 x 262 / 4 pixels (201216 clk)
logic [17:0] sirq_cnt;
logic        s_int;
always_ff @(posedge clk) begin
    if (run) sirq_cnt <= (sirq_cnt == 18'd201215) ? 18'd0 : sirq_cnt + 18'd1;
    if (run && sirq_cnt == 18'd201215) s_int <= 1'b1;
    if (s_inta) s_int <= 1'b0;
    if (reset) begin
        sirq_cnt <= 18'd0;
        s_int    <= 1'b0;
    end
end

assign z80r_1_i.reset_n = !reset;
assign z80r_1_i.ce      = sce;
assign z80r_1_i.wait_n  = 1'b1;
assign z80r_1_i.int_n   = !s_int;
assign z80r_1_i.nmi_n   = 1'b1;
assign z80r_1_i.di      = s_di;

assign ym2203_0_i.rst    = reset;
assign ym2203_0_i.ce     = yce;
assign ym2203_0_i.ic_n   = !reset;
assign ym2203_0_i.cs_n   = !s_ym0;
assign ym2203_0_i.we_n   = !s_ym0;
assign ym2203_0_i.rd_n   = 1'b1;
assign ym2203_0_i.a0     = sa[0];
assign ym2203_0_i.din    = z80r_1_o.dout;
assign ym2203_0_i.ioa_in = 8'hFF;
assign ym2203_0_i.iob_in = 8'hFF;

assign ym2203_1_i.rst    = reset;
assign ym2203_1_i.ce     = yce;
assign ym2203_1_i.ic_n   = !reset;
assign ym2203_1_i.cs_n   = !s_ym1;
assign ym2203_1_i.we_n   = !s_ym1;
assign ym2203_1_i.rd_n   = 1'b1;
assign ym2203_1_i.a0     = sa[0];
assign ym2203_1_i.din    = z80r_1_o.dout;
assign ym2203_1_i.ioa_in = 8'hFF;
assign ym2203_1_i.iob_in = 8'hFF;

// SSG 0.22 x 3, FM 0.14 per chip (7 / 32, 9 / 64), x 2, saturated
wire signed [20:0] ssg21 = {7'd0, ym2203_0_o.ssg_a} + {7'd0, ym2203_0_o.ssg_b} + {7'd0, ym2203_0_o.ssg_c}
                         + {7'd0, ym2203_1_o.ssg_a} + {7'd0, ym2203_1_o.ssg_b} + {7'd0, ym2203_1_o.ssg_c};
wire signed [20:0] fm21  = {{5{ym2203_0_o.fm[15]}}, ym2203_0_o.fm} + {{5{ym2203_1_o.fm[15]}}, ym2203_1_o.fm};
wire signed [24:0] mix25 = ssg21 * 25'sd14 + fm21 * 25'sd9;        // / 32 below: 0.4375 SSG, 0.28 FM
wire signed [20:0] mix21 = mix25[24:4];
always_ff @(posedge clk)
    audio <= (mix21 > 21'sd32767) ? 16'sh7FFF : (mix21 < -21'sd32768) ? 16'sh8000 : mix21[15:0];

//--------------------------------------------------------------------------- text transparency table (LUT == 15)

logic [127:0] fgt;
logic   [7:0] ti;                         // 0..127 = entry being read, 128 = done
always_ff @(posedge clk) begin
    if (cv_o.ph == 4'd6 && !ti[7]) begin  // rom2 = text LUT[ti] at ph 5
        fgt[ti[6:0]] <= rom2_d[3:0] == 4'hF;
        ti <= ti + 8'd1;
    end
    if (reset) ti <= 8'd0;
end

//--------------------------------------------------------------------------- video: scanner (items for the engine)

localparam logic [4:0] SC_IDLE = 5'd0, BG_REQ = 5'd1, BG_WT = 5'd2, BG_P = 5'd3,
                       SP_A = 5'd4, SP_B = 5'd5, SP_C = 5'd6, SP_D = 5'd7, SP_E = 5'd8, SP_F = 5'd9,
                       SP_P0 = 5'd10, SP_P1 = 5'd11, FG_A = 5'd12, FG_B = 5'd13, FG_C = 5'd14, FG_P = 5'd15,
                       SC_EOL = 5'd16, BG_GNT = 5'd17;
logic [4:0] sc;
logic [7:0] y;
logic [6:0] k;                            // bg tile 0..8 / sprite slot 0..127 / text column 0..31
logic [1:0] bq;                           // bg tile column 0..3
logic [7:0] t_code, t_col, o0, o1, o2, o3;
logic [7:0] b_code, b_attr;

// bg: map 65536 x 256, tile k covers screen x 32k - (scroll x & 31)
wire [15:0] scx    = {scx1, scx0};
wire [15:0] bmx    = scx + {7'd0, k[3:0], 5'd0};
wire  [7:0] bmy    = scy + y;
wire [24:0] map_a  = {1'b0, rom_base[9]} + {10'd0, bmx[15:5], bmy[7:5], 1'b0};
wire  [2:0] map_b  = map_a[2:0];
wire signed [10:0] bg_x = $signed({2'b00, k[3:0], 5'd0}) - $signed({6'd0, scx[4:0]});
wire        bg_fx  = b_attr[6];
wire        bg_fy  = b_attr[7];
wire  [4:0] bg_r   = bg_fy ? ~bmy[4:0] : bmy[4:0];

// sprites: slot k = sprite 127 - k (back to front), from the buffer
wire  [6:0] sp_n   = 7'd127 - k;
wire  [7:0] sp_o   = y - o2;
wire        sp_in  = objon && y >= o2 && sp_o < 8'd16;
wire  [3:0] sp_bk  = (o1[7:6] == 2'b11) ? 4'd3 + {1'b0, spr3bank} : {2'b00, o1[7:6]};
wire        sp_fy  = o1[4];
wire signed [10:0] sp_x = $signed({3'b000, o3}) - $signed({2'b00, o1[5], 8'd0});

// text: 32 columns of 8 x 8, code = v + attr[7:5] x 0x80
wire  [9:0] fg_ca  = {y[7:3], k[4:0]};
wire  [9:0] fg_cd  = {2'b00, t_code} + {t_col[7:5], 7'd0};
wire  [4:0] fg_c   = t_col[4:0];

always_comb begin
    pr_i = '0;
    // work RAM e000-efff: A = main CPU, B = hiscore
    pr_i[0].a_addr = {4'd0, ma[11:0]};
    pr_i[0].a_d    = z80r_0_o.dout;
    pr_i[0].a_we   = m_mwr && sel_ram;
    pr_i[0].b_addr = {4'd0, hs_address[11:0]};
    pr_i[0].b_d    = hs_data_in;
    pr_i[0].b_we   = hs_write;
    // sprite list f000-ffff: A = main CPU / copy reads
    pr_i[1].a_addr = {4'd0, dma_st == DMA_RUN ? dma_a : ma[11:0]};
    pr_i[1].a_d    = z80r_0_o.dout;
    pr_i[1].a_we   = m_mwr && sel_spr && dma_st != DMA_RUN;
    // sprite buffer: A = copy writes, B = scanner
    pr_i[2].a_addr = {4'd0, dma_wa};
    pr_i[2].a_d    = pr_o[1].a_q;
    pr_i[2].a_we   = dma_wr;
    pr_i[2].b_addr = {4'd0, sp_n, 3'd0, sc == SP_A ? 2'd0 : sc == SP_B ? 2'd1 : sc == SP_C ? 2'd2 : 2'd3};
    // text d000-d7ff
    pr_i[3].a_addr = {5'd0, ma[10:0]};
    pr_i[3].a_d    = z80r_0_o.dout;
    pr_i[3].a_we   = m_mwr && sel_vid;
    pr_i[3].b_addr = {5'd0, sc == FG_A ? {1'b0, fg_ca} : {1'b1, fg_ca}};
    // sound RAM c000-c7ff
    pr_i[4].a_addr = {5'd0, sa[10:0]};
    pr_i[4].a_d    = z80r_1_o.dout;
    pr_i[4].a_we   = s_mreq && s_wr && s_ram;
end

assign hs_data_out = pr_o[0].b_q;

// tile map reads (rom_rows: pulse req, hold the address until gnt, the row comes with rdy)
assign dr_req  = sc == BG_REQ;
assign dr_addr = map_a;

capvid_pkg::item_t it_c;
capvid_pkg::raster_t r_c;
capvid_pkg::mode_t [7:0] md_c;
always_comb begin
    it_c = '0;
    case (sc)
        BG_P: begin
            it_c.mode  = 3'd1;
            it_c.code  = {4'd0, b_attr[0], b_code};
            it_c.row   = bg_r;
            it_c.col   = bg_fx ? ~bq : bq;
            it_c.flipx = bg_fx;
            it_c.x     = bg_x + $signed({6'd0, bq, 3'd0});
            it_c.pal   = {5'd0, b_attr[5:2]};
            it_c.layer = 3'd1;
        end
        SP_P0, SP_P1: begin
            it_c.mode    = 3'd2;
            it_c.code    = {1'b0, sp_bk, o0};
            it_c.row     = {1'b0, sp_fy ? ~sp_o[3:0] : sp_o[3:0]};
            it_c.col     = {1'b0, sc == SP_P1};
            it_c.x       = sp_x + (sc == SP_P1 ? 11'sd8 : 11'sd0);
            it_c.pal     = {5'd0, o1[3:0]};
            it_c.layer   = 3'd2;
            it_c.tr_mask = 16'h0001;
        end
        default: begin                    // FG_P: text chars are stored mirrored in x and y
            it_c.mode    = 3'd0;
            it_c.code    = {3'd0, fg_cd};
            it_c.row     = {2'b00, ~y[2:0]};
            it_c.flipx   = 1'b1;
            it_c.x       = $signed({3'b000, k[4:0], 3'd0});
            it_c.pal     = {4'd0, fg_c};
            it_c.layer   = 3'd3;
            it_c.tr_mask = {12'd0, fgt[{fg_c, 2'd3}], fgt[{fg_c, 2'd2}], fgt[{fg_c, 2'd1}], fgt[{fg_c, 2'd0}]};
        end
    endcase
end

assign cv_i.it       = it_c;
assign cv_i.r        = r_c;
assign cv_i.modes    = md_c;
assign cv_i.flip     = flip_g;
assign cv_i.it_valid = sc == BG_P || sc == SP_P0 || sc == SP_P1 || sc == FG_P;
assign cv_i.it_eol   = sc == SC_EOL;

always_ff @(posedge clk) begin
    case (sc)
        SC_IDLE: if (cv_o.scan_go) begin
            y  <= cv_o.scan_y[7:0];
            k  <= 7'd0;
            sc <= bgon ? BG_REQ : SP_A;
        end
        BG_REQ: sc <= BG_GNT;                                     // req pulse
        BG_GNT: if (dr_gnt) sc <= BG_WT;
        BG_WT: if (dr_rdy) begin
            b_code <= dr_q[{map_b, 3'b000} +: 8];
            b_attr <= dr_q[{map_b + 3'd1, 3'b000} +: 8];
            bq     <= 2'd0;
            sc     <= BG_P;
        end
        BG_P: if (cv_o.it_ready) begin
            bq <= bq + 2'd1;
            if (bq == 2'd3) begin
                k  <= (k == 7'd8) ? 7'd0 : k + 7'd1;
                sc <= (k == 7'd8) ? SP_A : BG_REQ;
            end
        end
        SP_A: sc <= SP_B;
        SP_B: begin o0 <= pr_o[2].b_q; sc <= SP_C; end
        SP_C: begin o1 <= pr_o[2].b_q; sc <= SP_D; end
        SP_D: begin o2 <= pr_o[2].b_q; sc <= SP_E; end
        SP_E: begin o3 <= pr_o[2].b_q; sc <= SP_F; end
        SP_F: if (sp_in) sc <= SP_P0;
              else begin
                  k  <= (k == 7'd127) ? 7'd0 : k + 7'd1;
                  sc <= (k == 7'd127) ? (chon ? FG_A : SC_EOL) : SP_A;
              end
        SP_P0: if (cv_o.it_ready) sc <= SP_P1;
        SP_P1: if (cv_o.it_ready) begin
            k  <= (k == 7'd127) ? 7'd0 : k + 7'd1;
            sc <= (k == 7'd127) ? (chon ? FG_A : SC_EOL) : SP_A;
        end
        FG_A: sc <= FG_B;
        FG_B: begin t_code <= pr_o[3].b_q; sc <= FG_C; end
        FG_C: begin t_col  <= pr_o[3].b_q; sc <= FG_P; end
        FG_P: if (cv_o.it_ready) begin
            k  <= k + 7'd1;
            sc <= (k == 7'd31) ? SC_EOL : FG_A;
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
    md_c[0].fmt    = capvid_pkg::FMT_C8X2;      // text chars
    md_c[0].base   = {1'b0, rom_base[5]};
    md_c[1].fmt    = capvid_pkg::FMT_T32X4;     // 32 x 32 tiles: 2 x 0x20000
    md_c[1].base   = {1'b0, rom_base[6]};
    md_c[1].stride = 25'h20000;
    md_c[2].fmt    = capvid_pkg::FMT_S16X4;     // sprites: 2 x 0x20000
    md_c[2].base   = {1'b0, rom_base[8]};
    md_c[2].stride = 25'h20000;
end

//--------------------------------------------------------------------------- colour: LUT PROMs -> RGB PROMs

wire  [2:0] p_lay = cv_o.pix[15:13];
wire  [8:0] p_pal = cv_o.pix[12:4];
wire  [3:0] p_pen = cv_o.pix[3:0];
logic [11:0] lo_a, hi_a;
logic  [7:0] idx_c, idx_r;
always_comb begin
    case (p_lay)
        3'd1: begin lo_a = P_BGL | {4'd0, p_pal[3:0], p_pen}; hi_a = P_BGH | {4'd0, p_pal[3:0], p_pen}; end
        3'd2: begin lo_a = P_SPL | {4'd0, p_pal[3:0], p_pen}; hi_a = P_SPH | {4'd0, p_pal[3:0], p_pen}; end
        default: begin lo_a = P_CHR | {4'd0, 1'b0, p_pal[4:0], p_pen[1:0]}; hi_a = lo_a; end
    endcase
    case (p_lay)
        3'd1:    idx_c = {2'b00, rom3_d[1:0], rom2_d[3:0]};
        3'd2:    idx_c = {1'b1, rom3_d[2:0], rom2_d[3:0]};
        default: idx_c = {4'h4, rom2_d[3:0]};
    endcase
end

always_comb begin
    rom2_a = P_CHR | {5'd0, ti[6:0]};
    rom3_a = hi_a;
    case (cv_o.ph)
        4'd2: begin
            rom2_a = lo_a;
            rom3_a = hi_a;
        end
        4'd3: begin
            rom2_a = P_R | {4'd0, idx_c};
            rom3_a = P_G | {4'd0, idx_c};
        end
        4'd4: rom2_a = P_B | {4'd0, idx_r};
        default: ;
    endcase
end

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
        video_r      <= (c_on && !cv_o.pix_hb && !cv_o.pix_vb) ? {cr, cr} : 8'd0;
        video_g      <= (c_on && !cv_o.pix_hb && !cv_o.pix_vb) ? {cg, cg} : 8'd0;
        video_b      <= (c_on && !cv_o.pix_hb && !cv_o.pix_vb) ? {cb, cb} : 8'd0;
        video_hblank <= cv_o.pix_hb;
        video_vblank <= cv_o.pix_vb;
        video_hs     <= cv_o.pix_hs;
        video_vs     <= cv_o.pix_vs;
    end
end

endmodule
