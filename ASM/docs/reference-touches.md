# Référence : touches

[Sommaire](../README.md) | [Précédent : mémoire et drapeaux](reference-memoire.md) | [Suivant : caractères](reference-caracteres.md)

Trois façons de lire le clavier, trois sortes de codes. Le [chapitre 5](05-clavier.md) explique laquelle choisir.

## La grille du clavier (lecture directe, port 1)

Le programme écrit sur le port 1 le masque d'un groupe (bit à 0 : groupe choisi), puis lit les huit lignes (bit à 0 : touche appuyée). La routine `cla_groupe` de `lib/clavier.asm` rend les bits inversés : 1 pour une touche appuyée.

| Groupe | Masque | Nom | bit 0 | bit 1 | bit 2 | bit 3 | bit 4 | bit 5 | bit 6 | bit 7 |
|---|---|---|---|---|---|---|---|---|---|---|
| 0 | `FEh` | `KG_0` | bas | gauche | droite | haut |  |  |  |  |
| 1 | `FDh` | `KG_1` | ENTER | + | - | × | ÷ | ^ | CLEAR |  |
| 2 | `FBh` | `KG_2` | (-) | 3 | 6 | 9 | ) | TAN | CUSTOM |  |
| 3 | `F7h` | `KG_3` | . | 2 | 5 | 8 | ( | COS | PRGM | DEL |
| 4 | `EFh` | `KG_4` | 0 | 1 | 4 | 7 | EE | SIN | TABLE | x-VAR |
| 5 | `DFh` | `KG_5` |  | STO▶ | , | x² | LN | LOG | GRAPH | ALPHA |
| 6 | `BFh` | `KG_6` | F5 | F4 | F3 | F2 | F1 | 2nd | EXIT | MORE |

La touche ON n'est pas dans la grille : elle se lit sur le bit 3 du port 3 (0 : appuyée).

## Codes de balayage (`_getky`)

Le code vaut 8 × groupe + bit + 1, soit de 1 à 56 ; 0 signifie qu'aucune touche n'attend. Les noms `K_...` sont définis dans `ti86.inc`.

| Code | Nom | Touche | Code | Nom | Touche | Code | Nom | Touche |
|---|---|---|---|---|---|---|---|---|
| `01h` (1) | `K_DOWN` | bas | `02h` (2) | `K_LEFT` | gauche | `03h` (3) | `K_RIGHT` | droite |
| `04h` (4) | `K_UP` | haut | `09h` (9) | `K_ENTER` | ENTER | `0Ah` (10) | `K_PLUS` | + |
| `0Bh` (11) | `K_MINUS` | - | `0Ch` (12) | `K_STAR` | × | `0Dh` (13) | `K_SLASH` | ÷ |
| `0Eh` (14) | `K_RAISE` | ^ | `0Fh` (15) | `K_CLEAR` | CLEAR | `11h` (17) | `K_SIGNCHG` | (-) |
| `12h` (18) | `K_3` | 3 | `13h` (19) | `K_6` | 6 | `14h` (20) | `K_9` | 9 |
| `15h` (21) | `K_RIGHTPAR` | ) | `16h` (22) | `K_TAN` | TAN | `17h` (23) | `K_CUSTOM` | CUSTOM |
| `19h` (25) | `K_DOT` | . | `1Ah` (26) | `K_2` | 2 | `1Bh` (27) | `K_5` | 5 |
| `1Ch` (28) | `K_8` | 8 | `1Dh` (29) | `K_LEFTPAR` | ( | `1Eh` (30) | `K_COS` | COS |
| `1Fh` (31) | `K_PRGM` | PRGM | `20h` (32) | `K_DEL` | DEL | `21h` (33) | `K_0` | 0 |
| `22h` (34) | `K_1` | 1 | `23h` (35) | `K_4` | 4 | `24h` (36) | `K_7` | 7 |
| `25h` (37) | `K_EE` | EE | `26h` (38) | `K_SIN` | SIN | `27h` (39) | `K_TABLE` | TABLE |
| `28h` (40) | `K_XVAR` | x-VAR | `2Ah` (42) | `K_STO` | STO▶ | `2Bh` (43) | `K_COMMA` | , |
| `2Ch` (44) | `K_SQUARE` | x² | `2Dh` (45) | `K_LN` | LN | `2Eh` (46) | `K_LOG` | LOG |
| `2Fh` (47) | `K_GRAPH` | GRAPH | `30h` (48) | `K_ALPHA` | ALPHA | `31h` (49) | `K_F5` | F5 |
| `32h` (50) | `K_F4` | F4 | `33h` (51) | `K_F3` | F3 | `34h` (52) | `K_F2` | F2 |
| `35h` (53) | `K_F1` | F1 | `36h` (54) | `K_SECOND` | 2nd | `37h` (55) | `K_EXIT` | EXIT |
| `38h` (56) | `K_MORE` | MORE | | | | | | |

## Codes de touche (`_getkey`)

`_getkey` tient compte de 2nd et de ALPHA : la même touche rend des codes différents selon ce qui la précède. Les noms sont ceux de Texas Instruments.

| Code | Nom | Code | Nom | Code | Nom | Code | Nom |
|---|---|---|---|---|---|---|---|
| `01h` | `kRight` | `02h` | `kLeft` | `03h` | `kUp` | `04h` | `kDown` |
| `05h` | `kColon` | `06h` | `kEnter` | `07h` | `kExit` | `08h` | `kClear` |
| `09h` | `kDel` | `0Ah` | `kIns` | `0Bh` | `kNext` | `0Ch` | `kAdd` |
| `0Dh` | `kSub` | `0Eh` | `kMul` | `0Fh` | `kDiv` | `10h` | `kExpon` |
| `11h` | `kLParen` | `12h` | `kRParen` | `13h` | `kLBrack` | `14h` | `kRBrack` |
| `15h` | `kEqual` | `16h` | `kStore` | `17h` | `kRecall` | `18h` | `kComma` |
| `19h` | `kAng` | `1Ah` | `kChs` | `1Bh` | `kDecPnt` | `1Ch` | `k0` |
| `1Dh` | `k1` | `1Eh` | `k2` | `1Fh` | `k3` | `20h` | `k4` |
| `21h` | `k5` | `22h` | `k6` | `23h` | `k7` | `24h` | `k8` |
| `25h` | `k9` | `26h` | `kEE` | `27h` | `kSpace` | `28h` | `kCapA` |
| `29h` | `kCapB` | `2Ah` | `kCapC` | `2Bh` | `kCapD` | `2Ch` | `kCapE` |
| `2Dh` | `kCapF` | `2Eh` | `kCapG` | `2Fh` | `kCapH` | `30h` | `kCapI` |
| `31h` | `kCapJ` | `32h` | `kCapK` | `33h` | `kCapL` | `34h` | `kCapM` |
| `35h` | `kCapN` | `36h` | `kCapO` | `37h` | `kCapP` | `38h` | `kCapQ` |
| `39h` | `kCapR` | `3Ah` | `kCapS` | `3Bh` | `kCapT` | `3Ch` | `kCapU` |
| `3Dh` | `kCapV` | `3Eh` | `kCapW` | `3Fh` | `kCapX` | `40h` | `kCapY` |
| `41h` | `kCapZ` | `42h` | `ka` | `43h` | `kb` | `44h` | `kc` |
| `45h` | `kd` | `46h` | `ke` | `47h` | `kf` | `48h` | `kg` |
| `49h` | `kh` | `4Ah` | `ki` | `4Bh` | `kj` | `4Ch` | `kk` |
| `4Dh` | `kl` | `4Eh` | `km` | `4Fh` | `kn` | `50h` | `ko` |
| `51h` | `kp` | `52h` | `kq` | `53h` | `kr` | `54h` | `ks` |
| `55h` | `kt` | `56h` | `ku` | `57h` | `kv` | `58h` | `kw` |
| `59h` | `kx` | `5Ah` | `ky` | `5Bh` | `kz` | `5Ch` | `kVarx` |
| `5Dh` | `kAns` | `5Eh` | `kPi` | `5Fh` | `kInv` | `60h` | `kSin` |
| `61h` | `kASin` | `62h` | `kCos` | `63h` | `kACos` | `64h` | `kTan` |
| `65h` | `kATan` | `66h` | `kSquare` | `67h` | `kSqrt` | `68h` | `kLn` |
| `69h` | `kExp` | `6Ah` | `kLog` | `6Bh` | `kALog` | `6Ch` | `kMath` |
| `6Dh` | `kCplx` | `6Eh` | `kString` | `6Fh` | `kTest` | `70h` | `kConv` |
| `71h` | `kChar` | `72h` | `kBase` | `73h` | `kCustom` | `74h` | `kVars` |
| `75h` | `kCatalog` | `76h` | `kQuit` | `77h` | `kLastEnt` | `78h` | `kLinkIO` |
| `79h` | `kMem` | `7Ah` | `kList` | `7Bh` | `kVector` | `7Ch` | `kConst` |
| `7Dh` | `kMatrix` | `7Eh` | `kPoly` | `7Fh` | `kSimult` | `80h` | `kStat` |
| `81h` | `kGrMenu` | `82h` | `kMode` | `83h` | `kPrgm` | `84h` | `kCalcu` |
| `85h` | `kSolver` | `86h` | `kTable` | `87h` | `kBOL` | `88h` | `kEOL` |
| `93h` | `kCUSTM` | `C2h` | `kF1` | `C3h` | `kF2` | `C4h` | `kF3` |
| `C5h` | `kF4` | `C6h` | `kF5` | `C7h` | `kF6` | `C8h` | `kF7` |
| `C9h` | `kF8` | `CAh` | `kF9` | `CBh` | `kF10` | `FFh` | `kGRAPH` |

Quelques repères : `kCapA` à `kCapZ` sont les majuscules (ALPHA puis la touche), `ka` à `kz` les minuscules (2nd ALPHA), `kF1` à `kF5` les touches sous l'écran, `kF6` à `kF10` les mêmes après 2nd (M1 à M5). L'exemple `examples/touches.asm` affiche le code de chaque touche pressée.

## Les lettres au clavier

Après ALPHA, chaque touche donne sa lettre :

| Lettres | Touches |
|---|---|
| A à E | LOG, SIN, COS, TAN, ^ |
| F à J | LN, EE, (, ), ÷ |
| K à O | x², 7, 8, 9, × |
| P à T | virgule, 4, 5, 6, - |
| U à X | 1, 2, 3, + |
| Y et Z | 0, point |

---
[Sommaire](../README.md) | [Précédent : mémoire et drapeaux](reference-memoire.md) | [Suivant : caractères](reference-caracteres.md)
