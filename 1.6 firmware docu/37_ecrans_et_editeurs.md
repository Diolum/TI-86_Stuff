# 37. Écrans et éditeurs

[Sommaire](README.md) | [Précédent](36_ecran_de_calcul.md) | [Suivant](38_tampon_d_edition.md)

Chaque écran de la calculatrice, qu'il s'agisse de l'écran de calcul, d'un éditeur, du graphe ou d'une page de réglages, a un numéro et un descripteur de six routines ([chapitre 24](24_contextes_erreurs_et_nombres.md)). Le numéro de l'écran affiché est rangé en `C1B4h`.

## Le numéro d'écran

L'écran de calcul porte le numéro `01h`. Les autres numéros relevés vont de `02h` à `62h`, sans compter ceux qui ont le bit 7. Trois bits du numéro ont un rôle dans le code de la page 0 et de la page 01h :

- le bit 7 marque un écran ouvert par-dessus l'écran courant, qui sera rétabli à la sortie (voir plus bas) ; les numéros relevés avec ce bit sont `96h`, `97h`, `98h`, `A1h`, `E2h` ;
- le bit 6 choisit la pile des menus dont l'octet d'options a le bit 2 ([chapitre 26](26_menus.md)) ;
- quand les six bits bas valent `28h` ou plus, l'installation passe d'abord par la routine `0D:58E0h`, qui range un numéro de groupe, 1 pour `28h` à `2Fh`, 2 pour `30h` à `37h`, 3 au-delà, puis appelle la routine d'installation (`0D:58B9h`). Aucun écran de la ROM ne porte un tel numéro : ce sont les écrans des applications installées, huit par emplacement, et la routine charge d'abord le programme de l'application en `D748h` ([chapitre 40](40_programmes_et_applications.md)).

## Ouvrir un écran

Un écran s'ouvre par un enregistrement de genre 1 ([chapitre 26](26_menus.md)), que désigne une touche, une case de menu ou le code lui-même. Il compte l'octet de genre, un paramètre, le numéro de l'écran, une instruction `JP` vers la routine qui l'installe, puis le libellé de la case. L'octet de genre vaut `01h`, `41h` ou `C1h` : le bit 6 laisse passer l'article quand une saisie de nom est ouverte, le bit 7 annonce un enregistrement de remplacement pour l'édition d'un programme ([chapitre 26](26_menus.md)). La routine `05CFh` de la page 0 l'exécute :

1. Si l'écran demandé est déjà l'écran courant, il n'est en général pas rouvert : `05CFh` rend le code `C1h`, que la boucle des touches passe à la routine des touches de l'écran (`0423h`). L'écran de calcul et les écrans `0Eh` et `11h` sont rouverts ; le graphe (`4Ch`) est redessiné (`04:656Dh`), sauf quand le bit 7 de `(IY+17)` est mis.
2. Un écran ouvert par-dessus est refusé quand les six bits bas du numéro courant valent de `1Bh` à `27h` : `05CFh` rend 0 et rien ne se passe. Le message d'erreur (`98h`) fait exception.
3. Si la pile 2 des menus n'est pas vide, elle est vidée et les rangées sont redessinées.
4. L'écran courant est quitté. S'il avait été ouvert par-dessus, ses deux routines de sortie (`06CAh`, `06D8h`) sont appelées, puis l'écran qu'il couvrait est rétabli (`0527h`) ; si c'est justement l'écran demandé, `05CFh` s'arrête là, après avoir réaffiché cet écran par sa quatrième routine (`06E6h`). Si l'écran demandé s'ouvre par-dessus, l'écran courant ne passe que par sa première routine de sortie, puis il est mis de côté (`0508h`). Dans les autres cas, les deux routines de sortie sont appelées (`06BEh`).
5. Les deux piles de menus sont vidées et l'écran retrouve ses 8 lignes (`01:47A7h` : `C1FDh` à 0, `D13Eh` à 8). Le numéro est rangé en `C1B4h`.
6. La routine saute à l'instruction `JP` de l'enregistrement (`JP (HL)` en `071Eh`), avec le paramètre dans E et la dernière touche (`C005h`) dans A.

Pendant cette ouverture, un écran qui n'est pas ouvert par-dessus et qui n'est ni le graphe (`4Ch`), ni le réglage de la fenêtre (`4Ah`), ni les facteurs de zoom (`4Bh`) passe par `07AEh` (`0694h`). Cette routine ne fait rien si le bit 1 de `(IY+8)` est à 0. Ce bit est mis quand le graphe est tracé depuis l'écran du solveur (`0C:5D31h`) ; s'il est mis, `07AEh` le remet à 0, efface la variable temporaire qui portait la courbe du solveur (`0C:5C6Ch`, par `_delvar`) et marque le graphe à retracer (`00CCh`, qui met le bit `graphdraw`). Quitter le graphe du solveur pour un autre écran rend donc au graphe ses équations ordinaires. L'écran du solveur fait le même appel quand il s'ouvre (`0C:5781h`).

Le paramètre distingue des variantes d'un même écran. L'éditeur des équations du graphe reçoit le mode de graphe (0 pour `y(x)=`, 1 pour `E(t)=`, 2 pour `r(θ)=`, 3 pour `Q'(t)=`), les articles de régression du menu CALC le numéro de la régression, la suppression de variables la valeur `80h`.

## Écran ouvert par-dessus

