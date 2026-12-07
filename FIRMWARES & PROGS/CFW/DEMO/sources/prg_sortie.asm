; =====================================================================================================
; Programme : routine de sortie, recopiee par QUIT en 7E00h (page A, vue en 4000h) et executee la, sans pile :
; remet C000h a FBFFh depuis la sauvegarde (lue par la fenetre 8000h), puis saute dans l'amorce, revenue avec la
; page 0 du systeme.
; =====================================================================================================
        org 7E00h
XS:     ld hl,pSAVE             ; pSAVE (3 octets) puis pBOOT (2) : recopies avant que la page 0 ne change
        ld de,XSV
        ld bc,5
        ldir
        ld a,(XSV+2)
        ld hl,(XSV)
        ld c,a                  ; page : (A:HL >> 14) - 3
        ld a,h
        rlca
        rlca
        and 3
        ld b,a
        ld a,c
        add a,a
        add a,a
        add a,b
        sub 3
        or 40h
        ld (XSP),a
        out (6),a
        ld a,h
        and 3Fh
        or 80h
        ld h,a
        ld de,0C000h
        ld bc,3C00h
.c:     ld a,(hl)
        ld (de),a
        inc de
        inc hl
        ld a,h
        cp 0C0h
        jr nz,.n
        ld h,80h
        ld a,(XSP)
        inc a
        ld (XSP),a
        out (6),a
.n:     dec bc
        ld a,b
        or c
        jr nz,.c
        ld hl,(XSV+3)
        jp (hl)
XSV:    ds 5
XSP:    db 0
