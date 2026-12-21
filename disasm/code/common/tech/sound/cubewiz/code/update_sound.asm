
UpdateDacToggle:
    ; enable DAC on YM6 if YM6 is being used by a SFX or if music is not in YM6 FM mode
    ld  bc, (YMREG_DAC_ENABLE<<8)+80h
    ld  a, (MUSIC_YM6_FM_MODE)
    or  a
    jp  z, ApplyYm1Input
    ld  a, (SFX_CHANNEL_YM6+CHANNEL_FREE)
    or  a
    jp  z, ApplyYm1Input
    ld  bc, (YMREG_DAC_ENABLE<<8)+00h	; FM mode
    jp  ApplyYm1Input
    
UpdateSound:
    ld  hl, FADE_IN_TIMER
    inc  (hl)
    ld  a, (FADE_IN_PARAMS)
    rrca
    rrca
    and  3Ch
    jr  z, $$checkFadeout
    cp  (hl)
    jr  nz, $$checkFadeout
    xor  a
    ld  (hl), a
	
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
    call  UpdateYmInstrumentLevels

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
    ld  ix, MUSIC_CHANNEL_PSG1
    call  ParsePsgToneData
    inc  (iy+0)
    ld  ix, MUSIC_CHANNEL_PSG2
    call  ParsePsgToneData
    inc  (iy+0)
    ld  ix, MUSIC_CHANNEL_PSG3
    call  ParsePsgToneData
    inc  (iy+0)
    ld  ix, MUSIC_CHANNEL_NOISE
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
    ld  ix, SFX_CHANNEL_PSG1
    call  ParsePsgToneData
    inc  (iy+0)
    ld  ix, SFX_CHANNEL_PSG2
    call  ParsePsgToneData    
    inc  (iy+0)
    ld  ix, SFX_CHANNEL_PSG3
    call  ParsePsgToneData
    inc  (iy+0)
    ld  ix, SFX_CHANNEL_NOISE
    call  ParsePsgNoiseData    
    xor  a
    ld  (PROCESSING_SFX), a
    ret

