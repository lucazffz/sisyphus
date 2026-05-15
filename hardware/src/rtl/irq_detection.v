`timescale 1ns / 1ps

// Detects NES IRQ/BRK events and differentiates between:
//   hw_strobe: hardware IRQ — /IRQ asserted by mapper when vector is fetched
//   sw_strobe: software IRQ — BRK instruction (/IRQ idle when vector is fetched)
// Both share the IRQ vector (0xFFFF high byte), distinguished by the /IRQ line state.
module irq_detection (
    // verilog_format: off
    (* X_INTERFACE_MODE = "monitor"                                          *)
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE CPU_ADDR" *) input [14:0] cartridge_cpu_a,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE ROMSEL_N" *) input        cartridge_romsel_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE IRQ_N"    *) input        cartridge_irq_n,
    // verilog_format: on

    input clk,
    input en,
    output reg hw_strobe,  // hardware IRQ (mapper-driven /IRQ)
    output reg sw_strobe  // software IRQ (BRK instruction)
);
  // lower 15 bits of 0xFFFF (high byte of IRQ/BRK vector)
  localparam IRQ_VECTOR_HI = 15'h7FFF;

  wire at_irq_vector = (cartridge_cpu_a == IRQ_VECTOR_HI) && !cartridge_romsel_n;
  reg  prev_at_irq_vector = 0;

  always @(posedge clk) begin
    hw_strobe <= 0;
    sw_strobe <= 0;
    if (en) begin
      if (at_irq_vector && !prev_at_irq_vector) begin
        if (!cartridge_irq_n) hw_strobe <= 1;
        else sw_strobe <= 1;
      end
      prev_at_irq_vector <= at_irq_vector;
    end else begin
      prev_at_irq_vector <= 0;
    end
  end
endmodule
