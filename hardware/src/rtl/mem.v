`timescale 1ns / 1ps

// based on the CY6264 SRAM chip
// https://www.cs.uml.edu/~fredm/courses/91.305/files/cy6264.pdf
// Modifications:
// - ce1_n and ce2 combined into ce
// - oe removed as tri-state logic is handled by the top module and disabling the output
//   is therefore not useful
module mem #(
    parameter integer MEM_DEPTH = 1024,
    parameter INIT_FILE = ""
) (
    input clk,
    input wr_n,
    input ce,
    input [$clog2(MEM_DEPTH)-1:0] addr,
    input [7:0] data_in,
    output reg [7:0] data_out
);
    (* ram_style = "block" *) reg [7:0] ram[MEM_DEPTH-1:0];
    
    initial begin
        if (INIT_FILE != "") 
            $readmemh(INIT_FILE, ram, 0, MEM_DEPTH-1);
    end

    always @(posedge clk) begin
        if (ce && !wr_n) 
            ram[addr] <= data_in;
        data_out <= (ce && wr_n) ? ram[addr] : 8'h00; // wr_n here???
    end
endmodule

