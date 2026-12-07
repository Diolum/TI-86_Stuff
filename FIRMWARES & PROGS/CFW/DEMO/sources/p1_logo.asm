; =====================================================================================================
; Partie 1 : le texte TI86 en 3D, lettres pleines faites de pavés, faces cachées et éclairées, sur un ciel
; étoilé qui défile. Flèches : tourner le texte ; + et - : approcher, éloigner. Sans touche, il tourne seul.
; =====================================================================================================
LOGO_BANK equ 2
        bank LOGO_BANK
        org 4000h

; variables (SVARS)
lgROLL  equ SVARS+2
lgDIST  equ SVARS+3             ; distance de la camera (2 octets)
lgIDLE  equ SVARS+5             ; tops sans fleche (2 octets)
lgT     equ SVARS+7             ; temps (2 octets)
lgNVIS  equ SVARS+10
lgB     equ SVARS+11            ; pave en cours
lgSHD   equ SVARS+12            ; nuance des 6 directions de faces (6 octets)
lgTMP   equ SVARS+20             ; 32 octets
lgCOL   equ SVARS+56            ; colonnes de vM a l'echelle (9 octets)
lgSCALE equ SVARS+66            ; echelle (sur 128)
lgYAW16 equ SVARS+68            ; lacet, tangage, roulis sur 16 bits (65536 pas par tour)
lgPIT16 equ SVARS+70
lgROL16 equ SVARS+72
lgCOL16 equ SVARS+74            ; colonnes de vM16 a l'echelle (9 x 2 octets)

; travail (WORK)
LGXC    equ WORK+800            ; contributions des abscisses de la grille : 16 x (X, Y, Z), 8.8
LGYC    equ WORK+896            ; ordonnees : 6 x 3 x 2 octets
LGZC    equ WORK+932            ; profondeur : 2 x 3 x 2 octets
LGU     equ WORK+80             ; sommets projetes : 104 x (x, y) 16 bits
LGUZ    equ WORK+500            ; profondeur de chaque sommet
LGZ     equ WORK+610            ; profondeur du centre de chaque pave
LGORD   equ WORK+630            ; ordre d'affichage
LGVIS   equ WORK+646            ; visibilite des 6 directions : 0 jamais, 1 toujours, 2 a tester
LGTV0   equ WORK+780            ; 3 coins pour le test de visibilite (12 octets)
STARS   equ WORK+656            ; 40 etoiles x (x, y, z)
NSTARS  equ 30

LOGO_INIT:
        ld hl,20*256
        ld (lgPIT16),hl
        ld hl,0
        ld (lgYAW16),hl
        ld (lgROL16),hl
        ld a,70
        ld (lgSCALE),a
        ld hl,600
        ld (lgIDLE),hl
        ld ix,STARS             ; etoiles au hasard
        ld b,NSTARS
.st:    push bc
        call RAND
        ld (ix+0),l
        ld (ix+1),h
        call RAND
        ld a,l
        or 16
        ld (ix+2),a
        ld de,3
        add ix,de
        pop bc
        djnz .st
        ret

LOGO_FRAME:
        call LGKEYS
        ld de,0FFFFh            ; fond noir
        call FILLPAIR
        call LGSTARS
        call MATRIX16
        call LGGRID
        call LGALLV
        call LGBOUND
        call LGSORT
        call LGSHADE
        ld a,1                  ; les faces dessinees sont toutes dans le meme sens a l'ecran
        ld (vORIENT),a
        xor a
        ld (vSIDE),a
        call LGFACES
        xor a
        ld (vORIENT),a
        ld (vINSIDE),a
        ret

; ------------------------------------------------------------------ touches
LGKEYS: ld a,(vDT)
        ld c,a
        ld a,(vKEYS)
        ld b,a
        and 0Fh
        jr z,.auto
        ld hl,0
        ld (lgIDLE),hl
        ld a,c                  ; 3 pas par top (768 sur 16 bits)
        add a,a
        add a,c
        ld d,a
        ld e,0
        bit K_LEFT,b
        jr z,.l
        ld hl,(lgYAW16)
        add hl,de
        ld (lgYAW16),hl
.l:     bit K_RIGHT,b
        jr z,.r
        ld hl,(lgYAW16)
        or a
        sbc hl,de
        ld (lgYAW16),hl
