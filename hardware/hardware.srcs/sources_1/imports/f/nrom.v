module nrom (
    // PPU pins - 24 pins
    inout [7:0] ppu_data,
    input [13:0] ppu_addr,
    //input ppu_wr_n,
    input ppu_rd_n,

    // CPU pins - 24 pins
    inout [7:0] cpu_data,
    input [14:0] cpu_addr,
    //input cpu_rw,

    // System pins 
    //input m2,
    //input system_clk,
    input romsel_n,

    output irq_n,
    output ciram_ce_n,
    output ciram_a10
);
    


    wire ppu_a13_n;
    wire [7:0] ppu_data_out;
    wire [7:0] cpu_data_out;
    wire cpu_d_tx_en, ppu_d_tx_en;

    assign ppu_a13_n = ~ppu_addr[13];

    assign irq_n = 1;
    assign ciram_ce_n = ppu_a13_n;
    assign ciram_a10 = ppu_addr[10]; // vertical mirroring
    
    // handle data busses tri-state logic
    assign ppu_d_tx_en = ~ppu_rd_n & ~ppu_a13_n;
    assign cpu_d_tx_en = ~romsel_n; // maybe and with CPU_RW to prevent NROM bus conflicts
     
    assign ppu_data = ppu_d_tx_en ? ppu_data_out : 8'hzz; 
    assign cpu_data = cpu_d_tx_en ? cpu_data_out : 8'hzz; 

    // memory mapping
    (* ram_style = "distributed" *) mem #(.MEM_DEPTH(8192)) chr_mem (
        .addr(ppu_addr[12:0]),  // for NROM only 8k is needed
        .data_in(ppu_data),
        .data_out(ppu_data_out),
        .wr_n(1), // NROM used CHR ROM (read only)
        .ce1_n(0),
        .ce2(ppu_a13_n),
        .oe_n(ppu_rd_n)
    );

    (* ram_style = "distributed" *) mem #(.MEM_DEPTH(32768)) prg_mem (
        .addr(cpu_addr),
        .data_in(cpu_data),
        .data_out(cpu_data_out),
        .wr_n(1),
        .ce1_n(romsel_n),
        .ce2(1),
        .oe_n(0)
    );
endmodule
