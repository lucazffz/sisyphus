`timescale 1ns / 1ps

(* X_INTERFACE_PRIORITY_LIST = "user:user:mapper_rtl:1.1" *)
module nrom (
    // mapper_rtl_v_1_1 interface (slave)
    output s_mapper_ciram_a10,
    input s_mapper_ppu_rd_n,
    output s_mapper_irq_n,
    input [13:0] s_mapper_cpu_addr,
    input [12:0] s_mapper_ppu_addr,
    input s_mapper_ppu_a13_n,
    output s_mapper_ciram_ce_n,
    input s_mapper_romsel_n,
    output s_mapper_cpu_d_tx_en,
    output s_mapper_ppu_d_tx_en,

    output [13:0] prg_addr,
    output prg_we,
    output prg_en,

    output [12:0] chr_addr,
    output chr_we,
    output chr_en
);
  assign s_mapper_irq_n = 1;
  assign s_mapper_ciram_ce_n = s_mapper_ppu_a13_n;
  assign s_mapper_ciram_a10 = s_mapper_ppu_addr[10];  // vertical mirroring

  // handle data busses tri-state logic
  assign s_mapper_ppu_d_tx_en = ~s_mapper_ppu_rd_n & s_mapper_ppu_a13_n;
  assign s_mapper_cpu_d_tx_en = ~s_mapper_romsel_n;

  // memory mapping
  assign prg_addr = s_mapper_cpu_addr;
  assign prg_we = 0;
  assign prg_en = ~s_mapper_romsel_n;

  assign chr_addr = s_mapper_ppu_addr;
  assign chr_we = 0;
  assign chr_en = s_mapper_ppu_a13_n;
endmodule