.r:     bit K_UP,b
        jr z,.u
        ld hl,(lgPIT16)
        or a
        sbc hl,de
        ld (lgPIT16),hl
.u:     bit K_DOWN,b
        jr z,.zoom
        ld hl,(lgPIT16)
        add hl,de
        ld (lgPIT16),hl
        jr .zoom
.auto:  ld hl,(lgIDLE)          ; deux secondes sans fleche : il repart seul
        ld e,c
        ld d,0
        add hl,de
        ld (lgIDLE),hl
        ld de,400
        or a
        sbc hl,de
        jr c,.zoom
        ld l,c                  ; lacet : 3/4 de pas par top (192 sur 16 bits)
        ld h,0
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl               ; 64 c
        ld d,h
        ld e,l
        add hl,hl
        add hl,de               ; 192 c
        ex de,hl
        ld hl,(lgYAW16)
        add hl,de
        ld (lgYAW16),hl
        ld hl,(lgT)             ; tangage qui ondule
        ld e,c
        ld d,0
        add hl,de
        ld (lgT),hl
        push hl
        ld h,l
        ld l,0
        call SIN16              ; 16 pas + sin(t) x 16 pas
        sra h
        rr l
        sra h
        rr l
        ld de,16*256
        add hl,de
        ld (lgPIT16),hl
        pop hl
        ld h,l
        ld l,0
        add hl,hl
        call SIN16              ; roulis : sin(2 t) x 8 pas
        sra h
        rr l
        sra h
        rr l
        sra h
        rr l
        ld (lgROL16),hl
.zoom:  ld a,(vKEYS)            ; + et - : echelle de 48 a 104
        ld b,a
        ld a,(lgSCALE)
        bit K_PLUS,b
        jr z,.p
        add a,c
        cp 104
        jr c,.p
        ld a,104
.p:     bit K_MINUS,b
        jr z,.m
        sub c
        cp 48
        jr nc,.m
        ld a,48
.m:     ld (lgSCALE),a
        ld hl,(lgYAW16)
        ld (vYAW16),hl
        ld hl,(lgPIT16)
        ld (vPITCH16),hl
        ld hl,(lgROL16)
        ld (vROLL16),hl
        ret

; ------------------------------------------------------------------ etoiles
; Chaque etoile avance vers nous ; projection x * 2048 / z, gris selon la distance.
LGSTARS:
        ld ix,STARS
        ld b,NSTARS
.s:     push bc
        ld a,(vDT)
        add a,a
        ld c,a
        ld a,(ix+2)
        sub c
        jr c,.new
        cp 12
        jr nc,.ok
.new:   call RAND
        ld (ix+0),l
        ld (ix+1),h
        ld a,255
.ok:    ld (ix+2),a
        ld l,a                  ; R = 2048 / z
        ld h,LGSREC >> 8
        ld c,(hl)
        push bc
        ld a,(ix+0)
        call PJ
        ld de,64
        add hl,de
        pop bc
        ld a,h
        or a
        jr nz,.n
        ld a,l
        cp 128
        jr nc,.n
        ld (lgTMP),a
        ld a,(ix+1)
        sra a
        call PJ
        ld de,28
        add hl,de
        ld a,h
        or a
        jr nz,.n
        ld a,l
        cp 56
        jr nc,.n
        ld e,a
        ld a,(lgTMP)
        ld d,a
        ld a,(ix+2)             ; loin : gris fonce ; moyen : gris clair ; pres : blanc
        cp 170
        ld a,0
        ld (vLOPF),a
        ld a,2
        ld (vLOPC),a
        jr nc,.p
        ld a,2
        ld (vLOPF),a
        ld a,(ix+2)
        cp 90
        ld a,0
        jr nc,.c
        ld a,2
.c:     ld (vLOPC),a
.p:     push de
        call PLOTOP
        pop de
        ld a,(ix+2)
        cp 60
        jr nc,.n
        inc d                   ; proche : 2 points
        call PLOTOP
.n:     ld de,3
        add ix,de
        pop bc
        dec b
        jp nz,.s
        ret


