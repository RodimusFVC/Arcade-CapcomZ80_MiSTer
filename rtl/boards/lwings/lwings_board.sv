//============================================================================
//
//  lwings_board.sv - Capcom Legendary Wings board (CapcomZ80 variants 9-14)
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
//  Based on MAME capcom/lwings.cpp (Paul Leaman, BSD-3-Clause)
//  Variants: 9 sectionz, 10 lwings, 11 trojan, 12 avengers, 13 buraikenb, 14 fball
//
//============================================================================

module lwings_board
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
    output chip_pool_pkg::z80r_i_t      z80r_2_i,          // ADPCM Z80 (trojan family)
    input  chip_pool_pkg::z80r_o_t      z80r_2_o,
    output chip_pool_pkg::mcs51_i_t     mcs51_0_i,         // i8751 (avengers)
    input  chip_pool_pkg::mcs51_o_t     mcs51_0_o,
    output chip_pool_pkg::ym2203sv_i_t  ym2203_0_i,
    input  chip_pool_pkg::ym2203sv_o_t  ym2203_0_o,
    output chip_pool_pkg::ym2203sv_i_t  ym2203_1_i,
    input  chip_pool_pkg::ym2203sv_o_t  ym2203_1_o,
    output chip_pool_pkg::msm5205_i_t   msm5205_0_i,
    input  chip_pool_pkg::msm5205_o_t   msm5205_0_o,
    output chip_pool_pkg::okim6295_i_t  okim6295_0_i,      // fball
    input  chip_pool_pkg::okim6295_o_t  okim6295_0_o,

    output logic [17:0] rom0_a,
    input  logic  [7:0] rom0_d,
    output logic [17:0] rom1_a,
    input  logic  [7:0] rom1_d,

    output logic        dr_req,                            // DDR3 row client 1: bg2 tile map ROM
    output logic [24:0] dr_addr,
    input  logic        dr_gnt,
    input  logic        dr_rdy,
    input  logic [63:0] dr_q,
    output logic        ddr_byte_en,                       // DDR3 byte port: fball OKI samples
    output logic [24:0] ddr_byte_addr,
    input  logic  [7:0] ddr_byte_q,
    input  logic        ddr_byte_rdy,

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

wire v_sz  = variant == 8'd9;
wire v_tro = variant == 8'd11 || variant == 8'd12 || variant == 8'd13;    // trojan family: bg2, ADPCM, trojan map
wire v_av  = variant == 8'd12;
wire v_r90 = variant == 8'd12 || variant == 8'd13;                         // avengers / buraiken: trojan sprites ROT90
wire v_fb  = variant == 8'd14;
wire m6mhz = !(variant == 8'd9 || variant == 8'd11);

//--------------------------------------------------------------------------- clocks, boot (avengers MCU program copy)

