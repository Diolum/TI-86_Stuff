; ================================================================ code range dans la page B, avec les donnees (4000h)
; Execute seulement quand la page est en place (port 5) : VPUTS reste dans le programme, et TEXTE y recopie les textes.
; ------------------------------------------------------------------------------------- monstres
; TH : +0 genre (0 retire), +1 etat (0 dort, 1 chasse, 2 attaque, 3 douleur, 4 chute, 5 mort), +2 x, +4 y,
;      +6 minuterie, +7 points de vie, +8 errance (images), +9 direction d'errance, +10 attente avant d'attaquer,
;      +11 pas (animation), +12 profondeur a l'ecran (0 : pas vu), +14 et +15 colonnes extremes a l'ecran
MONSTRES:
        ld ix,TH
        ld a,(NCHOSES)
        ld b,a
        ld c,0
mo1:    push bc
        ld a,(ix+0)
        or a
        jr z,mo9
        cp 17
        jr nz,mo2
        call BARIL
        jr mo9
mo2:    cp 10
        jr nc,mo9
        ld a,c
        ld (TIDX),a
        call UNMONSTRE
mo9:    pop bc
        ld de,16
        add ix,de
        inc c
        djnz mo1
        ret

UNMONSTRE:
        ld a,(ix+1)
        cp 5
        ret z
        cp 4
        jr nz,um1
        dec (ix+6)                  ; chute
        ret nz
        ld (ix+1),5
        jp LAISSE
um1:    cp 3
        jr nz,um2
        dec (ix+6)                  ; douleur
        ret nz
        ld (ix+1),1
        ret
um2:    cp 2
        jr z,ATTAQUE
        or a
        jr nz,CHASSE
        ld a,(TIDX)                 ; endormi : regarde toutes les 8 images
        ld b,a
        ld a,(TIC)
        add a,b
        and 7
        ret nz
        call VOITM
        ret c
        ld (ix+1),1
        ret

CHASSE: inc (ix+11)
        ld a,(ix+10)
        or a
        jr z,cs1
        dec (ix+10)
cs1:    call MARCHE
        ld a,(ETAT)                 ; le joueur est mort : plus d'attaque
        cp 3
        ret z
        ld a,(TIDX)
        ld b,a
        ld a,(TIC)
        add a,b
        and 3
        ret nz
        ld a,(ix+10)
        or a
        ret nz
        call ALEA
        cp 100
        ret nc
        call VOITM
        ret c
        call MONP                   ; le demon et le spectre n'attaquent que de pres
        ld de,4
        add hl,de
        ld a,(hl)
        cp 2
        jr nz,cs2
        call PRES
        ret nc
cs2:    ld (ix+1),2
        ld (ix+6),12
        ret

ATTAQUE:
        dec (ix+6)
        ld a,(ix+6)
        cp 6
        call z,FRAPPE
        ld a,(ix+6)
        or a
        ret nz
        ld (ix+1),1
        call ALEA
        and 31
        add a,16
        ld (ix+10),a
        ret

FRAPPE: call MONP                   ; l'attaque du genre : tir, griffes et boule de feu, morsure
        ld de,4
        add hl,de
        ld a,(hl)
        ld (fra+1),a
        or a
        jr z,frh
        cp 4
        jr z,frh
        call PRES
        jr nc,frb
        ld a,(fra+1)                ; de pres : griffes du diable, morsure du demon, griffes du baron
        ld bc,7*256+8
        cp 1
        jr z,frc
        ld bc,15*256+8
        cp 2
        jr z,frc
        ld bc,31*256+10
frc:    call ALEA
        and b
        add a,c
        jp BLESSE
frb:
fra:    ld a,0
        cp 2
        ret z
        call VOITM
        ret c
        jp LANCE
frh:    call VOITM                  ; tir : touche souvent, moins bien un joueur invisible
        ret c
        call ALEA
        cp 140
        ret nc
        ld a,(INVIS)
        or a
        jr z,frh1
        call ALEA
        rrca
        ret c
frh1:   call ALEA
        and 7
        add a,3
        ld b,a
        ld a,(fra+1)                ; le sergent : trois plombs
        cp 4
        ld a,b
        jp nz,BLESSE
        add a,a
        add a,b
        jp BLESSE
PRES:   ld l,(ix+2)                 ; retenue : le joueur est a moins de 72 de la chose IX (sur x et sur y)
        ld h,(ix+3)
        ld de,(PX)
        call DIST
        ld de,72
        or a
        sbc hl,de
        ret nc
        ld l,(ix+4)
        ld h,(ix+5)
        ld de,(PY)
        call DIST
        ld de,72
        or a
        sbc hl,de
        ret
MONP:   ld a,(ix+0)                 ; HL -> ligne de la table MONT pour l'ennemi IX (genres 1 a 6)
        dec a
        add a,a
        add a,a
        add a,a
        ld e,a
        ld d,0
        ld hl,MONT
        add hl,de
        ret
LAISSE: call MONP                   ; l'ennemi mort laisse un objet : il prend une place libre au bout de la table
        ld de,6
        add hl,de
        ld a,(hl)
        or a
        ret z
        cp 15                       ; le sergent : son fusil, ou des cartouches si le joueur en a deja un
        jr nz,ls1
        ld a,(ARMES)
        bit 3,a
        ld a,15
        jr z,ls1
        ld a,16
ls1:    ld c,a
        ld a,(NCHOSES)
        cp NTH
        ret nc
        ld l,a
        ld h,0
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        ld de,TH
        add hl,de
        inc a
        ld (NCHOSES),a
        ld (hl),c
        inc hl
        ld (hl),0
        inc hl
        ld a,(ix+2)
        ld (hl),a
        inc hl
        ld a,(ix+3)
        ld (hl),a
        inc hl
        ld a,(ix+4)
        ld (hl),a
        inc hl
        ld a,(ix+5)
        ld (hl),a
        inc hl
        ld (hl),1                   ; + 6 : objet laisse, il ne compte pas dans le bilan
        ld b,9
ls2:    inc hl
        ld (hl),0
        djnz ls2
        ret
LANCE:  ld hl,BOUL                  ; une place libre ?
        ld b,NBOUL
la1:    ld a,(hl)
        or a
        jr z,la2
        ld de,8
        add hl,de
        djnz la1
        ret
la2:    push hl
        ld (hl),70                  ; vie
        inc hl
        ld a,(ix+2)
        ld (hl),a
        inc hl
        ld a,(ix+3)
        ld (hl),a
        inc hl
        ld a,(ix+4)
        ld (hl),a
        inc hl
        ld a,(ix+5)
        ld (hl),a
        ld l,(ix+2)                 ; vitesse : vers le joueur, divisee par 2 jusqu'a moins de 12
        ld h,(ix+3)
        ld de,(PX)
        ex de,hl
        or a
        sbc hl,de
        ld (DXM),hl
        ld l,(ix+4)
        ld h,(ix+5)
        ld de,(PY)
        ex de,hl
        or a
        sbc hl,de
        ld (DYM),hl
la3:    ld hl,(DXM)
        call ABSHL
        ld de,12
        or a
        sbc hl,de
        jr nc,la4
        ld hl,(DYM)
        call ABSHL
        ld de,12
        or a
        sbc hl,de
        jr c,la5
la4:    ld hl,(DXM)
        sra h
        rr l
        ld (DXM),hl
        ld hl,(DYM)
        sra h
        rr l
        ld (DYM),hl
        jr la3
la5:    pop hl
        ld de,5
        add hl,de
        ld a,(DXM)
        ld (hl),a
        inc hl
        ld a,(DYM)
        ld (hl),a
        inc hl
        ld a,(fra+1)                ; le baron lance une boule plus forte
        cp 3
        ld (hl),0
        ret nz
        ld (hl),3
        ret

