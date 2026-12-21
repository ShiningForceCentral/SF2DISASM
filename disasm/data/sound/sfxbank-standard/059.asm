CSFX_0:		; [CUSTOM] Thunderbreath2
		db 2	; SFX type
		dw CSFX_0_Channel_3
		dw CSFX_0_Channel_4
		dw CSFX_0_Channel_5

CSFX_0_Channel_3:
		waitL 1
		stereo 0C0h
		inst 68
		vol 15
		vibrato 00h
		setRelease 0
		noteL B2,2
		note  Ds2
		note  G2
		note  D2
		note  F2
		note  C2
		note  Fs2
		vol 14
		note  B2
		vol 13
		note  Ds2
		vol 12
		note  G2
		vol 11
		note  D2
		vol 10
		note  F2
		vol 9
		note  C2
		vol 8
		setRelease 4
		noteL Fs2,6
		channel_end
CSFX_0_Channel_4:
		stereo 0C0h
		inst 64
		vol 15
		vibrato 00h
		setRelease 0
		noteL B3,2
		note  Ds3
		note  G3
		note  D3
		note  F3
		note  C3
		note  Fs3
		vol 14
		note  B3
		vol 13
		note  Ds3
		vol 12
		note  G3
		vol 11
		note  D3
		vol 10
		note  F3
		vol 9
		note  C3
		vol 8
		setRelease 5
		noteL Fs3,7
		channel_end
CSFX_0_Channel_5:
		channel_end
