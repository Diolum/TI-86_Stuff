; =====================================================================================================
; Partie 6 : vol au-dessus des montagnes. Le terrain est une carte de hauteurs de 128 x 128, refaite a l'entree de
; la partie a partir d'une carte de base de 64 x 64 (VEXPAND) : octet = hauteur sur 6 bits et, dans les deux bits du
; haut, l'ombre de la pente (VSHADE). Elle est dessinee en voxels sur les 64 x 32 cases : pour chaque colonne un
; rayon avance de 20 pas (de plus en plus longs) et chaque pas plus haut que ce qui est deja dessine remplit la
; colonne jusqu'a lui ; un trait noir marque le haut d'une crete qui en cache une autre. Le roulis incline l'horizon
; (decalage par colonne), le tangage le deplace. L'avion, vu de derriere, est fait de polygones tournes du roulis.
; Fleches gauche et droite : virer ; haut : monter, bas : descendre ; + et - : vitesse.
; =====================================================================================================
VOL_BANK equ 13
VOLMAP  equ 42h                 ; ROM : page 2 de la RAM pour la carte (programme : page B, voir build_prg.py)
        bank VOL_BANK
        org 4000h

vaX     equ SVARS+0             ; position (8.8, unites de la carte)
vaY     equ SVARS+2
vaA     equ SVARS+4             ; cap (8.8, 256 pas par tour)
vaALT   equ SVARS+6             ; altitude (8.8, unites de hauteur)
vaROLL  equ SVARS+8             ; roulis (-48 a 48)
vaPIT   equ SVARS+9             ; tangage (-32 a 32)
vaSPD   equ SVARS+10            ; vitesse (16 a 160)
vaHOR   equ SVARS+11            ; ligne de l'horizon (signee)
vaDX    equ SVARS+12            ; direction du rayon de la colonne (4.12)
vaDY    equ SVARS+14
vaDDX   equ SVARS+16            ; increment d'une colonne a l'autre (4.12)
vaDDY   equ SVARS+18
vTOPU   equ SVARS+20            ; haut de l'ecran dans les coordonnees de la colonne
vPTOP   equ SVARS+21            ; case de la colonne juste sous ce qui reste a dessiner (2 octets)
vaCOL   equ SVARS+23
vaTMP   equ SVARS+24            ; 8 octets
vaXL    equ SVARS+32            ; position : octets de 1/65536 de case sous vaX et vaY
vaYL    equ SVARS+33
vaP     equ SVARS+34            ; avance le long du cap (3 octets : 1/65536, 1/256, entier ; en pas de rayon)
vaF     equ SVARS+38            ; recul des tranches de chaque bande, p mod 1, 2, 4, 8 (8.8, 4 x 2 octets)
vaSX    equ SVARS+46            ; depart du rayon de la colonne : direction x (6 - p mod 1) (4.12)
vaSY    equ SVARS+48
vaSDX   equ SVARS+50            ; increment de vaSX et vaSY d'une colonne a l'autre
vaSDY   equ SVARS+52
vaK     equ SVARS+54            ; pas en cours : lignes par unite de hauteur (8.8)
vaI     equ SVARS+56            ; pas en cours
vaNE    equ SVARS+57            ; bords noirs de l'image : nombre (au plus 255)
vaEP    equ SVARS+58            ; bout de la liste VEDG (2 octets)
VRR     equ WORK+32             ; 64 octets : decalage de l'horizon de chaque colonne (roulis)
OFF     equ 48                  ; decalage des lignes, pour rester dans un octet non signe
;@ROM{
VTR     equ 0C400h              ; tables T des 20 pas (4 par page de 256 octets, 64 hauteurs chacune)
VEDG    equ 0C900h              ; bords noirs : 255 x 2 octets
;@}
;@PRG{
VEDG    equ WORK+256            ; bords noirs : 255 x 2 octets
;@}

VROW0   equ WORK+128                ; VEXPAND : copie de la ligne 0 de la base (64 octets)
VROWT   equ WORK+192                ; ligne de travail (65 octets)

