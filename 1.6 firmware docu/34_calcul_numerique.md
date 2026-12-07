# 34. Calcul numérique : extremum, intégrale, solveur

[Sommaire](README.md) | [Précédent](33_statistiques.md) | [Suivant](35_calcul_selon_les_types.md)

Les fonctions qui demandent un calcul par approximations successives, comme `fMin`, `fnInt` ou le solveur, sont en page 05h. On les retrouve en suivant, depuis la page 02h, le calcul de chaque jeton ([chapitre 25](25_interpreteur_et_fonctions_numerotees.md)), puis en lisant les constantes que ces routines chargent. La page 05h ne contient presque pas de texte, mais 23 nombres au format de 10 octets ; plusieurs suffisent à reconnaître la méthode employée.

## Du jeton à la routine

| Fonction | Arguments | Routine de la page 05h |
|---|---|---|
| `fMin`, `fMax` | 4 | `4013h` |
| `fnInt` | 4 | `6BD8h` |
| `Solver` | 3 ou 4 | `7116h` ou `7101h` |
| `inter` | 5 | `6848h` |

## Extremum : la méthode de Brent

`fMin` et `fMax` suivent la méthode de Brent pour chercher un minimum sans dérivée (procédure `localmin`, 1973) : une section dorée, accélérée par une interpolation parabolique quand celle-ci tombe bien. `fMax` cherche le minimum de l'opposé de la fonction : la valeur est changée de signe à chaque évaluation quand la retenue est mise (`4344h`). La routine `4013h` sert aussi aux calculs `FMIN` et `FMAX` du graphe ([chapitre 30](30_graphique.md)) : les bornes sont alors les deux points choisis (`C6A4h`, `C6AEh`) et le point de départ est la position du curseur, qui doit se trouver entre elles, sinon l'erreur BOUND est levée (`4038h` à `4063h`). Depuis le TI-BASIC, la borne haute doit dépasser la borne basse, avec la même erreur (`4066h` à `4078h`), et le point de départ vaut a + 0,381966 × (b - a).

La constante `437Fh` vaut 3,8196601125010 × 10^-1. C'est (3 - √5) / 2, soit 1 - 1/φ, où φ est le nombre d'or. La routine garde dans ses tranches de travail les bornes a et b de l'intervalle qui contient le minimum, le meilleur point x, le précédent w et l'avant-dernier v avec leurs valeurs, le point u qu'elle vient d'essayer, et les deux derniers pas, d et e. Un tour de la boucle (`40C7h`) fait ceci :

1. Les deux seuils sont tol1 = 10^-7 × |x| + `tol` / 3 et t2 = 2 × tol1 (`40C7h` à `40EBh`). 10^-7 est la constante `7768h`, à peu près la racine carrée de la précision des nombres de 14 chiffres ; `tol` est la variable système de numéro 21h, et le tiers vient de `4BEAh`, qui multiplie par 0,33333333333333.
2. Le calcul s'arrête quand |x - m| ≤ t2 - (b - a) / 2, m étant le milieu de l'intervalle (`40EEh` à `411Fh`). `fMin` rend alors x.
3. Si le pas d'avant-dernier tour dépasse tol1, une parabole est essayée (`422Ah`). Son pas p / q est refusé s'il dépasse la moitié de ce pas d'avant-dernier tour ou s'il sort de l'intervalle (`42B0h` à `42CBh`). Près d'une borne, le pas est ramené à tol1 du côté du milieu (`42E1h` à `4314h`).
4. Sinon, la section dorée s'applique : le pas vaut 0,381966 fois la distance de x à la borne la plus éloignée (`412Eh`).
5. Un pas plus court que tol1 est porté à tol1, avec son signe (`4152h`). La fonction est évaluée en u = x + pas (`4180h`), puis a, b, x, w et v sont mis à jour selon les règles de Brent (`4183h` à `421Dh`).

