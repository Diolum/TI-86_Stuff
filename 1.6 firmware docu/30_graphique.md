# 30. Graphique : tampon, points, lignes

[Sommaire](README.md) | [Précédent](29_fonctions_mathematiques.md) | [Suivant](31_schema_electrique.md)

L'écran de la TI-86 fait 128 points sur 64. Sa mémoire, 1024 octets à partir de `FC00h`, est lue par le contrôleur d'écran (voir le [chapitre 7](07_ecran_et_contraste.md)). Le graphe n'y est pas dessiné directement : il est construit dans un tampon de même taille, `_plotSScreen`, en `C9FAh`, puis recopié.

## Un point

Les coordonnées d'un point sont données en pixels : B pour la colonne, C pour la ligne, comptée depuis le bas.

- La routine `702Fh` accepte le point si B est inférieur à 127 et C compris entre 1 et 63 ; sinon elle rend la retenue et le point est ignoré.
- La routine `7005h` calcule sa place : l'octet numéro 16 × (63 - C) + B / 8 dans la zone, et dans A le masque du bit, lu dans la table de huit octets `7027h` (`80h`, `40h`, ... `01h`). La ligne 63 est donc la ligne du haut de la mémoire.

L'écriture se fait en `6FA4h`. Le mode est donné dans D :

| D | Effet |
|---|---|
| 0 | éteint le point |
| 1 | allume le point |
| 2 | inverse le point |
| 3 | teste le point : le bit lu revient dans A, rien n'est écrit |
| 4 | donne au point la valeur qu'il a dans l'autre zone (tampon ou écran) |

La zone modifiée dépend de deux drapeaux. Si le bit 5 de `(IY+27)` est mis, seul le tampon change. Sinon, si `plotloc` (bit 1 de `(IY+2)`) est mis, seul l'écran change. Dans les autres cas, l'octet est modifié dans le tampon puis recopié à la même place dans l'écran : le point apparaît tout de suite et reste dans le tampon.

L'entrée publiée `_IPoint` (`6F2Ch`) passe par cette routine. Quand le bit 3 de `(IY+20)` est mis, et selon la valeur de `CEC6h`, elle dessine aussi des points voisins en se comparant au point précédent, rangé en `CECBh`. Ces variantes font le trait épais et les hachures : voir plus bas, « Le dessin des styles ».

## Une ligne

L'entrée `_ILine` (`6E14h`) trace une ligne du point (B, C) au point (D, E), avec le même mode dans H. Elle range le point de départ en `CECBh`, calcule les écarts en colonnes et en lignes, note leurs signes dans les bits 4 et 5 de H, échange les deux axes quand l'écart vertical est le plus grand (bit 6 de B), puis avance pas à pas en ne gardant que des additions et des soustractions d'entiers.

## Le tampon et l'écran

- `6B64h` efface le tampon : il met un octet nul en `C9FAh`, puis le recopie sur les 1023 suivants (`LDIR`).
- `_GRBUFCPY` (`6B72h`) recopie le tampon dans la mémoire de l'écran. La longueur dépend de `D13Eh` : 768 octets (48 lignes) si la case vaut moins de 7, 896 octets (56 lignes) si elle vaut 7, 1024 octets au-delà. Le bas de l'écran garde ainsi la place des menus. La même case place le crayon graphique : `4814h` met la colonne `_penCol` à 0 et la ligne `_penRow` à 8 × (D13Eh) - 7.
- `_PDspGrph` (`4191h`) affiche le graphe : elle efface `plotloc`, appelle `7116h` si le bit 0 de `(IY+3)` est mis, recopie le tampon par `_GRBUFCPY` (sauf quand les bits 6 de `(IY+12)` et 2 de `(IY+2)` sont mis tous les deux), puis appelle `6401h`.

## Une fenêtre par mode de graphe

Chaque mode de graphe garde sa propre fenêtre, son propre format et ses propres variables, rangés à la suite en RAM. Les six bornes et pas de la fenêtre occupent chacun 10 octets, au format des nombres de la calculatrice.

| Mode | Format | Variables propres | xMin | xMax | xScl | yMin | yMax | yScl |
|---|---|---|---|---|---|---|---|---|
| fonction | `C667h` | `lower` (`C6A4h`), `upper` (`C6AEh`), `xRes` (`C6B8h`) | `C668h` | `C672h` | `C67Ch` | `C686h` | `C690h` | `C69Ah` |
| polaire | `C6C4h` | `θMin` (`C6C5h`), `θMax` (`C6CFh`), `θStep` (`C6D9h`) | `C6E3h` | `C6EDh` | `C6F7h` | `C701h` | `C70Bh` | `C715h` |
| paramétrique | `C721h` | `tMin` (`C722h`), `tMax` (`C72Ch`), `tStep` (`C736h`) | `C740h` | `C74Ah` | `C754h` | `C75Eh` | `C768h` | `C772h` |
| équations différentielles | `C77Eh` | `difTol` (`C77Fh`), `tPlot` (`C789h`), `tMin` (`C793h`), `tMax` (`C79Dh`), `tStep` (`C7A7h`) | `C7B1h` | `C7BBh` | `C7C5h` | `C7CFh` | `C7D9h` | `C7E3h` |

Le reste du système ne lit pas ces blocs directement. Six cases de deux octets, de `C55Dh` à `C568h`, donnent l'adresse de `xMin`, `xMax`, `xScl`, `yMin`, `yMax` et `yScl` dans le bloc du mode courant. Le changement de mode les remplit : les routines `04:6871h` (fonction), `04:6896h` (polaire), `04:68A9h` (paramétrique) et `04:68BCh` (équations différentielles) rangent d'abord le format courant, l'octet `(IY+4)`, dans la case du mode quitté (`04:683Ah`). Elles lèvent ensuite le bit du nouveau mode dans `(IY+2)`, reprennent son format, et recopient ses six adresses, prises dans quatre tables de la page 04h (`68CFh`, `68DBh`, `68E7h`, `68F3h`).

Une variable intégrée de la fenêtre, comme `xMin` ou `tStep`, se lit par la table `03:61FCh`, un mot par numéro de variable ([chapitre 14](14_ti_basic.md)) ; les numéros à partir de `36h` y sont rangés 13h places plus bas (`03:61CDh`). Pour `xScl` à `yMax`, le mot de la table désigne une des six cases de `C55Dh` à `C568h`, et la valeur suit donc le mode courant. Pour `tMin`, `tMax` et `tStep`, le mode des équations différentielles mène à son propre bloc, à partir de `C793h`.

## Des nombres aux points

L'écran de graphe compte 127 colonnes, de 0 à 126, et 63 lignes, de 1 à 63 en partant du bas (voir plus haut, « Un point »). L'écart entre deux points voisins se calcule à chaque tracé :

- `04:67FBh` range en `C63Dh` la valeur Δx = (xMax - xMin) / 126, et en `C651h` son inverse arrondi (`_FPRECIP`) ;
- `04:679Bh` range en `C647h` la valeur Δy = (yMax - yMin) / 62, et en `C65Bh` son inverse arrondi.

Si la borne haute n'est pas plus grande que la borne basse, ou si l'écart sort de la plage des nombres, l'erreur 20, « GRAPH WINDOW », est levée (`0EE1h`). Ces calculs faits, `04:71C0h` recopie `xMin` en `C572h` et range 0 en `C57Ch`, le décalage en colonnes que la trace peut ajouter (voir plus bas).

Trois routines passent ensuite d'un repère à l'autre :

| Routine | Relais | Calcul |
|---|---|---|
| `04:4110h` | `305Ch` | colonne = (x - `C572h`) × (1 / Δx) - `C57Ch` |
| `04:4103h` | `3056h` | ligne = (y - yMin) × (1 / Δy) + 1 |
| `04:40A4h` | fonction 01h de la page 04h | x = `C572h` + Δx × (colonne + `C57Ch`), y = yMin + Δy × (ligne - 1) |

Les deux premières arrondissent le résultat (`04:4159h`) et le rendent en entier dans A (`3CDAh`). La troisième fait l'inverse : elle donne les coordonnées d'un point de l'écran. Quand le bit 7 de `(IY+26)` est mis, le numéro de point y est pris avec le signe opposé.

## Le retracé

Le retracé complet commence en `04:7116h`. Si le bit 7 de `(IY+36)` est mis, le programme d'extension `GRF` est appelé d'abord et peut remplacer le tracé ([chapitre 17](17_extensions_et_programmes_officiels.md)). La routine lit ensuite `xRes` et range sa partie entière en `C614h`, recalcule Δy et Δx, puis efface le tampon (`6B64h`) avant de dessiner.

### Le tracé partiel

Quand des équations ont seulement été ajoutées depuis le dernier tracé, le suivant garde l'image et ne dessine qu'elles. Deux bits de `(IY+21)` tiennent ce compte : le bit 1 demande un retracé complet, le bit 0 signale des ajouts.

