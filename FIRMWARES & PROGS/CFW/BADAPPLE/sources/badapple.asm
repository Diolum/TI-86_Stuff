; =====================================================================================================
;  Bad Apple!! pour TI-86 : micrologiciel autonome de 256 Ko
;
;  La page 0 de la ROM porte le programme et ses tables, les pages 1 a 15 la video compressee : le flux MQ
;  a partir de la page 1, puis le flux du mode rapide juste apres.
;  Video : images de 80 x 64 points en noir et blanc, decodees en direct au rythme de la video source.
;  Le calendrier (SCHED) dit a quelles images source une image decodee s'affiche : dans les passages
;  les plus charges, le codeur saute des images pour que le decodage tienne toujours le rythme, ou code
;  les octets changes d'une image en mode rapide (code de Huffman, second flux par le port 6, carte RAWMAP).
;  A la fin : fondu point par point vers l'ecran « DEMO / DIOLUM.fr ». ENTER relance la video.
;  Comme la calculatrice d'origine, elle demarre eteinte : ON l'allume, 2nd puis ON l'eteint, et la lecture
;  reprend ou elle en etait au rallumage.
;
;  Compression (voir codec.c, qui sert de reference exacte) :
;    codeur arithmetique binaire MQ, contextes adaptatifs ;
;    pour chaque image, un drapeau par bloc de 8 x 8 points (le bloc a change), un drapeau par ligne
;    d'un bloc change, puis les 8 points de chaque octet change. L'image est decodee sur place, dans le
;    tampon qui ne s'affiche pas, apres y avoir recopie les blocs changes a l'image precedente.
;
;  Les lignes marquees « ;@ nom » sont remplacees par du code genere par build.py.
; =====================================================================================================

; ------------------------------------------------------------------------------------- memoire vive
PX0     equ 0C0h            ; contextes des points, point de gauche blanc : pages QLO, QHI, ETAT
PX1     equ 0C3h            ; contextes des points, point de gauche noir
PMI     equ 0C6h            ; contextes des blocs (0 a 127) et des lignes (128 a 191)
CTXA    equ 0C900h          ; deux tableaux de 10 x 12 cases : contexte de chaque bloc (alternent)
CTXB    equ 0CA00h
FL      equ 12              ; largeur d'une rangee de ces tableaux (10 blocs et deux bords)

VARS    equ 0CB00h
vB      equ VARS+5          ; dernier octet lu dans le flux
vPTR    equ VARS+6          ; adresse du prochain octet (4000h a 7FFFh)
vPAGE   equ VARS+8          ; page de ROM du flux (port 5)
vTICK   equ VARS+9          ; compteur des interruptions d'horloge (environ 200 par seconde)
vTGT    equ VARS+11         ; instant prevu pour l'image suivante
vFRAC   equ VARS+13         ; fraction d'interruption en attente (en PERD-iemes)
vFRM    equ VARS+14         ; images restantes
vXB     equ VARS+16         ; ligne 0 de l'image en cours de decodage (F000h ou F800h)
vCTX    equ VARS+18         ; tableau des contextes de blocs de cette image
vNXT    equ VARS+20         ; tableau prepare pour l'image suivante
vXR     equ VARS+28         ; adresse de la ligne 0 du bloc en cours dans l'image en cours
vYROW   equ VARS+30         ; ligne 0 de la rangee de blocs dans l'image precedente, octet 3
vXROW   equ VARS+32         ; meme chose dans l'image en cours
vBY     equ VARS+34         ; rangees de blocs restantes
vDISP   equ VARS+35         ; valeur du port 0 de l'image affichee
vLFSR   equ VARS+36         ; 2 octets : generateur du fondu final
vSCR    equ VARS+38         ; octet haut de l'adresse de l'ecran affiche
vSCH    equ VARS+39         ; octet du calendrier en cours
vSBIT   equ VARS+41         ; bit du calendrier en cours
vRPTR   equ VARS+42         ; flux rapide : adresse du prochain octet (8000h a BFFFh)
vRPAGE  equ VARS+44         ; flux rapide : page de ROM (port 6)
vRMP    equ VARS+45         ; carte des images en mode rapide : octet en cours
vRMB    equ VARS+47         ; carte des images en mode rapide : bit en cours
JV      equ VARS+48         ; JP SETUP ou JP HUFB selon le mode de l'image (3 octets)
vRBUF   equ VARS+51         ; flux rapide : bits pas encore lus, suivis d'un 1 sentinelle
vFAST   equ VARS+52         ; image en cours en mode rapide
vP3     equ VARS+53         ; valeur du port 3 en service (interruptions, ecran)
vP1     equ VARS+54         ; groupe de touches choisi sur le port 1 par le programme
v2ND    equ VARS+55         ; bit 0 : 2nd a ete appuyee (la touche suivante prend sa seconde fonction) ;
                            ; bit 5 : 2nd etait enfoncee au balayage precedent

