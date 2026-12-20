//============================================================================
//
//  c1943_board.sv - Capcom 1943 board (CapcomZ80 variants 17 mcu, 18 bootleg)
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
//  Based on MAME capcom/1943.cpp, capcom/1943_v.cpp (Paul Leaman, BSD-3-Clause)
//
//============================================================================

module c1943_board
(
    input  logic        clk,
    input  logic        reset,
    input  logic        pause,
    input  logic  [7:0] variant,
    input  logic [15:0][23:0] rom_base,

    input  logic [63:0] in_ports,

    output chip_pool_pkg::z80r_i_t      z80r_0_i,          // main Z80 (WAIT: bank cache, sprite copy)
    input  chip_pool_pkg::z80r_o_t      z80r_0_o,
    output chip_pool_pkg::z80r_i_t      z80r_1_i,          // sound Z80
    input  chip_pool_pkg::z80r_o_t      z80r_1_o,
    output chip_pool_pkg::mcs51_i_t     mcs51_0_i,         // i8751 (variant 17)
    input  chip_pool_pkg::mcs51_o_t     mcs51_0_o,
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

    output logic        bk_req,                            // DDR3 row client 1: banked main ROM
    output logic [24:0] bk_addr,
    input  logic        bk_gnt,
    input  logic        bk_rdy,
    output logic        mp_req,                            // DDR3 row client 2: tile maps
    output logic [24:0] mp_addr,
    input  logic        mp_gnt,
    input  logic        mp_rdy,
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
    input  logic        hs_access,         // hiscore access in progress: d000-d7ff entries take B3 port B

    output ram_pool_pkg::pram_i_t [8:0] pr_i,
    input  ram_pool_pkg::pram_o_t [8:0] pr_o
);

wire v_mcu = variant == 8'd17;

//--------------------------------------------------------------------------- clocks, boot

logic [4:0] cdiv;
always_ff @(posedge clk) cdiv <= reset ? 5'd0 : cdiv + 5'd1;
wire run = !pause;
wire mce = cdiv[2:0] == 3'd4 && run;      // 6 MHz
wire sce = cdiv[3:0] == 4'd12 && run;     // 3 MHz
wire uce = cdiv[3:0] == 4'd2 && run;      // 3 MHz MCU oscillator
wire yce = cdiv == 5'd20 && run;          // 1.5 MHz

