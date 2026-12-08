; =====================================================================================================
;  DOOM86 : jeu en 3D fil de fer pour TI-86, dans l'esprit de DOOM (Asm(DOOM86))
;
;  Trois variables : le programme DOOM86 (ce code, recopie par le systeme en D748h), la chaine DOOM86D (sinus, demo,
;  figures, textes et une partie du code) et la chaine DOOM86N (les niveaux). Au lancement, deux pages entieres de
;  memoire libre sont prises : la page B recoit la copie de DOOM86D et se place en 4000h (port 5), la page A recoit
;  le niveau en cours, les variables et les tables de calcul et se place en 8000h (port 6). Les deux ports du
;  systeme sont remis a la sortie et autour de chaque appel au systeme.
;
;  Moteur : arbre BSP parcouru du plus proche au plus lointain, segments coupes et projetes, tableaux de colonnes
;  (haut et bas encore visibles, profondeur du mur qui ferme la colonne). Les objets sont des figures en traits,
;  cachees colonne par colonne par les murs plus proches.
;
;  Touches : fleches (avancer, reculer, tourner), ALPHA + fleche (pas de cote), x-VAR (courir), 2nd (tirer),
;  F1 et F2 (pistolet, fusil), DEL ou ENTER (ouvrir, actionner), MORE (carte), EXIT (menu), ON (quitter).
;  A l'ecran titre : fleches gauche et droite (difficulte).
; =====================================================================================================

_FINDSYM equ 46CBh
_CLRSCRN equ 4A82h
_HOMEUP  equ 4A95h
_PUTS    equ 4A37h
_NEWLINE equ 4A5Fh
_VPUTS   equ 4AA5h
OP1      equ 0C089h
DATAEND  equ 0D29Dh             ; fin des donnees des variables (adresse absolue : octet haut, puis mot)
VATBOT   equ 0D29Ah             ; bas de la table des variables (meme forme)
PENCOL   equ 0C37Ch
PENROW   equ 0C37Dh

BUF     equ 0C9FAh          ; _plotSScreen : image en cours (64 lignes de 16 octets)
LCD     equ 0FC00h
VUE     equ 56              ; lignes 0 a 55 : la vue ; 56 a 63 : la barre d'etat
HORIZ   equ 28
NEAR    equ 8
OEIL    equ 41

