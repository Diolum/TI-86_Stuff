# 29. Fonctions mathématiques : constantes et tables

[Sommaire](README.md) | [Précédent](28_conversions_d_unites.md) | [Suivant](30_graphique.md)

Les fonctions mathématiques de la TI-86 sont en page 0Ah. Texas Instruments en publie les noms : `_LNX`, `_LOGX`, `_ETOX`, `_TENX`, `_SIN`, `_COS`, `_TAN`, leurs réciproques et les fonctions hyperboliques. Elles calculent en décimal, sur les nombres de 10 octets décrits au [chapitre 24](24_contextes_erreurs_et_nombres.md), et s'appuient sur quelques constantes et trois tables.

## Les constantes numérotées

La routine `14FDh` de la page 0 place dans OP2 une constante choisie par son numéro dans A. Elle met à zéro le premier octet d'OP2, puis copie dix octets de la table `1510h` : l'exposant sur deux octets, puis 16 chiffres BCD.

| Numéro | Adresse | Valeur | Constante |
|---|---|---|---|
| 0 | `1510h` | 5,729577951308232 × 10^1 | 180/π |
| 1 | `151Ah` | 1,570796326794897 × 10^0 | π/2 |
| 2 | `1524h` | 7,853981633974483 × 10^-1 | π/4 |
| 3 | `152Eh` | 4,342944819032518 × 10^-1 | log(e) |
| 4 | `1538h` | 3,141592653589800 × 10^0 | π |
| 5 | `1542h` | 1,745329251994330 × 10^-2 | π/180 |
| 6 | `154Ch` | 2,302585092994046 × 10^0 | ln(10) |

La routine `40EDh` de la page 0Ah multiplie OP1 par la constante dont le numéro est dans A. Elle sert aux conversions d'angles et de bases :

- `40E8h` multiplie par π/180, des degrés vers les radians ; `40ECh` par 180/π, dans l'autre sens ;
- `_ETOX` (`46ECh`) multiplie l'argument par log(e), puis rejoint `_TENX` : e^x est calculé comme 10^(x log e) ;
- pour les logarithmes, le numéro 6 (ln 10) et le numéro 3 (log e) font passer d'une base à l'autre (`4641h`, `455Eh`).

Juste après, en `1556h`, quatre mantisses de 14 chiffres sans exposant donnent 2π, π, π/4 et π/2. Le code de la page 0Ah les lit pour ramener un angle dans un tour (`486Eh`, `48ACh`, `48EFh`, `4942h`) ; en degrés, la valeur 360 est écrite directement dans OP3 (`487Dh`).

## Logarithmes et puissances de dix

La table `4663h` de la page 0Ah contient seize valeurs de 16 chiffres décimaux, rangées comme des fractions : log(2), puis log(1 + 10^-k) pour k de 1 à 15.

| Adresse | Valeur |
|---|---|
| `4663h` | log(2) = 0,3010299956639812 |
| `466Bh` | log(1 + 10^-1) = 0,0413926851582250 |
| `4673h` | log(1 + 10^-2) = 0,0043213737826426 |
| `467Bh` | log(1 + 10^-3) = 0,0004340774793186 |
| `4683h` | log(1 + 10^-4) = 0,0000434272768627 |
| `468Bh` | log(1 + 10^-5) = 0,0000043429231045 |
| `4693h` | log(1 + 10^-6) = 0,0000004342942648 |
| `469Bh` | log(1 + 10^-7) = 0,0000000434294460 |
| `46A3h` | log(1 + 10^-8) = 0,0000000043429448 |
| `46ABh` | log(1 + 10^-9) = 0,0000000004342945 |
| `46B3h` | log(1 + 10^-10) = 0,0000000000434294 |
| `46BBh` | log(1 + 10^-11) = 0,0000000000043429 |
| `46C3h` | log(1 + 10^-12) = 0,0000000000004343 |
| `46CBh` | log(1 + 10^-13) = 0,0000000000000434 |
| `46D3h` | log(1 + 10^-14) = 0,0000000000000043 |
| `46DBh` | log(1 + 10^-15) = 0,0000000000000004 |