Une erreur pendant l'évaluation arrête tout : le filet `434Ch` rend sa valeur à la variable et relève l'erreur. Un `fMin` lancé pendant un autre lève ILLEGAL NEST (bit 5 de `(IY+7)`, `4018h`).

### Trois écarts avec la méthode publiée

- La parabole se calcule avec deux produits, q = (x - v) × (f(x) - f(w)) et r = (x - w) × (f(x) - f(v)). La ROM prend dans le second la borne b à la place de w (`4250h`) : r = (x - b) × (f(x) - f(v)).
- Quand q est positif, la méthode change le signe de p. La ROM inverse le bit de signe de OP6 (`428Ch`), qui reçoit aussitôt |q| (`429Ah`) : p garde son signe. Sur les fonctions essayées, cet écart ne change aucun point.
- Quand le nouveau point ne bat ni x ni w et que v et w sont confondus, Brent remplace v par u ; la ROM passe dans la branche qui décale w en v et met u en w (`41CAh` à `41D6h`).

Quelques essais du code de la ROM, avec `tol` = 1E-5, comparés à la méthode publiée calculée en virgule flottante binaire. Les deux premiers points de chaque essai sont les mêmes ; ensuite, la parabole différente fait le plus souvent perdre des évaluations :

| Fonction et intervalle | Résultat de la ROM | Évaluations, ROM | Évaluations, méthode publiée |
|---|---|---|---|
| `fMin` de (x - 1)² sur [-3, 5] | 1 | 6 | 6 |
| `fMin` de cos x sur [0, 6] | 3,1415926539294 | 12 | 9 |
| `fMax` de sin x sur [0, 3] | 1,5707963264126 | 14 | 8 |
| `fMin` de \|x - 0,3\| sur [0, 1] | 0,30000185270133 | 41 | 18 |
| `fMin` de x⁴ sur [-1, 2] | 7,5146848316E-7 | 34 | 18 |

## Intégrale : Gauss-Kronrod

`fnInt` mène à `6BD8h`, puis à `6E24h`, qui lit sept constantes rangées de `6F76h` à `6FB2h`.

| Adresse | Valeur | Rôle |
|---|---|---|
| `6FA8h` | 9,6049126870802 × 10^-1 | nœud ±0,960 |
| `6F9Eh` | 7,7459666924148 × 10^-1 | nœud ±0,775, soit √(3/5) |
| `6FB2h` | 4,3424374934680 × 10^-1 | nœud ±0,434 |
| `6F80h` | 1,0465622602647 × 10^-1 | poids du nœud ±0,960 |
| `6F76h` | 2,6848808986833 × 10^-1 | poids du nœud ±0,775 |
| `6F8Ah` | 4,0139741477596 × 10^-1 | poids du nœud ±0,434 |
| `6F94h` | 4,5091653865847 × 10^-1 | poids du nœud central |

Ce sont les nœuds et les poids de la règle de Gauss-Kronrod à 7 points sur l'intervalle [-1, 1] : la somme des poids, comptés deux fois sauf le central, vaut bien 2. La règle de Gauss à 3 points (nœuds 0 et ±√(3/5)) est contenue dans la précédente, ce qui permet d'estimer l'erreur avec les mêmes valeurs de la fonction. `fnInt` range une erreur estimée dans une variable nommée `fnIntErr` (nom en `703Dh`, chargé en `6DFCh`). La routine `6FCCh` utilise la constante 1,0000000000000 × 10^-12 (`6FBCh`).

`fnInt` ne peut pas s'imbriquer : le bit 1 de `(IY+7)` est mis pendant le calcul (`6C50h`), puis remis à la fin (`6E1Ah`) ou en cas d'erreur (filet `6F63h`). Un `fnInt` ou un `arc` lancé pendant ce temps lève l'erreur 18, ILLEGAL NEST (`6BD8h`, `02:6E94h`). Les deux bornes doivent être réelles (erreur DATA TYPE, `6BE7h`, `6BEAh`). Quand l'erreur estimée reste au-dessus de la tolérance et que l'intervalle ne peut plus être redécoupé, le calcul lève l'erreur 33, TOL NOT MET (`6C9Eh`), ou dans un autre cas MEMORY (`6C9Bh`). Le nom `fnIntErr` est rangé en `703Ch`.

