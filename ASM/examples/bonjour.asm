; bonjour.asm : le plus petit programme utile
; Efface l'ecran, ecrit une ligne, attend une touche, rend la main.

        include "ti86.inc"

        org _asm_exec_ram       ; D748h : l'adresse ou la calculatrice lance tout programme assembleur

        call _clrScrn           ; ecran vide
        call _homeUp            ; curseur en haut a gauche
        ld hl,message           ; HL = adresse du texte
        call _puts              ; ecrit jusqu'au 0 final
        call _getkey            ; attend une touche (son code revient dans A)
        call _clrScrn           ; laisse un ecran propre : le systeme y ecrira « Done »
        call _homeUp
        ret                     ; retour a la calculatrice

message:
        db "Bonjour TI-86 !",0
