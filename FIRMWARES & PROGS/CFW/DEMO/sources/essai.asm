; Partie d'essai du noyau : bandes de gris, polygone qui tourne, traits, boule, texte
ESSAI_BANK equ 7
        bank ESSAI_BANK
        org 6000h
ESSAI_INIT:
        ld a,1
        ld (vFPSON),a
        ret
ESSAI_FRAME:
        ld de,0
        call FILLPAIR
        ld c,0                  ; 7 bandes de gris a gauche
        ld e,8
.b:     push bc
        ld a,c
        call SETSHADE
        pop bc
        ld b,7
.bl:    push bc
        push de
        ld d,0
        ld c,40
        call SPAN
        pop de
        pop bc
        inc e
        djnz .bl
        inc c
        ld a,c
        cp 7
        jr c,.b
        ld a,(vTIME)            ; carre qui tourne autour de (90, 36)
        ld (SVARS),a
        ld ix,POLYV
        ld b,4
.v:     push bc
        ld a,(SVARS)
        call COS
        sra a
        sra a
        ld e,a
        rla
        sbc a,a
        ld d,a
        ld hl,90
        add hl,de
        ld (ix+0),l
        ld (ix+1),h
        ld a,(SVARS)
        call SIN
        sra a
        sra a
        ld e,a
        rla
        sbc a,a
        ld d,a
        ld hl,36
        add hl,de
        ld (ix+2),l
        ld (ix+3),h
        ld de,4
        add ix,de
        ld a,(SVARS)
        add a,64
        ld (SVARS),a
        pop bc
        djnz .v
        ld a,4
        ld (vNPOLY),a
        ld a,3
        call SETSHADE
        call FILLPOLY
        ld a,3                  ; etoile de traits autour de (60, 36)
        call SETLINE
        ld a,(vTIME)
        ld (SVARS+1),a
        ld b,8
.t:     push bc
        ld hl,60
        ld (vLX0),hl
        ld hl,36
        ld (vLY0),hl
        ld a,(SVARS+1)
        call COS
        sra a
        sra a
        sra a
        ld e,a
        rla
        sbc a,a
        ld d,a
        ld hl,60
        add hl,de
        ld (vLX1),hl
        ld a,(SVARS+1)
        call SIN
        sra a
        sra a
        sra a
        sra a
        ld e,a
        rla
        sbc a,a
        ld d,a
        ld hl,36
        add hl,de
        ld (vLY1),hl
        call LINE
        ld a,(SVARS+1)
        add a,32
        ld (SVARS+1),a
        pop bc
        djnz .t
        ld a,(vTIME)            ; boule qui va et vient
        add a,a
        call SIN
        sra a
        ld e,a
        rla
        sbc a,a
        ld d,a
        ld hl,64
        add hl,de
        ld (vCCX),hl
        ld hl,14
        ld (vCCY),hl
        ld a,10
        call BALL
        ld a,3
        call SETTEXT
        ld hl,.txt
        ld d,44
        ld e,1
        call BIGTEXT
        ret
.txt:   db "TI-86 DEMO",0

ESSAI_HELP: ; aide (F1) : lignes en petite police
        db "PARTIE ESSAI DU NOYAU",0
        db 0FFh
