@echo off

REM 1. Add Quartus to PATH for this script only
set PATH=C:\altera_lite\25.1std\quartus\bin64;%PATH%

REM 2. Run the TCL compile script
quartus_sh -t "C:\Users\Jacob\Downloads\CPET343_Labs\CPET343_Lab6-main\lab6\toPost\memory_calc\hw\compile.tcl"
pause

REM 3. Move to the output_files directory where the SOF is generated
cd /d "C:\Users\Jacob\Downloads\CPET343_Labs\CPET343_Lab6-main\lab6\toPost\memory_calc\hw\output_files"

REM 4. Program the FPGA over JTAG
quartus_pgm --mode=JTAG -o P;memory_calc.sof@2
pause
