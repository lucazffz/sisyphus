`timescale 1ns / 1ps

module nrom (
    input clk,
    (* keep = "true", mark_debug = "true" *) input m2_buffered,
    input [7:0] ppu_data_in,
    output [7:0] ppu_data_out,
    input [13:0] ppu_addr,
    //input ppu_wr_n,
    input ppu_rd_n,

    (* mark_debug = "true" *) input [7:0] cpu_data_in,
    (* mark_debug = "true" *) output [7:0] cpu_data_out,
    (* mark_debug = "true" *) input [13:0] cpu_addr,
    (* mark_debug = "true" *) input cpu_rw,

    //System pins, 
    //input m2,
    //input system_clk,
    (* mark_debug = "true" *) input romsel_n,

    output irq_n,
    output ciram_ce_n,
    output ciram_a10,

    output cpu_d_tx_en,
    output ppu_d_tx_en,

    output [7:0] led
);

  localparam LED_DATA_ADDR = 14'h0007;

  wire ppu_a13_n;

  assign ppu_a13_n = ~ppu_addr[13];

  assign irq_n = 1;
  assign ciram_ce_n = ppu_a13_n;
  assign ciram_a10 = ppu_addr[11];  // horizontal mirroring

  // handle data busses tri-state logic
  assign ppu_d_tx_en = ~ppu_rd_n & ppu_a13_n;
  assign cpu_d_tx_en = ~romsel_n;

  // memory mapping
  mem #(
      .MEM_DEPTH(16384),
      .INIT_FILE("test.mem")
  ) prg_mem (
      .clk_a(clk),
      .addr_a(cpu_addr),
      .data_in_a(cpu_data_in),
      .data_out_a(cpu_data_out),
      .wr_n_a(cpu_rw),
      .ce_a(~romsel_n),

      .clk_b(clk),
      .addr_b(LED_DATA_ADDR),
      .data_in_b(8'h00),
      .data_out_b(led),
      .wr_n_b(1),
      .ce_b(1)
  );
endmodule

