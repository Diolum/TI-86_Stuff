; =====================================================================================================
; Noyau, suite : traits, polygones convexes, disques, boules ombrees, texte, rotations 3D.
; Tout dessine dans la paire de dessin (vDRAW). Coordonnees d'ecran : x 0 a 127 (droite), y 0 a 63 (bas).
; =====================================================================================================

vEX     equ VARS+96         ; travail des traits et polygones (16 octets)
vLOP    equ VARS+112        ; operation du plan en cours (1 allumer, 2 eteindre)
vLPL    equ VARS+113        ; 0 plan fonce, 4 plan clair
vCB     equ VARS+114        ; bord de decoupage en cours
vCOUT   equ VARS+115        ; pointeur de sortie du decoupage (2 octets)
vCN     equ VARS+117        ; sommets en sortie
vCI     equ VARS+118        ; sommets restant a lire
vCCX    equ VARS+119        ; disque : centre x (2 octets, signe)
vCCY    equ VARS+121        ; centre y (2 octets, signe)
vCR     equ VARS+123        ; rayon
vCK     equ VARS+124        ; ligne en cours du disque
vTX     equ VARS+125        ; texte : x courant (2 octets, signe)
vTY     equ VARS+127        ; y
vFONT   equ VARS+128        ; police : adresse (2 octets), lignes, avance, premier caractere
vFROWS  equ VARS+130
vFADV   equ VARS+131
vFFIRST equ VARS+132
vM      equ VARS+136        ; matrice de rotation 3 x 3 (octets signes, echelle 127) : m00 m01 m02 m10 ... m22
vYAW    equ VARS+145
vPITCH  equ VARS+146
vROLL   equ VARS+147
vXO     equ VARS+148        ; sortie de XF8 : x, y, z sur 16 bits
vYO     equ VARS+150
vZO     equ VARS+152
vSA     equ VARS+154        ; sinus et cosinus des trois angles
vCA     equ VARS+155
vSB     equ VARS+156
vCB2    equ VARS+157
vSC     equ VARS+158
vCC     equ VARS+159
vR0     equ VARS+160        ; ligne intermediaire de la matrice (3 octets)
vBX     equ VARS+164        ; boule : centre et rayon
vBY     equ VARS+166
vBR     equ VARS+168
vP6     equ VARS+169        ; page vue en 8000h (port 6)
vSIDE   equ VARS+170        ; polygone : table des aretes descendantes (0 XL, 64 XR)
vORIENT equ VARS+171        ; 1 : vSIDE donne par l'appelant
vPROT   equ VARS+178        ; nuance tramee : les motifs tournent a chaque ligne
vINSIDE equ VARS+179        ; 1 : les polygones sont dans l'ecran, sans verification
vCFULL  equ VARS+180        ; 1 : fenetre de decoupage = ecran entier

; ------------------------------------------------------------------ traits
; LINE : trait de (vLX0, vLY0) a (vLX1, vLY1), 16 bits signes, decoupe a la fenetre (vCX0, vCY0, vCX1, vCY1) ;
; vLOPF et vLOPC : operation sur chaque plan (0 rien, 1 allumer, 2 eteindre). Detruit tout sauf IX, IY.
LINE:   push ix
        push iy
        call CLIPLINE
        pop iy
        pop ix
        ret c
        ld a,(vLOPF)
        or a
        jr z,.c
        push bc
        push de
        ld h,0
        call LINEP
        pop de
        pop bc
.c:     ld a,(vLOPC)
        or a
        ret z
        ld h,4
; Un plan : A = operation, H = 0 (plan fonce) ou 4 (plan clair), (B, C) -> (D, E) dans la fenetre
LINEP:  ld (vLOP),a
        ld a,h
        ld (vLPL),a
        ld a,d
        cp b
        jr nc,.o
        ld a,b                  ; de gauche a droite
        ld b,d
        ld d,a
        ld a,c
        ld c,e
        ld e,a
.o:     ld a,d
        sub b
        ld d,a                  ; dx >= 0
        ld a,e
        sub c
        ld e,a                  ; dy signe
        push de
        ld e,c
        call ROWADDR
        ld a,(vLPL)
        add a,h
        ld h,a
        ld a,b
        rrca
        rrca
        rrca
        and 1Fh
        or l
        ld l,a
        ld a,b
        and 7
        add a,BITMASK & 255
        ld c,a
        ld b,MASKS >> 8
        ld a,(bc)
        ld c,a                  ; masque du premier point
        pop de
        ld a,(vLOP)
        dec a                   ; Z : allumer
        ld a,e
        jr nz,.clr
        or a
        jp m,.su
        cp d
        jp c,LXDS               ; |dy| < dx : x majeur, vers le bas
        jp LYDS
.su:    neg
        ld e,a
        cp d
        jp c,LXUS
        jp LYUS
.clr:   or a
        jp m,.cu
        cp d
        jp c,LXDC
        jp LYDC
.cu:    neg
        ld e,a
        cp d
        jp c,LXUC
        jp LYUC

;@ LINELOOPS

; OUTCODE : A = code de (HL, DE) par rapport a la fenetre : 1 gauche, 2 droite, 4 haut, 8 bas. Detruit BC.
; Fenetre par defaut (ecran entier, vCFULL = 1) : quelques tests d'octets.
OUTCODE:
        ld a,(vCFULL)
        or a
        jr z,.gen
        ld b,0
        ld a,h
        or a
        jr z,.x0
        rla                     ; x negatif : gauche, sinon droite
        jr c,.xl
        set 1,b
        jr .y
.xl:    set 0,b
        jr .y
.x0:    bit 7,l
        jr z,.y
        set 1,b
.y:     ld a,d
        or a
        jr z,.y0
        rla
        jr c,.yt
        set 3,b
        ld a,b
        ret
.yt:    set 2,b
        ld a,b
        ret
.y0:    ld a,e
        cp 64
        ld a,b
        ret c
        set 3,a
        ret
.gen:   ld b,0
        bit 7,h
        jr nz,.left
        ld a,h
        or a
        jr nz,.right
        ld a,(vCX0)
        ld c,a
        ld a,l
        cp c
        jr c,.left
        ld a,(vCX1)
        cp l
        jr nc,.ydo
