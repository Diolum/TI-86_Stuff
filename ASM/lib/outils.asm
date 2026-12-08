; lib/outils.asm : petites routines d'usage courant
;
;       include "outils.asm"

; out_hex : ecrit A en hexadecimal (2 caracteres) au curseur. Garde BC, DE, HL.
out_hex:
        push af
        rrca
        rrca
        rrca
        rrca
        call out_hex1
        pop af
out_hex1:
        and 0Fh
        add a,'0'
        cp '9'+1
        jr c,out_hex2
        add a,7                 ; A a F
out_hex2:
        push bc
        push de
        push hl
        call _putc
        pop hl
        pop de
        pop bc
        ret

; out_dec : ecrit HL en decimal (0 a 65 535) au curseur, sur 5 caracteres cadres a droite.
out_dec:
        xor a
        jp _dispAHL

; out_alea : A = nombre au hasard de 0 a 255. Garde BC et DE.
; Suite de 65 535 valeurs (registre a decalage sur 16 bits) : assez pour un jeu, pas pour des statistiques.
out_alea:
        ld hl,(out_graine)
        ld a,h
        rra
        ld a,l
        rra
        xor h
        ld h,a
        ld a,l
        rra
        ld a,h
        rra
        xor l
        ld l,a
        xor h
        ld h,a
        ld (out_graine),hl
        ld a,l
        ret
out_graine: dw 0ACE1h           ; jamais 0

; out_alea_depart : choisit un depart different a chaque lancement, d'apres le registre R du Z80.
out_alea_depart:
        ld a,r
        ld l,a
        ld h,5Ah
        ld (out_graine),hl
        ret

; out_attend : attend A interruptions (environ A / 200 seconde). Les interruptions doivent etre permises.
out_attend:
        halt
        dec a
        jr nz,out_attend
        ret

; out_mul8 : HL = H x E (8 bits par 8 bits). Garde BC.
out_mul8:
        ld d,0
        ld l,d
        ld a,8
out_mul81:
        add hl,hl
        jr nc,out_mul82
        add hl,de
out_mul82:
        dec a
        jr nz,out_mul81
        ret

; out_div8 : HL / C -> HL = quotient, A = reste. C de 1 a 255. Garde C et DE.
out_div8:
        ld b,16
        xor a
out_div81:
        add hl,hl
        rla
        jr c,out_div83          ; le reste depasse 255 : il contient forcement C
        cp c
        jr c,out_div82
out_div83:
        sub c
        inc l
out_div82:
        djnz out_div81
        ret
