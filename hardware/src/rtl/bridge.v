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

    input clk,
    output cpu_d_dir,
    output ppu_d_dir

    // verilog_format: on
);
  wire ppu_d_tx_en, cpu_d_tx_en;
  // pass-through: NES -> internal 
  // assign m_cartridge_system_clk     = s_cartridge_raw_system_clk;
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
  wire [7:0] cpu_data_in_raw, ppu_data_in_raw;

  genvar i;
  generate
    for (i = 0; i < 8; i = i + 1) begin : gen_cpu_iobuf
      IOBUF cpu_data_buf (
          .IO(s_cartridge_raw_cpu_data[i]),
          .I (m_cartridge_cpu_d_out[i]),
          .O (cpu_data_in_raw[i]),
          .T (~cpu_d_tx_en)
      );
    end
    for (i = 0; i < 8; i = i + 1) begin : gen_ppu_iobuf
      IOBUF ppu_data_buf (
          .IO(s_cartridge_raw_ppu_data[i]),
          .I (m_cartridge_ppu_d_out[i]),
          .O (ppu_data_in_raw[i]),
          .T (~ppu_d_tx_en)
      );
    end
  endgenerate

  // --- Synchronization ------------------------------------------------------
  // 
  // --- CPU ------------------------------------------------------------------
  wire m2_sync;
  synchronizer #(
      .STAGES(2)
  ) m2_synchronizer (
      .clk(clk),
      .rst_n(1),
      .sig_in(s_cartridge_raw_m2),
      .sig_out(m2_sync)
  );

  wire m2_filt;
  schmitt_trigger_buf #(
      .HIGH_THRESHOLD(1),
      .LOW_THRESHOLD (1)
  ) m2_schmitt_trigger_buf (
      .clk(clk),
      .rst_n(1),
      .sig_in(m2_sync),
      .sig_out(m2_filt)
  );

  wire romsel_n_sync;
  synchronizer #(
      .STAGES(2)
  ) romsel_n_synchronizer (
      .clk(clk),
      .rst_n(1),
      .sig_in(s_cartridge_raw_romsel_n),
      .sig_out(romsel_n_sync)
  );

  wire romsel_n_filt;
  schmitt_trigger_buf #(
      .HIGH_THRESHOLD(1),
      .LOW_THRESHOLD (1)
  ) romsel_n_schmitt_trigger_buf (
      .clk(clk),
      .rst_n(1),
      .sig_in(romsel_n_sync),
      .sig_out(romsel_n_filt)
  );

  reg [7:0] cpu_data_lat = 0;
  reg [14:0] cpu_addr_lat = 0;
  reg cpu_rw_lat = 1;
  reg romsel_n_lat = 1;

  always @(posedge m2_filt) begin
    cpu_addr_lat <= s_cartridge_raw_cpu_addr;
    cpu_rw_lat   <= s_cartridge_raw_cpu_rw;
    romsel_n_lat <= s_cartridge_raw_romsel_n;
  end

  always @(negedge m2_filt) begin
    cpu_data_lat <= cpu_data_in_raw;
  end

  assign m_cartridge_m2       = m2_filt;
  assign m_cartridge_romsel_n = romsel_n_filt;
  assign m_cartridge_cpu_rw   = cpu_rw_lat;
  assign m_cartridge_cpu_a    = cpu_addr_lat;
  assign m_cartridge_cpu_d_in = cpu_data_lat;
  assign cpu_d_tx_en          = ~romsel_n_filt & cpu_rw_lat;

  // --- PPU ------------------------------------------------------------------
  wire ppu_rd_n_sync;
  synchronizer #(
      .STAGES(1)
  ) ppu_rd_n_synchronizer (
      .clk(clk),
      .rst_n(1),
      .sig_in(s_cartridge_raw_ppu_rd_n),
      .sig_out(ppu_rd_n_sync)
  );

  wire ppu_rd_n_filt;
  schmitt_trigger_buf #(
      .HIGH_THRESHOLD(1),
      .LOW_THRESHOLD (1)
  ) ppu_rd_n_schmitt_trigger_buf (
      .clk(clk),
      .rst_n(1),
      .sig_in(ppu_rd_n_sync),
      .sig_out(ppu_rd_n_filt)
  );

  wire ppu_wr_n_sync;
  synchronizer #(
      .STAGES(1)
  ) ppu_wr_n_synchronizer (
      .clk(clk),
      .rst_n(1),
      .sig_in(s_cartridge_raw_ppu_wr_n),
      .sig_out(ppu_wr_n_sync)
  );

  wire ppu_wr_n_filt;
  schmitt_trigger_buf #(
      .HIGH_THRESHOLD(1),
      .LOW_THRESHOLD (1)
  ) ppu_wr_n_schmitt_trigger_buf (
      .clk(clk),
      .rst_n(1),
      .sig_in(ppu_wr_n_sync),
      .sig_out(ppu_wr_n_filt)
  );

  wire ppu_a13_n_sync;
  synchronizer #(
      .STAGES(2)
  ) ppu_a13_n_synchronizer (
      .clk(clk),
      .rst_n(1),
      .sig_in(~s_cartridge_raw_ppu_addr[13]),
      .sig_out(ppu_a13_n_sync)
  );

  wire ppu_a13_n_filt;
  schmitt_trigger_buf #(
      .HIGH_THRESHOLD(1),
      .LOW_THRESHOLD (1)
  ) ppu_a13_n_schmitt_trigger_buf (
      .clk(clk),
      .rst_n(1),
      .sig_in(ppu_a13_n_sync),
      .sig_out(ppu_a13_n_filt)
  );

  reg [13:0] ppu_addr_lat = 0;
  reg [ 7:0] ppu_data_lat = 0;

  reg ppu_rd_n_filt_prev = 1, ppu_wr_n_filt_prev = 1;
  always @(posedge clk) begin
    ppu_rd_n_filt_prev <= ppu_rd_n_filt;
    ppu_wr_n_filt_prev <= ppu_wr_n_filt;
    if ((ppu_rd_n_filt_prev & ~ppu_rd_n_filt) | (ppu_wr_n_filt_prev & ~ppu_wr_n_filt)) begin
      ppu_addr_lat <= s_cartridge_raw_ppu_addr;
      ppu_data_lat <= ppu_data_in_raw;
    end
  end

  assign m_cartridge_ppu_rd_n = ppu_rd_n_filt;
  assign m_cartridge_ppu_wr_n = ppu_wr_n_filt;
  assign m_cartridge_ppu_a    = ppu_addr_lat;
  assign m_cartridge_ppu_d_in = ppu_data_lat;
  assign ppu_d_tx_en          = ~ppu_rd_n_filt & ~ppu_a13_n_filt;
endmodule
