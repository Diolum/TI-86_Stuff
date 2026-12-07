# 25. L'interpréteur et les fonctions numérotées

[Sommaire](README.md) | [Précédent](24_contextes_erreurs_et_nombres.md) | [Suivant](26_menus.md)

L'interpréteur du TI-BASIC occupe la page 03h. Il lit le programme jeton par jeton, trie chaque jeton d'après son code et saute à la routine qui l'exécute. Les tables de sauts donnent l'adresse de la routine de chaque commande.

## Lecture du programme

La position courante dans le programme est une adresse sur trois octets, rangée en `CE1Bh` (octet de poids fort) et `CE1Ch` (routine `7BB0h`). La routine `76CAh` lit le jeton à cette position. Elle compare d'abord la position à l'adresse de fin, rangée en `CE1Eh` et `CE1Fh`, et rend 0 une fois la fin dépassée. La routine `76BFh` avance d'un octet puis lit de la même façon.

Une instruction se termine sur un octet nul ou sur le jeton `6Fh`, la fin de ligne (test en `7789h`). Le jeton `6Eh`, le deux-points, sépare deux instructions sur la même ligne.

### Lire sans avancer

La routine `76E2h` (fonction 06h) lit l'octet qui suit la position courante sans la déplacer : elle rend le jeton dans A et son adresse dans B:DE. La position ne change que par un appel à `5A6Eh`, qui range B:DE en `CE1Bh` et `CE1Ch`. Ce découpage permet de regarder le jeton suivant, puis de décider s'il appartient à ce qui est en cours de lecture. `7783h` lit ainsi le jeton suivant et rend l'indicateur Z sur un deux-points, une fin de ligne ou la fin du programme.

### Délimiter une instruction ou un argument

Plusieurs commandes mesurent un morceau du programme avant de l'exécuter. Trois routines font cette mesure avec les mêmes règles. Les données écrites en clair sont sautées d'un bloc, pour qu'aucun de leurs octets ne soit pris pour un jeton : les nombres (`44h`), les chaînes (`2Dh`), le nom d'étiquette de `Lbl` (`E0h`) et celui de `Goto` (`E1h`, avec ses deux octets de tête), le jeton `FFh`, tous jusqu'à l'octet nul ; puis les noms de variables (`32h` à `3Dh`), dont la longueur est donnée par le jeton ou par l'octet qui le suit ([chapitre 14](14_ti_basic.md)).

| Routine | Fonction | Fin cherchée |
|---|---|---|
| `421Dh` | `00h` | la fin de l'instruction, où la position est laissée. Le jeton de deux octets `8Eh 29h` arrête aussi la recherche |
| `7828h` | `09h` | la fin de l'expression : fin de l'instruction, ou parenthèse fermante qui n'a pas de parenthèse ouvrante dans l'expression. Les parenthèses, crochets et accolades sont comptés à part. Un signe `=` (`3Fh`) rencontré en chemin donne l'erreur SYNTAX |
| `782Ch` | `12h` | la fin d'un argument : les mêmes arrêts, plus une virgule ou un `∠` placés hors de toute parenthèse, crochet ou accolade. Le signe `=` y est admis |

`7828h` et `782Ch` laissent la position où elle était. Elles rendent l'adresse du jeton d'arrêt dans B:DE, ce jeton dans A, et la retenue quand c'est la fin de l'instruction qui a arrêté la recherche.

### Les expressions mises de côté

Une condition ou un argument qui sera évalué plus tard est recopié hors du programme. La fonction 03h (`7620h`) crée pour cela une équation temporaire, dont le nom est `$` suivi d'un compteur sur deux octets ([chapitre 27](27_variables.md)). L'équation reçoit d'abord le nom du programme en cours, gardé en `CE0Fh` (un octet de longueur puis les lettres), puis les octets de l'expression, recopiés depuis le programme. Le nom de l'équation revient dans OP1.

`If`, `While` et `Repeat` commencent de la même façon. La fonction 04h (`7675h`) mesure la condition jusqu'à la fin de l'instruction et en rend la longueur ; une condition vide donne l'erreur ARGUMENT. La fonction 03h la recopie ensuite. Pour l'instruction `If 2>1` d'un programme nommé `TI`, l'équation reçoit 02h, `T`, `I`, puis les 7 octets de `2>1`, chaque nombre écrit en clair entre `44h` et un octet nul.

Pour un argument, la recherche passe par `782Ch`, puis par la fonction 01h (`7607h`) : la lecture est replacée sur le jeton d'arrêt, et la fonction 02h (`7616h`) vérifie l'argument avant de le confier à la fonction 03h. Un argument vide donne l'erreur SYNTAX. L'entrée `7604h` exige une suite après l'argument : si la fin de l'instruction arrive à sa place, l'erreur est ARGUMENT. L'entrée `75FEh` accepte un dernier argument. `Disp` mesure d'abord toute sa liste par `7828h`, puis met son argument de côté par `75FEh` (`4873h`).

## Tri des jetons

Juste avant d'entrer dans l'interpréteur, en `5850h`, la ROM appelle le programme d'extension `PARSE` s'il est installé (voir le [chapitre 17](17_extensions_et_programmes_officiels.md)). L'interpréteur commence en `5860h` et tourne dans la boucle de `5886h`. Cette boucle lit un jeton et le compare à une suite de bornes, de `58A0h` à `5933h`.