- La sélection d'une équation par son numéro, par exemple `FnOn 2` (`0C:66F8h`), lève le bit 5 de son type. Si aucun retracé complet n'est demandé, le type devient `14h`, bits hauts gardés, et le bit 0 de `(IY+21)` est levé ; `00E6h` marque ensuite le graphe à retracer.
- Une équation de graphe définie par `=` reçoit d'emblée le type `14h` ([chapitre 27](27_variables.md)). Sélectionnée, elle lève le bit 0 et passe par `00D6h`, sauf si un retracé complet est déjà demandé (`03:66AFh` à `66C1h`). Toute autre modification passe par `00CCh`, qui lève le bit 1.
- Au début du tracé (`04:71E0h`), quand les deux bits valent 01, la routine `_GRBUFCPY` (`6B72h`) remet l'ancienne image à l'écran au lieu d'effacer le tampon. Le parcours des équations (`08:5074h` à `5085h`) ne garde alors que celles de type `14h`.
- À la fin du tracé, toutes les équations de type `14h` repassent au type `0Ah` (`04:7403h`, action 1 du parcours `08:4FFDh`, `08:504Bh`), et les deux bits de `(IY+21)` sont remis à zéro (`04:73E4h`, `04:73E8h`).

Après un tracé de `y1`, la suite `y4=3` laisse `y4` au type `34h` (`14h` et le bit 5) et lève le bit 0. La touche GRAPH recopie alors l'image et ne trace que `y4`, qui revient ensuite au type `2Ah`.

Le retrait d'une équation de la sélection (`0C:66E0h`) baisse le bit 5. Si le bit 3 du type est nul, le bit 1 de `(IY+21)` est levé et le graphe est marqué à retracer. Or le type `0Ah` a toujours son bit 3 ; seul `14h` l'a nul, c'est le bit 4 qui les distingue. Une équation déjà dessinée quitte donc la sélection sans que le graphe soit marqué : après un tracé de `y1`, `FnOff 1` retire `y1`, mais la touche GRAPH montre encore sa courbe. `FnOff` sans argument passe par un autre chemin (`08:51E1h`), qui appelle `00CCh` et fait bien retracer le graphe.

## Le curseur et les codes du graphe

L'écran du graphe a pour descripteur `04:4CB6h`. Quand il s'ouvre (`04:4C12h`), le curseur libre est placé au centre, colonne 63 et ligne 32 : les deux octets de `C556h` (ligne, puis colonne) reçoivent `20h` et `3Fh` (`04:4CA1h`), et la même position est copiée en `C558h` et `CEAEh`.

Une touche passe par `04:4D8Fh`. Les flèches (codes 01h à 04h) déplacent le curseur. Les autres codes, et ceux des menus du graphe, qui arrivent précédés de `FEh` avec le second octet en `C007h`, sont aiguillés en `04:577Ah` :

| Code | Article | Routine |
|---|---|---|
| `FEEDh` | `ZSTD` | `04:64E8h` puis `04:6AD1h` |
| `FEF4h` | `ZRCL` | `04:6951h` |
| `FEEBh` | `ZSTO` | `04:69BDh` |
| `FEFCh` | `ZPREV` | `04:6923h` |
| `FEECh` | `ZSQR` | `04:69C0h` |
| `FED0h` | `ZDECM` | `04:68FFh` |
| `FEF2h` | `ZTRIG` | `04:6A3Eh` |
| `FED8h` | `ZFIT` | `08:4829h` (relais `338Ch`) |
| `FEBEh` | `ZDATA` | `08:5746h` (relais `336Eh`) |
| `FEEEh`, `FEE7h` | `STGDB`, `RCGDB` | menu des noms `6Ah` et ligne de saisie du nom (`06:5AC3h`), puis rangement ou rappel d'une base de graphe (`04:57A4h`) |
| `FEEFh`, `FEE8h` | `STPIC`, `RCPIC` | menu des noms `69h` et ligne de saisie du nom, puis rangement ou rappel d'une image |
| `FEDCh`, `FEEAh`, `FEF6h`, `FEC0h`, `FEBDh`, `FED3h` | `HIST`, `SCAT`, `xyLINE`, `BOX`, `MBOX`, `DRREG` (menu de dessin des statistiques) | relais `34CAh` à `34E2h`, puis `04:47C7h` pour `DRREG` |

Après un zoom, le graphe est retracé (`04:7116h`) si le bit 0 de `(IY+3)` le demande. Pour les neuf codes `ZSTD`, `ZRCL`, `ZSQR`, `ZDECM`, `CLDRW`, `ZTRIG`, `ZPREV`, `ZDATA` et `ZFIT`, l'ouverture de l'écran ne retrace rien d'abord : la liste de ces codes est en `04:4CC3h`.

## Les zooms

Chaque zoom commence par garder la fenêtre courante pour `ZPREV` : `04:64E8h` copie les six nombres de la fenêtre du mode courant (60 octets) en `C826h`, puis `xRes` en mode fonction, et met le bit 7 de `(IY+4)` pour dire que cette copie existe.

| Zoom | Fenêtre obtenue |
|---|---|
| `ZSTD` | x et y de -10 à 10, `xScl` = `yScl` = 1, `xRes` = 1 en mode fonction. Le mode polaire remet θ de 0 à 2π par pas de π/24, le mode paramétrique t de 0 à 2π par pas de π/24 (360 et 7,5 en degrés). Le mode des équations différentielles remet de même t (à partir de `C793h`), puis `tPlot` à 0 et `difTol` à 0,001 (`04:6B0Ch`). |
| `ZDECM` | x de -6,3 à 6,3, y de -3,1 à 3,1, graduations à 1 : un point vaut 0,1 sur chaque axe. |
| `ZTRIG` | x de -472,5 à 472,5 degrés (-8,2467 à 8,2467 en radians), soit 7,5 degrés par point, `xScl` = 90 degrés (π/2) ; y de -4 à 4, `yScl` = 1. |
| `ZSQR` | garde le centre de la fenêtre et élargit l'axe dont le pas est le plus petit, jusqu'à Δx = 0,8363636 × Δy (constante `04:6A34h`). C'est le réglage qui fait paraître ronds les cercles. |
| `ZPREV` | échange la fenêtre courante et la copie gardée en `C826h`. |
| `ZSTO`, `ZRCL` | copient la fenêtre dans une zone de mémoire de zoom, ou l'inverse. |

La mémoire de zoom est commune aux quatre modes : les bornes en `C5CEh` (`zxMin` à `zyScl`, six nombres), `zxRes` en `C60Ah`, `zθMin` à `zθStep` en `C588h`, `ztPlot` en `C5A6h`, `ztMin` à `ztStep` en `C5B0h`. Dans les modes paramétrique et des équations différentielles, la copie porte d'un bloc sur les variables propres au mode et sur la fenêtre, qui les suivent en RAM (9 et 10 nombres). La copie efface au passage le bit 6 du premier octet de chaque nombre écrit (`04:69ABh`).

`ZIN`, `ZOUT`, `ZOOMX` et `ZOOMY` attendent qu'un point soit choisi au curseur, puis passent par `04:670Dh` (appel en `04:56A3h`). Pour chaque axe, `04:6763h` prend la demi-largeur, (max - min) / 2, la multiplie par le facteur, `xFact` (`C629h`) ou `yFact` (`C633h`), ou par son inverse quand la retenue est mise, puis range les nouvelles bornes de part et d'autre du point choisi. `ZIN` met la retenue et divise donc la largeur par le facteur ; `ZOUT` la multiplie. `ZOOMX` et `ZOOMY` passent sans retenue et remplacent le facteur de l'autre axe par 1 (`OP6`, `04:566Fh`), si bien qu'un seul axe change. La fenêtre précédente est gardée pour `ZPREV` (`04:6745h`), puis le graphe est retracé. À la remise à zéro des réglages, `xFact` et `yFact` valent 4 (`04:666Ch`).

`ZFIT` fait un passage du tracé avec le bit 3 de `(IY+2)` mis : le retracé ne vide pas alors le tampon (`04:71D6h`). Pendant ce passage, chaque valeur calculée est comparée à la plus petite et à la plus grande déjà vues, gardées en haut de la pile des nombres (`04:7B4Fh`) ; la première valeur sert de départ aux deux (`04:7B5Eh`). À la fin (`08:4829h` à `4874h`), `ZFIT` range la plus petite dans `yMin` et la plus grande dans `yMax`, sans marge, et marque le graphe à retracer en entier (`08:482Fh`, `08:4832h`). Si aucune valeur n'a pu être calculée, la fenêtre ne change pas (`08:4848h`). Sur la fenêtre standard, `y1=1-x` donne ainsi `yMin` = -9 et `yMax` = 11, et `y1=1/3*x` donne -3,33333333333 et 3,33333333333. Une équation constante donne deux bornes égales, et l'erreur 20, « GRAPH WINDOW ».

Pendant `ZSQR` et `ZFIT`, une erreur de calcul de numéro 1 à 5 (OVERFLOW, DIV BY ZERO, SINGULAR MAT, DOMAIN, INCREMENT) est remplacée par l'erreur 21, « ZOOM » : les deux routines posent un filet d'erreur qui fait cette conversion (`04:6A2Ah` et `08:4881h`).

## TRACE et le menu MATH

Pendant qu'un curseur est sur le graphe, l'opération en cours est notée par un numéro en `C555h` : `4Fh` pour le curseur libre, posé par défaut à l'ouverture (`04:4DE2h`). `TRACE` et les articles du menu `MATH` sont traduits en numéros d'opération par deux tables de 16 octets (`04:5A11h` pour les codes, `04:5A21h` pour les numéros, lue en sens inverse après la recherche `CPIR` de `04:5A6Fh`) :

