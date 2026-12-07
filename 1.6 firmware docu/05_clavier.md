# 5. Clavier

[Sommaire](README.md) | [Précédent](04_demarrage_et_interruptions.md) | [Suivant](06_alimentation_et_piles.md)

Écriture : un bit par groupe de touches, 0 = groupe actif. Lecture : un bit par ligne, 0 = touche appuyée. Correspondance avec la carte : bits écrits 0 à 6 = `KEY_L9`, `KEY_C1` à `KEY_C6` (broches 24 à 30 du T6A43) ; bits lus 0 à 7 = `KEY_L1` à `KEY_L8` (broches 16 à 23).

- `0229h` : écrit le masque, attend 4 `NOP`, lit, remet `FFh`.
- `01EEh` : écrit `80h` (les 7 groupes à la fois). Si rien n'est appuyé, fin. Sinon balayage groupe par groupe avec le masque `FEh` décalé à gauche. Code de touche brut = (numéro du groupe - 1) x 8 + numéro du bit. Deux touches à la fois sont refusées.
- `01A1h` : anti-rebond sur 5 passages (`C002h`, `C004h`), répétition automatique pour les flèches et une autre touche (délai `46h` puis `0Eh` passages, compteur `C003h`). Le code retenu est rangé en `C000h` par `0238h`, avec le bit 3 de `(IY+0)`.
- La touche ON n'est pas dans la matrice : elle se lit sur le bit 3 du port 3 (0 = appuyée).

## La matrice

