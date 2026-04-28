`timescale 1ns / 1ps

// true dual port write-first RAM
module mem #(
    parameter integer MEM_DEPTH = 1024,
    parameter INIT_FILE = ""
) (
    input clk_a,
    input wr_n_a,
    input ce_a,
    input [$clog2(MEM_DEPTH)-1:0] addr_a,
    input [7:0] data_in_a,
    output reg [7:0] data_out_a,

    input clk_b,
    input wr_n_b,
    input ce_b,
    input [$clog2(MEM_DEPTH)-1:0] addr_b,
    input [7:0] data_in_b,
    output reg [7:0] data_out_b
);
  (* ram_style = "block" *) reg [7:0] ram[MEM_DEPTH-1:0];

  initial begin
    if (INIT_FILE != "") $readmemh(INIT_FILE, ram, 0, MEM_DEPTH - 1);
  end

  always @(posedge clk_a) begin
    if (ce_a && !wr_n_a) begin
      ram[addr_a] <= data_in_a;
      data_out_a  <= data_in_a;
    end
    data_out_a <= (ce_a && wr_n_a) ? ram[addr_a] : 8'h00;
  end

  always @(posedge clk_b) begin
    if (ce_b && !wr_n_b) begin
      ram[addr_b] <= data_in_b;
      data_out_b  <= data_in_b;
    end
    data_out_b <= (ce_b && wr_n_b) ? ram[addr_b] : 8'h00;
  end
endmodule

