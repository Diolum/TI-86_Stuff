# 26. Menus

[Sommaire](README.md) | [Précédent](25_interpreteur_et_fonctions_numerotees.md) | [Suivant](27_variables.md)

Les menus de la TI-86 s'affichent en bas de l'écran, cinq cases à la fois, au-dessus des touches F1 à F5. Une seconde rangée peut s'afficher au-dessus, et se choisit par F6 à F10 (2nd suivi de F1 à F5). Les libellés et les définitions sont rangés en page 01h, de `4E68h` à `67FAh` ; le code qui les affiche et réagit aux touches est en page 01h (`4655h` à `4CE0h`) et dans la boucle des touches de la page 0.

## Un article de menu

Chaque case de menu est décrite par un petit enregistrement.

| Octets | Contenu |
|---|---|
| 1 | genre : `02h` ou `03h` |
| 1 ou 2 | pour le genre `02h`, le numéro du menu à ouvrir ; pour le genre `03h`, un code de touche, sur deux octets quand le premier vaut `FEh` |
| 1 à 8 | le libellé |
| 1 | un octet nul |

Choisir une case de genre `03h` revient donc à appuyer sur une touche : le menu rend le code, et le reste du système le traite comme celui d'une touche du clavier. Deux codes le confirment : la case `CUSTM` porte `93h` et la case `GRAPH` porte `FFh`, les valeurs que les fichiers d'en-tête de Texas Instruments donnent à `kCUSTM` et `kGRAPH`.

Le classement de la ROM reconnaît 166 articles de cette forme, 54 de genre `02h` et 112 de genre `03h`. Le fichier `asm/page_01.asm` les liste un par un.

## Une définition de menu

Un menu est une liste d'adresses d'articles, précédée de deux octets : le premier est un octet d'options, le second est le nombre de cases. Une adresse nulle laisse la case vide. Une adresse dont l'octet de poids fort vaut `FFh` désigne un simple caractère : la case affiche ce caractère et le rend.

Quelques définitions, à titre d'exemple :

| Adresse | Cases |
|---|---|
| `55A9h` | `PREV`, `NEXT`, `CLRa`, vide, `SOLVE` |
| `55B5h` | `COEFS`, `STOa`, `STOb`, `STOx` |
| `5615h` | vide, vide, vide, vide, `SOLVE` |
| `5635h` | `PREV`, `NEXT`, `DELET` |
| `563Dh` | `SEND`, `RECV`, `SND85` |
| `5645h` | `MATRX`, `LIST`, `VECTR`, `REAL`, `CPLX`, `CONS`, `PIC`, `STRNG` |
| `5657h` | `BCKUP`, `PRGM`, `MATRX`, `GDB`, `ALL`, `LIST`, `VECTR`, `REAL`, `CPLX`, `EQU`, `CONS`, `PIC`, `WIND`, `STRNG` |
| `5675h` | `XMIT`, `SELCT`, `ALL+`, `ALL-` |
| `567Fh` | `XMIT` |
| `5683h` | `CONT`, `EXIT` |
| `5689h` | `R▶NAM`, `OVERW`, `SKIP`, `EXIT` |
| `5693h` | `EXIT` |
| `5697h` | `SKIP`, `EXIT` |
| `57CEh` | vide, vide, vide, `YES`, `NO` |

Ce sont les menus du solveur, du port link (`SEND`, `RECV`, `SND85`, puis le choix du genre de variable à envoyer) et les questions de confirmation.

Quand le bit 4 de l'octet d'options est mis, la définition s'arrête à l'adresse d'une routine de la page 01h (voir plus bas, « Les menus de noms »).

## Articles qui ouvrent un sous-menu

| Libellé | Menu | Libellé | Menu | Libellé | Menu | Libellé | Menu |
|---|---|---|---|---|---|---|---|
| `NUM` | `05h` | `PROB` | `06h` | `ANGLE` | `07h` | `HYP` | `08h` |
| `MISC` | `09h` | `TYPE` | `0Eh` | `CONV` | `0Fh` | `BOOL` | `10h` |
| `BIT` | `11h` | `OPS` | `13h` | `BLTIN` | `19h` | `USER` | `1Ah` |
| `NAM▶S` | `1Dh` | `MATH` | `1Eh` | `OPS` | `1Fh` | `NAM▶S` | `23h` |
| `MATH` | `24h` | `OPS` | `25h` | `CPLX` | `26h` | `NAM▶S` | `29h` |
| `I/O` | `2Ch` | `CTL` | `2Dh` | `VARS` | `2Fh` | `WIND` | `30h` |
| `ZOOM` | `31h` | `MATH` | `32h` | `DRAW` | `33h` | `ZOOM` | `42h` |
| `MATH` | `43h` | `DRAW` | `44h` | `MATH` | `46h` | `DRAW` | `47h` |
| `MATH` | `49h` | `DRAW` | `4Bh` | `ZOOM` | `67h` | `NAM▶S` | `5Ah` |
| `VARS` | `39h` | `DRAW` | `3Ah` | `CALC` | `3Ch` | `DRAW` | `3Dh` |
| `PLOT` | `8Bh` | `MEM` | `6Bh` | `RESET` | `6Ch` | `LNGTH` | `6Fh` |
| `AREA` | `70h` | `VOL` | `71h` | `TIME` | `72h` | `TEMP` | `73h` |
| `MASS` | `74h` | `FORCE` | `75h` | `PRESS` | `76h` | `ENRGY` | `77h` |
| `POWER` | `78h` | `SPEED` | `79h` |  |  |  |  |

## Articles qui rendent un code de touche

