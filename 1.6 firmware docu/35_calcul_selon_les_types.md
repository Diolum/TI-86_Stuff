# 35. Calcul sur les objets : un code par paire de types

[Sommaire](README.md) | [Précédent](34_calcul_numerique.md) | [Suivant](36_ecran_de_calcul.md)

Sur la TI-86, `+` additionne deux réels, mais aussi deux complexes, deux listes élément par élément, deux matrices, et met bout à bout deux chaînes. La page 02h trouve le bon calcul en combinant les types des deux opérandes en un seul code.

## Le code de types

La routine à deux arguments (`4D21h`) reçoit l'opérande de gauche dans OP3 et celui de droite dans OP1. Elle lit le type de chacun, c'est-à-dire les cinq bits bas du premier octet (voir le [chapitre 27](27_variables.md)), et forme un code d'un octet : le type de gauche dans le quartet haut (`1250h` le multiplie par 16), celui de droite dans le quartet bas. Ce code est rangé dans C.

| Type | Objet | Type | Objet |
|---|---|---|---|
| `0` | réel | `4` | liste réelle |
| `1` | complexe | `5` | liste complexe |
| `2` | vecteur réel | `6` | matrice réelle |
| `3` | vecteur complexe | `7` | matrice complexe |
| `C` | chaîne |  |  |

Le code `00h` signifie donc deux réels, `66h` deux matrices réelles, `06h` un réel suivi d'une matrice. Quand les deux opérandes sont réels, la routine les place tout de suite où les calculs les attendent : la valeur de droite passe en OP2 (`RST 08h`) et celle de gauche revient en OP1 (`10E9h`).

Chaque opérateur compare ensuite C à une suite de codes. Le cas le plus courant, deux réels, est testé en premier et traité en une instruction.

## L'addition (`539Ch`)

| Code | Opérandes | Traitement |
|---|---|---|
| `00h` | réel + réel | `_FPADD`, par `RST 30h` |
| `01h`, `10h`, `11h` | réel et complexe, ou deux complexes | partie réelle et partie imaginaire additionnées séparément (`4000h`, `4003h`) |
| `CCh` | chaîne + chaîne | les deux chaînes mises bout à bout dans une nouvelle chaîne (`5345h`) ; erreur 15 « MEMORY » si la longueur totale déborde |
| `66h`, `22h` et les combinaisons complexes voisines | deux matrices, deux vecteurs | élément par élément, après contrôle des dimensions (`5390h`) |
| `44h`, `40h`, `04h` et les combinaisons complexes voisines | listes | élément par élément (`4E9Dh`), le réel étant répété quand l'un des opérandes est un nombre |

Deux objets de tailles différentes donnent l'erreur 12, « DIM MISMATCH » (`0EB8h`).

## La multiplication (`5406h`)

| Code | Opérandes | Traitement |
|---|---|---|
| `00h` | réel × réel | `_FPMULT`, par `RST 28h` |
| `01h`, `10h`, `11h` | avec un complexe | produit de complexes (`4015h`) |
| `06h`, `60h`, `07h`, `70h`, `16h`, `17h`, `61h`, `71h` | un nombre et une matrice | chaque élément multiplié par le nombre |
| `02h`, `20h`, `03h`, `30h`, `12h`, `13h`, `21h`, `31h` | un nombre et un vecteur | chaque élément multiplié par le nombre |
| `66h` et ses variantes complexes | matrice × matrice | produit matriciel, après contrôle : le nombre de colonnes de gauche doit égaler le nombre de lignes de droite (`6514h`) |
| `62h`, `63h`, `72h`, `73h` | matrice × vecteur | produit d'une matrice par un vecteur |

Le contrôle de `6514h` lit les dimensions des deux matrices et lève l'erreur 12 si elles ne s'enchaînent pas ; il range ensuite la taille du résultat en `C0C8h`.

## Les éléments complexes : le bit 0 de `(IY+0)`

Le bit 0 de `(IY+0)` indique si les éléments de la liste, du vecteur ou de la matrice en cours de traitement sont complexes, c'est-à-dire faits de deux nombres de 10 octets au lieu d'un. Trois petites routines le manipulent : `16FBh` le lève, `172Dh` le baisse et `16F6h` le teste. Avant de parcourir un objet, plusieurs routines baissent le bit, puis le lèvent si le bit 0 du type, celui qui distingue les objets complexes, est mis (`06:50D9h` à `50E3h`, `07:4067h` à `406Eh`).

