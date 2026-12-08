; lib/ecran.asm : dessin point par point, dans l'ecran ou dans une image de travail
;
;       include "ecran.asm"     (a placer apres le code du programme, avec ses autres routines)
;
; Toutes les routines dessinent dans l'image dont l'adresse est rangee en ecr_base : l'ecran (ECRAN) au depart.
; Pour dessiner hors de l'ecran puis tout montrer d'un coup :
;       ld hl,_plotSScreen
;       ld (ecr_base),hl        ; on dessine dans le tampon du graphe
;       ...
;       call ecr_copie          ; l'image passe a l'ecran
; Coordonnees : B = x de 0 (gauche) a 127, C = y de 0 (haut) a 63. Rien n'est verifie : un point hors de
; l'image ecrit a cote.

ecr_base: dw ECRAN

; ecr_adr : B = x, C = y -> HL = adresse de l'octet, A = masque du point. Garde BC et DE.
ecr_adr:
        ld l,c
        ld h,0
        add hl,hl
        add hl,hl
        add hl,hl
        add hl,hl               ; HL = 16 y
        ld a,b
        rrca
        rrca
        rrca
        and 0Fh                 ; x / 8
        or l
        ld l,a
        push de
        ld de,(ecr_base)
        add hl,de
        pop de
        ld a,b
        and 7                   ; rang du point dans l'octet : 0 = bit 7
        push bc
        ld b,a
        ld a,80h
        jr z,ecr_adr2
ecr_adr1:
        rrca
        djnz ecr_adr1
ecr_adr2:
        pop bc
        ret

; ecr_allume, ecr_eteint, ecr_inverse : B = x, C = y. Gardent BC et DE.
ecr_allume:
        call ecr_adr
        or (hl)
        ld (hl),a
        ret
ecr_eteint:
        call ecr_adr
        cpl
        and (hl)
        ld (hl),a
        ret
ecr_inverse:
        call ecr_adr
        xor (hl)
        ld (hl),a
        ret

; ecr_teste : B = x, C = y -> Z si le point est eteint, NZ s'il est allume. Garde BC et DE.
ecr_teste:
        call ecr_adr
        and (hl)
        ret

; ecr_ligne_h : B = x, C = y, D = longueur (1 a 128) : trait vers la droite. Garde C et E.
ecr_ligne_h:
        call ecr_allume
        inc b
        dec d
        jr nz,ecr_ligne_h
        ret

; ecr_ligne_v : B = x, C = y, D = longueur (1 a 64) : trait vers le bas. Garde B et E.
ecr_ligne_v:
        call ecr_allume
        inc c
        dec d
        jr nz,ecr_ligne_v
        ret

; ecr_cadre : B = x, C = y, D = largeur, E = hauteur (2 au moins) : rectangle vide.
ecr_cadre:
        push bc
        push de
        call ecr_ligne_h        ; haut
        pop de
        pop bc
        push bc
        push de
        ld a,c
        add a,e
        dec a
        ld c,a
        call ecr_ligne_h        ; bas
        pop de
        pop bc
        push bc
        push de
        ld d,e
        call ecr_ligne_v        ; gauche
        pop de
        pop bc
        ld a,b
        add a,d
        dec a
        ld b,a
        ld d,e
        jr ecr_ligne_v          ; droite

; ecr_efface : met l'image a zero.
ecr_efface:
        ld hl,(ecr_base)
        ld d,h
        ld e,l
        inc de
        ld (hl),0
        ld bc,ECRAN_TAILLE-1
        ldir
        ret

; ecr_copie : recopie l'image de travail dans l'ecran (1 024 octets, environ 3,6 millisecondes).
ecr_copie:
        ld hl,(ecr_base)
        ld de,ECRAN
        ld bc,ECRAN_TAILLE
        ldir
        ret

; ecr_sprite8 : B = x (0 a 120), C = y (0 a 56), HL = dessin de 8 octets, un par ligne, bit 7 a gauche.
; Le dessin est trace en inversant les points : un second appel au meme endroit l'efface.
ecr_sprite8:
        push hl
        call ecr_adr
        pop de                  ; DE = dessin, HL = adresse dans l'image
        ld a,b
        and 7
        ld c,a                  ; decalage vers la droite, 0 a 7
        ld b,8
ecr_spr1:
        push bc
        ld a,(de)
        inc de
        push de
        ld d,a
        ld e,0
        ld a,c
        or a
        jr z,ecr_spr3
        ld b,a
ecr_spr2:
        srl d
        rr e
        djnz ecr_spr2
ecr_spr3:
        ld a,(hl)
        xor d
        ld (hl),a
        inc hl
        ld a,(hl)
        xor e
        ld (hl),a
        ld de,15
        add hl,de               ; ligne suivante
        pop de
        pop bc
        djnz ecr_spr1
        ret