Ces valeurs servent au calcul chiffre par chiffre du logarithme décimal (`0A:456Dh` à `45E9h`). La mantisse x du nombre, entre 1 et 10, est multipliée par 2, puis par 1,1, par 1,01, et ainsi de suite jusqu'à 1 + 10^-8, chaque facteur autant de fois que possible sans atteindre 10. Une multiplication par 1 + 10^-k ne coûte qu'un décalage de k chiffres et une addition (`12C4h`, `1351h`) ; celle qui dépasse 10 est défaite par la soustraction du même décalage (`13C6h`). Chaque multiplication gardée ajoute la valeur de son facteur, lue dans la table (`5147h`), à une somme S. Après le niveau de 10^-8, le complément 10 - x est formé chiffre à chiffre (`13E4h`), et ses chiffres de rang plus faible ajoutent chacun autant de fois la valeur de leur rang (`45A9h` à `45D9h`). Le produit des facteurs employés vaut alors 10/x, et log x = 1 - S. Pour 3, le calcul double une fois (6), multiplie cinq fois par 1,1 (9,66306), trois fois par 1,01 (9,9558603810), et ainsi de suite ; S atteint 0,522878745280, et log 3 = 0,477121254720. La puissance de dix fait le chemin inverse par pseudo-multiplication. Les routines `5146h` et `514Ah` copient l'une de ces valeurs dans la mantisse d'OP4 ou d'OP2 ; la première est appelée par le logarithme (`45B1h`, `45CAh`), la seconde par la puissance de dix (`47ADh`).

Le calcul principal donne le logarithme décimal. Pour `_LNX`, qui reçoit 2 dans C, le résultat est multiplié par ln(10) (`4641h`). Une autre branche, qui se termine en `455Ah`, rend directement le logarithme népérien et le multiplie par log(e) quand c'est `_LOGX` qui est demandé (C = 0). Cette seconde branche sert quand x est proche de 1 : la routine calcule x - 1 et la prend si son exposant est inférieur à -1, ou s'il vaut -1 et que x - 1 est positif (`0A:451Bh` à `4531h`), c'est-à-dire pour 0,9 < x < 2. Elle calcule alors ln x = 2 atanh((x - 1)/(x + 1)) : x - 1 et x + 1, leur quotient (`0A:453Eh`), puis l'argument tangente hyperbolique par le calcul commun des rotations (`0A:4DC2h` avec `80h`) et le doublement (`1761h`). Pour ln 1,5, le quotient vaut 0,2, son argument tangente hyperbolique 0,202732554054, et le double 0,405465108108. Un argument négatif donne l'erreur 4, « DOMAIN », sauf pour `_LNXP`, qui passe au calcul en complexes (`3A52h`).

## Fonctions trigonométriques et hyperboliques

Les entrées `_SIN`, `_COS` et `_TAN` (`483Dh` à `4845h`) rangent dans le premier octet d'OP4 (`C0AAh`) le code de la fonction demandée : 1, 2 ou 4. Le bit 7 y est ajouté quand le bit 2 de `(IY+0)` (`trigdeg`) est à zéro, c'est-à-dire en radians. Un argument trop grand donne l'erreur 4, « DOMAIN » (`4864h`). En degrés, la réduction se fait sur 360 et l'argument est multiplié par π/180 (`4972h`).

Les entrées `_SINH`, `_COSH` et `_TANH` (`4C32h` à `4C2Ah`) rangent de même 1, 2 ou 4, puis entrent dans le calcul commun en `4989h` avec `80h` dans A. Cette valeur est rangée dans le premier octet d'OP5 (`C0B5h`) : son bit 7 choisit, dans les deux tables qui suivent, la valeur hyperbolique plutôt que la valeur circulaire.

