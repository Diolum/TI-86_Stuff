; =====================================================================================================
; Demo TI-86 : noyau (page 0 de la ROM, toujours visible en 0000h a 3FFFh)
; Demarrage, interruption (horloge, niveaux de gris, touche ON), marche et arret comme la ROM d'origine,
; clavier, enchainement des parties, calcul (multiplication, division, sinus) et traces en 4 niveaux de gris.
;
; Niveaux de gris : chaque image est faite de deux plans de 1 Ko, un plan fonce (F) et un plan clair (C).
; L'interruption d'horloge (environ 200 par seconde) montre le plan fonce deux fois sur trois et le plan clair
; une fois sur trois : un point vaut (2F + C) / 3, soit 4 niveaux : blanc, gris clair, gris fonce, noir.
; On dessine dans une paire de plans pendant que l'autre paire est affichee, puis on echange.
; =====================================================================================================

; ------------------------------------------------------------------ carte de la RAM (C000h a FFFFh)
VARS    equ 0C000h          ; variables du noyau
SVARS   equ 0C100h          ; variables de la partie en cours (256 octets)
XL      equ 0C200h          ; bord gauche de chaque ligne d'un polygone (64 octets)
XR      equ 0C240h          ; bord droit (64 octets)
POLYV   equ 0C280h          ; sommets d'un polygone a remplir : x, y sur 16 bits (16 sommets au plus)
POLYW   equ 0C2C0h          ; sommets apres decoupage (16 au plus)
;@ROM{
WORK    equ 0C300h          ; travail des parties : C300h a DDFFh
STACK   equ 0E000h          ; pile : DE00h a DFFFh
SCRA    equ 0E000h          ; paire A : plan fonce E000h, plan clair E400h
SCRB    equ 0E800h          ; paire B : plan fonce E800h, plan clair EC00h
HIRAM   equ 0F000h          ; F000h a FFFFh : 4 Ko de plus pour les parties
;@}
;@PRG{
; Programme : la page 0 de la RAM est sauvee au lancement et rendue au systeme a la sortie.
WORK    equ 0C300h          ; travail commun des parties : C300h a C6FFh (les grosses zones sont en 4000h ou 8000h)
STACK   equ 0F000h          ; pile : EE00h a EFFFh
SCRA    equ 0F000h          ; paire A : plan fonce F000h, plan clair F400h
SCRB    equ 0F800h          ; paire B : plan fonce F800h, plan clair FC00h (memoire d'ecran du systeme)
;@}

; ------------------------------------------------------------------ variables du noyau
vTICK   equ VARS+0          ; tops d'horloge depuis l'allumage (2 octets)
vPHASE  equ VARS+2          ; phase des gris : 0, 1 (plan fonce) ou 2 (plan clair)
vSHOWD  equ VARS+3          ; valeur du port 0 du plan fonce affiche
vSHOWL  equ VARS+4          ; valeur du port 0 du plan clair affiche (= fonce en noir et blanc)
vSHOW   equ VARS+5          ; octet haut de la paire affichee (E0h ou E8h)
vDRAW   equ VARS+6          ; octet haut de la paire de dessin
vP3     equ VARS+7          ; port 3 en service
vP1     equ VARS+8          ; groupe de touches choisi par le programme
v2ND    equ VARS+9          ; bit 0 : 2nd appuyee ; bit 5 : 2nd enfoncee au balayage precedent
vGRAY   equ VARS+10         ; 4 : niveaux de gris ; 0 : plan fonce seul
vKEYS   equ VARS+11         ; touches tenues : 0 bas, 1 gauche, 2 droite, 3 haut, 4 ENTER, 5 +, 6 -, 7 EXIT
vKNEW   equ VARS+12         ; touches appuyees depuis l'image precedente
vKEYS2  equ VARS+13         ; 0 F1, 1 F2, 2 F3, 3 F4, 4 F5
vKNEW2  equ VARS+14
vSCENE  equ VARS+15         ; numero de la partie
vLAST   equ VARS+16         ; top du dernier echange d'images (2 octets)
vDT     equ VARS+18         ; tops depuis l'image precedente (1 a 12)
vFPSON  equ VARS+19         ; affichage des images par seconde (F5)
vHELPON equ VARS+202        ; affichage de l'aide (F1)
vHELPP  equ VARS+203        ; aide de la partie en cours (2 octets)
vFCNT   equ VARS+20         ; images comptees depuis vFT0
vFT0    equ VARS+21         ; debut de la mesure (2 octets)
vFPSV   equ VARS+23         ; images par seconde mesurees, en dixiemes (2 octets)
vTIME   equ VARS+25         ; temps de la partie en tops (2 octets)
vSEED   equ VARS+27         ; hasard (2 octets)
vSPSAVE equ VARS+29         ; pile sauvee pendant les remplissages (2 octets)
vFRAMEP equ VARS+31         ; image de la partie (2 octets)
vMINT   equ VARS+33         ; tops minimum entre deux images
vSHADE  equ VARS+34         ; nuance des remplissages (0 blanc a 6 noir)
vPATD0  equ VARS+35         ; motifs de la nuance : plan fonce, lignes paires puis impaires
vPATD1  equ VARS+36
vPATC0  equ VARS+37         ; plan clair
vPATC1  equ VARS+38
vLOPF   equ VARS+39         ; operation des traits sur le plan fonce : 0 rien, 1 allumer, 2 eteindre
vLOPC   equ VARS+40         ; meme chose sur le plan clair
vCX0    equ VARS+41         ; fenetre de decoupage des traits et polygones : x min, x max, y min, y max
vCX1    equ VARS+42
vCY0    equ VARS+43
vCY1    equ VARS+44
vLX0    equ VARS+45         ; trait : extremites sur 16 bits
vLY0    equ VARS+47
vLX1    equ VARS+49
vLY1    equ VARS+51
vNPOLY  equ VARS+53         ; nombre de sommets du polygone
vTMP    equ VARS+54         ; 8 octets libres pour les routines
vYMIN   equ VARS+62
vYMAX   equ VARS+63
vBANK   equ VARS+64         ; page de ROM de la partie
vTXOP   equ VARS+65         ; texte : operation plan fonce / plan clair (comme vLOPF, vLOPC)
vTXOPC  equ VARS+66
vMUL    equ VARS+67         ; 4 octets pour les multiplications longues
vDIV    equ VARS+71         ; 4 octets pour les divisions
vNSCN   equ VARS+75         ; nombre de parties
vSIGN   equ VARS+76
vKISR   equ VARS+88         ; touches vues par l'interruption au balayage precedent
vKLAT   equ VARS+89         ; nouveaux appuis vus par l'interruption
vKLATF  equ VARS+90
vSPC    equ VARS+77         ; motif du plan clair de SPANROW
vSPD    equ VARS+78         ; motif du plan fonce de SPANROW

; ------------------------------------------------------------------ touches (bits de vKEYS)
K_DOWN  equ 0
K_LEFT  equ 1
K_RIGHT equ 2
K_UP    equ 3
K_ENTER equ 4
K_PLUS  equ 5
K_MINUS equ 6
K_EXIT  equ 7

;@ROM{
; =====================================================================================================
        org 0
        di
        jp START

        org 38h
        jp INT

        org 66h
        retn
;@}
;@PRG{
;@ PRGDEBUT
;@}

; Interruption : horloge (tops, gris, balayage de 2nd un top sur quatre) et touche ON (2nd puis ON eteint).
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
        ld a,(vPHASE)           ; gris : plan fonce, plan fonce, plan clair
        inc a
        cp 3
        jr c,.p
        xor a
.p:     ld (vPHASE),a
        cp 2
        ld a,(vSHOWD)
        jr nz,.d
        ld a,(vSHOWL)
.d:     out (0),a
.ack:   ld a,(vP3)
        and 0FCh
        out (3),a
        ld a,(vP3)
        out (3),a
        pop af
        ei
        ret

;@ROM{
INTON:  ld a,(v2ND)             ; ON seule ne fait rien
        rra
        jr nc,.non
        call ONSTABLE           ; 2nd puis ON, ON tenue sans rebond : la calculatrice s'eteint
        jp z,ARRET
.non:   in a,(3)
        rra
        jr INT.horl
;@}
;@PRG{
INTON:  ld a,1                  ; ON : retour au systeme (vu par la boucle de la demo)
        ld (vQUIT),a
        in a,(3)
        rra
        jr INT.horl
;@}

;@ROM{
; =====================================================================================================
        org 100h
START:  di
        ld sp,STACK
        ld a,57h                ; reglages du T6A43, comme la ROM d'origine
        out (4),a
        ld a,3Ch
        out (0),a
        im 1
        ld a,0Ah                ; contraste par defaut
        out (2),a
        ld a,0C0h
        out (7),a
        jp ETEINT               ; au depart la calculatrice est eteinte : ON l'allume

; Arret (comme la ROM d'origine) : ecran eteint, horloge arretee, seule l'interruption de ON, HALT.
; La partie en cours est abandonnee : au rallumage, la demo recommence au debut.
ARRET:  ld sp,STACK
ETEINT: xor a
        ld (v2ND),a
        out (3),a
        dec a
        ld (vP1),a
        out (1),a
        ld a,01h
        ld (vP3),a
        out (3),a
.dort:  ei
        halt
        di
        call ONSTABLE
        jr nz,.dort
        ld a,57h
        out (4),a
        jp DEMO

;@}
; ------------------------------------------------------------------ enchainement des parties
DEMO:   di
        ld sp,STACK
        ld hl,VARS              ; variables du noyau a zero
        ld b,0
.z:     ld (hl),0
        inc hl
        djnz .z
        ld a,0FFh
        ld (vP1),a
        out (1),a
        ld a,4
        ld (vGRAY),a
        ld a,SCRA >> 8
        ld (vSHOW),a
        ld a,SCRB >> 8
        ld (vDRAW),a
        ld a,(SCRA >> 8) - 0C0h
        ld (vSHOWD),a
        add a,4
        ld (vSHOWL),a
        ld hl,1234h
        ld (vSEED),hl
        ld a,NSCENES
        ld (vNSCN),a
        xor a
        ld (vSCENE),a
        ld a,0Bh                ; ecran, horloge et ON, comme la ROM d'origine
        ld (vP3),a
        out (3),a
        ei
.scene: call SCENEGO
.loop:  call READKEYS
;@PRG{
        ld a,(vQUIT)            ; ON
        or a
        jp nz,QUIT
;@}
        ld a,(vKNEW)
        bit K_ENTER,a
        jr nz,.next
        bit K_EXIT,a
        jr nz,.prev
        ld a,(vKNEW2)
        bit 0,a                 ; F1 : aide de la partie
        jr z,.nf
        ld a,(vHELPON)
        xor 1
        ld (vHELPON),a
.nf:    ld a,(vKNEW2)
        bit 4,a                 ; F5 : images par seconde
        jr z,.n5
        ld a,(vFPSON)
        xor 1
        ld (vFPSON),a
.n5:    ld hl,(vFRAMEP)
        call CALLHL
        call FPSCOUNT
        ld a,(vHELPON)
        or a
        call nz,HELPDRAW
        ld a,(vFPSON)
        or a
        call nz,FPSDRAW
        call WAITF
        call FLIP
        jr .loop
.next:  ld a,(vSCENE)
        inc a
        ld hl,vNSCN
        cp (hl)
        jr c,.s
        xor a
.s:     ld (vSCENE),a
        jr .scene
.prev:  ld a,(vSCENE)
        or a
        jr nz,.p1
        ld a,(vNSCN)
.p1:    dec a
        jr .s

CALLHL: jp (hl)

; Met en place la partie vSCENE : page de ROM, ecrans vides, temps a zero, puis son initialisation.
SCENEGO:
        ld a,(vSCENE)
        ld l,a
        ld h,0
        add hl,hl
        add hl,hl
        add hl,hl               ; 8 octets par partie
        ld de,SCENETAB
        add hl,de
        ld a,(hl)               ; page (programme : image de la partie a charger en 4000h)
        inc hl
;@ROM{
        ld (vBANK),a
        out (5),a
;@}
;@PRG{
        push hl
        ld bc,6
        add hl,bc
        ld c,(hl)               ; image de la page vue en 8000h (FFh : aucune)
        call PLOAD
        pop hl
;@}
        ld e,(hl)
        inc hl
        ld d,(hl)               ; initialisation
        inc hl
        ld c,(hl)
        inc hl
        ld b,(hl)               ; image
        inc hl
        ld (vFRAMEP),bc
        ld c,(hl)
        inc hl
        ld b,(hl)               ; aide
        ld (vHELPP),bc
        push de
        ld hl,SVARS
        ld b,0
.z:     ld (hl),0
        inc hl
        djnz .z
        ld hl,0
        ld (vTIME),hl
        ld a,4
        ld (vGRAY),a
        ld a,3
        ld (vMINT),a
        call DEFCLIP
        ld de,0
        call FILLPAIR
        call FLIP
        ld de,0
        call FILLPAIR
        ld hl,(vTICK)
        ld (vLAST),hl
        ld (vFT0),hl
        xor a
        ld (vFCNT),a
        ld a,1
        ld (vDT),a
        ret                     ; vers l'initialisation de la partie (adresse empilee)

; Touche 2nd (groupe 6, ligne 5) : chaque nouvel appui inverse l'etat "2nd appuyee". Garde tout sauf AF.
SCAN2ND:
        push hl
        push bc
        ld a,0FDh               ; groupe 1 : ENTER, +, - (pour ne pas perdre un appui bref entre deux images)
        out (1),a
        ld hl,v2ND
        nop
        in a,(1)
        cpl
        and 07h
        ld b,a
        ld a,0BFh               ; groupe 6 : F5 a F1, 2nd, EXIT
        out (1),a
        nop
        nop
        in a,(1)
        cpl
        ld c,a
        and 50h                 ; EXIT (40h), F1 (10h)
        or b
        ld b,a
        ld a,c
        and 01h                 ; F5 (ligne 0) -> bit 3
        rlca
        rlca
        rlca
        or b
        ld b,a                  ; appuis echantillonnes : bits 0 ENTER, 1 +, 2 -, 3 F5, 4 F1, 6 EXIT
        ld a,(vKISR)
        cpl
        and b
        push hl
        ld hl,vKLAT
        or (hl)
        ld (hl),a               ; nouveaux appuis, gardes jusqu'a la lecture du clavier
        pop hl
        ld a,b
        ld (vKISR),a
        ld a,c
        and 20h
        ld c,a
        ld a,(vP1)
        out (1),a
        ld a,(hl)
        ld b,a
        cpl
        and c
        ld a,b
        jr z,.m
        xor 01h
.m:     and 01h
        or c
        ld (hl),a
        pop bc
        pop hl
        ret

; Z si ON reste enfoncee environ 20 ms (anti-rebond de la ROM d'origine), NZ des qu'elle est relachee.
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

; ------------------------------------------------------------------ affichage
; Echange : la paire dessinee est affichee tout de suite (plan de la phase en cours), l'autre devient la paire de dessin.
FLIP:   ld a,(vDRAW)
        ld b,a
        ld a,(vSHOW)
        ld (vDRAW),a
        ld a,b
        ld (vSHOW),a
        sub 0C0h
        ld c,a
        ld a,(vGRAY)
        add a,c
        di
        ld (vSHOWL),a
        ld a,c
        ld (vSHOWD),a
        ld a,(vPHASE)
        cp 2
        ld a,c
        jr nz,.d
        ld a,(vSHOWL)
.d:     out (0),a
        ei
        ret

; Attend que vMINT tops au moins se soient ecoules depuis l'image precedente ; vDT = tops ecoules (12 au plus),
; vTIME avance d'autant.
WAITF:  ld hl,(vLAST)
        ex de,hl
.w:     ld hl,(vTICK)
        or a
        sbc hl,de
        ld a,h
        or a
        jr nz,.big
        ld a,(vMINT)
        ld b,a
        ld a,l
        cp b
        jr nc,.ok
        halt
        jr .w
.big:   ld a,12
.ok:    cp 13
        jr c,.k
        ld a,12
.k:     ld (vDT),a
        ld hl,(vTICK)
        ld (vLAST),hl
        ld hl,(vTIME)
        ld e,a
        ld d,0
        add hl,de
        ld (vTIME),hl
        ret

; Images par seconde : compte les images, et toutes les 200 tops (une seconde) calcule la cadence en dixiemes.
FPSCOUNT:
        ld hl,vFCNT
        inc (hl)
        ld hl,(vFT0)
        ex de,hl
        ld hl,(vTICK)
        or a
        sbc hl,de               ; tops ecoules
        ld a,h
        or a
        jr nz,.go
        ld a,l
        cp 200
        ret c
.go:    ld b,h                  ; cadence en dixiemes = images * 2000 / tops
        ld c,l
        ld a,(vFCNT)
        ld l,a
        ld h,0
        ld de,2000
        call MULDIV
        ld (vFPSV),hl
        xor a
        ld (vFCNT),a
        ld hl,(vTICK)
        ld (vFT0),hl
        ret

; Cadence en haut a droite : petit cartouche blanc, chiffres noirs.
FPSDRAW:
        ld hl,(vFPSV)
        ld de,FPSBUF
        call FMT10              ; "nn.n"
        ld a,6
        ld (vSHADE),a
        ld b,0                  ; fond blanc : lignes 0 a 6, x 106 a 127
        ld a,0
        call SETSHADE
        ld e,0
.bg:    push de
        ld d,106
        ld c,127
        call SPAN
        pop de
        inc e
        ld a,e
        cp 7
        jr c,.bg
        ld a,1
        ld (vTXOP),a
        ld (vTXOPC),a
        ld hl,FPSBUF
        ld d,108
        ld e,1
        jp SMALLTEXT

FPSBUF  equ VARS+80             ; 8 octets

; HELPDRAW : aide de la partie (lignes terminees par 0, liste terminee par 0FFh, 3 au plus) en petite police,
; blanche sur un bandeau noir en bas de l'ecran, chaque ligne centree
HELPDRAW:
        ld hl,(vHELPP)          ; nombre de lignes
        ld b,0
.n:     ld a,(hl)
        cp 0FFh
        jr z,.bg
        inc b
.s:     ld a,(hl)
        inc hl
        or a
        jr nz,.s
        jr .n
.bg:    ld a,b                  ; bandeau : lignes 63 - 6 n a 63
        add a,a
        ld c,a
        add a,a
        add a,c
        ld c,a
        ld a,63
        sub c
        ld (vEX+12),a           ; premiere ligne du bandeau
        ld a,6
        call SETSHADE
        ld a,(vEX+12)
        ld e,a
.r:     push de
        ld d,0
        ld c,127
        call SPAN
        pop de
        inc e
        ld a,e
        cp 64
        jr c,.r
        ld a,2
        ld (vTXOP),a
        ld (vTXOPC),a
        ld hl,(vHELPP)
        ld a,(vEX+12)
        inc a
        inc a
        ld e,a
.l:     ld a,(hl)
        cp 0FFh
        ret z
        push hl                 ; centre : x = (129 - 4 n) / 2
        ld b,0
.c:     ld a,(hl)
        or a
        jr z,.cz
        inc hl
        inc b
        jr .c
.cz:    ld a,b
        add a,a
        add a,a
        ld b,a
        ld a,129
        sub b
        srl a
        ld d,a
        pop hl
        push hl
        push de
        call SMALLTEXT
        pop de
        pop hl
.k:     ld a,(hl)
        inc hl
        or a
        jr nz,.k
        ld a,e
        add a,6
        ld e,a
        jr .l

; FMT10 : ecrit HL (dixiemes) en "nn.n" a l'adresse DE, termine par 0
FMT10:  push de
        ld bc,10
        call DIVU16             ; HL = entier, DE = reste (dixieme)
        ld a,e
        pop de
        push af
        ld a,h
        or a
        jr nz,.sat
        ld a,l
        cp 100
        jr c,.ok
.sat:   ld a,99
.ok:    ld b,0
.t:     cp 10
        jr c,.u
        sub 10
        inc b
        jr .t
.u:     ld c,a
        ld a,b
        or a
        ld a,' '
        jr z,.sp
        ld a,b
        add a,'0'
.sp:    ld (de),a
        inc de
        ld a,c
        add a,'0'
        ld (de),a
        inc de
        ld a,'.'
        ld (de),a
        inc de
        pop af
        add a,'0'
        ld (de),a
        inc de
        xor a
        ld (de),a
        ret

; ------------------------------------------------------------------ clavier
; Lit fleches, ENTER, +, -, EXIT et F1 a F5 ; vKNEW = touches nouvellement appuyees.
READKEYS:
        ld a,0FEh               ; groupe 0 : bas, gauche, droite, haut
        call KROW
        and 0Fh
        ld b,a
        ld a,0FDh               ; groupe 1 : ENTER, +, -
        call KROW
        and 07h
        ld h,a                  ; (au format de l'interruption)
        rlca
        rlca
        rlca
        rlca
        or b
        ld b,a
        ld a,0BFh               ; groupe 6 : F5 a F1 (lignes 0 a 4), EXIT (ligne 6)
        call KROW
        ld c,a
        and 40h
        rlca                    ; EXIT -> bit 7
        or b
        ld b,a
        ld a,(vKEYS)
        cpl
        and b
        ld d,a
        di                      ; appuis brefs vus par l'interruption : ENTER (0 -> 4), EXIT (6 -> 7)
        ld a,(vKLAT)
        ld e,a
        xor a
        ld (vKLAT),a
        ld a,c                  ; ce qui est enfonce maintenant n'est plus un appui nouveau pour l'interruption :
        and 01h                 ; sans cela, un appui vu ici avant elle serait compte une seconde fois
        rlca
        rlca
        rlca
        or h
        ld l,a
        ld a,c
        and 50h
        or l
        ld l,a
        ld a,(vKISR)
        or l
        ld (vKISR),a
        ei
        ld a,e
        and 01h
        rlca
        rlca
        rlca
        rlca
        or d
        ld d,a
        ld a,e
        and 40h
        rlca
        or d
        ld (vKNEW),a
        ld a,e
        and 08h                 ; F5 -> bit 4
        rlca
        ld d,a
        ld a,e
        and 10h                 ; F1 -> bit 0
        rrca
        rrca
        rrca
        rrca
        or d
        ld (vKLATF),a
        ld a,b
        ld (vKEYS),a
        ld a,c                  ; F1 ligne 4 -> bit 0, F2 ligne 3 -> bit 1...
        and 1Fh
        ld c,0
        ld b,5
.f:     rra
        rl c
        djnz .f
        ld a,(vKEYS2)
        cpl
        and c
        ld hl,vKLATF
        or (hl)
        ld (vKNEW2),a
        ld a,c
        ld (vKEYS2),a
        ld a,0FFh
        ld (vP1),a
        out (1),a
        ret
KROW:   ld (vP1),a              ; (l'interruption remet ce groupe apres son balayage de 2nd)
        out (1),a
        push bc
        ld b,6
.w:     djnz .w
        pop bc
        in a,(1)
        cpl
        ret

; ------------------------------------------------------------------ hasard (xorshift 16 bits) : HL
RAND:   ld hl,(vSEED)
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
        ld (vSEED),hl
        ret

; ------------------------------------------------------------------ remplissages rapides
; FILLPAIR : plan fonce de la paire de dessin rempli avec D, plan clair avec E.
FILLPAIR:
        ld a,(vDRAW)
        add a,4
        ld b,d
        ld c,d
        push de
        call FILLKB
        pop de
        ld a,(vDRAW)
        add a,8
        ld b,e
        ld c,e
; FILLKB : les 1024 octets qui finissent en A*256 recoivent BC (par la pile, interruptions coupees par morceaux)
FILLKB: ld (vSPSAVE),sp
        ld h,a
        ld l,0
        ld e,8
.m:     di
        ld sp,hl
;@ PUSH64
        ld hl,0
        add hl,sp
        ld sp,(vSPSAVE)
        ei
        dec e
        jr nz,.m
        ret

; FILLROWS : lignes E (premiere) a D (exclue) remplies avec la nuance preparee par SETSHADE, les deux plans
FILLROWS:
        ld a,e
        cp d
        ret nc
        call ROWADDR            ; HL = plan fonce, ligne E
.r:     ld a,e
        rra
        ld a,(vPATD0)
        jr nc,.e
        ld a,(vPATD1)
.e:     ld b,16
.fd:    ld (hl),a
        inc l
        djnz .fd
        ld a,l
        sub 16
        ld l,a
        set 2,h
        ld a,e
        rra
        ld a,(vPATC0)
        jr nc,.e2
        ld a,(vPATC1)
.e2:    ld b,16
.fc:    ld (hl),a
        inc l
        djnz .fc
        res 2,h
        ld a,l
        or a
        jr nz,.n
        inc h
.n:     inc e
        ld a,e
        cp d
        jr c,.r
        ret

; ROWADDR : HL = adresse de la ligne E (0 a 63) du plan fonce de la paire de dessin. Garde BC, DE.
ROWADDR:
        ld a,e
        rrca
        rrca
        rrca
        rrca
        ld l,a
        and 03h
        ld h,a
        ld a,(vDRAW)
        add a,h
        ld h,a
        ld a,l
        and 0F0h
        ld l,a
        ret

; SETSHADE : prepare les motifs de la nuance A (0 blanc a 6 noir, tramages aux nuances impaires). Garde BC, DE.
SETSHADE:
        ld (vSHADE),a
        add a,a
        add a,a
        add a,SHADEPAT & 255
        ld l,a
        ld h,SHADEPAT >> 8
        ld a,(hl)
        ld (vPATD0),a
        inc l
        ld a,(hl)
        ld (vPATD1),a
        inc l
        ld a,(hl)
        ld (vPATC0),a
        inc l
        ld a,(hl)
        ld (vPATC1),a
        ret

; ------------------------------------------------------------------ segments horizontaux
; SPAN : ligne E (0 a 63), de D (x0) a C (x1) inclus (0 a 127), nuance preparee : ecrase les deux plans.
; Rien si x1 < x0. Garde E, IY.
SPAN:   ld a,c
        cp d
        ret c
        call ROWADDR
        ld a,e
        rra
        ld a,(vPATD0)
        ld b,a
        ld a,(vPATC0)
        jr nc,.p
        ld a,(vPATD1)
        ld b,a
        ld a,(vPATC1)
.p:     ld (vSPC),a
        ld a,b
        ld (vSPD),a
        push de
        ld e,c
        call SPANROW
        pop de
        ret

; SPANROW : HL = debut de la ligne (plan fonce), D = x0, E = x1 (0 <= x0 <= x1 <= 127) ;
; motifs dans vSPD (plan fonce) et vSPC (plan clair). Rend HL = debut de la ligne. Detruit BC, DE, IXL.
SPANROW:
        ld b,XT >> 8
        ld c,d
        ld a,(bc)               ; octet de x0
        set 7,c
        ld d,a
        add a,l
        ld l,a                  ; premier octet
        ld a,(bc)
        ld ixl,a                ; masque gauche
        ld c,e
        ld a,(bc)               ; octet de x1
        sub d
        inc b
        ld d,a                  ; octets apres le premier
        ld a,(bc)
        ld e,a                  ; masque droit
        ld a,(vSPD)
        call SPANP
        ld a,l
        sub d
        ld l,a
        set 2,h
        ld a,(vSPC)
        call SPANP
        res 2,h
        ld a,l
        and 0F0h
        ld l,a
        ret
; Un plan : HL = premier octet, D = octets suivants, IXL = masque gauche, E = masque droit, A = motif
SPANP:  ld c,a
        ld a,d
        or a
        jr nz,.m
        ld a,ixl
        and e
        ld b,a
        ld a,(hl)
        xor c
        and b
        xor (hl)
        ld (hl),a
        ret
.m:     ld b,a
        ld a,(hl)
        xor c
        and ixl
        xor (hl)
        ld (hl),a
        inc l
        dec b
        jr z,.d
.mid:   ld (hl),c
        inc l
        djnz .mid
.d:     ld a,(hl)
        xor c
        and e
        xor (hl)
        ld (hl),a
        ret

; ------------------------------------------------------------------ calcul
; MULS : HL = B * C, signes (-128 a 127 chacun). Carres quarts : xy = G(x'+y') - G(x'-y'+256), x' = x xor 80h,
; G(u) = (u - 256)^2 / 4. Garde DE ; detruit BC.
MULS:   push de
        ld a,b
        xor 80h
        ld b,a
        ld a,c
        xor 80h
        ld c,a
        add a,b
        ld l,a
        ld a,GTAB >> 8
        adc a,0
        ld h,a                  ; G bas, moitie selon la retenue
        ld e,(hl)
        inc h
        inc h
        ld d,(hl)               ; DE = G(x'+y')
        ld a,b
        sub c
        ld l,a
        ccf
        ld a,GTAB >> 8
        adc a,0
        ld h,a
        ld a,e
        sub (hl)
        ld e,a
        inc h
        inc h
        ld a,d
        sbc a,(hl)
        ld h,a
        ld l,e
        pop de
        ret

; MULSU : HL = B (signe) * C (non signe 0 a 255) = B * (C - 128) + 128 B. Garde DE ; detruit BC.
MULSU:  ld a,c
        xor 80h
        ld c,a
        push bc
        call MULS
        pop bc
        push de
        ld a,b
        sra a
        ld d,a
        ld a,0
        rra
        ld e,a
        add hl,de
        pop de
        ret

; MUL16S : HL = (DE * A) / 256 (arrondi par defaut), DE signe sur 16 bits, A signe. Garde BC, DE.
MUL16S: push bc
        push de
        ld (vMUL),a
        ld b,a
        ld c,d
        call MULS               ; D * A
        push hl
        ld a,(vMUL)
        ld b,a
        ld c,e
        call MULSU              ; A * E, E non signe
        ld e,h
        ld a,h
        rla
        sbc a,a
        ld d,a
        pop hl
        add hl,de
        pop de
        pop bc
        ret

; DIVU16 : HL = HL / BC, DE = reste (non signes, BC < 8000h)
DIVU16: ld a,16
        ld de,0
.l:     add hl,hl
        ex de,hl
        adc hl,hl
        or a
        sbc hl,bc
        jr nc,.k
        add hl,bc
        ex de,hl
        dec a
        jr nz,.l
        ret
.k:     ex de,hl
        inc l
        dec a
        jr nz,.l
        ret

; DIVS16 : HL = HL / BC signes (quotient tronque vers zero). Detruit DE.
DIVS16: ld a,h
        xor b
        ld (vSIGN),a
        bit 7,h
        call nz,NEGHL
        bit 7,b
        call nz,NEGBC
        call DIVU16
        ld a,(vSIGN)
        rla
        ret nc
NEGHL:  ld a,h
        cpl
        ld h,a
        ld a,l
        cpl
        ld l,a
        inc hl
        ret
NEGDE:  ld a,d
        cpl
        ld d,a
        ld a,e
        cpl
        ld e,a
        inc de
        ret
NEGBC:  ld a,b
        cpl
        ld b,a
        ld a,c
        cpl
        ld c,a
        inc bc
        ret

; MULDIV : HL = HL * DE / BC, signes, produit sur 32 bits (le quotient doit tenir sur 16 bits)
MULDIV: ld a,h                  ; un facteur nul : zero tout de suite
        or l
        ret z
        ld a,d
        or e
        jr nz,.go
        ex de,hl
        ret
.go:    ld a,h
        xor d
        xor b
        ld (vSIGN),a
        bit 7,h
        call nz,NEGHL
        bit 7,d
        call nz,NEGDE
        bit 7,b
        call nz,NEGBC
        push bc
        call MUL32
        pop bc
        call DIV32
        ld a,(vSIGN)
        rla
        ret nc
        jr NEGHL

; MUL32 : DEHL = HL * DE (non signes), boucle deroulee
MUL32:  ld b,h
        ld c,l
        ld hl,0
;@ MUL32STEPS
        ret

; DIV32 : HL = DEHL / BC (non signes ; DE < BC pour que le quotient tienne sur 16 bits), boucle deroulee
DIV32:  ex de,hl
;@ DIV32STEPS
        ex de,hl
        ret

; SIN : A = sin(A) * 127 (A : angle sur 256), COS de meme. Garde tout sauf AF, HL.
SIN:    ld l,a
        ld h,SINTAB >> 8
        ld a,(hl)
        ret
COS:    add a,64
        jr SIN

; Fenetre de decoupage : l'ecran entier
DEFCLIP:
        xor a
        ld (vCX0),a
        ld (vCY0),a
        ld a,127
        ld (vCX1),a
        ld a,63
        ld (vCY1),a
        ld a,1
        ld (vCFULL),a
        ret