Un écran dont le numéro a le bit 7 s'affiche à la place de l'écran courant sans le fermer. `0508h` garde l'écran courant dans une zone de sauvegarde unique :

| Contenu | Origine | Sauvegarde |
|---|---|---|
| les six routines, la page et le numéro | `C1A7h` à `C1B4h` | `C1B5h` à `C1C2h` |
| l'octet de drapeaux | `C3F2h` | `C1C3h` |
| la pile 1 des menus et son compte | `C201h` à `C20Fh` | `C21Fh` à `C22Dh` |

`05CFh` garde aussi `C555h` en `C55Bh` et l'octet `(IY+2)` en `C55Ch` ; ces deux valeurs ne sont rétablies au retour que si l'écran couvert est le graphe (`4Ch`). Au retour, `0527h` recopie la zone dans l'autre sens, puis recalcule le nombre de rangées de menu (au plus 2) et la hauteur de l'écran. La zone ne garde qu'un écran : quand un écran ouvert par-dessus en ouvre un autre de la même sorte, le premier est quitté et le second prend sa place, au-dessus du même écran gardé.

Le catalogue des commandes, la liste des variables, le message d'erreur et l'écran MODE s'ouvrent ainsi. L'écran FORMT a deux numéros : `62h` depuis les menus du graphe, et `E2h` depuis le menu `2Eh` de l'éditeur de programmes, d'où il revient à l'éditeur. MODE en a deux aussi : `21h` par la touche, `A1h` quand la touche est pressée pendant l'édition d'un programme ([chapitre 5](05_clavier.md)).

## Quitter un écran

- La touche EXIT (`071Fh`) est passée à l'écran si le bit 7 de ses drapeaux `(IY+13)` est mis. Sinon elle retire un menu ([chapitre 26](26_menus.md)) ; quand il n'en reste plus, un écran ouvert par-dessus passe par ses deux routines de sortie et l'écran couvert est rétabli, puis réaffiché par sa quatrième routine (`06E6h`). Un autre écran est quitté (`06BBh`) au profit de l'écran de calcul (numéro `01h`, `0A:5602h`), sauf pendant l'exécution d'une ligne (bit 6 de `(IY+12)`).
- La touche QUIT (`056Eh`) remet la pile du processeur à sa valeur de base, gardée en `C1D6h`, puis ouvre l'écran de calcul par l'enregistrement `094Ch`. Les entrées `0577h` et `058Bh` font de même, puis transmettent à l'écran de calcul un caractère (`0577h`) ou une touche (`058Bh`).
- Une erreur ramène en `05B4h`, que beaucoup d'écrans posent comme filet ([chapitre 24](24_contextes_erreurs_et_nombres.md)) : la pile du processeur est remise à sa base et l'écran du message d'erreur (`98h`) s'ouvre par-dessus.

Les drapeaux `(IY+13)` de l'écran règlent aussi l'accueil des menus : avec le bit 4, une touche de menu reste sans effet ; avec le bit 3, le menu s'ouvre sur l'écran ; sans l'un ni l'autre, le système revient à l'écran de calcul avant d'ouvrir le menu.

## Les écrans et leurs enregistrements

Les enregistrements d'ouverture sont rangés en page 0, de `094Ch` à `0B80h`. Le tableau les groupe par écran. La colonne Ouvert par donne les touches de la table de la page 0 ([chapitre 5](05_clavier.md)) et les menus qui les désignent ; la colonne Descripteur, celui que la routine d'installation copie.

