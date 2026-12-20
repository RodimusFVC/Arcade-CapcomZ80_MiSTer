//============================================================================
//
//  exedexes_board.sv - Capcom Exed Exes board (CapcomZ80 variant 5)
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
//  Based on MAME capcom/exedexes.cpp (Richard Davies, BSD-3-Clause)
//
//============================================================================

module exedexes_board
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
    output chip_pool_pkg::ay8910_i_t    ay8910_0_i,
    input  chip_pool_pkg::ay8910_o_t    ay8910_0_o,
    output chip_pool_pkg::sn76489_i_t   sn76489_0_i,
    input  chip_pool_pkg::sn76489_o_t   sn76489_0_o,
    output chip_pool_pkg::sn76489_i_t   sn76489_1_i,
    input  chip_pool_pkg::sn76489_o_t   sn76489_1_o,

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

// PROM block offsets (ROM_START order: irqprom, proms = R / G / B, text LUT, 32 x 32 LUT, 16 x 16 LUT, sprite LUT,
// sprite bank)
localparam logic [11:0] P_IRQ = 12'h000, P_R = 12'h100, P_G = 12'h200, P_B = 12'h300, P_CHR = 12'h400,
                        P_T32 = 12'h500, P_T16 = 12'h600, P_SPL = 12'h700, P_SPH = 12'h800;

//--------------------------------------------------------------------------- clocks

logic [4:0] cdiv;
always_ff @(posedge clk) cdiv <= reset ? 5'd0 : cdiv + 5'd1;
wire run = !pause;
wire mce = cdiv[3:0] == 4'd0 && run;      // 3 MHz
wire sce = cdiv[3:0] == 4'd8 && run;      // 3 MHz
wire ace = cdiv == 5'd4 && run;           // 1.5 MHz
wire nce = cdiv[3:0] == 4'd12 && run;     // 3 MHz (SN76489A)

//--------------------------------------------------------------------------- main CPU

wire [15:0] ma     = z80r_0_o.a;
wire        m_mreq = !z80r_0_o.mreq_n;
wire        m_wr   = !z80r_0_o.wr_n;
wire        m_inta = !z80r_0_o.m1_n && !z80r_0_o.iorq_n;
wire        m_mwr  = m_mreq && m_wr;

wire sel_rom = ma[15:14] != 2'b11;
wire sel_in  = ma[15:3]  == 13'h1800;     // c000-c007
wire sel_reg = ma[15:4]  == 12'hC80;      // c800-c80f
wire sel_vid = ma[15:11] == 5'b11010;     // d000-d7ff
wire sel_scr = ma[15:4]  == 12'hD80;      // d800-d80f
wire sel_ram = ma[15:12] == 4'hE;         // e000-efff
wire sel_spr = ma[15:12] == 4'hF;         // f000-ffff

logic [7:0] latch0, fsx0, fsx1, fsy0, fsy1, bsx0, bsx1;
logic       chon, sc1on, sc2on, objon;