VOL_INIT:
        ld a,VOLMAP
        out (6),a
;@ROM{
        ld hl,VBASE             ; carte de base en B000h (le programme l'y a deja chargee)
        ld de,0B000h
        ld bc,4096
        ldir
;@}
        call VEXPAND
        call VSHADE
        ld hl,64*256
        ld (vaX),hl
        ld (vaY),hl
        ld hl,32*256
        ld (vaA),hl
        ld hl,110*256
        ld (vaALT),hl
        xor a
        ld (vaROLL),a
        ld (vaPIT),a
        ld (vaXL),a
        ld (vaYL),a
        ld (vaP),a
        ld (vaP+1),a
        ld (vaP+2),a
        ld a,56
        ld (vaSPD),a
        ret

VOL_FRAME:
        ld a,VOLMAP
        out (6),a
        call VKEYS
        call VSETUP
        call VSKYF
        call VCOLS
        call CELLDRAW
        call VEDGES
        jp VPLANE

; ------------------------------------------------------------------ commandes et vol
; Valeur signee A (decalee de 128 pour comparer) rapprochee de 128 de C (pas de retour a zero)
VTOWARD:
        cp 128
        ret z
        jr c,.up
        sub c
        cp 128
        ret nc
        ld a,128
        ret
.up:    add a,c
        cp 128
        ret c
        ld a,128
        ret

VKEYS:  ld a,(vDT)
        ld c,a
        ld a,(vKEYS)
        ld b,a
        ld a,(vaROLL)           ; roulis : 2 pas par top vers +-48, retour au neutre sinon
        add a,128
        bit K_RIGHT,b
        jr z,.r1
        add a,c
        add a,c
        cp 176
        jr c,.r3
        ld a,176
        jr .r3
.r1:    bit K_LEFT,b
        jr z,.r2
        sub c
        sub c
        cp 80
        jr nc,.r3
        ld a,80
        jr .r3
.r2:    call VTOWARD
.r3:    sub 128
        ld (vaROLL),a
        ld a,(vaPIT)            ; tangage : haut monte, bas descend
        add a,128
        bit K_UP,b
        jr z,.p1
        add a,c
        cp 160
        jr c,.p3
        ld a,160
        jr .p3
.p1:    bit K_DOWN,b
        jr z,.p2
        sub c
        cp 96
        jr nc,.p3
        ld a,96
        jr .p3
.p2:    call VTOWARD
.p3:    sub 128
        ld (vaPIT),a
        ld a,(vaSPD)            ; + et - : vitesse de 16 a 160
        bit K_PLUS,b
        jr z,.s1
        add a,c
        cp 160
        jr c,.s1
        ld a,160
.s1:    bit K_MINUS,b
        jr z,.s2
        sub c
        cp 16
        jr nc,.s2
        ld a,16
.s2:    ld (vaSPD),a
        ld b,c                  ; boucle sur les tops
.t:     push bc
        ld a,(vaROLL)           ; cap += 2 roulis (8.8)
        ld l,a
        rla
        sbc a,a
        ld h,a
        add hl,hl
        ex de,hl
        ld hl,(vaA)
        add hl,de
        ld (vaA),hl
        ld a,(vaSPD)            ; altitude += tangage x vitesse / 64 (8.8)
        ld c,a
        ld a,(vaPIT)
        ld b,a
        call MULSU
        sra h
        rr l
        sra h
        rr l
        sra h
        rr l
        sra h
        rr l
        sra h
        rr l
        sra h
        rr l
        ex de,hl                ; DE = variation (signee), altitude non signee de 0 a 200
        ld hl,(vaALT)
        bit 7,d
        jr nz,.dn
        add hl,de
        jr c,.top
        push hl
        ld bc,200*256
        or a
        sbc hl,bc
        pop hl
        jr c,.a2
.top:   ld hl,200*256
        jr .a2
.dn:    add hl,de
        jr c,.a2
        ld hl,0
.a2:    ld (vaALT),hl
        ld a,(vaA+1)            ; avance : position += (cos, sin) x vitesse / 2 en 1/65536 de case
        call COS
        call .mv
        ld a,(vaXL)
        add a,l
        ld (vaXL),a
        ld hl,(vaX)
        adc hl,de
        ld (vaX),hl
        ld a,(vaA+1)
        call SIN
        call .mv
        ld a,(vaYL)
        add a,l
        ld (vaYL),a
        ld hl,(vaY)
        adc hl,de
        ld (vaY),hl
        ld a,(vaSPD)            ; p += vitesse x 64 : la meme avance comptee en pas de rayon (le pas avant du
        ld l,a                  ; rayon vaut cos / 128 et sin / 128 case), sans erreur cumulee
        ld h,0
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        ld a,(vaP)
        add a,l
        ld (vaP),a
        ld a,(vaP+1)
        adc a,h
        ld (vaP+1),a
        ld a,(vaP+2)
        adc a,0
        ld (vaP+2),a
        pop bc
        dec b
        jp nz,.t
        ld a,(vaA+1)            ; sol sous l'avion et devant lui, tous les 4 pas jusqu'a 32 : l'altitude visee le
        call COS                ; depasse de 14 ; l'avion y monte en douceur au lieu de sauter
        ld l,a
        rla
        sbc a,a
        ld h,a
        add hl,hl
        add hl,hl
        add hl,hl
        ld (vaTMP+0),hl         ; 4 unites en x (8.8)
        ld a,(vaA+1)
        call SIN
        ld l,a
        rla
        sbc a,a
        ld h,a
        add hl,hl
        add hl,hl
        add hl,hl
        ld (vaTMP+2),hl         ; 4 unites en y
        xor a
        ld (vaTMP+4),a          ; plus haute hauteur vue
        ld hl,(vaX)
        ld de,(vaY)
        ld b,9
.g:     push bc
        push hl
        push de
        call VMAP
        and 63                  ; hauteur (6 bits, unites de 2)
        add a,a
        ld b,a
        ld a,(vaTMP+4)
        cp b
        jr nc,.g1
        ld a,b
        ld (vaTMP+4),a
.g1:    pop hl                  ; y
        ld de,(vaTMP+2)
        add hl,de
        ex de,hl
        pop hl                  ; x
        ld bc,(vaTMP+0)
        add hl,bc
        pop bc
        djnz .g
        ld a,(vaTMP+4)          ; cible = sol + 14
        add a,14
        ld d,a
        ld e,0
        ld hl,(vaALT)
        or a
        sbc hl,de
        jr nc,.ok               ; deja au-dessus
        ex de,hl                ; DE = altitude - cible (negatif)
        ld hl,0
        or a
        sbc hl,de               ; ecart (8.8, positif)
        ld b,6
.m0:    srl h
        rr l
        djnz .m0
        ex de,hl                ; DE = ecart / 64
        ld a,(vDT)              ; montee : ecart x tops / 64, au plus l'ecart
        or a
        jr z,.ok
        cp 64
        jr c,.m1
        ld a,64
.m1:    ld b,a
        ld hl,(vaALT)
.m2:    add hl,de
        djnz .m2
        ld (vaALT),hl
.ok:    ld a,(vaPIT)            ; horizon : 6 + tangage / 3 environ (camera inclinee vers le sol)
        sra a
        sra a
        ld b,a
        sra a
        sra a
        add a,b
        add a,6
        ld (vaHOR),a
        ret
.mv:    ld b,a                  ; L = octet bas, DE = haut (signe) de A x vitesse / 2
        ld a,(vaSPD)
        ld c,a
        call MULSU
        sra h
        rr l
        ld e,h
        ld a,h
        rla
        sbc a,a
        ld d,a
        ret

; VMAP : A = octet de la carte en (H, D) (parties entieres de x et y)
VMAP:   ld a,h
        add a,a
        ld c,a
        ld a,d
        rra
        rr c
        and 3Fh
        or 80h
        ld b,a
        ld a,(bc)
        ret

; ------------------------------------------------------------------ preparation de l'image
VSETUP:
        ; directions : avant f = 2 (cos, sin), droite r = 2 (-sin, cos) ; increment d = 0,4 r (4.12, soit 0,025 r)
        ; premier rayon : 16 f - 31,5 d
        ld a,(vaA+1)
        call SIN
        neg
        ld l,a
        rla
        sbc a,a
        ld h,a
        add hl,hl               ; r.x
        ex de,hl
        ld a,102
        call MUL16S
        ld (vaDDX),hl
        ld a,(vaA+1)
        call COS
        ld l,a
        rla
        sbc a,a
        ld h,a
        add hl,hl               ; r.y
        ex de,hl
        ld a,102
        call MUL16S
        ld (vaDDY),hl
        ld a,(vaA+1)
        call COS
        ld de,(vaDDX)
        call .d0
        ld (vaDX),hl
        ld a,(vaA+1)
        call SIN
        ld de,(vaDDY)
        call .d0
        ld (vaDY),hl
        ; roulis : decalage de la colonne c = (31,5 - c) x rs / 256, rs = roulis x 85 / 32 (8.8)
        ld a,(vaROLL)
        ld b,a
        ld c,85
        call MULS
        ld b,5
.rs:    sra h
        rr l
        djnz .rs
        ld (vaTMP+2),hl         ; rs
        ld d,h
        ld e,l
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl               ; 64 rs
        or a
        sbc hl,de               ; 63 rs
        sra h
        rr l                    ; 31,5 rs : colonne de gauche ; l'horizon monte du cote ou l'avion s'incline
        ld de,128               ; arrondi
        add hl,de
        ex de,hl
        ld hl,VRR
        ld b,64
.rr:    ld (hl),d               ; partie entiere (signee)
        inc hl
        push hl
        ex de,hl
        ld de,(vaTMP+2)
        or a
        sbc hl,de
        ex de,hl
        pop hl
        djnz .rr
        jp VSLICE
; HL = 32 A - 31,5 DE (A = cos ou sin signe, DE = increment)
.d0:    ld l,a
        rla
        sbc a,a
        ld h,a
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl               ; 32 A
        push hl
        ld h,d
        ld l,e
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl               ; 64 d
        or a
        sbc hl,de               ; 63 d
        sra h
        rr l                    ; 31,5 d
        ex de,hl
        pop hl
        or a
        sbc hl,de
        ret

; ------------------------------------------------------------------ tranches calees sur le terrain
; Les pas du rayon forment 4 bandes de 5 (pas de 1, 2, 4 et 8). Ceux d'une bande sont tenus sur des lignes fixes du
; terrain, perpendiculaires au cap, espacees de la longueur du pas : la bande de pas s est reculee de p mod s, p etant
; l'avance le long du cap. En vol droit, le meme pas lit donc les memes cases d'une image a l'autre et seule sa
; distance change ; il passe a la ligne suivante quand p franchit un multiple de s. D'une bande a la suivante, le
; pas vaut 2s, ou s quand le bit s de la partie entiere de p est mis (VRAY). Comme la distance de chaque pas change
; a chaque image, ses tables de projection sont refaites ici : T(h) = OFF + horizon + (altitude - 2h) x 10 / z,
; ligne du haut du terrain de hauteur h vu au pas de distance z, bornee de 0 a 255.
VSLICE: ld a,(vaP+1)            ; vaF : p mod 1, 2, 4, 8
        ld (vaF),a
        ld (vaF+2),a
        ld (vaF+4),a
        ld (vaF+6),a
        xor a
        ld (vaF+1),a
        ld a,(vaP+2)
        and 1
        ld (vaF+3),a
        ld a,(vaP+2)
        and 3
        ld (vaF+5),a
        ld a,(vaP+2)
        and 7
        ld (vaF+7),a
        ld de,(vaDX)            ; depart des rayons : direction x (6 - p mod 1)
        call .sg
        ld (vaSX),hl
        ld de,(vaDY)
        call .sg
        ld (vaSY),hl
        ld de,(vaDDX)
        call .sg
        ld (vaSDX),hl
        ld de,(vaDDY)
        call .sg
        ld (vaSDY),hl
        ld hl,VZT               ; une table T par pas
        xor a
.s:     ld (vaI),a
        push hl
        ld e,(hl)               ; distance nominale du pas (8.8)
        inc hl
        ld d,(hl)
        inc hl
        ld a,(hl)               ; bande x 2
        ld l,a
        ld h,0
        ld bc,vaF
        add hl,bc
        ld c,(hl)
        inc hl
        ld b,(hl)
        ex de,hl
        or a
        sbc hl,bc               ; z = nominale - recul de la bande
        ld b,4                  ; k = 20 / z : lignes par unite de hauteur (8.8), lu dans RZ par z au 1/16
.z16:   srl h
        rr l
        djnz .z16
        ld bc,-96
        add hl,bc
        add hl,hl
        ld bc,RZ
        add hl,bc
        ld a,(hl)
        inc hl
        ld h,(hl)
        ld l,a
        ld (vaK),hl
        ex de,hl
        ld hl,(vaALT)
        call MUL32              ; DEHL = altitude x k
        srl d
        rr e
        rr h                    ; altitude x k / 512 : E.H, D = au-dela de 255
        ld l,h
        ld h,e
        ld a,(vaHOR)
        add a,OFF
        ld c,a
        ld a,h
        add a,c
        ld h,a
        ld a,d
        adc a,0
        ld d,a                  ; D:HL = T(0) (8.8 sur 17 bits)
        ld bc,(vaK)             ; on commence a h = 8 : - 8 k
        sla c
        rl b
        sla c
        rl b
        sla c
        rl b
        or a
        sbc hl,bc
        ld a,d
        sbc a,0
        pop de                  ; DE -> entree de VZT
        push de
        inc de
        inc de
        inc de
        push af
        ld a,(de)               ; page de la table
        ld b,a
        inc de
        ld a,(de)               ; position dans la page (+ 8)
        ld c,a
        pop af
        ld de,(vaK)
        jp m,.neg
        call VTBLD
        jr .nx
.neg:   call VZERO              ; tout au-dessus de l'ecran
.nx:    pop hl
        ld de,5
        add hl,de
        ld a,(vaI)
        inc a
        cp VNZ
        jp c,.s
        ret
; HL = DE x (6 - p mod 1) (4.12 signe)
.sg:    push de
        ld a,(vaP+1)
        srl a
        call MUL16S             ; DE x (p mod 1) / 2
        add hl,hl
        ex de,hl
        pop hl
        push de
        ld d,h
        ld e,l
        add hl,hl
        add hl,de
        add hl,hl               ; 6 DE
        pop de
        or a
        sbc hl,de
        ret

; VTBLD : remplit une table T de BC (hauteurs 8 a 63) : T = octet haut de HL, puis HL -= DE (k), 0 une fois
; negatif. A non nul : HL depasse 65535 ; tant que c'est le cas, T = 255 (sous l'ecran), boucle lente.
VTBLD:  or a
        jp z,VTU