La table `4B26h` donne, par paires, atan(10^-k) et atanh(10^-k) pour k de 1 à 8. Chaque valeur est rangée sur 16 chiffres, multipliée par 10^(k-1).

| k | atan(10^-k), adresse | atanh(10^-k), adresse |
|---|---|---|
| 1 | 0996686524911620 (`4B26h`) | 1003353477310756 (`4B2Eh`) |
| 2 | 0999966668666524 (`4B36h`) | 1000033335333476 (`4B3Eh`) |
| 3 | 0999999666666867 (`4B46h`) | 1000000333333533 (`4B4Eh`) |
| 4 | 0999999996666667 (`4B56h`) | 1000000003333333 (`4B5Eh`) |
| 5 | 0999999999966667 (`4B66h`) | 1000000000033333 (`4B6Eh`) |
| 6 | 0999999999999667 (`4B76h`) | 1000000000000333 (`4B7Eh`) |
| 7 | 0999999999999997 (`4B86h`) | 1000000000000003 (`4B8Eh`) |
| 8 | 1000000000000000 (`4B96h`) | 1000000000000000 (`4B9Eh`) |

Ces valeurs servent à décomposer un angle en une somme d'angles dont la tangente est 10^-k. À chaque pas, le point est tourné d'un de ces angles, ce qui demande seulement un décalage décimal et une addition. Un tel pas allonge le vecteur d'un facteur racine de (1 + 10^-2k) pour une rotation circulaire, racine de (1 - 10^-2k) pour une rotation hyperbolique.

La table `4BA6h` donne, par paires également, les produits des (1 + 10^-2j)^-5 et des (1 - 10^-2j)^-5 pour j allant de k à l'infini, pour k de 1 à 8. Leur valeur a été contrôlée par calcul sur les seize entrées. La routine `5153h` en copie une dans la mantisse d'OP2 après la boucle des rotations (`49EAh`), avec dans B l'octet `C0B6h`.

| k | circulaire | hyperbolique |
|---|---|---|
| 1 | 9509852944837202 (`4BA6h`) | 1052066951895592 (`4BAEh`) |
| 2 | 9994951019996980 (`4BB6h`) | 1000505203081330 (`4BBEh`) |
| 3 | 9999949495102035 (`4BC6h`) | 1000005050520305 (`4BCEh`) |
| 4 | 9999999494949510 (`4BD6h`) | 1000000050505052 (`4BDEh`) |
| 5 | 9999999994949495 (`4BE6h`) | 1000000000505051 (`4BEEh`) |
| 6 | 9999999999949495 (`4BF6h`) | 1000000000005051 (`4BFEh`) |
| 7 | 9999999999999495 (`4C06h`) | 1000000000000051 (`4C0Eh`) |
| 8 | 9999999999999995 (`4C16h`) | 1000000000000001 (`4C1Eh`) |

Dans `515Fh` et `5153h`, le choix entre les deux colonnes se fait par le bit 7 de `C0B5h` (`14CEh`) : la valeur hyperbolique est à 8 octets de la valeur circulaire.

### Pourquoi l'exposant 5

Le calcul commun (`4989h`) se déroule en trois temps, sur les niveaux k de 1 à 8.

1. L'angle est décomposé : à chaque niveau, il est réduit par des soustractions et des additions répétées de atan(10^-k), ou de atanh(10^-k), et un compte est rangé pour le niveau, de `C0B7h` à `C0BEh` (`49DAh`).
2. La constante de la table `4BA6h` est chargée (`49EAh`), puis allongée, pour chaque niveau, par D multiplications par 1 + 10^-2k, ou 1 - 10^-2k en hyperbolique, avec D = (11 - compte) / 2 arrondi vers le bas (`49FCh` à `4A28h`).
3. Le point est tourné R fois de l'angle du niveau (`4A7Eh`), R étant le compte arrondi au nombre pair inférieur (`4A73h`).

