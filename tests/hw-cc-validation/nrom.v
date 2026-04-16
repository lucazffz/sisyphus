`timescale 1ns / 1ps

module nrom (
    input clk,
    input [7:0] ppu_data_in,
    output [7:0] ppu_data_out,
    input [13:0] ppu_addr,
    input ppu_wr_n,
    input ppu_rd_n,

    (* mark_debug = "true" *) input m2,
    (* mark_debug = "true" *) input [7:0] cpu_data_in,
    (* mark_debug = "true" *) output [7:0] cpu_data_out,
    (* mark_debug = "true" *) input [13:0] cpu_addr,
    (* mark_debug = "true" *) input cpu_rw,
    (* mark_debug = "true" *) input romsel_n,
    (* mark_debug = "true"*) output cpu_d_tx_en,

    //System pins, 
    //input m2,
    //input system_clk,

    output irq_n,
    output ciram_ce_n,
    output ciram_a10,

    output ppu_d_tx_en,

    (* mark_debug = "true" *) output [7:0] led
);

  localparam LED_DATA_ADDR = 14'h0008;

  wire ppu_a13_n;

  assign ppu_a13_n = ~ppu_addr[13];

  assign irq_n = 1;
  assign ciram_ce_n = ppu_a13_n;
  assign ciram_a10 = ppu_addr[11];  // horizontal mirroring

  // handle data busses tri-state logic
  assign ppu_d_tx_en = ~ppu_rd_n & ppu_a13_n;

  // Synchronize m2 into gclk domain and detect rising edge.
  // The 6502 address/control signals are stable before m2 rises and held
  // through the high phase, so latching on the synchronized rising edge
  // guarantees the BRAM never sees a transitioning (glitchy) address.
  reg m2_sync1, m2_sync2, m2_prev;
  always @(posedge clk) begin
    m2_sync1 <= m2;
    m2_sync2 <= m2_sync1;
    m2_prev  <= m2_sync2;
  end

  (* mark_debug = "true" *) wire m2_rising = m2_sync2 & ~m2_prev;
  (* mark_debug = "true" *) wire m2_falling = m2_prev & ~m2_sync2;

  (* mark_debug = "true" *) reg [13:0] cpu_addr_lat;
  (* mark_debug = "true" *) reg cpu_rw_lat;
  (* mark_debug = "true" *) reg romsel_n_lat;
  (* mark_debug = "true" *) reg [7:0] cpu_data_in_lat;

  always @(posedge clk) begin
    if (m2_rising) begin
      cpu_addr_lat <= cpu_addr;
      cpu_rw_lat   <= cpu_rw;
      romsel_n_lat <= romsel_n;
    end

    if (m2_falling) begin
      cpu_data_in_lat <= cpu_data_in;
    end
  end

  // FIX: not using latched signals
  assign cpu_d_tx_en = ~romsel_n_lat & cpu_rw_lat;

  // possible to write to LED_DATA_ADDR only
  wire wr_n_a = (cpu_addr_lat == LED_DATA_ADDR ? 0 : 1) | cpu_rw_lat;

  // memory mapping
  mem #(
      .MEM_DEPTH(16384),
      .INIT_FILE("test.mem")
  ) prg_mem (
      .clk_a(clk),
      .addr_a(cpu_addr_lat),
      .data_in_a(cpu_data_in_lat),
      .data_out_a(cpu_data_out),
      .wr_n_a(wr_n_a),
      .ce_a(1),

      .clk_b(clk),
      .addr_b(LED_DATA_ADDR),
      .data_in_b(8'h00),
      .data_out_b(led),
      .wr_n_b(1),
      .ce_b(1)
  );
endmodule

