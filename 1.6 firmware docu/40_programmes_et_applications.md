# 40. Programmes : écriture, rangement, transfert et applications

[Sommaire](README.md) | [Précédent](39_code_non_atteint.md) | [Suivant](41_curiosites.md)

Un programme de TI-86 n'a pas la même forme quand on l'écrit et quand il tourne : il est rangé comme du texte après chaque modification, puis converti en jetons à son premier lancement. Le câble le transporte sous la forme où il se trouve. Les applications de Texas Instruments ajoutent par-dessus leurs menus et leurs fonctions, sans toucher à la ROM. Les mécanismes de base sont décrits ailleurs : mémoire et pages au [chapitre 20](20_carte_de_la_memoire.md), variables au [chapitre 27](27_variables.md), tampon d'édition au [chapitre 38](38_tampon_d_edition.md), paquets du câble au [chapitre 8](08_port_link.md), programmes au nom réservé au [chapitre 17](17_extensions_et_programmes_officiels.md).

## Où les programmes sont rangés

Aucun programme n'est écrit dans la mémoire du système. Sur une TI-86 de série, le système est dans une ROM masquée, que rien ne peut modifier. La carte étudiée ici est un prototype : sa ROM est une mémoire flash de 256 Ko que le chargeur de la page 0Fh sait réécrire ([chapitre 9](09_chargeur_flash.md)), mais cette flash ne contient que le système. Les programmes, comme toutes les variables, vivent dans les 128 Ko de RAM, que les piles gardent en vie quand la machine est éteinte.

La flash se découpe en 16 pages de 16 Ko. La page 0 est toujours visible de `0000h` à `3FFFh` ; une seule autre page à la fois se place de `4000h` à `7FFFh`, choisie par le port 5 ([chapitre 21](21_carte_de_la_rom.md) pour le détail octet par octet).

| Page | Contenu |
|---|---|
| `00h` | noyau : démarrage, interruptions, clavier, relais entre pages, recherche des variables, gestion des erreurs |
| `01h` | texte en grande et petite police, menus et leurs libellés, tables de touches |
| `02h` | calcul sur les listes, matrices et autres objets composés, fonctions du langage |
| `03h` | interpréteur du TI-BASIC : exécution des commandes et des programmes |
| `04h` | graphique : tracé, curseur, zooms |
| `05h` | calcul numérique : solveur, intégrale, équations différentielles, valeurs propres |
| `06h` | écrans de résultats et d'édition, dont l'éditeur de programmes |
| `07h` | jetons : tables des noms, passage du texte aux jetons et retour |
| `08h` | régressions statistiques, images et bases graphiques, zooms, copies de blocs en RAM paginée, lecture directe du clavier |
| `09h` | port link, messages d'erreur, tampon d'édition |
| `0Ah` | fonctions mathématiques, mise en forme des nombres, écran de calcul |
| `0Bh` | éditeurs de listes, de statistiques et de tables |
| `0Ch` | conversions d'unités, dessins des caractères, éditeurs de matrices, de vecteurs et des équations du graphe, solveur à l'écran |
| `0Dh` | table des appels système, applications installées, programmes au nom réservé |
| `0Eh` | vide : tous les octets valent `FFh` |
| `0Fh` | chargeur flash du prototype |

La RAM se découpe en 8 pages de 16 Ko. La page 0 est fixe de `C000h` à `FFFFh` ; les sept autres passent une à une de `8000h` à `BFFFh`, choisies par le port 6.

| Zone | Rôle |
|---|---|
| page 0 de la RAM | variables du système, écran, pile du processeur ; à partir de `D748h`, la zone où tout programme assembleur est recopié avant de tourner ; sous `FA70h`, en descendant, les tables des applications installées |
| pages 1 à 7 | données des variables, du bas vers le haut |
| page 7, à partir de `BFFFh` | table des variables, du haut vers le bas |

La place libre est l'écart entre la fin des données et le bas de la table (`1BF8h`). C'est ce nombre que l'écran MEM affiche sous « MEM FREE ».

## Écrire un programme

1. Dans le menu PRGM, EDIT ouvre l'écran `08h` (`06:5830h`). Il affiche « PROGRAM » et une ligne de saisie pour le nom (`06:5DD2h`).
2. Le nom tapé est cherché dans la table des variables. S'il désigne un programme, l'édition s'ouvre sur lui. S'il ne désigne rien, un programme vide est créé : type `12h`, taille 0 (`06:5892h`, création `1F94h`). Un manque de place donne l'erreur MEMORY, un nom déjà pris par une variable d'un autre type l'erreur DATA TYPE.
3. Le programme doit pouvoir s'éditer (`1B62h`, entrée système `46ABh`). Un programme dont les données commencent par `8Eh 28h`, assembleur compilé, ou par `8Eh 29h`, BASIC fermé à l'éditeur (voir plus bas), est refusé avec l'erreur INVALID (`06:58A7h`).
4. L'ouverture (`09:6291h`) prépare le tampon d'édition ([chapitre 38](38_tampon_d_edition.md)) : les données de toutes les variables placées après le programme montent contre la table des variables, et toute la place libre devient un trou derrière le texte. Si le programme est rangé en jetons, il est reconverti en texte (`07:67B5h`, relais `30DAh`) ; s'il est déjà en texte, l'octet nul de tête est retiré. Pendant l'édition, son entrée dans la table prend le type `15h`, les trois bits hauts de l'octet de type étant conservés (`09:62C5h`).
5. Chaque caractère tapé s'insère au curseur, dans le trou. Une fonction comme `sin` se tape lettre par lettre, ou par un menu qui tape son nom ([chapitre 26](26_menus.md)). Une fin de ligne est le caractère `D6h`, affiché comme un deux-points en début de ligne.
6. Il n'y a pas de commande « enregistrer » : quitter l'écran suffit, par EXIT, QUIT ou l'ouverture d'un autre écran. La routine de sortie de l'éditeur (`06:5A74h`) place un octet nul en tête du texte, puis referme le tampon (`09:62CFh`) : la nouvelle taille est écrite dans les deux octets de tête et les données des autres variables redescendent. L'octet de type redevient `12h` (`06:5AA7h`).

Un programme tout juste écrit est donc rangé comme du texte, tel qu'il a été tapé, précédé d'un octet nul.

## Du texte aux jetons, au premier lancement

L'interpréteur ne lit pas de texte : il lit des jetons, un code par instruction ou par fonction ([chapitre 14](14_ti_basic.md)). La conversion se fait au moment de lancer le programme. Qu'il soit appelé par son nom (`03:59FFh`) ou par `Asm(` (`0D:5804h`), la ROM passe d'abord par `07:6839h` (relais `3134h`). Si le premier octet des données n'est pas nul, le programme est déjà en jetons et rien ne se passe. S'il est nul, la routine ouvre le tampon d'édition sur le programme, retire l'octet nul, convertit tout le texte en jetons (`07:5CA5h`) et referme le tampon. Un manque de place pendant la conversion donne l'erreur MEMORY (`07:6867h`).

