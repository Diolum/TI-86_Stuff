; =====================================================================================================
; Partie 2 : des boules qui rebondissent dans une piece en 3D. Physique en virgule fixe (pesanteur, rebonds sur le
; sol et les murs, chocs entre boules), boules ombrees triees en profondeur, ombres au sol, perspective.
; Fleches : tourner autour de la piece et changer la hauteur de vue ; + et - : approcher, eloigner.
; =====================================================================================================
BOULES_BANK equ 5
        bank BOULES_BANK
        org 4000h

NB      equ 8                   ; boules
BR      equ 12                  ; rayon (unites)
ROOM    equ 60                  ; demi-cote de la piece (x, z de -60 a 60)
FLOOR   equ -44                 ; sol (y)
CEIL    equ 50

bvDIST  equ SVARS+2             ; distance de la camera (2 octets)
bvIDLE  equ SVARS+4             ; tops sans fleche (2 octets)
bvN     equ SVARS+7
bvYAW16 equ SVARS+8             ; lacet et tangage sur 16 bits (65536 pas par tour)
bvPIT16 equ SVARS+10
bvTMP   equ SVARS+16            ; 32 octets
bvCOL   equ SVARS+48            ; colonnes de vM (9 octets)

; boule : x, y, z (8.8 : 2 octets chacun), vx, vy, vz (8.8), puis ecran : x, y, rayon, ombre x, y, rayon x, rayon y,
; profondeur (2 octets)
BALLS   equ WORK                ; NB x 24 octets
BSZ     equ 24
BX      equ 0
BY      equ 2
BZ      equ 4
BVX     equ 6
BVY     equ 8
BVZ     equ 10
BSX     equ 12                  ; x ecran (2 octets)
BSY     equ 14                  ; y ecran (2 octets)
BSR     equ 16                  ; rayon ecran
BHX     equ 17                  ; ombre : x (2 octets)
BHY     equ 19                  ; y (2 octets)
BHR     equ 21                  ; rayon de l'ombre
BDEP    equ 22                  ; profondeur (2 octets)
BORD    equ WORK+200            ; ordre d'affichage
SPRTMP  equ WORK+640            ; masques d'un lutin en cours de fabrication (128 octets)
GXC     equ WORK+210            ; grille du sol : 7 x (contributions X, Y, Z sur 16 bits) pour x
GZC     equ WORK+260            ; 7 x 6 pour z
GYC     equ WORK+310            ; sol et plafond : 2 x 6
CORN    equ WORK+330            ; 8 coins projetes (x, y 16 bits) + profondeur
PTMP    equ WORK+400            ; point tourne (X, Y, Z)

BOULES_INIT:
        ld a,3                  ; message pendant la fabrication des boules (deux secondes environ)
        call SETTEXT
        ld hl,BMSG
        ld de,13*256+28
        call BIGTEXT
        call FLIP
        call BMAKE
        ld hl,24*256
        ld (bvPIT16),hl
        ld hl,20*256
        ld (bvYAW16),hl
        ld hl,250
        ld (bvDIST),hl
        ld hl,600
        ld (bvIDLE),hl
        ld hl,117               ; focale
        ld (vLF),hl
        ld a,8
        ld (vZNEAR),a
        ld a,33
        ld (vHOR),a
        ld ix,BALLS             ; boules : positions et vitesses de depart
        ld hl,BINIT
        ld b,NB
.b:     push bc
        ld a,(hl)
        ld (ix+BX+1),a
        inc hl
        ld a,(hl)
        ld (ix+BY+1),a
        inc hl
        ld a,(hl)
        ld (ix+BZ+1),a
        inc hl
        xor a
        ld (ix+BX),a
        ld (ix+BY),a
        ld (ix+BZ),a
        ld a,(hl)               ; vitesses en 1/64 d'unite par top
        call .v
        ld (ix+BVX),e
        ld (ix+BVX+1),d
        inc hl
        ld a,(hl)
        call .v
        ld (ix+BVY),e
        ld (ix+BVY+1),d
        inc hl
        ld a,(hl)
        call .v
        ld (ix+BVZ),e
        ld (ix+BVZ+1),d
        inc hl
        ld de,BSZ
        add ix,de
        pop bc
        djnz .b
        ret
.v:     ld e,a                  ; DE = A x 4 (8.8 : A / 64)
        rla
        sbc a,a
        ld d,a
        sla e
        rl d
        sla e
        rl d
        ret

