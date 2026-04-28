`timescale 1ns / 1ps

module nrom #(
    parameter PRG_MEM_INIT_FILE = "color-test-prg.mem",
    parameter CHR_MEM_INIT_FILE = "color-test-chr.mem",
    parameter LED_DATA_ADDR = 15'h0000,
    parameter LED_DATA_WRITABLE = 0,
    parameter PRG_MEM_CAP = 1 // 0: 16KiB, 1: 32KiB (needed for mirroring)
) (
    input gclk,
    input system_clk,

    inout [7:0] cpu_data,
    (* mark_debug = "true" *) input m2,
    (* mark_debug = "true" *) input [14:0] cpu_addr,
    (* mark_debug = "true" *) input cpu_rw,
    (* mark_debug = "true" *) input romsel_n,

    inout [7:0] ppu_data,
    (* mark_debug = "true" *) input ppu_wr_n,
    (* mark_debug = "true" *) input ppu_rd_n,
    (* mark_debug = "true" *) input [13:0] ppu_addr,

    (* mark_debug = "true" *) output [7:0] led,

    // for deciding level shifters dir
    output cpu_data_dir,
    output ppu_data_dir,

    output irq_n,
    output ciram_ce_n,
    output ciram_a10
);

  (* mark_debug = "true" *) wire [7:0] cpu_data_out;
  (* mark_debug = "true" *) wire [7:0] cpu_data_in;
  (* mark_debug = "true" *) wire cpu_d_tx_en;

  (* mark_debug = "true" *) wire [7:0] ppu_data_out;
  (* mark_debug = "true" *) wire [7:0] ppu_data_in;
  (* mark_debug = "true" *) wire ppu_d_tx_en;

  assign cpu_data = cpu_d_tx_en ? cpu_data_out : 8'hzz;
  assign cpu_data_in = !cpu_d_tx_en ? cpu_data : 8'hcd;
  assign cpu_data_dir = ~cpu_d_tx_en;

  assign ppu_data = ppu_d_tx_en ? ppu_data_out : 8'hzz;
  assign ppu_data_in = !ppu_d_tx_en ? ppu_data : 8'hcd;
  assign ppu_data_dir = ~ppu_d_tx_en;

  assign irq_n = 1;

  // m2 3-stage synchronizer for reduced metastability probability.
  // m2_sync and m2_sync_prev represents the "current" value of m2 but
  // synchronized to clk. Their values will be updated 3 and 4 clk cycles
  // after m2 respectively.
  reg m2_tmp1, m2_tmp2;
  reg m2_sync, m2_sync_prev;
  always @(posedge gclk) begin
    m2_tmp1 <= m2;
    // m2_tmp2 <= m2_tmp1;
    m2_sync <= m2_tmp1;
    m2_sync_prev <= m2_sync;
  end

  // m2 must be held high for GLITCH_FILTER (16) consecutive clk cycles
  // before the transition is accepted. Addresses are held for the entire
  // m2 high phase (~301 ns at PAL), so a 160 ns filter delay has ample margin.
  // 
  // The falling edge uses the raw sync signal (m2_sync) for timing accuracy —
  // 6502 write data hold time after m2 falls is minimum 60 ns so we cannot
  // afford extra delay. The gate on m2_filter ensures we only latch if m2 was
  // genuinely high (i.e. not a glitch that never cleared the filter).
  localparam CPU_GLITCH_FILTER = 1;  // 160 ns at 100 MHz
  reg [4:0] m2_count = 0;
  (* mark_debug = "true" *) reg m2_filter = 0;
  reg m2_filter_prev = 0;

  always @(posedge gclk) begin
    m2_filter_prev <= m2_filter;
    if (m2_sync == m2_filter) begin
      m2_count <= 0;
    end else begin
      if (m2_count == CPU_GLITCH_FILTER - 1) begin
        m2_filter <= m2_sync;
        m2_count  <= 0;
      end else begin
        m2_count <= m2_count + 1;
      end
    end
  end

  (* mark_debug = "true" *)wire m2_falling = m2_filter & m2_sync_prev & ~m2_sync;
  (* mark_debug = "true" *)wire m2_rising = m2_filter & ~m2_filter_prev;

  // ppu_wr_n 3-stage synchronizer
  reg ppu_wr_n_tmp1, ppu_wr_n_tmp2;
  reg ppu_wr_n_sync, ppu_wr_n_sync_prev;
  always @(posedge gclk) begin
    ppu_wr_n_tmp1      <= ppu_wr_n;
    // ppu_wr_n_tmp2      <= ppu_wr_n_tmp1;
    ppu_wr_n_sync      <= ppu_wr_n_tmp1;
    ppu_wr_n_sync_prev <= ppu_wr_n_sync;
  end

  localparam PPU_GLITCH_FILTER = 1;  // 80 ns at 100 MHz
  reg [3:0] ppu_wr_n_count = 0;
  (* mark_debug = "true" *) reg ppu_wr_n_filter = 1;
  reg ppu_wr_n_filter_prev = 1;

  always @(posedge gclk) begin
    ppu_wr_n_filter_prev <= ppu_wr_n_filter;
    if (ppu_wr_n_sync == ppu_wr_n_filter) begin
      ppu_wr_n_count <= 0;
    end else begin
      if (ppu_wr_n_count == PPU_GLITCH_FILTER - 1) begin
        ppu_wr_n_filter <= ppu_wr_n_sync;
        ppu_wr_n_count  <= 0;
      end else begin
        ppu_wr_n_count <= ppu_wr_n_count + 1;
      end
    end
  end

  (* mark_debug = "true" *) wire ppu_wr_assert = ppu_wr_n_filter_prev & ~ppu_wr_n_filter;
  // (* mark_debug = "true" *)wire ppu_wr_deassert = ~ppu_wr_n_filter & ~ppu_wr_n_sync_prev & ppu_wr_n_sync;

  // ppu_rd_n 3-stage synchronizer
  reg ppu_rd_n_tmp1, ppu_rd_n_tmp2;
  reg ppu_rd_n_sync, ppu_rd_n_sync_prev;
  always @(posedge gclk) begin
    ppu_rd_n_tmp1      <= ppu_rd_n;
    // ppu_rd_n_tmp2      <= ppu_rd_n_tmp1;
    ppu_rd_n_sync      <= ppu_rd_n_tmp1;
    ppu_rd_n_sync_prev <= ppu_rd_n_sync;
  end

  reg [3:0] ppu_rd_n_count = 0;
  (* mark_debug = "true" *) reg ppu_rd_n_filter = 1;
  reg ppu_rd_n_filter_prev = 1;

  always @(posedge gclk) begin
    ppu_rd_n_filter_prev <= ppu_rd_n_filter;
    if (ppu_rd_n_sync == ppu_rd_n_filter) begin
      ppu_rd_n_count <= 0;
    end else begin
      if (ppu_rd_n_count == PPU_GLITCH_FILTER - 1) begin
        ppu_rd_n_filter <= ppu_rd_n_sync;
        ppu_rd_n_count  <= 0;
      end else begin
        ppu_rd_n_count <= ppu_rd_n_count + 1;
      end
    end
  end

  (* mark_debug = "true" *) wire ppu_rd_assert = ppu_rd_n_filter_prev & ~ppu_rd_n_filter;
  // (* mark_debug = "true" *) wire ppu_rd_deassert = ~ppu_rd_n_filter & ~ppu_rd_n_sync_prev & ppu_rd_n_sync;

  reg ppu_addr_latched = 0;
  reg ppu_data_in_latched = 0;
  (* mark_debug = "true" *) reg [7:0] ppu_data_in_lat = 0;
  (* mark_debug = "true" *) reg [13:0] ppu_addr_lat = 0;

  always @(posedge gclk) begin
    if (ppu_wr_assert | ppu_rd_assert) begin
      ppu_addr_latched <= 1;
      ppu_addr_lat <= ppu_addr;
    end

    if (ppu_addr_latched) begin
      ppu_addr_latched <= 0;
      ppu_data_in_latched <= 1;
      ppu_data_in_lat <= ppu_data_in;
    end
  end

  // wire ppu_addr_13_n = ~ppu_addr[13];
  // reg ppu_addr_13_n_tmp1, ppu_addr_13_n_tmp2;
  // reg ppu_addr_13_n_sync, ppu_addr_13_n_sync_prev;
  // always @(posedge gclk) begin
  //   ppu_addr_13_n_tmp1      <= ppu_addr_13_n;
  //   // ppu_addr_13_n_tmp2      <= ppu_addr_13_n_tmp1;
  //   ppu_addr_13_n_sync      <= ppu_addr_13_n_tmp1;
  //   ppu_addr_13_n_sync_prev <= ppu_addr_13_n_sync;
  // end

  assign ppu_d_tx_en = ~ppu_rd_n_filter & ~ppu_addr_lat[13];
  //assign ppu_d_tx_en = 0;
  assign ciram_ce_n  = ~ppu_addr_lat[13];
  // assign ciram_a10   = ppu_addr[10];  // vertical mirroring
  // assign ciram_ce_n  = 0;
  assign ciram_a10   = ppu_addr_lat[10];

  (* mark_debug = "true" *) reg [7:0] cpu_data_in_lat = 0;
  (* mark_debug = "true" *) reg [14:0] cpu_addr_lat = 0;
  (* mark_debug = "true" *) reg romsel_n_lat = 1;
  (* mark_debug = "true" *) reg cpu_rw_lat = 1;

  always @(posedge gclk) begin
    if (m2_rising) begin
      cpu_addr_lat <= cpu_addr;
      cpu_rw_lat   <= cpu_rw;
      romsel_n_lat <= romsel_n;
    end

    if (m2_falling) begin
      cpu_data_in_lat <= cpu_data_in;
    end
  end

  reg romsel_n_tmp1, romsel_n_tmp2;
  reg romsel_n_sync, romsel_n_sync_prev;
  always @(posedge gclk) begin
    romsel_n_tmp1      <= romsel_n;
    // romsel_n_tmp2      <= romsel_n_tmp1;
    romsel_n_sync      <= romsel_n_tmp1;
    romsel_n_sync_prev <= romsel_n_sync;
  end

  assign cpu_d_tx_en = ~romsel_n_sync & cpu_rw_lat & m2_filter;
  //assign cpu_d_tx_en = ~romsel_n_lat & cpu_rw_lat;
  //assign cpu_d_tx_en = 0;

  // possible to write to LED_DATA_ADDR only
  wire wr_n_a = ~(cpu_addr_lat[13:0] == LED_DATA_ADDR && LED_DATA_WRITABLE && !cpu_rw_lat);

  // memory mapping
  mem #(
      .MEM_DEPTH(32768),
      .INIT_FILE(PRG_MEM_INIT_FILE)
  ) prg_mem (
      .clk_a(gclk),
      .addr_a(PRG_MEM_CAP ? cpu_addr_lat : cpu_addr_lat[13:0]),
      .data_in_a(cpu_data_in_lat),
      .data_out_a(cpu_data_out),
      .wr_n_a(wr_n_a),
      .ce_a(1),

      .clk_b(gclk),
      .addr_b(LED_DATA_ADDR),
      .data_in_b(8'h00),
      .data_out_b(led),
      .wr_n_b(1),
      .ce_b(1)
  );

  mem #(
      .MEM_DEPTH(8192),
      .INIT_FILE(CHR_MEM_INIT_FILE)
  ) chr_mem (
      .clk_a(gclk),
      .addr_a(ppu_addr_lat),
      .data_in_a(ppu_data_in_lat),
      .data_out_a(ppu_data_out),
      .wr_n_a(1),
      .ce_a(1)
  );
endmodule

