# 24. Contextes d'écran, erreurs et nombres

[Sommaire](README.md) | [Précédent](23_drapeaux_systeme.md) | [Suivant](25_interpreteur_et_fonctions_numerotees.md)

Trois mécanismes du noyau reviennent dans presque toutes les pages de la ROM : le contexte d'écran, qui dit quelles routines servent l'écran affiché, le filet d'erreur, qui ramène le programme en lieu sûr quand un calcul échoue, et le format des nombres.

## Les contextes d'écran

L'écran de calcul, l'éditeur de programmes, le graphe, les éditeurs de listes et de matrices sont autant de contextes. Chacun est décrit dans la ROM par un bloc de 13 octets : six adresses de routines, puis un octet de drapeaux. La ROM en contient 42.

| Page | Descripteurs |
|---|---|
| 01h | 4 |
| 03h | 1 |
| 04h | 4 |
| 06h | 16 |
| 09h | 3 |
| 0Ah | 2 |
| 0Bh | 8 |
| 0Ch | 4 |

### Installation

La routine `07D1h` de la page 0 reçoit dans HL l'adresse d'un descripteur. Elle copie les six adresses en RAM, de `C1A7h` à `C1B2h`, range le treizième octet en `C3F2h` et note en `C1B3h` la page de ROM en cours, lue sur le port 5. La case `C3F2h` est l'octet de drapeaux `(IY+13)`, que Texas Instruments nomme `appflags`. Une seconde entrée, `07CBh`, fait la même copie après avoir passé une autre valeur à la routine `3EBAh`.

Un exemple se lit en page 0Ch : la routine `506Dh` charge `508Dh` dans HL et appelle `07D1h`.

### Appel des six routines

Le noyau n'appelle jamais ces routines directement. Il passe par six relais de la page 0, qui chargent l'adresse rangée en RAM puis sautent en `06FFh`. Cette routine sauve la page courante, écrit sur le port 5 la page notée en `C1B3h`, appelle la routine et remet l'ancienne page.

| Case | Relais | Moment de l'appel |
|---|---|---|
| `C1A7h` | `070Eh` | dans la boucle des touches (`03A1h`, `0465h`), avec le code de la touche dans A |
| `C1A9h` | `06CAh` | à la sortie du contexte, première étape |
| `C1ABh` | `06D8h` | à la sortie du contexte, seconde étape |
| `C1ADh` | `06E6h` | au retour sur un écran que couvrait un écran ouvert par-dessus (`0670h`, `078Ch`, voir le [chapitre 37](37_ecrans_et_editeurs.md)) |
| `C1AFh` | `06FCh` | depuis la page 9, à l'affichage d'un message d'erreur (`6423h`) |
| `C1B1h` | `06EBh` | quand le nombre de rangées de menu change (`01:4872h`) : tout de suite si elles augmentent, au début de la boucle principale (`0285h`, bit 2 de `(IY+17)`) si elles diminuent |

La routine `06BBh` enchaîne les deux étapes de sortie, puis efface le bit 7 de `(IY+17)` et le bit 0 de `(IY+30)`. La case `C1B4h`, juste après la page, est lue à 53 endroits et comparée à des constantes (`98h` en `02A7h`) : elle porte le numéro du contexte courant.

Les calculatrices TI-83 Plus, documentées par Texas Instruments, ont une table de même forme : six adresses nommées `cxMain`, `cxPPutAway`, `cxPutAway`, `cxRedisp`, `cxErrorEP` et `cxSizeWind`, suivies de `cxPage`. L'ordre des appels relevé ici correspond à ces noms : la quatrième routine réaffiche l'écran, la sixième le redimensionne quand la place laissée par les menus change.

Une grande partie du code des pages 06h et 0Bh n'est atteinte que par ces descripteurs. Le désassemblage les suit comme des points d'entrée.

### Les descripteurs et leurs écrans

Le tableau donne chaque descripteur, la routine qui l'installe, puis les menus et les textes que l'on rencontre dans cette routine et dans les six routines du descripteur. Ces indices suffisent à nommer la plupart des écrans ; quand ils sont muets ou ambigus, la colonne Écran reste vide.

