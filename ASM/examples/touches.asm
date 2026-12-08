; touches.asm : le code de chaque touche
; Chaque appui ecrit une ligne : le code rendu par _getkey, en decimal puis en hexadecimal.
; EXIT termine le programme.

        include "ti86.inc"

        org _asm_exec_ram

        call _clrScrn
        call _homeUp
        ld hl,titre
        call _puts
        call _newline
boucle:
        call _getkey            ; A = code de touche (kEnter, kExit, kF1...)
        cp kExit
        jr z,fin
        push af
        ld l,a
        ld h,0
        call out_dec            ; en decimal
        ld a,' '
        call _putc
        pop af
        call out_hex            ; en hexadecimal
        ld a,'h'
        call _putc
        call _newline           ; en bas de l'ecran, le texte defile
        jr boucle
fin:
        call _clrScrn
        call _homeUp
        ret

titre:  db "Touche ? (EXIT : fin)",0

        include "outils.asm"
