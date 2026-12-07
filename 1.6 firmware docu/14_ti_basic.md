# 14. TI-BASIC : comment les programmes sont rangés

[Sommaire](README.md) | [Précédent](13_programmes_assembleur.md) | [Suivant](15_composants_et_pistes.md)

## Le principe

Un programme BASIC n'est pas gardé comme un texte. Chaque instruction, chaque fonction et chaque symbole est remplacé par un jeton d'un octet : `Disp` devient `E9h`, `If` devient `D8h`. L'interpréteur n'a ainsi jamais à relire des lettres pour reconnaître un mot, et les programmes prennent moins de place.

Quand on ouvre l'éditeur ou qu'on affiche une erreur, la ROM fait le chemin inverse : elle va chercher le nom de chaque jeton dans une table et le réécrit en clair.

## Les tables, dans la ROM

Tout est en page 7, de `6882h` à `7D64h` : 5347 octets de tables, décrites une par une dans la [carte de la ROM](21_carte_de_la_rom.md) et dans `asm/page_07.asm`.

| Adresse | Contenu |
|---|---|
| `6882h` | un octet de classe par jeton |
| `6981h` | l'adresse du nom de chaque jeton, rangée par code |
| `6B7Fh` | les mêmes adresses, rangées par ordre alphabétique des noms (180 noms) |
| `6CE7h` | les noms, chacun terminé par un octet nul |
| `7296h` à `74F7h` | les quatre mêmes tables pour les jetons de deux octets |
| `74F8h` à `779Ah` | longueurs, adresses, noms et index des 62 variables intégrées (`xMin`, `tStep`...) |
| `779Bh` | huit noms de résultats statistiques (`Med`, `Qrtl1`...) et leur index |
| `77D6h` | les codes rendus par l'analyseur de texte |
| `782Fh` | huit ensembles de caractères : chiffres binaires, octaux, décimaux, hexadécimaux, lettres... |
| `792Fh` | la table d'états de l'analyseur de texte, 539 entrées de 2 octets |

### L'octet de classe

La table `6882h` donne un octet par jeton. Son quartet bas est la longueur du nom affiché : c'est vrai pour 238 des 239 jetons nommés, le seul écart étant `►` (`3Eh`), noté 2 pour un nom d'un caractère. Les bits 6 et 7 séparent quatre familles : aucun des deux pour les signes et les opérateurs, le bit 6 seul pour les conversions `►Rec` à `►Frac`, le bit 7 seul pour des fonctions et des commandes dont le nom finit le plus souvent par un espace, comme `sin ` ou `If `, les deux pour des noms sans espace final, comme `max` ou `Radian`. La routine `62FAh` lit cet octet et rend la longueur dans A et le bit 7 dans la retenue ; pour un jeton de deux octets elle lit la table `7296h`.

Ces deux bits servent quand les jetons redeviennent du texte, pour l'édition ou pour compter les caractères d'une ligne (`07:6707h`, `07:6478h`). Le bit 1 de `(IY+19)` y note qu'une espace est due. Un jeton dont le bit 7 est mis fait d'abord écrire cette espace si elle est due (`07:67A8h`, `07:6490h` pour le compte) ; le drapeau est ensuite baissé, puis levé de nouveau si le bit 6 du jeton est mis (`07:63A8h`). Comme la routine rend le bit 7 dans la retenue et le bit 6 dans le signe (instruction `RL E`), l'appelant n'a qu'à tester `C` puis `M`. Les noms de variables suivent la même règle que les jetons qui ont les deux bits (`07:664Ch`) : deux noms qui se suivent, comme dans la multiplication implicite de A par B, redeviennent `A B` et non `AB`, qui serait relu comme un seul nom. Une commande comme `If `, dont le nom finit déjà par une espace, a le bit 7 seul : elle prend l'espace due avant elle, mais n'en demande pas après. La flèche des conversions, notée 2 pour un nom d'un caractère, s'écrit justement en deux caractères : une espace devant le premier nom d'unité, puis ► après lui ([chapitre 28](28_conversions_d_unites.md)).

