; =====================================================================================================
; Partie 5 : nuage de 256 points en 3D qui passe d'une forme a l'autre (sphere, tore, cube, helice, "TI-86",
; vague). Rotation par neuf tables refaites a chaque image (m(i,j) x c / 128 pour c de -128 a 127, 4 instructions
; par case), perspective par une page de ROM entiere (x * s / 128 pour 64 echelles s). Points noirs sur fond blanc,
; sans gris, et au plus pres un carre noir de 2 x 2.
; Fleches : rotation (elle repart seule apres deux secondes) ; + et - : zoom ; F2 : forme suivante.
; =====================================================================================================
POINTS_BANK equ 10
PROJPAGE equ 11                 ; page de ROM des produits x * s / 128 (ligne s, colonne x)
        bank POINTS_BANK
        org 4000h

ptYAW   equ SVARS+0
ptPITCH equ SVARS+1
ptYAWF  equ SVARS+2             ; fractions de pas de la rotation automatique
ptPF    equ SVARS+3
ptIDLE  equ SVARS+4             ; tops sans fleche (2 octets)
ptT     equ SVARS+6             ; horloge du roulis (2 octets)
ptSHP   equ SVARS+8             ; forme visee
ptPROG  equ SVARS+9             ; front de la transformation, par paquets de 16 points (16 : tous)
ptMF    equ SVARS+10            ; images de transformation restantes
ptCLK   equ SVARS+11            ; tops depuis le dernier changement de forme (2 octets)
ptZOOM  equ SVARS+13            ; 0 a 15
ptZP    equ SVARS+14            ; page de la table des echelles pour ce zoom
ptI     equ SVARS+15            ; point en cours
ptY     equ SVARS+16            ; Y' du point en cours
ptC     equ SVARS+17            ; classe de profondeur du point en cours

;@ROM{
PTAB    equ 0C400h              ; 9 tables de 256 octets : m(i,j) x c / 128
;@}
;@PRG{
PTAB    equ 7000h               ; programme : dans l'image de la partie, apres son code
;@}
PXH     equ PTAB+900h           ; positions courantes x, y, z des 256 points (octets signes)
PYH     equ PTAB+0A00h
PZH     equ PTAB+0B00h
PYR     equ PTAB+0C00h          ; adresse de chaque ligne de l'ecran : 64 octets bas, 64 octets hauts
NSHAPE  equ 6
PTMORPHN equ 40                 ; duree d'une transformation en images

POINTS_INIT:
        ld hl,PXH               ; au depart tous les points sont au centre
        ld de,PXH+1
        ld bc,767
        ld (hl),0
        ldir
        xor a
        ld (ptSHP),a
        ld (ptPROG),a
        ld (ptYAW),a
        ld (ptYAWF),a
        ld (ptPF),a
        ld (vROLL),a
        ld hl,0
        ld (ptCLK),hl
        ld (ptT),hl
        ld a,PTMORPHN
        ld (ptMF),a
        ld a,24
        ld (ptPITCH),a
        ld a,8
        ld (ptZOOM),a
        ld hl,400
        ld (ptIDLE),hl
        ld hl,PYR               ; octets bas des adresses de lignes : (y mod 16) x 16
        xor a
        ld b,64
.y:     ld (hl),a
        inc hl
        add a,16
        djnz .y
        ret

POINTS_FRAME:
        call PTKEYS
        call PTNEXT
        call PTMORPH
        ld a,(ptYAW)
        ld (vYAW),a
        ld a,(ptPITCH)
        ld (vPITCH),a
        call MATRIX
        call PTTABS
        ld de,0                 ; fond blanc
        call FILLPAIR
        call PTROWS
        call PTDRAW
        ld a,1                  ; nom de la forme, en noir
        ld (vTXOP),a
        ld (vTXOPC),a
        ld a,(ptSHP)
        add a,a
        ld l,a
        ld h,0
        ld de,PTNAMES
        add hl,de
        ld a,(hl)
        inc hl
        ld h,(hl)
        ld l,a
        ld de,0101h
        jp SMALLTEXT

; ------------------------------------------------------------------ touches
PTKEYS: ld a,(vDT)
        ld c,a
        ld a,(vKEYS)
        ld b,a
        and 0Fh
        jr z,.auto
        ld hl,0
        ld (ptIDLE),hl
        xor a
        ld (vROLL),a
        ld a,c                  ; 3 pas par top
        add a,a
        add a,c
        ld c,a
        bit K_LEFT,b
        jr z,.l
        ld a,(ptYAW)
        add a,c
        ld (ptYAW),a