BOULES_FRAME:
        call BVKEYS
        call BPHYS
        call BCOLL
        ld de,0                 ; fond blanc
        call FILLPAIR
        call MATRIX16
        call BGRID
        call BFACES             ; faces de la piece tournees vers la camera
        xor a                   ; aretes du fond (aucune de leurs faces n'est vue de face) : derriere les boules
        call BROOM
        call BPROJ
        call BSORT
        call BSHADOWS
        call BDRAWB
        ld a,1                  ; aretes des faces vues de face : devant les boules
        jp BROOM

; ------------------------------------------------------------------ lutins des boules
; A l'entree de la partie, chaque boule de rayon 1 a 12 est dessinee par le noyau (BALL) en 8 positions dans
; l'octet, puis recopiee en RAM (page 1 vue en 8000h) : pour chaque ligne et chaque octet, masque inverse, plan
; fonce, plan clair. Ensuite une boule ne coute qu'une recopie masquee.
SPRP    equ 41h                 ; page de RAM des lutins
SPRI    equ WORK+420            ; adresses : 12 rayons x 8 decalages x 2 octets
MAXR    equ 12
BMAKE:  ld a,SPRP
        out (6),a
        ld hl,8000h
        ld (bvTMP+12),hl        ; prochaine adresse libre
        ld ix,SPRI
        ld a,1
.r:     ld (bvTMP+14),a         ; rayon
        xor a
.s:     ld (bvTMP+15),a         ; decalage
        ld hl,(bvTMP+12)
        ld (ix+0),l
        ld (ix+1),h
        inc ix
        inc ix
        push ix
        call BMK1
        pop ix
        ld a,(bvTMP+15)
        inc a
        cp 8
        jr c,.s
        ld a,(bvTMP+14)
        inc a
        cp MAXR+1
        jr c,.r
        ret
; un lutin : rayon r, decalage s ; largeur en octets W = (2r + 1 + s + 7) / 8
BMK1:   ld a,(bvTMP+14)
        add a,a
        inc a
        ld (bvTMP+16),a         ; lignes
        ld hl,bvTMP+15
        add a,(hl)
        add a,7
        rrca
        rrca
        rrca
        and 1Fh
        ld (bvTMP+17),a         ; octets par ligne
        ld de,0                 ; masque : disque plein, plan fonce
        call FILLPAIR
        call .ctr
        ld a,6
        call SETSHADE
        ld a,(bvTMP+14)
        call FILLCIRC
        ld hl,(vDRAW-1)         ; H = paire de dessin : copie des masques (inverses) dans une zone de passage
        ld l,0
        ld de,SPRTMP
        ld a,(bvTMP+16)
        ld b,a
.mr:    push bc
        push hl
        ld a,(bvTMP+17)
        ld b,a
.mb:    ld a,(hl)
        cpl
        ld (de),a
        inc de
        inc l
        djnz .mb
        pop hl
        ld a,l
        add a,16
        ld l,a
        jr nc,.mn
        inc h
.mn:    pop bc
        djnz .mr
        ld de,0                 ; la boule ombree
        call FILLPAIR
        call .ctr
        ld a,(bvTMP+14)
        call BALL
        ld a,SPRP               ; (BALL a pu changer la page vue en 8000h)
        out (6),a
        ld hl,(vDRAW-1)
        ld l,0
        ld de,(bvTMP+12)
        ld ix,SPRTMP
        ld a,(bvTMP+16)
        ld b,a
.r:     push bc
        push hl
        ld a,(bvTMP+17)
        ld b,a
.b:     ld a,(ix+0)             ; masque inverse, plan fonce, plan clair
        ld (de),a
        inc de
        inc ix
        ld a,(hl)
        ld (de),a
        inc de
        set 2,h
        ld a,(hl)
        ld (de),a
        inc de
        res 2,h
        inc l
        djnz .b
        pop hl
        ld a,l
        add a,16
        ld l,a
        jr nc,.n
        inc h
.n:     pop bc
        djnz .r
        ld (bvTMP+12),de
        ret
.ctr:   ld a,(bvTMP+14)         ; centre : (r + s, r)
        ld l,a
        ld h,0
        ld (vCCY),hl
        ld a,(bvTMP+15)
        add a,l
        ld l,a
        ld (vCCX),hl
        ret

; BLIT : boule de rayon A (1 a 12) centree en (vCCX, vCCY), par son lutin ; coupee aux bords de l'ecran
BLIT:   ld (bvTMP+14),a
        ld c,a
        ld b,0
        ld hl,(vCCX)            ; gauche = cx - r
        or a
        sbc hl,bc
        ld a,l
        and 7
        ld (bvTMP+15),a         ; decalage
        sra h                   ; octet de gauche (signe)
        rr l
        sra h
        rr l
        sra h
        rr l
        ld a,h                  ; tout a gauche ou tout a droite : rien
        inc a
        cp 2
        ret nc
        ld a,l
        ld (bvTMP+18),a
        ld hl,(vCCY)            ; haut = cy - r
        or a
        sbc hl,bc
        ld (bvTMP+20),hl
        ld a,(bvTMP+14)         ; lignes et octets
        add a,a
        inc a
        ld (bvTMP+16),a
        ld hl,bvTMP+15
        add a,(hl)
        add a,7
        rrca
        rrca
        rrca
        and 1Fh
        ld (bvTMP+17),a
        ld a,(bvTMP+14)         ; adresse du lutin : SPRI + 16 (r - 1) + 2 s
        dec a
        add a,a
        add a,a
        add a,a
        ld hl,bvTMP+15
        add a,(hl)
        add a,a
        ld e,a
        ld d,0
        ld hl,SPRI
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)               ; DE = lutin
        ld a,SPRP
        out (6),a
        ld a,(bvTMP+16)
        ld b,a
