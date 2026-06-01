#include "ff.h"
#include "sleep.h"
#include <xdevcfg.h>

#define PRG_ROM_BRAM_ADDR XPAR_AXI_BRAM_CTRL_PRG_ROM_BASEADDR
#define PRG_ROM_BRAM_SIZE (XPAR_AXI_BRAM_CTRL_PRG_ROM_HIGHADDR - XPAR_AXI_BRAM_CTRL_PRG_ROM_BASEADDR + 1)
#define CHR_ROM_BRAM_ADDR XPAR_AXI_BRAM_CTRL_CHR_ROM_BASEADDR
#define CHR_ROM_BRAM_SIZE (XPAR_AXI_BRAM_CTRL_CHR_ROM_HIGHADDR - XPAR_AXI_BRAM_CTRL_CHR_ROM_BASEADDR + 1)

#define DCFG_DEVICE_ID 0
#define GPIO_DEVICE_ID 0
#define MAX_BIT_SIZE (4 * 1024 * 1024)
#define TARGET_FILEPATH_OVERRIDE ""

// DFX decoupler register offsets (see dfx_decoupler.v)
#define DECOUPLER_BASE XPAR_MAPPER_HEIR_DFX_DECOUPLER_0_BASEADDR
#define DECOUPLER_REG_CTRL (DECOUPLER_BASE + 0x00)   /* rw: 1=decouple, 0=couple */
#define DECOUPLER_REG_STATUS (DECOUPLER_BASE + 0x04) /* ro: mirrors CTRL[0]      */
#define DECOUPLER_TIMEOUT_US 1000

#define ZYNQ_XC7Z020_IDCODE 0x03727093U /* silicon rev in bits[31:28], masked below */
#define BS_SYNC_WORD 0xAA995566U
#define BS_PKT_IDCODE_WRITE 0x30018001U /* Type-1, write 1 word, reg=IDCODE(12)     */
#define BS_PKT_USERID_WRITE 0x3002C001U /* Type-1, write 1 word, reg=USR_ACCESS(22) */


uint32_t read_static_userid(void);
int verify_partial_bitstream(const uint32_t* words, uint32_t nwords);

void write_reconfigurable_partition_config(uint32_t config);
uint32_t read_reconfigurable_partition_config();
int transfer_partial_bitstream_over_pcap(uint32_t const* words, uint32_t nwords);

int dfx_decouple();
int dfx_recouple();

void platform_init();
void platform_cleanup();
