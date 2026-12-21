
   cpu z80
   listing off
   phase	0
   include "..\macros.asm"
   include "..\enums.asm"
   org 08000h

		dw Music_64
		dw Music_64
		dw Music_63
		dw Music_41
		include "music63.asm"	; [CUSTOM] Vapor Trail
		include "music64.asm"	; [CUSTOM] Chosen Heroes