; ------------------------------------------------------------------------------------- variables (page de donnees)
VBASE   equ NIVFIN          ; page A (8000h) : le niveau charge (NIV), puis les variables. La page B (4000h) porte DOOM86D.
CTOP    equ VBASE           ; premiere ligne encore visible de chaque colonne
CTOPH   equ HIGH(CTOP)
CBOT    equ VBASE+80h       ; derniere ligne encore visible
ZL      equ VBASE+100h      ; profondeur (sc / 4) du mur qui a ferme la colonne : octet bas, puis haut en ZL + 80h
ZLH     equ HIGH(ZL)
TYL     equ VBASE+200h      ; y * 16 : octet bas (y < 64), puis octet haut en TYL + 64
TYP     equ HIGH(TYL)
MSGBUF  equ TYL+80h         ; le message en cours, tel que le systeme l'a ecrit (7 lignes de 16 octets)
VC      equ VBASE+300h      ; sommets dans le repere de la camera : image, x, z (5 octets par sommet, 128 sommets)
V       equ VBASE+600h
TH      equ VBASE+800h      ; etat des choses (16 octets chacune)
NTH     equ 48
HSECT   equ VBASE+0B00h     ; sol et plafond de chaque secteur, a l'instant (portes)
BOUL    equ VBASE+0B40h     ; projectiles : vie, x, y, vx, vy, genre (0 boule de feu, 1 roquette, 2 plasma, 3 grosse boule, 4 explosion)
NBOUL   equ 6
VUS     equ VBASE+0B70h     ; un bit par segment deja vu (carte)
PORTST  equ VBASE+0B90h     ; etat des portes : 0 fermee, 1 s'ouvre, 2 ouverte
VISC    equ VBASE+0C00h     ; colonnes ou l'objet en cours passe devant les murs (0FFh)
PROJV   equ VBASE+0D00h     ; points projetes de la figure (x, y : mots)
TCAM    equ VBASE+0E00h     ; choses puis boules dans le repere de la camera : z, x
TK      equ VBASE+0F00h     ; cos * 16 k et sin * 16 k (+ 80h) sur 24 bits : trois pages
LOGV    equ TK              ; titre : points du logo projetes (a la place des tables de l'angle)
LXC     equ TK+200h
PCACHE  equ VBASE+1200h     ; produits gardes pour la figure en cours : numero, octet bas (+ 80h), octet haut (+ 180h)
VIS1    equ VBASE+1300h     ; 128 octets a 0FFh (traits sans test)
RECIP   equ VBASE+1400h     ; 2^18 / z pour z < 2048 (mots)
VFINAL  equ VBASE+2400h

PX      equ V+0             ; position du joueur
PY      equ V+2
ANG     equ V+4             ; angle (0 a 255, 64 = nord)
EYE     equ V+5             ; hauteur de l'oeil
STAMP   equ V+7             ; numero de l'image (cache des sommets)
COSV    equ V+8
SINV    equ V+9
OPEN    equ V+10            ; colonnes encore ouvertes
DPTR    equ V+11            ; demo : prochaine paire (touches, nombre)
DCNT    equ V+13
DKEY    equ V+14
KEYS    equ V+16
SAVSP   equ V+18
X1      equ V+20            ; extremite 1 du segment : x, z (camera)
Z1      equ V+22
X2      equ V+24
Z2      equ V+26
R1      equ V+28            ; extremites qui sont de vrais coins
R2      equ V+29
SX1     equ V+30
SX2     equ V+31
NN      equ V+32
SC1     equ V+33
SC2     equ V+35
SV1     equ V+37
SV2     equ V+39
FSOL    equ V+41            ; sol et plafond devant, puis derriere
FPLA    equ V+43
BSOL    equ V+45
BPLA    equ V+47
BACK    equ V+49
UPPER   equ V+50
LOWER   equ V+51
NLIG    equ V+52
CX      equ V+53
CBASE   equ V+54
CMASK   equ V+56
TT      equ V+57
BB      equ V+58
BORD    equ V+59
DVD     equ V+60            ; dividende puis quotient (3 octets)
MX      equ V+64
MY      equ V+66
FX      equ V+68
FY      equ V+70
ICI     equ V+72
NX      equ V+73
NY      equ V+75
SPTR    equ V+77
VIDX    equ V+79
DXV     equ V+80
DYV     equ V+82
ZT      equ V+84
PLN     equ V+86
F1      equ V+87
F2      equ V+89
FA      equ V+91
FB      equ V+93
PA      equ V+95
PB      equ V+97
PBT     equ V+99
TCUT    equ V+101
DH      equ V+103
YA      equ V+105
YB      equ V+107
LIG     equ V+400           ; 4 lignes, puis jusqu'a 8 traits de porte : accumulateur (3 octets) et pas (3 octets)
ADX     equ V+110           ; |dx|, |dy| du sommet en cours
ADY     equ V+112
GEN     equ V+114           ; numero de la figure en cours (cache des produits)
HORSB   equ V+115           ; une ligne du segment sort de -128..127
FASTN   equ V+116           ; 0 : boucles rapides (accumulateurs sur 16 bits)
LQX     equ V+118           ; trait ramene au bord : point interieur, milieu
LQY     equ V+120
LMX     equ V+122
LMY     equ V+124
LETAT   equ V+126           ; trait point par point : 1 dans la vue, 2 ressorti
NIVD    equ V+127           ; difficulte : 0 facile, 1 normal, 2 difficile (gardee d'une partie a l'autre)
NPREC   equ V+128           ; titre : fleches deja tenues
LOWD    equ V+134           ; detail choisi : 0 haut, 1 bas (une colonne sur deux, points larges de deux), 2 automatique
LOWE    equ V+138           ; detail de l'image en cours : 0 haut, 1 bas
AVX     equ V+139           ; position et angle de l'image d'avant (detail automatique)
AVY     equ V+141
AVA     equ V+143
KT      equ V+135           ; calcul de KZ, KX (3 octets)
TDEMO   equ V+133           ; titre : images depuis la derniere touche (la demo part a 50)
EXPX    equ V+129           ; baril qui explose
EXPY    equ V+131
X0      equ V+144
XE      equ V+145
BX1     equ V+311           ; colonnes des montants : vrais coins, puis milieu d'une porte
BX2     equ V+312
BXM     equ V+313
PORTF   equ V+327           ; le segment est une face de porte (montant au milieu)
TABV    equ V+315           ; tables de produits valables pour l'angle TABANG
TABANG  equ V+316
YC      equ V+317           ; Y' = y + 1 (borne a 0..57) des lignes de la colonne
YF      equ V+318
YBC     equ V+319
YBF     equ V+320
BORDF   equ V+321
ZON     equ V+322           ; une chose au moins peut etre vue : profondeur des colonnes suivie
TCP     equ V+323
MLP     equ V+325           ; montant suivant (dans BX1, BX2, BXM, 0FFh)
TTIC    equ V+330           ; titre : images depuis le debut
LTH     equ V+331
LCOS    equ V+332
LSIN    equ V+333
LDIST   equ V+334
LGZS    equ V+336
LGZC    equ V+338
LXP     equ V+340
LPTR    equ V+342
LXV     equ V+344
LTMP    equ V+346
MFINI   equ V+348           ; fondu
MI      equ V+349
MN      equ V+350
MDY     equ V+351
MO      equ V+352
MCOL    equ V+353
FONDU   equ V+354           ; 1 : la prochaine image arrive par un fondu
MOFF    equ V+360           ; 32 bandes
BXF     equ V+314           ; 0FFh : fin de la liste des montants
KAV     equ V+148
RAV     equ V+149
ZLIG    equ V+152           ; profondeur de la colonne : accumulateur et pas (comme une ligne)
SIDX    equ V+158
PSECT   equ V+159           ; secteur du joueur (feuille du BSP)
; partie en cours (remis a zero par NOUVEAU, de PARTIE a PARTIEF)
PARTIE  equ V+160
CARTE   equ V+160           ; 1 : carte affichee
;SANTE (inventaire)
;ARMUR (inventaire)
;MUNI (inventaire)
CLEF    equ V+164           ; cles : bit 0 rouge, bit 1 bleue, bit 2 jaune
INVUL   equ V+161           ; durees restantes (4 images par unite) : invulnerabilite, invisibilite, combinaison
INVIS   equ V+162
SUIT    equ V+163
RAGE    equ V+183           ; rage : le poing frappe huit fois plus fort jusqu'a la fin du niveau
HUDS    equ V+165           ; barre d'etat a refaire
MSGP    equ V+166
MSGT    equ V+168
FLASH   equ V+169
ARMEF   equ V+170           ; images restantes de la flamme du tir
COOL    equ V+171
TIC     equ V+172
TUES    equ V+174
PRIS    equ V+175
SECR    equ V+176
FINI    equ V+177
EYEO    equ V+178           ; l'oeil descend quand le joueur meurt
MORTT   equ V+180
MOUVE   equ V+181
PICI    equ V+182           ; case du joueur
;ARMEC (inventaire)           ; arme en main : 0 pistolet, 1 fusil
;FUSIL (inventaire)           ; fusil ramasse
;CART (inventaire)           ; cartouches
MSGN    equ V+186           ; message a dessiner (il est ensuite relu dans MSGBUF)
MSGW    equ V+187           ; sa largeur en octets
PARTIEF equ V+190
; inventaire : garde d'un niveau a l'autre, remis au depart d'une partie et apres une mort (RAZINV)
SANTE   equ V+476
ARMUR   equ V+477
ARMTY   equ V+478           ; armure : 0 verte (elle prend le tiers des degats), 1 bleue (la moitie)
ARMEC   equ V+479           ; arme en main : 0 poing, 1 tronconneuse, 2 pistolet, 3 fusil, 4 mitrailleuse, 5 lance-roquettes,
                            ; 6 fusil a plasma, 7 canon BFG
ARMES   equ V+480           ; armes possedees (un bit par arme)
SACD    equ V+481           ; sac a dos : plus de munitions emportees
MUNI    equ V+482           ; balles, cartouches, roquettes, cellules (dans cet ordre)
CART    equ V+483
ROQ     equ V+484
CELL    equ V+485
TKIND   equ V+486           ; tir en cours : genre de l'arme et nombre de des
TROLLS  equ V+487
FIGL    equ V+488           ; figure de loin de la chose en cours (0 : aucune) et pointilles (2)
FIGP    equ V+489
BX0     equ V+490           ; projectile du joueur en cours
BY0     equ V+492
NIVC    equ V+496           ; niveau en cours (0 = le premier)
NIVDEP  equ V+497           ; niveau de depart choisi au titre
; objets a l'ecran
TX      equ V+192
TZ      equ V+194
TSC     equ V+196
TSV     equ V+198
TSX     equ V+200
TSY     equ V+202
TBASE   equ V+204
TWX     equ V+206
TWY     equ V+208
FIGN    equ V+210
FPTR    equ V+211
SMIN    equ V+213
SMAX    equ V+214
; traits
LX0     equ V+216
LY0     equ V+218
LX1     equ V+220
LY1     equ V+222
LMODE   equ V+224           ; bit 0 : cache par les murs (profondeur LZS), bit 1 : pointilles
LZS     equ V+225
LDX     equ V+227
LDY     equ V+229
LERR    equ V+231
LSX     equ V+233
LSY     equ V+234
LCNT    equ V+235
VMAX    equ V+236
TMPW    equ V+237
; deplacements, monstres
DEMI    equ V+240
BLOQ    equ V+241
LBX     equ V+242
LBY     equ V+244
MVX     equ V+246
MVY     equ V+248
MOX     equ V+250
MOY     equ V+252
TIDX    equ V+254
DXM     equ V+256
DYM     equ V+258
RX16    equ V+260
RY16    equ V+262
RSX     equ V+264
RSY     equ V+266
RN      equ V+268
ZMASK   equ V+269
CIBP    equ V+270
CIBZ    equ V+272
; etat general (garde d'une partie a l'autre)
ETAT    equ V+300           ; 0 titre, 1 demo, 2 jeu, 3 mort
SEED    equ V+302
PREC    equ V+304
T2      equ V+305           ; EXIT (bit 0), MORE (bit 1), ENTER (bit 2)
E2      equ V+306           ; appuis nouveaux
CPT     equ V+307
NBAR    equ V+310           ; traits de porte du segment
LATCHK  equ V+308           ; appuis vus pendant l'image (EXIT, MORE, ENTER, tir), pour les appuis brefs

        org 0D748h

; ===================================================================================================== chargement
DEBUT:  di                          ; plus d'interruptions jusqu'a la sortie
        ld (SPJEU),sp
        in a,(6)
        ld (P6SYS),a
        in a,(5)
        ld (P5SYS),a
        ld a,(iy+24)
        ld (FLAGT),a
        ld hl,NNOMV                 ; variable des niveaux : son debut (page et adresse dans la fenetre 4000h)
        ld de,OP1
        ld bc,9
        ldir
        call _FINDSYM
        ld hl,MMANQN
        jp c,ERREUR
        ld a,b
        ex de,hl
        call MAP8
        call GET8
        call GET8
        ld a,(hl)
        ld (NIVN),a
        res 7,h
        set 6,h
        ld (NIVHL),hl
        ld a,(PCOUR)
        ld (NIVPG),a
        ld a,(P6SYS)
        out (6),a
        ld hl,DNOM                  ; variable de donnees
        ld de,OP1
        ld bc,9
        ldir
        call _FINDSYM
        ld hl,MMANQUE
        jp c,ERREUR
        ld a,b                      ; A:HL = adresse absolue (taille de la chaine, puis contenu)
        ex de,hl
        call MAP8
        call GET8
        ld c,a
        call GET8
        ld b,a
        ld (TAILLE),bc
        ld (SRC),hl
        ld a,(DATAEND)              ; memoire libre : premiere page entiere apres la fin des donnees (+ 64)
        ld hl,(DATAEND+1)
        ld de,64+3FFFh
        add hl,de
        adc a,0
        call SHR14
        ld (U0),a
        ld a,(VATBOT)               ; jusqu'au bas de la table des variables (- 64)
        ld hl,(VATBOT+1)
        ld de,64
        or a
        sbc hl,de
        sbc a,0
        call SHR14
        ld hl,U0
        sub (hl)
        ld hl,MMEM
        jp c,ERREUR
        cp 2                        ; il faut deux pages entieres
        jp c,ERREUR
        ld a,(U0)
        sub 3
        or 40h
        ld (P5JEU),a                ; page B : DOOM86D (donnees et code), en 4000h par le port 5
        inc a
        ld (P6JEU),a                ; page A : variables et niveau, en 8000h par le port 6
        ld a,(P5JEU)
        out (5),a
        ld hl,(SRC)
        ld de,4000h
        ld bc,(TAILLE)
dc1:    call GET8
        ld (de),a
        inc de
        dec bc
        ld a,b
        or c
        jr nz,dc1
        ld a,(P6JEU)
        out (6),a
        ld hl,DMAGIC
        ld de,MAGREF
        ld b,5
dc2:    ld a,(de)
        cp (hl)
        jr nz,dc3
        inc hl
        inc de
        djnz dc2
        jp INIT
dc3:    ld a,(P5SYS)
        out (5),a
        ei
        ld hl,MVER
ERREUR: push hl                     ; message d'erreur (systeme remis), puis retour
        ld a,(P6SYS)
        out (6),a
        ei
        call _CLRSCRN
        call _HOMEUP
        pop hl
er1:    push hl
        call _PUTS
        pop hl
er2:    ld a,(hl)
        inc hl
        or a
        jr nz,er2
        push hl
        call _NEWLINE
        pop hl
        ld a,(hl)
        inc a
        jr nz,er1
        ret

SHR14:  ld b,a                      ; A = A:HL >> 14
        ld a,h
        rlca
        rlca
        and 3
        sla b
        sla b
        or b
        ret

MAP8:   ld c,a                      ; A:HL -> page sur le port 6 (gardee dans PCOUR), HL dans la fenetre 8000h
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
        ld (PCOUR),a
        out (6),a
        ld a,h
        and 3Fh
        or 80h
        ld h,a
        ret

GET8:   ld a,(hl)                   ; A = (HL), HL avance (page suivante au bout de la fenetre)
        inc hl
        push af
        ld a,h
        cp 0C0h
        jr nz,gt1
        ld h,80h
        ld a,(PCOUR)
        inc a
        ld (PCOUR),a
        out (6),a
gt1:    pop af
        ret

; ----- un niveau : ses tables, lues dans DOOM86N par la fenetre 4000h (port 5) et recopiees dans la page A.
; La page B n'est plus en place pendant la lecture : rien ici n'appelle le code de la page.
; A = niveau (0 = le premier). Enregistrements : adresse, longueur (bit 15 : paires nombre, valeur), donnees ; adresse 0 : fin.
CHARGE: ld c,a
        ld a,(NIVPG)
        ld (PCOUR),a
        out (5),a
        ld hl,(NIVHL)
        call GETN                   ; nombre de niveaux
        ld b,c
        inc b
        jr lv2
lv1:    call GETN
        call GETN
lv2:    djnz lv1
        call GETN
        ld e,a
        call GETN
        ld d,a                      ; DE = position du niveau depuis le debut
        ld a,(NIVPG)
        ld (PCOUR),a
        ld hl,(NIVHL)
lv3:    ld a,d
        cp 40h
        jr c,lv4
        sub 40h
        ld d,a
        ld a,(PCOUR)
        inc a
        ld (PCOUR),a
        jr lv3
lv4:    add hl,de
        bit 7,h
        jr z,lv5
        res 7,h
        set 6,h
        ld a,(PCOUR)
        inc a
        ld (PCOUR),a
lv5:    ld a,(PCOUR)
        out (5),a
lv6:    call GETN
        ld e,a
        call GETN
        ld d,a
        or e
        jr z,lv9
        call GETN
        ld c,a
        call GETN
        ld b,a
        bit 7,b
        jr nz,lv8
lv7:    call GETN
        ld (de),a
        inc de
        dec bc
        ld a,b
        or c
        jr nz,lv7
        jr lv6
lv8:    res 7,b
lv8a:   call GETN
        push af
        call GETN
        ld (lvv+1),a
        pop af
lv8b:   push af
lvv:    ld a,0
        ld (de),a
        inc de
        dec bc
        pop af
        dec a
        jr nz,lv8b
        ld a,b
        or c
        jr nz,lv8a
        jr lv6
lv9:    ld a,(P5JEU)
        out (5),a
        ret
GETN:   ld a,(hl)                   ; octet suivant de DOOM86N (page suivante au bout de la fenetre)
        inc hl
        bit 7,h
        ret z
        push af
        ld h,40h
        ld a,(PCOUR)
        inc a
        ld (PCOUR),a
        out (5),a
        pop af
        ret
VCVIDE: ld hl,VC                    ; cache des sommets vide
        ld de,5
        ld b,128
        xor a
        ld (STAMP),a
vv1:    ld (hl),a
        add hl,de
        djnz vv1
        ret

; ===================================================================================================== mise en route
INIT:   ld hl,TYL                   ; table des y * 16
        ld de,0
in1:    ld (hl),e
        set 6,l
        ld (hl),d
        res 6,l
        inc l
        ex de,hl
        ld bc,16
        add hl,bc
        ex de,hl
        ld a,l
        cp 64
        jr c,in1
        call VCVIDE
        ld hl,VIS1
        ld b,128
in3:    ld (hl),0FFh
        inc hl
        djnz in3
        ld de,8                     ; table des 2^18 / z
in4:    push de
        call ECHDIV
        ex de,hl
        pop hl
        push hl
        add hl,hl
        ld bc,RECIP
        add hl,bc
        ld (hl),e
        inc hl
        ld (hl),d
        pop de
        inc de
        ld a,d
        cp 8
        jr c,in4
        xor a
        ld (TABV),a
        call CLRGEN
        ld a,1
        ld (NIVD),a
        xor a                       ;@D
        ld (LOWD),a
        xor a
        ld (NIVDEP),a
        ld a,r                      ; hasard
        ld l,a
        ld h,0A5h
        ld (SEED),hl
        ld a,0FFh                   ; les touches deja tenues (ENTER du lancement) ne comptent pas
        ld (PREC),a
        xor a
        ld (LATCHK),a
        ld a,0Ah                    ; bascule ON remise a zero
        out (3),a
        ld a,0Bh
        out (3),a

; ===================================================================================================== ecran titre
TITRE:  ld sp,(SPJEU)
        xor a
        ld (ETAT),a
        ld (TABV),a                 ; le logo se sert de la place des tables de produits
        ld (TTIC),a
        ld (TDEMO),a
        inc a
        ld (FONDU),a
ti1:    call CLAVIER
        jp c,QUITTE
        call NIVCHG                 ; fleches : difficulte
        call FRONTS
        bit 2,a                     ; ENTER : jouer
        jr nz,ti2
        bit 0,a                     ; EXIT : quitter
        jp nz,QUITTE
        call ECRTITRE
        ld a,(FONDU)
        or a
        jr z,ti4
        xor a
        ld (FONDU),a
        call MELT
        jr ti5
ti4:    call TOUT
ti5:    ld hl,TTIC
        inc (hl)
        ld hl,TDEMO
        inc (hl)
        ld a,(hl)
        cp 50                       ; environ 7 secondes : la demo
        jr c,ti1
        ld a,1
        jr ti3
ti2:    ld a,2
ti3:    ld (ETAT),a
        cp 1                        ; la demo joue le premier niveau, la partie part du niveau choisi
        ld a,0
        jr z,ti6
        ld a,(NIVDEP)
ti6:    ld (NIVC),a
        call RAZINV
        call NOUVEAU

; ===================================================================================================== boucle
BOUCLE: call CLAVIER
        jp c,QUITTE
        ld (KEYS),a
        call FRONTS
        ld (E2),a
        ld hl,(TIC)
        inc hl
        ld (TIC),hl
        ld a,(ETAT)
        cp 1
        jr nz,bo2
        ld a,(KEYS)                 ; demo : une touche ramene au titre
        ld hl,T2
        or (hl)
        jp nz,TITRE
        call JOUEDEMO
        jp c,TITRE
        jr bo5
bo2:    cp 3
        jr nz,bo3
        ld a,(E2)                   ; mort : ENTER recommence, EXIT ramene au titre
        bit 0,a
        jp nz,TITRE
        bit 2,a
        jr z,bo2a
        ld a,2
        ld (ETAT),a
        call RAZINV                 ; on repart du debut du niveau, avec le pistolet
        call NOUVEAU
        jr BOUCLE
bo2a:   xor a
        jr bo5
bo3:    ld a,(E2)                   ; jeu
        bit 0,a
        jp nz,TITRE
        bit 1,a                     ; MORE : la carte
        jr z,bo4
        ld hl,CARTE
        ld a,(hl)
        xor 1
        ld (hl),a
bo4:    call CHARME                 ; F1, F2 : changer d'arme
        ld a,(KEYS)
bo5:    call PAS                    ; deplacement, porte, portes qui s'ouvrent, objets ramasses (comme physique.py)
        call TIR
        call MONSTRES
        call BOULES
        call LOCALISE
        call ETATS
        call EFFACE
        ld a,(CARTE)
        or a
        jr nz,bo6
        call RENDU
        call LATCH
        call OBJETS                 ;@T
        ld a,(ETAT)                 ;@T
        cp 3                        ;@T
        call nz,ARME                ;@T
        jr bo7
bo6:    call AUTOMAP
        call LATCH
bo7:
        ld a,(ETAT)                 ;@T
        cp 1                        ;@T
        call z,ETIQUETTE            ;@T
        call MESSAGE                ;@T
        ld a,(ETAT)
        cp 3
        call z,TXTMORT
        ld a,(FONDU)                ;@T
        or a                        ;@T
        jp nz,BFONDU                ;@T
        call COPIE
APRESCOPIE:
        call HUD
        jp BOUCLE
BFONDU: xor a                       ; premiere image d'une partie : elle arrive par un fondu
        ld (FONDU),a
        call HUDDESSIN
        call MELT
        jp BOUCLE

ETATS:  ld a,(FINI)                 ; interrupteur actionne
        or a
        jr z,es1
        ld a,(ETAT)
        cp 1
        jp z,TITRE
        jp FINNIV
es1:    ld a,(PSECT)                ; secteur secret : compte la premiere fois qu'on y entre
        ld e,a
        ld d,0
        ld hl,STYPE
        add hl,de
        bit 0,(hl)
        jr z,es2
        res 0,(hl)
        ld hl,SECR
        inc (hl)
        ld hl,MSECRET
        call MSGSET
es2:    call TEMPOS                 ; durees des bonus, sol toxique
        ld a,(ETAT)
        cp 3
        jr z,es4
        cp 2
        ret nz
        ld a,(SANTE)                ; mort ?
        or a
        ret nz
        ld a,3
        ld (ETAT),a
        xor a
        ld (CARTE),a
        ld (MORTT),a
        ret
es4:    ld a,(MORTT)                ; l'oeil descend
        cp 40
        jr nc,es5
        inc a
        ld (MORTT),a
es5:    ld hl,(EYEO)
        ld de,-28
        call LT16                   ; A = 1 : deja assez bas
        or a
        ret nz
        ld hl,(EYEO)
        dec hl
        dec hl
        ld (EYEO),hl
        ret

FRONTS: ld a,(PREC)                 ; A = touches de T2 nouvellement appuyees
        cpl
        ld b,a
        ld a,(T2)
        ld (PREC),a
        and b
        ret

PAUSE:  push bc                     ; environ 10 ms
        ld c,4
pz1:    ld b,0
pz2:    ex (sp),hl
        ex (sp),hl
        djnz pz2
        dec c
        jr nz,pz1
        pop bc
        ret

QUITTE: ld sp,(SPJEU)
        ld a,0FFh
        out (1),a
qu1:    in a,(3)                    ; attendre que ON soit relachee
        bit 3,a
        jr z,qu1
        ld a,0BFh                   ; et EXIT
        call LIGNE
        bit 6,a
        jr nz,qu1
        ld a,0Ah                    ; acquitter une interruption ON en attente
        out (3),a
        ld a,0Bh
        out (3),a
        ld a,(P5SYS)
        out (5),a
        ld a,(P6SYS)
        out (6),a
        ld a,(FLAGT)
        ld (iy+24),a
        res 4,(iy+9)                ; onInterrupt
        set 0,(iy+3)                ; graphdraw : le graphe sera retrace
        ei
        jp _CLRSCRN                 ; puis retour au systeme

; ------------------------------------------------------------------------------------- clavier (sans interruptions)
; A = touches : bit 0 bas, 1 gauche, 2 droite, 3 haut, 4 ALPHA (de cote), 5 x-VAR (courir), 6 2nd (tir),
; 7 DEL ou ENTER (ouvrir) ; T2 : EXIT (bit 0), MORE (bit 1), ENTER (bit 2) ; retenue : ON
CLAVIER:
        in a,(3)
        bit 0,a                     ; ON appuyee depuis la derniere image
        jr nz,cl9
        bit 3,a                     ; ON tenue
        jr z,cl9
        ld a,0BFh                   ; groupe 6 : 2nd (bit 5), EXIT (bit 6), MORE (bit 7)
        call LIGNE
        ld b,a
        and 40h
        rlca
        rlca
        ld c,a                      ; EXIT -> bit 0
        ld a,b
        and 80h
        rlca
        rlca
        or c
        ld c,a                      ; MORE -> bit 1
        ld a,b
        and 18h
        or c
        ld c,a                      ; F2 -> bit 3, F1 -> bit 4
        ld a,b
        and 1
        rrca
        rrca
        rrca
        or c
        ld c,a                      ; F5 -> bit 5
        ld a,b
        and 20h
        add a,a
        ld d,a                      ; 2nd -> bit 6
        ld a,0DFh                   ; groupe 5 : ALPHA (bit 7) -> bit 4
        call LIGNE
        and 80h
        rrca
        rrca
        rrca
        or d
        ld d,a
        ld a,0EFh                   ; groupe 4 : x-VAR (bit 7) -> bit 5
        call LIGNE
        and 80h
        rrca
        rrca
        or d
        ld d,a
        ld a,0F7h                   ; groupe 3 : DEL (bit 7) -> bit 7
        call LIGNE
        and 80h
        or d
        ld d,a
        ld a,0FDh                   ; groupe 1 : ENTER (bit 0) -> bit 7 et T2 bit 2
        call LIGNE
        and 1
        jr z,cl2
        set 7,d
        set 2,c
cl2:    ld a,(LATCHK)               ; plus les appuis brefs vus pendant l'image
        ld b,a
        and 3Fh
        or c
        ld (T2),a
        ld a,b
        and 40h
        or d
        ld d,a
        xor a
        ld (LATCHK),a
        ld a,0FEh                   ; groupe 0 : fleches
        call LIGNE
        and 0Fh
        or d
        ret                         ; retenue nulle (or)
cl9:    scf
        ret

LATCH:  ld a,0BFh                   ; releve rapide : EXIT, MORE, 2nd, F1, F2, ENTER (garde BC, DE, HL)
        call LIGNE
        push bc
        ld b,a
        and 40h
        rlca
        rlca
        ld c,a
        ld a,b
        and 80h
        rlca
        rlca
        or c
        ld c,a
        ld a,b
        and 20h
        add a,a
        or c
        ld c,a
        ld a,b                      ; F2, F1
        and 18h
        or c
        ld c,a
        ld a,b                      ; F5
        and 1
        rrca
        rrca
        rrca
        or c
        ld c,a
        ld a,0FDh
        call LIGNE
        and 1
        jr z,lc1
        set 2,c
lc1:    ld a,(LATCHK)
        or c
        ld (LATCHK),a
        pop bc
        ret

LIGNE:  out (1),a
        ex (sp),hl
        ex (sp),hl
        ex (sp),hl
        ex (sp),hl
        in a,(1)
        cpl
        push af
        ld a,0FFh
        out (1),a
        pop af
        ret

; ------------------------------------------------------------------------------------- demo enregistree
JOUEDEMO:                           ; A = touches de la demo ; retenue : fin
        ld a,(DCNT)
        or a
        jr nz,jd2
        ld hl,(DPTR)
        ld b,(hl)
        inc hl
        ld a,(hl)
        inc hl
        or a
        jr nz,jd1
        scf
        ret
jd1:    ld (DPTR),hl
        ld (DCNT),a
        ld a,b
        ld (DKEY),a
jd2:    ld a,(DCNT)
        dec a
        ld (DCNT),a
        ld a,(DKEY)
        or a
        ret

; ------------------------------------------------------------------------------------- nouvelle partie
NOUVEAU:
        ld a,(NIVC)                 ; les tables du niveau
        call CHARGE
        call VCVIDE
        xor a
        ld (TABV),a
        ld hl,(DEPX)
        ld (PX),hl
        ld hl,(DEPY)
        ld (PY),hl
        ld a,(DEPA)
        ld (ANG),a
        ld hl,DEMO
        ld (DPTR),hl
        xor a
        ld (DCNT),a
        ld hl,PARTIE
        ld b,PARTIEF-PARTIE
nv0:    ld (hl),a
        inc hl
        djnz nv0
        ld hl,VUS                   ; rien de vu, portes fermees
        ld b,48
nv1:    ld (hl),a
        inc hl
        djnz nv1
        ld hl,BOUL
        ld b,NBOUL*8
nv2:    ld (hl),a
        inc hl
        djnz nv2
        ld hl,SECTEURS              ; hauteurs de depart
        ld de,HSECT
        ld bc,64
        ldir
        ld a,1
        ld (HUDS),a
        ld ix,TH                    ; les choses de la carte
        ld hl,CHOSES
        ld a,(NCHOSES)
        ld b,a
nv3:    ld a,(hl)
        ld (ix+0),a
        inc hl
        ld a,(hl)
        ld (ix+2),a
        inc hl
        ld a,(hl)
        ld (ix+3),a
        inc hl
        ld a,(hl)
        ld (ix+4),a
        inc hl
        ld a,(hl)
        ld (ix+5),a
        inc hl
        xor a
        ld (ix+1),a
        ld (ix+6),a
        ld (ix+8),a
        ld (ix+9),a
        ld (ix+10),a
        ld (ix+11),a
        ld (ix+12),a
        ld (ix+13),a
        ld a,(ix+0)                 ; points de vie : ceux de la table des ennemis ; baril 20
        ld c,20
        cp 17
        jr z,nv4
        ld c,0
        cp 7
        jr nc,nv4
        push hl
        call MONP
        ld c,(hl)
        pop hl
nv4:    ld (ix+7),c
        ld de,16
        add ix,de
        djnz nv3
        ld hl,NNOM                  ; le nom du niveau, en haut de la vue
        call MSGSET
        ld a,1
        ld (FONDU),a
        ret

; ------------------------------------------------------------------------------------- ecrans
EFFBUF: ld hl,BUF                   ; tout le tampon a zero
        ld de,BUF+1
        ld bc,1023
        ld (hl),0
        ldir
        ret

TOUT:   ld hl,BUF                   ; tout le tampon vers l'ecran
        ld de,LCD
        ld bc,1024
        ldir
        ret

OCTMOT: ld a,(hl)                   ; mot (DE) = octet (HL) sans signe ; HL avance
        inc hl
        ld (de),a
        inc de
        xor a
        ld (de),a
        ret

TEXTE:  ld a,e                      ; texte HL en colonne E, ligne D (petite police, dans le tampon)
        ld (PENCOL),a
        ld a,d
        ld (PENROW),a
        ld a,h                      ; chaine rangee dans une des deux pages : recopiee, elles ne sont plus en place
        cp 0C0h                     ; pendant _vputs
        jr nc,VPUTS
        ld de,TXTBUF
txc1:    ld a,(hl)
        ld (de),a
        inc hl
        inc de
        or a
        jr nz,txc1
        ld hl,TXTBUF
VPUTS:  push hl                     ; _vputs avec les ports 5 et 6 du systeme
        ld a,(P5SYS)
        out (5),a
        ld a,(P6SYS)
        out (6),a
        set 6,(iy+24)               ; textwrite : dans _plotSScreen
        pop hl
        call _VPUTS
        ld a,(FLAGT)
        ld (iy+24),a
        ld a,(P5JEU)
        out (5),a
        ld a,(P6JEU)
        out (6),a
        ret

; ------------------------------------------------------------------------------------- variables gardees ici
SPJEU:  dw 0
P6SYS:  db 0
P6JEU:  db 0
P5SYS:  db 0
P5JEU:  db 0
FLAGT:  db 0
PCOUR:  db 0
U0:     db 0
TAILLE: dw 0
SRC:    dw 0
TXTBUF: ds 40
DNOM:   db 0Ch,7,"DOOM86D"
NNOMV:  db 0Ch,7,"DOOM86N"
NIVPG:  db 0                    ; DOOM86N : page du debut (valeur du port 5), adresse dans la fenetre, nombre de niveaux
NIVHL:  dw 0
NIVN:   db 0
MAGREF: db "D86M",4
MMANQUE: db "DOOM86D manque :",0,"envoyer aussi",0,"la variable DOOM86D.",0,0FFh
MMANQN: db "DOOM86N manque :",0,"envoyer aussi",0,"la variable DOOM86N.",0,0FFh
MMEM:   db "Pas assez de",0,"memoire libre",0,"(32 Ko en 2 blocs).",0,0FFh
MVER:   db "DOOM86D n'est pas",0,"de cette version.",0,0FFh
