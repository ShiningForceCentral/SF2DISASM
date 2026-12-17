
   cpu z80
   listing off
   phase	0
   include "..\macros.asm"
   include "..\enums.asm"
   org 08000h

		dw Music_1
		dw Music_2
		dw Music_3
		dw Music_4
		dw Music_5
		dw Music_6
		dw Music_7
		dw Music_8
		dw Music_9
		dw Music_10
		dw Music_11
		dw Music_12
		dw Music_13
		dw Music_14
		dw Music_15
		dw Music_16
		dw Music_17
		dw Music_18
		dw Music_19
		dw Music_20
		dw Music_21
		dw Music_22
		dw Music_23
		dw Music_24
		dw Music_25
		dw Music_26
		dw Music_27
		dw Music_28
		dw Music_32
		dw Music_32
		dw Music_32
		dw Music_32
		include "music01.asm"	; [CUSTOM] Test Silence
		include "music02.asm"	; [CUSTOM] Test Note Length
		include "music03.asm"	; [CUSTOM] Test Basic
		include "music04.asm"	; [CUSTOM] Test Tricky Loop
		include "music05.asm"	; [CUSTOM] Test Illegal Volume Ramp
		include "music06.asm"	; [CUSTOM] Test Sample
		include "music07.asm"	; [CUSTOM] Test Effects
		include "music08.asm"	; [CUSTOM] Test PSG
		include "music09.asm"
		include "music10.asm"
		include "music11.asm"
		include "music12.asm"
		include "music13.asm"
		include "music15.asm"
		include "music16.asm"
		include "music17.asm"
		include "music18.asm"
		include "music19.asm"
		include "music20.asm"	; [CUSTOM] Obviously Town Theme
		include "music21.asm"	; [CUSTOM] Maker's Ruin
		include "music22.asm"	; [CUSTOM] L1 Battle
		include "music23.asm"	; [CUSTOM] SF1 Attack
		include "music24.asm"	; [CUSTOM] First Area
		include "music25.asm"
		include "music26.asm"
		include "music27.asm"
		include "music28.asm"
		include "music32.asm"