| Code | Jetons | Suite en | Nature |
|---|---|---|---|
| `00h`, `6Fh` | fin de programme, fin de ligne | `687Bh` | fin de l'instruction |
| `01h` à `0Ah` | `►Rec` à `►Frac` | `74FEh` | conversions |
| `0Bh` | `→` | `694Dh` | mise en mémoire |
| `0Ch`, `0Dh` | `[`, `]` | `5CE0h`, `5D31h` | crochets |
| `0Eh`, `0Fh` | `{`, `}` | `5D42h`, `5D56h` | accolades |
| `10h`, `11h` | `(`, `)` | `6963h`, `695Ah` | parenthèses |
| `12h` à `2Ch` | `round` à `nDer` | `6907h` | fonction mise en attente |
| `2Dh` | texte | `5C99h` | chaîne |
| `2Eh` à `31h` | `∠`, `,`, `or`, `xor` | `695Ah` | opérateur |
| `32h` à `3Dh` | noms de variables | `5D9Ch` | variable |
| `3Eh` | `►` | `68B5h` |  |
| `3Fh` | `=` | `6981h` |  |
| `40h` | `and` | `695Ah` | opérateur |
| `41h` à `43h` | `rand`, `π`, `getKy` | `5AD6h` | valeur sans argument |
| `44h` | nombre | `5A79h` | nombre écrit en clair |
| `45h` à `4Bh` | `%`, `!`, `ʳ`, `°`, `⁻¹`, `²`, `ᵀ` | `68F0h` | opérateur placé après son argument |
| `4Ch` | `Menu` | `7488h` |  |
| `4Dh` à `4Fh` | `P2Reg`, `P3Reg`, `P4Reg` | `7490h` | commande, table `4000h` |
| `50h` à `55h` | `==`, `<`, `>`, `≤`, `≥`, `≠` | `695Ah` | comparaison |
| `56h` à `5Fh` | `Radian` à `SphereV` | `74CAh` | réglage de mode |
| `60h`, `61h` | `+`, `-` | `695Ah` | opérateur |
| `62h` à `6Dh` | `Func` à `dxNDer` | `74C8h` | réglage de mode |
| `6Eh` | `:` | `6875h` | séparateur d'instructions |
| `70h`, `71h` | `*`, `/` | `695Ah` | opérateur |
| `72h` à `7Fh` | `SeqG` à `LabelOff` | `74C1h` | réglage de mode |
| `80h`, `81h` | `nPr`, `nCr` | `695Ah` |  |
| `82h` à `9Fh` | `Trace` à `DrInv` | `74A4h` | commande graphique, table `4960h` ; `8Eh` annonce un jeton de deux octets |
| `A0h` à `D7h` | `√` à `eval` | `69B5h` | fonction à un argument, mise en attente |
| `D8h` à `EFh` | `If` à `Fill` | `7496h` | commande, table `4000h` |
| `F0h`, `F1h` | `^`, `ˣ√` | `695Ah` | opérateur |
| `F2h` à `FEh` | `Solver` à `LU` | `7494h` | commande, table `4000h` |
| `FFh` |  | `0EA4h` | erreur |

Après chaque jeton, l'exécution revient en `695Dh`, puis à la boucle.

## Le répartiteur des commandes

Les commandes passent par la routine `74DBh`, qui reçoit dans HL l'adresse d'une table et dans A un indice.

1. Si le bit 5 de `(IY+24h)` est levé, elle appelle par le relais `31A0h` la routine `5A1Ah` de la page 0Dh, qui cherche le programme d'extension `CMDTOK`. Si ce programme traite la commande, la routine de la ROM n'est pas appelée.
2. Sinon elle lit dans la table l'adresse rangée à l'indice donné (`0033h`) et y saute, avec dans A le contenu de `CE21h` (`76BBh`).

L'indice dépend de la plage du jeton.

| Jetons | Table | Indice |
|---|---|---|
| `D8h` à `EFh` | `4000h` | code moins `D8h` |
| `F2h` à `FEh` | `4000h` | code moins `DAh` |
| `4Dh` à `4Fh` | `4000h` | code moins `28h` |
| `8Eh 00h` à `8Eh 26h` | `4000h` | second octet plus `28h` |
| `82h` à `9Fh` | `4960h` | code du jeton ; la première case utile est donc en `4A64h` |

Les réglages de mode suivent un autre chemin : la page 03h ramène leur code à un indice de `56h` à `79h`, puis le relais `319Ah` appelle la routine `5E34h` de la page 0Ah, qui saute par la table `5D97h`.

## Routine de chaque commande

Adresses en page 03h.

| Commande | Routine | Commande | Routine | Commande | Routine |
|---|---|---|---|---|---|
| `If` | `4297h` | `Then` | `4944h` | `Else` | `431Ah` |
| `While` | `42C6h` | `Repeat` | `42D3h` | `For` | `42E0h` |
| `End` | `42FEh` | `Return` | `431Eh` | `Lbl` | `496Eh` |
| `Goto` | `497Bh` | `Pause` | `4947h` | `Stop` | `432Eh` |
| `IS>` | `435Bh` | `DS<` | `435Eh` | `Input` | `4724h` |
| `Prompt` | `4820h` | `InpSt` | `471Bh` | `Disp` | `4860h` |
| `DispG` | `4A06h` | `Outpt` | `4A0Fh` | `ClLCD` | `4967h` |
| `Eq►St` | `43D7h` | `St►Eq` | `4451h` | `Fill` | `4B73h` |
| `Solver` | `44C1h` | `OneVar` | `45D5h` | `LinR` | `44F1h` |
| `ExpR` | `44F6h` | `LnR` | `44FBh` | `PwrR` | `4500h` |
| `ShwSt` | `44D2h` | `Hist` | `4652h` | `xyline` | `469Bh` |
| `Scatter` | `46A2h` | `Sortx` | `46A9h` | `Sorty` | `46B0h` |
| `LU` | `46C4h` | `P2Reg` | `4505h` | `P3Reg` | `450Ah` |
| `P4Reg` | `450Fh` | `PxOn` | `4BC4h` | `PxOff` | `4BC8h` |
| `PxChg` | `4BCCh` | `Get` | `540Ch` | `Send` | `4A5Fh` |
| `SinR` | `44DEh` | `LgstR` | `44E5h` | `TwoVar` | `44ECh` |
| `GrStl` | `41B5h` | `DrEqu` | `4BFDh` | `LCust` | `4102h` |
| `Form` | `412Dh` | `Select` | `4D32h` | `PlOn` | `4B30h` |
| `PlOff` | `4B50h` | `ClrEnt` | `4186h` | `StReg` | `410Bh` |
| `IAsk` | `4118h` | `IAuto` | `4124h` | `Text` | `41B0h` |
| `Horiz` | `41ACh` | `DispT` | `4890h` | `ClTbl` | `41B9h` |
| `DelVar` | `4198h` | `Box` | `468Dh` | `MBox` | `4694h` |
| `ClrLsts` | `4114h` | `FldOff` | `40DDh` | `DirFld` | `40FAh` |
| `SlpFld` | `40FEh` | `SetLEdit` | `4CD4h` | `Plot1` | `4DDDh` |
| `Plot2` | `4DD3h` | `Plot3` | `4DD8h` | `RK` | `40C1h` |
| `Euler` | `40CFh` | `ZData` | `4AF8h` | `Asm` | `40A2h` |
| `AsmComp` | `409Eh` |  |  |  |  |

