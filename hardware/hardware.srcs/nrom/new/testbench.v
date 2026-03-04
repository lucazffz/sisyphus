`timescale 1ns/1ps

module test ();
    reg clk;
    // PPU signals
    reg [13:0] ppu_addr;
    wire [7:0] ppu_data_in;
    wire [7:0] ppu_data_out;
    wire ppu_d_tx_en;
    reg ppu_rd_n;

    // CPU signals
    reg [14:0] cpu_addr;
    wire [7:0] cpu_data_in;
    wire [7:0] cpu_data_out;
    wire cpu_d_tx_en;
    reg romsel_n;

    // helper regs for tests
    reg [7:0] prg_lo;
    reg [7:0] prg_hi;
    wire irq_n;
    wire ciram_ce_n;
    wire ciram_a10;

    reg [2:0] chr_mem_test_results;
    reg [2:0] prg_mem_test_results;
    reg prg_mapping_test_result;
    reg tri_state_cpu_test_result;
    reg tri_state_ppu_test_result;

    reg [3:0] test_results;

    // instantiate DUT
    nrom nrom1(
        .clk(clk),
        .ppu_data_in(ppu_data_in),
        .ppu_data_out(ppu_data_out),
        .ppu_addr(ppu_addr),
        .ppu_rd_n(ppu_rd_n),
        .cpu_data_in(cpu_data_in),
        .cpu_data_out(cpu_data_out),
        .cpu_addr(cpu_addr),
        .cpu_rw(cpu_rw),
        .romsel_n(romsel_n),
        .irq_n(irq_n),
        .ciram_ce_n(ciram_ce_n),
        .ciram_a10(ciram_a10),
        .cpu_d_tx_en(cpu_d_tx_en), 
        .ppu_d_tx_en(ppu_d_tx_en)
    );

    reg cpu_rw; // added cpu_rw signal for tri-state test
    
    function [55:0] pass_fail_str;
        input result;
        begin
            case(result)
                1'b1: pass_fail_str = {"PASS", {3{" "}}};
                1'b0: pass_fail_str = {"FAIL", {3{" "}}};
                default: pass_fail_str = "UNKNOWN";
            endcase
        end
    endfunction

    function [95:0] mirror_str;
        input result;
        begin
            mirror_str = result ? {"MIRRORING", {3{" "}}} : "NO MIRRORING";
        end
    endfunction
    
    always #5 clk = ~clk; // 100MHz clock

    initial begin
        //default clk value
        clk = 0;
        // default inactive signals
        ppu_addr = 14'd0;
        cpu_addr = 15'd0;
        ppu_rd_n = 1;
        romsel_n = 1;

        // clear test results
        test_results = 4'b0;
        prg_lo = 8'h00;
        prg_hi = 8'h00;

        // small delay then perform reads
        #5

        // Read from CHR memory (PPU side)
        $display("--- CHR memory reads (via PPU) ---");
        ppu_rd_n = 0; // enable PPU output
        ppu_addr = 14'h000;
        @(posedge clk);
        $display("chr[0] = %02x", ppu_data_out);
        chr_mem_test_results[0] = (ppu_data_out == 8'h00); // expect 0x00
        ppu_addr = 14'h010;
        @(posedge clk);
        $display("chr[0x10] = %02x", ppu_data_out);
        chr_mem_test_results[1] = (ppu_data_out == 8'h11); // expect 0x11
        ppu_addr = 14'h1FF;
        @(posedge clk);
        $display("chr[0x1FF] = %02x", ppu_data_out);
        chr_mem_test_results[2] = (ppu_data_out == 8'h00); // expect 0x00
        ppu_rd_n = 1;

        // Read from PRG memory (CPU side)
        @(posedge clk);
        $display("--- PRG memory reads (via CPU) ---");
        romsel_n = 0; // enable PRG output
        cpu_addr = 15'h0000;
        @(posedge clk);
        $display("prg[0] = %02x", cpu_data_out);
        prg_mem_test_results[0] = (cpu_data_out == 8'h00); // expect 0x00
        cpu_addr = 15'h1000;
        @(posedge clk);
        $display("prg[0x1000] = %02x", cpu_data_out);
        prg_mem_test_results[1] = (cpu_data_out == 8'hF0); // expect 0xF0
        cpu_addr = 15'h7FFF;
        @(posedge clk);
        $display("prg[0x7FFF] = %02x", cpu_data_out);
        prg_mem_test_results[2] = (cpu_data_out == 8'hFF); // expect 0xFF

        // PRG mapping/mirror detection: read base and base+16KB
        cpu_addr = 15'h0000;
        @(posedge clk);
        prg_lo = cpu_data_out;
        cpu_addr = 15'h4000;
        @(posedge clk);
        prg_hi = cpu_data_out; // 16KB = 0x4000
        $display("PRG mapping check: prg[0]=%02x prg[0+16KB]=%02x", prg_lo, prg_hi);
        // If they match then this is a 16KB PRG mirrored into the upper half
        if (prg_lo == prg_hi) begin
            $display("Detected 16KB PRG (mirrored)");
            prg_mapping_test_result = 1'b1;
        end else begin
            $display("Detected 32KB PRG (no mirror)");
            prg_mapping_test_result = 1'b0;
        end

        romsel_n = 1;
        ppu_rd_n = 1;
        
        cpu_rw = 1; // set to read mode for tri-state test
        cpu_addr = 15'h8FFF; // an address outside of PRG ROM range to check tri-state behavior

        @(posedge clk); // wait for CPU data bus to go high impedance
        if (cpu_d_tx_en == 1'b0) begin
            $display("Tri-state check passed: transfer enable is low when romsel_n is high, CPU data bus is high impedance");
            tri_state_cpu_test_result = 1'b1; // pass the tri-state test
        end else begin
            $display("Error: Transfer enable is high when romsel_n is high, CPU data bus should be high impedance, %02x", cpu_data_out);
            tri_state_cpu_test_result = 1'b0; // fail the tri-state test
        end

        #5
        
        if (ppu_d_tx_en == 1'b0) begin
            $display("Tri-state check passed: transfer enable is low when ppu_rd_n is high, PPU data bus is high impedance");
            tri_state_ppu_test_result = 1'b1; // pass the tri-state test
        end else begin
            $display("Error: Transfer enable is high when ppu_rd_n is high, PPU data bus should be high impedance, %02x", ppu_data_out);
            tri_state_ppu_test_result = 1'b0; // fail the tri-state test
        end

        // Update test_results based on individual test results
        test_results[0] = &chr_mem_test_results; // all CHR mem tests must pass
        test_results[1] = &prg_mem_test_results; // all PRG mem tests must pass
        test_results[2] = tri_state_cpu_test_result;
        test_results[3] = tri_state_ppu_test_result;

        $display("Test results: %04b", test_results);
        if (test_results == 4'b1111) $display("All tests passed!");
        else $display("Some tests failed.");

        $display("Detailed test results:");
        $display("CHR mem test: %s", pass_fail_str(&chr_mem_test_results));
        $display("PRG mem test: %s", pass_fail_str(&prg_mem_test_results));
        $display("PRG mapping test (16KB mirror detection): %s", mirror_str(prg_mapping_test_result));
        $display("CPU tri-state test: %s", pass_fail_str(tri_state_cpu_test_result));
        $display("PPU tri-state test: %s", pass_fail_str(tri_state_ppu_test_result));

        $display("Done");
        $finish;
    end

endmodule