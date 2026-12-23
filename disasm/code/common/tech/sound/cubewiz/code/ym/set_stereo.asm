


SetYmStereoPanning:
    inc  de
    ld  a, (de)
    ; and  0C0h  ; Not necessary if music data is sane
    ld  (ix+STEREO_PANNING), a
    ld  c, a
    ld  b, YMREG_PANNING
    ld  a, (iy+0)
    add  a, b
    ld  b, a
    inc  de
    jp  ApplyYmInput