### Commandes graphiques

Adresses en page 03h.

| Commande | Routine | Commande | Routine | Commande | Routine |
|---|---|---|---|---|---|
| `Trace` | `4DE6h` | `ClDrw` | `4AB5h` | `ZStd` | `4B00h` |
| `ZTrig` | `4B12h` | `ZFit` | `4B17h` | `ZIn` | `4AD2h` |
| `ZOut` | `4ADBh` | `ZSqr` | `4B1Ch` | `ZInt` | `4AF0h` |
| `ZPrev` | `4B21h` | `ZDecm` | `4B26h` | `ZRcl` | `4B2Bh` |
| `DrawF` | `4C29h` | `FnOn` | `4B5Bh` | `FnOff` | `4B68h` |
| `StPic` | `4AA0h` | `RcPic` | `4AA6h` | `StGDB` | `4AABh` |
| `RcGDB` | `4AB0h` | `Line` | `4BB2h` | `Vert` | `4BBAh` |
| `PtOn` | `4B98h` | `PtOff` | `4B9Ch` | `PtChg` | `4BA0h` |
| `Shade` | `4BE5h` | `Circl` | `4BB6h` | `Axes` | `4C53h` |
| `TanLn` | `4BD0h` | `DrInv` | `4C43h` |  |  |

### Réglages de mode

Adresses en page 0Ah.

| Commande | Routine | Commande | Routine | Commande | Routine |
|---|---|---|---|---|---|
| `Radian` | `5EBFh` | `Degree` | `5ECAh` | `Normal` | `5E8Bh` |
| `Sci` | `5E94h` | `Eng` | `5E9Ah` | `Float` | `5EA3h` |
| `RectV` | `5F03h` | `CylV` | `5F0Ch` | `SphereV` | `5F12h` |
| `Func` | `5F25h` | `Param` | `5F29h` | `Pol` | `5F2Dh` |
| `DifEq` | `5F31h` | `Bin` | `5EFAh` | `Oct` | `5EEFh` |
| `Dec` | `5EE8h` | `Hex` | `5ED5h` | `RectC` | `5F20h` |
| `PolarC` | `5F1Bh` | `dxDer1` | `5EA9h` | `dxNDer` | `5EB4h` |
| `SeqG` | `5F4Dh` | `SimulG` | `5F5Bh` | `PolarGC` | `5F35h` |
| `RectGC` | `5F3Eh` | `CoordOn` | `5F43h` | `CoordOff` | `5F48h` |
| `DrawLine` | `5F66h` | `DrawDot` | `5F7Ah` | `AxesOn` | `5F85h` |
| `AxesOff` | `5F8Ch` | `GridOn` | `5F93h` | `GridOff` | `5F9Ah` |
| `LabelOn` | `5FA1h` | `LabelOff` | `5FA6h` |  |  |

## Expressions

Une expression est calculée au fil de la lecture, avec deux piles et un drapeau.

### Les deux piles et le drapeau

- La pile des valeurs reçoit les résultats intermédiaires. `RST 18h` (`2292h`) y range le contenu d'OP1. Son sommet est en `D28Dh`.
- La pile des opérateurs reçoit les jetons en attente. Son sommet est en `D291h` et un octet nul en marque le fond. `217Ah` y empile A, `2144h` y empile B puis C, `218Fh` en retire le sommet, `76EAh` le lit sans le retirer.
- Le bit 0 de `(IY+7)` indique qu'une valeur est présente dans OP1. La routine `000Bh` le teste.

Les deux piles occupent la même zone de RAM et avancent l'une vers l'autre : celle des valeurs monte, celle des opérateurs descend. Avant chaque ajout, `2156h` vérifie qu'il reste assez de place entre les deux sommets ; sinon l'erreur 15, « MEMORY », est levée.

Ce drapeau règle deux cas. Un opérateur qui arrive sans valeur devant lui donne l'erreur 7, « SYNTAX ». Une parenthèse ouvrante ou une fonction qui arrive alors qu'une valeur est présente déclenche une multiplication sous-entendue : la routine `6A12h` fait d'abord passer l'opérateur `70h` (`*`).

### La priorité est dans le code du jeton

La routine `6A18h` reçoit chaque opérateur. Elle ne garde que le quartet haut de son code (`AND F0h`, en `6A25h`) : c'est son niveau de priorité. Les codes des jetons ont été choisis pour cela.

| Niveau | Jetons | Opérateurs |
|---|---|---|
| `30h` | `30h`, `31h` | `or`, `xor` |
| `40h` | `40h` | `and` |
| `50h` | `50h` à `55h` | `==`, `<`, `>`, `≤`, `≥`, `≠` |
| `60h` | `60h`, `61h` | `+`, `-` |
| `70h` | `70h`, `71h` | `*`, `/` |
| `80h` | `80h`, `81h` | `nPr`, `nCr` |
| entre les deux | `A0h` à `D7h` | fonctions placées avant leur argument, de `√` à `eval` |
| `F0h` | `F0h`, `F1h` | `^`, `ˣ√` |

