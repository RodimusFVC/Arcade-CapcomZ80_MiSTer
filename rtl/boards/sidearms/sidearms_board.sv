//============================================================================
//
//  sidearms_board.sv - Capcom Side Arms board (CapcomZ80 variants 19-22)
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
//  Based on MAME capcom/sidearms.cpp (Paul Leaman, Curt Coder, BSD-3-Clause)
//  Variants: 19 sidearms, 20 turtship, 21 dyger, 22 twinfalc / whizz
//
//============================================================================

module sidearms_board
(
    input  logic        clk,
    input  logic        reset,
    input  logic        pause,
    input  logic  [7:0] variant,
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
    output chip_pool_pkg::ym2151_i_t    ym2151_0_i,        // whizz
    input  chip_pool_pkg::ym2151_o_t    ym2151_0_o,

    output logic [17:0] rom0_a,
    input  logic  [7:0] rom0_d,

    output logic        mp_req,                            // DDR3 row client 1: bg tile map
    output logic [24:0] mp_addr,
    input  logic        mp_gnt,
    input  logic        mp_rdy,
    output logic        st_req,                            // DDR3 row client 2: star ROM
    output logic [24:0] st_addr,
    input  logic        st_gnt,
    input  logic        st_rdy,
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

wire g0 = variant == 8'd19;                              // sidearms: stars, bg pen 15 clear, YM2203 sound
wire gt = variant == 8'd20 || variant == 8'd21;          // turtship map
wire gs = variant == 8'd21 || variant == 8'd22;          // dyger / whizz: simple sprite order
wire gw = variant == 8'd22;                              // whizz map, YM2151

//--------------------------------------------------------------------------- clocks

logic [3:0] c12;
always_ff @(posedge clk) c12 <= (reset || c12 == 4'd11) ? 4'd0 : c12 + 4'd1;
wire run = !pause;
wire mce = (c12 == 4'd3 || c12 == 4'd9) && run;          // 8 MHz
wire sce = c12 == 4'd0 && run;                           // 4 MHz
wire yce = c12 == 4'd6 && run;                           // 4 MHz YM2203 / YM2151
wire m_slot = c12 < 4'd3 || (c12 >= 4'd6 && c12 < 4'd9);

//--------------------------------------------------------------------------- main CPU

wire [15:0] ma     = z80r_0_o.a;
wire        m_mreq = !z80r_0_o.mreq_n && z80r_0_o.rfsh_n;
wire        m_rd   = !z80r_0_o.rd_n;
wire        m_wr   = !z80r_0_o.wr_n;
wire        m_inta = !z80r_0_o.m1_n && !z80r_0_o.iorq_n;
wire        m_mwr  = m_mreq && m_wr;

wire sel_rom = !ma[15];
wire sel_bnk = ma[15:14] == 2'b10;
wire sel_pal = gt ? ma[15:11] == 5'b11100 : ma[15:11] == 5'b11000;
wire sel_io  = gt ? ma[15:4] == 12'hE80 : ma[15:4] == 12'hC80;
wire sel_tx  = gt ? ma[15:12] == 4'hF : ma[15:12] == 4'hD;          // codes (ma[11] = 0) / attributes (1)
wire sel_ram = gt ? ma[15:12] == 4'hC : ma[15:12] == 4'hE;
wire sel_spr = gt ? ma[15:12] == 4'hD : ma[15:12] == 4'hF;
wire [3:0] io = ma[3:0];

logic [7:0] latch0, scx0, scx1, scy0, scy1;
logic [2:0] bank;
logic       bgon, objon, staron, charon, flipon, hflop, slat_p;
logic [8:0] hcnt;
logic [7:0] vcnt;
logic [4:0] srst;                         // sound CPU reset pulse
logic       m_wr_d;
always_ff @(posedge clk) m_wr_d <= m_mwr && sel_io;
wire        io_wstb = m_mwr && sel_io && !m_wr_d;
wire        s_lat_rd;

always_ff @(posedge clk) begin
    if (srst != 5'd0) srst <= srst - 5'd1;
    if (io_wstb) begin
        case (io)
            4'h0: begin latch0 <= z80r_0_o.dout; slat_p <= 1'b1; end
            4'h1: bank <= gw ? {1'b0, z80r_0_o.dout[6], z80r_0_o.dout[7]} : z80r_0_o.dout[2:0];
            4'h4: begin
                if (z80r_0_o.dout[4]) srst <= 5'd31;
                if (staron != z80r_0_o.dout[5]) begin
                    staron <= z80r_0_o.dout[5];
                    hflop  <= 1'b1;
                    hcnt   <= 9'd0;
                    vcnt   <= 8'd0;
                end
                charon <= z80r_0_o.dout[6];
                flipon <= z80r_0_o.dout[7];
            end
            4'h5: if (!gw) begin
                hcnt <= hcnt + 9'd1;
                if (hcnt[8:0] == 9'h0FF) hflop <= !hflop;                  // bit 8 rises
            end
            4'h6: if (!gw) vcnt <= vcnt + 8'd1;
            4'h8: scx0 <= z80r_0_o.dout;
            4'h9: scx1 <= z80r_0_o.dout;
            4'hA: scy0 <= z80r_0_o.dout;
            4'hB: scy1 <= z80r_0_o.dout;
            4'hC: begin
                bgon  <= z80r_0_o.dout[0];
                objon <= z80r_0_o.dout[1];
            end
            default: ;
        endcase
    end
    if (s_lat_rd) slat_p <= 1'b0;
    if (reset) begin
        latch0 <= 8'd0; scx0 <= 8'd0; scx1 <= 8'd0; scy0 <= 8'd0; scy1 <= 8'd0; bank <= 3'd0; bgon <= 1'b0;
        objon <= 1'b0; staron <= 1'b0; charon <= 1'b0; flipon <= 1'b0; hflop <= 1'b1; hcnt <= 9'd0; vcnt <= 8'd0;
        srst <= 5'd0; slat_p <= 1'b0;
    end
end

wire        vblank = cv_o.vc < 9'd16 || cv_o.vc >= 9'd240;
wire  [7:0] sys_v  = {in_ports[7:4], vblank, in_ports[2:0]};
wire  [7:0] in3_v  = {in_ports[55:53], vblank, in_ports[51:48]};
logic [7:0] io_d;
always_comb begin
    io_d = 8'hFF;
    if (gt) begin
        io_d = {3'b000, in_ports[{3'd4, io[2:0]}], in_ports[{3'd3, io[2:0]}], in_ports[{3'd2, io[2:0]}], in_ports[{3'd1, io[2:0]}],
                sys_v[io[2:0]]};
        if (io[3]) io_d = 8'hFF;
    end else if (gw) begin
        case (io)
            4'h0: io_d = in_ports[7:0];
            4'h1: io_d = in_ports[15:8];
            4'h2: io_d = in_ports[23:16];
            4'h3: io_d = in_ports[31:24];
            4'h4: io_d = in_ports[39:32];
            4'h5: io_d = in_ports[47:40];
            4'h6: io_d = in3_v;
            4'h7: io_d = in_ports[63:56];
            default: ;
        endcase
    end else begin
        case (io)
            4'h0: io_d = sys_v;
            4'h1: io_d = in_ports[15:8];
            4'h2: io_d = in_ports[23:16];
            4'h3: io_d = in_ports[31:24];
            4'h4: io_d = in_ports[39:32];
            4'h5: io_d = in_ports[47:40];
            default: ;
        endcase
    end
end

// rom0 shared: main address in clocks 0-2 / 6-8 of 12, sound in 3-5 / 9-11; bytes latched at the slot's last clock
logic [7:0] main_q, snd_q;
wire [16:0] b_off   = 17'h08000 + {bank, ma[13:0]};
wire [23:0] m_rom   = sel_bnk ? (b_off[16] ? rom_base[1] + {8'd0, b_off[15:0]} : rom_base[0] + {8'd0, b_off[15:0]})
                              : rom_base[0] + {8'd0, ma};
wire [15:0] sa      = z80r_1_o.a;
wire [23:0] s_rom_a = rom_base[2] + {8'd0, sa};
assign rom0_a = m_slot ? m_rom[17:0] : s_rom_a[17:0];
always_ff @(posedge clk) begin
    if (c12 == 4'd2 || c12 == 4'd8)  main_q <= rom0_d;
    if (c12 == 4'd5 || c12 == 4'd11) snd_q  <= rom0_d;
end

logic [7:0] m_di;
always_comb begin
    if (m_inta)                  m_di = 8'hFF;
    else if (sel_rom || sel_bnk) m_di = main_q;
    else if (sel_io)             m_di = io_d;
    else if (sel_tx)             m_di = ma[11] ? pr_o[5].a_q : pr_o[3].a_q;
    else if (sel_ram)            m_di = pr_o[0].a_q;
    else if (sel_spr)            m_di = pr_o[1].a_q;
    else                         m_di = 8'hFF;
end

// I/O 2: sprite list -> buffer, the CPU held from the cycle's start until done
localparam logic [1:0] DMA_IDLE = 2'd0, DMA_RUN = 2'd1, DMA_DONE = 2'd2;
logic [1:0]  dma_st;
logic [11:0] dma_a, dma_wa;
logic        dma_wr;
wire         dma_hit = m_mreq && !m_rd && sel_io && io == 4'h2;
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
    if (reset) dma_st <= DMA_IDLE;
end
wire dma_busy = dma_st == DMA_RUN || dma_wr;

// main IRQ at lines 112 / 240, held until acknowledged
wire  lstart = cv_o.ce_pix && cv_o.hc == 10'd0;
logic m_int;
always_ff @(posedge clk) begin
    if (lstart && (cv_o.vc == 9'd112 || cv_o.vc == 9'd240)) m_int <= 1'b1;
    if (m_inta || reset) m_int <= 1'b0;
end

assign z80r_0_i.reset_n = !reset;
assign z80r_0_i.ce      = mce;
assign z80r_0_i.wait_n  = !((dma_hit && dma_st == DMA_IDLE) || dma_busy);
assign z80r_0_i.int_n   = !m_int;
assign z80r_0_i.nmi_n   = 1'b1;
assign z80r_0_i.di      = m_di;

//--------------------------------------------------------------------------- sound CPU, YM2203s / YM2151

wire        s_mreq = !z80r_1_o.mreq_n && z80r_1_o.rfsh_n;
wire        s_rd   = !z80r_1_o.rd_n;
wire        s_wr   = !z80r_1_o.wr_n;
wire        s_inta = !z80r_1_o.m1_n && !z80r_1_o.iorq_n;
wire        s_io   = !z80r_1_o.iorq_n && z80r_1_o.m1_n;
wire        s_rom  = !sa[15];
wire        s_ram  = gw ? sa[15:11] == 5'b11111 : sa[15:11] == 5'b11000;     // whizz f800-ffff, else c000-c7ff
wire        s_lat  = gw ? (s_io && sa[7:0] == 8'hC0) : (s_mreq && sa[15:12] == 4'hD);
wire        s_ym   = !gw && s_mreq && sa[15:12] == 4'hF;
wire        s_opm  = gw && s_io && sa[7:1] == 7'd0;
logic       s_rd_d;
always_ff @(posedge clk) s_rd_d <= s_rd && s_lat;
assign s_lat_rd = s_rd && s_lat && !s_rd_d;

logic [7:0] s_di;
always_comb begin
    if (s_inta)                s_di = 8'hFF;
    else if (s_opm)            s_di = ym2151_0_o.dout;
    else if (s_lat)            s_di = latch0;
    else if (s_io)             s_di = 8'hFF;
    else if (s_rom)            s_di = snd_q;
    else if (s_ram && s_mreq)  s_di = pr_o[4].a_q;
    else if (s_ym)             s_di = sa[1] ? ym2203_1_o.dout : ym2203_0_o.dout;
    else                       s_di = 8'hFF;
end

assign z80r_1_i.reset_n = !(reset || srst != 5'd0);
assign z80r_1_i.ce      = sce;
assign z80r_1_i.wait_n  = 1'b1;
assign z80r_1_i.int_n   = gw ? !slat_p : ym2203_0_o.irq_n;
assign z80r_1_i.nmi_n   = 1'b1;
assign z80r_1_i.di      = s_di;

wire s_ym0w = s_ym && s_wr && !sa[1];
wire s_ym1w = s_ym && s_wr && sa[1];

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

assign ym2151_0_i.rst  = reset || !gw;
assign ym2151_0_i.ce   = yce;
assign ym2151_0_i.ic_n = !(reset || !gw);
assign ym2151_0_i.cs_n = !s_opm;
assign ym2151_0_i.we_n = !(s_opm && s_wr);
assign ym2151_0_i.rd_n = !(s_opm && s_rd);
assign ym2151_0_i.a0   = sa[0];
assign ym2151_0_i.din  = z80r_1_o.dout;

// YM2203: SSG x 1 / 8, FM x 13 / 64 (the fleet's YM2203 level, SSG : FM as the board's 0.15 : 0.25); YM2151:
// (left + right) / 2; saturated
wire signed [21:0] ssg22 = {8'd0, ym2203_0_o.ssg_a} + {8'd0, ym2203_0_o.ssg_b} + {8'd0, ym2203_0_o.ssg_c}
                         + {8'd0, ym2203_1_o.ssg_a} + {8'd0, ym2203_1_o.ssg_b} + {8'd0, ym2203_1_o.ssg_c};
wire signed [21:0] fm22  = {{6{ym2203_0_o.fm[15]}}, ym2203_0_o.fm} + {{6{ym2203_1_o.fm[15]}}, ym2203_1_o.fm};
wire signed [21:0] opm22 = {{6{ym2151_0_o.left[15]}}, ym2151_0_o.left} + {{6{ym2151_0_o.right[15]}}, ym2151_0_o.right};
wire signed [21:0] mix22 = gw ? (opm22 >>> 1) : ((ssg22 >>> 3) + ((fm22 * 22'sd13) >>> 6));
always_ff @(posedge clk)
    audio <= (mix22 > 22'sd32767) ? 16'sh7FFF : (mix22 < -22'sd32768) ? 16'sh8000 : mix22[15:0];

//--------------------------------------------------------------------------- bg tile map reads: 2-row cache (DDR3 client 1)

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

//--------------------------------------------------------------------------- stars (sidearms): one line ahead into B7

// line L + 1 at the start of line L: the 16 ROM bytes at 0x3000 + 16 x (vcount + line), then x 64..447 in the star
// circuit's order (rejections 1 / 2, latch reload after hadd = 1 1111, rejection 3, colour latch[7:5])
localparam logic [2:0] G_IDLE = 3'd0, G_REQ = 3'd1, G_GNT = 3'd2, G_WT = 3'd3, G_INIT = 3'd4, G_RUN = 3'd5;
logic [2:0]  g_st;
logic        g_r;                         // row being fetched (0 / 1)
logic [63:0] g_row0, g_row1;
logic [8:0]  g_x, g_ln, g_prev;
logic [7:0]  g_vadd, g_hc, g_lat;
logic        g_on, g_hf;
wire  [8:0]  g_nl    = (cv_o.vc == 9'd255) ? 9'd0 : cv_o.vc + 9'd1;
wire  [7:0]  g_yl    = cv_o.flip ? 8'd255 - g_nl[7:0] : g_nl[7:0];
wire  [8:0]  g_hadd  = {1'b0, g_hc} + {1'b0, g_x[7:0]};
wire [127:0] g_rows  = {g_row1, g_row0};
wire  [3:0]  g_ri    = {g_hf ^ g_hadd[8], g_hadd[7:5]};
wire  [7:0]  g_rb    = g_rows[{g_ri, 3'b000} +: 8];
wire  [8:0]  g_h0    = ({1'b0, g_hc} + 9'd64) & 9'h1E0;
wire  [3:0]  g_ri0   = {g_hf ^ g_h0[8], g_h0[7:5]};
wire         g_rj    = !(g_vadd[2] ^ g_x[5]) || g_vadd[1] || g_hadd[2];          // rejections 1, 2
wire  [7:0]  g_latn  = (g_prev[4:0] == 5'h1F) ? g_rb : g_lat;                  // reload after 1 1111
wire         g_pix   = g_on && !g_rj && ((g_latn[4:0] ^ g_hadd[4:0] ^ 5'h01) == 5'h1F);   // rejection 3
wire  [2:0]  g_col   = g_latn[7:5];
always_ff @(posedge clk) begin
    case (g_st)
        G_IDLE: if (lstart) begin
            g_ln   <= g_nl;
            g_vadd <= vcnt + g_yl;
            g_hc   <= hcnt[7:0];
            g_hf   <= hflop;
            g_on   <= g0 && staron;
            g_r    <= 1'b0;
            g_x    <= 9'd64;
            g_prev <= {1'b0, hcnt[7:0]} + 9'd63;
            g_st   <= (g0 && staron) ? G_REQ : G_RUN;
        end
        G_REQ: g_st <= G_GNT;
        G_GNT: if (st_gnt) g_st <= G_WT;
        G_WT: if (st_rdy) begin
            if (g_r) begin
                g_row1 <= dr_q;
                g_st   <= G_INIT;
            end else begin
                g_row0 <= dr_q;
                g_r    <= 1'b1;
                g_st   <= G_REQ;
            end
        end
        G_INIT: begin
            g_lat <= g_rows[{g_ri0, 3'b000} +: 8];
            g_st  <= G_RUN;
        end
        G_RUN: begin
            if (!g_rj) g_lat <= g_latn;
            g_prev <= g_hadd;
            g_x    <= g_x + 9'd1;
            if (g_x == 9'd447) g_st <= G_IDLE;
        end
        default: g_st <= G_IDLE;
    endcase
    if (reset) g_st <= G_IDLE;
end
assign st_req  = g_st == G_REQ;
assign st_addr = {1'b0, rom_base[12]} + {9'd0, 4'h3, g_vadd, g_r, 3'b000};

// display side: the star of this pixel (same timing as the engine's line buffer read)
logic [9:0] sb_r;
wire  [9:0] sb_a   = {cv_o.vc[0], cv_o.flip ? 9'd447 - cv_o.hc[8:0] : cv_o.hc[8:0] + 9'd64};
wire  [9:0] sb_ab  = cv_o.ce_pix ? sb_a : sb_r;
logic [3:0] star_q;
always_ff @(posedge clk) begin
    if (cv_o.ce_pix) sb_r <= sb_a;
    if (cv_o.ph == 4'd1) star_q <= pr_o[7].b_q[3:0];
end

//--------------------------------------------------------------------------- video: scanner (items for the engine)

localparam logic [4:0] SC_IDLE = 5'd0, T_ADDR = 5'd1, MR_CHK = 5'd2, MR_REQ = 5'd3, MR_GNT = 5'd4, MR_WT = 5'd5,
                       T_GOT = 5'd6, T_P = 5'd7, S_A = 5'd8, S_B = 5'd9, S_C = 5'd10, S_D = 5'd11, S_E = 5'd12,
                       S_F = 5'd13, S_G = 5'd14, S_P0 = 5'd15, S_P1 = 5'd16, S_NX = 5'd17, F_A = 5'd18, F_B = 5'd19,
                       F_C = 5'd20, F_P = 5'd21, SC_EOL = 5'd22;
logic [4:0] sc;
logic [7:0] y;
logic [6:0] k;
logic [1:0] tc, sr;
logic [7:0] t_code, t_attr, o0, o1, o2, o3, o5;

// bg: 128 x 128 tiles of 32 x 32, 12-bit scroll (screen x 64 = engine x 0); map byte {row[6:3], col, row[2:0], 0}
wire [11:0] scx    = {scx1[3:0], scx0};
wire [11:0] scy    = {scy1[3:0], scy0};
wire [11:0] bx0    = scx + 12'd64;
wire [11:0] bmx    = bx0 + {3'd0, k[3:0], 5'd0};
wire [11:0] bmy    = scy + {4'd0, y};
wire [14:0] bg_off = {bmy[11:8], bmx[11:5], bmy[7:5], 1'b0};
wire signed [10:0] b_x = $signed({2'b00, k[3:0], 5'd0}) - $signed({6'd0, bx0[4:0]}) + $signed({6'd0, tc, 3'd0});
wire        b_fx   = t_attr[1];
wire        b_fy   = t_attr[2];
wire  [9:0] b_code = g0 ? {1'b0, t_attr[0], t_code} : {t_attr[7], t_attr[0], t_code};
wire  [4:0] b_col  = g0 ? t_attr[7:3] : {1'b0, t_attr[6:3]};

// sprites: the list order by region (first / last entry, each walked last to first)
function automatic [6:0] sp_first(input logic simple, input logic [1:0] r);
    if (simple) sp_first = 7'd127;
    else case (r)
        2'd0:    sp_first = 7'd63;
        2'd1:    sp_first = 7'd127;
        2'd2:    sp_first = 7'd119;
        default: sp_first = 7'd55;
    endcase
endfunction
function automatic [6:0] sp_last(input logic simple, input logic [1:0] r);
    if (simple) sp_last = 7'd0;
    else case (r)
        2'd0:    sp_last = 7'd56;
        2'd1:    sp_last = 7'd112;
        2'd2:    sp_last = 7'd64;
        default: sp_last = 7'd0;
    endcase
endfunction
wire        sp_end  = k == sp_last(gs, sr) && (gs || sr == 2'd3);
wire  [7:0] sp_o    = y - o2;
wire        sp_in   = o2 != 8'd0 && o5 != 8'hC3 && y >= o2 && sp_o < 8'd16;
wire signed [10:0] sp_x = $signed({2'b00, o1[4], o3}) - 11'sd64;

// text: 64 x 32 of 8 x 8, screen x 64-447 = columns 8-55
wire  [5:0] f_c    = k[5:0] + 6'd8;
wire [10:0] f_ca   = {y[7:3], f_c};

always_comb begin
    pr_i = '0;
    // work RAM: A = main CPU, B = hiscore
    pr_i[0].a_addr = {4'd0, ma[11:0]};
    pr_i[0].a_d    = z80r_0_o.dout;
    pr_i[0].a_we   = m_mwr && sel_ram;
    pr_i[0].b_addr = {4'd0, hs_address[11:0]};
    pr_i[0].b_d    = hs_data_in;
    pr_i[0].b_we   = hs_write;
    // sprite list: A = main CPU / copy reads
    pr_i[1].a_addr = {4'd0, dma_st == DMA_RUN ? dma_a : ma[11:0]};
    pr_i[1].a_d    = z80r_0_o.dout;
    pr_i[1].a_we   = m_mwr && sel_spr && dma_st != DMA_RUN;
    // sprite buffer: A = copy writes, B = scanner
    pr_i[2].a_addr = {4'd0, dma_wa};
    pr_i[2].a_d    = pr_o[1].a_q;
    pr_i[2].a_we   = dma_wr;
    pr_i[2].b_addr = {4'd0, k, 2'd0, sc == S_A ? 3'd0 : sc == S_B ? 3'd1 : sc == S_C ? 3'd2 : sc == S_D ? 3'd3 : 3'd5};
    // text codes / attributes
    pr_i[3].a_addr = {5'd0, ma[10:0]};
    pr_i[3].a_d    = z80r_0_o.dout;
    pr_i[3].a_we   = m_mwr && sel_tx && !ma[11];
    pr_i[3].b_addr = {5'd0, f_ca};
    pr_i[5].a_addr = {5'd0, ma[10:0]};
    pr_i[5].a_d    = z80r_0_o.dout;
    pr_i[5].a_we   = m_mwr && sel_tx && ma[11];
    pr_i[5].b_addr = {5'd0, f_ca};
    // sound RAM
    pr_i[4].a_addr = {5'd0, sa[10:0]};
    pr_i[4].a_d    = z80r_1_o.dout;
    pr_i[4].a_we   = s_mreq && s_wr && s_ram;
    // palette: A = CPU writes, B = colour pipeline
    pr_i[6].a_addr = {5'd0, ma[10:0]};
    pr_i[6].a_d    = z80r_0_o.dout;
    pr_i[6].a_we   = m_mwr && sel_pal;
    pr_i[6].b_addr = {5'd0, cv_o.ph == 4'd3, idx};
    // star lines: A = generator, B = display
    pr_i[7].a_addr = {6'd0, g_ln[0], g_x};
    pr_i[7].a_d    = {4'd0, g_pix, g_col};
    pr_i[7].a_we   = g_st == G_RUN;
    pr_i[7].b_addr = {6'd0, sb_ab};
end

assign hs_data_out = pr_o[0].b_q;

capvid_pkg::item_t it_c;
capvid_pkg::raster_t r_c;
capvid_pkg::mode_t [7:0] md_c;
always_comb begin
    it_c = '0;
    case (sc)
        T_P: begin
            it_c.mode    = 3'd1;
            it_c.code    = {3'd0, b_code};
            it_c.row     = b_fy ? ~bmy[4:0] : bmy[4:0];
            it_c.col     = b_fx ? ~tc : tc;
            it_c.flipx   = b_fx;
            it_c.x       = b_x;
            it_c.pal     = {4'd0, b_col};
            it_c.layer   = 3'd1;
            it_c.tr_mask = g0 ? 16'h8000 : 16'h0000;
        end
        S_P0, S_P1: begin
            it_c.mode    = 3'd2;
            it_c.code    = {2'd0, o1[7:5], o0};
            it_c.row     = {1'b0, sp_o[3:0]};
            it_c.col     = {1'b0, sc == S_P1};
            it_c.x       = sp_x + (sc == S_P1 ? 11'sd8 : 11'sd0);
            it_c.pal     = {5'd0, o1[3:0]};
            it_c.layer   = 3'd2;
            it_c.tr_mask = 16'h8000;
        end
        default: begin                    // F_P
            it_c.mode    = 3'd0;
            it_c.code    = {3'd0, t_attr[7:6], t_code};
            it_c.row     = {2'b00, y[2:0]};
            it_c.x       = $signed({2'b00, k[5:0], 3'd0});
            it_c.pal     = {3'd0, t_attr[5:0]};
            it_c.layer   = 3'd3;
            it_c.tr_mask = 16'h0008;
        end
    endcase
end

assign cv_i.it       = it_c;
assign cv_i.r        = r_c;
assign cv_i.modes    = md_c;
assign cv_i.flip     = flipon;
assign cv_i.it_valid = sc == T_P || sc == S_P0 || sc == S_P1 || sc == F_P;
assign cv_i.it_eol   = sc == SC_EOL;
assign mp_req        = sc == MR_REQ;

always_ff @(posedge clk) begin
    case (sc)
        SC_IDLE: if (cv_o.scan_go) begin
            y  <= cv_o.scan_y[7:0];
            k  <= (!bgon && objon) ? sp_first(gs, 2'd0) : 7'd0;
            sr <= 2'd0;
            sc <= bgon ? T_ADDR : (objon ? S_A : (charon ? F_A : SC_EOL));
        end
        // bg: 13 tiles of 4 columns
        T_ADDR: begin
            mr_addr <= {1'b0, rom_base[9]} + {10'd0, bg_off};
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
                if (k == 7'd12) begin
                    k  <= objon ? sp_first(gs, 2'd0) : 7'd0;
                    sr <= 2'd0;
                    sc <= objon ? S_A : (charon ? F_A : SC_EOL);
                end else begin
                    k  <= k + 7'd1;
                    sc <= T_ADDR;
                end
            end
        end
        // sprites: bytes 0, 1, 2, 3, 5
        S_A: sc <= S_B;
        S_B: begin o0 <= pr_o[2].b_q; sc <= S_C; end
        S_C: begin o1 <= pr_o[2].b_q; sc <= S_D; end
        S_D: begin o2 <= pr_o[2].b_q; sc <= S_E; end
        S_E: begin o3 <= pr_o[2].b_q; sc <= S_F; end
        S_F: begin o5 <= pr_o[2].b_q; sc <= S_G; end
        S_G: sc <= sp_in ? S_P0 : S_NX;
        S_P0: if (cv_o.it_ready) sc <= S_P1;
        S_P1: if (cv_o.it_ready) sc <= S_NX;
        S_NX: begin
            if (sp_end) begin
                k  <= 7'd0;
                sc <= charon ? F_A : SC_EOL;
            end else if (k == sp_last(gs, sr)) begin
                sr <= sr + 2'd1;
                k  <= sp_first(gs, sr + 2'd1);
                sc <= S_A;
            end else begin
                k  <= k - 7'd1;
                sc <= S_A;
            end
        end
        F_A: sc <= F_B;
        F_B: begin t_code <= pr_o[3].b_q; t_attr <= pr_o[5].b_q; sc <= F_P; end
        F_P: if (cv_o.it_ready) begin
            k  <= k + 7'd1;
            sc <= (k == 7'd47) ? SC_EOL : F_A;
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
    r_c.htot   = 10'd512;
    r_c.hvis   = 10'd384;
    r_c.hs0    = 10'd424;
    r_c.hs1    = 10'd456;
    r_c.vtot   = 9'd256;
    r_c.vs     = 9'd16;
    r_c.ve     = 9'd240;
    r_c.vs0    = 9'd248;
    r_c.vs1    = 9'd251;
    r_c.vmir   = 9'd255;
    r_c.pixdiv = 4'd6;
    md_c       = '0;
    md_c[0].fmt    = capvid_pkg::FMT_C8X2;      // text chars, planes {4, 0}
    md_c[0].base   = {1'b0, rom_base[5]};
    md_c[1].fmt    = capvid_pkg::FMT_T32X4;     // bg: 2 x 0x20000 (sidearms) / 0x40000
    md_c[1].base   = {1'b0, rom_base[6]};
    md_c[1].stride = g0 ? 25'h20000 : 25'h40000;
    md_c[2].fmt    = capvid_pkg::FMT_S16X4;     // sprites: 2 x 0x20000
    md_c[2].base   = {1'b0, rom_base[8]};
    md_c[2].stride = 25'h20000;
end

//--------------------------------------------------------------------------- colour: palette RAM, xBRG 444 ({high, low})

logic [9:0] idx;
always_comb begin
    case (cv_o.pix[15:13])
        3'd1:    idx = {1'b0, cv_o.pix[8:4], cv_o.pix[3:0]};          // bg 0x000 + 16c
        3'd2:    idx = {2'b10, cv_o.pix[7:4], cv_o.pix[3:0]};         // sprites 0x200 + 16c
        3'd3:    idx = {2'b11, cv_o.pix[9:4], cv_o.pix[1:0]};         // text 0x300 + 4c
        default: idx = star_q[3] ? {7'b1101111, star_q[2:0]} : 10'd0;  // stars 0x378 + c, else pen 0
    endcase
end

logic [7:0] cl, ch;
always_ff @(posedge clk) begin
    if (cv_o.ph == 4'd3) cl <= pr_o[6].b_q;
    if (cv_o.ph == 4'd4) ch <= pr_o[6].b_q;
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