logic [4:0] cdiv;
always_ff @(posedge clk) cdiv <= reset ? 5'd0 : cdiv + 5'd1;
wire run = !pause;
logic boot;                               // avengers: copying the MCU program, every CPU held
wire cpu_rst = reset || boot;
wire mce = (m6mhz ? cdiv[2:0] == 3'd4 : cdiv[3:0] == 4'd4) && run;
wire sce = cdiv[3:0] == 4'd8 && run;      // 3 MHz
wire ace = cdiv[3:0] == 4'd0 && run;      // 3 MHz ADPCM CPU
wire yce = cdiv == 5'd20 && run;          // 1.5 MHz
wire uce = cdiv[2:0] == 3'd6 && run;      // 6 MHz MCU oscillator
logic [5:0] okdiv;
always_ff @(posedge clk) okdiv <= (reset || okdiv == 6'd47) ? 6'd0 : okdiv + 6'd1;
wire oce = okdiv == 6'd0 && run;          // 1 MHz OKI

logic [12:0] bc;                          // copy counter (0x1000 = done)
always_ff @(posedge clk) begin
    if (boot) begin
        bc <= bc + 13'd1;
        if (bc == 13'h1000) boot <= 1'b0;
    end
    if (reset) begin
        boot <= v_av;
        bc   <= 13'd0;
    end
end

//--------------------------------------------------------------------------- main CPU

wire [15:0] ma     = z80r_0_o.a;
wire        m_mreq = !z80r_0_o.mreq_n;
wire        m_rd   = !z80r_0_o.rd_n;
wire        m_wr   = !z80r_0_o.wr_n;
wire        m_inta = !z80r_0_o.m1_n && !z80r_0_o.iorq_n;
wire        m_mwr  = m_mreq && m_wr;

wire sel_rom = !ma[15];
wire sel_bnk = ma[15:14] == 2'b10;
wire sel_ram = ma[15:13] == 3'b110;       // c000-dfff
wire sel_fg  = ma[15:11] == 5'b11100;     // e000-e7ff
wire sel_bg  = ma[15:11] == 5'b11101;     // e800-efff
wire sel_pal = ma[15:11] == 5'b11110;     // f000-f7ff
wire sel_io  = ma[15:4]  == 12'hF80;      // f800-f80f
wire [3:0] io = ma[3:0];

logic [7:0] latch0, latch2, scx0, scx1, scy0, scy1, b2scx, b2img;
logic [7:0] mlat0, mlat1, mlat2, mdat0, mdat2, mctl;
logic       mlat0_p, slat_p;
logic       flip_g, nmi_mask, sprbank, snd_rst;
logic [1:0] bank;

// writes (one clk per bus cycle is enough: every register is level-safe; the latch pending flags set on the first clk)
logic m_wr_d;
always_ff @(posedge clk) m_wr_d <= m_mwr && sel_io;
wire  io_wstb = m_mwr && sel_io && !m_wr_d;

wire  s_lat_rd, s_ack_rd;                 // sound CPU reads of the latch (defined below)
wire  w_slat = v_av ? 1'b0 : (io_wstb && io == 4'hC);
always_ff @(posedge clk) begin
    if (io_wstb) begin
        if (!v_tro) begin
            case (io)
                4'h8: scx0 <= z80r_0_o.dout;
                4'h9: scx1 <= z80r_0_o.dout;
                4'hA: scy0 <= z80r_0_o.dout;
                4'hB: scy1 <= z80r_0_o.dout;
                default: ;
            endcase
        end else begin
            case (io)
                4'h0: scx0  <= z80r_0_o.dout;
                4'h1: scx1  <= z80r_0_o.dout;
                4'h2: scy0  <= z80r_0_o.dout;
                4'h3: scy1  <= z80r_0_o.dout;
                4'h4: b2scx <= z80r_0_o.dout;
                4'h5: b2img <= z80r_0_o.dout;
                4'hD: latch2 <= z80r_0_o.dout;
                default: ;
            endcase
            if (v_av && io == 4'h9) begin mlat0 <= z80r_0_o.dout; mlat0_p <= 1'b1; end
            if (v_av && io == 4'hC) mlat1 <= z80r_0_o.dout;
        end
        if (io == 4'hE) begin
            flip_g   <= !z80r_0_o.dout[0];
            bank     <= z80r_0_o.dout[2:1];
            nmi_mask <= z80r_0_o.dout[3];
            sprbank  <= z80r_0_o.dout[4];
            snd_rst  <= z80r_0_o.dout[5];
        end
    end
    if (w_slat) begin latch0 <= z80r_0_o.dout; slat_p <= 1'b1; end
    // avengers MCU: P3 (control) writes
    if (v_av && mcs51_0_o.p_wr[0]) mdat0 <= mcs51_0_o.p0;
    if (v_av && mcs51_0_o.p_wr[2]) mdat2 <= mcs51_0_o.p2;
    if (v_av && mcs51_0_o.p_wr[3]) begin
        if (!mctl[6] && mcs51_0_o.p3[6]) begin
            mlat2  <= mdat0;
            latch0 <= mdat2;
            slat_p <= 1'b1;
        end
        if (mctl[7] != mcs51_0_o.p3[7]) mlat0_p <= 1'b0;
        mctl <= mcs51_0_o.p3;
    end
    if (s_lat_rd || s_ack_rd) slat_p <= 1'b0;
    if (cpu_rst) begin
        latch0 <= 8'd0; latch2 <= 8'd0; scx0 <= 8'd0; scx1 <= 8'd0; scy0 <= 8'd0; scy1 <= 8'd0; b2scx <= 8'd0;
        b2img <= 8'd0; mlat0 <= 8'd0; mlat1 <= 8'd0; mlat2 <= 8'd0; mdat0 <= 8'd0; mdat2 <= 8'd0; mctl <= 8'hFF;
        mlat0_p <= 1'b0; slat_p <= 1'b0; flip_g <= 1'b0; nmi_mask <= 1'b0; sprbank <= 1'b0; snd_rst <= 1'b0;
        bank <= 2'd0;
    end
end

// inputs: SERVICE, P1, P2, DSWA, DSWB (fball: SERVICE, P1, P2, DSWA, P3, P4)
logic [7:0] io_d;
always_comb begin
    io_d = 8'hFF;
    case (io)
        4'h8: io_d = in_ports[7:0];
        4'h9: io_d = in_ports[15:8];
        4'hA: io_d = in_ports[23:16];
        4'hB: io_d = v_tro ? in_ports[39:32] : in_ports[31:24];
        4'hC: io_d = v_tro ? in_ports[31:24] : (v_fb ? 8'hFF : in_ports[39:32]);
        4'hD: io_d = v_av ? mlat2 : (v_fb ? in_ports[39:32] : 8'hFF);
        4'hE: io_d = v_fb ? in_ports[47:40] : 8'hFF;
        default: ;
    endcase
end

logic [7:0] m_di;
always_comb begin
    if (m_inta)       m_di = 8'hFF;
    else if (sel_rom || sel_bnk) m_di = rom0_d;
    else if (sel_ram) m_di = pr_o[0].a_q;
    else if (sel_fg)  m_di = pr_o[3].a_q;
    else if (sel_bg)  m_di = pr_o[5].a_q;
    else if (sel_io)  m_di = io_d;
    else              m_di = 8'hFF;
end

wire [23:0] m_rom = sel_bnk ? rom_base[1] + {8'd0, bank, ma[13:0]} : rom_base[0] + {8'd0, ma};
assign rom0_a = m_rom[17:0];

// sprite copy: only in vblank (else ignored); the CPU held from the cycle's start until done
localparam logic [1:0] DMA_IDLE = 2'd0, DMA_RUN = 2'd1, DMA_DONE = 2'd2;
wire        vblank  = cv_o.vc < 9'd8 || cv_o.vc >= 9'd248;
logic [1:0] dma_st;
logic [8:0] dma_a, dma_wa;
logic       dma_wr;
wire        dma_hit = m_mreq && z80r_0_o.rfsh_n && !m_rd && ma == (v_tro ? 16'hF808 : 16'hF80D);
always_ff @(posedge clk) begin
    dma_wr <= 1'b0;
    case (dma_st)
        DMA_IDLE: if (dma_hit) begin
            dma_st <= vblank ? DMA_RUN : DMA_DONE;
            dma_a  <= 9'd0;
        end
        DMA_RUN: begin
            dma_wr <= 1'b1;
            dma_wa <= dma_a;
            dma_a  <= dma_a + 9'd1;
            if (dma_a == 9'h17F) dma_st <= DMA_DONE;
        end
        default: if (!dma_hit) dma_st <= DMA_IDLE;
    endcase
    if (cpu_rst) dma_st <= DMA_IDLE;
end
wire dma_busy = dma_st == DMA_RUN || dma_wr;

// main IRQ at line 128 (held until acknowledged), NMI at line 248 when enabled (a 64-clk pulse)
wire       lstart = cv_o.ce_pix && cv_o.hc == 10'd0;
logic      m_int;
logic [6:0] nmi_cnt;
always_ff @(posedge clk) begin
    if (lstart && cv_o.vc == 9'd128) m_int <= 1'b1;
    if (m_inta) m_int <= 1'b0;
    if (nmi_cnt != 7'd0) nmi_cnt <= nmi_cnt - 7'd1;
    if (lstart && cv_o.vc == 9'd248 && nmi_mask) nmi_cnt <= 7'd64;
    if (cpu_rst) begin
        m_int   <= 1'b0;
        nmi_cnt <= 7'd0;
    end
end

assign z80r_0_i.reset_n = !cpu_rst;
assign z80r_0_i.ce      = mce;
assign z80r_0_i.wait_n  = !((dma_hit && dma_st == DMA_IDLE) || dma_busy);
assign z80r_0_i.int_n   = !m_int;
assign z80r_0_i.nmi_n   = nmi_cnt == 7'd0;
assign z80r_0_i.di      = m_di;

//--------------------------------------------------------------------------- sound CPU (+ YM2203s / OKI)

wire [15:0] sa     = z80r_1_o.a;
wire        s_mreq = !z80r_1_o.mreq_n;
wire        s_rd   = !z80r_1_o.rd_n;
wire        s_wr   = !z80r_1_o.wr_n;
wire        s_inta = !z80r_1_o.m1_n && !z80r_1_o.iorq_n;
wire        s_rom  = v_fb ? sa[15:12] == 4'h0 : !sa[15];
wire        s_ram  = sa[15:11] == 5'b11000;                      // c000-c7ff
wire        s_lat  = v_fb ? sa[15:13] == 3'b100 : sa[15:11] == 5'b11001;     // fball 8000, else c800
wire        s_ack  = !v_fb && sa == 16'hE006;
wire        s_ym0  = !v_fb && s_mreq && s_wr && sa[15:13] == 3'b111 && sa[2:1] == 2'b00;
wire        s_ym1  = !v_fb && s_mreq && s_wr && sa[15:13] == 3'b111 && sa[2:1] == 2'b01;
wire        s_oki  = v_fb && sa[15:13] == 3'b111;
wire        s_okb  = v_fb && s_mreq && s_wr && sa[15:13] == 3'b101;

logic s_rd_d;
always_ff @(posedge clk) s_rd_d <= s_mreq && s_rd;
assign s_lat_rd = s_mreq && s_rd && !s_rd_d && s_lat && !v_fb;
assign s_ack_rd = s_mreq && s_rd && !s_rd_d && s_ack;

// program bytes: rom1 time-shared, sound CPU in clocks 0-7 of 16, ADPCM CPU in 8-15 (each CPU's address is stable
// between its clock enables, and its byte is latched before its next one); boot copy owns it while it runs
logic [7:0] snd_q, adp_q;
wire [15:0] aa = z80r_2_o.a;
wire [23:0] s_rom_a = rom_base[2] + {8'd0, sa};
wire [23:0] a_rom_a = rom_base[3] + {8'd0, aa};
wire [23:0] c_rom_a = rom_base[4] + {11'd0, bc};
always_comb begin
    if (boot)          rom1_a = c_rom_a[17:0];
    else if (cdiv[3])  rom1_a = a_rom_a[17:0];
    else               rom1_a = s_rom_a[17:0];
end
always_ff @(posedge clk) begin
    if (cdiv[3:0] == 4'd7)  snd_q <= rom1_d;
    if (cdiv[3:0] == 4'd15) adp_q <= rom1_d;
end

logic [7:0] s_di;
always_comb begin
    if (s_inta)                 s_di = 8'hFF;
    else if (s_rom)             s_di = snd_q;
    else if (s_ram)             s_di = pr_o[4].a_q;
    else if (s_lat)             s_di = latch0;
    else if (s_ack)             s_di = {slat_p, latch0[6:0]} | {latch0[7], 7'd0};
    else if (s_oki)             s_di = okim6295_0_o.dout;
    else                        s_di = 8'hFF;
end

// sound IRQ at lines 32 / 96 / 160 / 224
logic s_int;
always_ff @(posedge clk) begin
    if (lstart && cv_o.vc[5:0] == 6'd32 && cv_o.vc < 9'd256) s_int <= 1'b1;
    if (s_inta) s_int <= 1'b0;
    if (cpu_rst || snd_rst) s_int <= 1'b0;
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

// fball OKI: 0x00000-0x1ffff fixed, 0x20000-0x3ffff = 128K page a000[3:1] of the sample ROM (DDR3 byte port)
logic [2:0] okbank;
always_ff @(posedge clk) begin
    if (s_okb) okbank <= z80r_1_o.dout[3:1];
    if (cpu_rst) okbank <= 3'd0;
end
logic s_wr_d;
always_ff @(posedge clk) s_wr_d <= s_mreq && s_wr && s_oki;
wire [19:0] ok_off = okim6295_0_o.rom_addr[17] ? {okbank, okim6295_0_o.rom_addr[16:0]} : {3'd0, okim6295_0_o.rom_addr[16:0]};
wire [24:0] ok_a   = {1'b0, rom_base[10]} + {5'd0, ok_off};
assign ddr_byte_en   = v_fb;
assign ddr_byte_addr = ok_a;

assign okim6295_0_i.reset    = reset || !v_fb;
assign okim6295_0_i.cen      = oce;
assign okim6295_0_i.pin7     = 1'b1;
assign okim6295_0_i.vrst     = 1'b0;
assign okim6295_0_i.wr       = s_mreq && s_wr && s_oki && !s_wr_d;
assign okim6295_0_i.din      = z80r_1_o.dout;
assign okim6295_0_i.rom_data = ddr_byte_q;
assign okim6295_0_i.rom_ok   = ddr_byte_rdy;

//--------------------------------------------------------------------------- ADPCM CPU + MSM5205 (trojan family)

wire       a_inta = !z80r_2_o.m1_n && !z80r_2_o.iorq_n;
wire       a_io   = !z80r_2_o.iorq_n && z80r_2_o.m1_n;
wire       a_iow  = a_io && !z80r_2_o.wr_n;
logic      a_iow_d;
always_ff @(posedge clk) a_iow_d <= a_iow;
logic [3:0] msm_d;
logic       msm_rst, msm_s1, a_int;
logic [13:0] vck;
wire        vck_p = vck == (msm_s1 ? 14'd5999 : 14'd11999);
always_ff @(posedge clk) begin
    if (a_iow && !a_iow_d && aa[7:0] == 8'h01) begin
        msm_d   <= z80r_2_o.dout[3:0];
        msm_s1  <= z80r_2_o.dout[6];
        msm_rst <= z80r_2_o.dout[7];
    end
    if (run) vck <= vck_p ? 14'd0 : vck + 14'd1;
    if (run && vck_p) a_int <= 1'b1;
    if (a_inta) a_int <= 1'b0;
    if (cpu_rst) begin
        msm_d <= 4'd0; msm_s1 <= 1'b0; msm_rst <= 1'b1; a_int <= 1'b0; vck <= 14'd0;
    end
end

assign z80r_2_i.reset_n = !(cpu_rst || !v_tro);
assign z80r_2_i.ce      = ace;
assign z80r_2_i.wait_n  = 1'b1;
assign z80r_2_i.int_n   = !a_int;
assign z80r_2_i.nmi_n   = 1'b1;
assign z80r_2_i.di      = a_inta ? 8'hFF : a_io ? (aa[7:0] == 8'h00 ? latch2 : 8'hFF) : adp_q;

assign msm5205_0_i.step = run && vck_p;
assign msm5205_0_i.rst  = msm_rst || reset;
assign msm5205_0_i.data = msm_d;

//--------------------------------------------------------------------------- avengers MCU

assign mcs51_0_i.rst    = cpu_rst || !v_av;
assign mcs51_0_i.por    = reset;
assign mcs51_0_i.osc_ce = uce;
assign mcs51_0_i.rom_d  = (mcs51_0_o.rom_a[15:12] == 4'd0) ? pr_o[1].a_q : 8'h00;
assign mcs51_0_i.x_di   = 8'hFF;
assign mcs51_0_i.x_ack  = 1'b1;
assign mcs51_0_i.p0_in  = mctl[7] ? 8'hFF : mlat0;
assign mcs51_0_i.p1_in  = cv_o.vc[7:0];
assign mcs51_0_i.p2_in  = mctl[7] ? 8'hFF : mlat1;
assign mcs51_0_i.p3_in  = {5'b11111, !mlat0_p, 2'b11};

//--------------------------------------------------------------------------- audio

// YM: SSG 0.20, FM 0.10 per chip; MSM 0.50; OKI 1.0; x 2, saturated
wire signed [21:0] ssg22 = {8'd0, ym2203_0_o.ssg_a} + {8'd0, ym2203_0_o.ssg_b} + {8'd0, ym2203_0_o.ssg_c}
                         + {8'd0, ym2203_1_o.ssg_a} + {8'd0, ym2203_1_o.ssg_b} + {8'd0, ym2203_1_o.ssg_c};
wire signed [21:0] fm22  = {{6{ym2203_0_o.fm[15]}}, ym2203_0_o.fm} + {{6{ym2203_1_o.fm[15]}}, ym2203_1_o.fm};
wire signed [21:0] msm22 = {{10{msm5205_0_o.signal[11]}}, msm5205_0_o.signal};
wire signed [21:0] oki22 = {{2{okim6295_0_o.sample[19]}}, okim6295_0_o.sample};
wire signed [21:0] mix22 = v_fb ? (oki22 >>> 2) : (((ssg22 * 22'sd13) >>> 5) + ((fm22 * 22'sd13) >>> 6) + (v_tro ? msm22 * 22'sd16 : 22'sd0));
always_ff @(posedge clk)
    audio <= (mix22 > 22'sd32767) ? 16'sh7FFF : (mix22 < -22'sd32768) ? 16'sh8000 : mix22[15:0];

//--------------------------------------------------------------------------- bg2 tile map reads: 2-row cache (DDR3 client 1)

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
assign dr_addr = mr_addr;

//--------------------------------------------------------------------------- video: scanner (items for the engine)

localparam logic [4:0] SC_IDLE = 5'd0, MR_CHK = 5'd1, MR_REQ = 5'd2, MR_GNT = 5'd3, MR_WT = 5'd4,
                       B2_ADDR = 5'd5, B2_GOT = 5'd6, B2_P0 = 5'd7, B2_P1 = 5'd8,
                       B1_A = 5'd9, B1_B = 5'd10, B1_C = 5'd11, B1_P0 = 5'd12, B1_P1 = 5'd13,
                       S_A = 5'd14, S_B = 5'd15, S_C = 5'd16, S_D = 5'd17, S_E = 5'd18, S_F = 5'd19,
                       S_P0 = 5'd20, S_P1 = 5'd21, F_A = 5'd22, F_B = 5'd23, F_C = 5'd24, F_P = 5'd25,
                       SC_EOL = 5'd26, B1_NX = 5'd27;
logic [4:0] sc;
logic [7:0] y;
logic [6:0] k;
logic       front;                        // bg1 pass: 0 back (or the only one), 1 front half (trojan family)
logic [7:0] t_code, t_col, o0, o1, o2, o3, b2c, b2a;

// bg2 (trojan family): 32 x 16 map of 16 x 16, x scroll 8 bit; map byte (row x 0x800 + col x 2 + image x 0x20) & 0x7fff
wire  [8:0] b2mx   = {1'b0, b2scx} + {k[4:0], 4'd0};
wire [14:0] b2_ti  = {y[7:4], 11'd0} + {9'd0, b2mx[8:4], 1'b0} + {2'd0, b2img, 5'd0};
wire signed [10:0] b2_x = $signed({2'b00, k[4:0], 4'd0}) - $signed({7'd0, b2scx[3:0]});
wire        b2_fx  = b2a[4];
wire        b2_fy  = b2a[5];

// bg1: 512 x 512 RAM map (columns), x / y scroll
wire  [8:0] scx    = {scx1[0], scx0};
wire  [8:0] scy    = {scy1[0], scy0};
wire  [8:0] b1mx   = scx + {k[4:0], 4'd0};
wire  [8:0] b1my   = scy + {1'b0, y};
wire  [9:0] b1_ca  = {b1mx[8:4], b1my[8:4]};
wire signed [10:0] b1_x = $signed({2'b00, k[4:0], 4'd0}) - $signed({7'd0, scx[3:0]});
wire        b1_fx  = v_tro ? t_col[4] : t_col[3];
wire        b1_fy  = v_tro ? 1'b0 : t_col[4];
wire  [3:0] b1_r   = b1_fy ? ~b1my[3:0] : b1my[3:0];
wire        b1_grp = t_col[3];                                  // trojan family split group

// sprites: slot k = sprite 95 - k (back to front), from the buffer
wire  [6:0] sp_n   = 7'd95 - k;
wire signed [9:0] sp_y = (o2 > 8'hF8) ? $signed({2'b11, o2}) : $signed({2'b00, o2});
wire signed [9:0] sp_o = $signed({2'b00, y}) - sp_y;
wire        sp_in  = sp_o >= 10'sd0 && sp_o < 10'sd16;
wire [10:0] sp_cd  = v_tro ? {o1[7], o1[5], o1[6], o0} : {sprbank, o1[7:6], o0};
wire  [2:0] sp_col = v_tro ? o1[3:1] : o1[5:3];
wire        sp_fx  = v_tro ? (v_r90 ? 1'b0 : o1[4]) : o1[1];
wire        sp_fy  = v_tro ? (v_r90 ? !o1[4] : 1'b1) : o1[2];
wire signed [10:0] sp_x = $signed({3'b000, o3}) - $signed({2'b00, o1[0], 8'd0});

// fg
wire  [9:0] f_ca   = {y[7:3], k[4:0]};
wire        f_fx   = t_col[4];
wire        f_fy   = t_col[5];

// colour index of the pixel on the engine's pix (palette: high byte read at ph 2, low byte at ph 3)
wire  [2:0] p_lay = cv_o.pix[15:13];
wire  [8:0] p_pal = cv_o.pix[12:4];
wire  [3:0] p_pen = cv_o.pix[3:0];
logic [9:0] idx;
always_comb begin
    case (p_lay)
        3'd1:    idx = {3'b000, p_pal[2:0], p_pen};                                  // bg2: 0
        3'd2:    idx = v_tro ? {3'b010, p_pal[2:0], p_pen} : {3'b000, p_pal[2:0], p_pen}; // bg1: 256 / 0
        3'd3:    idx = v_tro ? {3'b101, p_pal[2:0], p_pen} : {3'b011, p_pal[2:0], p_pen}; // sprites: 640 / 384
        default: idx = v_tro ? {4'b1100, p_pal[3:0], p_pen[1:0]} : {4'b1000, p_pal[3:0], p_pen[1:0]}; // fg: 768 / 512
    endcase
end

always_comb begin
    pr_i = '0;
    // work RAM c000-dfff: A = main CPU / sprite copy reads, B = hiscore
    pr_i[0].a_addr = {3'd0, dma_st == DMA_RUN ? 13'h1E00 + {4'd0, dma_a} : ma[12:0]};
    pr_i[0].a_d    = z80r_0_o.dout;
    pr_i[0].a_we   = m_mwr && sel_ram && dma_st != DMA_RUN;
    pr_i[0].b_addr = {3'd0, hs_address[12:0]};
    pr_i[0].b_d    = hs_data_in;
    pr_i[0].b_we   = hs_write;
    // MCU program (avengers): A = copy writes / MCU reads
    pr_i[1].a_addr = {4'd0, boot ? bc[11:0] - 12'd1 : mcs51_0_o.rom_a[11:0]};
    pr_i[1].a_d    = rom1_d;
    pr_i[1].a_we   = boot && bc != 13'd0;
    // fg e000-e7ff
    pr_i[3].a_addr = {5'd0, ma[10:0]};
    pr_i[3].a_d    = z80r_0_o.dout;
    pr_i[3].a_we   = m_mwr && sel_fg;
    pr_i[3].b_addr = {5'd0, sc == F_A ? {1'b0, f_ca} : {1'b1, f_ca}};
    // sound RAM c000-c7ff
    pr_i[4].a_addr = {5'd0, sa[10:0]};
    pr_i[4].a_d    = z80r_1_o.dout;
    pr_i[4].a_we   = s_mreq && s_wr && s_ram;
    // bg1 e800-efff
    pr_i[5].a_addr = {5'd0, ma[10:0]};
    pr_i[5].a_d    = z80r_0_o.dout;
    pr_i[5].a_we   = m_mwr && sel_bg;
    pr_i[5].b_addr = {5'd0, sc == B1_A ? {1'b0, b1_ca} : {1'b1, b1_ca}};
    // palette f000-f7ff: A = CPU writes, B = colour pipeline
    pr_i[6].a_addr = {5'd0, ma[10:0]};
    pr_i[6].a_d    = z80r_0_o.dout;
    pr_i[6].a_we   = m_mwr && sel_pal;
    pr_i[6].b_addr = {5'd0, cv_o.ph == 4'd3, idx};
    // sprite buffer: A = copy writes, B = scanner
    pr_i[7].a_addr = {7'd0, dma_wa};
    pr_i[7].a_d    = pr_o[0].a_q;
    pr_i[7].a_we   = dma_wr;
    pr_i[7].b_addr = {7'd0, sp_n, sc == S_A ? 2'd0 : sc == S_B ? 2'd1 : sc == S_C ? 2'd2 : 2'd3};
end

assign hs_data_out = pr_o[0].b_q;

capvid_pkg::item_t it_c;
capvid_pkg::raster_t r_c;
capvid_pkg::mode_t [7:0] md_c;
always_comb begin
    it_c = '0;
    case (sc)
        B2_P0, B2_P1: begin
            it_c.mode  = 3'd3;
            it_c.code  = {4'd0, b2a[7], b2c};
            it_c.row   = {1'b0, b2_fy ? ~y[3:0] : y[3:0]};
            it_c.col   = {1'b0, (sc == B2_P1) ^ b2_fx};
            it_c.flipx = b2_fx;
            it_c.x     = b2_x + (sc == B2_P1 ? 11'sd8 : 11'sd0);
            it_c.pal   = {6'd0, b2a[2:0]};
            it_c.layer = 3'd1;
        end
        B1_P0, B1_P1: begin
            it_c.mode    = 3'd1;
            it_c.code    = {2'd0, t_col[7:5], t_code};
            it_c.row     = {1'b0, b1_r};
            it_c.col     = {1'b0, (sc == B1_P1) ^ b1_fx};
            it_c.flipx   = b1_fx;
            it_c.x       = b1_x + (sc == B1_P1 ? 11'sd8 : 11'sd0);
            it_c.pal     = {6'd0, t_col[2:0]};
            it_c.layer   = 3'd2;
            it_c.tr_mask = !v_tro ? 16'h0000 : front ? 16'hF07F : (b1_grp ? 16'h0F81 : 16'h0001);
        end
        S_P0, S_P1: begin
            it_c.mode    = 3'd2;
            it_c.code    = {2'd0, sp_cd};
            it_c.row     = {1'b0, sp_fy ? ~sp_o[3:0] : sp_o[3:0]};
            it_c.col     = {1'b0, (sc == S_P1) ^ sp_fx};
            it_c.flipx   = sp_fx;
            it_c.x       = sp_x + (sc == S_P1 ? 11'sd8 : 11'sd0);
            it_c.pal     = {6'd0, sp_col};
            it_c.layer   = 3'd3;
            it_c.tr_mask = 16'h8000;
        end
        default: begin                    // F_P
            it_c.mode    = 3'd0;
            it_c.code    = {3'd0, t_col[7:6], t_code};
            it_c.row     = {2'b00, f_fy ? ~y[2:0] : y[2:0]};
            it_c.flipx   = f_fx;
            it_c.x       = $signed({3'b000, k[4:0], 3'd0});
            it_c.pal     = {5'd0, t_col[3:0]};
            it_c.layer   = 3'd4;
            it_c.tr_mask = 16'h0008;
        end
    endcase
end

assign cv_i.it       = it_c;
assign cv_i.r        = r_c;
assign cv_i.modes    = md_c;
assign cv_i.flip     = flip_g;
assign cv_i.it_valid = sc == B2_P0 || sc == B2_P1 || sc == B1_P0 || sc == B1_P1 || sc == S_P0 || sc == S_P1 || sc == F_P;
assign cv_i.it_eol   = sc == SC_EOL;
assign dr_req        = sc == MR_REQ;

always_ff @(posedge clk) begin
    case (sc)
        SC_IDLE: if (cv_o.scan_go) begin
            y     <= cv_o.scan_y[7:0];
            k     <= 7'd0;
            front <= 1'b0;
            sc    <= v_tro ? B2_ADDR : B1_A;
        end
        // bg2: tile k's 2 map bytes (code, attribute) through the row cache
        B2_ADDR: begin
            mr_addr <= {1'b0, rom_base[9]} + {10'd0, b2_ti};
            sc      <= MR_CHK;
        end
        MR_CHK: if (rc_h0 || rc_h1) sc <= B2_GOT; else sc <= MR_REQ;
        MR_REQ: sc <= MR_GNT;
        MR_GNT: if (dr_gnt) sc <= MR_WT;
        MR_WT: if (dr_rdy) begin
            if (rc_nx) begin rc_tag1 <= mr_addr[24:3]; rc_row1 <= dr_q; rc_v1 <= 1'b1; end
            else       begin rc_tag0 <= mr_addr[24:3]; rc_row0 <= dr_q; rc_v0 <= 1'b1; end
            rc_nx <= !rc_nx;
            sc    <= MR_CHK;
        end
        B2_GOT: begin
            b2c <= mr_b0q;
            b2a <= mr_b1q;
            sc  <= B2_P0;
        end
        B2_P0: if (cv_o.it_ready) sc <= B2_P1;
        B2_P1: if (cv_o.it_ready) begin
            k  <= (k == 7'd16) ? 7'd0 : k + 7'd1;
            sc <= (k == 7'd16) ? B1_A : B2_ADDR;
        end
        // bg1 (back / only pass, then the trojan family's front pass after the sprites)
        B1_A: sc <= B1_B;
        B1_B: begin t_code <= pr_o[5].b_q; sc <= B1_C; end
        B1_C: begin
            t_col <= pr_o[5].b_q;
            sc    <= (front && !pr_o[5].b_q[3]) ? B1_NX : B1_P0;   // front pass: group 0 tiles have no front half
        end
        B1_P0: if (cv_o.it_ready) sc <= B1_P1;
        B1_P1: if (cv_o.it_ready) sc <= B1_NX;
        B1_NX: begin
            if (k == 7'd16) begin
                k  <= 7'd0;
                sc <= front ? F_A : S_A;
            end else begin
                k  <= k + 7'd1;
                sc <= B1_A;
            end
        end
        S_A: sc <= S_B;
        S_B: begin o0 <= pr_o[7].b_q; sc <= S_C; end
        S_C: begin o1 <= pr_o[7].b_q; sc <= S_D; end
        S_D: begin o2 <= pr_o[7].b_q; sc <= S_E; end
        S_E: begin o3 <= pr_o[7].b_q; sc <= S_F; end
        S_F: if (sp_in) sc <= S_P0;
             else if (k == 7'd95) begin
                 k     <= 7'd0;
                 front <= v_tro;
                 sc    <= v_tro ? B1_A : F_A;
             end else begin
                 k  <= k + 7'd1;
                 sc <= S_A;
             end
        S_P0: if (cv_o.it_ready) sc <= S_P1;
        S_P1: if (cv_o.it_ready) begin
            if (k == 7'd95) begin
                k     <= 7'd0;
                front <= v_tro;
                sc    <= v_tro ? B1_A : F_A;
            end else begin
                k  <= k + 7'd1;
                sc <= S_A;
            end
        end
        F_A: sc <= F_B;
        F_B: begin t_code <= pr_o[3].b_q; sc <= F_C; end
        F_C: begin t_col  <= pr_o[3].b_q; sc <= F_P; end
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
    r_c.vtot   = 9'd282;
    r_c.vs     = 9'd8;
    r_c.ve     = 9'd248;
    r_c.vs0    = 9'd260;
    r_c.vs1    = 9'd263;
    r_c.vmir   = 9'd255;
    r_c.pixdiv = 4'd8;
    md_c       = '0;
    md_c[0].fmt    = capvid_pkg::FMT_C8X2;      // chars, planes {0, 4}
    md_c[0].base   = {1'b0, rom_base[5]};
    md_c[0].swap   = 1'b1;
    md_c[1].fmt    = capvid_pkg::FMT_T16X4P;    // bg1: 4 x 0x10000
    md_c[1].base   = {1'b0, rom_base[6]};
    md_c[1].stride = 25'h10000;
    md_c[2].fmt    = capvid_pkg::FMT_S16X4;     // sprites: 2 x 0x10000 (sectionz / lwings) or 0x20000
    md_c[2].base   = {1'b0, rom_base[8]};
    md_c[2].stride = (variant == 8'd9 || variant == 8'd10) ? 25'h10000 : 25'h20000;
    md_c[3].fmt    = capvid_pkg::FMT_S16X4;     // bg2: 2 x 0x8000, planes {R1 + 0, R1 + 4, 0, 4}
    md_c[3].base   = {1'b0, rom_base[7]};
    md_c[3].stride = 25'h08000;
    md_c[3].swap   = 1'b1;
end

//--------------------------------------------------------------------------- colour: palette RAM, RGBx 444 ({high, low})


logic [7:0] ch, cl;
logic       c_on;
always_ff @(posedge clk) begin
    if (cv_o.ph == 4'd3) begin
        ch   <= pr_o[6].b_q;
        c_on <= p_lay != 3'd0;
    end
    if (cv_o.ph == 4'd4) cl <= pr_o[6].b_q;
    if (cv_o.ce_pix) begin
        video_r      <= (c_on && !cv_o.pix_hb && !cv_o.pix_vb) ? {ch[7:4], ch[7:4]} : 8'd0;
        video_g      <= (c_on && !cv_o.pix_hb && !cv_o.pix_vb) ? {ch[3:0], ch[3:0]} : 8'd0;
        video_b      <= (c_on && !cv_o.pix_hb && !cv_o.pix_vb) ? {cl[7:4], cl[7:4]} : 8'd0;
        video_hblank <= cv_o.pix_hb;
        video_vblank <= cv_o.pix_vb;
        video_hs     <= cv_o.pix_hs;
        video_vs     <= cv_o.pix_vs;
    end
end

endmodule