.row:   push bc
        ld hl,(bvTMP+20)        ; ligne dans l'ecran ?
        ld a,h
        or a
        jr nz,.skip
        ld a,l
        cp 64
        jr nc,.skip
        push de
        ld e,a
        call ROWADDR
        pop de
        ld a,(bvTMP+18)         ; premier octet (signe)
        ld c,a
        ld a,(bvTMP+17)
        ld b,a
.b:     ld a,c
        cp 16
        jr nc,.out              ; hors de l'ecran
        push hl
        add a,l
        ld l,a
        ld a,(de)               ; masque inverse
        ld ixh,a
        inc de
        ld a,(hl)
        and ixh
        ex de,hl
        or (hl)
        ex de,hl
        ld (hl),a
        inc de
        set 2,h
        ld a,(hl)
        and ixh
        ex de,hl
        or (hl)
        ex de,hl
        ld (hl),a
        inc de
        pop hl
        jr .nb
.out:   inc de
        inc de
        inc de
.nb:    inc c
        djnz .b
        jr .nr
.skip:  ld a,(bvTMP+17)         ; ligne hors ecran : on saute ses octets
        ld l,a
        add a,a
        add a,l
        add a,e
        ld e,a
        jr nc,.nr
        inc d
.nr:    ld hl,(bvTMP+20)
        inc hl
        ld (bvTMP+20),hl
        pop bc
        djnz .row
        ret

; ------------------------------------------------------------------ touches
BVKEYS: ld a,(vDT)
        ld c,a
        ld a,(vKEYS)
        ld b,a
        and 0Fh
        jr z,.auto
        ld hl,0
        ld (bvIDLE),hl
        ld a,c                  ; 2 pas par top (512 sur 16 bits)
        add a,a
        ld d,a
        ld e,0
        bit K_LEFT,b
        jr z,.l
        ld hl,(bvYAW16)
        add hl,de
        ld (bvYAW16),hl
.l:     bit K_RIGHT,b
        jr z,.r
        ld hl,(bvYAW16)
        or a
        sbc hl,de
        ld (bvYAW16),hl
.r:     ld hl,(bvPIT16)         ; tangage de 6 a 56 pas
        bit K_UP,b
        jr z,.u
        add hl,de
        push hl
        push de
        ld de,56*256
        or a
        sbc hl,de
        pop de
        pop hl
        jr c,.u
        ld hl,56*256
.u:     bit K_DOWN,b
        jr z,.d
        or a
        sbc hl,de
        jr c,.d0
        push hl
        push de
        ld de,6*256
        sbc hl,de
        pop de
        pop hl
        jr nc,.d
.d0:    ld hl,6*256
.d:     ld (bvPIT16),hl
        jr .z
.auto:  ld hl,(bvIDLE)
        ld e,c
        ld d,0
        add hl,de
        ld (bvIDLE),hl
        ld de,400
        or a
        sbc hl,de
        jr c,.z
        ld l,c                  ; tourne seul : 1/2 pas par top (128 sur 16 bits)
        ld h,0
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        ex de,hl
        ld hl,(bvYAW16)
        add hl,de
        ld (bvYAW16),hl
.z:     ld a,(vKEYS)
        ld b,a
        ld hl,(bvDIST)
        ld a,(vDT)
        add a,a
        ld e,a
        ld d,0
        bit K_PLUS,b
        jr z,.p
        or a
        sbc hl,de
        ld a,h
        or a
        jr nz,.p
        ld a,l
        cp 170
        jr nc,.p
        ld hl,170