Le calcul élément par élément des listes (`02:4E9Dh`) part du code de types décrit plus haut. Pour `44h`, `40h` et `04h`, où seules des listes réelles et des réels se rencontrent, le bit est baissé ; dans les autres cas, dès qu'un opérande est complexe, il est levé. Chaque résultat est ensuite rangé selon le bit (`02:4F15h`) : bit levé, un résultat réel devient un complexe de partie imaginaire nulle (`0FEEh`) ; bit baissé, un résultat complexe fait convertir en liste complexe la partie de la liste déjà construite, puis le bit est levé (`02:4F3Fh` à `4F5Dh`). `ln {1,-1}` donne ainsi `{(0,0) (0,3.14159265359)}` : le premier élément, réel au départ, a été converti quand le second s'est révélé complexe.

La routine des valeurs propres ([chapitre 34](34_calcul_numerique.md)) accepte aussi une matrice complexe, et teste le bit à l'étape d'équilibrage. Quand une ligne et sa colonne sont mises à l'échelle (`05:508Bh` à `50C7h`), chaque élément passe par OP1 pour sa partie réelle et par OP2 pour sa partie imaginaire. Le changement d'échelle se fait sur l'exposant : `05:6A41h` et `05:6A61h` corrigent celui d'OP1, et, quand le bit est levé (`05:50A5h`, `05:50BBh`), `05:6A50h` et `05:6A71h` corrigent de la même puissance de 10 celui d'OP2. Une partie nulle garde son exposant (`1460h`, `1465h`). `eigVl [[1,(0,10000)][(0,.0001),1]]` passe ainsi par une mise à l'échelle de 10^4 et rend `{(1,1) (1,-1)}`.

## Le relevé des combinaisons

Les tableaux qui suivent donnent, pour chaque opérateur et chaque paire d'opérandes, le type de la réponse ou l'erreur levée. Les opérandes sont un réel (R), un complexe (C), un vecteur réel et un vecteur complexe de deux éléments (VR, VC), une liste réelle et une liste complexe de deux éléments (LR, LC), une matrice réelle et une matrice complexe de 2 × 2 (MR, MC) et une chaîne (Ch). Les tailles concordent toujours : une erreur vient donc des types seuls. La ligne donne l'opérande de gauche, la colonne celui de droite ; un point marque l'erreur 10, « DATA TYPE ».

### `A + B`

| A \ B | R | C | VR | VC | LR | LC | MR | MC | Ch |
|---|---|---|---|---|---|---|---|---|---|
| R | R | C | · | · | LR | LC | · | · | · |
| C | C | C | · | · | LC | LC | · | · | · |
| VR | · | · | VR | VC | · | · | · | · | · |
| VC | · | · | VC | VC | · | · | · | · | · |
| LR | LR | LC | · | · | LR | LC | · | · | · |
| LC | LC | LC | · | · | LC | LC | · | · | · |
| MR | · | · | · | · | · | · | MR | MC | · |
| MC | · | · | · | · | · | · | MC | MC | · |
| Ch | · | · | · | · | · | · | · | · | Ch |

### `A - B`

| A \ B | R | C | VR | VC | LR | LC | MR | MC | Ch |
|---|---|---|---|---|---|---|---|---|---|
| R | R | C | · | · | LR | LC | · | · | · |
| C | C | C | · | · | LC | LC | · | · | · |
| VR | · | · | VR | VC | · | · | · | · | · |
| VC | · | · | VC | VC | · | · | · | · | · |
| LR | LR | LC | · | · | LR | LC | · | · | · |
| LC | LC | LC | · | · | LC | LC | · | · | · |
| MR | · | · | · | · | · | · | MR | MC | · |
| MC | · | · | · | · | · | · | MC | MC | · |
| Ch | · | · | · | · | · | · | · | · | · |

### `A × B`

