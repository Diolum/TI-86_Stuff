; =====================================================================================================
; Partie 4 : feu. Un tampon de 64 x 36 temperatures (0 a 48) : chaque case prend la moyenne de trois cases du
; dessous et de celle d'encore en dessous, moins un refroidissement tire d'une table au hasard (de 0 a 4) ; le bas est attise au
; hasard et le texte "TI-86", toujours brulant, s'affiche en blanc cerne de noir devant ses flammes. Haut et bas : force du feu ; gauche et droite : vent.
; =====================================================================================================
FEU_BANK equ 9
        bank FEU_BANK
        org 4000h

fuPOW   equ SVARS+0             ; force (probabilite d'une braise au fond, sur 256)
fuWIND  equ SVARS+1             ; vent : -1, 0 ou 1
FB      equ WORK                ; 36 lignes de 64 temperatures (+ 1 octet de bord de chaque cote)
FBW     equ 66                  ; largeur d'une ligne du tampon
FMASK   equ WORK+2600           ; texte : 64 x 16 cases (1 : chaud)
FSCR    equ WORK+3700           ; sortie des lignes non affichees
FHOTL   equ WORK+3800           ; cases chaudes du texte : adresses dans FB (fin : 0)
FSTL    equ WORK+4400           ; cases du texte a l'ecran : adresse dans CELLS, valeur (fin : 0)
fuTMP   equ SVARS+2
FTY     equ 10                  ; ligne du haut du texte

FEU_INIT:
        ld a,200
        ld (fuPOW),a
        ld hl,FB
        ld bc,36*FBW
.z:     ld (hl),0
        inc hl
        dec bc
        ld a,b
        or c
        jr nz,.z
        ld hl,FMASK             ; masque du texte : police 5 x 7 en cases de 2 x 2
        ld bc,64*16
.zm:    ld (hl),0
        inc hl
        dec bc
        ld a,b
        or c
        jr nz,.zm
        ld hl,FUTXT
        ld de,FMASK+64+2
.ch:    ld a,(hl)
        or a
        jr z,.done
        inc hl
        push hl
        push de
        sub 32
        ld l,a
        ld h,0
        ld b,h
        ld c,l
        add hl,hl
        add hl,hl
        add hl,hl
        or a
        sbc hl,bc
        ld bc,FONT
        add hl,bc
        ld c,7
.r:     ld a,(hl)
        push de
        ld b,5
.p:     rla
        jr nc,.n
        ex de,hl
        ld (hl),1
        inc hl
        ld (hl),1
        push bc
        ld bc,63
        add hl,bc
        ld (hl),1
        inc hl
        ld (hl),1
        or a
        sbc hl,bc
        dec hl
        dec hl
        pop bc
        ex de,hl
.n:     inc de
        inc de
        djnz .p
        pop de
        push hl
        ld hl,128
        add hl,de
        ex de,hl
        pop hl
        inc hl
        dec c
        jr nz,.r
        pop de
        ld hl,12
        add hl,de
        ex de,hl
        pop hl
        jr .ch
.done:  ld hl,FMASK+65          ; contour : case vide qui touche une lettre (8 voisines) -> 2
        ld c,14
.dr:    ld b,62
.dc:    ld a,(hl)
        or a
        jr nz,.dn
        push hl
        ld de,-65
        add hl,de
        ld a,(hl)
        inc hl
        or (hl)
        inc hl
        or (hl)
        ld de,62
        add hl,de
        or (hl)
        inc hl
        inc hl
        or (hl)
        add hl,de
        or (hl)
        inc hl
        or (hl)
        inc hl
        or (hl)
        pop hl
        and 1
        jr z,.dn
        ld (hl),2
.dn:    inc hl
        djnz .dc
        inc hl
        inc hl
        dec c
        jr nz,.dr
        ld hl,FMASK             ; deux listes, pour ne pas reparcourir les 1024 cases a chaque image
        ld ix,FHOTL
        ld iy,FSTL
        ld d,0
.bl:    ld e,0
.bc:    ld a,(hl)
        or a
        jr z,.bn
        push hl
        push de
        ld (fuTMP),a            ; 1 lettre, 2 contour
        ld l,d                  ; CELLS + (FTY + ligne) x 64 + colonne
        ld h,0
        ld bc,FTY
        add hl,bc
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        ld d,0
        add hl,de
        ld bc,CELLS
        add hl,bc
        ld (iy+0),l
        ld (iy+1),h
        ld a,(fuTMP)
        dec a
        jr z,.w
        ld a,12
.w:     ld (iy+2),a
        inc iy
        inc iy
        inc iy
        pop de
        push de
        ld a,(fuTMP)
        dec a
        jr nz,.nh
        ld l,d                  ; lettre : FB + (FTY + ligne) x 66 + 1 + colonne
        ld h,0
        ld bc,FTY
        add hl,bc
        push hl
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl
        pop bc
        add hl,bc
        add hl,bc
        ld d,0
        add hl,de
        ld bc,FB+1
        add hl,bc
        ld (ix+0),l
        ld (ix+1),h
        inc ix
        inc ix
.nh:    pop de
        pop hl
.bn:    inc hl
        inc e
        ld a,e
        cp 64
        jr c,.bc
        inc d
        ld a,d
        cp 16
        jr c,.bl
        xor a
        ld (iy+1),a
        ld (ix+1),a
        ret

FEU_FRAME:
        call FUKEYS
        call FUSEED
        call FUBURN
        jp CELLDRAW

FUKEYS: ld a,(vKEYS)
        ld b,a
        ld a,(fuPOW)
        bit K_UP,b
        jr z,.u
        add a,3
        jr nc,.u
        ld a,255
.u:     bit K_DOWN,b
        jr z,.d
        sub 3
        cp 60
        jr nc,.d
        ld a,60
.d:     ld (fuPOW),a
        xor a
        bit K_LEFT,b
        jr z,.l
        dec a
.l:     bit K_RIGHT,b
        jr z,.r
        inc a
.r:     ld (fuWIND),a
        ret

; braises : les deux lignes du fond (34 et 35) chaudes au hasard ; le texte (lignes 24 a 32) toujours chaud
FUSEED: ld hl,FB+34*FBW+1
        ld b,64
.s:     push bc
        push hl
        call RAND
        ld a,(fuPOW)
        cp l
        ld a,0
        jr c,.c
        ld a,h
        and 15
        add a,34
.c:     pop hl
        ld (hl),a
        push hl
        ld bc,FBW
        add hl,bc
        ld (hl),a
        pop hl
        inc hl
        pop bc
        djnz .s
        ld hl,FHOTL             ; texte : toujours brulant
        ld c,44
.h:     ld e,(hl)
        inc hl
        ld d,(hl)
        inc hl
        ld a,d
        or a
        ret z
        ld a,c
        ld (de),a
        jr .h

; propagation, de haut en bas : t(x, y) = (t(x-1, y+1) + t(x, y+1) + t(x+1, y+1) + t(x, y+2)) / 4 - r, r de 0 a 4 au hasard
; (vent : on decale la colonne lue). Sortie : cases = PALF[t] pour les 32 premieres lignes.
FUBURN: ld a,(fuWIND)
        ld e,a
        rla
        sbc a,a
        ld d,a
        ld hl,FB+FBW+1          ; ligne du dessous, colonne x (+ vent)
        add hl,de
        ex de,hl                ; DE = source (y + 1)
        ld ix,FBW-1             ; IX suit (x, y + 2), un cran derriere DE
        add ix,de
        ld hl,FB+1              ; HL = destination (y)
        exx
        ld de,CELLS
        ld b,PALF >> 8
        push bc
        call RAND               ; depart au hasard dans la table de refroidissement
        pop bc
        ld h,RNDF >> 8
        exx
        ld a,34
.row:   push af
        cp 2                    ; lignes 32 et 33 : calculees, pas affichees
        jr nz,.go
        exx
        ld de,FSCR
        exx
.go:    ld b,64
.c:     dec de
        ld a,(de)               ; x - 1
        inc de
        ld c,a
        ld a,(de)               ; x
        add a,c
        inc de
        ld c,a
        ld a,(de)               ; x + 1
        add a,c
        add a,(ix+1)            ; (x, y + 2)
        inc ix
        add a,2                 ; moyenne arrondie
        rrca
        rrca
        and 3Fh
        exx
        sub (hl)                ; refroidissement de 0 a 4 (1,6 en moyenne)
        inc l
        jr nc,.p
        xor a
.p:     ld c,a
        ld a,(bc)               ; sortie : palette
        ld (de),a
        inc de
        ld a,c
        exx
        ld (hl),a
        inc hl
        djnz .c
        inc hl                  ; bords de la ligne
        inc hl
        inc de
        inc de
        inc ix
        inc ix
        pop af
        dec a
        jr nz,.row
        ld hl,FSTL              ; le texte par-dessus : lettres blanches, contour noir
.t:     ld e,(hl)
        inc hl
        ld d,(hl)
        inc hl
        ld a,d
        or a
        ret z
        ld a,(hl)
        inc hl
        ld (de),a
        jr .t

FUTXT:  db "TI-86",0

FEU_HELP: ; aide (F1) : lignes en petite police
        db "HAUT BAS : FORCE DU FEU",0
        db "GAUCHE DROITE : VENT",0
        db "ENTER : SUITE  EXIT : RETOUR",0
        db 0FFh