### Le calcul sur un sous-intervalle

La routine `6E24h` applique la règle à un sous-intervalle de numéro i. Avec a la borne basse et h la demi-largeur d'un sous-intervalle, son centre c vaut a + (2i + 1) × h, et la fonction est évaluée en sept points : c, c ± 0,7746 h, c ± 0,9605 h et c ± 0,4342 h. Pour chaque point, la valeur est rangée dans la variable d'intégration, puis l'expression est évaluée (`6F35h`) ; un résultat qui n'est pas réel lève DATA TYPE (`6F60h`). Deux sommes en sortent :

- G, la règle de Gauss à 3 points : h × (5/9 × (f(c - 0,7746 h) + f(c + 0,7746 h)) + 8/9 × f(c)). Les poids 5/9 et 8/9 sont fabriqués à la volée : la routine `4BEAh` remplit la mantisse de OP2 avec le chiffre 5 ou 8 et arrondit le dernier, ce qui donne 0,55555555555556 et 0,88888888888889 ;
- K, la règle de Kronrod à 7 points, avec les poids du tableau, multipliée elle aussi par h.

K s'ajoute à la somme courante, et G - K devient l'erreur estimée du sous-intervalle (`6F0Eh`). Un compteur de seize bits, en OP6 + 5, compte les règles appliquées (`6F26h`).

### Le découpage

L'intervalle est découpé par niveaux. Au premier niveau, il est entier. À chaque niveau suivant, le nombre de parts double et la demi-largeur devient (b - a) / (2 × parts) (`6CACh` à `6CC7h`). Un sous-intervalle i à raffiner laisse la place à ses deux moitiés, numérotées 2i et 2i + 1 au niveau suivant (`6D56h` à `6D68h`) : sa valeur et son erreur sont retirées des sommes (`6D2Bh` à `6D43h`), puis la règle est appliquée aux deux moitiés. Chaque sous-intervalle en attente occupe trois nombres sur la pile des valeurs : son numéro, son erreur et sa valeur (`702Dh`, `6FE9h`).

L'erreur de chaque moitié est comparée à la tolérance du sous-intervalle (`6D7Eh`, `6D89h`, `6DA9h`) : une moitié dont l'erreur la dépasse est remise en attente ; sinon elle est acquise. La tolérance globale est la plus grande de deux valeurs : la variable système `tol` (numéro 21h, lue par `03:67B3h`) et 10^-12 fois la valeur absolue de la somme courante (`6FCCh`, `78ADh`).

Deux sommes d'erreurs accompagnent le découpage : la première couvre tous les sous-intervalles, acquis ou en attente, la seconde seulement ceux en attente. Leur différence est donc l'erreur des sous-intervalles acquis. La tolérance d'un sous-intervalle est la plus grande de deux valeurs : la tolérance globale divisée par le nombre de parts, et ce qui reste de la tolérance globale une fois ôtée l'erreur acquise, partagé entre les sous-intervalles qui restent à traiter (`6CE9h` à `6D25h`). Le calcul s'arrête dès que la valeur absolue de la première somme ne dépasse plus la tolérance globale (`6C8Ah`). Les erreurs sont additionnées avec leur signe : des erreurs de signes contraires se compensent dans ce test.

Le bit 0 de l'octet OP6 + 4 note un échec. Il est mis quand la demi-largeur devient nulle ou passe 12 décades sous la plus grande des deux bornes (`6CD0h` à `6CE6h`), et quand le double du nombre de sous-intervalles en attente, ajouté au nombre de règles appliquées, atteint 511 (`6DD8h`). Une fois ce bit mis, plus aucune moitié n'est remise en attente (`6D72h`). Quand l'erreur dépasse la tolérance et qu'il ne reste aucun sous-intervalle en attente, le calcul lève TOL NOT MET ; il lève MEMORY si la place a manqué pour ranger un sous-intervalle (`6DB1h`, octet OP6 + 7).