| Descripteur | Installé en | Menus | Textes | Écran |
|---|---|---|---|---|
| `01:402Bh` | `01:4000h` |  | « CATALOG », « 0abs » | catalogue des commandes (CATALOG) |
| `01:68D0h` | `01:6827h` |  |  | réglages de mode (MODE) |
| `01:6921h` | `01:68E0h`, `01:695Ah` |  |  | format du graphe (FORMT) |
| `01:692Eh` | `01:693Bh` |  |  | réglages d'un tracé statistique, sur le modèle de MODE |
| `03:7CFBh` | `03:7CD3h` |  |  | réponse à `Input` ou `InpSt` pendant un programme |
| `04:4CB6h` | `04:4BE7h`, `04:4C2Ch` |  |  | graphe et dessin |
| `04:7E77h` | `04:7E49h` | `6Dh` YES NO | « Are you sure? », « Mem cleared », « Defaults set » | confirmation d'une remise à zéro (« Are you sure? ») |
| `04:7E84h` | `04:7E4Eh` | `6Dh` YES NO | « Are you sure? », « Mem cleared », « Defaults set » | confirmation d'une remise à zéro |
| `04:7E91h` | `04:7E53h` | `6Dh` YES NO | « Are you sure? », « Mem cleared », « Defaults set » | confirmation d'une remise à zéro |
| `06:405Fh` | `06:4000h` |  | « AXES: FldOff », « AXES: SlpFld », « AXES: DirFld » | réglage des axes (AXES) |
| `06:4363h` | `06:4339h` | `1Ah` noms des constantes, `5Bh` PREV NEXT DELET | « CONSTANT », « Value= » | éditeur des constantes |
| `06:4529h` | `06:44D9h` | `58h` INSi DELi ►REAL, `5Ah` noms des listes | « INITIAL CONDITIONS », « LIST » | conditions initiales des équations différentielles |
| `06:4850h` | `06:47D5h` | `58h` INSi DELi ►REAL, `59h` SOLVE, `5Ah` noms des listes | « INTERPOLATE », « LIST » | écran INTERPOLATE |
| `06:52EFh` | `06:5F81h`, `06:52D6h` |  | « SIMULT », « Number », « POLY », « order » | saisie des systèmes SIMULT et des polynômes POLY |
| `06:586Ch` | `06:5836h` | `2Ah` noms des programmes | « PROGRAM », « Name= », « Sto » | éditeur de programmes |
| `06:5BE6h` | `06:5AF4h` |  | « ERR » | ligne de saisie d'un nom |
| `06:5ECDh` | `06:5E7Fh` | `68h` GRAPH ZOOM TRACE | « WINDOW », « SIMULT », « Number » | réglage de la fenêtre (WINDOW) |
| `06:5F99h` | `06:5FE9h` |  |  | coefficients d'un système SIMULT |
| `06:6817h` | `06:67FFh` | `58h` INSi DELi ►REAL, `5Ah` noms des listes | « LIST » | second éditeur de listes, choix du nom |
| `06:6824h` | `06:687Fh` | `58h` INSi DELi ►REAL | « LIST » | second éditeur de listes |
| `06:6AE1h` | `06:6AC2h` | `35h` , `37h` OneVar TwoVar LinR LnR ExpR |  | calculs statistiques (menu CALC) |
| `06:72A4h` | `06:727Eh` |  | « FORECAST: » | prévision statistique (FORECAST) |
| `06:7420h` | `06:7394h` | `36h` noms des listes | « xlist », « ylist » | éditeur des listes de statistiques, dans du code que rien n'atteint (menus `36h` et `38h`) |
| `06:7CEFh` | `06:7CDAh` |  | « TOLERANCE », « ZOOM FACTORS » | réglage de la tolérance |
| `06:7D18h` | `06:7D06h` |  | « ZOOM FACTORS » | facteurs de zoom (ZOOM FACTORS) |
| `09:4D5Dh` | `09:4B2Fh` |  | « Memory Backup » | écran LINK (touche kLinkIO) |
| `09:54A8h` | `09:5479h` | `7Bh`  | « CATALOG/VARIABLES », « DELETE » | liste des variables (VARS, CATALOG, MEM DELET) |
| `09:638Dh` | `09:631Eh` | `51h` QUIT |  | message d'erreur (GOTO, QUIT) |
| `0A:5705h` | `0A:5613h`, `0A:5A01h` |  |  | écran de calcul |
| `0A:6800h` | `0A:6777h` |  | « MEM FREE » | mémoire libre (MEM FREE) |
| `0B:41E6h` | `0B:4076h`, `0B:40F7h` |  |  | éditeur de listes (LIST EDIT, STAT EDIT) |
| `0B:5DA2h` | `0B:5496h`, `0B:54C6h` |  |  | table de valeurs (TABLE) |
| `0B:5DAFh` | `0B:5E81h` |  |  | table de valeurs, saisie d'une valeur de x |
| `0B:5DBCh` | `0B:6150h` |  |  | table de valeurs, équation modifiée depuis l'en-tête d'une colonne |
| `0B:666Bh` | `0B:6656h` |  |  | ligne des tracés (Plot1, Plot2, Plot3) en haut de l'éditeur des équations |
| `0B:684Ch` | `0B:680Ah`, `0B:682Fh` |  | « TABLE SETUP » | réglage de la table (TABLE SETUP) |
| `0B:6AE4h` | `0B:69D0h` |  | « STAT PLOTS » | tracés statistiques (STAT PLOTS) |
| `0B:6AF1h` | `0B:69A3h` | `80h` PLOT1 PLOT2 PLOT3 PlOn PlOff | « STAT PLOTS », « Xlist Name= », « Ylist Name= » | définition d'un tracé statistique (« Xlist Name= ») |
| `0C:508Dh` | `0C:506Dh` | `22h` INSr DELr INSc DELc ►REAL, `23h` noms des matrices | « MATRX » | éditeur de matrices |
| `0C:5804h` | `0C:5774h` | `1Dh` noms des vecteurs | « eqn: », « VECTOR » | solveur (« eqn: ») |
| `0C:5F22h` | `0C:5F0Eh` | `1Dh` noms des vecteurs, `58h` INSi DELi ►REAL | « VECTOR » | éditeur de vecteurs |
| `0C:60CDh` | `0C:608Bh` |  |  | éditeur des équations du graphe (y(x)=) |