MARCHE: ld l,(ix+2)                 ; vers le joueur (ou au hasard s'il est bloque), pas de 3 ou 4
        ld h,(ix+3)
        ld (MOX),hl
        ld l,(ix+4)
        ld h,(ix+5)
        ld (MOY),hl
        call MONP                   ; le pas du genre
        inc hl
        ld c,(hl)
ma0:    ld a,(ix+8)
        or a
        jr z,ma1
        dec (ix+8)
        ld a,(ix+9)
        and 7
        add a,a
        ld e,a
        ld d,0
        ld hl,DIR8
        add hl,de
        ld d,(hl)
        inc hl
        ld e,(hl)
        ld a,d
        call FOISV
        ld (MVX),hl
        ld a,e
        call FOISV
        ld (MVY),hl
        jr ma3
ma1:    ld hl,(PX)
        ld de,(MOX)
        or a
        sbc hl,de
        ld (DXM),hl
        ld hl,(PY)
        ld de,(MOY)
        or a
        sbc hl,de
        ld (DYM),hl
        ld hl,(DXM)                 ; assez pres : ne bouge plus
        call ABSHL
        ld de,44
        or a
        sbc hl,de
        jr nc,ma2
        ld hl,(DYM)
        call ABSHL
        ld de,44
        or a
        sbc hl,de
        ret c
ma2:    ld hl,(DXM)
        call SIGNE8
        call FOISV
        ld (MVX),hl
        ld hl,(DYM)
        call SIGNE8
        call FOISV
        ld (MVY),hl
ma3:    ld hl,(MOX)
        ld de,(MOY)
        call CASE
        cp 0FFh
        jr z,ma3a
        ld (ICI),a
ma3a:   ld a,16
        ld (DEMI),a
        ld a,2
        ld (BLOQ),a
        ld hl,(MVX)
        ld a,h
        or l
        ld hl,(MVY)
        or h
        or l
        ret z
        ld hl,(MOX)
        ld de,(MVX)
        add hl,de
        ld (NX),hl
        ld hl,(MOY)
        ld de,(MVY)
        add hl,de
        ld (NY),hl
        ld hl,(NX)
        ld de,(NY)
        call LIBRE
        jr c,ma4
        ld hl,(NX)
        ld (MOX),hl
        ld hl,(NY)
        ld (MOY),hl
        jr ma6
ma4:    ld hl,(MVX)
        ld a,h
        or l
        jr z,ma5
        ld hl,(NX)
        ld de,(MOY)
        call LIBRE
        jr c,ma5
        ld hl,(NX)
        ld (MOX),hl
        jr ma6
ma5:    ld hl,(MVY)
        ld a,h
        or l
        jr z,ma5a
        ld hl,(MOX)
        ld de,(NY)
        call LIBRE
        jr c,ma5a
        ld hl,(NY)
        ld (MOY),hl
        jr ma6
ma5a:   call ALEA                   ; bloque : quelques pas au hasard
        and 15
        add a,8
        ld (ix+8),a
        call ALEA
        and 7
        ld (ix+9),a
        ret
ma6:    ld hl,(MOX)
        ld (ix+2),l
        ld (ix+3),h
        ld hl,(MOY)
        ld (ix+4),l
        ld (ix+5),h
        ret

FOISV:  ld hl,0                     ; HL = A * C (A = -1, 0 ou 1) ; garde DE et C
        or a
        ret z
        ld l,c
        bit 7,a
        ret z
        jp NEGHL

SIGNE8: bit 7,h                     ; A = signe de HL (0 si |HL| < 6)
        jr nz,sn8
        ld de,-6
        add hl,de
        ld a,0
        bit 7,h
        ret nz
        inc a
        ret
sn8:    ld de,5
        add hl,de
        ld a,0
        bit 7,h
        ret z
        dec a
        ret

VOITM:  ld l,(ix+2)                 ; le monstre IX voit-il le joueur ? retenue : non (mur, porte fermee, trop loin)
        ld h,(ix+3)
        ld de,(PX)
        ex de,hl
        or a
        sbc hl,de
        ld (DXM),hl
        ld l,(ix+4)
        ld h,(ix+5)
        ld de,(PY)
        ex de,hl
        or a
        sbc hl,de
        ld (DYM),hl
        ld hl,(DXM)
        call ABSHL
        push hl
        ld hl,(DYM)
        call ABSHL
        pop de
        push hl
        or a
        sbc hl,de
        pop hl
        jr nc,vm1
        ex de,hl
vm1:    srl h                       ; pas de 8 unites environ
        rr l
        srl h
        rr l
        srl h
        rr l
        ld a,h
        or a
        jr nz,vm9
        ld a,l
        cp 128
        jr nc,vm9
        or a
        ret z
        ld (RN),a
        ld c,a
        ld hl,(DXM)
        call PAS16
        ld (RSX),hl
        ld hl,(DYM)
        call PAS16
        ld (RSY),hl
        ld l,(ix+2)                 ; position * 16 : l'octet haut est le numero de case
        ld h,(ix+3)
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        ld (RX16),hl
        ld l,(ix+4)
        ld h,(ix+5)
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        ld (RY16),hl
vm2:    ld hl,(RX16)
        ld de,(RSX)
        add hl,de
        ld (RX16),hl
        ld hl,(RY16)
        ld de,(RSY)
        add hl,de
        ld (RY16),hl
        ld a,(RY16+1)
        ld l,a
        ld h,0
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        ld a,(RX16+1)
        or l
        ld l,a
        call GCELL
        cp 0FFh
        jr z,vm9
        call HSOL
        ex de,hl
        or a
        sbc hl,de
        ld de,56
        or a
        sbc hl,de
        jr c,vm9
        ld hl,RN
        dec (hl)
        jr nz,vm2
        or a
        ret
vm9:    scf
        ret

PAS16:  ld a,h                      ; HL = HL * 16 / C (signe garde)
        push af
        bit 7,h
        call nz,NEGHL
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        call DIV168
        pop af
        bit 7,a
        ret z
        jp NEGHL

DIV168: xor a                       ; HL = HL / C (C < 128), A = reste
        ld b,16
dv8:    add hl,hl
        rla
        cp c
        jr c,dv9
        sub c
        inc l
dv9:    djnz dv8
        ret

; ------------------------------------------------------------------------------------- boules de feu, blessures
BOULES: ld ix,BOUL
        ld b,NBOUL
bf1:    push bc
        ld a,(ix+0)
        or a
        jr z,bf9
        dec (ix+0)
        jr z,bf9
        ld a,(ix+7)
        cp 4                        ; explosion : une image qui dure
        jr z,bf9
        call BPAS
        ld a,(ix+7)                 ; roquette, plasma : deux pas par image
        dec a
        cp 2
        jr nc,bf9
        ld a,(ix+0)
        or a
        call nz,BPAS
bf9:    pop bc
        ld de,8
        add ix,de
        djnz bf1
        ret
BPAS:   ld l,(ix+1)
        ld h,(ix+2)
        ld a,(ix+5)
        call ADDS8
        ld (ix+1),l
        ld (ix+2),h
        ld l,(ix+3)
        ld h,(ix+4)
        ld a,(ix+6)
        call ADDS8
        ld (ix+3),l
        ld (ix+4),h
        ld l,(ix+1)
        ld h,(ix+2)
        ld e,(ix+3)
        ld d,(ix+4)
        call CASE
        cp 0FFh
        jr z,bpx
        call HSOL
        ex de,hl
        or a
        sbc hl,de
        ld de,56
        or a
        sbc hl,de
        jr c,bpx
        ld a,(ix+7)
        or a
        jr z,bpe
        cp 3
        jr z,bpe
        call BTOUCHE                ; tir du joueur : un ennemi ou un baril sur le chemin ?
        ret nc
        jr bpx
bpe:    ld l,(ix+1)                 ; boule de feu : le joueur a moins de 20 ?
        ld h,(ix+2)
        ld de,(PX)
        call DIST
        ld de,20
        or a
        sbc hl,de
        ret nc
        ld l,(ix+3)
        ld h,(ix+4)
        ld de,(PY)
        call DIST
        ld de,20
        or a
        sbc hl,de
        ret nc
        call ALEA
        ld c,a
        ld a,(ix+7)
        or a
        ld a,c
        jr nz,bpb
        and 15
        add a,6
        jr bpc
bpb:    and 31
        add a,8
bpc:    call BLESSE
        ld (ix+0),0
        ret
bpx:    ld a,(ix+7)                 ; arret sur un mur ou sur une cible : la roquette explose, les autres disparaissent
        cp 1
        jr z,bpr
        ld (ix+0),0
        ret
bpr:    ld l,(ix+1)                 ; l'explosion un pas en arriere, hors du mur
        ld h,(ix+2)
        ld a,(ix+5)
        neg
        call ADDS8
        ld (ix+1),l
        ld (ix+2),h
        ld (EXPX),hl
        ld l,(ix+3)
        ld h,(ix+4)
        ld a,(ix+6)
        neg
        call ADDS8
        ld (ix+3),l
        ld (ix+4),h
        ld (EXPY),hl
        ld (ix+7),4
        ld (ix+0),4
        jp EXPLOSEP
BTOUCHE:
        ld l,(ix+1)                 ; retenue : le projectile IX a touche (a moins de 24) ; la cible a pris ses degats
        ld h,(ix+2)
        ld (BX0),hl
        ld l,(ix+3)
        ld h,(ix+4)
        ld (BY0),hl
        ld a,(ix+7)
        ld (btk+1),a
        push ix
        ld ix,TH
        ld a,(NCHOSES)
        ld b,a
bt1:    push bc
        ld a,(ix+0)
        or a
        jr z,bt9
        cp 17
        jr z,bt2
        cp 10
        jr nc,bt9
        ld a,(ix+1)
        cp 4
        jr nc,bt9
        jr bt3
bt2:    ld a,(ix+1)
        or a
        jr nz,bt9
bt3:    ld l,(ix+2)
        ld h,(ix+3)
        ld de,(BX0)
        call DIST
        ld de,24
        or a
        sbc hl,de
        jr nc,bt9
        ld l,(ix+4)
        ld h,(ix+5)
        ld de,(BY0)
        call DIST
        ld de,24
        or a
        sbc hl,de
        jr nc,bt9
        ld a,(ix+0)
        cp 17
        jr nz,bt4
        ld (ix+1),1                 ; le baril saute
        jr bt5
bt4:    call ROLL                   ; 10 a 30, et 20 de plus pour la roquette (avant son explosion)
        ld b,a
        push bc
        call ROLL
        pop bc
        add a,b
        ld c,a
btk:    ld a,0
        cp 1
        jr nz,bt4a
        ld a,c
        add a,20
        ld c,a
bt4a:   call DEGAT
bt5:    pop bc
        pop ix
        scf
        ret
bt9:    pop bc
        ld de,16
        add ix,de
        djnz bt1
        pop ix
        or a
        ret

BLESSE: ld c,a                      ; A = degats ; l'armure en prend le tiers, la bleue la moitie (seulement en jeu)
        ld a,(ETAT)
        cp 2
        ret nz
        ld a,(INVUL)
        or a
        ret nz
        ld a,c                      ; difficulte : moitie des degats (au moins 1), ou une fois et demie
        srl a
        ld d,a
        ld a,(NIVD)
        cp 1
        jr z,bsn
        jr c,bsf
        ld a,c
        add a,d
        ld c,a
        jr bsn
bsf:    ld a,d
        or a
        jr nz,bsf1
        inc a
bsf1:   ld c,a
bsn:    ld a,(ARMUR)
        or a
        jr z,bs2
        ld a,(ARMTY)
        or a
        jr z,bsv
        ld b,c
        srl b
        jr bs1
bsv:    ld a,c
        ld b,0
bs0:    sub 3
        jr c,bs1
        inc b
        jr bs0
bs1:    ld a,(ARMUR)
        cp b
        jr nc,bs1a
        ld b,a
bs1a:   ld a,(ARMUR)
        sub b
        ld (ARMUR),a
        ld a,c
        sub b
        ld c,a
bs2:    ld a,(SANTE)
        sub c
        jr nc,bs3
        xor a
bs3:    ld (SANTE),a
        ld a,2
        ld (FLASH),a
        ld a,1
        ld (HUDS),a
        ret

; ------------------------------------------------------------------------------------- carte (MORE)
AUTOMAP:
        ld a,VUE                    ; les murs deja vus, nord en haut, 1/16 ; ouvertures en pointilles
        ld (VMAX),a
        ld hl,SEGMENTS
        ld c,0
am1:    push hl
        push bc
        ld a,c
        rrca
        rrca
        rrca
        and 1Fh
        ld e,a
        ld d,0
        push hl
        ld hl,VUS
        add hl,de
        ld b,(hl)
        ld a,c
        and 7
        ld e,a
        ld hl,MASQUES
        add hl,de
        ld a,(hl)
        and b
        pop hl
        jr z,am9
        inc hl
        inc hl
        inc hl
        ld a,(hl)                   ; ouverture en pointilles, mur et porte en trait plein
        inc hl
        ld b,(hl)
        dec hl
        dec hl
        dec hl
        dec hl
        cp 0FFh
        ld a,0
        jr z,am2
        ld a,b
        and 0C0h
        ld a,0
        jr nz,am2
        ld a,2
am2:    ld (LMODE),a
        xor a
        ld (LCNT),a
        ld a,(hl)
        ld de,LX0
        push hl
        call AMPT
        pop hl
        inc hl
        ld a,(hl)
        ld de,LX1
        call AMPT
        call TRAIT
am9:    pop bc
        pop hl
        ld de,5
        add hl,de
        inc c
        ld a,(NSEG)
        dec a
        cp c
        jp nc,am1
        xor a                       ; la fleche du joueur
        ld (LMODE),a
        ld a,(ANG)
        ld b,128
        call FLECHE
        ld a,(ANG)
        ld b,96
        call FLECHE
        ld a,(ANG)
        ld b,-96
FLECHE: push bc                     ; trait de la pointe (angle A, 7) au point (angle A + B, 5)
        push af
        ld c,7
        ld de,LX0
        call AMPOL
        pop af
        pop bc
        add a,b
        ld c,5
        ld de,LX1
        call AMPOL
        jp TRAIT

AMPT:   push de                     ; A = sommet, DE -> point : 64 + (x - PX) / 16, 28 - (y - PY) / 16
        ld l,a
        ld h,0
        add hl,hl
        add hl,hl
        ld de,SOMMETS
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)
        inc hl
        ld c,(hl)
        inc hl
        ld b,(hl)
        ex de,hl
        ld de,(PX)
        or a
        sbc hl,de
        call SAR4
        ld de,64
        add hl,de
        ex de,hl
        pop hl
        ld (hl),e
        inc hl
        ld (hl),d
        inc hl
        push hl
        ld h,b
        ld l,c
        ld de,(PY)
        or a
        sbc hl,de
        call SAR4
        ex de,hl
        ld hl,HORIZ
        or a
        sbc hl,de
        ex de,hl
        pop hl
        ld (hl),e
        inc hl
        ld (hl),d
        ret

