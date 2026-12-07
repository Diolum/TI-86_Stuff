; =====================================================================================================
; Partie 3 : plasma. Chaque case vaut la somme de trois ondes (une selon x, une selon y, une en diagonale) qui
; glissent a des vitesses differentes ; la somme passe par une palette cyclique de 13 gris qui tourne. Gauche et droite, haut et bas : vitesse des ondes.
; =====================================================================================================
PLASMA_BANK equ 7
        bank PLASMA_BANK
        org 4000h

plT1    equ SVARS+0             ; phases (8.8)
plT2    equ SVARS+2
plT3    equ SVARS+4
plV1    equ SVARS+6             ; vitesses
plV2    equ SVARS+7
plPH    equ SVARS+8             ; phase de la palette (8.8)
PLCX    equ WORK                ; onde en x pour cette image (64 octets, 0 a 16)
PLRY    equ WORK+64             ; onde en y (32 octets)
PLDG    equ WORK+256            ; onde diagonale, page entiere (0 a 16)

PLASMA_INIT:
        ld a,20
        ld (plV1),a
        ld a,14
        ld (plV2),a
        ret

PLASMA_FRAME:
        call PLKEYS
        ld hl,(plT1)            ; onde x : S16[(5 x + t1)] et S16[(3 x - t2)] / 2... (deux ondes melangees)
        ld de,PLCX
        ld b,64
        ld c,h
        ld a,(plT2+1)
        ld l,a
.x:     ld a,c
        push hl
        ld l,a
        ld h,PLS16 >> 8
        ld a,(hl)
        pop hl
        push af
        ld a,l
        push hl
        ld l,a
        ld h,PLS8 >> 8
        ld a,(hl)
        pop hl
        ld h,a
        pop af
        add a,h
        ld (de),a               ; 0 a 16 + 0 a 8, ramene ensuite
        inc de
        ld a,c
        add a,5
        ld c,a
        ld a,l
        sub 3
        ld l,a
        djnz .x
        ld a,(plT2+1)           ; onde y
        ld c,a
        ld de,PLRY
        ld b,32
.y:     ld l,c
        ld h,PLS16 >> 8
        ld a,(hl)
        ld (de),a
        inc de
        ld a,c
        add a,9
        ld c,a
        djnz .y
        ld a,(plT3+1)           ; onde diagonale : page de 256 valeurs, decalee de t3
        ld c,a
        ld hl,PLDG
        ld b,0
.d:     ld e,c
        ld d,PLS8 >> 8
        ld a,(de)
        ld (hl),a
        inc l
        ld a,c
        add a,6
        ld c,a
        djnz .d
        ; cases : v = (CX[x] + RY[y] + DG[2x + 3y]) / 4 (0 a 12)
        exx
        ld hl,CELLS
        ld b,PLPAL >> 8
        exx
        ld c,0                  ; y
.row:   ld a,c
        ld e,a
        ld d,0
        ld hl,PLRY
        add hl,de
        ld a,(plPH+1)           ; RY[y] + phase de la palette
        add a,(hl)
        ld b,a
        ld a,c                  ; depart de la diagonale : 3 y
        add a,a
        add a,c
        ld e,a
        ld d,PLDG >> 8
        ld hl,PLCX
        push bc
        ld c,64
.c:     ld a,(hl)
        inc l
        add a,b
        ex de,hl
        add a,(hl)
        inc l
        inc l
        ex de,hl
        exx                     ; palette cyclique (somme de 0 a 48, periode 32)
        ld c,a
        ld a,(bc)
        ld (hl),a
        inc hl
        exx
        dec c
        jr nz,.c
        pop bc
        inc c
        ld a,c
        cp 32
        jr c,.row
        jp CELLDRAW

PLKEYS: ld a,(vKEYS)
        ld b,a
        ld a,(plV1)
        bit K_RIGHT,b
        jr z,.r
        inc a
.r:     bit K_LEFT,b
        jr z,.l
        dec a
.l:     ld (plV1),a
        ld a,(plV2)
        bit K_UP,b
        jr z,.u
        inc a
.u:     bit K_DOWN,b
        jr z,.d
        dec a
.d:     ld (plV2),a
        ld a,(vDT)              ; phases : t1 += v1 dt, t2 += v2 dt, t3 += (v1 + v2) dt / 2
        ld b,a
.t:     ld a,(plV1)
        ld hl,(plT1)
        call .add
        ld (plT1),hl
        ld a,(plV2)
        ld hl,(plT2)
        call .add
        ld (plT2),hl
        ld a,(plV1)
        ld c,a
        ld a,(plV2)
        add a,c
        sra a
        ld hl,(plT3)
        call .add
        ld (plT3),hl
        ld hl,(plPH)
        ld de,110
        add hl,de
        ld (plPH),hl
        djnz .t
        ret
.add:   ld e,a                  ; HL += 8 A (A signe)
        rla
        sbc a,a
        ld d,a
        ex de,hl
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,de
        ret

PLASMA_HELP: ; aide (F1) : lignes en petite police
        db "GAUCHE DROITE : PREMIERE ONDE",0
        db "HAUT BAS : SECONDE ONDE",0
        db "ENTER : SUITE  EXIT : RETOUR",0
        db 0FFh