| A \ B | R | C | VR | VC | LR | LC | MR | MC | Ch |
|---|---|---|---|---|---|---|---|---|---|
| R | R | C | VR | VC | LR | LC | MR | MC | · |
| C | C | C | VC | VC | LC | LC | MC | MC | · |
| VR | VR | VC | · | · | · | · | · | · | · |
| VC | VC | VC | · | · | · | · | · | · | · |
| LR | LR | LC | · | · | LR | LC | · | · | · |
| LC | LC | LC | · | · | LC | LC | · | · | · |
| MR | MR | MC | VR | VC | · | · | MR | MC | · |
| MC | MC | MC | VC | VC | · | · | MC | MC | · |
| Ch | · | · | · | · | · | · | · | · | · |

### `A / B`

| A \ B | R | C | VR | VC | LR | LC | MR | MC | Ch |
|---|---|---|---|---|---|---|---|---|---|
| R | R | C | · | · | LR | LC | · | · | · |
| C | C | C | · | · | LC | LC | · | · | · |
| VR | VR | VC | · | · | · | · | · | · | · |
| VC | VC | VC | · | · | · | · | · | · | · |
| LR | LR | LC | · | · | LR | LC | · | · | · |
| LC | LC | LC | · | · | LC | LC | · | · | · |
| MR | · | · | · | · | · | · | · | · | · |
| MC | · | · | · | · | · | · | · | · | · |
| Ch | · | · | · | · | · | · | · | · | · |

### `A ^ B`

| A \ B | R | C | VR | VC | LR | LC | MR | MC | Ch |
|---|---|---|---|---|---|---|---|---|---|
| R | R | C | · | · | LR | LC | · | · | · |
| C | C | C | · | · | LC | LC | · | · | · |
| VR | · | · | · | · | · | · | · | · | · |
| VC | · | · | · | · | · | · | · | · | · |
| LR | LR | LC | · | · | LR | LC | · | · | · |
| LC | LC | LC | · | · | LC | LC | · | · | · |
| MR | MR | · | · | · | · | · | · | · | · |
| MC | MC | · | · | · | · | · | · | · | · |
| Ch | · | · | · | · | · | · | · | · | · |

### `A == B`, `A ≠ B`

| A \ B | R | C | VR | VC | LR | LC | MR | MC | Ch |
|---|---|---|---|---|---|---|---|---|---|
| R | R | · | · | · | LR | · | · | · | · |
| C | · | R | · | · | · | LR | · | · | · |
| VR | · | · | R | · | · | · | · | · | · |
| VC | · | · | · | R | · | · | · | · | · |
| LR | LR | · | · | · | LR | · | · | · | · |
| LC | · | LR | · | · | · | LR | · | · | · |
| MR | · | · | · | · | · | · | R | · | · |
| MC | · | · | · | · | · | · | · | R | · |
| Ch | · | · | · | · | · | · | · | · | R |

### `A < B`, `A > B`, `A ≤ B`, `A ≥ B`

| A \ B | R | C | VR | VC | LR | LC | MR | MC | Ch |
|---|---|---|---|---|---|---|---|---|---|
| R | R | · | · | · | LR | · | · | · | · |
| C | · | · | · | · | · | · | · | · | · |
| VR | · | · | · | · | · | · | · | · | · |
| VC | · | · | · | · | · | · | · | · | · |
| LR | LR | · | · | · | LR | · | · | · | · |
| LC | · | · | · | · | · | · | · | · | · |
| MR | · | · | · | · | · | · | · | · | · |
| MC | · | · | · | · | · | · | · | · | · |
| Ch | · | · | · | · | · | · | · | · | · |

### `max(A,B)`, `min(A,B)`

| A \ B | R | C | VR | VC | LR | LC | MR | MC | Ch |
|---|---|---|---|---|---|---|---|---|---|
| R | R | · | · | · | · | · | · | · | · |
| C | · | C | · | · | · | · | · | · | · |
| VR | · | · | · | · | · | · | · | · | · |
| VC | · | · | · | · | · | · | · | · | · |
| LR | · | · | · | · | LR | · | · | · | · |
| LC | · | · | · | · | · | LC | · | · | · |
| MR | · | · | · | · | · | · | · | · | · |
| MC | · | · | · | · | · | · | · | · | · |
| Ch | · | · | · | · | · | · | · | · | · |

### `gcd(A,B)`

