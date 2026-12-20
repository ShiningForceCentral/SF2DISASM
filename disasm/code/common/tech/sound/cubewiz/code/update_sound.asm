


UpdateSound:

    ; toggle DAC on YM6
    ld  bc, (YMREG_DAC_ENABLE<<8)+80h
    ld  a, (MUSIC_YM6_FM_MODE)
    or  a
    jr  z, $$applyDacEnable
    ld  a, (SFX_CHANNEL_YM6+CHANNEL_FREE)
    or  a
    jr  z, $$applyDacEnable
    ld  bc, (YMREG_DAC_ENABLE<<8)+00h

$$applyDacEnable:
    call  ApplyYm1Input
    
    ld  hl, FADE_IN_TIMER
    inc  (hl)
    ld  a, (FADE_IN_PARAMS)
	;rcca		; Would that be correct?
	;rcca		; Same
    rrca
    rrca		; a >> 2      ???
    and  3Ch	; 00111100    ???
    jr  z, $$checkFadeout	; skip if (FADE_IN_PARAMS >> 2) == 0
    cp  (hl)	; compare FADE_IN_TIMER to (FADE_IN_PARAMS >> 2)
    jr  nz, $$checkFadeout
    xor  a
    ld  (hl), a	; clear FADE_IN_TIMER
	
	; Only if FADE_IN_TIMER == (FADE_IN_PARAMS >> 2)
    ld  hl, OUTPUT_LEVEL
    ld  a, (hl)
    cp  0Fh
    jr  z, $$checkFadeout
    inc  (hl)
    ld  a, (hl)
    cp  0Fh
    jr  z, $$updateLevels
    inc  (hl)
    ld  a, (hl)
    cp  0Fh
    jr  z, $$updateLevels
    inc  (hl)
    ld  a, (hl)
    cp  0Fh
    jr  z, $$updateLevels
    inc  (hl)
$$updateLevels:    
    ;call  UpdateYmInstrumentLevels	; Temporarily removed while I investigate wrong FM instrument on music resume

$$checkFadeout:  
    ld  a, (CURRENTLY_FADING_OUT)
    or  a
    jr  z, $$doUpdate
    ld  a, (FADE_OUT_TIMER)
    or  a
    jr  nz, $$decrementFadeoutTimer
    ld  a, (FADE_OUT_LENGTH)
    ld  (FADE_OUT_TIMER), a
    ld  a, (FADE_OUT_COUNTER)
    inc  a
    ld  (FADE_OUT_COUNTER), a
    cp  0Ch
    jr  nz, $$doUpdate
    call  StopMusic
	ret

$$decrementFadeoutTimer:
    dec  a
    ld  (FADE_OUT_TIMER), a

$$doUpdate:
        
    ld  a, (MUSIC_BANK)
    call  LoadBank        
          
    call  LoadYmTimerB
    ld  iy, CURRENT_CHANNEL
	
    xor  a
    ld  (PROCESSING_SFX), a
    ld  (CALL_YM_PART2), a
    ld  (iy+0),  a
	ld  ix, MUSIC_CHANNEL_YM1
    call  ParseYm1ChannelData
    inc  (iy+0)
	ld  ix, MUSIC_CHANNEL_YM2
    call  ParseYm1ChannelData
    inc  (iy+0)
	ld  ix, MUSIC_CHANNEL_YM3
    call  ParseYm1ChannelData
    ld  a, 4
    ld  (CALL_YM_PART2), a
    xor  a
    ld  (iy+0),  a
    ld  ix, MUSIC_CHANNEL_YM4
    call  ParseYm2ChannelData
    inc  (iy+0)
    ld  ix, MUSIC_CHANNEL_YM5
    call  ParseYm2ChannelData
    inc  (iy+0)
    ld  ix, MUSIC_CHANNEL_YM6
    call  ParseMusicDacChannelData
    xor  a
    ld  (iy+0),  a
    call  ParsePsgToneData
    inc  (iy+0)
    call  ParsePsgToneData
    inc  (iy+0)
    call  ParsePsgToneData
    inc  (iy+0)
    call  ParsePsgNoiseData
    
    ; SFX Update
    ld  a, SFX_BANK_INDEX
    call  LoadBank    
    ld  a, 1
    ld  (PROCESSING_SFX), a
    xor  a
    ld  (CALL_YM_PART2), a
    ld  (iy+0),  a
	ld  ix, SFX_CHANNEL_YM1
    call  ParseYm1ChannelData
    inc  (iy+0)
	ld  ix, SFX_CHANNEL_YM2
    call  ParseYm1ChannelData
    inc  (iy+0)
	ld  ix, SFX_CHANNEL_YM3
    call  ParseYm1ChannelData
    ld  a, 4
    ld  (CALL_YM_PART2), a
    xor  a
    ld  (iy+0),  a
	ld  ix, SFX_CHANNEL_YM4
    call  ParseYm2ChannelData
    inc  (iy+0)
	ld  ix, SFX_CHANNEL_YM5
    call  ParseYm2ChannelData
    inc  (iy+0)
	ld  ix, SFX_CHANNEL_YM6
    call  ParseSfxDacChannelData
    xor  a
    ld  (iy+0),  a
    call  ParsePsgToneData
    inc  (iy+0)
    call  ParsePsgToneData    
    inc  (iy+0)
    call  ParsePsgToneData
    inc  (iy+0)
    call  ParsePsgNoiseData    
    ld  a, 0
    ld  (PROCESSING_SFX), a
    ret

