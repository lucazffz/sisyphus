module schmitt_trigger_buf #(
    parameter HIGH_THRESHOLD = 3,
    parameter LOW_THRESHOLD  = 3
) (
    input  wire clk,
    input  wire rst_n,
    input  wire sig_in,
    output reg  sig_out
);

  localparam HIGH_CNT_W = $clog2(HIGH_THRESHOLD + 1);
  localparam LOW_CNT_W = $clog2(LOW_THRESHOLD + 1);

  reg [HIGH_CNT_W-1:0] high_cnt;
  reg [ LOW_CNT_W-1:0] low_cnt;

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      sig_out  <= 1'b0;
      high_cnt <= 0;
      low_cnt  <= 0;
    end else begin
      if (sig_in) begin
        low_cnt  <= 0;
        high_cnt <= (high_cnt < HIGH_THRESHOLD) ? high_cnt + 1 : high_cnt;
        if (high_cnt >= HIGH_THRESHOLD) sig_out <= 1'b1;
      end else begin
        high_cnt <= 0;
        low_cnt  <= (low_cnt < LOW_THRESHOLD) ? low_cnt + 1 : low_cnt;
        if (low_cnt >= LOW_THRESHOLD) sig_out <= 1'b0;
      end
    end
  end

endmodule