À la fin, la variable `fnIntErr` reçoit la première somme, avec son signe (`6DF6h`), la variable d'intégration retrouve sa valeur (`6DF3h`, relais `384Eh`), et les dix-sept nombres de travail quittent la pile (`6E1Eh`) : les treize de la routine, la borne basse, le nom de la variable, l'expression et une valeur rangée au départ par `03:59F1h` et reprise par `03:59B8h`.

### Essais

Quelques essais du code de `fnInt`, avec `tol` = 1E-5. Les valeurs de la fonction sont données arrondies à 14 chiffres ; tout le reste est le calcul de la ROM.

| Intégrale | Résultat | `fnIntErr` | Règles appliquées |
|---|---|---|---|
| x² de 0 à 1 | 0,33333333333333 | 1E-14 | 1 |
| √x de 0 à 1 | 0,66666694432545 | 5,118E-6 | 13 |
| sin x de 0 à π | 2,0000000000001 | 8,240E-6 | 5 |
| 1/x de 0,001 à 1 | 6,9077552789841 | -5,467E-6 | 41 |
| e^(-x²) de -10 à 10 | 1,7724538509036 | -2,968E-6 | 29 |
| 1/√x de 0 à 1 | 1,9999994646449 | -9,993E-6 | 77 |
| marche de 0 à 1 en x = 0,3, avec `tol` = 1E-12 | TOL NOT MET | | 73 |

Pour 1/x, chaque niveau ne garde en attente que les sous-intervalles proches de 0,001, là où la courbe monte. Pour la marche, le découpage descend jusqu'à 2^36 parts ; la demi-largeur passe alors 12 décades sous la borne haute, le bit d'échec est mis et l'erreur restante, 1,3E-12, dépasse la tolérance.

## Le solveur

`Solver(` à trois arguments mène à `7116h`, à quatre arguments à `7101h` ; les deux rejoignent le même code en `712Ah`. Les calculs `ROOT`, `ISECT` et `INFLC` du graphe y entrent aussi, par `70EEh` et `70DBh` ([chapitre 30](30_graphique.md)). Les valeurs de travail sont rangées par tranches de 10 octets dans une zone dont l'adresse est gardée en `C9DFh` : la borne basse à +6Eh, la borne haute à +64h, les deux points courants à +46h et +3Ch. Une vingtaine de petites routines, de `67EEh` à `697Eh`, copient une tranche dans OP1 ou OP2, ou l'inverse.

![Solveur](images/34_solveur.png)

*Le solveur sur `x²-2` : l'équation devient `exp=x²-2`, la solution trouvée est √2, et `left-rt` donne l'écart entre les deux membres.*

