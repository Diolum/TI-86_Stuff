# 33. Statistiques

[Sommaire](README.md) | [Précédent](32_affichage_du_texte.md) | [Suivant](34_calcul_numerique.md)

Les commandes de statistiques (`OneVar`, `TwoVar`, `LinR` et les autres régressions) lisent des listes, calculent, puis rangent leurs résultats dans un bloc fixe de la RAM. Les variables de résultat que l'on rappelle ensuite (`x̄`, `Σx`, `a`, `corr`...) ne sont pas des variables ordinaires : ce sont des cases de ce bloc.

## Les commandes

Chaque commande a sa routine en page 03h (`44DEh` à `450Fh` pour les régressions, `45D5h` pour `OneVar`). Elle vide d'abord trois cases de 10 octets, `C31Ch`, `C326h` et `C330h`, destinées aux noms des listes passées en argument, puis passe à la page 08h avec un numéro de modèle dans B.

| Numéro | Commande | Numéro | Commande |
|---|---|---|---|
| `00h` | `LinR` | `06h` | `P3Reg` |
| `01h` | `ExpR` | `07h` | `P4Reg` |
| `02h` | `LnR` | `09h` | `TwoVar` |
| `03h` | `PwrR` | `0Bh` | `LgstR` |
| `05h` | `P2Reg` | `0Ch` | `SinR` |

`OneVar` entre par `626Bh`, les autres par `621Dh`. Le numéro est rangé en `C414h` et choisit ensuite la suite du calcul. Pour `LgstR`, la routine place en OP4 une valeur par défaut, 64 (`6261h`) ; quand la commande reçoit au moins trois arguments, la valeur prise sur la pile des valeurs la remplace (`6235h` à `6254h`). Pour `SinR`, le nombre de tours vaut 8 par défaut (`08:628Ch`) et l'absence de période est marquée par la valeur `FFh` en tête de OP6 (`08:628Fh`). Les arguments sont lus en partant du dernier (`08:6296h` à `62F2h`) : un nombre placé après les listes est la période ; quand il y en a deux, le premier est le nombre de tours. Ainsi `SinR xStat,yStat,8,12` demande 8 tours au plus avec une période de 12, tandis que `SinR xStat,yStat,8` prend 8 pour la période. Le nombre de tours peut aussi être placé avant les listes, comme dans `SinR 8,xStat,yStat,12`. Sans liste en argument, les commandes lisent les listes intégrées `xStat`, `yStat` et `fStat` (variables `3Dh 33h` à `35h`, nom fabriqué par `04:7054h`).

## Le bloc des résultats

Les résultats occupent 32 cases de 10 octets à partir de `C415h`. La routine `08:7D41h` rend l'adresse de la case dont le rang est dans A (`C415h` + 10 × A), `7D29h` y range OP1, `7D35h` en recopie le contenu dans OP1.

| Rang | Nom | Rang | Nom | Rang | Nom | Rang | Nom |
|---|---|---|---|---|---|---|---|
| `00h` | `n` | `01h` | `x̄` | `02h` | `Σx` | `03h` | `Σx²` |
| `04h` | `Sx` | `05h` | `σx` | `06h` | `minX` | `07h` | `maxX` |
| `08h` | `minY` | `09h` | `maxY` | `0Ah` | `ȳ` | `0Bh` | `Σy` |
| `0Ch` | `Σy²` | `0Dh` | `Sy` | `0Eh` | `σy` | `0Fh` | `Σxy` |
| `10h` | `corr` | `11h` | `Med` | `12h` | `Qrtl1` | `13h` | `Qrtl3` |
| `14h` | `a` | `15h` | `b` | `16h` | `c` | `17h` | `d` |
| `18h` | `e` | `19h` | `X1` | `1Ah` | `X2` | `1Bh` | `X3` |
| `1Ch` | `Y1` | `1Dh` | `Y2` | `1Eh` | `Y3` | `1Fh` | `tolMet` |

La table qui fait le lien entre ces noms et leurs rangs est en `03:60E4h` : pour chaque nom, un octet de longueur, les caractères, puis le rang. Dans un programme, ces noms sont introduits par le jeton `3Ch`, suivi de la longueur et des caractères. La routine `03:60B2h` compare le nom aux 32 entrées et lit la case correspondante.

