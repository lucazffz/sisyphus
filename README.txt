This demo is meant to demonstrate how data can be written by the processing
system (PS) and then read from the hardware.

Both PRG and CHR memory can be written to at base addresses:
- PRG: 0x4000_0000
- CHR: 0x4200_0000

The address buses are both connected to the 8 switches on the Zedboard, i.e.
The same address is used for both PRG and CHR memory. The data is displayed
on the LEDs on the Zedboard. LD3-LD0 corresponds to PRG mem and
LD7-LD4 correspond to CHR mem.

The demo utilizes a mapper design based on NROM, but with additional
writing capabilities. However, writing data to BRAM from the mapper
has not been tested.

The .xsa file is provided under ./hardware. However, if you wish to generate
it yourself, do:
1. build Vivado project by running (from ./hardware):
	vivado -mode batch -source create_project.tcl
	note for Windows:
	 You will need to go into command prompt(not terminal).
	 After that run:
	 <place before Xilinx>\Xilinx\<version>\Vivado\settings64.bat
2. run "Generate Block Design" under the IP Integrator tab.
3. generate bitstream
4. export hardware (with bitstream)

NOTE: no Vitis project or software is provided in this demo 