| Étape | Déroulement | Adresses |
|---|---|---|
| bornes | sans liste de bornes, le solveur prend -1 × 10^99 et 1 × 10^99 ; une liste de bornes doit avoir deux éléments (erreur DIMENSION), et la borne basse doit être inférieure à la haute (erreur BOUND) | `711Dh`, `7781h`, `7130h` |
| points de départ | l'estimation est un réel ou une liste de deux éléments ; avec un réel, le second point vaut l'estimation augmentée de 10^-7 fois sa valeur absolue (de 10^-7 si elle est nulle), ramené à la borne haute s'il la dépasse ; une estimation posée sur la borne haute donne un second point en dessous, jamais sous la borne basse ; un point hors des bornes donne l'erreur BAD GUESS | `719Eh`, `7881h`, `781Fh` |
| évaluation | la fonction est calculée sous un filet d'erreur : une erreur de numéro 1 à 5 (OVERFLOW à INCREMENT) ou un résultat qui n'est pas un réel marquent seulement le point comme sans valeur ; les autres erreurs, BREAK compris, arrêtent le solveur | `76FFh`, `773Dh` |
| changement de signe | les signes des deux valeurs sont comparés par leur bit 7. Tant qu'ils sont égaux, le point suivant s'éloigne du moins bon des deux premiers points, du côté où \|f\| décroît, en doublant chaque fois la distance (`73E3h` à `73EFh`) ; cette première série continue tant que \|f\| décroît, sans limite de nombre, et s'arrête sur un point hors des bornes ou sans valeur. Viennent ensuite au plus sept séries de balayage, décrites sous le tableau | `769Bh`, `73DFh` |
| resserrement | le solveur garde le meilleur point b, celui où \|f\| est le plus petit, l'autre extrémité c et le point précédent a (`7835h`). Une fois le changement de signe trouvé, b et c deviennent les bornes (`7510h` à `751Eh`). Le pas de la sécante, p / q avec p = (b - a) × f(b) et q = f(a) - f(b) (`7546h` à `756Fh`), est gardé s'il mène en deçà du milieu de b et c ; sinon le nouveau point est ce milieu (`75E5h`, `75ECh`). Un pas plus court que la tolérance est porté à la tolérance, vers le milieu (`75A3h` à `75BEh`). Tous les quatre pas, la demi-largeur m = (c - b) / 2 doit avoir été divisée au moins par 8 depuis le contrôle précédent ; sinon le milieu est imposé (`757Ch` à `75A0h`) | `75FEh`, `75F3h`, `7587h` |
| arrêt | le resserrement s'arrête quand f(b) est nul ou quand \|m\| ne dépasse plus la tolérance, 10^-13 fois \|b\|, ou 10^-999 si b est nul (`7521h`, `752Ah`, `77E8h`) ; au-delà de 499 pas (`01F3h`), l'erreur ITERATIONS | `7612h`, `753Dh` |

Quand |f| cesse de décroître sans que le signe change, le solveur balaie. Il découpe en dix pas égaux l'intervalle qui va du point essayé juste avant le meilleur jusqu'au dernier point essayé, puis calcule les neuf points intérieurs dans l'ordre, sans s'arrêter quand |f| s'améliore (`743Bh` à `745Fh`). Chaque série suivante suit la même règle : l'intervalle part du point qui précède le meilleur, ou du début de l'intervalle précédent si le meilleur est le premier point de la série, et finit au dernier point de la série. Le compteur `0A07h` posé en `73DFh` tient les deux décomptes : 10 dans son octet haut pour les points d'une série, 7 dans son octet bas pour les séries (`7455h`, `73F9h`). Un changement de signe arrête tout et lance le resserrement (`747Bh`) ; un point hors des bornes ou sans valeur termine la série en cours (`73F8h`).

Après les sept séries de balayage, le solveur calcule encore la fonction à la borne haute, puis, si besoin, à la borne basse (`748Bh` à `74ABh`, routine `7858h`). Une borne où la fonction a une valeur de signe opposé à celle du meilleur point devient l'autre extrémité, et la suite se déroule comme si le changement de signe avait été trouvé.

Pour (x - 3)² + 1, qui n'a pas de racine, depuis 0 : 28 points doublent la distance, de 0 à 6,7108864. Sept séries de neuf points balaient ensuite autour de 3, la première de 2,18103808 à 6,20756992 par pas de 0,503316480, la dernière de 2,892396904 à 4,556735654. Les bornes 10^99 et -10^99 sont essayées, puis le resserrement descend vers le minimum, en x = 2,9999999, où l'erreur NO SIGN CHNG est levée après 150 évaluations.