.right: set 1,b
        jr .ydo
.left:  set 0,b
.ydo:   bit 7,d
        jr nz,.top
        ld a,d
        or a
        jr nz,.bot
        ld a,(vCY0)
        ld c,a
        ld a,e
        cp c
        jr c,.top
        ld a,(vCY1)
        cp e
        jr nc,.done
.bot:   set 3,b
        jr .done
.top:   set 2,b
.done:  ld a,b
        ret

; CLIPLINE : Cohen et Sutherland sur vLX0..vLY1. NC : B = x0, C = y0, D = x1, E = y1 (dans la fenetre) ; C : invisible.
CLIPLINE:
.lp:    ld hl,(vLX0)
        ld de,(vLY0)
        call OUTCODE
        ld (vEX),a
        ld hl,(vLX1)
        ld de,(vLY1)
        call OUTCODE
        ld b,a
        ld a,(vEX)
        ld c,a
        and b
        jp nz,.rej
        ld a,c
        or b
        jp z,.acc
        ld ix,vLX0              ; point a ramener : IX, l'autre : IY
        ld iy,vLX1
        ld a,c
        or a
        jr nz,.p
        ld ix,vLX1
        ld iy,vLX0
        ld a,b
.p:     bit 2,a
        jr nz,.top
        bit 3,a
        jr nz,.bot
        bit 1,a
        jr nz,.right
        ld a,(vCX0)
        jr .vx
.right: ld a,(vCX1)
        jr .vx
.top:   ld a,(vCY0)
        jr .hy
.bot:   ld a,(vCY1)
; y = A : x = xp + (xq - xp) * (A - yp) / (yq - yp)
.hy:    ld e,a
        ld d,0
        push de
        ld l,(ix+2)
        ld h,(ix+3)
        ex de,hl
        or a
        sbc hl,de               ; A - yp
        push hl
        ld l,(iy+2)
        ld h,(iy+3)
        ld e,(ix+2)
        ld d,(ix+3)
        or a
        sbc hl,de
        ld b,h
        ld c,l                  ; yq - yp
        ld l,(iy+0)
        ld h,(iy+1)
        ld e,(ix+0)
        ld d,(ix+1)
        or a
        sbc hl,de               ; xq - xp
        pop de
        call MULDIV
        ld e,(ix+0)
        ld d,(ix+1)
        add hl,de
        ld (ix+0),l
        ld (ix+1),h
        pop de
        ld (ix+2),e
        ld (ix+3),d
        jp .lp
; x = A : y = yp + (yq - yp) * (A - xp) / (xq - xp)
.vx:    ld e,a
        ld d,0
        push de
        ld l,(ix+0)
        ld h,(ix+1)
        ex de,hl
        or a
        sbc hl,de
        push hl
        ld l,(iy+0)
        ld h,(iy+1)
        ld e,(ix+0)
        ld d,(ix+1)
        or a
        sbc hl,de
        ld b,h
        ld c,l
        ld l,(iy+2)
        ld h,(iy+3)
        ld e,(ix+2)
        ld d,(ix+3)
        or a
        sbc hl,de
        pop de
        call MULDIV
        ld e,(ix+2)
        ld d,(ix+3)
        add hl,de
        ld (ix+2),l
        ld (ix+3),h
        pop de
        ld (ix+0),e
        ld (ix+1),d
        jp .lp
.acc:   ld a,(vLX0)
        ld b,a
        ld a,(vLY0)
        ld c,a
        ld a,(vLX1)
        ld d,a
        ld a,(vLY1)
        ld e,a
        or a
        ret
.rej:   scf
        ret

; ------------------------------------------------------------------ reglage des traits
; SETLINE : A = niveau de gris des traits (0 blanc a 3 noir) sur fond quelconque : allume ou eteint chaque plan
SETLINE:
        ld b,a
        and 2
        ld a,2
        jr z,.f
        dec a
.f:     ld (vLOPF),a
        ld a,b
        and 1
        ld a,2
        jr z,.c
        dec a
.c:     ld (vLOPC),a
        ret

; ------------------------------------------------------------------ polygones convexes
; FILLPOLY : polygone convexe POLYV (vNPOLY sommets x, y en 16 bits signes), nuance preparee par SETSHADE.
; Decoupe a la fenetre si besoin. Si vORIENT vaut 1, vSIDE est deja donne par l'appelant (sens connu).
; Detruit tout sauf IX, IY.
FILLPOLY:
        push ix
        push iy
        call .go
        pop iy
        pop ix
        ret
.go:    ld a,(vNPOLY)
        cp 3
        ret c
        ld b,a
        ld a,(vINSIDE)          ; l'appelant sait que tout est dans l'ecran
        or a
        jr nz,.ok
        ld hl,POLYV             ; tous les sommets dans la fenetre ?
        ld hl,POLYV
.in:    ld a,(vCX0)
        ld c,a
        ld a,(hl)
        cp c
        jr c,.clip
        ld a,(vCX1)
        cp (hl)
        jr c,.clip
        inc hl
        ld a,(hl)
        or a
        jr nz,.clip
        inc hl
        ld a,(vCY0)
        ld c,a
        ld a,(hl)
        cp c
        jr c,.clip
        ld a,(vCY1)
        cp (hl)
        jr c,.clip
        inc hl
        ld a,(hl)
        or a
        jr nz,.clip
        inc hl
        djnz .in
        jr .ok
.clip:  call CLIPPOLY
        ld a,(vNPOLY)
        cp 3
        ret c
.ok:    ld a,(vORIENT)
        or a
        jr nz,PCORE
        ld a,(POLYV+4)          ; sens de parcours a l'ecran : produit vectoriel (v1 - v0) x (v2 - v0)
        ld hl,POLYV
        sub (hl)
        ld (vEX+6),a            ; dx1
        ld a,(POLYV+8)
        sub (hl)
        ld (vEX+7),a            ; dx2
        ld hl,POLYV+2
        ld a,(POLYV+6)
        sub (hl)
        ld (vEX+8),a            ; dy1
        ld a,(POLYV+10)
        sub (hl)
        ld c,a                  ; dy2
        ld a,(vEX+6)
        ld b,a
        call MULS               ; dx1 dy2
        push hl
        ld a,(vEX+8)
        ld b,a
        ld a,(vEX+7)
        ld c,a
        call MULS               ; dy1 dx2
        ex de,hl
        pop hl
        or a
        sbc hl,de
        ld a,h
        or l
        ret z                   ; plat
        ld a,h                  ; negatif : sens inverse des aiguilles a l'ecran, les aretes qui descendent sont a gauche
        rla
        ld a,0
        jr c,.cw
        ld a,64
