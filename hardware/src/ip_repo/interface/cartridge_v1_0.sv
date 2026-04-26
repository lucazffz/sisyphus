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


`ifndef cartridge_v1_0
`define cartridge_v1_0

interface cartridge_v1_0();
  logic M2 = 0;                                         // 
  logic [7:0] PPU_DATA_IN = 0;                          // 
  logic CIRAM_A10 = 0;                                  // 
  logic PPU_RD_N = 1;                                   // 
  logic IRQ_N = 1;                                      // 
  logic CPU_RW = 1;                                     // 
  logic [14:0] CPU_ADDR = 0;                             // 
  logic [13:0] PPU_ADDR = 0;                             // 
  logic CIRAM_CE_N = 1;                                 // 
  logic PPU_WR_N = 1;                                   // 
  logic ROMSEL_N = 1;                                   // 
  logic [7:0] CPU_DATA_IN = 0;                          // 
  logic SYSTEM_CLK = 0;                                 // 
  logic CIC_RST_N = 1;                                  // 
  logic CIC_TOPAK = 0;                                  // 
  logic CIC_TOMB = 0;                                   // 
  logic CIC_CLK = 0;                                    // 
  logic [7:0] PPU_DATA_OUT = 0;                         // 
  logic [7:0] CPU_DATA_OUT = 0;                         // 

  modport MASTER (
    input CIRAM_A10, IRQ_N, CIRAM_CE_N, CIC_TOMB, PPU_DATA_OUT, CPU_DATA_OUT, 
    output M2, PPU_DATA_IN, PPU_RD_N, CPU_RW, CPU_ADDR, PPU_ADDR, PPU_WR_N, ROMSEL_N, CPU_DATA_IN, SYSTEM_CLK, CIC_RST_N, CIC_TOPAK, CIC_CLK
    );

  modport SLAVE (
    input M2, PPU_DATA_IN, PPU_RD_N, CPU_RW, CPU_ADDR, PPU_ADDR, PPU_WR_N, ROMSEL_N, CPU_DATA_IN, SYSTEM_CLK, CIC_RST_N, CIC_TOPAK, CIC_CLK, 
    output CIRAM_A10, IRQ_N, CIRAM_CE_N, CIC_TOMB, PPU_DATA_OUT, CPU_DATA_OUT
    );

  modport MONITOR (
    input M2, PPU_DATA_IN, CIRAM_A10, PPU_RD_N, IRQ_N, CPU_RW, CPU_ADDR, PPU_ADDR, CIRAM_CE_N, PPU_WR_N, ROMSEL_N, CPU_DATA_IN, SYSTEM_CLK, CIC_RST_N, CIC_TOPAK, CIC_TOMB, CIC_CLK, PPU_DATA_OUT, CPU_DATA_OUT
    );

endinterface // cartridge_v1_0

`endif