Le niveau de l'opérateur qui arrive est comparé au code de celui qui attend au sommet de la pile (`6B4Eh` à `6B65h`).

- Si le code en attente est plus petit, le nouvel opérateur est prioritaire. La valeur d'OP1 part sur la pile des valeurs, l'opérateur sur celle des opérateurs, et la lecture continue.
- Sinon l'opérateur en attente est exécuté d'abord (`6B68h`), puis la comparaison recommence avec le nouveau sommet.

À niveau égal, l'opérateur en attente passe donc le premier : le calcul va de gauche à droite, y compris pour deux puissances de suite. Une fonction placée avant son argument a un code plus grand que tous les niveaux sauf `F0h` : dans `sin 2^2`, la puissance est calculée avant le sinus.

Trois familles de jetons échappent à cette comparaison.

- Une fonction placée avant son argument (`A0h` à `D7h`) est empilée directement par `6A00h`, puisqu'elle n'a pas de valeur à sa gauche.
- Un opérateur placé après son argument (`45h` à `4Bh`, comme `!` ou `²`) est exécuté tout de suite sur la valeur présente (`68F0h`).
- Une fonction à parenthèses (`12h` à `2Ch`) a un code inférieur à tous les niveaux : elle reste sous sa parenthèse jusqu'à la parenthèse fermante.

Deux cas particuliers figurent dans la comparaison : un jeton en attente de `82h` à `8Ah` compte pour `29h`, donc moins que tout opérateur, et pour les jetons `DDh` à `DFh` c'est l'octet rangé sous le sommet qui est comparé.

### Exécution

La routine `6BDAh` exécute le jeton retiré de la pile. Le nombre d'arguments est tenu dans `CE21h` : il vaut 1 après chaque résultat et chaque virgule lui ajoute 1 (`6C94h`). Au-delà de 255, l'erreur 11, « ARGUMENT », est levée.

Les accolades et les crochets ont leur propre suite (`6E49h` pour une liste, `6D44h` pour un vecteur ou une matrice). Pour les autres jetons, la routine appelle d'abord le programme d'extension `EXEC` s'il est installé (`6C4Ch`), puis choisit un relais d'après le nombre d'arguments. Le calcul lui-même est en page 02h.

| Arguments | Relais | Routine de la page 02h |
|---|---|---|
| 1 | `3908h` | `588Fh` |
| 2 | `390Eh` | `4D21h` |
| 3 | `38F0h` | `6141h` |
| 4 | `38F6h` | `62D2h` |
| 5 | `38FCh` | `64AAh` |

Avec plus de cinq arguments, l'erreur 11 est levée. La routine à deux arguments (`4D21h`) combine en un seul code le type de la valeur placée en OP3 et celui d'OP1, puis compare le jeton à une suite de valeurs pour trouver le calcul à faire. Au retour, le bit 0 de `(IY+7)` est remis : le résultat est la nouvelle valeur présente.

### Commandes à arguments

Une commande qui prend des arguments, comme `For(` ou `Shade(`, empile deux octets : son indice, puis le code `01h` (`LD B,indice`, `LD C,01h`, `CALL 2144h`). Ses arguments sont ensuite évalués comme une expression. Quand le code `01h` est exécuté à son tour, la routine `7692h` reprend l'indice et saute par la table `5045h`, qui compte 39 routines, avec le nombre d'arguments dans A. Le programme d'extension `CMDTOK` est consulté avant, avec `03h` dans B.


| Indice et commande | Routine | Indice et commande | Routine | Indice et commande | Routine |
|---|---|---|---|---|---|
| `00h` `Fix` | `5238h` | `01h` `Shade` | `50E1h` | `02h` `FnOn` | `5205h` |
| `03h` `FnOff` | `5208h` | `04h` `Solver` | `521Ch` | `05h` `PtOff` | `5226h` |
| `06h` `PtOn` | `5226h` | `07h` `PtChg` | `5226h` | `08h` `Line` | `5273h` |
| `09h` `Vert` | `5294h` | `0Ah` `Circl` | `5283h` | `0Bh` `Fill` | `5218h` |
| `0Ch` `Hist` | `5134h` | `0Dh` `xyline` | `5141h` | `0Eh` `Scatter` | `514Dh` |
| `0Fh` `OneVar` | `51AFh` | `10h` `LinR` | `51D0h` | `11h` `ExpR` | `51DBh` |
| `12h` `LnR` | `51DFh` | `13h` `PwrR` | `51E3h` | `14h` `P2Reg` | `51E7h` |
| `15h` `P3Reg` | `51EBh` | `16h` `P4Reg` | `51EFh` | `17h` `Sortx` | `5210h` |
| `18h` `Sorty` | `5214h` | `19h` `For` | `51F3h` | `1Ah` `Outpt` | `52B2h` |
| `1Bh` `TanLn` | `50B2h` | `1Ch` `PxOff` | `509Eh` | `1Dh` `PxOn` | `509Eh` |
| `1Eh` `PxChg` | `509Eh` | `1Fh` `GrStl` | `51F7h` | `20h` `Horiz` | `52A3h` |
| `21h` `Text` | `5093h` | `22h` `PlOn` | `51FDh` | `23h` `PlOff` | `5200h` |
| `24h` `Box` | `515Ah` | `25h` `MBox` | `5167h` | `26h` `Send` | `4A51h` |

La routine de `Fix` (`5238h`) montre le principe : elle exige un seul argument, sinon erreur 11 ; elle en tire un entier, qui doit être inférieur à 12, sinon erreur 4, « DOMAIN » ; puis elle le range en `D148h`.