Sans changement de signe, le resserrement a lieu quand même : la borne du côté du pas remplace le milieu dans le choix entre sécante et milieu (`75CBh`), et les points descendent vers le plus petit |f|. À l'arrêt, la variable reçoit b (`7673h`), puis l'erreur NO SIGN CHNG est levée si les deux valeurs gardées ont le même signe. L'erreur part de `762Dh`, que rejoignent trois chemins (`73B2h`, `7662h`, `7679h`).

Au début du resserrement, le solveur garde la plus grande des deux valeurs absolues |f(b)| et |f(c)| (`74D4h`). À l'arrêt, si |f| au point trouvé la dépasse, le changement de signe vient d'un pôle et non d'une racine : le solveur lève SINGULARITY (26) (`767Bh` à `7686h`). C'est la seule erreur du système qui n'a pas d'entrée dans la page 0 ([chapitre 24](24_contextes_erreurs_et_nombres.md)) : le solveur charge directement `9Ah`.

Quelques essais du solveur, avec les bornes par défaut :

| Équation et estimation | Résultat | Évaluations |
|---|---|---|
| x² - 2 = 0, depuis 1 | 1,4142135623731 | 29 |
| cos x - x = 0, depuis 0 | 0,73908513321516 | 31 |
| x³ - 2x - 5 = 0, depuis 2 | 2,0945514815423 | 26 |
| e^x - 10 = 0, depuis 0 | 2,302585092994 | 35 |
| (x - 1)³ = 0, depuis 3 | 1 | 116 |
| x² + 1 = 0, depuis 1 | NO SIGN CHNG, avec x = -7,8E-8 | 179 |
| 1 / (x - 1) = 0, depuis 0,5 | SINGULARITY, avec x = 1,0000000000001 | 871 |

La recherche du changement de signe coûte le plus : pour x² - 2, 24 des 29 évaluations la précèdent, de 1,0000001 à 1,4194304, et la sécante finit en cinq. La racine triple de (x - 1)³ ralentit la sécante, et le milieu imposé tous les quatre pas revient souvent.

Les constantes 1,0000000000000 × 10^-7 (`7768h`), 1,0000000000000 × 10^-13 (`775Eh`) et 1,0000000000000 × 10^-99 (`774Ah`) servent au second point de départ, au critère d'arrêt et à une garde contre une valeur trop petite (`76C9h`). La constante 5,0000000000000 × 10^-14, rangée en `7754h` entre les deux dernières, n'est lue par aucune instruction de la ROM.

### Les variables de l'équation

Quand une équation est validée sur l'écran « eqn: », le solveur dresse la liste de ses inconnues avant tout calcul. L'écran appelle `0C:5AFCh`, qui mène par le relais `31E2h` à la fonction 13h de la page 03h (`03:59AFh`). Celle-ci retrouve l'équation nommée dans OP1 (erreur UNDEFINED si elle manque) et la parcourt jeton par jeton avec la fonction 14h (`03:792Ah`). Les données écrites en clair sont sautées comme à l'exécution d'un programme, et chaque nom de variable rencontré est cherché dans la table des symboles :

| Cas | Traitement | Adresses |
|---|---|---|
| variable absente | créée comme réel, sans valeur affichée ; un nom absent introduit par le jeton `3Bh` donne UNDEFINED | `03:7A55h`, `03:7A60h` |
| autre variable déjà définie : réel, complexe, vecteur, liste, matrice ou chaîne | marquée par le bit 7 de son entrée, une seule fois, et son entrée descend au bas de la table, là où arrivent les variables créées | `03:79ECh`, `03:7B35h` |
| équation (type `0Ah`, test `174Ch`) | marquée par le bit 6, puis parcourue à son tour : ses propres variables entrent dans la liste. La marque évite de parcourir deux fois la même équation | `03:79CDh`, `03:5A13h` |
| constante (types `08h` et `09h`) | ignorée | `03:79B4h` |
| types `0Dh` à `12h`, dont le programme (`12h`) | erreur DATA TYPE | `03:79C2h` |