.p:     bit K_MINUS,b
        jr z,.m
        add hl,de
        push hl
        ld de,400
        or a
        sbc hl,de
        pop hl
        jr c,.m
        ld hl,400
.m:     ld (bvDIST),hl
        ld hl,(bvYAW16)
        ld (vYAW16),hl
        ld hl,(bvPIT16)
        call NEGHL
        ld (vPITCH16),hl
        ld hl,0
        ld (vROLL16),hl
        ret

; ------------------------------------------------------------------ physique (une image de vDT tops)
; Pesanteur, deplacement, rebonds sur le sol et les murs ; une boule qui ne rebondit presque plus est relancee.
BPHYS:  ld ix,BALLS
        ld b,NB
.b:     push bc
        ld a,(vDT)              ; pesanteur : vy -= 6 dt
        ld b,a
        ld l,(ix+BVY)
        ld h,(ix+BVY+1)
        ld de,-6
.g:     add hl,de
        djnz .g
        ld (ix+BVY),l
        ld (ix+BVY+1),h
        ld c,BX                 ; trois axes
        call .axis
        ld c,BY
        call .axis
        ld c,BZ
        call .axis
        ld de,BSZ
        add ix,de
        pop bc
        djnz .b
        ret
; axe C : position += vitesse x dt ; bornes : x, z de -ROOM+BR a ROOM-BR ; y de FLOOR+BR a CEIL-BR
.axis:  push ix
        pop iy
        ld b,0
        add iy,bc               ; IY -> position, IY+6 -> vitesse
        ld e,(iy+6)
        ld d,(iy+7)
        ld a,(vDT)
        ld b,a
        ld l,(iy+0)
        ld h,(iy+1)
.m:     add hl,de
        djnz .m
        ld (iy+0),l
        ld (iy+1),h
        ld a,c
        cp BY
        ld a,-ROOM+BR
        ld e,ROOM-BR
        jr nz,.lim
        ld a,FLOOR+BR
        ld e,CEIL-BR
.lim:   ld d,a                  ; D = minimum, E = maximum (octets signes)
        ld a,h
        sub d                   ; trop bas ?
        jp po,.n1
        xor 80h
.n1:    jp m,.low
        ld a,e
        sub h                   ; trop haut ?
        jp po,.n2
        xor 80h
.n2:    ret p
        ld (iy+1),e             ; contre le maximum : vitesse vers le bas
        ld (iy+0),0
        ld l,(iy+6)
        ld h,(iy+7)
        bit 7,h
        ret nz
        call NEGHL
        ld (iy+6),l
        ld (iy+7),h
        ret
.low:   ld (iy+1),d             ; contre le minimum : vitesse vers le haut, un peu amortie
        ld (iy+0),0
        ld l,(iy+6)
        ld h,(iy+7)
        bit 7,h
        ret z
        call NEGHL
        ld a,c
        cp BY
        jr nz,.st
        ld de,-4                ; sol : perte, puis relance si le rebond est trop faible
        add hl,de
        ld de,-300
        add hl,de
        jr c,.ok
        ld hl,300+120
        jr .st
.ok:    ld de,300
        add hl,de
.st:    ld (iy+6),l
        ld (iy+7),h
        ret

; Chocs entre boules : deux boules qui se touchent et se rapprochent echangent leurs vitesses (masses egales).
BCOLL:  ld ix,BALLS
        ld c,0
.i:     ld a,c
        inc a
        ld b,a
        push ix
        pop iy
        ld de,BSZ
        add iy,de
.j:     ld a,b
        cp NB
        jr nc,.ni
        push bc
        call .pair
        pop bc
        ld de,BSZ
        add iy,de
        inc b
        jr .j
.ni:    ld de,BSZ
        add ix,de
        inc c
        ld a,c
        cp NB-1
        jr c,.i
        ret