![TRACE](images/30_trace.png)

*TRACE sur `y1=sin x` : le curseur suit la courbe, ses coordonnées s'écrivent en bas en petite police.*

| Code | Article | Opération | Code | Article | Opération |
|---|---|---|---|---|---|
| `FEF1h` | `TRACE` | `51h` | `FEE9h` | `ROOT` | `53h` |
| `FEDAh` | `FMAX` | `59h` | `FEDBh` | `FMIN` | `5Fh` |
| `FEDDh` | `INFLC` | `65h` | `FED1h` | `DIST` | `6Bh` |
| `FEDEh` | `∫f(x)` | `6Fh` | `FEF7h` | `YICPT` | `73h` |
| `FED6h` | `dy/dx` | `75h` | `FEE0h` | `ISECT` | `77h` |
| `FED9h` | `ARC` | `7Dh` | `FED2h` | `dr/dθ` | `81h` |
| `FED5h` | `dy/dt` | `83h` | `FED4h` | `dx/dt` | `85h` |
| `FEF0h` | `TANLN` | `87h` | `FEFDh` | (aucun menu) | `89h` |

Les zooms et les dessins qui se pilotent au curseur ont une table du même genre, `04:6044h`, lue en `04:6065h` : `BOX` reçoit `13h`, `ZIN` `0Bh`, `ZOUT` `0Dh`, `ZOOMX` `0Fh`, `ZOOMY` `11h`, `ZINT` `15h`, `LINE` `1Bh`, `PTON` `1Fh`, `PTOFF` `21h`, `PTCHG` `23h`, `CIRCL` `25h`, `VERT` `29h`, `PEN` `2Bh`, `TEXT` `2Fh`, `HORIZ` `31h` et `EXPLR` (`FEBCh`, du mode des équations différentielles) `33h`.

Le traitement des touches sépare ensuite les opérations de curseur, de numéro inférieur à `52h` (curseur libre et `TRACE`), des autres (`04:4E02h`). Les opérations `81h` à `85h`, propres aux modes polaire et paramétrique, passent par un test de plus (`04:654Eh`). `EVAL` (`FED7h`) a son propre chemin (`04:595Eh`).

Ces opérations partent de la première colonne, à partir de la colonne du milieu (63), qui soit un multiple de `xRes` : la table `04:5A31h` donne 63, 64, 63, 64, 65, 66, 63, 64 pour `xRes` = 1 à 8 (partie entière rangée en `C614h`), et la colonne est rangée en `C56Fh`.

## Le tracé en mode fonction

Après l'effacement du tampon, le retracé (`04:7116h`, suite en `04:71EAh`) remet à zéro le bit 6 du premier octet de chaque nombre de la mémoire de zoom, des fenêtres des quatre modes, des réglages de la table et de `dTime`, `fldRes`, `EStep` (`04:71FEh` à `7232h`, routine `7E39h`). Il range `FFh` en `CEC0h`, le compteur des motifs de hachure.

![Équation y1 et son tracé](images/30_equation_et_trace.png)

*L'éditeur des équations avec `y1=sin x`, puis son tracé dans la fenêtre standard.*

Les équations sont prises une à une : `C559h` garde le numéro de l'équation en cours, et `04:7D0Eh` passe à la suivante parmi celles qui sont sélectionnées (`2F06h`) ; zéro marque la fin. Pour chacune :

1. Le style est rangé en `CEC6h` (`04:7A84h`). En mode fonction, les styles sont rangés deux par octet à partir de `CEEFh` : l'équation de numéro impair dans le demi-octet haut, la suivante dans le demi-octet bas. Quand le bit 1 de `(IY+8)` est mis, toutes les équations prennent le style 0, ou le style 6 si `grfdot` (bit 0 de `(IY+4)`) demande un tracé en points. Ce bit marque le graphe tracé depuis l'écran du solveur ([chapitre 37](37_ecrans_et_editeurs.md)) : il est mis en `0C:5D31h`, et la courbe vient d'une variable temporaire dont le nom tient en un caractère, `2Ah` (`16AFh`).
2. La colonne part de 0 (`04:7DB0h`) et avance de `xRes` colonnes à chaque point, tant qu'elle reste en deçà de 126 (`04:74A9h`). Pour chaque colonne, l'abscisse est calculée par `04:40B2h`, l'équation est évaluée par l'interpréteur (relais `31BEh`, `03:5756h`), puis le point est dessiné (`04:7C64h`).
3. Une équation dont la valeur est une liste est tracée une fois par élément : la première liste rencontrée pendant l'évaluation fixe le nombre d'éléments en `D1ACh`, et `D1AAh` désigne l'élément pris à chaque passage, de 1 à ce nombre (`03:6814h`, `04:7BCFh`, `04:7C0Ah`). Une seconde liste d'une autre taille dans la même équation donne l'erreur 12, « DIM MISMATCH » (`03:6834h`).

Le dessin d'un point dépend du style. Les styles 0 à 3 relient le point au précédent ; les styles 2 et 3 font en plus avancer `CEC0h` de 0 à 3, puis revenir à 0, si bien que des équations hachurées successives prennent quatre motifs différents (`04:7AAFh`). Les styles 4 et 5 passent par `04:7C90h`, et le style 6 ne dessine que le point lui-même (`04:406Fh`). Ces sept valeurs suivent l'ordre des styles de la TI-86 : trait, trait épais, hachure au-dessus, hachure au-dessous, trajectoire, animation, points.

Deux réglages changent la marche de la boucle. Avec `grfsimul` (bit 1 de `(IY+4)`, réglage `SimulG`), le tracé passe par `04:74BFh`, qui avance colonne par colonne pour toutes les équations à la fois. Pendant le passage de `ZFIT` (bit 3 de `(IY+2)`), chaque valeur calculée est comparée aux deux extrêmes gardés sur la pile des nombres au lieu d'être dessinée (`04:7B4Fh`). En fin de tracé, le bit 0 de `(IY+3)`, qui demandait un retracé, est remis à zéro (`04:73BFh`).

## Pause et arrêt du tracé

Après chaque point, les boucles de tracé appellent `04:7B80h`, dans les quatre modes comme dans le tracé simultané. Cette routine regarde la touche ON, puis le clavier :

- ENTER (code brut `09h`, lu par `0245h`) met le tracé en pause. C'est la routine de la commande `Pause` du TI-BASIC qui attend (`03:7EE7h`, relais `3338h`) : un nouvel ENTER fait repartir le tracé du point où il s'était arrêté.
- ON arrête le tracé, que la pause soit en cours ou non. Le tampon est recopié à l'écran si un cercle d'animation était affiché, le pointeur de la pile des valeurs (`D28Dh`) reprend sa valeur du début, et le tracé se termine sans erreur (`04:73F2h`) : le graphe reste à moitié dessiné et le menu revient.
- Pendant le passage de `ZFIT` (bit 3 de `(IY+2)`), le clavier n'est pas lu, et ON lève l'erreur 6, « BREAK » (`0EE9h`).

## Le tracé simultané

Avec `SimulG`, la boucle `04:74BFh` remplace le tracé équation par équation. Elle avance par colonnes et, dans chaque colonne, évalue et dessine toutes les équations sélectionnées l'une après l'autre.

1. Un passage commence avec l'élément de liste 1 (`D1AAh`). Le bit 5 de `(IY+3)` marque la première colonne, et le compteur des motifs de hachure (`CEC0h`) est gardé en `CEBFh` (`04:74C2h`).
2. Pour la colonne en cours, `04:7BA4h` prend l'équation sélectionnée suivante (`04:7D0Ah`) et compte son rang dans la colonne en `C558h`. Avant la première équation de chaque colonne, `CEC0h` reprend la valeur gardée : chaque équation hachurée retrouve ainsi son motif à chaque colonne. À la première colonne du passage, la colonne repart de 0 et x de `xMin` (`04:7DB0h`).
3. L'équation est évaluée (relais `31BEh`). Sa valeur précédente est relue dans une case de 10 octets propre à son rang, puis remplacée par la nouvelle (`04:7C48h`, `04:754Ch` ; cases dans la zone de travail désignée par `D1A8h`). Le trait relie alors le point précédent de cette équation au point courant (`04:7C78h`).
4. Quand toutes les équations de la colonne sont faites, la colonne avance de `xRes` (`04:74A9h`) et x est recalculé (`04:40B2h`).
5. Après la dernière colonne, l'élément de liste suivant est pris (`04:74FEh`) et un nouveau passage commence. Seules les équations qui ont cet élément sont reprises ; un passage où il n'en reste aucune termine le tracé (`04:7BC6h`, puis `04:73BFh`).

Le tri des équations à reprendre se fait pendant le passage, au moyen de deux tableaux de bits, un bit par numéro d'équation, rangés au début de la zone de travail désignée par `D1A8h` (début de la page 1 de la RAM pendant un tracé ordinaire). Le premier, de 20 octets, désigne les équations à tracer : il est rempli au début du tracé avec les équations sélectionnées (`08:510Dh`), et c'est le seul que lit le choix de l'équation suivante (`08:5213h`, routine `24F0h`). Le second le suit, 20 octets plus loin. Pendant un tracé (bit 1 de `(IY+3)`), chaque fois qu'une équation rencontre une liste, l'interpréteur compare l'élément pris (`D1AAh`) à la taille de la liste : s'il reste au moins un élément après celui-ci, le bit de l'équation est mis dans le second tableau, sinon il est remis à 0 (`03:6842h` à `03:686Eh`). En fin de passage, le second tableau est recopié sur le premier (`04:74FEh` à `04:7509h`). Une équation sans liste ne met jamais son bit : elle disparaît donc dès le deuxième passage.

