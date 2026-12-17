
   cpu z80
   listing off
   phase	0
   include "..\macros.asm"
   include "..\enums.asm"
   org 08000h

		dw Music_45
		dw Music_46
		dw Music_47
		dw Music_48
		dw Music_49
		dw Music_50
		include "music45.asm"	; [CUSTOM] The First Battle
		include "music46.asm"	; [CUSTOM] Silence
		include "music47.asm"	; [CUSTOM] Self Discipline
		include "music48.asm"	; [CUSTOM] Final
		include "music49.asm"	; [CUSTOM] Last Area (Abridged)
		include "music50.asm"	; [CUSTOM] Shop
