//============================================================================
//
//  capvid_engine.sv - CapcomZ80 shared tile / sprite engine (one instance, in the dispatcher)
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
//  Per line, ahead of the display: scan (the board's items; missing graphics rows queued), fill (DDR3 rows -> 512 x
//  4 x 8 B cache), draw (items -> pens -> 4-line buffer, 1 px / clk). The display reads and clears the line buffer.
//  A fill never meets a read of the same cache set in the same clk (mixed-port read-during-write is never relied on).
//  LANES = 0 (default): one {layer, pal, pen} per pixel, painter order (o.pix). LANES = 4: four byte lanes per pixel, an
//  item writes lane layer[1:0] with {pal[3:0], pen}; tr_mask pens are skipped (lanes clear to 0 each line); zbuf =
//  first drawn wins inside the lane (2 clk / px): written only where the lane's pen nibble is still 0, so a zbuf layer
//  keeps pen 0 in tr_mask (inv maps a transparent pen 15 to 0); zlay unused. Each lane also keeps the item's pal[4]
//  (o.pixf). The board mixes the lanes (o.pixl / o.pixf), e.g. through the PCB's priority PROM.
//
//============================================================================

module capvid_engine #(
    parameter int LANES = 0
)
(
    input  logic        clk,
    input  logic        reset,
    input  logic        crt_flip,
    input  logic  [3:0] h_adj,
    input  logic  [3:0] v_adj,

    input  capvid_pkg::capvid_i_t i,
    output capvid_pkg::capvid_o_t o,

    output logic        dr_req,             // rom_rows client
    output logic [24:0] dr_addr,
    input  logic        dr_gnt,
    input  logic        dr_rdy,
    input  logic [63:0] dr_q
);

localparam int LOOK_S = 3;
localparam int LOOK_D = 2;

//--------------------------------------------------------------------------- helpers

function automatic logic [2:0] nrows(input logic [2:0] fmt);
    case (fmt)
        capvid_pkg::FMT_T16X3,
        capvid_pkg::FMT_T16X3Q: nrows = 3'd3;
        capvid_pkg::FMT_T16X4P: nrows = 3'd4;
        capvid_pkg::FMT_S16X4,
        capvid_pkg::FMT_C8X4:   nrows = 3'd2;
        capvid_pkg::FMT_T32X4:  nrows = 3'd2;
        default:                nrows = 3'd1;
    endcase
endfunction