Avec y1 = sin x et y2 = cos x, les points se suivent donc ainsi : y1 en colonne 0, y2 en colonne 0, y1 en colonne 1, y2 en colonne 1, et ainsi de suite jusqu'à la colonne 126. Avec y1 = {1,2} sin x et y2 = cos x, un premier passage dessine sin x et cos x côte à côte, un second dessine 2 sin x seule.

## Le dessin des styles

La routine `04:7C78h` relie le point courant au précédent selon le style de l'équation, rangé en `CEC6h`. Pendant cet appel, le bit 3 de `(IY+20)` est mis : chaque point du trait passe alors par les variantes de `_IPoint` (`04:6F2Ch`), qui ajoutent l'épaisseur ou la hachure.

| Style | Dessin | Routines |
|---|---|---|
| 0, trait | ligne `_CLine` du point précédent au point courant | `04:7CE4h` |
| 1, trait épais | même ligne ; chaque point reçoit un voisin, choisi d'après la position du point précédent (`CECBh`), ce qui donne un trait de deux points | `04:6F4Fh` à `04:6F9Ch` |
| 2, hachure au-dessus | même ligne ; à chaque point, une colonne de points espacés monte jusqu'au haut du graphe | `04:6E92h` |
| 3, hachure au-dessous | même ligne ; la colonne de points descend jusqu'au bas | `04:6E92h` |
| 4, trajectoire | un petit cercle suit la courbe et le trait reste derrière lui | `04:7C90h` |
| 5, animation | le petit cercle se déplace seul, sans laisser de trait | `04:7C90h` |
| 6, points | le point seul | `04:406Fh` |

Hors de cet appel, et pour le tracé en points (`grfdot`), le point courant est dessiné seul (`04:7CD9h`).

### Les quatre motifs de hachure

Le motif dépend du compteur `CEC0h`, qui avance d'un cran à chaque équation hachurée, de 0 à 3 puis de nouveau 0 (`04:7AAFh`). La routine `04:6E92h` fixe l'écart entre deux points de la colonne en `CEC4h` et le point de départ d'après la colonne ou la ligne du point (`04:6E8Ah`, reste d'une division) :

| `CEC0h` | Motif |
|---|---|
| 0 | une colonne pleine sur deux : seules les colonnes impaires sont hachurées, avec un écart de 1 |
| 1 | une ligne sur deux : écart de 2, départ calé sur la parité de la ligne |
| 2 | des diagonales qui descendent vers la droite, écart de 3 |
| 3 | des diagonales qui montent vers la droite, écart de 3 |

La colonne de hachure s'arrête au bord du graphe : ligne 0 vers le bas, limite rangée en `CEC5h` vers le haut (`04:6EB5h` à `04:6ECEh`).

Le bit 6 de `(IY+20)` laisse en place l'écart rangé en `CEC4h` au lieu de le fixer d'après le motif (`04:6E99h`, `04:6ED4h`, `04:6EECh`). Seule la commande `Shade(` le lève, le temps de dessiner sa zone (`04:4555h` à `04:455Eh`). Ses deux derniers arguments donnent le motif, de 1 à 4, rangé moins 1 en `CEC0h`, et la résolution, de 1 à 8, qui devient l'écart entre deux colonnes ou deux diagonales (`04:440Bh` à `04:4422h`) ; chacun doit être un entier d'un seul chiffre, sinon l'erreur DOMAIN est levée (`04:43F0h`). Sans ces arguments, les deux valent 1 (`03:5103h` à `03:510Ch`), si bien que `Shade(0,5,0,5)` remplit la zone de noir. Avec une résolution de 4, le motif 1 trace une colonne sur quatre et le motif 3 des diagonales espacées de 4 points. Le retracé du graphe le baisse aussi (`04:714Eh`).

### Le cercle de la trajectoire et de l'animation

Le petit cercle est un motif de 5 lignes de 5 points rangé en `04:6DBDh` : `0Eh`, `11h`, `11h`, `11h`, `0Eh`. La routine `04:6CFEh` le dessine point par point, centré sur le point de la courbe, en tenant compte des lignes occupées par le texte du bas (table `04:6D82h`, lue selon `D13Eh`). Le dessin se fait sur l'écran seulement (`plotloc`, bit 1 de `(IY+2)`) : le mode 1 de `_IPoint` allume le cercle au point courant (`04:6D7Ah`), et le mode 4 efface celui du point précédent en recopiant à l'écran le contenu du tampon du graphe (`04:6D69h`). Le tampon ne garde donc jamais le cercle ; avec le style 4, seul le trait y est écrit.

Après chaque colonne où un cercle a été dessiné (bit 4 de `(IY+20)`, mis en `04:6D7Ah`), le tracé calcule le sinus de 1 (`04:74B8h`) et n'utilise pas le résultat : ce calcul ne sert qu'à ralentir le cercle pour qu'on le voie bouger. À la fin du passage, le tampon est recopié à l'écran (`_GRBUFCPY`, `04:7519h`), ce qui efface le dernier cercle.

## Les modes paramétrique et polaire

Dans ces deux modes, la boucle ne parcourt plus les colonnes mais les valeurs du paramètre : t en mode paramétrique (`04:7570h`), θ en mode polaire (`04:76F1h`). Avant de tracer, `08:488Bh` vérifie la plage du paramètre : (max - min) doit avoir le signe du pas, et (max - min) / pas doit rester sous 65 536 (constante `08:48D2h`). Sinon l'erreur 20, « GRAPH WINDOW », est levée.

La valeur du paramètre au pas k n'est pas obtenue par additions successives : elle est recalculée à chaque fois comme min + k × pas (`04:7D26h`, qui passe par `04:40FCh`), ce qui évite d'accumuler les erreurs d'arrondi. Le compteur k est en `C56Fh`. La boucle s'arrête quand la valeur dépasse le maximum, dans le sens du pas, que celui-ci soit positif ou négatif. Les entrées `04:7D23h`, `7D1Eh` et `7D19h` choisissent le bloc de départ : `tMin` du mode paramétrique (`C722h`), `θMin` (`C6C5h`) ou `tMin` des équations différentielles (`C793h`).

À chaque pas, le mode paramétrique évalue l'équation xt, puis l'équation yt de même numéro, dont le nom est obtenu en remplaçant la lettre par `y` (`79h`, rangé en `C08Bh`, `04:75CEh`), et relie le point au précédent (`04:7C78h`). Le mode polaire évalue r(θ) puis passe le résultat à `08:48DCh`. Cette routine reprend θ dans OP2 (`04:7BDAh`), puis la routine `0A:4FE8h` calcule le sinus et le cosinus de θ (`0A:483Dh`) et les multiplie par r ; les deux produits sont rangés dans les variables x et y, dont les adresses de données sont gardées en `C814h` et `C81Ah`. Ces deux adresses sont fixées au début du tracé : `04:7DFAh` retrouve les variables x et y dans la table des symboles (`03:62CBh`, `03:62BFh`) et garde l'adresse de leurs données. Quand l'équation n'a pas de valeur, ou que le calcul déclenche une erreur, OP1 et OP2 reçoivent le type `20h` et le point n'est pas tracé (`08:4909h`). Chaque mode a sa table de styles, deux équations par octet comme en mode fonction : `CF21h` pour le mode paramétrique, `CF53h` pour le mode polaire (`04:75B4h`, `04:7731h`).

## Les dessins et les zooms pilotés au curseur

Les articles du menu `DRAW` et plusieurs zooms laissent l'utilisateur choisir un ou deux points avec le curseur. Le numéro d'opération en `C555h` (table plus haut) sert alors d'état : la touche ENTER, traitée de `04:55E4h` à `04:5777h`, exécute l'action ou fait passer à l'état suivant. Le point du curseur est en `C556h`, le point gardé à la première étape en `C558h`.

| Article | État | Effet de ENTER |
|---|---|---|
| `BOX` | `13h`, puis `09h` | premier coin gardé ; au second, les coins sont remis dans l'ordre, l'erreur 21 « ZOOM » est levée s'ils partagent une colonne ou une ligne, la fenêtre précédente est gardée pour `ZPREV` et les nouvelles bornes sont rangées (`08:47FAh`) |
| `ZINT` | `15h` | fenêtre d'une unité par point autour du point choisi, arrondi : x de x0 - 63 à x0 + 63, y de y0 - 31 à y0 + 31, graduations à 10 (`08:47AEh`) |
| `LINE` | `1Bh`, puis `1Dh` | premier point gardé ; au second, trait entre les deux (`04:6E12h`) et retour à `1Bh` |
| `CIRCL` | `25h`, puis `27h` | centre gardé ; au second point, cercle (`04:46C5h`) et retour à `25h` |
| `PTON`, `PTOFF`, `PTCHG` | `1Fh`, `21h`, `23h` | point allumé, éteint ou inversé (`04:6F2Ch`, D = 1, 0 ou 2) |
| `VERT`, `HORIZ` | `29h`, `31h` | droite verticale passant par la colonne du curseur, de la ligne 1 à la ligne 63 (`04:6E09h`), ou horizontale passant par sa ligne, de la colonne 0 à la colonne 126 (`04:6DFEh`) |
| `PEN` | `2Bh` et `2Dh` | passe de `2Bh` à `2Dh` en allumant le point courant, ou revient de `2Dh` à `2Bh` |

