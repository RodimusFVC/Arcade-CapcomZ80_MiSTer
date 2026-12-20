//============================================================================
//
//  capvid_pkg.sv - CapcomZ80 shared tile / sprite engine: board <-> engine bus types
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
//  Board contract: on scan_go the board pushes line scan_y's items in painter order (a later opaque pixel wins), then
//  it_eol; it turns the engine's per-pixel {layer, pal, pen} into RGB. Flip is the engine's (scan_y comes mirrored).
//
//============================================================================

package capvid_pkg;

// tile row layouts (plane 0 = the pen's top bit; bit offset 0 = bit 7 of byte 0)
localparam logic [2:0] FMT_C8X2  = 3'd0;  // 8x8, 2 bpp, planes {4, 0} in one byte (1942 chars): 16 B / tile, row r =
                                          // bytes 2r (px 0-3), 2r+1 (px 4-7); swap = planes {0, 4}
localparam logic [2:0] FMT_T16X3 = 3'd1;  // 16x16, 3 bpp, plane p in region p (base + p x stride): 32 B / tile, row r of
                                          // the 8-pixel column c = byte 16c + r
localparam logic [2:0] FMT_S16X4 = 3'd2;  // 16x16, 4 bpp, planes {R1 + 4, R1 + 0, 4, 0} (R1 = base + stride): 64 B / tile,
                                          // row r of column c = bytes 32c + 2r (px 0-3), 32c + 2r + 1 (px 4-7);
                                          // swap = planes {R1 + 0, R1 + 4, 0, 4}
localparam logic [2:0] FMT_T32X4 = 3'd3;  // 32x32, 4 bpp, planes as FMT_S16X4: 256 B / tile, row r of the 8-pixel
                                          // column c (0..3) = bytes 64c + 2r, 64c + 2r + 1
localparam logic [2:0] FMT_T16X4P = 3'd5; // 16x16, 4 bpp, plane p in region p, region 3 = the pen's top bit: 32 B / tile,
                                          // row r of column c = byte 16c + r
localparam logic [2:0] FMT_T16X3Q = 3'd6; // 16x16, 3 bpp (1942p), plane regions at base + p x stride, pen {R1, R2, R0}; each
                                          // region in 4K quarters {col, row bit 3}: row r of column c = byte
                                          // 0x2000c + 0x1000 r[3] + 8 code + r[2:0]
localparam logic [2:0] FMT_T32X2 = 3'd4;  // 32x32, 2 bpp, planes as FMT_C8X2: 256 B / tile, row r of column c (0..3) =
                                          // bytes 64c + 2r (px 0-3), 64c + 2r + 1 (px 4-7)
localparam logic [2:0] FMT_C8X4  = 3'd7;  // 8x8, 4 bpp, planes as FMT_S16X4: 16 B / tile, row r = bytes 2r (px 0-3),
                                          // 2r + 1 (px 4-7) (bionicc bg; swap as FMT_S16X4)

typedef struct packed {
    logic  [2:0] fmt;
    logic [24:0] base;      // index-0 byte address of plane region 0 (rom_base[role])
    logic [24:0] stride;    // plane region stride, bytes (one plane's share of the region)
    logic        inv;       // ROMREGION_INVERT: every graphics byte read inverted
    logic        swap;      // FMT_C8X2: planes {0, 4}; FMT_S16X4: nibbles swapped; FMT_T16X4P: each byte's bits
                            // reversed inside each nibble (pixel p = bit 7 - (p ^ 4))
    logic        zbuf;      // first-drawn wins (sprite line buffer): each pixel reads the line first (2 clk / px).
                            // Pen 0 transparent; skipped where the line already holds this item's layer or layer 7;
                            // a pen in tr_mask over layer zlay keeps that pixel, retagged layer 7 (hidden sprite)
    logic  [2:0] zlay;
    logic        ilv;       // FMT_S16X4: regions R0 / R1 byte-interleaved, every offset doubled: row r of column c =
                            // bytes 64c + 4r (R0 px 0-3), + stride (R1 px 0-3), + 2 (R0 px 4-7), + 2 + stride (R1 px 4-7),
                            // 128 B / tile (stride 1; a word-swapped dump: base + 1, stride -1).
                            // FMT_T16X4P: the 4 plane bytes of a row side by side (lastduel sprite_layout, planes
                            // {16, 0, 24, 8}): row r of column c = bytes 64c + 4r + {1, 3, 0, 2} for pen bits 0-3, 128 B /
                            // tile; stride unused
} mode_t;                   // 60 bits

typedef struct packed {
    logic  [2:0] mode;      // mode table slot
    logic [12:0] code;      // tile / sprite code
    logic  [4:0] row;       // pixel row in the tile (the board applies flip y)
    logic  [1:0] col;       // 8-pixel column in the tile (the board applies flip x)
    logic        flipx;     // the 8 pixels right to left
    logic signed [10:0] x;  // screen x of the item's leftmost pixel (clipped by the engine)
    logic  [8:0] pal;       // colour field, stored with the pen
    logic  [2:0] layer;     // layer id, stored with the pen (0 = nothing drawn: the line buffer's cleared value)
    logic [15:0] tr_mask;   // pens not written (bit n = pen n; the board may fill it from its lookup PROMs)
} item_t;                   // 63 bits

typedef struct packed {
    logic  [9:0] htot;      // pixels per line
    logic  [9:0] hvis;      // visible pixels 0 .. hvis - 1 (at most 512)
    logic  [9:0] hs0, hs1;  // hsync [hs0, hs1) (+ h_adj)
    logic  [8:0] vtot;      // lines per frame
    logic  [8:0] vs, ve;    // visible lines [vs, ve)
    logic  [8:0] vs0, vs1;  // vsync [vs0, vs1) (+ v_adj)
    logic  [8:0] vmir;      // flipped: the line shows game line vmir - line
    logic  [3:0] pixdiv;    // CLK_SYS clocks per pixel (>= 6)
} raster_t;

typedef struct packed {
    raster_t           r;
    mode_t       [7:0] modes;
    logic              flip;        // the game's own flip latch (the engine XORs crt_flip)
    logic              it_valid;    // item push (held until it_ready)
    item_t             it;
    logic              it_eol;      // the scanned line's list is complete (pulse, no item)
} capvid_i_t;

typedef struct packed {
    logic              ce_pix;      // one clk per pixel; hc / vc = that pixel
    logic  [3:0]       ph;          // clk within the pixel (0 = ce_pix)
    logic  [9:0]       hc;
    logic  [8:0]       vc;
    logic              scan_go;     // pulse: scan game line scan_y, push its items, then it_eol
    logic  [8:0]       scan_y;
    logic              it_ready;
    logic [15:0]       pix;         // {layer, pal, pen} of the pixel at the last ce_pix, valid from ph 2
    logic              pix_hb, pix_vb, pix_hs, pix_vs;  // raster state of that pixel
    logic              flip;                            // this frame's flip (game ^ OSD): x and y mirrored
    logic [31:0]       pixl;        // engine LANES = 4: the pixel's 4 layer lanes, lane n = bits 8n+7:8n = {pal[3:0],
                                    // pen} of the item with layer[1:0] = n (0 = nothing drawn); LANES = 0: {16'd0, pix}
    logic  [3:0]       pixf;        // engine LANES = 4: lane n's flag = pal[4] of the item that wrote it (0 = nothing
                                    // drawn); LANES = 0: 0
} capvid_o_t;

endpackage
