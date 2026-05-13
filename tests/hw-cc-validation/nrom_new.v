`timescale 1ns / 1ps

module nrom #(
    parameter PRG_MEM_INIT_FILE = "super_mario_bros_prg_mem_init.mem",
    parameter CHR_MEM_INIT_FILE = "super_mario_bros_chr_mem_init.mem",
    parameter LED_DATA_ADDR = 15'h0000,
    parameter LED_DATA_WRITABLE = 0,
    parameter MIRRORING = 1,  // 0: horizontal, 1: vertical
    parameter PRG_MEM_CAP = 1  // 0: 16KiB, 1: 32KiB (needed for mirroring)
) (
    input gclk,
    input system_clk,

    inout [7:0] cpu_data,
    (* mark_debug = "true" *) input m2,
    (* mark_debug = "true" *) input [14:0] cpu_addr,
    (* mark_debug = "true" *) input cpu_rw,
    (* mark_debug = "true" *) input romsel_n,

    inout [7:0] ppu_data,
    (* mark_debug = "true" *) input ppu_wr_n,
    (* mark_debug = "true" *) input ppu_rd_n,
    (* mark_debug = "true" *) input [13:0] ppu_addr,

    (* mark_debug = "true" *) output [7:0] led,

    // for deciding level shifters dir
    output cpu_data_dir,
    output ppu_data_dir,

    output irq_n,
    output ciram_ce_n,
    output ciram_a10
);

  (* mark_debug = "true" *) wire [7:0] cpu_data_out;
  // (* mark_debug = "true" *) wire [7:0] cpu_data_in;
  (* mark_debug = "true" *) wire cpu_d_tx_en;

  (* mark_debug = "true" *) wire [7:0] ppu_data_out;
  // (* mark_debug = "true" *) wire [7:0] ppu_data_in;
  (* mark_debug = "true" *) wire ppu_d_tx_en;

  assign cpu_data = cpu_d_tx_en ? cpu_data_out : 8'hzz;
  // assign cpu_data_in = !cpu_d_tx_en ? cpu_data : 8'hcd;
  assign cpu_data_dir = ~cpu_d_tx_en;

  assign ppu_data = ppu_d_tx_en ? ppu_data_out : 8'hzz;
  assign ppu_data_in = !ppu_d_tx_en ? ppu_data : 8'hcd;
  assign ppu_data_dir = ~ppu_d_tx_en;

  assign irq_n = 1;

  // --- CPU ------------------------------------------------------------------
  wire m2_sync;
  synchronizer #(
      .STAGES(2)
  ) m2_synchronizer (
      .clk(gclk),
      .rst_n(1),
      .sig_in(m2),
      .sig_out(m2_sync)
  );

  wire m2_filt;
  schmitt_trigger_buf #(
      .HIGH_THRESHOLD(1),
      .LOW_THRESHOLD (1)
  ) m2_schmitt_trigger_buf (
      .clk(gclk),
      .rst_n(1),
      .sig_in(m2_sync),
      .sig_out(m2_filt)
  );

  wire romsel_n_sync;
  synchronizer #(
      .STAGES(2)
  ) romsel_n_synchronizer (
      .clk(gclk),
      .rst_n(1),
      .sig_in(romsel_n),
      .sig_out(romsel_n_sync)
  );

  wire romsel_n_filt;
  schmitt_trigger_buf #(
      .HIGH_THRESHOLD(1),
      .LOW_THRESHOLD (1)
  ) romsel_n_schmitt_trigger_buf (
      .clk(gclk),
      .rst_n(1),
      .sig_in(romsel_n),
      .sig_out(romsel_n_filt)
  );

  (* mark_debug = "true" *) reg [7:0] cpu_data_lat = 0;
  (* mark_debug = "true" *) reg [14:0] cpu_addr_lat = 0;
  (* mark_debug = "true" *) reg cpu_rw_lat = 1;
  (* mark_debug = "true" *) reg romsel_n_lat = 1;

  always @(posedge m2_filt) begin
    cpu_addr_lat <= cpu_addr;
    cpu_rw_lat   <= cpu_rw;
    romsel_n_lat <= romsel_n;
  end

  always @(negedge m2_filt) begin
    cpu_data_lat <= cpu_data;
  end

  assign cpu_d_tx_en = ~romsel_n_filt & cpu_rw_lat;

  // --- PPU -----------------------------------------------------------------
  wire ppu_rd_n_sync;
  synchronizer #(
      .STAGES(1)
  ) ppu_rd_n_synchronizer (
      .clk(gclk),
      .rst_n(1),
      .sig_in(ppu_rd_n),
      .sig_out(ppu_rd_n_sync)
  );

  wire ppu_rd_n_filt;
  schmitt_trigger_buf #(
      .HIGH_THRESHOLD(1),
      .LOW_THRESHOLD (1)
  ) ppu_rd_n_schmitt_trigger_buf (
      .clk(gclk),
      .rst_n(1),
      .sig_in(ppu_rd_n_sync),
      .sig_out(ppu_rd_n_filt)
  );

  wire ppu_wr_n_sync;
  synchronizer #(
      .STAGES(1)
  ) ppu_wr_n_synchronizer (
      .clk(gclk),
      .rst_n(1),
      .sig_in(ppu_wr_n),
      .sig_out(ppu_wr_n_sync)
  );

  wire ppu_wr_n_filt;
  schmitt_trigger_buf #(
      .HIGH_THRESHOLD(1),
      .LOW_THRESHOLD (1)
  ) ppu_wr_n_schmitt_trigger_buf (
      .clk(gclk),
      .rst_n(1),
      .sig_in(ppu_wr_n_sync),
      .sig_out(ppu_wr_n_filt)
  );

  wire ppu_a13_n_sync;
  synchronizer #(
      .STAGES(2)
  ) ppu_a13_n_synchronizer (
      .clk(gclk),
      .rst_n(1),
      .sig_in(~ppu_addr[13]),
      .sig_out(ppu_a13_n_sync)
  );

  wire ppu_a13_n_filt;
  schmitt_trigger_buf #(
      .HIGH_THRESHOLD(1),
      .LOW_THRESHOLD (1)
  ) ppu_a13_n_schmitt_trigger_buf (
      .clk(gclk),
      .rst_n(1),
      .sig_in(ppu_a13_n_sync),
      .sig_out(ppu_a13_n_filt)
  );

  (* mark_debug = "true" *) reg [13:0] ppu_addr_lat = 0;

  reg ppu_rd_n_filt_prev = 1, ppu_wr_n_filt_prev = 1;
  always @(posedge gclk) begin
    ppu_rd_n_filt_prev <= ppu_rd_n_filt;
    ppu_wr_n_filt_prev <= ppu_wr_n_filt;
    if ((ppu_rd_n_filt_prev & ~ppu_rd_n_filt) | (ppu_wr_n_filt_prev & ~ppu_wr_n_filt))
      ppu_addr_lat <= ppu_addr;
  end

  assign ppu_d_tx_en = ~ppu_rd_n_filt & ~ppu_addr_lat[13];
  // assign ppu_d_tx_en = 1;
  // assign ciram_ce_n  = ppu_a13_n;
  assign ciram_a10   = MIRRORING ? ppu_addr_lat[10] : ppu_addr_lat[11];

  // possible to write to LED_DATA_ADDR only
  wire wr_n_a = ~(cpu_addr_lat[14:0] == LED_DATA_ADDR && LED_DATA_WRITABLE && !cpu_rw_lat && !romsel_n_lat);

  // --- JAM detection ---------------------------------------------------------
  // A JAM instruction halts the CPU by repeatedly fetching from the same
  // address of $FFFF. Wait for ~5 ms at 100 MHz gclk before asserting JAM
  // , eliminating any false positives.
  localparam RESET_VECTOR = 16'hFFFD;
  localparam JAM_THRESHOLD = 500000;
  localparam JAM_LED = 8'hFF;

  reg [19:0] jam_counter = 0;
  reg        jam_detected = 0;

  always @(posedge gclk) begin
    if (cpu_addr_lat == RESET_VECTOR[14:0] && !romsel_n_lat) begin
      jam_detected <= 0;
      jam_counter  <= 0;
    end else if (cpu_addr_lat == 15'h7FFF && !romsel_n_lat) begin
      if (!jam_detected) begin
        if (jam_counter == JAM_THRESHOLD[19:0]) jam_detected <= 1;
        else jam_counter <= jam_counter + 1;
      end
    end else begin
      jam_counter <= 0;
    end
  end

  // --- IRQ detection ---------------------------------------------------------
  localparam IRQ_VECTOR = 16'hFFFE;
  localparam IRQ_LED = 8'hEE;
  reg irq_detected = 0;

  always @(posedge gclk) begin
    if (cpu_addr_lat == RESET_VECTOR[14:0] && !romsel_n_lat) begin
      irq_detected <= 0;
    end else if (cpu_addr_lat == IRQ_VECTOR[14:0] && !romsel_n_lat) begin
      irq_detected = 1;
    end
  end


  wire [7:0] led_mem;
  assign led = jam_detected ? JAM_LED : (irq_detected ? IRQ_LED : led_mem);

  // memory mapping
  mem #(
      .MEM_DEPTH(32768),
      .INIT_FILE(PRG_MEM_INIT_FILE)
  ) prg_mem (
      .clk_a(gclk),
      .addr_a(PRG_MEM_CAP ? cpu_addr_lat[14:0] : cpu_addr_lat[13:0]),
      .data_in_a(cpu_data_lat),
      .data_out_a(cpu_data_out),
      .wr_n_a(wr_n_a),
      .ce_a(1),

      .clk_b(gclk),
      .addr_b(LED_DATA_ADDR),
      .data_in_b(8'h00),
      .data_out_b(led_mem),
      .wr_n_b(1),
      .ce_b(1)
  );

  mem #(
      .MEM_DEPTH(8192),
      .INIT_FILE(CHR_MEM_INIT_FILE)
  ) chr_mem (
      .clk_a(gclk),
      .addr_a(ppu_addr_lat[12:0]),
      .data_in_a(0),
      .data_out_a(ppu_data_out),
      .wr_n_a(1),
      .ce_a(1)
  );
endmodule

