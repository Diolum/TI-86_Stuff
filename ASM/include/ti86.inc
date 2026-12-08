; ti86.inc : adresses et constantes de la TI-86 pour les programmes assembleur
;
; A inclure en tete de chaque programme :      include "ti86.inc"
;
; Les noms qui commencent par _ , k et L sont ceux des fichiers publies par Texas Instruments en 1997
; (ti86asm.inc, ti86abs.inc, ti86math.inc, ti86ops.inc) : un source ecrit pour ces fichiers s'assemble tel quel.
; Les noms en majuscules (ECRAN, P_CLAVIER, K_ENTER...) et ceux marques « SDK » sont propres a ce kit.
; Majuscules et minuscules comptent : _clrLCD, pas _clrlcd.
;
; Chaque appel marque « essaye » a ete lance tel qu'il est decrit dans docs/reference-appels.md.

; ==================================================================================================
; Le programme et l'ecran
; ==================================================================================================
_asm_exec_ram      equ 0D748h  ; adresse ou tout programme assembleur est recopie puis lance
ASM_LIMITE         equ 0FA70h  ; SDK : fin de la zone des programmes quand aucune application n'est installee (8 984 octets depuis D748h)
ASM_PLAFOND        equ 0D621h  ; SDK : mot qui contient l'adresse a ne pas atteindre : FA70h, moins la place des applications installees
ECRAN              equ 0FC00h  ; SDK : memoire de l'ecran, 64 lignes de 16 octets, bit 7 = point de gauche
ECRAN_TAILLE       equ 0400h   ; SDK : 1 024 octets
_plotSScreen       equ 0C9FAh  ; tampon du graphe, 1 024 octets : sert d'image de travail (lever graphdraw ensuite)
_textShadow        equ 0C0F9h  ; copie de l'ecran de calcul en codes de caracteres (8 lignes de 21)
_cmdShadow         equ 0CFABh

; ==================================================================================================
; Texte
; ==================================================================================================