Les dessins restent dans l'état où ils sont après l'action : on peut tracer plusieurs traits ou plusieurs cercles de suite. Les zooms retracent le graphe (`04:55DEh`).

### Le tracé des cercles

Le cercle de `CIRCL` et celui de la commande `Circl(` sortent de la même routine, `04:4616h` (la commande y arrive par `04:460Ah`). Ce n'est pas une vraie courbe : la routine calcule 61 points, un tous les 6 degrés de 0 à 360, et relie chacun au précédent par `_CLine`. Le cercle est donc un polygone de 60 côtés. L'angle de 6 est converti en radians si la calculatrice est dans ce mode (`3830h`), et chaque point vient de r cos θ et r sin θ (`0A:4FE8h`, par le relais `3524h`). Un point dont le calcul échoue n'est pas relié à ses voisins (filet d'erreur, reprise en `04:46BBh`), et la touche ON arrête le tracé entre deux côtés.

`CIRCL` ne travaille pas dans la fenêtre de l'utilisateur. Au second point, `04:46C5h` range xMin, xMax, yMin, yMax et Δx dans la RAM de la page 1, puis installe une fenêtre provisoire : x de 0 à 57,96 et y de 0 à 34,1 (nombres rangés en `04:478Bh` et `04:4795h`). Le centre et le point choisis y sont convertis en coordonnées, le rayon est leur distance, et le cercle est tracé dans cette fenêtre. La fenêtre de l'utilisateur revient ensuite, et aussi après une erreur (filet posé en `04:46F2h`, reprise en `04:4785h`).

Dans la fenêtre provisoire, une colonne vaut 0,46 et une ligne 0,55. Le cercle de `CIRCL` est donc toujours plus large que haut en pixels, dans le rapport 1,2, quelle que soit la fenêtre choisie. Avec la fenêtre standard, un cercle centré à l'origine et passant à 20 colonnes à droite s'étend sur 20 colonnes de chaque côté, mais sur 17 lignes seulement vers le haut et vers le bas. La commande `Circl(` trace, elle, dans la fenêtre de l'utilisateur, et son cercle n'a l'air rond en pixels que si la fenêtre a des unités égales sur les deux axes.

## Les calculs du menu MATH

Les articles du menu `MATH` suivent le même principe : chaque ENTER range une valeur et fait avancer le numéro d'opération de 2 (`04:549Eh`), jusqu'à la dernière étape qui lance le calcul. Les bornes sont gardées dans `lower` (`C6A4h`) et `upper` (`C6AEh`), et l'abscisse est celle du curseur (`_RCLX`, relais `33DAh`).

| Article | Numéros | Étapes | Calcul |
|---|---|---|---|
| `ROOT` | `53h`, `55h`, `57h` | borne gauche, borne droite, estimation | solveur entre les deux bornes (`05:70EEh`, relais `35A2h`) |
| `FMAX` | `59h`, `5Bh`, `5Dh` | idem | méthode de Brent (`05:4000h`, retenue mise) |
| `FMIN` | `5Fh`, `61h`, `63h` | idem | méthode de Brent (`05:4003h`, retenue nulle) |
| `INFLC` | `65h`, `67h`, `69h` | idem | solveur appliqué à la dérivée seconde : l'expression de l'équation est placée dans `der2(`…`,x,x`, ou dans `nDer(nDer(`…`,x,x),x,x` en mode `dxNDer` (`02:7068h`) ; `04:669Bh` vérifie d'abord que la borne gauche est inférieure à la droite |
| `∫f(x)` | `6Fh`, `71h` | borne inférieure, borne supérieure | règle de Gauss-Kronrod (`05:705Eh`, puis `6BD8h`) ; résultat écrit après `∫f(x)=` (texte `283Dh`) |
| `YICPT` | `73h` | une seule | équation évaluée en x = 0 ; erreur DOMAIN si elle n'a pas de valeur (`04:552Ah`) |
| `ISECT` | `77h`, `79h`, `7Bh` | première courbe, seconde courbe, estimation | solveur sur la largeur de la fenêtre (`05:70DBh`) |
| `DIST` | `6Bh`, `6Dh` | premier point (x dans `C6AEh`, y dans `C8D6h`), second point | racine de la somme des carrés des écarts en x et en y (`02:40C2h`, puis `_SQROOT`), écrite après `DIST=` |
| `ARC` | `7Dh`, `7Fh` | premier point (gardé dans `C6AEh`), second point | même routine que la fonction `arc` (`02:6E94h`) : une expression qui commence par `√(1+der1(` est intégrée par la routine de `fnInt` ; `der1` devient `nDer` en mode `dxNDer` (`02:7054h`) ; résultat écrit après `ARC=` |

Aucun de ces calculs ne se fait dans la page 04h. `ROOT`, `ISECT`, `FMIN`, `FMAX` et `∫f(x)` reprennent les routines de la page 05h des commandes `fMin`, `fMax`, `fnInt` et du solveur, décrites au [chapitre 34](34_calcul_numerique.md) ; `INFLC`, `DIST`, `ARC` et les dérivées passent par la page 02h, celle des fonctions du langage. `FMAX` et `FMIN` entrent par deux octets d'écart, la retenue choisissant le maximum ou le minimum avant de rejoindre le code commun (`05:4018h`). Les dérivées (`dy/dx` `75h`, `dr/dθ` `81h`, `dy/dt` `83h`, `dx/dt` `85h`) et `TANLN` (`87h`) se calculent au point courant, en une étape. La page 02h applique `der1`, ou `nDer` quand le bit 0 de `(IY+8)` est mis, c'est-à-dire en mode `dxNDer` (`02:7131h`). En mode polaire, `dy/dx` se calcule à partir de `dr/dθ`, de r et de θ (`02:7145h`), puis d'une division ; en mode paramétrique, c'est le quotient de `dy/dt` par `dx/dt` (`02:7192h`).

Pendant la trace, ENTER recentre la fenêtre sur le point courant : c'est le zoom par facteur avec un facteur 1 sur les deux axes (`04:55C2h`).

## Le calcul des équations différentielles

Le mode des équations différentielles calcule ses courbes dans la page 05h. Le tracé (`04:7824h`) vérifie d'abord que les équations choisies pour les axes existent (erreur UNDEFINED, `04:784Ch`), garde les adresses des variables du tracé (`04:7DFAh`) et lance le calcul par `05:4421h` (relais `366Eh`). Il le poursuit ensuite, d'un instant tracé au suivant, par `05:46D2h` (relais `2E16h`, appel en `04:79F0h`). La routine `05:4421h` met 1 en `D1AAh`, le numéro de l'élément pris dans les conditions initiales quand ce sont des listes, puis rejoint `05:4427h` (relais `2E10h`).

Le format choisit la méthode : `Euler` met le bit 5 de `(IY+26)` (`03:40CFh`), `RK` le remet à 0 (`03:40C1h`). Les bits 0 à 2 du même octet notent le champ dessiné, un seul à la fois : `SlpFld`, `DirFld` et `FldOff` (`03:40FEh`, `03:40FAh`, `03:40DDh`).

### Préparation

- La routine réserve sur la pile des valeurs six nombres par équation avec `RK`, trois avec `Euler` (`05:4433h`). Le nombre d'équations est en `C810h`.
- La variable t reçoit `tMin`. Si `tMax` est égal à `tMin`, l'erreur 30, DIF EQ SETUP, est levée (`05:446Dh`).
- Chaque équation doit avoir sa condition initiale. Quand ce sont des listes, elles doivent avoir la même longueur (erreur DIM MISMATCH, `05:44E6h`) ; une condition initiale sans valeur donne DIF EQ SETUP (`05:44F9h`).
- Avec `Euler`, le pas vaut `tStep` / `EStep` (`05:4489h`), et le nombre d'intervalles est la partie entière de (`tMax` - `tMin`) / `tStep`, augmentée de 10^-13 avant l'arrondi (`05:447Bh`).
- Avec `RK`, deux valeurs servent à borner le pas : 0,2 et 5 × 10^-5 fois |`tMax` - `tMin`| (`05:449Ch`).

### La méthode d'Euler

Chaque intervalle de longueur `tStep` est parcouru en `EStep` pas (`05:464Ch`). À chaque pas, t augmente du pas h et chaque solution y augmente de h fois la valeur de son équation (`05:467Fh`), puis les équations sont recalculées au nouveau point (`05:469Bh`).

### La méthode RK

`RK` est la méthode de Runge-Kutta d'ordre 3 de Bogacki et Shampine, à pas variable. Un pas de longueur h calcule quatre pentes, chacune en recalculant toutes les équations :

