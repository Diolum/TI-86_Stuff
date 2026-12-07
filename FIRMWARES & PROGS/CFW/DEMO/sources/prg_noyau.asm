; ------------------------------------------------------------------ programme : chargement des parties
; La variable de donnees contient "D86", un numero de version, un annuaire de 6 octets par image (decalage depuis
; le debut du contenu, taille decompressee, adresse de destination), puis les images compressees (voir lz86.py).
; Adresse absolue : A:HL (A pour les bits 16 et plus). La RAM paginee commence en 10000h (page 1) : l'adresse X est
; dans la page (X >> 14) - 3, a l'adresse X & 3FFFh de la fenetre ou cette page est vue.

; FARMAP : A:HL -> page ecrite sur le port vSRCPT (et gardee dans vSRCP), HL dans la fenetre vSRCW
FARMAP: push bc
        ld c,a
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
        ld (vSRCP),a
        ld b,a
        ld a,(vSRCPT)
        ld c,a
        ld a,b
        out (c),a
        ld a,h
        and 3Fh
        ld b,a
        ld a,(vSRCW)
        or b
        ld h,a
        pop bc
        ret

; GETB : A = octet lu en (HL), HL avance ; au bout de la fenetre, la page suivante y est mise
GETB:   ld a,(hl)
        inc hl
        push af
        ld a,(vSRCW)
        add a,40h
        cp h
        jr nz,.ok
        ld a,(vSRCW)
        ld h,a
        push bc
        ld a,(vSRCPT)
        ld c,a
        ld a,(vSRCP)
        inc a
        ld (vSRCP),a
        out (c),a
        pop bc
.ok:    pop af
        ret

; UNLZ : decompresse depuis HL (fenetre de lecture) vers DE, BC octets a produire
UNLZ:   ld (vLZC),bc
.t:     ld bc,(vLZC)
        ld a,b
        or c
        ret z
        call GETB
        bit 7,a
        jr nz,.m
        ld c,a                  ; jeton + 1 octets tels quels
        ld b,0
        inc bc
        call .dec
.l:     call GETB
        ld (de),a
        inc de
        dec bc
        ld a,b
        or c
        jr nz,.l
        jr .t
.m:     and 7Fh                 ; copie de jeton - 7Dh octets depuis DE - distance
        add a,3
        ld c,a
        ld b,0
        call .dec
        call GETB
        ld (vLZO),a
        call GETB
        ld (vLZO+1),a
        push hl
        push de
        ld hl,(vLZO)
        ex de,hl
        or a
        sbc hl,de
        pop de
        ldir
        pop hl
        jr .t
.dec:   push hl
        ld hl,(vLZC)
        or a
        sbc hl,bc
        ld (vLZC),hl
        pop hl
        ret

; UNPACK : A = numero d'image ; la lecture passe par la fenetre vSRCW / vSRCPT, la destination doit etre visible
UNPACK: push af
        ld a,(pDATA+2)
        ld hl,(pDATA)
        call FARMAP
        ld b,4                  ; "D86" et version
.m:     call GETB
        djnz .m
        pop af
        or a
        jr z,.e
        ld c,a
.s:     ld b,6                  ; entrees precedentes
.s1:    call GETB
        djnz .s1
        dec c
        jr nz,.s
.e:     call GETB
        ld (vLZO),a
        call GETB
        ld (vLZO+1),a           ; decalage
        call GETB
        ld c,a
        call GETB
        ld b,a                  ; taille
        call GETB
        ld e,a
        call GETB
        ld d,a                  ; destination
        push de
        push bc
        ld hl,(pDATA)
        ld de,(vLZO)
        add hl,de
        ld a,(pDATA+2)
        adc a,0
        call FARMAP
        pop bc
        pop de
        jp UNLZ

; PLOAD : A = image de la partie (en 4000h), C = image de sa page B (a son adresse dans 8000h a BFFFh) ou FFh
PLOAD:  push af
        ld a,c
        inc a
        jr z,.a
        ld a,(vPAGEB)
        out (6),a               ; destination : page B en 8000h
        ld a,40h                ; lecture par la fenetre 4000h
        ld (vSRCW),a
        ld a,5
        ld (vSRCPT),a
        ld a,c
        call UNPACK
.a:     ld a,(pPAGEA)
        out (5),a               ; destination : page A en 4000h
        ld a,80h                ; lecture par la fenetre 8000h
        ld (vSRCW),a
        ld a,6
        ld (vSRCPT),a
        pop af
        call UNPACK
        ld a,(pPAGEA)
        out (5),a
        ld a,(vPAGEB)
        out (6),a
        ret

; ------------------------------------------------------------------ programme : retour au systeme
; QUIT : la petite routine de sortie est recopiee dans la page A (7E00h), qui ne sert plus, et y continue : elle
; remet la page 0 du systeme depuis la sauvegarde puis saute dans l'amorce (rendue avec la page 0), qui remet les
; ports, la pile et le mode d'interruption du systeme.
XORG    equ 7E00h
QUIT:   di
        ld a,(pPAGEA)
        out (5),a
        ld hl,XSTUB
        ld de,XORG
        ld bc,XSTUBN
        ldir
        jp XORG
XSTUB:
;@ XSTUB
XSTUBN  equ $-XSTUB