Le descripteur `0A:5705h` est celui de l'écran de calcul ([chapitre 36](36_ecran_de_calcul.md)) : sa routine des touches exécute la ligne quand on appuie sur ENTER. Le [chapitre 37](37_ecrans_et_editeurs.md) relie ces descripteurs aux numéros d'écran et aux touches ou aux menus qui les ouvrent. 

![Are you sure?](images/24_are_you_sure.png)

*La confirmation d'une remise à zéro (2nd MEM, RESET, ALL) : « Are you sure? » et le menu `6Dh`, YES et NO.*

## Le filet d'erreur

Une routine qui lance un calcul risqué pose d'abord un filet. Si une erreur survient plus bas, quelle que soit la profondeur des appels, l'exécution reprend à l'adresse donnée au moment de la pose, avec le numéro de l'erreur dans A.

| Routine | Entrée système | Rôle |
|---|---|---|
| `0F41h` | `41A1h` | pose un filet ; HL donne l'adresse de reprise |
| `0F13h` | `4199h` | lève l'erreur dont le numéro est dans A |
| `0F16h` | `419Ch` | lève de nouveau l'erreur déjà notée en `C381h` |
| `0F67h` | `41A4h` | retire le filet posé en dernier |

### Pose

`0F41h` empile cinq mots sur la pile du processeur : l'adresse de reprise, la page de ROM en cours (lue sur le port 5), l'adresse du filet précédent (`C382h`), puis la profondeur de deux piles internes, calculée comme `(D28Dh) - (D28Bh)` et `(D291h) - (D28Fh)`. L'adresse de ce bloc est rangée en `C382h`. Les filets forment ainsi une chaîne : chacun garde l'adresse du précédent.

### Levée d'une erreur

