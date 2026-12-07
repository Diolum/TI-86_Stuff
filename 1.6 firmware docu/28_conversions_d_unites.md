# 28. Conversions d'unités

[Sommaire](README.md) | [Précédent](27_variables.md) | [Suivant](29_fonctions_mathematiques.md)

Sur la calculatrice, une conversion s'écrit `5 ft►m` : la valeur, l'unité de départ, la flèche, l'unité d'arrivée. La ROM connaît 90 unités, réparties en 11 catégories. Les noms sont en page 01h, le calcul et les facteurs en page 0Ch.

## Dans un programme

La flèche est le jeton `3Eh`. Elle est suivie des deux noms d'unités, rangés comme des noms ordinaires : un jeton de `33h` à `3Ah` qui donne la longueur (code moins `32h`), puis les lettres. La valeur à convertir est le résultat de l'expression qui précède.

![Menu CONV](images/28_conv.png)

*2nd CONV puis LNGTH : les unités de longueur, chacune un article du menu.*

Quand l'interpréteur rencontre ce jeton (`58D2h`, page 03h), il passe à la routine `68B5h`, qui travaille en deux temps.

1. Elle lit les deux noms par le relais `3C2Ch`, qui mène à la routine `4D70h` de la page 01h. Chaque appel rend un code d'unité : le premier va dans H, le second dans L.
2. Elle regarde le type de la valeur placée dans OP1. Un réel est converti sur place par le relais `374Ch`. Pour une liste de réels (type `04h`), le relais `38DEh` mène à la routine `587Fh` de la page 02h, qui range les deux codes en `CE28h` et convertit les éléments un par un. Tout autre type donne l'erreur 10, « DATA TYPE » (`0EB0h`).

L'entrée système `5699h` mène au même relais `374Ch` : un programme assembleur peut donc convertir la valeur d'OP1 en donnant les deux codes dans H et L.

## Du nom au code

La table des noms occupe `6424h` à `664Dh` en page 01h. Chaque unité y tient en un enregistrement : l'octet `98h`, le nom, un octet nul, puis le code de l'unité.

La routine `4D70h` lit le jeton suivant du programme. Si ce jeton n'est pas un nom de 1 à 8 lettres, elle sort par l'erreur 7, « SYNTAX » (`0EA4h`). Sinon elle parcourt la table du début à la fin et compare le nom lettre par lettre. Les lettres de `a` à `z` sont mises en majuscules des deux côtés avant la comparaison (`4DD5h`). Quand un nom correspond, la position de lecture du programme (`CE1Bh`) avance après le nom et le code revient dans A. Quand la table est épuisée, la routine sort par la même erreur 7.

Le code tient sur un octet : le quartet haut est la catégorie, le quartet bas le rang de l'unité dans sa catégorie.

Chaque enregistrement est aussi un article de menu qui insère un texte, et `98h` en est l'octet de genre. Les onze menus de conversion, numéros `6Fh` à `79h`, pointent directement sur ces noms (voir le [chapitre 26](26_menus.md)).

## Le calcul

La routine `4000h` de la page 0Ch reçoit la valeur dans OP1, le code de départ dans H et le code d'arrivée dans L.

- Si les deux codes sont égaux, elle revient sans rien faire.
- Si les catégories diffèrent, elle sort par l'erreur 24, « CONVERSION » (`0EF1h`).
- Dans le cas général, elle multiplie OP1 par le facteur de l'unité de départ, puis divise par celui de l'unité d'arrivée. Le facteur d'une unité est sa valeur dans l'unité de base de la catégorie : 0,3048 pour le pied, dont la base est le mètre. La routine `4098h` place le facteur dans OP2 ; la multiplication et la division sont `_FPMULT` et `_FPDIV`, en page 0Ah.

### Les températures

Une température demande aussi un décalage, et la catégorie 4 suit un chemin à part. Trois constantes sont copiées de `4151h` vers OP4, OP5 et OP6 : 1,8, 273,15 et 32. La valeur est d'abord ramenée en degrés Celsius, puis portée dans l'unité d'arrivée.

| Unité | Code | Vers les degrés Celsius | Depuis les degrés Celsius |
|---|---|---|---|
| `°F` | `40h` | `(x - 32) / 1,8` | `x * 1,8 + 32` |
| `°K` | `41h` | `x - 273,15` | `x + 273,15` |
| `°R` | `42h` | `x / 1,8 - 273,15` | `(x + 273,15) * 1,8` |
| `°C` | `43h` | aucun calcul | aucun calcul |