Le programme change ainsi de forme et de taille une seule fois, à son premier lancement après chaque modification : les lancements suivants le trouvent en jetons. Rouvrir l'éditeur fait le chemin inverse. La place affichée par l'écran MEM pour un programme peut donc changer après son premier lancement. Les équations passent par la même routine (`03:650Dh`, `03:7C0Fh`).

Une erreur dans un programme affiche un écran avec GOTO et QUIT. Quand le programme ne peut pas s'ouvrir dans l'éditeur, l'écran ne propose que QUIT (`09:6351h`, même test `1B62h`).

### La boucle de conversion

La conversion (`07:5CA5h`) travaille dans le tampon d'édition ([chapitre 38](38_tampon_d_edition.md)). Elle ajoute d'abord un octet `FFh` à la fin du texte, qui sert de borne, puis ramène le curseur au début (`2BDCh`) : tout le texte se trouve alors après le trou. Elle le lit ensuite de gauche à droite (`2B8Eh`) et insère chaque jeton au curseur (`2C00h`), donc devant le trou. Le texte d'un mot traduit disparaît quand la fin du trou avance par-dessus (`5FF2h`). Les caractères gardés en clair, ceux d'un nombre, d'un nom ou d'une chaîne, passent un à un devant le trou (`2C06h`).

Si le texte, une fois retiré son octet nul de tête, commence encore par un octet nul, les jetons `8Eh 29h` sont écrits en premier : c'est la marque d'un programme fermé à l'édition, décrite plus bas. La boucle traduit ensuite un mot à la fois (`5CFDh`) jusqu'à la borne, qu'elle efface (`30AAh`). Avant chaque écriture, `5F64h` vérifie que le trou garde la place voulue. Quand elle manque, la conversion s'arrête et lève le bit 2 de `(IY+19)`, ce qui donne l'erreur MEMORY.

### Le découpage en mots

Pour chaque mot, `5CFDh` demande à `07:601Fh` la nature et la longueur du mot qui commence au curseur. Cette routine est un interprète : elle exécute un petit programme de 539 instructions de 16 bits, rangé en `07:792Fh`. Les 4 bits bas d'une instruction donnent l'opération, les 12 bits hauts son argument.

| Opération | Effet |
|---|---|
| 1 | retient une autre voie, avec la position atteinte dans le texte, puis passe à l'instruction suivante ; la voie retenue est à l'argument, compté en instructions et signé, depuis l'instruction elle-même. Avec l'argument `FFFh`, avale plutôt autant de caractères que possible de l'ensemble testé juste avant. Dans les deux cas, une minuscule cesse de valoir sa majuscule |
| 2 | saut, compté de la même façon |
| 4 | fin d'un motif : si le texte reconnu est plus long que le meilleur trouvé jusque-là, il le remplace, avec le numéro de classe donné par l'argument ; la lecture reprend à la dernière voie retenue |
| 5 | le caractère suivant doit être celui de l'argument ; sinon la lecture reprend à la dernière voie retenue |
| 6 | le caractère suivant doit appartenir à l'ensemble dont l'argument donne le numéro ; sinon la lecture reprend à la dernière voie retenue |
| 7 | à partir d'ici, une lettre minuscule vaut aussi sa majuscule |
| 0 | fin : la routine rend la classe et la longueur du meilleur texte reconnu |
| 8 à 15 | un caractère quelconque |

Le programme aligne 89 motifs, un par classe. Chacun commence par une opération 1 qui retient le motif suivant : tous sont donc essayés, et le plus long texte reconnu gagne. À longueur égale, le premier de la liste l'emporte, puisque la comparaison est stricte (`07:60CBh`). Les voies retenues forment une pile, et celles que la lecture du programme a déjà dépassées sont oubliées à chaque pas (`07:6040h`). Le dernier motif accepte n'importe quel caractère : un mot fait toujours au moins un caractère. Une table de 90 octets, en `07:77D5h`, donne le code de chaque classe, soit un jeton d'un octet, soit une catégorie que `5CFDh` traite ensuite.

Les ensembles sont huit tableaux de 256 bits, un bit par caractère, en `07:782Fh` :

| Ensemble | Caractères |
|---|---|
| 0 | `0` et `1` |
| 1 | `0` à `7` |
| 2 | `0` à `9` |
| 3 | `0` à `9`, et les chiffres hexadécimaux `A` à `F` de la police (`0Ah` à `0Fh`) |
| 4 | les lettres : `A` à `Z`, `a` à `z`, les lettres grecques et accentuées de la police (`8Ah` à `B5h`, `BBh` à `C3h`, `C5h` à `CAh`, `D4h`) |
| 5 | l'ensemble 4, plus les chiffres, les chiffres hexadécimaux, le petit 2 de `H₂O` (`82h`) et les signes des noms d'unités (`D1h` à `D5h`, dont ⁄, ‐, ² et ³) |
| 6 | `1` à `9` |
| 7 | `0` à `5` |

Les motifs, groupés par famille :

| Classes | Texte reconnu | Code rendu |
|---|---|---|
| 1 à 9 | un nombre : binaire (`0` et `1`, suivis ou non du petit b, `01h`), octal (`0` à `7`, petit o, `02h`), décimal (avec point, exposant ᴇ `1Bh` suivi ou non du signe ⁻ `1Ah`, petit d `03h`), hexadécimal (petit h, `04h`), ou degrés, minutes et secondes séparés par des apostrophes | `44h` |
| 10 | `x`, `y`, `t`, `r`, `θ`, `Q1` à `Q9`, `QI1` à `QI9`, `eqn`, `exp` | `32h` |
| 11, 12 | `y1` à `y99`, `xt1` à `xt99`, `yt1` à `yt99`, `r1` à `r99`, `Q'1` à `Q'9` | `3Bh` |
| 13 à 24 | `Σx`, `Σy`, `Σxy`, `Σx²`, `Σy²`, `σx`, `σy`, `Sx`, `Sy`, `x̄`, `ȳ`, `Ans`, `a`, `b`, `corr`, `n`, `RegEq`, `PRegC`, `fnIntErr` | `3Ch` |
| 25 | un guillemet | `2Dh`, début de chaîne |
| 26 à 35 | `►Bin`, `►Cyl`, `►Dec`, `►DMS`, `►Frac`, `►Hex`, `►Oct`, `►Pol`, `►Rec`, `►Sph`, en majuscules ou en minuscules | le jeton, de `01h` à `0Ah` |
| 36 | ► seul | `3Eh`, flèche de conversion |
| 37 à 64, 77 à 83 | un signe ou un opérateur : √, ⁻¹, ², ∠, °, ʳ, ᵀ, ≤, ≠, ≥, ⁻, →, ₁₀^, `e^`, `!`, `%`, parenthèses, crochets, accolades, `*`, `+`, virgule, `-`, `/`, `:`, `<`, `==`, `=`, `>`, `^`, π, ˣ√ | le jeton |
| 65 à 76 | un nom qui contient un signe : `cos⁻¹`, `cosh⁻¹`, `DS<`, `Eq►St`, `IS>`, `li►vc`, `vc►li`, `sin⁻¹`, `sinh⁻¹`, `St►Eq`, `tan⁻¹`, `tanh⁻¹`, en majuscules ou en minuscules | le jeton |
| 84, 85 | une lettre suivie de lettres et de chiffres (ensembles 4 puis 5) ; `Q'` seul | `33h`, mot à chercher |
| 86 | la fin de ligne (`D6h`) | `6Fh` |
| 87 | une espace | sautée |
| 88, 89 | `Q'` suivi de lettres ou de chiffres ; tout autre caractère | `FFh`, échec |

