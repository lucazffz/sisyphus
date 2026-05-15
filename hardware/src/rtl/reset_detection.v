`timescale 1ns / 1ps

// Generates a one-cycle strobe when the NES CPU reads the reset vector
// (0xFFFD, the high byte), indicating a CPU reset is in progress.
module reset_detection (
    // verilog_format: off
    (* X_INTERFACE_MODE = "monitor"                                          *)
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE CPU_ADDR" *) input [14:0] cartridge_cpu_a,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE ROMSEL_N" *) input cartridge_romsel_n,
    // verilog_format: on

    input clk,
    input en,
    output reg strobe,
    output reg strobe_n
);
  // lower 15 bits of 0xFFFD (high byte of reset vector)
  localparam RESET_VECTOR_HI = 15'h7FFD;

  wire at_reset_vector = (cartridge_cpu_a == RESET_VECTOR_HI) && !cartridge_romsel_n;
  reg  prev_at_reset_vector = 0;

  always @(posedge clk) begin
    strobe   <= 0;
    strobe_n <= 1;
    if (en) begin
      if (at_reset_vector && !prev_at_reset_vector) begin
        strobe   <= 1;
        strobe_n <= 0;
      end
      prev_at_reset_vector <= at_reset_vector;
    end else begin
      prev_at_reset_vector <= 0;
    end
  end
endmodule