| Pente | Instant | Valeurs | Adresse |
|---|---|---|---|
| k1 | t | y | |
| k2 | t + h/2 | y + h/2 × k1 | `05:475Bh` (`_TIMESPT5`) |
| k3 | t + 3h/4 | y + 3h/4 × k2 | `05:477Ch` (0,75, rangé en `05:64FCh`) |
| k4 | t + h | y + h × (2/9 k1 + 1/3 k2 + 4/9 k3) | `05:47B0h`, `05:47DBh` |

La valeur y + h × (2/9 k1 + 1/3 k2 + 4/9 k3) devient la nouvelle solution. L'erreur estimée de chaque équation est |h × (5/72 k1 - 1/12 k2 - 1/9 k3 + 1/8 k4)| (`05:47EAh`) : 5/72, 1/12 et 1/8 sont rangés en `05:4A52h`, `05:4A5Ch` et `05:4A66h`. Les coefficients 2/9, 1/3, 4/9 et 1/9 ne sont pas rangés : la routine `05:4BEAh` les fabrique en recopiant un chiffre dans toute la mantisse de OP2 (`22h` donne 0,22222222222222), le dernier chiffre arrondi vers le haut à partir de 5.

- La tolérance de chaque équation vaut `difTol` fois la plus grande des deux valeurs 1 et |y| (`05:4832h`).
- Le pas est accepté si l'erreur de chaque équation ne dépasse pas sa tolérance (`05:485Eh`). Sinon le bit 0 de `(IY+15)` reste mis et le pas est recommencé avec un pas plus court (`05:48F2h`).
- Le pas suivant se calcule pour chaque équation comme 0,9 (`05:4A7Ah`) × (tolérance / erreur)^(1/4) × |h|, la puissance 1/4 étant obtenue par deux racines carrées (`05:48B0h`). Le facteur 5 (`_OP2SET5`, `05:488Ch`) et les deux valeurs de la préparation servent ensuite de bornes (`05:4889h` à `05:48E7h`).
- Un pas qui dépasserait `tMax` est raccourci pour y finir (`05:473Ch`). Un pas devenu trop petit arrête la courbe (`05:4725h`).
- Une erreur de calcul de numéro 1 à 5 pendant un pas fait recommencer ce pas une fois, avec un pas recalculé ; le bit 2 de `(IY+15)` note cette reprise. Une seconde erreur, ou une erreur avec `Euler`, arrête la courbe au dernier point calculé : le bit 1 de `(IY+15)` est mis, et `05:46D2h` ne calcule plus rien (filet `05:4B8Fh`). Les autres erreurs, BREAK compris, sont relevées ; le filet que pose la page 04h autour de ces appels absorbe ensuite BREAK et relève les autres (`04:7A7Ch`).

## Les champs de pentes et de directions

Le format `SlpFld` dessine un champ de pentes : l'axe horizontal porte t, l'axe vertical une solution, et chaque segment prend la pente que l'équation de cette solution donne en son point. `DirFld` dessine un champ de directions : les deux axes portent deux solutions, et chaque segment suit la direction que donnent leurs deux équations à l'instant `dTime`. `FldOff` ne dessine aucun champ.

### Les axes

Chaque format a ses propres octets d'axes. Un octet vaut 0 pour t et `1n` pour la solution Qn (`03:7AD4h`). Les routines `00:19E8h` et `00:1A00h` rendent l'octet de l'axe horizontal et celui de l'axe vertical pour le format en vigueur :

| Format | Axe horizontal | Axe vertical |
|---|---|---|
| `FldOff`, et pendant `EXPLR` | `C7EDh` | `C7EEh` |
| `SlpFld` | t | `C7EFh` |
| `DirFld` | `C7F0h` | `C7F1h` |

Pendant le calcul d'un champ, le bit 3 de `(IY+26)` est mis pour un champ de pentes, le bit 4 pour un champ de directions (`05:4C22h`, `05:4D62h`). La routine qui contrôle les noms rencontrés dans une équation (`03:7AB0h`) s'en sert : une équation qui cite une autre solution que celles des axes du champ lève l'erreur 36, FLD-ORDER (`03:7ACEh` à `03:7ADAh`). La même routine refuse aussi le nom d'une condition initiale, QI1 à QI9, avec l'erreur INVALID (`03:7AC2h`).

### Quand le champ est dessiné

Le champ se dessine au retracé du graphe (`04:7279h`) quand le nombre d'équations (`C810h`) n'est pas nul, que le format n'est pas `FldOff` et qu'aucune exploration n'est en cours (bit 6 de `(IY+26)`, voir plus bas).

Après le calcul, le tampon du graphe est rangé dans la variable image `FldPic` (nom en `00:1A1Eh`, 1 010 octets, créée si elle manque, `08:49B6h`) et le bit 7 de `(IY+27)` est mis (`04:72D2h`). Au retracé suivant, si ce bit est mis et que `FldPic` existe, l'image est superposée au tampon par un OU sur ses 1 008 octets (`08:4A19h`), sans aucun calcul. Le bit 7 est remis à 0 quand le graphe est marqué à retracer (`00:00DCh`), et le champ est alors recalculé.

### La grille

La préparation est commune aux deux champs (`05:4E4Fh`) et laisse neuf nombres sur la pile des valeurs. La grille se mesure en unités : 126 en largeur, une par colonne de pixels, de (`xMax` - `xMin`) / 126 chacune, et 94 en hauteur, de (`yMax` - `yMin`) / 94 chacune. L'écran comptant 62 intervalles entre ses lignes, une unité de hauteur vaut environ deux tiers de ligne.

- L'écart c entre deux points vaut 126 / `fldRes`, arrondi à l'entier supérieur (`05:4E64h`) ; l'arrondi passe par -int(-x) (`0A:6473h`).
- Les colonnes partent de (126 - (`fldRes` - 1) × c) / 2 et avancent de c tant qu'elles ne dépassent pas 126 (`05:4D1Fh`, `05:4D10h`). L'abscisse d'une colonne vaut `xMin` + colonne × (`xMax` - `xMin`) / 126.
- Les lignes sont au nombre de int(94 / c) + 1. Elles partent de (94 - (lignes - 1) × c) / 2 et avancent de c tant qu'elles ne dépassent pas 94 (`05:4D00h`), du haut vers le bas : l'ordonnée d'une ligne vaut `yMax` - ligne × (`yMax` - `yMin`) / 94.
- La demi-longueur d'un segment, c/3, est la dernière des neuf valeurs (`05:4EBEh`) : chaque segment mesure 2c/3 unités.

Avec `fldRes` = 15, l'écart vaut 9 unités : 15 colonnes, de 0 à 126, et 11 lignes, de 2 à 92. Quand (`fldRes` - 1) × c dépasse 126, la première colonne tombe à gauche de l'écran et le champ compte moins de `fldRes` colonnes : avec `fldRes` = 25, l'écart vaut 6, les colonnes partent de -9, et 21 des 23 colonnes calculées sont dans l'écran. Entre 1 et 25, c'est le cas pour 17, 20, 23, 24 et 25.

### Le champ de pentes

La routine `05:4C06h` (relais `2DE6h`) parcourt les colonnes, et dans chaque colonne les lignes. Pour chaque point :

1. t reçoit l'abscisse (`05:4B60h`) et la solution de l'axe vertical reçoit l'ordonnée (`03:628Ah`, relais `3236h`).
2. L'équation de cette solution est évaluée sous un filet d'erreur (`03:57A7h`, relais `31CAh`). Une erreur de numéro 1 à 6, d'OVERFLOW à BREAK, fait sauter le point (`05:4CB0h`) ; une erreur de numéro plus élevé arrête le dessin et remonte (`05:4CB4h`, puis `04:781Eh`). Un résultat complexe fait aussi sauter le point (`05:4C3Bh`).
3. La pente m est ramenée aux unités de la grille : k = m × Δx / Δy, avec Δx = (`xMax` - `xMin`) / 126 et Δy = (`yMin` - `yMax`) / 94, négatif parce que les lignes descendent. La demi-largeur du segment vaut (c/3) / √(1 + k²) unités (`05:4C43h` à `05:4C60h`), ce qui donne au segment la longueur 2c/3 dans la grille.
4. Avec dx, cette demi-largeur convertie en abscisse, le segment va de (t - dx, y - m × dx) à (t + dx, y + m × dx) (`05:4C66h` à `05:4C92h`). Les quatre nombres sont posés sur la pile des valeurs, et `08:4070h` (relais `2FD2h`) les reprend pour tracer le segment.
5. La touche ON est testée avant le point suivant (`05:4C95h`).

### Le champ de directions

La routine `05:4D34h` (relais `2DECh`) donne d'abord à t la valeur `dTime` (`05:4D37h`), pour tout le champ. En chaque point, la solution de l'axe horizontal reçoit l'abscisse et celle de l'axe vertical l'ordonnée. L'équation de la solution verticale est évaluée, puis celle de la solution horizontale, chacune sous le même filet d'erreur que pour le champ de pentes (`05:4E42h`). Une erreur de numéro 1 à 6 ou un résultat complexe fait sauter le point.

Les deux valeurs f, pour la solution horizontale, et g, pour la verticale, sont ramenées aux unités de la grille, f / Δx et g / Δy, puis le vecteur est mis à la longueur c/3 (`05:4DB7h` à `05:4E01h`). Un vecteur nul, en un point d'équilibre, ne donne aucun segment (`05:4DE7h`). Le segment est centré sur le point comme dans le champ de pentes et tracé par la même routine (`05:4CEAh`), sans pointe de flèche.

