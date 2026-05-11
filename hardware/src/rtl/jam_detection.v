`timescale 1ns / 1ps

module jam_detection #(
    JAM_THRESHOLD = 500000
) (
    // verilog_format: off
    (* X_INTERFACE_MODE = "monitor"                                          *)
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE CPU_ADDR" *) input [14:0] cartridge_cpu_a,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE ROMSEL_N" *) input cartridge_romsel_n,
    // verilog_format: on

    input clk,
    input en,
    input auto_reset,
    output reg detected
);
  localparam RESET_VECTOR = 16'hFFFD;
  reg [19:0] counter = 0;

  always @(posedge clk) begin
    if (en) begin
      if (cartridge_cpu_a == RESET_VECTOR[14:0] && !cartridge_romsel_n && auto_reset) begin
        detected <= 0;
        counter  <= 0;
      end else if (cartridge_cpu_a == 15'h7FFF && !cartridge_romsel_n) begin
        if (!detected) begin
          if (counter == JAM_THRESHOLD[19:0]) detected <= 1;
          else counter <= counter + 1;
        end
      end else begin
        counter <= 0;
      end
    end
  end
endmodule