### Du jeton au nom

La routine `671Ch` double le code, ajoute `697Fh` et lit à cet endroit l'adresse du nom. Pour un jeton de deux octets, c'est `72C9h` plus deux fois le second octet (`6728h`).

### Du nom au jeton

La routine `6178h` cherche le nom par dichotomie dans l'index alphabétique. Dans la table des noms, l'octet placé juste après la fin du nom est son code. Contrôle fait sur toute la table : les 180 noms de l'index et les 47 noms de deux octets portent bien, après eux, le code que donne la table d'adresses.

### Le texte tapé

La routine `601Fh` lit une ligne caractère par caractère en suivant la table d'états de `792Fh` : chaque entrée dit quoi faire selon le caractère lu (avancer, comparer, changer d'état, rendre un jeton). 

La table est un petit programme, exécuté par `601Fh` avec retour en arrière. Chaque instruction tient sur deux octets : l'opération dans les quatre bits bas, un argument signé dans les douze bits hauts.

| Opération | Instructions | Effet |
|---|---|---|
| 0, 3 | 1 | fin : rend le code retenu, lu dans la table `77D5h` au rang du résultat |
| 1 | 153 | alternative : garde la position de lecture et l'adresse située à argument octets plus loin, puis continue ; en cas d'échec, la lecture reprend à la position gardée et à cette adresse. Avec l'argument -1 : avance tant que le caractère lu est dans le dernier ensemble testé |
| 2 | 14 | saut de argument octets |
| 4 | 89 | succès : si la lecture est allée plus loin que tout succès précédent, retient le résultat donné en argument et la position, puis revient à la dernière alternative |
| 5 | 227 | le caractère suivant doit valoir l'argument ; sinon échec |
| 6 | 32 | le caractère suivant doit appartenir à l'ensemble de caractères numéro argument (`782Fh` + 32 × argument) ; sinon échec |
| 7 | 22 | les comparaisons suivantes acceptent une minuscule pour la majuscule attendue, jusqu'à la prochaine alternative |
| 8 et plus | 1 | passe un caractère, quel qu'il soit |

Le texte tapé est donc essayé contre tous les motifs, et c'est la lecture la plus longue qui l'emporte. Le début de la table reconnaît par exemple un nombre binaire : des chiffres de l'ensemble 0, puis le suffixe `ᵇ`, avec le résultat 1. Dans `asm/page_07.asm`, chaque instruction de la table est traduite en clair.


Les tables ci-dessous sont lues par la table d'adresses de la ROM, code par code.

Dans les noms, les caractères propres à la TI-86 sont écrits avec le signe qui leur ressemble le plus : `►` pour la flèche de conversion, `→` pour la mise en mémoire, `⁻¹` pour l'inverse, `ᴇ` pour l'exposant.

## Jetons d'un octet