// byte address of row k (plane region k for the planar layouts) of an item
function automatic logic [24:0] rowaddr(input capvid_pkg::mode_t m, input capvid_pkg::item_t it, input logic [1:0] k);
    logic [24:0] pb;
    pb = m.base + (k[1] ? {m.stride[23:0], 1'b0} : 25'd0) + (k[0] ? m.stride : 25'd0);
    case (m.fmt)
        capvid_pkg::FMT_C8X2:  rowaddr = m.base + {8'd0, it.code, it.row[2:0], 1'b0};          // code x 16 + 2r
        capvid_pkg::FMT_T16X3: rowaddr = pb + {7'd0, it.code, it.col[0], it.row[3:0]};         // code x 32 + 16c + r
        capvid_pkg::FMT_T16X4P: rowaddr = m.ilv ? m.base + {5'd0, it.code, it.col[0], it.row[3:0], k[0], ~k[1]}
                                                : pb + {7'd0, it.code, it.col[0], it.row[3:0]};  // code x 32 + 16c + r
        capvid_pkg::FMT_S16X4: rowaddr = m.ilv ? pb + {5'd0, it.code, it.col[0], it.row[3:0], 2'b00}  // code x 128 + 64c + 4r
                                               : pb + {6'd0, it.code, it.col[0], it.row[3:0], 1'b0};  // code x 64 + 32c + 2r
        capvid_pkg::FMT_T32X4: rowaddr = pb + {4'd0, it.code, it.col, it.row, 1'b0};          // code x 256 + 64c + 2r
        capvid_pkg::FMT_C8X4:  rowaddr = pb + {8'd0, it.code, it.row[2:0], 1'b0};             // code x 16 + 2r
        capvid_pkg::FMT_T32X2: rowaddr = m.base + {4'd0, it.code, it.col, it.row, 1'b0};      // code x 256 + 64c + 2r
        capvid_pkg::FMT_T16X3Q: rowaddr = pb + {11'd0, it.col[0], it.row[3], it.code[8:0], it.row[2:0]};
        default:               rowaddr = m.base;
    endcase
endfunction

function automatic logic [8:0] cset(input logic [21:0] ra);
    cset = ra[8:0] ^ {ra[16:9], 1'b0};
endfunction

function automatic logic [7:0] rbyte(input logic [63:0] q, input logic [2:0] j);
    rbyte = q[{j, 3'b000} +: 8];
endfunction

// 8 pens (pixel p in bits 4p+3:4p) from up to 4 graphics bytes
function automatic logic [31:0] decode(input logic [2:0] fmt, input logic swap,
                                       input logic [7:0] b0, input logic [7:0] b1,
                                       input logic [7:0] b2, input logic [7:0] b3);
    logic [7:0] lb, hb;
    logic [1:0] q;
    logic [3:0] pen;
    decode = 32'd0;
    for (int p = 0; p < 8; p = p + 1) begin
        q  = p[1:0];
        lb = (p < 4) ? b0 : b1;
        hb = (p < 4) ? b2 : b3;
        case (fmt)
            capvid_pkg::FMT_C8X2,
            capvid_pkg::FMT_T32X2: pen = swap ? {2'b00, lb[7 - q], lb[3 - q]} : {2'b00, lb[3 - q], lb[7 - q]};
            capvid_pkg::FMT_T16X3: pen = {1'b0, b0[7 - p], b1[7 - p], b2[7 - p]};
            capvid_pkg::FMT_T16X3Q: pen = {1'b0, b1[7 - p], b2[7 - p], b0[7 - p]};
            capvid_pkg::FMT_T16X4P: pen = swap ? {b3[(p < 4) ? p + 4 : p - 4], b2[(p < 4) ? p + 4 : p - 4],
                                                  b1[(p < 4) ? p + 4 : p - 4], b0[(p < 4) ? p + 4 : p - 4]}
                                               : {b3[7 - p], b2[7 - p], b1[7 - p], b0[7 - p]};
            capvid_pkg::FMT_S16X4,
            capvid_pkg::FMT_C8X4,
            capvid_pkg::FMT_T32X4: pen = swap ? {hb[7 - q], hb[3 - q], lb[7 - q], lb[3 - q]}
                                              : {hb[3 - q], hb[7 - q], lb[3 - q], lb[7 - q]};
            default:               pen = 4'd0;
        endcase
        decode[4 * p +: 4] = pen;
    end
endfunction

//--------------------------------------------------------------------------- raster

logic [3:0] div;
logic [9:0] hc;
logic [8:0] vc;
wire        pend = div == i.r.pixdiv - 4'd1;
wire        ce   = div == 4'd0;
wire        lstart = ce && hc == 10'd0;
wire        vis  = vc >= i.r.vs && vc < i.r.ve;
wire  [9:0] hs_a = i.r.hs0 + {{6{h_adj[3]}}, h_adj};
wire  [9:0] hs_b = i.r.hs1 + {{6{h_adj[3]}}, h_adj};
wire  [8:0] vs_a = i.r.vs0 + {{5{v_adj[3]}}, v_adj};
wire  [8:0] vs_b = i.r.vs1 + {{5{v_adj[3]}}, v_adj};
// vsync window modulo vtot: a board may put sync on its last lines, and v_adj can then push [vs_a, vs_b) past the
// frame end
wire  [8:0] vs_aw = (vs_a >= i.r.vtot) ? vs_a - i.r.vtot : vs_a;
wire  [8:0] vs_bw = (vs_b >  i.r.vtot) ? vs_b - i.r.vtot : vs_b;
wire        vs_in = (vs_aw <= vs_bw) ? (vc >= vs_aw && vc < vs_bw) : (vc >= vs_aw || vc < vs_bw);

always_ff @(posedge clk) begin
    div <= pend ? 4'd0 : div + 4'd1;
    if (pend) begin
        if (hc == i.r.htot - 10'd1) begin
            hc <= 10'd0;
            vc <= (vc == i.r.vtot - 9'd1) ? 9'd0 : vc + 9'd1;
        end else hc <= hc + 10'd1;
    end
    if (reset) begin
        div <= 4'd0;
        hc  <= 10'd0;
        vc  <= 9'd0;
    end
end

//--------------------------------------------------------------------------- line sequencing

logic        clr_busy;                  // tag clear after reset
logic  [8:0] clr_a;
logic  [8:0] s_i, d_i;                  // next line to scan / to draw (index from the first visible line)
logic signed [10:0] p_i;                // line on display (-1 in vblank before the first)
logic        fr_pend, flip_f;
logic        s_busy, d_busy;
logic  [8:0] s_cnt;                     // items pushed for the line being scanned (256 = full)
logic  [8:0] lcnt0, lcnt1, lcnt2, lcnt3;
logic        scan_go_r;
logic  [8:0] scan_y_r;
logic        pf_idle;
wire   [8:0] nlin   = i.r.ve - i.r.vs;
wire signed [10:0] s_i_s = {2'b00, s_i};
wire signed [10:0] d_i_s = {2'b00, d_i};
wire         fr_go  = fr_pend && !s_busy && !d_busy;
wire         can_scan = !s_busy && !fr_pend && !clr_busy && s_i < nlin && s_i_s <= p_i + 11'sd3 && s_i < d_i + 9'd4;
wire         acc    = s_busy && i.it_valid && pf_idle;
wire   [8:0] s_line = i.r.vs + s_i;

always_ff @(posedge clk) begin
    scan_go_r <= 1'b0;
    if (lstart && vc == i.r.ve) fr_pend <= 1'b1;
    if (lstart && vis) p_i <= {2'b00, vc - i.r.vs};
    if (fr_go) begin
        fr_pend <= 1'b0;
        s_i     <= 9'd0;
        p_i     <= -11'sd1;
        flip_f  <= i.flip ^ crt_flip;
    end
    if (can_scan) begin
        s_busy    <= 1'b1;
        s_cnt     <= 9'd0;
        scan_go_r <= 1'b1;
        scan_y_r  <= flip_f ? i.r.vmir - s_line : s_line;
    end
    if (acc && !s_cnt[8]) s_cnt <= s_cnt + 9'd1;
    if (s_busy && i.it_eol) begin
        case (s_i[1:0])
            2'd0:    lcnt0 <= s_cnt;
            2'd1:    lcnt1 <= s_cnt;
            2'd2:    lcnt2 <= s_cnt;
            default: lcnt3 <= s_cnt;
        endcase
        s_i    <= s_i + 9'd1;
        s_busy <= 1'b0;
    end
    if (reset) begin
        fr_pend <= 1'b1;
        s_i     <= 9'd0;
        p_i     <= -11'sd1;
        flip_f  <= 1'b0;
        s_busy  <= 1'b0;
        s_cnt   <= 9'd0;
    end
end

assign o.scan_go  = scan_go_r;
assign o.scan_y   = scan_y_r;
assign o.it_ready = s_busy && pf_idle;

// list RAM: 4 slots x 256 items
logic  [9:0] list_ab;
logic [63:0] list_qb;
dpram_dc #(.widthad_a(10), .width_a(64)) list_ram
(
    .clock_a(clk), .address_a({s_i[1:0], s_cnt[7:0]}), .data_a({1'b0, i.it}), .wren_a(acc && !s_cnt[8]), .q_a(),
    .clock_b(clk), .address_b(list_ab), .data_b(64'd0), .wren_b(1'b0), .q_b(list_qb)
);

//--------------------------------------------------------------------------- cache RAMs

logic  [8:0] tp_ab, td_ab;              // prefetch / drawer tag reads
logic [63:0] tp_qb, td_qb;
logic [10:0] dd_ab;                     // drawer data read {set, way}
logic [63:0] dd_qb;
logic        fw_we;                     // fill write
logic  [8:0] fw_set;
logic  [1:0] fw_way;
logic [63:0] fw_tag, fw_data;
logic  [7:0] fw_be;

wire  [8:0] tw_a  = clr_busy ? clr_a : fw_set;
wire        tw_we = clr_busy || fw_we;
wire  [7:0] tw_be = clr_busy ? 8'hFF : fw_be;
wire [63:0] tw_d  = clr_busy ? 64'd0 : fw_tag;

dpram_dc #(.widthad_a(9), .width_a(64)) tag_p
(
    .clock_a(clk), .address_a(tw_a), .data_a(tw_d), .wren_a(tw_we), .byteena_a(tw_be), .q_a(),
    .clock_b(clk), .address_b(tp_ab), .data_b(64'd0), .wren_b(1'b0), .q_b(tp_qb)
);

dpram_dc #(.widthad_a(9), .width_a(64)) tag_d
(
    .clock_a(clk), .address_a(tw_a), .data_a(tw_d), .wren_a(tw_we), .byteena_a(tw_be), .q_a(),
    .clock_b(clk), .address_b(td_ab), .data_b(64'd0), .wren_b(1'b0), .q_b(td_qb)
);

dpram_dc #(.widthad_a(11), .width_a(64)) data_ram
(
    .clock_a(clk), .address_a({fw_set, fw_way}), .data_a(fw_data), .wren_a(fw_we), .q_a(),
    .clock_b(clk), .address_b(dd_ab), .data_b(64'd0), .wren_b(1'b0), .q_b(dd_qb)
);

always_ff @(posedge clk) begin
    if (clr_busy) begin
        clr_a <= clr_a + 9'd1;
        if (clr_a == 9'd511) clr_busy <= 1'b0;
    end
    if (reset) begin
        clr_busy <= 1'b1;
        clr_a    <= 9'd0;
    end
end

// hit way of a 4-tag set word for row ra: {hit, way}
function automatic logic [2:0] hitway(input logic [63:0] tw, input logic [21:0] ra);
    hitway = 3'd0;
    for (int w = 3; w >= 0; w = w - 1)
        if (tw[16 * w +: 16] == {1'b1, ra[21:9], 2'b00}) hitway = {1'b1, w[1:0]};
endfunction

//--------------------------------------------------------------------------- request queue, in flight, fill buffer

logic [21:0] q_ra [0:15];
logic  [3:0] q_wp, q_rp;
logic  [4:0] q_cnt;
logic        pr_v;                      // the drawer's request, first in line
logic [21:0] pr_ra;
logic        iss_v;                     // issued, waiting for gnt
logic [21:0] iss_ra;
logic [21:0] f_ra [0:3];                // in flight (request order)
logic  [1:0] f_wp, f_rp;
logic  [2:0] f_cnt;
logic [21:0] fb_ra [0:3];               // returned, waiting to be written
logic [63:0] fb_d [0:3];
logic  [1:0] fb_wp, fb_rp;
logic  [2:0] fb_cnt;
logic  [1:0] vic;

logic [21:0] pf_ra_q, d_ra_q;
logic        pf_ask, d_ask;             // the row is asked for already (queued, issuing, in flight, not yet written)
always_comb begin : ask_c
    logic [3:0] qk, dq;
    logic [1:0] fk, df, dfb;
    pf_ask = (pr_v && pr_ra == pf_ra_q) || (iss_v && iss_ra == pf_ra_q);
    d_ask  = (pr_v && pr_ra == d_ra_q) || (iss_v && iss_ra == d_ra_q);
    for (int k = 0; k < 16; k = k + 1) begin
        qk = k[3:0];
        dq = qk - q_rp;
        if ({1'b0, dq} < q_cnt) begin
            if (q_ra[k] == pf_ra_q) pf_ask = 1'b1;
            if (q_ra[k] == d_ra_q)  d_ask  = 1'b1;
        end
    end
    for (int k = 0; k < 4; k = k + 1) begin
        fk  = k[1:0];
        df  = fk - f_rp;
        dfb = fk - fb_rp;
        if ({1'b0, df} < f_cnt) begin
            if (f_ra[k] == pf_ra_q) pf_ask = 1'b1;
            if (f_ra[k] == d_ra_q)  d_ask  = 1'b1;
        end
        if ({1'b0, dfb} < fb_cnt) begin
            if (fb_ra[k] == pf_ra_q) pf_ask = 1'b1;
            if (fb_ra[k] == d_ra_q)  d_ask  = 1'b1;
        end
    end
end

//--------------------------------------------------------------------------- prefetch (scan side)

localparam logic [1:0] PF_IDLE = 2'd0, PF_RD = 2'd1, PF_CMP = 2'd2, PF_PUSH = 2'd3;
logic  [1:0] pf_st;
capvid_pkg::item_t pf_it;
logic  [1:0] pf_k;
logic        pf_push;
capvid_pkg::mode_t pf_m;
assign pf_m = i.modes[pf_it.mode];
wire  [24:0] pf_a    = rowaddr(pf_m, pf_it, pf_k);
wire  [21:0] pf_ra   = pf_a[24:3];
wire         pf_hit  = hitway(tp_qb, pf_ra_q) != 3'd0;
wire         pf_last = {1'b0, pf_k} == nrows(pf_m.fmt) - 3'd1;
wire         tp_use  = pf_st == PF_RD;
assign pf_idle = pf_st == PF_IDLE;
assign tp_ab   = cset(pf_ra);

always_ff @(posedge clk) begin
    pf_push <= 1'b0;
    case (pf_st)
        PF_IDLE: if (acc) begin
            pf_it <= i.it;
            pf_k  <= 2'd0;
            pf_st <= PF_RD;
        end
        PF_RD: begin                            // tag_p reads cset(pf_ra) at this edge
            pf_ra_q <= pf_ra;
            pf_st   <= PF_CMP;
        end
        PF_CMP: begin
            if (pf_hit || pf_ask) begin
                pf_k  <= pf_k + 2'd1;
                pf_st <= pf_last ? PF_IDLE : PF_RD;
            end else pf_st <= PF_PUSH;
        end
        default: if (q_cnt != 5'd16) begin      // PF_PUSH: wait for queue room (asked by the drawer meanwhile:
            pf_push <= 1'b1;                    // filled twice, harmless)
            pf_k    <= pf_k + 2'd1;
            pf_st   <= pf_last ? PF_IDLE : PF_RD;
        end
    endcase
    if (reset) pf_st <= PF_IDLE;
end

//--------------------------------------------------------------------------- drawer

localparam logic [2:0] D_IDLE = 3'd0, D_LRD = 3'd1, D_LWT = 3'd2, D_LOOK = 3'd3, D_CMP = 3'd4, D_WAIT = 3'd5,
                       D_DAT = 3'd6, D_HAND = 3'd7;
logic  [2:0] d_st;
logic  [1:0] d_slot;
logic  [8:0] d_n, d_k;
capvid_pkg::item_t d_it;
logic  [1:0] d_r;
logic  [2:0] d_byte;
logic        d_asked;
logic  [7:0] db0, db1, db2, db3;
capvid_pkg::mode_t d_m;
assign d_m = i.modes[d_it.mode];
wire  [24:0] d_a      = rowaddr(d_m, d_it, d_r);
wire  [21:0] d_ra     = d_a[24:3];
wire   [2:0] d_hw     = hitway(td_qb, d_ra_q);
wire         d_last   = {1'b0, d_r} == nrows(d_m.fmt) - 3'd1;
wire         can_draw = !d_busy && !fr_pend && !clr_busy && d_i < s_i && d_i_s <= p_i + 11'sd2;
wire         d_req    = d_st == D_WAIT && !d_ask && !d_asked && !pr_v;   // ask for d_ra_q, first in line
wire         td_use   = d_st == D_LOOK;
wire         dd_use   = d_st == D_CMP && d_hw[2];

logic        w_busy;                    // writer
wire         d_done   = d_st == D_HAND && d_k == d_n && !w_busy;
wire         hand     = d_st == D_HAND && d_k != d_n && !w_busy;

assign list_ab = {d_slot, d_k[7:0]};
assign td_ab   = cset(d_ra);
assign dd_ab   = {cset(d_ra_q), d_hw[1:0]};

always_ff @(posedge clk) begin
    case (d_st)
        D_IDLE: if (can_draw) begin
            d_busy <= 1'b1;
            d_slot <= d_i[1:0];
            d_k    <= 9'd0;
            case (d_i[1:0])
                2'd0:    d_n <= lcnt0;
                2'd1:    d_n <= lcnt1;
                2'd2:    d_n <= lcnt2;
                default: d_n <= lcnt3;
            endcase
            d_st <= D_LRD;
        end
        D_LRD: d_st <= (d_k == d_n) ? D_HAND : D_LWT;     // list_ram reads {slot, k} at this edge
        D_LWT: begin
            d_it <= list_qb[62:0];
            d_r  <= 2'd0;
            db0  <= 8'd0;
            db1  <= 8'd0;
            db2  <= 8'd0;
            db3  <= 8'd0;
            d_st <= D_LOOK;
        end
        D_LOOK: begin                                       // tag_d reads cset(d_ra) at this edge
            d_ra_q <= d_ra;
            d_byte <= d_a[2:0];
            d_st   <= D_CMP;
        end
        D_CMP: begin                                        // hit: data_ram reads {set, way} at this edge
            d_asked <= 1'b0;
            d_st    <= d_hw[2] ? D_DAT : D_WAIT;
        end
        D_WAIT: begin                                       // a miss: ask once, retry when no longer pending
            if (d_ask || d_req) d_asked <= 1'b1;
            else if (d_asked) d_st <= D_LOOK;
        end
        D_DAT: begin
            case (d_m.fmt)
                capvid_pkg::FMT_C8X2, capvid_pkg::FMT_T32X2: begin
                    db0 <= rbyte(dd_qb, d_byte);
                    db1 <= rbyte(dd_qb, d_byte + 3'd1);
                end
                capvid_pkg::FMT_S16X4, capvid_pkg::FMT_T32X4, capvid_pkg::FMT_C8X4: begin
                    if (d_r[0]) begin
                        db2 <= rbyte(dd_qb, d_byte);
                        db3 <= rbyte(dd_qb, d_byte + (d_m.ilv ? 3'd2 : 3'd1));
                    end else begin
                        db0 <= rbyte(dd_qb, d_byte);
                        db1 <= rbyte(dd_qb, d_byte + (d_m.ilv ? 3'd2 : 3'd1));
                    end
                end
                default: case (d_r)
                    2'd0:    db0 <= rbyte(dd_qb, d_byte);
                    2'd1:    db1 <= rbyte(dd_qb, d_byte);
                    2'd2:    db2 <= rbyte(dd_qb, d_byte);
                    default: db3 <= rbyte(dd_qb, d_byte);
                endcase
            endcase
            d_r  <= d_r + 2'd1;
            d_st <= d_last ? D_HAND : D_LOOK;
        end
        default: begin                                      // D_HAND: the item to the writer / the line is done
            if (d_done) begin
                d_busy <= 1'b0;
                d_st   <= D_IDLE;
            end else if (hand) begin
                d_k  <= d_k + 9'd1;
                d_st <= D_LRD;
            end
        end
    endcase
    if (reset) begin
        d_st   <= D_IDLE;
        d_busy <= 1'b0;
    end
end

always_ff @(posedge clk) begin
    if (d_done) d_i <= d_i + 9'd1;
    if (fr_go || reset) d_i <= 9'd0;
end

// writer: the 8 pens of the handed item, one per clk
logic  [2:0] w_p;
logic  [1:0] w_slot;
capvid_pkg::item_t w_it;
logic [31:0] w_pen;
wire   [7:0] ib0  = d_m.inv ? ~db0 : db0;
wire   [7:0] ib1  = d_m.inv ? ~db1 : db1;
wire   [7:0] ib2  = d_m.inv ? ~db2 : db2;
wire   [7:0] ib3  = d_m.inv ? ~db3 : db3;
wire   [2:0] w_o  = w_it.flipx ? 3'd7 - w_p : w_p;
wire  [10:0] w_x  = w_it.x + {8'd0, w_o};
wire   [3:0] w_pn = w_pen[{w_p, 2'b00} +: 4];
wire         w_in = w_busy && !w_x[10] && w_x < {1'b0, i.r.hvis};
logic        w_ph;                     // zbuf items: 0 = read the line, 1 = write
wire  [31:0] lb_qa_w;                   // line buffer port A read (LANES = 0: bits 15:0)
wire  [15:0] lb_qa = lb_qa_w[15:0];
wire   [1:0] w_ln  = w_it.layer[1:0];                                  // LANES = 4: the item's lane
wire   [7:0] q_lane = lb_qa_w[{w_ln, 3'b000} +: 8];
wire         w_zb = i.modes[w_it.mode].zbuf;
wire   [2:0] w_zl = i.modes[w_it.mode].zlay;
wire   [2:0] q_ly = lb_qa[15:13];
wire         w_zh = w_it.tr_mask[w_pn] && q_ly == w_zl;                  // behind layer zlay: keep it, mark it taken
wire         w_on_c = w_zb ? (w_in && w_ph && w_pn != 4'd0 && q_ly != w_it.layer && q_ly != 3'd7)
                           : (w_in && !w_it.tr_mask[w_pn]);
wire         w_on_l = w_in && !w_it.tr_mask[w_pn] && (!w_zb || (w_ph && q_lane[3:0] == 4'd0));
wire         w_on = (LANES == 4) ? w_on_l : w_on_c;
wire  [15:0] w_d  = (w_zb && w_zh) ? {3'd7, lb_qa[12:0]} : {w_it.layer, w_it.pal, w_pn};

always_ff @(posedge clk) begin
    if (hand) begin
        w_busy <= 1'b1;
        w_p    <= 3'd0;
        w_ph   <= 1'b0;
        w_slot <= d_slot;
        w_it   <= d_it;
        w_pen  <= decode(d_m.fmt, d_m.swap, ib0, ib1, ib2, ib3);
    end else if (w_busy) begin
        w_ph <= w_zb && !w_ph;
        if (!w_zb || w_ph) begin
            w_p <= w_p + 3'd1;
            if (w_p == 3'd7) w_busy <= 1'b0;
        end
    end
    if (reset) w_busy <= 1'b0;
end

//--------------------------------------------------------------------------- fill

wire [21:0] fb_head  = fb_ra[fb_rp];
wire  [8:0] fb_set   = cset(fb_head);
wire        fw_block = (td_use && td_ab == fb_set) || (dd_use && dd_ab[10:2] == fb_set) || (tp_use && tp_ab == fb_set) ||
                       clr_busy;
wire        fill_go  = fb_cnt != 3'd0 && !fw_block;
wire  [2:0] outst    = f_cnt + fb_cnt;
wire        pr_pop   = !iss_v && pr_v && outst < 3'd4 && !clr_busy;
wire        q_pop    = !iss_v && !pr_v && q_cnt != 5'd0 && outst < 3'd4 && !clr_busy;
logic       dr_req_r;

assign fw_we   = fill_go;
assign fw_set  = fb_set;
assign fw_way  = vic;
assign fw_data = fb_d[fb_rp];
assign fw_tag  = {4{1'b1, fb_head[21:9], 2'b00}};
assign fw_be   = 8'b0000_0011 << {vic, 1'b0};

always_ff @(posedge clk) begin
    dr_req_r <= 1'b0;
    if (pf_push) begin
        q_ra[q_wp] <= pf_ra_q;
        q_wp       <= q_wp + 4'd1;
    end
    if (q_pop) q_rp <= q_rp + 4'd1;
    q_cnt <= q_cnt + {4'd0, pf_push} - {4'd0, q_pop};
    if (d_req) begin
        pr_v  <= 1'b1;
        pr_ra <= d_ra_q;
    end
    if (pr_pop) pr_v <= 1'b0;
    if (pr_pop || q_pop) begin
        iss_v    <= 1'b1;
        iss_ra   <= pr_pop ? pr_ra : q_ra[q_rp];
        dr_req_r <= 1'b1;
    end
    if (iss_v && dr_gnt) begin
        iss_v      <= 1'b0;
        f_ra[f_wp] <= iss_ra;
        f_wp       <= f_wp + 2'd1;
    end
    if (dr_rdy) begin
        fb_ra[fb_wp] <= f_ra[f_rp];
        fb_d[fb_wp]  <= dr_q;
        fb_wp        <= fb_wp + 2'd1;
        f_rp         <= f_rp + 2'd1;
    end
    f_cnt  <= f_cnt + {2'd0, iss_v && dr_gnt} - {2'd0, dr_rdy};
    fb_cnt <= fb_cnt + {2'd0, dr_rdy} - {2'd0, fill_go};
    if (fill_go) begin
        fb_rp <= fb_rp + 2'd1;
        vic   <= vic + 2'd1;
    end
    if (reset) begin
        q_wp  <= 4'd0;
        q_rp  <= 4'd0;
        q_cnt <= 5'd0;
        pr_v  <= 1'b0;
        iss_v <= 1'b0;
        f_wp  <= 2'd0;
        f_rp  <= 2'd0;
        f_cnt <= 3'd0;
        fb_wp <= 2'd0;
        fb_rp <= 2'd0;
        fb_cnt <= 3'd0;
        vic   <= 2'd0;
    end
end

assign dr_req  = dr_req_r;
assign dr_addr = {iss_ra, 3'b000};

//--------------------------------------------------------------------------- line buffer + display

// read at the ce edge (address from this pixel's counters), cleared at the next edge, pix taken at that edge
logic [10:0] lb_ab_r;
wire  [31:0] lb_qb_w;                   // line buffer port B read (LANES = 0: bits 15:0)
wire  [15:0] lb_qb = lb_qb_w[15:0];
logic        rd_on;
logic [15:0] pix_r;
logic [31:0] pixl_r;
logic  [3:0] pixf_r;
wire   [3:0] lf_qb;                     // LANES = 4: lane flags, port B read
genvar       gl;
logic        r_hb, r_vb, r_hs, r_vs, q_hb, q_vb, q_hs, q_vs;
wire   [8:0] p_line = vc - i.r.vs;
wire   [9:0] dx     = flip_f ? i.r.hvis - 10'd1 - hc : hc;
wire  [10:0] lb_ab  = ce ? {p_line[1:0], dx[8:0]} : lb_ab_r;
wire         lb_web = div == 4'd1 && rd_on;

generate
    if (LANES == 4) begin : lb4
        wire [3:0] w_be = 4'b0001 << w_ln;
        dpram_dc #(.widthad_a(11), .width_a(32)) line_buf
        (
            .clock_a(clk), .address_a({w_slot, w_x[8:0]}), .data_a({4{w_it.pal[3:0], w_pn}}), .wren_a(w_on),
            .byteena_a(w_be), .q_a(lb_qa_w),
            .clock_b(clk), .address_b(lb_ab), .data_b(32'd0), .wren_b(lb_web), .q_b(lb_qb_w)
        );
        for (gl = 0; gl < 4; gl = gl + 1) begin : lf
            dpram_dc #(.widthad_a(11), .width_a(1)) flag_buf
            (
                .clock_a(clk), .address_a({w_slot, w_x[8:0]}), .data_a(w_it.pal[4]), .wren_a(w_on && w_ln == gl),
                .q_a(),
                .clock_b(clk), .address_b(lb_ab), .data_b(1'b0), .wren_b(lb_web), .q_b(lf_qb[gl])
            );
        end
    end else begin : lb2
        dpram_dc #(.widthad_a(11), .width_a(16)) line_buf
        (
            .clock_a(clk), .address_a({w_slot, w_x[8:0]}), .data_a(w_d), .wren_a(w_on), .q_a(lb_qa_w[15:0]),
            .clock_b(clk), .address_b(lb_ab), .data_b(16'd0), .wren_b(lb_web), .q_b(lb_qb_w[15:0])
        );
        assign lb_qa_w[31:16] = 16'd0;
        assign lb_qb_w[31:16] = 16'd0;
        assign lf_qb = 4'd0;
    end
endgenerate

always_ff @(posedge clk) begin
    if (ce) begin
        lb_ab_r <= lb_ab;
        rd_on   <= vis && hc < i.r.hvis;
        r_hb    <= hc >= i.r.hvis;
        r_vb    <= !vis;
        r_hs    <= hc >= hs_a && hc < hs_b;
        r_vs    <= vs_in;
    end
    if (div == 4'd1) begin
        pix_r  <= rd_on ? lb_qb : 16'd0;
        pixl_r <= rd_on ? lb_qb_w : 32'd0;
        pixf_r <= rd_on ? lf_qb : 4'd0;
        q_hb  <= r_hb;
        q_vb  <= r_vb;
        q_hs  <= r_hs;
        q_vs  <= r_vs;
    end
end

assign o.ce_pix = ce;
assign o.ph     = div;
assign o.hc     = hc;
assign o.vc     = vc;
assign o.pix    = pix_r;
assign o.pix_hb = q_hb;
assign o.pix_vb = q_vb;
assign o.pix_hs = q_hs;
assign o.pix_vs = q_vs;
assign o.flip   = flip_f;
assign o.pixl   = pixl_r;
assign o.pixf   = pixf_r;

`ifdef VERILATOR
// sim: lines whose drawing was not finished when they reached the display
int late_cnt;
always_ff @(posedge clk) begin
    if (lstart && vis && !fr_pend && d_i <= vc - i.r.vs) late_cnt <= late_cnt + 1;
    if (lstart && vc == i.r.ve && late_cnt != 0) begin
        $display("capvid: %0d late lines this frame", late_cnt);
        late_cnt <= 0;
    end
    if (reset) late_cnt <= 0;
end
`endif

endmodule
