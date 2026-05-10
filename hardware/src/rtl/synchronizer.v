module synchronizer #(
    parameter STAGES = 2
) (
    input  wire clk,
    input  wire rst_n,
    input  wire sig_in,
    output wire sig_out
);

  (* ASYNC_REG = "TRUE" *) reg sync_chain[STAGES-1:0];

  genvar i;
  generate
    for (i = 0; i < STAGES; i = i + 1) begin : sync_stage
      always @(posedge clk or negedge rst_n) begin
        if (!rst_n) sync_chain[i] <= {1'b0};
        else sync_chain[i] <= (i == 0) ? sig_in : sync_chain[i-1];
      end
    end
  endgenerate

  assign sig_out = sync_chain[STAGES-1];

endmodule