| Code | Nom | Code | Nom | Code | Nom | Code | Nom |
|---|---|---|---|---|---|---|---|
| `01h` | `►Rec` | `02h` | `►Pol` | `03h` | `►Cyl` | `04h` | `►Sph` |
| `05h` | `►DMS` | `06h` | `►Bin` | `07h` | `►Hex` | `08h` | `►Oct` |
| `09h` | `►Dec` | `0Ah` | `►Frac` | `0Bh` | `→` | `0Ch` | `[` |
| `0Dh` | `]` | `0Eh` | `{` | `0Fh` | `}` | `10h` | `(` |
| `11h` | `)` | `12h` | `round` | `13h` | `max` | `14h` | `min` |
| `15h` | `mod` | `16h` | `cross` | `17h` | `dot` | `18h` | `aug` |
| `19h` | `rSwap` | `1Ah` | `rAdd` | `1Bh` | `multR` | `1Ch` | `mRAdd` |
| `1Dh` | `sub` | `1Eh` | `lcm` | `1Fh` | `gcd` | `20h` | `simult` |
| `21h` | `inter` | `22h` | `pEval` | `23h` | `randM` | `24h` | `seq` |
| `25h` | `evalF` | `26h` | `fnInt` | `27h` | `arc` | `28h` | `fMin` |
| `29h` | `fMax` | `2Ah` | `der1` | `2Bh` | `der2` | `2Ch` | `nDer` |
| `2Eh` | `∠` | `2Fh` | `,` | `30h` | `or` | `31h` | `xor` |
| `3Eh` | `►` | `3Fh` | `=` | `40h` | `and` | `41h` | `rand` |
| `42h` | `π` | `43h` | `getKy` | `45h` | `%` | `46h` | `!` |
| `47h` | `ʳ` | `48h` | `°` | `49h` | `⁻¹` | `4Ah` | `²` |
| `4Bh` | `ᵀ` | `4Ch` | `Menu` | `4Dh` | `P2Reg` | `4Eh` | `P3Reg` |
| `4Fh` | `P4Reg` | `50h` | `==` | `51h` | `<` | `52h` | `>` |
| `53h` | `≤` | `54h` | `≥` | `55h` | `≠` | `56h` | `Radian` |
| `57h` | `Degree` | `58h` | `Normal` | `59h` | `Sci` | `5Ah` | `Eng` |
| `5Bh` | `Float` | `5Ch` | `Fix` | `5Dh` | `RectV` | `5Eh` | `CylV` |
| `5Fh` | `SphereV` | `60h` | `+` | `61h` | `-` | `62h` | `Func` |
| `63h` | `Param` | `64h` | `Pol` | `65h` | `DifEq` | `66h` | `Bin` |
| `67h` | `Oct` | `68h` | `Dec` | `69h` | `Hex` | `6Ah` | `RectC` |
| `6Bh` | `PolarC` | `6Ch` | `dxDer1` | `6Dh` | `dxNDer` | `6Eh` | `:` |
| `6Fh` | `↵` | `70h` | `*` | `71h` | `/` | `72h` | `SeqG` |
| `73h` | `SimulG` | `74h` | `PolarGC` | `75h` | `RectGC` | `76h` | `CoordOn` |
| `77h` | `CoordOff` | `78h` | `DrawLine` | `79h` | `DrawDot` | `7Ah` | `AxesOn` |
| `7Bh` | `AxesOff` | `7Ch` | `GridOn` | `7Dh` | `GridOff` | `7Eh` | `LabelOn` |
| `7Fh` | `LabelOff` | `80h` | `nPr` | `81h` | `nCr` | `82h` | `Trace` |
| `83h` | `ClDrw` | `84h` | `ZStd` | `85h` | `ZTrig` | `86h` | `ZFit` |
| `87h` | `ZIn` | `88h` | `ZOut` | `89h` | `ZSqr` | `8Ah` | `ZInt` |
| `8Bh` | `ZPrev` | `8Ch` | `ZDecm` | `8Dh` | `ZRcl` | `8Fh` | `DrawF` |
| `90h` | `FnOn` | `91h` | `FnOff` | `92h` | `StPic` | `93h` | `RcPic` |
| `94h` | `StGDB` | `95h` | `RcGDB` | `96h` | `Line` | `97h` | `Vert` |
| `98h` | `PtOn` | `99h` | `PtOff` | `9Ah` | `PtChg` | `9Bh` | `Shade` |
| `9Ch` | `Circl` | `9Dh` | `Axes` | `9Eh` | `TanLn` | `9Fh` | `DrInv` |
| `A0h` | `√` | `A1h` | `⁻` | `A2h` | `abs` | `A3h` | `iPart` |
| `A4h` | `fPart` | `A5h` | `int` | `A6h` | `ln` | `A7h` | `e^` |
| `A8h` | `log` | `A9h` | `₁₀^` | `AAh` | `sin` | `ABh` | `sin⁻¹` |
| `ACh` | `cos` | `ADh` | `cos⁻¹` | `AEh` | `tan` | `AFh` | `tan⁻¹` |
| `B0h` | `sinh` | `B1h` | `sinh⁻¹` | `B2h` | `cosh` | `B3h` | `cosh⁻¹` |
| `B4h` | `tanh` | `B5h` | `tanh⁻¹` | `B6h` | `sign` | `B7h` | `det` |
| `B8h` | `ident` | `B9h` | `unitV` | `BAh` | `norm` | `BBh` | `rnorm` |
| `BCh` | `cnorm` | `BDh` | `ref` | `BEh` | `rref` | `BFh` | `dim` |
| `C0h` | `dimL` | `C1h` | `sum` | `C2h` | `prod` | `C3h` | `sortA` |
| `C4h` | `sortD` | `C5h` | `li►vc` | `C6h` | `vc►li` | `C7h` | `lngth` |
| `C8h` | `conj` | `C9h` | `real` | `CAh` | `imag` | `CBh` | `angle` |
| `CCh` | `not` | `CDh` | `rotR` | `CEh` | `rotL` | `CFh` | `shftR` |
| `D0h` | `shftL` | `D1h` | `eigVl` | `D2h` | `eigVc` | `D3h` | `cond` |
| `D4h` | `poly` | `D5h` | `fcstx` | `D6h` | `fcsty` | `D7h` | `eval` |
| `D8h` | `If` | `D9h` | `Then` | `DAh` | `Else` | `DBh` | `While` |
| `DCh` | `Repeat` | `DDh` | `For` | `DEh` | `End` | `DFh` | `Return` |
| `E0h` | `Lbl` | `E1h` | `Goto` | `E2h` | `Pause` | `E3h` | `Stop` |
| `E4h` | `IS>` | `E5h` | `DS<` | `E6h` | `Input` | `E7h` | `Prompt` |
| `E8h` | `InpSt` | `E9h` | `Disp` | `EAh` | `DispG` | `EBh` | `Outpt` |
| `ECh` | `ClLCD` | `EDh` | `Eq►St` | `EEh` | `St►Eq` | `EFh` | `Fill` |
| `F0h` | `^` | `F1h` | `ˣ√` | `F2h` | `Solver` | `F3h` | `OneVar` |
| `F4h` | `LinR` | `F5h` | `ExpR` | `F6h` | `LnR` | `F7h` | `PwrR` |
| `F8h` | `ShwSt` | `F9h` | `Hist` | `FAh` | `xyline` | `FBh` | `Scatter` |
| `FCh` | `Sortx` | `FDh` | `Sorty` | `FEh` | `LU` |  |  |