De `°R` vers `°K`, la routine s'arrête après la division par 1,8.

## Le rangement des facteurs

Les 86 facteurs occupent peu de place parce que leurs mantisses sont mises en commun.

- En `40CBh`, onze adresses : la liste de facteurs de chaque catégorie. Celle des températures vaut `0000h`.
- Dans une liste, chaque unité tient en deux octets. Le premier est l'exposant de dix, en complément à deux. Le second donne dans son quartet haut la longueur de la mantisse en octets, de 1 à 7, et dans son quartet bas son rang dans la table des mantisses de cette longueur.
- En `40E1h`, huit adresses : la table des mantisses de chaque longueur. Les 53 mantisses sont en BCD, deux chiffres par octet, le premier chiffre étant celui des unités.

La routine `4098h` reconstitue le nombre dans OP2 : elle le met à zéro (`1231h`), écrit l'exposant en `C095h` et `C096h` (`FCh` pour un exposant positif, `FBh` pour un négatif), puis copie la mantisse à partir de `C097h`. La petite routine `407Fh` sert aux deux recherches : elle lit une adresse dans une table au rang donné par le quartet haut de A, puis y ajoute le quartet bas multiplié par B.

Une même mantisse sert à plusieurs unités : `10` pour toutes les puissances de dix, `3048` pour le pied et pour le pied par seconde, `41868` pour la calorie et la calorie par seconde. Deux mantisses de la table ne sont utilisées par aucune unité (rang 4 des longueurs 4 et 5).

## Les unités

Le facteur est la valeur de l'unité dans l'unité de base de sa catégorie, telle que la ROM la range.

### Longueur : unité de base `m`

| Code | Nom | Facteur |
|---|---|---|
| `00h` | `mm` | 0,001 |
| `01h` | `cm` | 0,01 |
| `02h` | `in` | 0,0254 |
| `03h` | `ft` | 0,3048 |
| `04h` | `yd` | 0,9144 |
| `05h` | `km` | 1000 |
| `06h` | `mile` | 1609,344 |
| `07h` | `nmile` | 1852 |
| `08h` | `lt‐yr` | 9,4605284048794 × 10^15 |
| `09h` | `mil` | 0,0000254 |
| `0Ah` | `Ang` | 1 × 10^-10 |
| `0Bh` | `fermi` | 1 × 10^-15 |
| `0Ch` | `rod` | 5,0292 |
| `0Dh` | `fath` | 1,8288 |
| `0Eh` | `m` | 1 |

### Surface : unité de base `m²`

| Code | Nom | Facteur |
|---|---|---|
| `10h` | `ft²` | 0,09290304 |
| `11h` | `mi²` | 2589988,110336 |
| `12h` | `km²` | 1000000 |
| `13h` | `in²` | 0,00064516 |
| `14h` | `cm²` | 0,0001 |
| `15h` | `yd²` | 0,83612736 |
| `16h` | `acre` | 4046,8564224 |
| `17h` | `ha` | 10000 |
| `18h` | `m²` | 1 |

### Volume : unité de base `liter`

| Code | Nom | Facteur |
|---|---|---|
| `20h` | `gal` | 3,785411784 |
| `21h` | `qt` | 0,946352946 |
| `22h` | `pt` | 0,473176473 |
| `23h` | `oz` | 0,0295735295625 |
| `24h` | `cm³` | 0,001 |
| `25h` | `in³` | 0,016387064 |
| `26h` | `ft³` | 28,316846592 |
| `27h` | `m³` | 1000 |
| `28h` | `cup` | 0,2365882365 |
| `29h` | `tsp` | 0,00492892159375 |
| `2Ah` | `tbsp` | 0,01478676478125 |
| `2Bh` | `ml` | 0,001 |
| `2Ch` | `galUK` | 4,54609 |
| `2Dh` | `ozUK` | 0,0284130625 |
| `2Eh` | `liter` | 1 |

### Temps : unité de base `sec`

| Code | Nom | Facteur |
|---|---|---|
| `30h` | `mn` | 60 |
| `31h` | `hr` | 3600 |
| `32h` | `day` | 86400 |
| `33h` | `yr` | 31556925,9747 |
| `34h` | `week` | 604800 |
| `35h` | `ms` | 0,001 |
| `36h` | `μs` | 0,000001 |
| `37h` | `ns` | 1 × 10^-9 |
| `38h` | `sec` | 1 |