Les modèles `00h` à `03h` (`LinR`, `ExpR`, `LnR`, `PwrR`) rangent `a` et `b` (rangs `14h` et `15h`) en `08:6393h`. `Σxy` et `corr` sont rangés en `08:667Dh` et `08:6789h`, les coefficients `a` à `d` ensemble en `08:722Ah` à `7254h`. Le code de `08:765Ah` à `76DDh` range `σx`, `Sx`, `Σx²`, les quartiles, la médiane, `minX` et `maxX`, les résultats propres à `OneVar`.

## Résultats valides ou périmés

Le bit 6 de `(IY+29)` dit si le bloc contient des résultats à jour. Il est levé à la fin d'un calcul (`08:66F8h`). Rappeler une variable de résultat quand il est à zéro donne l'erreur 14, « UNDEFINED » (`7D3Ah`).

La routine `199Fh` de la page 0 rend les résultats périmés : elle baisse le drapeau, écrit `0Bh` dans le premier octet de chacune des 32 cases, puis supprime la liste `PRegC` et une seconde variable. `0Bh` est le seul numéro de type pour lequel la ROM n'a pas de routine de création (voir le [chapitre 27](27_variables.md)) : il marque ici une case vide. La routine `1996h` appelle `199Fh` quand les résultats sont valides et que la variable qui vient de changer est `xStat`, `yStat` ou `fStat` (comparaisons en `06:7B2Bh` à `7B35h`) : modifier une liste statistique efface les résultats qui en venaient.

## Le nombre de coefficients

Après la lecture des listes, le numéro de modèle choisit la suite (`08:633Fh`). Les modèles `00h` à `03h` se ramènent à une droite et rangent deux coefficients, `a` et `b`. Pour les régressions polynomiales `05h` à `07h`, le nombre de coefficients vaut le numéro moins 2 : 3 pour `P2Reg` (`a` à `c`), 4 pour `P3Reg`, 5 pour `P4Reg`. `LgstR` et `SinR` en calculent 4.

## Le modèle 08h : la droite médiane-médiane

Le modèle `08h` existe dans la page 08h, mais aucune commande de la ROM ne le choisit : les routines de la page 03h passent seulement les numéros `00h` à `03h`, `05h` à `07h`, `09h`, `0Bh` et `0Ch` (`03:51B7h` à `51EFh`). Son calcul commence en `08:7AF5h`, où mène le test de `08:64AFh`. C'est une droite médiane-médiane, dont le titre est `Med-MedReg` sur l'écran des résultats, et ce sont ses résultats qui occupent les rangs `19h` à `1Eh` du bloc :

1. Il faut au moins trois points, sinon l'erreur 23, « STAT », est levée (`0EEDh`).
2. Les points sont répartis en trois groupes. Pour chacun, la médiane des abscisses et celle des ordonnées donnent un point résumé : (`X1`, `Y1`) pour le premier groupe, (`X2`, `Y2`) pour le deuxième, (`X3`, `Y3`) pour le troisième (`08:7BABh` à `7BF0h`).
3. La pente est a = (Y3 - Y1) / (X3 - X1), rangée au rang `14h` (`08:7C0Dh`).
4. L'ordonnée à l'origine est b = ((Y1 + Y2 + Y3) - a × (X1 + X2 + X3)) / 3, rangée au rang `15h` (`08:7C34h`).

La règle de partage des points entre les trois groupes, qui dépend du reste de la division du nombre de points par 3, se calcule en `08:7B28h` et `08:7B6Eh` ; elle n'est pas détaillée ici.

## Les régressions par moindres carrés

Les modèles `00h` à `07h`, de `LinR` à `P4Reg`, passent par un même calcul (`08:64EDh` à `687Fh`), qui cherche un polynôme de degré 1 pour les quatre premiers et de degré 2 à 4 pour `P2Reg` à `P4Reg`. `TwoVar` emprunte le même chemin, avec un degré 1, pour ses sommes.

