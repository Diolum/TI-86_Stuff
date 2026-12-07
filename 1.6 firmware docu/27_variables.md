# 27. Variables : types, création, recherche

[Sommaire](README.md) | [Précédent](26_menus.md) | [Suivant](28_conversions_d_unites.md)

Tout ce que l'utilisateur range en mémoire est une variable : un nombre, une liste, une matrice, une équation, un programme. Chaque variable a un nom, un type et des données placées dans les pages 1 à 7 de la RAM (voir le [chapitre 20](20_carte_de_la_memoire.md)).

## Le nom dans OP1

Les routines qui manipulent une variable la désignent par le registre `_OP1` : le premier octet (`C089h`) porte le type, le deuxième (`C08Ah`) la longueur du nom, les suivants le nom. La routine `0FD1h` rend le type : elle lit `C089h` et ne garde que les cinq bits bas.

## Les types

La page 03h contient une table de treize routines indexée par le type (`6633h`, lue en `6536h`). Chaque routine appelle la routine de création du type, dont Texas Instruments publie le nom et l'entrée système.

| Type | Nature | Création | Entrée système | Paramètre |
|---|---|---|---|---|
| `00h` | réel | `_CREATEREAL` | `46EBh` | aucun |
| `01h` | complexe | `_CREATECPLX` | `46F7h` | aucun |
| `02h` | vecteur réel | `_CREATERVECT` | `46FFh` | L = nombre d'éléments |
| `03h` | vecteur complexe | `_CREATECVECT` | `4707h` | L = nombre d'éléments |
| `04h` | liste réelle | `_CREATERLIST` | `470Fh` | HL = nombre d'éléments |
| `05h` | liste complexe | `_CREATECLIST` | `4717h` | HL = nombre d'éléments |
| `06h` | matrice réelle | `_CREATERMAT` | `471Fh` | HL = lignes, colonnes |
| `07h` | matrice complexe | `_CREATECMAT` | `4727h` | HL = lignes, colonnes |
| `08h` | constante réelle | `_CREATERCONST` | `46EFh` | aucun |
| `09h` | constante complexe | `_CREATECCONST` | `46F3h` | aucun |
| `0Ah` | équation | `_CREATEEQU` | `4737h` | HL = nombre d'octets |
| `0Bh` | aucun : la table renvoie à l'erreur `0EA4h` | | | |
| `0Ch` | chaîne | `_CREATESTRNG` | `472Fh` | HL = nombre d'octets |

Deux autres créations ont une entrée système : `_CREATEPICT` (`473Bh`) pour une image et `_CREATEPROG` (`474Fh`) pour un programme, avec dans HL le nombre d'octets. Leur numéro de type ne passe pas par cette table. Les fichiers d'applications de Texas Instruments donnent le type `12h` aux programmes.

