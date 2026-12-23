
; Playback period (higher=slower), bank index, length, offset

; PCM_SAMPLE_ENTRIES_OPTIMIZED [indicates the format has been changed to 6 bytes instead of 8 per sample entry]

PCM_SAMPLE_ENTRIES:
    dw  1, PCM_BANK_0_INDEX, 011EFh, 08000h
    dw  1, PCM_BANK_0_INDEX, 011EFh, 091EFh
    dw  1, PCM_BANK_0_INDEX,  08E3h, 0F431h
    dw  1, PCM_BANK_1_INDEX,  08E3h, 08000h
    dw  1, PCM_BANK_1_INDEX,  08E3h, 088E3h
    dw  1, PCM_BANK_0_INDEX, 011EFh, 0A3DEh
    dw  1, PCM_BANK_0_INDEX, 011C1h, 0B5CDh
    dw  5, PCM_BANK_0_INDEX, 011C1h, 0B5CDh
    dw  3, PCM_BANK_0_INDEX,  0F00h, 0C78Eh
    dw  9, PCM_BANK_0_INDEX,  0F00h, 0C78Eh
    dw  1, PCM_BANK_1_INDEX, 01D29h, 091C6h
    dw 15, PCM_BANK_1_INDEX, 01D29h, 091C6h
    dw  1, PCM_BANK_0_INDEX, 01DA3h, 0D68Eh
    dw  5, PCM_BANK_0_INDEX, 01DA3h, 0D68Eh
    dw  9, PCM_BANK_0_INDEX, 01DA3h, 0D68Eh
    dw 15, PCM_BANK_0_INDEX, 01DA3h, 0D68Eh
    dw 20, PCM_BANK_0_INDEX, 01DA3h, 0D68Eh