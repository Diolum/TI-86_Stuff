; ================================================================ moteur de rendu (BSP, murs)
PNOEUD: ld l,a                      ; IX = NOEUDS + 5 * A
        ld h,0
        ld e,l
        ld d,h
        add hl,hl
        add hl,hl
        add hl,de
        ld de,NOEUDS
        add hl,de
        push hl
        pop ix
        ret

COTE:   ld a,(ix+0)                 ; retenue : le joueur est du cote arriere de la partition
        ld e,(ix+1)
        ld d,(ix+2)
        ld hl,(PY)
        bit 1,a
        jr z,ct1
        ld hl,(PX)
ct1:    cp 1
        jr z,ct2
        cp 2
        jr z,ct2
        ex de,hl                    ; types 0 et 3 : arriere si valeur > c
        or a
        sbc hl,de
        ret
ct2:    or a                        ; types 1 et 2 : arriere si valeur < c
        sbc hl,de
        ret

; ------------------------------------------------------------------------------------- rendu BSP
RENDU:  ld a,(LOWD)                 ; detail : 0 haut, 1 bas, 2 automatique (bas tant que le joueur bouge ou tourne)
        cp 2
        jr nz,rd1
        ld hl,(PX)
        ld de,(AVX)
        or a
        sbc hl,de
        jr nz,rd0
        ld hl,(PY)
        ld de,(AVY)
        or a
        sbc hl,de
        jr nz,rd0
        ld a,(ANG)
        ld hl,AVA
        sub (hl)
        jr z,rd1
rd0:    ld a,1
rd1:    ld (LOWE),a
        ld hl,(PX)
        ld (AVX),hl
        ld hl,(PY)
        ld (AVY),hl
        ld a,(ANG)
        ld (AVA),a
        ld hl,CTOP
        ld b,128
re1:    ld (hl),0
        inc hl
        djnz re1
        ld b,128
re2:    ld (hl),VUE-1
        inc hl
        djnz re2
        ld a,128
        ld hl,LOWE                  ; bas detail : 64 paires de colonnes
        bit 0,(hl)
        jr z,re0
        ld a,64
re0:    ld (OPEN),a
        ld a,(STAMP)
        inc a
        jr nz,re3
        inc a
re3:    ld (STAMP),a
        ld a,(ANG)
        add a,64
        call SINUS
        ld (COSV),a
        ld a,(ANG)
        call SINUS
        ld (SINV),a
        call TABLES
        call VISIBLES
        ld a,(ZON)                  ; profondeur des colonnes : 0 = rien devant (tres loin)
        or a
        jr z,re4
        ld hl,ZL
        xor a
        ld b,a
re2z:   ld (hl),a
        inc hl
        djnz re2z
re4:    ld a,(RACINE)

NOEUD:  ld b,a
        ld a,(OPEN)
        or a
        ret z
        ld a,b
        bit 7,a
        jp nz,FEUILLE
        call PNOEUD
        call COTE                   ; retenue : joueur du cote arriere ; Z : sur la partition
        ld a,(ix+3)
        ld b,(ix+4)
        jr nc,nd1
        ld c,a
        ld a,b
        ld b,c
nd1:    jr z,nd3                    ; A = cote du joueur, B = cote loin
        push af
        push bc
        call LOINQ
        pop bc
        jr nc,nd2
        pop af                      ; le cote loin est hors du champ : il n'est pas parcouru
        jp NOEUD
nd2:    pop af
nd3:    push bc
        call NOEUD
        pop bc
        ld a,b
        jp NOEUD

VISIBLES:                           ; choses et boules dans le repere de la camera (TCAM) ; ZON : l'une est devant
        xor a
        ld (ZON),a
        ld hl,TCAM
        ld (TCP),hl
        ld ix,TH
        ld a,(NCHOSES)
        ld b,a
vi1:    push bc
        ld l,(ix+2)
        ld h,(ix+3)
        ld e,(ix+4)
        ld d,(ix+5)
        ld a,(ix+0)
        or a
        call nz,CAMCH
        call z,TCPSUIV
        ld de,16
        add ix,de
        pop bc
        djnz vi1
        ld ix,BOUL
        ld b,NBOUL
vi3:    push bc
        ld l,(ix+1)
        ld h,(ix+2)
        ld e,(ix+3)
        ld d,(ix+4)
        ld a,(ix+0)
        or a
        call nz,CAMCH
        call z,TCPSUIV
        ld de,8
        add ix,de
        pop bc
        djnz vi3
        ret

TCPSUIV:
        ld hl,(TCP)
        inc hl
        inc hl
        inc hl
        inc hl
        ld (TCP),hl
        ret