.cw:    ld (vSIDE),a
; PCORE : sommets dans la fenetre, vSIDE donne : bords de chaque ligne puis segments
PCORE:  ld a,(vNPOLY)           ; lignes extremes
        ld b,a
        ld hl,POLYV+2
        ld c,255
        ld d,0
        ld e,4
.mm:    ld a,(hl)
        cp c
        jr nc,.m1
        ld c,a
.m1:    cp d
        jr c,.m2
        ld d,a
.m2:    ld a,l
        add a,e
        ld l,a
        djnz .mm
        ld a,c
        ld (vYMIN),a
        ld a,d
        ld (vYMAX),a
        ld a,(vNPOLY)           ; aretes : (dernier, premier), (premier, deuxieme)...
        ld (vCI),a
        dec a
        add a,a
        add a,a
        add a,POLYV & 255
        ld l,a
        ld h,POLYV >> 8
        ld b,(hl)
        inc l
        inc l
        ld c,(hl)
        ld hl,POLYV
.ed:    ld d,(hl)
        inc l
        inc l
        ld e,(hl)
        inc l
        inc l
        push hl
        push de
        call EDGE
        pop bc
        pop hl
        ld a,(vCI)
        dec a
        ld (vCI),a
        jr nz,.ed
        ; segments. Registres : HL ligne (plan fonce), D page de XL, E ligne, B page de XT,
        ; IYH et IYL motifs des deux plans, IXH masque gauche, IXL masque droit. Les deux plans sont ecrits
        ; octet par octet (le plan clair est 400h plus loin : bit 2 de H). Nuance tramee : motifs tournes
        ; d'un point a chaque ligne.
        ld a,(vYMIN)
        ld e,a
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
.p:     ld iyl,a
        ld iyh,b
        ld d,XL >> 8
        ld b,XT >> 8
        ld a,(vSHADE)
        rra
        ld a,0                  ; nuance pleine : pas de rotation des motifs
        jr nc,.sp
        ld a,15                 ; RRCA
.sp:    ld (vPROT),a
        or a                    ; nuance pleine : boucle specialisee (allumer ou eteindre chaque plan)
        jr nz,.row
        ld a,(vSHADE)
        cp 2
        jp c,PSOL_CC            ; 0 : blanc
        jp z,PSOL_CS            ; 2 : gris clair
        cp 4
        jp z,PSOL_SC            ; 4 : gris fonce
        jp PSOL_SS              ; 6 : noir
.row:   ld a,(de)               ; x0
        ld c,a
        set 6,e
        ld a,(de)               ; x1
        res 6,e
        cp c
        jp c,.next
        ld ixl,a
        ld a,(bc)               ; octet de x0
        or l
        ld l,a
        set 7,c
        ld a,(bc)               ; masque gauche
        ld ixh,a
        ld c,ixl
        inc b
        ld a,(bc)               ; masque droit
        dec b
        ld ixl,a
        ld a,(bc)               ; octet de x1
        xor l
        and 0Fh
        xor l
        sub l                   ; octets apres le premier
        jr nz,.multi
        ld a,ixh                ; un seul octet : masque gauche et droit
        and ixl
        ld c,a
        ld a,(hl)
        xor iyh
        and c
        xor (hl)
        ld (hl),a
        set 2,h
        ld a,(hl)
        xor iyl
        and c
        xor (hl)
        ld (hl),a
        res 2,h
        jr .fin
.multi: ld c,a
        ld a,(hl)               ; premier octet
        xor iyh
        and ixh
        xor (hl)
        ld (hl),a
        set 2,h
        ld a,(hl)
        xor iyl
        and ixh
        xor (hl)
        ld (hl),a
        res 2,h
        inc l
        dec c
        jr z,.last
.mid:   ld a,iyh
        ld (hl),a
        set 2,h
        ld a,iyl
        ld (hl),a
        res 2,h
        inc l
        dec c
        jr nz,.mid
.last:  ld a,(hl)
        xor iyh
        and ixl
        xor (hl)
        ld (hl),a
        set 2,h
        ld a,(hl)
        xor iyl
        and ixl
        xor (hl)
        ld (hl),a
        res 2,h
.fin:   ld a,l
        and 0F0h
        ld l,a
.next:  ld a,(vPROT)            ; motifs de la ligne suivante
        or a
        jr z,.nr
        ld a,iyh
        rrca
        ld iyh,a
        ld a,iyl
        rrca
        ld iyl,a
.nr:    ld a,(vYMAX)
        cp e
        ret z
        inc e
        ld a,l
        add a,16
        ld l,a
        jp nc,.row
        inc h
        jp .row

;@ SOLIDROWS

; EDGE : arete (B, C) -> (D, E), octets dans la fenetre. Une arete qui descend ecrit XL ou XR selon vSIDE,
; SLOPE : DE = A * 256 / B en 8.8, arrondi (A = |dx| de 0 a 127, B = dy de 1 a 64), par l'inverse 65536 / dy de
; la table RCPT et une multiplication 8 x 16 bits. Garde BC et HL.
SLOPE:  push hl
        push bc
        ld c,a
        ld a,b
        dec a
        jr nz,.r
        ld d,c                  ; dy = 1 : dx x 256
        ld e,a
        pop bc
        pop hl
        ret
.r:     ld l,b
        ld h,0
        add hl,hl
        ld de,RCPT
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)               ; 65536 / dy
        ld hl,0
        xor a
        ld b,8
.m:     add hl,hl               ; A:HL = A:HL x 2 + DE si le bit de dx est mis
        rla
        sla c
        jr nc,.n
        add hl,de
        adc a,0
.n:     djnz .m
        ld de,128               ; (produit + 128) / 256
        add hl,de
        adc a,0
        ld e,h
        ld d,a
        pop bc
        pop hl
        ret