| Numéro | Enregistrements | Ouvert par | Installation | Descripteur | Écran |
|---|---|---|---|---|---|
| `01h` | sans libellé (`094Ch`) | QUIT, EXIT sans menu, `05B4h` après une erreur | `0A:5602h` | `0A:5705h` | écran de calcul |
| `02h` | sans libellé (`0954h`) | touche `kPoly` | `06:52D6h` | `06:52EFh` | ordre du polynôme (POLY) |
| `03h` | sans libellé (`095Ch`) | touche `kSimult` | `06:5F7Ah` | `06:52EFh` | nombre d'équations du système (SIMULT) |
| `04h` | `EDIT` (`0964h`), `SOLVE` (`097Bh`, paramètre 1) | touche `kSolver`, menu `66h`, menu `68h` | `0C:5770h` | `0C:5804h` | solveur (« eqn: ») |
| `05h` | `EDIT` (`0987h`) | menu `18h` | `06:4339h` | `06:4363h` | éditeur des constantes |
| `06h` | `EDIT` (`0992h`) | menu `1Ch` | `0C:5F0Eh` | `0C:5F22h` | éditeur de vecteurs |
| `07h` | `EDIT` (`099Dh`) | menu `21h` | `0C:506Dh` | `0C:508Dh` | éditeur de matrices |
| `08h` | `EDIT` (`09A8h`) | menu `28h` | `06:5830h` | `06:586Ch` | éditeur de programmes |
| `0Eh` | `EDIT` (`0A24h`) | menu `12h`, menu `34h`, menu `35h` | `0B:4031h` | `0B:41E6h` | éditeur de listes (LIST EDIT, STAT EDIT) |
| `0Fh` | `INTER` (`0A67h`) |  | `06:47D5h` | `06:4850h` | écran INTERPOLATE |
| `10h` | `EDIT` (`0A73h`) | aucun renvoi ; relais `3F44h`, appelé par une entrée de la page 0Dh | `06:67FFh` | `06:6817h` | second éditeur de listes, choix du nom |
| `11h` | `FCST` (`0B02h`) | menu `34h`, menu `35h` | `06:7267h` | `06:72A4h` | prévision statistique (FORECAST) |
| `12h` | `TOL` (`0B0Fh`) | menu `6Bh` | `06:7CDAh` | `06:7CEFh` | réglage de la tolérance |
| `15h` | sans libellé (`0B63h`) | `Input` et `InpSt` (`03:7E8Ah`) | `03:7CD3h` | `03:7CFBh` | réponse à `Input` ou `InpSt` pendant un programme |
| `96h` | `VARS` (`0A56h`), sans libellé (`0B80h`) | touche `kVars`, touche `kCatalog` | `09:5467h` | `09:54A8h` | liste des variables (VARS, CATALOG, MEM DELET) |
| `97h` | `CATALOG` (`0A3Ah`) | aucun renvoi direct ; relais `3F2Ch`, appelé depuis la page 09h | `01:4000h` | `01:402Bh` | catalogue des commandes (CATALOG) |
| `98h` | sans libellé (`0A61h`) | reprise après une erreur (`05B4h`) | `09:631Ah` | `09:638Dh` | message d'erreur (GOTO, QUIT) |
| `19h` | `TABLE` (`0A7Eh`) | menu `7Eh`, menu `89h` | `0B:5488h` | `0B:5DA2h` | table de valeurs (TABLE) |
| `1Ah` | `TBLST` (`0A90h`) | menu `7Eh`, menu `85h`, menu `86h`, menu `87h`, ... | `0B:67FBh` | `0B:684Ch` | réglage de la table (TABLE SETUP) |
| `1Bh` | sans libellé (`0B5Dh`) | touche `kLinkIO` | `09:4B16h` | `09:4D5Dh` | écran LINK (touche kLinkIO) |
| `1Ch` | `CALC` (`0A9Ch`) | menu `35h` | `06:6AC2h` | `06:6AE1h` | calculs statistiques (menu CALC) |
| `1Ch` | `1-VAR` (`0AA7h`, paramètre 1), `LINR` (`0AB3h`, paramètre 2), `LNR` (`0ABEh`, paramètre 4), ... |  | `06:6B66h` |  | calcul de la régression choisie |
| `1Dh` | `MEM` (`0B3Bh`) | menu `6Ch` | `04:7E49h` | `04:7E77h` | confirmation d'une remise à zéro (« Are you sure? ») |
| `1Eh` | `DFLTS` (`0B45h`) | menu `6Ch` | `04:7E4Eh` | `04:7E84h` | confirmation d'une remise à zéro |
| `1Fh` | `ALL` (`0B51h`) | menu `6Ch` | `04:7E53h` | `04:7E91h` | confirmation d'une remise à zéro |
| `20h` | `RAM` (`0B69h`) | menu `6Bh` | `0A:6777h` | `0A:6800h` | mémoire libre (MEM FREE) |
| `21h` | sans libellé (`0A4Ah`) | touche `kMode` | `01:6827h` | `01:68D0h` | réglages de mode (MODE) |
| `A1h` | sans libellé (`0A50h`) | touche `kMode` pendant l'édition d'un programme (remplaçant de `0A4Ah`) | `01:6827h` | `01:68D0h` | réglages de mode (MODE) |
| `23h` | `DELET` (`096Fh`, paramètre 128) | menu `6Bh` | `09:5467h` | `09:54A8h` | liste des variables (VARS, CATALOG, MEM DELET) |
| `25h` | `PLOT` (`0A2Fh`) | menu `34h` | `0B:69C8h` | `0B:6AE4h` | tracés statistiques (STAT PLOTS) |
| `27h` | `HELP` (`0B73h`) |  | `0D:5ABCh` |  | aucun : la routine saute à QUIT (`056Eh`) |
| `49h` | `y(x)=` (`09C4h`), `E(t)=` (`09D0h`, paramètre 1), `r(θ)=` (`09DCh`, paramètre 2), ... | menu `41h`, menu `48h`, menu `45h`, menu `4Ah` | `0C:6085h` | `0C:60CDh` | éditeur des équations du graphe (y(x)=) |
| `4Ah` | `WIND` (`09F5h`) | menu `41h`, menu `45h`, menu `48h`, menu `4Ah`, ... | `06:5E7Fh` | `06:5ECDh` | réglage de la fenêtre (WINDOW) |
| `4Bh` | `ZFACT` (`0A18h`) | menu `42h`, menu `67h` | `06:7D06h` | `06:7D18h` | facteurs de zoom (ZOOM FACTORS) |
| `4Ch` | sans libellé (`09B3h`) | code de touche à préfixe `FEh` (`049Fh`) | `04:4C12h` | `04:4CB6h` | graphe et dessin |
| `4Dh` | `DRAW` (`09B9h`) | menu `34h`, menu `35h` | `04:4BD7h` | `04:4CB6h` | graphe et dessin |
| `53h` | `INITC` (`0B19h`), `EDIT` (`0B25h`) | menu `4Ah` | `06:44D9h` | `06:4529h` | conditions initiales des équations différentielles |
| `54h` | `AXES` (`0B30h`) | menu `4Ah` | `06:4000h` | `06:405Fh` | réglage des axes (AXES) |
| `62h` | `FORMT` (`0A00h`) | menu `41h`, menu `45h`, menu `48h`, menu `4Ah` | `01:68DDh` | `01:6921h` | format du graphe (FORMT) |
| `E2h` | `FORMT` (`0A0Ch`) | menu `2Eh` | `01:68DDh` | `01:6921h` | format du graphe (FORMT) |