`0F13h` range le numéro en `C381h`, écrit `C0h` sur le port 7, ce qui relâche les deux fils du link, et efface deux drapeaux. Elle recharge ensuite le pointeur de pile depuis `C382h` : tout ce qui a été empilé depuis la pose est abandonné d'un coup. Elle remet les deux piles internes à la profondeur notée, rétablit le filet précédent et la page de ROM, puis saute à l'adresse de reprise avec le numéro de l'erreur dans A.

### Retrait

`0F67h` dépile le bloc sans rien exécuter et rétablit le filet précédent. Une routine qui s'est terminée sans erreur l'appelle avant de revenir.

La ROM pose ainsi 106 filets : chaque fois, l'adresse de reprise est chargée dans HL juste avant l'appel de `0F41h`. Le code placé à ces adresses ne s'exécute qu'après une erreur, et un parcours qui ne suit que les appels et les sauts ne l'atteint pas. Dans les listings, chacune de ces adresses porte la mention « reprise après une erreur » et l'adresse où le filet est posé. Les six cases de routines de contexte (`C1A7h` à `C1B1h`) reçoivent de la même façon, en 56 endroits, des adresses de routines rangées par `LD (C1A7h),HL` et les suivantes.

La boucle principale pose elle-même un filet en `07BCh`, avec sa propre adresse comme reprise : une erreur que personne n'a interceptée ramène donc toujours à la boucle des touches. L'installateur des extensions fait de même en page 0Dh (`5783h`).

### Numéros et messages

Le numéro d'une erreur tient dans les sept bits de poids faible de A. La routine `64DFh` de la page 09h relit `C381h`, garde ces sept bits et prend le message dans la table d'adresses `6564h`, qui en compte 38. Le numéro est affiché en décimal par `6510h`. Les numéros `25h` à `28h` donnent tous « LINK » ; au-delà, le message est « ? ».

La page 0 contient 35 petites entrées, de `0E84h` à `0F11h`, qui chargent un numéro dans A et sautent en `0F13h`, directement ou par l'entrée voisine. La plupart mettent aussi le bit 7. Celles de « GRAPH WINDOW », « ZOOM » et « LINK » le laissent à zéro, comme la seconde entrée de « MEMORY » (`0ECDh`), qui ne lève l'erreur que si le bit 2 de `(IY+19)` est mis. Les autres numéros n'ont pas d'entrée en page 0. SINGULARITY (26) est pourtant levée : le solveur de la page 05h charge `9Ah` dans A et saute en `0F13h` sans passer par une entrée (`05:7684h`, voir le [chapitre 34](34_calcul_numerique.md)). LABEL (22) aussi : `Goto` charge `96h` et saute en `0F13h` quand l'étiquette n'existe pas dans le programme (`03:49B9h`).

Le bit 7 sert à l'écran d'erreur. En `6336h`, page 09h, un numéro sans ce bit fait toujours demander le menu `51h`. Avec ce bit, la routine demande le menu `50h`, sauf dans deux cas qu'elle teste à part et qui ramènent au menu `51h`. Le menu `50h` propose GOTO et QUIT, le menu `51h` QUIT seul (voir le [chapitre 26](26_menus.md)).

![ERROR 07 SYNTAX](images/24_erreur.png)

*Une erreur de syntaxe, numéro 7 avec le bit 7 : le menu `50h` propose GOTO et QUIT.*

