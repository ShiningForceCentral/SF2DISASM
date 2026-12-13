


MainLoop:      

    ; Update DAC, except when YM timer overflows, in that case run a sound update tick
    ld   a, (YM1_REGISTER)
	ld   b, a
    and  2    					; Bit 0/1 is set when timer A/B overflows
    jp   z, DacTick
	ld   a, b
    and  80h
    jp   nz, MainLoop        	; Bit 7: wait for YM to be available
	
	; TODO: favoriser le non-jump

    ; Check new DAC sample
    ld  a, (NEW_SAMPLE)
    or  a    
    call  nz, LoadDacSample

	; Save DAC registers to RAM
    ld  a, d
    ld  (DAC_REMAINING_LENGTH), a
    ld  a, e
    ld  (DAC_REMAINING_LENGTH+1), a    
    ld  a, h
    ld  (DAC_LAST_OFFSET), a
    ld  a, l
    ld  (DAC_LAST_OFFSET+1), a
	
	; Check for new command
    ld  a, (NEW_COMMAND)
    or  a
    call  nz, ProcessNewCommand

	; Update 1 music tick on YM/PSG
    call  UpdateSound
	
	; Load DAC RAM to registers
    ld  a, (DAC_LAST_OFFSET)
    ld  h, a    
    ld  a, (DAC_LAST_OFFSET+1)
    ld  l, a  
    ld  a, (DAC_REMAINING_LENGTH)
    ld  d, a    
    ld  a, (DAC_REMAINING_LENGTH+1)
    ld  e, a  
	
DacTick:
    ; Check remaining sample length
    ld  a, d
    or  e
    jp  z, MainLoop

    ; Send sample byte
    ld  a, YMREG_DAC_OUTPUT
    ld  (YM1_REGISTER),  a
    ld  a, (hl)				; get next DAC byte (8-bit PCM)
    inc  hl
    ld  (YM1_DATA), a       ; send DAC byte
    dec  de                 ; decrement remaining sample length

    ; Apply DAC playback rate
DacLoop:        
    ld  b, 5    ; loop parameter is dynamically changed to adjust time period of a DAC sound   
    djnz  $     ; loop b times before new checks

	; Ajout temporaire pour compenser le CPU qui exécute plus vite le code :D
DacWasteTime:
    ld  b, 3	; <= ajouter ça à "period" des samples vanilla, et implémenter une formule qui relit le sample rate à period 
    djnz  $

    jp  MainLoop