Les codes absents de cette table ne sont pas des mots : ils annoncent une valeur écrite à la suite.

| Code | Ce qui suit | Sens | Preuve |
|---|---|---|---|
| `2Dh` | des caractères, puis un octet nul | chaîne entre guillemets | `Disp "HI"` devient `E9 2D 48 49 00` ; routine `6318h` |
| `32h` | un octet de longueur, puis le nom | nom d'une variable du graphe ou des équations : `x`, `y`, `t`, `r`, `θ`, `Q1` à `Q9`, `QI1` à `QI9`, `eqn`, `exp` | équation `y1` de Texas Instruments : `32 01 78` se lit `x` |
| `33h` à `3Ah` | 1 à 8 caractères (le code moins `32h`) | nom de variable, longueur dans le code | équation `eqn` : `34 56 31` se lit `V1` |
| `3Bh`, `3Ch` | un octet de longueur, puis des caractères | `3Bh` : nom d'une équation, `y1` à `y99`, `xt1` à `xt99`, `yt1` à `yt99`, `r1` à `r99`, `Q'1` à `Q'9` ; `3Ch` : nom d'un résultat, statistique pour la plupart, comme `x̄`, `corr`, `Ans` ou `tolMet` ([chapitre 33](33_statistiques.md)) | routine `636Ah`, et `03:60A8h` pour `3Ch` ; un programme converti par la calculatrice donne `3B 02 79 31` pour `y1` |
| `3Dh` | un octet | variable intégrée, numéro dans la table de `7536h` | routine `6667h` |
| `44h` | des chiffres en clair, puis un octet nul | nombre | équation `y2` : `44 36 00` se lit `6` |
| `8Eh` | un second octet | jeton de deux octets | routine `6728h` |
| `FFh` | des caractères, puis un octet nul | texte que la conversion n'a pas su traduire, gardé tel quel jusqu'à la fin de l'instruction ; son exécution lève l'erreur SYNTAX | `#ab cd` devient `FF 23 61 62 20 63 64 00` ; routine `639Fh` |

