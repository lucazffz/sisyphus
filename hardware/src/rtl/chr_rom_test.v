`timescale 1ns / 1ps

// uses the zedboard switches (address lines) and leds (chr data bus) 
// to test that its possible to read from CHR ROM
module chr_rom_test(
    input gclk,
    input [7:0] sw,
    output [7:0] led
);
    top top(
        .gclk(gclk),
        .ppu_data(led),
        .ppu_addr({6'b0, sw}),
        .ppu_wr_n(1),
        .ppu_rd_n(0),
        
        .m2(0),
        .system_clk(0),
        .romsel_n(0),
        
        .cpu_addr(0),
        .cpu_rw(1)
    );
    
endmodule

