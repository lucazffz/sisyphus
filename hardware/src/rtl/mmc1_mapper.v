module mmc1 (
    // verilog_format: off
    // cartridge_rtl_v_1_1 interface (slave)
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE PPU_DATA_IN"   *) input  [ 7:0] cartridge_ppu_d_in,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE PPU_DATA_OUT"  *) output [ 7:0] cartridge_ppu_d_out,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE PPU_ADDR"      *) input  [13:0] cartridge_ppu_a,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE PPU_WR_N"      *) input  cartridge_ppu_wr_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE PPU_RD_N"      *) input  cartridge_ppu_rd_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE CPU_DATA_IN"   *) input  [ 7:0] cartridge_cpu_d_in,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE CPU_DATA_OUT"  *) output [ 7:0] cartridge_cpu_d_out,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE CPU_ADDR"      *) input  [14:0] cartridge_cpu_a,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE CPU_RW"        *) input  cartridge_cpu_rw,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE M2"            *) input  cartridge_m2,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE SYSTEM_CLK"    *) input  cartridge_system_clk,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE ROMSEL_N"      *) input  cartridge_romsel_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE IRQ_N"         *) output cartridge_irq_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE CIRAM_CE_N"    *) output cartridge_ciram_ce_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE CIRAM_A10"     *) output cartridge_ciram_a10,
    // bram_rtl_v_1_0 (master)
    (* X_INTERFACE_MODE = "master"                                              *)
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM ADDR" *) output reg [14:0] bram_prg_rom_addr,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM DIN"  *) output [31:0] bram_prg_rom_din,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM DOUT" *) input  [31:0] bram_prg_rom_dout,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM CLK"  *) output bram_prg_rom_clk,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM EN"   *) output bram_prg_rom_en,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM RST"  *) output bram_prg_rom_rst,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM WE"   *) output [3:0] bram_prg_rom_we,

    // bram_rtl_v_1_0 (master)
    (* X_INTERFACE_MODE = "master"                                              *)
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR_ROM ADDR" *) output reg [12:0] bram_chr_rom_addr,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR_ROM DIN"  *) output [31:0] bram_chr_rom_din,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR_ROM DOUT" *) input  [31:0] bram_chr_rom_dout,
    // (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR_ROM CLK"  *) output bram_chr_rom_clk,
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
    input prg_rom_cap  // 0: 256 KiB, 1: 512 KiB
);
    reg [4:0] shift_reg;
    reg [2:0] shift_count;

    reg [4:0] control;
    reg [4:0] chr_bank_0;
    reg [4:0] chr_bank_1;
    reg [4:0] prg_bank;

    wire [7:0] cpu_data_in = cartridge_cpu_d;

    wire [14:0] BRAM_PRG_ROM_DEPTH;

    wire cpu_d_tx_en = ~cartridge_romsel_n & cartridge_cpu_rw;
    wire ppu_d_tx_en = ~cartridge_ppu_rd_n & cartridge_ppu_a13_n;

    assign cartridge_cpu_d = cpu_d_tx_en ? cpu_d_out : 8'hZ;
    assign cpu_d_dir = cpu_d_tx_en;

    assign cartridge_ppu_d = ppu_d_tx_en ? ppu_d_out : 8'hZ;
    assign ppu_d_dir = ppu_d_tx_en;

    assign cartridge_mirroring = control[1:0];
    assign cartridge_ciram_ce_n = 0;
    //assign cartridge_ciram_a10  = control[0]; // not fully correct but works for now

    assign cartridge_prg_addr = bram_prg_rom_addr;
    assign cartridge_chr_addr = bram_chr_rom_addr;

    case (prg_rom_cap)
        1'b0: assign BRAM_PRG_ROM_DEPTH = 262144;
        1'b1: assign BRAM_PRG_ROM_DEPTH = 524288;
        default: assign BRAM_PRG_ROM_DEPTH = 0;
    endcase
    //bank select logic
    localparam integer LAST_BANK = ((BRAM_PRG_ROM_DEPTH * 4) >> 14) - 1;

    initial begin
    shift_reg   = 0;
    shift_count = 0;
    control     = 5'b01100;  // MMC1 default
    chr_bank_0  = 0;
    chr_bank_1  = 0;
    prg_bank    = 0;
    end

    //mirroring control logic
    reg ciram_a10;
    always @(*) begin
        case (control[1:0])
            2'b00: ciram_a10 = 0;                       // single-screen lower
            2'b01: ciram_a10 = 1;                       // single-screen upper
            2'b10: ciram_a10 = cartridge_ppu_addr_in[10]; // vertical
            2'b11: ciram_a10 = cartridge_ppu_addr_in[11]; // horizontal
        endcase
    end

