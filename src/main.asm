org 32768

; load ship.scr.zx0 into screen memory
ld hl, ship_data
ld de, $4000
jp dzx0_standard

; load cave.scr.zx0 into screen memory
ld hl, cave_data
ld de, $4000
jp dzx0_standard

; load toxic.scr.zx0 into screen memory
ld hl, toxic_data
ld de, $4000
jp dzx0_standard

; load diver.scr.zx0 into screen memory
ld hl, diver_data
ld de, $4000
jp dzx0_standard

; load whale.scr.zx0 into screen memory
ld hl, whale_data
ld de, $4000
jp dzx0_standard

; load ufo.scr.zx0 into screen memory
ld hl, ufo_data
ld de, $4000
jp dzx0_standard

; load map.scr.zx0 into screen memory
ld hl, map_data
ld de, $4000
jp dzx0_standard

; load monster.scr.zx0 into screen memory
ld hl, monster_data
ld de, $4000
jp dzx0_standard

; load tangled.scr.zx0 into screen memory
ld hl, tangled_data
ld de, $4000
;jp dzx0_standard

; -----------------------------------------------------------------------------
; ZX0 decoder by Einar Saukas & Urusergi
; "Standard" version (68 bytes only)
; -----------------------------------------------------------------------------
; Parameters:
;   HL: source address (compressed data)
;   DE: destination address (decompressing)
; -----------------------------------------------------------------------------
include "..\tools\zx0\z80\dzx0_standard.asm"

ship_data:
incbin "..\res\ship.scr.zx0"

cave_data:
incbin "..\res\cave.scr.zx0"

toxic_data:
incbin "..\res\toxic.scr.zx0"

diver_data:
incbin "..\res\diver.scr.zx0"

whale_data:
incbin "..\res\whale.scr.zx0"

ufo_data:
incbin "..\res\ufo.scr.zx0"

map_data:
incbin "..\res\map.scr.zx0"

monster_data:
incbin "..\res\monster.scr.zx0"

tangled_data:
incbin "..\res\tangled.scr.zx0"

; font
org 64000
include "..\res\font.asm"
