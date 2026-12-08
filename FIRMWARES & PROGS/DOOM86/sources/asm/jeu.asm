; ================================================================ jeu : deplacements, portes, objets, tir, monstres
; ------------------------------------------------------------------------------------- deplacements (physique.pas)
PAS:    ld (KEYS),a
        bit 4,a
        jr nz,pa1
        ld hl,ANG
        bit 1,a
        jr z,pa0
        ld c,a
        ld a,(hl)
        add a,4
        ld (hl),a
        ld a,c
pa0:    bit 2,a
        jr z,pa1
        ld a,(hl)
        sub 4
        ld (hl),a
pa1:    ld a,(KEYS)
        ld c,8
        bit 5,a
        jr z,pa2
        ld c,14
pa2:    push bc
        ld a,(ANG)
        add a,64
        call SINUS
        call MULV
        ld (FX),hl
        pop bc
        ld a,(ANG)
        call SINUS
        call MULV
        ld (FY),hl
        ld hl,0
        ld (MX),hl
        ld (MY),hl
        ld a,(KEYS)
        bit 3,a
        jr z,pa3
        ld de,(FX)
        ld hl,(FY)
        call MPLUS
pa3:    ld a,(KEYS)
        bit 0,a
        jr z,pa4
        ld de,(FX)
        ld hl,(FY)
        call MMOINS
pa4:    ld a,(KEYS)
        bit 4,a
        jr z,pa6
        bit 1,a
        jr z,pa5
        ld hl,(FY)                  ; gauche : MX -= FY, MY += FX
        call NEGHL
        ex de,hl
        ld hl,(FX)
        call MPLUS
pa5:    ld a,(KEYS)
        bit 2,a
        jr z,pa6
        ld de,(FY)                  ; droite : MX += FY, MY -= FX
        ld hl,(FX)
        call NEGHL
        call MPLUS

pa6:    ld hl,(PX)                  ; case du joueur (sol de reference pour les marches)
        ld de,(PY)
        call CASE
        cp 0FFh
        jr z,pa6a
        ld (ICI),a
        ld (PICI),a
pa6a:   ld a,20                     ; boite du joueur : 2 x 20
        ld (DEMI),a
        ld a,(ETAT)                 ; en jeu, les monstres barrent le passage (pas dans la demo)
        sub 2
        ld a,1
        jr z,pa6b
        xor a
pa6b:   ld (BLOQ),a
        xor a
        ld (MOUVE),a
        ld hl,(MX)
        ld a,h
        or l
        ld hl,(MY)
        or h
        or l
        jr z,pa9
        ld a,1
        ld (MOUVE),a
        ld hl,(PX)
        ld de,(MX)
        add hl,de
        ld (NX),hl
        ld hl,(PY)
        ld de,(MY)
        add hl,de
        ld (NY),hl
        ld hl,(NX)
        ld de,(NY)
        call LIBRE
        jr c,pb2
        ld hl,(NX)
        ld (PX),hl
        ld hl,(NY)
        ld (PY),hl
        jr pa9
pb2:    ld hl,(NX)
        ld de,(PY)
        call LIBRE
        jr c,pb3
        ld hl,(NX)
        ld (PX),hl
        jr pa9
pb3:    ld hl,(PX)
        ld de,(NY)
        call LIBRE
        jr c,pa9
        ld hl,(NY)
        ld (PY),hl
pa9:    ld a,(KEYS)                 ; puis, comme physique.py : ouvrir, portes, objets
        bit 7,a
        call nz,UTIL
        call ANIPORTE
        jp RAMASSE

; ------------------------------------------------------------------------------------- grille et collisions
CASE:   bit 7,h                     ; HL = x, DE = y -> A = secteur de la case (0FFh : hors carte) ; garde BC
        jr nz,cs9
        bit 7,d
        jr nz,cs9
        ld a,h
        cp 4                        ; x >= 1024
        jr nc,cs9
        push hl
        ld hl,GH*16-1
        or a
        sbc hl,de
        pop hl
        jr c,cs9
        ld a,e                      ; indice = (y >> 4) * 64 + (x >> 4)
        and 0F0h
        ld e,a
        ex de,hl
        add hl,hl
        add hl,hl
        ex de,hl
        srl h
        rr l
        srl h
        rr l
        srl h
        rr l
        srl h
        rr l
        add hl,de
