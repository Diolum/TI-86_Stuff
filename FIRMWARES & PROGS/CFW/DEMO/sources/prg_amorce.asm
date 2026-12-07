; =====================================================================================================
; DEMO86 : programme assembleur de la TI-86 (Asm(DEMO86) sur l'ecran de calcul). Le systeme le recopie en D748h.
; Premier etage, encore sous le systeme : trouve la variable de donnees DEMO86D, choisit dans la memoire libre deux
; pages entieres (A et B) et une place de 15 Ko pour sauver la page 0, puis passe au deuxieme etage, recopie en
; page A. A la fin de la demo, la routine de sortie remet la page 0 et revient ici (FINISH).
; =====================================================================================================
_FINDSYM equ 46CBh              ; cherche la variable nommee en OP1 : B, D, E = adresse absolue des donnees
_CLRSCRN equ 4A82h              ; efface l'ecran et la memoire du texte
_HOMEUP  equ 4A95h              ; curseur en haut a gauche
_PUTS    equ 4A37h              ; affiche la chaine HL (terminee par 0)
_NEWLINE equ 4A5Fh
OP1      equ 0C089h
DATAEND  equ 0D29Dh             ; fin des donnees des variables (adresse absolue sur 3 octets : A, puis HL)
VATBOT   equ 0D29Ah             ; bas de la table des variables (meme forme)
S2ORG    equ 7E00h
SAVELEN  equ 3C00h              ; C000h a FBFFh

        org 0D748h
BOOT:   ld (bSP),sp
        ld (bIY),iy
        in a,(5)
        ld (bP5),a
        in a,(6)
        ld (bP6),a
        ld hl,DNOM              ; variable de donnees
        ld de,OP1
        ld bc,DNOMN
        ldir
        call _FINDSYM
        ld hl,MABS
        jp c,ERREUR
        ld a,b                  ; contenu : adresse des donnees + 2 (taille de la chaine)
        ex de,hl
        ld de,2
        add hl,de
        adc a,0
        ld (bDATA),hl
        ld (bDATA+2),a
        call MAP8               ; "D86" et la version attendue
        ld de,MAGIC
        ld b,4
.v:     call GET8
        ex de,hl
        cp (hl)
        ex de,hl
        inc de
        ld hl,MVER
        jp nz,ERREUR
        ld hl,(bTMP)
        djnz .v
        ; memoire libre : de la fin des donnees (+ 64) au bas de la table des variables (- 64)
        ld a,(DATAEND)
        ld hl,(DATAEND+1)
        ld de,64
        add hl,de
        adc a,0
        ld (bF0),hl
        ld (bF0+2),a
        ld de,3FFFh             ; premiere page entiere : (F0 + 3FFFh) >> 14
        add hl,de
        adc a,0
        call SHR14
        ld (bU0),a
        ld a,(VATBOT)
        ld hl,(VATBOT+1)
        ld de,64
        or a
        sbc hl,de
        sbc a,0
        ld (bF1),hl
        ld (bF1+2),a
        call SHR14              ; fin des pages entieres : F1 >> 14
        ld (bU1),a
        ld hl,bU0
        sub (hl)
        jp c,EMEM
        cp 2
        jp c,EMEM
        ld b,a                  ; pages entieres libres
        ld a,(bU0)
        sub 3
        or 40h
        ld (bPA),a              ; page A
        inc a
        ld (bPB),a              ; page B
        ld a,b
        cp 3
        jr c,.q
        ld a,(bU0)              ; une troisieme page entiere : la sauvegarde y va
        add a,2
        call SHL14
        jr .ok
.q:     ld a,(bU0)              ; sinon apres B, jusqu'a F1 ?
        add a,2
        call SHL14
        ld (bTMP),hl
        ld (bTMP+2),a
        ld c,a
        ex de,hl
        ld a,(bF1+2)
        ld hl,(bF1)
        or a
        sbc hl,de
        sbc a,c
        call ASSEZ
        ld a,(bTMP+2)
        ld hl,(bTMP)
        jr nc,.ok
        ld a,(bU0)              ; ou avant A, depuis F0 ?
        call SHL14
        ld de,(bF0)
        or a
        sbc hl,de
        ld de,bF0+2
        ex de,hl
        sbc a,(hl)
        ex de,hl
        call ASSEZ
        jp c,EMEM
        ld a,(bF0+2)
        ld hl,(bF0)
.ok:    ld (bSAVE),hl
        ld (bSAVE+2),a
        ld hl,FINISH
        ld (bBOOT),hl
        di                      ; plus d'appel au systeme a partir d'ici
        ld a,(bPA)
        out (5),a               ; page A en 4000h
        ld hl,S2CODE
        ld de,S2ORG
        ld bc,S2CODEN
        ldir
        ld hl,bPA               ; parametres du deuxieme etage
        ld de,S2ORG+S2PRMOFS
        ld bc,10
        ldir
        jp S2ORG

; Fin : la page 0 du systeme vient d'etre remise (avec ce programme et ses variables) ; on remet le reste.
FINISH: ld sp,(bSP)
        ld iy,(bIY)
        ld a,(bP6)
        out (6),a
        ld a,(bP5)
        out (5),a               ; table des appels systeme en 4000h
        ld a,3Ch
        out (0),a               ; ecran du systeme en FC00h
        ld a,0FFh
        out (1),a
        ld a,0Bh
        out (3),a               ; ecran, horloge et ON, comme le systeme
        im 1
        ei
        call _CLRSCRN
        call _HOMEUP
        ret

; Messages d'erreur
EMEM:   ld hl,MMEM
ERREUR: push hl
        call _CLRSCRN
        call _HOMEUP
        pop hl
.l:     push hl                 ; une ligne par chaine, 0FFh apres la derniere
        call _PUTS
        pop hl
.z:     ld a,(hl)
        inc hl
        or a
        jr nz,.z
        push hl
        call _NEWLINE           ; apres chaque ligne, la derniere aussi : Done s'ecrit en dessous
        pop hl
        ld a,(hl)
        inc a
        jr nz,.l
        ret

; ASSEZ : CF = 0 si A:HL >= SAVELEN (A : octet haut)
ASSEZ:  or a
        ret nz
        push de
        push hl
        ld de,SAVELEN
        sbc hl,de
        pop hl
        pop de
        ret

; SHR14 : A = A:HL >> 14
SHR14:  ld b,a
        ld a,h
        rlca
        rlca
        and 3
        sla b
        sla b
        or b
        ret

; SHL14 : A:HL = A << 14
SHL14:  ld h,a
        rrca
        rrca
        and 0C0h
        ld l,0
        ld b,a
        ld a,h
        srl a
        srl a
        ld h,b
        ret

; MAP8 : A:HL -> page sur le port 6 (gardee dans bP), HL dans la fenetre 8000h
MAP8:   ld c,a
        ld a,h
        rlca
        rlca
        and 3
        ld b,a
        ld a,c
        add a,a
        add a,a
        add a,b
        sub 3
        or 40h
        ld (bP),a
        out (6),a
        ld a,h
        and 3Fh
        or 80h
        ld h,a
        ret

; GET8 : A = (HL), HL avance (page suivante au bout de la fenetre) ; HL est aussi garde dans bTMP
GET8:   ld a,(hl)
        inc hl
        push af
        ld a,h
        cp 0C0h
        jr nz,.ok
        ld h,80h
        ld a,(bP)
        inc a
        ld (bP),a
        out (6),a
.ok:    ld (bTMP),hl
        pop af
        ret

DNOM:   db 0Ch,7,"DEMO86D"
DNOMN   equ $-DNOM
MAGIC:  db "D86",1
MABS:   db "DEMO86D manque :",0,"envoyer aussi la",0,"variable DEMO86D.",0,0FFh
MVER:   db "DEMO86D n'est pas",0,"pour ce programme.",0,0FFh
MMEM:   db "Pas assez de memoire",0,"libre : il faut",0,"environ 64 Ko.",0,0FFh

bSP:    dw 0
bIY:    dw 0
bP5:    db 0
bP6:    db 0
bP:     db 0
bTMP:   ds 3
bF0:    ds 3
bF1:    ds 3
bU0:    db 0
bU1:    db 0
bPA:    db 0                    ; dans l'ordre de PRM : pPAGEA, vPAGEB, pDATA, pSAVE, pBOOT
bPB:    db 0
bDATA:  ds 3
bSAVE:  ds 3
bBOOT:  dw 0
S2CODE:
;@ ETAGE2
S2CODEN equ $-S2CODE
