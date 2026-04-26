`timescale 1ns / 1ps

module bridge (
    // NOTE: leave commented interface members. Needed to be commented out
    // because Vivado would complain that they are not part of the
    // constraint .xdc file (not connected on perfboard) 
    // verilog_format: off
    // --- CARTRIDGE RAW (cartridge_raw_rtl:1.1) 
    (* X_INTERFACE_INFO = "user:user:cartridge_raw_rtl:1.0 S_CARTRIDGE_RAW M2"          *) input  s_cartridge_raw_m2,
    (* X_INTERFACE_INFO = "user:user:cartridge_raw_rtl:1.0 S_CARTRIDGE_RAW PPU_RD_N"    *) input  s_cartridge_raw_ppu_rd_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_raw_rtl:1.0 S_CARTRIDGE_RAW PPU_WR_N"    *) input  s_cartridge_raw_ppu_wr_n,
    // (* X_INTERFACE_INFO = "user:user:cartridge_raw_rtl:1.1 S_CARTRIDGE_RAW PPU_A13_N"   *) input  s_cartridge_raw_ppu_a13_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_raw_rtl:1.0 S_CARTRIDGE_RAW PPU_ADDR"    *) input  [13:0] s_cartridge_raw_ppu_addr,
    (* X_INTERFACE_INFO = "user:user:cartridge_raw_rtl:1.0 S_CARTRIDGE_RAW PPU_DATA"    *) inout   [7:0] s_cartridge_raw_ppu_data,
    (* X_INTERFACE_INFO = "user:user:cartridge_raw_rtl:1.0 S_CARTRIDGE_RAW CPU_RW"      *) input  s_cartridge_raw_cpu_rw,
    (* X_INTERFACE_INFO = "user:user:cartridge_raw_rtl:1.0 S_CARTRIDGE_RAW CPU_ADDR"    *) input  [14:0] s_cartridge_raw_cpu_addr,
    (* X_INTERFACE_INFO = "user:user:cartridge_raw_rtl:1.0 S_CARTRIDGE_RAW CPU_DATA"    *) inout   [7:0] s_cartridge_raw_cpu_data,
    (* X_INTERFACE_INFO = "user:user:cartridge_raw_rtl:1.0 S_CARTRIDGE_RAW ROMSEL_N"    *) input  s_cartridge_raw_romsel_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_raw_rtl:1.0 S_CARTRIDGE_RAW SYSTEM_CLK"  *) input  s_cartridge_raw_system_clk,
    (* X_INTERFACE_INFO = "user:user:cartridge_raw_rtl:1.0 S_CARTRIDGE_RAW IRQ_N"       *) output s_cartridge_raw_irq_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_raw_rtl:1.0 S_CARTRIDGE_RAW CIRAM_CE_N"  *) output s_cartridge_raw_ciram_ce_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_raw_rtl:1.0 S_CARTRIDGE_RAW CIRAM_A10"   *) output s_cartridge_raw_ciram_a10,
    // (* X_INTERFACE_INFO = "user:user:cartridge_raw_rtl:1.1 S_CARTRIDGE_RAW CIC_RST_N"   *) input  s_cartridge_raw_cic_rst_n,
    // (* X_INTERFACE_INFO = "user:user:cartridge_raw_rtl:1.1 S_CARTRIDGE_RAW CIC_TOPAK"   *) input  s_cartridge_raw_cic_topak,
    // (* X_INTERFACE_INFO = "user:user:cartridge_raw_rtl:1.1 S_CARTRIDGE_RAW CIC_TOMB"    *) output s_cartridge_raw_cic_tomb,
    // (* X_INTERFACE_INFO = "user:user:cartridge_raw_rtl:1.1 S_CARTRIDGE_RAW CIC_CLK"     *) input  s_cartridge_raw_cic_clk,
    // (* X_INTERFACE_INFO = "user:user:cartridge_raw_rtl:1.1 S_CARTRIDGE_RAW EXP"         *) output [9:0] s_cartridge_raw_exp,

    // --- CARTRIDGE (cartridge_rtl:1.0) 
    (* X_INTERFACE_MODE = "master"                                                *)
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 M_CARTRIDGE PPU_DATA_IN"   *) output [ 7:0] m_cartridge_ppu_d_in,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 M_CARTRIDGE PPU_DATA_OUT"  *) input  [ 7:0] m_cartridge_ppu_d_out,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 M_CARTRIDGE PPU_ADDR"      *) output [13:0] m_cartridge_ppu_a,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 M_CARTRIDGE PPU_WR_N"      *) output m_cartridge_ppu_wr_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 M_CARTRIDGE PPU_RD_N"      *) output m_cartridge_ppu_rd_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 M_CARTRIDGE CPU_DATA_IN"   *) output [ 7:0] m_cartridge_cpu_d_in,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 M_CARTRIDGE CPU_DATA_OUT"  *) input  [ 7:0] m_cartridge_cpu_d_out,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 M_CARTRIDGE CPU_ADDR"      *) output [14:0] m_cartridge_cpu_a,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 M_CARTRIDGE CPU_RW"        *) output m_cartridge_cpu_rw,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 M_CARTRIDGE M2"            *) output m_cartridge_m2,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 M_CARTRIDGE SYSTEM_CLK"    *) output m_cartridge_system_clk,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 M_CARTRIDGE ROMSEL_N"      *) output m_cartridge_romsel_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 M_CARTRIDGE IRQ_N"         *) input  m_cartridge_irq_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 M_CARTRIDGE CIRAM_CE_N"    *) input  m_cartridge_ciram_ce_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 M_CARTRIDGE CIRAM_A10"     *) input  m_cartridge_ciram_a10,
    // (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 M_CARTRIDGE CIC_RST_N"     *) output m_cartridge_cic_rst_n,
    // (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 M_CARTRIDGE CIC_TOPAK"     *) output m_cartridge_cic_topak,
    // (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 M_CARTRIDGE CIC_TOMB"      *) input  m_cartridge_cic_tomb,
    // (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 M_CARTRIDGE CIC_CLK"       *) output m_cartridge_cic_clk,

    input cpu_d_tx_en,
    input ppu_d_tx_en,

    output cpu_d_dir,
    output ppu_d_dir

    // verilog_format: on
);

  // TODO: synchronize signals (2-stage synchronizers + schmitt trigger buffers)

  // pass-through: NES -> internal 
  assign m_cartridge_m2             = s_cartridge_raw_m2;
  assign m_cartridge_ppu_rd_n       = s_cartridge_raw_ppu_rd_n;
  assign m_cartridge_ppu_wr_n       = s_cartridge_raw_ppu_wr_n;
  assign m_cartridge_ppu_a          = s_cartridge_raw_ppu_addr;
  assign m_cartridge_cpu_rw         = s_cartridge_raw_cpu_rw;
  assign m_cartridge_cpu_a          = s_cartridge_raw_cpu_addr;
  assign m_cartridge_romsel_n       = s_cartridge_raw_romsel_n;
  assign m_cartridge_system_clk     = s_cartridge_raw_system_clk;
  // assign m_cartridge_cic_rst_n      = s_cartridge_raw_cic_rst_n;
  // assign m_cartridge_cic_topak      = s_cartridge_raw_cic_topak;
  // assign m_cartridge_cic_clk        = s_cartridge_raw_cic_clk;

  // pass-through: internal -> NES 
  assign s_cartridge_raw_irq_n      = m_cartridge_irq_n;
  assign s_cartridge_raw_ciram_ce_n = m_cartridge_ciram_ce_n;
  assign s_cartridge_raw_ciram_a10  = m_cartridge_ciram_a10;
  // assign s_cartridge_raw_cic_tomb   = m_cartridge_cic_tomb;
  // assign s_cartridge_raw_exp        = 10'b0;

  // bidirectional data buses 
  assign cpu_d_dir                  = ~cpu_d_tx_en;
  assign ppu_d_dir                  = ~ppu_d_tx_en;

  // handle tri-state logic
  genvar i;
  generate
    for (i = 0; i < 8; i = i + 1) begin : gen_cpu_iobuf
      IOBUF cpu_data_buf (
          .IO(s_cartridge_raw_cpu_data[i]),
          .I (m_cartridge_cpu_d_out[i]),
          .O (m_cartridge_cpu_d_in[i]),
          .T (~cpu_d_tx_en)
      );
    end
    for (i = 0; i < 8; i = i + 1) begin : gen_ppu_iobuf
      IOBUF ppu_data_buf (
          .IO(s_cartridge_raw_ppu_data[i]),
          .I (m_cartridge_ppu_d_out[i]),
          .O (m_cartridge_ppu_d_in[i]),
          .T (~ppu_d_tx_en)
      );
    end
  endgenerate
endmodule