La règle du plus long explique quelques cas. `x` seul donne la classe 10, mais `xy` forme un mot de deux lettres, qui devient le nom d'une variable. `a` seul est le résultat statistique `a` (classe 18, placée avant les mots), alors que `ab` est un nom de variable. `Q'10` ne s'arrête pas à `Q'1` : le motif d'échec reconnaît les quatre caractères.

### Ce que devient chaque mot

Selon le code rendu, `5CFDh` écrit :

- un nombre (`44h`) : le jeton, les chiffres en clair, puis un octet nul. Le bit 0 de `(IY+19)` retient que le mot était un nombre ; une espace ne le remet pas à zéro. Un nombre qui suit un nombre, comme dans `3 4`, n'a pas de sens : le reste de l'instruction est gardé en clair après `FFh` et une espace (`5F35h`) ;
- `32h`, `3Bh`, `3Ch` : le code, la longueur du nom, puis le nom ;
- une chaîne (`2Dh`) : le jeton, puis les caractères qui suivent le guillemet, jusqu'au guillemet fermant (retiré), jusqu'à la flèche →, ou jusqu'à la fin de la ligne ou du texte, puis un octet nul. `"HI→A` devient ainsi `2D 48 49 00 0B 33 41` ;
- la flèche de conversion (`3Eh`) : le traitement décrit plus bas ;
- un échec (`FFh`) : le code `FFh`, le reste de l'instruction en clair jusqu'au deux-points, à la fin de ligne ou à la fin du texte, puis un octet nul (`5F43h`). Ce texte lèvera l'erreur SYNTAX à l'exécution ([chapitre 14](14_ti_basic.md)) ;
- un jeton d'un octet : le jeton seul.

Un mot (`33h`) de plus de 8 caractères échoue tout de suite (`5FCDh`). Les autres sont cherchés dans cinq listes, dans cet ordre :

| Ordre | Liste | Comparaison | Écriture |
|---|---|---|---|
| 1 | 180 mots du langage à jeton d'un octet (`07:6B7Dh`), de `abs` à `ZTrig` | majuscules et minuscules confondues ; les espaces des noms rangés, comme celle de `sin `, sont ignorées | le jeton |
| 2 | 62 variables intégrées (`07:771Dh`), comme `xMin`, `xStat` ou `e` | exacte | `3Dh`, puis le numéro de la variable |
| 3 | 47 mots à jeton de deux octets (`07:732Fh`), comme `PxOn` ou `AsmComp` | majuscules et minuscules confondues | `8Eh`, puis le code |
| 4 | 8 résultats (`07:77C4h`) : `Med`, `Qrtl1`, `Qrtl3`, `maxX`, `maxY`, `minX`, `minY`, `tolMet` | exacte | `3Ch`, la longueur, le nom |
| 5 | les fonctions des applications installées (`07:6225h`, voir plus bas) | majuscules et minuscules confondues | `8Eh 32h`, le numéro, l'octet d'index, la longueur, le nom |

Les listes sont triées et parcourues par dichotomie (`07:6178h`). Chaque nom y est suivi d'un octet nul et de son code. Un mot absent des cinq listes devient un nom de variable : le code `32h` plus sa longueur, puis ses lettres. Ainsi `DISP 5` et `Disp 5` donnent tous deux `E9 44 35 00`, alors que `XSTAT` n'est pas `xStat` et devient le nom d'une variable.

Trois mots ont un traitement à part :

- `AsmPrgm` n'est accepté qu'au tout début du texte (`5DF8h`, le curseur doit être au début du tampon). Il donne `8Eh 27h`, puis tout le reste du texte est recopié sans conversion, suivi d'un octet nul. Ailleurs, il échoue ;
- `Lbl` et `Goto` : `Goto` reçoit deux octets nuls, où s'inscrira plus tard l'emplacement de l'étiquette ([chapitre 14](14_ti_basic.md)). Le nom de l'étiquette vient ensuite, après d'éventuelles espaces : il doit former un mot de 1 à 8 caractères, suivi d'un deux-points, d'une fin de ligne ou de la fin du texte, et ne figurer dans aucune des cinq listes. Il est recopié, suivi d'un octet nul. `Lbl sin` échoue donc : il devient `E0 FF 73 69 6E 00`.

### La flèche de conversion

Dans le texte, la flèche ► (`05h`) se place entre les deux noms d'unités : `5ft►m`. Dans les jetons, elle se place avant eux ([chapitre 28](28_conversions_d_unites.md)). Chaque fois qu'un nom de variable est écrit (`5E75h`), ou un nom trouvé dans les listes 4 et 5 (`5E3Dh`), l'adresse de son jeton est gardée en `C077h`, sur trois octets. Quand la flèche arrive (`5EE1h`), la conversion relit la longueur de ce nom et vérifie qu'il finit juste au curseur, autrement dit qu'il est le dernier jeton écrit. Elle décale alors le nom d'un octet et place `3Eh` devant lui (`5F03h` à `5F28h`). Le second nom suit comme un mot ordinaire. `5ft►m` devient ainsi `44 35 00 3E 34 66 74 33 6D`.

Si la flèche ne suit pas un nom, comme dans `5►m` ou `sin(5)►ft`, le reste de l'instruction est gardé en clair après `FFh`. Les signes des noms d'unités font partie de l'ensemble 5 : `ft²`, écrit avec le ² des unités (`D3h`), forme un seul mot. Le ² des puissances (`12h`) est un autre caractère, que le découpage prend pour l'opérateur `4Ah` : un nom d'unité écrit avec lui se coupe en deux, et la flèche qui suit échoue.

