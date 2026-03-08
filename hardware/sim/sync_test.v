`timescale 1ns / 1ps

module sync_test ();
  reg m2;  // cpu_addr stable when high
  reg clk;

  // PPU signals
  reg [13:0] ppu_addr;
  reg [7:0] ppu_data_in;
  wire [7:0] ppu_data_out;
  reg ppu_wr_n;
  reg ppu_rd_n;

  // CPU signals
  // reg [14:0] cpu_addr;
  reg [14:0] cpu_addr_l;
  reg [7:0] cpu_data_in_l;
  wire [7:0] cpu_data_out;
  wire romsel_n;
  reg romsel_n_l;
  reg cpu_rw;


  xrom mapper (
      .clk(clk),

      .ppu_data_in(ppu_data_in),
      .ppu_data_out(ppu_data_out),
      .ppu_addr(ppu_addr),
      .ppu_rd_n(ppu_rd_n),
      .ppu_wr_n(ppu_wr_n),

      .cpu_data_in(cpu_data_in_l),
      .cpu_data_out(cpu_data_out),
      .cpu_addr(cpu_addr_l),
      .cpu_rw(cpu_rw),
      .romsel_n(romsel_n_l)

  );

  

  // m2 is 1.662607 MHz for PAL (~601 ns per cycle)
  always #300 m2 = ~m2;
  // always @(m2_lead) #1 m2 <= m2_lead;
  // always @(m2) #1 m2_lag <= m2;

  always #150 clk = ~clk;  // clk is assumed to be 100 MHz (10 ns per cycle)

  assign romsel_n = ~m2;  // assume that cpu a15 is always high
  always @(posedge clk) romsel_n_l <= romsel_n;

  // always @(posedge m2) begin
  //   cpu_addr <= 15'h0001;
  // end

  always @(negedge m2) begin
    // cpu_addr <= 15'hzzzz;
    cpu_data_in_l <= cpu_data_in_l + 1;
  end

  always @(*) begin
    // latching on m2 level is perhaps not
    // neccecary as romsel is tied to mem CE
    if (m2) cpu_addr_l = cpu_addr_l + 1;
  end

  initial begin
    m2 = 0;
    // m2_lead = 0;
    // m2_lead = 0;
    clk = 1;

    cpu_data_in_l = 8'b0;
    cpu_addr_l = 15'h0000;
    cpu_rw = 0;


    ppu_data_in = 8'b0;
    ppu_rd_n = 0;
    ppu_wr_n = 1;



    // --- CPU mem access timing test ---
    // test read data timing

    @(posedge m2) begin
      cpu_rw <= 1;
    end

    @(negedge m2) begin
      #100 cpu_rw <= 0;
    end


    // --- PPU mem access timing test ---
  end
endmodule

module xrom (
    input clk,
    input [7:0] ppu_data_in,
    output [7:0] ppu_data_out,
    input [13:0] ppu_addr,
    input ppu_wr_n,
    input ppu_rd_n,

    input [7:0] cpu_data_in,
    output [7:0] cpu_data_out,
    input [14:0] cpu_addr,
    input cpu_rw,

    input romsel_n
);
  wire ppu_a13_n;

  assign ppu_a13_n = ~ppu_addr[13];

  // memory mapping
  mem #(
      .MEM_DEPTH(8192),
      .INIT_FILE("chr_mem_init.mem")
  ) chr_mem (
      .clk(clk),
      .addr(ppu_addr[12:0]),  // for NROM only 8k is needed
      .data_in(ppu_data_in),
      .data_out(ppu_data_out),
      .wr_n(ppu_wr_n),
      .ce(ppu_a13_n)
  );

  mem #(
      .MEM_DEPTH(16384),
      .INIT_FILE("prg_mem_init.mem")
  ) prg_mem (
      .clk(clk),
      .addr(cpu_addr[13:0]),
      .data_in(cpu_data_in),
      .data_out(cpu_data_out),
      .wr_n(cpu_rw),
      .ce(~romsel_n)
  );
endmodule