| A \ B | R | C | VR | VC | LR | LC | MR | MC | Ch |
|---|---|---|---|---|---|---|---|---|---|
| R | R | · | · | · | · | · | · | · | · |
| C | · | · | · | · | · | · | · | · | · |
| VR | · | · | · | · | · | · | · | · | · |
| VC | · | · | · | · | · | · | · | · | · |
| LR | · | · | · | · | LR | · | · | · | · |
| LC | · | · | · | · | · | · | · | · | · |
| MR | · | · | · | · | · | · | · | · | · |
| MC | · | · | · | · | · | · | · | · | · |
| Ch | · | · | · | · | · | · | · | · | · |

### `dot(A,B)`

| A \ B | R | C | VR | VC | LR | LC | MR | MC | Ch |
|---|---|---|---|---|---|---|---|---|---|
| R | · | · | · | · | · | · | · | · | · |
| C | · | · | · | · | · | · | · | · | · |
| VR | · | · | R | C | · | · | · | · | · |
| VC | · | · | C | C | · | · | · | · | · |
| LR | · | · | · | · | · | · | · | · | · |
| LC | · | · | · | · | · | · | · | · | · |
| MR | · | · | · | · | · | · | · | · | · |
| MC | · | · | · | · | · | · | · | · | · |
| Ch | · | · | · | · | · | · | · | · | · |

### `cross(A,B)`

| A \ B | R | C | VR | VC | LR | LC | MR | MC | Ch |
|---|---|---|---|---|---|---|---|---|---|
| R | · | · | · | · | · | · | · | · | · |
| C | · | · | · | · | · | · | · | · | · |
| VR | · | · | VR | VC | · | · | · | · | · |
| VC | · | · | VC | VC | · | · | · | · | · |
| LR | · | · | · | · | · | · | · | · | · |
| LC | · | · | · | · | · | · | · | · | · |
| MR | · | · | · | · | · | · | · | · | · |
| MC | · | · | · | · | · | · | · | · | · |
| Ch | · | · | · | · | · | · | · | · | · |

### `aug(A,B)`

| A \ B | R | C | VR | VC | LR | LC | MR | MC | Ch |
|---|---|---|---|---|---|---|---|---|---|
| R | · | · | · | · | · | · | · | · | · |
| C | · | · | · | · | · | · | · | · | · |
| VR | · | · | · | · | · | · | · | · | · |
| VC | · | · | · | · | · | · | · | · | · |
| LR | · | · | · | · | LR | LC | · | · | · |
| LC | · | · | · | · | LC | LC | · | · | · |
| MR | · | · | MR | MC | · | · | MR | MC | · |
| MC | · | · | MC | MC | · | · | MC | MC | · |
| Ch | · | · | · | · | · | · | · | · | · |

### Opérateurs limités aux réels

`A and B`, `A or B`, `A xor B`, `A nPr B`, `A nCr B`, `mod(A,B)` et `lcm(A,B)` n'acceptent que deux réels : toute autre paire lève l'erreur 10, « DATA TYPE ».

Le code explique ces limites. `nPr`, `nCr`, `lcm` et `mod` passent par `4E61h`, qui lève l'erreur dès que le code de types n'est pas `00h`. `gcd` passe par `4E95h`, qui laisse passer aussi `44h`, deux listes réelles. `<`, `>`, `≤` et `≥` passent par `4E79h`, qui accepte `00h`, `04h`, `40h` et `44h` : un réel ou une liste réelle de chaque côté. La division (`54E2h`) traite les nombres, puis les codes `20h`, `21h`, `30h` et `31h`, un vecteur divisé par un nombre, et confie le reste au calcul des listes (`4E9Dh`) : une matrice divisée par un nombre lève donc l'erreur, alors que son produit par un nombre est accepté.

## Où trouver les autres opérateurs

Le [chapitre 25](25_interpreteur_et_fonctions_numerotees.md) donne, pour chaque jeton, l'adresse où commence son calcul en page 02h, et le [chapitre 34](34_calcul_numerique.md) les fonctions qui passent par les pages 05h et 0Ah. Dans `asm/page_02.asm`, chaque début de calcul porte le nom de son jeton, et les petites routines qui relancent un calcul avec un jeton fixé sont nommées d'après lui (« calcule + (jeton 60h, routine à 2 arguments) »).

---
[Sommaire](README.md) | [Précédent](34_calcul_numerique.md) | [Suivant](36_ecran_de_calcul.md)