## Les formes d'un programme

Les données d'un programme commencent toujours par leur taille, sur deux octets. La suite prend l'une de ces formes :

| Début du contenu | Forme | Édition | Lancement |
|---|---|---|---|
| `00h`, puis des caractères | texte, après une édition, ou reçu ainsi d'un ordinateur | oui | converti en jetons avant de tourner |
| des jetons | après un premier lancement | oui, après reconversion en texte | interprété par la page 03h |
| `8Eh 27h` (`AsmPrgm`), puis des chiffres hexadécimaux | assembleur tapé sur la calculatrice | oui | chiffres convertis en octets à partir de `D748h` ([chapitre 13](13_programmes_assembleur.md)) |
| `8Eh 28h`, puis du code machine | assembleur compilé, par `AsmComp(` ou sur un ordinateur | non, erreur INVALID | recopié tel quel en `D748h` |
| `8Eh 29h`, puis des jetons | programme BASIC fermé à l'éditeur | non, erreur INVALID | la marque est sautée et la suite est interprétée comme un programme ordinaire ; `Asm(` le refuse avec l'erreur DATA TYPE |

Un programme dont les jetons commencent par `8Eh 29h` s'exécute normalement : au lancement, la page 03h lit le premier jeton, reconnaît la marque, la saute et poursuit (`03:5866h` à `03:5883h`). Les deux mêmes octets placés plus loin dans le programme donnent l'erreur SYNTAX (`03:7460h`), comme `8Eh 27h`. L'éditeur, lui, refuse le programme avec l'erreur INVALID, puisque `1BA8h` le range parmi les programmes assembleur. Un programme de deux jetons, `8Eh 29h` puis `Disp "HI"`, affiche ainsi HI, mais son ouverture dans l'éditeur donne ERROR 17 INVALID : la marque rend un programme BASIC exécutable sans qu'on puisse le lire ni le modifier sur la calculatrice.

Le petit programme `REMOVE` qui accompagne la démonstration de Texas Instruments montre la première forme. Écrit sur un ordinateur, il est rangé ainsi : un octet nul, les lettres `AsmPrgm`, une fin de ligne `D6h`, puis le texte `97FD7723FD7724C9`. Au lancement par `Asm(`, la conversion en jetons transforme les lettres `AsmPrgm` en jeton `8Eh 27h`, et le chargeur lit ensuite les chiffres : `SUB A`, `LD (IY+23h),A`, `LD (IY+24h),A`, `RET`.

## Quand un programme grossit derrière un autre

Un exemple : un programme A de 100 octets, créé en premier, puis un programme B de 200 octets. Leurs données se suivent, dans l'ordre de création, en bas de la RAM paginée.

| Moment | Ordre en mémoire, du bas vers le haut |
|---|---|
| A et B créés | taille et texte de A, taille et texte de B, place libre, table des variables |
| A ouvert dans l'éditeur | texte de A, trou de toute la place libre, données de B, table des variables |
| A refermé, plus long | taille et texte de A, taille et texte de B, place libre plus petite, table des variables |

À l'ouverture de A, la routine `07:43DCh` (relais `2A9Eh`) monte d'un bloc les données de B, et de toute variable placée après A, jusqu'en haut de la place libre, contre la table. L'adresse de B dans la table est corrigée du même déplacement (`D27Ah`, `208Ch`). Le texte de A est alors suivi de toute la mémoire libre, et chaque caractère tapé s'y ajoute sans rien déplacer d'autre. À la fermeture, `07:4443h` (relais `2AA4h`) redescend les données de B juste derrière la nouvelle fin de A et corrige de nouveau la table.

Rien ne se fragmente : un programme occupe toujours un seul bloc continu, sa taille puis son contenu, et aucune variable ne garde dans ses données l'adresse d'une autre. Le prix à payer est une copie : ouvrir puis refermer un programme déplace deux fois tout ce qui est rangé après lui, et la conversion en jetons du premier lancement fait de même. Le trou est limité à 65 435 octets (`09:623Ah`).

Supprimer une variable fait l'inverse : les données placées au-dessus descendent pour combler le vide (`1FE3h`) et les adresses de la table sont corrigées (`20A9h`). Une variable créée ou reçue se range à la fin des données, juste sous la place libre.

## Le transfert par le câble

Une variable voyage en deux paquets : un en-tête, puis ses données. L'en-tête donne la taille des données sur deux octets, le type, la longueur du nom, puis le nom. Sa longueur dépend de la routine qui l'envoie : `09:4000h` envoie toujours 12 octets, le nom complété par des espaces jusqu'à 8 caractères, alors que le menu SEND n'envoie que les caractères du nom, soit 4 octets plus la longueur du nom (`09:4783h` à `09:478Bh`). Le récepteur accepte les deux formes. Les données partent telles qu'elles sont rangées. Un programme modifié et pas encore lancé part donc sous forme de texte, et un programme déjà lancé sous forme de jetons.

Le type annonce la nature de la variable. Les types `00h` à `12h` sont ceux du [chapitre 27](27_variables.md). Les types `17h` à `1Ah` portent les réglages de fenêtre des quatre modes de graphe, que la démonstration de Texas Instruments nomme `FuncRng`, `PolarRng`, `ParamRng` et `DifEqRng`, et le type `1Bh` la mémoire de zoom (`ZRCLRng`). À la réception, ces cinq types sont recopiés dans les blocs de réglages de la RAM (`09:43FDh`) au lieu de créer une variable. Le type `1Dh` annonce une sauvegarde complète de la mémoire, décrite plus bas.

### Envoyer

LINK, puis SEND, puis le genre de variable (menu `5Dh` : `BCKUP`, `PRGM`, `MATRX`...). SELCT marque les variables, XMIT les envoie (menu `5Eh`). SELCT met à 1 le bit 7 de l'octet de type de la variable, dans la table des symboles ; les cinq jeux de réglages de fenêtre (types `17h` à `1Bh`), qui n'ont pas d'entrée dans cette table, gardent leur marque en `C0F3h` à `C0F7h`. XMIT passe ensuite en revue toutes les variables, de la première à la dernière, avec la fonction 1Ah de la page 09h (`09:5CD0h`, boucle en `09:4737h`), et envoie celles qui portent la marque. L'ordre est fixe : programmes, matrices, bases de données graphiques, listes, vecteurs, réels, complexes, équations, constantes, images, réglages de fenêtre, chaînes (`09:5D3Fh`). Une famille réunit les formes réelle et complexe d'un même genre, ainsi que les quatre types de bases graphiques (`07:4682h`), et ses noms sont pris par ordre alphabétique (`07:456Ch`). La fonction 1Bh (`09:5D0Dh`, ordre inverse en `09:5D88h`) fait le même chemin à rebours. Chaque variable part avec un en-tête de commande `06h`, et chaque paquet attend son accusé de réception. Avec SND85, la calculatrice annonce les variables par la commande `C9h` et se présente comme une TI-85 (`09:528Dh`).