; --- Grande police : grille de 8 lignes de 21 caracteres
_curRow            equ 0C00Fh  ; ligne du curseur, 0 a 7
_curCol            equ 0C010h  ; colonne du curseur, 0 a 20
_clrLCD            equ 4A7Eh   ; efface l'ecran (essaye)
_clrScrn           equ 4A82h   ; efface l'ecran et la copie de l'ecran de calcul (essaye)
_homeUp            equ 4A95h   ; SDK : curseur en haut a gauche (nom d'usage, essaye)
_putmap            equ 4A27h   ; ecrit le caractere A sans deplacer le curseur (essaye)
_putc              equ 4A2Bh   ; ecrit le caractere A et avance le curseur (essaye)
_puts              equ 4A37h   ; ecrit la chaine HL terminee par 0 (essaye)
_putps             equ 4A3Bh   ; ecrit la chaine HL dont le premier octet est la longueur (essaye)
_newline           equ 4A5Fh   ; passe au debut de la ligne suivante (essaye)
_dispAHL           equ 4A33h   ; SDK : ecrit le nombre A:HL (0 a 99 999) sur 5 caracteres (nom d'usage, essaye)

; --- Petite police : au point pres, largeur variable, 6 lignes de haut
_penCol            equ 0C37Ch  ; colonne du crayon, 0 a 127
_penRow            equ 0C37Dh  ; ligne du crayon, 0 a 57
_vputmap           equ 4AA1h   ; ecrit le caractere A (essaye)
_vputs             equ 4AA5h   ; ecrit la chaine HL terminee par 0 (essaye)
_vputsn            equ 4AA9h   ; ecrit B caracteres de la chaine HL (essaye)

; --- Indicateur d'activite (le motif qui tourne en haut a droite)
_runindicon        equ 4AADh   ; (essaye)
_runindicoff       equ 4AB1h   ; (essaye)

; ==================================================================================================
; Clavier
; ==================================================================================================
_getkey            equ 55AAh   ; attend une touche : A = code kXxx (essaye)
_getky             equ 5371h   ; sans attendre : A = code de balayage K_xxx, 0 si aucune touche (essaye)

; --- Codes de balayage (_getky) : 8 x groupe + ligne + 1. SDK
K_DOWN         equ 01h
K_LEFT         equ 02h
K_RIGHT        equ 03h
K_UP           equ 04h
K_ENTER        equ 09h
K_PLUS         equ 0Ah
K_MINUS        equ 0Bh
K_STAR         equ 0Ch
K_SLASH        equ 0Dh
K_RAISE        equ 0Eh
K_CLEAR        equ 0Fh
K_SIGNCHG      equ 11h
K_3            equ 12h
K_6            equ 13h
K_9            equ 14h
K_RIGHTPAR     equ 15h
K_TAN          equ 16h
K_CUSTOM       equ 17h
K_DOT          equ 19h
K_2            equ 1Ah
K_5            equ 1Bh
K_8            equ 1Ch
K_LEFTPAR      equ 1Dh
K_COS          equ 1Eh
K_PRGM         equ 1Fh
K_DEL          equ 20h
K_0            equ 21h
K_1            equ 22h
K_4            equ 23h
K_7            equ 24h
K_EE           equ 25h
K_SIN          equ 26h
K_TABLE        equ 27h
K_XVAR         equ 28h
K_STO          equ 2Ah
K_COMMA        equ 2Bh
K_SQUARE       equ 2Ch
K_LN           equ 2Dh
K_LOG          equ 2Eh
K_GRAPH        equ 2Fh
K_ALPHA        equ 30h
K_F5           equ 31h
K_F4           equ 32h
K_F3           equ 33h
K_F2           equ 34h
K_F1           equ 35h
K_SECOND       equ 36h
K_EXIT         equ 37h
K_MORE         equ 38h

; --- Lecture directe par le port 1 : masque du groupe a ecrire (0 = groupe choisi). SDK
KG_0           equ 0FEh ; fleches (bits lus 0 a 7, 0 = appuyee)
KG_1           equ 0FDh ; ENTER + - x / ^ CLEAR (bits lus 0 a 7, 0 = appuyee)
KG_2           equ 0FBh ; (-) 3 6 9 ) TAN CUSTOM (bits lus 0 a 7, 0 = appuyee)
KG_3           equ 0F7h ; . 2 5 8 ( COS PRGM DEL (bits lus 0 a 7, 0 = appuyee)
KG_4           equ 0EFh ; 0 1 4 7 EE SIN TABLE x-VAR (bits lus 0 a 7, 0 = appuyee)
KG_5           equ 0DFh ; STO , x2 LN LOG GRAPH ALPHA (bits lus 0 a 7, 0 = appuyee)
KG_6           equ 0BFh ; F5 F4 F3 F2 F1 2nd EXIT MORE (bits lus 0 a 7, 0 = appuyee)

; --- Codes de touche rendus par _getkey
kRight         equ 01h
kLeft          equ 02h
kUp            equ 03h
kDown          equ 04h
kColon         equ 05h
kEnter         equ 06h
kExit          equ 07h
kClear         equ 08h
kDel           equ 09h
kIns           equ 0Ah
kNext          equ 0Bh
kAdd           equ 0Ch
kSub           equ 0Dh
kMul           equ 0Eh
kDiv           equ 0Fh
kExpon         equ 10h
kLParen        equ 11h
kRParen        equ 12h
kLBrack        equ 13h
kRBrack        equ 14h
kEqual         equ 15h
kStore         equ 16h
kRecall        equ 17h
kComma         equ 18h
kAng           equ 19h
kChs           equ 1Ah
kDecPnt        equ 1Bh
k0             equ 1Ch
k1             equ 1Dh
k2             equ 1Eh
k3             equ 1Fh
k4             equ 20h
k5             equ 21h
k6             equ 22h
k7             equ 23h
k8             equ 24h
k9             equ 25h
kEE            equ 26h
kSpace         equ 27h
kCapA          equ 28h
kCapB          equ 29h
kCapC          equ 2Ah
kCapD          equ 2Bh
kCapE          equ 2Ch
kCapF          equ 2Dh
kCapG          equ 2Eh
kCapH          equ 2Fh
kCapI          equ 30h
kCapJ          equ 31h
kCapK          equ 32h
kCapL          equ 33h
kCapM          equ 34h
kCapN          equ 35h
kCapO          equ 36h
kCapP          equ 37h
kCapQ          equ 38h
kCapR          equ 39h
kCapS          equ 3Ah
kCapT          equ 3Bh
kCapU          equ 3Ch
kCapV          equ 3Dh
kCapW          equ 3Eh
kCapX          equ 3Fh
kCapY          equ 40h
kCapZ          equ 41h
ka             equ 42h
kb             equ 43h
kc             equ 44h
kd             equ 45h
ke             equ 46h
kf             equ 47h
kg             equ 48h
kh             equ 49h
ki             equ 4Ah
kj             equ 4Bh
kk             equ 4Ch
kl             equ 4Dh
km             equ 4Eh
kn             equ 4Fh
ko             equ 50h
kp             equ 51h
kq             equ 52h
kr             equ 53h
ks             equ 54h
kt             equ 55h
ku             equ 56h
kv             equ 57h
kw             equ 58h
kx             equ 59h
ky             equ 5Ah
kz             equ 5Bh
kVarx          equ 5Ch
kAns           equ 5Dh
kPi            equ 5Eh
kInv           equ 5Fh
kSin           equ 60h
kASin          equ 61h
kCos           equ 62h
kACos          equ 63h
kTan           equ 64h
kATan          equ 65h
kSquare        equ 66h
kSqrt          equ 67h
kLn            equ 68h
kExp           equ 69h
kLog           equ 6Ah
kALog          equ 6Bh
kMath          equ 6Ch
kCplx          equ 6Dh
kString        equ 6Eh
kTest          equ 6Fh
kConv          equ 70h
kChar          equ 71h
kBase          equ 72h
kCustom        equ 73h
kVars          equ 74h
kCatalog       equ 75h
kQuit          equ 76h
kLastEnt       equ 77h
kLinkIO        equ 78h
kMem           equ 79h
kList          equ 7Ah
kVector        equ 7Bh
kConst         equ 7Ch
kMatrix        equ 7Dh
kPoly          equ 7Eh
kSimult        equ 7Fh
kStat          equ 80h
kGrMenu        equ 81h
kMode          equ 82h
kPrgm          equ 83h
kCalcu         equ 84h
kSolver        equ 85h
kTable         equ 86h
kBOL           equ 87h
kEOL           equ 88h
kCUSTM         equ 93h
kF1            equ 0C2h
kF2            equ 0C3h
kF3            equ 0C4h
kF4            equ 0C5h
kF5            equ 0C6h
kF6            equ 0C7h
kF7            equ 0C8h
kF8            equ 0C9h
kF9            equ 0CAh
kF10           equ 0CBh
kGRAPH         equ 0FFh

; ==================================================================================================
; Ports
; ==================================================================================================
P_ECRAN            equ 00h     ; SDK : ecriture : n place l'image affichee en C000h + 256 x n (la ROM ecrit 7Ch : FC00h)
P_CLAVIER          equ 01h     ; SDK : ecriture : groupes ; lecture : lignes
P_CONTRASTE        equ 02h     ; SDK : ecriture : 0 (clair) a 1Fh (sombre)
P_ON               equ 03h     ; SDK : lecture : bit 3 = touche ON (0 = appuyee)
P_ALIM             equ 04h     ; SDK : alimentation et horloge : ne pas y toucher
P_PAGE4000         equ 05h     ; SDK : page visible de 4000h a 7FFFh
P_PAGE8000         equ 06h     ; SDK : page visible de 8000h a BFFFh (40h + n : page n de la RAM)
P_LINK             equ 07h     ; SDK : port link
BPort              equ 07h     ; le port link, sous le nom de Texas Instruments
D0LD1L             equ 0FCh
D0LD1H             equ 0D4h
D0HD1L             equ 0E8h
D0HD1H             equ 0C0h
_contraste         equ 0C008h  ; SDK : valeur courante du contraste (a tenir a jour quand le port 2 change)

; ==================================================================================================
; Drapeaux du systeme : bit n de (IY + decalage). IY vaut toujours C3E5h.
; ==================================================================================================

trigflags        equ 0
trigdeg          equ 2

plotflags        equ 2
plotloc          equ 1
plotdisp         equ 2

grfmodeflags     equ 2
grffuncm         equ 4
grfpolarm        equ 5
grfparamm        equ 6
grfrecurm        equ 7

graphflags       equ 3
graphdraw        equ 0
graphcursor      equ 2

grfdbflags       equ 4
grfdot           equ 0
grfsimul         equ 1
grfgrid          equ 2
grfpolar         equ 3
grfnocoord       equ 4
grfnoaxis        equ 5
grflabel         equ 6

textflags        equ 5
textEraseBelow   equ 1
textScrolled     equ 2
textInverse      equ 3

onflags          equ 9
onRunning        equ 3
onInterrupt      equ 4

fmtflags         equ 10
fmtExponent      equ 0
fmtEng           equ 1

curflags         equ 12
curAble          equ 2
curOn            equ 3
curLock          equ 4

appflags         equ 13
appTextSave      equ 1
appAutoScroll    equ 2

indicflags       equ 18
indicRun         equ 0
indicOnly        equ 2

shiftflags       equ 18
shift2nd         equ 3
shiftAlpha       equ 4
shiftLwrAlph     equ 5
shiftALock       equ 6

new_grf_flgs     equ 24
textwrite        equ 6

; SDK : routine utilisateur appelee a chaque interruption (noms d'usage, essayee)
exceptionflg       equ 23h     ; decalage IY
alt_int            equ 02h     ; bit : la routine en _alt_interrupt_exec est active
_alt_int_chksum    equ 0D2FDh  ; somme de controle de la routine
_alt_interrupt_exec equ 0D2FEh  ; la routine, 200 octets au plus

; ==================================================================================================
; Variables
; ==================================================================================================
_FINDSYM           equ 46CBh   ; cherche la variable nommee dans OP1 : retenue si absente, sinon B:DE = adresse des donnees (aussi RST 10h, essaye)
_delvar            equ 475Fh   ; supprime la variable que _FINDSYM vient de trouver (essaye)
_CREATEREAL        equ 46EBh   ; cree la variable nommee dans OP1 : reel (essaye) ; rend B:DE = adresse des donnees
_CREATECPLX        equ 46F7h   ; cree la variable nommee dans OP1 : complexe ; rend B:DE = adresse des donnees
_CREATERCONST      equ 46EFh   ; cree la variable nommee dans OP1 : constante reelle ; rend B:DE = adresse des donnees
_CREATECCONST      equ 46F3h   ; cree la variable nommee dans OP1 : constante complexe ; rend B:DE = adresse des donnees
_CREATERVECT       equ 46FFh   ; cree la variable nommee dans OP1 : vecteur reel, L = nombre d'elements ; rend B:DE = adresse des donnees
_CREATECVECT       equ 4707h   ; cree la variable nommee dans OP1 : vecteur complexe, L = nombre d'elements ; rend B:DE = adresse des donnees
_CREATERLIST       equ 470Fh   ; cree la variable nommee dans OP1 : liste reelle, HL = nombre d'elements ; rend B:DE = adresse des donnees
_CREATECLIST       equ 4717h   ; cree la variable nommee dans OP1 : liste complexe, HL = nombre d'elements ; rend B:DE = adresse des donnees
_CREATERMAT        equ 471Fh   ; cree la variable nommee dans OP1 : matrice reelle, H = lignes, L = colonnes ; rend B:DE = adresse des donnees
_CREATECMAT        equ 4727h   ; cree la variable nommee dans OP1 : matrice complexe, H = lignes, L = colonnes ; rend B:DE = adresse des donnees
_CREATESTRNG       equ 472Fh   ; cree la variable nommee dans OP1 : chaine, HL = nombre d'octets (essaye) ; rend B:DE = adresse des donnees
_CREATEEQU         equ 4737h   ; cree la variable nommee dans OP1 : equation, HL = nombre d'octets ; rend B:DE = adresse des donnees
_CREATEPICT        equ 473Bh   ; cree la variable nommee dans OP1 : image ; rend B:DE = adresse des donnees
_CREATEPROG        equ 474Fh   ; cree la variable nommee dans OP1 : programme, HL = nombre d'octets ; rend B:DE = adresse des donnees

; --- Types (premier octet de OP1). SDK
T_REEL             equ 00h
T_COMPLEXE         equ 01h
T_VECTEUR          equ 02h
T_LISTE            equ 04h
T_MATRICE          equ 06h
T_CONSTANTE        equ 08h
T_EQUATION         equ 0Ah
T_CHAINE           equ 0Ch
T_IMAGE            equ 11h
T_PROGRAMME        equ 12h

; --- Adresses sur trois octets (A:HL ou B:DE) et pages de RAM
_load_ram_ahl      equ 462Fh   ; met en 8000h la page de l'adresse A:HL ; HL = adresse dans la fenetre (essaye)
_GETB_AHL          equ 46C3h   ; A = octet a l'adresse A:HL (essaye)
_writeb_inc_ahl    equ 5567h   ; ecrit C a l'adresse A:HL, puis A:HL + 1
_inc_ptr_ahl       equ 4637h
_dec_ptr_ahl       equ 463Bh
_inc_ptr_bde       equ 463Fh   ; B:DE + 1 (essaye)
_dec_ptr_dbe       equ 4643h
_dec_ptr_ade       equ 46BFh
_RAM_PAGE_1        equ 47E3h
_RAM_PAGE_7        equ 47F3h
_dec_ptr_bde       equ 4643h   ; SDK : le meme que _dec_ptr_dbe, sans la coquille du fichier d'origine
_ABS_SRC_ADDR          equ 0C392h
_ABS_DEST_ADDR         equ 0C395h
_MM_NUM_BYTES          equ 0C398h
_SET_ABS_SRC_ADDR      equ 4647h
_SET_ABS_DEST_ADDR     equ 5285h
_SET_MM_NUM_BYTES      equ 464Fh
_mm_ldir               equ 52EDh
_mm_lddr               equ 52F1h
_ABS_MOV10TOOP1        equ 5235h
_ABS_MOV10TOOP1_noset  equ 5239h
_ABS_MOV10B_SET_D      equ 523Dh
_ABS_MOV10B            equ 5249h
_ABS_MOVFROP1_SET_D    equ 5241h
_ABS_MOVFROP1          equ 5245h

; --- Valeurs de X et de Y du graphe
_RCLY              equ 4CDFh   ; OP1 = y
_RCLX              equ 4CE3h   ; OP1 = x

; ==================================================================================================
; Nombres flottants : registres OP1 a OP6 (11 octets chacun)
; ==================================================================================================
_OP1       equ 0C089h
_OP1EXPM   equ 0C08Ah
_OP1EXPL   equ 0C08Bh
_OP1M      equ 0C08Ch
_OP1EXT    equ 0C093h
_OP2       equ 0C094h
_OP2EXPM   equ 0C095h
_OP2EXPL   equ 0C096h
_OP2M      equ 0C097h
_OP2EXT    equ 0C09Eh
_OP3       equ 0C09Fh
_OP3EXPM   equ 0C0A0h
_OP3EXPL   equ 0C0A1h
_OP3M      equ 0C0A2h
_OP3EXT    equ 0C0A9h
_OP4       equ 0C0AAh
_OP4EXPM   equ 0C0ABh
_OP4EXPL   equ 0C0ACh
_OP4M      equ 0C0ADh
_OP4EXT    equ 0C0B4h
_OP5       equ 0C0B5h
_OP5EXPM   equ 0C0B6h
_OP5EXPL   equ 0C0B7h
_OP5M      equ 0C0B8h
_OP5EXT    equ 0C0BFh
_OP6       equ 0C0C0h
_OP6EXPM   equ 0C0C1h
_OP6EXPL   equ 0C0C2h
_OP6M      equ 0C0C3h
_OP6EXT    equ 0C0CAh

; --- Copies entre registres
_OP3TOOP4  equ 4203h
_OP1TOOP4  equ 4207h
_OP2TOOP4  equ 420Bh
_OP4TOOP2  equ 4213h
_OP4TOOP3  equ 4217h
_OP3TOOP2  equ 421Bh
_OP1TOOP3  equ 421Fh
_OP5TOOP2  equ 4227h
_OP5TOOP6  equ 422Bh
_OP5TOOP4  equ 422Fh
_OP1TOOP2  equ 4233h
_OP6TOOP2  equ 423Bh
_OP6TOOP1  equ 423Fh
_OP4TOOP1  equ 4243h
_OP5TOOP1  equ 4247h
_OP3TOOP1  equ 424Bh
_OP4TOOP5  equ 424Fh
_OP3TOOP5  equ 4253h
_OP2TOOP5  equ 4257h
_OP2TOOP6  equ 425Fh
_OP1TOOP6  equ 4263h
_OP1TOOP5  equ 426Bh
_OP2TOOP1  equ 426Fh
_OP2TOOP3  equ 42CBh
_OP4TOOP6  equ 42D3h

; --- Copies de quelques octets de (HL) vers (DE)
_MOV10B      equ 427Bh
_MOV18       equ 427Fh
_mov9b       equ 4283h
_MOV8B       equ 4287h
_MOV7B       equ 428Bh
_MOV6B       equ 4293h
_MOV5B       equ 4297h
_MOV4B       equ 429Bh
_MOV3B       equ 429Fh
_MOV2B       equ 42A3h
_MOV10TOOP1  equ 42D7h   ; 10 octets de (HL) vers OP1 (aussi RST 20h, essaye)
_MOV10TOOP2  equ 42DFh   ; 10 octets de (HL) vers OP2
_MOVFROP1    equ 42E3h   ; 10 octets de OP1 vers (DE) (essaye)

; --- Petites constantes
_OP4SET1   equ 42E7h
_OP3SET1   equ 42EBh
_OP2SET8   equ 42EFh
_OP2SET5   equ 42F7h
_OP2SET4   equ 42FBh
_OP2SET3   equ 4303h
_op1set1   equ 430Fh
_OP1SET4   equ 4313h
_OP1SET3   equ 4317h
_OP3SET2   equ 431Bh
_OP1SET2   equ 431Fh
_OP2SET2   equ 4323h
_OP2SET1   equ 432Fh
_OP4SET0   equ 4353h
_OP3SET0   equ 4357h
_OP2SET0   equ 435Bh
_OP1SET0   equ 435Fh
_ZEROOP1M  equ 4367h
_ZEROOP1   equ 436Bh
_ZEROOP2   equ 436Fh
_ZEROOP3   equ 4373h

; --- Calcul : le resultat revient dans OP1
_INTGR     equ 5468h   ; partie entiere (essaye)
_MINUS1    equ 5470h   ; OP1 - 1 (essaye)
_FPSUB     equ 5474h   ; OP1 - OP2 (essaye)
_FPADD     equ 5478h   ; OP1 + OP2 (essaye)
_TIMESPT5  equ 5484h   ; OP1 / 2 (essaye)
_FPSQUARE  equ 5488h   ; OP1 au carre (essaye)
_FPMULT    equ 548Ch   ; OP1 x OP2 (essaye)
_FRAC      equ 549Ch   ; partie decimale (essaye)
_FPRECIP   equ 54A4h   ; 1 / OP1 (essaye)
_FPDIV     equ 54A8h   ; OP1 / OP2 (essaye)
_SQROOT    equ 54ACh   ; racine de OP1 (essaye)
_SQROOTP   equ 54B0h   ; racine, resultat complexe permis
_RNDGUARD  equ 54BCh   ; arrondit OP1 a 12 chiffres (essaye)
_LNX       equ 54C4h   ; ln (essaye)
_LNXP      equ 54C8h
_LOGXP     equ 54CCh
_LOGX      equ 54D0h   ; log
_ETOX      equ 54D4h   ; e puissance OP1 (essaye)
_TENX      equ 54D8h   ; 10 puissance OP1 (essaye)
_SIN       equ 54E0h   ; selon le mode d'angle (essaye en radians)
_COS       equ 54E4h
_TAN       equ 54E8h
_TANH      equ 54F0h
_COSH      equ 54F4h
_SINH      equ 54F8h
_ACOS      equ 5508h
_ACOSP     equ 550Ch
_ATAN      equ 5510h
_ASIN      equ 5514h
_ATANH     equ 551Ch
_ASINH     equ 5524h
_ACOSH     equ 5528h
_YTOX      equ 5538h   ; OP1 puissance OP2 (essaye)
_RANDOM    equ 55DAh   ; OP1 = nombre au hasard entre 0 et 1 (essaye)
_CONVOP1   equ 5577h   ; DE = partie entiere de OP1, de 0 a 9 999, signe ignore ; A = E (essaye)
_op1texte  equ 518Dh   ; SDK : met OP1 en texte dans OP3 (termine par 0), A = nombre de caracteres permis (essaye)

; ==================================================================================================
; Graphe
; ==================================================================================================
_GRBUFCPY          equ 4E39h   ; recopie _plotSScreen a l'ecran ; laisse la calculatrice sur l'ecran du graphe (essaye)
_IPoint            equ 4E59h   ; point B = x, C = y compte depuis le bas ; D = 0 eteint, 1 allume, 2 inverse (essaye)
_ILine             equ 4E51h   ; ligne de (B, C) a (D, E), y comptes depuis le bas, H = 1 (essaye)
_PDspGrph          equ 4D6Fh
_CLine             equ 51E9h

; ==================================================================================================
; Divers
; ==================================================================================================
_exec_assembly     equ 5730h   ; lance un autre programme assembleur
_asm_reg_af        equ 0D624h
_asm_reg_a         equ 0D625h
_asm_reg_l         equ 0D626h
_asm_reg_hl        equ 0D626h
_asm_reg_h         equ 0D627h
_asm_reg_bc        equ 0D628h
_asm_reg_c         equ 0D628h
_asm_reg_b         equ 0D629h
_asm_reg_de        equ 0D62Ah
_asm_reg_e         equ 0D62Ah
_asm_reg_d         equ 0D62Bh

; ==================================================================================================
; Caracteres (codes de la police)
; ==================================================================================================
Lbinary        equ 01h
Loctal         equ 02h
Ldecimal       equ 03h
Lhexadecimal   equ 04h
Lconvert       equ 05h
LsqUp          equ 06h
LsqDown        equ 07h
Lintegral      equ 08h
Lcross         equ 09h
LhexA          equ 0Ah
LhexB          equ 0Bh
LhexC          equ 0Ch
LhexD          equ 0Dh
LhexE          equ 0Eh
LhexF          equ 0Fh
Lroot          equ 10h
Linverse       equ 11h
Lsquare        equ 12h
Langle         equ 13h
Ldegree        equ 14h
Lradian        equ 15h
Ltranspose     equ 16h
LLE            equ 17h
LNE            equ 18h
LGE            equ 19h
Lneg           equ 1Ah
Lexponent      equ 1Bh
Lstore         equ 1Ch
Lten           equ 1Dh
LupArrow       equ 1Eh
LdownArrow     equ 1Fh
Lspace         equ 20h
Lexclam        equ 21h
Lquote         equ 22h
Lpound         equ 23h
Ldollar        equ 24h
Lpercent       equ 25h
Lampersand     equ 26h
Lapostrophe    equ 27h
LlParen        equ 28h
LrParen        equ 29h
Lasterisk      equ 2Ah
LplusSign      equ 2Bh
Lcomma         equ 2Ch
Ldash          equ 2Dh
Lperiod        equ 2Eh
Lslash         equ 2Fh
L0             equ 30h
L1             equ 31h
L2             equ 32h
L3             equ 33h
L4             equ 34h
L5             equ 35h
L6             equ 36h
L7             equ 37h
L8             equ 38h
L9             equ 39h
Lcolon         equ 3Ah
Lsemicolon     equ 3Bh
LLT            equ 3Ch
LEQ            equ 3Dh
LGT            equ 3Eh
Lquestion      equ 3Fh
LatSign        equ 40h
LcapA          equ 41h
LcapB          equ 42h
LcapC          equ 43h
LcapD          equ 44h
LcapE          equ 45h
LcapF          equ 46h
LcapG          equ 47h
LcapH          equ 48h
LcapI          equ 49h
LcapJ          equ 4Ah
LcapK          equ 4Bh
LcapL          equ 4Ch
LcapM          equ 4Dh
LcapN          equ 4Eh
LcapO          equ 4Fh
LcapP          equ 50h
LcapQ          equ 51h
LcapR          equ 52h
LcapS          equ 53h
LcapT          equ 54h
LcapU          equ 55h
LcapV          equ 56h
LcapW          equ 57h
LcapX          equ 58h
LcapY          equ 59h
LcapZ          equ 5Ah
LlBrack        equ 5Bh
Lbackslash     equ 5Ch
LrBrack        equ 5Dh
Lcaret         equ 5Eh
Lunderscore    equ 5Fh
Lbackquote     equ 60h
La             equ 61h
Lb             equ 62h
Lc             equ 63h
Ld             equ 64h
Le             equ 65h
Lf             equ 66h
Lg             equ 67h
Lh             equ 68h
Li             equ 69h
Lj             equ 6Ah
Lk             equ 6Bh
Ll             equ 6Ch
Lm             equ 6Dh
Ln             equ 6Eh
Lo             equ 6Fh
Lp             equ 70h
Lq             equ 71h
Lr             equ 72h
Ls             equ 73h
Lt             equ 74h
Lu             equ 75h
Lv             equ 76h
Lw             equ 77h
Lx             equ 78h
Ly             equ 79h
Lz             equ 7Ah
LlBrace        equ 7Bh
Lbar           equ 7Ch
LrBrace        equ 7Dh
Ltilde         equ 7Eh
LinvEQ         equ 7Fh
Lsub0          equ 80h
Lsub1          equ 81h
Lsub2          equ 82h
Lsub3          equ 83h
Lsub4          equ 84h
Lsub5          equ 85h
Lsub6          equ 86h
Lsub7          equ 87h
Lsub8          equ 88h
Lsub9          equ 89h
LcapAAcute     equ 8Ah
LcapAGrave     equ 8Bh
LcapACaret     equ 8Ch
LcapADier      equ 8Dh
LaAcute        equ 8Eh
LaGrave        equ 8Fh
LaCaret        equ 90h
LaDier         equ 91h
LcapEAcute     equ 92h
LcapEGrave     equ 93h
LcapECaret     equ 94h
LcapEDier      equ 95h
LeAcute        equ 96h
LeGrave        equ 97h
LeCaret        equ 98h
LeDier         equ 99h
LcapIAcute     equ 9Ah
LcapIGrave     equ 9Bh
LcapICaret     equ 9Ch
LcapIDier      equ 9Dh
LiAcute        equ 9Eh
LiGrave        equ 9Fh
LiCaret        equ 0A0h
LiDier         equ 0A1h
LcapOAcute     equ 0A2h
LcapOGrave     equ 0A3h
LcapOCaret     equ 0A4h
LcapODier      equ 0A5h
LoAcute        equ 0A6h
LoGrave        equ 0A7h
LoCaret        equ 0A8h
LoDier         equ 0A9h
LcapUAcute     equ 0AAh
LcapUGrave     equ 0ABh
LcapUCaret     equ 0ACh
LcapUDier      equ 0ADh
LuAcute        equ 0AEh
LuGrave        equ 0AFh
LuCaret        equ 0B0h
LuDier         equ 0B1h
LcapCCed       equ 0B2h
LcCed          equ 0B3h
LcapNTilde     equ 0B4h
LnTilde        equ 0B5h
Laccent        equ 0B6h
Lgrave         equ 0B7h
Ldieresis      equ 0B8h
LquesDown      equ 0B9h
LexclamDown    equ 0BAh
Lalpha         equ 0BBh
Lbeta          equ 0BCh
Lgamma         equ 0BDh
LcapDelta      equ 0BEh
Ldelta         equ 0BFh
Lepsilon       equ 0C0h
Ltheta         equ 0C1h
Llambda        equ 0C2h
Lmu            equ 0C3h
Lpi            equ 0C4h
Lrho           equ 0C5h
LcapSigma      equ 0C6h
Lsigma         equ 0C7h
Ltau           equ 0C8h
Lphi           equ 0C9h
LcapOmega      equ 0CAh
LxMean         equ 0CBh
LyMean         equ 0CCh
LsupX          equ 0CDh
Lellipsis      equ 0CEh
Lleft          equ 0CFh
Lblock         equ 0D0h
Lper           equ 0D1h
Lhyphen        equ 0D2h
Larea          equ 0D3h
Ltemp          equ 0D4h
Lcube          equ 0D5h
Lenter         equ 0D6h
LblockArrow    equ 0D7h
