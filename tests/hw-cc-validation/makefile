# cc65 needs to be avaiable on path, see https://cc65.github.io/
# vivado needs to be available on path
.DEFAULT_GOAL := all

rom_build_dir := rom
simple_test_name := simple-store
advanced_test_name := advanced-store

.PHONY: all
all: rom project

rom: ${simple_test_name}.s ${advanced_test_name}.s nrom.cfg
	@echo "GENERATE TEST ROM FILES"
	@rm -rf ${rom_build_dir}
	@mkdir ${rom_build_dir}

# create ROM binary
	ca65 ${simple_test_name}.s -o ${rom_build_dir}/${simple_test_name}.o
	ld65 ${rom_build_dir}/${simple_test_name}.o --config nrom.cfg -o ${rom_build_dir}/${simple_test_name}.nes

	ca65 ${advanced_test_name}.s -o ${rom_build_dir}/${advanced_test_name}.o
	ld65 ${rom_build_dir}/${advanced_test_name}.o --config nrom.cfg -o ${rom_build_dir}/${advanced_test_name}.nes
# create memory file for use in HW design
	echo "//Hardware Cartridge Connector Validation Test ${simple_test_name} PRG ROM" > ${rom_build_dir}/${simple_test_name}.mem
	hexdump -v -e '16/1 "%02x " "\n"' -s 16 -n 16KiB ${rom_build_dir}/${simple_test_name}.nes >> ${rom_build_dir}/${simple_test_name}.mem

	echo "//Hardware Cartridge Connector Validation Test ${advanced_test_name} PRG ROM" > ${rom_build_dir}/${advanced_test_name}.mem
	hexdump -v -e '16/1 "%02x " "\n"' -s 16 -n 16KiB ${rom_build_dir}/${advanced_test_name}.nes >> ${rom_build_dir}/${advanced_test_name}.mem

.PHONY: project
project: rom
	@echo "CREATE VIVADO PROJECT"
	@rm -rf logs
	@mkdir logs
	vivado -mode batch -script create_vivado_project.tcl -log logs/vivado.log -journal logs/vivado.jou

.PHONY: clean
clean:
	@rm -rf ${rom_build_dir}
	@rm -rf vivado
	@rm -rf logs
