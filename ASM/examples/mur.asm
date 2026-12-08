; mur.asm : un petit jeu complet
; Une balle rebondit sur trois murs ; la raquette du bas se deplace avec les fleches gauche et droite.
; Chaque renvoi vaut un point, et la balle accelere tous les cinq points. EXIT abandonne.
;
; Le programme reunit ce que montrent les autres exemples : image de travail recopiee d'un bloc, lecture
; directe du clavier, cadence par les interruptions, petite police ecrite dans l'image, nombres au hasard.

        include "ti86.inc"

RAQ_Y   equ 60                  ; ligne du haut de la raquette
RAQ_L   equ 18                  ; sa largeur
BALLE   equ 4                   ; cote de la balle

        org _asm_exec_ram

        call _runindicoff
        set indicOnly,(iy+indicflags)           ; le programme lit le clavier lui-meme
        set textwrite,(iy+new_grf_flgs)         ; la petite police s'ecrit dans le tampon du graphe
        ld hl,_plotSScreen
        ld (ecr_base),hl                        ; et le dessin aussi

        ; mise en place d'une partie
        call out_alea_depart
        call out_alea
        and 63
        add a,30
        ld (bx),a               ; x de depart entre 30 et 93
        ld a,10
        ld (by),a
        call out_alea
        and 1
        add a,a
        dec a                   ; -1 ou +1
        ld (vx),a
        ld a,1                  ; un point par image vers le bas
        ld (vy),a
        ld hl,0
        ld (score),hl
        ld a,55
        ld (raq),a
        ld a,4                  ; 4 interruptions d'attente par image au depart
        ld (delai),a

; ------------------------------------------------------------------------------------- une image
image:
        call ecr_efface
        ld hl,(ecr_base)        ; mur du haut : 16 octets pleins, ecrits directement (bien plus rapide
        ld b,16                 ; que 128 appels a ecr_allume)
mur1:
        ld (hl),0FFh
        inc hl
        djnz mur1
        ld b,63                 ; murs de gauche et de droite : un point a chaque bout des 63 autres lignes
mur2:
        set 7,(hl)              ; point 0 de la ligne
        ld de,15
        add hl,de
        set 0,(hl)              ; point 127
        inc hl
        djnz mur2

        ld a,(raq)              ; la raquette : deux lignes
        ld b,a
        ld c,RAQ_Y
        ld d,RAQ_L
        call ecr_ligne_h
        ld a,(raq)
        ld b,a
        ld c,RAQ_Y+1
        ld d,RAQ_L
        call ecr_ligne_h

        ld a,(by)               ; la balle : un carre plein
        ld c,a
        ld e,BALLE
balle1:
        ld a,(bx)
        ld b,a
        ld d,BALLE
        call ecr_ligne_h
        inc c
        dec e
        jr nz,balle1

        ld hl,(score)           ; le score, en petite police, dans l'image
        call nombre
        ld a,2
        ld (_penRow),a
        ld a,4
        ld (_penCol),a
        ld hl,chiffres
        call _vputs

        call ecr_copie          ; l'image passe a l'ecran d'un bloc
        ld a,(delai)
        call out_attend

; ------------------------------------------------------------------------------------- le joueur
        ld a,KG_0
        call cla_groupe
        ld b,a
        ld a,(raq)
        bit 1,b                 ; gauche
        jr z,pas_gauche
        sub 3
        jr nc,pas_gauche
        xor a
pas_gauche:
        bit 2,b                 ; droite
        jr z,pas_droite
        add a,3
        cp 127-RAQ_L
        jr c,pas_droite
        ld a,127-RAQ_L
pas_droite:
        or a
        jr nz,raq_bon
        inc a                   ; jamais dans le mur de gauche
raq_bon:
        ld (raq),a

        ld a,KG_6
        call cla_groupe
        bit 6,a                 ; EXIT
        jp nz,fin_partie

; ------------------------------------------------------------------------------------- la balle
        ld a,(bx)
        ld hl,vx
        add a,(hl)
        ld (bx),a
        cp 2                    ; mur de gauche (x < 2, ou passe sous zero)
        jr c,rebond_x
        cp 127-BALLE
        jr c,x_fait
rebond_x:
        ld a,(hl)
        neg
        ld (hl),a
        ld a,(bx)
        add a,(hl)
        add a,(hl)              ; revenir du bon cote
        ld (bx),a
x_fait:
        ld a,(by)
        ld hl,vy
        add a,(hl)
        ld (by),a
        cp 2                    ; mur du haut
        jr nc,pas_plafond
        ld a,(hl)
        neg
        ld (hl),a
        ld a,2
        ld (by),a
pas_plafond:
        ld a,(by)
        cp RAQ_Y-BALLE          ; la balle arrive a la hauteur de la raquette ?
        jp c,image
        ; touche-t-elle la raquette ? il faut bx + BALLE > raq et bx < raq + RAQ_L
        ld a,(raq)
        ld b,a
        ld a,(bx)
        add a,BALLE
        cp b
        jr c,fin_partie
        jr z,fin_partie
        ld a,b
        add a,RAQ_L
        ld b,a
        ld a,(bx)
        cp b
        jr nc,fin_partie
        ; renvoyee : un point, et la balle repart vers le haut
        ld a,(vy)
        neg
        ld (vy),a
        ld a,RAQ_Y-BALLE-1
        ld (by),a
        ld hl,(score)
        inc hl
        ld (score),hl
        ld a,l                  ; tous les cinq points, une image dure une interruption de moins
        ld c,5
        ld h,0
        call out_div8           ; A = score modulo 5
        or a
        jp nz,image
        ld a,(delai)
        cp 2
        jp c,image
        dec a
        ld (delai),a
        jp image

; ------------------------------------------------------------------------------------- la fin
fin_partie:
        call cla_relache
        res textwrite,(iy+new_grf_flgs)
        res indicOnly,(iy+indicflags)
        set graphdraw,(iy+graphflags)   ; le tampon du graphe a servi
        call _clrScrn
        ld hl,4*256+2
        ld (_curRow),hl
        ld hl,perdu
        call _puts
        ld hl,4*256+4
        ld (_curRow),hl
        ld hl,points
        call _puts
        ld hl,(score)
        call out_dec
        call _getkey
        call _clrScrn
        call _homeUp
        ret

; nombre : HL (0 a 65 535) -> 5 chiffres dans « chiffres », zeros de tete compris
nombre:
        ld de,chiffres+4
        ld b,5
nombre1:
        push bc
        ld c,10
        call out_div8           ; HL = HL / 10, A = reste
        pop bc
        add a,'0'
        ld (de),a
        dec de
        djnz nombre1
        ret

bx:     db 0
by:     db 0
vx:     db 0
vy:     db 0
raq:    db 0
delai:  db 0
score:  dw 0
chiffres: db "00000",0
perdu:  db "Partie finie",0
points: db "Points :",0

        include "ecran.asm"
        include "clavier.asm"
        include "outils.asm"
