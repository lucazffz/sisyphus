`timescale 1ns / 1ps

module testbench_ppu;

  // Timing parameters (NES PAL approximation)
  // PAL master clock: 26.6017 MHz, PPU = master/5 = 5.3203 MHz
  // PPU clock period ~188 ns. /RD and /WR assert on a ppu_clk falling edge
  // and deassert on the next falling edge (one full PPU period). The bus is
  // idle for one PPU cycle between accesses — active every other cycle.
  localparam GCLK_HALF_NS = 5;  // 100 MHz FPGA clock (10 ns period)
  localparam PPU_CLK_HALF_NS = 94;  // PPU clock half-period (~5.32 MHz)
  // localparam PPU_DATA_HOLD_NS  = 10;  // data hold after /WR deasserts

  // Glitch filter adds 8 * 10 ns = 80 ns latency before assert is accepted.
  // Sample data at least 90 ns into the strobe to let BRAM output settle.
  // localparam PPU_SAMPLE_OFFSET_NS = 130;

  // -----------------------------------------------------------------------
  // DUT ports
  // -----------------------------------------------------------------------
  reg         gclk = 0;
  reg         ppu_clk = 0;
  reg         ale = 0;

  // CPU side — held idle (read cycles, romsel_n high) throughout PPU tests
  reg  [14:0] cpu_addr = 15'h0000;
  reg         cpu_rw = 1;
  reg         romsel_n = 1;
  reg         m2 = 0;
  reg  [ 7:0] cpu_data_drv = 8'hzz;
  wire [ 7:0] cpu_data;
  wire irq_n, cpu_data_dir;
  wire [ 7:0] led;

  // PPU side
  reg  [13:0] ppu_addr = 14'h0000;
  reg         ppu_rd_n = 1;
  reg         ppu_wr_n = 1;
  reg  [ 7:0] ppu_data_drv = 8'hzz;
  wire [ 7:0] ppu_data;
  wire ciram_ce_n, ciram_a10, ppu_data_dir;

  assign cpu_data = (cpu_rw == 1'b0) ? cpu_data_drv : 8'hzz;
  // PPU drives data bus only during writes
  assign ppu_data = (ppu_wr_n == 1'b0) ? ppu_data_drv : 8'hzz;

  always #GCLK_HALF_NS gclk = ~gclk;
  always #PPU_CLK_HALF_NS ppu_clk = ~ppu_clk;

  nrom dut (
      .gclk        (gclk),
      .cpu_data    (cpu_data),
      .cpu_addr    (cpu_addr),
      .cpu_rw      (cpu_rw),
      .m2          (m2),
      .romsel_n    (romsel_n),
      .irq_n       (irq_n),
      .cpu_data_dir(cpu_data_dir),
      .led         (led),

      .ppu_data    (ppu_data),
      .ppu_addr    (ppu_addr),
      .ppu_rd_n    (ppu_rd_n),
      .ppu_wr_n    (ppu_wr_n),
      .ppu_data_dir(ppu_data_dir),
      .ciram_ce_n  (ciram_ce_n),
      .ciram_a10   (ciram_a10)
  );

  // -----------------------------------------------------------------------
  // Task: one PPU read cycle.
  //
  // Timing (referenced to ppu_clk falling edges):
  //
  //   negedge          negedge          negedge
  //      |<--- active cycle --->|<--- idle cycle --->|
  //      /RD falls              /RD rises
  //              ^ sample here (PPU_SAMPLE_OFFSET_NS after assert)
  //
  // /RD is asserted on one negedge and deasserted on the next (one full PPU
  // period = 188 ns). The following idle cycle means the bus is only active
  // every other PPU clock cycle. PPU_SAMPLE_OFFSET_NS must exceed the glitch
  // filter latency (80 ns) plus BRAM output settling (~20 ns).
  // -----------------------------------------------------------------------
  task automatic ppu_cycle_pair_t;
    input integer cyc_pair;
    input rd_n;
    input wr_n;
    input [13:0] addr;
    // input should_check;
    // input [7:0] exp;
    begin : ppu_cycle_pair_block
      ale = 1;
      ppu_addr = 14'hxxxx;

      #(PPU_CLK_HALF_NS);
      ale = 0;
      ppu_addr[7:0] = addr[7:0];

      #(PPU_CLK_HALF_NS);
      // assign data here as well
      ppu_addr = addr;
      ppu_rd_n = rd_n;
      ppu_wr_n = wr_n;

      #(2 * PPU_CLK_HALF_NS);
      ppu_rd_n = 1;
      ppu_wr_n = 1;




      // ppu_addr = addr;
      // @(negedge ppu_clk);
      // ppu_rd_n = 0;

      // // Wait for glitch filter + BRAM to settle, then sample
      // #PPU_SAMPLE_OFFSET_NS;
      // if (should_check) begin
      //   if (ppu_data === exp)
      //     $display("PASS  ppu_cyc %02d | READ  addr=%04h | data=%02h == %02h",
      //              cyc, addr, ppu_data, exp);
      //   else
      //     $display("FAIL  ppu_cyc %02d | READ  addr=%04h | data=%02h != %02h (expected)",
      //              cyc, addr, ppu_data, exp);
      // end else begin
      //   $display("      ppu_cyc %02d | READ  addr=%04h | data=%02h  (no check)",
      //            cyc, addr, ppu_data);
      // end

      // // Check control signals
      // if (addr[13] == 0) begin
      //   // CHR ROM range: cartridge drives ppu_data, CIRAM not selected
      //   if (ppu_data_dir === 0)
      //     $display("PASS  ppu_cyc %02d | ppu_data_dir=0 (cartridge drives bus)", cyc);
      //   else
      //     $display("FAIL  ppu_cyc %02d | ppu_data_dir=%b (expected 0)", cyc, ppu_data_dir);
      //   if (ciram_ce_n === 1)
      //     $display("PASS  ppu_cyc %02d | ciram_ce_n=1 (CIRAM not selected)", cyc);
      //   else
      //     $display("FAIL  ppu_cyc %02d | ciram_ce_n=%b (expected 1)", cyc, ciram_ce_n);
      // end else begin
      //   // Nametable range: CIRAM selected, cartridge does not drive
      //   if (ppu_data_dir === 1)
      //     $display("PASS  ppu_cyc %02d | ppu_data_dir=1 (cartridge not driving)", cyc);
      //   else
      //     $display("FAIL  ppu_cyc %02d | ppu_data_dir=%b (expected 1)", cyc, ppu_data_dir);
      //   if (ciram_ce_n === 0)
      //     $display("PASS  ppu_cyc %02d | ciram_ce_n=0 (CIRAM selected)", cyc);
      //   else
      //     $display("FAIL  ppu_cyc %02d | ciram_ce_n=%b (expected 0)", cyc, ciram_ce_n);
      // end

      // @(negedge ppu_clk);  // deassert after one full PPU period
      // ppu_rd_n = 1;
      // @(negedge ppu_clk);  // idle cycle — bus active every other PPU clock
    end
  endtask

  // -----------------------------------------------------------------------
  // Task: one PPU write cycle.
  //
  // Timing (referenced to ppu_clk falling edges):
  //
  //   negedge          negedge          negedge
  //      |<--- active cycle --->|<--- idle cycle --->|
  //      /WR falls              /WR rises + data held PPU_DATA_HOLD_NS
  //
  // Data is latched by the filter on the /WR rising edge, so data must still
  // be valid at that point.
  // -----------------------------------------------------------------------
  // task automatic ppu_write_cycle_t;
  //   input integer cyc;
  //   input [13:0] addr;
  //   input [ 7:0] wr_data;
  //   begin : ppu_write_block
  //     ppu_addr     = addr;
  //     ppu_data_drv = wr_data;
  //     @(negedge ppu_clk);
  //     ppu_wr_n = 0;

  //     @(negedge ppu_clk);  // deassert after one full PPU period
  //     ppu_wr_n     = 1;

  //     #PPU_DATA_HOLD_NS;
  //     ppu_data_drv = 8'hzz;

  //     $display("      ppu_cyc %02d | WRITE addr=%04h data=%02h", cyc, addr, wr_data);
  //     @(negedge ppu_clk);  // idle cycle — bus active every other PPU clock
  //   end
  // endtask

  // -----------------------------------------------------------------------
  // Stimulus
  // -----------------------------------------------------------------------
  initial begin
    $dumpfile("testbench_ppu.vcd");
    $dumpvars(0, testbench_ppu);

    #100;  // power-on stabilization




    // // --- CHR ROM reads (pattern table, addr[13]=0) -----------------------
    // $display("--- PPU reads from CHR ROM (0x0000-0x1FFF) ---");
    ppu_cycle_pair_t(1, 0, 1, 14'h0000);
    ppu_cycle_pair_t(2, 0, 1, 14'h0001);
    ppu_cycle_pair_t(3, 0, 1, 14'h0002);
    ppu_cycle_pair_t(4, 0, 1, 14'h0003);
    ppu_cycle_pair_t(5, 0, 1, 14'h0004);

    // // --- Nametable reads (CIRAM, addr[13]=1) -----------------------------
    // $display("--- PPU reads from nametable (0x2000-0x3FFF, CIRAM) ---");
    // ppu_read_cycle_t(6,  14'h2000, 0, 8'hxx);
    // ppu_read_cycle_t(7,  14'h23c0, 0, 8'hxx);  // attribute table

    // // --- Verify ciram_a10 for vertical mirroring -------------------------
    // // Vertical mirroring: ciram_a10 mirrors ppu_addr[10]
    // $display("--- ciram_a10 vertical mirroring ---");
    // ppu_read_cycle_t(8, 14'h2000, 0, 8'hxx);  // addr[10]=0 -> ciram_a10 should be 0
    // #10;
    // if (ciram_a10 === 0)
    //   $display("PASS  ciram_a10=0 for addr[10]=0");
    // else
    //   $display("FAIL  ciram_a10=%b for addr[10]=0 (expected 0)", ciram_a10);

    // ppu_read_cycle_t(9, 14'h2400, 0, 8'hxx);  // addr[10]=1 -> ciram_a10 should be 1
    // #10;
    // if (ciram_a10 === 1)
    //   $display("PASS  ciram_a10=1 for addr[10]=1");
    // else
    //   $display("FAIL  ciram_a10=%b for addr[10]=1 (expected 1)", ciram_a10);

    #500;
    $display("=== simulation complete ===");
    $finish;
  end

endmodule