- `ExpR`, `LnR` et `PwrR` se ramènent à une droite en passant par le logarithme népérien : la routine `08:6ED0h` remplace x par ln x quand le bit 1 du numéro de modèle est mis (`LnR`, `PwrR`), et y par ln y quand c'est le bit 0 (`ExpR`, `PwrR`).
- Les abscisses et les ordonnées sont centrées sur leur moyenne, pondérée par les fréquences. Le calcul cumule les sommes de (x - x̄)^k et de (y - ȳ)·(x - x̄)^k, chaque terme multiplié par la fréquence du point, les puissances passant par `_YTOX` (`08:6561h` à `6675h`). Travailler sur les écarts à la moyenne évite de perdre des chiffres quand les abscisses sont grandes et proches les unes des autres.
- Pour une droite, la pente vient directement du quotient Σ(x - x̄)(y - ȳ) / Σ(x - x̄)² (`08:6726h` à `675Bh`) ; pour un polynôme, le système des équations normales est résolu par élimination (`08:675Eh`).
- `corr` n'est calculé que pour une droite : Σ(x - x̄)(y - ȳ) / √(Σ(x - x̄)² × Σ(y - ȳ)²), rangé au rang `10h` (`08:676Ah` à `6789h`).
- Les coefficients, obtenus pour les puissances de (x - x̄), sont ramenés aux puissances de x à l'aide d'une table des coefficients du binôme construite en `08:67A5h` à `67DEh`, le terme constant tenant compte de ȳ. Ils sont rangés à partir de `C4DDh`, du plus haut degré au terme constant (`08:685Bh` à `687Dh`). Pour `ExpR`, les deux coefficients passent par l'exponentielle, ce qui donne y = a·b^x ; pour `PwrR`, seul le terme constant y passe, ce qui donne y = a·x^b.

Les coefficients étant rangés du plus haut degré au terme constant, une droite laisse d'abord la pente au rang `14h` (`a`) et le terme constant au rang `15h` (`b`). Pour les modèles `00h` à `03h`, dont l'équation s'écrit y = a + bx, `08:6386h` échange les deux. Le modèle `04h`, qu'aucune commande ne choisit, suit le même calcul que `LinR` sans cet échange : `a` reste la pente et `b` le terme constant, comme le veut son équation y = ax + b.

Sur les points (1, 3), (2, 5), (3, 7), (4, 9) et (5, 12), `LinR` trouve Σ(x - x̄)² = 10, Σ(x - x̄)(y - ȳ) = 22 et Σ(y - ȳ)² = 48,8, d'où la pente 2,2 et `corr` = 22 / √488, environ 0,99589. `ExpR` travaille sur ln 3 à ln 12, centrés sur leur moyenne 1,8672183154563, et `P2Reg` donne 0,142857142857, 1,342857142857 et 1,6.

## Les itérations de LgstR et tolMet

`LgstR` ajuste les quatre paramètres du modèle y = a/(1+b·e^(cx))+d par la méthode de Levenberg-Marquardt (modèle `0Bh`, `08:6F8Ah`). Le rang `1Fh`, `tolMet`, n'est écrit que dans ce calcul : il reçoit 0 au départ (`08:6F8Dh`).

Pendant le calcul, la courbe est tenue sous une autre forme, y = m + h·tanh(k·(x - x0) + φ), où x0 est le milieu de l'intervalle des abscisses : la routine `08:7276h`, qui calcule la somme des carrés des écarts, passe par `_TANH` (`08:72A1h`). Les deux formes décrivent les mêmes courbes, avec a = 2h, b = e^(2k·x0 - 2φ), c = -2k et d = m - h. Le passage d'une forme à l'autre se fait à la fin (`08:720Eh` à `7254h`), après que h a été rendu positif en changeant au besoin le signe de h, k et φ (`08:71EEh` à `720Bh`) : `a` sort donc toujours positif.