| Groupe écrit | Signal | `KEY_L1` | `KEY_L2` | `KEY_L3` | `KEY_L4` | `KEY_L5` | `KEY_L6` | `KEY_L7` | `KEY_L8` |
|---|---|---|---|---|---|---|---|---|---|
| bit 0 | `KEY_L9` | DOWN | LEFT | RIGHT | UP |  |  |  |  |
| bit 1 | `KEY_C1` | ENTER | + | - | x | / | ^ | CLEAR |  |
| bit 2 | `KEY_C2` | (-) | 3 | 6 | 9 | ) | TAN | CUSTOM |  |
| bit 3 | `KEY_C3` | . | 2 | 5 | 8 | ( | COS | PRGM | DEL |
| bit 4 | `KEY_C4` | 0 | 1 | 4 | 7 | EE | SIN | TABLE | x-VAR |
| bit 5 | `KEY_C5` |  | STO | , | x2 | LN | LOG | GRAPH | ALPHA |
| bit 6 | `KEY_C6` | F5 | F4 | F3 | F2 | F1 | 2nd | EXIT | MORE |

Cette table est tirée du relevé de la carte : chaque touche porte le texte de sérigraphie qui est à côté d'elle. Deux touches n'ont pas de texte sur la carte, ^ et le point décimal.

La touche ^ est sur `KEY_C1` et `KEY_L6`. Au ras de la touche, la piste `KEY_L6` du dessus rejoint une via qui descend vers son contact : la liaison a été vérifiée sur la carte. Le test point de 1,5 mm de `KEY_L6` est juste à côté, au dessous, entre ceux de `KEY_L5` et de `KEY_L7`. La touche ON est à part, entre la masse et la broche 15.

![Test du clavier de l'autotest](images/10_clavier.png)

*Le test du clavier de l'autotest ([chapitre 10](10_autotest.md)) affiche la position de la touche attendue, rangée puis colonne : 11 pour F1.*

## Du code de touche à l'action

Le balayage de la matrice donne un code brut. Le système le convertit ensuite en un code de touche qui tient compte de [2nd] et [ALPHA] : c'est ce code que rend l'appel `_getkey`, et que Texas Instruments nomme `kEnter`, `kSin`, `kCapA`...

Pour les codes `01h` à `88h`, une table de la page 0 dit ce que fait la touche. Elle commence en `07ECh` et compte un mot par code. La routine `032Eh` y lit le mot du code reçu.

| Mot lu | Effet |
|---|---|
| `FF00h` | aucun effet par cette table |
| `FFxxh` | la touche tape le caractère `xx` |
| autre valeur | adresse, en page 0, d'un enregistrement qui décrit l'action |

Un enregistrement commence par un octet dont les trois bits bas donnent le genre (`0361h`). Le genre 0 est un texte à insérer, terminé par un octet nul : `Ans`, `sin`, `ln`. Le genre 1 ouvre un écran ([chapitre 37](37_ecrans_et_editeurs.md)), le genre 2 un menu, le genre 4 saute à une routine. Ce sont les mêmes enregistrements que ceux des menus, décrits au [chapitre 26](26_menus.md).

Quand le bit 7 du premier octet est mis, les deux octets qui précèdent l'enregistrement donnent l'adresse d'un autre enregistrement, qui le remplace pendant l'édition d'un programme ou la réponse à `Input` : la routine `0559h` fait l'échange si le bit 0 de `(IY+9)` est mis, ce que font l'installation de l'éditeur de programmes (`06:583Ch`) et celle de l'écran de `Input` (`03:7CF0h`). Une adresse nulle laisse la touche sans effet. C'est ainsi que POLY, SIMULT et SOLVER tapent `poly`, `simult` et `Solver` dans un programme au lieu d'ouvrir leur écran, et que MODE s'ouvre par-dessus l'éditeur (écran `A1h`) au lieu de le fermer.

| Code | Nom | Effet | Code | Nom | Effet |
|---|---|---|---|---|---|
| `01h` | `kRight` |  | `02h` | `kLeft` |  |
| `03h` | `kUp` |  | `04h` | `kDown` |  |
| `05h` | `kColon` | caractère `:` | `06h` | `kEnter` | caractère `↵` |
| `07h` | `kExit` | routine `071Fh` | `08h` | `kClear` |  |
| `09h` | `kDel` |  | `0Ah` | `kIns` |  |
| `0Bh` | `kNext` | routine `3FA4h` | `0Ch` | `kAdd` | caractère `+` |
| `0Dh` | `kSub` | caractère `-` | `0Eh` | `kMul` | caractère `*` |
| `0Fh` | `kDiv` | caractère `/` | `10h` | `kExpon` | caractère `^` |
| `11h` | `kLParen` | caractère `(` | `12h` | `kRParen` | caractère `)` |
| `13h` | `kLBrack` | caractère `[` | `14h` | `kRBrack` | caractère `]` |
| `15h` | `kEqual` | caractère `=` | `16h` | `kStore` | caractère `→` |
| `17h` | `kRecall` |  | `18h` | `kComma` | caractère `,` |
| `19h` | `kAng` | caractère `∠` | `1Ah` | `kChs` | caractère `⁻` |
| `1Bh` | `kDecPnt` | caractère `.` | `1Ch` | `k0` | caractère `0` |
| `1Dh` | `k1` | caractère `1` | `1Eh` | `k2` | caractère `2` |
| `1Fh` | `k3` | caractère `3` | `20h` | `k4` | caractère `4` |
| `21h` | `k5` | caractère `5` | `22h` | `k6` | caractère `6` |
| `23h` | `k7` | caractère `7` | `24h` | `k8` | caractère `8` |
| `25h` | `k9` | caractère `9` | `26h` | `kEE` | caractère `ᴇ` |
| `27h` | `kSpace` | caractère `espace` | `28h` | `kCapA` | caractère `A` |
| `29h` | `kCapB` | caractère `B` | `2Ah` | `kCapC` | caractère `C` |
| `2Bh` | `kCapD` | caractère `D` | `2Ch` | `kCapE` | caractère `E` |
| `2Dh` | `kCapF` | caractère `F` | `2Eh` | `kCapG` | caractère `G` |
| `2Fh` | `kCapH` | caractère `H` | `30h` | `kCapI` | caractère `I` |
| `31h` | `kCapJ` | caractère `J` | `32h` | `kCapK` | caractère `K` |
| `33h` | `kCapL` | caractère `L` | `34h` | `kCapM` | caractère `M` |
| `35h` | `kCapN` | caractère `N` | `36h` | `kCapO` | caractère `O` |
| `37h` | `kCapP` | caractère `P` | `38h` | `kCapQ` | caractère `Q` |
| `39h` | `kCapR` | caractère `R` | `3Ah` | `kCapS` | caractère `S` |
| `3Bh` | `kCapT` | caractère `T` | `3Ch` | `kCapU` | caractère `U` |
| `3Dh` | `kCapV` | caractère `V` | `3Eh` | `kCapW` | caractère `W` |
| `3Fh` | `kCapX` | caractère `X` | `40h` | `kCapY` | caractère `Y` |
| `41h` | `kCapZ` | caractère `Z` | `42h` | `ka` | caractère `a` |
| `43h` | `kb` | caractère `b` | `44h` | `kc` | caractère `c` |
| `45h` | `kd` | caractère `d` | `46h` | `ke` | caractère `e` |
| `47h` | `kf` | caractère `f` | `48h` | `kg` | caractère `g` |
| `49h` | `kh` | caractère `h` | `4Ah` | `ki` | caractère `i` |
| `4Bh` | `kj` | caractère `j` | `4Ch` | `kk` | caractère `k` |
| `4Dh` | `kl` | caractère `l` | `4Eh` | `km` | caractère `m` |
| `4Fh` | `kn` | caractère `n` | `50h` | `ko` | caractère `o` |
| `51h` | `kp` | caractère `p` | `52h` | `kq` | caractère `q` |
| `53h` | `kr` | caractère `r` | `54h` | `ks` | caractère `s` |
| `55h` | `kt` | caractère `t` | `56h` | `ku` | caractère `u` |
| `57h` | `kv` | caractère `v` | `58h` | `kw` | caractère `w` |
| `59h` | `kx` | caractère `x` | `5Ah` | `ky` | caractère `y` |
| `5Bh` | `kz` | caractère `z` | `5Ch` | `kVarx` | texte `x` |
| `5Dh` | `kAns` | texte `Ans` | `5Eh` | `kPi` | caractère `π` |
| `5Fh` | `kInv` | caractère `⁻¹` | `60h` | `kSin` | texte `sin` |
| `61h` | `kASin` | texte `sin⁻¹` | `62h` | `kCos` | texte `cos` |
| `63h` | `kACos` | texte `cos⁻¹` | `64h` | `kTan` | texte `tan` |
| `65h` | `kATan` | texte `tan⁻¹` | `66h` | `kSquare` | caractère `²` |
| `67h` | `kSqrt` | caractère `√` | `68h` | `kLn` | texte `ln` |
| `69h` | `kExp` | texte `e^` | `6Ah` | `kLog` | texte `log` |
| `6Bh` | `kALog` | texte `₁₀^` | `6Ch` | `kMath` | menu `04h` ; dans un programme : menu `0Ah` |
| `6Dh` | `kCplx` | menu `16h` | `6Eh` | `kString` | menu `17h` |
| `6Fh` | `kTest` | menu `15h` | `70h` | `kConv` | menu `6Eh` |
| `71h` | `kChar` | menu `00h` | `72h` | `kBase` | menu `0Ch` |
| `73h` | `kCustom` | menu `7Bh` | `74h` | `kVars` | écran `96h` |
| `75h` | `kCatalog` | écran `96h` | `76h` | `kQuit` | routine `056Eh` |
| `77h` | `kLastEnt` |  | `78h` | `kLinkIO` | écran `1Bh` ; dans un programme : rien |
| `79h` | `kMem` | menu `6Bh` ; dans un programme : rien | `7Ah` | `kList` | menu `12h` ; dans un programme : menu `14h` |
| `7Bh` | `kVector` | menu `1Ch` ; dans un programme : menu `20h` | `7Ch` | `kConst` | menu `18h` ; dans un programme : menu `1Bh` |
| `7Dh` | `kMatrix` | menu `21h` ; dans un programme : menu `27h` | `7Eh` | `kPoly` | écran `02h` ; dans un programme : texte `poly` |
| `7Fh` | `kSimult` | écran `03h` ; dans un programme : texte `simult` | `80h` | `kStat` | menu `34h` ; dans un programme : menu `3Bh` |
| `81h` | `kGrMenu` | routine `3FAAh` ; dans un programme : menu `2Eh` | `82h` | `kMode` | écran `21h` ; dans un programme : écran `A1h` |
| `83h` | `kPrgm` | menu `28h` ; dans un programme : menu `2Ah` | `84h` | `kCalcu` | menu `0Bh` |
| `85h` | `kSolver` | écran `04h` ; dans un programme : texte `Solver` | `86h` | `kTable` | menu `7Eh` ; dans un programme : menu `7Fh` |
| `87h` | `kBOL` |  | `88h` | `kEOL` |  |

Les flèches, [CLEAR], [DEL] et [INS] n'ont pas d'effet par cette table : chaque écran les traite lui-même, par la première routine de son contexte (voir le [chapitre 24](24_contextes_erreurs_et_nombres.md) et le [chapitre 38](38_tampon_d_edition.md)).

Les touches F1 à F10 passent par une autre lecture (`0329h`) : leur mot est pris dans les tampons des deux rangées de menu, `C22Eh` et `C238h` ([chapitre 26](26_menus.md)).

## La fonction getKy

La routine `0238h`, qui range le code de balayage retenu en `C000h`, en garde aussi une copie en `C006h` quand il n'est pas nul. La fonction `getKy` du TI-BASIC passe par `_getky` (`08:7F06h`, relais `313Ah`) : elle lit `C006h`, remet la case à zéro, puis traduit le code par la table `08:7F21h`, un octet par code de balayage de `01h` à `38h`. Sans touche en attente, le résultat est 0. Le nombre obtenu est rangé dans OP1 (`17D4h`).

Ce nombre suit la disposition du clavier : les dizaines donnent la rangée, comptée depuis le haut, et les unités la colonne. Les touches F1 à F5 donnent 11 à 15 ; la flèche gauche 24, la flèche haut 25, la flèche droite 26, la flèche bas 34 ; ENTER 105. Les codes de balayage qui ne correspondent à aucune touche (`05h` à `08h`, `10h`, `18h` et `29h`) donnent 0.

La lecture ordinaire des touches ne touche pas à cette copie. Plusieurs routines y écrivent 0, par exemple `03:48F5h` : après elles, `getKy` ne voit plus une touche frappée plus tôt.

---
[Sommaire](README.md) | [Précédent](04_demarrage_et_interruptions.md) | [Suivant](06_alimentation_et_piles.md)
