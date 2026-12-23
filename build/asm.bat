REM compress screens
..\tools\zx0\win\zx0 ..\res\cave.scr
..\tools\zx0\win\zx0 ..\res\diver.scr
..\tools\zx0\win\zx0 ..\res\map.scr
..\tools\zx0\win\zx0 ..\res\ship.scr
..\tools\zx0\win\zx0 ..\res\monster.scr
..\tools\zx0\win\zx0 ..\res\tangled.scr
..\tools\zx0\win\zx0 ..\res\toxic.scr
..\tools\zx0\win\zx0 ..\res\ufo.scr
..\tools\zx0\win\zx0 ..\res\whale.scr
REM assemble data and decompressor
..\tools\pasmo --tap ..\src\main.asm code.tap
REM tidy up
del ..\res\*.zx0