- Le nombre maximal de tours est le premier argument facultatif de la commande, 64 par défaut (voir plus haut). Il doit être un entier positif (erreur DOMAIN, `08:6F98h`), puis il est converti en entier (`_CONVOP1`, `08:70A8h`) et comparé au compteur de tours à la fin de chacun (`08:71CAh`).
- Un premier passage sur les points laisse de côté ceux dont la fréquence est nulle, compte les autres et retient la plus petite et la plus grande abscisse (`08:6FB4h` à `7007h`). Il faut au moins quatre points, sinon l'erreur 23, « STAT », est levée (`08:7012h`).
- Les valeurs de départ viennent des deux points d'abscisses extrêmes (`08:7015h` à `7058h`) : m est la moyenne de leurs ordonnées, h la moitié de l'écart entre elles, k vaut 4 divisé par la largeur de l'intervalle des abscisses, avec le signe de cet écart, et φ vaut 0. Sur l'intervalle, k·(x - x0) va de -2 à 2, si bien que la courbe de départ passe presque d'une ordonnée extrême à l'autre (tanh 2 vaut environ 0,96).
- Le seuil d'arrêt vaut n × h² × 10⁻²⁰, n étant la somme des fréquences, qui est aussi rangée au rang `00h` (`08:7059h` à `707Eh`).
- λ vaut 0,1 avant le premier tour (`08:709Eh` à `70A4h`) et chaque tour commence par le diviser par 10 (`08:70CDh`) : le premier système est donc résolu avec λ = 0,01.
- À chaque tour, le calcul forme un système de quatre équations à quatre inconnues, rangé comme une matrice de 4 lignes et 5 colonnes (`08:70ACh`). λ est ajouté aux quatre termes de la diagonale (`08:70F2h`), puis le système est résolu par élimination (`08:7115h`) ; un pivot nul donne l'erreur SINGULAR MAT (`08:711Eh`).
- Les corrections donnent un jeu de paramètres à l'essai (`08:7121h` à `715Ah`), dont la somme des carrés des écarts, chaque point compté avec sa fréquence, est calculée (`08:7163h`). Si elle a augmenté, λ est multiplié par 10 et le système est résolu de nouveau (`08:7170h`) : la routine `1607h` ajoute 1 à l'exposant de OP1, et un dépassement donne l'erreur OVERFLOW. Sinon, la nouvelle somme est gardée et les paramètres à l'essai remplacent les anciens (`08:7179h` à `7192h`).
- Le calcul cumule ensuite, pour les quatre paramètres, le produit de la correction par le terme correspondant du second membre, tel qu'il était avant la résolution (`08:71A1h` à `71B6h`, routine `725Eh`). Ce total estime la baisse de la somme des carrés que la correction apporte. Le test de `08:71C3h` le compare au seuil : s'il ne le dépasse pas, `tolMet` passe à 1 et le calcul s'arrête (`08:71D7h`). Sinon un nouveau tour commence, à moins que le compteur ait atteint le maximum ; `tolMet` reste alors à 0.

Sur douze points pris exactement sur la courbe 5/(1+2e^(-0,5x))+1, pour x de 1 à 12, le premier tour essaie λ = 0,01, puis 0,1, puis 1 avant que la somme des carrés baisse ; huit tours suffisent ensuite pour que le total passe sous le seuil, avec `tolMet` à 1 et les coefficients 5, 2, -0,5 et 1.

## Les itérations de SinR

`SinR` ajuste le modèle y = a·sin(bx+c)+d (modèle `0Ch`, `08:68B4h`). Il lui faut au moins quatre points, sinon l'erreur 13, « DIMENSION », est levée (`08:68BCh`), et le nombre de tours doit être inférieur à 17, sinon c'est l'erreur DOMAIN (`08:68C8h` à `68D7h`). Les sinus et les cosinus sont toujours pris en radians, quel que soit le réglage `Radian` ou `Degree` : la routine `0A:4839h` appelle le calcul du sinus avec le code `81h`, dont le bit 7 choisit les radians (`0A:4847h` à `484Dh`). Le même calcul donne donc les mêmes coefficients dans les deux modes.

### Le départ

Quand une période p est donnée, b part de 2π/p (`08:6BC9h` à `6BD5h`, la constante 2π étant lue en `1556h`). Sans période, la fréquence est estimée à partir des ordonnées seules, prises dans l'ordre de la liste (`08:6909h` à `6B62h`) :

