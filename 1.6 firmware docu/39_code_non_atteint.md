# 39. Le code que rien n'atteint

[Sommaire](README.md) | [Précédent](38_tampon_d_edition.md) | [Suivant](40_programmes_et_applications.md)

La carte de la ROM ([chapitre 21](21_carte_de_la_rom.md)) part des adresses que le processeur exécute à coup sûr : le démarrage, les interruptions, les instructions `RST`, la table des appels système. Elle suit ensuite chaque saut, chaque appel, les relais entre pages, les tables d'adresses, les descripteurs d'écrans, les filets d'erreur et les cases de routines de contexte. Les octets qui restent hors de ce parcours et qui se lisent comme du code forment le « code non atteint ».

Sans les cinq chemins décrits plus bas, le parcours laisse de côté 2 640 octets qui se lisent comme du code. Une bonne part est pourtant exécutée, par des chemins indirects ; une autre est faite de données qui ressemblent à des instructions. Ces cas une fois reconnus, il reste 1 675 octets, en 75 zones.

## Les chemins indirects

Cinq mécanismes font passer le processeur dans du code qu'aucune adresse écrite en clair ne désigne :

1. Les écrans de réglages. Chaque article des listes de `MODE`, `FORMT`, de la table et des tracés statistiques contient quatre octets de code, exécutés par `JP (HL)` sur IX + 11 (`01:69CFh`). Les 73 articles et leur code sont décrits au [chapitre 37](37_ecrans_et_editeurs.md). Les 73 articles occupent 1 241 octets.
2. Les fins d'évaluation placées sur la pile des opérateurs. L'entrée de l'interpréteur empile, avec la routine `2144h`, l'adresse `03:5936h` (ou `593Eh`) au-dessous de l'expression à évaluer (`03:5844h`, `03:581Eh`). Quand la pile des opérateurs est remontée, par `End` ou `Else` (`03:430Dh`) ou par la routine `03:6893h`, l'adresse est reprise par `2171h`, placée sur la pile du processeur par `PUSH BC`, et le `RET` qui suit y saute. Le code de `5936h` reprend alors les trois valeurs que l'entrée de l'interpréteur avait passées de la pile du processeur à la pile des opérateurs, et les y remet ; `593Eh` n'en reprend qu'une.
3. Les adresses de retour préparées dans un registre. Les commandes `SinR`, `LgstR` et `TwoVar` chargent dans DE l'adresse de leur suite (`03:51B7h`, `51BBh`, `51BFh`) avant de rejoindre une partie commune qui l'empile (`03:4513h`) : le `RET` final de cette partie mène à la suite propre à chaque commande. La page 02h fait de même avec HL (`02:5B5Fh`, `5C74h`, `5CDFh`, `5D14h` vers `79DCh` à `79E8h`).
4. Les fonctions appliquées par la page 02h. Pour un calcul qui dépend du type de son argument, la page 02h charge dans HL l'adresse de la fonction à appliquer à un réel (par exemple `02:4E4Ah` vers `6622h`, `02:4E67h` vers `6E74h`), puis passe par un aiguillage selon le type qui finit par `JP (HL)` (`02:4E66h`, `4E8Eh`, `512Eh`).
5. Les articles de menu de genre 4. L'exécution d'un article de ce genre saute dans l'article lui-même, sur l'instruction `JP` qui suit l'octet de genre (`00:04AFh` : `INC HL`, `JP (HL)`). C'est le cas des quatre accents du menu de `01:4FC5h` (`01:67EEh` à `6800h`), qui mènent à `01:4D55h` et suivantes.

Le parcours de la carte suit ces cinq chemins : la règle des deux derniers est générale (articles de genre 4 dans `carte2.py`, adresses chargées puis exécutées ou empilées dans `carte4.py`), les deux premiers sont décrits par `reglages.py` et par la liste des entrées ajoutées de `carte.py`.

## Les données lues comme du code

Plusieurs tables, placées entre deux routines, se lisent aussi comme des instructions. La carte les classe parmi les données :