| Libellé | Code | Libellé | Code | Libellé | Code | Libellé | Code |
|---|---|---|---|---|---|---|---|
| `ALL-` | `89h` | `ALL+` | `8Ah` | `STYLE` | `CDh` | `ARC` | `FEh D9h` |
| `BLANK` | `8Bh` | `CIRCL` | `FEh CEh` | `CLDRW` | `FEh CFh` | `CLRa` | `8Ch` |
| `CLRxy` | `8Dh` | `COEFS` | `8Eh` | `◄COL` | `8Fh` | `CONT` | `90h` |
| `CUSTM` | `93h` | `DELc` | `94h` | `DELET` | `95h` | `DELf` | `96h` |
| `DELi` | `96h` | `DELr` | `97h` | `DIST` | `FEh D1h` | `dr/dθ` | `FEh D2h` |
| `DRREG` | `FEh D3h` | `dx/dt` | `FEh D4h` | `dy/dt` | `FEh D5h` | `dy/dx` | `FEh D6h` |
| `EVAL` | `FEh D7h` | `EXIT` | `BEh` | `FMAX` | `FEh DAh` | `FMIN` | `FEh DBh` |
| `GOTO` | `98h` | `GRAPH` | `FFh` | `HIST` | `FEh DCh` | `INFLC` | `FEh DDh` |
| `INSc` | `99h` | `INSf` | `9Ah` | `INSi` | `9Ah` | `INSr` | `9Bh` |
| `ISECT` | `FEh E0h` | `LINE` | `FEh E1h` | `LOWER` | `FEh E2h` | `MBOX` | `FEh BDh` |
| `BOX` | `FEh C0h` | `NEXT` | `A5h` | `NO` | `9Ch` | `OVERW` | `9Dh` |
| `PEN` | `FEh E3h` | `PREV` | `A9h` | `PTCHG` | `FEh E4h` | `PTOFF` | `FEh E5h` |
| `PTON` | `FEh E6h` | `RECV` | `A0h` | `R▶NAM` | `A1h` | `ROOT` | `FEh E9h` |
| `SCAT` | `FEh EAh` | `SELCT` | `A2h` | `SEND` | `A3h` | `SND85` | `CFh` |
| `SKIP` | `A4h` | `SOLVE` | `A6h` | `STOa` | `AAh` | `STOb` | `ABh` |
| `STOx` | `ACh` | `TANLN` | `FEh F0h` | `TRACE` | `FEh F1h` | `EXPLR` | `FEh BCh` |
| `UNDEL` | `AEh` | `UPPER` | `FEh F3h` | `VERT` | `FEh F5h` | `HORIZ` | `FEh BFh` |
| `XMIT` | `BFh` | `xyLIN▶` | `FEh F6h` | `YES` | `C0h` | `YICPT` | `FEh F7h` |
| `BOX` | `FEh CDh` | `ZDECM` | `FEh D0h` | `ZDATA` | `FEh BEh` | `ZFIT` | `FEh D8h` |
| `ZIN` | `FEh F8h` | `ZINT` | `FEh DFh` | `ZOOMX` | `FEh F9h` | `ZOOMY` | `FEh FAh` |
| `ZOUT` | `FEh FBh` | `ZPREV` | `FEh FCh` | `ZSQR` | `FEh ECh` | `ZSTD` | `FEh EDh` |
| `ZSTO` | `FEh EBh` | `ZTRIG` | `FEh F2h` | `ZRCL` | `FEh F4h` | `TEXT` | `FEh CCh` |
| `PLOT1` | `D0h` | `PLOT2` | `D1h` | `PLOT3` | `D2h` | `HIST` | `D8h` |
| `SCAT` | `D9h` | `xyLIN▶` | `DAh` | `BOX` | `DBh` | `MBOX` | `DCh` |
| `ALL` | `AFh` | `BCKUP` | `B0h` | `CONS` | `B1h` | `CPLX` | `B2h` |
| `EQU` | `B3h` | `GDB` | `B4h` | `LIST` | `B5h` | `MATRX` | `B6h` |
| `PIC` | `B7h` | `PRGM` | `B8h` | `WIND` | `B9h` | `REAL` | `BAh` |
| `STAT` | `BBh` | `STRNG` | `BCh` | `VECTR` | `BDh` | `CATLG` | `DDh` |

## Les deux rangées et les deux piles

Le système garde la trace des menus ouverts dans deux piles de trois niveaux, chacune de 12 octets.

![Deux rangées de menus](images/26_deux_rangees.png)

*2nd MATH puis NUM : le menu MATH reste dans la rangée du haut, avec la case NUM marquée, et le sous-menu occupe la rangée du bas.*

| Pile | Zone | Pointeur | Nombre de menus |
|---|---|---|---|
| 1 | `C201h` à `C20Ch` | `C20Dh` | `C20Fh` |
| 2 | `C210h` à `C21Bh` | `C21Ch` | `C21Eh` |

Un niveau occupe 4 octets : l'adresse de la définition, la position du premier article affiché, et le numéro de la case qui était choisie quand un autre menu a été ouvert par-dessus. `47D1h` vide la pile 1, `47C5h` la pile 2 ; `4731h` et `470Fh` y ajoutent un menu, `478Ah` et `4779h` en retirent un.

L'octet d'options d'une définition dit où le menu va (routine `46AEh`) :