1. Les ordonnées sont centrées sur leur moyenne. Pour une sinusoïde échantillonnée à pas constant h, trois valeurs successives vérifient y(k+1) = 2·cos(bh)·y(k) - y(k-1). Le calcul cherche, par les moindres carrés sur les n - 2 triplets de valeurs successives, la relation y(k+1) = α·y(k) + β·y(k-1) + γ : huit sommes sont cumulées (`08:6958h` à `69E4h`), puis un système de trois équations à trois inconnues, rangé comme une matrice de 3 lignes et 4 colonnes, est résolu par élimination (`08:69E7h` à `6A6Ch`).
2. Il en tire cos(bh) = (α/4)·(1 - 1/β) (`08:6A7Eh` à `6AA1h`). Pour une sinusoïde exacte, β vaut -1 et la formule se réduit à α/2. Si ce cosinus atteint 1 en valeur absolue, aucune fréquence ne convient et l'erreur 3, « SINGULAR MAT », est levée (`08:6AADh`). Des points pris sur une parabole y conduisent : trois valeurs successives y vérifient y(k+1) = 2·y(k) - y(k-1) + γ, d'où un cosinus de 1. Un pivot nul dans le système donne la même erreur (`08:6AB9h`).
3. Le pas h est estimé comme la pente des abscisses par rapport à leur rang dans la liste, calculée à partir de Σx et de Σi·x (`08:6AE6h` à `6B33h`).
4. b vaut arccos(cos(bh)) / h (`08:6B37h` à `6B62h`).

Cette estimation suppose des abscisses rangées dans l'ordre et régulièrement espacées ; les tours qui suivent corrigent b à partir de la valeur trouvée. Dans les deux cas, la somme des carrés des écarts des ordonnées à leur moyenne, multipliée par 10⁻¹⁰, sert de seuil d'arrêt (`08:6AC2h` à `6AD4h` sans période, `08:6B82h` à `6BABh` avec).

### Les tours

Pendant les tours, la courbe est tenue sous la forme y = P·sin(bx) + Q·cos(bx) + d, où seul b intervient de façon non linéaire. P et Q partent de 0, d de la moyenne des ordonnées. Chaque tour parcourt tous les points pour former un système de quatre équations à quatre inconnues, rangé comme une matrice de 4 lignes et 5 colonnes (`08:6BE5h`, boucle `08:6C1Bh` à `6CDAh`), le résout par élimination (`08:6DBCh`), puis ajoute les corrections aux quatre paramètres (`08:6DD1h` à `6E0Ah`). C'est la méthode de Gauss-Newton, sans coefficient λ.

Au premier tour, P et Q étant nuls, la colonne qui correspond à b est vide et le dernier pivot vaut 0. Ce cas est admis grâce au bit 6 de `(IY+19)`, mis avant le premier tour (`08:6BE1h`) et baissé après (`08:6E52h`) : ce tour ne règle que P, Q et d, et b garde sa valeur de départ. À un tour suivant, un pivot nul arrête les itérations sans erreur, avec les paramètres du tour précédent (`08:6DC5h` à `6DCEh`).

Après la mise à jour, le calcul forme, comme pour `LgstR`, la somme des produits de chaque correction par le terme correspondant du second membre, qui estime la baisse de la somme des carrés, et la compare au seuil (`08:6E0Dh` à `6E50h`). En dessous, le calcul s'arrête. Sinon le compteur de tours, qui part du maximum, est diminué de 1 (`08:6E5Ch` à `6E62h`), et un nouveau tour commence s'il n'est pas nul. Atteindre le maximum ne donne ni erreur ni indicateur : `SinR` n'a pas d'équivalent de `tolMet`.

Sur douze points pris exactement sur 3·sin(0,5x+1)+2, pour x de 1 à 12, deux tours suffisent : le premier règle P, Q et d, le second trouve une baisse négligeable. Avec un seul tour demandé, b reste à la valeur estimée au départ.

### Le résultat

À la fin, a = √(P² + Q²) (`08:6E78h` à `6E8Bh`) et c est l'angle du point (P, Q), donné par la routine d'arc tangente à deux arguments (`08:6EABh`) : a est toujours positif et c est compris entre -π et π. Une courbe de phase 4 est ainsi rendue avec c = 4 - 2π, environ -2,28. Les quatre coefficients sont rangés aux rangs `14h` à `17h` (`08:6E8Eh` à `6EB0h`).

## L'écran des résultats

Après une commande de statistiques, le bit 4 de `(IY+29)`, levé par le calcul (`08:642Ah`), fait afficher les résultats par `06:6FB6h` ([chapitre 36](36_ecran_de_calcul.md)). L'écran se règle sur le numéro de modèle de `C414h`, sauf quand le bit 5 de `(IY+29)` est mis, ce que fait `OneVar` (`08:626Bh`) : il prend alors le numéro `0Ah` (`06:6FC7h`). Trois tables de la page 06h lui donnent, pour chaque numéro, un titre (`6E34h`), une équation (`6EF8h`) et la liste des lignes à afficher (`6E4Eh`, adresses du début et de la fin) :

