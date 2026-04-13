# cc65 needs to be avaiable on path, see https://cc65.github.io/
# vivado needs to be available on path

# fail fast, fail hard
SHELL := /bin/bash
.SHELLFLAGS := -e -o pipefail -c

.DEFAULT_GOAL := all

rom_build_dir := rom

.PHONY: all
all: clean rom project

rom: test.s nrom.cfg
	rm -rf ${rom_build_dir}
	mkdir ${rom_build_dir}

	# create ROM binary
	ca65 test.s -o ${rom_build_dir}/test.o
	ld65 ${rom_build_dir}/test.o --config nrom.cfg -o ${rom_build_dir}/test.nes

	# create memory file for use in HW design
	echo "//Hardware Cartridge Connector Validation Test PRG ROM" > ${rom_build_dir}/test.mem
	hexdump -v -e '16/1 "%02x " "\n"' -s 16 -n 16KiB ${rom_build_dir}/test.nes >> ${rom_build_dir}/test.mem

.PHONY: project
project: rom
	rm -rf logs
	mkdir logs
	vivado -mode batch -script create_vivado_project.tcl -log logs/vivado.log -journal logs/vivado.jou

.PHONY: clean
clean:
	rm -rf ${rom_build_dir}
	rm -rf vivado
	rm -rf logs
