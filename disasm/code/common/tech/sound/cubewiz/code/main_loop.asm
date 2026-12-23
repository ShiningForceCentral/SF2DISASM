


MainLoop:      
    ; Update DAC, except when YM timer overflows, in that case run a sound update tick
    ld   a, (YM1_REGISTER)
    and  2    					; Bit 0/1 is set when timer A/B overflows
    jr   nz, TimerOverflow
	; 27 cycles (13 7 7)	; assuming the timer doesn't overflow most of the time
	
    ; Apply DAC playback rate
DacPeriod:        
    ld  b, 5    ; loop parameter is dynamically changed to adjust time period of a DAC sound   
    djnz  $     ; loop b times before new checks
	; 7 + (period * 13 - 5) cycles

	; Check for new command during DAC loop
    ld  a, (NEW_COMMAND)
    or  a
	jp  z, DacTick
	; 27 cycles (13 4 10) -> assuming NEW_COMMAND is zero most of the time
    call  ProcessNewCommand

SetupDac:
    ; Check new DAC sample
    ld  a, (NEW_SAMPLE)
    or  a    
    call  nz, LoadDacSample		; Condition not met most of the time (10 cycles instead of 17)
	; 27 + ? cycles (13 4 10)
	
	; Load new PCM bank
    ld  a, (PCM_BANK)
    call  LoadBank
	; 23 + ? cycles (13 10)
	
    ; We are now feeding the DAC
    ld  a, YMREG_DAC_OUTPUT
    ld  (YM1_REGISTER),  a
	; 20 cycles (7 13)
	
DacTick:
    ; Check remaining sample length
    ld  a, d
    or  e
    jr  z, MainLoop
	; 15 cycles (4 4 7)		; assuming a sample is playing (condition not met)
	
    ; Send sample byte
    ld  a, (hl)				; get next DAC byte (8-bit PCM)
    inc  hl
    ld  (YM1_DATA), a       ; send DAC byte
    dec  de                 ; decrement remaining sample length
	; 32 cycles (7 6 13 6)

    jp  MainLoop
	; 10 cycles
	
	; -----------------------------------------------
	; DAC minimal loop = 126 cycles (when period = 1)
	; -----------------------------------------------
	
TimerOverflow:
	; Save DAC registers to RAM
    ld  a, d
    ld  (DAC_REMAINING_LENGTH), a
    ld  a, e
    ld  (DAC_REMAINING_LENGTH+1), a    
    ld  a, h
    ld  (DAC_LAST_OFFSET), a
    ld  a, l
    ld  (DAC_LAST_OFFSET+1), a
	; 68 cycles (4 13 4 13 4 13 4 13)
	
	; Update 1 music tick on YM/PSG
    call  UpdateSound
	; 17 + ? cycles
	
	; Load DAC RAM to registers
    ld  a, (DAC_LAST_OFFSET)
    ld  h, a    
    ld  a, (DAC_LAST_OFFSET+1)
    ld  l, a  
    ld  a, (DAC_REMAINING_LENGTH)
    ld  d, a    
    ld  a, (DAC_REMAINING_LENGTH+1)
    ld  e, a
	; 68 cycles (13 4 13 4 13 4 13 4)
	
	; Check for new command
    ld  a, (NEW_COMMAND)
    or  a
    call  nz, ProcessNewCommand		; NOTE: must be called after DAC RAM has been loaded to registers
	; 27 + ? cycles (13 4 10)

	; Skip the period wait
	jp SetupDac
	; 10 cycles