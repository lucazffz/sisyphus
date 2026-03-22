// (c) Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// (c) Copyright 2022-2026 Advanced Micro Devices, Inc. All rights reserved.
// 
// This file contains confidential and proprietary information
// of AMD and is protected under U.S. and international copyright
// and other intellectual property laws.
// 
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// AMD, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) AMD shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or AMD had been advised of the
// possibility of the same.
// 
// CRITICAL APPLICATIONS
// AMD products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of AMD products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
// 
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
// 
// DO NOT MODIFY THIS FILE.


`ifndef cartridge_connector_v1_0
`define cartridge_connector_v1_0

interface cartridge_connector_v1_0();
  logic m2 = 0;                                         // 
  logic [7:0] ppu_d = 0;                                // 
  logic ciram_a10 = 0;                                  // 
  logic ppu_rd_n = 1;                                   // 
  logic irq_n = 1;                                      // 
  logic cpu_rw = 1;                                     // 
  logic [14:0] cpu_a = 0;                                // 
  logic [13:0] ppu_a = 0;                                // 
  logic ppu_a13_n = 1;                                  // 
  logic ciram_ce_n = 1;                                 // 
  logic ppu_wr_n = 1;                                   // 
  logic romsel_n = 1;                                   // 
  logic [7:0] cpu_d = 0;                                // 
  logic system_clk = 0;                                 // 
  logic cic_rst_n = 1;                                  // 
  logic cic_toPak = 0;                                  // 
  logic cic_toMb = 0;                                   // 
  logic cic_clk = 0;                                    // 

  modport MASTER (
    input ciram_a10, irq_n, ciram_ce_n, cic_toMb, 
    output m2, ppu_d, ppu_rd_n, cpu_rw, cpu_a, ppu_a, ppu_a13_n, ppu_wr_n, romsel_n, cpu_d, system_clk, cic_rst_n, cic_toPak, cic_clk
    );

  modport SLAVE (
    input m2, ppu_d, ppu_rd_n, cpu_rw, cpu_a, ppu_a, ppu_a13_n, ppu_wr_n, romsel_n, cpu_d, system_clk, cic_rst_n, cic_toPak, cic_clk, 
    output ciram_a10, irq_n, ciram_ce_n, cic_toMb
    );

  modport MONITOR (
    input m2, ppu_d, ciram_a10, ppu_rd_n, irq_n, cpu_rw, cpu_a, ppu_a, ppu_a13_n, ciram_ce_n, ppu_wr_n, romsel_n, cpu_d, system_clk, cic_rst_n, cic_toPak, cic_toMb, cic_clk
    );

endinterface // cartridge_connector_v1_0

`endif