La décomposition suit une règle simple (`49B2h` à `49D5h`). Au niveau k, l'angle restant reçoit des pas de atan(10^-k) dans le sens qui le rapproche de zéro, jusqu'au pas qui le fait changer de signe, compris. Si le nombre de pas est pair, le niveau s'arrête là ; s'il est impair, un pas est refait dans l'autre sens. Le nombre net de pas du niveau est donc toujours pair : c'est R. Le compte rangé vaut le nombre de pas qui n'ont pas changé le signe, plus 1, si bien que R est le compte arrondi au nombre pair inférieur. Pour `sin 1`, l'angle décomposé est π/2 - 1 = 0,5707963267949 : six pas de atan(0,1) le rendent négatif (-0,0272155882), et le niveau s'arrête avec un compte de 6. Au niveau 2, trois pas positifs l'amènent à 0,0027834119, puis un pas en arrière à -0,0072162548 : le compte vaut 3 et R vaut 2.

Une rotation d'angle atan(10^-k) allonge le vecteur de √(1 + 10^-2k), et une multiplication par 1 + 10^-2k vaut une rotation suivie de la rotation inverse. Comme 2D + R vaut toujours 10, chaque niveau allonge le vecteur de (1 + 10^-2k)^5, quel que soit l'angle. L'allongement total ne dépend donc pas de l'angle, et la table en donne l'inverse, qui sert de point de départ. Au dernier niveau, le compte peut rester impair : le facteur 1 + 10^-16 ne change plus rien aux 14 chiffres.

Pour `sin 1`, les comptes valent 6, 3, 8, 8, 2, 4, 3 et 6. Les niveaux font alors 6, 2, 8, 8, 2, 4, 2 et 6 rotations, et 2, 4, 1, 1, 4, 3, 4 et 2 multiplications. Des niveaux 5 à 8, où 10^-2k ne touche plus que les derniers chiffres, les multiplications se font par une addition directe (`4A18h`) au lieu d'une boucle complète : 12 passages en `4A08h` couvrent les 21 multiplications.

## Fonctions réciproques

Les arcs circulaires reviennent tous à un arc tangente à deux arguments, `0A:4D62h`, qui prend un numérateur dans OP1 et un dénominateur dans OP2 :

| Fonction | Ramenée à | Entrée |
|---|---|---|
| `tan⁻¹` x | arc tangente de x sur 1 | `_ATAN`, `0A:4CF8h` |
| `sin⁻¹` x | arc tangente de x sur √((1+x)(1-x)) | `_ASIN`, `0A:4D00h` |
| `cos⁻¹` x | arc tangente de √((1+x)(1-x)) sur x | `_ACOS`, `0A:4CE3h` |
| `►Pol` | arc tangente de y sur x, après le module | `0A:5002h` |

La racine est prise sur le produit (1+x)(1-x) (`0A:403Ch`, `0A:401Fh`, `0A:40F0h`), et non sur 1 - x² : quand x est proche de 1, la différence 1 - x² perdrait la plupart de ses chiffres significatifs, alors que le produit les garde. La routine à deux arguments note dans D le signe de chacun (`0A:4D67h`, `0A:4D70h`) et lequel des deux est le plus grand en valeur absolue (`0A:4D86h`), divise le plus petit par le plus grand, puis décompose ce rapport sur les angles de la table `4B26h` : c'est la pseudo-division, le même mécanisme que les rotations de `sin` et `cos` pris à rebours (`0A:4E16h`). Les angles retenus sont additionnés, et les notes de D replacent le résultat dans le bon quadrant.

Hors de [-1, 1], `sin⁻¹` et `cos⁻¹` ne lèvent pas d'erreur sur l'écran de calcul : `0A:5020h` repère le dépassement, et le calcul passe par la version complexe (`3A4Ch`, `3A46h`). `sin⁻¹ 2` donne ainsi (1.57079632679, -1.31695789692) et `cos⁻¹ 2` donne (0, 1.31695789692). L'entrée réelle seule de `cos⁻¹` (`_ACOS`) lève l'erreur DOMAIN dans ce cas (`0A:4CE6h`).