.pair:  ld a,(ix+BX+1)          ; ecarts entiers : si |d| >= 2 BR sur un axe, pas de contact
        sub (iy+BX+1)
        ld b,a
        call .near
        ret nc
        ld a,(ix+BY+1)
        sub (iy+BY+1)
        ld c,a
        call .near
        ret nc
        ld a,(ix+BZ+1)
        sub (iy+BZ+1)
        ld d,a
        call .near
        ret nc
        push de                 ; dx^2 + dy^2 + dz^2 < (2 BR)^2 ?
        push bc
        ld c,b
        call MULS
        ex de,hl
        pop bc
        push bc
        ld b,c
        call MULS
        add hl,de
        ex de,hl
        pop bc
        pop af
        push bc
        push af
        ld b,a
        ld c,a
        call MULS
        add hl,de
        ld de,-(4*BR*BR)
        add hl,de
        pop af
        pop bc
        ret c                   ; trop loin
        ld (bvTMP+4),a          ; dz
        ld a,b
        ld (bvTMP+5),a          ; dx
        ld a,c
        ld (bvTMP+6),a          ; dy
        ld de,0                 ; se rapprochent-elles ? (vi - vj) . (pi - pj) < 0
        ld (bvTMP+8),de
        ld c,BVX
        ld a,(bvTMP+5)
        call .dot
        ld c,BVY
        ld a,(bvTMP+6)
        call .dot
        ld c,BVZ
        ld a,(bvTMP+4)
        call .dot
        ld hl,(bvTMP+8)
        bit 7,h
        ret z                   ; elles s'eloignent deja
        ld b,6                  ; echange des vitesses
        push ix
        push iy
.sw:    ld a,(ix+BVX)
        ld e,(iy+BVX)
        ld (iy+BVX),a
        ld (ix+BVX),e
        inc ix
        inc iy
        djnz .sw
        pop iy
        pop ix
        ret
.dot:   ld (bvTMP+10),a         ; somme += ((vi - vj) / 16) x d, composante C
        push ix
        pop hl
        ld b,0
        add hl,bc
        ld e,(hl)
        inc hl
        ld d,(hl)
        push iy
        pop hl
        add hl,bc
        ld a,e
        sub (hl)
        ld e,a
        inc hl
        ld a,d
        sbc a,(hl)
        ld d,a                  ; vi - vj (8.8)
        sra d
        rr e
        sra d
        rr e
        sra d
        rr e
        sra d
        rr e
        ld b,e
        ld a,(bvTMP+10)
        ld c,a
        call MULS
        ld de,(bvTMP+8)
        add hl,de
        ld (bvTMP+8),hl
        ret
.near:  bit 7,a                 ; C si |A| < 2 BR
        jr z,.p
        neg
.p:     cp 2*BR
        ret

; ------------------------------------------------------------------ point tourne et projete
; BPT : point (D, E, A) de la piece -> camera : vM (D, E, A) / 128 + (0, 0, distance), puis ecran (HL = x, DE = y)
BPT:    call XF8
        ld hl,(vZO)
        ld de,(bvDIST)
        add hl,de
        ld (vZO),hl
; BPROJ1 : (vXO, vYO, vZO) -> HL = x, DE = y
BPROJ1: ld de,(vZO)
        call PROJZ
        ld hl,(vXO)
        call PROJR
        ld de,64
        add hl,de
        push hl
        ld hl,(vYO)
        call PROJR
        ex de,hl
        ld a,(vHOR)
        ld l,a
        ld h,0
        or a
        sbc hl,de
        ex de,hl
        pop hl
        ret

; ------------------------------------------------------------------ sol et murs
; Points de la piece par contributions : P = x col0 + y col1 + z col2, avec x et z pris dans BXV (-60, -40, -20, 0,
; 20, 40, 60) et y dans (sol, plafond) ; aucune multiplication par point. Matrice sur 16 bits : les contributions sont
; en quarts d'unite (la perspective ne voit que des rapports ; BGPT ajoute 4 fois la distance).
BCONTR: ld ix,GXC               ; x : colonne 0
        ld iy,vM16
        call .col
        ld ix,GZC               ; z : colonne 2
        ld iy,vM16+4
        call .col
        ld ix,GYC               ; y : colonne 1, sol et plafond
        ld iy,vM16+2
        ld hl,BYV
        ld b,2
        jr .c2
.col:   ld hl,BXV
        ld b,7
.c2:    push bc
        ld a,(hl)
        inc hl
        push hl
        ld e,(iy+0)
        ld d,(iy+1)
        call .m
        ld (ix+0),l
        ld (ix+1),h
        ld e,(iy+6)
        ld d,(iy+7)
        call .m
        ld (ix+2),l
        ld (ix+3),h
        ld e,(iy+12)
        ld d,(iy+13)
        call .m
        ld (ix+4),l
        ld (ix+5),h
        ld de,6
        add ix,de
        pop hl
        pop bc
        djnz .c2
        ret
.m:     push af                 ; HL = A DE / 4096 (16 bits signes) ; garde A
        call MUL16S
        sra h
        rr l
        sra h
        rr l
        sra h
        rr l
        sra h
        rr l
        pop af
        ret