`Lbl` (`E0h`) est suivi du nom de l'étiquette et d'un octet nul. `Goto` (`E1h`) est suivi de deux octets, puis du nom de l'étiquette (routine `6389h`). Les deux octets gardent l'emplacement de l'étiquette, poids fort en tête : c'est la distance entre le début du programme, après ses deux octets de taille, et l'octet nul qui termine le nom de l'étiquette. La conversion en jetons les met à zéro. À sa première exécution, `Goto` (`03:497Bh`) cherche l'étiquette instruction par instruction depuis le début du programme (`03:49AEh`), puis écrit sa distance à cet endroit (`03:49F1h`) ; les fois suivantes, il saute directement. Une étiquette introuvable lève l'erreur LABEL (`03:49B9h`). Dans le programme `Goto CD:Disp 1:Disp 22:Lbl CD:Disp 3`, le saut devient `E1 00 15 43 44 00` après un passage : l'octet nul de `Lbl CD` est à la distance 15h, soit 21. Un `Goto` jamais exécuté garde `00 00`.

## Jetons de deux octets : `8Eh`, puis

| Code | Nom | Code | Nom | Code | Nom | Code | Nom |
|---|---|---|---|---|---|---|---|
| `00h` | `PxOn` | `01h` | `PxOff` | `02h` | `PxChg` | `03h` | `Get` |
| `04h` | `Send` | `05h` | `SinR` | `06h` | `LgstR` | `07h` | `TwoVar` |
| `08h` | `GrStl` | `09h` | `DrEqu` | `0Ah` | `LCust` | `0Bh` | `Form` |
| `0Ch` | `Select` | `0Dh` | `PlOn` | `0Eh` | `PlOff` | `0Fh` | `ClrEnt` |
| `10h` | `StReg` | `11h` | `IAsk` | `12h` | `IAuto` | `13h` | `Text` |
| `14h` | `Horiz` | `15h` | `DispT` | `16h` | `ClTbl` | `17h` | `DelVar` |
| `18h` | `Box` | `19h` | `MBox` | `1Ah` | `ClrLsts` | `1Bh` | `FldOff` |
| `1Ch` | `DirFld` | `1Dh` | `SlpFld` | `1Eh` | `SetLEdit` | `1Fh` | `Plot1` |
| `20h` | `Plot2` | `21h` | `Plot3` | `22h` | `RK` | `23h` | `Euler` |
| `24h` | `ZData` | `25h` | `Asm` | `26h` | `AsmComp` | `27h` | `AsmPrgm` |
| `28h` | sans nom | `29h` | sans nom | `2Ah` | `PxTest` | `2Bh` | `randInt` |
| `2Ch` | `randBin` | `2Dh` | `randNorm` | `2Eh` | `median` | `2Fh` | `cSum` |
| `30h` | `cSum` | `31h` | `Deltalst` | `32h` | sans nom | `33h` | `PrtScrn` |

`8Eh 27h` est `AsmPrgm` : la suite du programme est alors du texte hexadécimal terminé par un octet nul (`6358h`). `8Eh 28h` n'a pas de nom affichable : c'est la marque d'un programme assembleur déjà compilé. `8Eh 29h` et `8Eh 32h` sont dans le même cas ; le premier marque un programme BASIC qui s'exécute mais que l'éditeur refuse ([chapitre 40](40_programmes_et_applications.md)).

## Variables intégrées : `3Dh`, puis