.s:     ld a,255
        ld (bc),a
        inc c
        ld a,c
        and 63
        ret z
        sbc hl,de
        jr nc,.s
.m:     ld a,h
        ld (bc),a
        inc c
        ld a,c
        and 63
        ret z
        sbc hl,de
        jr nc,.m
VZERO:  ld a,c                  ; le reste de la table a 0
        and 63
        ret z
        xor a
        ld (bc),a
        inc c
        jr VZERO

; ------------------------------------------------------------------ colonnes
VCOLS:  push iy
        xor a                   ; liste des bords noirs vide
        ld (vaNE),a
        ld hl,VEDG
        ld (vaEP),hl
        xor a
.col:   ld (vaCOL),a
        ld e,a                  ; decalage de l'horizon de la colonne
        ld d,0
        ld hl,VRR
        add hl,de
        ld a,(hl)
        neg
        add a,OFF               ; haut de l'ecran : OFF - R
        ld (vTOPU),a
        ld b,a
        add a,32
        ld iyl,a                ; rien de dessine : on part du bas de l'ecran
        ld iyh,0                ; pas encore de pas cache (chaque pas cache l'augmente)
        ld a,(vaCOL)            ; sous le bas de l'ecran : CELLS + 2048 + colonne
        ld l,a
        ld h,(CELLS + 2048) >> 8
        ld (vPTOP),hl
        ld hl,(vaDX)            ; rayon de la colonne en 8.8
        sra h                   ; 4.12 -> 8.8
        rr l
        sra h
        rr l
        sra h
        rr l
        sra h
        rr l
        ld (vaTMP+0),hl         ; pas x
        ld hl,(vaDY)
        sra h                   ; 4.12 -> 8.8
        rr l
        sra h
        rr l
        sra h
        rr l
        sra h
        rr l
        ld (vaTMP+2),hl         ; pas y
        ld hl,(vaSY)            ; depart : la camera + direction x (6 - p mod 1)
        ld de,(vaSDY)
        push hl
        add hl,de
        ld (vaSY),hl
        pop hl
        sra h                   ; 4.12 -> 8.8
        rr l
        sra h
        rr l
        sra h
        rr l
        sra h
        rr l
        ld de,(vaY)
        add hl,de
        push hl                 ; y de depart
        ld hl,(vaSX)
        ld de,(vaSDX)
        push hl
        add hl,de
        ld (vaSX),hl
        pop hl
        sra h                   ; 4.12 -> 8.8
        rr l
        sra h
        rr l
        sra h
        rr l
        sra h
        rr l
        ld de,(vaX)
        add hl,de               ; HL = x de depart
        ld de,(vaTMP+0)         ; DE = pas x
        exx
        pop hl                  ; HL' = y de depart
        ld de,(vaTMP+2)         ; DE' = pas y
        exx
        call VRAY
        ld hl,(vaDX)            ; colonne suivante
        ld de,(vaDDX)
        add hl,de
        ld (vaDX),hl
        ld hl,(vaDY)
        ld de,(vaDDY)
        add hl,de
        ld (vaDY),hl
        ld a,(vaCOL)
        inc a
        cp 64
        jp c,.col
        pop iy
        ret

; VSKYF : tout l'ecran en ciel (degrade par ligne), par la pile ; le terrain le recouvre ensuite
VSKYF:  ld hl,VSKY+31
        ld de,CELLS+2048
        ld a,32
.r:     push af
        ld b,(hl)
        ld c,b
        dec hl
        ex de,hl
        ld (vSPSAVE),sp
        di
        ld sp,hl
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        push bc
        ld hl,0
        add hl,sp
        ld sp,(vSPSAVE)
        ei
        ex de,hl
        pop af
        dec a
        jr nz,.r
        ret

; FILLV : pas visible. A = ligne du haut du terrain (coordonnees de la colonne), C = octet de la carte, B = page des
; couleurs ; remplit jusqu'a IYL (exclu) et remonte IYL. Colonne pleine : abandonne le rayon.
; IYH non nul : des pas caches precedent celui-ci, sa premiere case borde donc une crete plus proche : un trait noir
; d'un point de haut est note sur sa ligne du bas (VEDGE), ce qui dessine le contour des cretes.
FILLV:  push hl
        push de
        ld e,a
        ld a,(bc)               ; couleur
        ld c,a
        ld a,(vTOPU)
        cp e
        jr c,.ok
        ld e,a                  ; coupe au haut de l'ecran
.ok:    ld a,iyl
        sub e
        ld b,a                  ; cases a remplir, de bas en haut
        ld a,e
        ld iyl,a
        ld hl,(vPTOP)
        ld de,-64
        ld a,iyh
        or a
        jr z,.n
        ld iyh,0
        ld a,(vTOPU)            ; rien encore de dessine dans la colonne : pas de bord
        add a,32
        sub iyl
        sub b
        jr z,.n
        push hl                 ; bord de crete : trait noir d'un point sur la ligne du bas de la premiere case
        add hl,de
        ld a,80h
        call VEDGE
        pop hl
.n:     ld a,c
.f:     add hl,de
        ld (hl),a
        djnz .f
.e:     ld (vPTOP),hl
        pop de
        pop hl
        ld a,(vTOPU)
        cp iyl
        ret c
        pop af                  ; colonne pleine
        jp VCOLEND

; VEDGE : note un bord noir dans la case HL (dans CELLS), sur sa ligne du bas si A = 80h, du haut si A = 0. Garde
; tout sauf AF. Les bords sont traces apres CELLDRAW par VEDGES, a la taille d'un point d'ecran et non d'une case.
VEDGE:  push de
        push hl
        ld d,a
        ld a,(vaNE)
        inc a
        jr z,.x                 ; liste pleine
        ld (vaNE),a
        ld a,h
        sub CELLS >> 8
        or d
        ld d,a
        ld e,l                  ; position de la case (11 bits) et ligne
        ld hl,(vaEP)
        ld (hl),e
        inc hl
        ld (hl),d
        inc hl
        ld (vaEP),hl
.x:     pop hl
        pop de
        ret

; VEDGES : chaque bord note devient deux points noirs (la largeur d'une case), sur une seule ligne d'ecran, dans les
; deux plans de la paire de dessin.
VEDGES: ld a,(vaNE)
        or a
        ret z
        ld b,a
        ld hl,VEDG
.e:     ld e,(hl)
        inc hl
        ld d,(hl)
        inc hl
        push hl
        push bc
        ld a,d                  ; octet de l'ecran : ligne de case x 32 (deux lignes d'ecran)
        and 7
        ld h,a
        ld a,e
        and 0C0h
        ld l,a
        srl h
        rr l
        ld a,e                  ; + colonne / 4
        and 3Ch
        rrca
        rrca
        or l
        ld l,a
        bit 7,d                 ; ligne du bas de la case : + 16
        jr z,.t
        set 4,l
.t:     ld a,(vDRAW)
        add a,h
        ld h,a
        ld c,0C0h               ; deux points : C0h decale de 2 x (colonne mod 4)
        ld a,e
        and 3
        jr z,.m
.s:     srl c
        srl c
        dec a
        jr nz,.s
.m:     ld a,(hl)
        or c
        ld (hl),a
        set 2,h
        ld a,(hl)
        or c
        ld (hl),a
        pop bc
        pop hl
        djnz .e
        ret

; ------------------------------------------------------------------ carte
; VEXPAND : carte de base 64 x 64 (hauteurs sur 6 bits) en B000h -> carte 128 x 128 en 8000h, chaque case
; intermediaire etant la moyenne de ses voisines. L'ecriture finit par recouvrir la base ; la ligne 0, encore utile
; pour les dernieres lignes (la carte se referme sur elle-meme), est copiee d'abord.
VEXPAND:
        ld hl,0B000h
        ld de,VROW0
        ld bc,64
        ldir
        ld de,8000h
        xor a
.y:     ld (vaTMP),a            ; ligne de sortie y
        srl a
        push af
        call .row
        ld (vaTMP+2),hl         ; ligne de base y / 2
        pop af
        inc a
        and 63
        call .row
        ld (vaTMP+4),hl         ; ligne suivante
        push de
        ld de,VROWT
        ld hl,(vaTMP+2)
        ld a,(vaTMP)
        rra
        jr c,.odd
        ld bc,64                ; y pair : la ligne de base
        ldir
        jr .wr
.odd:   push ix                 ; y impair : moyenne des deux lignes
        ld ix,(vaTMP+4)
        ld b,64
.o:     ld a,(hl)
        add a,(ix+0)
        rra
        ld (de),a
        inc hl
        inc ix
        inc de
        djnz .o
        pop ix
.wr:    ld a,(VROWT)
        ld (VROWT+64),a
        pop de
        ld hl,VROWT             ; x pair : la case, x impair : moyenne avec la suivante
        ld b,64
.x:     ld a,(hl)
        ld (de),a
        inc de
        inc hl
        add a,(hl)
        rra
        ld (de),a
        inc de
        djnz .x
        ld a,(vaTMP)
        inc a
        cp 128
        jr c,.y
        ret
; HL = ligne A de la base (la ligne 0 est lue dans sa copie)
.row:   or a
        ld hl,VROW0
        ret z
        ld l,a
        ld h,0
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        ld bc,0B000h
        add hl,bc
        ret

; VSHADE : ombre de chaque case d'apres les pentes (difference des cases a quatre pas en x et en y), deux bits du
; haut de l'octet (0 au soleil, 3 a l'ombre franche), par la table VSHD.
VSHADE: ld hl,8000h
.c:     ld a,l
        and 80h
        ld b,a
        ld a,l
        add a,4
        and 7Fh
        or b
        ld e,a
        ld d,h
        ld a,(de)
        and 3Fh
        ld c,a                  ; quatre cases a droite
        ld a,l
        sub 4
        and 7Fh
        or b
        ld e,a
        ld a,(de)
        and 3Fh
        neg
        add a,c                 ; droite - gauche
        call .q
        add a,a
        add a,a
        add a,a
        add a,a
        ld c,a
        push hl
        ld de,512
        add hl,de               ; quatre cases plus bas (la carte se referme)
        ld a,h
        cp 0C0h
        jr c,.d
        sub 40h
        ld h,a