### Recevoir

1. LINK, puis RECV : la calculatrice affiche « Waiting » et attend un en-tête.
2. L'en-tête est lu et trié selon le type (`09:43E0h`).
3. Si le nom est déjà pris (`09:4425h`), elle affiche « DUPLICATE NAME » et le menu `61h` : `R▶NAM`, `OVERW`, `SKIP`, `EXIT`.
4. La place nécessaire est la taille des données plus la longueur du nom plus 8 (`1E57h`). Si elle manque, elle affiche « MEMORY FULL » et le menu `63h` : `SKIP`, `EXIT` (`09:44D3h`).
5. Sinon la variable est créée à sa taille complète (`09:44FBh`). La calculatrice envoie l'accord `09h`, reçoit le paquet de données directement dans la variable (`09:413Eh`), puis l'accuse. Les équations du mode paramétrique vont par paires : si la variable reçue est `xt` ou `yt` suivi d'un numéro et qu'elle n'existe pas, sa compagne de même numéro, x et y échangés (`09:51EEh`), est d'abord créée vide (`09:449Ch`).
6. Elle attend ensuite l'en-tête suivant ou la fin de transmission `92h` (`09:4566h`).

Écraser une variable ne réécrit pas l'ancienne en place : celle-ci est supprimée, ce qui fait descendre ce qui la suivait, puis la nouvelle est créée à la fin des données (`09:4459h`). Quand la nouvelle est plus grande, la place est vérifiée sur la seule différence.

### Un exemple octet par octet

Un ordinateur envoie un programme `HI` dont le texte est `Disp 1`, pendant que la calculatrice attend dans RECV. Le contenu du programme fait 7 octets, l'octet nul puis les six caractères ; avec ses deux octets de taille, la variable en fait 9. Le nom est complété par des espaces jusqu'à 8 octets.

| Sens | Octets | Sens du paquet |
|---|---|---|
| ordinateur vers TI | `06 06 0C 00`, puis `09 00 12 02 48 49 20 20 20 20 20 20`, puis `6E 01` | en-tête : 9 octets, type `12h`, nom de 2 caractères `HI` ; somme des 12 octets |
| TI vers ordinateur | `86 56 00 00` | accusé de réception |
| TI vers ordinateur | `86 09 00 00` | accord : la place est là, le nom est libre |
| ordinateur vers TI | `06 56 00 00` | accusé de réception |
| ordinateur vers TI | `06 15 09 00`, puis `07 00 00 44 69 73 70 20 31`, puis `E8 01` | données : la taille 7, l'octet nul, `Disp 1` |
| TI vers ordinateur | `86 56 00 00` | accusé de réception |
| ordinateur vers TI | `06 92 00 00` | fin de transmission |
| TI vers ordinateur | `86 56 00 00` | accusé de réception |

Le programme arrive sous forme de texte et sera converti en jetons à son premier lancement, comme s'il venait d'être tapé.

Dans l'autre sens, une TI-86 qui envoie ce même programme par LINK, SEND, PRGM, puis XMIT, à une autre calculatrice qui attend dans RECV :

| Sens | Octets | Sens du paquet |
|---|---|---|
| émettrice | `86 06 06 00`, puis `09 00 12 02 48 49`, puis `AE 00` | en-tête court : taille 9, type `12h`, nom de 2 caractères, sans remplissage |
| réceptrice | `86 56 00 00` | accusé de réception |
| réceptrice | `86 09 00 00` | accord |
| émettrice | `86 56 00 00` | accusé de réception |
| émettrice | `86 15 09 00`, puis les 9 octets, puis `E8 01` | données |
| réceptrice | `86 56 00 00` | accusé de réception |
| émettrice | `86 92 09 00` | fin de transmission |
| réceptrice | `86 56 00 00` | accusé de réception |

Les paquets sans données de la TI-86 (accusés, accords, fin de transmission) ne remettent pas à zéro leur champ de longueur : il garde la longueur du dernier paquet de données envoyé ou reçu, rangée en `C33Fh` (`09:403Eh`). Ainsi la fin de transmission ci-dessus porte `09 00`, et l'accusé d'un en-tête de 12 octets porte `0C 00`. Le récepteur ne lit aucune donnée derrière ces paquets et ne regarde pas ce champ.

### Recevoir sans rien demander

Un ordinateur peut envoyer une variable sans que RECV ait été choisi : la commande `C9h`, avec l'octet d'appareil `06h` ou `16h`, est traitée pendant l'attente d'une touche (`09:49F7h`). Dans ce cas la calculatrice ne pose aucune question : un nom déjà pris est écrasé, et un manque de place est refusé par un paquet `36h` dont l'octet de raison vaut `03h` (`09:44E0h`). La fin de transmission `92h` n'y est pas accusée : la routine `09:4A43h` retire son filet d'erreur et retourne à l'écran courant sans répondre, alors que la réception par RECV envoie un accusé (`09:457Bh`).

### La sauvegarde complète

Le choix `BCKUP` du menu SEND envoie toute la mémoire d'un coup (`09:4605h`). L'en-tête fait alors 9 octets : la taille d'un premier bloc, le type `1Dh`, puis les tailles de trois autres blocs, à la place du nom. Les quatre blocs partent ensuite dans quatre paquets de données :

| Bloc | Contenu | Taille |
|---|---|---|
| 1 | la page 0 de la RAM de `C3E5h` à `FA70h` : drapeaux, variables du système, zone d'exécution des programmes assembleur, tables des applications installées | 13 964 octets (`368Ch`) |
| 2 | les données des variables, à partir de l'adresse absolue `014000h`, le début de la page 2 de la RAM | 65 535 octets au plus |
| 3 | la suite des données quand elles dépassent 65 535 octets, à partir de `023FFFh` ; absent sinon | le reste |
| 4 | la table des variables, de son bas (`D29Bh`) à `BFFFh` | selon le nombre de variables |

La longueur d'un paquet tient sur deux octets : les données sont donc coupées en deux blocs quand elles dépassent 65 535 octets (`09:4622h`). La pile du processeur et la mémoire de l'écran, au-dessus de `FA70h`, ne partent pas, pas plus que la pile des nombres de la page 1.