; une arete qui monte ecrit l'autre table ; les aretes horizontales n'ecrivent rien.
EDGE:   ld a,e
        sub c
        ret z
        jr c,.up
        ld h,a                  ; dy
        ld a,(vSIDE)
        or c
        ld l,a                  ; case de la premiere ligne dans XL ou XR
        ld a,d
        sub b                   ; dx
        ld c,b                  ; x de depart
        jr .go
.up:    neg
        ld h,a
        ld a,(vSIDE)
        xor 64
        or e
        ld l,a
        ld a,b
        sub d
        ld c,d
.go:    ld b,h                  ; dy
        push hl
        jp p,.pos
        neg
        call SLOPE
        xor a                   ; pente negative
        sub e
        ld e,a
        sbc a,a
        sub d
        ld d,a
        jr .w
.pos:   call SLOPE
.w:     pop hl
        ld h,XL >> 8
        ld a,b                  ; lignes = dy + 1
        inc a
        push de
        ld d,c                  ; x en 8.8 dans DE, pente dans BC
        ld e,80h
        pop bc
.r:     ld (hl),d
        inc l
        ex de,hl
        add hl,bc
        ex de,hl
        dec a
        jr nz,.r
        ret

; CLIPPOLY : Sutherland et Hodgman contre les quatre bords de la fenetre (16 bits signes), POLYV en place
CLIPPOLY:
        xor a
.b:     ld (vCB),a
        call CLIPB
        ld a,(vNPOLY)
        or a
        ret z
        ld a,(vCB)
        inc a
        cp 4
        jr c,.b
        ret
; Un bord : vCB = 0 (x >= cx0), 1 (x <= cx1), 2 (y >= cy0), 3 (y <= cy1)
CLIPB:  ld a,(vNPOLY)
        ld (vCI),a
        xor a
        ld (vCN),a
        ld hl,POLYW
        ld (vCOUT),hl
        ld a,(vNPOLY)           ; precedent = dernier sommet
        dec a
        add a,a
        add a,a
        ld e,a
        ld d,0
        ld ix,POLYV
        add ix,de
        ld iy,POLYV
.v:     push ix                 ; (IX precedent, IY courant)
        pop hl
        call CINSIDE
        ld (vEX+4),a
        push iy
        pop hl
        call CINSIDE
        ld (vEX+5),a
        ld b,a
        ld a,(vEX+4)
        xor b
        call nz,CISECT          ; le bord est traverse : point d'intersection
        ld a,(vEX+5)
        or a
        jr z,.n
        push iy
        pop hl
        call CEMIT
.n:     push iy
        pop ix
        ld de,4
        add iy,de
        ld a,(vCI)
        dec a
        ld (vCI),a
        jr nz,.v
        ld a,(vCN)              ; recopie
        ld (vNPOLY),a
        add a,a
        add a,a
        ret z
        ld c,a
        ld b,0
        ld hl,POLYW
        ld de,POLYV
        ldir
        ret
; CINSIDE : A = 1 si le sommet (HL) est du bon cote du bord vCB, sinon 0
CINSIDE:
        ld a,(vCB)
        cp 2
        jr c,.x
        inc hl
        inc hl
.x:     ld e,(hl)
        inc hl
        ld d,(hl)               ; coordonnee
        ld a,(vCB)
        ld hl,vCX0
        add a,l
        ld l,a
        ld l,(hl)
        ld h,0                  ; limite
        ld a,(vCB)
        rra
        jr c,.max
        ex de,hl                ; min : v >= limite <=> v - limite >= 0
.max:   or a
        sbc hl,de               ; min : v - lim ; max : lim - v
        ld a,h
        rla
        ld a,0
        ret c
        inc a
        ret
; CEMIT : ajoute le sommet (HL) a la sortie
CEMIT:  ld de,(vCOUT)
        ld bc,4
        ldir
        ld (vCOUT),de
        ld hl,vCN
        inc (hl)
        ret
; CISECT : ajoute l'intersection de (IX) -> (IY) avec le bord
CISECT: ld a,(vCB)
        ld hl,vCX0
        add a,l
        ld l,a
        ld a,(hl)
        ld e,a
        ld d,0                  ; limite
        ld a,(vCB)
        cp 2
        jr nc,.hy
        push de                 ; x = limite ; y = y0 + (y1 - y0) * (lim - x0) / (x1 - x0)
        ld l,(ix+0)
        ld h,(ix+1)
        ex de,hl
        or a
        sbc hl,de
        push hl
        ld l,(iy+0)
        ld h,(iy+1)
        ld e,(ix+0)
        ld d,(ix+1)
        or a
        sbc hl,de
        ld b,h
        ld c,l
        ld l,(iy+2)
        ld h,(iy+3)
        ld e,(ix+2)
        ld d,(ix+3)
        or a
        sbc hl,de
        pop de
        call MULDIV
        ld e,(ix+2)
        ld d,(ix+3)
        add hl,de
        ld (vEX+8),hl
        pop hl
        ld (vEX+6),hl
        jr .out
.hy:    push de                 ; y = limite ; x = x0 + (x1 - x0) * (lim - y0) / (y1 - y0)
        ld l,(ix+2)
        ld h,(ix+3)
        ex de,hl
        or a
        sbc hl,de
        push hl
        ld l,(iy+2)
        ld h,(iy+3)
        ld e,(ix+2)
        ld d,(ix+3)
        or a
        sbc hl,de
        ld b,h
        ld c,l
        ld l,(iy+0)
        ld h,(iy+1)
        ld e,(ix+0)
        ld d,(ix+1)
        or a
        sbc hl,de
        pop de
        call MULDIV
        ld e,(ix+0)
        ld d,(ix+1)
        add hl,de
        ld (vEX+6),hl
        pop hl
        ld (vEX+8),hl
.out:   ld hl,vEX+6
        jp CEMIT

; ------------------------------------------------------------------ disques et boules
; FILLCIRC : disque de centre (vCCX, vCCY) (16 bits signes) et de rayon A (0 a 31), nuance preparee
FILLCIRC:
        ld (vCR),a
        add a,a
        ld l,a
        ld h,0
        ld de,CIRCOFS
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)               ; demi-largeurs pour |dy| = 0 .. r
        ld (vEX+10),de
        ld a,(vCR)
        neg
        ld (vCK),a              ; dy de -r a r
