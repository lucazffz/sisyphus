`timescale 1ns / 1ps

module nrom (
    input gclk,
    inout [7:0] cpu_data,
    (* mark_debug = "true" *) input m2,
    (* mark_debug = "true" *) input [13:0] cpu_addr,
    (* mark_debug = "true" *) input cpu_rw,
    (* mark_debug = "true" *) input romsel_n,
    (* mark_debug = "true" *) output [7:0] led,

    // for deciding level shifters dir
    output cpu_data_dir,
    output ppu_data_dir,

    output irq_n,
    output ciram_ce_n,
    output ciram_a10
);
  localparam LED_DATA_ADDR = 14'h0000;

  (* mark_debug = "true" *) wire [7:0] cpu_data_out;
  (* mark_debug = "true" *) wire [7:0] cpu_data_in;
  (* mark_debug = "true" *) wire cpu_d_tx_en;

  assign cpu_data = cpu_d_tx_en ? cpu_data_out : 8'hzz;
  assign cpu_data_in = !cpu_d_tx_en ? cpu_data : 8'hcd;
  assign cpu_data_dir = ~cpu_d_tx_en;

  assign irq_n = 1;
  assign ciram_ce_n = 1;
  assign ciram_a10 = 0;
  assign ppu_data_dir = 1;

  // 3-stage synchronizer for reduced metastability probability.
  // m2_sync and m2_sync_prev represents the "current" value of m2 but
  // synchronized to clk. Their values will be updated 3 and 4 clk cycles
  // after m2 respectively.
  reg m2_tmp1, m2_tmp2;
  reg m2_sync, m2_sync_prev;
  always @(posedge gclk) begin
    m2_tmp1 <= m2;
    m2_tmp2 <= m2_tmp1;
    m2_sync <= m2_tmp2;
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
  localparam GLITCH_FILTER = 16;  // 160 ns at 100 MHz
  reg [4:0] m2_count = 0;
  (* mark_debug = "true" *) reg m2_filter = 0;
  reg m2_filter_prev = 0;

  always @(posedge gclk) begin
    m2_filter_prev <= m2_filter;
    if (m2_sync == m2_filter) begin
      m2_count <= 0;
    end else begin
      if (m2_count == GLITCH_FILTER - 1) begin
        m2_filter <= m2_sync;
        m2_count  <= 0;
      end else begin
        m2_count <= m2_count + 1;
      end
    end
  end

  (* mark_debug = "true" *) wire m2_falling = m2_filter & m2_sync_prev & ~m2_sync;
  (* mark_debug = "true" *) wire m2_rising = m2_filter & ~m2_filter_prev;

  (* mark_debug = "true" *) reg [7:0] cpu_data_in_lat = 0;
  (* mark_debug = "true" *) reg [13:0] cpu_addr_lat = 0;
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

  assign cpu_d_tx_en = ~romsel_n_lat & cpu_rw_lat;

  // possible to write to LED_DATA_ADDR only
  wire wr_n_a = (cpu_addr_lat == LED_DATA_ADDR ? 0 : 1) | cpu_rw_lat;

  // memory mapping
  mem #(
      .MEM_DEPTH(16384),
      .INIT_FILE("advanced-store.mem")
  ) prg_mem (
      .clk_a(gclk),
      .addr_a(cpu_addr_lat),
      .data_in_a(cpu_data_in_lat),
      .data_out_a(cpu_data_out),
      .wr_n_a(wr_n_a),
      .ce_a(1),

      .clk_b(gclk),
      .addr_b(LED_DATA_ADDR),
      .data_in_b(8'h00),
      .data_out_b(led),
      .wr_n_b(wr_n_a),
      .ce_b(1)
  );
endmodule

