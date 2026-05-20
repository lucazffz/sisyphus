`timescale 1ns / 1ps

module led_ctrl (
    input [7:0] mapper_id,
    input jam_detected,
    input decouple_status,
    output reg [7:0] led
);
  always @(*) begin
    if (decouple_status) begin
        led = 8'haa;
    end else if (jam_detected) begin
      led = 8'hff;
    end else begin
      led = mapper_id;
    end
  end
endmodule