.l:     ld a,(vCK)
        ld e,a                  ; y = cy + dy
        rla
        sbc a,a
        ld d,a
        ld hl,(vCCY)
        add hl,de
        ld a,h
        or a
        jr nz,.n
        ld a,l
        cp 64
        jr nc,.n
        ld (vEX+12),a
        ld a,(vCK)              ; |dy|
        or a
        jp p,.p
        neg
.p:     ld e,a
        ld d,0
        ld hl,(vEX+10)
        add hl,de
        ld e,(hl)
        ld d,0                  ; demi-largeur
        ld hl,(vCCX)
        or a
        sbc hl,de               ; x0
        bit 7,h
        jr z,.x0
        ld hl,0
.x0:    ld a,h
        or a
        jr nz,.n                ; x0 >= 256 : hors ecran
        ld a,l
        cp 128
        jr nc,.n
        ld b,a                  ; x0
        ld hl,(vCCX)
        add hl,de               ; x1
        bit 7,h
        jr nz,.n
        ld a,h
        or a
        ld a,127
        jr nz,.x1
        ld a,l
        cp 128
        jr c,.x1
        ld a,127
.x1:    ld c,a
        ld d,b
        ld a,(vEX+12)
        ld e,a
        call SPAN
.n:     ld a,(vCR)
        ld b,a
        ld a,(vCK)
        cp b
        ret z
        inc a
        ld (vCK),a
        jr .l

; BALL : boule ombree de centre (vCCX, vCCY) et de rayon A (1 a 31) : bord sombre, puis disques plus clairs
; decales vers la lumiere (en haut a gauche)
BALL:   ld (vBR),a
        ld hl,(vCCX)
        ld (vBX),hl
        ld hl,(vCCY)
        ld (vBY),hl
        ld a,5
        call SETSHADE
        ld a,(vBR)
        call FILLCIRC
        ld a,(vBR)              ; table : (rayon, decalage) pour trois disques
        ld l,a
        ld h,0
        add hl,hl
        ld e,l
        ld d,h
        add hl,hl
        add hl,de
        ld de,BALLT
        add hl,de
        ld b,3
        ld c,3                  ; nuances 3, 1, 0
.d:     push bc
        push hl
        ld a,(hl)               ; rayon
        inc hl
        ld e,(hl)               ; decalage
        or a
        jr z,.s
        push af
        ld d,0
        ld hl,(vBX)
        or a
        sbc hl,de
        ld (vCCX),hl
        ld hl,(vBY)
        or a
        sbc hl,de
        ld (vCCY),hl
        ld a,c
        call SETSHADE
        pop af
        call FILLCIRC
.s:     pop hl
        inc hl
        inc hl
        pop bc
        ld a,c
        sub 2
        jr nc,.c
        xor a
.c:     ld c,a
        djnz .d
        ld hl,(vBX)
        ld (vCCX),hl
        ld hl,(vBY)
        ld (vCCY),hl
        ret

; ------------------------------------------------------------------ texte
; FONTBIG / FONTSMALL : choisit la police (5 x 7, avance 6 ; 3 x 5, avance 4)
FONTBIG:
        ld hl,FONT
        ld (vFONT),hl
        ld a,7
        ld (vFROWS),a
        ld a,6
        ld (vFADV),a
        ret
FONTSMALL:
        ld hl,SFONT
        ld (vFONT),hl
        ld a,5
        ld (vFROWS),a
        ld a,4
        ld (vFADV),a
        ret

; SMALLTEXT : chaine HL (terminee par 0) en petite police, en (D, E) ; operations vTXOP / vTXOPC
SMALLTEXT:
        push hl
        call FONTSMALL
        pop hl
        jr TEXTXY
; BIGTEXT : meme chose en police 5 x 7
BIGTEXT:
        push hl
        call FONTBIG
        pop hl
TEXTXY: ld a,d
        ld (vTX),a
        xor a
        ld (vTX+1),a
        ld a,e
        ld (vTY),a
; DRAWTEXT : chaine HL a partir de (vTX 16 bits signe, vTY), police choisie
DRAWTEXT:
.c:     ld a,(hl)
        or a
        ret z
        inc hl
        push hl
        call DRAWCHAR
        ld hl,(vTX)
        ld a,(vFADV)
        ld e,a
        ld d,0
        add hl,de
        ld (vTX),hl
        pop hl
        jr .c

; DRAWCHAR : caractere A en (vTX, vTY), coupe aux bords de l'ecran
DRAWCHAR:
        cp 'a'
        jr c,.u
        cp 'z'+1
        jr nc,.u
        sub 32                  ; minuscules en majuscules
.u:     sub 32
        ret c
        cp 64
        ret nc
        ld e,a                  ; glyphe : vFROWS octets
        ld d,0
        ld a,(vFROWS)
        ld b,a
        ld hl,0
.m:     add hl,de
        djnz .m
        ld de,(vFONT)
        add hl,de
        push hl
        pop ix                  ; IX = lignes du glyphe
        ld hl,(vTX)             ; hors ecran ?
        ld a,h
        or a
        jr z,.in
        inc a
        ret nz                  ; x < -256 ou x >= 256
        ld a,l
        cp -8
        ret c                   ; x < -8
.in:    ld a,h
        or a
        jr nz,.neg
        ld a,l
        cp 128
        ret nc
.neg:   ld a,l                  ; colonne d'octet (signee) et decalage
        and 7
        ld (vEX+14),a
        ld a,l
        sra a
        sra a
        sra a
        ld (vEX+15),a           ; -1 a 15
        ld a,(vTY)
        ld e,a
        ld a,(vFROWS)
        ld b,a
.row:   push bc
        push de
        ld a,e
        cp 64
        jr nc,.skip
        call ROWADDR
        ld a,(ix+0)             ; motif sur 16 bits, decale
        ld d,a
        ld e,0
        ld a,(vEX+14)
        or a
        jr z,.sh0
        ld b,a
.sh:    srl d
        rr e
        djnz .sh
.sh0:   ld a,(vEX+15)           ; premier octet
        ld c,a
        call TXBYTE
        inc c                   ; second octet
        ld d,e
        call TXBYTE
