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
  localparam SETUP_NS = 20;  // Address/signal setup before M2 rises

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
  wire [ 7:0] ppu_data;
  reg  [13:0] ppu_addr = 0;
  reg         ppu_wr_n = 1;
  reg         ppu_rd_n = 1;
  reg         system_clk = 0;

  wire irq_n, ciram_ce_n, ciram_a10;
  wire cpu_data_dir, ppu_data_dir;
  wire [7:0] led;

  // CPU drives data bus only during write cycles (cpu_rw=0)
  assign cpu_data = (cpu_rw == 1'b0) ? cpu_data_drv : 8'hzz;
  assign ppu_data = 8'hzz;

  always #GCLK_HALF_NS gclk = ~gclk;

  top dut (
      .gclk        (gclk),
      .ppu_data    (ppu_data),
      .ppu_addr    (ppu_addr),
      .ppu_wr_n    (ppu_wr_n),
      .ppu_rd_n    (ppu_rd_n),
      .cpu_data    (cpu_data),
      .cpu_addr    (cpu_addr),
      .cpu_rw      (cpu_rw),
      .m2          (m2),
      .system_clk  (system_clk),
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
    begin
      // Set up bus signals while M2 is still low.
      // ROMSEL = NAND(A15, M2), so romsel_n is deasserted (1) here.
      cpu_addr     = addr[13:0];
      cpu_rw       = rw;
      romsel_n     = 1'b1;
      cpu_data_drv = (rw == 1'b0) ? wr_data : 8'hzz;

      #SETUP_NS;

      // M2 and ROMSEL assert together: ROMSEL = NAND(A15, M2)
      m2       = 1;
      romsel_n = ~addr[15];
      #M2_HIGH_NS;

      // M2 falling edge — DATA is guaranteed stable here.
      // ROMSEL deasserts together with M2.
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

      #10 romsel_n = 1'b1;


      #(M2_LOW_NS - SETUP_NS - 10);
    end
  endtask

  // ----------------------------------------------------------------
  // Stimulus: power-up reset sequence + first program iteration
  // ----------------------------------------------------------------
  initial begin
    $dumpfile("testbench.vcd");
    $dumpvars(0, testbench);

    #100;  // power-on stabilisation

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
    $display("--- LDA #$00 ---");
    cpu_cycle_t(8, 16'h8000, 1, 8'hxx, 1, 8'ha9);  // opcode fetch
    cpu_cycle_t(9, 16'h8001, 1, 8'hxx, 1, 8'h00);  // immediate operand

    // ============================================================
    // STA $8007  (cycles 10-13)
    // ============================================================
    $display("--- STA $8007 ---");
    cpu_cycle_t(10, 16'h8002, 1, 8'hxx, 1, 8'h8d);  // opcode fetch
    cpu_cycle_t(11, 16'h8003, 1, 8'hxx, 1, 8'h07);  // addr low
    cpu_cycle_t(12, 16'h8004, 1, 8'hxx, 1, 8'h80);  // addr high
    // Cycle 13: write $00 to $8007, cpu_rw=0
    cpu_cycle_t(13, 16'h8007, 0, 8'h00, 0, 8'hxx);

    // Check LED output reflects the write
    #30;
    if (led === 8'h00) $display("PASS  led=%02h after write", led);
    else $display("FAIL  led=%02h after write (expected 00)", led);

    // BVC start_address  (cycles 14-16)
    // V flag is always 0 (no SEV), branch always taken.
    // Offset: $8000 - $8007 = -7 = $F9
    $display("--- BVC start_address ---");
    cpu_cycle_t(14, 16'h8005, 1, 8'hxx, 1, 8'h50);  // opcode
    cpu_cycle_t(15, 16'h8006, 1, 8'hxx, 1, 8'hf9);  // branch offset
    // Cycle 16: idle read from $8007 — $CD initially, $00 after write
    cpu_cycle_t(16, 16'h8007, 1, 8'hxx, 1, 8'h00);

    #500;
    $display("=== simulation complete ===");
    $finish;
  end

endmodule