Une équation peut aussi porter le type `14h` : la routine `174Ch` reconnaît `0Ah` et `14h` comme deux types d'équation. Une équation de graphe (`y1`, `xt1`, `r1`, `Q'1`, tous les noms de code `3Bh`) qui reçoit une expression par `=`, dans un programme ou à l'écran de calcul, est créée avec ce type (`03:5EDAh`). Quand elle existe déjà, elle garde `14h` si elle l'avait et prend `0Ah` sinon (`03:5EA4h`). Le type `14h` désigne une équation que le graphe n'a pas encore dessinée ; le [chapitre 30](30_graphique.md) décrit le tracé partiel qui s'en sert, et la fin de chaque tracé ramène toutes ces équations au type `0Ah`. Les bits hauts gardent leurs marques, dont le bit 5, qui sélectionne l'équation pour le tracé. Une équation `xt` crée aussi l'équation `yt` de même numéro, et l'inverse (`03:6704h`) : après `xt2=t`, `yt2` existe, vide. Le couple n'est sélectionné que si ses deux équations ont un contenu (`03:6696h`).

## Recherche et suppression

La recherche d'une variable se fait par `RST 10h`, que Texas Instruments nomme `_FINDSYM` (entrée `46CBh`). Elle parcourt la table des variables de la page 7 de la RAM et rend l'adresse des données dans B, D et E ; le drapeau de retenue signale une variable absente. La suppression passe par `_delvar` (entrée `475Fh`).

### Une entrée de la table des variables

La routine `1C3Bh` (`_FINDSYM`) montre la forme d'une entrée. La table est lue du haut vers le bas, à partir de `BFFFh` (ou de `D29Bh` pour un nom qui commence par `$`), jusqu'à la limite gardée en `D298h`. Une entrée occupe la longueur du nom plus 6 octets ; en descendant, on trouve :

| Ordre | Contenu | Où la recherche le range |
|---|---|---|
| 1 | le type | `C089h`, premier octet d'OP1 |
| 2 | l'octet bas de l'adresse des données | E |
| 3 | l'octet haut de l'adresse | D |
| 4 | la page de RAM des données | B |
| 5 | le numéro d'une équation attachée à la variable, ou 0 (voir « Suppression d'une variable ») | `C093h`, dernier octet d'OP1 |
| 6 | la longueur du nom | comparée à `C08Ah` |
| 7 et suivants | le nom, premier caractère en haut | comparé à `C08Bh` et suivants |

La recherche compare d'abord la longueur, puis le nom caractère par caractère. Si l'entrée ne convient pas, elle saute de la longueur du nom plus 6 octets vers le bas. Quand elle dépasse la limite, elle rend la retenue : la variable n'existe pas.

La routine `6490h` de la page 03h montre l'enchaînement habituel : elle cherche la variable par `RST 10h`, lève l'erreur `0EC0h` si elle n'existe pas, puis lit son type par `0FD1h`.

### Suppression d'une variable

La routine `2005h` supprime la variable dont HL désigne l'octet de type dans la table. Elle passe d'abord par `2225h`, qui place la page 7 de la RAM, celle de la table.

1. Si le bit 6 de l'octet de type est mis, elle appelle `00E6h`, qui marque le graphe à retracer (voir « Le bit 6 de l'octet de type » plus bas).
2. Si le cinquième octet de l'entrée n'est pas nul, il donne le numéro n d'une équation attachée à la variable. La variable est d'abord supprimée seule (`2048h`). OP1 est mis de côté en `D2E0h`, la routine `06:7C40h` écrit en OP1 le nom de l'équation, de deux caractères (`3Fh`, puis n), et `2005h` la cherche et la supprime à son tour. Le bit n du tableau `CF8Bh`, qui marque les numéros en service (`24EDh` donne l'octet et le masque), est remis à zéro, puis OP1 est rétabli.
3. `2048h` retire l'entrée : les entrées situées plus bas remontent, par `LDDR`, de la taille de l'entrée (longueur du nom plus 6), et le bas de la table, `D29Bh`, remonte d'autant. La routine `08:45DAh` corrige de la même quantité les pointeurs vers la table gardés en `D298h`, `D075h` et `D27Eh`, quand ils désignaient une entrée déplacée.
4. `2100h` calcule la taille des données, que `1FE3h` retire de la mémoire : les données placées au-dessus descendent pour combler le trou, par `_SET_ABS_SRC_ADDR` (`1901h`), `_SET_MM_NUM_BYTES` (`190Fh`) et la copie `_mm_ldir` (`08:530Eh`).
5. `20A9h` parcourt toute la table depuis `BFFFh` et diminue de la taille retirée, rangée sur trois octets en `D27Ah`, l'adresse de chaque variable dont les données étaient au-dessus de celles qui ont disparu.

Les équations attachées sont créées en page 03h (`03:64EDh` et `03:7BEAh`) : `03:7C23h` cherche le premier bit libre du tableau `CF8Bh` (l'erreur 15, « MEMORY », est levée quand il n'en reste aucun), le marque, l'équation reçoit le nom `3Fh`, n et le type `0Ah`, et le numéro est écrit dans le cinquième octet de l'entrée de la variable, dont `1AB7h` rend l'adresse. Une variable temporaire, dont le nom commence par `$`, n'a pas d'équation attachée : `1AB7h` rend alors 0. La routine `03:7BC4h` fait l'inverse : elle remet l'octet à zéro, supprime l'équation et libère son numéro.

### Les formules des listes

En pratique, les équations attachées sont les formules des listes : `7BBEh` n'accepte qu'une liste réelle ou complexe. Une formule naît de deux façons :

- dans l'éditeur de listes, une chaîne entre guillemets tapée pour toute une liste (`0B:5150h`) est rangée par `03:6296h`, qui lève le bit 7 de `(IY+25)` le temps du rangement ;
- la commande `Form(` (jeton `8Eh 0Bh`, `03:412Dh`) prend une chaîne, puis le nom d'une liste, et passe par la même routine : `Form("LA*LB",LC)`.

Avec ce bit levé, ranger une chaîne dans une liste (`03:64A1h`) crée l'équation attachée, ou remplace son texte si la liste en a déjà une (`03:64EDh`). Une chaîne vide retire la formule (`03:7BC4h`).

La liste est recalculée chaque fois qu'elle est lue par son nom : la lecture d'une liste (`03:5F82h` à `5F8Fh`) passe par `1A43h`, qui évalue la formule et range le résultat dans la liste quand l'entrée porte un numéro d'équation. Après `Form("LA*LB",LC)`, la suite `{2,2,2}→LA:Disp LC` affiche `{8 10 12}`. Ranger une valeur dans un élément détache la formule : après `9→LC(1)`, `LC` garde ses valeurs, `{9 10 12}`, son équation est supprimée, et la liste ne suit plus `LA`. La démonstration des magasins montre une formule tapée dans l'éditeur ([chapitre 40](40_programmes_et_applications.md)).

### Le bit 6 de l'octet de type

Seuls les cinq bits bas de l'octet de type donnent le type. Les bits hauts servent de marques : le bit 7 est celui que pose `SELCT` avant un envoi par la liaison ([chapitre 40](40_programmes_et_applications.md)), et le bit 6 désigne une variable lue par le dernier graphe ou par la dernière table de valeurs.

Le bit 1 de `(IY+3)` reste levé pendant que les équations sont calculées : pour le graphe, de `04:7235h` à la fin du tracé (`04:7413h`), et pour la table de valeurs, à partir de `0B:57B1h` ou de `0B:58DDh`. Pendant ce temps, chaque variable lue par son nom dans une expression (`03:5EFCh`), sauf un programme, reçoit le bit 6 dans son type (`03:5F0Bh` à `5F13h`). Après `Func`, `y1=A*x`, `2→A` et `DispG`, le type de `A` vaut ainsi `40h`. Dans la démonstration des magasins, les équations `Q'1=Q2` et `Q'2=-Q1` marquent de même `Q1` et `Q2`.

Avant un tracé d'équations différentielles, la préparation `04:7479h` remet la marque à jour pour chaque équation, de la dernière à la première (leur nombre est en `C810h`) : elle la retire de `t` et de chaque `Qn`, et la pose sur chaque `QIn`, la condition initiale, et sur chaque `Q'n`, l'équation elle-même.

La marque sert quand la variable change ou disparaît. Le rangement d'une valeur dans une variable qui existe déjà (`03:6519h`) met de côté l'ancien octet de type, puis passe par `00CCh` si son bit 6 était mis (`03:657Ch`) : après le graphe de l'exemple, `3→A` le rend à retracer, alors que `4→B`, sur une variable qu'il ne lit pas, n'y touche pas. La suppression d'une variable marquée par `2005h` appelle `00E6h`. Ces deux routines remettent à 0 le bit 2 de `(IY+27)` et lèvent `graphdraw`, le bit 0 de `(IY+3)`, par `001Bh`. Hors du calcul d'un graphe ou d'une table, elles lèvent aussi le bit 1 de `(IY+22)`, qui demande à la table de recalculer ses valeurs : seule la page 0Bh le teste (`0B:5958h` et `0B:598Dh`), puis le remet à 0 une fois la table refaite. `00CCh`, appelée aussi après un changement de réglage, lève en plus le bit 1 de `(IY+21)` et retire le bit 7 de `(IY+27)`, qui dit que l'image du champ `FldPic` est à jour.

Le rangement d'une valeur dans une variable `QIn` passe par `00E6h` même sans la marque, quand le bit 2 de `(IY+27)` est levé (`03:6582h`, la routine `03:7C72h` reconnaît le nom) : une nouvelle condition initiale rend périmé le tracé fait avec l'ancienne.

## Format des données

Les routines de création, de `1EC0h` à `1F96h` en page 0, calculent la taille des données, réservent la place, puis écrivent l'en-tête. Elles montrent le format de chaque type.

| Type | Nature | Taille des données | En-tête |
|---|---|---|---|
| `00h`, `08h` | réel, constante réelle | 10 octets | aucun : un nombre au format du [chapitre 24](24_contextes_erreurs_et_nombres.md) |
| `01h`, `09h` | complexe, constante complexe | 20 octets | aucun : deux nombres de 10 octets |
| `02h` | vecteur réel | 10 n + 2 | `01h`, puis n |
| `03h` | vecteur complexe | 20 n + 2 | `01h`, puis n |
| `04h` | liste réelle | 10 n + 2 | n sur deux octets, poids faible en premier |
| `05h` | liste complexe | 20 n + 2 | n sur deux octets |
| `06h` | matrice réelle | 10 l c + 2 | c, puis l |
| `07h` | matrice complexe | 20 l c + 2 | c, puis l |
| `0Ah` | équation | n + 2 | n, nombre d'octets de jetons, sur deux octets |
| `0Ch` | chaîne | n + 2 | n, nombre d'octets, sur deux octets |
| `0Dh` à `10h` | bases de données graphiques des modes fonction, polaire, paramétrique et équations différentielles | n + 2 | n sur deux octets |
| `11h` | image | 1010 | `03F0h`, soit 1008 octets de points |
| `12h` | programme | n + 2 | n sur deux octets |

Dans le tableau, n est le nombre d'éléments ou d'octets donné à la création, l et c les nombres de lignes et de colonnes. Pour une matrice, Texas Instruments donne les lignes dans H et les colonnes dans L ; la routine écrit L puis H, donc les colonnes d'abord. Un vecteur porte le même genre d'en-tête, avec `01h` à la place des colonnes.

Le calcul de taille passe par `0FBDh`, qui multiplie HL par dix, puis ajoute les deux octets d'en-tête (`1E6Ch`). Une taille de `FF9Ch` octets ou plus est refusée avec l'erreur 15, « MEMORY » (`1E72h`). Le type est ensuite rangé en `C089h`, le premier octet d'OP1.

Les 1008 octets d'une image correspondent à 63 lignes de 128 points, à un bit par point. Pour les types `0Dh` à `10h`, créés par les entrées système `473Fh` à `474Bh`, la documentation publique du protocole de liaison donne les bases de données graphiques des quatre modes de tracé : fonctions, polaire, paramétrique et équations différentielles. Le code suit le même ordre : la routine `01:4B4Ah`, qui remplit le menu des noms de bases graphiques, prend `0Dh` en mode fonction, `0Eh` en polaire, `0Fh` en paramétrique et `10h` dans le dernier mode, d'après les bits 4 à 6 de `(IY+2)` (voir le [chapitre 26](26_menus.md)).

Quand une liste, un vecteur ou une matrice n'est pas vide, la création écrit aussi, dans l'octet qui suit l'en-tête, le bit 0 du type, que `1E41h` a gardé en `C0AAh` (`1EF6h` à `1EFBh`). Cet octet est le premier du premier élément, celui qui porte le signe et le type d'un nombre : l'élément reçoit ainsi le type 0, réel, ou 1, complexe, selon l'objet créé. Un réel ou un complexe seul reçoit le même octet (`1E38h`). Seul cet octet est écrit ; la valeur du premier élément et les éléments suivants restent tels que la mémoire les laisse, et c'est à la routine appelante de les remplir.

### Variables temporaires

Entre `46FBh` et `4733h`, chaque entrée de création officielle est précédée d'une entrée sans nom qui crée la même variable sous un nom temporaire : elle appelle d'abord `1DE5h`, puis rejoint la création du type. La routine `1DE5h` fabrique un nom de trois caractères : `$`, puis la valeur sur deux octets du compteur `D293h`, qu'elle augmente de 1. Si le compteur revient à zéro, l'erreur 15, « MEMORY », est levée. Ces variables servent aux résultats intermédiaires.

## La place en mémoire

Les données des variables occupent les pages de RAM à partir du bas et montent ; la table des variables part de `BFFFh` en page 7 et descend. La place libre est l'écart entre les deux. La routine `1BF8h` la calcule à partir de deux adresses de trois octets (page, puis adresse) : le bas de la table, rangé en `D29Ah`, et la fin des données, rangée en `D29Dh`. Elle rend la différence moins 2 dans A et HL, ou zéro si la mémoire est pleine.

![MEM, RAM](images/27_mem_ram.png)

*2nd MEM, RAM sur une calculatrice remise à zéro : 98 226 octets libres, et la place prise par chaque type de variable.*

L'écran de mémoire (`0A:6777h`) affiche cette valeur sous le titre « MEM FREE », puis la place prise par chaque sorte de variable. La routine `0A:6829h` parcourt toute la table des variables ; pour chaque entrée, elle ajoute la taille des données (`2100h`) et celle de l'entrée elle-même (longueur du nom plus 6) à un compteur de trois octets choisi selon le type, dans OP4, OP5 et OP6. La table `0A:67DFh` donne ensuite, pour chacune des 11 lignes de l'écran, le texte et le compteur à afficher.

| Ligne | Compteur | Ligne | Compteur |
|---|---|---|---|
| `REAL` | `C0AAh` | `STRN` | `C0BFh` |
| `CPLX` | `C0ADh` | `EQU` | `C0BCh` |
| `LIST` | `C0B3h` | `CONS` | `C0B9h` |
| `VECT` | `C0B0h` | `PRGM` | `C0C8h` |
| `MATR` | `C0B6h` | `GDB` | `C0C2h` |
| `PIC` | `C0C5h` |  |  |

## Les bases de données graphiques

`STGDB` passe par l'entrée `08:4A4Ah` (relais `2EB2h`). Le type de la variable créée suit le mode de tracé : `0Dh` en mode fonction, `0Eh` en polaire, `0Fh` en paramétrique, `10h` en équations différentielles. Quand le nom est déjà pris par une variable d'un autre type, la routine `03:664Dh` refuse les constantes (`08h`, `09h`), les images (`11h`) et les programmes (`12h`) avec l'erreur 10, « DATA TYPE ».

Le premier octet des données est l'octet de format du mode, `(IY+4)`, avec le bit 7 mis (`08:4AFAh`). La routine `08:4F7Ah` désigne ensuite le bloc de RAM du mode qui est recopié :

| Mode | Début du bloc | Longueur | Contenu |
|---|---|---|---|
| fonction | `C668h` | 60 octets | `xMin`, `xMax`, `xScl`, `yMin`, `yMax`, `yScl` |
| polaire | `C6C5h` | 90 octets | `θMin`, `θMax`, `θStep`, puis la fenêtre |
| paramétrique | `C722h` | 90 octets | `tMin`, `tMax`, `tStep`, puis la fenêtre |
| équations différentielles | `C77Fh` | 145 octets | `difTol`, `tPlot`, `tMin`, `tMax`, `tStep`, la fenêtre, 5 octets qui choisissent les axes du tracé sans champ et des deux champs (`C7EDh` à `C7F1h`, [chapitre 30](30_graphique.md)), puis `dTime`, `fldRes` et `EStep` |

Pour le dernier mode, la longueur tombe à 112 octets (jusqu'à `C7EEh`) quand le bit 7 de `(IY+28)` est à zéro ; `STGDB` le met avant l'appel (`08:4B13h`). Les équations du mode sont rangées après la fenêtre, comme le décrit la suite : la taille réservée en tient compte (`08:4A5Bh` à `4AD2h`). En mode paramétrique, leur nombre doit être pair, puisqu'elles vont par couples xt, yt ; sinon l'erreur 7, « SYNTAX », est levée (`08:4A8Dh`).

`RCGDB` (`04:57F9h`) refuse une base dont le type n'est pas celui du mode courant (erreur 10, « DATA TYPE ») et un nom qui ne désigne rien (erreur 14, « UNDEFINED »). Le rappel lui-même est fait par `08:4C20h` (relais `2EBEh`).

### Le contenu d'une base

`STGDB` écrit les données d'une base dans cet ordre (`08:4AF7h` à `4BF9h`) :

1. l'octet de format, `(IY+4)` avec le bit 7 ;
2. en équations différentielles seulement, l'octet `(IY+26)`, qui garde la méthode et le champ choisis ([chapitre 30](30_graphique.md)) ;
3. le bloc de RAM du mode, décrit plus haut ; en mode fonction, `xRes` (`C6B8h`) le suit ;
4. le nombre d'équations, puis, pour chacune, un octet qui donne son numéro, avec le bit 7 mis quand elle est sélectionnée (bit 5 de son type), et ses données : la taille sur deux octets, puis les jetons ;
5. les styles des équations, deux par octet : 50 octets copiés de `CEEFh`, `CF21h` ou `CF53h`, ou 5 octets de `CF85h` en équations différentielles (`08:4F54h`).

Deux modes ajoutent des données à chaque équation. En paramétrique, un seul octet de numéro couvre le couple, et `yt` suit `xt` (`08:4BD6h`). En équations différentielles, la condition initiale `QIn` suit l'équation (`08:4B7Dh` à `4BC4h`) : `00h` et un réel de 10 octets, ou `04h` et la liste, taille comprise. Quand `QIn` manque, ou n'est ni un réel ni une liste, `00h` est suivi des 10 octets d'OP1, où `FFh` précède le nom cherché.

Après `Func`, `y1=x^2`, `y2=sin x`, `y3=5`, `FnOff 2` et `StGDB GA`, la base `GA` occupe 145 octets : `80h`, les six nombres de la fenêtre, `xRes`, puis `03h` pour trois équations, `81 07 00 32 01 78 F0 44 32 00` pour `y1`, sélectionnée, `02 04 00 AA 32 01 78` pour `y2`, qui ne l'est plus, `83 03 00 44 35 00` pour `y3`, et enfin 50 octets de styles, tous nuls. En équations différentielles, `Q'1=Q2` sans `QI1` donne `81 04 00 32 02 51 32`, puis `00 FF 03 51 49 31` et les restes d'OP1.

Le bit 7 de l'octet de format distingue deux formes de base. `STGDB` le met toujours, avec `xRes` en mode fonction et les styles. `RCGDB` accepte aussi une base dont l'octet de format n'a pas ce bit : il n'y cherche alors ni `xRes` ni les styles (`08:4C31h` à `4C40h`, bit 7 de `(IY+28)`), et, en équations différentielles, prend le bloc court de 112 octets. Une base de fonctions écrite ainsi, sans `xRes` ni styles, se rappelle correctement : ses équations reprennent leur texte et leur sélection.

### Le rappel pas à pas

La routine `08:4C20h` reçoit dans A le type de la base. Elle mesure d'abord la place que demandent les équations rangées et ne modifie rien tant que cette place n'est pas assurée.

1. Le type `1Fh` lève l'erreur « UNDEFINED » (`0EC0h`), un type hors de `0Dh` à `10h` l'erreur « DATA TYPE » (`0EB0h`). Le type désigne le mode de la base : bit 4, 5, 6 ou 7 de `(IY+2)`.
2. Après les deux octets de taille vient l'octet de format. Son bit 7 est recopié dans le bit 7 de `(IY+28)`, que toute la suite consulte.
3. La table `08:4C17h` situe le nombre d'équations : 62, 92 et 113 octets pour une base sans le bit 7 (fonction, puis polaire et paramétrique, puis équations différentielles), 72, 92 et 147 avec ce bit. Pour les trois premiers modes, le compte part de l'octet qui précède l'octet de format : en fonction, le nombre d'équations suit les six réels de la fenêtre, et `xRes` en plus quand le bit 7 est mis. En équations différentielles, il part de l'octet de format : 112 octets de bloc sans le bit 7, l'octet `(IY+26)` et 145 octets avec.
4. La taille des équations rangées vaut la taille de la base moins cette position, et moins les 50 octets de styles quand le bit 7 est mis. En équations différentielles, le bit 7 fait retirer 6 octets : le nombre d'équations et les 5 octets de styles ; sans lui, rien n'est retiré, et le nombre d'équations reste dans le compte.
5. À cette taille s'ajoute ce que les équations prendront de plus une fois recréées (`08:4C78h` à `4CC6h`). En fonction, en polaire et en paramétrique, chaque équation ajoute 8 octets (19 pour un couple `xt`, `yt`), moins 1 (2 pour un couple) quand son numéro est inférieur à 10. C'est l'entrée de la table (longueur du nom plus 6) et la taille des données, moins l'octet de numéro et la taille rangés dans la base. La boucle qui retire ces octets s'arrête au premier numéro de 10 ou plus.
6. En équations différentielles, le compte se fait équation par équation, avec sa condition initiale (`08:4D05h` à `4D55h`) : 16 octets pour une liste, 10 pour un réel ou une condition absente. Le code charge d'abord 16 (`4D40h`), puis `FFFDh`, soit -3, quand le premier octet de la condition vaut `FFh` (`4D46h`). Ces deux valeurs correspondent à la place réelle : une équation `Q'n` et une variable `QIn` prennent chacune 8 octets de plus que dans la base, et les 11 octets d'une condition absente ne donnent rien. L'instruction suivante (`4D49h`) remet 10 dans les deux cas, et cette valeur sert aussi à sauter les 10 octets de la condition. Le compte est ainsi trop court de 6 octets pour chaque condition réelle, et trop long de 13 pour chaque condition absente.
7. Vient ensuite la place que libérera la suppression des équations en place. Le mode de la base est écrit dans `(IY+2)` le temps du calcul, sous un gestionnaire d'erreur qui rétablit l'ancien (`08:4F26h`). Le parcours `08:4FFDh`, action 2, totalise en `C09Fh` la taille des jetons des équations du mode et les compte en `C0A1h`. Chaque équation ajoute 11 octets (24 par couple en paramétrique), moins 1 pour un numéro inférieur à 10 (2 par couple), sauf en équations différentielles, où tous les noms ont trois caractères (`08:4D75h` à `4DA7h`). Dans ce dernier mode, chaque variable `QI1` à `QI9` qui existe ajoute sa taille et 9 octets (`08:4DB9h`).
8. Si la place demandée dépasse la place libérée, la différence doit tenir dans la mémoire libre, sinon l'erreur « MEMORY » est levée (`241Ah`, `0EC4h`). Jusque là, rien n'a changé.
9. Le rappel passe alors dans le mode de la base (`3B3Ch` à `3B4Eh`), puis supprime toutes les équations de ce mode : l'action 5 du même parcours appelle `_delvar` pour chacune. En équations différentielles, `QI1` à `QI9` sont supprimées aussi (`08:4E11h`).
10. L'octet de format, privé de son bit 7, est rangé dans `(IY+4)` ; en équations différentielles avec le bit 7, l'octet suivant va dans `(IY+26)`. Le bloc du mode est recopié (`08:4F7Ah` donne l'adresse et la longueur, 112 octets en équations différentielles sans le bit 7), puis `xRes` en `C6B8h` pour une base de fonctions qui a le bit 7.
11. Chaque équation est recréée sous le nom que donne son numéro (`311Ch`), par `_CREATEEQU` à la taille rangée. Ses jetons sont recopiés, et le bit 7 du numéro devient le bit 5 de son type, qui la sélectionne (`08:4FE3h`). En paramétrique, le `x` du nom devient `y` (`79h` écrit en `C08Bh`) et `yt` est recréée de la même façon (`08:4ED1h`). En équations différentielles, le nom `QIn` est formé (`3158h`). Avec le bit 7, l'octet `04h` fait créer une liste réelle de la longueur rangée (`_CREATERLIST`) ; sinon, les 10 octets qui suivent deviennent un réel (`_CREATEREAL`). Quand le premier de ces octets vaut `FFh`, ils sont recopiés dans OP1 et aucune variable n'est créée (`08:4EFFh`).
12. Avec le bit 7 seulement, les styles terminent le rappel : 50 octets vers `CEEFh`, `CF21h` ou `CF53h`, ou 5 octets vers `CF85h` (`08:4F54h`).

Pour la base `GA` décrite plus haut, rappelée sur ses propres équations, le nombre d'équations est à la position 72 et les équations rangées occupent 145 - 72 - 50 = 23 octets. Les trois équations, de numéros 1 à 3, en demandent 3 × 7 de plus : la place demandée est de 44 octets. Les équations en place ont 14 octets de jetons, plus 3 × 10 octets : la place libérée est aussi de 44 octets.

---
[Sommaire](README.md) | [Précédent](26_menus.md) | [Suivant](28_conversions_d_unites.md)