| Modèle | Titre | Équation | Lignes |
|---|---|---|---|
| `00h` | `LinReg` | `y=a+bx` | équation, `a`, `b`, `corr`, `n` |
| `01h` | `ExpReg` | `y=a*b^x` | idem |
| `02h` | `LnReg` | `y=a+blnx` | idem |
| `03h` | `PwrReg` | `y=a*x^b` | idem |
| `04h` | `LinReg` | `y=ax+b` | idem |
| `05h` | `QuadraticReg` | `y=ax²+bx+c` | équation, `n`, `PRegC` |
| `06h` | `CubicReg` | `y=ax³+bx²+cx+d` | idem |
| `07h` | `QuarticReg` | `y=ax⁴+bx³+cx²+dx+e` | idem |
| `08h` | `Med-MedReg` | `y=ax+b` | équation, `a`, `b`, `corr`, `n` |
| `09h` | `2-Var Stats` | aucune | `x̄`, `Σx`, `Σx²`, `Sx`, `σx`, `n`, `ȳ`, `Σy`, `Σy²`, `Sy`, `σy`, `Σxy`, `minX`, `maxX`, `minY`, `maxY` |
| `0Ah` | `1-Var Stats` | aucune | `x̄`, `Σx`, `Σx²`, `Sx`, `σx`, `n`, `minX`, `Qrtl1`, `Med`, `Qrtl3`, `maxX` |
| `0Bh` | `LogisticReg` | `y=a/(1+be^(cx))+d` | équation, `n`, `tolMet`, `PRegC` |
| `0Ch` | `SinReg` | `y=a*sin(bx+c)+d` | équation, `PRegC` |

Une liste commence par un octet d'options, dont le bit 0 fait écrire le titre (`06:6FF5h`). Le bit 1 est mis dans les quatre listes qui contiennent `PRegC` (octet `03h`), mais aucune instruction ne le lit : la table `06:6E4Eh` n'est consultée qu'en `06:6FD8h`, et seul le bit 0 de l'octet d'options est testé ensuite. Viennent ensuite les rangs des résultats, chacun écrit sous la forme `nom=valeur`, le nom étant pris dans la table `06:6F76h` ; une case marquée `0Bh`, sans résultat, ne montre que le nom (`06:70A1h`). Le code `FDh` écrit l'équation, le code `FEh` la liste des coefficients `PRegC` (`06:702Eh`), et `FFh` termine la liste.

L'écran ne montre que les lignes qui tiennent. Il garde trois adresses dans la liste : son début (`D2BDh`), la première ligne affichée (`D2C1h`) et la fin (`D2BFh`). Quand des lignes restent cachées, une petite flèche marque le bord : le caractère `1Fh`, flèche vers le bas, en tête de la dernière ligne (`06:70D6h`), et `1Eh`, flèche vers le haut, en tête de la première ligne de résultats (`06:7122h`). Les flèches haut et bas de l'écran de calcul décalent la liste d'une ligne (`0A:5824h`, puis `06:714Eh` et `06:7177h` par les relais `2AF2h` et `2AF8h`). Chaque valeur est mise en texte sur 10 caractères au plus (`06:70A5h`) : `Σx²` pour douze valeurs de 1234,5678 à 14814,8136 s'écrit `990702474`. La liste `PRegC` passe par l'affichage ordinaire d'une liste ([chapitre 36](36_ecran_de_calcul.md)), sur sa propre ligne, et les flèches gauche et droite la font défiler quand elle déborde (`07:48B4h`, `07:48C2h`). Toute autre touche ferme l'écran des résultats (`0A:583Ch`).

Ces tables confirment le rôle des deux modèles sans commande : `08h` est la régression médiane-médiane décrite plus haut, et `04h` une régression linéaire écrite sous la forme y = ax + b au lieu de y = a + bx. Le modèle `0Ah` sert à l'affichage de `OneVar`.

---
[Sommaire](README.md) | [Précédent](32_affichage_du_texte.md) | [Suivant](34_calcul_numerique.md)
