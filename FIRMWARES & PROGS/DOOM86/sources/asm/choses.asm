; ================================================================ objets a l'ecran, traits, carte, barre d'etat, arme

; ------------------------------------------------------------------------------------- objets (apres les murs)
OBJETS: ld hl,TCAM
        ld (TCP),hl
        ld ix,TH
        ld a,(NCHOSES)
        ld b,a
ch1:    push bc
        xor a
        ld (ix+12),a
        ld (ix+13),a
        ld a,(ix+0)
        or a
        jr z,ch9
        call FIGURE
        ld (FIGN),a
        ld l,(ix+2)
        ld h,(ix+3)
        ld e,(ix+4)
        ld d,(ix+5)
        push ix
        call SPRITE
        pop ix
        ld (ix+12),l
        ld (ix+13),h
        ld a,(SMIN)
        ld (ix+14),a
        ld a,(SMAX)
        ld (ix+15),a
ch9:    pop bc
        ld hl,(TCP)
        ld de,4
        add hl,de
        ld (TCP),hl
        ld de,16
        add ix,de
        djnz ch1
        ld ix,BOUL                  ; boules de feu
        ld b,NBOUL
ch10:   push bc
        ld a,(ix+0)
        or a
        jr z,ch11
        xor a
        ld (FIGL),a
        ld (FIGP),a
        ld a,(ix+7)                 ; explosion d'une roquette : deux images qui alternent
        cp 4
        ld a,F_BOULE
        jr nz,ch10a
        ld a,(ix+0)
        and 1
        add a,F_EXPL
ch10a:  ld (FIGN),a
        ld l,(ix+1)
        ld h,(ix+2)
        ld e,(ix+3)
        ld d,(ix+4)
        push ix
        call SPRITE
        pop ix
ch11:   pop bc
        ld hl,(TCP)
        ld de,4
        add hl,de
        ld (TCP),hl
        ld de,8
        add ix,de
        djnz ch10
        ret

FIGURE: xor a                       ; A = numero de figure de la chose IX ; FIGL = sa figure de loin, FIGP = pointilles
        ld (FIGL),a
        ld (FIGP),a
        ld a,(ix+0)
        cp 10
        jr c,fg1
        cp 17
        jr nz,fg0
        ld a,(ix+1)                 ; baril qui explose : deux figures qui alternent
        or a
        ld a,17
        jr z,fg0
        ld a,(ix+1)
        and 1
        add a,F_EXPL
        ret
fg0:    add a,F_OBJ-10              ; objets : dans l'ordre des genres
        ret
fg1:    call MONP                   ; ennemis : figures du genre + pose
        inc hl
        inc hl
        ld b,(hl)
        inc hl
        ld c,(hl)
        ld de,4
        add hl,de
        ld a,(hl)
        add a,a
        ld (FIGP),a
        ld a,(ix+1)
        cp 4
        jr nc,fg3
        ld a,c                      ; vivant : silhouette simple quand il est loin
        ld (FIGL),a
        ld a,(ix+1)
fg3:    cp 1
        jr nz,fg2
        ld a,(ix+11)                ; en marche : deux poses qui alternent
        and 4
        rrca
        rrca
fg2:    add a,b
        ret

; SPRITE : HL = x, DE = y (monde), FIGN = figure. Trace la figure, cachee par les murs plus proches.
; Sortie : HL = profondeur sc / 4 (0 : rien de trace), SMIN et SMAX = colonnes a 14 unites du centre.
SPRITE: ld (TWX),hl
        ld (TWY),de
        ld hl,(TCP)                 ; z, x deja calcules (VISIBLES)
        ld e,(hl)
        inc hl
        ld d,(hl)
        inc hl
        ld (TZ),de
        ld e,(hl)
        inc hl
        ld d,(hl)
        ld (TX),de
        ld hl,(TZ)                  ; trop pres ou derriere
        ld de,24
        call LT16
        or a
        jp nz,spx
        ld hl,(TX)                  ; hors du champ (90 degres, avec une marge)
        call ABSHL
        ex de,hl
        ld hl,(TZ)
        ld bc,48
        add hl,bc
        or a
        sbc hl,de
        jp c,spx
        ld hl,GEN                   ; nouvelle figure : produits a refaire
        inc (hl)
        call z,CLRGEN
        ld hl,(TWX)
        ld de,(TWY)
        call CASE                   ; posee sur le sol de sa case
        cp 0FFh
        jr nz,sp1
        xor a
sp1:    call HSOL
        ld (TBASE),hl
        ld de,(TZ)
        call ECHELLE
        ld (TSC),hl
        call TROISQ
        ld (TSV),hl
        ld de,(TX)
        ld bc,(TSC)
        call PROJ16
        ld (TSX),hl
        ld hl,(TBASE)
        ld de,(EYE)
        or a
        sbc hl,de
        ld bc,(TSV)
        call PROJY
        ld (TSY),hl
        ld hl,(TSC)
        srl h
        rr l
        srl h
        rr l
        ld (LZS),hl
        ld a,(FIGP)                 ; cachee par les murs ; pointilles pour le spectre
        or 1
        ld (LMODE),a
        ld a,VUE
        ld (VMAX),a
        ld a,-14
        call UPROJ
        call CLAMP7
        ld (SMIN),a
        ld a,14
        call UPROJ
        call CLAMP7
        ld (SMAX),a
        ld a,(FIGL)                 ; ennemi de loin (moins de 10 points de haut) : silhouette simple
        or a
        jr z,sp3
        ld a,(TSV+1)
        cp 3
        jr nc,sp3
        ld a,(FIGL)
        ld (FIGN),a