À la réception (`09:4337h`), la calculatrice affiche « WARNING » et le menu `60h` : `CONT`, `EXIT`. Avec `CONT`, elle envoie l'accord, puis écrit chaque bloc directement à sa place (`09:4383h` à `09:43B7h`). Toute la mémoire est remplacée, sans tri ni contrôle des noms. Les menus MATH sont ensuite reconstruits (relais `3BDEh`, `01:45E0h`) : leurs cases d'applications viennent du bloc 1.

Écraser ou supprimer le programme d'une application installée la désinstalle (`09:57FEh`, voir plus bas).

## Les applications de Texas Instruments

La TI-86 ne connaît pas d'applications rangées en flash. Les applications de finance et de statistiques inférentielles distribuées par Texas Instruments sont des groupes de programmes assembleur, envoyés en RAM par le câble. La ROM leur réserve pourtant une vraie place : trois emplacements, trois cases du menu MATH, des numéros d'écrans et des noms de fonctions reconnus par l'analyse du texte. Ce cadre ne dépend pas des programmes au nom réservé du [chapitre 17](17_extensions_et_programmes_officiels.md), que les deux applications n'utilisent pas.

### L'installation

Le programme d'installation appelle l'entrée système `575Ch`, qui mène à `0D:5ABFh`. Cette entrée ne figure pas dans le fichier d'en-tête que Texas Instruments a publié, où seule l'entrée `5730h` (`_exec_assembly`) de cette famille est nommée. L'appel reçoit dans OP1 le nom du programme principal de l'application, dans HL et DE l'adresse de deux descripteurs de 9 octets, et dans BC la fin du programme d'installation en cours d'exécution.

| Descripteur | Contenu, dans l'ordre |
|---|---|
| premier (HL) | taille du bloc des menus, nombre de menus, adresse du bloc, adresse de la case pour le menu MATH (12 octets), adresse du titre |
| second (DE) | taille du bloc des fonctions, nombre de fonctions, adresse du bloc (index alphabétique, puis noms), adresse de la table des fonctions, l'adresse d'une routine de l'application, appelée avant chaque réinstallation (voir « La désinstallation ») |

1. Le nom est comparé à ceux des trois emplacements, rangés en `D6D8h`, `D6E1h` et `D6EAh`. S'il y est déjà, le message est « Already Installed ».
2. Les deux blocs se rangent dans une zone de la page 0 de la RAM qui part de `FA70h` et descend : `D2EBh` garde son haut, `D621h` son bas actuel. La mise à zéro de la mémoire remet `D621h` à `FA70h` et efface les trois emplacements (`0E00h`). S'il n'y a plus d'emplacement libre (`0D:5C92h`), ou si les blocs descendraient sur le programme d'installation, le message est « No room to install ».
3. Les blocs sont recopiés, puis corrigés. Dans chaque menu, une case qui ouvre un autre menu par son adresse (genre 5) reçoit la nouvelle adresse. Une case qui ouvre un écran (genre 1) voit son numéro d'écran augmenté de `27h`, `2Fh` ou `37h` selon l'emplacement : chaque application dispose de 8 numéros d'écrans, de `28h` à `2Fh` pour la première, `30h` à `37h` pour la deuxième, `38h` à `3Fh` pour la troisième (`0D:5C17h`).
4. La case pour le menu MATH est recopiée en `D66Ch`, `D678h` ou `D684h` selon l'emplacement. Des tables par emplacement, de `D704h` à `D727h`, gardent les adresses des blocs et les nombres d'entrées ; le dernier mot du second descripteur y est rangé de `D722h` à `D727h`, un mot par emplacement (`0D:5B64h`).

### Le menu MATH

Le menu MATH est construit en RAM à partir du modèle `01:45C1h` : `NUM`, `PROB`, `ANGLE`, `HYP`, `MISC`, `INTER`, puis trois cases dont les enregistrements sont en `D66Ch`, `D678h` et `D684h`. Deux copies en sont faites, les menus `04h` (`D64Ch`) et `0Ah` (`D62Ch`) ([chapitre 26](26_menus.md)). Dans la seconde, la case `INTER` est remplacée par un article qui tape le nom de la fonction `inter`. À la mise à zéro, les trois cases reçoivent le genre 6, celui d'une case sans effet (`01:45D5h`). Une application installée y écrit une case de genre 5, qui ouvre son menu par son adresse : c'est ainsi que `FIN` ou `STAT` apparaît après `INTER`.

### Les écrans et les fonctions

Ouvrir un écran de numéro `28h` ou plus passe par `0D:58E0h`. La routine en déduit l'emplacement, met dans OP1 le nom du programme principal de l'application, le charge en `D748h` par le chargeur de `Asm(` (`0D:57F9h`) s'il n'y est pas déjà, puis saute à l'adresse que porte la case de menu. Le nom du programme présent en `D748h` est gardé en `D6FCh`. Le programme principal est donc rechargé à la demande, chaque fois qu'un de ses écrans s'ouvre alors qu'un autre programme occupe la zone.

Les noms des fonctions de l'application sont reconnus quand on les tape : l'analyse du texte cherche dans l'index alphabétique de chaque emplacement (`07:6225h`, recherche par dichotomie en `07:6178h`) et écrit un jeton de longueur variable (`07:5E4Fh`) : `8Eh 32h`, le numéro de la fonction, l'octet qui suit ce numéro dans l'index, la longueur du nom, puis le nom lui-même, en clair. Pour `tvmN`, première fonction de Finance, le jeton commence par `8Eh 32h 01h 80h 04h`. Dans l'index de Finance, l'octet qui suit le numéro vaut `80h` pour les fonctions sans argument (`tvmN` à `tvmFV`, `pBegin`, `pEnd`) et `C0h` pour celles qui en prennent (`npv` à `dbd`). Quand le jeton redevient du texte, le bit 1 de cet octet demande une espace avant le nom et le bit 0 une espace après (`07:66D5h` à `66E5h`) : avec `80h` et `C0h`, le nom est écrit seul. Le compte des caractères fait d'avance (`07:6464h`) teste ces deux bits dans l'octet précédent, le numéro de la fonction ; il peut ainsi compter une espace de trop, ce qui ne change que la marge de la vérification de place. À l'exécution, l'interpréteur ne se fie qu'à ce nom (`03:73D6h`) : il le recopie dans OP1, le cherche de nouveau dans les index des applications installées (relais `3188h`) et lève l'erreur UNDEFINED s'il ne le trouve pas. Un programme qui utilise `tvmPMT` continue donc de tourner quand `Finance` change d'emplacement, et s'arrête sur une erreur quand elle a été désinstallée.

