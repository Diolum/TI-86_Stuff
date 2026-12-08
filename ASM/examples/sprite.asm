; sprite.asm : un dessin de 8 x 8 points deplace par les fleches
; Lecture directe du clavier (plusieurs touches a la fois), cadence reglee par HALT.
; EXIT termine le programme.

        include "ti86.inc"

        org _asm_exec_ram

        call _runindicoff
        call _clrLCD
        set indicOnly,(iy+indicflags)   ; le systeme ne lit plus le clavier : le programme le fait lui-meme

        ld bc,60*256+28         ; position de depart : x = 60, y = 28
        ld (pos),bc
        ld hl,bonhomme
        call ecr_sprite8        ; premier trace

boucle:
        ld a,4                  ; 4 interruptions : environ 50 images par seconde
        call out_attend

        ld bc,(pos)             ; B = x, C = y
        push bc                 ; ancienne position
        ld a,KG_0               ; groupe des fleches
        call cla_groupe         ; bit 0 bas, 1 gauche, 2 droite, 3 haut
        rra
        jr nc,pas_bas
        inc c
pas_bas:
        rra
        jr nc,pas_gauche
        dec b
pas_gauche:
        rra
        jr nc,pas_droite
        inc b
pas_droite:
        rra
        jr nc,pas_haut
        dec c
pas_haut:
        ; rester dans l'ecran : x de 0 a 120, y de 0 a 56
        ld a,b
        cp 121
        jr c,x_bon
        pop de
        push de
        ld b,d                  ; hors limite : on garde l'ancien x
x_bon:
        ld a,c
        cp 57
        jr c,y_bon
        pop de
        push de
        ld c,e
y_bon:
        pop de                  ; D = ancien x, E = ancien y
        ld a,b
        cp d
        jr nz,bouge
        ld a,c
        cp e
        jr z,touche_exit        ; rien n'a change : rien a redessiner
bouge:
        ld (pos),bc
        push bc
        ld b,d
        ld c,e
        ld hl,bonhomme
        call ecr_sprite8        ; efface l'ancien (second trace au meme endroit)
        pop bc
        ld hl,bonhomme
        call ecr_sprite8        ; trace le nouveau

touche_exit:
        ld a,KG_6               ; groupe de EXIT
        call cla_groupe
        bit 6,a
        jr z,boucle

        call cla_relache        ; sinon l'appui sur EXIT serait relu par la calculatrice
        res indicOnly,(iy+indicflags)
        call _clrScrn
        call _homeUp
        ret

pos:    dw 0                    ; octet bas : y, octet haut : x

bonhomme:
        db 00111100b
        db 01000010b
        db 10100101b
        db 10000001b
        db 10100101b
        db 10011001b
        db 01000010b
        db 00111100b

        include "ecran.asm"
        include "clavier.asm"
        include "outils.asm"
