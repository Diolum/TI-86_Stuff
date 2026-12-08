; rebond.asm : une animation sans scintillement
; Chaque image est dessinee en entier dans une image de travail (le tampon du graphe), puis recopiee
; d'un bloc dans l'ecran. EXIT termine le programme.

        include "ti86.inc"

        org _asm_exec_ram

        call _runindicoff
        set indicOnly,(iy+indicflags)
        ld hl,_plotSScreen
        ld (ecr_base),hl        ; les routines de dessin travaillent maintenant hors de l'ecran

image:
        call ecr_efface         ; image de travail vide

        ld bc,0*256+0
        ld de,128*256+64
        call ecr_cadre

        ld bc,(balle)           ; B = x, C = y
        ld hl,dessin
        call ecr_sprite8

        call ecr_copie          ; l'image complete passe a l'ecran

        ld a,3
        call out_attend         ; environ 15 millisecondes entre deux images

        ; avancer la balle, rebondir sur le cadre
        ld a,(balle+1)          ; x
        ld hl,vx
        add a,(hl)
        ld (balle+1),a
        cp 2
        jr c,tourne_x
        cp 118
        jr c,x_fait
tourne_x:
        ld a,(hl)
        neg
        ld (hl),a
x_fait:
        ld a,(balle)            ; y
        ld hl,vy
        add a,(hl)
        ld (balle),a
        cp 2
        jr c,tourne_y
        cp 54
        jr c,y_fait
tourne_y:
        ld a,(hl)
        neg
        ld (hl),a
y_fait:
        ld a,KG_6
        call cla_groupe
        bit 6,a                 ; EXIT
        jr z,image

        call cla_relache
        res indicOnly,(iy+indicflags)
        set graphdraw,(iy+graphflags)   ; le tampon du graphe a servi : le graphe sera retrace
        call _clrScrn
        call _homeUp
        ret

balle:  db 20,30                ; y, x
vx:     db 2
vy:     db 1

dessin:
        db 00111100b
        db 01111110b
        db 11111111b
        db 11111111b
        db 11111111b
        db 11111111b
        db 01111110b
        db 00111100b

        include "ecran.asm"
        include "clavier.asm"
        include "outils.asm"