.d:     ld a,(hl)
        and 3Fh
        ld b,a
        pop hl
        push hl
        ld de,-512
        add hl,de               ; quatre cases plus haut
        ld a,h
        cp 80h
        jr nc,.u
        add a,40h
        ld h,a
.u:     ld a,(hl)
        and 3Fh
        neg
        add a,b                 ; bas - haut
        call .q
        or c
        ld e,a
        ld d,VSHD >> 8
        ld a,(de)
        ld b,a
        pop hl
        ld a,(hl)
        and 3Fh
        or b
        ld (hl),a
        inc hl
        ld a,h
        cp 0C0h
        jr nz,.c
        ret
; A = difference signee -> (A + 2) / 4 borne de -8 a 7, plus 8
.q:     add a,2
        sra a
        sra a
        add a,8
        jp p,.q1
        xor a
.q1:    cp 16
        ret c
        ld a,15
        ret

; ------------------------------------------------------------------ avion
; Polygones deja tournes pour 25 roulis (tables VPLT, engendrees) : nuance, nombre de sommets, sommets x y.
VPLANE: ld a,(vaROLL)           ; indice (roulis + 48) / 4
        add a,48
        srl a
        srl a
        add a,a
        ld e,a
        ld d,0
        ld hl,VPLT
        add hl,de
        ld a,(hl)
        inc hl
        ld h,(hl)
        ld l,a
.pl:    ld a,(hl)
        cp 0FFh
        ret z
        inc hl
        push hl
        call SETSHADE
        pop hl
        ld a,(hl)
        inc hl
        ld (vNPOLY),a
        ld b,a
        ld de,POLYV
.v:     ld a,(hl)
        inc hl
        ld (de),a
        inc de
        xor a
        ld (de),a
        inc de
        ld a,(hl)
        inc hl
        ld (de),a
        inc de
        xor a
        ld (de),a
        inc de
        djnz .v
        push hl
        call FILLPOLY
        pop hl
        jr .pl

VOL_HELP: ; aide (F1) : lignes en petite police
        db "GAUCHE DROITE : VIRER",0
        db "HAUT : MONTER  BAS : DESCENDRE",0
        db "+ - : VITESSE  ENTER : SUITE",0
        db 0FFh