GCELL:  srl h                       ; HL = rangee * 64 + colonne -> A = secteur (0FFh : bloque), deux cases par octet
        rr l
        ld de,GRILLE
        jr c,gc1
        add hl,de
        ld a,(hl)
        rrca
        rrca
        rrca
        rrca
        jr gc2
gc1:    add hl,de
        ld a,(hl)
gc2:    and 0Fh
        cp 0Fh
        ret nz
cs9:    ld a,0FFh
        ret

HSOL:   ld l,a                      ; A = secteur -> HL = sol, DE = plafond (hauteurs du moment) ; garde BC
        ld h,0
        add hl,hl
        add hl,hl
        ld de,HSECT
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)
        inc hl
        ld a,(hl)
        inc hl
        ld h,(hl)
        ld l,a
        ex de,hl
        ret

; LIBRE : HL = x, DE = y ; retenue : la boite (2 x DEMI) ne passe pas. ICI = case de depart (marches),
; BLOQ : 1 les monstres vivants barrent (joueur), 2 le joueur barre (monstre).
LIBRE:  ld (LBX),hl
        ld (LBY),de
        ld a,(DEMI)
        ld c,a
        ld b,0
        ld hl,(LBX)                 ; les quatre coins
        or a
        sbc hl,bc
        ld de,(LBY)
        ex de,hl
        or a
        sbc hl,bc
        ex de,hl
        call COIN
        ret c
        ld hl,(LBX)
        add hl,bc
        ld de,(LBY)
        ex de,hl
        or a
        sbc hl,bc
        ex de,hl
        call COIN
        ret c
        ld hl,(LBX)
        or a
        sbc hl,bc
        ld de,(LBY)
        ex de,hl
        add hl,bc
        ex de,hl
        call COIN
        ret c
        ld hl,(LBX)
        add hl,bc
        ld de,(LBY)
        ex de,hl
        add hl,bc
        ex de,hl
        call COIN
        ret c
        ld a,(BLOQ)
        or a
        ret z
        cp 2
        jr z,lb5
        push ix
        ld ix,TH
        ld a,(NCHOSES)
        ld b,a
lb1:    ld a,(ix+0)
        or a
        jr z,lb3
        cp 17
        jr nz,lb1a
        ld a,(ix+1)                 ; baril intact : il barre le passage
        or a
        jr nz,lb3
        jr lb1b
lb1a:   cp 44                       ; colonne, lampe : elles barrent le passage
        jr nc,lb1b
        cp 10
        jr nc,lb3
        ld a,(ix+1)
        cp 4
        jr nc,lb3
lb1b:   ld l,(ix+2)
        ld h,(ix+3)
        ld de,(LBX)
        call DIST
        ld de,36
        or a
        sbc hl,de
        jr nc,lb3
        ld l,(ix+4)
        ld h,(ix+5)
        ld de,(LBY)
        call DIST
        ld de,36
        or a
        sbc hl,de
        jr nc,lb3
        pop ix
        scf
        ret
lb3:    ld de,16
        add ix,de
        djnz lb1
        pop ix
        or a
        ret
lb5:    ld hl,(PX)
        ld de,(LBX)
        call DIST
        ld de,36
        or a
        sbc hl,de
        jr nc,lb6
        ld hl,(PY)
        ld de,(LBY)
        call DIST
        ld de,36
        or a
        sbc hl,de
        ret
lb6:    or a
        ret

