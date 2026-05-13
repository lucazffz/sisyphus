@echo off
call "C:\Xilinx\2025.2\Vivado\.settings64-Vivado.bat"
cd C:\Users\%username%\mapper\sisyphus\hardware\.
vivado -mode batch -source create_project.tcl
pause