@echo off
rem Biniax-2 SDL2 ArcaOS build script

set EMXOMFLD_TYPE=WLINK
set EMXOMFLD_LINKER=wl.exe
set EMXOMFLD_PRELINK=0
make -f makefile.os2 clean
make -f makefile.os2 %1 2>&1 | tee compile.log