Plusieurs descripteurs sont installés par l'écran en cours, sans enregistrement ni numéro propre :

- `0B:5DAFh` et `0B:5DBCh` sont les deux états de saisie de la table de valeurs. Ils diffèrent du descripteur de la table (`0B:5DA2h`) par la routine des touches et une routine de sortie, et le second aussi par sa routine de dessin (`0B:4F78h` au lieu de `4F57h`). La touche ENTER choisit l'état d'après la position du curseur (`0B:5E74h` à `5EA3h`). Dans la colonne des x, quand `Indpnt` est réglé sur `Ask` (bit 0 de `(IY+22)`), elle installe le premier état (`0B:5E81h`), qui sert à taper une valeur de x ; sa routine des touches (`0B:6064h`) traite ENTER, ↓ et ↑ en reprenant la valeur tapée (`0B:60D9h`). Sur l'en-tête d'une colonne de fonction (ligne 0, case `C91Ah`), elle installe le second (`0B:6150h`), qui sert à modifier l'équation de la fonction depuis la table : la ligne du bas montre par exemple `y1=x*x`, le curseur se place dans l'équation, et après ENTER la colonne est recalculée avec l'équation corrigée. Dans les autres cases d'une colonne de fonction, ENTER ne fait rien.
- `06:5F99h` reçoit les coefficients d'un système SIMULT. L'écran du nombre d'équations (`06:52EFh`) y conduit par ENTER (`06:532Bh` puis `06:5FBDh`) : une matrice de n lignes et n + 1 colonnes est créée, et le menu `52h` (`PREV`, `NEXT`, `CLRa`, `SOLVE`) s'affiche.
- `06:5BE6h` est une ligne de saisie : sa routine des touches lit le texte jusqu'à ENTER, puis le recopie en `C08Bh` et sa longueur en `C08Ah`, comme un nom en OP1. Elle sert à des écrans de la page 06h et au solveur (`06:5AC3h`, `06:5AC9h`, `06:5ACEh`).

L'écran `15h` (`03:7CFBh`) s'ouvre pendant un programme, par l'enregistrement `0B63h`, quand les commandes `Input` (`03:4724h`) et `InpSt` (`03:471Bh`) attendent une réponse. Il ouvre lui-même une boucle des touches (`03:7E94h`). La réponse est tapée dans une variable dont le nom est le seul caractère `2Bh` (`03:7E71h`), créée si elle manque et supprimée à la fin de la commande (`03:7E78h`).

## Les éditeurs

### Ouverture commune

Les éditeurs des constantes, des vecteurs, des matrices, des programmes et le second éditeur de listes s'ouvrent de la même façon. La routine d'installation copie le descripteur, prépare l'écran, ouvre le menu des noms du type édité, écrit un titre sur la première ligne (`06:4B0Ch`, par le relais `3C74h`), puis commence la saisie d'un nom sur la deuxième ligne (`06:5DD2h`, par le relais `2CD2h`). À la touche ENTER, `06:5DEAh` (relais `2CE4h`) recopie le nom tapé en `C08Bh`, et sa longueur en `C08Ah`.

| Éditeur | Installation | Titre | Menu des noms | Menu d'édition |
|---|---|---|---|---|
| constantes | `06:4339h` | `CONSTANT` (`2554h`) | `1Ah` | `5Bh` (`PREV`, `NEXT`, `DELET`) |
| vecteurs | `0C:5F0Eh` | `VECTOR` (`27BDh`) | `1Dh` | `58h` (`INSi`, `DELi`, `►REAL`) |
| matrices | `0C:506Dh` | `MATRX` (`261Dh`) | `23h` | `22h` (`INSr`, `DELr`, `INSc`, `DELc`, `►REAL`) |
| programmes | `06:5830h` | `PROGRAM` (`267Dh`) | `2Ah` | `2Bh` (`PAGE↓`, `PAGE↑`, `I/O`, `CTL`, `INSc`, `DELc`, `UNDEL`, `:`) |
| second éditeur de listes | `06:67FFh` | `LIST` (`25FAh`) | `5Ah` | `58h` (`INSi`, `DELi`, `►REAL`) |

L'éditeur des constantes écrit aussi, sur la troisième ligne, l'invite `Value=` (`2795h`). Celui des programmes accepte un nom déjà tapé : si des caractères attendent dans la file de touches (`04B1h`), ils forment directement le nom et le programme s'ouvre sans passer par le menu `2Ah`. Son menu d'édition `2Bh` est ouvert par le relais `3BF6h` (`06:58CAh`), sans la correction de pile des menus d'écran.

### Éditeur de listes

Les cases `EDIT` des menus `12h` (`{`, `}`, `NAM▶S`, `EDIT`, `OPS`) et `34h` ou `35h` (STAT) ouvrent l'écran `0Eh`, installé en `0B:4031h`, dont le descripteur est `0B:41E6h`. Sa routine des touches est `0B:45EFh`. Le menu des noms de listes `5Ah` y est ouvert en `0B:43AEh` et `0B:4424h`. Le second éditeur, en page 06h, demande d'abord le nom de la liste (`06:6817h`), puis l'édite (`06:6824h`, menu `58h`) ; aucune touche ni aucun menu ne l'ouvre, mais une entrée de la page 0Dh y mène.