always_ff @(posedge clk) begin
    if (m_mwr && sel_reg && ma[3:0] == 4'h0) latch0 <= z80r_0_o.dout;
    if (m_mwr && sel_reg && ma[3:0] == 4'h4) chon <= z80r_0_o.dout[7];
    if (m_mwr && sel_scr) begin
        case (ma[3:0])
            4'h0: fsx0 <= z80r_0_o.dout;
            4'h1: fsx1 <= z80r_0_o.dout;
            4'h2: fsy0 <= z80r_0_o.dout;
            4'h3: fsy1 <= z80r_0_o.dout;
            4'h4: bsx0 <= z80r_0_o.dout;
            4'h5: bsx1 <= z80r_0_o.dout;
            4'h7: begin
                sc2on <= z80r_0_o.dout[4];
                sc1on <= z80r_0_o.dout[5];
                objon <= z80r_0_o.dout[6];
            end
            default: ;
        endcase
    end
    if (reset) begin
        latch0 <= 8'd0; fsx0 <= 8'd0; fsx1 <= 8'd0; fsy0 <= 8'd0; fsy1 <= 8'd0; bsx0 <= 8'd0; bsx1 <= 8'd0;
        chon <= 1'b0; sc1on <= 1'b0; sc2on <= 1'b0; objon <= 1'b0;
    end
end

logic [7:0] in_d;
always_comb begin
    case (ma[2:0])
        3'd0:    in_d = in_ports[7:0];        // SYSTEM
        3'd1:    in_d = in_ports[15:8];       // P1
        3'd2:    in_d = in_ports[23:16];      // P2
        3'd3:    in_d = in_ports[31:24];      // DSW0
        3'd4:    in_d = in_ports[39:32];      // DSW1
        default: in_d = 8'hFF;
    endcase
end

logic       m_int, s_int;
logic [1:0] m_vec;
logic [7:0] m_di;
always_comb begin
    if (m_inta)       m_di = {3'b110, m_vec, 3'b111};
    else if (sel_rom) m_di = rom0_d;
    else if (sel_in)  m_di = in_d;
    else if (sel_vid) m_di = pr_o[3].a_q;
    else if (sel_ram) m_di = pr_o[0].a_q;
    else if (sel_spr) m_di = pr_o[1].a_q;
    else              m_di = 8'hFF;
end

wire [23:0] m_rom = rom_base[0] + {8'd0, ma};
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

assign z80r_0_i.reset_n = !reset;
assign z80r_0_i.ce      = mce;
assign z80r_0_i.wait_n  = !((dma_req && dma_st != DMA_DONE) || dma_busy);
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

//--------------------------------------------------------------------------- sound CPU, AY, SN76489As

wire [15:0] sa     = z80r_1_o.a;
wire        s_mreq = !z80r_1_o.mreq_n;
wire        s_wr   = !z80r_1_o.wr_n;
wire        s_rom  = sa[15:14] == 2'b00;
wire        s_ram  = sa[15:11] == 5'b01000;
wire        s_lat  = sa[15:13] == 3'b011;            // 6000
wire        s_dev  = s_mreq && s_wr && sa[15:14] == 2'b10;
wire        s_ay   = s_dev && !sa[1];
wire        s_sn0  = s_dev && sa[1:0] == 2'b10;
wire        s_sn1  = s_dev && sa[1:0] == 2'b11;

logic [7:0] s_di;
always_comb begin
    if (s_inta)     s_di = 8'hFF;
    else if (s_rom) s_di = rom1_d;
    else if (s_ram) s_di = pr_o[4].a_q;
    else if (s_lat) s_di = latch0;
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
assign ay8910_0_i.bdir   = s_ay;
assign ay8910_0_i.bc2    = 1'b1;
assign ay8910_0_i.bc1    = s_ay && !sa[0];
assign ay8910_0_i.din    = z80r_1_o.dout;
assign ay8910_0_i.ioa_in = 8'hFF;
assign ay8910_0_i.iob_in = 8'hFF;
assign ay8910_0_i.ym     = 1'b0;

assign sn76489_0_i.rst  = reset;
assign sn76489_0_i.ce   = nce;
assign sn76489_0_i.wr_n = !s_sn0;
assign sn76489_0_i.cs_n = !s_sn0;
assign sn76489_0_i.din  = z80r_1_o.dout;

assign sn76489_1_i.rst  = reset;
assign sn76489_1_i.ce   = nce;
assign sn76489_1_i.wr_n = !s_sn1;
assign sn76489_1_i.cs_n = !s_sn1;
assign sn76489_1_i.din  = z80r_1_o.dout;

// AY 0.10, SN 0.36 each (the board's routes), x 2: AY mix x 13 / 64, SN (0..1020 = 1.0) x 23, saturated (DC: the top level)
wire signed [21:0] ay22  = $signed({{4{ay8910_0_o.mix[17]}}, ay8910_0_o.mix});
wire signed [21:0] sn22  = $signed({11'd0, sn76489_0_o.sound}) + $signed({11'd0, sn76489_1_o.sound});
wire signed [21:0] mix22 = ((ay22 * 22'sd13) >>> 6) + sn22 * 22'sd23 - 22'sd23460;
always_ff @(posedge clk)
    audio <= (mix22 > 22'sd32767) ? 16'sh7FFF : (mix22 < -22'sd32768) ? 16'sh8000 : mix22[15:0];

//--------------------------------------------------------------------------- text transparency table (LUT == 15)

logic [255:0] fgt;
logic   [8:0] ti;
always_ff @(posedge clk) begin
    if (cv_o.ph == 4'd6 && !ti[8]) begin  // rom2 = text LUT[ti] at ph 5
        fgt[ti[7:0]] <= rom2_d[3:0] == 4'hF;
        ti <= ti + 9'd1;
    end
    if (reset) ti <= 9'd0;
end

//--------------------------------------------------------------------------- tile map reads: 2-row cache over DDR3 row client 1

logic [24:0] mr_addr;                     // byte wanted (set by the scanner)
logic [21:0] rc_tag0, rc_tag1;
logic [63:0] rc_row0, rc_row1;
logic        rc_v0, rc_v1, rc_nx;
wire         rc_h0 = rc_v0 && rc_tag0 == mr_addr[24:3];
wire         rc_h1 = rc_v1 && rc_tag1 == mr_addr[24:3];
wire  [63:0] rc_q  = rc_h0 ? rc_row0 : rc_row1;
wire   [7:0] mr_byte = rc_q[{mr_addr[2:0], 3'b000} +: 8];
assign dr_addr = mr_addr;

//--------------------------------------------------------------------------- video: scanner (items for the engine)

localparam logic [4:0] SC_IDLE = 5'd0, MR_CHK = 5'd1, MR_REQ = 5'd2, MR_GNT = 5'd3, MR_WT = 5'd4,
                       B_ATT = 5'd5, B_COL = 5'd6, B_P = 5'd7,
                       S_A = 5'd8, S_B = 5'd9, S_C = 5'd10, S_D = 5'd11, S_E = 5'd12, S_F = 5'd13, S_P0 = 5'd14,
                       S_P1 = 5'd15, F_CODE = 5'd16, F_P0 = 5'd17, F_P1 = 5'd18,
                       T_A = 5'd19, T_B = 5'd20, T_C = 5'd21, T_P = 5'd22, SC_EOL = 5'd23, PH_NEXT = 5'd24,
                       F_ADDR = 5'd25, B_ADDR = 5'd26;
localparam logic [2:0] PH_BG = 3'd0, PH_SPB = 3'd1, PH_FG = 3'd2, PH_SPF = 3'd3, PH_TX = 3'd4, PH_END = 3'd5;
logic [4:0] sc, mr_ret;
logic [2:0] phs;
logic [7:0] y;
logic [6:0] k;
logic [1:0] bq;
logic [7:0] b_attr, b_col, f_code, t_code, t_col, o0, o1, o2, o3;

// 32 x 32 layer: tile k covers screen x 32k - (scroll & 31); map index (col & 7) | row << 3 | (col >> 3) << 7
wire [10:0] bsx    = {bsx1[2:0], bsx0};
wire [10:0] bmx    = bsx + {2'd0, k[3:0], 5'd0};
wire [14:0] b_ia   = 15'h4000 + {5'd0, bmx[10:8], 1'b0, y[7:5], bmx[7:5]};
wire signed [10:0] b_x = $signed({2'b00, k[3:0], 5'd0}) - $signed({6'd0, bsx[4:0]});
wire        b_fx   = b_attr[6];
wire        b_fy   = b_attr[7];
wire  [4:0] b_r    = b_fy ? ~y[4:0] : y[4:0];

// 16 x 16 layer: map index (col & 15) | (row & 15) << 4 | (col >> 4) << 8 | (row >> 4) << 11
wire [10:0] fsx    = {fsx1[2:0], fsx0};
wire [10:0] fsy    = {fsy1[2:0], fsy0};
wire [10:0] fmx    = fsx + {2'd0, k[4:0], 4'd0};
wire [10:0] fmy    = fsy + {3'd0, y};
wire [13:0] f_ia   = {fmy[10:8], fmx[10:8], fmy[7:4], fmx[7:4]};
wire signed [10:0] f_x = $signed({2'b00, k[4:0], 4'd0}) - $signed({7'd0, fsx[3:0]});

// sprites from the buffer: behind pass = sprite 127 - k, front pass = sprite k
wire  [6:0] sp_n   = (phs == PH_SPB) ? 7'd127 - k : k;
wire  [7:0] sp_o   = y - o2;
wire        sp_in  = objon && y >= o2 && sp_o < 8'd16 && (o1[6] == (phs == PH_SPB));
wire        sp_fx  = o1[4];
wire        sp_fy  = o1[5];
wire signed [10:0] sp_x = $signed({3'b000, o3}) - $signed({2'b00, o1[7], 8'd0});

// text
wire  [9:0] t_ca   = {y[7:3], k[4:0]};
wire  [5:0] t_c    = t_col[5:0];

always_comb begin
    pr_i = '0;
    pr_i[0].a_addr = {4'd0, ma[11:0]};
    pr_i[0].a_d    = z80r_0_o.dout;
    pr_i[0].a_we   = m_mwr && sel_ram;
    pr_i[0].b_addr = {4'd0, hs_address[11:0]};
    pr_i[0].b_d    = hs_data_in;
    pr_i[0].b_we   = hs_write;
    pr_i[1].a_addr = {4'd0, dma_st == DMA_RUN ? dma_a : ma[11:0]};
    pr_i[1].a_d    = z80r_0_o.dout;
    pr_i[1].a_we   = m_mwr && sel_spr && dma_st != DMA_RUN;
    pr_i[2].a_addr = {4'd0, dma_wa};
    pr_i[2].a_d    = pr_o[1].a_q;
    pr_i[2].a_we   = dma_wr;
    pr_i[2].b_addr = {4'd0, sp_n, 3'd0, sc == S_A ? 2'd0 : sc == S_B ? 2'd1 : sc == S_C ? 2'd2 : 2'd3};
    pr_i[3].a_addr = {5'd0, ma[10:0]};
    pr_i[3].a_d    = z80r_0_o.dout;
    pr_i[3].a_we   = m_mwr && sel_vid;
    pr_i[3].b_addr = {5'd0, sc == T_A ? {1'b0, t_ca} : {1'b1, t_ca}};
    pr_i[4].a_addr = {5'd0, sa[10:0]};
    pr_i[4].a_d    = z80r_1_o.dout;
    pr_i[4].a_we   = s_mreq && s_wr && s_ram;
end

assign hs_data_out = pr_o[0].b_q;

capvid_pkg::item_t it_c;
capvid_pkg::raster_t r_c;
capvid_pkg::mode_t [7:0] md_c;
always_comb begin
    it_c = '0;
    case (sc)
        B_P: begin
            it_c.mode  = 3'd1;
            it_c.code  = {7'd0, b_attr[5:0]};
            it_c.row   = b_r;
            it_c.col   = b_fx ? ~bq : bq;
            it_c.flipx = b_fx;
            it_c.x     = b_x + $signed({6'd0, bq, 3'd0});
            it_c.pal   = {3'd0, b_col[5:0]};
            it_c.layer = 3'd1;
        end
        F_P0, F_P1: begin
            it_c.mode    = 3'd2;
            it_c.code    = {5'd0, f_code};
            it_c.row     = {1'b0, fmy[3:0]};
            it_c.col     = {1'b0, sc == F_P1};
            it_c.x       = f_x + (sc == F_P1 ? 11'sd8 : 11'sd0);
            it_c.layer   = 3'd2;
            it_c.tr_mask = 16'h0001;
        end
        S_P0, S_P1: begin
            it_c.mode    = 3'd3;
            it_c.code    = {5'd0, o0};
            it_c.row     = {1'b0, sp_fy ? ~sp_o[3:0] : sp_o[3:0]};
            it_c.col     = {1'b0, (sc == S_P1) ^ sp_fx};
            it_c.flipx   = sp_fx;
            it_c.x       = sp_x + (sc == S_P1 ? 11'sd8 : 11'sd0);
            it_c.pal     = {5'd0, o1[3:0]};
            it_c.layer   = 3'd3;
            it_c.tr_mask = 16'h0001;
        end
        default: begin                    // T_P
            it_c.mode    = 3'd0;
            it_c.code    = {4'd0, t_col[7], t_code};
            it_c.row     = {2'b00, y[2:0]};
            it_c.x       = $signed({3'b000, k[4:0], 3'd0});
            it_c.pal     = {3'd0, t_c};
            it_c.layer   = 3'd4;
            it_c.tr_mask = {12'd0, fgt[{t_c, 2'd3}], fgt[{t_c, 2'd2}], fgt[{t_c, 2'd1}], fgt[{t_c, 2'd0}]};
        end
    endcase
end

assign cv_i.it       = it_c;
assign cv_i.r        = r_c;
assign cv_i.modes    = md_c;
assign cv_i.flip     = 1'b0;
assign cv_i.it_valid = sc == B_P || sc == F_P0 || sc == F_P1 || sc == S_P0 || sc == S_P1 || sc == T_P;
assign cv_i.it_eol   = sc == SC_EOL;
assign dr_req        = sc == MR_REQ;

// next phase's first state (k = 0)
function automatic logic [4:0] ph_first(input logic [2:0] p, input logic sc1, input logic sc2, input logic ch);
    case (p)
        PH_BG:   ph_first = sc2 ? MR_CHK : PH_NEXT;
        PH_SPB:  ph_first = S_A;
        PH_FG:   ph_first = sc1 ? MR_CHK : PH_NEXT;
        PH_SPF:  ph_first = S_A;
        PH_TX:   ph_first = ch ? T_A : PH_NEXT;
        default: ph_first = SC_EOL;
    endcase
endfunction

always_ff @(posedge clk) begin
    case (sc)
        SC_IDLE: if (cv_o.scan_go) begin
            y      <= cv_o.scan_y[7:0];
            k      <= 7'd0;
            phs    <= PH_BG;
            sc     <= PH_NEXT;
        end
        PH_NEXT: begin                                            // enter phase phs (k = 0) or skip it
            sc <= ph_first(phs, sc1on, sc2on, chon);
            if (ph_first(phs, sc1on, sc2on, chon) == PH_NEXT) phs <= phs + 3'd1;
            if (phs == PH_BG) begin
                mr_addr <= {1'b0, rom_base[9]} + {10'd0, b_ia};
                mr_ret  <= B_ATT;
            end
            if (phs == PH_FG) begin
                mr_addr <= {1'b0, rom_base[9]} + {11'd0, f_ia};
                mr_ret  <= F_CODE;
            end
        end
        // DDR3 byte read: hit = this clk; miss = fetch the row into the older entry
        MR_CHK: if (rc_h0 || rc_h1) sc <= mr_ret; else sc <= MR_REQ;
        MR_REQ: sc <= MR_GNT;
        MR_GNT: if (dr_gnt) sc <= MR_WT;
        MR_WT: if (dr_rdy) begin
            if (rc_nx) begin rc_tag1 <= mr_addr[24:3]; rc_row1 <= dr_q; rc_v1 <= 1'b1; end
            else       begin rc_tag0 <= mr_addr[24:3]; rc_row0 <= dr_q; rc_v0 <= 1'b1; end
            rc_nx <= !rc_nx;
            sc    <= MR_CHK;
        end
        B_ATT: begin
            b_attr  <= mr_byte;
            mr_addr <= mr_addr + 25'd64;
            mr_ret  <= B_COL;
            sc      <= MR_CHK;
        end
        B_COL: begin
            b_col <= mr_byte;
            bq    <= 2'd0;
            sc    <= B_P;
        end
        B_P: if (cv_o.it_ready) begin
            bq <= bq + 2'd1;
            if (bq == 2'd3) begin
                if (k == 7'd8) begin
                    k   <= 7'd0;
                    phs <= PH_SPB;
                    sc  <= PH_NEXT;
                end else begin
                    k  <= k + 7'd1;
                    sc <= B_ADDR;
                end
            end
        end
        F_CODE: begin
            f_code <= mr_byte;
            sc     <= F_P0;
        end
        F_P0: if (cv_o.it_ready) sc <= F_P1;
        F_P1: if (cv_o.it_ready) begin
            if (k == 7'd16) begin
                k   <= 7'd0;
                phs <= PH_SPF;
                sc  <= PH_NEXT;
            end else begin
                k  <= k + 7'd1;
                sc <= F_ADDR;
            end
        end
        F_ADDR: begin                                             // the next tile's map address (k updated)
            mr_addr <= {1'b0, rom_base[9]} + {11'd0, f_ia};
            mr_ret  <= F_CODE;
            sc      <= MR_CHK;
        end
        B_ADDR: begin
            mr_addr <= {1'b0, rom_base[9]} + {10'd0, b_ia};
            mr_ret  <= B_ATT;
            sc      <= MR_CHK;
        end
        S_A: sc <= S_B;
        S_B: begin o0 <= pr_o[2].b_q; sc <= S_C; end
        S_C: begin o1 <= pr_o[2].b_q; sc <= S_D; end
        S_D: begin o2 <= pr_o[2].b_q; sc <= S_E; end
        S_E: begin o3 <= pr_o[2].b_q; sc <= S_F; end
        S_F: if (sp_in) sc <= S_P0;
             else if (k == 7'd127) begin
                 k   <= 7'd0;
                 phs <= phs + 3'd1;
                 sc  <= PH_NEXT;
             end else begin
                 k  <= k + 7'd1;
                 sc <= S_A;
             end
        S_P0: if (cv_o.it_ready) sc <= S_P1;
        S_P1: if (cv_o.it_ready) begin
            if (k == 7'd127) begin
                k   <= 7'd0;
                phs <= phs + 3'd1;
                sc  <= PH_NEXT;
            end else begin
                k  <= k + 7'd1;
                sc <= S_A;
            end
        end
        T_A: sc <= T_B;
        T_B: begin t_code <= pr_o[3].b_q; sc <= T_C; end
        T_C: begin t_col  <= pr_o[3].b_q; sc <= T_P; end
        T_P: if (cv_o.it_ready) begin
            k  <= k + 7'd1;
            sc <= (k == 7'd31) ? SC_EOL : T_A;
        end
        default: sc <= SC_IDLE;                                   // SC_EOL
    endcase
    if (reset) begin
        sc    <= SC_IDLE;
        rc_v0 <= 1'b0;
        rc_v1 <= 1'b0;
        rc_nx <= 1'b0;
    end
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
    md_c[1].fmt    = capvid_pkg::FMT_T32X2;     // 32 x 32 tiles
    md_c[1].base   = {1'b0, rom_base[6]};
    md_c[2].fmt    = capvid_pkg::FMT_S16X4;     // 16 x 16 tiles: 2 x 0x4000
    md_c[2].base   = {1'b0, rom_base[7]};
    md_c[2].stride = 25'h04000;
    md_c[3].fmt    = capvid_pkg::FMT_S16X4;     // sprites: 2 x 0x4000
    md_c[3].base   = {1'b0, rom_base[8]};
    md_c[3].stride = 25'h04000;
end

//--------------------------------------------------------------------------- colour: LUT PROMs -> RGB PROMs

wire  [2:0] p_lay = cv_o.pix[15:13];
wire  [8:0] p_pal = cv_o.pix[12:4];
wire  [3:0] p_pen = cv_o.pix[3:0];
logic [11:0] lo_a, hi_a;
logic  [7:0] idx_c, idx_r;
always_comb begin
    hi_a = P_SPH | {4'd0, p_pal[3:0], p_pen};
    case (p_lay)
        3'd1:    lo_a = P_T32 | {4'd0, p_pal[5:0], p_pen[1:0]};
        3'd2:    lo_a = P_T16 | {8'd0, p_pen};
        3'd3:    lo_a = P_SPL | {4'd0, p_pal[3:0], p_pen};
        3'd4:    lo_a = P_CHR | {4'd0, p_pal[5:0], p_pen[1:0]};
        default: lo_a = P_CHR;                                     // nothing drawn: pen 0 = text LUT[0]
    endcase
    case (p_lay)
        3'd1:    idx_c = {4'h0, rom2_d[3:0]};
        3'd2:    idx_c = {4'h4, rom2_d[3:0]};
        3'd3:    idx_c = {rom3_d[3:0] | 4'h8, rom2_d[3:0]};
        default: idx_c = {4'hC, rom2_d[3:0]};
    endcase
end

always_comb begin
    rom2_a = P_CHR | {4'd0, ti[7:0]};
    rom3_a = P_IRQ | {4'd0, vc_next[7:0]};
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
always_ff @(posedge clk) begin
    if (cv_o.ph == 4'd3) idx_r <= idx_c;
    if (cv_o.ph == 4'd4) begin
        cr <= rom2_d[3:0];
        cg <= rom3_d[3:0];
    end
    if (cv_o.ph == 4'd5) cb <= rom2_d[3:0];
    if (cv_o.ce_pix) begin
        video_r      <= (!cv_o.pix_hb && !cv_o.pix_vb) ? {cr, cr} : 8'd0;
        video_g      <= (!cv_o.pix_hb && !cv_o.pix_vb) ? {cg, cg} : 8'd0;
        video_b      <= (!cv_o.pix_hb && !cv_o.pix_vb) ? {cb, cb} : 8'd0;
        video_hblank <= cv_o.pix_hb;
        video_vblank <= cv_o.pix_vb;
        video_hs     <= cv_o.pix_hs;
        video_vs     <= cv_o.pix_vs;
    end
end

endmodule