SAR4:   sra h
        rr l
        sra h
        rr l
        sra h
        rr l
        sra h
        rr l
        ret

AMPOL:  ld (TMPW),de                ; A = angle, C = rayon, DE -> point (64 + cos * C / 128, 28 - sin * C / 128)
        push af
        add a,64
        call SINUS
        call MULV
        ld de,64
        add hl,de
        ex de,hl
        ld hl,(TMPW)
        ld (hl),e
        inc hl
        ld (hl),d
        inc hl
        ld (TMPW),hl
        pop af
        call SINUS
        call MULV
        ex de,hl
        ld hl,HORIZ
        or a
        sbc hl,de
        ex de,hl
        ld hl,(TMPW)
        ld (hl),e
        inc hl
        ld (hl),d
        ret

; ------------------------------------------------------------------------------------- ecrans
ECRTITRE:                           ; une image du titre : DOOM86 en relief qui arrive de loin puis se balance
        call EFFBUF
        ld a,64
        ld (VMAX),a
        xor a
        ld (LMODE),a
        ld a,(TTIC)                 ; angle : 14 * sin(3 t) (20 degres de chaque cote)
        ld b,a
        add a,a
        add a,b
        call SINUS
        ld c,14
        call MULV
        ld a,l
        ld (LTH),a
        add a,64
        call SINUS
        ld (LCOS),a
        ld a,(LTH)
        call SINUS
        ld (LSIN),a
        ld a,(TTIC)                 ; distance : 2000 - 85 t, 330 au moins
        ld e,a
        ld d,0
        ld hl,2000
        ld b,85
tg0:    or a
        sbc hl,de
        djnz tg0
        ld de,330
        push hl
        call LT16
        pop hl
        or a
        jr z,tg1
        ld hl,330
tg1:    ld (LDIST),hl
        ld hl,LXC                   ; pour chaque colonne : X cos et X sin (X = 16 col - 232) ; LXS = LXC + 60
        ld de,-232
        ld b,30
tg2:    push bc
        ld (LPTR),hl
        ld (LXV),de
        ld a,(LCOS)
        call MULSH7
        ld (LTMP),hl
        ld de,(LXV)
        ld a,(LSIN)
        call MULSH7
        ex de,hl
        ld hl,(LPTR)
        ld bc,(LTMP)
        ld (hl),c
        inc hl
        ld (hl),b
        dec hl
        push hl
        ld bc,60
        add hl,bc
        ld (hl),e
        inc hl
        ld (hl),d
        pop hl
        inc hl
        inc hl
        push hl
        ld hl,(LXV)
        ld de,16
        add hl,de
        ex de,hl
        pop hl
        pop bc
        djnz tg2
        ld de,12                    ; profondeur : 12 sin, 12 cos
        ld a,(LSIN)
        call MULSH7
        ld (LGZS),hl
        ld de,12
        ld a,(LCOS)
        call MULSH7
        ld (LGZC),hl
        ld hl,LOGO3                 ; les points
        ld b,(hl)
        inc hl
        inc hl
        ld de,LOGV
tg4:    push bc
        push de
        ld a,(hl)                   ; colonne
        inc hl
        push hl
        add a,a
        ld e,a
        ld d,0
        ld hl,LXC
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)                   ; X cos
        ld bc,59
        add hl,bc
        ld c,(hl)
        inc hl
        ld b,(hl)                   ; X sin
        pop hl
        ld a,(hl)                   ; ligne, face
        push hl
        push af
        ld hl,(LGZS)
        bit 7,a
        jr nz,tg5
        call NEGHL                  ; face avant (Z = -12) : X' = X cos - Z' ..., z = -X sin - 12 cos
tg5:    add hl,de                   ; X' = X cos + Z sin
        ld (LXP),hl
        ld hl,(LGZC)
        pop af
        push af
        bit 7,a
        jr nz,tg6
        call NEGHL
tg6:    or a
        sbc hl,bc                   ; Z' = Z cos - X sin
        ld de,(LDIST)
        add hl,de
        ex de,hl
        call ECHELLE
        ld (TSC),hl
        ld (TSV),hl
        ld hl,64
        ld (TSX),hl
        ld hl,22
        ld (TSY),hl
        ld hl,(LXP)                 ; x = 64 + X' sc / 4096
        call PROJL
        ld (LX0),hl
        pop af                      ; y = 22 - (ligne - 3) * 24 * sc / 4096
        and 7Fh
        sub 3
        ld b,a
        add a,a
        add a,b
        add a,a
        add a,a
        add a,a
        call VPROJD
        ld (LY0),hl
        pop hl
        inc hl
        pop de
        push hl
        ld hl,LX0
        ld bc,4
        ldir
        pop hl
        pop bc
        djnz tg4
        ld a,(LOGO3+1)              ; les aretes
        ld b,a
tg7:    push bc
        ld a,(hl)
        inc hl
        ld de,LX0
        call LPOINT
        ld a,(hl)
        inc hl
        ld de,LX1
        call LPOINT
        push hl
        call TRAIT
        pop hl
        pop bc
        call LATCH                  ; un appui bref ne se perd pas pendant le dessin
        djnz tg7
        ld a,(TTIC)                 ; textes (ENTER clignote)
        and 4
        jr nz,tg8
        ld de,42*256+34
        ld hl,TTIT1
        call TEXTE
tg8:    ld de,50*256+33
        ld hl,TTIT2
        call TEXTE
        ld a,(NIVD)                 ; la difficulte (gauche, droite) et le niveau de depart (haut, bas)
        ld hl,TNIV0
        ld c,24
        or a
        jr z,tn1
        ld hl,TNIV1
        dec a
        jr z,tn1
        ld hl,TNIV2
        ld c,18
tn1:    push bc
        ld de,TXTBUF
        call COPIEZ
        ld hl,TNIVN
        call COPIEZ
        ld a,(NIVDEP)
        add a,'1'
        ld (de),a
        inc de
        xor a
        ld (de),a
        pop bc
        ld e,c
        ld d,58
        ld hl,TXTBUF
        jp TEXTE
NIVCHG: ld c,a                      ; A = touches ; sur le front : gauche et droite, la difficulte ; haut et bas, le niveau
        ld a,(NPREC)
        cpl
        and c
        ld b,a
        ld a,c
        ld (NPREC),a
        ld a,b
        and 0Fh
        jr z,nc0
        xor a                       ; une fleche : la demo attend encore
        ld (TDEMO),a
nc0:    ld hl,NIVD
        bit 1,b
        jr z,nc1
        ld a,(hl)
        or a
        jr z,nc1
        dec (hl)
nc1:    bit 2,b
        jr z,nc2
        ld a,(hl)
        cp 2
        jr nc,nc2
        inc (hl)
nc2:    ld hl,NIVDEP
        bit 0,b
        jr z,nc3
        ld a,(hl)
        or a
        jr z,nc3
        dec (hl)
nc3:    bit 3,b
        ret z
        ld a,(NIVN)
        dec a
        cp (hl)
        ret z
        ret c
        inc (hl)
        ret
CHARME: ld a,(E2)                   ; F5 : detail haut ou bas
        bit 5,a
        jr z,cw0
        ld hl,LOWD                  ; haut, bas, automatique, haut...
        ld a,(hl)
        inc a
        cp 3
        jr c,cw01
        xor a
cw01:   ld (hl),a
        ld hl,MDETH
        or a
        jr z,cw00
        ld hl,MDETB
        dec a
        jr z,cw00
        ld hl,MDETA