La routine `0D:5CCCh` rend l'entrée d'une fonction dans la table de l'application, avec l'erreur UNDEFINED quand l'emplacement est vide. Chaque entrée compte quatre octets : l'adresse de la fonction, puis un genre que l'interpréteur lit pour savoir comment traiter ses arguments (`03:7408h`). Pour `Finance`, le genre vaut 4 pour les cinq fonctions `tvm`, 3 pour `npv` à `dbd`, 1 pour `pBegin` et `pEnd`. La routine `0D:5CFEh` (entrée `570Eh`) appelle une fonction : elle charge le programme de l'application en `D748h` s'il n'y est pas, l'exécute sous un filet d'erreur qui recharge le programme précédent avant de relever l'erreur (`0D:5D6Dh`), puis recharge ce programme (`0D:57A5h`). Les modules sont appelés par `0D:5764h` (entrée `5730h`), le numéro de la fonction voulue étant écrit au préalable en `D623h`. La routine range les registres en `D624h` à `D62Bh`, charge le module en `D748h` s'il n'y est pas, l'exécute, puis recharge le programme appelant (`0D:57A5h`), dont le module venait d'occuper la place.

### La désinstallation

Supprimer le programme principal d'une application, par l'écran DELET ou en l'écrasant par le câble, passe par `09:57FEh`. La routine vide toute la zone des applications (`0E00h`), puis relance une à une les applications restantes avec le bit 4 de `(IY+15)` mis (`09:5881h`). Leur programme principal reconnaît ce bit : il saute son écran d'accueil et se réinstalle aussitôt. C'est pourquoi le programme `Finance` commence par `BIT 4,(IY+15)`.

Avant de vider la zone, `09:5821h` appelle, pour chacun des trois emplacements en partant du troisième, la routine que désigne le dernier mot du second descripteur (`09:585Bh`). L'appel passe par l'entrée système `56E4h` (`0D:58BAh`), qui charge au besoin le programme principal de l'application en `D748h`, puis saute à l'adresse, le tout sous un filet d'erreur (`09:5863h`) : une erreur dans cet appel fait seulement passer à l'emplacement suivant. Finance et Infstats y donnent chacune l'adresse d'une simple instruction `RET` (`D7A4h` et `D7A0h`), placée juste avant leur message d'avertissement : elles n'ont rien à ranger à ce moment.

### Finance et Infstats

| | `Finance` | `Infstats` |
|---|---|---|
| fichier | `FINANCE1.86G`, daté du 17 février 1998 | `INFSTAT1.86G`, du même jour |
| programme principal | `Finance`, 2494 octets | `Infstats`, 4228 octets |
| modules | `finexec`, 3097 octets | `statedit`, `exstats`, `exstats2` : 3765, 4666 et 4558 octets |
| case du menu MATH | `FIN` | `STAT` |
| menu principal | `TVM`, `FUNC`, `VARS`, `FORMT`, `Uninstal` | `TESTS`, `DISTR`, `DRAW`, `FUNC`, `Uninstal`, `RsltOn`, `RsltOff` |
| menus | 6, bloc de 288 octets | 8, bloc de 676 octets |
| fonctions | 15, bloc de 266 octets | 37, bloc de 804 octets |
| titre | `Finance v1.0` | `Infstats v1.0` |

Les fonctions de `Finance` sont `tvmN`, `tvmI`, `tvmPV`, `tvmPMT`, `tvmFV`, `npv`, `irr`, `bal`, `ΣPrn`, `ΣInt`, `nom`, `eff`, `dbd`, `pBegin` et `pEnd`. Celles d'`Infstats` vont des tests (`ZTest`, `TTest`, `Zsam2`, `Tsam2`, `ZPrp1`, `ZPrp2`, `Chitst`, `ANOVA`, `TLinR`...) aux intervalles (`ZIntl`, `TIntl`, `ZInt2`, `TInt2`, `ZPin1`, `ZPin2`), aux lois (`nmpdf`, `nmcdf`, `invnm`, `tpdf`, `tcdf`, `chipdf`, `Fpdf`, `bipdf`, `pspdf`, `gepdf` et leurs cumulées) et aux dessins (`ShdNm`, `Shdt`, `ShdChi`, `ShdF`).

Les deux applications installées prennent ensemble 2 034 octets sous `FA70h`. Dans les deux menus principaux, `Uninstal` est une case qui ouvre un écran de l'application. Le bloc des menus contient aussi un menu de confirmation, trois cases vides puis `YES` et `NO`, sur le modèle de celui de la ROM ([chapitre 26](26_menus.md), menu `6Dh`).

Les modules commencent tous par `BIT 2,(IY+1Fh)` : lancés à la main, ils rendent la main sans rien faire. Ils lisent le numéro de la fonction en `D623h` et sautent par une table d'adresses ([chapitre 17](17_extensions_et_programmes_officiels.md)).

## La démonstration des magasins

Texas Instruments a aussi écrit une démonstration qui tournait sur les calculatrices d'exposition. Elle se compose de deux programmes assembleur, `demold` (278 octets) et `keyld` (2062 octets), et des variables qu'elle utilise. Elle ne passe pas par le cadre des applications : elle se sert des routines utilisateur et d'un programme au nom réservé ([chapitre 17](17_extensions_et_programmes_officiels.md)).

`demold` installe deux routines de 200 octets dans la page 0 de la RAM, avec leur octet de contrôle :

- une routine de réveil en `D490h` (bit 3 de `(IY+23h)`), lancée à chaque mise en marche ;
- une routine d'interruption en `D2FEh` (bit 2 de `(IY+23h)`), lancée à chaque interruption d'horloge. Elle ne fait qu'une chose : elle empêche l'octet haut du compteur d'extinction automatique (`C00Ah`) de dépasser `1Fh`. La calculatrice laissée seule s'éteint ainsi au bout d'environ un cinquième du temps habituel ([chapitre 4](04_demarrage_et_interruptions.md)).

