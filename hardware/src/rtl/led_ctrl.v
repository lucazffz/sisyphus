`timescale 1ns / 1ps

module led_ctrl (
    input [7:0] mapper_id,
    input jam_detected,
    output reg [7:0] led
);
  always @(*) begin
    if (jam_detected) begin
      led = 8'hff;
    end else begin
      led = mapper_id;
    end
  end
endmodule