// boot (every CPU held): clear the bank cache tags; from the PROMs build the bg1 clear-pen masks (LUT 0x400 / bank
// 0x500 entry == 0x0f) and the sprite behind-bg1 pen masks (0x900 bit 3), 16 colours x 16 pens each, and the text
// clear-pen masks (LUT 0x300 entry == 0x0f; sheet 8/9: 8C = NAND of the looked-up CHARA-D), 32 colours x 4 pens
logic       boot;
logic [9:0] bc;
logic [255:0] b1tr, sppr;
logic [127:0] txtr;
always_ff @(posedge clk) begin
    if (boot) begin
        bc <= bc + 10'd1;
        if (bc >= 10'd1 && bc <= 10'd256) b1tr[bc[7:0] - 8'd1] <= {rom3_d[1:0], rom2_d[3:0]} == 6'h0F;
        if (bc >= 10'd257 && bc <= 10'd512) sppr[bc[7:0] - 8'd1] <= rom2_d[3];
        if (bc >= 10'd513 && bc <= 10'd640) txtr[bc[6:0] - 7'd1] <= rom2_d[3:0] == 4'hF;
        if (bc == 10'd640) boot <= 1'b0;
    end
    if (reset) begin
        boot <= 1'b1;
        bc   <= 10'd0;
    end
end
wire cpu_rst = reset || boot;

//--------------------------------------------------------------------------- main CPU

wire [15:0] ma     = z80r_0_o.a;
wire        m_mreq = !z80r_0_o.mreq_n && z80r_0_o.rfsh_n;
wire        m_rd   = !z80r_0_o.rd_n;
wire        m_wr   = !z80r_0_o.wr_n;
wire        m_inta = !z80r_0_o.m1_n && !z80r_0_o.iorq_n;
wire        m_mwr  = m_mreq && m_wr;

wire sel_rom = !ma[15];
wire sel_bnk = ma[15:14] == 2'b10;
wire sel_io  = ma[15:11] == 5'b11000;     // c000-c7ff
wire sel_tx  = ma[15:11] == 5'b11010;     // d000-d7ff
wire sel_ram = ma[15:12] == 4'hE;
wire sel_spr = ma[15:12] == 4'hF;

logic [7:0] latch0, scx0, scx1, scy, b2x0, b2x1, c2m, m2c, a2m, m2a, mp0, mp2, mp3;
logic [2:0] bank;
logic       chon, bg1on, bg2on, objon, flip_g, snd_rst;
logic       m_wr_d;
always_ff @(posedge clk) m_wr_d <= m_mwr;
wire        wstb = m_mwr && !m_wr_d;

wire [15:0] sa     = z80r_1_o.a;
wire        s_mreq = !z80r_1_o.mreq_n && z80r_1_o.rfsh_n;
wire        s_wr   = !z80r_1_o.wr_n;
wire        s_inta = !z80r_1_o.m1_n && !z80r_1_o.iorq_n;
wire        s_mcu  = sa[15:11] == 5'b11011;          // d800

always_ff @(posedge clk) begin
    if (wstb) begin
        case (ma)
            16'hC800: latch0 <= z80r_0_o.dout;
            16'hC804: begin
                bank    <= z80r_0_o.dout[4:2];
                snd_rst <= z80r_0_o.dout[5];
                flip_g  <= z80r_0_o.dout[6];
                chon    <= z80r_0_o.dout[7];
            end
            16'hC807: c2m  <= z80r_0_o.dout;
            16'hD800: scx0 <= z80r_0_o.dout;
            16'hD801: scx1 <= z80r_0_o.dout;
            16'hD802: scy  <= z80r_0_o.dout;
            16'hD803: b2x0 <= z80r_0_o.dout;
            16'hD804: b2x1 <= z80r_0_o.dout;
            16'hD806: begin
                bg1on <= z80r_0_o.dout[4];
                bg2on <= z80r_0_o.dout[5];
                objon <= z80r_0_o.dout[6];
            end
            default: ;
        endcase
    end
    if (s_mreq && s_wr && s_mcu) a2m <= z80r_1_o.dout;
    if (v_mcu && mcs51_0_o.p_wr[0]) mp0 <= mcs51_0_o.p0;
    if (v_mcu && mcs51_0_o.p_wr[2]) mp2 <= mcs51_0_o.p2;
    if (v_mcu && mcs51_0_o.p_wr[3]) begin
        if (mp3[6] && !mcs51_0_o.p3[6]) begin
            m2c <= mp0;
            m2a <= mp2;
        end
        mp3 <= mcs51_0_o.p3;
    end
    if (cpu_rst) begin
        latch0 <= 8'd0; scx0 <= 8'd0; scx1 <= 8'd0; scy <= 8'd0; b2x0 <= 8'd0; b2x1 <= 8'd0; c2m <= 8'd0; m2c <= 8'd0;
        a2m <= 8'd0; m2a <= 8'd0; mp0 <= 8'd0; mp2 <= 8'd0; mp3 <= 8'hFF; bank <= 3'd0; chon <= 1'b0; bg1on <= 1'b0;
        bg2on <= 1'b0; objon <= 1'b0; flip_g <= 1'b0; snd_rst <= 1'b0;
    end
end

wire        vblank = cv_o.vc < 9'd16 || cv_o.vc >= 9'd240;
logic [7:0] io_d;
always_comb begin
    case (ma[2:0])
        3'd0:    io_d = {in_ports[7:4], vblank, in_ports[2:0]};    // SYSTEM (bit 3 = vblank, active high)
        3'd1:    io_d = in_ports[15:8];       // P1
        3'd2:    io_d = in_ports[23:16];      // P2
        3'd3:    io_d = in_ports[31:24];      // DSWA
        3'd4:    io_d = in_ports[39:32];      // DSWB
        3'd7:    io_d = v_mcu ? m2c : 8'h00;
        default: io_d = 8'hFF;
    endcase
end

// rom0 shared: main address in clocks 0-3 (of 8), sound in 4-7; bytes latched at 3 / 7
logic [7:0] main_q, snd_q;
wire [23:0] m_rom   = rom_base[0] + {8'd0, ma};
wire [23:0] s_rom_a = rom_base[2] + {8'd0, sa};
assign rom0_a = cdiv[2] ? s_rom_a[17:0] : m_rom[17:0];
always_ff @(posedge clk) begin
    if (cdiv[2:0] == 3'd3) main_q <= rom0_d;
    if (cdiv[2:0] == 3'd7) snd_q  <= rom0_d;
end

// bank cache: 256 rows x 8 bytes, row index ma[10:3], tag {valid, 0, bank, ma[13:11]}
wire        bk_rd   = m_mreq && m_rd && sel_bnk;
wire  [7:0] bk_tag  = {2'b10, bank, ma[13:11]};
logic [15:0] ma_d;
logic [2:0]  bank_d;
logic [1:0]  quiet;
always_ff @(posedge clk) begin
    ma_d   <= ma;
    bank_d <= bank;
end
wire        settled = ma == ma_d && bank == bank_d && quiet == 2'd0;
wire        bk_hit  = pr_o[8].a_q == bk_tag;
localparam logic [2:0] F_IDLE = 3'd0, F_REQ = 3'd1, F_GNT = 3'd2, F_WT = 3'd3, F_WR = 3'd4, F_TAG = 3'd5;
logic [2:0]  f_st;
logic [7:0]  f_idx, f_tag;
logic [63:0] f_row;
logic [2:0]  f_k;
logic [24:0] f_addr;
always_ff @(posedge clk) begin
    if (quiet != 2'd0) quiet <= quiet - 2'd1;
    case (f_st)
        F_IDLE: if (bk_rd && settled && !bk_hit) begin
            f_idx  <= ma[10:3];
            f_tag  <= bk_tag;
            f_addr <= {1'b0, rom_base[1]} + {8'd0, bank, ma[13:3], 3'b000};
            f_st   <= F_REQ;
        end
        F_REQ: f_st <= F_GNT;
        F_GNT: if (bk_gnt) f_st <= F_WT;
        F_WT: if (bk_rdy) begin
            f_row <= dr_q;
            f_k   <= 3'd0;
            f_st  <= F_WR;
        end
        F_WR: begin
            f_k <= f_k + 3'd1;
            if (f_k == 3'd7) f_st <= F_TAG;
        end
        default: begin                    // F_TAG
            quiet <= 2'd3;
            f_st  <= F_IDLE;
        end
    endcase
    if (cpu_rst) begin
        f_st  <= F_IDLE;
        quiet <= 2'd0;
    end
end
assign bk_req  = f_st == F_REQ;
assign bk_addr = f_addr;
wire   bk_wait = bk_rd && !(settled && bk_hit && f_st == F_IDLE);

logic [7:0] m_di;
always_comb begin
    if (m_inta)       m_di = 8'hFF;
    else if (sel_rom) m_di = main_q;
    else if (sel_bnk) m_di = pr_o[6].a_q;
    else if (sel_io)  m_di = io_d;
    else if (sel_tx)  m_di = pr_o[3].a_q;
    else if (sel_ram) m_di = pr_o[0].a_q;
    else if (sel_spr) m_di = pr_o[1].a_q;
    else              m_di = 8'hFF;
end

// c806: f000-ffff -> sprite buffer, the CPU held from the cycle's start until done
localparam logic [1:0] DMA_IDLE = 2'd0, DMA_RUN = 2'd1, DMA_DONE = 2'd2;
logic [1:0]  dma_st;
logic [11:0] dma_a, dma_wa;
logic        dma_wr;
wire         dma_hit = m_mreq && !m_rd && ma == 16'hC806;
always_ff @(posedge clk) begin
    dma_wr <= 1'b0;
    case (dma_st)
        DMA_IDLE: if (dma_hit) begin
            dma_st <= DMA_RUN;
            dma_a  <= 12'd0;
        end
        DMA_RUN: begin
            dma_wr <= 1'b1;
            dma_wa <= dma_a;
            dma_a  <= dma_a + 12'd1;
            if (dma_a == 12'hFFF) dma_st <= DMA_DONE;
        end
        default: if (!dma_hit) dma_st <= DMA_IDLE;
    endcase
    if (cpu_rst) dma_st <= DMA_IDLE;
end
wire dma_busy = dma_st == DMA_RUN || dma_wr;

// IRQs, held until acknowledged: main at lines 112 / 240 (sheet 5/9: 14K Y3 = counter 368, vblank latch = 496; 1/9
// 9F latches the falling edge), sound at 32 / 96 / 160 / 224
wire  lstart = cv_o.ce_pix && cv_o.hc == 10'd0;
logic m_int, s_int;
always_ff @(posedge clk) begin
    if (lstart && (cv_o.vc == 9'd112 || cv_o.vc == 9'd240)) m_int <= 1'b1;
    if (m_inta || cpu_rst) m_int <= 1'b0;
    if (lstart && cv_o.vc[5:0] == 6'd32 && cv_o.vc < 9'd256) s_int <= 1'b1;
    if (s_inta || cpu_rst || snd_rst) s_int <= 1'b0;
end

assign z80r_0_i.reset_n = !cpu_rst;
assign z80r_0_i.ce      = mce;
assign z80r_0_i.wait_n  = !(bk_wait || (dma_hit && dma_st == DMA_IDLE) || dma_busy);
assign z80r_0_i.int_n   = !m_int;
assign z80r_0_i.nmi_n   = 1'b1;
assign z80r_0_i.di      = m_di;

//--------------------------------------------------------------------------- sound CPU, YM2203s

wire        s_rom  = !sa[15];
wire        s_ram  = sa[15:11] == 5'b11000;          // c000-c7ff
wire        s_lat  = sa[15:11] == 5'b11001;          // c800
wire        s_ym   = sa[15:13] == 3'b111;            // e000-e003
wire        s_ym0w = s_mreq && s_wr && s_ym && !sa[1];
wire        s_ym1w = s_mreq && s_wr && s_ym && sa[1];

logic [7:0] s_di;
always_comb begin
    if (s_inta)     s_di = 8'hFF;
    else if (s_rom) s_di = snd_q;
    else if (s_ram) s_di = pr_o[4].a_q;
    else if (s_lat) s_di = latch0;
    else if (s_mcu) s_di = m2a;
    else            s_di = 8'hFF;
end

assign z80r_1_i.reset_n = !(cpu_rst || snd_rst);
assign z80r_1_i.ce      = sce;
assign z80r_1_i.wait_n  = 1'b1;
assign z80r_1_i.int_n   = !s_int;
assign z80r_1_i.nmi_n   = 1'b1;
assign z80r_1_i.di      = s_di;

assign ym2203_0_i.rst    = reset;
assign ym2203_0_i.ce     = yce;
assign ym2203_0_i.ic_n   = !reset;
assign ym2203_0_i.cs_n   = !s_ym0w;
assign ym2203_0_i.we_n   = !s_ym0w;
assign ym2203_0_i.rd_n   = 1'b1;
assign ym2203_0_i.a0     = sa[0];
assign ym2203_0_i.din    = z80r_1_o.dout;
assign ym2203_0_i.ioa_in = 8'hFF;
assign ym2203_0_i.iob_in = 8'hFF;

assign ym2203_1_i.rst    = reset;
assign ym2203_1_i.ce     = yce;
assign ym2203_1_i.ic_n   = !reset;
assign ym2203_1_i.cs_n   = !s_ym1w;
assign ym2203_1_i.we_n   = !s_ym1w;
assign ym2203_1_i.rd_n   = 1'b1;
assign ym2203_1_i.a0     = sa[0];
assign ym2203_1_i.din    = z80r_1_o.dout;
assign ym2203_1_i.ioa_in = 8'hFF;
assign ym2203_1_i.iob_in = 8'hFF;

// SSG 0.15, FM 0.10 per chip (x 2: SSG x 5 / 16, FM x 13 / 64), saturated
wire signed [21:0] ssg22 = {8'd0, ym2203_0_o.ssg_a} + {8'd0, ym2203_0_o.ssg_b} + {8'd0, ym2203_0_o.ssg_c}
                         + {8'd0, ym2203_1_o.ssg_a} + {8'd0, ym2203_1_o.ssg_b} + {8'd0, ym2203_1_o.ssg_c};
wire signed [21:0] fm22  = {{6{ym2203_0_o.fm[15]}}, ym2203_0_o.fm} + {{6{ym2203_1_o.fm[15]}}, ym2203_1_o.fm};
wire signed [21:0] mix22 = ((ssg22 * 22'sd5) >>> 4) + ((fm22 * 22'sd13) >>> 6);
always_ff @(posedge clk)
    audio <= (mix22 > 22'sd32767) ? 16'sh7FFF : (mix22 < -22'sd32768) ? 16'sh8000 : mix22[15:0];

//--------------------------------------------------------------------------- MCU (variant 17)

wire [23:0] u_rom = rom_base[4] + {12'd0, mcs51_0_o.rom_a[11:0]};
assign rom1_a = u_rom[17:0];

assign mcs51_0_i.rst    = cpu_rst || !v_mcu;
assign mcs51_0_i.por    = reset;
assign mcs51_0_i.osc_ce = uce;
assign mcs51_0_i.rom_d  = (mcs51_0_o.rom_a[15:12] == 4'd0) ? rom1_d : 8'h00;
assign mcs51_0_i.x_di   = 8'hFF;
assign mcs51_0_i.x_ack  = 1'b1;
assign mcs51_0_i.p0_in  = c2m;
assign mcs51_0_i.p1_in  = cv_o.vc[7:0];
assign mcs51_0_i.p2_in  = a2m;
assign mcs51_0_i.p3_in  = {4'b1111, !vblank, 3'b111};

//--------------------------------------------------------------------------- tile map reads: 2-row cache (DDR3 client 2)

logic [24:0] mr_addr;
logic [21:0] rc_tag0, rc_tag1;
logic [63:0] rc_row0, rc_row1;
logic        rc_v0, rc_v1, rc_nx;
wire         rc_h0 = rc_v0 && rc_tag0 == mr_addr[24:3];
wire         rc_h1 = rc_v1 && rc_tag1 == mr_addr[24:3];
wire  [63:0] rc_q  = rc_h0 ? rc_row0 : rc_row1;
wire   [2:0] mr_b1 = mr_addr[2:0] + 3'd1;
wire   [7:0] mr_b0q = rc_q[{mr_addr[2:0], 3'b000} +: 8];
wire   [7:0] mr_b1q = rc_q[{mr_b1, 3'b000} +: 8];
assign mp_addr = mr_addr;

//--------------------------------------------------------------------------- video: scanner (items for the engine)

localparam logic [4:0] SC_IDLE = 5'd0, T_ADDR = 5'd1, MR_CHK = 5'd2, MR_REQ = 5'd3, MR_GNT = 5'd4, MR_WT = 5'd5,
                       T_GOT = 5'd6, T_P = 5'd7, S_A = 5'd8, S_B = 5'd9, S_C = 5'd10, S_D = 5'd11, S_E = 5'd12,
                       S_F = 5'd13, S_P0 = 5'd14, S_P1 = 5'd15, F_A = 5'd16, F_B = 5'd17, F_C = 5'd18, F_P = 5'd19,
                       SC_EOL = 5'd20, L_NEXT = 5'd21;
logic [4:0] sc;
logic [7:0] y;
logic [6:0] k;
logic [1:0] tc;                           // 8-pixel column of the 32 x 32 tile
logic       lb1;                          // tile layer pass: 0 = bg2, 1 = bg1
logic [7:0] t_code, t_attr, o0, o1, o2, o3;

// 32 x 32 tile layers: 2048 x 8 map (columns), x scroll 16 bit; bg1 also y scroll (8 bit)
wire [15:0] lsx    = lb1 ? {scx1, scx0} : {b2x1, b2x0};
wire  [7:0] ly     = lb1 ? y + scy : y;
wire [15:0] lmx    = lsx + {7'd0, k[3:0], 5'd0};
wire [15:0] t_off  = {lb1 ? 1'b0 : 1'b1, lmx[15:5], ly[7:5], 1'b0};
wire signed [10:0] t_x = $signed({2'b00, k[3:0], 5'd0}) - $signed({6'd0, lsx[4:0]}) + $signed({6'd0, tc, 3'd0});
wire        t_fx   = t_attr[6];
wire        t_fy   = t_attr[7];
wire  [3:0] t_col  = t_attr[5:2];

// sprites: slot k = sprite k (first drawn wins), from the buffer
wire  [7:0] sp_o  = y - o2;
wire        sp_in = y >= o2 && sp_o < 8'd16;
wire signed [10:0] sp_x = $signed({3'b000, o3}) - $signed({2'b00, o1[4], 8'd0});

// text
wire  [9:0] f_ca  = {y[7:3], k[4:0]};

// hiscore entries in d000-d7ff (text RAM): B3 port B during the access (the scanner's reads give way)
wire hs_vid   = hs_address[15:11] == 5'b11010;
wire hs_vtake = hs_access && hs_vid;

always_comb begin
    pr_i = '0;
    // work RAM e000-efff: A = main CPU, B = hiscore
    pr_i[0].a_addr = {4'd0, ma[11:0]};
    pr_i[0].a_d    = z80r_0_o.dout;
    pr_i[0].a_we   = m_mwr && sel_ram;
    pr_i[0].b_addr = {4'd0, hs_address[11:0]};
    pr_i[0].b_d    = hs_data_in;
    pr_i[0].b_we   = hs_write && !hs_vid;
    // sprite list f000-ffff: A = main CPU / copy reads
    pr_i[1].a_addr = {4'd0, dma_st == DMA_RUN ? dma_a : ma[11:0]};
    pr_i[1].a_d    = z80r_0_o.dout;
    pr_i[1].a_we   = m_mwr && sel_spr && dma_st != DMA_RUN;
    // sprite buffer: A = copy writes, B = scanner
    pr_i[2].a_addr = {4'd0, dma_wa};
    pr_i[2].a_d    = pr_o[1].a_q;
    pr_i[2].a_we   = dma_wr;
    pr_i[2].b_addr = {4'd0, k, 3'd0, sc == S_A ? 2'd0 : sc == S_B ? 2'd1 : sc == S_C ? 2'd2 : 2'd3};
    // text d000-d7ff (codes 0x000, attributes 0x400)
    pr_i[3].a_addr = {5'd0, ma[10:0]};
    pr_i[3].a_d    = z80r_0_o.dout;
    pr_i[3].a_we   = m_mwr && sel_tx;
    pr_i[3].b_addr = hs_vtake ? {5'd0, hs_address[10:0]} : {5'd0, sc == F_A ? {1'b0, f_ca} : {1'b1, f_ca}};
    pr_i[3].b_d    = hs_data_in;
    pr_i[3].b_we   = hs_vtake && hs_write;
    // sound RAM c000-c7ff
    pr_i[4].a_addr = {5'd0, sa[10:0]};
    pr_i[4].a_d    = z80r_1_o.dout;
    pr_i[4].a_we   = s_mreq && s_wr && s_ram;
    // bank cache data: A = CPU reads, B = fill writes
    pr_i[6].a_addr = {5'd0, ma[10:0]};
    pr_i[6].b_addr = {5'd0, f_idx, f_k};
    pr_i[6].b_d    = f_row[{f_k, 3'b000} +: 8];
    pr_i[6].b_we   = f_st == F_WR;
    // bank cache tags: A = CPU reads, B = fill / boot clear writes
    pr_i[8].a_addr = {8'd0, ma[10:3]};
    pr_i[8].b_addr = {8'd0, boot ? bc[7:0] : f_idx};
    pr_i[8].b_d    = boot ? 8'd0 : f_tag;
    pr_i[8].b_we   = (boot && !bc[9] && !bc[8]) || f_st == F_TAG;
end

assign hs_data_out = hs_vid ? pr_o[3].b_q : pr_o[0].b_q;

capvid_pkg::item_t it_c;
capvid_pkg::raster_t r_c;
capvid_pkg::mode_t [7:0] md_c;
always_comb begin
    it_c = '0;
    case (sc)
        T_P: begin
            it_c.mode    = lb1 ? 3'd1 : 3'd2;
            it_c.code    = lb1 ? {4'd0, t_attr[0], t_code} : {6'd0, t_code[6:0]};
            it_c.row     = t_fy ? ~ly[4:0] : ly[4:0];
            it_c.col     = t_fx ? ~tc : tc;
            it_c.flipx   = t_fx;
            it_c.x       = t_x;
            it_c.pal     = {5'd0, t_col};
            it_c.layer   = lb1 ? 3'd2 : 3'd1;
            it_c.tr_mask = lb1 ? b1tr[{t_col, 4'd0} +: 16] : 16'h0000;
        end
        S_P0, S_P1: begin
            it_c.mode    = 3'd3;
            it_c.code    = {2'd0, o1[7:5], o0};
            it_c.row     = {1'b0, sp_o[3:0]};
            it_c.col     = {1'b0, sc == S_P1};
            it_c.x       = sp_x + (sc == S_P1 ? 11'sd8 : 11'sd0);
            it_c.pal     = {5'd0, o1[3:0]};
            it_c.layer   = 3'd3;
            it_c.tr_mask = sppr[{o1[3:0], 4'd0} +: 16];        // zbuf: pens behind bg1
        end
        default: begin                    // F_P
            it_c.mode    = 3'd0;
            it_c.code    = {2'd0, t_attr[7:5], t_code};
            it_c.row     = {2'b00, y[2:0]};
            it_c.x       = $signed({3'b000, k[4:0], 3'd0});
            it_c.pal     = {4'd0, t_attr[4:0]};
            it_c.layer   = 3'd4;
            it_c.tr_mask = {12'd0, txtr[{t_attr[4:0], 2'b00} +: 4]};
        end
    endcase
end

assign cv_i.it       = it_c;
assign cv_i.r        = r_c;
assign cv_i.modes    = md_c;
assign cv_i.flip     = flip_g;
assign cv_i.it_valid = sc == T_P || sc == S_P0 || sc == S_P1 || sc == F_P;
assign cv_i.it_eol   = sc == SC_EOL;
assign mp_req        = sc == MR_REQ;

always_ff @(posedge clk) begin
    case (sc)
        SC_IDLE: if (cv_o.scan_go) begin
            y   <= cv_o.scan_y[7:0];
            k   <= 7'd0;
            tc  <= 2'd0;
            lb1 <= !bg2on;
            sc  <= bg2on ? T_ADDR : (bg1on ? T_ADDR : L_NEXT);
        end
        // a 32 x 32 tile layer: 9 tiles of 4 columns
        T_ADDR: begin
            mr_addr <= {1'b0, rom_base[9]} + {9'd0, t_off};
            sc      <= MR_CHK;
        end
        MR_CHK: if (rc_h0 || rc_h1) sc <= T_GOT; else sc <= MR_REQ;
        MR_REQ: sc <= MR_GNT;
        MR_GNT: if (mp_gnt) sc <= MR_WT;
        MR_WT: if (mp_rdy) begin
            if (rc_nx) begin rc_tag1 <= mr_addr[24:3]; rc_row1 <= dr_q; rc_v1 <= 1'b1; end
            else       begin rc_tag0 <= mr_addr[24:3]; rc_row0 <= dr_q; rc_v0 <= 1'b1; end
            rc_nx <= !rc_nx;
            sc    <= MR_CHK;
        end
        T_GOT: begin
            t_code <= mr_b0q;
            t_attr <= mr_b1q;
            tc     <= 2'd0;
            sc     <= T_P;
        end
        T_P: if (cv_o.it_ready) begin
            tc <= tc + 2'd1;
            if (tc == 2'd3) begin
                if (k == 7'd8) begin
                    k  <= 7'd0;
                    sc <= L_NEXT;
                end else begin
                    k  <= k + 7'd1;
                    sc <= T_ADDR;
                end
            end
        end
        // after bg2: bg1 (if on); after bg1: sprites / text
        L_NEXT: begin
            k <= 7'd0;
            if (!lb1 && bg1on) begin
                lb1 <= 1'b1;
                sc  <= T_ADDR;
            end else begin
                lb1 <= 1'b1;
                sc  <= objon ? S_A : (chon ? F_A : SC_EOL);
            end
        end
        S_A: sc <= S_B;
        S_B: begin o0 <= pr_o[2].b_q; sc <= S_C; end
        S_C: begin o1 <= pr_o[2].b_q; sc <= S_D; end
        S_D: begin o2 <= pr_o[2].b_q; sc <= S_E; end
        S_E: begin o3 <= pr_o[2].b_q; sc <= S_F; end
        S_F: if (sp_in) sc <= S_P0;
             else if (k == 7'd127) begin
                 k  <= 7'd0;
                 sc <= chon ? F_A : SC_EOL;
             end else begin
                 k  <= k + 7'd1;
                 sc <= S_A;
             end
        S_P0: if (cv_o.it_ready) sc <= S_P1;
        S_P1: if (cv_o.it_ready) begin
            if (k == 7'd127) begin
                k  <= 7'd0;
                sc <= chon ? F_A : SC_EOL;
            end else begin
                k  <= k + 7'd1;
                sc <= S_A;
            end
        end
        F_A: sc <= F_B;
        F_B: begin t_code <= pr_o[3].b_q; sc <= F_C; end
        F_C: begin t_attr <= pr_o[3].b_q; sc <= F_P; end
        F_P: if (cv_o.it_ready) begin
            k  <= k + 7'd1;
            sc <= (k == 7'd31) ? SC_EOL : F_A;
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
    r_c.vs0    = 9'd256;                       // sheet 5/9: 11J Y3 = counter 250-255 = lines 256-261
    r_c.vs1    = 9'd262;
    r_c.vmir   = 9'd255;
    r_c.pixdiv = 4'd8;
    md_c       = '0;
    md_c[0].fmt    = capvid_pkg::FMT_C8X2;      // text chars, planes {4, 0}
    md_c[0].base   = {1'b0, rom_base[5]};
    md_c[1].fmt    = capvid_pkg::FMT_T32X4;     // bg1: 2 x 0x20000
    md_c[1].base   = {1'b0, rom_base[6]};
    md_c[1].stride = 25'h20000;
    md_c[2].fmt    = capvid_pkg::FMT_T32X4;     // bg2: 2 x 0x8000
    md_c[2].base   = {1'b0, rom_base[7]};
    md_c[2].stride = 25'h08000;
    md_c[3].fmt    = capvid_pkg::FMT_S16X4;     // sprites: 2 x 0x20000, first drawn wins, pens behind bg1 (layer 2)
    md_c[3].base   = {1'b0, rom_base[8]};
    md_c[3].stride = 25'h20000;
    md_c[3].zbuf   = 1'b1;
    md_c[3].zlay   = 3'd2;
end

//--------------------------------------------------------------------------- colour: PROM LUTs -> RGB PROMs

// layer 1 bg2, 2 bg1, 7 = a sprite hidden behind bg1 (bg1's colour), 3 sprites, 4 text, 0 = nothing (black)
wire  [2:0] p_lay = cv_o.pix[15:13];
wire  [7:0] p_j   = {cv_o.pix[7:4], cv_o.pix[3:0]};          // colour x 16 + pen
wire  [6:0] p_jt  = {cv_o.pix[8:4], cv_o.pix[1:0]};          // text: colour x 4 + pen
logic [7:0] ct, ct_r;
always_comb begin
    case (p_lay)
        3'd4:    ct = {4'b0100, rom2_d[3:0]};
        3'd3:    ct = {1'b1, rom3_d[2:0], rom2_d[3:0]};
        default: ct = {2'b00, rom3_d[1:0], rom2_d[3:0]};
    endcase
end
always_comb begin
    if (boot) begin
        rom2_a = bc[9] ? {5'b00110, bc[6:0]} : bc[8] ? {4'h9, bc[7:0]} : {4'h4, bc[7:0]};
        rom3_a = {4'h5, bc[7:0]};
    end else begin
        case (p_lay)
            3'd4:       begin rom2_a = {5'b00110, p_jt}; rom3_a = {5'b00110, p_jt}; end   // 0x300
            3'd1:       begin rom2_a = {4'h6, p_j};      rom3_a = {4'h7, p_j};      end
            3'd3:       begin rom2_a = {4'h8, p_j};      rom3_a = {4'h9, p_j};      end
            default:    begin rom2_a = {4'h4, p_j};      rom3_a = {4'h5, p_j};      end   // 2, 7
        endcase
        if (cv_o.ph == 4'd3) begin
            rom2_a = {4'h0, ct};
            rom3_a = {4'h1, ct};
        end
        if (cv_o.ph == 4'd4) rom2_a = {4'h2, ct_r};
    end
end

function automatic [7:0] w4(input [3:0] v);
    w4 = (v[0] ? 8'h0E : 8'h00) + (v[1] ? 8'h1F : 8'h00) + (v[2] ? 8'h43 : 8'h00) + (v[3] ? 8'h8F : 8'h00);
endfunction

logic [3:0] cr, cg, cb;
logic       c_on;
always_ff @(posedge clk) begin
    if (cv_o.ph == 4'd3) begin
        ct_r <= ct;
        c_on <= p_lay != 3'd0;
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
