; compteur.asm : garder une valeur d'un lancement a l'autre, dans une variable de la calculatrice
; Le programme compte ses propres lancements dans la chaine NBLANCE (2 octets). Il la cree au premier
; lancement. La variable se voit dans le menu MEM et s'efface comme n'importe quelle chaine.

        include "ti86.inc"

        org _asm_exec_ram

        call _clrScrn
        call _homeUp
        in a,(P_PAGE8000)
        ld (page),a             ; la page visible en 8000h sera remise a la sortie

        ld hl,nom
        rst 20h                 ; _MOV10TOOP1 : le nom passe dans OP1
        rst 10h                 ; _FINDSYM : retenue si la variable n'existe pas
        jr nc,trouvee

        ld hl,nom               ; premiere fois : creer une chaine de 2 octets
        rst 20h
        ld hl,2
        call _CREATESTRNG       ; B:DE = adresse des donnees
        ld a,b
        ex de,hl
        call _load_ram_ahl      ; la bonne page est mise en 8000h, HL pointe les donnees
        inc hl
        inc hl                  ; passer les 2 octets de longueur
        xor a
        ld (hl),a               ; compteur a zero
        inc hl
        ld (hl),a
        ld hl,nom
        rst 20h
        rst 10h                 ; la retrouver, pour suivre le meme chemin que les autres fois

trouvee:
        ld a,b                  ; B:DE = adresse des donnees sur trois octets
        ex de,hl
        call _load_ram_ahl
        inc hl
        inc hl
        ld e,(hl)               ; lire le compteur (octet bas d'abord)
        inc hl
        ld d,(hl)
        inc de                  ; un lancement de plus
        ld (hl),d               ; l'ecrire a sa place
        dec hl
        ld (hl),e
        push de

        ld a,(page)
        out (P_PAGE8000),a      ; fini avec la variable : la page d'origine revient

        ld hl,texte
        call _puts
        pop hl
        call out_dec
        call _getkey
        call _clrScrn
        call _homeUp
        ret

page:   db 0
nom:    db T_CHAINE,7,"NBLANCE",0    ; type, longueur du nom, nom : 10 octets en tout
texte:  db "Lancement numero",0

        include "outils.asm"