Les commandes de statistiques donnent directement l'adresse de leur routine (`LD DE,adresse`, en `44DEh` et suivantes) ; ces adresses sont aussi celles des indices `0Fh` à `16h`. Chaque routine de régression charge dans B un numéro de modèle, puis appelle par le relais `3434h` la routine `621Dh` de la page 08h : 0 pour `LinR`, 1 pour `ExpR`, 2 pour `LnR`, 3 pour `PwrR`, 5, 6 et 7 pour `P2Reg`, `P3Reg` et `P4Reg`, 9 pour `TwoVar`, `0Bh` pour `LgstR` et `0Ch` pour `SinR`. `OneVar` passe par le relais `342Eh`, vers `626Bh` en page 08h.

### Du jeton au calcul

En page 02h, le calcul est trouvé par une suite de comparaisons : `CP jeton`, puis un saut. Les cinq routines reconnaissent respectivement 57, 39, 15, 8 et 2 jetons ; un jeton absent de la chaîne à trois ou quatre arguments donne l'erreur 11. Les tableaux donnent l'adresse où commence chaque calcul et, quand il en appelle, les routines qui portent un nom officiel de Texas Instruments.

Un argument :

| Jeton | Calcul | Appelle | Jeton | Calcul | Appelle |
|---|---|---|---|---|---|
| `A8h` `log` | `58B3h` | `_LOGXP` | `A9h` `₁₀^` | `58C3h` | `_TENX` |
| `A6h` `ln` | `58D3h` | `_LNXP` | `A7h` `e^` | `58E3h` | `_ETOX` |
| `CCh` `not` | `58F3h` |  | `AAh` `sin` | `58FFh` | `_SIN` |
| `ABh` `sin⁻¹` | `5914h` | `_ASIN` | `ACh` `cos` | `5924h` | `_COS` |
| `ADh` `cos⁻¹` | `5934h` | `_ACOSP` | `AEh` `tan` | `5944h` | `_TAN` |
| `AFh` `tan⁻¹` | `5954h` | `_ATAN` | `B0h` `sinh` | `5964h` | `_SINH` |
| `B1h` `sinh⁻¹` | `5975h` | `_ASINH` | `B2h` `cosh` | `5985h` | `_COSH` |
| `B3h` `cosh⁻¹` | `5995h` | `_ACOSH` | `B4h` `tanh` | `59A5h` | `_TANH` |
| `B5h` `tanh⁻¹` | `59B5h` | `_ATANH` | `49h` `⁻¹` | `59C5h` | `_FPRECIP` |
| `B7h` `det` | `5A1Bh` |  | `A0h` `√` | `5A45h` | `_SQROOTP` |
| `4Ah` `²` | `5A53h` | `_FPSQUARE` | `A1h` `⁻` | `5A89h` |  |
| `A3h` `iPart` | `5AC2h` | `_FRAC` | `A4h` `fPart` | `5AD8h` | `_FRAC` |
| `A5h` `int` | `5AEAh` | `_INTGR` | `C8h` `conj` | `5AFCh` |  |
| `46h` `!` | `5B41h` |  | `A2h` `abs` | `5B53h` |  |
| `B6h` `sign` | `5B7Fh` | `_op1set1` | `45h` `%` | `5B96h` |  |
| `B8h` `ident` | `5BA1h` |  | `4Bh` `ᵀ` | `5BBEh` |  |
| `C1h` `sum` | `5BD8h` |  | `C2h` `prod` | `5BE1h` |  |
| `14h` `min` | `5BEAh` |  | `13h` `max` | `5C00h` |  |
| `C3h` `sortA` | `5C09h` |  | `C4h` `sortD` | `5C25h` |  |
| `BCh` `cnorm` | `5C3Dh` |  | `BBh` `rnorm` | `5C66h` |  |
| `C9h` `real` | `5C6Fh` |  | `BAh` `norm` | `5C92h` |  |
| `CAh` `imag` | `5CCFh` | `_OP1SET0` | `CBh` `angle` | `5CE8h` | `_OP1SET0` |
| `B9h` `unitV` | `5D48h` |  | `C6h` `vc►li` | `5D63h` |  |
| `C5h` `li►vc` | `5D86h` |  | `0Ah` `►Frac` | `5DB2h` |  |
| `CDh` `rotR` | `5DBCh` |  | `CEh` `rotL` | `5DC7h` |  |
| `CFh` `shftR` | `5DD2h` |  | `D0h` `shftL` | `5DDDh` |  |
| `C7h` `lngth` | `5DE8h` |  | `01h` `►Rec` | `5E02h` |  |
| `02h` `►Pol` | `5E15h` |  | `03h` `►Cyl` | `5E35h` |  |
| `04h` `►Sph` | `5E62h` |  |  |  |  |

Deux arguments :

| Jeton | Calcul | Appelle | Jeton | Calcul | Appelle |
|---|---|---|---|---|---|
| `84h` `randBin` | `4D4Eh` |  | `85h` `randNorm` | `4D5Bh` |  |
| `83h` `randInt` | `4D67h` |  | `60h` `+` | `539Ch` | `_FPADD` |
| `61h` `-` | `53FEh` | `_FPSUB` | `70h` `*` | `5406h` | `_FPMULT` |
| `71h` `/` | `54E2h` | `_FPDIV` | `F0h` `^` | `510Ch` | `_YTOX` |
| `F1h` `ˣ√` | `513Dh` |  | `50h` `==` | `5022h` | `_OP1SET0` |
| `55h` `≠` | `5022h` | `_OP1SET0` | `12h` `round` | `5148h` | `_CONVOP1` |
| `EFh` `Fill` | `527Ch` |  | `16h` `cross` | `51CCh` |  |
| `17h` `dot` | `5205h` |  | `18h` `aug` | `521Dh` |  |
| `1Eh` `lcm` | `4E54h` |  | `1Fh` `gcd` | `4E59h` |  |
| `13h` `max` | `4F8Ah` |  | `14h` `min` | `4F83h` |  |
| `15h` `mod` | `4E5Eh` |  | `40h` `and` | `4E39h` |  |
| `30h` `or` | `4E3Eh` |  | `31h` `xor` | `4E43h` |  |
| `81h` `nCr` | `4E4Ah` |  | `80h` `nPr` | `4E4Fh` |  |
| `51h` `<` | `4E67h` |  | `53h` `≤` | `4E6Ch` |  |
| `52h` `>` | `4E71h` |  | `54h` `≥` | `4E76h` |  |
| `2Ah` `der1` | `555Fh` |  | `2Bh` `der2` | `5565h` |  |
| `23h` `randM` | `55C4h` | `_RANDOM`, `_OP2SET1`, `_FPMULT` | `22h` `pEval` | `5689h` |  |
| `20h` `simult` | `56B0h` |  | `2Ch` `nDer` | `4E13h` |  |
| `82h` `PxTest` | `4E1Bh` | `_OP1SET0`, `_op1set1` | `FCh` `Sortx` | `562Ch` |  |
| `FDh` `Sorty` | `5682h` |  |  |  |  |