; BGPT : point (B = indice x, C = indice y, D = indice z) -> HL = x ecran, DE = y ecran
BGPT:   ld a,d
        ld hl,GZC
        call .ad
        push hl
        ld a,b
        ld hl,GXC
        call .ad
        push hl
        ld a,c
        ld hl,GYC
        call .ad
        pop bc
        pop de                  ; HL -> y, DE -> z, BC -> x
        ld ix,vXO
        ld a,3
.s:     push af
        ld a,(bc)
        add a,(hl)
        ld (ix+0),a
        inc bc
        inc hl
        ld a,(bc)
        adc a,(hl)
        ld (ix+1),a
        dec hl
        ld a,(de)
        add a,(ix+0)
        ld (ix+0),a
        inc de
        ld a,(de)
        adc a,(ix+1)
        ld (ix+1),a
        inc bc
        inc de
        inc hl
        inc hl
        inc ix
        inc ix
        pop af
        dec a
        jr nz,.s
        ld de,(bvDIST)          ; quarts d'unite : 4 fois la distance
        ex de,hl
        add hl,hl
        add hl,hl
        ex de,hl
        ld hl,(vZO)
        add hl,de
        ld (vZO),hl
        jp BPROJ1
.ad:    ld e,a                  ; HL += 6 A
        add a,a
        add a,e
        add a,a
        ld e,a
        ld d,0
        add hl,de
        ret

; Sol en gris clair, quadrillage en gris fonce
BGRID:  call BCONTR
        ld hl,BCORN             ; 8 coins (indices)
        ld iy,CORN
        ld b,8
.c:     push bc
        push hl
        ld a,(hl)
        inc hl
        ld c,(hl)
        inc hl
        ld d,(hl)
        ld b,a
        push iy
        call BGPT
        pop iy
        ld (iy+0),l
        ld (iy+1),h
        ld (iy+2),e
        ld (iy+3),d
        ld de,4
        add iy,de
        pop hl
        inc hl
        inc hl
        inc hl
        pop bc
        djnz .c
        ld hl,CORN              ; sol : coins 0 a 3
        ld de,POLYV
        ld bc,16
        ldir
        ld a,4
        ld (vNPOLY),a
        ld a,2
        call SETSHADE
        call FILLPOLY
        ld a,2                  ; quadrillage : lignes x = cte et z = cte (indices 1 a 5)
        call SETLINE
        ld a,1
.gx:    ld (bvTMP+24),a
        ld b,a
        ld c,0
        ld d,0
        call BGPT
        ld (vLX0),hl
        ld (vLY0),de
        ld a,(bvTMP+24)
        ld b,a
        ld c,0
        ld d,6
        call BGPT
        ld (vLX1),hl
        ld (vLY1),de
        call LINE
        ld a,(bvTMP+24)
        ld d,a
        ld b,0
        ld c,0
        call BGPT
        ld (vLX0),hl
        ld (vLY0),de
        ld a,(bvTMP+24)
        ld d,a
        ld b,6
        ld c,0
        call BGPT
        ld (vLX1),hl
        ld (vLY1),de
        call LINE
        ld a,(bvTMP+24)
        inc a
        cp 6
        jr c,.gx
        ret