BUFA    equ 0F000h          ; les deux images (64 lignes de 16 octets), lignes -1 et 64 a zero autour
BUFB    equ 0F800h
STACK   equ 0F7F0h          ; pile sous la ligne -1 de la seconde image

NFRAMES equ 1             ; images decodees, remplace par build.py

; ------------------------------------------------------------------------------------- tables en ROM
TNM     equ 30h             ; apres un symbole probable, indice = etat (I * 2 + MPS) : nouvel etat,
                            ; puis (page suivante) son Qe haut, puis son Qe bas
TNL     equ 33h             ; meme chose apres un symbole improbable (inversion du MPS comprise)
TA0H    equ 36h             ; contributions des octets voisins aux contextes des points (voir build.py) :
TA1H    equ 37h             ; T pour la ligne y, X pour la ligne y-1, A pour Q0:Q1, B pour Q2,
TA1L    equ 38h             ; 0, 1 et 2 pour les octets c-1, c et c+1
TB1     equ 39h
TB2     equ 3Ah
XA1H    equ 3Bh
XA1L    equ 3Ch
XB1     equ 3Dh
TEXTE   equ 2C00h           ; ecran final, 1024 octets (2C00h a 2FFFh)
SCHED   equ 2800h           ; calendrier : un bit par image source, 1 = une image decodee s'affiche (2800h a 2BFFh)
RAWMAP  equ 2400h           ; un bit par image decodee, 1 = mode rapide (2400h a 27FFh)
THP     equ 3Eh             ; arbres de Huffman du mode rapide : TH[2n + b] = fils du noeud n pour le bit b
SYMTP   equ 3Fh             ; symbole de chaque feuille (80h + k)

; =====================================================================================================
        org 0
        di
        jp START

        org 38h
        jp INT

        org 66h
        retn

; Interruption, comme la ROM d'origine : l'horloge (200 par seconde) avance le compteur de tops et, un top sur
; quatre, le clavier est balaye pour la touche 2nd. ON est une interruption a part entiere : apres 2nd, elle
; eteint la calculatrice. Acquittement : bits 0 et 1 du port 3 a zero, puis la valeur en service.
INT:    push af
        in a,(3)
        rra                     ; bit 0 : ON vient d'etre enfoncee
        jr c,INTON
.horl:  rra                     ; bit 1 : top d'horloge
        jr nc,.ack
        ld a,(vTICK)
        inc a
        ld (vTICK),a
        jr nz,.t
        ld a,(vTICK+1)
        inc a
        ld (vTICK+1),a
        xor a
.t:     and 3
        call z,SCAN2ND
.ack:   ld a,(vP3)
        and 0FCh
        out (3),a
        ld a,(vP3)
        out (3),a
        pop af
        ei
        ret

INTON:  ld a,(v2ND)             ; ON seule ne fait rien pendant la video
        rra
        jr nc,.non
        call ONSTABLE           ; 2nd puis ON, ON tenue sans rebond : la calculatrice s'eteint
        jp z,ARRET