| Bit | Effet |
|---|---|
| 0 | vider la pile 2 avant d'ouvrir le menu |
| 1 | vider la pile 1 avant d'ouvrir le menu |
| 2 | choisir la pile selon l'écran courant : si le bit 6 de son numéro (`C1B4h`) est mis, la pile 1 (vidée d'abord si le bit 1 est mis), sinon la pile 2 (vidée d'abord si le bit 0 est mis) |
| 3 | ranger le menu dans la pile 2 ; sinon dans la pile 1 |
| 4 | la définition se limite à l'adresse d'une routine qui fournit les cases (voir « Les menus de noms ») |

Sur les 137 définitions de la ROM, 76 ont le bit 3 mis.

Quand la définition à ouvrir est un menu de noms (bit 4), `46AEh` regarde d'abord le menu affiché dans la rangée du haut, ou, s'il n'y en a pas, celui de la rangée du bas (`4AF6h`, `4ADBh`). Si ce menu est lui-même un menu de noms, la pile 1 est vidée avant l'ouverture (`46CCh` à `46DDh`) : un menu de noms ne s'empile pas sur un autre menu de noms, il le remplace. Avec les menus de la ROM ouverts au clavier, la rangée examinée ne porte pas de menu de noms. Un menu de noms s'ouvre depuis une case d'un menu principal (`NAMES`, ou `USER` pour les constantes), et c'est ce menu principal, d'options `09h`, qui occupe alors la rangée du haut. Dans un éditeur ou sur l'écran du graphe, la rangée du haut garde le menu de l'écran (options `03h` pour les éditeurs de listes et de programmes, `07h` pour le graphe). Les invites de nom des éditeurs affichent bien un menu de noms seul, mais les touches de menus comme MATRX ou VECTR y restent sans effet. Les bits 5 à 7 ne sont lus ni par `46AEh`, qui s'arrête au bit 4, ni par le reste du code des menus. Aucune définition ne les met, ni parmi les 137 de la ROM, ni parmi celles que le système construit en RAM (modèle `01:45C1h`, options `09h` ; menu `7Bh`, options `08h` ou `09h`), et rien ne les teste.

Un écran installe son propre menu par le relais `3C7Ah` de la page 0, qui mène à `4655h`. Cette entrée lève le bit 3 de `(IY+17)`, et `46AEh` corrige alors les options : le menu va dans la pile 1, et une demande de vider la pile 2 devient une demande de vider la pile 1. Le relais `3BF6h`, qui mène à `4694h`, ouvre un menu sans cette correction.

### Le dessin

La routine `4872h` décide de ce qui est affiché. La rangée du bas montre le menu du haut de la pile 2 s'il y en a un, sinon celui de la pile 1. La rangée du haut montre alors le menu du haut de la pile 1, ou à défaut le niveau précédent de la même pile. Les adresses des cinq articles de chaque rangée sont recopiées dans deux tampons, `C22Eh` pour le bas et `C238h` pour le haut (`481Fh`). Le nombre de rangées, de 0 à 2, est rangé en `C1FDh`, et `4AA0h` en déduit le nombre de lignes de texte qui restent à l'écran : `D13Eh` = 8 - `C1FDh`.

Les rangées sont dessinées en petite police : celle du bas sur les lignes 56 à 63 de l'écran (mémoire `FF80h`), celle du haut sur les lignes 48 à 55 (`FF00h`). Le cadre des cases vient de deux dessins de la page 01h, en `4DF8h` et `4E18h`. Un masque de cinq bits choisit pour chaque case entre deux aspects : dans la rangée du bas, les cinq cases ont le même, sauf quand le bit 0 de `(IY+27)` est mis, où seule la case choisie le garde ; dans la rangée du haut, seule la case qui a ouvert le menu du bas le reçoit. Quand le menu compte plus de cinq articles au-delà de la position affichée, une petite flèche est ajoutée à droite de la rangée du bas (dessin `4995h`, bit 5 de `(IY+17)`).

### Le menu des lettres A à F

La routine `481Fh`, qui remplit les tampons de rangée, contient une exception. Quand la définition à afficher est celle du menu `0Dh` (`5042h` : `B`, `C`, `D`, `E`, `F`) et que la pile 1 porte au moins un menu (`C20Fh` non nul), elle écrit à sa place, dans la pile, l'adresse `504Eh` (`483Dh`). Cette définition de dix cases, que la table des numéros ne désigne pas, se lit `A-B`, `C`, `D`, `E`, `F`, puis `A`, `B`, `C`, `D`, `E-F` ; les cases `A-B` et `E-F` sont des articles de genre 4 qui sautent à la routine de la touche MORE (`01:6806h`).

Sur l'écran de calcul, la pile 1 est vide : 2nd BASE, puis `A-F`, laisse le menu `0Ch` dans la rangée du haut, avec la case `A` à la place de `A-F`, et `B` à `F` en bas. Dans l'éditeur de programmes, la rangée du haut garde le menu de l'éditeur : les six lettres passent alors par la définition de dix cases, cinq à la fois.

![Le menu A-F dans l'éditeur de programmes](images/26_a_f.png)

*Dans l'éditeur de programmes, 2nd BASE puis `A-F` : `A-B`, `C`, `D`, `E`, `F`, puis, après MORE, `A`, `B`, `C`, `D`, `E-F`.*

### Les touches

Dans la boucle des touches de la page 0, les codes `kF1` à `kF5` (`C2h` à `C6h`) choisissent une case de la rangée du bas, `kF6` à `kF10` (`C7h` à `CBh`) une case de la rangée du haut. Le numéro de case, de 1 à 10, est rangé en `C1FEh`, et l'adresse de l'article est lue dans les tampons (`0329h`).

- Une case vide de la rangée du haut, quand une seule rangée est affichée, fait agir F6 à F10 comme F1 à F5.
- Un caractère (adresse `FFxxh`) est passé à la routine des touches de l'écran, comme une touche tapée.
- Choisir dans la rangée du haut un article qui ouvre un menu ou un écran (genres 1, 2 et 5, ou genre 3 avec le bit 6 du premier octet) retire d'abord le menu du bas, par la routine de la touche EXIT (`072Fh`).
- La touche MORE (`kNext`, `0Bh`) mène à `4AAAh` : la position du premier article affiché avance de 5, et revient à 0 après le dernier.
- La touche EXIT (`kExit`, `07h`) mène à `071Fh`. Si le bit 7 de `(IY+13)` est mis, l'écran courant reçoit la touche et la traite lui-même. Sinon `072Fh` retire un menu de la pile 2, ou à défaut de la pile 1, puis redessine. Quand il ne reste plus de menu, la touche quitte l'écran courant (voir le [chapitre 37](37_ecrans_et_editeurs.md)).

## Les menus de noms

Une définition dont l'octet d'options a le bit 4 ne compte que trois octets : les options, puis l'adresse d'une routine de la page 01h, de `4B20h` à `4B4Ah`. L'octet qui suit appartient déjà à la définition suivante. Au remplissage des tampons, `481Fh` saute à cette routine. Elle charge un numéro de type de variable, puis passe à `4B63h`, qui parcourt la table des variables et construit en `C242h`, pour chaque variable de ce type, un article de genre 0 de 10 octets portant son nom (premier octet `10h`). Choisir une telle case tape donc le nom de la variable.

| Menu | Routine | Noms proposés |
|---|---|---|
| `1Ah` | `4B20h` | constantes (type `08h`) |
| `1Dh` | `4B24h` | vecteurs (`02h`) |
| `23h` | `4B28h` | matrices (`06h`) |
| `29h`, `2Ah` | `4B2Ch` | programmes (`12h`) |
| `36h`, `5Ah` | `4B34h`, `4B3Eh` | listes (`04h`) |
| `64h` | `4B42h` | équations (`0Ah`) |
| `69h` | `4B46h` | images (`11h`) |
| `6Ah` | `4B4Ah` | bases de données graphiques du mode de graphe courant : `0Dh` en mode fonction, `0Eh` polaire, `0Fh` paramétrique, `10h` équations différentielles (bits 4 à 6 de `(IY+2)`, testés par `00F3h`, `00F8h` et `00FDh`) |

Pour les listes, le menu `36h` propose d'abord `xStat`, `yStat` et `fStat`, dont les noms sont fabriqués par `3BC0h`, `3BAEh` et `3BB4h`, quand le bit 6 de `(IY+8)` n'est pas mis ; ces trois noms sont ensuite sautés dans la liste (`06:7B2Bh` à `06:7B35h`). Le menu `5Ah` ne les propose pas en tête. Ce sont ces menus que les éditeurs affichent quand ils demandent un nom : l'éditeur de programmes ouvre le menu `2Ah` sous son titre `PROGRAM`, l'éditeur de matrices le menu `23h`.

## Genres d'enregistrement

Les articles de menu et les enregistrements que désigne la table des touches (voir le [chapitre 5](05_clavier.md)) ont la même forme. Le premier octet porte le genre dans ses trois bits bas ; la routine `0361h` de la page 0 les isole par un masque `07h`, puis `03E0h` exécute l'article.

| Genre | Suite de l'enregistrement | Effet | Exemple |
|---|---|---|---|
| 0 | un texte, puis un octet nul | le texte est tapé comme au clavier | `30h`, `sin` en `090Fh` |
| 1 | un paramètre, un numéro d'écran, une instruction `JP` vers la routine qui installe l'écran, puis le libellé | ouvre cet écran (`05CFh`, voir le [chapitre 37](37_ecrans_et_editeurs.md)) | `EDIT` en `0987h` ouvre l'éditeur des constantes |
| 2 | un numéro de menu, puis le libellé | ouvre ce menu | l'article `NUM` porte `05h` |
| 3 | un code de touche, sur deux octets quand le premier vaut `FEh`, puis le libellé | envoie ce code à la routine des touches de l'écran | l'article `CUSTM` porte `93h` |
| 4 | une instruction `JP`, puis le libellé | saute à la routine | `0BCBh`, pour la touche `kExit`, saute en `071Fh` ; `QUIT` (`0BD5h`) saute en `056Eh` |
| 5 | l'adresse d'une définition, sur deux octets, puis le libellé | ouvre ce menu sans passer par la table des numéros (`01:4679h`) | aucun dans la ROM ; les cases des applications installées dans le menu MATH ([chapitre 40](40_programmes_et_applications.md)) |
| 6 | rien | la case reste sans effet | les trois cases du menu MATH réservées aux applications, tant qu'aucune n'est installée (`01:45D5h`) |

Un texte n'est pas inséré d'un bloc : ses caractères sont rangés un par un dans une file de 16 cases, de `C1C6h` à `C1D5h`, avec un index d'écriture en `C1C4h` et un index de lecture en `C1C5h` (`04DBh`). La boucle des touches les reprend aussitôt (`04B1h`) et les passe un à un à la routine des touches de l'écran. Le premier octet de l'enregistrement est copié dans `(IY+16)`. Son bit 4 fait insérer un espace avant le texte quand il suivrait un nom ou un nombre ([chapitre 38](38_tampon_d_edition.md)) ; avec son bit 3, `04F0h` ajoute à la file, après le texte, le caractère ► (`05h`), sauf si le caractère placé avant le curseur en est déjà un.

Avant d'ouvrir un menu (genres 2 et 5), la boucle consulte les drapeaux de l'écran courant, `(IY+13)`. Avec le bit 4, rien ne se passe : l'écran refuse les menus. Avec le bit 3, le menu s'ouvre sur place. Sans l'un ni l'autre, le système revient d'abord à l'écran de calcul (article `094Ch`), puis ouvre le menu. Les bits hauts du premier octet sont encore des options. Le bit 7 annonce, dans les deux octets qui précèdent l'enregistrement, l'adresse d'un enregistrement qui le remplace pendant l'édition d'un programme ([chapitre 5](05_clavier.md)). Le bit 6 laisse passer l'article quand le bit 7 de `(IY+17)` est mis : sans lui, un article de genre 1, 2, 3 ou 5 est alors ignoré (`0429h`). Ce bit 7 est mis par la ligne de saisie d'un nom (`06:5AD4h`), par l'écran des tracés statistiques (`0B:69C8h`) et sa saisie de liste (`0B:725Eh`), et par deux routines de la page 06h (`5DD5h`, `73E2h`) ; la sortie d'un écran le remet à zéro (`06C1h`). Les textes portent `10h`, `30h`, `60h` ou `70h` : le bit 4 demande une espace avant le texte, le bit 5 une espace après, changée en parenthèse ouvrante par le bit 6 ([chapitre 38](38_tampon_d_edition.md)).

## Table des menus

Un menu est désigné par un numéro. La routine `46A3h` de la page 01h double ce numéro, l'ajoute à `4E68h` et lit à cet endroit l'adresse de la définition. La table compte 140 numéros. Trois d'entre eux désignent une définition construite en RAM : `04h` (`D64Ch`), `0Ah` (`D62Ch`) et `7Bh` (`D1C3h`).

Le premier octet d'une définition est un octet d'options, dont la routine `46AEh` teste les bits 0 à 4. Quand le bit 4 est mis, la définition s'arrête à l'adresse de la routine qui fournit les cases (voir « Les menus de noms »). Sinon viennent le nombre de cases et les adresses des articles. Une adresse inférieure à `4000h` désigne un article rangé en page 0.

Dans le tableau, une case vide est notée par un point, un article qui n'est pas lu par un point d'interrogation. Les menus de plus de 5 cases se parcourent par groupes de cinq.

| Numéro | Définition | Options | Cases |
|---|---|---|---|
| `00h` | `4F80h` | `09h` | `MISC` · `GREEK` · `INTL` |
| `01h` | `4F88h` | `08h` | ? · `#` · `&` · `%` · `'` · `!` · `@` · `$` · `~` · `|` · `¿` · `Ñ` · `ñ` · `Ç` · `ç` |
| `02h` | `4FA8h` | `08h` | `α` · `β` · `γ` · `Δ` · `δ` · `ε` · `θ` · `λ` · `μ` · `ρ` · `Σ` · `σ` · `τ` · `φ` · `Ω` |
| `03h` | `4FC8h` | `08h` | `´` · ``` · `^` · `¨` |
| `04h` | `D64Ch` (RAM) | | |
| `05h` | `4FD2h` | `08h` | `round` · `iPart` · `fPart` · `int` · `abs` · `sign` · `min` · `max` · `mod` |
| `06h` | `4FE6h` | `08h` | `!` · `nPr` · `nCr` · `rand` · `randInt` · `randNorm` · `randBin` |
| `07h` | `4FF6h` | `08h` | `°` · `ʳ` · `'` · `►DMS` |
| `08h` | `5000h` | `08h` | `sinh` · `cosh` · `tanh` · `sinh⁻¹` · `cosh⁻¹` · `tanh⁻¹` |
| `09h` | `500Eh` | `08h` | `sum` · `prod` · `seq` · `lcm` · `gcd` · `►Frac` · `%` · `pEval` · `ˣ√` · `eval` |
| `0Ah` | `D62Ch` (RAM) | | |
| `0Bh` | `5024h` | `09h` | `evalF` · `nDer` · `der1` · `der2` · `fnInt` · `fMin` · `fMax` · `arc` |
| `0Ch` | `5036h` | `09h` | `A-F` · `TYPE` · `CONV` · `BOOL` · `BIT` |
| `0Dh` | `5042h` | `08h` | `B` · `C` · `D` · `E` · `F` |
| `0Eh` | `5064h` | `08h` | `ᵇ` · `ʰ` · `ᵒ` · `ᵈ` |
| `0Fh` | `506Eh` | `08h` | `►Bin` · `►Hex` · `►Oct` · `►Dec` |
| `10h` | `5078h` | `08h` | `and` · `or` · `xor` · `not` |
| `11h` | `5082h` | `08h` | `rotR` · `rotL` · `shftR` · `shftL` |
| `12h` | `5179h` | `09h` | `{` · `}` · `NAM▶S` · `EDIT` · `OPS` |
| `13h` | `51BFh` | `08h` | `dimL` · `sortA` · `sortD` · `min` · `max` · `sum` · `prod` · `seq` · `li►vc` · `vc►li` · `Fill` · `aug` · `cSum` · `Deltalst` · `Sortx` · `Sorty` · `Select` · `SetLEdit` · `Form` |
| `14h` | `51E7h` | `09h` | `{` · `}` · `NAM▶S` · `OPS` |
| `15h` | `508Ch` | `09h` | `==` · `<` · `>` · `≤` · `≥` · `≠` |
| `16h` | `509Ah` | `09h` | `conj` · `real` · `imag` · `abs` · `angle` · `►Rec` · `►Pol` |
| `17h` | `50AAh` | `09h` | `"` · `sub` · `lngth` · `Eq►St` · `St►Eq` |
| `18h` | `50B6h` | `09h` | `BLTIN` · `EDIT` · `USER` |
| `19h` | `50BEh` | `08h` | `Na` · `k` · `Cc` · `ec` · `Rc` · `Gc` · `g` · `Me` · `Mp` · `Mn` · `μ0` · `ε0` · `h` · `c` · `u` |
| `1Ah` | `50DEh` | `18h`, routine `4B20h` | noms de variables |
| `1Bh` | `50E1h` | `09h` | `BLTIN` · `USER` |
| `1Ch` | `50E7h` | `09h` | `NAM▶S` · `EDIT` · `MATH` · `OPS` · `CPLX` |
| `1Dh` | `50F3h` | `18h`, routine `4B24h` | noms de variables |
| `1Eh` | `50F6h` | `08h` | `cross` · `unitV` · `norm` · `dot` |
| `1Fh` | `5100h` | `08h` | `dim` · `Fill` · `►Pol` · `►Cyl` · `►Sph` · `►Rec` · `li►vc` · `vc►li` |
| `20h` | `5112h` | `09h` | `NAM▶S` · `MATH` · `OPS` · `CPLX` |
| `21h` | `511Ch` | `09h` | `NAM▶S` · `EDIT` · `MATH` · `OPS` · `CPLX` |
| `22h` | `5163h` | `03h` | `INSr` · `DELr` · `INSc` · `DELc` · `►REAL` |
| `23h` | `5128h` | `18h`, routine `4B28h` | noms de variables |
| `24h` | `512Bh` | `08h` | `det` · `ᵀ` · `norm` · `eigVl` · `eigVc` · `rnorm` · `cnorm` · `LU` · `cond` |
| `25h` | `514Bh` | `08h` | `dim` · `Fill` · `ident` · `ref` · `rref` · `aug` · `rSwap` · `rAdd` · `multR` · `mRAdd` · `randM` |
| `26h` | `513Fh` | `08h` | `conj` · `real` · `imag` · `abs` · `angle` |
| `27h` | `516Fh` | `09h` | `NAM▶S` · `MATH` · `OPS` · `CPLX` |
| `28h` | `51F1h` | `09h` | `NAM▶S` · `EDIT` |
| `29h` | `51F7h` | `18h`, routine `4B2Ch` | noms de variables |
| `2Ah` | `51FAh` | `19h`, routine `4B2Ch` | noms de variables |
| `2Bh` | `51FDh` | `03h` | `PAGE↓` · `PAGE↑` · `I/O` · `CTL` · `INSc` · `DELc` · `UNDEL` · `:` |
| `2Ch` | `520Fh` | `00h` | `Input` · `Prompt` · `Disp` · `DispG` · `DispT` · `ClTbl` · `Get` · `Send` · `getKy` · `ClLCD` · `"` · `Outpt` · `InpSt` |
| `2Dh` | `522Bh` | `00h` | `If` · `Then` · `Else` · `For` · `End` · `While` · `Repeat` · `Menu` · `Lbl` · `Goto` · `IS>` · `DS<` · `Pause` · `Return` · `Stop` · `DelVar` · `GrStl` · `LCust` |
| `2Eh` | `5251h` | `09h` | `VARS` · `WIND` · `ZOOM` · `Trace` · `DispG` · `MATH` · `DRAW` · `FORMT` · `DrEqu` · `StGDB` · `RcGDB` · `eval` · `StPic` · `RcPic` |
| `2Fh` | `526Fh` | `08h` | `y` · `x` · `xt` · `yt` · `t` · `r` · `θ` · `Q` · `Q'` · `t` · `FnOn` · `FnOff` · `Axes` · `QI` · `dTime` · `fldRes` |
| `30h` | `5291h` | `08h` | `xMin` · `xMax` · `xScl` · `yMin` · `yMax` · `yScl` · `tMin` · `tMax` · `tStep` · `θMin` · `θMax` · `θStep` · `tPlot` · `difTol` · `xRes` · `EStep` |
| `31h` | `52B3h` | `08h` | `ZInt` · `ZIn` · `ZOut` · `ZStd` · `ZPrev` · `ZFit` · `ZSqr` · `ZTrig` · `ZDecm` · `ZData` · `ZRcl` |
| `32h` | `52CBh` | `08h` | `fMin` · `fMax` · `arc` · `fnInt` |
| `33h` | `52D5h` | `08h` | `Shade` · `Line` · `Vert` · `Horiz` · `Circl` · `DrawF` · `PtOn` · `PtOff` · `PtChg` · `ClDrw` · `PxOn` · `PxOff` · `PxChg` · `PxTest` · `Text` · `TanLn` · `DrInv` |
| `34h` | `52F9h` | `09h` | `CALC` · `EDIT` · `PLOT` · `DRAW` · `VARS` · `FCST` |
| `35h` | `5307h` | `09h` | `CALC` · `EDIT` · `DRAW` · `FCST` |
| `36h` | `5632h` | `18h`, routine `4B34h` | noms de variables |
| `37h` | `532Dh` | `08h` | `OneVar` · `TwoVar` · `LinR` · `LnR` · `ExpR` · `PwrR` · `SinR` · `LgstR` · `P2Reg` · `P3Reg` · `P4Reg` · `StReg` |
| `38h` | `5347h` | `00h` | `INSi` · `DELi` · `Sortx` · `Sorty` · `CLRxy` |
| `39h` | `5353h` | `08h` | `x̄` · `σx` · `Sx` · `ȳ` · `σy` · `Sy` · `Σx` · `Σx²` · `Σy` · `Σy²` · `Σxy` · `RegEq` · `corr` · `a` · `b` · `n` · `minX` · `maxX` · `minY` · `maxY` · `Med` · `PRegC` · `Qrtl1` · `Qrtl3` · `tolMet` |
| `3Ah` | `53A7h` | `00h` | `HIST` · `SCAT` · `xyLIN▶` · `BOX` · `MBOX` · `DRREG` · `CLDRW` · `DrawF` · `STPIC` · `RCPIC` |
| `3Bh` | `53BDh` | `09h` | `CALC` · `VARS` · `PLOT` · `DRAW` · `fcstx` · `fcsty` · `Sortx` · `Sorty` |
| `3Ch` | `5311h` | `08h` | `OneVar` · `TwoVar` · `LinR` · `LnR` · `ExpR` · `PwrR` · `SinR` · `LgstR` · `P2Reg` · `P3Reg` · `P4Reg` · `StReg` · `ShwSt` |
| `3Dh` | `53CFh` | `08h` | `Hist` · `Scatter` · `xyline` · `Box` · `MBox` · `DrawF` · `ClDrw` · `StPic` · `RcPic` |
| `3Eh` | `53EFh` | `03h` | `CATLG` · `ALL` · `REAL` · `CPLX` · `LIST` · `VECTR` · `MATRX` · `STRNG` · `EQU` · `CONS` · `PRGM` · `GDB` · `PIC` · `STAT` · `WIND` |
| `3Fh` | `540Fh` | `03h` | `PAGE↓` · `PAGE↑` · `CUSTM` · `BLANK` |
| `40h` | `541Fh` | `03h` | `ALL` · `REAL` · `CPLX` · `LIST` · `VECTR` · `MATRX` · `STRNG` · `EQU` · `CONS` · `PRGM` · `GDB` · `PIC` |
| `41h` | `5439h` | `07h` | `y(x)=` · `WIND` · `ZOOM` · `TRACE` · `GRAPH` · `MATH` · `DRAW` · `FORMT` · `STGDB` · `RCGDB` · `EVAL` · `STPIC` · `RCPIC` |
| `42h` | `5455h` | `04h` | `BOX` · `ZIN` · `ZOUT` · `ZSTD` · `ZPREV` · `ZFIT` · `ZSQR` · `ZTRIG` · `ZDECM` · `ZDATA` · `ZRCL` · `ZFACT` · `ZOOMX` · `ZOOMY` · `ZINT` · `ZSTO` |
| `43h` | `5477h` | `04h` | `ROOT` · `dy/dx` · `∫f(x)` · `FMIN` · `FMAX` · `INFLC` · `YICPT` · `ISECT` · `DIST` · `ARC` · `TANLN` |
| `44h` | `548Fh` | `04h` | `Shade` · `LINE` · `VERT` · `HORIZ` · `CIRCL` · `DrawF` · `PEN` · `PTON` · `PTOFF` · `PTCHG` · `CLDRW` · `PxOn` · `PxOff` · `PxChg` · `PxTest` · `TEXT` · `TanLn` · `DrInv` |
| `45h` | `54B5h` | `07h` | `r(θ)=` · `WIND` · `ZOOM` · `TRACE` · `GRAPH` · `MATH` · `DRAW` · `FORMT` · `STGDB` · `RCGDB` · `EVAL` · `STPIC` · `RCPIC` |
| `46h` | `54D1h` | `04h` | `DIST` · `dy/dx` · `dr/dθ` · `ARC` · `TANLN` |
| `47h` | `54DDh` | `04h` | `Shade` · `LINE` · `VERT` · `HORIZ` · `CIRCL` · `DrawF` · `PEN` · `PTON` · `PTOFF` · `PTCHG` · `CLDRW` · `PxOn` · `PxOff` · `PxChg` · `PxTest` · `TEXT` · `TanLn` |
| `48h` | `5501h` | `07h` | `E(t)=` · `WIND` · `ZOOM` · `TRACE` · `GRAPH` · `MATH` · `DRAW` · `FORMT` · `STGDB` · `RCGDB` · `EVAL` · `STPIC` · `RCPIC` |
| `49h` | `551Dh` | `04h` | `DIST` · `dy/dx` · `dy/dt` · `dx/dt` · `ARC` · `TANLN` |
| `4Ah` | `552Bh` | `07h` | `Q'(t)=` · `WIND` · `INITC` · `AXES` · `GRAPH` · `FORMT` · `DRAW` · `ZOOM` · `TRACE` · `EXPLR` · `EVAL` · `STGDB` · `RCGDB` · `STPIC` · `RCPIC` |
| `4Bh` | `554Bh` | `04h` | `DrEqu` · `Shade` · `LINE` · `HORIZ` · `VERT` · `CIRCL` · `DrawF` · `PEN` · `PTON` · `PTOFF` · `PTCHG` · `CLDRW` · `PxOn` · `PxOff` · `PxChg` · `PxTest` · `TEXT` · `TanLn` |
| `4Ch` | `5571h` | `00h` | `Q` · `t` · `Q'` |
| `4Dh` | `557Dh` | `00h` |  |
| `4Eh` | `557Fh` | `03h` | `CLRa` · . · . · . · `SOLVE` |
| `4Fh` | `558Bh` | `03h` | `COEFS` · `STOa` |
| `50h` | `5591h` | `00h` | `GOTO` · . · . · . · `QUIT` |
| `51h` | `559Dh` | `00h` | . · . · . · . · `QUIT` |
| `52h` | `55A9h` | `03h` | `PREV` · `NEXT` · `CLRa` · . · `SOLVE` |
| `53h` | `55B5h` | `03h` | `COEFS` · `STOa` · `STOb` · `STOx` |
| `54h` | `55BFh` | `00h` | `x` · `y` · `INSf` · `DELf` · `SELCT` · `ALL+` · `ALL-` · `STYLE` |
| `55h` | `55D1h` | `00h` | `θ` · `r` · `INSf` · `DELf` · `SELCT` · `ALL+` · `ALL-` · `STYLE` |
| `56h` | `55E3h` | `00h` | `t` · `xt` · `yt` · `DELf` · `SELCT` · `INSf` · `ALL+` · `ALL-` · `STYLE` |
| `57h` | `55F7h` | `00h` | `t` · `Q` · `INSf` · `DELf` · `SELCT` · `ALL+` · `ALL-` · `STYLE` |
| `58h` | `560Dh` | `03h` | `INSi` · `DELi` · `►REAL` |
| `59h` | `5615h` | `00h` | . · . · . · . · `SOLVE` |
| `5Ah` | `5621h` | `18h`, routine `4B3Eh` | noms de variables |
| `5Bh` | `5635h` | `03h` | `PREV` · `NEXT` · `DELET` |
| `5Ch` | `563Dh` | `02h` | `SEND` · `RECV` · `SND85` |
| `5Dh` | `5657h` | `00h` | `BCKUP` · `PRGM` · `MATRX` · `GDB` · `ALL` · `LIST` · `VECTR` · `REAL` · `CPLX` · `EQU` · `CONS` · `PIC` · `WIND` · `STRNG` |
| `5Eh` | `5675h` | `00h` | `XMIT` · `SELCT` · `ALL+` · `ALL-` |
| `5Fh` | `567Fh` | `02h` | `XMIT` |
| `60h` | `5683h` | `02h` | `CONT` · `EXIT` |
| `61h` | `5689h` | `02h` | `R▶NAM` · `OVERW` · `SKIP` · `EXIT` |
| `62h` | `5693h` | `02h` | `EXIT` |
| `63h` | `5697h` | `02h` | `SKIP` · `EXIT` |
| `64h` | `569Dh` | `13h`, routine `4B42h` | noms de variables |
| `65h` | `56A0h` | `03h` | `GRAPH` · `WIND` · `ZOOM` · `TRACE` · `SOLVE` |
| `66h` | `56ACh` | `03h` | `EDIT` · `WIND` · `ZOOM` · `TRACE` · `SOLVE` |
| `67h` | `56BCh` | `00h` | `BOX` · `ZIN` · `ZOUT` · `ZFACT` · `ZSTD` |
| `68h` | `56C8h` | `03h` | `GRAPH` · `EDIT` · `ZOOM` · `TRACE` |
| `69h` | `56D2h` | `18h`, routine `4B46h` | noms de variables |
| `6Ah` | `56D5h` | `18h`, routine `4B4Ah` | noms de variables |
| `6Bh` | `57BAh` | `09h` | `RAM` · `DELET` · `RESET` · `TOL` · `ClrEnt` |
| `6Ch` | `57C6h` | `08h` | `ALL` · `MEM` · `DFLTS` |
| `6Dh` | `57CEh` | `00h` | . · . · . · `YES` · `NO` |
| `6Eh` | `56D8h` | `09h` | `LNGTH` · `AREA` · `VOL` · `TIME` · `TEMP` · `MASS` · `FORCE` · `PRESS` · `ENRGY` · `POWER` · `SPEED` |
| `6Fh` | `56F0h` | `08h` | `mm` · `cm` · `m` · `in` · `ft` · `yd` · `km` · `mile` · `nmile` · `lt‐yr` · `mil` · `Ang` · `fermi` · `rod` · `fath` |
| `70h` | `5710h` | `08h` | `ft²` · `m²` · `mi²` · `km²` · `acre` · `in²` · `cm²` · `yd²` · `ha` |
| `71h` | `5724h` | `08h` | `liter` · `gal` · `qt` · `pt` · `oz` · `cm³` · `in³` · `ft³` · `m³` · `cup` · `tsp` · `tbsp` · `ml` · `galUK` · `ozUK` |
| `72h` | `5744h` | `08h` | `sec` · `mn` · `hr` · `day` · `yr` · `week` · `ms` · `μs` · `ns` |
| `73h` | `5758h` | `08h` | `°C` · `°F` · `°K` · `°R` |
| `74h` | `5762h` | `08h` | `gm` · `kg` · `lb` · `amu` · `slug` · `ton` · `mton` |
| `75h` | `5772h` | `08h` | `N` · `dyne` · `tonf` · `kgf` · `lbf` |
| `76h` | `577Eh` | `08h` | `atm` · `bar` · `N⁄m²` · `lb⁄in²` · `mmHg` · `mmH₂O` · `inHg` · `inH₂O` |
| `77h` | `5790h` | `08h` | `J` · `cal` · `Btu` · `ft‐lb` · `kw‐hr` · `eV` · `erg` · `l‐atm` |
| `78h` | `57A2h` | `08h` | `hp` · `W` · `ftlb⁄s` · `cal⁄s` · `Btu⁄mn` |
| `79h` | `57AEh` | `08h` | `ft⁄s` · `m⁄s` · `mi⁄hr` · `km⁄hr` · `knot` |
| `7Ah` | `57DAh` | `03h` | `PAGE↓` · `PAGE↑` · `CUSTM` · `BLANK` |
| `7Bh` | `D1C3h` (RAM) | | |
| `7Ch` | `57E4h` | `09h` | `δ` · `tol` |
| `7Dh` | `5624h` | `03h` | `{` · `}` · `NAM▶S` · `"` · `OPS` · `►REAL` |
| `7Eh` | `5185h` | `03h` | `TABLE` · `TBLST` |
| `7Fh` | `51B9h` | `09h` | `IAuto` · `IAsk` |
| `80h` | `5387h` | `00h` | `PLOT1` · `PLOT2` · `PLOT3` · `PlOn` · `PlOff` |
| `81h` | `5393h` | `08h` | `SCAT` · `xyLIN▶` · `MBOX` · `HIST` · `BOX` |
| `82h` | `539Fh` | `08h` | `<E4>` · `<E5>` · `<E6>` |
| `83h` | `5579h` | `00h` | `Q` |
| `84h` | `5419h` | `03h` | `PAGE↓` · `PAGE↑` |
| `85h` | `518Fh` | `03h` | `TBLST` · `SELCT` · `x` · `y` |
| `86h` | `5199h` | `03h` | `TBLST` · `SELCT` · `θ` · `r` |
| `87h` | `51A3h` | `03h` | `TBLST` · `SELCT` · `t` · `xt` · `yt` |
| `88h` | `51AFh` | `03h` | `TBLST` · `SELCT` · `t` · `Q` |
| `89h` | `518Bh` | `03h` | `TABLE` |
| `8Ah` | `5645h` | `00h` | `MATRX` · `LIST` · `VECTR` · `REAL` · `CPLX` · `CONS` · `PIC` · `STRNG` |
| `8Bh` | `53E3h` | `08h` | `Plot1` · `Plot2` · `Plot3` · `PlOn` · `PlOff` |


### Les 140 menus à l'écran

Les planches suivantes montrent chaque menu ouvert sur l'écran de calcul par son numéro, avec le programme `OUVRE` du [chapitre 41](41_curiosites.md). Seule la rangée du bas est reproduite, avec ses cinq premières cases ; la flèche à droite signale des cases au-delà de la cinquième. Les menus de noms (`1Ah`, `1Dh`, `23h`, `29h`, `2Ah`, `64h`, `69h`, `6Ah`) montrent les variables présentes, ici les deux programmes du relevé ; `36h` et `5Ah` proposent `xStat`, `yStat` et `fStat` même sans liste.

![Menus 00h à 2Fh](images/26_menus_1.png)

![Menus 30h à 5Fh](images/26_menus_2.png)

![Menus 60h à 8Bh](images/26_menus_3.png)

### Les menus de la génération précédente

Trois menus ne sont ouverts que par des écrans que rien n'atteint ([chapitre 39](39_code_non_atteint.md)) :

| Menu | Cases | Ouvert par |
|---|---|---|
| `35h` | `CALC`, `EDIT`, `DRAW`, `FCST` | `06:6AD8h` (écran de calcul statistique abandonné) et `06:7585h` (ancien éditeur des listes) |
| `37h` | les commandes de régression, de `OneVar` à `StReg`, sans `ShwSt` | `06:6B2Dh` (écran de calcul statistique abandonné) |
| `38h` | `INSi`, `DELi`, `Sortx`, `Sorty`, `CLRxy` | `06:7557h` (ancien éditeur des listes) |

Le menu `35h` reprend la disposition du menu STAT de la TI-85 ; celui de la TI-86 est le `34h`, et ses régressions sont dans le `3Ch`, qui ajoute `ShwSt`. Le menu `35h` est le seul chemin vers l'écran de calcul statistique abandonné : sa case `CALC` est un article de genre 1 qui l'installe (`06:6AC2h`). Le [chapitre 41](41_curiosites.md) donne le programme qui ouvre ces menus et décrit ce que font ces écrans.

---
[Sommaire](README.md) | [Précédent](25_interpreteur_et_fonctions_numerotees.md) | [Suivant](27_variables.md)