COIN:   push bc                     ; HL = x, DE = y ; retenue : case hors carte, porte fermee ou marche trop haute
        call CASE
        cp 0FFh
        jr z,co9
        call HSOL
        push hl
        ex de,hl
        or a
        sbc hl,de                   ; plafond - sol < 56 : on ne passe pas dessous
        ld de,56
        or a
        sbc hl,de
        pop de
        jp m,co9
        push de
        ld a,(ICI)
        call HSOL
        pop de
        ex de,hl
        or a
        sbc hl,de                   ; sol - sol de depart > 24 : trop haut
        ld de,25
        or a
        sbc hl,de
        jp p,co9
        pop bc
        or a
        ret
co9:    pop bc
        scf
        ret

DIST:   or a                        ; HL = |HL - DE|
        sbc hl,de
ABSHL:  bit 7,h
        ret z
        jp NEGHL

ADDS8:  ld e,a                      ; HL += A (signe)
        ld d,0
        bit 7,a
        jr z,ad1
        dec d
ad1:    add hl,de
        ret

; ------------------------------------------------------------------------------------- hauteur de l'oeil, secteur
LOCALISE:
        ld a,(RACINE)
lo1:    bit 7,a
        jr nz,lo2
        call PNOEUD
        call COTE
        ld a,(ix+3)
        jr nc,lo1
        ld a,(ix+4)
        jr lo1
lo2:    and 7Fh
        ld l,a
        ld h,0
        ld e,l
        ld d,h
        add hl,hl
        add hl,de
        ld de,FEUILLES+2
        add hl,de
        ld a,(hl)
        ld (PSECT),a
        call HSOL
        ld de,OEIL
        add hl,de
        ld de,(EYEO)
        add hl,de
        ld (EYE),hl
        ret

ALEA:   ld hl,(SEED)                ; hasard : xorshift sur 16 bits ; A = octet au hasard ; garde BC et DE
        ld a,h
        rra
        ld a,l
        rra
        xor h
        ld h,a
        ld a,l
        rra
        ld a,h
        rra
        xor l
        ld l,a
        xor h
        ld h,a
        ld (SEED),hl
        ret

COPIE:  ld a,(FLASH)                ; la vue vers l'ecran (inversee le temps d'une blessure)
        or a
        jr nz,cf1
        ld hl,BUF
        ld de,LCD
        ld bc,VUE*16
cf0:    ldi                         ; 16 octets par tour
        ldi
        ldi
        ldi
        ldi
        ldi
        ldi
        ldi
        ldi
        ldi
        ldi
        ldi
        ldi
        ldi
        ldi
        ldi
        jp pe,cf0
        ret
cf1:    dec a
        ld (FLASH),a
        ld hl,BUF
        ld de,LCD
        ld bc,VUE*16
cf2:    ld a,(hl)
        cpl
        ld (de),a
        inc hl
        inc de
        dec bc
        ld a,b
        or c
        jr nz,cf2
        ret

MPLUS:  push hl                     ; MX += DE, MY += HL
        ld hl,(MX)
        add hl,de
        ld (MX),hl
        pop de
        ld hl,(MY)
        add hl,de
        ld (MY),hl
        ret
MMOINS: push hl                     ; MX -= DE, MY -= HL
        ld hl,(MX)
        or a
        sbc hl,de
        ld (MX),hl
        pop de
        ld hl,(MY)
        or a
        sbc hl,de
        ld (MY),hl
        ret

MULV:   ld b,a                      ; HL = signe(A) * ((|A| * C) >> 7)
        bit 7,a
        jr z,mv1
        neg
mv1:    ld e,a
        ld d,0
        ld hl,0
        ld a,c
mv2:    add hl,de
        dec a
        jr nz,mv2
        add hl,hl
        ld l,h
        ld h,0
        bit 7,b
        ret z
        jp NEGHL


; ------------------------------------------------------------------------------------- effacement et copie
EFFACE: ld (SAVSP),sp
        ld sp,BUF+VUE*16
        ld hl,0
        ld b,VUE*16/32
ef1:    push hl
        push hl
        push hl
        push hl
        push hl
        push hl
        push hl
        push hl
        push hl
        push hl
        push hl
        push hl
        push hl
        push hl
        push hl
        push hl
        djnz ef1
        ld sp,(SAVSP)
        ret