| Numéro | Message | Entrée de la page 0 | A | Entrée système |
|---|---|---|---|---|
| 1 | OVERFLOW | `0E90h` | `81h` | `4136h` |
| 2 | DIV BY ZERO | `0E94h` | `82h` | `4139h` |
| 3 | SINGULAR MAT | `0E98h` | `83h` | `413Ch` |
| 4 | DOMAIN | `0E9Ch` | `84h` | `413Fh` |
| 5 | INCREMENT | `0EA0h` | `85h` | `4142h` |
| 6 | BREAK | `0EE9h` | `86h` | `417Bh` |
| 7 | SYNTAX | `0EA4h` | `87h` | `4145h` |
| 8 | NUMBER BASE | `0EA8h` | `88h` | `4148h` |
| 9 | MODE | `0EACh` | `89h` | `414Bh` |
| 10 | DATA TYPE | `0EB0h` | `8Ah` | `414Eh`, `60F7h` |
| 11 | ARGUMENT | `0EB4h` | `8Bh` | `4151h` |
| 12 | DIM MISMATCH | `0EB8h` | `8Ch` | `4154h` |
| 13 | DIMENSION | `0EBCh` | `8Dh` | `4157h` |
| 14 | UNDEFINED | `0EC0h` | `8Eh` | `415Ah` |
| 15 | MEMORY | `0EC4h` | `8Fh` | `415Dh`, `4160h` |
| 15 | MEMORY | `0ECDh` | `0Fh` | `4166h` |
| 16 | RESERVED | `0ED1h` | `90h` | `4169h` |
| 17 | INVALID | `0ED5h` | `91h` | `416Ch` |
| 18 | ILLEGAL NEST | `0ED9h` | `92h` | `416Fh` |
| 19 | BOUND | `0EDDh` | `93h` | `4172h` |
| 20 | GRAPH WINDOW | `0EE1h` | `14h` | `4175h` |
| 21 | ZOOM | `0EE5h` | `15h` | `4178h` |
| 22 | LABEL | aucune | | |
| 23 | STAT | `0EEDh` | `97h` | `417Eh` |
| 24 | CONVERSION | `0EF1h` | `98h` | `4181h` |
| 25 | SOLVER | `0EF5h` | `99h` | `4184h` |
| 26 | SINGULARITY | aucune | | |
| 27 | NO SIGN CHNG | `0EF9h` | `9Bh` | `5732h` |
| 28 | ITERATIONS | `0EFDh` | `9Ch` | `4187h` |
| 29 | BAD GUESS | `0F01h` | `9Dh` | `418Ah` |
| 30 | DIF EQ SETUP | `0F05h` | `9Eh` | `418Dh` |
| 31 | DIF EQ MATH | aucune | | |
| 32 | POLY | `0F09h` | `A0h` | `4190h` |
| 33 | TOL NOT MET | `0F0Dh` | `A1h` | `4193h` |
| 34 | STAT PLOT | `0E8Ch` | `22h` | `4133h` |
| 35 | AXES | `0E84h` | `23h` | `412Dh` |
| 36 | FLD-ORDER | `0E88h` | `A4h` | `4130h` |
| 37 | LINK | `0F11h` | `25h` | `4196h` |

## Les nombres

### Format

Un nombre réel occupe 10 octets.

| Octets | Contenu |
|---|---|
| 1 | signe : `00h` positif, `80h` négatif |
| 2 | exposant, poids faible d'abord, décalé de `FC00h` |
| 7 | 14 chiffres décimaux, deux par octet, le premier étant le chiffre des unités |

La constante e, rangée en page 0Ah à l'adresse `55F9h`, se lit ainsi :

`00 00 FC 27 18 28 18 28 45 90` : signe positif, exposant `FC00h` soit 0, chiffres 2,7182818284590.

Les nombres sont rangés en décimal : 0,1 est représenté exactement.

### Constantes de la ROM

Le classement de la ROM reconnaît 104 constantes à ce format. Elles sont listées dans `asm/` avec leur valeur en clair.

| Page | Constantes |
|---|---|
| 00h | 4 |
| 02h | 2 |
| 03h | 16 |
| 04h | 7 |
| 05h | 23 |
| 08h | 5 |
| 0Ah | 43 |
| 0Ch | 4 |

La page 0Ah, celle des fonctions mathématiques, en porte le plus. Les mantisses de 16 chiffres sans signe ni exposant rangées à partir de `4B26h` (arcs tangentes de 10^-k et corrections de gain des rotations) sont décrites au [chapitre 29](29_fonctions_mathematiques.md).

### Du nombre au texte

La mise en texte d'un réel passe par `07:4CC6h`, qui choisit la base d'après les modes (`07:51C9h`, table `07:51D8h`), puis, en décimal, par `07:4FA2h`. L'appelant donne dans A le nombre de caractères permis : 19 pour un résultat de l'écran de calcul (`07:47CAh`), 10 pour une ligne de l'écran des statistiques (`06:70A5h`). Le texte est écrit dans OP3 et se termine par un octet nul ; sa longueur revient dans BC. Le nombre est gardé en OP5 pendant le travail et remis dans OP1 à la fin.