.skip:  inc ix
        pop de
        inc e
        pop bc
        djnz .row
        ret
; TXBYTE : motif D dans l'octet C (signe) de la ligne HL, selon vTXOP (fonce) et vTXOPC (clair)
TXBYTE: ld a,c
        cp 16
        ret nc                  ; hors de la ligne (y compris negatif)
        ld a,d
        or a
        ret z
        push hl
        ld a,l
        add a,c
        ld l,a
        ld a,(vTXOP)
        call TXOP
        set 2,h
        ld a,(vTXOPC)
        call TXOP
        pop hl
        ret
TXOP:   or a
        ret z
        dec a
        jr nz,.clr
        ld a,(hl)
        or d
        ld (hl),a
        ret
.clr:   ld a,d
        cpl
        and (hl)
        ld (hl),a
        ret

; SETTEXT : A = niveau de gris du texte (0 a 3)
SETTEXT:
        call SETLINE
        ld a,(vLOPF)
        ld (vTXOP),a
        ld a,(vLOPC)
        ld (vTXOPC),a
        ret

; ------------------------------------------------------------------ rotations 3D
; MUL7 : A = (B * C) / 128 arrondi (B, C signes, echelle 127). Garde DE, HL.
MUL7:   push hl
        call MULS
        ld bc,64
        add hl,bc
        add hl,hl
        ld a,h
        pop hl
        ret

; MATRIX : vM = Rz(roulis) Rx(tangage) Ry(lacet), echelle 127, a partir de vYAW, vPITCH, vROLL
MATRIX: ld a,(vYAW)
        call SIN
        ld (vSA),a
        ld a,(vYAW)
        call COS
        ld (vCA),a
        ld a,(vPITCH)
        call SIN
        ld (vSB),a
        ld a,(vPITCH)
        call COS
        ld (vCB2),a
        ld a,(vROLL)
        call SIN
        ld (vSC),a
        ld a,(vROLL)
        call COS
        ld (vCC),a
        ; Rx Ry : r0 = (ca, 0, sa) ; r1 = (sb sa, cb, -sb ca) ; r2 = (-cb sa, sb, cb ca)
        ld a,(vSB)
        ld b,a
        ld a,(vSA)
        ld c,a
        call MUL7
        ld (vR0+0),a            ; r1x = sb sa
        ld a,(vSB)
        ld b,a
        ld a,(vCA)
        ld c,a
        call MUL7
        neg
        ld (vR0+2),a            ; r1z = -sb ca
        ld a,(vCB2)
        ld (vR0+1),a            ; r1y = cb
        ld a,(vCB2)             ; ligne 2
        ld b,a
        ld a,(vSA)
        ld c,a
        call MUL7
        neg
        ld (vM+6),a
        ld a,(vSB)
        ld (vM+7),a
        ld a,(vCB2)
        ld b,a
        ld a,(vCA)
        ld c,a
        call MUL7
        ld (vM+8),a
        ; ligne 0 = cc r0 - sc r1 ; ligne 1 = sc r0 + cc r1, avec r0 = (ca, 0, sa)
        ld ix,vR0
        ld hl,vM
        ld a,(vCA)
        call .rows
        ld ix,vR0+1
        ld hl,vM+1
        xor a
        call .rows
        ld ix,vR0+2
        ld hl,vM+2
        ld a,(vSA)
.rows:  ld (vEX),a              ; a = composante de r0, (IX) = composante de r1
        push hl
        ld a,(vCC)
        ld b,a
        ld a,(vEX)
        ld c,a
        call MUL7
        ld d,a
        ld a,(vSC)
        ld b,a
        ld a,(ix+0)
        ld c,a
        call MUL7
        ld e,a
        ld a,d
        sub e
        pop hl
        ld (hl),a               ; ligne 0
        push hl
        ld a,(vSC)
        ld b,a
        ld a,(vEX)
        ld c,a
        call MUL7
        ld d,a
        ld a,(vCC)
        ld b,a
        ld a,(ix+0)
        ld c,a
        call MUL7
        add a,d
        pop hl
        inc hl
        inc hl
        inc hl
        ld (hl),a               ; ligne 1
        ret

; ------------------------------------------------------------------ rotations fines
; Angles sur 16 bits (65536 pas par tour, sinus lu au 1/1024 de tour) et matrice sur 16 bits (echelle 16384) pour
; les objets qui tournent lentement : le logo et la piece des boules. MATRIX16 donne aussi vM (8 bits) pour le reste.
vM16    equ VARS+204            ; matrice 3 x 3 sur 16 bits signes, echelle 16384 (18 octets)
vYAW16  equ VARS+222            ; lacet, tangage, roulis (2 octets chacun)
vPITCH16 equ VARS+224
vROLL16 equ VARS+226
vS16    equ VARS+228            ; sinus et cosinus des trois angles (6 x 2 octets)
vR16    equ VARS+240            ; ligne intermediaire (3 x 2 octets)

; SIN16 : HL = sin(HL) x 16384 (HL : angle, 65536 pas par tour) ; COS16 de meme. Detruit AF, BC, DE.
COS16:  ld de,16384
        add hl,de
SIN16:  ld a,l
        rlca
        rlca
        and 3
        ld e,a
        ld a,h
        add a,a
        add a,a
        or e                    ; i = position dans le quart de tour (0 a 255)
        ld e,a
        ld a,h
        rlca
        rlca
        and 3
        ld d,a                  ; quart de tour
        ld a,e
        ld hl,0
        bit 0,d
        jr z,.f
        neg                     ; quarts 1 et 3 : 256 - i
        jr nz,.f
        inc h
.f:     ld l,a
        add hl,hl
        ld bc,SIN16Q
        add hl,bc
        ld a,(hl)
        inc hl
        ld h,(hl)
        ld l,a
        bit 1,d                 ; quarts 2 et 3 : negatif
        ret z
        jp NEGHL

; MULQ : HL = HL x DE / 16384, signes, arrondi. Detruit AF, BC, DE.
MULQ:   ld a,h
        xor d
        push af
        bit 7,h
        call nz,NEGHL
        bit 7,d
        call nz,NEGDE
        call MUL32
        add hl,hl
        rl e
        rl d
        add hl,hl
        rl e
        rl d
        bit 7,h
        jr z,.r
        inc de