Trois arguments :

| Jeton | Calcul | Appelle | Jeton | Calcul | Appelle |
|---|---|---|---|---|---|
| `FCh` `Sortx` | `6151h` |  | `FDh` `Sorty` | `6151h` |  |
| `1Dh` `sub` | `60DCh` | `_CONVOP1`, `_SET_ABS_SRC_ADDR`, `_inc_ptr_ahl` | `2Ch` `nDer` | `618Ah` |  |
| `85h` `randNorm` | `61B3h` | `_CONVOP1` | `84h` `randBin` | `61B3h` | `_CONVOP1` |
| `83h` `randInt` | `6211h` |  | `2Ah` `der1` | `6247h` |  |
| `2Bh` `der2` | `624Dh` |  | `1Ah` `rAdd` | `62B2h` |  |
| `19h` `rSwap` | `62BCh` |  | `1Bh` `multR` | `62C5h` | `_op1set1` |
| `1Ch` `mRAdd` | `63EDh` |  | `F2h` `Solver` | `613Ah` |  |
| `25h` `evalF` | `623Eh` |  |  |  |  |

Quatre arguments :

| Jeton | Calcul | Appelle | Jeton | Calcul | Appelle |
|---|---|---|---|---|---|
| `24h` `seq` | `62DEh` | `_op1set1` | `28h` `fMin` | `63FAh` |  |
| `29h` `fMax` | `63F7h` |  | `1Ch` `mRAdd` | `63EDh` |  |
| `26h` `fnInt` | `62F8h` |  | `F2h` `Solver` | `6300h` |  |
| `27h` `arc` | `6333h` |  | `FEh` `LU` | `633Ch` | `_op1set1`, `_OP1SET0` |

Cinq arguments :

| Jeton | Calcul | Appelle | Jeton | Calcul | Appelle |
|---|---|---|---|---|---|
| `24h` `seq` | `64AEh` |  | `21h` `inter` | `64B6h` |  |

À partir de deux arguments, les codes `82h` à `85h` ne sont pas les commandes graphiques de même code. Ce sont des fonctions écrites avec un jeton de deux octets, que l'interpréteur range sous un code d'un octet libre dans ce rôle (`03:745Dh`) : `8Eh 2Ah` à `8Eh 2Fh` deviennent `82h` à `87h`, soit `PxTest`, `randInt`, `randBin`, `randNorm`, `median` et `cSum` (`03:7476h`), et `8Eh 30h` et la suite deviennent `D8h` et la suite (`03:747Dh`). Ainsi `82h` teste un point de l'écran graphique par `_IPoint` (`04:4203h`) et rend 0 ou 1, `83h` tire un entier (`0A:5350h`), `84h` un nombre selon la loi binomiale (`0A:524Bh`) et `85h` selon la loi normale (`0A:5165h`). Avec un troisième argument, ces trois tirages rendent une liste (`02:6211h`, `02:61B3h`) : `randInt(1,6,3)` donne par exemple `{6 2 3}`. Pendant l'exécution, `8Eh 27h` (`AsmPrgm`) et `8Eh 29h` lèvent l'erreur SYNTAX (`03:7462h`).

## Fonctions numérotées

Un programme assembleur peut appeler des routines internes de la ROM par leur numéro. Il écrit le numéro en `D623h`, la case que l'exemple de Texas Instruments nomme `_asap_ind`, puis appelle l'entrée système de la page voulue. Chaque entrée mène à une routine de trois instructions : elle charge l'adresse de la table de la page et saute en `1BE5h`. Cette routine de la page 0 double le numéro, lit l'adresse dans la table et y saute.

| Entrée système | Relais | Page | Table | Fonctions |
|---|---|---|---|---|
| `5714h` | `32BAh` | 03h | `7CA2h` | 21 |
| `5718h` | `2F9Ch` | 04h | `6DCEh` | 24 |
| `571Ch` | `2A02h` | 09h | `541Fh` | 36 |
| `5724h` | `3B54h` | 01h | `681Dh` | 5 |

L'entrée `5714h` est celle que l'exemple de Texas Instruments nomme `_exec_pg3`. Cet exemple écrit `0Ch` en `D623h` pour faire saisir une chaîne : la fonction `0Ch` de la page 03h est la routine `7E80h`. L'entrée `5720h` mène à la page 02h (`5897h`), sans table de cette forme.

Dans les applications officielles, le programme `Infstats` appelle l'entrée `5718h` avec les numéros `00h` et `16h`.

### Rôle des fonctions numérotées

Les tableaux donnent, pour chaque page, la routine de chaque numéro et son rôle quand il est établi. Une case vide signale une routine dont le rôle n'est pas relevé.

Page 01h, entrée système `5724h` :

| N° | Routine | Rôle |
|---|---|---|
| `00h` | `6A4Dh` | IX = adresse de l'article de réglage courant (liste + 17 × D13Ah), aussi rangée en D13Bh |
| `01h` | `685Eh` | redessine l'écran de réglages : chaque article de la liste par 6AA4h |
| `02h` | `6965h` | pose la liste de réglages HL de A articles, article 0, puis redessine |
| `03h` | `6982h` | touches d'un écran de réglages : ENTER, flèches vers les voisins de l'article courant |
| `04h` | `6AEFh` | applique l'article de réglage IX : valeur à la place des bits du masque dans l'octet réglé, puis drapeaux selon l'octet d'options |