Au début de son travail, `demold` cherche une variable dont le nom tient en un seul caractère, `13h`, et la supprime si elle existe (`LD HL,1301h` écrit en `C08Ah`, puis `RST 10h` et `_delvar` par l'entrée `475Fh`). Ce caractère s'affiche comme le signe d'angle ∠. La ROM ne forme ce nom nulle part : la suite `01h 13h` n'y apparaît qu'à l'intérieur d'instructions, et aucun chargement n'écrit `13h` dans OP1. Aucun des fichiers de la démonstration ne crée non plus une telle variable ; elle ne peut venir que d'un envoi par le port link ou d'un programme assembleur, et ces fichiers ne disent pas ce qu'elle contenait.

`demold` lance ensuite `keyld`, par l'entrée `5730h`. `keyld` crée le programme `√KEY` (nom de quatre caractères, `10h` puis `KEY`), 2004 octets de code qu'il contient, et lève le bit 6 de `(IY+24h)` : la ROM appellera `√KEY` à chaque touche lue par `_getkey`, avec le code brut de la touche dans A.

Au réveil, la routine de `D490h` regarde si la machine s'est éteinte d'elle-même : le bit 4 de `(IY+8)` est levé par l'extinction automatique (`018Dh`). Dans ce cas, et si la démonstration ne tourne pas déjà, elle revient à l'écran de calcul, lève le bit 0 de `(IY+20h)`, qui marque la démonstration en cours, remet son compteur d'étapes à zéro (`D72Ah`) et saute dans la boucle principale de la ROM. Elle ne connaît pas ces adresses à l'avance : elle les lit dans la table des appels système. L'entrée `4084h` contient `CALL 0285h`, l'adresse de la boucle principale ; l'entrée `4129h` contient `CALL 0E4Ah`, l'adresse du démarrage, et la routine du retour à l'écran de calcul se trouve 16 octets avant (`0E3Ah`). Quand l'octet trouvé à cette adresse vaut `8Ah`, la routine recule de 17 octets de plus, ce qui vise une autre disposition du code. La démonstration peut ainsi tourner sur des versions de la ROM où ces routines n'ont pas la même adresse.

`√KEY` a deux rôles.

- Démonstration en cours : il remplace la touche pressée par la touche suivante d'un scénario, décrit plus bas.
- Démonstration arrêtée : il protège l'installation. Sur les deux écrans qui confirment une remise à zéro de la mémoire (`1Dh` et `1Fh`), la touche F4, qui porte `YES`, devient F5, qui porte `NO` (codes bruts `32h` et `31h`). Sur la liste des variables de l'écran DELET (`23h`), la touche ENTER (`09h`) devient 0, une touche nulle. Il devient impossible d'effacer la mémoire ou de supprimer une variable.

### Le scénario de la démonstration

Le numéro de l'étape en cours est rangé en `D72Ah`, et une table de 11 adresses au début de `√KEY` donne la routine de chaque numéro. Le bit 0 de `(IY+20h)` dit que la démonstration tourne, le bit 2 qu'elle enchaîne tous les sujets, et le bit 3 qu'une étape commence.

| Numéro | Étape | Titre affiché au début |
|---|---|---|
| 0 | écran d'accueil, puis liste des sujets | aucun |
| 1 | matrices | `MATRICES` |
| 2 | calcul différentiel et intégral | `CALCULUS` |
| 3 | solveur | `Solver` |
| 4 à 6 | graphe de fonctions, calculs sur le graphe, table | `FUNCTION GRAPHING`, `Interactive Calculus`, `TABLE` |
| 7 | équations différentielles | `Differential Equations`, sur deux lignes |
| 8 | conversions d'unités | `Conversions` |
| 9 | listes | `Lists` |
| 10 | tous les sujets : lève le bit 2 et passe à l'étape 1 | aucun |

L'écran d'accueil attend une touche lue directement au clavier : 1 lance la démonstration, 2 l'abandonne. Les flèches haut et bas y règlent le contraste, que la routine écrit elle-même dans `C008h` et sur le port 2, entre 0 et `1Fh`. La liste des sujets attend un chiffre de 1 à 8 : les quatre premiers mènent aux étapes 1 à 4, les quatre suivants aux étapes 7 à 10.

Chaque étape suit le même schéma. À son début, elle efface l'écran, écrit son titre, attend un moment par une simple boucle, puis range en `D72Bh` l'adresse d'un script de touches. Ensuite, chaque appel de `√KEY`, c'est-à-dire chaque touche que l'utilisateur presse, lit le code suivant du script et le rend à la ROM à la place de la touche pressée : l'écran avance comme si les bonnes touches étaient tapées. Les codes du script sont des codes bruts de touches, avec quelques valeurs particulières :

| Code | Effet |
|---|---|
| `FFh` | fin du script de l'étape |
| `FEh` | pause, puis lecture du code suivant dans le même appel |
| `36h` | 2nd : le bit 3 de `(IY+12h)` est levé directement, sans touche rendue |
| `30h` | lettres majuscules : bit 4 levé, bit 5 baissé |
| `39h` | lettres minuscules : bits 4 et 5 levés |
| `3Ah` | verrouillage des lettres : bit 6 levé |
| `3Bh` | fin du mode lettres, par l'entrée système `4074h`, qui baisse les bits 6 et 4 |

À la fin d'un script, une démonstration lancée sur un seul sujet revient à l'écran d'accueil ; en mode « tous les sujets », l'étape range le numéro du sujet suivant et l'exécute aussitôt. Le sujet des graphes de fonctions compte trois scripts et passe par les numéros 4, 5 et 6 ; la dernière étape, les listes, ramène toujours à l'écran d'accueil. Les étapes des matrices et des listes suppriment d'abord les variables qu'elles vont créer : `ABC` pour la première, `FORCE`, `VELOCITY` et `POWER` pour la seconde.

Les scripts tapent des exemples simples, que l'on voit défiler :

- matrices : la matrice `ABC` de 3 lignes et 3 colonnes reçoit [[7,5,6][2,8,3][1,9,4]], puis `det ABC` donne 70 et `ref ABC` sa forme échelonnée, affichée avec deux décimales ;
- calcul : `der1(2x²,x,5)` donne 20, `fnInt(x/2,x,0,π)` 2,46740110027 et `der2(2x²,x,5)` 4 ;
- solveur : l'équation `V1=V*(R1/(R1+R2))`, avec V1 = 110, V = 427,6 et R2 = 57, est résolue en R1 = 9,741813602015 ;
- graphes : `y1=6 sin x` et `y2=6 cos x` sont tracées, l'une avec un trait épais, puis la table montre leurs valeurs et l'équation de y1 y est remplacée par `sin x` depuis l'en-tête de la colonne ([chapitre 37](37_ecrans_et_editeurs.md)) ;
- équations différentielles : `Q'1=Q2` et `Q'2=-Q1` sont tracées avec un champ de pentes, puis avec les conditions initiales QI1 = {3,1} et QI2 = {0,5} ;
- conversions : 1 m►ft donne 3,28083989501, 1 mi²►acre 640, 1 gal►liter 3,785411784, 1 yr►hr 8765,81277075, puis une conversion de pression ;
- listes : `FORCE` et `VELOCITY` sont remplies dans l'éditeur, `POWER` reçoit la formule `"FORCE*VELOCITY"`, et la modification d'une valeur de `VELOCITY` fait recalculer `POWER`.

Le programme `REMOVE` décrit plus haut défait l'installation : il met à zéro les octets `(IY+23h)` et `(IY+24h)`, ce qui coupe les deux routines et `√KEY`. Les variables restent, mais elles se suppriment de nouveau normalement.

---
[Sommaire](README.md) | [Précédent](39_code_non_atteint.md) | [Suivant](41_curiosites.md)
