`timescale 1ns / 1ps

module top (
    input gclk,

    inout [7:0] ppu_data,
    input [13:0] ppu_addr,
    input ppu_wr_n,
    input ppu_rd_n,

    inout [7:0] cpu_data,
    input [13:0] cpu_addr,
    input cpu_rw,

    (* dont_touch = "true" *) input m2,
    input system_clk,
    input romsel_n,

    output irq_n,
    output ciram_ce_n,
    output ciram_a10,

    // for deciding level shifters dir
    output cpu_data_dir,
    output ppu_data_dir,

    output [7:0] led
);
  wire [7:0] cpu_data_out, ppu_data_out;
  wire cpu_d_tx_en, ppu_d_tx_en;

  assign ppu_data = ppu_d_tx_en ? ppu_data_out : 8'hzz;
  assign cpu_data = cpu_d_tx_en ? cpu_data_out : 8'hzz;

  // assumed dir A to B is the direction from NES to cartridge
  assign cpu_data_dir = ~cpu_d_tx_en;
  assign ppu_data_dir = ~ppu_d_tx_en;
  
  wire m2_buffered;

IBUF m2_IBUF_inst (
    .I(m2),        // input - connects to top-level port
    .O(m2_buffered) // output - use this net everywhere inside your design
);

  nrom mapper (
      .m2_buffered(m2_buffered),
      .ppu_data_in(ppu_data),
      .ppu_data_out(ppu_data_out),
      .ppu_addr(ppu_addr),
      .ppu_rd_n(ppu_rd_n),

      .cpu_data_in(cpu_data),
      .cpu_data_out(cpu_data_out),
      .cpu_addr(cpu_addr),
      .romsel_n(romsel_n),
      .cpu_rw(cpu_rw),

      .irq_n(irq_n),
      .ciram_ce_n(ciram_ce_n),
      .ciram_a10(ciram_a10),

      .clk(gclk),
      .cpu_d_tx_en(cpu_d_tx_en),
      .ppu_d_tx_en(ppu_d_tx_en),
      .led(led)
  );
endmodule

