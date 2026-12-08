; squelette.asm : point de depart d'un nouveau programme
; Copier ce fichier, le renommer (8 caracteres au plus : c'est le nom du programme dans la calculatrice),
; puis :   python3 tools/asm86.py monprog.asm

        include "ti86.inc"

        org _asm_exec_ram

; ------------------------------------------------------------------------------------- entree
        ld (pile),sp            ; pour pouvoir quitter depuis n'importe quel sous-programme
        call _runindicoff       ; plus d'indicateur d'activite dans le coin
        call _clrScrn
        call _homeUp

        ; ... le programme ...
        ld hl,texte
        call _puts
        call _getkey

; ------------------------------------------------------------------------------------- sortie
; Tous les chemins de fin sautent ici : jp quitter
quitter:
        ld sp,(pile)
        ; ... defaire ici ce que le programme a change : drapeaux, port 6, interruptions ...
        call _clrScrn           ; laisser un ecran propre
        call _homeUp
        ret

; ------------------------------------------------------------------------------------- donnees
pile:   dw 0
texte:  db "Mon programme",0

; ------------------------------------------------------------------------------------- routines
;       include "ecran.asm"     ; dessin point par point
;       include "clavier.asm"   ; lecture directe du clavier
;       include "outils.asm"    ; hexadecimal, hasard, attente, multiplication, division
