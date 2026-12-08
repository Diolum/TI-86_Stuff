; texte.asm : les deux polices, le curseur, l'inverse video, un nombre

        include "ti86.inc"

        org _asm_exec_ram

        call _clrScrn
        call _runindicoff       ; plus de motif qui tourne dans le coin

        ; grande police : le curseur se place par sa ligne (0 a 7) et sa colonne (0 a 20)
        ld hl,0*256+0           ; H = colonne 0, L = ligne 0
        ld (_curRow),hl         ; _curRow recoit L, _curCol (l'octet suivant) recoit H
        ld hl,grand
        call _puts

        ld hl,4*256+2           ; colonne 4, ligne 2
        ld (_curRow),hl
        set textInverse,(iy+textflags)  ; blanc sur noir
        ld hl,inverse
        call _puts
        res textInverse,(iy+textflags)  ; a remettre avant de quitter

        ; un nombre : _dispAHL ecrit A:HL en decimal sur 5 caracteres
        ld hl,0*256+4
        ld (_curRow),hl
        ld hl,score
        call _puts
        xor a
        ld hl,1986
        call _dispAHL

        ; petite police : le crayon se place au point pres
        ld a,48
        ld (_penRow),a          ; ligne de points 48
        ld a,20
        ld (_penCol),a          ; colonne de points 20
        ld hl,petit
        call _vputs

        ld a,57
        ld (_penRow),a
        xor a
        ld (_penCol),a
        ld hl,bas
        call _vputs

        call _getkey
        call _clrScrn
        call _homeUp
        ret

grand:   db "Grande police : 21x8",0
inverse: db " inverse video ",0
score:   db "Score :",0
petit:   db "petite police, au point pres",0
bas:     db "derniere ligne possible : 57",0