![Éditeur de listes](images/33_listes.png)

*L'éditeur de listes (2nd STAT, EDIT) avec `xStat` et `yStat` remplies ; la ligne du bas montre l'élément sous le curseur.*

Un troisième descripteur, `06:7420h`, se trouve dans du code que rien n'atteint (`06:7391h` à `06:7580h`). Il ouvre le menu `36h`, qui propose `xStat`, `yStat` et `fStat`, et son voisin `06:7555h` le menu `38h` (`INSi`, `DELi`, `Sortx`, `Sorty`, `CLRxy`) : ce sont les menus d'un éditeur des listes de statistiques.

#### Les touches de l'éditeur de listes

La routine des touches (`0B:45EFh`) teste les codes un à un. L'éditeur garde le numéro de la colonne en `D065h` et celui de l'élément en `D067h` ; la ligne du bas montre ce qui est en cours de saisie : `LA(2) =2` pour un élément, `LA ={1,2,3}` quand le curseur est sur le nom de la colonne.

| Touche | Code | Sur un élément | Sur le nom de la colonne |
|---|---|---|---|
| ▲ | `03h` (`0B:4661h`) | élément précédent ; depuis le premier, passe sur le nom | sans effet |
| ▼ | `04h` (`0B:46A2h`) | élément suivant, jusqu'à la case vide qui suit le dernier ; 9999 éléments au plus (`270Fh`) | premier élément |
| ▶ et fin de ligne | `01h`, `88h` (`0B:46CFh`) | colonne suivante, avec défilement des colonnes ; rien après la dernière | colonne suivante ; après la dernière, une colonne vide qui demande un nom |
| ◀ et début de ligne | `02h`, `87h` (`0B:4729h`) | colonne précédente ; rien sur la première | colonne précédente ; depuis la première, passe à la dernière |
| DEL | `09h` (`0B:4786h`) | retire l'élément, les suivants remontent | retire la colonne de l'éditeur, la liste reste en mémoire |
| INS | `0Ah` (`0B:47C8h`) | insère un 0 à cette place | demande un nom (`Name=`, avec le menu des listes) et insère cette liste comme colonne à cette place |
| CLEAR | `08h` | vide la ligne de saisie | vide la ligne de saisie ; ENTER vide alors la liste |
| ENTER | `06h` (`0B:45F3h`) | range la valeur tapée et passe à l'élément suivant ; une ligne vide ne change rien | range la liste tapée ; une chaîne entre guillemets devient une formule ([chapitre 27](27_variables.md)) |

Une valeur tapée dans la case vide qui suit le dernier élément allonge la liste : avec `LA = {1,2,3}`, ▼ trois fois mène à `LA(4) =`, et `8` puis ENTER donnent `{1,2,3,8}`, le curseur passant à `LA(5)`. Au départ, l'éditeur ne montre que `xStat`, `yStat` et `fStat` ; les autres listes s'y ajoutent par INS ou par la colonne vide de droite.

#### Les touches de l'éditeur de matrices

L'éditeur de matrices a sa propre routine des touches, `0C:5105h`, première adresse de son descripteur. Il s'ouvre sur la ligne des dimensions, en haut à droite, où se tapent le nombre de lignes et le nombre de colonnes. Leur validation agrandit ou coupe la matrice, complète les nouvelles cases par des zéros et place le curseur sur l'élément (1,1) : `[[1,2][3,4]]` portée à 2 × 27 garde ses quatre valeurs et reçoit des zéros partout ailleurs.

Sur un élément, la ligne du bas montre sa position et sa valeur, par exemple `1,1=1`. Une valeur tapée puis ENTER remplace l'élément et fait passer à celui de droite, alors que l'éditeur de listes descend. ▲ depuis la première ligne ramène à la ligne des dimensions, et CLEAR vide la ligne de saisie. Les cases du menu `22h` agissent à la position du curseur : `INSr` insère une ligne de zéros, `DELr` retire la ligne, `INSc` insère une colonne de zéros, `DELc` retire la colonne.

#### Les touches de l'éditeur de vecteurs

La routine des touches de l'éditeur de vecteurs, `0C:5F36h`, ne traite elle-même que ▲, ▼ et ENTER ; les autres touches passent à celle de l'éditeur de matrices (`0C:52E5h`), dont il reprend l'affichage avec une seule colonne. Il s'ouvre sur la dimension, en haut à droite. Une dimension tapée puis ENTER allonge ou coupe le vecteur, complète les nouvelles places par des zéros et place le curseur sur `e1`. Le curseur arrive au début de la valeur ; ▲, ▼ et ENTER rangent d'abord ce qui a été tapé.

| Touche | Effet |
|---|---|
| ▼, ENTER | élément suivant ; le curseur reste sur le dernier |
| ▲ | élément précédent ; depuis `e1`, la dimension ; depuis la dimension, le dernier élément |
| ◀, ▶ | déplacent le curseur dans la valeur en cours de saisie |
| DEL, INS | effacent le caractère sous le curseur ou passent en insertion, dans la valeur en cours de saisie |
| CLEAR | vide la valeur en cours de saisie |
| `INSi` | insère un 0 à la place du curseur ; les éléments suivants descendent d'un rang |
| `DELi` | retire l'élément ; les suivants remontent |

Six éléments tiennent à l'écran. Une flèche ↓ devant le dernier ou ↑ devant le premier signale les éléments cachés, et la liste défile avec le curseur : `V = [1,2]` portée à 9 montre `e1` à `e6`, puis `e4` à `e9` quand le curseur atteint `e9`.