Page 03h, entrée système `5714h` :

| N° | Routine | Rôle |
|---|---|---|
| `00h` | `421Dh` | avance jusqu'à la fin de l'instruction en sautant les données écrites en clair |
| `01h` | `7607h` | argument délimité par 782Ch : lecture replacée sur le jeton d'arrêt, puis fonction 02h |
| `02h` | `7616h` | retenue : ARGUMENT (A = 0) ou SYNTAX ; argument vide : SYNTAX ; sinon fonction 03h |
| `03h` | `7620h` | recopie HL octets du programme dans une équation temporaire, après le nom du programme (CE0Fh) ; nom dans OP1 |
| `04h` | `7675h` | mesure l'expression qui suit jusqu'à la fin de l'instruction : longueur dans HL, Z si vide |
| `05h` | `76CAh` | lit le jeton à la position courante ; rend 0 après la fin du programme |
| `06h` | `76E2h` | lit le jeton qui suit sans déplacer la position (adresse dans B:DE) |
| `07h` | `7710h` | lit un nom de variable en argument : nom en clair, xStat, yStat, fStat ou FldPic |
| `08h` | `7759h` | met dans OP1 le nom de variable écrit en clair (jetons 32h à 3Dh), puis teste la fin d'instruction |
| `09h` | `7828h` | cherche la fin de l'expression (fin d'instruction ou parenthèse fermante de trop) sans bouger |
| `0Ah` | `7E57h` | Prompt : copie le nom rangé dans OP1 en C324h et l'écrit suivi de « =? » (texte 7E69h), puis 24B8h |
| `0Bh` | `7E6Ch` | variante de 7E57h appelée par Prompt après 30E6h |
| `0Ch` | `7E80h` | saisie d'une chaîne (exemple de Texas Instruments) ; attend la réponse à Input (écran 15h) |
| `0Dh` | `7E86h` | attend la réponse à InpSt (écran 15h) |
| `0Eh` | `7ED9h` | Disp d'une valeur : OP1 écrit comme un résultat (07:47B7h) |
| `0Fh` | `7F04h` | Pause avec une valeur : l'écrit, puis attend ENTER ; les flèches font défiler l'affichage |
| `10h` | `7F4Ch` | met de côté le numéro d'écran (C1B4h remis à 0, ancien numéro rendu sur la pile) et le motif AAh de l'indicateur d'activité |
| `11h` | `7F5Ah` | Outpt( : colonne 1 à 21 et ligne 1 à D13Eh, sinon erreur DOMAIN ; place le curseur et écrit la valeur |
| `12h` | `782Ch` | cherche la fin de l'argument (virgule, ∠, parenthèse fermante de trop, fin d'instruction) sans bouger |
| `13h` | `59AFh` | relève les variables de l'équation nommée dans OP1 (écran « eqn: » du solveur), par la fonction 14h |
| `14h` | `792Ah` | parcourt l'équation : crée les variables absentes, marque les autres (bit 7), suit les équations citées (bit 6) |

Page 04h, entrée système `5718h` :

| N° | Routine | Rôle |
|---|---|---|
| `00h` | `404Ah` | compare le nombre en HL aux bornes rangées en DE et DE+10 : bit 1 de A s'il est sous la première, bit 0 s'il dépasse la seconde |
| `01h` | `40A4h` | coordonnées du point (B, C) de l'écran : x = C572h + Δx × (B + C57Ch) dans OP1, y = yMin + Δy × (C - 1) dans OP4 |
| `02h` | `40A7h` | coordonnées du point (B, C) : x dans OP1, y à l'adresse HL |
| `03h` | `40AAh` | coordonnées du point (B, C) : x à l'adresse DE, y à l'adresse HL |
| `04h` | `40C6h` | ordonnée de la ligne A, yMin + Δy × (A - 1), rangée à l'adresse HL |
| `05h` | `40FCh` | OP1 = (BC) + (DE) × k, k = compteur C56Fh, rangé aussi à l'adresse HL |
| `06h` | `413Bh` | colonne de l'abscisse OP1, arrondie à un multiple de xRes, moins C57Ch |
| `07h` | `43BBh` | garde en C8E3h la valeur du paramètre du tracé (adresse en C820h) |
| `08h` | `43BEh` | copie 10 octets d'une adresse absolue de la RAM à une autre |
| `09h` | `43CFh` | rend au paramètre du tracé la valeur gardée en C8E3h |
| `0Ah` | `43D2h` | copie 10 octets d'une adresse absolue de la RAM à une autre |
| `0Bh` | `46C5h` | CIRCL : rayon et cercle dans une fenêtre provisoire de 0 à 57,96 sur 0 à 34,1, puis fenêtre remise |
| `0Ch` | `4814h` | place le crayon graphique : colonne 0, ligne 8 × (D13Eh) - 7 ; crayon en colonne 0 sur la dernière ligne de texte, ligne 8 × (D13Eh) - 7 |
| `0Dh` | `4B2Bh` | coordonnées de la trace en mode des équations différentielles : t au-dessus quand aucun axe n'est t, puis les deux axes (D1AEh, D1AFh) |
| `0Eh` | `4D8Fh` | traitement d'une touche sur l'écran du graphe (descripteur 4CB6h) |
| `0Fh` | `5B8Ah` | flèches pendant la trace (A = 1 droite, 2 gauche, 3 haut, 4 bas) |
| `10h` | `4F60h` | TEXT : écrit sur le graphe le caractère de la touche (4F66h), puis reprend l'affichage du curseur (501Ch) |
| `11h` | `6B64h` | efface le tampon graphique _plotSScreen (1024 octets) |
| `12h` | `6CFEh` | dessine point par point un motif de 5 lignes (HL) centré en (B, C), mode D |
| `13h` | `6E92h` | hachure : colonne de points espacés de CEC4h, vers le haut (style 2) ou le bas (style 3), motif selon CEC0h |
| `14h` | `7005h` | position du point (B, C) dans l'écran : HL = 16 × (63 - C) + B / 8, A = masque du bit (table 7027h) |
| `15h` | `702Fh` | rend la retenue si le point (B, C) est hors de l'écran : B doit être inférieur à 127, C compris entre 1 et 63 |
| `16h` | `7C78h` | relie le point courant au précédent selon le style (CEC6h) |
| `17h` | `7D31h` | t ou θ au pas k (C56Fh) : min + k × pas, depuis BC (min, max, pas) ; retenue au-delà de max |

