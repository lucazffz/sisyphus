`timescale 1ns / 1ps

module top (
    // cartridge_connector_rtl_v_1_1 interface (slave)
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 s_cartridge PPU_DATA" *) inout [7:0] s_cartridge_ppu_d,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 s_cartridge PPU_ADDR" *) input [13:0] s_cartridge_ppu_a,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 s_cartridge PPU_A13_N" *) input s_cartridge_ppu_a13_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 s_cartridge PPU_WR_N" *) input s_cartridge_ppu_wr_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 s_cartridge PPU_RD_N" *) input s_cartridge_ppu_rd_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 s_cartridge CPU_DATA" *) inout [7:0] s_cartridge_cpu_d,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 s_cartridge CPU_ADDR" *) input [14:0] s_cartridge_cpu_a,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 s_cartridge CPU_RW" *) input s_cartridge_cpu_rw,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 s_cartridge M2" *) input s_cartridge_m2,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 s_cartridge SYSTEM_CLK" *) input s_cartridge_system_clk,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 s_cartridge ROMSEL_N" *) input s_cartridge_romsel_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 s_cartridge IRQ_N" *) output s_cartridge_irq_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 s_cartridge CIRAM_CE_N" *) output s_cartridge_ciram_ce_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 s_cartridge CIRAM_A10" *) output s_cartridge_ciram_a10,

    // mapper_rtl_v_1_1 interface (master)
    (* X_INTERFACE_INFO = "user:user:mapper_rtl:1.1 m_mapper M2" *) output m_mapper_m2,
    (* X_INTERFACE_INFO = "user:user:mapper_rtl:1.1 m_mapper CIRAM_A10" *) input m_mapper_ciram_a10,
    (* X_INTERFACE_INFO = "user:user:mapper_rtl:1.1 m_mapper PPU_RD_N" *) output m_mapper_ppu_rd_n,
    (* X_INTERFACE_INFO = "user:user:mapper_rtl:1.1 m_mapper IRQ_N" *) input m_mapper_irq_n,
    (* X_INTERFACE_INFO = "user:user:mapper_rtl:1.1 m_mapper CPU_RW" *) output m_mapper_cpu_rw,
    (* X_INTERFACE_INFO = "user:user:mapper_rtl:1.1 m_mapper CPU_ADDR" *) output [14:0] m_mapper_cpu_a,
    (* X_INTERFACE_INFO = "user:user:mapper_rtl:1.1 m_mapper PPU_ADDR" *) output [13:0] m_mapper_ppu_a,
    (* X_INTERFACE_INFO = "user:user:mapper_rtl:1.1 m_mapper PPU_A13_N" *) output m_mapper_ppu_a13_n,
    (* X_INTERFACE_INFO = "user:user:mapper_rtl:1.1 m_mapper CIRAM_CE_N" *) input m_mapper_ciram_ce_n,
    (* X_INTERFACE_INFO = "user:user:mapper_rtl:1.1 m_mapper PPU_WR_N" *) output m_mapper_ppu_wr_n,
    (* X_INTERFACE_INFO = "user:user:mapper_rtl:1.1 m_mapper ROMSEL_N" *) output m_mapper_romsel_n,
    (* X_INTERFACE_INFO = "user:user:mapper_rtl:1.1 m_mapper CPU_DATA" *) output [7:0] m_mapper_cpu_d,
    (* X_INTERFACE_INFO = "user:user:mapper_rtl:1.1 m_mapper SYSTEM_CLK" *) output m_mapper_system_clk,
    (* X_INTERFACE_INFO = "user:user:mapper_rtl:1.1 m_mapper CPU_D_TX_EN" *) input m_mapper_cpu_d_tx_en,
    (* X_INTERFACE_INFO = "user:user:mapper_rtl:1.1 m_mapper PPU_D_TX_EN" *) input m_mapper_ppu_d_tx_en,

    input  [7:0] prg_data_in,
    output [7:0] prg_data_out,
    input  [7:0] chr_data_in,
    output [7:0] chr_data_out,

    // for deciding level shifters dir
    output cpu_data_dir,
    output ppu_data_dir
);
    assign s_cartridge_ppu_d      = m_mapper_ppu_d_tx_en ? prg_data_in : 8'hzz;
    assign s_cartridge_cpu_d      = m_mapper_cpu_d_tx_en ? chr_data_in : 8'hzz;

    assign chr_data_out           = !m_mapper_cpu_d_tx_en ? s_cartridge_ppu_d : 8'h00;
    assign prg_data_out           = !m_mapper_ppu_d_tx_en ? s_cartridge_cpu_d : 8'h00;

    // assumed dir A to B is the direction from NES to cartridge
    assign cpu_data_dir           = ~m_mapper_cpu_d_tx_en;
    assign ppu_data_dir           = ~m_mapper_ppu_d_tx_en;

    assign m_mapper_m2            = s_cartridge_m2;
    assign m_mapper_ppu_rd_n      = s_cartridge_ppu_rd_n;
    assign m_mapper_ppu_wr_n      = s_cartridge_ppu_wr_n;
    assign m_mapper_ppu_a         = s_cartridge_ppu_a;
    assign m_mapper_ppu_a13_n     = s_cartridge_ppu_a13_n;
    assign m_mapper_cpu_rw        = s_cartridge_cpu_rw;
    assign m_mapper_cpu_a         = s_cartridge_cpu_a;
    assign m_mapper_cpu_d         = s_cartridge_cpu_d;
    assign m_mapper_system_clk    = s_cartridge_system_clk;
    assign m_mapper_romsel_n      = s_cartridge_romsel_n;

    assign s_cartridge_irq_n      = m_mapper_irq_n;
    assign s_cartridge_ciram_ce_n = m_mapper_ciram_ce_n;
    assign s_cartridge_ciram_a10  = m_mapper_ciram_a10;
endmodule