### L'exploration au curseur

Le choix de `EXPLR` (opération `33h`) remplit deux octets d'axes, en `CECEh` et `CED9h`, qui disent ce que représentent l'abscisse et l'ordonnée du curseur (`04:607Ch`, `0A:6207h`, relais `2F36h`). Avec `SlpFld`, ce sont t et l'axe vertical du champ ; avec `DirFld`, les deux axes du champ. Sans champ, ce sont les axes de `C7EDh` et `C7EEh`, contrôlés au passage (`0A:6210h` à `0A:6237h`) : un octet de 20h ou plus, ou deux axes identiques, lèvent l'erreur 35, AXES. La valeur 10h, sans numéro de solution, devient Q1 sur l'axe horizontal ; sur l'axe vertical, elle devient la première solution absente de l'autre axe.

ENTER trace ensuite une seule solution à partir du point du curseur (`04:55E4h`, `03:4E76h`). Chaque octet d'axe est suivi d'une place pour un nombre, `CECFh` et `CEDAh`. La routine y range les coordonnées du curseur, lues dans les variables x et y. Quand l'axe est t, la coordonnée prend la place de `tMin`, dont l'ancienne valeur attend dans le tampon (`03:4F28h`) : la courbe part de l'instant choisi.

Les axes du tracé sans champ (`C7EDh`, `C7EEh`) sont remplacés pour le temps du tracé par ceux du point, le bit 6 de `(IY+26)` est mis et la courbe est tracée (`04:7125h`, relais `33E6h`). Pendant ce tracé, une solution portée par l'un des deux axes part de la coordonnée du point au lieu de sa condition initiale (`03:6728h`), et le champ n'est pas redessiné (`04:7279h`). À la fin, `tMin`, les axes et le bit 6 reprennent leur valeur (`03:4EB4h`, `03:4F0Dh`).

## Les formes du curseur

Le curseur du graphe est un motif de 5 lignes de 5 points, dessiné autour de sa position (`C556h`, `C557h`) par la même routine que le cercle de la trajectoire (`04:6CFEh`). Les motifs sont rangés à partir de `04:6D8Bh`, cinq octets chacun, une ligne par octet, le bit 4 à gauche. La routine `04:6CCBh` choisit le motif d'après le numéro de l'opération en cours (`C555h`) : elle en ôte le bit 0, le divise par 2 et retire 1.

| Motif | Octets | Forme | Opérations |
|---|---|---|---|
| 0 à 3 | `00 0E 0E 0E 00`, `11 0A 00 0A 11`, `04 04 1B 04 04`, `00 0E 0A 0E 00` | carré plein, croix en X, croix droite, petit carré creux | `02h` à `09h` |
| 1 | `11 0A 00 0A 11` | croix en X au centre vide | `4Ch` à `4Fh`, dont le curseur libre (`4Fh`) |
| 4 | `00 04 0E 04 00` | petite croix droite | zooms et dessins pilotés au curseur (`0Ah` à `4Bh`), dont `BOX`, `LINE`, `CIRCL`, `TEXT`, `EXPLR` |
| 5 | `11 0E 0A 0E 11` | petit carré creux aux coins prolongés | `TRACE` (`51h`) et toutes les opérations du menu `MATH` (`53h` et au-delà) |

Deux autres motifs suivent, un point seul (`00 00 04 00 00`) et un point entre quatre coins (`11 00 04 00 11`). Ils servent quand la routine est appelée directement avec un nombre impair, en dessous ou au-dessus de `28h` (`04:6D3Eh`).

Parmi les opérations `02h` à `09h`, deux seulement sont posées par la ROM. La commande `Input` sans argument, qui affiche le graphe et laisse promener un curseur jusqu'à ENTER, range `07h` en `C555h` (`04:4FE1h`) : son curseur prend le motif 2, une croix droite au centre vide. Pendant certains calculs du menu `MATH`, l'opération vaut `05h` le temps du calcul, ce qui donnerait au curseur le motif 1, par exemple après le choix de l'estimation de `ISECT` (`04:5290h`, `04:54DFh`). Les numéros `02h`, `03h`, `04h`, `06h`, `08h` et `09h` ne sont rangés nulle part en `C555h` ; le motif 0, le carré plein, n'est donc jamais dessiné.

Les tracés statistiques empruntent deux de ces motifs pour leurs marques. La page 08h passe par le relais `2F96h` vers `04:6D47h` avec le numéro de la marque moins 1 (`08:5AB0h`, `08:5C89h`) : 0 dessine le petit carré creux (motif 3, `04:6D9Ah`), 1 la petite croix droite (motif 4, `04:6D9Fh`). Pour 2, la routine rend la main sans rien dessiner et sans retenue, et la page 08h allume un seul point (`08:5ABFh`, `08:5C91h`). Les marques 1, 2 et 3 de `Plot1(` donnent ainsi un carré, une croix et un point.

Pour les opérations à bornes, deux triangles restent sur le graphe pendant les étapes suivantes (`04:6C12h` à `04:6C4Dh`). Une fois la borne gauche choisie, un triangle pointé vers la droite (motif `10 18 1C 18 10`, `04:6DB3h`) marque sa place, gardée en `C6A4h`. Une fois la borne droite choisie, un triangle pointé vers la gauche (`01 03 07 03 01`, `04:6DB8h`) marque la sienne, gardée en `C6AEh`. Les étapes concernées sont la borne droite et l'estimation de `ROOT`, `FMIN`, `FMAX` et `INFLC`, et la borne haute de `∫f(x)` ; `DIST` et `ARC` n'en affichent pas.

## Les flèches pendant la trace

Pendant la trace, les flèches passent par `04:5B8Ah`, avec le code de la touche dans A : 1 pour la droite, 2 pour la gauche, 3 pour le haut, 4 pour le bas.

- En mode fonction, la droite et la gauche ajoutent ou retirent `xRes` (`C614h`) à la colonne du point, rangée en `C56Fh` (`04:5DA9h`, `04:5D3Ah`). Le bit 4 de `(IY+3)` note le sens : il est mis pour la gauche et remis à 0 pour la droite.
- Quand la colonne sort de l'écran, la fenêtre peut se décaler de 8 colonnes. La routine `04:60B6h` ajoute 8, ou -8 vers la gauche, au nombre rangé en `C57Ch`, puis recalcule `xMin` et `xMax` à partir de ce décalage multiplié par Δx. `C572h` garde l'ancien `xMin` et `C57Ch` le nombre de colonnes du décalage : le passage entre abscisse et colonne (`04:4110h`, `04:40A4h`) reste juste jusqu'au retracé suivant, qui remet `C57Ch` à 0 (`04:71C0h`).
- Le haut et le bas changent de courbe (`04:5BC0h`). Quand l'équation a une liste de valeurs, la flèche du bas passe d'abord à l'élément suivant (`D1AAh` comparé à `D1ACh`, `04:5BFFh`).
- `ISECT` appelle la même routine avec le code 4 pour passer de la première courbe à la seconde (`04:51DCh`). Elle refuse ensuite une seconde courbe identique à la première, même équation et même élément (`04:51F6h`).

Après le décalage de 8 colonnes, la routine efface dans le tampon du graphe la bande libérée (`04:6184h`), puis retrace les courbes de `xRes` en `xRes` (`04:6211h` à `04:62CBh`). Quand un pas vers la gauche ferait passer la colonne sous 0, le bit 7 de `(IY+26)` est mis (`04:62B3h`) : la colonne rangée en `C56Fh` se lit alors comme un nombre négatif, et le passage de la colonne à l'abscisse en prend l'opposé (`04:40B2h`, `04:40D8h`). Le bit est remis à 0 en `04:6242h` et `04:62BCh`.

## Les coordonnées sous le graphe

Chaque fois que le curseur bouge, la routine `04:504Fh` choisit ce qui s'écrit sous le graphe d'après l'opération en cours (`C555h`, voir plus haut). L'opération 0 et `4Dh` n'écrivent rien ; `TEXT` (`2Fh`) met seulement le bit 2 de `(IY+30)`. Les textes passent par `_vputmap` et `_vputs` dans la petite police, avec `textEraseBelow` pour effacer la ligne de points sous les caractères.

### Les deux lignes de texte

Les coordonnées occupent la dernière ligne de texte, et au besoin celle du dessus. La case `D13Eh` donne le nombre de lignes de texte libres : 8 quand le graphe occupe tout l'écran, 7 quand le menu est affiché en bas. La dernière ligne commence à la ligne de points 8 × (`D13Eh`) - 7, celle du dessus six points plus haut (`04:4814h`, `04:4828h`). La première coordonnée s'écrit en colonne 0, la seconde en colonne 64 (`04:4824h`). Les coordonnées sont donc posées au-dessus du menu quand il est visible.

Une coordonnée s'écrit en trois temps (`04:48BAh`) : le nom, le signe `=`, puis la valeur. Le nom est celui d'une variable d'un caractère, rangé en OP1 + 1 (`01h` puis le caractère) ; la valeur est celle de la variable de ce nom, retrouvée par `_FINDSYM` et mise en forme sur 12 caractères au plus par `07:4CBAh` (relais `2FDEh`), suivie de deux espaces (`04:49CDh`). L'abscisse affichée est donc la variable `x` elle-même, que la trace met à jour à chaque pas.