Page 09h, entrée système `571Ch` :

| N° | Routine | Rôle |
|---|---|---|
| `00h` | `4002h` | envoie l'en-tête d'une variable : DE = taille, nom copié depuis OP1 en C348h, commande dans A |
| `01h` | `4016h` | envoie un paquet dont les données sont rangées à partir de C346h |
| `02h` | `4021h` | envoie un refus 36h, raison dans A, longueur fixée par l'appelant |
| `03h` | `402Bh` | envoie l'écran par le link ; envoie un accusé de réception puis les 1024 octets de l'écran ; accusé de réception, puis les 1 024 octets de l'écran (commande 15h) |
| `04h` | `4036h` | envoie un paquet de données (commande 15h) : DE = longueur, HL = adresse |
| `05h` | `4038h` | envoie un paquet : A = commande, HL = données, DE = longueur ; envoie un paquet : appareil, commande A, longueur DE, données à partir de HL avec somme de contrôle en C341h, puis la somme |
| `06h` | `404Dh` | envoie C33Fh octets lus à l'adresse absolue A:HL, puis leur somme de contrôle (C341h), et attend l'accusé |
| `07h` | `4096h` | lit l'en-tête de la réponse ; erreur de liaison si ce n'est pas un accusé de réception 56h |
| `08h` | `40B5h` | envoie un paquet sans données (commande H) et attend l'accusé |
| `09h` | `40C4h` | attend que les deux fils du link soient au repos, 250 essais au plus |
| `0Ah` | `40F3h` | envoie sur le link l'octet A, bit par bit |
| `0Bh` | `40F4h` | envoie sur le link l'octet C, bit par bit |
| `0Ch` | `4135h` | reçoit les données du paquet en cours dans le tampon C346h, avec la somme de contrôle |
| `0Dh` | `413Eh` | reçoit un paquet de données directement dans la variable (adresse absolue), après contrôle de la commande 15h et de la longueur |
| `0Eh` | `41AFh` | reçoit la somme de contrôle et la compare à C341h : accusé si elle est juste, sinon refus 5Ah puis erreur |
| `0Fh` | `41D6h` | envoie un accusé de réception |
| `10h` | `41F5h` | reçoit l'en-tête d'un paquet : octet d'appareil en C33Dh, commande en C33Eh, longueur en C33Fh |
| `11h` | `41F8h` | reçoit un en-tête de paquet : appareil en C33Dh, commande en C33Eh, longueur en C33Fh |
| `12h` | `4235h` | attend une activité sur la liaison, puis reçoit un octet |
| `13h` | `423Ch` | attend qu'un fil du link quitte le repos, en dormant (HALT) entre deux lectures du port 7 |
| `14h` | `424Dh` | reçoit un octet en montrant l'indicateur d'activité |
| `15h` | `4255h` | reçoit un octet sur le link ; l'erreur 37 « LINK » est levée si rien n'arrive |
| `16h` | `43E0h` | trie l'en-tête reçu selon le type : variable (4425h), réglages de fenêtre 17h à 1Ah, mémoire de zoom 1Bh (43FDh), au-delà erreur de liaison |
| `17h` | `4459h` | réception : remplace une variable existante (l'ancienne est supprimée) |
| `18h` | `449Ch` | réception : place, puis création ; une équation xt ou yt absente fait d'abord créer sa compagne vide |
| `19h` | `46F2h` | écrit Done une ligne plus bas, à partir de la colonne 17 (07:4889h), puis remonte le curseur de deux lignes |
| `1Ah` | `5CD0h` | variable suivante dans l'ordre de XMIT : par familles de types, puis par ordre alphabétique ; retenue à la fin |
| `1Bh` | `5D0Dh` | variable précédente dans l'ordre de XMIT ; retenue au début |
| `1Ch` | `52A2h` | cherche la variable nommée dans OP1 ; si elle manque, refus 36h de raison 01h |
| `1Dh` | `5172h` | attend une activité, reçoit l'en-tête d'un paquet et rend la commande dans A |
| `1Eh` | `516Ah` | comme 5172h, sans les préparatifs de 4235h |
| `1Fh` | `5312h` | liste des variables (demande A2h de type 15h) : envoie d'abord la mémoire libre, 3 octets dans un paquet de données |
| `20h` | `52FAh` | fin d'une session de liaison : écran effacé si besoin, sortie de l'écran courant |
| `21h` | `4EF9h` | écrit à la colonne A le nom du type rangé en C1EEh (PRGM pour 12h), colonne de droite des listes d'envoi |
| `22h` | `64BEh` | affiche l'écran d'erreur : efface l'écran, écrit le titre, puis le numéro et le message |
| `23h` | `57FEh` | le programme d'une application a disparu : zone vidée, applications restantes réinstallées |

Les fonctions `05h` et `06h` de la page 03h sont les deux routines de lecture du programme décrites plus haut.

## Points non établis

Le rôle des 86 fonctions numérotées est relevé. Les calculs de la page 02h sont situés jeton par jeton, sans description de chacun. La table `6633h`, indexée par le type de variable, est au [chapitre 27](27_variables.md).

---
[Sommaire](README.md) | [Précédent](24_contextes_erreurs_et_nombres.md) | [Suivant](26_menus.md)
