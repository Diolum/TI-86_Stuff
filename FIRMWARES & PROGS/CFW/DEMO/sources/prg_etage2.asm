; =====================================================================================================
; Programme : deuxieme etage de l'amorce, recopie en 7E00h (page A, vue en 4000h). La page 0 n'est plus a l'abri :
; il la sauve, y decompresse le noyau (image 0 de la variable de donnees), donne ses parametres au noyau, met le
; mode d'interruption 2 et lance la demo. Sa pile est encore celle du systeme (FBxxh), que le noyau ne recouvre pas.
; =====================================================================================================
        org 7E00h
S2:     ld a,(S2SAVE+2)         ; sauvegarde de C000h a FBFFh
        ld hl,(S2SAVE)
        call S2MAP
        ex de,hl
        ld hl,0C000h
        ld bc,3C00h
.c:     ld a,(hl)
        ld (de),a
        inc hl
        inc de
        ld a,d
        cp 0C0h
        jr nz,.n
        ld d,80h
        ld a,(S2P)
        inc a
        ld (S2P),a
        out (6),a
.n:     dec bc
        ld a,b
        or c
        jr nz,.c
        ld a,(S2DATA+2)         ; noyau : premiere entree de l'annuaire
        ld hl,(S2DATA)
        call S2MAP
        ld b,4
.m:     call S2GET
        djnz .m
        call S2GET
        ld (S2T),a
        call S2GET
        ld (S2T+1),a            ; decalage
        call S2GET
        ld c,a
        call S2GET
        ld b,a                  ; taille
        call S2GET
        ld e,a
        call S2GET
        ld d,a                  ; destination
        push de
        push bc
        ld hl,(S2DATA)
        ld de,(S2T)
        add hl,de
        ld a,(S2DATA+2)
        adc a,0
        call S2MAP
        pop bc
        pop de
        call S2LZ
        ld hl,S2PRM             ; parametres du noyau, dans l'ordre de PRM
        ld de,PRM
        ld bc,10
        ldir
        xor a
        ld (vQUIT),a
        ld a,IM2TAB >> 8
        ld i,a
        im 2
        jp DEMO

; S2MAP : A:HL -> page sur le port 6, HL dans la fenetre 8000h
S2MAP:  ld c,a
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
        ld (S2P),a
        out (6),a
        ld a,h
        and 3Fh
        or 80h
        ld h,a
        ret

S2GET:  ld a,(hl)
        inc hl
        push af
        ld a,h
        cp 0C0h
        jr nz,.ok
        ld h,80h
        ld a,(S2P)
        inc a
        ld (S2P),a
        out (6),a
.ok:    pop af
        ret

; S2LZ : comme UNLZ du noyau, lecture par S2GET
S2LZ:   ld (S2C),bc
.t:     ld bc,(S2C)
        ld a,b
        or c
        ret z
        call S2GET
        bit 7,a
        jr nz,.m
        ld c,a
        ld b,0
        inc bc
        call .dec
.l:     call S2GET
        ld (de),a
        inc de
        dec bc
        ld a,b
        or c
        jr nz,.l
        jr .t
.m:     and 7Fh
        add a,3
        ld c,a
        ld b,0
        call .dec
        call S2GET
        ld (S2T),a
        call S2GET
        ld (S2T+1),a
        push hl
        push de
        ld hl,(S2T)
        ex de,hl
        or a
        sbc hl,de
        pop de
        ldir
        pop hl
        jr .t
.dec:   push hl
        ld hl,(S2C)
        or a
        sbc hl,bc
        ld (S2C),hl
        pop hl
        ret

S2P:    db 0
S2T:    dw 0
S2C:    dw 0
S2PRM:                          ; ecrits par le premier etage : pPAGEA, vPAGEB, pDATA (3), pSAVE (3), pBOOT (2)
        ds 10
S2DATA  equ S2PRM+2
S2SAVE  equ S2PRM+5