### Selon le mode et le format

La routine `04:50F0h` choisit les coordonnées. Le réglage `CoordOff` (bit 4 de `(IY+4)`) les supprime, sauf pour l'opération `4Fh`.

| Situation | Ligne du dessus | Dernière ligne, colonne 0 | Dernière ligne, colonne 64 | Routine |
|---|---|---|---|---|
| curseur libre, trace en mode fonction | | `x=` | `y=` | `04:486Eh` |
| trace en mode paramétrique | `t=` | `x=` | `y=` | `04:486Bh` |
| trace en mode polaire, format `RectGC` | `θ=` | `x=` | `y=` | `04:487Dh` |
| trace en mode polaire, format `PolarGC` | | `r=` | `θ=` | `04:4888h` |
| format `PolarGC` dans les autres cas, x et y calculables | (`t=` pendant une trace en mode paramétrique) | `r=` | `θ=` | `04:4885h`, `04:4888h` |
| trace en mode des équations différentielles | (`t=` quand aucun des deux axes n'est t) | axe horizontal | axe vertical | `04:4B2Bh` |
| graphe tracé depuis l'écran du solveur | l'inconnue et sa valeur | `left-rt=` | | `04:488Dh` |

- Hors trace polaire, le format `PolarGC` fait calculer r et θ à partir de x et y : les variables r et θ sont retrouvées (`16BAh`, `16B4h`), leur type est contrôlé, puis la conversion `►Pol` (`0A:5002h`, relais `37E8h`) les remplit (`04:5140h` à `04:5192h`). Les variables r et θ changent donc quand le curseur bouge dans ce format.
- En mode des équations différentielles, chaque coordonnée prend le nom de son axe (`04:4B5Bh`) : `t`, ou `Q` suivi du numéro de l'équation, avec une apostrophe pour une dérivée (octet d'axe `20h` ou plus).
- Avec le graphe du solveur (bit 1 de `(IY+8)`), la ligne du dessus porte le nom de l'inconnue, rangé en `C9EEh` avec sa longueur, et sa valeur ; la dernière ligne porte `left-rt=`, la différence entre les deux membres de l'équation, lue dans une variable dont le nom est l'octet `2Ah`.

### Quand une coordonnée ne se calcule pas

Avant l'affichage, la colonne du curseur est tirée de x (`04:647Bh`, rangée en `C557h`) et sa ligne de y (`04:6423h`, rangée en `C556h`). Un point hors de la fenêtre est ramené au bord : colonne 0 ou 126, ligne 1 ou 63. Si le calcul lève une erreur, un filet la reprend : la coordonnée prend une position de repli et le bit 6 de `(IY+3)` (pour x) ou le bit 7 (pour y) est mis. Ces bits suppriment l'écriture de la valeur : le nom et le signe `=` restent seuls (`04:485Fh`, `04:4871h`). La routine `04:6508h` les remet à 0 au pas suivant.

### Le numéro de la courbe

Pendant une trace, le numéro de l'équation suivie (`C559h`) s'écrit d'abord en haut à droite (`04:4950h`) : une espace puis le nombre, à partir de la colonne 122 pour un chiffre et 118 pour deux (`04:49E4h` sépare les dizaines des unités). Le programme d'extension `EXPR`, s'il est installé (bit 6 de `(IY+23h)`), est appelé à cet endroit et peut remplacer cet affichage ([chapitre 17](17_extensions_et_programmes_officiels.md)). Pour la trace d'un tracé statistique, `C56Bh` porte le numéro du tracé : la lettre `P` précède le numéro (`08:5EA9h`), puis les coordonnées suivent le type du tracé :

| Type (`08:5E8Bh`) | Coordonnées | Routine |
|---|---|---|
| 0 et 1 | `x=`, `y=` | `04:486Eh` |
| 2 et 4 | les cinq valeurs d'une boîte : `minX`, `Q1`, `Med`, `Q3` ou `maxX` selon le point atteint, avec sa valeur | `04:4AD8h`, noms en `04:4B21h` |
| 3 | une classe d'histogramme : `Min=` au-dessus, `Max<` et `n=` (en colonne 74) sur la dernière ligne | `04:4A75h` |

### Les invites du menu MATH

Les opérations du menu `MATH` se déroulent en étapes de numéros consécutifs, et chaque étape qui attend une réponse affiche son invite à la place des coordonnées (`04:508Ah` à `04:50EEh`, texte écrit par `04:4A19h`) :

| Opération | Étapes et invites |
|---|---|
| `ROOT` | `53h` « Left Bound? », `55h` « Right Bound? », `57h` « Guess? » |
| `FMAX` | `59h`, `5Bh`, `5Dh` : mêmes invites |
| `FMIN` | `5Fh`, `61h`, `63h` : mêmes invites |
| `INFLC` | `65h`, `67h`, `69h` : mêmes invites |
| `DIST` | `6Bh` « Left Bound? », `6Dh` « Right Bound? » |
| `∫f(x)` | `6Fh` « Lower Limit? », `71h` « Upper Limit? » |
| `ISECT` | `77h` « First curve? », `79h` « Second curve? », `7Bh` « Guess? » |
| `ARC` | `7Dh` « Left Bound? », `7Fh` « Right Bound? » |
| `89h` (aucun article de menu) | `89h` « Left Bound? », `8Bh` « Right Bound? » |

Avec `CoordOff`, l'invite reste seule sur la dernière ligne. Sinon elle s'écrit au-dessus des coordonnées du point courant, qui restent visibles : sur la ligne du dessus en mode fonction, une ligne plus haut encore en modes paramétrique et polaire, où la ligne du dessus porte `t=` ou `θ=` (`04:4A29h` à `04:4A51h`).


## Les images

Les images se rangent par `StPic` et se rappellent par `RcPic`, ou par les cases `STPIC` et `RCPIC` du menu DRAW du graphe. Le rangement et le rappel sont en page 08h.

### Ce qui est rangé

Une image est la copie des 63 premières lignes du tampon du graphe `_plotSScreen` (`C9FAh`). Chaque ligne compte 128 points sur 16 octets, un bit par point, le bit de poids fort à gauche, comme dans la mémoire de l'écran ([chapitre 7](07_ecran_et_contraste.md)). 63 lignes de 16 octets font 1 008 octets ; la 64e ligne du tampon, la plus basse, n'est pas gardée.

La variable est de type `11h`. Son nom, de 8 caractères au plus, est dans la table des variables ; ses données commencent par leur taille, `03F0h`, sur 2 octets, et occupent 1 010 octets en tout ([chapitre 27](27_variables.md)). Un fichier `.86i`, envoyé ou reçu par le câble, transporte ces 1 010 octets.

| Octets | Contenu |
|---|---|
| 0 et 1 | taille, `03F0h` (1 008), octet de poids faible en premier |
| 2 à 17 | ligne 0, la plus haute : points 0 à 7 dans l'octet 2, le point 0 dans le bit 7 |
| 18 à 33 | ligne 1 |
| ... | ... |
| 994 à 1009 | ligne 62 |

### Le rangement (`08:49B6h`)

La routine est atteinte par le relais `2ED0h` (entrée système `52ADh`), depuis la case `STPIC` (`04:5958h`) ou depuis le champ de directions des équations différentielles (`04:72CFh`, image `FldPic`).

- Un nom inconnu fait créer la variable par `_CREATEPICT` (`1F7Dh`, entrée `473Bh`), qui réserve 1 008 octets de points.
- Une variable du même nom garde sa place : `1FA2h` (entrée `4757h`) ajuste sa taille à 1 010 octets et met `11h` dans les bits bas de son octet de type. Avant cela, le graphe est marqué à retracer si le bit 6 de cet octet de type est mis (`00CCh`).
- Les 1 008 octets sont copiés depuis `C9FAh` par le gestionnaire de mémoire (`_SET_ABS_DEST_ADDR`, `_SET_ABS_SRC_ADDR`, puis `_mm_ldir`) : la variable est rangée dans les pages de RAM, à une adresse sur 24 bits.

### Le rappel (`08:49FBh`)

La routine est atteinte par le relais `2ECAh` (entrée système `52B5h`), depuis la case `RCPIC` (`04:5936h`).

- Un nom inconnu donne ERROR 14 UNDEFINED (`0EC0h`), une variable d'un autre type ERROR 10 DATA TYPE (`0EB0h`).
- Le graphe est tracé d'abord s'il doit l'être (bit `graphdraw` de `(IY+3)`).
- Chaque octet de l'image est combiné à l'octet correspondant du tampon par un OU (`08:4A26h` à `4A3Ah`), lu par `_GETB_AHL` et `_inc_ptr_ahl`, qui suivent l'adresse sur 24 bits d'une page de RAM à la suivante. Les points allumés de l'image s'ajoutent au tracé ; aucun point n'est éteint.
- `_GRBUFCPY` recopie enfin le tampon à l'écran.

La seconde moitié de cette routine, à partir de `08:4A19h`, sert seule par le relais `2DE0h` (entrée `52B9h`) : c'est ainsi que l'image `FldPic` est remise dans le tampon au retracé des équations différentielles (`04:72B0h`).

---
[Sommaire](README.md) | [Précédent](29_fonctions_mathematiques.md) | [Suivant](31_schema_electrique.md)