.l:     bit K_RIGHT,b
        jr z,.r
        ld a,(ptYAW)
        sub c
        ld (ptYAW),a
.r:     bit K_UP,b
        jr z,.u
        ld a,(ptPITCH)
        sub c
        ld (ptPITCH),a
.u:     bit K_DOWN,b
        jr z,.zoom
        ld a,(ptPITCH)
        add a,c
        ld (ptPITCH),a
        jr .zoom
.auto:  ld hl,(ptIDLE)          ; deux secondes sans fleche : la rotation repart seule
        ld e,c
        ld d,0
        add hl,de
        ld (ptIDLE),hl
        ld de,400
        or a
        sbc hl,de
        jr c,.zoom
        ld a,(ptYAWF)           ; lacet : un demi-pas par top
        add a,c
        ld e,a
        and 1
        ld (ptYAWF),a
        ld a,e
        srl a
        ld e,a
        ld a,(ptYAW)
        add a,e
        ld (ptYAW),a
        ld a,(ptPF)             ; tangage : un quart de pas par top
        add a,c
        ld e,a
        and 3
        ld (ptPF),a
        ld a,e
        srl a
        srl a
        ld e,a
        ld a,(ptPITCH)
        add a,e
        ld (ptPITCH),a
        ld hl,(ptT)             ; roulis qui ondule
        ld e,c
        ld d,0
        add hl,de
        ld (ptT),hl
        srl h
        rr l
        srl h
        rr l
        ld a,l
        call SIN
        sra a
        sra a
        sra a
        ld (vROLL),a
.zoom:  ld a,(vKEYS)            ; + et - : zoom de 0 a 15
        ld b,a
        ld a,(ptZOOM)
        bit K_PLUS,b
        jr z,.p
        cp 15
        jr nc,.p
        inc a
.p:     bit K_MINUS,b
        jr z,.m
        or a
        jr z,.m
        dec a
.m:     ld (ptZOOM),a
        add a,PTSZ >> 8
        ld (ptZP),a
        ret

; ------------------------------------------------------------------ formes
; Toutes les 6,5 secondes (ou sur F2), la forme suivante.
PTNEXT: ld a,(vKNEW2)
        bit 1,a
        jr nz,.go
        ld hl,(ptCLK)
        ld a,(vDT)
        ld e,a
        ld d,0
        add hl,de
        ld (ptCLK),hl
        ld de,1300
        or a
        sbc hl,de
        ret c
.go:    ld hl,0
        ld (ptCLK),hl
        ld a,(ptSHP)
        inc a
        cp NSHAPE
        jr c,.s
        xor a
.s:     ld (ptSHP),a
        xor a
        ld (ptPROG),a
        ld a,PTMORPHN
        ld (ptMF),a
        ret

; Transformation : chaque point deja atteint par le front (16 de plus par image) fait le quart du chemin qui lui
; reste ; a la derniere image, tous rejoignent exactement la forme.
PTMORPH:
        ld a,(ptMF)
        or a
        ret z
        dec a
        ld (ptMF),a
        jr z,PTSNAP
        ld a,(ptPROG)
        cp 16
        jr nc,.f
        inc a
        ld (ptPROG),a
.f:     add a,a
        add a,a
        add a,a
        add a,a
        ld (ptI),a              ; nombre de points (0 : les 256)
        call PTTGT
        ld d,a
        ld h,PXH >> 8
        call .co
        inc d
        inc h
        call .co
        inc d
        inc h
.co:    ld a,(ptI)              ; une coordonnee : DE = cible, HL = position, meme index
        ld b,a
        ld e,0
        ld l,e
.k:     ld a,(hl)
        sra a
        ld c,a
        ld a,(de)
        sra a
        sub c                   ; (cible - position) / 2, sans debordement
        sra a
        add a,(hl)
        ld (hl),a
        inc l
        inc e
        djnz .k
        ret
PTSNAP: call PTTGT
        ld h,a
        ld l,0
        ld de,PXH
        ld bc,768
        ldir
        ret
PTTGT:  ld a,(ptSHP)            ; A = page des x de la forme visee
        ld c,a
        add a,a
        add a,c
        add a,SHAPES >> 8
        ret