; ------------------------------------------------------------------ grille tournee
; Toutes les aretes des lettres tombent sur une grille : abscisses LGXS, ordonnees LGYS, profondeurs +-9.
; Projection orthogonale : x et y des colonnes de vM sont multiplies par l'echelle (lgSCALE / 128), z garde.
; Un coin vaut XC[i] + YC[j] + ZC[k] : aucune multiplication par coin.
LGGRID: ld hl,vM16              ; colonnes a l'echelle : lgCOL16 = (m00 s, m10 s, m20), (m01 s, m11 s, m21), ...
        ld de,lgCOL16
        ld b,3
.sc:    push bc
        push hl
        push de
        ld e,(hl)               ; m0j x s / 128
        inc hl
        ld d,(hl)
        ld a,(lgSCALE)
        call MUL16S
        add hl,hl
        ex de,hl
        pop hl
        ld (hl),e
        inc hl
        ld (hl),d
        inc hl
        ex de,hl
        pop hl
        push hl
        push de
        ld bc,6                 ; m1j x s / 128
        add hl,bc
        ld e,(hl)
        inc hl
        ld d,(hl)
        ld a,(lgSCALE)
        call MUL16S
        add hl,hl
        ex de,hl
        pop hl
        ld (hl),e
        inc hl
        ld (hl),d
        inc hl
        ex de,hl
        pop hl
        push hl
        push de
        ld bc,12                ; m2j
        add hl,bc
        ld c,(hl)
        inc hl
        ld b,(hl)
        pop hl
        ld (hl),c
        inc hl
        ld (hl),b
        inc hl
        ex de,hl
        pop hl
        inc hl
        inc hl
        pop bc
        djnz .sc
        ld hl,LGXS
        ld de,LGXC
        ld b,LG_NX
        ld ix,lgCOL16
        ld a,128                ; les abscisses portent l'arrondi des sommes
        call .col
        ld hl,LGYS
        ld de,LGYC
        ld b,6
        ld ix,lgCOL16+6
        xor a
        call .col
        ld hl,LGZS
        ld de,LGZC
        ld b,2
        ld ix,lgCOL16+12
        xor a
; contributions c x colonne / 64 (8.8) pour les B valeurs c de (HL), ecrites en (DE) ; A ajoute a l'octet bas
.col:   ld (lgTMP),a
.c1:    push bc
        ld a,(hl)
        inc hl
        push hl
        ld (lgTMP+1),a
        call .one
        call .one
        call .one
        dec ix
        dec ix
        dec ix
        dec ix
        dec ix
        dec ix
        pop hl
        pop bc
        djnz .c1
        ret
.one:   push de
        ld e,(ix+0)
        ld d,(ix+1)
        inc ix
        inc ix
        ld a,(lgTMP+1)
        call MUL16S             ; c x colonne / 256
        add hl,hl
        add hl,hl
        ld a,(lgTMP)
        add a,l
        ld l,a
        jr nc,.o1
        inc h
.o1:    ex de,hl
        pop hl
        ld (hl),e
        inc hl
        ld (hl),d
        inc hl
        ex de,hl
        ret

; ------------------------------------------------------------------ tout le texte dans l'ecran ?
LGBOUND:
        ld hl,LGU
        ld b,LG_NV
        xor a
        ld (vINSIDE),a
.v:     ld a,(hl)               ; x : 0 a 127
        cp 128
        ret nc
        inc hl
        ld a,(hl)
        or a
        ret nz
        inc hl
        ld a,(hl)               ; y : 0 a 63
        cp 64
        ret nc
        inc hl
        ld a,(hl)
        or a
        ret nz
        inc hl
        djnz .v
        inc a
        ld (vINSIDE),a
        ret

; ------------------------------------------------------------------ ordre : du plus loin au plus proche
LGSORT: ld hl,LGBV              ; profondeur de chaque pave : moyenne des coins 0 et 7
        ld de,LGZ
        ld b,LG_NB
.z:     push bc
        ld a,(hl)
        add a,LGUZ & 255
        ld c,a
        ld a,LGUZ >> 8
        adc a,0
        ld b,a
        ld a,(bc)
        sra a
        push af
        ld bc,7
        add hl,bc
        ld a,(hl)
        inc hl
        add a,LGUZ & 255
        ld c,a
        ld a,LGUZ >> 8
        adc a,0
        ld b,a
        ld a,(bc)
        sra a
        pop bc
        add a,b
        ld (de),a
        inc de
        pop bc
        djnz .z
        ld hl,LGORD
        ld b,LG_NB
        xor a