- `04:6044h` à `6064h` : les seize codes des zooms et des dessins pilotés au curseur (`BOX`, `ZIN`, `ZOUT`, `PTON`, `PTOFF`, `PTCHG`, `VERT`, `CIRCL`, `PEN`, `ZOOMX`, `ZOOMY`, `ZINT`, `LINE`, `TEXT`, `HORIZ`, `EXPLR`) et leurs numéros d'opération ([chapitre 30](30_graphique.md)) ;
- `0A:6A85h` : le chiffre affiché pour chaque niveau de contraste, de 0 à 31 ;
- `0A:67DFh` : les onze types de variables (`REAL`, `CPLX`, `LIST`, `VECT`, `MATR`, `STRN`, `EQU`, `CONS`, `PRGM`, `GDB`, `PIC`), chacun avec un décalage ;
- `0A:5A62h` : les adresses des coefficients `e` à `a` du bloc statistique, lues à rebours ;
- `00:1AF9h`, `09:5402h`, `0B:742Eh` : des fins de textes ;
- `01:6806h` : deux articles de genre 4 (`A-B` et `E-F`, qui mènent à la routine de la touche MORE) d'une définition de menu de dix cases, en `01:504Eh`, que la table des numéros de menu ne désigne pas. Le système s'en sert pourtant : quand la définition du menu `0Dh` (`5042h`) doit être affichée alors que la pile 1 porte un menu, `01:483Dh` écrit `504Eh` à sa place dans la pile. C'est le menu des lettres A à F dans l'éditeur de programmes ([chapitre 26](26_menus.md)).

## Ce qui reste

Les 75 zones restantes se répartissent en quelques familles.

- Le vieil éditeur des listes statistiques (15 zones, 711 octets, de `06:7391h` à `06:7BB5h`). Son installation (`06:7394h`) pose le descripteur `06:7420h`, et ses routines ouvrent les menus `36h` et `38h`. Rien n'appelle ces routines ; quelques morceaux de la même région sont atteints par ailleurs (`06:739Dh` depuis `06:6AD0h`). Appelé comme une routine par un programme, `06:7391h` affiche un écran de l'ancienne génération (invites « xlist Name=xStat » et « ylist Name=yStat », menu `CALC`, `EDIT`, `DRAW`, `FCST`), puis la calculatrice ne répond plus aux touches. Lancé en repartant de la boucle des touches, il accepte les deux noms, puis s'arrête sur « list length mismatch » ([chapitre 41](41_curiosites.md)). L'écran de calcul statistique de la même génération (`06:6AC2h`) s'atteint par la case `CALC` du menu `35h`, qu'un programme de six octets affiche.
- Des routines complètes, de la première instruction au `RET`, qu'aucune instruction ni aucune table ne désigne. La plus curieuse est `00:1ADBh`, qui écrit « Willy DO BE DO BE DO » sur la quatrième ligne de l'écran, attend un moment et revient à l'écran de calcul. Un programme de trois octets tapé sur la calculatrice la lance ([chapitre 41](41_curiosites.md)).
- Des entrées voisines : quelques octets placés juste après un `RET` ou un saut, qui chargent un registre puis rejoignent une routine utilisée. Ce sont des variantes d'une famille d'entrées dont les autres servent, par exemple en page 05h autour de `689Ch` et `6922h`, où chaque entrée fixe un décalage dans C.
- Des branches de chaînes de tests : une suite de comparaisons de codes de touche que la chaîne réellement parcourue ne rejoint pas (pages 01h, 0Bh et 0Ch).
- Quelques morceaux du chargeur flash de la page 0Fh.

Le tableau donne chaque zone, sa taille, ce qui la précède immédiatement, ses premières instructions et, quand elle est établie, sa nature.

