//============================================================================
//
//  blktiger_board.sv - Capcom Black Tiger board (CapcomZ80 variants 15 mcu, 16 nomcu)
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
//  Based on MAME capcom/blktiger.cpp (Paul Leaman, BSD-3-Clause)
//
//============================================================================

module blktiger_board
(
    input  logic        clk,
    input  logic        reset,
    input  logic        pause,
    input  logic  [7:0] variant,
    input  logic  [7:0] core_byte,
    input  logic [15:0][23:0] rom_base,

    input  logic [63:0] in_ports,

    output chip_pool_pkg::z80r_i_t      z80r_0_i,          // main Z80 (WAIT: bank cache, sprite copy)
    input  chip_pool_pkg::z80r_o_t      z80r_0_o,
    output chip_pool_pkg::z80r_i_t      z80r_1_i,          // sound Z80
    input  chip_pool_pkg::z80r_o_t      z80r_1_o,
    output chip_pool_pkg::mcs51_i_t     mcs51_0_i,         // i8751 (variant 15)
    input  chip_pool_pkg::mcs51_o_t     mcs51_0_o,
    output chip_pool_pkg::ym2203sv_i_t  ym2203_0_i,
    input  chip_pool_pkg::ym2203sv_o_t  ym2203_0_o,
    output chip_pool_pkg::ym2203sv_i_t  ym2203_1_i,
    input  chip_pool_pkg::ym2203sv_o_t  ym2203_1_o,

    output logic [17:0] rom0_a,
    input  logic  [7:0] rom0_d,
    output logic [17:0] rom1_a,
    input  logic  [7:0] rom1_d,

    output logic        dr_req,                            // DDR3 row client 1: banked main ROM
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

wire v_mcu = variant == 8'd15;
wire b3    = core_byte == 8'd3;           // blktigerb3: sound ROM address bits 3-7 reversed

//--------------------------------------------------------------------------- clocks, boot (bank cache tag clear)

logic [2:0] cdiv;
always_ff @(posedge clk) cdiv <= reset ? 3'd0 : cdiv + 3'd1;
logic [2:0] udiv;
always_ff @(posedge clk) udiv <= (reset || udiv == 3'd5) ? 3'd0 : udiv + 3'd1;
wire  [1:0] fc;
frac_cen #(.W(2)) snd_cen (.clk(clk), .n(10'd105), .m(10'd704), .cen(fc));     // 7.159 MHz / 3.579545 MHz
wire run = !pause;
wire mce = cdiv == 3'd4 && run;           // 6 MHz
wire sce = fc[1] && run;                  // 3.579545 MHz: sound CPU and both YM2203s
wire uce = udiv == 3'd0 && run;           // 8 MHz MCU oscillator

logic       boot;                         // clearing the bank cache tags, every CPU held
logic [8:0] bc;
always_ff @(posedge clk) begin
    if (boot) begin
        bc <= bc + 9'd1;
        if (bc == 9'd255) boot <= 1'b0;
    end
    if (reset) begin
        boot <= 1'b1;
        bc   <= 9'd0;
    end
end
wire cpu_rst = reset || boot;

//--------------------------------------------------------------------------- main CPU

wire [15:0] ma     = z80r_0_o.a;
wire        m_mreq = !z80r_0_o.mreq_n && z80r_0_o.rfsh_n;
wire        m_rd   = !z80r_0_o.rd_n;
wire        m_wr   = !z80r_0_o.wr_n;
wire        m_inta = !z80r_0_o.m1_n && !z80r_0_o.iorq_n;
wire        m_io   = !z80r_0_o.iorq_n && z80r_0_o.m1_n;
wire        m_mwr  = m_mreq && m_wr;
wire  [7:0] port   = ma[7:0];

wire sel_rom = !ma[15];
wire sel_bnk = ma[15:14] == 2'b10;
wire sel_bg  = ma[15:12] == 4'hC;
wire sel_tx  = ma[15:11] == 5'b11010;     // d000-d7ff
wire sel_pal = ma[15:11] == 5'b11011;     // d800-dfff
wire sel_ram = ma[15:13] == 3'b111;       // e000-ffff

logic [7:0] latch0, scx0, scx1, scy0, scy1, zlat, ulat;
logic [3:0] bank;
logic [1:0] bgbank;
logic       layout, chon, bgon, objon, flip_g, snd_rst, int1;
logic       io_w_d;
always_ff @(posedge clk) io_w_d <= m_io && m_wr;
wire        io_wstb = m_io && m_wr && !io_w_d;

always_ff @(posedge clk) begin
    if (io_wstb) begin
        case (port)
            8'h00: latch0 <= z80r_0_o.dout;
            8'h01: bank   <= z80r_0_o.dout[3:0];
            8'h04: begin
                snd_rst <= z80r_0_o.dout[5];
                flip_g  <= z80r_0_o.dout[6];
                chon    <= !z80r_0_o.dout[7];
            end
            8'h07: if (v_mcu) begin zlat <= z80r_0_o.dout; int1 <= 1'b1; end
            8'h08: scx0   <= z80r_0_o.dout;
            8'h09: scx1   <= z80r_0_o.dout;
            8'h0A: scy0   <= z80r_0_o.dout;
            8'h0B: scy1   <= z80r_0_o.dout;
            8'h0C: begin
                bgon  <= !z80r_0_o.dout[1];
                objon <= !z80r_0_o.dout[2];
            end
            8'h0D: bgbank <= z80r_0_o.dout[1:0];
            8'h0E: layout <= z80r_0_o.dout[0];
            default: ;
        endcase
    end
    if (v_mcu && mcs51_0_o.p_wr[0]) ulat <= mcs51_0_o.p0;
    if (v_mcu && mcs51_0_o.rom_a == 16'h0207) int1 <= 1'b0;          // the firmware's P0 read (mov a,p0)
    if (cpu_rst) begin
        latch0 <= 8'd0; scx0 <= 8'd0; scx1 <= 8'd0; scy0 <= 8'd0; scy1 <= 8'd0; zlat <= 8'd0; ulat <= 8'd0;
        bank <= 4'd0; bgbank <= 2'd0; layout <= 1'b0; chon <= 1'b1; bgon <= 1'b1; objon <= 1'b1; flip_g <= 1'b0;
        snd_rst <= 1'b0; int1 <= 1'b0;
    end
end

wire        vblank = cv_o.vc < 9'd16 || cv_o.vc >= 9'd240;
logic [7:0] io_d;
always_comb begin
    case (port)
        8'h00:   io_d = {in_ports[7:4], vblank, in_ports[2:0]};    // IN0 (bit 3 = vblank, active high)
        8'h01:   io_d = in_ports[15:8];       // IN1
        8'h02:   io_d = in_ports[23:16];      // IN2
        8'h03:   io_d = in_ports[31:24];      // DSW0
        8'h04:   io_d = in_ports[39:32];      // DSW1
        8'h05:   io_d = in_ports[47:40];      // DSW2
        8'h07:   io_d = v_mcu ? ulat : 8'hFF;
        default: io_d = 8'hFF;
    endcase
end

// rom0 shared: main address in clocks 0-3, sound in 4-7; bytes latched at 3 / 7
logic [7:0] main_q, snd_q;
wire [15:0] sa = z80r_1_o.a;
wire [15:0] sa_r = b3 ? {sa[15:8], sa[3], sa[4], sa[5], sa[6], sa[7], sa[2:0]} : sa;
wire [23:0] m_rom = rom_base[0] + {8'd0, ma};
wire [23:0] s_rom_a = rom_base[2] + {8'd0, sa_r};
assign rom0_a = cdiv[2] ? s_rom_a[17:0] : m_rom[17:0];
always_ff @(posedge clk) begin
    if (cdiv == 3'd3) main_q <= rom0_d;
    if (cdiv == 3'd7) snd_q  <= rom0_d;
end

// bank cache: 256 rows x 8 bytes, row index ma[10:3], tag {valid, bank, ma[13:11]}
wire        bk_rd   = m_mreq && m_rd && sel_bnk;
wire  [7:0] bk_tag  = {1'b1, bank, ma[13:11]};
logic [15:0] ma_d;
logic [3:0]  bank_d;
logic        fill_q;                      // a fill ended recently: tag reads not trusted yet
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
            f_addr <= {1'b0, rom_base[1]} + {7'd0, bank, ma[13:3], 3'b000};
            f_st   <= F_REQ;
        end
        F_REQ: f_st <= F_GNT;
        F_GNT: if (dr_gnt) f_st <= F_WT;
        F_WT: if (dr_rdy) begin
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
assign dr_req  = f_st == F_REQ;
assign dr_addr = f_addr;
wire   bk_wait = bk_rd && !(settled && bk_hit && f_st == F_IDLE);

logic [7:0] m_di;
always_comb begin
    if (m_inta)       m_di = 8'hFF;
    else if (m_io)    m_di = io_d;
    else if (sel_rom) m_di = main_q;
    else if (sel_bnk) m_di = pr_o[6].a_q;
    else if (sel_bg)  m_di = bgbank[1] ? pr_o[2].a_q : pr_o[1].a_q;
    else if (sel_tx)  m_di = pr_o[3].a_q;
    else if (sel_pal) m_di = pr_o[5].a_q;
    else if (sel_ram) m_di = pr_o[0].a_q;
    else              m_di = 8'hFF;
end

// port 06: fe00-ffff -> sprite buffer, the CPU held from the cycle's start until done
localparam logic [1:0] DMA_IDLE = 2'd0, DMA_RUN = 2'd1, DMA_DONE = 2'd2;
logic [1:0] dma_st;
logic [8:0] dma_a, dma_wa;
logic       dma_wr;
wire        dma_hit = m_io && z80r_0_o.rd_n && port == 8'h06;
always_ff @(posedge clk) begin
    dma_wr <= 1'b0;
    case (dma_st)
        DMA_IDLE: if (dma_hit) begin
            dma_st <= DMA_RUN;
            dma_a  <= 9'd0;
        end
        DMA_RUN: begin
            dma_wr <= 1'b1;
            dma_wa <= dma_a;
            dma_a  <= dma_a + 9'd1;
            if (dma_a == 9'h1FF) dma_st <= DMA_DONE;
        end
        default: if (!dma_hit) dma_st <= DMA_IDLE;
    endcase
    if (cpu_rst) dma_st <= DMA_IDLE;
end
wire dma_busy = dma_st == DMA_RUN || dma_wr;

// main IRQ at lines 112 and 240, held until acknowledged
wire  lstart = cv_o.ce_pix && cv_o.hc == 10'd0;
logic m_int;
always_ff @(posedge clk) begin
    if (lstart && (cv_o.vc == 9'd112 || cv_o.vc == 9'd240)) m_int <= 1'b1;
    if (m_inta || cpu_rst) m_int <= 1'b0;
end

assign z80r_0_i.reset_n = !cpu_rst;
assign z80r_0_i.ce      = mce;
assign z80r_0_i.wait_n  = !(bk_wait || (dma_hit && dma_st == DMA_IDLE) || dma_busy);
assign z80r_0_i.int_n   = !m_int;
assign z80r_0_i.nmi_n   = 1'b1;
assign z80r_0_i.di      = m_di;

//--------------------------------------------------------------------------- sound CPU, YM2203s

wire        s_mreq = !z80r_1_o.mreq_n && z80r_1_o.rfsh_n;
wire        s_wr   = !z80r_1_o.wr_n;
wire        s_inta = !z80r_1_o.m1_n && !z80r_1_o.iorq_n;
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
    else if (s_ym)  s_di = sa[1] ? ym2203_1_o.dout : ym2203_0_o.dout;
    else            s_di = 8'hFF;
end

assign z80r_1_i.reset_n = !(cpu_rst || snd_rst);
assign z80r_1_i.ce      = sce;
assign z80r_1_i.wait_n  = 1'b1;
assign z80r_1_i.int_n   = ym2203_0_o.irq_n;
assign z80r_1_i.nmi_n   = 1'b1;
assign z80r_1_i.di      = s_di;

assign ym2203_0_i.rst    = reset;
assign ym2203_0_i.ce     = sce;
assign ym2203_0_i.ic_n   = !reset;
assign ym2203_0_i.cs_n   = !s_ym0w;
assign ym2203_0_i.we_n   = !s_ym0w;
assign ym2203_0_i.rd_n   = 1'b1;
assign ym2203_0_i.a0     = sa[0];
assign ym2203_0_i.din    = z80r_1_o.dout;
assign ym2203_0_i.ioa_in = 8'hFF;
assign ym2203_0_i.iob_in = 8'hFF;

assign ym2203_1_i.rst    = reset;
assign ym2203_1_i.ce     = sce;
assign ym2203_1_i.ic_n   = !reset;
assign ym2203_1_i.cs_n   = !s_ym1w;
assign ym2203_1_i.we_n   = !s_ym1w;
assign ym2203_1_i.rd_n   = 1'b1;
assign ym2203_1_i.a0     = sa[0];
assign ym2203_1_i.din    = z80r_1_o.dout;
assign ym2203_1_i.ioa_in = 8'hFF;
assign ym2203_1_i.iob_in = 8'hFF;

// both chips, all outputs 0.15 (x 2 = 0.30: SSG x 5 / 16, FM x 5 / 16), saturated
wire signed [21:0] ssg22 = {8'd0, ym2203_0_o.ssg_a} + {8'd0, ym2203_0_o.ssg_b} + {8'd0, ym2203_0_o.ssg_c}
                         + {8'd0, ym2203_1_o.ssg_a} + {8'd0, ym2203_1_o.ssg_b} + {8'd0, ym2203_1_o.ssg_c};
wire signed [21:0] fm22  = {{6{ym2203_0_o.fm[15]}}, ym2203_0_o.fm} + {{6{ym2203_1_o.fm[15]}}, ym2203_1_o.fm};
wire signed [21:0] mix22 = ((ssg22 + fm22) * 22'sd5) >>> 4;
always_ff @(posedge clk)
    audio <= (mix22 > 22'sd32767) ? 16'sh7FFF : (mix22 < -22'sd32768) ? 16'sh8000 : mix22[15:0];

//--------------------------------------------------------------------------- MCU (variant 15)

wire [23:0] u_rom = rom_base[4] + {12'd0, mcs51_0_o.rom_a[11:0]};
assign rom1_a = u_rom[17:0];

assign mcs51_0_i.rst    = cpu_rst || !v_mcu;
assign mcs51_0_i.por    = reset;
assign mcs51_0_i.osc_ce = uce;
assign mcs51_0_i.rom_d  = (mcs51_0_o.rom_a[15:12] == 4'd0) ? rom1_d : 8'h00;
assign mcs51_0_i.x_di   = 8'hFF;
assign mcs51_0_i.x_ack  = 1'b1;
assign mcs51_0_i.p0_in  = zlat;
assign mcs51_0_i.p1_in  = 8'hFF;
assign mcs51_0_i.p2_in  = 8'hFF;
assign mcs51_0_i.p3_in  = {4'b1111, !int1, 3'b111};

//--------------------------------------------------------------------------- video: scanner (items for the engine)

localparam logic [4:0] SC_IDLE = 5'd0, B_A = 5'd1, B_B = 5'd2, B_C = 5'd3, B_P0 = 5'd4, B_P1 = 5'd5, B_NX = 5'd6,
                       S_A = 5'd7, S_B = 5'd8, S_C = 5'd9, S_D = 5'd10, S_E = 5'd11, S_F = 5'd12, S_P0 = 5'd13,
                       S_P1 = 5'd14, T_A = 5'd15, T_B = 5'd16, T_C = 5'd17, T_P = 5'd18, SC_EOL = 5'd19;
logic [4:0] sc;
logic [7:0] y;
logic [6:0] k;
logic       front;
logic [7:0] t_code, t_col, o0, o1, o2, o3;

// bg: layout 1 = 128 x 64 tiles (2048 x 1024), 0 = 64 x 128 (1024 x 2048); tile index -> 2 bytes in 16K
wire [15:0] scx   = {scx1, scx0};
wire [15:0] scy   = {scy1, scy0};
wire [15:0] bmx   = scx + {7'd0, k[4:0], 4'd0};
wire [15:0] bmy   = scy + {8'd0, y};
wire [12:0] b_ti  = layout ? {bmy[9:8], bmx[10:8], bmy[7:4], bmx[7:4]}
                           : {bmy[10:8], bmx[9:8], bmy[7:4], bmx[7:4]};
wire [13:0] b_ba  = {b_ti, sc == B_A ? 1'b0 : 1'b1};
wire signed [10:0] b_x = $signed({2'b00, k[4:0], 4'd0}) - $signed({7'd0, scx[3:0]});
wire  [3:0] b_c   = t_col[6:3];
wire  [1:0] b_grp = (b_c < 4'd2) ? 2'd3 : (b_c < 4'd4) ? 2'd2 : (b_c < 4'd6) ? 2'd1 : 2'd0;
wire        b_fx  = t_col[7];
logic [15:0] b_back, b_front;
always_comb begin
    case (b_grp)
        2'd0:    begin b_back = 16'h8000; b_front = 16'hFFFF; end
        2'd1:    begin b_back = 16'h800F; b_front = 16'hFFF0; end
        2'd2:    begin b_back = 16'h80FF; b_front = 16'hFF00; end
        default: begin b_back = 16'h8FFF; b_front = 16'hF000; end
    endcase
end

// sprites: slot k = sprite 127 - k (back to front), from the buffer
wire  [6:0] sp_n  = 7'd127 - k;
wire  [7:0] sp_o  = y - o2;
wire        sp_in = objon && y >= o2 && sp_o < 8'd16;
wire        sp_fx = o1[3];
wire signed [10:0] sp_x = $signed({3'b000, o3}) - $signed({2'b00, o1[4], 8'd0});

// text
wire  [9:0] t_ca  = {y[7:3], k[4:0]};

always_comb begin
    pr_i = '0;
    // work RAM e000-ffff: A = main CPU / sprite copy reads, B = hiscore
    pr_i[0].a_addr = {3'd0, dma_st == DMA_RUN ? 13'h1E00 + {4'd0, dma_a} : ma[12:0]};
    pr_i[0].a_d    = z80r_0_o.dout;
    pr_i[0].a_we   = m_mwr && sel_ram && dma_st != DMA_RUN;
    pr_i[0].b_addr = {3'd0, hs_address[12:0]};
    pr_i[0].b_d    = hs_data_in;
    pr_i[0].b_we   = hs_write;
    // bg RAM: A = CPU window {bank, offset}, B = scanner
    pr_i[1].a_addr = {3'd0, bgbank[0], ma[11:0]};
    pr_i[1].a_d    = z80r_0_o.dout;
    pr_i[1].a_we   = m_mwr && sel_bg && !bgbank[1];
    pr_i[1].b_addr = {3'd0, b_ba[12:0]};
    pr_i[2].a_addr = {3'd0, bgbank[0], ma[11:0]};
    pr_i[2].a_d    = z80r_0_o.dout;
    pr_i[2].a_we   = m_mwr && sel_bg && bgbank[1];
    pr_i[2].b_addr = {3'd0, b_ba[12:0]};
    // text d000-d7ff
    pr_i[3].a_addr = {5'd0, ma[10:0]};
    pr_i[3].a_d    = z80r_0_o.dout;
    pr_i[3].a_we   = m_mwr && sel_tx;
    pr_i[3].b_addr = {5'd0, sc == T_A ? {1'b0, t_ca} : {1'b1, t_ca}};
    // sound RAM c000-c7ff
    pr_i[4].a_addr = {5'd0, sa[10:0]};
    pr_i[4].a_d    = z80r_1_o.dout;
    pr_i[4].a_we   = s_mreq && s_wr && s_ram;
    // palette d800-dfff: A = CPU, B = colour pipeline (set below)
    pr_i[5].a_addr = {5'd0, ma[10:0]};
    pr_i[5].a_d    = z80r_0_o.dout;
    pr_i[5].a_we   = m_mwr && sel_pal;
    pr_i[5].b_addr = {5'd0, cv_o.ph == 4'd3, idx};
    // bank cache data: A = CPU reads, B = fill writes
    pr_i[6].a_addr = {5'd0, ma[10:0]};
    pr_i[6].b_addr = {5'd0, f_idx, f_k};
    pr_i[6].b_d    = f_row[{f_k, 3'b000} +: 8];
    pr_i[6].b_we   = f_st == F_WR;
    // sprite buffer: A = copy writes, B = scanner
    pr_i[7].a_addr = {7'd0, dma_wa};
    pr_i[7].a_d    = pr_o[0].a_q;
    pr_i[7].a_we   = dma_wr;
    pr_i[7].b_addr = {7'd0, sp_n, sc == S_A ? 2'd0 : sc == S_B ? 2'd1 : sc == S_C ? 2'd2 : 2'd3};
    // bank cache tags: A = CPU reads, B = fill / boot clear writes
    pr_i[8].a_addr = {8'd0, ma[10:3]};
    pr_i[8].b_addr = {8'd0, boot ? bc[7:0] : f_idx};
    pr_i[8].b_d    = boot ? 8'd0 : f_tag;
    pr_i[8].b_we   = boot || f_st == F_TAG;
end

assign hs_data_out = pr_o[0].b_q;

capvid_pkg::item_t it_c;
capvid_pkg::raster_t r_c;
capvid_pkg::mode_t [7:0] md_c;
always_comb begin
    it_c = '0;
    case (sc)
        B_P0, B_P1: begin
            it_c.mode    = 3'd1;
            it_c.code    = {2'd0, t_col[2:0], t_code};
            it_c.row     = {1'b0, bmy[3:0]};
            it_c.col     = {1'b0, (sc == B_P1) ^ b_fx};
            it_c.flipx   = b_fx;
            it_c.x       = b_x + (sc == B_P1 ? 11'sd8 : 11'sd0);
            it_c.pal     = {5'd0, b_c};
            it_c.layer   = 3'd1;
            it_c.tr_mask = front ? b_front : b_back;
        end
        S_P0, S_P1: begin
            it_c.mode    = 3'd2;
            it_c.code    = {2'd0, o1[7:5], o0};
            it_c.row     = {1'b0, sp_o[3:0]};
            it_c.col     = {1'b0, (sc == S_P1) ^ sp_fx};
            it_c.flipx   = sp_fx;
            it_c.x       = sp_x + (sc == S_P1 ? 11'sd8 : 11'sd0);
            it_c.pal     = {6'd0, o1[2:0]};
            it_c.layer   = 3'd2;
            it_c.tr_mask = 16'h8000;
        end
        default: begin                    // T_P
            it_c.mode    = 3'd0;
            it_c.code    = {2'd0, t_col[7:5], t_code};
            it_c.row     = {2'b00, y[2:0]};
            it_c.x       = $signed({3'b000, k[4:0], 3'd0});
            it_c.pal     = {4'd0, t_col[4:0]};
            it_c.layer   = 3'd3;
            it_c.tr_mask = 16'h0008;
        end
    endcase
end

assign cv_i.it       = it_c;
assign cv_i.r        = r_c;
assign cv_i.modes    = md_c;
assign cv_i.flip     = flip_g;
assign cv_i.it_valid = sc == B_P0 || sc == B_P1 || sc == S_P0 || sc == S_P1 || sc == T_P;
assign cv_i.it_eol   = sc == SC_EOL;

always_ff @(posedge clk) begin
    case (sc)
        SC_IDLE: if (cv_o.scan_go) begin
            y     <= cv_o.scan_y[7:0];
            k     <= 7'd0;
            front <= 1'b0;
            sc    <= bgon ? B_A : S_A;
        end
        B_A: sc <= B_B;
        B_B: begin t_code <= b_ba[13] ? pr_o[2].b_q : pr_o[1].b_q; sc <= B_C; end
        B_C: begin
            t_col <= b_ba[13] ? pr_o[2].b_q : pr_o[1].b_q;
            sc    <= B_P0;
        end
        B_P0: if (front && b_grp == 2'd0) sc <= B_NX;             // group 0 has no front half
              else if (cv_o.it_ready) sc <= B_P1;
        B_P1: if (cv_o.it_ready) sc <= B_NX;
        B_NX: begin
            if (k == 7'd16) begin
                k  <= 7'd0;
                sc <= front ? (chon ? T_A : SC_EOL) : S_A;
            end else begin
                k  <= k + 7'd1;
                sc <= B_A;
            end
        end
        S_A: sc <= S_B;
        S_B: begin o0 <= pr_o[7].b_q; sc <= S_C; end
        S_C: begin o1 <= pr_o[7].b_q; sc <= S_D; end
        S_D: begin o2 <= pr_o[7].b_q; sc <= S_E; end
        S_E: begin o3 <= pr_o[7].b_q; sc <= S_F; end
        S_F: if (sp_in) sc <= S_P0;
             else if (k == 7'd127) begin
                 k     <= 7'd0;
                 front <= 1'b1;
                 sc    <= bgon ? B_A : (chon ? T_A : SC_EOL);
             end else begin
                 k  <= k + 7'd1;
                 sc <= S_A;
             end
        S_P0: if (cv_o.it_ready) sc <= S_P1;
        S_P1: if (cv_o.it_ready) begin
            if (k == 7'd127) begin
                k     <= 7'd0;
                front <= 1'b1;
                sc    <= bgon ? B_A : (chon ? T_A : SC_EOL);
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
    md_c[1].fmt    = capvid_pkg::FMT_S16X4;     // bg tiles: 2 x 0x20000
    md_c[1].base   = {1'b0, rom_base[6]};
    md_c[1].stride = 25'h20000;
    md_c[2].fmt    = capvid_pkg::FMT_S16X4;     // sprites: 2 x 0x20000
    md_c[2].base   = {1'b0, rom_base[8]};
    md_c[2].stride = 25'h20000;
end

//--------------------------------------------------------------------------- colour: palette RAM, xBRG 444 ({high, low})

logic [9:0] idx;
always_comb begin
    case (cv_o.pix[15:13])
        3'd1:    idx = {2'b00, cv_o.pix[7:4], cv_o.pix[3:0]};          // bg 0x000 + 16c
        3'd2:    idx = {3'b100, cv_o.pix[6:4], cv_o.pix[3:0]};         // sprites 0x200 + 16c
        3'd3:    idx = {3'b110, cv_o.pix[8:4], cv_o.pix[1:0]};        // text 0x300 + 4c
        default: idx = 10'd1023;                                          // nothing drawn
    endcase
end

logic [7:0] cl, ch;
always_ff @(posedge clk) begin
    if (cv_o.ph == 4'd3) cl <= pr_o[5].b_q;
    if (cv_o.ph == 4'd4) ch <= pr_o[5].b_q;
    if (cv_o.ce_pix) begin
        video_r      <= (!cv_o.pix_hb && !cv_o.pix_vb) ? {cl[7:4], cl[7:4]} : 8'd0;
        video_g      <= (!cv_o.pix_hb && !cv_o.pix_vb) ? {cl[3:0], cl[3:0]} : 8'd0;
        video_b      <= (!cv_o.pix_hb && !cv_o.pix_vb) ? {ch[3:0], ch[3:0]} : 8'd0;
        video_hblank <= cv_o.pix_hb;
        video_vblank <= cv_o.pix_vb;
        video_hs     <= cv_o.pix_hs;
        video_vs     <= cv_o.pix_vs;
    end
end

endmodule