.i:     ld (hl),a
        inc hl
        inc a
        djnz .i
        ld c,1                  ; tri par insertion sur la profondeur (decroissante)
.o:     ld a,c
        cp LG_NB
        ret nc
        ld b,c
.in:    ld a,b
        ld e,a
        ld d,0
        ld hl,LGORD
        add hl,de
        ld a,(hl)               ; courant
        dec hl
        ld e,(hl)               ; precedent
        push hl
        ld hl,LGZ
        ld d,0
        add a,l
        ld l,a
        jr nc,.a1
        inc h
.a1:    ld a,(hl)               ; z courant
        ld hl,LGZ
        push af
        ld a,e
        add a,l
        ld l,a
        jr nc,.a2
        inc h
.a2:    pop af
        sub (hl)                ; z courant - z precedent (signes)
        pop hl
        jp po,.nv
        xor 80h
.nv:    jp m,.done              ; courant plus loin ou egal : place
        jr z,.done
        ld a,(hl)               ; echange
        inc hl
        ld d,(hl)
        ld (hl),a
        dec hl
        ld (hl),d
        dec b
        jr nz,.in
.done:  inc c
        jr .o

; ------------------------------------------------------------------ eclairage des 6 directions
; Lumiere en haut a gauche, devant : L = (-56, 64, -78) environ (norme 127). Normale = +- une colonne de vM.
LGSHADE:
        ld ix,vM
        ld hl,lgSHD
        ld b,3
.c:     push bc
        push hl
        ld a,(ix+0)             ; colonne . L
        ld b,a
        ld c,-56
        call MULS
        push hl
        ld a,(ix+3)
        ld b,a
        ld c,64
        call MULS
        pop de
        add hl,de
        push hl
        ld a,(ix+6)
        ld b,a
        ld c,-78
        call MULS
        pop de
        add hl,de               ; produit scalaire, echelle 127 x 127
        ld a,h                  ; b = dot / 16129 ; nuance = (1 - b) * 2.5 -> 2.5 - dot / 6452
        sra a                   ; dot / 6452 ~ (dot / 256) / 25
        ld e,a                  ; E = dot / 512 (de -31 a 31)
        pop hl
        ld a,e                  ; normale +colonne
        call .sh
        ld (hl),a               ; direction "plus"
        inc hl
        ld a,e
        neg
        call .sh
        ld (hl),a               ; direction "moins"
        inc hl
        inc ix
        pop bc
        djnz .c
        ret
; A = dot / 512 (-31..31) -> nuance 0 (eclaire) a 5 (sombre)
.sh:    add a,32
        jr nc,.s1
        xor a
.s1:    cp 64
        jr c,.s2
        ld a,63
.s2:    ld c,a                  ; 0 .. 63
        ld a,5
.s3:    ld d,a
        ld a,c
        sub 11
        ld c,a
        ld a,d
        jr c,.s4
        dec a
        jr nz,.s3
.s4:    ret

; ------------------------------------------------------------------ faces
; Visibilite des 6 directions d'apres la composante z de leur normale : franchement vers nous, toujours vue ;
; franchement de dos, jamais vue ; entre les deux (la perspective decide), test a l'ecran pour chaque face.
LGVISI: ld ix,vM+6              ; m20, m21, m22 : composantes z des normales +x, +y, +z ; vue si nz < 0
        ld hl,LGVIS
        ld b,3
.d:     ld a,(ix+0)
        or a
        ld c,0
        jp p,.p1
        inc c
.p1:    ld (hl),c
        inc hl
        neg
        ld c,0
        jp p,.p2
        inc c
.p2:    ld (hl),c
        inc hl
        inc ix
        djnz .d
        ret

; Pour chaque pave dans l'ordre, ses faces visibles sont remplies.
LGFACES:
        call LGVISI
        ld hl,LGORD
        ld b,LG_NB
.b:     push bc
        push hl
        ld a,(hl)
        ld (lgB),a
        ld e,a
        ld d,0
        ld hl,LGBOX
        add hl,de
        ld a,(hl)
        ld (lgTMP+16),a         ; faces a montrer
        ex de,hl                ; coins : LGBV + 8 b
        add hl,hl
        add hl,hl
        add hl,hl
        ld de,LGBV
        add hl,de
        ld (lgTMP+18),hl
        ld ix,LGFACE
        ld c,0