Les règles se lisent dans le code et se vérifient à l'écran :

| Mode | Règle | Exemples |
|---|---|---|
| Normal, Float | 12 chiffres significatifs au plus, arrondis ; les zéros de fin disparaissent, et aucun zéro n'est écrit devant le point. L'écriture scientifique prend le relais dès que la valeur atteint 10^12 (`07:50BAh`) ou descend sous 10^-3 (`07:4FF4h`) | 1/3 donne `.333333333333`, 0,001 donne `.001`, 0,0001 donne `1ᴇ-4`, 10^12 donne `1ᴇ12`, 12345678901234 donne `1.23456789012ᴇ13` |
| Sci | mantisse de 1 à moins de 10, 12 chiffres au plus | 1/3 donne `3.33333333333ᴇ-1`, 123,456 donne `1.23456ᴇ2`, -0,5 donne `-5ᴇ-1` |
| Eng | exposant multiple de 3 (`07:501Dh`), mantisse de 1 à moins de 1000 | 1/3 donne `333.333333333ᴇ-3`, 10^13 donne `10ᴇ12`, 123,456 donne `123.456ᴇ0` |
| Fix n | exactement n décimales, zéros compris ; le nombre de décimales est en `D148h`, qui vaut `FFh` en Float. En notation normale, les deux seuils restent valables | en Fix 2 : 1/3 donne `.33`, -0,5 donne `-.50`, 0,001 donne `.00`, 0,0001 donne `1.00ᴇ-4` |

Le signe moins d'un nombre négatif est le caractère `1Ah`, le petit E de l'exposant le caractère `1Bh` (`07:5081h`), le point le caractère `2Eh`. Quand la place manque, des décimales tombent, et le signe moins compte dans la place permise (`07:4FE3h`) : sur l'écran des statistiques, une somme de 990 702 474,32 s'écrit `990702474`.

Les champs modifiables de plusieurs écrans passent par une variante : le bit 0 de `(IY+12)` est mis (`07:4CBAh`, `07:574Ah`, `07:579Bh`, `06:411Fh`), et le texte garde jusqu'à 14 chiffres, sans tenir compte du mode Fix. C'est le cas des valeurs de l'écran du solveur, de l'éditeur des constantes et des réglages des axes : dans le solveur, 1/3 s'affiche `.33333333333333`, même en Fix 2. La commande RCL de la ligne de saisie, elle, recopie le texte tel qu'il s'afficherait sur l'écran : en Fix 2, rappeler une variable qui vaut 1/3 écrit `.33` dans la ligne, et le calcul qui suit ne connaît plus que ces deux décimales.

Un nombre complexe passe par `07:51E0h`, qui écrit les deux parties séparées par une virgule (`2Ch`), après conversion en module et argument quand le mode polaire est choisi (bit 5 de `(IY+11)`, `07:51EDh`).

### Registres de calcul

Tous les calculs passent par six registres de 11 octets, nommés `_OP1` à `_OP6` par Texas Instruments et placés de `C089h` à `C0CAh`. Un registre reçoit un nombre de 10 octets. Le onzième prolonge la mantisse de deux chiffres pendant certains calculs : la boucle de la division (`0A:42CAh`) compare et soustrait les mantisses avec cet octet, et produit 15 chiffres, ou 16 quand le bit 6 de `(IY+14)` est mis. La routine `0A:5040h` remet à zéro celui de OP1 et de OP2, et la mise en texte d'un nombre efface celui de OP1 (`07:4FB8h`). `_RNDGUARD` (`0A:4459h`, relais `3800h`) ramène l'exposant de OP1 à 0, arrondit à 11 décimales puis remet l'exposant : le nombre garde 12 chiffres significatifs, autant que l'écran en montre.

`_OP1` sert aussi à nommer une variable. La recherche d'une variable (`RST 10h`) attend la longueur du nom en `C08Ah` et ses caractères à partir de `C08Bh`. Elle rend le type de la variable en `C089h` et l'adresse de ses données dans B, D et E.

---
[Sommaire](README.md) | [Précédent](23_drapeaux_systeme.md) | [Suivant](25_interpreteur_et_fonctions_numerotees.md)
