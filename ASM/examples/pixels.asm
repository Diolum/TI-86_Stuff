; pixels.asm : dessiner dans la memoire de l'ecran
; Un cadre, des diagonales faites point par point, une trame ecrite octet par octet.

        include "ti86.inc"

        org _asm_exec_ram

        call _runindicoff
        call _clrLCD

        ; un cadre autour de l'ecran
        ld bc,0*256+0           ; B = x = 0, C = y = 0
        ld de,128*256+64        ; D = largeur, E = hauteur
        call ecr_cadre

        ; une diagonale : un point allume tous les (x, x / 2)
        ld b,2
diag:
        ld a,b
        srl a
        ld c,a                  ; y = x / 2
        call ecr_allume
        inc b
        ld a,b
        cp 126
        jr c,diag

        ; l'autre diagonale, en inversant les points : elle troue la premiere la ou elles se croisent
        ld b,2
diag2:
        ld a,b
        srl a
        ld c,a
        ld a,63
        sub c
        ld c,a                  ; y = 63 - x / 2
        call ecr_inverse
        inc b
        ld a,b
        cp 126
        jr c,diag2

        ; une trame ecrite directement : 4 lignes de 4 octets, au milieu en bas
        ld hl,ECRAN+52*16+6     ; ligne 52, octet 6 (points 48 a 55)
        ld b,4
trame:
        ld (hl),0AAh            ; 10101010
        inc hl
        ld (hl),0AAh
        inc hl
        ld (hl),0AAh
        inc hl
        ld (hl),0AAh
        ld de,16-3+16           ; deux lignes plus bas, au meme octet de depart
        add hl,de
        djnz trame

        call _getkey
        call _clrScrn
        call _homeUp
        ret

        include "ecran.asm"