.f:     push bc
        ld a,(lgTMP+16)
        ld b,c
        inc b
.m:     rrca
        djnz .m
        jr nc,.next             ; face interne : jamais vue
        ld a,(ix+4)             ; direction
        ld e,a
        ld d,0
        ld hl,LGVIS
        add hl,de
        ld a,(hl)
        or a
        jr z,.next
        call LGFACE1
.next:  ld de,5
        add ix,de
        pop bc
        inc c
        ld a,c
        cp 6
        jr c,.f
        pop hl
        inc hl
        pop bc
        djnz .b
        ret

; Une face : coins (IX+0..3) du pave, direction (IX+4) ; A = 1 (vue) ou 2 (a tester)
LGFACE1:
        ld (lgTMP+22),a
        ld hl,(lgTMP+18)        ; adresses LGU des 4 coins dans lgTMP+24..31
        ld de,lgTMP+24
        ld b,4
        push ix
.v:     push hl
        ld a,(ix+0)
        add a,l
        ld l,a
        jr nc,.v1
        inc h
.v1:    ld l,(hl)
        ld h,0
        add hl,hl
        add hl,hl
        ld a,l
        add a,LGU & 255
        ld (de),a
        inc de
        ld a,h
        adc a,LGU >> 8
        ld (de),a
        inc de
        pop hl
        inc ix
        djnz .v
        pop ix
        ld a,(lgTMP+22)
        cp 2
        jr nz,.draw
        ; test : (v1 - v0) x (v3 - v0) < 0, differences saturees a +-127
        ld hl,(lgTMP+24)
        ld de,LGTV0
        ldi
        ldi
        ldi
        ldi
        ld hl,(lgTMP+26)
        ldi
        ldi
        ldi
        ldi
        ld hl,(lgTMP+30)
        ldi
        ldi
        ldi
        ldi
        ld hl,(LGTV0+4)
        ld de,(LGTV0)
        call .dif
        ld (lgTMP+20),a         ; dx1
        ld hl,(LGTV0+10)
        ld de,(LGTV0+2)
        call .dif
        ld c,a                  ; dy3
        ld a,(lgTMP+20)
        ld b,a
        call MULS
        push hl
        ld hl,(LGTV0+6)
        ld de,(LGTV0+2)
        call .dif
        ld (lgTMP+20),a         ; dy1
        ld hl,(LGTV0+8)
        ld de,(LGTV0)
        call .dif
        ld c,a                  ; dx3
        ld a,(lgTMP+20)
        ld b,a
        call MULS
        ex de,hl
        pop hl
        or a
        sbc hl,de
        bit 7,h
        ret z                   ; dos : invisible
.draw:  ld de,POLYV             ; les 4 coins dans POLYV
        ld hl,(lgTMP+24)
        ldi
        ldi
        ldi
        ldi
        ld hl,(lgTMP+26)
        ldi
        ldi
        ldi
        ldi
        ld hl,(lgTMP+28)
        ldi
        ldi
        ldi
        ldi
        ld hl,(lgTMP+30)
        ldi
        ldi
        ldi
        ldi
        ld a,(ix+4)             ; nuance de la direction
        ld e,a
        ld d,0
        ld hl,lgSHD
        add hl,de
        ld a,(hl)
        call SETSHADE
        ld a,4
        ld (vNPOLY),a
        jp FILLPOLY
; A = HL - DE sature a -127..127
.dif:   or a
        sbc hl,de
        ld a,h
        or a
        jr z,.pos
        inc a
        jr nz,.big
        ld a,l
        cp 129
        ret nc
        ld a,-127
        ret
.pos:   ld a,l
        cp 128
        ret c
        ld a,127
        ret
.big:   bit 7,h
        ld a,127
        ret z
        ld a,-127
        ret

LOGO_HELP: ; aide (F1) : lignes en petite police
        db "FLECHES : TOURNER LE TEXTE",0
        db "+ - : DISTANCE",0
        db "ENTER : SUITE  EXIT : RETOUR",0
        db 0FFh