CAMCH:  push de                     ; HL, DE = position -> (TCP) : z, x ; TCP avance de 4 ; NZ au retour
        ld de,(PX)
        or a
        sbc hl,de
        ld (DXV),hl
        pop hl
        ld de,(PY)
        or a
        sbc hl,de
        ld (DYV),hl
        ld a,(ANG)                  ; derriere le joueur a coup sur (le champ tient dans un demi-plan le long d'un axe) :
        add a,32                    ; pas de calcul, z = 0
        rlca
        rlca
        ld c,a
        bit 0,c
        jr nz,cc1
        ld hl,(DXV)
cc1:    bit 1,c
        call nz,NEGHL
        ld de,70
        add hl,de
        bit 7,h
        jr z,cc2
        ld hl,(TCP)
        xor a
        ld (hl),a
        inc hl
        ld (hl),a
        inc hl
        inc hl
        inc hl
        ld (TCP),hl
        jr cc9
cc2:    call CAMXZ
        ex de,hl
        ld hl,(TCP)
        ld bc,(ZT)
        ld (hl),c
        inc hl
        ld (hl),b
        inc hl
        ld (hl),e
        inc hl
        ld (hl),d
        inc hl
        ld (TCP),hl
        ld hl,(ZT)                  ; devant (z >= 24) et dans le champ (|x| <= z + 48) ?
        push de
        ld de,24
        call LT16
        pop de
        or a
        jr nz,cc9
        ex de,hl
        call ABSHL
        ex de,hl
        ld hl,(ZT)
        ld bc,48
        add hl,bc
        or a
        sbc hl,de
        jr c,cc9
        ld a,1
        ld (ZON),a
cc9:    or 1                        ; NZ : pas de TCPSUIV ensuite
        ret

LOINQ:  ld e,(ix+1)                 ; retenue : le demi-plan au-dela de la partition IX est hors du champ (90 degres)
        ld d,(ix+2)
        ld a,(ix+0)
        bit 1,a
        ld hl,(PY)                  ; horizontale : nord (0) ou sud (128)
        ld c,0
        ld b,128
        jr z,lq1
        ld hl,(PX)                  ; verticale : est (192) ou ouest (64)
        ld c,192
        ld b,64
lq1:    or a
        sbc hl,de
        ld a,b
        jr nc,lq2
        ld a,c
lq2:    ld b,a                      ; directions du demi-plan : (L, L + 128) ; champ : ANG - 32 a ANG + 32
        ld a,(ANG)
        sub b
        sub 160
        cp 65
        ret

FEUILLE:
        and 7Fh
        ld l,a
        ld h,0
        ld e,l
        ld d,h
        add hl,hl
        add hl,de
        ld de,FEUILLES
        add hl,de
        ld a,(hl)
        inc hl
        ld b,(hl)
fe1:    push af
        push bc
        call SEG
        pop bc
        pop af
        inc a
        djnz fe1
        jp LATCH                    ; les appuis brefs sont vus pendant le rendu

SINUS:  ld l,a
        ld h,HIGH(SINT)
        ld a,(hl)
        ret

; ------------------------------------------------------------------------------------- sommet dans le repere de la camera
VCAM:   ld (VIDX),a                 ; A = sommet -> HL = entree du cache (+1 : x, +3 : z)
        ld l,a
        ld h,0
        ld e,l
        ld d,h
        add hl,hl
        add hl,hl
        add hl,de
        ld de,VC
        add hl,de
        ld a,(STAMP)
        cp (hl)
        ret z
        ld (hl),a
        push hl
        ld a,(VIDX)                 ; coordonnees du sommet en seiziemes : kx, ky
        add a,a
        ld l,a
        ld h,HIGH(SOMK)
        ld b,(hl)
        inc l
        ld c,(hl)
        push bc
        ld l,b                      ; z = (cos x + sin y - KZ) >> 7 : deux lectures de tables sur 24 bits
        ld h,HIGH(TK)
        ld e,c
        set 7,e
        ld d,h
        ld a,(de)
        add a,(hl)
        ld c,a
        inc h
        inc d
        ld a,(de)
        adc a,(hl)
        ld b,a
        inc h
        inc d
        ld a,(de)
        adc a,(hl)
        ld e,a
        ld a,c
vkz0:   sub 0
        ld c,a
        ld a,b
vkz1:   sbc a,0
        ld b,a
        ld a,e
vkz2:   sbc a,0
        rl c
        rl b
        rla
        ld h,a
        ld l,b
        ld (ZT),hl
        pop bc
        ld e,b                      ; x = (sin x - cos y - KX) >> 7
        set 7,e
        ld d,HIGH(TK)
        ld l,c
        ld h,d
        ld a,(de)
        sub (hl)
        ld c,a
        inc h
        inc d
        ld a,(de)
        sbc a,(hl)
        ld b,a
        inc h
        inc d
        ld a,(de)
        sbc a,(hl)
        ld e,a
        ld a,c
vkx0:   sub 0
        ld c,a
        ld a,b
vkx1:   sbc a,0
        ld b,a
        ld a,e
vkx2:   sbc a,0
        rl c
        rl b
        rla
        ld d,a
        ld e,b                      ; DE = x
        pop hl
        push hl
        inc hl
        ld (hl),e
        inc hl
        ld (hl),d
        inc hl
        ld de,(ZT)
        ld (hl),e
        inc hl
        ld (hl),d
        pop hl
        ret

; ------------------------------------------------------------------------------------- face avant ?
DOS:    ld a,(hl)                   ; HL = segment ; retenue : le joueur voit la face avant (produit vectoriel < 0)
        inc hl
        inc hl
        inc hl
        inc hl
        ld c,(hl)                   ; bits 2-3 : sdx + 1, bits 4-5 : sdy + 1
        ld l,a
        ld h,0
        add hl,hl
        add hl,hl
        ld de,SOMMETS
        add hl,de                   ; x1, y1
        ld a,c
        and 3Ch
        ld b,a
        cp 18h                      ; mur le long de x : une seule comparaison en y
        jr z,dsy
        cp 10h
        jr z,dsy
        cp 24h                      ; mur le long de y : une seule comparaison en x
        jr z,dsx
        cp 04h
        jr nz,dsg
dsx:    ld e,(hl)
        inc hl
        ld d,(hl)
        ld hl,(PX)
        bit 5,b
        jr z,dsc                    ; sdy = -1 : px - x1 < 0
        jr dsr                      ; sdy = 1 : x1 - px < 0
dsy:    inc hl
        inc hl
        ld e,(hl)
        inc hl
        ld d,(hl)
        ld hl,(PY)
        bit 3,b
        jr nz,dsc                   ; sdx = 1 : py - y1 < 0
dsr:    ex de,hl                    ; sdx = -1 : y1 - py < 0
dsc:    or a
        sbc hl,de
        ld a,h
        rla
        ret
dsg:    ld e,(hl)                   ; mur en biais
        inc hl
        ld d,(hl)
        inc hl
        push hl
        ld hl,(PX)
        or a
        sbc hl,de
        ld (DXV),hl                 ; px - x1
        pop hl
        ld e,(hl)
        inc hl
        ld d,(hl)
        ld hl,(PY)
        or a
        sbc hl,de
        ld (DYV),hl                 ; py - y1
        ld hl,0
        ld a,c
        and 0Ch
        cp 08h
        jr nz,ds1
        ld de,(DYV)                 ; sdx = 1 : + (py - y1)
        add hl,de
ds1:    cp 00h
        jr nz,ds2
        ld de,(DYV)                 ; sdx = -1
        or a
        sbc hl,de
ds2:    ld a,c
        and 30h
        cp 20h
        jr nz,ds3
        ld de,(DXV)                 ; sdy = 1 : - (px - x1)
        or a
        sbc hl,de
ds3:    cp 00h
        jr nz,ds4
        ld de,(DXV)                 ; sdy = -1
        add hl,de
ds4:    ld a,h
        rla                         ; retenue = signe
        ret

; ------------------------------------------------------------------------------------- un segment
SEG:    ld (SIDX),a
        ld l,a
        ld h,0
        ld e,l
        ld d,h
        add hl,hl
        add hl,hl
        add hl,de
        ld de,SEGMENTS
        add hl,de
        ld (SPTR),hl
        call DOS                    ; vu de dos : rien a faire
        ret nc
        ld hl,(SPTR)
        ld a,(hl)
        call VCAM
        inc hl
        ld de,X1
        ld bc,4
        ldir
        ld hl,(SPTR)
        inc hl
        ld a,(hl)
        call VCAM
        inc hl
        ld de,X2
        ld bc,4
        ldir
        ld hl,(SPTR)
        ld de,4
        add hl,de
        ld a,(hl)
        ld b,a
        and 1
        ld (R1),a
        ld a,b
        and 2
        ld (R2),a
        ld hl,(Z1)                  ; codes des extremites : toutes deux hors du champ du meme cote, rien a faire ;
        ld de,(X1)                  ; toutes deux dedans, rien a couper
        call CODEP
        ld b,a
        ld hl,(Z2)
        ld de,(X2)
        call CODEP
        ld c,a
        and b
        ret nz
        ld a,c
        or b
        jr z,sg2
        xor a                       ; plan proche, bord gauche, bord droit
        call PLAN
        ret c
        ld a,1
        call PLAN
        ret c
        ld a,2
        call PLAN
        ret c
        ld hl,(Z1)                  ; z >= 8
        ld de,NEAR
        call LT16
        or a
        jr z,sg1
        ld (Z1),de
sg1:    ld hl,(Z2)
        ld de,NEAR
        call LT16
        or a
        jr z,sg2
        ld (Z2),de
sg2:    ld de,(Z1)
        call ECHELLE
        ld (SC1),hl
        ld de,(Z2)
        call ECHELLE
        ld (SC2),hl
        ld de,(X1)
        ld bc,(SC1)
        call PROJX
        ld (SX1),a
        ld de,(X2)
        ld bc,(SC2)
        call PROJX
        ld (SX2),a
        ld b,a
        ld a,(SX1)
        ld c,a
        ld a,b
        sub c
        ret z
        ret c
        ld hl,LOWE                  ; bas detail : une colonne sur deux
        bit 0,(hl)
        jr z,sgn1
        srl a
sgn1:   ld (NN),a
        ld a,(SX2)                  ; colonnes encore ouvertes : premiere (X0) et derniere + 1 (XE)
        ld c,a
        ld a,(SX1)
        ld l,a
        ld h,CTOPH
sc1:    ld a,l
        cp c
        ret nc                      ; tout le segment est deja cache
        ld b,(hl)
        set 7,l
        ld a,(hl)
        res 7,l
        cp b
        jr nc,sc2
        inc l
        jr sc1
sc2:    ld a,l
        ld (X0),a
        ld a,c
        dec a
        ld l,a
sc3:    ld b,(hl)
        set 7,l
        ld a,(hl)
        res 7,l
        cp b
        jr nc,sc4
        dec l
        jr sc3
sc4:    ld a,l
        inc a
        ld (XE),a
        call VU                     ; pour la carte
        ld hl,(SC1)                 ; echelle verticale : sc - sc/4
        call TROISQ
        ld (SV1),hl
        ld hl,(SC2)
        call TROISQ
        ld (SV2),hl
        ld a,(ZON)                  ; profondeur sc/4 de colonne en colonne (objets caches par les murs)
        or a
        call nz,PROFZ
        ld hl,(SPTR)
        inc hl
        inc hl
        ld a,(hl)
        call SECTH
        ld (FSOL),de
        ld (FPLA),bc
        ld hl,(SPTR)
        inc hl
        inc hl
        inc hl
        ld a,(hl)
        ld (BACK),a
        cp 0FFh
        jr z,sg5
        call SECTH
        ld (BSOL),de
        ld (BPLA),bc
        ld hl,(BPLA)
        ld de,(FPLA)
        call LT16
        ld (UPPER),a
        ld hl,(FSOL)
        ld de,(BSOL)
        call LT16
        ld (LOWER),a
        ld a,4
        jr sg6
sg5:    ld a,2
sg6:    ld (NLIG),a
        xor a
        ld (HORSB),a
        ld ix,LIG
        ld hl,(FPLA)
        call LIGNEY
        ld ix,LIG+6
        ld hl,(FSOL)
        call LIGNEY
        ld a,(NLIG)
        cp 4
        jr nz,sg7
        ld a,(UPPER)
        or a
        jr z,sg8
        ld ix,LIG+12
        ld hl,(BPLA)
        call LIGNEY
sg8:    ld a,(LOWER)
        or a
        jr z,sg7
        ld ix,LIG+18
        ld hl,(BSOL)
        call LIGNEY
sg7:    ld a,(HORSB)                ; les lignes du mur tiennent sur 8 bits : boucles rapides
        ld (FASTN),a
        xor a                       ; face de porte vue de la piece : traits horizontaux qui montent avec elle
        ld (NBAR),a
        ld (PORTF),a
        ld a,(NLIG)
        cp 4
        jr nz,sg9
        ld a,(UPPER)
        or a
        jr z,sg9
        ld hl,(SPTR)
        ld de,4
        add hl,de
        ld a,(hl)
        and 0C0h
        jr z,sg9
        cp 0C0h                     ; passage secret : comme un mur
        jr z,sg9
        ld c,1
        ld b,a
        ld a,c
        ld (PORTF),a
        ld a,b
        ld c,48
        cp 40h
        jr z,sgb1
        ld c,24                     ; porte rouge : traits serres
sgb1:   ld hl,(BPLA)
        ld ix,LIG+24
sgb2:   ld e,c
        ld d,0
        add hl,de
        push hl
        ld de,(FPLA)
        or a
        sbc hl,de
        pop hl
        jr nc,sgb3
        push hl
        push bc
        call LIGNEY
        pop bc
        pop hl
        ld de,6
        add ix,de
        ld a,(NBAR)
        inc a
        ld (NBAR),a
        cp 8
        jr c,sgb2
sgb3:   ld a,(NBAR)
        add a,4
        ld (NLIG),a
sg9:    ld a,(X0)                   ; accumulateurs amenes a la premiere colonne ouverte
        ld b,a
        ld a,(SX1)
        ld c,a
        ld a,b
        sub c
        jr z,sgn3
        ld hl,LOWE
        bit 0,(hl)
        jr z,sgn2
        srl a
sgn2:   call AVANCE
sgn3:
        ld a,0FFh                   ; colonnes des montants (vrais coins)
        ld (BX1),a
        ld (BX2),a
        ld (BXM),a
        ld a,(PORTF)                ; face de porte : un montant au milieu (porte a deux battants)
        or a
        call nz,MILIEU
        ld a,(R1)
        or a
        jr z,bx1
        ld a,(SX1)
        ld (BX1),a
bx1:    ld a,(R2)
        or a
        jr z,bx2
        ld a,(SX2)
        dec a
        ld hl,LOWE
        bit 0,(hl)
        jr z,sgn5
        dec a
sgn5:   ld (BX2),a
bx2:    ld a,(X0)
        ld (CX),a
        ld e,a
        srl e
        srl e
        srl e
        ld d,0
        ld hl,BUF
        add hl,de
        ld (CBASE),hl
        ld a,(CX)
        and 7
        ld e,a
        ld d,0
        ld hl,MASQUES
        add hl,de
        ld a,(hl)
        ld hl,LOWE                  ; bas detail : deux points de large
        bit 0,(hl)
        jr z,sgn4
        ld c,a
        rrca
        or c
sgn4:   ld (CMASK),a
        ld a,(LOWE)                 ; bas detail : les memes boucles, une colonne sur deux (copie rangee dans la page)
        or a
        jp nz,SEGFIN_B
; Tout ce qui suit, jusqu'a la marque de fin, existe en deux exemplaires fabriques par build.py : les lignes marquees
; H ne sont que dans le premier (toutes les colonnes), les lignes marquees L que dans le second (colonnes paires,
; chaque point large de deux, etiquettes suivies de _B).
;@@BOUCLES
SEGFIN: call PREPARE
        ld a,(BACK)
        cp 0FFh
        jp nz,CD2
        ld a,(FASTN)
        or a
        jp z,CP3E

; ------------------------------------------------------------------------------------- colonnes d'un mur plein
; Accumulateurs ecrits dans les instructions (POSE, moins un pas) : chaque colonne commence par les avancer, ce qui
; donne aussitot y. Les y sont bornes a -1..56 (Y' = y + 1 de 0 a 57) : les points, les montants et le
; retrecissement des colonnes donnent exactement le meme resultat qu'avec les y entiers.
CP2:
pzj:  jr pzf                    ; (00 00 : profondeur suivie)
pz:  ld hl,0
        ld de,0
        add hl,de
        ld (pz+1),hl
        ld a,0
        adc a,0
        ld (pz+11),a
pzf:
p0:  ld hl,0                     ; accumulateur (bas)
        ld de,0                     ; pas (bas)
        add hl,de
        ld (p0+1),hl
        ld a,0                      ; accumulateur (haut)
        adc a,0                     ; pas (haut)
        ld (p0+11),a
        or a                        ; H = y bas, A = y haut -> Y' = y + 1 borne a 0..57
        jp nz,p0h
        ld a,h
        cp 57
        jp nc,p0g
        inc a
p0s:  ld (YC),a
p1:  ld hl,0                     ; accumulateur (bas)
        ld de,0                     ; pas (bas)
        add hl,de
        ld (p1+1),hl
        ld a,0                      ; accumulateur (haut)
        adc a,0                     ; pas (haut)
        ld (p1+11),a
        or a                        ; H = y bas, A = y haut -> Y' = y + 1 borne a 0..57
        jp nz,p1h
        ld a,h
        cp 57
        jp nc,p1g
        inc a
p1s:  ld (YF),a
        ld a,(CX)                   ; colonne : t (C), b (BB), w = b - t (B)
        ld l,a
        ld h,CTOPH
        ld c,(hl)
        set 7,l
        ld a,(hl)
        ld (BB),a
        sub c
        jp c,CP2C
        ld b,a
        ld a,(YC)               ; point si t <= y <= b
        dec a
        sub c
        cp b
        jr z,pq0a
        jr nc,pq0b
pq0a:  add a,c
        ld l,a
        ld h,TYP
        ld e,(hl)
        set 6,l
        ld d,(hl)
        ld hl,(CBASE)
        add hl,de
        ld a,(CMASK)
        or (hl)
        ld (hl),a
pq0b:
        ld a,(YF)               ; point si t <= y <= b
        dec a
        sub c
        cp b
        jr z,pq1a
        jr nc,pq1b
pq1a:  add a,c
        ld l,a
        ld h,TYP
        ld e,(hl)
        set 6,l
        ld d,(hl)
        ld hl,(CBASE)
        add hl,de
        ld a,(CMASK)
        or (hl)
        ld (hl),a
pq1b:
        ld a,(CX)                   ; montant dans cette colonne ? (prochain de la liste)
kbc:    cp 0FFh
        call z,KBORD
        ld hl,OPEN                  ; colonne fermee, avec la profondeur du mur
        dec (hl)
        ld a,(CX)
        ld l,a
        ld h,CTOPH
        ld (hl),VUE
        set 7,l
        ld (hl),0
        inc l ;@L
        ld (hl),0 ;@L
        res 7,l ;@L
        ld (hl),VUE ;@L
pzk:  jr pzkf                    ; (00 00 : profondeur suivie)
        ld h,ZLH ;@H
        ld a,(pz+11) ;@H
        ld (hl),a ;@H
        res 7,l ;@H
        ld a,(pz+2) ;@H
        ld (hl),a ;@H
        ld h,ZLH ;@L
        ld a,(pz+2) ;@L
        ld (hl),a ;@L
        dec l ;@L
        ld (hl),a ;@L
        set 7,l ;@L
        ld a,(pz+11) ;@L
        ld (hl),a ;@L
        inc l ;@L
        ld (hl),a ;@L
pzkf:
CP2N:
        ld hl,CMASK                 ; colonne suivante
        rrc (hl)
        rrc (hl) ;@L
        jr nc,kn1
        ld hl,(CBASE)
        inc hl
        ld (CBASE),hl
kn1:  ld hl,CX
        inc (hl)
        inc (hl) ;@L
        ld a,(hl)
knx:  cp 0                        ; (XE)
        jp c,CP2
        ret
p0h:  rla                         ; y < 0 : Y' = 0 ; y > 255 : Y' = 57
        ld a,0
        jp c,p0s
p0g:  ld a,57
        jp p0s
p1h:  rla                         ; y < 0 : Y' = 0 ; y > 255 : Y' = 57
        ld a,0
        jp c,p1s
p1g:  ld a,57
        jp p1s
CP2C:   ld a,(kbc+1)                ; colonne deja fermee : le montant qui y tombe est passe
        ld hl,CX
        cp (hl)
        call z,MSUIV
        jp CP2N
KBORD:  ld a,(YC)
        ld d,a
        ld a,(YF)
        ld e,a
        call VL8
        jp MSUIV

; ------------------------------------------------------------------------------------- colonnes d'un mur plein, boucle rapide
; Quand toutes les lignes du segment restent entre -128 et 127, leurs accumulateurs tiennent sur 16 bits (y dans
; l'octet haut) et vivent dans les registres de rechange : HL' le plafond, DE' le sol. E = colonne, D = masque,
; BC = octet de la colonne en ligne 0. Memes points, memes montants et memes colonnes fermees que CP2.
CP3E:   ld a,(CX)
        ld e,a
        ld a,(CMASK)
        ld d,a
        ld bc,(CBASE)
CP3:    exx
c3a:    ld bc,0                     ; pas du plafond
        add hl,bc
        ex de,hl
c3b:    ld bc,0                     ; pas du sol
        add hl,bc
        ex de,hl
        exx
        ld h,CTOPH                  ; colonne encore ouverte ?
        ld l,e
        ld a,(hl)
        set 7,l
        cp (hl)
        jr z,c3o
        jp nc,c3c
c3o:    exx
        ld a,h                      ; plafond : point si t <= y <= b
        exx
        cp (hl)
        jr z,c3p
        jr nc,c3q
        res 7,l
        cp (hl)
        jr c,c3q
c3p:    ld l,a
        ld h,TYP
        ld a,(hl)
        set 6,l
        ld h,(hl)
        ld l,a
        add hl,bc
        ld a,(hl)
        or d
        ld (hl),a
c3q:    exx
        ld a,d                      ; sol
        exx
        ld h,CTOPH
        ld l,e
        cp (hl)
        jr c,c3s
        set 7,l
        cp (hl)
        jr z,c3r
        jr nc,c3s
c3r:    ld l,a
        ld h,TYP
        ld a,(hl)
        set 6,l
        ld h,(hl)
        ld l,a
        add hl,bc
        ld a,(hl)
        or d
        ld (hl),a
c3s:    ld a,e                      ; montant dans cette colonne ? (prochain de la liste)
kc3:    cp 0FFh
        call z,KBORD3
        ld hl,OPEN                  ; colonne fermee, avec la profondeur du mur
        dec (hl)
        ld h,CTOPH
        ld l,e
        ld (hl),VUE
        set 7,l
        ld (hl),0
        inc l ;@L
        ld (hl),0 ;@L
        res 7,l ;@L
        ld (hl),VUE ;@L
c3k:    jr c3n                      ; (00 00 : profondeur suivie)
        ld h,ZLH ;@H
        ld a,(c3z+15) ;@H
        ld (hl),a ;@H
        res 7,l ;@H
        ld a,(c3z+8) ;@H
        ld (hl),a ;@H
        ld h,ZLH ;@L
        ld a,(c3z+8) ;@L
        ld (hl),a ;@L
        dec l ;@L
        ld (hl),a ;@L
        set 7,l ;@L
        ld a,(c3z+15) ;@L
        ld (hl),a ;@L
        inc l ;@L
        ld (hl),a ;@L
c3n:
c3zj:   jr c3zf                     ; (00 00 : profondeur suivie)
c3z:    ld a,0                      ; profondeur += pas (24 bits, dans A seul)
        add a,0
        ld (c3z+1),a
        ld a,0
        adc a,0
        ld (c3z+8),a
        ld a,0
        adc a,0
        ld (c3z+15),a
c3zf:   rrc d                       ; colonne suivante
        rrc d ;@L
        jr nc,c3m
        inc bc
c3m:    inc e
        inc e ;@L
        ld a,e
c3x:    cp 0                        ; (XE)
        jp c,CP3
        ret
c3c:    ld a,(kc3+1)                ; colonne deja fermee : le montant qui y tombe est passe
        cp e
        call z,MSUIV3
        jr c3n
KBORD3: ld a,d                      ; montant du plafond au sol, par VL8 (qui lit CX, CMASK et CBASE)
        ld (CMASK),a
        ld (CBASE),bc
        push de
        push bc
        ld h,CTOPH
        ld l,e
        ld c,(hl)
        set 7,l
        ld a,(hl)
        sub c
        ld b,a
        exx
        ld a,h
        exx
        call Y8P
        ld h,a
        exx
        ld a,d
        exx
        call Y8P
        ld e,a
        ld d,h
        call VL8
        pop bc
        pop de
MSUIV3: ld a,e
        ld (CX),a
        jp MSUIV
; Ouverture : les memes accumulateurs sur 16 bits, puis la suite de CD2.
CD3:    exx
e0:     ld bc,0                     ; pas du plafond
        add hl,bc
        ld a,h
        ex af,af'
        ex de,hl
e1:     ld bc,0                     ; pas du sol
        add hl,bc
        ld a,h
        ex de,hl
        exx
        inc a
        cp 58
        call nc,Y8Q
        ld (YF),a
        ex af,af'
        inc a
        cp 58
        call nc,Y8Q
        ld (YC),a
e2j:    jr e2f                      ; (00 00 : mur du haut)
e2:     ld hl,0
        ld de,0
        add hl,de
        ld (e2+1),hl
        ld a,h
        inc a
        cp 58
        call nc,Y8Q
        ld (YBC),a
e2f:
e3j:    jr e3f                      ; (00 00 : mur du bas)
e3:     ld hl,0
        ld de,0
        add hl,de
        ld (e3+1),hl
        ld a,h
        inc a
        cp 58
        call nc,Y8Q
        ld (YBF),a
e3f:    jp d3f

; ------------------------------------------------------------------------------------- colonnes d'une ouverture
CD2:
dzj:  jr dzf                    ; (00 00 : profondeur suivie)
dz:  ld hl,0
        ld de,0
        add hl,de
        ld (dz+1),hl
        ld a,0
        adc a,0
        ld (dz+11),a
dzf:
dfj:    jp d0                       ; (ou CD3 : accumulateurs sur 16 bits)
d0:  ld hl,0                     ; accumulateur (bas)
        ld de,0                     ; pas (bas)
        add hl,de
        ld (d0+1),hl
        ld a,0                      ; accumulateur (haut)
        adc a,0                     ; pas (haut)
        ld (d0+11),a
        or a                        ; H = y bas, A = y haut -> Y' = y + 1 borne a 0..57
        jp nz,d0h
        ld a,h
        cp 57
        jp nc,d0g
        inc a
d0s:  ld (YC),a
d1:  ld hl,0                     ; accumulateur (bas)
        ld de,0                     ; pas (bas)
        add hl,de
        ld (d1+1),hl
        ld a,0                      ; accumulateur (haut)
        adc a,0                     ; pas (haut)
        ld (d1+11),a
        or a                        ; H = y bas, A = y haut -> Y' = y + 1 borne a 0..57
        jp nz,d1h
        ld a,h
        cp 57
        jp nc,d1g
        inc a
d1s:  ld (YF),a
d2j:    jr d2f                      ; (00 00 : mur du haut)
d2:  ld hl,0                     ; accumulateur (bas)
        ld de,0                     ; pas (bas)
        add hl,de
        ld (d2+1),hl
        ld a,0                      ; accumulateur (haut)
        adc a,0                     ; pas (haut)
        ld (d2+11),a
        or a                        ; H = y bas, A = y haut -> Y' = y + 1 borne a 0..57
        jp nz,d2h
        ld a,h
        cp 57
        jp nc,d2g
        inc a
d2s:  ld (YBC),a
d2f:
d3j:    jr d3f                      ; (00 00 : mur du bas)
d3:  ld hl,0                     ; accumulateur (bas)
        ld de,0                     ; pas (bas)
        add hl,de
        ld (d3+1),hl
        ld a,0                      ; accumulateur (haut)
        adc a,0                     ; pas (haut)
        ld (d3+11),a
        or a                        ; H = y bas, A = y haut -> Y' = y + 1 borne a 0..57
        jp nz,d3h
        ld a,h
        cp 57
        jp nc,d3g
        inc a
d3s:  ld (YBF),a
d3f:
        ld a,(CX)                   ; colonne : t (C), b (BB), w = b - t (B)
        ld l,a
        ld h,CTOPH
        ld c,(hl)
        set 7,l
        ld a,(hl)
        ld (BB),a
        sub c
        jp c,CD2C
        ld b,a
        ld a,(CX)                   ; montant dans cette colonne ?
jbc:    cp 0FFh
        call z,JBORD
duj:    jr duf                      ; mur du haut : points, traits de porte
        ld a,(YC)               ; point si t <= y <= b
        dec a
        sub c
        cp b
        jr z,dq0a
        jr nc,dq0b
dq0a:  add a,c
        ld l,a
        ld h,TYP
        ld e,(hl)
        set 6,l
        ld d,(hl)
        ld hl,(CBASE)
        add hl,de
        ld a,(CMASK)
        or (hl)
        ld (hl),a
dq0b:
        ld a,(YBC)               ; point si t <= y <= b
        dec a
        sub c
        cp b
        jr z,dq1a
        jr nc,dq1b
dq1a:  add a,c
        ld l,a
        ld h,TYP
        ld e,(hl)
        set 6,l
        ld d,(hl)
        ld hl,(CBASE)
        add hl,de
        ld a,(CMASK)
        or (hl)
        ld (hl),a
dq1b:
dbj:    jr dbf                      ; (00 00 : traits de porte)
        push bc
        ld a,c
        ld (TT),a
        ld a,(NBAR)
        ld b,a
        ld ix,LIG+24
dbt:    push bc
        ld l,(ix+1)
        ld h,(ix+2)
        call PT
        pop bc
        ld de,6
        add ix,de
        djnz dbt
        pop bc
dbf:
duf:
dlj:    jr dlf                      ; mur du bas : points
        ld a,(YBF)               ; point si t <= y <= b
        dec a
        sub c
        cp b
        jr z,dq2a
        jr nc,dq2b
dq2a:  add a,c
        ld l,a
        ld h,TYP
        ld e,(hl)
        set 6,l
        ld d,(hl)
        ld hl,(CBASE)
        add hl,de
        ld a,(CMASK)
        or (hl)
        ld (hl),a
dq2b:
        ld a,(YF)               ; point si t <= y <= b
        dec a
        sub c
        cp b
        jr z,dq3a
        jr nc,dq3b
dq3a:  add a,c
        ld l,a
        ld h,TYP
        ld e,(hl)
        set 6,l
        ld d,(hl)
        ld hl,(CBASE)
        add hl,de
        ld a,(CMASK)
        or (hl)
        ld (hl),a
dq3b:
dlf:    ld a,(YC)                   ; t' = max(t, YC, YBC)
dnuj:   jr dnu                      ; (00 00 : avec YBC)
        ld hl,YBC
        cp (hl)
        jr nc,dnu
        ld a,(hl)
dnu:    cp c
        jr c,dnu2
        ld c,a
dnu2:   ld a,(YF)                   ; b' = min(b, min(YF, YBF) - 2)
dnlj:   jr dnl                      ; (00 00 : avec YBF)
        ld hl,YBF
        cp (hl)
        jr c,dnl
        ld a,(hl)
dnl:    sub 2
        jr c,CD2F
        ld hl,BB
        cp (hl)
        jr c,dnl2
        ld a,(hl)
dnl2:   cp c
        jr c,CD2F
        ld e,a
        ld a,(CX)
        ld l,a
        ld h,CTOPH
        ld (hl),c
        set 7,l
        ld (hl),e
        inc l ;@L
        ld (hl),e ;@L
        res 7,l ;@L
        ld (hl),c ;@L
        jr CD2N
CD2F:
        ld hl,OPEN                  ; colonne fermee, avec la profondeur du mur
        dec (hl)
        ld a,(CX)
        ld l,a
        ld h,CTOPH
        ld (hl),VUE
        set 7,l
        ld (hl),0
        inc l ;@L
        ld (hl),0 ;@L
        res 7,l ;@L
        ld (hl),VUE ;@L
dzk:  jr dzkf                    ; (00 00 : profondeur suivie)
        ld h,ZLH ;@H
        ld a,(dz+11) ;@H
        ld (hl),a ;@H
        res 7,l ;@H
        ld a,(dz+2) ;@H
        ld (hl),a ;@H
        ld h,ZLH ;@L
        ld a,(dz+2) ;@L
        ld (hl),a ;@L
        dec l ;@L
        ld (hl),a ;@L
        set 7,l ;@L
        ld a,(dz+11) ;@L
        ld (hl),a ;@L
        inc l ;@L
        ld (hl),a ;@L
dzkf:
CD2N:
dij:    jr dif                      ; (00 00 : traits de porte)
        ld a,(NBAR)
        call INCBAR
dif:
        ld hl,CMASK                 ; colonne suivante
        rrc (hl)
        rrc (hl) ;@L
        jr nc,jn1
        ld hl,(CBASE)
        inc hl
        ld (CBASE),hl
jn1:  ld hl,CX
        inc (hl)
        inc (hl) ;@L
        ld a,(hl)
jnx:  cp 0                        ; (XE)
        jp c,CD2
        ret
d0h:  rla                         ; y < 0 : Y' = 0 ; y > 255 : Y' = 57
        ld a,0
        jp c,d0s
d0g:  ld a,57
        jp d0s
d1h:  rla                         ; y < 0 : Y' = 0 ; y > 255 : Y' = 57
        ld a,0
        jp c,d1s
d1g:  ld a,57
        jp d1s
d2h:  rla                         ; y < 0 : Y' = 0 ; y > 255 : Y' = 57
        ld a,0
        jp c,d2s
d2g:  ld a,57
        jp d2s
d3h:  rla                         ; y < 0 : Y' = 0 ; y > 255 : Y' = 57
        ld a,0
        jp c,d3s
d3g:  ld a,57
        jp d3s
CD2C:   ld a,(jbc+1)
        ld hl,CX
        cp (hl)
        call z,MSUIV
        jp CD2N
JBORD:  ld a,(UPPER)                ; montants : mur du haut, mur du bas
        or a
        jr z,jbo1
        ld a,(YC)
        ld d,a
        ld a,(YBC)
        ld e,a
        call VL8
jbo1:   ld a,(LOWER)
        or a
        jr z,MSUIV
        ld a,(YBF)
        ld d,a
        ld a,(YF)
        ld e,a
        call VL8
MSUIV:  push hl                     ; montant suivant de la liste (sans doublon)
        ld hl,(MLP)
msv1:   inc hl
        ld a,(CX)
        cp (hl)
        jr z,msv1
        ld (MLP),hl
        ld a,(hl)
        ld (kbc+1),a
        ld (jbc+1),a
        ld (kc3+1),a
        pop hl
        ret

; PREPARE : valeurs du segment ecrites dans les boucles (accumulateurs, XE, montants, murs presents)
PREPARE:
        ld a,(XE)
        ld (knx+1),a
        ld (jnx+1),a
        ld (c3x+1),a
        ld a,0FFh
        ld (BXF),a
        ld hl,BX1                   ; montants : BX1, BXM, BX2 en ordre croissant, sans ceux avant X0, puis 0FFh
        ld a,(hl)
        inc hl
        inc hl
        cp (hl)
        jr c,pm1
        ld b,(hl)
        ld (hl),a
        ld a,b
pm1:    dec hl
        cp (hl)
        jr c,pm2
        ld b,(hl)
        ld (hl),a
        ld a,b
pm2:    dec hl
        ld (hl),a                   ; BX1 <= BX2 et BX1 <= BXM
        inc hl
        ld a,(hl)
        inc hl
        cp (hl)
        jr c,pm3
        ld b,(hl)
        ld (hl),a
        dec hl
        ld (hl),b
pm3:    ld hl,BX1-1
        ld a,(X0)
        ld b,a
pm4:    inc hl
        ld a,(hl)
        cp b
        jr c,pm4
        ld (MLP),hl
        ld (kbc+1),a
        ld (jbc+1),a
        ld (kc3+1),a
        ld a,(ZON)                  ; profondeur suivie ?
        ld hl,pzk
        ld b,pzkf-pzk-2
        call SAUT
        ld a,(ZON)
        ld hl,dzk
        ld b,dzkf-dzk-2
        call SAUT
        ld a,(BACK)
        cp 0FFh
        jr nz,pp2
        ld a,(FASTN)
        or a
        jp z,PREP3
        ld ix,ZLIG
        ld hl,pz
        call POSE
        ld a,(ZON)
        ld hl,pzj
        ld b,pzf-pzj-2
        call SAUT
        ld ix,LIG
        ld hl,p0
        call POSE
        ld ix,LIG+6
        ld hl,p1
        jp POSE
pp2:    ld ix,ZLIG
        ld hl,dz
        call POSE
        ld a,(ZON)
        ld hl,dzj
        ld b,dzf-dzj-2
        call SAUT
        ld a,(FASTN)
        or a
        jr z,pq1
        ld hl,d0                    ; accumulateurs sur 24 bits
        ld (dfj+1),hl
        ld ix,LIG
        ld hl,d0
        call POSE
        ld ix,LIG+6
        ld hl,d1
        call POSE
        ld a,(UPPER)                ; mur du haut ?
        or a
        jr z,pp3
        ld ix,LIG+12
        ld hl,d2
        call POSE
pp3:    ld a,(UPPER)
        ld hl,d2j
        ld b,d2f-d2j-2
        call SAUT
        ld a,(LOWER)                ; mur du bas ?
        or a
        jr z,pp5
        ld ix,LIG+18
        ld hl,d3
        call POSE
pp5:    ld a,(LOWER)
        ld hl,d3j
        ld b,d3f-d3j-2
        call SAUT
        jr pq3
pq1:    ld hl,CD3                   ; accumulateurs sur 16 bits : plafond et sol dans HL' et DE'
        ld (dfj+1),hl
        ld ix,LIG
        call SOUS16
        ld (e0+1),de
        push hl
        ld ix,LIG+6
        call SOUS16
        ld (e1+1),de
        push hl
        exx
        pop de
        pop hl
        exx
        ld a,(UPPER)
        or a
        jr z,pq4
        ld ix,LIG+12
        call SOUS16
        ld (e2+1),hl
        ld (e2+4),de
pq4:    ld a,(UPPER)
        ld hl,e2j
        ld b,e2f-e2j-2
        call SAUT
        ld a,(LOWER)
        or a
        jr z,pq5
        ld ix,LIG+18
        call SOUS16
        ld (e3+1),hl
        ld (e3+4),de
pq5:    ld a,(LOWER)
        ld hl,e3j
        ld b,e3f-e3j-2
        call SAUT
pq3:    ld a,(UPPER)
        ld hl,duj
        ld b,duf-duj-2
        call SAUT
        ld a,(UPPER)
        ld hl,dnuj
        ld b,dnu-dnuj-2
        call SAUT
        ld a,(LOWER)
        ld hl,dlj
        ld b,dlf-dlj-2
        call SAUT
        ld a,(LOWER)
        ld hl,dnlj
        ld b,dnl-dnlj-2
        call SAUT
        ld a,(NBAR)                 ; traits de porte ?
        ld hl,dbj
        ld b,dbf-dbj-2
        call SAUT
        ld a,(NBAR)
        ld hl,dij
        ld b,dif-dij-2
        jp SAUT

PREP3:  ld a,(ZON)                  ; boucle rapide d'un mur plein : profondeur, pas, registres de rechange
        ld hl,c3k
        ld b,c3n-c3k-2
        call SAUT
        ld a,(ZON)
        ld hl,c3zj
        ld b,c3zf-c3zj-2
        call SAUT
        ld hl,ZLIG
        ld a,(hl)
        ld (c3z+1),a
        inc hl
        ld a,(hl)
        ld (c3z+8),a
        inc hl
        ld a,(hl)
        ld (c3z+15),a
        inc hl
        ld a,(hl)
        ld (c3z+3),a
        inc hl
        ld a,(hl)
        ld (c3z+10),a
        inc hl
        ld a,(hl)
        ld (c3z+17),a
        ld ix,LIG
        call SOUS16
        ld (c3a+1),de
        push hl
        ld ix,LIG+6
        call SOUS16
        ld (c3b+1),de
        push hl
        exx
        pop de
        pop hl
        exx
        ret

;@@FIN
VL8:    push bc                     ; montant de Y' = D a Y' = E dans la colonne visible (t = C, b = C + B)
        ld a,d
        or a
        jr z,v81
        dec a
        cp c
        jr nc,v82
v81:    ld a,c
v82:    ld d,a
        ld a,e
        or a
        jr z,v89
        dec a
        ld e,a
        ld a,c
        add a,b
        cp e
        jr nc,v83
        ld e,a
v83:    ld a,e
        sub d
        jr c,v89
        inc a
        ld b,a
        ld l,d
        ld h,TYP
        ld e,(hl)
        set 6,l
        ld d,(hl)
        ld hl,(CBASE)
        add hl,de
        ld de,16
        ld a,(CMASK)
        ld c,a
v84:    ld a,c
        or (hl)
        ld (hl),a
        add hl,de
        djnz v84
v89:    pop bc
        ret

Y8P:    inc a                       ; A = y sur 8 bits signes -> Y' = y + 1 borne a 0..57
        cp 58
        ret c
Y8Q:    cp 129
        ld a,57
        ret c
        xor a
        ret

SAUT:   or a                        ; A <> 0 : HL <- 00 00 (le bloc s'execute) ; A = 0 : HL <- jr B (il est saute)
        jr z,su1
        xor a
        ld (hl),a
        inc hl
        ld (hl),a
        ret
su1:    ld (hl),18h
        inc hl
        ld (hl),b
        ret

SOUS16: ld l,(ix+0)                 ; IX = ligne -> HL = accumulateur - pas, DE = pas (16 bits du bas)
        ld h,(ix+1)
        ld e,(ix+3)
        ld d,(ix+4)
        or a
        sbc hl,de
        ret

POSE:   ld a,(ix+0)                 ; IX = ligne (accumulateur, pas), HL = bloc : accumulateur - pas, et pas
        sub (ix+3)
        ld e,a
        ld a,(ix+1)
        sbc a,(ix+4)
        ld d,a
        ld a,(ix+2)
        sbc a,(ix+5)
        ld c,a
        inc hl
        ld (hl),e
        inc hl
        ld (hl),d
        inc hl
        inc hl
        ld a,(ix+3)
        ld (hl),a
        inc hl
        ld a,(ix+4)
        ld (hl),a
        ld de,6
        add hl,de
        ld (hl),c
        inc hl
        inc hl
        ld a,(ix+5)
        ld (hl),a
        ret

MILIEU: ld hl,(SPTR)                ; BXM = colonne du milieu du segment, s'il est devant le plan proche
        ld a,(hl)
        call SOMXY
        push hl
        push de
        ld hl,(SPTR)
        inc hl
        ld a,(hl)
        call SOMXY
        pop bc                      ; y1
        ex de,hl
        add hl,bc
        srl h
        rr l
        ex de,hl                    ; DE = (y1 + y2) / 2
        pop bc                      ; x1
        add hl,bc
        srl h
        rr l                        ; HL = (x1 + x2) / 2
        ld bc,(PX)
        or a
        sbc hl,bc
        ld (DXV),hl
        ex de,hl
        ld bc,(PY)
        or a
        sbc hl,bc
        ld (DYV),hl
        call CAMXZ                  ; HL = x, ZT = z
        push hl
        ld hl,(ZT)
        ld de,NEAR
        call LT16
        pop de
        or a
        ret nz
        push de
        ld de,(ZT)
        call ECHELLE
        ld b,h
        ld c,l
        pop de
        call PROJX
        ld (BXM),a
        ret

SOMXY:  ld l,a                      ; A = sommet -> HL = x, DE = y
        ld h,0
        add hl,hl
        add hl,hl
        ld de,SOMMETS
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

CAMXZ:  ld de,(DXV)                 ; DXV, DYV -> ZT = dx cos + dy sin, HL = dx sin - dy cos (objets, milieu d'une porte)
        ld a,(COSV)
        call MULSH7
        push hl
        ld de,(DYV)
        ld a,(SINV)
        call MULSH7
        pop de
        add hl,de
        ld (ZT),hl
        ld de,(DXV)
        ld a,(SINV)
        call MULSH7
        push hl
        ld de,(DYV)
        ld a,(COSV)
        call MULSH7
        ex de,hl
        pop hl
        or a
        sbc hl,de
        ret

INCBAR: ld b,a                      ; traits de porte : accumulateur += pas
        ld ix,LIG+24
ib1:    ld a,(ix+0)
        add a,(ix+3)
        ld (ix+0),a
        ld a,(ix+1)
        adc a,(ix+4)
        ld (ix+1),a
        ld a,(ix+2)
        adc a,(ix+5)
        ld (ix+2),a
        ld de,6
        add ix,de
        djnz ib1
        ret


AVANCE: ld (KAV),a                  ; chaque accumulateur += pas * A (sur 24 bits)
        ld ix,ZLIG
        ld b,1
        call av1
        ld ix,LIG
        ld a,(NLIG)
        ld b,a
av1:    push bc
        ld a,(KAV)
        ld c,a
        ld hl,0
        xor a
        ld (RAV),a
        ld b,8
av2:    add hl,hl
        ld a,(RAV)
        rla
        ld (RAV),a
        sla c
        jr nc,av3
        ld e,(ix+3)
        ld d,(ix+4)
        add hl,de
        ld a,(RAV)
        adc a,(ix+5)
        ld (RAV),a
av3:    djnz av2
        ld e,(ix+0)
        ld d,(ix+1)
        add hl,de
        ld (ix+0),l
        ld (ix+1),h
        ld a,(RAV)
        adc a,(ix+2)
        ld (ix+2),a
        ld de,6
        add ix,de
        pop bc
        djnz av1
        ret



VU:     ld a,(SIDX)                 ; segment vu : bit dans VUS
        ld c,a
        rrca
        rrca
        rrca
        and 1Fh
        ld e,a
        ld d,0
        ld hl,VUS
        add hl,de
        ld a,c
        and 7
        ld e,a
        push hl
        ld hl,MASQUES
        add hl,de
        ld a,(hl)
        pop hl
        or (hl)
        ld (hl),a
        ret

PROFZ:  ld hl,(SC1)                 ; ZLIG = (sc1 / 4) << 8, pas = ((sc2 - sc1) / 4 << 8) / NN
        srl h
        rr l
        srl h
        rr l
        ld (ZLIG+1),hl
        xor a
        ld (ZLIG),a
        ld hl,(SC2)
        srl h
        rr l
        srl h
        rr l
        ld de,(ZLIG+1)
        or a
        sbc hl,de
        ld a,h
        push af
        bit 7,h
        call nz,NEGHL
        ld (DVD+1),hl
        xor a
        ld (DVD),a
        ld a,(NN)
        ld e,a
        call DIVN
        pop af
        bit 7,a
        call nz,NEGDVD
        ld hl,(DVD)
        ld (ZLIG+3),hl
        ld a,(DVD+2)
        ld (ZLIG+5),a
        ret

PT:     ld a,h                      ; un point en (CX, HL) s'il est dans la colonne visible
        or a
        ret nz
        ld a,l
        ld hl,TT
        cp (hl)
        ret c
        inc hl                      ; BB suit TT
        cp (hl)
        jr z,pt1
        ret nc
pt1:    ld l,a
        ld h,TYP
        ld e,(hl)
        set 6,l
        ld d,(hl)
        ld hl,(CBASE)
        add hl,de
        ld a,(CMASK)
        or (hl)
        ld (hl),a
        ret


SECTH:  ld l,a                      ; A = secteur -> DE = sol, BC = plafond (hauteurs du moment : portes)
        ld h,0
        add hl,hl
        add hl,hl
        ld de,HSECT
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)
        inc hl
        ld c,(hl)
        inc hl
        ld b,(hl)
        ret

CODEP:  ld a,l                      ; HL = z, DE = x -> A : bit 0 z < 8, bit 1 x + z < 0, bit 2 z - x < 0
        sub NEAR
        ld a,h
        sbc a,0
        rla
        ld c,0
        rl c
        push hl
        add hl,de
        bit 7,h
        jr z,cq1
        set 1,c
cq1:    pop hl
        or a
        sbc hl,de
        bit 7,h
        jr z,cq2
        set 2,c
cq2:    ld a,c
        ret

TROISQ: ld d,h                      ; HL = HL - HL / 4
        ld e,l
        srl d
        rr e
        srl d
        rr e
        or a
        sbc hl,de
        ret

; ------------------------------------------------------------------------------------- coupures
PLAN:   ld (PLN),a                  ; retenue : segment entierement dehors
        ld ix,X1
        call FVAL
        ld (F1),hl
        ld ix,X2
        call FVAL
        ld (F2),hl
        ld a,(F1+1)
        ld b,a
        ld a,(F2+1)
        and b
        bit 7,a
        jr z,pn1
        scf
        ret
pn1:    ld a,(F1+1)
        bit 7,a
        jr z,pn2
        ld hl,(F1)
        ld (FA),hl
        ld hl,(F2)
        ld (FB),hl
        ld hl,X1
        ld de,X2
        call COUPE
        xor a
        ld (R1),a
        ret
pn2:    ld a,(F2+1)
        bit 7,a
        ret z
        ld hl,(F2)
        ld (FA),hl
        ld hl,(F1)
        ld (FB),hl
        ld hl,X2
        ld de,X1
        call COUPE
        xor a
        ld (R2),a
        ret

FVAL:   ld l,(ix+2)                 ; IX = point (x, z) -> HL = valeur du plan PLN
        ld h,(ix+3)
        ld e,(ix+0)
        ld d,(ix+1)
        ld a,(PLN)
        or a
        jr nz,fv1
        ld de,NEAR
        or a
        sbc hl,de
        ret
fv1:    dec a
        jr nz,fv2
        add hl,de
        ret
fv2:    or a
        sbc hl,de
        ret

COUPE:  ld (PA),hl                  ; PA += (PB - PA) * t, t = (-FA << 8) / (FB - FA)
        ld (PB),de
        ld hl,(FB)
        ld de,(FA)
        or a
        sbc hl,de
        ex de,hl                    ; DE = FB - FA
        ld hl,(FA)
        call NEGHL                  ; 0 < HL <= DE : le quotient tient sur 8 bits, sauf t = 256
        push hl
        or a
        sbc hl,de
        pop hl
        jr z,cu1
        xor a
        call dvb
        ld l,a
        ld h,0
        jr cu2
cu1:    ld hl,256
cu2:    ld (TCUT),hl
        ld ix,(PA)
        ld hl,(PB)
        ld (PBT),hl
        call CINT
        inc ix
        inc ix
        ld hl,(PBT)
        inc hl
        inc hl
        ld (PBT),hl
CINT:   ld hl,(PBT)
        ld e,(hl)
        inc hl
        ld d,(hl)
        ld l,(ix+0)
        ld h,(ix+1)
        ex de,hl
        or a
        sbc hl,de
        ex de,hl
        call MULSH8T
        ld e,(ix+0)
        ld d,(ix+1)
        add hl,de
        ld (ix+0),l
        ld (ix+1),h
        ret

MULSH8T:
        ld hl,(TCUT)                ; HL = signe(DE) * ((|DE| * t) >> 8)
        ld a,h
        or a
        jr z,mt1
        ex de,hl
        ret
mt1:    ld a,d
        push af
        bit 7,d
        call nz,NEGDE
        ld a,(TCUT)
        call MUL16X8
        ld l,h
        ld h,c
        pop af
        bit 7,a
        ret z
        jp NEGHL

; ------------------------------------------------------------------------------------- projection
ECHELLE:
        ld a,d                      ; HL = 2^18 / DE (DE >= 8) : table pour DE < 2048
        cp 8
        jr nc,ECHDIV
        ex de,hl
        add hl,hl
        ld de,RECIP
        add hl,de
        ld a,(hl)
        inc hl
        ld h,(hl)
        ld l,a
        ret
ECHDIV: ld hl,4                     ; HL = 2^18 / DE (DE > 4 : le premier octet du quotient est nul, le reste vaut 4)
        xor a
        call dvb
        ld (DVD+1),a
        xor a
        call dvb
        ld l,a
        ld a,(DVD+1)
        ld h,a
        ret

PROJX:  ld a,d                      ; DE = x, BC = sc -> A = 64 + signe(x) * ((|x| * sc) >> 12), borne a 0..128
        push af
        bit 7,d
        call nz,NEGDE
        ld a,d
        ld (pxh+1),a                ; |x| = 256 xh + xl
        ld a,e
        ld d,b
        ld e,c
        call MUL16X8                ; sc * xl
pxh:    ld a,0
        or a
        jr z,px5
        ld b,h                      ; sc * xh, 8 bits plus haut
        ld a,c
        ld (pxb+1),a
        ld a,(pxh+1)
        call MUL16X8
        ld a,l
        add a,b
        ld e,a
        ld a,h
pxb:    adc a,0
        ld d,a
        ld a,c
        adc a,0
        jr px6
px5:    ld e,h
        ld d,c
px6:    or a                        ; (A:D:E) >> 4, borne a 65
        jr nz,px9
        ld a,d
        cp 8
        jr nc,px9
        rlca
        rlca
        rlca
        rlca
        ld d,a
        ld a,e
        rrca
        rrca
        rrca
        rrca
        and 0Fh
        or d
        cp 65
        jr c,px7
px9:    ld a,65
px7:    ld e,a
        pop af
        rla                         ; signe de x
        ld a,64
        jr c,px8
        add a,e
        cp 129
        jr c,pxf
        ld a,128
        jr pxf
px8:    sub e
        jr nc,pxf
        xor a
pxf:    ld hl,LOWE                  ; bas detail : colonne paire la plus proche
        bit 0,(hl)
        ret z
        inc a
        and 0FEh
        ret

LIGNEY: ld de,(EYE)                 ; IX = ligne, HL = hauteur : accumulateur et pas
        or a
        sbc hl,de
        ld (DH),hl
        bit 7,h
        call nz,NEGHL
        ld a,l
        ld (ly1+1),a                ; |dh|
        ld de,(SV1)
        call PROJYA
        ld (YA),hl
        ld a,l                      ; y hors de -128..127 : pas de boucle rapide pour ce segment
        rla
        sbc a,a
        xor h
        ld b,a
ly1:    ld a,0
        ld de,(SV2)
        call PROJYA
        ld (YB),hl
        ld a,l
        rla
        sbc a,a
        xor h
        or b
        ld b,a
        ld a,(HORSB)
        or b
        ld (HORSB),a
        ld de,(YA)
        or a
        sbc hl,de
        jr z,ly0                    ; ligne plate : pas nul
        ld a,h
        push af
        bit 7,h
        call nz,NEGHL
        ld (DVD+1),hl
        xor a
        ld (DVD),a
        ld a,(NN)
        ld e,a
        call DIVN
        pop af
        bit 7,a
        call nz,NEGDVD
        ld hl,(DVD)
        ld a,(DVD+2)
ly2:    ld (ix+3),l
        ld (ix+4),h
        ld (ix+5),a
        xor a
        ld (ix+0),a
        ld hl,(YA)
        ld (ix+1),l
        ld (ix+2),h
        ret
ly0:    xor a
        jr ly2

PROJY:  ld (DH),hl                  ; HL = dh, BC = sv -> HL = HORIZ - signe(dh) * ((|dh| * sv) >> 12)
        bit 7,h
        call nz,NEGHL
        ld a,l
        ld d,b
        ld e,c
PROJYA: call MUL16X8                ; A = |dh|, DE = sv, signe de dh dans DH + 1
        ld a,h                      ; (C:H) >> 4
        rrca
        rrca
        rrca
        rrca
        and 0Fh
        ld l,a
        ld a,c
        rlca
        rlca
        rlca
        rlca
        ld h,a
        and 0F0h
        or l
        ld l,a
        ld a,h
        and 0Fh
        ld h,a
        ld a,(DH+1)
        rla
        jr c,py2
        ex de,hl
        ld hl,HORIZ
        or a
        sbc hl,de
        ret
py2:    ld de,HORIZ
        add hl,de
        ret

; ------------------------------------------------------------------------------------- calcul
MUL16X8:                            ; CHL = DE * A (garde DE et B). Le multiplicateur sort par le haut de A pendant que
        ld hl,0                     ; l'octet haut du produit y entre par le bas.
        add a,a
        jr nc,mu1
        ld h,d
        ld l,e
mu1:    add hl,hl
        rla
        jr nc,mu2
        add hl,de
        adc a,0
mu2:    add hl,hl
        rla
        jr nc,mu3
        add hl,de
        adc a,0
mu3:    add hl,hl
        rla
        jr nc,mu4
        add hl,de
        adc a,0
mu4:    add hl,hl
        rla
        jr nc,mu5
        add hl,de
        adc a,0
mu5:    add hl,hl
        rla
        jr nc,mu6
        add hl,de
        adc a,0
mu6:    add hl,hl
        rla
        jr nc,mu7
        add hl,de
        adc a,0
mu7:    add hl,hl
        rla
        jr nc,mu8
        add hl,de
        adc a,0
mu8:    ld c,a
        ret

; ------------------------------------------------------------------------------------- tables de l'angle
; Les sommets de la carte sont a des multiples de 16. TK garde cos * 16 k (k de 0 a NK - 1) sur 24 bits, en trois
; pages (octet bas, milieu, haut), et sin * 16 k aux memes pages a partir de 80h ; elle n'est refaite que si
; l'angle change. Un sommet dans le repere de la camera : deux sommes de tables, moins la part du joueur (KZ, KX,
; calculee une fois par image et ecrite dans VCAM), puis un decalage de 7 bits.
TABLES: ld a,(TABV)
        or a
        jr z,tb0
        ld a,(ANG)
        ld hl,TABANG
        cp (hl)
        jr z,KCAM
tb0:    ld a,(ANG)
        ld (TABANG),a
        ld a,1
        ld (TABV),a
        ld a,(COSV)
        ld hl,TK
        call REMPLIT
        ld a,(SINV)
        ld hl,TK+80h
        call REMPLIT
KCAM:   ld de,(PX)                  ; KZ = cos px + sin py
        ld a,(COSV)
        call SMUL24
        ld (KT),hl
        ld a,c
        ld (KT+2),a
        ld de,(PY)
        ld a,(SINV)
        call SMUL24
        ld de,(KT)
        add hl,de
        ld a,(KT+2)
        adc a,c
        ld (vkz2+1),a
        ld a,l
        ld (vkz0+1),a
        ld a,h
        ld (vkz1+1),a
        ld de,(PY)                  ; KX = sin px - cos py
        ld a,(COSV)
        call SMUL24
        ld (KT),hl
        ld a,c
        ld (KT+2),a
        ld de,(PX)
        ld a,(SINV)
        call SMUL24
        ld de,(KT)
        or a
        sbc hl,de
        ld a,(KT+2)
        ld b,a
        ld a,c
        sbc a,b
        ld (vkx2+1),a
        ld a,l
        ld (vkx0+1),a
        ld a,h
        ld (vkx1+1),a
        ret
SMUL24: ld b,a                      ; CHL = DE * A, A signe (DE >= 0)
        bit 7,a
        jr z,sm1
        neg
sm1:    call MUL16X8
        bit 7,b
        ret z
        xor a
        sub l
        ld l,a
        ld a,0
        sbc a,h
        ld h,a
        ld a,0
        sbc a,c
        ld c,a
        ret
REMPLIT:                            ; A = k (signe), HL = premiere entree : (HL + i) = 16 k i sur 24 bits, i < NK
        ld e,a
        ld d,0
        bit 7,a
        jr z,rt0
        dec d
rt0:    ex de,hl
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        ex de,hl                    ; DE = 16 k
        ld a,d
        rla
        sbc a,a
        ld (rtx+1),a                ; son extension de signe
        xor a
        ld (hl),a
        inc h
        ld (hl),a
        inc h
        ld (hl),a
        dec h
        dec h
        ld a,(NK)
        dec a
        ld b,a
rt1:    ld a,(hl)
        add a,e
        inc l
        ld (hl),a
        dec l
        inc h
        ld a,(hl)
        adc a,d
        inc l
        ld (hl),a
        dec l
        inc h
        ld a,(hl)
rtx:    adc a,0
        inc l
        ld (hl),a
        dec h
        dec h
        djnz rt1
        ret

MULSH7: ld c,a                      ; HL = signe(DE) * signe(A) * ((|DE| * |A|) >> 7)
        xor d
        push af
        bit 7,d
        call nz,NEGDE
        ld a,c
        bit 7,a
        jr z,ms1
        neg
ms1:    call MUL16X8
        add hl,hl
        rl c
        ld l,h
        ld h,c
        pop af
        ret p
        jp NEGHL

MUL16:  ld hl,0                     ; DEHL = DE * BC
        ld a,16
mm1:    add hl,hl
        rl e
        rl d
        jr nc,mm2
        add hl,bc
        jr nc,mm2
        inc de
mm2:    dec a
        jr nz,mm1
        ret

DIV24:  ld hl,0                     ; DVD (24 bits) / DE -> DVD, reste HL (DE < 8000h)
        ld a,(DVD+2)
        call dvb
        ld (DVD+2),a
        ld a,(DVD+1)
        call dvb
        ld (DVD+1),a
        ld a,(DVD)
        call dvb
        ld (DVD),a
        ret
dvb:    ld b,8
dv1:    sla a
        adc hl,hl
        sbc hl,de
        jr c,dv2
        inc a
        djnz dv1
        ret
dv2:    add hl,de
        djnz dv1
        ret

DIVN:   ld hl,DVD+2                 ; DVD (24 bits) / E (E <= 128) -> DVD (division deroulee)
        xor a
        cp (hl)                     ; octet haut nul : son quotient aussi
        call nz,dn
        dec hl
        call dn
        dec hl
dn:     ld c,(hl)
        sla c
        rla
        cp e
        jr c,dn0
        sub e
        inc c
dn0:
        sla c
        rla
        cp e
        jr c,dn1
        sub e
        inc c
dn1:
        sla c
        rla
        cp e
        jr c,dn2
        sub e
        inc c
dn2:
        sla c
        rla
        cp e
        jr c,dn3
        sub e
        inc c
dn3:
        sla c
        rla
        cp e
        jr c,dn4
        sub e
        inc c
dn4:
        sla c
        rla
        cp e
        jr c,dn5
        sub e
        inc c
dn5:
        sla c
        rla
        cp e
        jr c,dn6
        sub e
        inc c
dn6:
        sla c
        rla
        cp e
        jr c,dn7
        sub e
        inc c
dn7:
        ld (hl),c
        ret

NEGHL:  xor a
        sub l
        ld l,a
        sbc a,a
        sub h
        ld h,a
        ret
NEGDE:  xor a
        sub e
        ld e,a
        sbc a,a
        sub d
        ld d,a
        ret
NEGDVD: ld hl,DVD
        xor a
        sub (hl)
        ld (hl),a
        inc hl
        ld a,0
        sbc a,(hl)
        ld (hl),a
        inc hl
        ld a,0
        sbc a,(hl)
        ld (hl),a
        ret

LT16:   ld a,h                      ; A = 1 si HL < DE (signes), sinon 0
        xor 80h
        ld b,a
        ld a,d
        xor 80h
        cp b
        jr c,lt0
        jr nz,lt1
        ld a,l
        cp e
        jr c,lt1
lt0:    xor a
        ret
lt1:    ld a,1
        ret

MAX16:  ld a,h                      ; HL = max(HL, DE), signes
        xor 80h
        ld b,a
        ld a,d
        xor 80h
        cp b
        jr c,mx1
        jr nz,mx2
        ld a,e
        cp l
        jr c,mx1
mx2:    ex de,hl
mx1:    ret

MIN16:  ld a,h                      ; HL = min(HL, DE), signes
        xor 80h
        ld b,a
        ld a,d
        xor 80h
        cp b
        jr c,mn2
        jr nz,mn1
        ld a,e
        cp l
        jr nc,mn1
mn2:    ex de,hl
mn1:    ret