![Vecteur de 9 éléments, début et fin](images/37_vecteur.png)

*Un vecteur de 9 éléments : `e1` à `e6` avec la flèche ↓, puis `e4` à `e9` avec la flèche ↑ quand le curseur atteint `e9`.*

#### Les touches de l'éditeur des constantes

L'éditeur des constantes (`06:4371h`) a deux états, que distingue le bit 0 de `(IY+30)`. Sur la ligne `Name=`, en mode alphabétique, le nom se tape ou se choisit dans le menu des constantes. ENTER ouvre la constante : une constante existante montre sa valeur, un nom nouveau crée une constante de valeur 0. Une variable d'un autre type qui porte ce nom, un complexe ou une liste par exemple, est supprimée et remplacée par la constante (`06:439Fh`).

Sur la ligne `Value=`, la routine `06:43D9h` traite ces touches :

| Touche | Code | Effet |
|---|---|---|
| ENTER, ▼ | `06h`, `04h` | range la valeur tapée ; le curseur reste sur la ligne `Value=` |
| ▲ | `03h` | range la valeur et revient à la ligne `Name=` |
| `PREV`, `NEXT` | `A9h`, `A5h` | rangent la valeur et passent à la constante précédente ou suivante ; sans elle, l'éditeur revient à la ligne `Name=` |
| `DELET` | `95h` | supprime la constante et passe à la suivante |
| STO | `16h` | sans effet (`06:440Ch`) |
| autres | | édition de la valeur, comme dans une ligne de saisie (`06:4C67h`) |

Avec les constantes `A` et `C`, `PREV` depuis `C` ouvre `A`, `NEXT` depuis `A` ouvre `C`, et `NEXT` depuis `C` ramène à `Name=`.

#### Les touches de l'éditeur de programmes

La routine `06:5879h` reçoit d'abord le nom (bit 0 de `(IY+30)`), puis édite le texte du programme dans le tampon d'édition ([chapitre 38](38_tampon_d_edition.md)). Chaque ligne se termine par le caractère `D6h`, que l'écran montre comme le `:` du début de la ligne suivante.

| Touche | Code | Effet |
|---|---|---|
| ◀, ▶, ▲, ▼, début et fin de ligne | `02h`, `01h`, `03h`, `04h`, `87h`, `88h` | déplacements du curseur dans le tampon (`3080h` à `309Eh`) |
| ENTER | `06h` | en recouvrement, passe au début de la ligne suivante, ou ajoute une ligne vide après la dernière ; en insertion, coupe la ligne au curseur (`06:58FAh`) |
| INS | `0Ah` | bascule entre recouvrement et insertion (bit 4 de `(IY+5)`) |
| DEL | `09h` | efface le caractère sous le curseur et repasse en recouvrement |
| CLEAR | `08h` | vide la ligne du curseur, qui reste en place |
| `PAGE↓`, `PAGE↑` | `9Eh`, `9Fh` | déplacent le curseur d'autant de lignes que l'écran en montre, moins une (`D13Eh`) |
| `INSc` | `99h` | insère une ligne vide avant celle du curseur |
| `DELc` | `94h` | retire la ligne du curseur, son `D6h` compris, et en garde les caractères en `C013h`, leur nombre en `C012h` ; d'une ligne de plus de 100 caractères, seuls les 100 premiers partent |
| `UNDEL` | `AEh` | réinsère au curseur les caractères gardés ; peut se répéter |

Avec les lignes `123`, `45` et `6`, le curseur sur le `2`, ENTER mène au début de `45`. Après INS, le même ENTER coupe `123` en `1` et `23`. CLEAR sur `23` laisse une ligne vide, `DELc` la retire, et `UNDEL`, pressé ensuite sur `45` puis sur `6`, remet une ligne vide devant chacune.

### Éditeur des équations du graphe

Les cases `y(x)=`, `E(t)=`, `r(θ)=` et `Q'(t)=` des menus du graphe ouvrent l'écran `49h` (`0C:6085h`, descripteur `0C:60CDh`), avec le mode en paramètre. La routine `0C:656Ah` choisit le menu selon les bits 4 à 6 de `(IY+2)` : `54h` en mode fonction (`x`, `y`, `INSf`, `DELf`, `SELCT`, `ALL+`, `ALL-`, `STYLE`), `55h` en polaire (`θ`, `r`...), `56h` en paramétrique (`t`, `xt`, `yt`...), `57h` pour les équations différentielles (`t`, `Q`...).

#### Les touches de l'éditeur des équations

La routine `0C:60DAh` traite ces touches ; les autres s'inscrivent dans l'expression de l'équation du curseur.

| Touche | Code | Effet |
|---|---|---|
| ENTER, ▼ | `06h`, `04h` | range l'équation et passe à la suivante ; après la dernière s'ouvre une équation vide, de numéro suivant, d'où ▼ ne descend plus |
| ▲ | `03h` | équation précédente ; depuis la première, la ligne des tracés (voir plus bas) |
| ◀, ▶, début et fin de ligne | `02h`, `01h`, `87h`, `88h` | déplacent le curseur dans l'expression |
| INS, DEL | `0Ah`, `09h` | insertion ; effacement du caractère sous le curseur |
| CLEAR | `08h` | vide l'expression |
| `INSf` | `9Ah` | crée une équation vide au numéro qui précède celui du curseur, si ce numéro est libre ; sinon rien (`0C:61D8h`) |
| `DELf` | `96h` | supprime l'équation ; les autres gardent leur numéro |
| `SELCT` | `A2h` | sélectionne ou désélectionne l'équation, dont le signe = passe en vidéo inverse ou en revient |
| `ALL+`, `ALL-` | `8Ah`, `89h` | sélectionnent ou désélectionnent toutes les équations |
| `STYLE` | `CDh` | passe au style de tracé suivant, montré devant le nom |