; ------------------------------------------------------------------ rotation
; PTTABS : table (i, j) en PTAB + 256 (3 i + j) : case c (octet signe) = m(i,j) c / 128, arrondi.
PTTABS: ld hl,vM
        ld b,PTAB >> 8
.t:     push hl
        push bc
        ld a,(hl)               ; pas 2 m sur 16 bits
        add a,a
        ld e,a
        sbc a,a
        ld d,a
        ld a,(hl)               ; depart en c = -128 : -m, plus un demi pour l'arrondi
        neg
        ld h,a
        ld l,80h
        ld c,80h
        call PTROW
        pop bc
        pop hl
        inc hl
        inc b
        ld a,b
        cp (PTAB >> 8) + 9
        jr c,.t
        ret

; PTROWS : octets hauts des adresses de lignes pour la paire de dessin
PTROWS: ld hl,PYR+64
        ld a,(vDRAW)
        ld c,4
.r:     ld b,16
.q:     ld (hl),a
        inc hl
        djnz .q
        inc a
        dec c
        jr nz,.r
        ret

; ------------------------------------------------------------------ dessin
PTDRAW: ld a,PROJPAGE
        out (6),a
        xor a
.pt:    ld (ptI),a
        ld l,a
        ld h,PXH >> 8
        ld d,(hl)               ; x, y, z
        inc h
        ld e,(hl)
        inc h
        ld c,(hl)
        ld h,PTAB >> 8          ; X' = T00[x] + T01[y] + T02[z], de meme Y' et Z'
        ld l,d
        ld a,(hl)
        inc h
        ld l,e
        add a,(hl)
        inc h
        ld l,c
        add a,(hl)
        ld b,a
        inc h
        ld l,d
        ld a,(hl)
        inc h
        ld l,e
        add a,(hl)
        inc h
        ld l,c
        add a,(hl)
        ld (ptY),a
        inc h
        ld l,d
        ld a,(hl)
        inc h
        ld l,e
        add a,(hl)
        inc h
        ld l,c
        add a,(hl)
        add a,128               ; Z' + 128 : 0 tout pres, 255 tout au fond
        ld c,a
        ld l,a
        ld h,PTCLS >> 8         ; classe de profondeur
        ld a,(hl)
        ld (ptC),a
        ld a,(ptZP)             ; echelle : ligne de la page de projection
        ld h,a
        ld h,(hl)
        ld l,b
        ld a,(hl)
        add a,64
        ld d,a                  ; x a l'ecran (toujours de 4 a 123)
        ld a,(ptY)
        ld l,a
        ld a,32
        sub (hl)
        cp 64
        jr nc,.next             ; hors de l'ecran en hauteur
        ld e,a
        ld h,PYR >> 8           ; adresse de la ligne, puis de l'octet
        ld l,e
        ld a,(hl)
        set 6,l
        ld h,(hl)
        ld l,a
        ld b,PXT >> 8
        ld c,d
        ld a,(bc)
        or l
        ld l,a
        set 7,c
        ld a,(bc)
        ld c,a                  ; masque du point
        ld a,(ptC)
        or a
        jr z,.c0
        dec a
        jr z,.c1
        dec a
        jr z,.c2
        ld a,c                  ; tout pres : carre noir de 2 x 2 (sans deborder de l'octet)
        ld b,a
        srl a
        or b
        ld c,a
        call .both
        ld a,e
        cp 63
        jr nc,.next
        ld a,l
        add a,16
        ld l,a
        jr nc,.c3
        inc h
.c3:    call .both
        jr .next
.c0:                            ; loin, moyen et pres : un point noir sur les deux plans (pas de gris : un point
.c1:                            ; isole en gris ne se voit pas sur le vrai ecran)
.c2:    call .both
.next:  ld a,(ptI)
        inc a
        jp nz,.pt
        ret
.both:  ld a,(hl)
        or c
        ld (hl),a
        set 2,h
        ld a,(hl)
        or c
        ld (hl),a
        res 2,h
        ret

POINTS_HELP: ; aide (F1) : lignes en petite police
        db "FLECHES : TOURNER  + - : ZOOM",0
        db "F2 : FORME SUIVANTE",0
        db "ENTER : SUITE  EXIT : RETOUR",0
        db 0FFh