.r:     ex de,hl
        pop af
        rla
        ret nc
        jp NEGHL

; MATRIX16 : vM16 = Rz(roulis) Rx(tangage) Ry(lacet) a partir de vYAW16, vPITCH16, vROLL16 ; vM = vM16 / 128.
MATRIX16:
        push ix
        push iy
        ld ix,vS16
        ld hl,(vYAW16)
        call .sc
        ld hl,(vPITCH16)
        call .sc
        ld hl,(vROLL16)
        call .sc
        ; r1 = (sb sa, cb, -sb ca) ; ligne 2 = (-cb sa, sb, cb ca)
        ld hl,(vS16+4)
        ld de,(vS16+0)
        call MULQ
        ld (vR16+0),hl
        ld hl,(vS16+6)
        ld (vR16+2),hl
        ld hl,(vS16+4)
        ld de,(vS16+2)
        call MULQ
        call NEGHL
        ld (vR16+4),hl
        ld hl,(vS16+6)
        ld de,(vS16+0)
        call MULQ
        call NEGHL
        ld (vM16+12),hl
        ld hl,(vS16+4)
        ld (vM16+14),hl
        ld hl,(vS16+6)
        ld de,(vS16+2)
        call MULQ
        ld (vM16+16),hl
        ; ligne 0 = cc r0 - sc r1 ; ligne 1 = sc r0 + cc r1, avec r0 = (ca, 0, sa)
        ld hl,(vROLL16)
        ld a,h
        or l
        jr nz,.roll
        ld hl,(vS16+2)          ; sans roulis : ligne 0 = r0, ligne 1 = r1
        ld (vM16+0),hl
        ld hl,0
        ld (vM16+2),hl
        ld hl,(vS16+0)
        ld (vM16+4),hl
        ld hl,vR16
        ld de,vM16+6
        ld bc,6
        ldir
        jr .m80
.roll:  ld hl,(vS16+2)
        ld ix,vR16
        ld iy,vM16
        call .rw
        ld hl,0
        call .rw
        ld hl,(vS16+0)
        call .rw
.m80:   ld hl,vM16              ; vM = vM16 / 128, arrondi, borne a +-127
        ld de,vM
        ld b,9
.m8:    push bc
        ld c,(hl)
        inc hl
        ld b,(hl)
        inc hl
        push hl
        ld hl,64
        add hl,bc
        add hl,hl
        ld a,h
        cp 128
        jr nz,.m9
        bit 7,b                 ; +-16384 : +-127
        ld a,127
        jr z,.m9
        ld a,-127
.m9:    ld (de),a
        inc de
        pop hl
        pop bc
        djnz .m8
        pop iy
        pop ix
        ret
.sc:    push hl                 ; (IX) = sin, cos
        call SIN16
        ld (ix+0),l
        ld (ix+1),h
        pop hl
        call COS16
        ld (ix+2),l
        ld (ix+3),h
        inc ix
        inc ix
        inc ix
        inc ix
        ret
.rw:    push hl                 ; HL = composante de r0, (IX) = composante de r1 ; ecrit (IY) et (IY+6)
        ld de,(vS16+10)
        call MULQ               ; cc r0
        push hl
        ld l,(ix+0)
        ld h,(ix+1)
        ld de,(vS16+8)
        call MULQ               ; sc r1
        ex de,hl
        pop hl
        or a
        sbc hl,de
        ld (iy+0),l
        ld (iy+1),h
        pop hl
        ld de,(vS16+8)
        call MULQ               ; sc r0
        push hl
        ld l,(ix+0)
        ld h,(ix+1)
        ld de,(vS16+10)
        call MULQ               ; cc r1
        pop de
        add hl,de
        ld (iy+6),l
        ld (iy+7),h
        inc ix
        inc ix
        inc iy
        inc iy
        ret

; XF8 : (vXO, vYO, vZO) = vM (D, E, A) / 128 ; D, E, A : coordonnees signees de l'objet. Resultats 16 bits signes.
XF8:    ld (vEX+2),a
        ld a,d
        ld (vEX),a
        ld a,e
        ld (vEX+1),a
        ld ix,vM
        ld iy,vXO
        call .row
        call .row
.row:   ld a,(ix+0)
        ld b,a
        ld a,(vEX)
        ld c,a
        call MULS
        push hl
        ld a,(ix+1)
        ld b,a
        ld a,(vEX+1)
        ld c,a
        call MULS
        pop de
        add hl,de
        push hl
        ld a,(ix+2)
        ld b,a
        ld a,(vEX+2)
        ld c,a
        call MULS
        pop de
        add hl,de               ; somme / 128, arrondie, sur 16 bits signes
        ld de,64
        add hl,de
        ld a,l
        rla
        ld a,h
        rla
        ld e,a
        sbc a,a
        ld d,a
        ld (iy+0),e
        ld (iy+1),d
        inc iy
        inc iy
        inc ix
        inc ix
        inc ix
        ret

; ------------------------------------------------------------------ points
; PLOTOP : point (D, E) (octets non signes, decoupes a la fenetre) ; vLOPF / vLOPC : 0 rien, 1 allumer, 2 eteindre
PLOTOP: ld a,d
        cp 128
        ret nc
        ld a,e
        cp 64
        ret nc
        call ROWADDR
        ld a,d
        rrca
        rrca
        rrca
        and 1Fh
        or l
        ld l,a
        ld a,d
        and 7
        add a,BITMASK & 255
        ld c,a
        ld b,MASKS >> 8
        ld a,(bc)
        ld c,a
        ld a,(vLOPF)
        call .op
        set 2,h
        ld a,(vLOPC)
.op:    or a
        ret z
        dec a
        jr nz,.clr
        ld a,(hl)
        or c
        ld (hl),a
        ret
.clr:   ld a,c
        cpl
        and (hl)
        ld (hl),a
        ret

; ------------------------------------------------------------------ perspective
vLF     equ VARS+184            ; focale F de la partie (2 octets)
vLR     equ VARS+186            ; PROJZ : F 65536 / Z (2 octets)
vLZ     equ VARS+188            ; PROJZ : Z (2 octets)
vLM     equ VARS+190            ; PROJZ : 1 si vLR est valable (Z > F)
vHOR    equ VARS+198            ; ligne de l'horizon (centre vertical de la projection)
vZNEAR  equ VARS+199            ; plan proche (octet)