| Zone | Octets | Avant | Premières instructions | Nature |
|---|---|---|---|---|
| 00:1ADB | 30 | `RET` | `CALL 3DCA` ; `LD HL,0003` ; `LD (C00F),HL` ; `LD HL,1AF9` ... | routine complète : efface l'écran, écrit « Willy DO BE DO BE DO » ligne 3, colonne 0 (`LD HL,0003` range 3 dans `_curRow` et 0 dans `_curCol`), attend environ 5 × 65 535 tours, puis revient à l'écran de calcul (`056Eh`) |
| 01:42CE | 23 | `RET` | `CALL 122C` ; `LD HL,(C1FB)` ; `LD A,03` ; `CP (HL)` ... | routine complète : appelle `122Ch`, vérifie que l'octet désigné par `C1FBh` vaut 3, puis recopie un octet vers OP1 |
| 01:4623 | 50 | `RET` | `CP 1A` ; `JR NZ,462D` ; `LD HL,(C00F)` ; `PUSH HL` ... | branche d'une chaîne de tests de codes de touche, que la chaîne utilisée ne rejoint pas |
| 01:7986 | 12 | `RET` | `LD HL,(C00F)` ; `PUSH HL` ; `SUB A` ; `LD (C010),A` ... | entrée voisine de `7976h` : garde la position du curseur, colonne 0, B = 20 |
| 02:4E8F | 6 | `JP (HL)` | `LD A,C` ; `OR A` ; `JP NZ,0EB0` ; `RET` | après le trampoline `JP (HL)` de `4E8Eh` : erreur DATA TYPE si C n'est pas nul, sinon retour |
| 02:6551 | 16 | `RET` | `LD A,C` ; `CP 44` ; `JP NZ,0EB0` ; `CALL 5F70` ... | contrôle propre aux deux entrées qui suivent : type `44h` exigé, sinon erreur DATA TYPE |
| 02:65F1 | 49 | `RET` | `CALL 6551` ; `XOR A` ; `SCF` ; `CALL 6561` ... | deux entrées, `65F1h` et `65FCh`, qui commencent par le contrôle de `6551h` |
| 02:6648 | 5 | `JP 10E9` | `LD A,(C9DE)` ; `JR 6651` | entrée voisine : lit `C9DEh` puis rejoint `6651h` |
| 02:6AEE | 3 | `RET` | `XOR A` ; `JR 6AF3` | entrée voisine : A = 0 puis `6AF3h` |
| 02:783D | 11 | `JR 77E3` | `JR Z,77E3` ; `LD A,(C0C5)` ; `INC A` ; `LD (C0C5),A` ... | fin de boucle : incrémente `C0C5h` et revient en `77E3h` |
| 03:45C7 | 3 | `JR 4580` | `POP AF` ; `JR 45CE` | deux instructions isolées entre deux sauts |
| 04:4A6A | 5 | `RET` | `LD HL,26A8` ; `JR 4A72` | entrée voisine : HL = `26A8h`, un texte de la page 0, puis `4A72h` |
| 04:4ECD | 35 | `JP 5A99` | `CALL 4EDA` ; `CALL 224F` ; `SET 3,(IY+24)` ; `JP 4DDC` ... | un appel suivi d'un saut, puis une routine qui choisit un nom d'équation selon le mode de graphe (`16BFh`, `16CBh`, `16B4h`) |
| 04:561F | 21 | `JP 501C` | `LD A,(D13E)` ; `PUSH AF` ; `CP 06` ; `CALL Z,072F` ... | après un saut : ferme le menu si la rangée vaut 6 ou 8 (`072Fh`), remet les drapeaux du graphe (`65A5h`), puis `4C96h` |
| 04:6F7E | 7 | `JR 6F99` | `DEC B` ; `CALL 6FA4` ; `INC B` ; `JR 6F7B` | boucle courte autour de `6FA4h` |
| 05:66CF | 6 | `JR 6730` | `LD A,(C0C1)` ; `SCF` ; `JR 66EE` | entrée voisine : lit `C0C1h`, retenue mise, puis `66EEh` |
| 05:67C8 | 6 | `JR 67AA` | `LD BC,(C0BA)` ; `JR 67AA` | entrée voisine : BC = (`C0BAh`), puis `67AAh` |
| 05:68D7 | 14 | `JR 689C` | `LD DE,C089` ; `LD C,BE` ; `JR 689C` ; `LD DE,C089` ... | deux entrées de la famille `689Ch` (C = `BEh` et `C8h`), entre des entrées utilisées |
| 05:6945 | 8 | `JR 6904` | `LD C,14` ; `JR 6922` ; `LD C,28` ; `JR 6922` | deux entrées de la famille `6922h` (C = `14h` et `28h`) |
| 05:6965 | 4 | `JR 6922` | `LD C,6E` ; `JR 6922` | entrée de la famille `6922h` (C = `6Eh`) |
| 05:6996 | 4 | `JR 6980` | `LD C,A0` ; `JR 6922` | entrée de la famille `6922h` (C = `A0h`) |
| 06:6CF4 | 21 | données | `LD HL,2672` ; `CALL 3DD0` ; `CALL 6CAB` ; `SUB A` ... | trois petites entrées : écrit `PRegC` (texte `2672h`) puis appelle `6CABh` ; deux appels suivis d'un saut |
| 06:71F4 | 18 | `RET` | `LD HL,C08A` ; `LD A,(HL)` ; `CP 00` ; `JR Z,7205` ... | routine complète : écrit le nom rangé dans OP1 (longueur en `C08Ah`, puis les caractères) |
| 06:7255 | 15 | `RET` | `PUSH HL` ; `PUSH DE` ; `LD HL,(D2C1)` ; `LD DE,(D2BD)` ... | routine complète : compare `D2C1h` et `D2BDh`, deux pointeurs de l'écran des résultats statistiques |
| 06:7391 | 12 | `RET` | `CALL 7BAA` ; `LD HL,7420` ; `CALL 07D1` ; `CALL 7580` | vieil éditeur des listes statistiques |
| 06:742E | 7 | `RET` | `RST 10` ; `JR C,7446` ; `LD B,1F` ; `JR 743F` | vieil éditeur des listes statistiques |
| 06:7467 | 179 | données | `LD DE,C3BE` ; `LD A,(DE)` ; `LD (HL),L` ; `CP 03` ... | vieil éditeur des listes statistiques |
| 06:7527 | 103 | données | `RRCA` ; `CALL 789B` ; `JR C,7537` ; `XOR A` ... | vieil éditeur des listes statistiques |
| 06:769D | 5 | `JP 4EC4` | `CP C1` ; `JP Z,7391` | vieil éditeur des listes statistiques |
| 06:76D3 | 38 | données | `SUB (HL)` ; `HALT` ; `LD HL,(D069)` ; `INC HL` ... | vieil éditeur des listes statistiques |
| 06:7721 | 43 | données | `SUB (HL)` ; `HALT` ; `CALL 3AC4` ; `CALL 3AC4` ... | vieil éditeur des listes statistiques |
| 06:7750 | 6 | données | `LD (C00F),A` ; `JP 79D9` | vieil éditeur des listes statistiques |
| 06:7762 | 85 | données | `CP B` ; `HALT` ; `XOR 10` ; `BIT 4,A` ... | vieil éditeur des listes statistiques |
| 06:77C5 | 69 | données | `LD L,CD` ; `SUB (HL)` ; `HALT` ; `CALL 2AC2` ... | vieil éditeur des listes statistiques |
| 06:7873 | 97 | `RET` | `LD DE,(D069)` ; `LD HL,0001` ; `CALL 0107` ; `RET NC` ... | vieil éditeur des listes statistiques |
| 06:7948 | 5 | `RET` | `LD A,03` ; `LD (C00F),A` | vieil éditeur des listes statistiques |
| 06:79E8 | 33 | `JP 4BB4` | `CALL 306E` ; `JR NZ,7A09` ; `LD A,(D1B0)` ; `BIT 4,A` ... | vieil éditeur des listes statistiques |
| 06:7B8E | 23 | `JR 7BB6` | `CALL 7BCD` ; `LD HL,7B89` ; `CALL 0F41` ; `CALL 306E` ... | vieil éditeur des listes statistiques |
| 06:7BAA | 6 | `JR 7BB3` | `LD HL,7BB6` ; `CALL 0F41` | vieil éditeur des listes statistiques |
| 07:57B4 | 18 | `RET` | `CALL 30BC` ; `SET 0,(IY+12)` ; `LD A,0A` ; `SET 1,(IY+28)` ... | entrée voisine de `57A2h` : lève le bit 0 de `(IY+12)` et le bit 1 de `(IY+28)` |
| 08:4049 | 4 | `RET` | `PUSH AF` ; `SCF` ; `JR 4072` | entrée voisine : retenue mise, puis `4072h` |
| 08:422B | 5 | `JR 4222` | `CALL 2F48` ; `JR 4253` | appel de `2F48h` puis saut, entre deux sauts |
| 08:5AFD | 9 | `RET` | `CALL 00EE` ; `RET Z` ; `POP HL` ; `CALL 3BCC` ... | routine complète : si `00EEh` rend NZ, abandonne l'appelant et appelle `3BCCh` |
| 08:5D6C | 5 | `JR 5D41` | `LD HL,0000` ; `JR 5D64` | entrée voisine : HL = 0 puis `5D64h` |
| 08:6472 | 19 | `JR 6427` | `CALL 234F` ; `CALL 3D82` ; `JP Z,21F3` ; `RES 6,(IY+29)` ... | autre fin du calcul des régressions : résultats déclarés périmés (bit 6 de `(IY+29)` remis), puis `66F8h` |
| 08:68AB | 9 | `JP 119A` | `EX DE,HL` ; `CALL 46DE` ; `EX DE,HL` ; `CALL 3578` ... | routine complète de quatre instructions (`46DEh`, `3578h`) |
| 08:6ECB | 5 | `JP (HL)` | `LD HL,C415` ; `RST 20` ; `RET` | après un `JP (HL)` : HL = `C415h`, début du bloc statistique, lecture dans OP1 |
| 08:7D4C | 22 | `RET` | `CALL 107E` ; `RST 08` ; `PUSH AF` ; `DEC A` ... | routine complète qui passe par `2ACEh` et `2AD4h` selon la valeur de A |
| 0A:4108 | 5 | `JP 193F` | `CALL 4115` ; `JR 4116` | entrée voisine : appels de `4115h` puis `4116h` |
| 0A:4CD3 | 5 | `JR 4D0D` | `CALL 11EF` ; `LD D,02` | entrée voisine : appel de `11EFh`, D = 2 |
| 0A:5238 | 12 | `JR 5227` | `CALL 224F` ; `CALL 2378` ; `CALL 5244` ; `JP 410D` | entrée voisine : `224Fh`, `2378h`, `5244h`, puis `410Dh` |
| 0A:5B4B | 4 | `JP 5BF5` | `CALL 0F67` ; `RET` | appel de `0F67h` puis retour |
| 0B:4143 | 38 | `RET` | `CALL 495E` ; `LD A,01` ; `LD (D13D),A` ; `CALL 49DA` ... | routine complète : prépare un écran (`D13Dh` = 1, routine de contexte `C1A7h` = `4310h`) |
| 0B:49D5 | 5 | `JP 51EC` | `CALL 002B` ; `SCF` ; `RET` | entrée voisine : appel de `002Bh`, retenue mise, retour |
| 0B:4BDF | 8 | `RET` | `PUSH DE` ; `LD HL,(D06D)` ; `INC HL` ; `INC HL` ... | entrée voisine : DE gardé, HL = (`D06Dh`) + 2, puis `4BD3h` |
| 0B:5229 | 19 | `RET` | `CALL 3C50` ; `LD A,(HL)` ; `CP 20` ; `RET Z` ... | routine complète : avance la colonne du curseur jusqu'à un espace |
| 0B:5418 | 29 | `RET` | `LD HL,(C00F)` ; `PUSH HL` ; `LD HL,D06F` ; `LD A,(HL)` ... | routine complète : efface une ligne de 21 caractères, dont le numéro est lu en `D06Fh`, puis remet le curseur |
| 0B:5862 | 8 | `RET` | `CALL 5873` ; `XOR FF` ; `AND (HL)` ; `LD (HL),A` ... | routine complète : efface dans (HL) les bits du masque rendu par `5873h` |
| 0B:62E9 | 4 | `RET` | `CP 06` ; `JR NZ,630E` | branche d'une chaîne de tests de codes de touche, que la chaîne utilisée ne rejoint pas |
| 0B:630E | 18 | `RET` | `CP 01` ; `JR NZ,6317` ; `LD HL,C010` ; `INC (HL)` ... | branche d'une chaîne de tests de codes de touche, que la chaîne utilisée ne rejoint pas |
| 0B:63CD | 38 | `RET` | `RST 08` ; `LD A,(IY+2)` ; `BIT 4,A` ; `JP NZ,16BF` ... | routine complète : nom d'équation selon le mode de graphe, suivie d'une autre qui rend `85h` à `88h` selon le mode |
| 0B:66C0 | 7 | `RET` | `SET 1,(IY+21)` ; `JP 00C5` | entrée voisine : lève le bit 1 de `(IY+21)` puis `00C5h` |
| 0B:7A39 | 55 | `RET` | `CALL 7AB0` ; `CALL 4DC8` ; `RES 1,(IY+14)` ; `CALL 5D2D` ... | deux routines complètes autour de `4DC8h` et `5D2Dh` |
| 0B:7A76 | 29 | `JP 5D55` | `LD A,06` ; `LD HL,C089` ; `LD B,A` ; `LD A,(C089)` ... | routine complète : choisit OP3 ou `D149h` selon le contenu de OP1 (`0FCCh`) |
| 0C:53D5 | 5 | `JP 2966` | `LD HL,296C` ; `JR 53E0` | entrée voisine : HL = `296Ch`, puis `53E0h` |
| 0C:54E6 | 17 | `JP 2966` | `CP 91` ; `JR NZ,54FA` ; `CALL 55EC` ; `LD A,(D065)` ... | branche d'une chaîne de tests de codes de touche, que la chaîne utilisée ne rejoint pas |
| 0C:54FA | 4 | `JR 54CF` | `CP 9B` ; `JR NZ,5528` | branche d'une chaîne de tests de codes de touche, que la chaîne utilisée ne rejoint pas |
| 0C:5528 | 4 | `JR 54D2` | `CP 97` ; `JR NZ,555B` | branche d'une chaîne de tests de codes de touche, que la chaîne utilisée ne rejoint pas |
| 0C:555B | 79 | `JR 551D` | `CP 99` ; `JR NZ,557F` ; `CALL 55EC` ; `LD A,(D06B)` ... | branche d'une chaîne de tests de codes de touche, que la chaîne utilisée ne rejoint pas |
| 0D:5881 | 8 | `RET` | `PUSH HL` ; `LD A,D` ; `CALL 1250` ; `ADD A,E` ... | routine complète : A = D traité par `1250h`, plus E |
| 0D:61CD | 13 | données | `PUSH BC` ; `PUSH DE` ; `PUSH HL` ; `LD A,B` ... | routine complète : appelle `3D94h` en gardant BC, DE et HL |
| 0F:4132 | 4 | `RET` | `LD H,92` ; `JR 4138` | chargeur flash |
| 0F:41C8 | 29 | `JR 41EB` | `LD (C0E3),DE` ; `PUSH BC` ; `CALL 4254` ; `POP BC` ... | chargeur flash |
| 0F:43C6 | 18 | données | `RST 10` ; `LD BC,0728` ; `DEC BC` ; `LD A,C` ... | chargeur flash |
| 0F:4563 | 31 | `JP 4487` | `PUSH AF` ; `PUSH HL` ; `LD HL,(C00D)` ; `PUSH HL` ... | chargeur flash |

## Portée de la recherche

Pour chacune de ces zones, l'absence de référence vaut pour les formes d'adresses que le parcours sait lire : appels, sauts, relais, tables de mots, adresses chargées puis exécutées ou empilées. Une adresse calculée (une base plus un décalage) ou fabriquée octet par octet échapperait à cette recherche. Rien n'appelant ces routines, leur rôle ne se lit que dans leurs instructions : aucun appel ne dit ce qu'elles reçoivent ni ce qu'on attend d'elles.

---
[Sommaire](README.md) | [Précédent](38_tampon_d_edition.md) | [Suivant](40_programmes_et_applications.md)
