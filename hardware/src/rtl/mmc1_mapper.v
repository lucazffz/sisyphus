module mmc1 (
    //cpu signals
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE CPU_DATA"   *) inout [ 7:0] cartridge_cpu_d,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE CPU_ADDR"   *) input [ 7:0] cartridge_cpu_addr_in,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE CPU_RW"     *) input cartridge_cpu_rw,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE ROMSEL_N"   *) input cartridge_romsel_n,

    //ppu signals
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE PPU_DATA"   *) inout [ 7:0] cartridge_ppu_d,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE PPU_ADDR"   *) input [12:0] cartridge_ppu_addr_in,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE PPU_A13_N"  *) input cartridge_ppu_a13_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE PPU_WR_N"   *) input cartridge_ppu_wr_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE PPU_RD_N"   *) input cartridge_ppu_rd_n,

    //misc signals
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE M2"         *) input cartridge_m2,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE SYSTEM_CLK" *) input cartridge_system_clk,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE RESET"      *) input cartridge_reset,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE IRQ_N"      *) output cartridge_irq_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE CIRAM_CE_N" *) output cartridge_ciram_ce_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE CIRAM_A10"  *) output cartridge_ciram_a10,

    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE PRG_ADDR"   *) output [21:0] cartridge_prg_addr,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE CHR_ADDR"   *) output [13:0] cartridge_chr_addr,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE MIRRORING"  *) output [1:0] cartridge_mirroring,

    // bram_rtl_v_1_0 (master)
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM ADDR" *) output reg [$clog2(BRAM_PRG_ROM_DEPTH)-1:0] bram_prg_rom_addr,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM DIN"  *) output [31:0] bram_prg_rom_din,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM DOUT" *) input  [31:0] bram_prg_rom_dout,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM CLK"  *) output bram_prg_rom_clk,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM EN"   *) output bram_prg_rom_en,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM RST"  *) output bram_prg_rom_rst,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM WE"   *) output [3:0] bram_prg_rom_we,

    // bram_rtl_v_1_0 (master)
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR_ROM ADDR" *) output [$clog2(BRAM_CHR_ROM_DEPTH)-1:0] bram_chr_rom_addr,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR_ROM DIN"  *) output [31:0] bram_chr_rom_din,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR_ROM DOUT" *) input  [31:0] bram_chr_rom_dout,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR_ROM CLK"  *) output bram_chr_rom_clk,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR_ROM EN"   *) output bram_chr_rom_en,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR_ROM RST"  *) output bram_chr_rom_rst,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR_ROM WE"   *) output [3:0] bram_chr_rom_we,
    // verilog_format: on
    //göra samma för ram också?

    output [7:0] cpu_d_out,
    output [7:0] ppu_d_out,
    input aclk,
    input en,
    output cpu_d_dir,
    output ppu_d_dir,

    input nametable_arrangement,  // 0: horizontal, 1: vertical
    input prg_rom_cap  // 0: 16 KiB, 1: 32 KiB
);

    reg [4:0] shift_reg;
    reg [2:0] shift_count;

    reg [4:0] control;
    reg [4:0] chr_bank_0;
    reg [4:0] chr_bank_1;
    reg [4:0] prg_bank;

    wire cpu_d_tx_en = ~cartridge_romsel_n & cartridge_cpu_rw;
    wire ppu_d_tx_en = ~cartridge_ppu_rd_n & cartridge_ppu_a13_n;


    always @(posedge cartridge_system_clk or posedge cartridge_reset) begin
        if (cartridge_reset) begin
            shift_reg <= 0;
            shift_count <= 0;
            control <= 5'b01100;
        end
        else if (cartridge_cpu_rw && cpu_addr >= 16'h8000) begin
            if (cartridge_cpu_data[7]) begin
                shift_reg <= 0;
                shift_count <= 0;
                control <= control | 5'b01100;
            end
            else begin
                shift_reg <= {cartridge_cpu_data[0], shift_reg[4:1]};
                shift_count <= shift_count + 1;

                    if(shift_count == 3'b100) begin
                        case (cartridge_cpu_addr_in[14:13])
                            2'b00: control <= shift_reg;
                            2'b01: chr_bank_0 <= shift_reg;
                            2'b10: chr_bank_1 <= shift_reg;
                            2'b11: prg_bank <= shift_reg;
                        endcase
                        shift_reg <= 0;
                        shift_count <= 0;
                    end
                end
            end
        end

          // PRG ROM MEMORY
        wire [ 1:0] prg_byte_offset = cartridge_cpu_a[1:0];
        wire [ 7:0] prg_target_byte = bram_prg_rom_dout >> (prg_byte_offset * 8);

        always @(*) begin
        if (prg_rom_cap) bram_prg_rom_addr = prg_bank << 13 | cartridge_cpu_a[12:0];
        else bram_prg_rom_addr = prg_bank << 14 |cartridge_cpu_a[13:0];
        end

        assign bram_prg_rom_clk = aclk;
        assign bram_prg_rom_rst = 0;
        assign bram_prg_rom_en = en;
        assign bram_prg_rom_we = 0;
        assign bram_prg_rom_din = 0;

        assign cpu_d_out = prg_target_byte;

        // CHR ROM MEMORY
        wire [ 1:0] chr_byte_offset = cartridge_ppu_a[1:0];
        wire [ 7:0] chr_target_byte = bram_chr_rom_dout >> (chr_byte_offset * 8);

        assign bram_chr_rom_addr = cartridge_ppu_a;
        assign bram_chr_rom_clk = aclk;
        assign bram_chr_rom_rst = 0;
        assign bram_chr_rom_en = en;
        assign bram_chr_rom_we = 0;
        assign bram_chr_rom_din = 0;

        assign ppu_d_out = chr_target_byte;
    endmodule
