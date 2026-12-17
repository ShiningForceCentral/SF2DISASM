
   cpu z80
   listing off
   phase	0
   include "..\macros.asm"
   include "..\enums.asm"
   org 08000h

		dw Music_57
		dw Music_58
		dw Music_59
		dw Music_60
		include "music57.asm"	; [CUSTOM] Guardia(na) Castle
		include "music58.asm"	; [CUSTOM] Battle for Tomorrow
		include "music59.asm"	; [CUSTOM] Cha-La
		include "music60.asm"	; [CUSTOM] Yoyo (Sad)