.non:   in a,(3)
        rra
        jr INT.horl

; Touche 2nd (groupe 6, ligne 5). Comme sur la ROM d'origine, chaque nouvel appui inverse l'etat
; "2nd appuyee" : 2nd puis ON eteint, que 2nd soit encore tenue ou deja relachee. Garde tout sauf AF.
SCAN2ND:
        push hl
        push bc
        ld a,0BFh
        out (1),a
        ld hl,v2ND              ; (le temps que les lignes du clavier s'etablissent)
        nop
        in a,(1)
        cpl
        and 20h
        ld c,a                  ; 20h : 2nd enfoncee
        ld a,(vP1)              ; rendre au port 1 le groupe de touches du programme
        out (1),a
        ld a,(hl)
        ld b,a
        cpl
        and c                   ; enfoncee maintenant et pas au balayage precedent : nouvel appui
        ld a,b
        jr z,.m
        xor 01h
.m:     and 01h
        or c
        ld (hl),a
        pop bc
        pop hl
        ret

; Z si ON reste enfoncee pendant environ 20 ms (2426 tours de 51 cycles), NZ des qu'elle est relachee.
; Meme anti-rebond que la ROM d'origine (0BDEh). Garde tout sauf AF.
ONSTABLE:
        push hl
        ld hl,097Ah
.l:     in a,(3)
        and 08h
        jr nz,.f
        dec hl
        ld a,h
        or l
        jr nz,.l
.f:     pop hl
        ret

; =====================================================================================================
        org 100h
START:  di
        ld sp,STACK
        ld a,57h                ; reglages du T6A43, comme la ROM d'origine
        out (4),a
        ld a,30h                ; ecran sur F000h
        out (0),a
        im 1
        ld a,0Ah                ; contraste par defaut de la ROM d'origine
        out (2),a
        ld a,0C0h
        out (7),a
        jp ETEINT               ; au depart, la calculatrice est eteinte : ON l'allume

; Lecture depuis le debut : a l'allumage et apres ENTER sur l'ecran final.
PLAY:   di
        call INIT
        xor a
        ld (v2ND),a
        dec a
        ld (vP1),a
        out (1),a
        ld a,0Bh                ; ecran allume, interruptions d'horloge et de ON, comme la ROM d'origine
        ld (vP3),a
        out (3),a
        ei
.image: call FRAME
        call SHOW
        ld hl,(vFRM)
        dec hl
        ld (vFRM),hl
        ld a,h
        or l
        jr nz,.image
        call ENDING
        jr PLAY

; ------------------------------------------------------------------------------------- mise en place
INIT:   ld hl,0C000h            ; contextes : etat 0, Qe = 5601h
        ld b,3
.ctx:   push bc
        ld c,01h
        call FILLPAGE
        ld c,56h
        call FILLPAGE
        ld c,00h
        call FILLPAGE
        pop bc
        djnz .ctx
        ld c,0                  ; tableaux des blocs (C900h et CA00h)
        call FILLPAGE
        call FILLPAGE
        ld hl,BUFA-16           ; image A : ligne -1 a zero, 64 lignes noires, ligne 64 a zero
        call FILLBUF
        ld hl,BUFB-16
        call FILLBUF
        ld hl,0E7F0h            ; en face des lignes -1 des deux images (voir HUFB)
        ld b,16
.z1:    ld (hl),0
        inc hl
        djnz .z1
        ld hl,0FFF0h
        ld b,16
.z2:    ld (hl),0
        inc hl
        djnz .z2
        ld hl,BUFA
        ld (vXB),hl
        ld a,30h
        ld (vDISP),a
        out (0),a
        ld hl,CTXA
        ld (vCTX),hl
        ld hl,CTXB
        ld (vNXT),hl
        ld hl,NFRAMES
        ld (vFRM),hl
        ld hl,0
        ld (vTICK),hl
        ld hl,16                ; premiere image apres 80 ms
        ld (vTGT),hl
        xor a
        ld (vFRAC),a
        ld hl,SCHED             ; l'image source 0 s'affiche toujours : le calendrier reprend au bit suivant
        ld (vSCH),hl
        ld a,40h
        ld (vSBIT),a
        ld hl,RAWMAP
        ld (vRMP),hl
        ld a,80h
        ld (vRMB),a
        ld a,0C3h               ; JP
        ld (JV),a
        ld a,RAWPAGE            ; flux rapide : juste apres le flux MQ, lu par la fenetre 8000h a BFFFh
        ld (vRPAGE),a
        out (6),a
        ld hl,RAWPTR
        ld (vRPTR),hl
        xor a
        ld (vRBUF),a            ; aucun bit en reserve
        call MQINIT
        ret

FILLPAGE:                       ; 256 octets a partir de HL valent C ; HL avance d'une page
        ld b,0
.l:     ld (hl),c
        inc hl
        djnz .l
        ret

FILLBUF:                        ; HL = ligne -1 d'une image
        ld b,16
.z1:    ld (hl),0
        inc hl
        djnz .z1
        ld c,4
.n:     ld b,0
.n1:    ld (hl),0FFh
        inc hl
        djnz .n1
        dec c
        jr nz,.n
        ld b,16
.z2:    ld (hl),0
        inc hl
        djnz .z2
        ret

; ------------------------------------------------------------------------------------- flux compresse
NEXTBYTE:                       ; A = octet suivant du flux, qui devient le dernier lu
        ld hl,(vPTR)
        ld a,(hl)
        ld (vB),a
        inc hl
        bit 7,h
        jr z,.ok
        push af                 ; fin de la page : page suivante
        ld a,(vPAGE)
        inc a
        ld (vPAGE),a
        out (5),a
        pop af
        ld hl,4000h
.ok:    ld (vPTR),hl
        ret

; Etat du decodeur MQ, garde dans des registres tout au long du decodage :
;   DE = M = A - T, avec A l'intervalle et T = max(D, 8000h), D = A - Chigh ;
;   BC = D - 1 ;
;   A' (registre secondaire, par EX AF,AF') = bits du flux pas encore lus, inverses, suivis d'un 1 sentinelle.
; Un symbole probable sans renormalisation laisse D inchange : il suffit que A - Qe reste au-dessus de T.
; Le chemin rapide n'est donc qu'une soustraction de Qe a M, Qe etant range dans le contexte lui-meme
; (trois pages par jeu de contextes : Qe bas, Qe haut, etat = I * 2 + MPS).
; Renormaliser : A = 2A, Chigh = 2Chigh + bit, soit D - 1 = 2 (D - 1) + (1 - bit) : on fait entrer le bit inverse.