### Vitesse : unité de base `m⁄s`

| Code | Nom | Facteur |
|---|---|---|
| `50h` | `ft⁄s` | 0,3048 |
| `51h` | `mi⁄hr` | 0,44704 |
| `52h` | `km⁄hr` | 0,27777777777778 |
| `53h` | `knot` | 0,51444444444444 |
| `54h` | `m⁄s` | 1 |

### Masse : unité de base `kg`

| Code | Nom | Facteur |
|---|---|---|
| `60h` | `gm` | 0,001 |
| `61h` | `lb` | 0,45359237 |
| `62h` | `amu` | 1,6605402 × 10^-27 |
| `63h` | `slug` | 14,593902937206 |
| `64h` | `ton` | 907,18474 |
| `65h` | `mton` | 1000 |
| `66h` | `kg` | 1 |

### Force : unité de base `N`

| Code | Nom | Facteur |
|---|---|---|
| `70h` | `dyne` | 0,00001 |
| `71h` | `tonf` | 8896,443230521 |
| `72h` | `kgf` | 9,80665 |
| `73h` | `lbf` | 4,4482216152605 |
| `74h` | `N` | 1 |

### Pression : unité de base `bar`

| Code | Nom | Facteur |
|---|---|---|
| `80h` | `bar` | 1 |
| `81h` | `N⁄m²` | 0,00001 |
| `82h` | `lb⁄in²` | 0,068947572931684 |
| `83h` | `mmHg` | 0,0013332236842105 |
| `84h` | `mmH₂O` | 0,0000980665 |
| `85h` | `inHg` | 0,033863881578947 |
| `86h` | `inH₂O` | 0,0024908891 |
| `87h` | `atm` | 1,01325 |

### Énergie : unité de base `J`

| Code | Nom | Facteur |
|---|---|---|
| `90h` | `cal` | 4,1868 |
| `91h` | `Btu` | 1055,05585262 |
| `92h` | `ft‐lb` | 1,3558179483314 |
| `93h` | `kw‐hr` | 3600000 |
| `94h` | `eV` | 1,60217733 × 10^-19 |
| `95h` | `erg` | 1 × 10^-7 |
| `96h` | `l‐atm` | 101,325 |
| `97h` | `J` | 1 |

### Puissance : unité de base `W`

| Code | Nom | Facteur |
|---|---|---|
| `A0h` | `W` | 1 |
| `A1h` | `ftlb⁄s` | 1,3558179483314 |
| `A2h` | `cal⁄s` | 4,1868 |
| `A3h` | `Btu⁄mn` | 17,584264210333 |
| `A4h` | `hp` | 745,69987158227 |

## La flèche dans la page 07h

Dans la page 07h, qui passe du texte aux jetons et des jetons au texte, trois parcours traitent la flèche à part (`5EE1h`, `6439h`, `66A5h`), puisqu'elle se place entre les deux noms dans le texte et avant eux dans les jetons. En `5EE1h`, pendant la conversion du texte en jetons, la flèche arrive quand le premier nom est déjà écrit : la conversion vérifie que ce nom est le dernier jeton écrit, le décale d'un octet et place `3Eh` devant lui ([chapitre 40](40_programmes_et_applications.md)). En `6439h`, la flèche compte pour un caractère dans le compte des caractères qu'un jeton donnera en texte (`63ADh`) ; ce compte, fait d'avance par `6497h` pour tous les jetons, vérifie que le trou du tampon suffira à la reconversion, et lève l'erreur MEMORY sinon. En `66A5h`, dans la conversion des jetons en texte qui prépare l'édition d'une ligne (`07:67B5h`), la flèche écrit une espace (`07:67ADh`) et lève le bit 4 de `(IY+19)`. Le nom qui suit, celui de l'unité de départ, est recopié lettre par lettre ; comme le bit est levé, le caractère `05h`, ►, est écrit juste après lui, puis le bit est baissé (`07:6656h` à `07:6661h`). Le second nom, celui de l'unité d'arrivée, est recopié sans rien ajouter. Les jetons de `5 ft►m` redeviennent ainsi le texte `5 ft►m` : la flèche, rangée avant les deux noms, s'affiche entre eux. Chaque conversion repart avec le bit baissé (`07:67B8h`).

---
[Sommaire](README.md) | [Précédent](27_variables.md) | [Suivant](29_fonctions_mathematiques.md)