Un signe `=` placé hors de toute parenthèse, au premier niveau, met 1 en `C0C0h`. Avec `A+B=C` et `A` valant 5, l'écran montre ensuite `A=5`, puis `B=` et `C=` vides, et la ligne des bornes. Les variables y sont dans l'ordre où l'équation les cite.

## Valeurs propres : la méthode QR

`eigVl` (jeton `D1h`, `02:5F24h`), `eigVc` (`D2h`, `02:5E8Eh`) et les fonctions `e^`, `sin` et `cos` appliquées à une matrice réelle (type `06h`, `02:5909h` puis `02:5E94h`) passent toutes par le relais `37F4h`, qui mène à `05:4F3Ch`. Le bit 1 de `(IY+0)`, mis par `eigVl` seul, dit que seules les valeurs propres sont demandées. La routine suit les méthodes de la bibliothèque EISPACK, adaptées aux nombres décimaux de la calculatrice :

| Étape | Déroulement | Adresses |
|---|---|---|
| équilibrage | les lignes et colonnes dont les termes hors de la diagonale sont nuls sont rangées à part, puis chaque ligne et sa colonne sont mises à l'échelle par des puissances de 10. Le changement d'échelle se fait sur l'exposant, sans arrondi : 10 par 10 sur un nombre, 100 par 100 sur l'autre. Il n'est gardé que si la somme des deux normes descend sous 0,95 fois sa valeur (`64F2h`) | `4F68h`, `5033h`, `507Fh` |
| forme de Hessenberg | élimination colonne par colonne avec choix du plus grand pivot et échange des lignes et colonnes | `5175h` |
| itérations QR | à double décalage ; toutes les 10 itérations, un décalage exceptionnel calculé à partir d'une somme s de deux termes : 0,75 s (`64FCh`) et -0,4375 s² (`6506h`). Le compteur (`C0B9h`) repart alors de 0 : le test de la valeur 20, présent dans la routine comme dans EISPACK, n'aboutit jamais | `55E6h`, `5357h`, `5381h` |
| limite | 30 itérations par ligne de la matrice en tout (3 × n, multiplié par 10 en `0FBDh`) ; au-delà, l'erreur ITERATIONS | `55F1h`, `534Dh` |

Une paire de valeurs complexes conjuguées se calcule par une racine carrée à la fin des itérations (`579Bh`). Pour [[0,1][1,0]], les composantes de chaque vecteur propre ont le même module, 0,5 au carré : `eigVc` rend la première positive dans les deux colonnes, soit (0,707106781187 ; 0,707106781187) et (0,707106781187 ; -0,707106781187). Pour `e^`, `sin` et `cos`, la page 02h applique la fonction à chaque valeur propre (`_ETOX` ou `39AAh`, `02:7DD0h`), puis reconstruit la matrice à partir des vecteurs propres (`02:7D47h`).

## Vecteurs propres

Avec `eigVc`, le bit 1 de `(IY+0)` reste à 0 et la routine fait plus de travail. Le test de ce bit revient à de nombreux endroits (`6548h`) : à chaque fois, la partie propre aux vecteurs est sautée quand seules les valeurs sont demandées. Les étapes ajoutées suivent celles des routines `eltran`, `hqr2` et `balbak` d'EISPACK :