; Aretes de la piece : 12 traits entre les coins (table BEDGE)
; BFACES : bvTMP+26 = faces de la piece vues de l'exterieur (bits : sol 1, plafond 2, z- 4, x+ 8, z+ 16, x- 32).
; Camera a l'origine, regard vers +z : la face de normale e est vue si e . centre + D (M e)z < 0, soit avec
; T = D m(2,k) / 256 : x+ si Tx < -30, x- si Tx > 30, z+ si Tz < -30, z- si Tz > 30, sol si Ty > 22, plafond si
; Ty < -25 (demi-cotes 60, sol -44, plafond 50, mis a l'echelle 127 / 256).
BFACES: ld c,0
        ld de,(bvDIST)
        ld a,(vM+6)             ; Tx
        call MUL16S
        ld a,8
        ld b,32
        call .cmp
        ld a,(vM+8)             ; Tz
        call MUL16S
        ld a,16
        ld b,4
        call .cmp
        ld a,(vM+7)             ; Ty
        call MUL16S
        push hl
        ld de,-22
        add hl,de
        dec hl
        bit 7,h
        jr nz,.f1
        set 0,c                 ; Ty > 22 : sol
.f1:    pop hl
        ld de,25
        add hl,de
        bit 7,h
        jr z,.f2
        set 1,c                 ; Ty < -25 : plafond
.f2:    ld a,c
        ld (bvTMP+26),a
        ret
; HL = T : face A si T < -30, face B si T > 30 (bits ajoutes a C) ; garde DE
.cmp:   push de
        push hl
        ld de,30
        add hl,de
        bit 7,h                 ; T + 30 < 0
        jr z,.c1
        or c
        ld c,a
.c1:    pop hl
        push hl
        ld de,-31
        add hl,de
        bit 7,h                 ; T - 31 >= 0
        jr nz,.c2
        ld a,b
        or c
        ld c,a
.c2:    pop hl
        pop de
        ret

; BROOM : aretes de la piece, A = 0 celles du fond, A = 1 celles des faces vues
BROOM:  ld (bvTMP+27),a
        ld a,3
        call SETLINE
        ld hl,BEDGE
        ld ix,BEDGF
        ld b,12
.e:     push bc
        ld a,(bvTMP+26)         ; arete vue de face si une de ses deux faces l'est
        and (ix+0)
        inc ix
        jr z,.bk
        ld a,1
.bk:    ld c,a
        ld a,(bvTMP+27)
        cp c
        jr z,.go
        inc hl
        inc hl
        jr .nx
.go:    ld a,(hl)
        inc hl
        push hl
        push ix
        call .pt
        ld (vLX0),de
        ld (vLY0),bc
        pop ix
        pop hl
        ld a,(hl)
        inc hl
        push hl
        push ix
        call .pt
        ld (vLX1),de
        ld (vLY1),bc
        call LINE
        pop ix
        pop hl
.nx:    pop bc
        djnz .e
        ret
.pt:    add a,a                 ; DE = x, BC = y du coin A
        add a,a
        ld e,a
        ld d,0
        ld hl,CORN
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)
        inc hl
        ld c,(hl)
        inc hl
        ld b,(hl)
        ret

; ------------------------------------------------------------------ boules a l'ecran
BPROJ:  ld ix,BALLS
        ld b,NB
.b:     push bc
        ld d,(ix+BX+1)          ; centre
        ld e,(ix+BY+1)
        ld a,(ix+BZ+1)
        push ix
        call BPT
        pop ix
        ld (ix+BSX),l
        ld (ix+BSX+1),h
        ld (ix+BSY),e
        ld (ix+BSY+1),d
        ld hl,(vZO)
        ld (ix+BDEP),l
        ld (ix+BDEP+1),h
        ld hl,BR                ; rayon a l'ecran (meme profondeur que le centre : PROJZ est deja fait)
        call PROJR
        ld a,l
        cp 31
        jr c,.r
        ld a,30
.r:     ld (ix+BSR),a
        ld d,(ix+BX+1)          ; ombre au sol sous la boule
        ld e,FLOOR
        ld a,(ix+BZ+1)
        push ix
        call BPT
        pop ix
        ld (ix+BHX),l
        ld (ix+BHX+1),h
        ld (ix+BHY),e
        ld (ix+BHY+1),d
        ld hl,BR                ; rayon de l'ombre
        call PROJR
        ld a,l
        cp 31
        jr c,.h
        ld a,30
.h:     ld (ix+BHR),a
        ld de,BSZ
        add ix,de
        pop bc
        djnz .b
        ret

; ordre : du plus loin au plus proche (profondeur decroissante), tri par insertion
BSORT:  ld hl,BORD
        ld b,NB
        xor a
.i:     ld (hl),a
        inc hl
        inc a
        djnz .i
        ld c,1
.o:     ld a,c
        cp NB
        ret nc
        ld b,c
.in:    ld e,b
        ld d,0
        ld hl,BORD
        add hl,de
        ld (bvTMP),hl           ; case du courant
        ld a,(hl)
        call .dep
        ld (bvTMP+2),de         ; profondeur du courant
        ld hl,(bvTMP)
        dec hl
        ld a,(hl)
        call .dep               ; profondeur du precedent
        ld hl,(bvTMP+2)
        or a
        sbc hl,de               ; courant - precedent
        jr c,.done              ; courant plus proche : place
        ld hl,(bvTMP)
        ld a,(hl)
        dec hl
        ld d,(hl)
        ld (hl),a
        inc hl
        ld (hl),d
        dec b
        jr nz,.in
.done:  inc c
        jr .o
.dep:   ld l,a                  ; DE = profondeur de la boule A
        ld h,0
        add hl,hl
        add hl,hl
        add hl,hl
        ld e,l
        ld d,h
        add hl,hl
        add hl,de               ; 24 A
        ld de,BALLS+BDEP
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)
        ret

; Ombres : disques aplatis en gris fonce
BSHADOWS:
        ld a,4
        call SETSHADE
        ld ix,BALLS
        ld b,NB