Après `y1=x`, `y2=2` et `y3=3`, `INSf` sur `y2` ne fait rien, puisque `y1` existe. `DELf` sur `y2` laisse `y1` et `y3` ; `INSf` sur `y3` recrée alors `y2`, vide.

### Réglage de la fenêtre

L'écran WINDOW (`4Ah`, `06:5E7Fh`) affiche une liste de variables intégrées, une par ligne, sous la forme « nom=valeur ». La liste est choisie selon le mode de graphe et sa position est rangée en `D069h`. Chaque entrée compte trois octets : le numéro de la variable intégrée ([chapitre 14](14_ti_basic.md)) et l'adresse de son libellé ; `FFh` termine la liste.

| Mode | Liste | Variables |
|---|---|---|
| fonction | `06:5EDDh` | `xMin`, `xMax`, `xScl`, `yMin`, `yMax`, `yScl`, `xRes` |
| polaire | `06:5EF5h` | `θMin`, `θMax`, `θStep`, puis les six bornes et pas des axes |
| paramétrique | `06:5F5Bh` | `tMin`, `tMax`, `tStep`, puis les six bornes et pas des axes |
| équations différentielles | `06:5F13h` ou `06:5F37h` | `tMin`, `tMax`, `tStep`, `tPlot`, les six bornes et pas des axes, puis `difTol` ou `EStep` selon le bit 5 de `(IY+26)` |

Une ligne est dessinée par `06:4B51h` : un repère ↑ ou ↓ en première colonne quand la liste dépasse l'écran, le libellé, `=`, puis la valeur, lue par `03:67B3h` (relais `392Ch`). Les écrans de saisie des applications reprennent la même présentation, avec leur propre code en page 0Dh ([chapitre 17](17_extensions_et_programmes_officiels.md)).

### Solveur

La touche `kSolver` ouvre l'écran `04h` (`0C:5770h`, descripteur `0C:5804h`). L'installation range le paramètre en `D13Ah`, efface l'écran et affiche l'invite `eqn:` (`25A4h`). Le même écran est rouvert par la case `EDIT` des menus `66h` et `68h` (paramètre 0) et par la case `SOLVE` du menu `66h` (paramètre 1). Le menu des noms d'équations `64h` y est ouvert en `0C:57E7h`, le menu `65h` (`GRAPH`, `WIND`, `ZOOM`, `TRACE`, `SOLVE`) en `0C:5D14h`.

### Table de valeurs

La case `TABLE` ouvre l'écran `19h` (`0B:5488h`, descripteur `0B:5DA2h`), et `TBLST` l'écran `1Ah` (TABLE SETUP, `0B:684Ch`). La case `TBLST` figure dans le menu `7Eh` et dans les menus `85h` à `88h`, qui portent ensuite `SELCT` et les variables de chacun des quatre modes de graphe. Selon la position du curseur (`C919h`) et le bit 0 de `(IY+22)`, la touche ENTER fait installer par la routine des touches `0B:5E74h` l'état de saisie `0B:5DAFh` décrit plus haut.

## Les écrans de réglages

Les écrans `MODE` (`01:6827h`), `FORMT` (`01:68DDh`), le réglage de la table et les réglages de chaque tracé statistique (`01:693Bh`) partagent un même moteur. Chacun lui confie une liste d'articles de 17 octets : `01:684Eh` range l'adresse de la liste en `D137h` et le nombre d'articles en `D139h`, et le numéro de l'article courant est en `D13Ah`. La routine `01:6A4Dh` calcule l'adresse de cet article (liste + 17 × numéro), la range en `D13Bh` et la place dans IX.

![MODE](images/37_mode.png)

*L'écran MODE : chaque ligne est une liste d'articles, le réglage en cours est en vidéo inverse.*

| Octets | Contenu |
|---|---|
| 0 à 3 | numéro de l'article voisin pour les flèches droite, gauche, haut et bas (codes de touche 01h à 04h, `01:69DAh`) ; `FEh` et `FFh` ont un sens à part |
| 4, 5 | ligne et colonne du libellé |
| 6 | longueur du libellé (bits 0 à 3) et options (bits 5 à 7) |
| 7, 8 | adresse du libellé |
| 9, 10 | adresse de l'octet réglé |
| 11 à 14 | quatre octets de code, exécutés quand l'article est choisi |
| 15, 16 | valeur et masque |

L'affichage (`01:6AA4h`) écrit chaque libellé à sa place, en vidéo inverse quand l'octet réglé, filtré par le masque, vaut la valeur de l'article : le réglage en cours apparaît ainsi en surbrillance.