| Étape | Déroulement | Adresses |
|---|---|---|
| matrice de passage | une matrice n × n part de l'identité (`5483h`, remplie par `02:73E8h`, la routine de `ident`), puis reçoit les multiplicateurs et les échanges de lignes de la réduction à la forme de Hessenberg | `5223h` |
| itérations QR | les transformations de chaque pas portent aussi sur la matrice de passage | `55CFh`, `5810h` à `5889h` |
| substitution arrière | une fois la matrice triangulaire par blocs, les vecteurs de cette forme réduite se calculent de la dernière colonne vers la première, réels (`5AE2h`) ou complexes pour une paire de valeurs conjuguées (`58DEh`). L'étape est sautée si la norme de la matrice est nulle (`58AEh`) | `58A8h` à `5BDDh` |
| retour à la matrice de départ | les vecteurs des lignes rangées à part pendant l'équilibrage sont recopiés, les autres multipliés par la matrice de passage ; la mise à l'échelle par puissances de 10 et les échanges de l'équilibrage sont ensuite défaits | `5BE0h` à `5C41h`, `5C58h` à `5CC9h` |
| normalisation | chaque colonne est divisée par sa longueur, la racine de la somme des carrés des modules de ses composantes (`02:40C2h` puis `_SQROOT` en `5D26h`). Elle est aussi multipliée par le nombre de module 1 qui rend réelle et positive sa composante de plus grand module, repérée pendant la somme (`5D06h`) ; la comparaison ne retient une composante que si son module est strictement plus grand, si bien qu'à égalité c'est la première en partant du haut de la colonne qui l'emporte | `5CDBh` à `5D8Ch` |

Les vecteurs sont les colonnes de la matrice rendue, chacune de longueur 1. Avec la matrice [[4,1][2,3]], de valeurs propres 5 et 2, `eigVc` rend [[0,70710678118655 -0,44721359549999][0,70710678118655 0,89442719099991]] : dans la seconde colonne, la plus grande composante en valeur absolue est la seconde, et c'est elle qui est positive, pas la première. Les deux derniers chiffres s'écartent de la valeur exacte 2/√5 = 0,894427190999916 : ils portent l'arrondi des étapes précédentes. Avec [[0,-1][1,0]], de valeurs propres i et -i, les colonnes sont (0,70710678118655, -0,70710678118655 i) et (0,70710678118655, 0,70710678118655 i).

## Les autres nombres de la page 05h

Les routines `4421h`, `4427h` et `46D2h` calculent les courbes du mode des équations différentielles, par la méthode d'Euler ou par la méthode de Runge-Kutta de Bogacki et Shampine ([chapitre 30](30_graphique.md)). Le code graphique de la page 04h les appelle (`7A59h` à `7A75h`) sous un filet d'erreur qui absorbe l'interruption par la touche ON (erreur 6, BREAK) et relève toute autre erreur (`04:7A7Ch`). Elles chargent 6,9444444444444 × 10^-2 (5/72), 8,3333333333333 × 10^-2 (1/12) et 1,2500000000000 × 10^-1 (1/8), trois des coefficients de l'estimation de l'erreur de la méthode ; 2,0000000000000 × 10^-1 et 5,0000000000000 × 10^-5, qui multiplient |tMax - tMin| pour borner le pas ; 9,0000000000000 × 10^-1, le facteur de prudence du calcul du pas suivant ; et 1,0000000000000 × 10^-13, ajouté avant de prendre la partie entière du nombre d'intervalles avec `Euler`. La constante 0,75 (`64FCh`) donne l'instant de la troisième pente (`477Ch`).

## Les fonctions de la page 0Ah

Le même suivi depuis la page 02h rattache plusieurs fonctions à une routine de la page 0Ah :

| Fonction | Routine | Fonction | Routine |
|---|---|---|---|
| `!` (factorielle) | `549Dh` | `not` | `6D8Bh` |
| `and`, `or`, `xor` | `6D5Eh` | `rotR`, `rotL` | `6DB8h`, `6E13h` |
| `shftR`, `shftL` | `6DBCh`, `6E17h` | `►Pol` | `5002h` |
| `^` | `_YTOX` (`5057h`) | `ˣ√` | `5048h` |

Les fonctions trigonométriques, logarithmes et exponentielles appellent les routines publiées de la même page (`_SIN`, `_LNX`, `_ETOX`...), décrites au [chapitre 29](29_fonctions_mathematiques.md). `randM` appelle `_RANDOM`, et `pEval` passe par `06:5258h`.

---
[Sommaire](README.md) | [Précédent](33_statistiques.md) | [Suivant](35_calcul_selon_les_types.md)