; Recharge du tampon de bits (lecture d'octet du decodeur MQ, avec le bourrage apres FFh).
; Sortie : retenue = premier bit inverse, A = bits suivants inverses et sentinelle.
; Un octet de bourrage qui porte une retenue (Chigh + 1) diminue BC de 1. Garde DE et HL.
RELOAD: push hl
        ld a,(vB)
        inc a
        jr z,.ff
        call NEXTBYTE           ; cas courant : 8 bits
        pop hl
        cpl
        scf
        rla
        ret
.ff:    ld hl,(vPTR)            ; apres FFh : regarder l'octet suivant
        ld a,(hl)
        cp 90h
        jr nc,.marque
        call NEXTBYTE           ; 7 bits, le huitieme est une retenue
        pop hl
        add a,a
        jr nc,.sansret
        dec bc
.sansret:
        cpl                     ; le 0 entre par la droite devient le 1 sentinelle
        add a,a
        ret
.marque:                        ; marqueur de fin : des 1 sans avancer
        pop hl
        xor a
        inc a
        ret

MQINIT: ld a,1
        ld (vPAGE),a
        out (5),a
        ld hl,4000h
        ld (vPTR),hl
        call NEXTBYTE           ; Chigh = premier octet
        cpl
        ld c,a
        ld b,0FFh               ; BC = NON Chigh, qui evolue comme D - 1
        xor a                   ; aucun bit en reserve
        ld e,7
.l:     add a,a
        call z,RELOAD
        rl c
        rl b
        dec e
        jr nz,.l
        ex af,af'               ; tampon dans A'
        ld hl,8000h             ; A = 8000h : D - 1 = 8000h + NON Chigh
        add hl,bc
        ld b,h
        ld c,l
        ld hl,8000h
        bit 7,b
        jr z,.m
        scf
        sbc hl,bc               ; M = A - D
        ex de,hl
        ret
.m:     ld de,0                 ; M = A - 8000h
        ret

; ------------------------------------------------------------------------------------- decodeur MQ
; Decision generique. Entree : HL = page QLO du jeu de contextes, contexte. Sortie : retenue = symbole.
DEC:    ld a,e
        sub (hl)
        ld e,a
        inc h
        ld a,d
        sbc a,(hl)
        ld d,a
        jp c,SLOW
        inc h
        ld a,(hl)
        rra
        ret

; Chemin lent. Entree : H = page QHI, L = contexte, DE = M - Qe (negatif).
; Sortie : retenue = symbole, DE = nouveau M, BC et A' a jour, contexte mis a jour. Garde IX, IY, registres secondaires.
SLOW:   bit 7,b
        jr nz,.tg
        ld a,d                  ; T = 8000h : A - Qe = M - Qe + 8000h
        xor 80h
        ld d,a
        ld a,c
        sub e
        ld a,b
        sbc a,d                 ; (D - 1) - (A - Qe)
        jr nc,.lr               ; A - Qe < D : Chigh < Qe
        dec h                   ; Chigh >= Qe et A - Qe < 8000h : comparer A - Qe a Qe
        ld a,e
        sub (hl)
        inc h
        ld a,d
        sbc a,(hl)
        jr c,.lps               ; echange : symbole improbable (A = A - Qe, D inchange)
        jr .mps
.tg:    ld a,e                  ; T = D : A - Qe = M - Qe + (D - 1) + 1, toujours sous D
        scf
        adc a,c
        ld e,a
        ld a,d
        adc a,b
        ld d,a
.lr:    ld a,c                  ; Chigh < Qe : D devient D - (A - Qe), A devient Qe
        sub e
        ld c,a
        ld a,b
        sbc a,d
        ld b,a
        dec h
        ld a,e
        sub (hl)
        ld a,d
        inc h
        sbc a,(hl)              ; A - Qe < Qe : symbole probable (echange)
        ld d,(hl)
        dec h
        ld e,(hl)
        inc h                   ; DE = Qe
        jr c,.mps
.lps:   inc h                   ; symbole improbable : etat suivant par TNL
        push de
        ld e,(hl)
        ld d,TNL
        ld a,(de)
        ld (hl),a
        dec h
        inc d
        ld a,(de)
        ld (hl),a
        dec h
        inc d
        ld a,(de)
        ld (hl),a
        ld a,e
        cpl
        rra                     ; symbole = inverse de l'ancien MPS
        pop hl
        jr RENORM
.mps:   inc h                   ; symbole probable : etat suivant par TNM
        push de
        ld e,(hl)
        ld d,TNM
        ld a,(de)
        ld (hl),a
        dec h
        inc d
        ld a,(de)
        ld (hl),a
        dec h
        inc d
        ld a,(de)
        ld (hl),a
        ld a,e
        rra                     ; symbole = MPS
        pop hl
; Renormalisation. Entree : HL = A, BC = D - 1, retenue = symbole. Sortie : DE = M, retenue = symbole.
RENORM: ex af,af'               ; A = tampon de bits, symbole mis de cote
.boucle:
        add hl,hl               ; A x 2
        add a,a                 ; bit suivant, inverse
        jr z,.recharge
.bit:   rl c
        rl b                    ; D - 1 = 2 (D - 1) + bit inverse
        bit 7,h
        jr z,.boucle
        ex af,af'
        bit 7,b
        jr nz,.tg
        res 7,h                 ; T = 8000h : M = A - 8000h
        ex de,hl
        ret
.tg:    push af                 ; T = D : M = A - D
        scf
        sbc hl,bc
        ex de,hl
        pop af
        ret
.recharge:
        call RELOAD
        jr .bit

;@ PIXELS

; ------------------------------------------------------------------------------------- un octet change
; Entree : IY = adresse de l'octet (ligne y, colonne c) dans l'image en cours, qui vaut encore l'image precedente.
; Contexte d'un point : le point de gauche deja decode (choisit le jeu de pages), puis 4 colonnes x-2 a x+1,
; chacune avec le point de la ligne y (tel qu'avant le decodage de l'octet) et celui de la ligne y-1 (deja
; decodee, pris dans l'octet c seulement, zero en dehors). Ces colonnes forment un flux de 24 bits : Q0 (colonnes -2 a 1), Q1 (2 a 5), Q2 (6 a 9),
; tenu dans HL' (Q0:Q1) et E' (Q2). D' = octet avant decodage (regle du dernier point), B' = points decodes.
SETUP:  exx
        ld l,(iy-1)             ; ligne y, octet c-1
        ld h,TA0H
        ld a,(hl)
        ld l,(iy+0)             ; ligne y, octet c
        ld d,l
        ld h,TA1H
        or (hl)
        ld b,a
        ld h,TA1L
        ld c,(hl)
        ld h,TB1
        ld e,(hl)
        ld l,(iy+1)             ; ligne y, octet c+1
        ld h,TB2
        ld a,(hl)
        or e
        ld e,a
        ld l,(iy-16)            ; ligne y-1, octet c (les colonnes hors de l'octet n'en tiennent pas compte)
        ld h,XA1H
        ld a,(hl)
        or b
        ld b,a
        ld h,XA1L
        ld a,(hl)
        or c
        ld c,a
        ld h,XB1
        ld a,(hl)
        or e
        ld e,a
        ld h,b
        ld l,c
        exx
        ld a,(iy-1)
        rra                     ; point de gauche du premier point
        jp c,P0_1
        jp P0_0

; Mode rapide : l'octet change vient d'un code de Huffman. Entree : IY = adresse de l'octet.
; Symbole = (nouvel octet XOR ancien) XOR (difference de l'octet du dessus dans cette image), et un arbre
; par classe : difference du dessus nulle (ROOT0) ou non (ROOT1). La feuille FFh annonce 8 bits tels quels.
; Registres secondaires : HL' = prochain octet du flux, C' = bits en reserve et sentinelle, B' = difference
; du dessus, D'E' = noeud. Garde BC, DE et A' (etat du decodeur MQ).
HUFB:   ld a,iyl                ; meme octet, ligne y-1, image precedente (ecran affiche) : IY - 16 XOR 0800h.
        sub 16                  ; Sur la ligne 0, cela tombe en E7F0h ou FFF0h, mis a zero au depart : la
        ld l,a                  ; difference du dessus y vaut zero, comme le veut le codeur.
        ld a,iyh
        sbc a,0
        xor 08h
        ld h,a
        ld a,(iy-16)
        xor (hl)                ; difference de l'octet du dessus
        exx
        ld b,a
        ld e,ROOT1
        jr nz,.go
        ld e,ROOT0
.go:    ld d,THP
.bit:   sla c                   ; bit suivant
        jr z,.re
.b:     rl e                    ; 2 n + bit
        ld a,(de)
        ld e,a
        or a
        jp p,.bit               ; noeud interne
        inc a
        jr z,.esc
        dec a
        ld e,a
        inc d
        ld a,(de)               ; symbole de la feuille
.sym:   xor b
        exx
        xor (iy+0)
        ld (iy+0),a
        ret
.esc:   ld e,1                  ; echappement : 8 bits tels quels
.eb:    sla c
        jr z,.ere
.ec:    rl e
        jr nc,.eb
        ld a,e
        jr .sym
.re:    call HBYTE
        jr .b
.ere:   call HBYTE
        jr .ec

HBYTE:  ld a,(hl)               ; octet suivant du flux rapide : retenue = premier bit, C = reste et sentinelle
        inc hl
        bit 6,h                 ; C000h : fin de la fenetre, page suivante
        jr z,.ok
        ld hl,8000h
        push af
        ld a,(vRPAGE)
        inc a
        ld (vRPAGE),a
        out (6),a
        pop af
.ok:    scf
        rla
        ld c,a
        ret

; ------------------------------------------------------------------------------------- une image
FRAME:  ld hl,(vRMP)             ; mode de l'image : decodage MQ des points, ou mode rapide
        ld a,(vRMB)
        and (hl)
        ld (vFAST),a
        ld hl,SETUP
        jr z,.mq
        exx                     ; mode rapide : l'etat de son flux dans les registres secondaires
        ld hl,(vRPTR)
        ld a,(vRBUF)
        ld c,a
        exx
        ld hl,HUFB
.mq:    ld (JV+1),hl
        ld a,(vRMB)
        rrca
        ld (vRMB),a
        jr nc,.m
        ld hl,(vRMP)
        inc hl
        ld (vRMP),hl
.m:     ld hl,(vNXT)            ; le tableau de l'image suivante repart de zero
        xor a
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        ld (hl),a
        inc l
        call COPYALL
        call PASS
        ld a,(vFAST)
        or a
        ret z
        exx                     ; ranger l'etat du flux rapide
        ld (vRPTR),hl
        ld a,c
        ld (vRBUF),a
        exx
        ret

;@ COPYALL

COPYB:  ; A = colonne du bloc (0 a 9) : recopie ses 8 lignes de l'image precedente dans l'image en cours
        push bc
        ld hl,(vYROW)
        add a,l
        ld l,a
        ld a,h
        xor 08h
        ld b,a
        ld c,l
        ld a,(hl)
        ld (bc),a
        ld a,l
        add a,16
        ld l,a
        ld c,a
        ld a,(hl)
        ld (bc),a
        ld a,l
        add a,16
        ld l,a
        ld c,a
        ld a,(hl)
        ld (bc),a
        ld a,l
        add a,16
        ld l,a
        ld c,a
        ld a,(hl)
        ld (bc),a
        ld a,l
        add a,16
        ld l,a
        ld c,a
        ld a,(hl)
        ld (bc),a
        ld a,l
        add a,16
        ld l,a
        ld c,a
        ld a,(hl)
        ld (bc),a
        ld a,l
        add a,16
        ld l,a
        ld c,a
        ld a,(hl)
        ld (bc),a
        ld a,l
        add a,16
        ld l,a
        ld c,a
        ld a,(hl)
        ld (bc),a
        pop bc
        ret

;@ PASS

; Un bloc change. Entree : IX = sa case, vXR = adresse de sa ligne 0 dans l'image en cours.
; Pendant ses lignes, IXL = 128 + 16 x (bloc change a l'image precedente), base du contexte des lignes.
BLOCK:  ld a,(ix+0)
        and 1
        rrca
        rrca
        rrca
        rrca
        or 128
        ld ixl,a
        jp ROW0_0

;@ ROWS

; ------------------------------------------------------------------------------------- affichage
SHOW:   push bc
.att:   ld hl,(vTGT)            ; attendre l'instant prevu (deja passe : afficher tout de suite)
        ld bc,(vTICK)
        ld a,c
        sub l
        ld a,b
        sbc a,h
        jp p,.go
        halt
        jr .att
.go:    ld a,(vXB+1)
        and 3Fh
        out (0),a
        ld (vDISP),a
        ld a,(vXB+1)
        xor 08h
        ld (vXB+1),a
        ld hl,(vCTX)
        ld bc,(vNXT)
        ld (vCTX),bc
        ld (vNXT),hl
.suiv:  ld hl,(vTGT)            ; image source suivante : PERQ + PERR / PERD interruptions plus tard
        ld bc,PERQ
        add hl,bc
        ld a,(vFRAC)
        add a,PERR
        cp PERD
        jr c,.f
        sub PERD
        inc hl
.f:     ld (vFRAC),a
        ld (vTGT),hl
        ld hl,(vSCH)            ; s'affiche-t-elle ? sinon l'image decodee reste a l'ecran
        ld a,(vSBIT)
        ld c,a
        and (hl)
        ld b,a
        ld a,c
        rrca
        ld (vSBIT),a
        jr nc,.m
        inc hl
        ld (vSCH),hl
.m:     ld a,b
        or a
        jr z,.suiv
        pop bc
        ret

; ------------------------------------------------------------------------------------- marche et arret
; Arret, comme la ROM d'origine (0C55h dans la version 1.6) : ecran eteint, horloge arretee, seule
; l'interruption de ON reste en service, le processeur dort sur HALT. On y entre depuis l'interruption de ON
; (2nd puis ON) : le programme en cours est abandonne, et au rallumage tout recommence du debut.
ARRET:  ld sp,STACK
ETEINT: xor a
        ld (v2ND),a
        out (3),a               ; ecran eteint, plus aucune interruption
        dec a
        ld (vP1),a
        out (1),a               ; aucun groupe de touches
        ld a,01h                ; seule l'interruption de ON
        ld (vP3),a
        out (3),a
.dort:  ei
        halt
        di
        call ONSTABLE           ; ON relachee avant 20 ms : rebond ou appui trop bref, on reste eteinte
        jr nz,.dort
        ld a,57h                ; allumage : reglages du T6A43, puis la video depuis le debut
        out (4),a               ; (ports 0, 5 et 6 : INIT)
        jp PLAY

; ------------------------------------------------------------------------------------- fin
; Fondu point par point de la derniere image vers l'ecran final, dans un ordre pseudo-aleatoire
; (registre a decalage de 13 bits, 8191 etats, plus le point 0), 32 points par interruption.
ENDING: ld a,(vDISP)            ; ecran affiche : C000h + (port 0) x 256
        add a,0C0h
        ld (vSCR),a
        ld hl,1
        ld (vLFSR),hl
        ld hl,0                 ; point 0, que le generateur ne donne jamais
        call DPIX
.tour:  ld b,32
.pt:    push bc
        ld hl,(vLFSR)
        srl h
        rr l
        jr nc,.s
        ld a,h
        xor LFSRH
        ld h,a
        ld a,l
        xor LFSRL
        ld l,a
.s:     ld (vLFSR),hl
        call DPIX
        pop bc
        ld hl,(vLFSR)
        dec hl
        ld a,h
        or l
        jr z,.fini              ; retour a 1 : les 8191 points sont faits
        djnz .pt
        halt
        jr .tour
.fini:  ld a,0FDh               ; ENTER : groupe 1, ligne 0. Attendre qu'elle soit relachee puis appuyee.
        ld (vP1),a
        out (1),a
.rel:   halt
        in a,(1)
        rra
        jr nc,.rel
.app:   halt
        in a,(1)
        rra
        jr c,.app
        ld a,0FFh
        ld (vP1),a
        out (1),a
        ret

DPIX:   ; HL = numero du point (0 a 8191) : recopie ce point de l'ecran final dans l'ecran affiche
        ld a,l
        and 7
        ld c,a
        srl h
        rr l
        srl h
        rr l
        srl h
        rr l                    ; HL = numero de l'octet
        push hl
        ld de,TEXTE
        add hl,de
        ld b,(hl)               ; octet de l'ecran final
        pop hl
        ld a,(vSCR)
        add a,h
        ld h,a                  ; octet de l'ecran affiche
        ld a,80h
        inc c
.m:     dec c
        jr z,.mk
        rrca
        jr .m
.mk:    ld c,a                  ; masque du point
        and b
        ld b,a
        ld a,c
        cpl
        and (hl)
        or b
        ld (hl),a
        ret