| Code | Nom | Code | Nom | Code | Nom | Code | Nom | Code | Nom | Code | Nom |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `00h` | `zxScl` | `01h` | `zyScl` | `02h` | `xScl` | `03h` | `yScl` | `04h` | `xMin` | `05h` | `xMax` |
| `06h` | `yMin` | `07h` | `yMax` | `08h` | `tMin` | `09h` | `tMax` | `0Ah` | `tStep` | `0Bh` | `θStep` |
| `0Ch` | `ztStep` | `0Dh` | `zθStep` | `0Eh` | `tPlot` | `0Fh` | `θMin` | `10h` | `θMax` | `11h` | `zxMin` |
| `12h` | `zxMax` | `13h` | `zyMin` | `14h` | `zyMax` | `15h` | `ztPlot` | `16h` | `zθMin` | `17h` | `zθMax` |
| `18h` | `ztMin` | `19h` | `ztMax` | `1Ah` | `lower` | `1Bh` | `upper` | `1Ch` | `Δx` | `1Dh` | `Δy` |
| `1Eh` | `xFact` | `1Fh` | `yFact` | `20h` | `difTol` | `21h` | `tol` | `22h` | `δ` | `23h` | `Na` |
| `24h` | `k` | `25h` | `Cc` | `26h` | `ec` | `27h` | `Rc` | `28h` | `Gc` | `29h` | `g` |
| `2Ah` | `Me` | `2Bh` | `Mp` | `2Ch` | `Mn` | `2Dh` | `μ0` | `2Eh` | `ε0` | `2Fh` | `h` |
| `30h` | `c` | `31h` | `u` | `32h` | `e` | `33h` | `xStat` | `34h` | `yStat` | `35h` | `fStat` |
| `36h` | `TblStart` | `37h` | `ΔTbl` | `38h` | `fldRes` | `39h` | `EStep` | `3Ah` | `dTime` | `3Bh` | `xRes` |
| `3Ch` | `zxRes` | `3Dh` | `FldPic` |  |  |  |  |  |  |  |  |

## Vérification sur des fichiers de Texas Instruments

Les équations fournies avec le programme de démonstration de la TI-86 sont rangées sous forme de jetons. Décodées avec les tables ci-dessus, elles donnent des formules correctes :

| Variable | Octets | Lecture |
|---|---|---|
| `y1` | `AA 32 01 78` | `sin x` |
| `y2` | `44 36 00 AC 32 01 78` | `6 cos x` |
| `Q'1` | `32 02 51 32` | `Q2` |
| `Q'2` | `A1 32 02 51 31` | `⁻Q1` |
| `eqn` | `34 56 31 3F 33 56 70 10 34 52 31 71 10 34 52 31 60 34 52 32 11 11` | `V1=V*(R1/(R1+R2))` |

Le troisième programme de cette démonstration, `REMOVE`, est du texte : `AsmPrgm` suivi de `97FD7723FD7724C9`. Désassemblé, cela met A à zéro, puis l'écrit dans `(IY+23h)` et `(IY+24h)` et revient. Ces deux octets de drapeaux sont ceux qui autorisent les routines utilisateur et les programmes au nom réservé du [chapitre 17](17_extensions_et_programmes_officiels.md) : le programme les coupe tous d'un coup.

## Organisation des codes

- Les structures de contrôle occupent un bloc continu : `If` (`D8h`), `Then`, `Else`, `While`, `Repeat`, `For`, `End`, `Return`, `Lbl`, `Goto`, `Pause`, `Stop`, puis `IS>` et `DS<`.
- Les entrées et sorties suivent : `Input`, `Prompt`, `InpSt`, `Disp`, `DispG`, `Outpt`, `ClLCD`.
- Les commandes de graphique, de statistiques et de zoom ont chacune leur jeton.
- Le jeton `3Eh` (`►`) est suivi de deux noms d'unités : voir le [chapitre 28](28_conversions_d_unites.md).

## Voir aussi

La boucle de l'interpréteur et la routine de chaque commande sont au [chapitre 25](25_interpreteur_et_fonctions_numerotees.md), avec l'évaluation des expressions. La conversion du texte en jetons, mot par mot, est au [chapitre 40](40_programmes_et_applications.md).

---
[Sommaire](README.md) | [Précédent](13_programmes_assembleur.md) | [Suivant](15_composants_et_pistes.md)
