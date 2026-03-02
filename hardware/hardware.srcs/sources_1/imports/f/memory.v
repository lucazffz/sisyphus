`timescale 1ns / 1ps

// based on the CY6264 SRAM chip
// https://www.cs.uml.edu/~fredm/courses/91.305/files/cy6264.pdf
module mem #(
    parameter integer MEM_DEPTH = 1024
) (
    input wr_n,
    input ce1_n,
    input ce2,
    input oe_n,
    input [$clog2(MEM_DEPTH)-1:0] addr,
    input [7:0] data_in,
    output [7:0] data_out
);
  reg [7:0] ram[0:MEM_DEPTH-1];

  initial begin
        $readmemh("prg_mem_init.mem", ram);
  end

  // not neccrecaily good for FPGA implementation, problems:
  // 1. no clock which might cause glithes
  // 2. internal tri-state logic, not good for FPGA implementation
  always @(*) if (!ce1_n && ce2 && !wr_n) ram[addr] <= data_in;
  assign data_out = (!oe_n && !ce1_n && ce2 && wr_n) ? ram[addr] : 8'h00;
endmodule