; PJ : HL = (A * C) / 128, A signe, C non signe (0 a 255), sur 16 bits signes.
; A * C = A * (C - 128) + 128 A, et A * (C - 128) = G(a' + C) - G(a' - C + 256) avec a' = A xor 80h.
PJ:     ld b,a
        xor 80h
        ld e,a
        add a,c
        ld l,a
        ld a,GTAB >> 8
        adc a,0
        ld h,a
        ld a,(hl)
        inc h
        inc h
        ld h,(hl)
        ld l,a                  ; G(a' + C)
        ld a,e
        sub c
        ld e,a
        ccf
        ld a,GTAB >> 8
        adc a,0
        ld d,a
        ld a,(de)
        ld c,a
        inc d
        inc d
        ld a,(de)
        ld d,a
        ld e,c                  ; G(a' - C + 256)
        or a
        sbc hl,de               ; A * (C - 128)
        add hl,hl               ; / 128 : decalage d'un bit a gauche puis octet haut
        ld a,h
        ld l,a
        rla
        sbc a,a
        ld h,a                  ; signe
        ld a,b                  ; + A
        ld e,a
        rla
        sbc a,a
        ld d,a
        add hl,de
        ret

; PROJL : HL = X (signe), DE = Z (> 0) -> HL = X F / Z (signe, sature a +-4000), F = vLF. Detruit BC, DE.
PROJL:  ld a,h
        ld (vSIGN),a
        bit 7,h
        call nz,NEGHL           ; |X|
        push de
        ld de,(vLF)
        call MUL32              ; DEHL = |X| F
        pop bc                  ; Z
        ld a,b
        or c
        jr z,.big
        ex de,hl
        or a
        sbc hl,bc
        jr nc,.big              ; partie haute >= Z : le quotient ne tient pas sur 16 bits
        add hl,bc
        ex de,hl
        call DIV32              ; HL = |X| F / Z
        ld de,4000
        or a
        sbc hl,de
        jr nc,.big
        add hl,de
.sg:    ld a,(vSIGN)
        rla
        ret nc
        jp NEGHL
.big:   ld hl,4000
        jr .sg

; PROJZ : prepare la projection des coordonnees d'un point de profondeur DE = Z (> 0). Si Z > F, une seule division
; donne R = F 65536 / Z, et PROJR n'a plus qu'une multiplication par coordonnee ; sinon PROJR fait la division
; complete (PROJL). Detruit AF, BC, DE, HL.
PROJZ:  ld (vLZ),de
        ld hl,(vLF)
        ex de,hl
        or a
        sbc hl,de               ; Z - F
        ld a,0
        jr c,.m
        jr z,.m
        ld bc,(vLZ)
        ld hl,0                 ; DEHL = F 65536, F < Z
        call DIV32
        ld (vLR),hl
        ld a,1
.m:     ld (vLM),a
        ret

; PROJR : HL = X (signe) -> HL = X F / Z, Z etant celui donne a PROJZ (sature a +-4000). Detruit AF, BC, DE.
PROJR:  ld a,(vLM)
        or a
        jr nz,.r
        ld de,(vLZ)
        jp PROJL
.r:     ld a,h
        ld (vSIGN),a
        bit 7,h
        call nz,NEGHL           ; |X|
        ld de,(vLR)
        call MUL32              ; DEHL = |X| R
        ex de,hl                ; HL = |X| R / 65536
        ld de,4000
        or a
        sbc hl,de
        jr nc,.big
        add hl,de
.sg:    ld a,(vSIGN)
        rla
        ret nc
        jp NEGHL
.big:   ld hl,4000
        jr .sg

; ------------------------------------------------------------------ cases de 2 x 2 points
; CELLDRAW : tampon CELLS de 64 x 32 cases (valeurs 0 a 12, 13 gris par tramage ordonne 2 x 2 sur les 4 niveaux)
; vers la paire de dessin. Quatre cases font un octet sur deux lignes et deux plans : tables CT (index = 16 a + b
; pour deux cases voisines), plan fonce ligne 0, ligne 1, plan clair ligne 0, ligne 1 ; moitie haute puis basse.
;@ROM{
CELLS   equ 0F000h
;@}
;@PRG{
CELLS   equ 0E000h              ; programme : en page 0, entre le noyau et la pile (E000h a E83Fh)
;@}
vCPTR   equ VARS+200            ; CELLDRAW : position de lecture des cases (2 octets)
CELLDRAW:
        ld (vSPSAVE),sp         ; les cases sont lues par la pile, interruptions coupees le temps d'une ligne
        ld a,(vDRAW)
        ld d,a
        ld e,0
        ld hl,CELLS
        ld (vCPTR),hl
.row:   di
        ld sp,(vCPTR)
.byte:  pop hl                  ; cases 0 et 1 -> indice 16 c0 + c1
        ld a,h
        ld h,SH4 >> 8
        or (hl)
        ld c,a
        pop hl                  ; cases 2 et 3
        ld a,h
        ld h,SH4 >> 8
        or (hl)
        ld l,c
        ld c,a
        ld h,CTH >> 8
        ld b,CTL >> 8
        ld a,(bc)
        or (hl)
        ld (de),a               ; plan fonce, ligne paire
        inc h
        inc b
        ld a,(bc)
        or (hl)
        set 4,e
        ld (de),a               ; plan fonce, ligne impaire
        inc h
        inc b
        ld a,(bc)
        or (hl)
        set 2,d
        ld (de),a               ; plan clair, ligne impaire
        inc h
        inc b
        ld a,(bc)
        or (hl)
        res 4,e
        ld (de),a               ; plan clair, ligne paire
        res 2,d
        inc e
        ld a,e
        and 15
        jp nz,.byte
        ld (vCPTR),sp
        ld sp,(vSPSAVE)
        ei
        ld a,e                  ; ligne de cases suivante : deux lignes d'ecran plus bas
        add a,16
        ld e,a
        jr nc,.nc
        inc d
.nc:    ld a,(vDRAW)
        add a,4
        cp d
        jr nz,.row
        ret
