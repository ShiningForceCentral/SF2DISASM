
   cpu z80
   listing off
   phase	0
   include "..\macros.asm"
   include "..\enums.asm"
   org 08000h

		dw Music_51
		dw Music_56
		dw Music_56
		dw Music_56
		dw Music_56
		dw Music_56
		include "music51.asm"	; [CUSTOM] Airship
		include "music56.asm"	; [CUSTOM] Choose a Path