La touche ENTER (`01:6982h`) saute dans l'article lui-même, à l'octet 11 (`01:69C4h` : adresse de l'article plus 11, puis `JP (HL)`), avec `01:685Eh` comme adresse de retour pour redessiner l'écran. Ces quatre octets contiennent presque toujours `CALL 6AEFh` suivi de `RET`. La routine `01:6AEFh` met la valeur à la place des bits du masque dans l'octet réglé. Si le bit 5 de l'octet d'options est mis, elle lève le bit 1 de `(IY+22)`, qui fait recalculer la table de valeurs. Si le bit 7 est mis, elle lève le bit 1 de `(IY+21)` et passe à `00E6h` ou à `00CCh` selon le bit 6. Les quatre modes de graphe font exception : leurs articles appellent les relais `3B3Ch`, `3B42h`, `3B48h` et `3B4Eh`, c'est-à-dire le changement de mode du [chapitre 30](30_graphique.md).

Dans l'éditeur de programmes (bit 0 de `(IY+9)`), ENTER tape le libellé dans le programme au lieu d'appliquer le réglage (`01:6990h`, `6B23h`). Pour les chiffres de `Fix`, il tape `Fix ` puis le nombre, en deux chiffres pour 10 et 11. Dans `FORMT`, l'éditeur donne accès à tous les réglages, répartis sur deux pages : le voisin `FFh` du dernier article fait passer de l'une à l'autre (`01:6A09h`). Une flèche (caractère `1Eh`) est alors écrite en haut à droite de l'écran (`01:6B48h`). Hors de l'éditeur, le mode des équations différentielles a sa propre liste de 13 articles. Le voisin `FEh` fait sortir vers l'écran voisin, selon le numéro d'écran courant (`01:69E7h`, relais `3B2Ah` et `3B30h`).

| Liste | Écran | Articles | Libellés | Octets réglés |
|---|---|---|---|---|
| `01:6B54h` | écran MODE | 33 | `Normal`, `Sci`, `Eng`, `Float`, `0`, `1`, `2`, `3`, `4`, `5`, `6`, `7`, `8`, `9`, `0`, `1`, `Radian`, `Degree`, `RectC`, `PolarC`, `Func`, `Pol`, `Param`, `DifEq`, `Dec`, `Bin`, `Oct`, `Hex`, `RectV`, `CylV`, `SphereV`, `dxDer1`, `dxNDer` | `(IY+10)`, `D148h`, `(IY+0)`, `(IY+2)`, `(IY+8)` |
| `01:6D85h` | écran FORMT, première page | 14 | `RectGC`, `PolarGC`, `CoordOn`, `CoordOff`, `DrawLine`, `DrawDot`, `SeqG`, `SimulG`, `GridOff`, `GridOn`, `AxesOn`, `AxesOff`, `LabelOff`, `LabelOn` | `(IY+4)` |
| `01:6E73h` | écran FORMT, seconde page (équations différentielles) | 5 | `RK`, `Euler`, `SlpFld`, `DirFld`, `FldOff` | `(IY+26)` |
| `01:6EC8h` | écran FORMT du mode des équations différentielles | 13 | `CoordOn`, `CoordOff`, `AxesOn`, `AxesOff`, `GridOff`, `GridOn`, `LabelOff`, `LabelOn`, `RK`, `Euler`, `SlpFld`, `DirFld`, `FldOff` | `(IY+4)`, `(IY+26)` |
| `01:6FA5h` | réglage de la table, Indpnt | 2 | `Auto`, `Ask` | `(IY+22)` |
| `01:6FC7h` | tracé statistique 1 | 2 | `On`, `Off` | `C888h` |
| `01:6FE9h` | tracé statistique 2 | 2 | `On`, `Off` | `C8A5h` |
| `01:700Bh` | tracé statistique 3 | 2 | `On`, `Off` | `C8C2h` |

Pour les tracés statistiques, la table `01:702Dh` donne l'adresse de la liste de chaque tracé, d'après son numéro (`D2B8h`). Le programme de la page 01h qui parcourt ces listes ne les désigne que par leur adresse de départ : les 73 articles et leur code ne sont reliés au reste que par le saut `JP (HL)` de `01:69CFh`.

## La ligne des tracés de l'éditeur des équations

Au-dessus de la première équation, l'éditeur des équations du graphe montre `Plot1`, `Plot2` et `Plot3` (textes `284Fh` et suivants). Quand la flèche haut est pressée sur la première ligne, la routine des touches de l'éditeur (`0C:614Eh`) passe la main à l'écran de descripteur `0B:666Bh`, installé par `0B:6656h` (relais `2996h`).

Cet écran suit le modèle des écrans de réglages, avec des articles de 10 octets au lieu de 17 : trois articles à partir de `0B:73A8h`, un par tracé (`0B:6735h` pose la liste, `0B:673Ch` calcule l'adresse de l'article courant). Les octets 0 à 3 donnent les voisins pour les flèches, la flèche bas valant `FFh`, qui fait sortir de la ligne (`0B:66C7h`), et les octets 4 et 5 la position du libellé. L'octet 8, divisé par deux, donne le décalage de l'octet de marche du tracé à partir de `C86Bh` : `C888h`, `C8A5h` et `C8C2h`, les mêmes que pour l'écran des réglages d'un tracé (plus haut). La touche ENTER, ou le code `A2h`, inverse le bit 0 de cet octet (`0B:6684h`) : le tracé passe de marche à arrêt ou l'inverse. Quand le bit 7 de l'octet d'options est mis, ce qui est le cas des trois articles, le bit 1 de `(IY+21)` est levé (`0B:668Bh`).

---
[Sommaire](README.md) | [Précédent](36_ecran_de_calcul.md) | [Suivant](38_tampon_d_edition.md)
