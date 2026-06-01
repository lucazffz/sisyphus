#include "platform.h"
#include "xil_assert.h"
#include "xstatus.h"
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

static XDcfg g_dcfg_inst;
static int g_dcfg_ready = false;

// Isolate the RP from static logic. Returns XST_FAILURE on timeout.
int dfx_decouple() {
    Xil_Out32(DECOUPLER_REG_CTRL, 1);
    for (int i = 0; i < DECOUPLER_TIMEOUT_US; i++) {
        if (Xil_In32(DECOUPLER_REG_STATUS) & 0x1) {
            return XST_SUCCESS;
        }
        usleep(1);
    }
    xil_printf("ERROR: decoupler did not assert within %d us\r\n", DECOUPLER_TIMEOUT_US);
    return XST_FAILURE;
}

// Reconnect the RP to static logic. Returns XST_FAILURE on timeout.
int dfx_recouple() {
    Xil_Out32(DECOUPLER_REG_CTRL, 0);
    for (int i = 0; i < DECOUPLER_TIMEOUT_US; i++) {
        if (!(Xil_In32(DECOUPLER_REG_STATUS) & 0x1)) {
            return XST_SUCCESS;
        }
        usleep(1);
    }
    xil_printf("ERROR: decoupler did not deassert within %d us\r\n", DECOUPLER_TIMEOUT_US);
    return XST_FAILURE;
}

bool dfx_is_decoupled() {
    return Xil_In32(DECOUPLER_REG_STATUS) & 0x1;
}

/* Read the UserID of the static bitstream embedded into the device. */
uint32_t read_static_userid(void) {
    /* USR_ACCESS is at devcfg offset 0x34 (XDCFG_USR_REG). */
    return Xil_In32(XPAR_XDEVCFG_0_BASEADDR + 0x34);
}

int verify_partial_bitstream(const uint32_t* words, uint32_t nwords) {
    // TODO: fix UserID check, currently not working
    // find sync word
    uint32_t si = UINT32_MAX;
    for (uint32_t i = 0; i < nwords; i++) {
        if (words[i] == BS_SYNC_WORD) {
            si = i;
            break;
        }
    }

    if (si == UINT32_MAX) {
        xil_printf("ERROR: bitstream: sync word not found\r\n");
        return XST_FAILURE;
    }

    int idcode_ok = 0;
    int userid_ok = 0;
    uint32_t static_uid = read_static_userid();

    for (uint32_t i = si + 1; i + 1 < nwords; i++) {
        if (words[i] == BS_PKT_IDCODE_WRITE) {
            uint32_t idcode = words[i + 1] & 0x0FFFFFFFU; /* ignore rev nibble */
            if (idcode != (ZYNQ_XC7Z020_IDCODE & 0x0FFFFFFFU)) {
                xil_printf("ERROR: bitstream IDCODE 0x%08X does not match device 0x%08X\r\n",
                           words[i + 1], ZYNQ_XC7Z020_IDCODE);
                return XST_FAILURE;
            }
            idcode_ok = 1;
        } else if (words[i] == BS_PKT_USERID_WRITE) {
            uint32_t partial_uid = words[i + 1];
            if (static_uid != 0 && partial_uid != static_uid) {
                xil_printf("ERROR: partial UserID 0x%08X != static UserID 0x%08X"
                           " — rebuild partials against current static design\r\n",
                           partial_uid, static_uid);
                return XST_FAILURE;
            }
            userid_ok = 1;
        }
        if (idcode_ok && userid_ok) {
            break;
        }
    }

    if (!idcode_ok) {
        xil_printf("WARN: IDCODE packet not found in bitstream\r\n");
    }
    if (!userid_ok) {
        xil_printf("WARN: UserID packet not found — set BITSTREAM.CONFIG.USERID in Vivado\r\n");
    }

    return XST_SUCCESS;
}

int transfer_partial_bitstream_over_pcap(uint32_t const* words, uint32_t nwords) {
    if (!g_dcfg_ready) {
        xil_printf("ERROR: XDcfg not initialized\r\n");
        return XST_FAILURE;
    }
    if (!dfx_is_decoupled()) {
        xil_printf("ERROR: cannot load partial bitstream if RP not decoupled\r\n");
        return XST_FAILURE;
    }

    // flush cache and transfer
    xil_printf("Transferring bitstream to FPGA...\r\n");
    Xil_DCacheFlushRange((INTPTR)words, nwords * 4);

    // Clear existing interrupts/errors before starting
    XDcfg_IntrClear(&g_dcfg_inst, XDCFG_IXR_ALL_MASK);

    int status = XDcfg_Transfer(
        &g_dcfg_inst,
        (uint32_t*)words,
        nwords,
        (uint32_t*)XDCFG_DMA_INVALID_ADDRESS,
        0,
        XDCFG_NON_SECURE_PCAP_WRITE);

    if (status != XST_SUCCESS) {
        xil_printf("ERROR: XDcfg_Transfer failed\r\n");
        return XST_FAILURE;
    }

    // poll DMA completion
    uint32_t isr = 0;
    while (!(isr & XDCFG_IXR_DMA_DONE_MASK)) {
        isr = XDcfg_IntrGetStatus(&g_dcfg_inst);
        if (isr & XDCFG_IXR_ERROR_FLAGS_MASK) {
            xil_printf("ERROR: PCAP error flags detected: 0x%08X\r\n", isr);
            return XST_FAILURE;
        }
    }

    // poll fpga configuraton done
    while (!(XDcfg_IntrGetStatus(&g_dcfg_inst) & XDCFG_IXR_PCFG_DONE_MASK)) {
    }

    XDcfg_IntrClear(&g_dcfg_inst, XDCFG_IXR_ALL_MASK);
    return XST_SUCCESS;
}

void write_reconfigurable_partition_config(uint32_t config) {
    Xil_AssertVoid(!dfx_is_decoupled() && "cannot write to RP while decoupled");
    Xil_Out32(XPAR_MAPPER_HEIR_MAPPER_AXI_NROM_CONFIG_0_BASEADDR, config);
}

uint32_t read_reconfigurable_partition_config() {
    Xil_AssertNonvoid(!dfx_is_decoupled() && "cannot read from RP while decoupled");
    return Xil_In32(XPAR_MAPPER_HEIR_MAPPER_AXI_NROM_CONFIG_0_BASEADDR);
}

static void assert_print_callback(const char8* file, s32 line) {
    xil_printf("Assertion failed in file %s at line %d\r\n", file, line);
}

void platform_init() {
    // PCAP init
    XDcfg_Config* dcfg_cfg = XDcfg_LookupConfig(DCFG_DEVICE_ID);
    if (dcfg_cfg && XDcfg_CfgInitialize(&g_dcfg_inst, dcfg_cfg, XPAR_XDEVCFG_0_BASEADDR) == XST_SUCCESS) {
        g_dcfg_ready = true;
    } else {
        xil_printf("WARNING: XDcfg init failed — DFX will not work\r\n");
    }

    // set partial reconfiguration mode
    XDcfg_EnablePCAP(&g_dcfg_inst);
    uint32_t ctrl = XDcfg_GetControlRegister(&g_dcfg_inst);
    ctrl |= XDCFG_CTRL_PCAP_PR_MASK;
    ctrl |= XDCFG_CTRL_PCAP_MODE_MASK;
    XDcfg_SetControlRegister(&g_dcfg_inst, ctrl);

    Xil_AssertSetCallback(assert_print_callback);
    Xil_AssertWait = 1;
}

void platform_cleanup() {
}
