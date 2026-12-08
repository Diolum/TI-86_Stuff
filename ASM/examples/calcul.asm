; calcul.asm : calculer avec les nombres de la calculatrice
; Racine de 2, un produit, un quotient, un nombre au hasard, puis le resultat range dans la variable R.

        include "ti86.inc"

        org _asm_exec_ram

        call _clrScrn
        call _homeUp

        call _OP1SET2           ; OP1 = 2
        call _SQROOT            ; OP1 = racine de OP1
        call ecrire

        ld hl,douze             ; une constante du programme : 10 octets
        rst 20h                 ; OP1 = 12,5
        call _OP2SET4           ; OP2 = 4
        call _FPMULT            ; OP1 = OP1 x OP2
        call ecrire             ; 50

        call _OP2SET8           ; OP2 = 8
        call _FPDIV             ; OP1 = OP1 / OP2
        call ecrire             ; 6.25

        call _CONVOP1           ; DE = partie entiere de OP1 (6), A = E
        ex de,hl
        call out_dec
        call _newline

        call _RANDOM            ; OP1 = hasard entre 0 et 1
        call ecrire

        ; ranger -1,5 dans la variable reelle R : la supprimer si elle existe, puis la creer
        in a,(P_PAGE8000)
        push af
        ld hl,nom
        rst 20h
        rst 10h
        call nc,_delvar
        ld hl,nom
        rst 20h
        call _CREATEREAL        ; B:DE = adresse des 10 octets du nombre
        ld a,b
        ex de,hl
        call _load_ram_ahl
        ex de,hl
        ld hl,valeur
        ld bc,10
        ldir
        pop af
        out (P_PAGE8000),a

        ld hl,range
        call _puts
        call _getkey
        call _clrScrn
        call _homeUp
        ret

; ecrire : met OP1 en texte et l'ecrit sur une ligne
ecrire:
        ld a,19                 ; 19 caracteres au plus
        call _op1texte          ; le texte arrive dans OP3, termine par 0
        ld hl,_OP3
        call _puts
        jp _newline

; un nombre : signe (00h ou 80h), exposant sur 2 octets (FC00h pour 10^0), puis 14 chiffres
douze:  db 00h, 01h,0FCh, 12h,50h,00h,00h,00h,00h,00h      ; 1,25 x 10^1
valeur: db 80h, 00h,0FCh, 15h,00h,00h,00h,00h,00h,00h      ; -1,5 x 10^0
nom:    db T_REEL,1,"R",0,0,0,0,0,0,0
range:  db "R vaut -1.5",0

        include "outils.asm"
