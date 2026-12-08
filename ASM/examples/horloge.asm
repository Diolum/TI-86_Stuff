; horloge.asm : une routine qui tourne toute seule, 200 fois par seconde environ
; Le programme installe une routine sous interruption et rend la main : un petit carre clignote en bas
; a droite de l'ecran pendant que la calculatrice sert normalement. Relancer le programme retire la routine.

        include "ti86.inc"

        org _asm_exec_ram

        call _clrScrn
        call _homeUp
        bit alt_int,(iy+exceptionflg)
        jr z,installer

        res alt_int,(iy+exceptionflg)   ; deja en place : on la retire
        ld hl,retiree
        jp _puts

installer:
        ld hl,routine           ; copier la routine a l'adresse que le systeme appelle
        ld de,_alt_interrupt_exec
        ld bc,fin_routine-routine
        ldir
        ; la somme de controle : six octets de la zone, espaces de 40 (le dernier est en + 199)
        ld a,(_alt_interrupt_exec)
        ld hl,_alt_interrupt_exec+39
        add a,(hl)
        ld hl,_alt_interrupt_exec+79
        add a,(hl)
        ld hl,_alt_interrupt_exec+119
        add a,(hl)
        ld hl,_alt_interrupt_exec+159
        add a,(hl)
        ld hl,_alt_interrupt_exec+199
        add a,(hl)
        ld (_alt_int_chksum),a
        set alt_int,(iy+exceptionflg)   ; a partir d'ici la routine est appelee a chaque interruption
        ld hl,installee
        jp _puts

; La routine, telle qu'elle sera recopiee en _alt_interrupt_exec. Elle ne tourne pas ici : toute adresse
; interne se calcule depuis _alt_interrupt_exec. A, BC, DE et HL sont libres ; IX et IY doivent rester intacts.
routine:
        ld hl,_alt_interrupt_exec+(compte-routine)
        inc (hl)
        ld a,(hl)
        cp 100                  ; une demi-seconde
        ret c
        ld (hl),0
        ld hl,ECRAN+60*16+15    ; coin en bas a droite : lignes 60 a 63, points 120 a 127
        ld b,4
clignote:
        ld a,(hl)
        xor 00011110b
        ld (hl),a
        ld de,16
        add hl,de
        djnz clignote
        ret
compte: db 0
fin_routine:

installee: db "Horloge installee",0
retiree:   db "Horloge retiree",0
