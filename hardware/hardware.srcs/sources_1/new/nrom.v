`timescale 1ns / 1ps

module nrom (
    input clk,
    input [7:0] ppu_data_in,
    output [7:0] ppu_data_out,
    input [13:0] ppu_addr,
    //input ppu_wr_n,
    input ppu_rd_n,
    
    input [7:0] cpu_data_in,
    output [7:0] cpu_data_out,
    input [14:0] cpu_addr,
    input cpu_rw,

    //System pins, 
    //input m2,
    //input system_clk,
    input romsel_n,

    output irq_n,
    output ciram_ce_n,
    output ciram_a10,
    
    output cpu_d_tx_en,
    output ppu_d_tx_en
);
    wire ppu_a13_n;

    assign ppu_a13_n = ~ppu_addr[13];

    assign irq_n = 1;
    assign ciram_ce_n = ppu_a13_n;
    assign ciram_a10 = ppu_addr[10]; // vertical mirroring
    
    // handle data busses tri-state logic
    assign ppu_d_tx_en = ~ppu_rd_n & ppu_a13_n;
    assign cpu_d_tx_en = ~romsel_n & cpu_rw; // maybe and with CPU_RW to prevent NROM bus conflicts,
    //should not be an issue as CPU_RW should never be high when romsel_n is high,
    //but better safe than sorry
    
    // memory mapping
    mem #(.MEM_DEPTH(8192), .INIT_FILE("chr_mem_init.mem")) chr_mem (
        .clk(clk),
        .addr(ppu_addr[12:0]),  // for NROM only 8k is needed
        .data_in(ppu_data_in),
        .data_out(ppu_data_out),
        .wr_n(1), // NROM used CHR ROM (read only)
        .ce(ppu_a13_n)
    );

    mem #(.MEM_DEPTH(16384), .INIT_FILE("prg_mem_init.mem")) prg_mem (
        .clk(clk),
        .addr(cpu_addr[13:0]),
        .data_in(cpu_data_in),
        .data_out(cpu_data_out),
        .wr_n(1),
        .ce(~romsel_n)
    );
endmodule