cw00:   call MSGSET
cw0:    ld a,(E2)                   ; F1 : arme precedente, F2 : arme suivante (parmi celles qu'on possede)
        and 18h
        ret z
        ld c,1
        bit 4,a
        jr z,cw1
        ld c,7
cw1:    ld a,(ARMEC)
        ld b,a
cw2:    ld a,b
        add a,c
        and 7
        ld b,a
        call BITA
        ld hl,ARMES
        and (hl)
        jr z,cw2
        ld a,b
        ld (ARMEC),a
        ld a,1
        ld (HUDS),a
        ret

LPOINT: push hl                     ; A = numero de point -> 4 octets de LOGV en DE
        ld l,a
        ld h,0
        add hl,hl
        add hl,hl
        ld bc,LOGV
        add hl,bc
        ld bc,4
        ldir
        pop hl
        ret

PROJL:  ld a,h                      ; HL = TSX + signe(HL) * ((|HL| * TSC) >> 12), |HL| < 256
        push af
        bit 7,h
        call nz,NEGHL
        ld a,l
        ld de,(TSC)
        call MUL16X8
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
        pop af
        bit 7,a
        call nz,NEGHL
        ld de,(TSX)
        add hl,de
        ret

; ------------------------------------------------------------------------------------- fondu (l'ecran qui fond, comme DOOM)
; L'ancienne image est a l'ecran, la nouvelle dans BUF (64 lignes). 32 bandes de 4 points glissent vers le bas,
; chacune avec un depart un peu decale, et decouvrent la nouvelle image.
MELT:   call ALEA                   ; departs : marche au hasard entre -15 et 0
        and 15
        neg
        ld c,a
        ld hl,MOFF
        ld b,32
fz0:    ld (hl),c
        inc hl
        push hl
        call ALEA
        pop hl
        and 3
        jr z,fz0a
        cp 3
        jr z,fz0b
        jr fz0c
fz0a:   inc c
        jr fz0c
fz0b:   dec c
fz0c:   ld a,c
        bit 7,a
        jr z,fz0z
        cp -15
        jr nc,fz0e
        ld c,-15
        jr fz0e
fz0z:   ld c,0
fz0e:   djnz fz0
fz1:    call LATCH                  ; (un appui bref pendant le fondu compte)
        ld a,1                      ; une image du fondu
        ld (MFINI),a
        xor a
fz2:    push af
        call MBANDE
        pop af
        inc a
        cp 32
        jr c,fz2
        call PAUSE                  ; environ une seconde en tout
        call PAUSE
        ld a,(MFINI)
        or a
        jr z,fz1
        ret

MBANDE: ld (MI),a                   ; bande A
        ld e,a
        ld d,0
        ld hl,MOFF
        add hl,de
        ld a,(hl)
        bit 7,a
        jr z,fb1
        inc (hl)                    ; elle attend encore
        xor a
        ld (MFINI),a
        ret
fb1:    cp 64
        ret nc
        ld b,a                      ; o
        xor a
        ld (MFINI),a
        ld a,b
        cp 8
        jr nc,fb2
        inc a
        jr fb3
fb2:    ld a,8
fb3:    add a,b                     ; n = o + pas
        cp 65
        jr c,fb4
        ld a,64
fb4:    ld (hl),a
        ld (MN),a
        sub b
        ld (MDY),a                  ; decalage de cette image
        ld a,b
        ld (MO),a
        ld a,(MI)                   ; masque (quartet) et colonne
        ld c,0F0h
        rra
        jr nc,fb5
        ld c,0Fh
fb5:    and 0Fh
        ld (MCOL),a
        ld a,(MN)                   ; lignes 63 a n : copiees de dy lignes plus haut
        ld b,a
        ld a,64
        sub b
        jr z,fb7
        ld b,a
        ld a,(MCOL)
        add a,0F0h                  ; LCD + 63 * 16 + colonne
        ld l,a
        ld h,0FFh
        ld a,(MDY)
        add a,a
        add a,a
        add a,a
        add a,a                     ; dy * 16 (dy <= 8)
        ld e,a
        ld a,l
        sub e
        ld e,a
        ld d,h
        jr nc,fb6
        dec d
fb6:    ld a,(de)
        xor (hl)
        and c
        xor (hl)
        ld (hl),a
        ld a,l
        sub 16
        ld l,a
        jr nc,fb6a
        dec h
fb6a:   ld a,e
        sub 16
        ld e,a
        jr nc,fb6b
        dec d
fb6b:   djnz fb6
fb7:    ld a,(MDY)                  ; lignes o a n - 1 : la nouvelle image
        or a
        ret z
        ld b,a
        ld a,(MO)
        ld l,a
        ld h,0
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        ld a,(MCOL)
        add a,l
        ld l,a
        push hl
        ld de,LCD
        add hl,de
        ex de,hl                    ; DE -> ecran
        pop hl
        push bc
        ld bc,BUF
        add hl,bc                   ; HL -> nouvelle image
        pop bc
fb8:    ld a,(hl)
        ex de,hl
        xor (hl)
        and c
        xor (hl)
        ld (hl),a
        ex de,hl
        push bc
        ld bc,16
        add hl,bc
        ex de,hl
        add hl,bc
        ex de,hl
        pop bc
        djnz fb8
        ret

FINNIV: ld sp,(SPJEU)               ; fin du niveau : le bilan
        call EFFBUF
        ld de,3*256+28
        ld hl,TFIN1
        call TEXTE
        ld a,(TUES)
        ld hl,NMON
        ld c,(hl)
        ld hl,TFIN2
        ld de,17*256+24
        call BILAN
        ld a,(PRIS)
        ld hl,NOBJ
        ld c,(hl)
        ld hl,TFIN3
        ld de,25*256+24
        call BILAN
        ld a,(SECR)
        ld hl,NSECR
        ld c,(hl)
        ld hl,TFIN4
        ld de,33*256+24
        call BILAN
        ld de,50*256+28
        ld hl,TFIN5
        call TEXTE
        call MELT
fn1:    call CLAVIER
        jp c,QUITTE
        call FRONTS
        bit 0,a
        jp nz,TITRE
        bit 2,a
        jr z,fn1
        ld a,(FINI)                 ; niveau suivant (sortie, ou sortie secrete) ; 0FFh : c'etait le dernier
        cp 2
        ld a,(NSUIV)
        jr nz,fn2
        ld a,(NSUIVS)
fn2:    cp 0FFh
        jr z,ECRFIN
        ld (NIVC),a
        ld a,2
        ld (ETAT),a
        call NOUVEAU
        jp BOUCLE
ECRFIN: call EFFBUF                 ; apres le dernier niveau
        ld de,14*256+30
        ld hl,TVIC1
        call TEXTE
        ld de,26*256+48
        ld hl,TVIC2
        call TEXTE
        ld de,50*256+38
        ld hl,TFIN5
        call TEXTE
        call MELT
efn1:   call CLAVIER
        jp c,QUITTE
        call FRONTS
        and 5
        jr z,efn1
        jp TITRE
RAZINV: ld hl,SANTE                 ; inventaire de depart : 100 % de sante, le poing, le pistolet et 50 balles
        ld (hl),100
        inc hl
        xor a
        ld (hl),a                   ; armure et sa sorte
        inc hl
        ld (hl),a
        inc hl
        ld (hl),2                   ; pistolet en main
        inc hl
        ld (hl),5                   ; poing et pistolet
        inc hl
        ld (hl),a                   ; pas de sac a dos
        inc hl
        ld (hl),50
        inc hl
        ld (hl),a
        inc hl
        ld (hl),a
        inc hl
        ld (hl),a
        ret                         ;@RAZINV
BILAN:  inc c                       ; libelle HL en (E, D), puis A * 100 / C en pour cent (rien a compter : 100 %)
        dec c
        jr nz,bi0
        ld a,1
        ld c,a
bi0:    push af
        push bc
        push de
        call TEXTE
        pop de
        pop bc
        pop af
        push de
        push bc
        ld l,a                      ; HL = A * 100
        ld h,0
        add hl,hl
        add hl,hl
        push hl
        add hl,hl
        add hl,hl
        add hl,hl
        ld d,h
        ld e,l
        add hl,hl
        add hl,de
        pop de
        add hl,de
        pop bc
        call DIV168
        ld a,l
        ld de,TXTBUF
        call NOMBRE
        ld a,'%'
        ld (de),a
        inc de
        xor a
        ld (de),a
        pop de
        ld a,e
        add a,52
        ld e,a
        ld hl,TXTBUF
        jp TEXTE

TXTMORT:
        ld a,(MORTT)
        cp 12
        ret c
        ld de,18*256+34
        ld hl,TMORT1
        call TEXTE
        ld de,28*256+22
        ld hl,TMORT2
        jp TEXTE


; ================================================================ objets ramasses, portes, tir, barre d'etat, arme
; ------------------------------------------------------------------------------------- portes, interrupteur, objets
UTIL:   ld ix,PORTES                ; une porte fermee a portee (72) s'ouvre ; la porte rouge veut la cle
        ld hl,PORTST
        ld a,(NPORTES)
        ld b,a
ut1:    push bc
        push hl
        ld a,(hl)
        or a
        jr nz,ut3
        ld l,(ix+4)
        ld h,(ix+5)
        ld de,(PX)
        call DIST
        ld de,73
        or a
        sbc hl,de
        jr nc,ut3
        ld l,(ix+6)
        ld h,(ix+7)
        ld de,(PY)
        call DIST
        ld de,73
        or a
        sbc hl,de
        jr nc,ut3
        ld a,(ix+3)                 ; porte a cle : rouge, bleue ou jaune
        ld c,1
        ld hl,MCLE
        cp 1
        jr z,utk
        ld c,2
        ld hl,MCLEB
        cp 3
        jr z,utk
        ld c,4
        ld hl,MCLEJ
        cp 4
        jr nz,ut2
utk:    ld a,(CLEF)
        and c
        jr nz,ut2
        call MSGSET
        jr ut3
ut2:    pop hl
        ld (hl),1
        push hl
ut3:    pop hl
        inc hl
        ld de,8
        add ix,de
        pop bc
        djnz ut1
        ld ix,TH                    ; interrupteur de sortie a portee (48) ; celui de la sortie secrete
        ld a,(NCHOSES)
        ld b,a
ut4:    ld a,(ix+0)
        ld c,1
        cp 14
        jr z,ut4a
        inc c
        cp 43
        jr nz,ut5
ut4a:   ld a,c
        ld (utf+1),a
        ld l,(ix+2)
        ld h,(ix+3)
        ld de,(PX)
        call DIST
        ld de,49
        or a
        sbc hl,de
        jr nc,ut5
        ld l,(ix+4)
        ld h,(ix+5)
        ld de,(PY)
        call DIST
        ld de,49
        or a
        sbc hl,de
        jr nc,ut5
utf:    ld a,1
        ld (FINI),a
ut5:    ld de,16
        add ix,de
        djnz ut4
        ret

ANIPORTE:
        ld ix,PORTES                ; les portes qui s'ouvrent montent de 4 par image
        ld hl,PORTST
        ld a,(NPORTES)
        ld b,a
po1:    ld a,(hl)
        cp 1
        jr nz,po3
        push hl
        push bc
        ld l,(ix+0)
        ld h,0
        add hl,hl
        add hl,hl
        ld de,HSECT+2
        add hl,de
        push hl
        ld e,(hl)
        inc hl
        ld d,(hl)
        ex de,hl
        ld de,4
        add hl,de
        ld e,(ix+1)
        ld d,(ix+2)
        push hl
        or a
        sbc hl,de
        pop hl
        ld c,0
        jp m,po2
        ex de,hl                    ; ouverte en grand
        inc c
po2:    ex de,hl
        pop hl
        ld (hl),e
        inc hl
        ld (hl),d
        pop af                      ; (BC sauve)
        ld b,a
        pop hl
        ld a,c
        or a
        jr z,po3
        ld (hl),2
po3:    inc hl
        ld de,8
        add ix,de
        djnz po1
        ret

RAMASSE:
        ld ix,TH                    ; objets a moins de 20 (sur x et sur y)
        ld a,(NCHOSES)
        ld b,a
ra1:    ld a,(ix+0)
        cp 10
        jr c,ra9
        ld l,(ix+2)
        ld h,(ix+3)
        ld de,(PX)
        call DIST
        ld de,21
        or a
        sbc hl,de
        jr nc,ra9
        ld l,(ix+4)
        ld h,(ix+5)
        ld de,(PY)
        call DIST
        ld de,21
        or a
        sbc hl,de
        jr nc,ra9
        push bc
        call PRENDRE
        pop bc
        jr c,ra9                    ; laisse sur place : decor, ou rien a y gagner
        ld a,(ix+6)                 ; les objets laisses par les ennemis ne comptent pas
        or a
        jr nz,ra8
        ld hl,PRIS
        inc (hl)
ra8:    ld (ix+0),0
        ld a,1
        ld (HUDS),a
ra9:    ld de,16
        add ix,de
        djnz ra1
        ret

; PRENDRE : l'objet IX. Retenue : il reste sur place. La table OBJT donne l'effet (1 munitions : genre, nombre ;
; 2 sante : gain, plafond ; 3 armure : valeur, sorte ; 4 cle : bit ; 5 arme : numero, munitions ; 6 sac a dos ; 7 rage ;
; 8 bonus a duree : lequel, duree ; 9 carte ; 10 lunettes) et le message.
PRENDRE:
        ld a,(ix+0)
        sub 10
        ld l,a
        ld h,0
        ld e,l
        ld d,h
        add hl,hl
        add hl,hl
        add hl,de
        ld de,OBJT
        add hl,de
        ld a,(hl)
        or a
        scf
        ret z
        inc hl
        ld b,(hl)
        inc hl
        ld c,(hl)
        inc hl
        ld e,(hl)
        inc hl
        ld d,(hl)
        push de
        call pra
        pop hl
        ret c
        call MSGSET
        or a
        ret
pra:    dec a
        jr z,PAMMO
        dec a
        jr z,PSANTE
        dec a
        jr z,PARMURE
        dec a
        jr z,PCLE
        dec a
        jr z,PARMEW
        dec a
        jp z,PSAC
        dec a
        jp z,PRAGE
        dec a
        jp z,PTEMPO
        dec a
        jp z,PCARTE
        or a                        ; lunettes : le rendu n'a pas de niveaux de lumiere, rien a changer
        ret
PAMMO:  ld a,b                      ; B = genre de munitions (1 a 4), C = nombre ; retenue : deja au plafond
        call AMMOP
        push hl
        ld a,b
        dec a
        ld e,a
        ld d,0
        ld hl,AMAXT
        add hl,de
        ld a,(SACD)
        or a
        jr z,pmm1
        ld e,4
        add hl,de
pmm1:    ld d,(hl)
        pop hl
        ld a,(hl)
        cp d
        ccf
        ret c
        add a,c
        jr c,pmm2
        cp d
        jr c,pmm3
pmm2:    ld a,d
pmm3:    ld (hl),a
        or a
        ret
AMAXT:  db 200,50,50,200, 250,100,100,250
PSANTE: ld hl,SANTE                 ; B = gain, C = plafond ; la fiole (+ 1) se prend toujours
        ld a,(hl)
        cp c
        jr c,ps1
        ld a,b
        dec a
        ret z
        scf
        ret
ps1:    add a,b
        cp c
        jr c,ps2
        ld a,c
ps2:    ld (hl),a
        or a
        ret
PARMURE:
        ld hl,ARMUR                 ; B = valeur (1 : casque, + 1 jusqu'a 200), C = sorte
        ld a,b
        dec a
        jr nz,pu1
        ld a,(hl)
        cp 200
        ccf
        ret c
        inc (hl)
        ret
pu1:    ld a,(hl)
        cp b
        ccf
        ret c
        ld (hl),b
        ld a,c
        ld (ARMTY),a
        or a
        ret
PCLE:   ld hl,CLEF
        ld a,(hl)
        or b
        ld (hl),a
        or a
        ret
PARMEW: ld a,b                      ; B = arme, C = munitions donnees avec ; deja possedee et munitions pleines : elle reste
        ld (pwn+1),a
        call BITA
        ld e,a
        ld hl,ARMES
        ld a,(hl)
        and e
        ld (pwo+1),a
        ld a,(hl)
        or e
        ld (hl),a
        ld a,b
        call ARMPTR
        ld a,(hl)
        or a
        jr z,pw1
        ld b,a
        call PAMMO
        jr nc,pw1
        ld a,(pwo+1)
        or a
        scf
        ret nz
pw1:
pwo:    ld a,0
        or a
        ret nz                      ; (retenue a zero)
pwn:    ld a,0
        ld (ARMEC),a                ; arme nouvelle : en main
        or a
        ret
PSAC:   ld a,1
        ld (SACD),a
        ld bc,1*256+10
        call PAMMO
        ld bc,2*256+4
        call PAMMO
        ld bc,3*256+1
        call PAMMO
        ld bc,4*256+20
        call PAMMO
        or a
        ret
PRAGE:  ld a,1
        ld (RAGE),a
        ld hl,SANTE
        ld a,(hl)
        cp 100
        jr nc,pg1
        ld (hl),100
pg1:    xor a
        ld (ARMEC),a
        ret
PTEMPO: ld hl,INVUL                 ; B = lequel (invulnerabilite, invisibilite, combinaison), C = duree
        ld e,b
        ld d,0
        add hl,de
        ld (hl),c
        or a
        ret
PCARTE: ld hl,VUS                   ; tous les murs sur la carte
        ld b,32
pc1:    ld (hl),0FFh
        inc hl
        djnz pc1
        or a
        ret
OBJT:                               ; objets (genres 10 a 45) : effet, deux valeurs, message
        db 1,1,10
        dw MMUN
        db 2,25,100
        dw MSOIN
        db 3,100,0
        dw MARM
        db 4,1,0
        dw MCLEP
        db 0,0,0
        dw 0
        db 5,3,8
        dw MFUSIL
        db 1,2,4
        dw MCART
        db 0,0,0
        dw 0
        db 4,2,0
        dw MCLEPB
        db 4,4,0
        dw MCLEPJ
        db 2,10,100
        dw MSERI
        db 2,1,200
        dw MFIOLE
        db 2,100,200
        dw MSPHERE
        db 3,200,1
        dw MARMB
        db 3,1,0
        dw MCASQUE
        db 1,1,50
        dw MBOITE
        db 1,2,20
        dw MBOITEC
        db 1,3,1
        dw MROQ
        db 1,3,5
        dw MCAISSE
        db 1,4,20
        dw MCELL
        db 1,4,100
        dw MBATT
        db 6,0,0
        dw MSAC
        db 5,1,0
        dw MSCIE
        db 5,4,20
        dw MMITR
        db 5,5,2
        dw MLROQ
        db 5,6,40
        dw MPLASMA
        db 5,7,40
        dw MBFG
        db 7,0,0
        dw MRAGE
        db 8,0,52
        dw MINVUL
        db 8,1,105
        dw MINVIS
        db 8,2,105
        dw MSUIT
        db 9,0,0
        dw MCARTEN
        db 10,0,0
        dw MLUN
        db 0,0,0
        dw 0
        db 0,0,0
        dw 0
        db 0,0,0
        dw 0
ARMPTR: push de                     ; A = arme -> HL = sa ligne dans ARMTAB ; garde BC et DE
        ld l,a
        ld h,0
        add hl,hl
        add hl,hl
        add hl,hl
        ld de,ARMTAB
        add hl,de
        pop de
        ret
AMMOP:  push de                     ; A = genre de munitions (1 a 4) -> HL = leur compteur ; garde BC et DE
        ld e,a
        ld d,0
        ld hl,MUNI-1
        add hl,de
        pop de
        ret
; Armes : genre de munitions (0 : aucune), nombre par coup, images entre deux coups, colonnes de visee (la cible doit
; commencer avant la premiere et finir apres la seconde), sorte (0 balles, 1 corps a corps, 2 roquette, 3 plasma, 4 BFG),
; nombre de des (5 a 15 chacun), images de flamme et de recul
ARMTAB: db 0,0,4,69,60,1,1,3
        db 0,0,1,69,60,1,1,2
        db 1,1,3,65,64,0,1,3
        db 2,1,7,73,56,0,3,3
        db 1,1,1,66,63,0,1,2
        db 3,1,6,65,64,2,0,3
        db 4,1,1,65,64,3,0,2
        db 4,40,14,65,64,4,0,3
AUTOT:  db 6,3,4,2,1,0
AUTOARME:
        ld hl,AUTOT                 ; plus de munitions : la meilleure arme qui peut encore tirer
aa1:    ld a,(hl)
        inc hl
        push hl
        ld b,a
        call BITA
        ld hl,ARMES
        and (hl)
        jr z,aa2
        ld a,b
        call ARMPTR
        ld a,(hl)
        or a
        jr z,aa3
        inc hl
        ld c,(hl)
        call AMMOP
        ld a,(hl)
        cp c
        jr c,aa2
aa3:    pop hl
        ld a,b
        ld (ARMEC),a
        ld a,1
        ld (HUDS),a
        ret
aa2:    pop hl
        jr aa1
TEMPOS: ld a,(TIC)                  ; durees des bonus (une unite toutes les 4 images), sol toxique (toutes les 8)
        and 3
        jr nz,tm3
        ld hl,INVUL
        ld b,3
tm1:    ld a,(hl)
        or a
        jr z,tm2
        dec (hl)
tm2:    inc hl
        djnz tm1
tm3:    ld a,(TIC)
        and 7
        ret nz
        ld a,(SUIT)
        or a
        ret nz
        ld a,(PSECT)
        ld e,a
        ld d,0
        ld hl,STYPE
        add hl,de
        bit 1,(hl)
        ret z
        ld a,5
        jp BLESSE
MSGSET: push hl                     ; message en haut de la vue, environ 3 secondes
        ld hl,(MSGP)                ; (le passage secret reste au moins 20 images)
        ld de,MSECRET
        or a
        sbc hl,de
        pop hl
        jr nz,ms0
        ld a,(MSGT)
        cp 26
        ret nc
ms0:    ld (MSGP),hl
        ld a,45
        ld (MSGT),a
        ld (MSGN),a                 ; a dessiner
        ret

; ------------------------------------------------------------------------------------- tir du joueur
TIR:    ld hl,COOL
        ld a,(hl)
        or a
        jr z,tr1
        dec (hl)
tr1:    ld hl,ARMEF
        ld a,(hl)
        or a
        jr z,tr2
        dec (hl)
tr2:    ld a,(ETAT)
        cp 3
        ret z
        ld a,(KEYS)
        bit 6,a
        ret z
        ld a,(COOL)
        or a
        ret nz
        ld a,(ARMEC)
        call ARMPTR
        push hl
        pop ix
        ld a,(ix+0)                 ; assez de munitions ?
        or a
        jr z,tr3
        call AMMOP
        ld a,(hl)
        cp (ix+1)
        jr nc,tr2a
        call AUTOARME
        ld a,6
        ld (COOL),a
        ld hl,MVIDE
        jp MSGSET
tr2a:   sub (ix+1)
        ld (hl),a
tr3:    ld a,(ix+2)
        ld (COOL),a
        ld a,(ix+3)
        ld (tra+1),a
        ld a,(ix+4)
        ld (trb+1),a
        ld a,(ix+7)
        ld (ARMEF),a
        ld a,(ix+6)
        ld (TROLLS),a
        ld a,(ix+5)
        ld (TKIND),a
        ld a,1
        ld (HUDS),a
        ld a,(ARMEC)                ; le poing ne fait pas de bruit
        or a
        call nz,BRUIT
        ld a,(CARTE)
        or a
        ret nz
        ld a,(TKIND)
        cp 4
        jp z,TBFG
        cp 2
        jp nc,TPROJ
        ld a,(ZL+64)                ; cible : la plus proche au milieu de la vue, devant le mur (monstre ou baril)
        ld (CIBZ),a
        ld a,(ZL+0C0h)
        ld (CIBZ+1),a
        ld hl,0
        ld (CIBP),hl
        ld ix,TH
        ld a,(NCHOSES)
        ld b,a
tr4:    ld a,(ix+0)
        or a
        jr z,tr6
        cp 17
        jr z,tr4b
        cp 10
        jr nc,tr6
        ld a,(ix+1)
        cp 4
        jr nc,tr6
        jr tr4c
tr4b:   ld a,(ix+1)                 ; baril intact
        or a
        jr nz,tr6
tr4c:   ld a,(ix+14)
tra:    cp 65
        jr nc,tr6
        ld a,(ix+15)
trb:    cp 64
        jr c,tr6
        ld l,(ix+12)
        ld h,(ix+13)
        ld de,(CIBZ)
        or a
        sbc hl,de
        jr c,tr6
        jr z,tr6
        ld l,(ix+12)
        ld h,(ix+13)
        ld (CIBZ),hl
        push ix
        pop hl
        ld (CIBP),hl
tr6:    ld de,16
        add ix,de
        djnz tr4
        ld hl,(CIBP)
        ld a,h
        or l
        ret z
        push hl
        pop ix
        ld a,(TKIND)                ; corps a corps : la cible doit etre a portee ; le poing en rage frappe 8 fois
        or a
        jr z,trd
        call PRES
        ret nc
        ld a,(ARMEC)
        or a
        jr nz,trd
        ld a,(RAGE)
        or a
        jr z,trd
        ld a,8
        ld (TROLLS),a
trd:    ld a,(TROLLS)               ; degats : autant de des (5 a 15) que l'arme en lance
        ld b,a
        ld c,0
trr:    push bc
        call ROLL
        pop bc
        add a,c
        ld c,a
        djnz trr
        ld a,(ix+0)
        cp 17
        jp nz,DEGAT
        ld a,(ix+7)                 ; baril : il saute quand il n'a plus de points de vie
        sub c
        jr c,tr7
        jr z,tr7
        ld (ix+7),a
        ret
tr7:    ld (ix+1),1
        ret
TPROJ:  ld hl,BOUL                  ; roquette ou plasma : part du joueur, droit devant
        ld b,NBOUL
tj1:    ld a,(hl)
        or a
        jr z,tj2
        ld de,8
        add hl,de
        djnz tj1
        ret
tj2:    ld (hl),40
        inc hl
        ld de,(PX)
        ld (hl),e
        inc hl
        ld (hl),d
        inc hl
        ld de,(PY)
        ld (hl),e
        inc hl
        ld (hl),d
        inc hl
        push hl
        ld a,(ANG)
        add a,64
        call SINUS
        sra a
        sra a
        sra a
        pop hl
        ld (hl),a
        inc hl
        push hl
        ld a,(ANG)
        call SINUS
        sra a
        sra a
        sra a
        pop hl
        ld (hl),a
        inc hl
        ld a,(TKIND)
        dec a
        ld (hl),a
        ret
TBFG:   ld a,2                      ; tous les ennemis en vue sont frappes
        ld (FLASH),a
        ld ix,TH
        ld a,(NCHOSES)
        ld b,a
tbg1:    push bc
        ld a,(ix+0)
        or a
        jr z,tbg9
        cp 10
        jr nc,tbg9
        ld a,(ix+1)
        cp 4
        jr nc,tbg9
        ld a,(ix+12)
        or (ix+13)
        jr z,tbg9
        ld c,120
        call DEGAT
tbg9:    pop bc
        ld de,16
        add ix,de
        djnz tbg1
        ret
DEGAT:  ld a,(ix+7)                 ; le monstre IX perd C points de vie
        sub c
        jr c,dg1
        jr z,dg1
        ld (ix+7),a
        call ALEA                   ; douleur : plus ou moins souvent selon le genre ; sinon il se reveille
        ld b,a
        call MONP
        ld de,5
        add hl,de
        ld a,b
        cp (hl)
        jr nc,dg0
        ld (ix+1),3
        ld (ix+6),4
        ret
dg0:    ld a,(ix+1)
        or a
        ret nz
        ld (ix+1),1
        ret
dg1:    ld (ix+7),0                 ; mort
        ld (ix+1),4
        ld (ix+6),10
        ld hl,TUES
        inc (hl)
        ret
ROLL:   call ALEA                   ; A = 5 a 15
        and 7
        ld c,a
        call ALEA
        and 3
        add a,c
        add a,5
        ret

; ------------------------------------------------------------------------------------- barils
; Etat (+1) : 0 intact, puis 1, 2, 3 pendant l'explosion. A la premiere image, tout ce qui est a moins de 112
; (sur le plus grand des deux ecarts) perd 112 - distance : monstres, joueur, et les autres barils sautent a leur tour.
BARIL:  ld a,(ix+1)
        or a
        ret z
        inc (ix+1)
        cp 1
        jr z,EXPLOSE
        cp 3
        ret c
        ld (ix+0),0
        ret
EXPLOSE:
        ld l,(ix+2)
        ld h,(ix+3)
        ld (EXPX),hl
        ld l,(ix+4)
        ld h,(ix+5)
        ld (EXPY),hl
EXPLOSEP:                           ; explosion au point (EXPX, EXPY)
        push ix
        ld hl,(PX)
        ld de,(PY)
        call EXDIST
        or a
        call nz,BLESSE
        ld ix,TH
        ld a,(NCHOSES)
        ld b,a
ex1:    push bc
        ld a,(ix+0)
        or a
        jr z,ex9
        cp 17
        jr z,ex3
        cp 10
        jr nc,ex9
        ld a,(ix+1)                 ; monstre vivant
        cp 4
        jr nc,ex9
        call EXDI
        or a
        jr z,ex9
        ld c,a
        call DEGAT
        jr ex9
ex3:    ld a,(ix+1)                 ; autre baril intact, a moins de 72
        or a
        jr nz,ex9
        call EXDI
        cp 40
        jr c,ex9
        ld (ix+1),1
ex9:    pop bc
        ld de,16
        add ix,de
        djnz ex1
        pop ix
        ret
EXDI:   ld l,(ix+2)
        ld h,(ix+3)
        ld e,(ix+4)
        ld d,(ix+5)
EXDIST: push de                     ; HL = x, DE = y -> A = 112 - distance au baril, 0 au-dela
        ld de,(EXPX)
        call DIST
        ex (sp),hl
        ld de,(EXPY)
        call DIST
        pop de
        ld a,h
        or d
        jr nz,exd0
        ld a,l
        cp e
        jr nc,exd1
        ld a,e
exd1:   cp 112
        jr nc,exd0
        ld c,a
        ld a,112
        sub c
        ret
exd0:   xor a
        ret

BRUIT:  ld a,(PICI)                 ; le bruit du tir reveille les monstres des zones reliees par des portes ouvertes
        call ZONEBIT
        ld (ZMASK),a
        ld c,3
br1:    ld ix,DZONES
        ld hl,PORTST
        ld a,(NPORTES)
        ld b,a
br2:    ld a,(hl)
        or a
        jr z,br3
        push hl
        push bc
        ld a,(ix+0)
        call BITA
        ld d,a
        ld a,(ix+1)
        call BITA
        or d
        ld d,a
        ld a,(ix+2)
        call BITA
        or d
        ld d,a
        ld a,(ZMASK)
        and d
        jr z,br2a
        ld a,(ZMASK)
        or d
        ld (ZMASK),a
br2a:   pop bc
        pop hl
br3:    inc hl
        inc ix
        inc ix
        inc ix
        djnz br2
        dec c
        jr nz,br1
        ld ix,TH
        ld a,(NCHOSES)
        ld b,a
br4:    ld a,(ix+0)
        or a
        jr z,br5
        cp 10
        jr nc,br5
        ld a,(ix+1)
        or a
        jr nz,br5
        ld l,(ix+2)
        ld h,(ix+3)
        ld e,(ix+4)
        ld d,(ix+5)
        call CASE
        cp 0FFh
        jr z,br5
        call ZONEBIT
        ld hl,ZMASK
        and (hl)
        jr z,br5
        ld (ix+1),1
br5:    ld de,16
        add ix,de
        djnz br4
        ret

ZONEBIT:
        ld e,a                      ; A = secteur -> A = bit de sa zone
        ld d,0
        ld hl,ZONES
        add hl,de
        ld a,(hl)
BITA:   push bc                     ; A = 1 << A
        ld b,a
        ld a,1
        inc b
ba1:    dec b
        jr z,ba2
        add a,a
        jr ba1
ba2:    pop bc
        ret

; ------------------------------------------------------------------------------------- barre d'etat
HUD:    ld a,(HUDS)
        or a
        ret z
        call HUDDESSIN
        ld hl,BUF+VUE*16
        ld de,LCD+VUE*16
        ld bc,128
        ldir
        ret

HUDDESSIN:
        xor a
        ld (HUDS),a
        ld hl,BUF+VUE*16
        ld b,16
hu1:    ld (hl),0FFh
        inc hl
        djnz hu1
        ld b,112
hu2:    ld (hl),0
        inc hl
        djnz hu2
        ld de,TXTBUF
        ld hl,TAMMO
        call COPIEZ
        ld a,(ARMEC)                ; munitions de l'arme en main (un tiret pour le poing et la tronconneuse)
        call ARMPTR
        ld a,(hl)
        or a
        jr nz,hu0
        ld a,'-'
        ld (de),a
        inc de
        jr hu0a
hu0:    call AMMOP
        ld a,(hl)
        call NOMBRE
hu0a:
        ld hl,THP
        call COPIEZ
        ld a,(SANTE)
        call NOMBRE
        ld hl,TARM
        call COPIEZ
        ld a,(ARMUR)
        call NOMBRE
        ld a,'%'
        ld (de),a
        inc de
        xor a
        ld (de),a
        ld de,(VUE+2)*256+1
        ld hl,TXTBUF
        call TEXTE
        ld hl,BUF+(VUE+2)*16+15     ; les cles : rouge a gauche, bleue au milieu, jaune a droite
        ld de,CLEICO
        ld b,5
hu3:    push bc
        ld a,(CLEF)
        ld c,a
        ld b,0
        ld a,(de)
        bit 0,c
        jr z,hu3a
        ld b,a
hu3a:   rrca
        rrca
        rrca
        bit 1,c
        jr z,hu3b
        or b
        ld b,a
        and 1Fh
hu3b:   and 18h
        rrca
        rrca
        rrca
        bit 2,c
        jr z,hu3c
        or b
        ld b,a
hu3c:   ld (hl),b
        inc de
        push de
        ld de,16
        add hl,de
        pop de
        pop bc
        djnz hu3
        ret
CLEICO: db 0C0h,0C0h,080h,0C0h,080h

COPIEZ: ld a,(hl)                   ; recopie la chaine HL en DE (sans le 0)
        or a
        ret z
        ld (de),a
        inc hl
        inc de
        jr COPIEZ

NOMBRE: ld c,0                      ; A (0 a 255) en decimal, en DE, sans zeros devant
        ld b,100
        call nb1
        ld b,10
        call nb1
        add a,'0'
        ld (de),a
        inc de
        ret
nb1:    ld h,'0'-1
nb2:    inc h
        sub b
        jr nc,nb2
        add a,b
        ld l,a
        ld a,h
        cp '0'
        jr nz,nb3
        ld a,c
        or a
        jr z,nb4
        ld a,h
nb3:    ld (de),a
        inc de
        ld c,1
nb4:    ld a,l
        ret

MESSAGE:
        ld a,(MSGT)
        or a
        ret z
        dec a
        ld (MSGT),a
        ld a,(MSGN)                 ; nouveau message : ecrit une fois par le systeme (dans les lignes de la barre
        or a                        ; d'etat, qui est refaite ensuite) et garde dans MSGBUF
        jr z,mg1
        xor a
        ld (MSGN),a
        ld hl,BUF+VUE*16
        ld b,112
mg0:    ld (hl),a
        inc hl
        djnz mg0
        ld de,VUE*256+1
        ld hl,(MSGP)
        call TEXTE
        ld a,(PENCOL)               ; largeur du texte en octets
        add a,7
        rrca
        rrca
        rrca
        and 1Fh
        ld (MSGW),a
        ld hl,BUF+VUE*16
        ld de,MSGBUF
        ld bc,112
        ldir
        ld a,1
        ld (HUDS),a
mg1:    ld hl,MSGBUF                ; le texte garde, sur les 7 premieres lignes de la vue
        ld de,BUF
        ld a,7
mg2:    push af
        push hl
        push de
        ld a,(MSGW)
        ld c,a
        ld b,0
        ldir
        pop hl
        ld de,16
        add hl,de
        ex de,hl
        pop hl
        ld bc,16
        add hl,bc
        pop af
        dec a
        jr nz,mg2
        ret
; ------------------------------------------------------------------------------------- arme et etiquette
ARME:   ld c,0                      ; recul pendant la flamme, balancement en marchant
        ld a,(ARMEF)
        cp 3
        jr c,ar0
        ld c,2
ar0:    ld a,(MOUVE)
        or a
        jr z,ar0a
        ld a,(TIC)
        and 4
        rrca
        rrca
        add a,c
        ld c,a
ar0a:   ld a,c
        ld (TMPW),a
        ld a,ARMEH
        sub c
        ld b,a
        ld a,c
        add a,ARMEY
        ld l,a
        ld h,0
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        ld de,BUF+7
        add hl,de
        push hl
        ld a,(ARMEC)
        add a,a
        ld e,a
        ld d,0
        ld hl,ARMSPR
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)
        pop hl
ar1:    ld a,(de)
        and (hl)
        inc de
        ld c,a
        inc hl
        ld a,(de)
        and (hl)
        inc de
        ld (hl),a
        dec hl
        ld a,(de)
        or c
        inc de
        ld (hl),a
        inc hl
        ld a,(de)
        or (hl)
        inc de
        ld (hl),a
        push de
        ld de,15
        add hl,de
        pop de
        djnz ar1
        ld a,(ARMEF)                ; la flamme au bout du canon
        cp 2
        ret c
        ld a,(TMPW)
        add a,ARMEY-FLAMH
        ld l,a
        ld h,0
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        ld de,BUF+7
        add hl,de
        push hl
        ld a,(ARMEC)
        add a,a
        ld e,a
        ld d,0
        ld hl,ARMFL
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)
        pop hl
        ld a,d
        or e
        ret z
        ld b,FLAMH
ar2:    ld a,(de)
        or (hl)
        ld (hl),a
        inc de
        inc hl
        ld a,(de)
        or (hl)
        ld (hl),a
        inc de
        push de
        ld de,15
        add hl,de
        pop de
        djnz ar2
        ret

ETIQUETTE:
        ld hl,BUF+16+14             ; DEMO en haut a droite
        ld de,LIBELLE
        ld b,5
eq1:    ld a,(de)
        or (hl)
        ld (hl),a
        inc hl
        inc de
        ld a,(de)
        or (hl)
        ld (hl),a
        inc de
        push de
        ld de,15
        add hl,de
        pop de
        djnz eq1
        ret

; ------------------------------------------------------------------------------------- traits
TRAIT:  ld hl,(LX0)                 ; rejet : les deux bouts du meme cote de la vue
        ld de,(LY0)
        call CODE
        push af
        ld hl,(LX1)
        ld de,(LY1)
        call CODE
        pop bc
        ld c,a
        and b
        ret nz
        ld a,c
        or b
        jr nz,trc
        ld a,(LMODE)
        bit 1,a
        jp z,TRAITR                 ; tout dedans, sans pointilles : trait rapide
        jp TRAITL
trc:    ld a,(LMODE)                ; un bout dehors. Pointilles (carte) : point par point
        bit 1,a
        jp nz,TRAITL
        ld a,b
        or a
        jr z,trc1
        ld a,c
        or a
        jp nz,TRAITL                ; les deux bouts dehors : point par point
        ld hl,(LX0)                 ; on part du bout qui est dans la vue
        ld de,(LX1)
        ld (LX1),hl
        ld (LX0),de
        ld hl,(LY0)
        ld de,(LY1)
        ld (LY1),hl
        ld (LY0),de
trc1:   call RAMENE                 ; l'autre bout est ramene au bord de la vue : trait rapide
        jp TRAITR

; RAMENE : (LX0, LY0) dans la vue, (LX1, LY1) dehors. Le second point est ramene au dernier point de la vue,
; en coupant neuf fois en deux l'intervalle entre un point interieur et un point exterieur.
RAMENE: ld hl,(LX0)
        ld (LQX),hl
        ld hl,(LY0)
        ld (LQY),hl
        ld b,9
rm1:    push bc
        ld hl,(LQX)
        ld de,(LX1)
        add hl,de
        sra h
        rr l
        ld (LMX),hl
        ld hl,(LQY)
        ld de,(LY1)
        add hl,de
        sra h
        rr l
        ld (LMY),hl
        ex de,hl
        ld hl,(LMX)
        call CODE
        or a
        ld hl,(LMX)
        ld de,(LMY)
        jr nz,rm2
        ld (LQX),hl                 ; milieu dans la vue : nouveau point interieur
        ld (LQY),de
        jr rm3
rm2:    ld (LX1),hl
        ld (LY1),de
rm3:    pop bc
        djnz rm1
        ld hl,(LQX)
        ld (LX1),hl
        ld hl,(LQY)
        ld (LY1),hl
        ret

TRAITL: xor a                       ; point par point ; le trait s'arrete des qu'il ressort de la vue
        ld (LETAT),a
        ld hl,(LX1)
        ld de,(LX0)
        or a
        sbc hl,de
        ld a,1
        bit 7,h
        jr z,tl1
        call NEGHL
        ld a,0FFh
tl1:    ld (LDX),hl
        ld (LSX),a
        ld hl,(LY1)
        ld de,(LY0)
        or a
        sbc hl,de
        ld a,1
        bit 7,h
        jr z,tl2
        call NEGHL
        ld a,0FFh
tl2:    ld (LDY),hl
        ld (LSY),a
        ld hl,(LDX)
        ld de,(LDY)
        or a
        sbc hl,de
        ld (LERR),hl
tl3:    call TPOINT
        ld a,(LETAT)
        cp 2
        ret z
        ld hl,(LX0)
        ld de,(LX1)
        or a
        sbc hl,de
        jr nz,tl4
        ld hl,(LY0)
        ld de,(LY1)
        or a
        sbc hl,de
        ret z
tl4:    ld hl,(LERR)                ; e2 = 2 err
        add hl,hl
        ld (TMPW),hl
        ld de,(LDY)                 ; e2 > -dy : err -= dy, x += sx
        add hl,de
        bit 7,h
        jr nz,tl5
        ld a,h
        or l
        jr z,tl5
        ld hl,(LERR)
        ld de,(LDY)
        or a
        sbc hl,de
        ld (LERR),hl
        ld hl,(LX0)
        ld a,(LSX)
        call ADDS8
        ld (LX0),hl
tl5:    ld hl,(TMPW)                ; e2 < dx : err += dx, y += sy
        ld de,(LDX)
        or a
        sbc hl,de
        bit 7,h
        jr z,tl3
        ld hl,(LERR)
        ld de,(LDX)
        add hl,de
        ld (LERR),hl
        ld hl,(LY0)
        ld a,(LSY)
        call ADDS8
        ld (LY0),hl
        jr tl3

; TRAITR : les deux bouts dans la vue. Bresenham sur 8 bits, adresse et masque suivis pas a pas ; les sens
; sont ecrits dans les instructions (code modifie). Visibilite par colonne : VISC (objet) ou VIS1 (toujours).
TRAITR: ld a,(LMODE)
        rrca
        ld a,HIGH(VISC)
        jr c,rq0
        ld a,HIGH(VIS1)
rq0:    ld (txv+2),a
        ld (tyv+2),a
        ld a,(LX0)
        ld d,a                      ; D = x
        ld a,(LX1)
        sub d
        ld c,09h                    ; rrc c, inc hl, inc d : vers la droite
        ld e,23h
        ld h,14h
        jr nc,rq1
        neg
        ld c,01h                    ; rlc c, dec hl, dec d : vers la gauche
        ld e,2Bh
        ld h,15h
rq1:    ld (TDX),a
        ld a,c
        ld (txr+1),a
        ld (tyr+1),a
        ld a,e
        ld (txh),a
        ld (tyh),a
        ld a,h
        ld (txd),a
        ld (tyd),a
        ld a,(LY0)
        ld e,a
        ld a,(LY1)
        sub e
        ld c,0C6h                   ; add a,16 et inc h : vers le bas
        ld h,24h
        jr nc,rq2
        neg
        ld c,0D6h                   ; sub 16 et dec h : vers le haut
        ld h,25h
rq2:    ld (TDY),a
        ld a,c
        ld (txy),a
        ld (tyy),a
        ld a,h
        ld (txyh),a
        ld (tyyh),a
        ld l,e                      ; HL = BUF + y * 16 + x / 8
        ld h,TYP
        ld a,(hl)
        set 6,l
        ld h,(hl)
        ld l,a
        ld a,d
        rrca
        rrca
        rrca
        and 1Fh
        add a,l
        ld l,a
        jr nc,rq3
        inc h
rq3:    ld bc,BUF
        add hl,bc
        ld a,d
        and 7
        ld c,a
        ld b,0
        push hl
        ld hl,MASQUES
        add hl,bc
        ld c,(hl)
        pop hl
        ld a,(TDX)
        ld b,a
        ld a,(TDY)
        cp b
        jr nc,rq4
        ld (txs+1),a                ; x domine : B = dx + 1, E = dx / 2
        ld a,b
        ld (txa+1),a
        srl a
        ld e,a
        inc b
TRXL:   ld a,d
        ld (txv+1),a
txv:    ld a,(VISC)
        or a
        jr z,tx1
        ld a,c
        or (hl)
        ld (hl),a
tx1:
txd:    inc d
txr:    rrc c
        jr nc,tx2
txh:    inc hl
tx2:    ld a,e
txs:    sub 0
        ld e,a
        jr nc,tx3
txa:    add a,0
        ld e,a
        ld a,l
txy:    add a,16
        ld l,a
        jr nc,tx3
txyh:   inc h
tx3:    djnz TRXL
        ret
rq4:    ld (tya+1),a                ; y domine : B = dy + 1, E = dy / 2
        ld e,a
        srl e
        ld a,b
        ld (tys+1),a
        ld a,(TDY)
        ld b,a
        inc b
TRYL:   ld a,d
        ld (tyv+1),a
tyv:    ld a,(VISC)
        or a
        jr z,ty1
        ld a,c
        or (hl)
        ld (hl),a
ty1:    ld a,l
tyy:    add a,16
        ld l,a
        jr nc,ty2
tyyh:   inc h
ty2:    ld a,e
tys:    sub 0
        ld e,a
        jr nc,ty3
tya:    add a,0
        ld e,a
tyd:    inc d
tyr:    rrc c
        jr nc,ty3
tyh:    inc hl
ty3:    djnz TRYL
        ret
TDX:    db 0
TDY:    db 0

CODE:   ld c,0                      ; HL = x, DE = y -> A : 1 a gauche, 2 a droite, 4 au-dessus, 8 au-dessous
        bit 7,h
        jr z,tq1
        set 0,c
        jr tq2
tq1:    ld a,h
        or a
        jr nz,tq1a
        ld a,l
        cp 128
        jr c,tq2
tq1a:   set 1,c
tq2:    bit 7,d
        jr z,tq3
        set 2,c
        jr tq4
tq3:    ld a,d
        or a
        jr nz,tq3a
        ld a,(VMAX)
        ld b,a
        ld a,e
        cp b
        jr c,tq4
tq3a:   set 3,c
tq4:    ld a,c
        ret

TPOINT: ld hl,(LX0)                 ; le point (LX0, LY0)
        ld a,h
        or a
        jr nz,tp9
        ld a,l
        cp 128
        jr nc,tp9
        ld c,a
        ld hl,(LY0)
        ld a,h
        or a
        jr nz,tp9
        ld a,(VMAX)
        ld b,a
        ld a,l
        cp b
        jr nc,tp9
        ld b,a
        ld hl,LETAT                 ; dans la vue
        ld (hl),1
        ld a,(LMODE)
        or a
        jr z,tp3
        bit 1,a
        jr z,tp1
        ld hl,LCNT                  ; pointilles : un point sur deux
        inc (hl)
        bit 0,(hl)
        ret z
tp1:    ld a,(LMODE)
        bit 0,a
        jr z,tp3
        ld l,c                      ; derriere le mur de cette colonne ?
        ld h,ZLH
        ld e,(hl)
        set 7,l
        ld d,(hl)
        ld hl,(LZS)
        or a
        sbc hl,de
        ret c
        ret z
tp3:    ld l,b
        ld h,TYP
        ld e,(hl)
        set 6,l
        ld d,(hl)
        ld a,c
        rrca
        rrca
        rrca
        and 1Fh
        ld l,a
        ld h,0
        add hl,de
        ld de,BUF
        add hl,de
        ld a,c
        and 7
        ld e,a
        ld d,0
        push hl
        ld hl,MASQUES
        add hl,de
        ld a,(hl)
        pop hl
        or (hl)
        ld (hl),a
        ret
tp9:    ld hl,LETAT                 ; hors de la vue apres y etre passe : fin du trait
        ld a,(hl)
        or a
        ret z
        ld (hl),2
        ret

; ------------------------------------------------------------------------------------- textes (recopies par TEXTE)
TTIT1:  db "ENTER : JOUER",0
TTIT2:  db "EXIT : QUITTER",0
TNIVN:  db "   NIVEAU ",0
TVIC1:  db "FIN DE L'EPISODE",0
TVIC2:  db "BRAVO !",0
TNIV0:  db "< FACILE >",0
TNIV1:  db "< NORMAL >",0
TNIV2:  db "< DIFFICILE >",0
TFIN1:  db "NIVEAU TERMINE",0
TFIN2:  db "ENNEMIS",0
TFIN3:  db "OBJETS",0
TFIN4:  db "SECRETS",0
TFIN5:  db "ENTER : SUITE",0
TMORT1: db "VOUS ETES MORT",0
TMORT2: db "ENTER : RECOMMENCER",0
MSECRET: db "PASSAGE SECRET !",0
MVIDE:  db "PLUS DE MUNITIONS",0
MDETB:  db "DETAIL BAS",0
MDETH:  db "DETAIL HAUT",0
MDETA:  db "DETAIL AUTO",0
TAMMO:  db "AMMO ",0
THP:    db "  HEALTH ",0
TARM:   db "%  ARMOR ",0
MCLE:   db "IL FAUT LA CLE ROUGE",0
MCLEB:  db "IL FAUT LA CLE BLEUE",0
MCLEJ:  db "IL FAUT LA CLE JAUNE",0
MMUN:   db "UN CHARGEUR",0
MSOIN:  db "UNE TROUSSE DE SOINS",0
MARM:   db "UNE ARMURE",0
MCLEP:  db "LA CLE ROUGE",0
MCLEPB: db "LA CLE BLEUE",0
MCLEPJ: db "LA CLE JAUNE",0
MFUSIL: db "UN FUSIL A POMPE !",0
MCART:  db "DES CARTOUCHES",0
MSERI:  db "UNE SERINGUE",0
MFIOLE: db "UNE FIOLE DE SANTE",0
MSPHERE: db "LA SPHERE DE VIE !",0
MARMB:  db "UNE ARMURE LOURDE !",0
MCASQUE: db "UN CASQUE",0
MBOITE: db "UNE BOITE DE BALLES",0
MBOITEC: db "UNE BOITE DE CARTOUCHES",0
MROQ:   db "UNE ROQUETTE",0
MCAISSE: db "UNE CAISSE DE ROQUETTES",0
MCELL:  db "UNE CELLULE",0
MBATT:  db "UNE BATTERIE",0
MSAC:   db "UN SAC A DOS !",0
MSCIE:  db "UNE TRONCONNEUSE !",0
MMITR:  db "UNE MITRAILLEUSE !",0
MLROQ:  db "UN LANCE-ROQUETTES !",0
MPLASMA: db "UN FUSIL A PLASMA !",0
MBFG:   db "LE CANON BFG !",0
MRAGE:  db "RAGE !",0
MINVUL: db "INVULNERABLE !",0
MINVIS: db "INVISIBLE",0
MSUIT:  db "UNE COMBINAISON",0
MCARTEN: db "LA CARTE DU NIVEAU",0
MLUN:   db "DES LUNETTES",0