assign cartridge_ciram_a10 = ciram_a10;

    always @(posedge cartridge_m2) begin
        if (!cartridge_romsel_n && !cartridge_cpu_rw && cartridge_cpu_addr_in >= 16'h8000) begin
            if (cpu_data_in[7]) begin
                shift_reg <= 0;
                shift_count <= 0;
                control <= control | 5'b01100;
            end
            else begin
                shift_reg <= {cpu_data_in[0], shift_reg[4:1]};
                if (shift_count == 3'd4) begin
                    case (cartridge_cpu_addr_in[14:13])
                        2'b00: control     <= shift_reg;
                        2'b01: chr_bank_0  <= shift_reg;
                        2'b10: chr_bank_1  <= shift_reg;
                        2'b11: prg_bank    <= shift_reg;
                    endcase
                shift_count <= 0;
                shift_reg   <= 0;
                end else begin
                    shift_count <= shift_count + 1;
                end
            end
        end
    end

    // PRG ROM MEMORY
    wire [ 1:0] prg_byte_offset = cartridge_cpu_addr_in[1:0];
    reg [7:0] prg_target_byte;

    always @(*) begin
        case (prg_byte_offset)
            2'd0: prg_target_byte = bram_prg_rom_dout[7:0];
            2'd1: prg_target_byte = bram_prg_rom_dout[15:8];
            2'd2: prg_target_byte = bram_prg_rom_dout[23:16];
            2'd3: prg_target_byte = bram_prg_rom_dout[31:24];
        endcase
    end

    /*always @(*) begin
    if (prg_rom_cap) bram_prg_rom_addr = prg_bank << 13 | cartridge_cpu_addr_in[12:0];
    else bram_prg_rom_addr = prg_bank << 14 |cartridge_cpu_addr_in[13:0];
    end*/
    function [4:0] clamp_bank;
        input [4:0] val;
        begin
            if (val > LAST_BANK)
                clamp_bank = LAST_BANK;
            else
                clamp_bank = val;
        end
    endfunction

    reg [4:0] bank;
    reg [14:0] prg_addr;
    reg [4:0] bank_32;
    reg [4:0] max_32;
    
    always @(*) begin
        bank = 0;
        prg_addr = 0;
        bram_prg_rom_addr = 0;
        if (!cartridge_romsel_n) begin
            prg_addr = cartridge_cpu_addr_in - 16'h8000;
            case (control[3:2])
                // 32 KB mode
                2'b00, 2'b01: begin
                bank_32 = prg_bank >> 1;
                max_32  = LAST_BANK >> 1;
            
                if (bank_32 > max_32)
                    bank_32 = max_32;
            
                bank = bank_32 << 1;
            
                bram_prg_rom_addr = {bank, prg_addr[14:2]};
                end
                // fix first bank
                2'b10: begin
                    if (cartridge_cpu_addr_in < 16'hC000)
                        bank = 0;
                    else
                        bank = clamp_bank(prg_bank);
                    bram_prg_rom_addr = {bank, prg_addr[13:2]};
                end
                // fix last bank
                2'b11: begin
                    if (cartridge_cpu_addr_in < 16'hC000)
                        bank = clamp_bank(prg_bank);
                    else
                        bank = LAST_BANK;
                    bram_prg_rom_addr = {bank, prg_addr[13:2]};
                end
                default: begin
                    bank = 0;
                    bram_prg_rom_addr = 0;
                end
            endcase
        end
    end

    assign bram_prg_rom_clk = aclk;
    assign bram_prg_rom_rst = 0;
    assign bram_prg_rom_en = en;
    assign bram_prg_rom_we = 0;
    assign bram_prg_rom_din = 0;

    assign cpu_d_out = prg_target_byte;

    // CHR ROM MEMORY
    /*wire [ 1:0] chr_byte_offset = cartridge_ppu_addr_in[1:0];
    wire [ 7:0] chr_target_byte = bram_chr_rom_dout >> (chr_byte_offset * 8);
*/
    // -----------------------------
    // CHR ROM MEMORY (MMC1 banking)
    // -----------------------------
    localparam integer LAST_CHR_BANK = (BRAM_CHR_ROM_DEPTH * 4 >> 12) - 1;

    function [4:0] clamp_chr_bank;
    input [4:0] val;
        begin
            if (val > LAST_CHR_BANK)
                clamp_chr_bank = LAST_CHR_BANK;
            else
                clamp_chr_bank = val;
        end
    endfunction

    reg [4:0] chr_bank_sel;
    reg [12:0] chr_addr;
    reg [4:0] last_chr_bank_8k;

    always @(*) begin
        chr_bank_sel = 0;
        chr_addr = 0;
        bram_chr_rom_addr = 0;
        // Only when PPU is accessing CHR ($0000–1FFF)
        if (!cartridge_ppu_a13_n) begin
            chr_addr = cartridge_ppu_addr_in;
            if (control[4] == 1'b0) begin
                last_chr_bank_8k = LAST_CHR_BANK & 5'b11110;  // force even limit
                chr_bank_sel = chr_bank_0 & 5'b11110;         // force even selection
                if (chr_bank_sel > last_chr_bank_8k)
                    chr_bank_sel = last_chr_bank_8k;
                bram_chr_rom_addr = {chr_bank_sel, chr_addr[12:2]};
            end else begin
                // -------------------------
                // 4 KB + 4 KB CHR mode
                // -------------------------
                if (chr_addr < 13'h1000) begin
                    // $0000–0FFF → bank 0
                    chr_bank_sel = clamp_chr_bank(chr_bank_0);
                    bram_chr_rom_addr = {chr_bank_sel, chr_addr[11:2]};
                end else begin
                    // $1000–1FFF → bank 1
                    chr_bank_sel = clamp_chr_bank(chr_bank_1);
                    bram_chr_rom_addr = {chr_bank_sel, chr_addr[11:2]};
                end
            end
        end
    end
    // -----------------------------
    // CHR byte extraction (safe)
    // -----------------------------
    reg [7:0] chr_target_byte;
    wire [1:0] chr_byte_offset = cartridge_ppu_addr_in[1:0];
    always @(*) begin
        case (chr_byte_offset)
            2'd0: chr_target_byte = bram_chr_rom_dout[7:0];
            2'd1: chr_target_byte = bram_chr_rom_dout[15:8];
            2'd2: chr_target_byte = bram_chr_rom_dout[23:16];
            2'd3: chr_target_byte = bram_chr_rom_dout[31:24];
        endcase
    end

    assign ppu_d_out = chr_target_byte;
    assign bram_chr_rom_clk = aclk;
    assign bram_chr_rom_rst = 0;
    assign bram_chr_rom_en = en;
    assign bram_chr_rom_we = 0;
    assign bram_chr_rom_din = 0;
endmodule
