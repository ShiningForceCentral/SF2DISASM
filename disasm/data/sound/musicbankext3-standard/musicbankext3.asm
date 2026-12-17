
   cpu z80
   listing off
   phase	0
   include "..\macros.asm"
   include "..\enums.asm"
   org 08000h

		dw Music_61
		dw Music_62
		dw Music_63
		dw Music_64
		include "music61.asm"	; [CUSTOM] Yoyo
		include "music62.asm"	; [CUSTOM] Cozy Cave
		include "music63.asm"	; [CUSTOM] Magus
		include "music64.asm"	; [CUSTOM] Magus (Abridged)
