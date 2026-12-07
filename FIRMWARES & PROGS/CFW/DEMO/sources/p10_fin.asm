; =====================================================================================================
; Partie 7 : generique. Un champ d'etoiles qui fonce vers nous, et le texte qui monte, en fondu gris aux bords.
; ENTER revient au debut de la demo.
; =====================================================================================================
FIN_BANK equ 12
        bank FIN_BANK
        org 4000h

fnPOS   equ SVARS+0             ; defilement en 1/64 de point (2 octets)
fnY     equ SVARS+2             ; ligne en cours (2 octets, signe)
fnTMP   equ SVARS+4
FNSTAR  equ WORK                ; etoiles : x, y, z
FNN     equ 40

FIN_INIT:
        ld hl,0
        ld (fnPOS),hl
        ld ix,FNSTAR
        ld b,FNN
.st:    push bc
        call RAND
        ld (ix+0),l
        ld (ix+1),h
        call RAND
        ld a,l
        or 16
        ld (ix+2),a
        ld de,3
        add ix,de
        pop bc
        djnz .st
        ret

FIN_FRAME:
        ld de,0FFFFh            ; fond noir
        call FILLPAIR
        call FNSTARS
        jp FNTEXT

; ------------------------------------------------------------------ etoiles (comme celles du logo, plus rapides)
FNSTARS:
        ld ix,FNSTAR
        ld b,FNN
.s:     push bc
        ld a,(vDT)
        add a,a
        add a,a
        ld c,a
        ld a,(ix+2)
        sub c
        jr c,.new
        cp 12
        jr nc,.ok
.new:   call RAND
        ld (ix+0),l
        ld (ix+1),h
        ld a,255
.ok:    ld (ix+2),a
        ld l,a                  ; R = 2048 / z
        ld h,FNREC >> 8
        ld c,(hl)
        push bc
        ld a,(ix+0)
        call PJ
        ld de,64
        add hl,de
        pop bc
        ld a,h
        or a
        jr nz,.n
        ld a,l
        cp 128
        jr nc,.n
        ld (fnTMP),a
        ld a,(ix+1)
        sra a
        call PJ
        ld de,32
        add hl,de
        ld a,h
        or a
        jr nz,.n
        ld a,l
        cp 64
        jr nc,.n
        ld e,a
        ld a,(fnTMP)
        ld d,a
        ld a,(ix+2)             ; loin : gris fonce ; moyen : gris clair ; pres : blanc
        cp 170
        ld a,0
        ld (vLOPF),a
        ld a,2
        ld (vLOPC),a
        jr nc,.p
        ld a,2
        ld (vLOPF),a
        ld a,(ix+2)
        cp 90
        ld a,0
        jr nc,.c
        ld a,2
.c:     ld (vLOPC),a
.p:     push de
        call PLOTOP
        pop de
        ld a,(ix+2)
        cp 60
        jr nc,.n
        inc d                   ; proche : 2 points
        call PLOTOP
.n:     ld de,3
        add ix,de
        pop bc
        dec b
        jp nz,.s
        ret

; ------------------------------------------------------------------ texte
FNTEXT: ld a,(vDT)              ; 4/64 de point par top : 12 points par seconde environ
        add a,a
        add a,a
        ld e,a
        ld d,0
        ld hl,(fnPOS)
        add hl,de
        ld (fnPOS),hl
        ld b,6                  ; en points
.sh:    srl h
        rr l
        djnz .sh
        ex de,hl
        ld hl,64
        or a
        sbc hl,de
        ld (fnY),hl             ; ordonnee de la premiere ligne
        ld hl,FNTXT
.ln:    ld a,(hl)
        cp 0FFh
        jr z,.end
        push hl
        ld de,(fnY)
        ld a,d
        or a
        jr z,.pos
        inc a
        jr nz,.skip             ; tres au-dessus
        ld a,e
        cp -7
        jr c,.skip              ; sortie par le haut
        jr .draw
.pos:   ld a,e
        cp 64
        jr nc,.skip             ; pas encore entree par le bas
.draw:  add a,8                 ; gris selon la hauteur : fondu en haut et en bas
        ld l,a
        ld h,FNFADE >> 8
        ld a,(hl)
        call SETTEXT
        pop hl
        push hl
        ld b,0                  ; centre : x = (129 - 6 n) / 2
.len:   ld a,(hl)
        or a
        jr z,.lz
        inc hl
        inc b
        jr .len
.lz:    ld a,b
        add a,a
        add a,b
        add a,a
        ld b,a
        ld a,129
        sub b
        sra a
        ld d,a
        ld a,(fnY)
        ld e,a
        pop hl
        push hl
        call BIGTEXT
.skip:  pop hl
.nx:    ld a,(hl)               ; ligne suivante
        inc hl
        or a
        jr nz,.nx
        push hl
        ld hl,(fnY)
        ld de,10
        add hl,de
        ld (fnY),hl
        pop hl
        jr .ln
.end:   ld hl,(fnY)             ; tout est passe : on recommence
        bit 7,h
        ret z
        ld hl,0
        ld (fnPOS),hl
        ret

FIN_HELP: ; aide (F1) : lignes en petite police
        db "ENTER : RECOMMENCER LA DEMO",0
        db "EXIT : RETOUR",0
        db "F5 : IMAGES PAR SECONDE",0
        db 0FFh