Les réciproques hyperboliques combinent les mêmes outils avec le logarithme :

- `tanh⁻¹` x (`_ATANH`, `0A:4F29h`) : sous 0,7 en valeur absolue, la pseudo-division hyperbolique, avec la table des atanh(10^-k) ; de 0,7 à 1, la moitié du logarithme de (1+x)/(1-x) (`0A:4F3Ah`, `0A:4F5Bh`), plus précise près de 1. Pour x = 1 ou -1, l'erreur DOMAIN (`0A:4F84h`) ; au-delà, le calcul passe par la version complexe (`3A5Eh`).
- `sinh⁻¹` x (`_ASINH`, `0A:4F79h`) : le signe est mis de côté. Pour |x| inférieur à 1, la racine de x² + 1 sert de dénominateur à la pseudo-division hyperbolique ; sinon le résultat est le logarithme de |x| + √(x² + 1). À partir de 10^16, x² + 1 ne se distingue plus de x², et la routine prend directement le logarithme de 2|x| (`0A:4FA0h`).
- `cosh⁻¹` x (`_ACOSH`, `0A:4F87h`) : x doit valoir au moins 1, sinon la version complexe prend le relais (`3A40h`). Le résultat est le logarithme de x + √((x+1)(x-1)), avec le même produit que pour `sin⁻¹`, et la même simplification à partir de 10^16.

## La puissance y^x

`_YTOX` (`0A:5057h`) traite d'abord les cas particuliers. Une base nulle donne 0 si l'exposant est positif, et l'erreur DOMAIN sinon : 0^0 et 0^-1 sont refusés (`0A:5062h` à `0A:5070h`). Pour toute autre base, un exposant nul donne 1 (`0A:5076h`).

Une base négative demande plus de soin. L'exposant, ou son inverse s'il est inférieur à 1 en valeur absolue (`0A:5095h`), passe par la routine de `►Frac` (`37CAh`, vers `02:6D06h`), qui le met sous la forme d'une fraction. Si le dénominateur est impair, la puissance est réelle, et son signe dépend de la parité du numérateur (`0A:50ADh`, `0A:50C9h`). Sinon, le calcul passe par la version complexe (`3A64h`).

| Calcul | Résultat |
|---|---|
| (-8)^(1/3) | -2 |
| (-8)^(2/3) | 4 |
| (-8)^0,2 | -1.51571656651 |
| (-32)^0,2 | -2 |
| (-2)^3 | -8 |
| (-8)^(1/4) | (1.189207115, 1.189207115) |
| (-8)^(1/6) | (1.22474487139, .707106781187) |
| 0^2 | 0 |
| 0^0, 0^-1 | erreur DOMAIN |

Le signe une fois réglé, la base est rendue positive (`0A:50E4h`) et le calcul choisit sa méthode d'après l'exposant (`0A:50F8h` à `510Eh`). Un exposant entier de 1 à 99 est traité par multiplications successives : le nombre lui-même, lu en décimal codé binaire dans la mantisse, sert de compteur, et la base est multipliée n - 1 fois (`0A:511Dh` à `5122h`, l'instruction `DAA` corrigeant le décompte en décimal). Tout autre exposant, négatif, non entier ou au moins égal à 100, passe par le logarithme et l'exponentielle (`0A:5126h` à `513Eh`). 2^10 demande ainsi 9 multiplications et 2^99 en demande 98, tandis que 2^100 et 2^2,5 prennent l'autre chemin.

Les arrondis des produits s'accumulent : 2^99 donne 6,3382530011412 × 10^29, alors que la valeur exacte arrondie à 14 chiffres est 6,3382530011411 × 10^29. Sur les 12 chiffres affichés, l'écart ne se voit pas.

---
[Sommaire](README.md) | [Précédent](28_conversions_d_unites.md) | [Suivant](30_graphique.md)
