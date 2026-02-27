`timescale 1ns/1ps

module test ();

    // PPU signals
    reg [13:0] ppu_addr;
    wire [7:0] ppu_data;
    reg ppu_rd_n;

    // CPU signals
    reg [14:0] cpu_addr;
    wire [7:0] cpu_data;
    reg romsel_n;

    wire irq_n;
    wire ciram_ce_n;
    wire ciram_a10;

    wire [5:0] test_results;

    // instantiate DUT
    nrom nrom1(
        .ppu_data(ppu_data),
        .ppu_addr(ppu_addr),
        .ppu_rd_n(ppu_rd_n),
        .cpu_data(cpu_data),
        .cpu_addr(cpu_addr),
        .romsel_n(romsel_n),
        .irq_n(irq_n),
        .ciram_ce_n(ciram_ce_n),
        .ciram_a10(ciram_a10)
    );

    initial begin
        // preload memories from hex files (same folder)
        $readmemh("chr_mem_init.mem", nrom1.chr_mem.ram);
        $readmemh("prg_mem_init.mem", nrom1.prg_mem.ram);

        // default inactive signals
        ppu_addr = 14'd0;
        cpu_addr = 15'd0;
        ppu_rd_n = 1;
        romsel_n = 1;

        // small delay then perform reads
        #5

        // Read from CHR memory (PPU side)
        $display("--- CHR memory reads (via PPU) ---");
        ppu_rd_n = 0; // enable PPU output
        ppu_addr = 14'h000; #5 $display("chr[0] = %02x", ppu_data); 
        assign test_results[0] = (ppu_data == 8'h00); // expect 0x00 
        ppu_addr = 14'h010; #5 $display("chr[0x10] = %02x", ppu_data);
        assign test_results[1] = (ppu_data == 8'hFF); // expect 0xFF
        ppu_addr = 14'h1FF; #5 $display("chr[0x1FF] = %02x", ppu_data);
        assign test_results[2] = (ppu_data == 8'h00); // expect 0x00
        ppu_rd_n = 1;

        // Read from PRG memory (CPU side)
        #5

        $display("--- PRG memory reads (via CPU) ---");
        romsel_n = 0; // enable PRG output
        cpu_addr = 15'h0000; #5 $display("prg[0] = %02x", cpu_data);
        assign test_results[3] = (cpu_data == 8'h00); // expect 0x00
        cpu_addr = 15'h1000; #5 $display("prg[0x1000] = %02x", cpu_data);
        assign test_results[4] = (cpu_data == 8'hFF); // expect 0xFF
        cpu_addr = 15'h7FFF; #5 $display("prg[0x7FFF] = %02x", cpu_data);
        assign test_results[5] = (cpu_data == 8'h00); // expect 0x00
        romsel_n = 1;

        $display("Test results: %06b", test_results);
        if (test_results == 6'b111111) $display("All tests passed!");
        else $display("Some tests failed!");

        $display("Done");
        $finish;
    end

endmodule