sp3:    ld a,-26                    ; colonnes ou la figure passe devant les murs : VISC
        call UPROJ
        call CLAMP7
        ld l,a
        push hl
        ld a,26
        call UPROJ
        call CLAMP7
        inc a
        ld (vcf+1),a
        pop hl
        ld de,(LZS)
        ld c,0
vc1:    ld h,ZLH
        ld a,(hl)
        sub e
        set 7,l
        ld a,(hl)
        sbc a,d                     ; retenue : mur plus loin que la figure
        res 7,l
        sbc a,a
        ld h,HIGH(VISC)
        ld (hl),a
        or c
        ld c,a
        inc l
        ld a,l
vcf:    cp 0
        jr nz,vc1
        ld a,c                      ; entierement cachee par les murs : rien a tracer
        or a
        jp z,spx
        ld a,(FIGN)                 ; la figure : ses points projetes, puis ses aretes
        add a,a
        ld e,a
        ld d,0
        ld hl,FIGT
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)
        ex de,hl
        ld b,(hl)
        inc hl
        ld c,(hl)
        inc hl
        push bc
        ld de,PROJV
spv:    push bc
        ld a,(hl)
        inc hl
        push hl
        push de
        call UPROJ
        pop de
        ex de,hl
        ld (hl),e
        inc hl
        ld (hl),d
        inc hl
        ex de,hl
        pop hl
        ld a,(hl)
        inc hl
        push hl
        push de
        call VPROJ
        pop de
        ex de,hl
        ld (hl),e
        inc hl
        ld (hl),d
        inc hl
        ex de,hl
        pop hl
        pop bc
        djnz spv
        pop bc
        ld b,c
spe:    push bc
        ld a,(hl)
        inc hl
        ld b,(hl)
        inc hl
        push hl
        ld c,0FFh
        ld l,a
        ld h,HIGH(PROJV)
        ld de,LX0                   ; LX0, LY0, LX1, LY1 se suivent
        ldi
        ldi
        ldi
        ldi
        ld l,b
        ldi
        ldi
        ldi
        ldi
        call TRAIT
        pop hl
        pop bc
        djnz spe
        ld hl,(LZS)
        ret
spx:    ld hl,0
        ret

UPROJ:  push bc                     ; A = u (signe) -> HL = TSX + signe(u) * ((|u| * TSC) >> 12)
        ld b,a
        bit 7,a
        jr z,up1
        neg
up1:    ld c,0
        call MAGC
        bit 7,b
        call nz,NEGHL
        ld de,(TSX)
        add hl,de
        pop bc
        ret

VPROJ:  push bc                     ; A = v (signe, vers le haut) -> HL = TSY - signe(v) * ((|v| * TSV) >> 12)
        ld b,a
        bit 7,a
        jr z,vq1
        neg
vq1:    ld c,40h
        call MAGC
vq2:    bit 7,b
        call z,NEGHL
        ld de,(TSY)
        add hl,de
        pop bc
        ret
VPROJD: push bc                     ; la meme sans relire (titre : l'echelle change a chaque point)
        ld b,a
        bit 7,a
        jr z,vq3
        neg
vq3:    ld c,40h
        call mc8
        jr vq2

; A = |valeur|, C = 0 (u, echelle TSC) ou 40h (v, echelle TSV) -> HL = (|valeur| * echelle) >> 12.
; Une figure repete les memes ecarts : chaque produit est garde dans PCACHE avec le numero de la figure (GEN).
MAGC:   cp 64
        jr nc,mc8
        or c
        ld l,a
        ld h,HIGH(PCACHE)
        ld a,(GEN)
        cp (hl)
        jr nz,mc5
        set 7,l
        ld a,(hl)
        inc h
        ld h,(hl)
        ld l,a
        ret
mc5:    ld (hl),a
        push hl
        ld a,l
        and 3Fh
        call mc8
        ex de,hl
        pop hl
        set 7,l
        ld (hl),e
        inc h
        ld (hl),d
        ex de,hl
        ret
mc8:    ld de,(TSC)
        bit 6,c
        jr z,mc7
        ld de,(TSV)
mc7:    call MUL16X8
        ld l,h
        ld h,c
        srl h
        rr l
        srl h
        rr l
        srl h
        rr l
        srl h
        rr l
        ret
CLRGEN: ld hl,PCACHE                ; aucun produit garde (le numero 0 ne sert jamais)
        xor a
cg1:    ld (hl),a
        inc l
        jp p,cg1
        inc a
        ld (GEN),a
        ret

PROJ16: ld a,d                      ; DE = x, BC = sc -> HL = 64 + signe(x) * min(4096, (|x| * sc) >> 12)
        push af
        bit 7,d
        call nz,NEGDE
        call MUL16
        ld b,4
pj1:    srl d
        rr e
        rr h
        djnz pj1
        ld l,h
        ld h,e
        ld a,d
        or a
        jr nz,pj0
        bit 7,h
        jr z,pj2
pj0:    ld hl,1000h
pj2:    pop af
        bit 7,a
        call nz,NEGHL
        ld de,64
        add hl,de
        ret

CLAMP7: bit 7,h                     ; A = HL borne a 0..127
        jr nz,cm0
        ld a,h
        or a
        jr nz,cm1
        ld a,l
        cp 128
        ret c
cm1:    ld a,127
        ret
cm0:    xor a
        ret

; ------------------------------------------------------------------------------------- un trait
; TRAIT : de (LX0, LY0) a (LX1, LY1), mots signes ; points hors de la vue ignores (lignes 0 a VMAX - 1).
; LMODE : bit 0 cache par les murs (profondeur LZS contre ZL / ZH), bit 1 pointilles.
MASQUES:
        db 80h,40h,20h,10h,08h,04h,02h,01h
DIR8:   db 1,0, 1,1, 0,1, -1,1, -1,0, -1,-1, 0,-1, 1,-1
