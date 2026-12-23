REM build .tap file from source BASIC file
..\tools\zmakebas -l -a @begin -o murkydepths.tap ..\src\main.zxb

REM convert the .tap file to .bas that can be optimised with zxbasicus
..\tools\zxbasicus\zxbasicus -a -i murkydepths.tap
del murkydepths_0.info
del murkydepths_0.lst
REM create optimised .bas file
..\tools\zxbasicus\zxbasicus -t --alloptim -i murkydepths_0.bas -o ..\murkydepths.zxb
del murkydepths_0.bas
REM create output .tap file from .bas file
del murkydepths.tap
..\tools\zxbasicus\zxbasicus -s --line 10 --progname murkydepths -i ..\murkydepths.zxb -o basic.tap

REM append asm .tap
type basic.tap code.tap > ..\murkydepths.tap
del basic.tap
del code.tap