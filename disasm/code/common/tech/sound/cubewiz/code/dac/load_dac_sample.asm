


LoadDacSample:
    cp  0FEh
    jr  nz, $$doLoad
    ld  hl, 0C000h  ; if a = FE, play nothing, clear DAC playback
    ld  de, 0
    ret
$$doLoad:
    dec  a    ; samples start from id 1
    ld  h, 0
    ld  l, a
	; ----------
    add  hl, hl
    ld  b, h
	ld  c, l		; multiply hl by 6
    add  hl, hl
    add  hl, bc
	; ----------
    ld  bc, PCM_SAMPLE_ENTRIES_OPTIMIZED
    add  hl, bc 
    ld  a, (hl)    ; byte 0 : time period used
    inc  hl
    ld  (DacPeriod+1), a  ; change loop operand to change DAC playback time period
    ld  a, (hl)    ; byte 1 : bank to load
    ld  (PCM_BANK), a
    inc  hl
    ld  e, (hl)
    inc  hl
    ld  d, (hl)    ; bytes 2-3 : sample length
    inc  hl
    ld  a, (hl)
    inc  hl
    ld  h, (hl)
    ld  l, a       ; bytes 4-5 : sample pointer
    xor  a
    ld  (NEW_SAMPLE), a
    ; ld  a, (PCM_BANK)
    ; call  LoadBank
    ret