.s:     push bc
        ld l,(ix+BHX)
        ld h,(ix+BHX+1)
        ld (vCCX),hl
        ld l,(ix+BHY)
        ld h,(ix+BHY+1)
        ld (vCCY),hl
        ld a,(ix+BHR)
        push ix
        call FLATCIRC
        pop ix
        ld de,BSZ
        add ix,de
        pop bc
        djnz .s
        ret

; FLATCIRC : disque aplati de moitie en hauteur (ombre vue de biais) : demi-largeurs du disque de rayon A,
; une ligne sur deux
FLATCIRC:
        ld (vCR),a
        add a,a
        ld l,a
        ld h,0
        ld de,CIRCOFS
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)
        ld (vEX+10),de
        ld a,(vCR)
        srl a
        neg
        ld (vCK),a              ; dy de -r/2 a r/2
.l:     ld a,(vCK)
        ld e,a
        rla
        sbc a,a
        ld d,a
        ld hl,(vCCY)
        add hl,de
        ld a,h
        or a
        jr nz,.n
        ld a,l
        cp 64
        jr nc,.n
        ld (vEX+12),a
        ld a,(vCK)
        or a
        jp p,.p
        neg
.p:     add a,a                 ; |dy| x 2 dans la table du disque
        ld e,a
        ld a,(vCR)
        cp e
        jr nc,.in
        ld e,a
.in:    ld d,0
        ld hl,(vEX+10)
        add hl,de
        ld e,(hl)
        ld d,0
        ld hl,(vCCX)
        or a
        sbc hl,de
        bit 7,h
        jr z,.x0
        ld hl,0
.x0:    ld a,h
        or a
        jr nz,.n
        ld a,l
        cp 128
        jr nc,.n
        ld b,a
        ld hl,(vCCX)
        add hl,de
        bit 7,h
        jr nz,.n
        ld a,h
        or a
        ld a,127
        jr nz,.x1
        ld a,l
        cp 128
        jr c,.x1
        ld a,127
.x1:    ld c,a
        ld d,b
        ld a,(vEX+12)
        ld e,a
        call SPAN
.n:     ld a,(vCR)
        srl a
        ld b,a
        ld a,(vCK)
        cp b
        ret z
        inc a
        ld (vCK),a
        jr .l

; Boules dans l'ordre
BDRAWB: ld hl,BORD
        ld b,NB
.d:     push bc
        push hl
        ld a,(hl)
        ld l,a
        ld h,0
        add hl,hl
        add hl,hl
        add hl,hl
        ld e,l
        ld d,h
        add hl,hl
        add hl,de
        ld de,BALLS
        add hl,de
        push hl
        pop ix
        ld l,(ix+BSX)
        ld h,(ix+BSX+1)
        ld (vCCX),hl
        ld l,(ix+BSY)
        ld h,(ix+BSY+1)
        ld (vCCY),hl
        ld a,(ix+BSR)
        or a
        jr z,.n
        cp MAXR+1
        jr c,.k
        ld a,MAXR
.k:     call BLIT
.n:     pop hl
        inc hl
        pop bc
        djnz .d
        ret

; coins de la piece : sol (0 a 3), plafond (4 a 7), dans l'ordre du tour
BCORN:  db 0,0,0, 6,0,0, 6,0,6, 0,0,6       ; indices (x, y, z) : sol
        db 0,1,0, 6,1,0, 6,1,6, 0,1,6       ; plafond
BXV:    db -ROOM,-40,-20,0,20,40,ROOM
BYV:    db FLOOR,CEIL
BEDGE:  db 0,1, 1,2, 2,3, 3,0, 4,5, 5,6, 6,7, 7,4, 0,4, 1,5, 2,6, 3,7
BEDGF:  db 5,9,17,33, 6,10,18,34, 36,12,24,48     ; faces de chaque arete
; boules : x, y, z, vx, vy, vz (vitesses en 1/64 d'unite par top)
BINIT:  db -30,10,-20, 40,0,25
        db 20,30,-30, -30,20,35
        db 0,-10,10, 25,40,-30
        db -40,40,30, 35,-10,-20
        db 35,0,25, -40,30,15
        db -10,20,-40, 20,0,45
        db 30,-20,-5, -15,35,-40
        db -20,-30,40, 45,25,10

BMSG:   db "CALCUL DES BOULES",0

BOULES_HELP: ; aide (F1) : lignes en petite police
        db "FLECHES : TOURNER AUTOUR",0
        db "+ - : DISTANCE",0
        db "ENTER : SUITE  EXIT : RETOUR",0
        db 0FFh
