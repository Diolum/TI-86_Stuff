; =====================================================================================================
;  RICKROLL : animation en boucle pour la TI-86, programme assembleur (Asm(RICKROLL) sur l'ecran de calcul).
;
;  Le systeme recopie le programme en D748h et l'appelle. Les images (64 x 64 points, 4 niveaux de gris) sont
;  dans la chaine RICKD, compressees (voir enc_rr.py), et lues sur place par les fenetres 4000h a 7FFFh (port 5)
;  et 8000h a BFFFh (port 6), qui montrent deux pages de RAM qui se suivent.
;  Tout le travail se fait dans la zone des programmes assembleur (D748h a FA6Fh) : le systeme, ses variables et
;  sa memoire libre ne sont pas touches. ON ramene a l'ecran principal.
;
;  Gris : chaque ecran est fait de deux plans de 1 Ko, fonce (F) et clair (C). L'interruption d'horloge (environ
;  200 par seconde) montre le plan fonce deux fois sur trois et le plan clair une fois sur trois : un point vaut
;  (2F + C) / 3, soit blanc, gris clair, gris fonce et noir. Une nouvelle image ne remplace l'ancienne qu'au debut
;  d'un cycle de trois, pour que chaque cycle montre les deux plans d'une meme image.
;
;  Memoire (page 0 de la RAM) :
;    D748h        ce programme et ses variables
;    E000h E400h  PA, PB : les deux tampons tasses (1024 octets : plan fonce 64 x 8 octets, puis plan clair)
;    E800h EC00h  ecran A : plan fonce, plan clair (l'image au milieu, octets 4 a 11 de chaque ligne)
;    F000h F400h  ecran B
;    F800h        table de l'interruption en mode 2 (257 fois F9h), saut en F9F9h
; =====================================================================================================
_FINDSYM equ 46CBh              ; variable nommee en OP1 : B, D, E = adresse absolue des donnees, retenue si absente
_CLRSCRN equ 4A82h              ; efface l'ecran et la memoire du texte
_HOMEUP  equ 4A95h              ; curseur en haut a gauche
_PUTS    equ 4A37h              ; affiche la chaine HL (terminee par 0)
_NEWLINE equ 4A5Fh
OP1      equ 0C089h

PA       equ 0E000h             ; tampons tasses (les copies du flux sont relatives a PA)
PB       equ 0E400h
ECRA     equ 0E800h             ; ecrans : plan fonce, puis plan clair 400h plus loin
ECRB     equ 0F000h
IM2TAB   equ 0F800h
IM2SAUT  equ 0F9F9h
NHDR     equ 10                 ; en-tete de RICKD
PORTA    equ ECRA >> 8 & 3Fh | (ECRA + 400h >> 8 & 3Fh) << 8   ; port 0 : plan fonce, plan clair de l'ecran A
PORTB    equ ECRB >> 8 & 3Fh | (ECRB + 400h >> 8 & 3Fh) << 8
XBUF     equ PA >> 8 ^ PB >> 8  ; passer d'un tampon (ou d'un ecran) a l'autre : octet haut XOR
XECR     equ ECRA >> 8 ^ ECRB >> 8

        org 0D748h
DEBUT:  in a,(5)
        ld (sP5),a
        in a,(6)
        ld (sP6),a
        ld hl,NOM               ; la chaine RICKD
        ld de,OP1
        ld bc,12
        ldir
        call _FINDSYM
        jp c,EABS
        di                      ; ports 5 et 6 sur RICKD : plus d'appel au systeme ni de son interruption
        ld a,b                  ; A:HL = adresse absolue du mot de taille
        ex de,hl
        ld bc,2
        add hl,bc
        adc a,0
        ld (vD),hl              ; debut du contenu
        ld (vD+2),a
        call MONTRE             ; ports 5 et 6, HL dans la fenetre 4000h
        ld de,hMAG              ; en-tete
        ld bc,NHDR
        ldir
        ld hl,hMAG
        ld de,MAGIC
        ld b,5
.v:     ld a,(de)
        cp (hl)
        jp nz,EVER
        inc hl
        inc de
        djnz .v
        ld a,(vD+2)             ; debut de la boucle : contenu + son decalage
        ld hl,(vD)
        ld de,(hBOUC)
        add hl,de
        adc a,0
        call PAGE
        ld (vLPAGE),a
        ld (vLPTR),hl
        ld a,(vD+2)             ; premiere image : juste apres l'en-tete
        ld hl,(vD)
        ld de,NHDR
        add hl,de
        adc a,0
        call MONTRE
        ld (vPTR),hl

; ------------------------------------------------------------------------------------- mise en place
        ld hl,PA                ; tampons et ecrans a zero (E000h a F7FFh)
        ld de,PA+1
        ld bc,1800h-1
        ld (hl),0
        ldir
        ld hl,IM2TAB            ; table du mode 2 : 257 fois F9h, saut vers INT en F9F9h
        ld de,IM2TAB+1
        ld bc,256
        ld (hl),0F9h
        ldir
        ld a,0C3h
        ld (IM2SAUT),a
        ld hl,INT
        ld (IM2SAUT+1),hl
        ld hl,PORTA
        ld (vMONT),hl           ; ecran affiche : A (vide)
        ld hl,PORTB
        ld (vDOSP),hl           ; ecran de derriere : B
        ld hl,ECRB
        ld (vDOS),hl
        ld hl,PA
        ld (vBUF),hl
        ld a,(hNI)              ; images a decoder avant de revenir au debut de la boucle : l'entree, puis la boucle
        ld b,a
        ld a,(hNB)
        add a,b
        ld (vRESTE),a
        xor a
        ld (vQUIT),a
        ld (vPEND),a
        ld (vPHASE),a
        ld h,a
        ld l,a
        ld (vTICK),hl
        ld (vCIBLE),hl
        ld a,ECRA >> 8 & 3Fh
        out (0),a
        ld a,IM2TAB >> 8
        ld i,a
        im 2
        ld a,0Bh                ; ecran, horloge et ON, comme le systeme
        out (3),a
        ei

; ------------------------------------------------------------------------------------- boucle des images
IMAGE:  ld hl,(vPTR)
        ld de,(vBUF)
        call DECODE
        ld (vPTR),hl
        ld hl,vRESTE
        dec (hl)
        jr nz,.aff
        ld a,(hNB)              ; fin de la boucle : retour a sa premiere image
        ld (hl),a
        ld a,(vLPAGE)
        ld (vPAGE),a
        out (5),a
        inc a
        out (6),a
        ld hl,(vLPTR)
        ld (vPTR),hl
.aff:   ld hl,(vBUF)            ; l'image tassee va dans l'ecran de derriere
        ld de,(vDOS)
        inc de
        inc de
        inc de
        inc de
        call COPIE
.pret:  ld hl,(vDOSP)           ; a montrer au prochain debut de cycle, a partir de l'instant prevu
        ld (vNOUV),hl
        ld a,1
        ld (vPEND),a
.att:   ld a,(vQUIT)
        or a
        jr nz,FIN
        ld a,(vPEND)
        or a
        jr z,.vu
        halt
        jr .att
.vu:    ld a,(hTPI)             ; instant de l'image suivante
        ld hl,(vCIBLE)
        add a,l
        ld l,a
        jr nc,.c
        inc h
.c:     ld (vCIBLE),hl
        ld a,(vBUF+1)           ; tampon tasse suivant : PA <-> PB
        xor XBUF
        ld (vBUF+1),a
        ld a,(vDOS+1)           ; ecran de derriere : A <-> B (les valeurs du port 0 changent du meme bit)
        xor XECR
        ld (vDOS+1),a
        ld a,(vDOSP)
        xor XECR
        ld (vDOSP),a
        ld a,(vDOSP+1)
        xor XECR
        ld (vDOSP+1),a
        jr IMAGE

; ------------------------------------------------------------------------------------- sortie
FIN:    di
        ld a,(sP6)
        out (6),a
        ld a,(sP5)
        out (5),a               ; table des appels systeme en 4000h
        ld a,3Ch
        out (0),a               ; ecran du systeme en FC00h
        ld a,0FFh
        out (1),a
        ld a,0Bh
        out (3),a
        im 1
        ei
        call _CLRSCRN
        call _HOMEUP
        ret

; ------------------------------------------------------------------------------------- interruption
; Mode 2 : l'horloge avance le compteur de tops et le cycle des gris (fonce, fonce, clair) ; au debut d'un
; cycle, une image prete et arrivee a son instant devient celle qu'on montre. ON demande la sortie.
; Acquittement : bits 0 et 1 du port 3 a zero, puis 0Bh.
INT:    push af
        in a,(3)
        rra                     ; bit 0 : ON vient d'etre enfoncee
        jr c,.on
.horl:  rra                     ; bit 1 : top d'horloge
        jr nc,.ack
        push hl
        ld hl,(vTICK)
        inc hl
        ld (vTICK),hl
        ld a,(vPHASE)
        inc a
        cp 3
        jr c,.ph
        ld a,(vPEND)            ; debut d'un cycle : image suivante ?
        or a
        jr z,.p0
        push de
        ld de,(vCIBLE)
        or a
        sbc hl,de
        pop de
        jp m,.p0                ; pas encore son instant
        ld hl,(vNOUV)
        ld (vMONT),hl
.mont:  xor a                   ; (etiquette pour la verification : une nouvelle image est montree)
        ld (vPEND),a
.p0:    xor a
.ph:    ld (vPHASE),a
        cp 2
        ld a,(vMONT)            ; plan fonce
        jr nz,.f
        ld a,(vMONT+1)          ; plan clair
.f:     out (0),a
        pop hl
.ack:   ld a,08h
        out (3),a
        ld a,0Bh
        out (3),a
        pop af
        ei
        reti
.on:    ld a,1
        ld (vQUIT),a
        in a,(3)
        rra
        jr .horl

; ------------------------------------------------------------------------------------- decodage
; DECODE : une image du flux HL dans le tampon tasse DE (PA ou PB), 1024 octets. Rend HL apres l'image.
;   00nnnnnn                      n + 1 octets tels quels, qui suivent
;   01nnnnnn aaaaaaaa 00000aaa    copier n + 10 octets depuis PA + a
;   10nnnnnn                      garder n + 1 octets (l'image d'avant dans ce tampon)
;   11nnnaaa aaaaaaaa             copier n + 2 octets depuis PA + a
; Une operation lit au plus 65 octets du flux : il suffit de faire glisser les fenetres entre deux operations,
; quand HL a passe 8000h.
DECODE: ld a,d
        add a,4
        ld (vFINB),a
.op:    bit 7,h
        call nz,GLISSE
        ld a,(hl)
        inc hl
        cp 40h
        jr c,.tel
        cp 80h
        jr c,.long
        cp 0C0h
        jr c,.garde
        ld c,a                  ; copie courte
        rrca
        rrca
        rrca
        and 7
        add a,2
        ld b,a
        ld a,c
        and 7
        or PA >> 8
        push hl
        ld l,(hl)
        ld h,a
        ld c,b
        ld b,0
        ldir
        pop hl
        inc hl
        jr .suite
.tel:   inc a
        ld c,a
        ld b,0
        ldir
        jr .suite
.long:  and 3Fh
        add a,10
        ld c,a
        ld b,0
        ld a,(hl)
        inc hl
        push hl
        ld h,(hl)
        ld l,a
        ld a,h
        or PA >> 8
        ld h,a
        ldir
        pop hl
        inc hl
        jr .suite
.garde: and 3Fh
        inc a
        add a,e
        ld e,a
        jr nc,.suite
        inc d
.suite: ld a,e
        or a
        jr nz,.op
        ld a,(vFINB)
        cp d
        jr nz,.op
        ret

; GLISSE : les deux fenetres avancent d'une page, HL recule de 4000h.
GLISSE: ld a,(vPAGE)
        inc a
        ld (vPAGE),a
        out (5),a
        inc a
        out (6),a
        ld a,h
        sub 40h
        ld h,a
        ret

; COPIE : image tassee HL (128 lignes de 8 octets) dans l'ecran DE (128 lignes de 16 octets, DE = ligne 0 + 4).
COPIE:  ld bc,1024
.l:     ldi
        ldi
        ldi
        ldi
        ldi
        ldi
        ldi
        ldi
        ret po                  ; BC a zero : fini
        ld a,e
        add a,8
        ld e,a
        jr nc,.l
        inc d
        jr .l

; ------------------------------------------------------------------------------------- adresses
; PAGE : A:HL (adresse absolue) -> A = page de RAM pour le port 5 (40h + n), HL dans la fenetre 4000h.
; La RAM paginee commence en 10000h : l'adresse X est dans la page (X >> 14) - 3.
PAGE:   ld c,a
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
        ld b,a
        ld a,h
        and 3Fh
        or 40h
        ld h,a
        ld a,b
        ret
; MONTRE : A:HL -> ports 5 et 6 sur cette page et la suivante, HL dans la fenetre 4000h, page gardee.
MONTRE: call PAGE
        ld (vPAGE),a
        out (5),a
        inc a
        out (6),a
        ret

; ------------------------------------------------------------------------------------- messages
EABS:   ld hl,MABS
        jr ERREUR
EVER:   ld a,(sP6)
        out (6),a
        ld a,(sP5)
        out (5),a
        ei
        ld hl,MVER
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
        call _NEWLINE
        pop hl
        ld a,(hl)
        inc a
        jr nz,.l
        ret

NOM:    db 0Ch,5,"RICKD"
        ds 5
MAGIC:  db "RICK",1
MABS:   db "RICKD manque :",0,"envoyer aussi la",0,"variable RICKD.",0,0FFh
MVER:   db "RICKD ne va pas",0,"avec ce programme.",0,0FFh

; ------------------------------------------------------------------------------------- variables
sP5:    db 0                    ; ports 5 et 6 du systeme
sP6:    db 0
vD:     ds 3                    ; contenu de RICKD (adresse absolue)
hMAG:   ds 5                    ; en-tete de RICKD : "RICK", version
hNI:    db 0                    ; images d'entree (avant la boucle)
hNB:    db 0                    ; images de la boucle
hTPI:   db 0                    ; tops d'horloge par image
hBOUC:  dw 0                    ; debut de la boucle dans le contenu
vPTR:   dw 0                    ; prochain octet du flux (4000h a 7FFFh au debut d'une operation)
vPAGE:  db 0                    ; page du port 5
vLPTR:  dw 0                    ; debut de la boucle : adresse dans la fenetre, page
vLPAGE: db 0
vRESTE: db 0                    ; images avant le retour au debut de la boucle
vBUF:   dw 0                    ; tampon tasse de l'image a decoder
vDOS:   dw 0                    ; ecran de derriere (plan fonce)
vDOSP:  dw 0                    ; valeurs du port 0 de l'ecran de derriere : plan fonce, plan clair
vNOUV:  dw 0                    ; ecran pret a montrer
vMONT:  dw 0                    ; ecran montre
vPEND:  db 0                    ; 1 : vNOUV attend son debut de cycle
vPHASE: db 0                    ; 0 et 1 : plan fonce ; 2 : plan clair
vTICK:  dw 0
vCIBLE: dw 0                    ; instant (en tops) ou l'image prete peut paraitre
vQUIT:  db 0
vFINB:  db 0                    ; octet haut de la fin du tampon en cours de decodage
FINPRG:
