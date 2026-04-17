`timescale 1ns / 1ps

// NOTE: Xilinx IBUF primitive must be available in the simulation library.
// In Vivado, include the unisims library. For other simulators use a stub:
//   module IBUF(input I, output O); assign O = I; endmodule

module testbench;

  // ----------------------------------------------------------------
  // Timing parameters (NES PAL approximation)
  // PAL master clock: 26.6017 MHz, CPU = master/16 = 1.6626 MHz
  // M2 period ~601 ns, ~60/40 high/low duty cycle
  // ----------------------------------------------------------------
  localparam GCLK_HALF_NS = 5;  // 100 MHz FPGA clock (10 ns period)
  localparam M2_HIGH_NS = 362;  // M2 high period  (~60% of 602 ns)
  localparam M2_LOW_NS = 240;  // M2 low period   (~40% of 602 ns)
  localparam SETUP_NS = 225;  // Address/signal setup after m2 falls
  localparam WRITE_DATA_HOLD_TIME_NS = 60;
  localparam WRITE_DATA_SETUP_TIME_NS = 20;

  // ----------------------------------------------------------------
  // DUT ports
  // ----------------------------------------------------------------
  reg         gclk = 0;
  reg         m2 = 0;
  reg  [13:0] cpu_addr = 0;
  reg         cpu_rw = 1;
  reg         romsel_n = 1;
  reg  [ 7:0] cpu_data_drv = 8'hzz;

  wire [ 7:0] cpu_data;
  // wire [ 7:0] ppu_data;
  // reg  [13:0] ppu_addr = 0;
  // reg         ppu_wr_n = 1;
  // reg         ppu_rd_n = 1;
  // reg         system_clk = 0;

  wire irq_n, ciram_ce_n, ciram_a10;
  wire cpu_data_dir, ppu_data_dir;
  wire [7:0] led;

  // CPU drives data bus only during write cycles (cpu_rw=0)
  assign cpu_data = (cpu_rw == 1'b0) ? cpu_data_drv : 8'hzz;
  // assign ppu_data = 8'hzz;

  always #GCLK_HALF_NS gclk = ~gclk;

  nrom dut (
      .gclk        (gclk),
      // .ppu_data    (ppu_data),
      // .ppu_addr    (ppu_addr),
      // .ppu_wr_n    (ppu_wr_n),
      // .ppu_rd_n    (ppu_rd_n),
      .cpu_data    (cpu_data),
      .cpu_addr    (cpu_addr),
      .cpu_rw      (cpu_rw),
      .m2          (m2),
      // .system_clk  (system_clk),
      .romsel_n    (romsel_n),
      .irq_n       (irq_n),
      .ciram_ce_n  (ciram_ce_n),
      .ciram_a10   (ciram_a10),
      .cpu_data_dir(cpu_data_dir),
      .ppu_data_dir(ppu_data_dir),
      .led         (led)
  );

  // ----------------------------------------------------------------
  // Task: drive one CPU cycle and optionally check data at M2 falling edge.
  //
  // Signal timing within one cycle:
  //
  //   |<-- SETUP -->|<-------- M2_HIGH ------->|<-- M2_LOW -->|
  //   addr/rw stable  M2 rises                  M2 falls       end
  //                                              ^ sample DATA here
  //
  //   cyc      - display cycle number
  //   addr     - full 16-bit NES CPU address; romsel_n derived from addr[15]
  //   rw       - 1=read, 0=write
  //   wr_dat   - byte driven by CPU on write cycles (ignored when rw=1)
  //   chk      - 1 = assert cpu_data == exp at M2 falling edge
  //   exp      - expected data (only used when chk=1)
  // ----------------------------------------------------------------
  task automatic cpu_cycle_t;
    input integer cyc;
    input [15:0] addr;
    input rw;
    input [7:0] wr_data;
    input should_check;
    input [7:0] exp;
    begin : cpu_cycle_block
      // === M2 negative edge of previous cycle ===
      real neg_edge_t_ref, pos_edge_t_ref;
      neg_edge_t_ref = $time;
      m2 = 0;
      #10 romsel_n = 1;

      #(neg_edge_t_ref + WRITE_DATA_HOLD_TIME_NS - $time);
      cpu_data_drv = 8'hzz;

      #(neg_edge_t_ref + SETUP_NS - $time);
      cpu_addr = addr[13:0];
      cpu_rw   = rw;

      // === M2 positive edge of current cycle ===
      #(neg_edge_t_ref + M2_LOW_NS - $time);
      pos_edge_t_ref = $time;
      m2 = 1;
      #10 romsel_n = ~addr[15];

      #(pos_edge_t_ref + M2_HIGH_NS - WRITE_DATA_SETUP_TIME_NS - $time);
      cpu_data_drv = (rw == 1'b0) ? wr_data : 8'hzz;

      // === M2 negative edge of current cycle ===
      #(pos_edge_t_ref + M2_HIGH_NS - $time);
      m2 = 0;

      if (should_check) begin
        if (cpu_data === exp)
          $display(
              "PASS  cyc %02d | addr=%04h rw=%b | data=%02h == %02h", cyc, addr, rw, cpu_data, exp
          );
        else
          $display(
              "FAIL  cyc %02d | addr=%04h rw=%b | data=%02h != %02h (expected)",
              cyc,
              addr,
              rw,
              cpu_data,
              exp
          );
      end else begin
        $display("      cyc %02d | addr=%04h rw=%b | data=%02h  (no check)", cyc, addr, rw,
                 cpu_data);
      end
    end
  endtask

  // ----------------------------------------------------------------
  // Stimulus: power-up reset sequence + first program iteration
  // ----------------------------------------------------------------
  initial begin
    $dumpfile("testbench.vcd");
    $dumpvars(0, testbench);

    #100;  // power-on stabilisation

    // FIX: any assignment delays in between cpu_cycle_t invocations will
    // fuck up the timing

    // ============================================================
    // Reset sequence (cycles 1–7)
    // R/W is 1 throughout (all reads, even cycles 3-5 are
    // inhibited stack reads — writes suppressed by 6502 internally)
    // ============================================================
    $display("--- Reset sequence ---");
    // Cycles 1-2: dummy reads, PC undefined at power-up
    cpu_cycle_t(1, 16'h0000, 1, 8'hxx, 0, 8'hxx);
    cpu_cycle_t(2, 16'h0000, 1, 8'hxx, 0, 8'hxx);
    // Cycles 3-5: inhibited stack reads ($01FF, $01FE, $01FD)
    cpu_cycle_t(3, 16'h01ff, 1, 8'hxx, 0, 8'hxx);
    cpu_cycle_t(4, 16'h01fe, 1, 8'hxx, 0, 8'hxx);
    cpu_cycle_t(5, 16'h01fd, 1, 8'hxx, 0, 8'hxx);
    // Cycle 6: reset vector low byte — $FFFC → expect $00
    cpu_cycle_t(6, 16'hfffc, 1, 8'hxx, 1, 8'h00);
    // Cycle 7: reset vector high byte — $FFFD → expect $80
    cpu_cycle_t(7, 16'hfffd, 1, 8'hxx, 1, 8'h80);

    // ============================================================
    // LDA #$00  (cycles 8-9)
    // ============================================================
    $display("--- LDA #$55 ---");
    cpu_cycle_t(8, 16'h8000, 1, 8'hxx, 1, 8'ha9);  // opcode fetch
    cpu_cycle_t(9, 16'h8001, 1, 8'hxx, 1, 8'h55);  // immediate operand

    // ============================================================
    // STA $8007  (cycles 10-13)
    // ============================================================
    $display("--- STA $8008 ---");
    cpu_cycle_t(10, 16'h8002, 1, 8'hxx, 1, 8'h8d);  // opcode fetch
    cpu_cycle_t(11, 16'h8003, 1, 8'hxx, 1, 8'h08);  // addr low
    cpu_cycle_t(12, 16'h8004, 1, 8'hxx, 1, 8'h80);  // addr high
    // Cycle 13: write $55 to $8008, cpu_rw=0
    cpu_cycle_t(13, 16'h8008, 0, 8'h55, 0, 8'hxx);

    // Check LED output reflects the write
    if (led === 8'h55) $display("PASS  led=%02h after write", led);
    else $display("FAIL  led=%02h after write (expected 55)", led);

    // JMP $8000  (cycles 14-16)
    $display("--- JMP start_address ---");
    cpu_cycle_t(14, 16'h8005, 1, 8'hxx, 1, 8'h4c);  // opcode
    cpu_cycle_t(15, 16'h8006, 1, 8'hxx, 1, 8'h00);  // addr low
    cpu_cycle_t(16, 16'h8007, 1, 8'hxx, 1, 8'h80);  // addr high

    #500;
    $display("=== simulation complete ===");
    $finish;
  end

endmodule
