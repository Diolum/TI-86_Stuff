; ports.asm : parler au materiel
; Fleches haut et bas : contraste. ON : sortie. Le programme lit la touche ON sur le port 3 et regle le
; contraste par le port 2.

        include "ti86.inc"

        org _asm_exec_ram

        call _runindicoff
        call _clrScrn
        ld hl,0*256+0           ; colonne 0, ligne 0
        ld (_curRow),hl
        ld hl,aide1
        call _puts
        ld hl,0*256+1           ; colonne 0, ligne 1
        ld (_curRow),hl
        ld hl,aide2
        call _puts
        ld hl,0*256+3
        ld (_curRow),hl
        ld hl,aide3
        call _puts
        set indicOnly,(iy+indicflags)

boucle:
        ld hl,11*256+3          ; colonne 11, ligne 3 : a la suite de « Contraste : »
        ld (_curRow),hl
        ld a,(_contraste)
        ld l,a
        ld h,0
        call out_dec            ; la valeur courante, de 0 a 31

        ld a,20
        call out_attend         ; un dixieme de seconde entre deux pas

        ld a,KG_0
        call cla_groupe
        ld b,a
        ld a,(_contraste)
        bit 3,b                 ; haut : plus sombre
        jr z,pas_haut
        cp 31
        jr nc,pas_haut
        inc a
pas_haut:
        bit 0,b                 ; bas : plus clair
        jr z,pas_bas
        or a
        jr z,pas_bas
        dec a
pas_bas:
        ld (_contraste),a       ; le systeme garde la valeur ici
        out (P_CONTRASTE),a     ; et le port la donne a l'ecran

        call cla_on             ; Z si ON est appuyee
        jr nz,boucle

attente:
        call cla_on             ; attendre qu'elle soit relachee
        jr z,attente
        res onInterrupt,(iy+onflags)    ; sans cela, le systeme annoncerait ERROR 06 BREAK
        res indicOnly,(iy+indicflags)
        call _clrScrn
        call _homeUp
        ret

aide1:  db "Haut, bas : regler",0
aide2:  db "ON : fin",0
aide3:  db "Contraste :",0

        include "clavier.asm"
        include "outils.asm"
