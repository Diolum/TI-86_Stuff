# 8. Nombres flottants

[Sommaire](../README.md) | [Précédent : variables de la calculatrice](07-variables.md) | [Suivant : interruptions](09-interruptions.md)

Le Z80 ne sait compter que sur des entiers de 8 ou 16 bits. Pour les nombres à virgule, un programme peut emprunter les routines de calcul de la calculatrice : celles qui servent quand on tape `√2` sur l'écran de calcul. Elles sont lentes à l'échelle d'un jeu, mais exactes et toutes prêtes.

Exemple complet : [`calcul.asm`](../examples/calcul.asm).

![calcul](img/calcul.png)

## Le format d'un nombre

Un nombre réel occupe 10 octets.

| Octets | Contenu |
|---|---|
| 0 | le signe : `00h` positif, `80h` négatif |
| 1 et 2 | l'exposant de 10, augmenté de `FC00h`, poids faible d'abord |
| 3 à 9 | 14 chiffres décimaux, deux par octet, le premier avant la virgule |

Les chiffres sont écrits en décimal codé : l'octet `12h` contient les chiffres 1 et 2. Le nombre vaut « premier chiffre, virgule, les treize autres », multiplié par 10 puissance l'exposant.

```
; 12,5 = 1,25 x 10^1
douze:  db 00h, 01h,0FCh, 12h,50h,00h,00h,00h,00h,00h

; -1,5 = -1,5 x 10^0
moins:  db 80h, 00h,0FCh, 15h,00h,00h,00h,00h,00h,00h

; 0,03 = 3 x 10^-2 : l'exposant vaut FC00h - 2 = FBFEh
petit:  db 00h, 0FEh,0FBh, 30h,00h,00h,00h,00h,00h,00h
```

C'est le format des variables réelles ([chapitre 7](07-variables.md)) : les 10 octets d'une variable se recopient tels quels.

## Les registres OP1 à OP6

Les routines de calcul travaillent sur six zones de mémoire de 11 octets, `_OP1` à `_OP6`. En règle générale, une opération prend son premier nombre dans OP1, le second dans OP2, et laisse le résultat dans OP1. Les autres zones servent de brouillon aux routines : un calcul peut les modifier.

| Pour | Appel |
|---|---|
| charger OP1 depuis le programme | `ld hl,nombre` puis `rst 20h` (ou `call _MOV10TOOP1`) |
| charger OP2 depuis le programme | `ld hl,nombre` puis `call _MOV10TOOP2` |
| ranger OP1 dans le programme | `ld de,place` puis `call _MOVFROP1` |
| copier un registre dans un autre | `_OP1TOOP2`, `_OP2TOOP1`, `_OP1TOOP3`... |
| mettre une petite constante | `_OP1SET0`, `_OP1SET2`, `_OP1SET3`, `_OP1SET4`, `_OP2SET0` à `_OP2SET5`, `_OP2SET8` |

## Calculer

| Appel | Résultat dans OP1 |
|---|---|
| `_FPADD` | OP1 + OP2 |
| `_FPSUB` | OP1 - OP2 |
| `_FPMULT` | OP1 × OP2 |
| `_FPDIV` | OP1 ÷ OP2 |
| `_FPSQUARE` | OP1 au carré |
| `_FPRECIP` | 1 ÷ OP1 |
| `_SQROOT` | racine carrée de OP1 |
| `_YTOX` | OP1 puissance OP2 |
| `_INTGR`, `_FRAC` | partie entière, partie décimale |
| `_MINUS1`, `_TIMESPT5` | OP1 - 1, OP1 ÷ 2 |
| `_LNX`, `_ETOX`, `_TENX` | logarithme népérien, exponentielle, 10 puissance OP1 |
| `_SIN`, `_COS`, `_TAN` | fonctions trigonométriques, dans l'unité d'angle réglée sur la calculatrice |
| `_RNDGUARD` | OP1 arrondi à 12 chiffres |
| `_RANDOM` | un nombre au hasard entre 0 et 1 |

```
        ld hl,douze
        rst 20h                 ; OP1 = 12,5
        call _OP2SET4           ; OP2 = 4
        call _FPMULT            ; OP1 = 50
```

Les calculs portent sur 14 chiffres. La calculatrice n'en affiche que 12 sur l'écran de calcul : `_RNDGUARD` fait cet arrondi quand un programme en a besoin.

## Passer d'un nombre à un entier

`_CONVOP1` convertit OP1 en entier dans DE, avec une copie de E dans A. C'est le pont entre un calcul et le reste du programme : une coordonnée, un compteur, un indice de table.

```
        call _CONVOP1           ; DE = partie entiere de OP1
        ex de,hl
        call out_dec            ; l'ecrire (lib/outils.asm)
```

La partie décimale est abandonnée (9999,7 donne 9999) et le signe est ignoré (-1,5 donne 1). Le nombre doit rester sous 10 000 : à partir de là, le système lève l'erreur 13 DIMENSION.

## Écrire un nombre

La routine du système qui met un nombre en texte n'a pas de nom dans les fichiers de Texas Instruments. `ti86.inc` l'appelle `_op1texte`. Elle prend dans A le nombre de caractères permis et écrit le texte dans OP3, terminé par un octet nul.

```
ecrire:
        ld a,19                 ; 19 caracteres au plus
        call _op1texte
        ld hl,_OP3
        call _puts
        jp _newline
```

Avec 19 caractères permis, le texte montre les 14 chiffres. Comme l'adresse n'est pas documentée par le constructeur, elle a été essayée sur les ROM 1.2 et 1.6 seulement.

## Quand le calcul est impossible

Une division par zéro, la racine d'un nombre négatif ou un dépassement de capacité lèvent l'erreur habituelle de la calculatrice. Le programme est abandonné sur place : la suite de son code ne s'exécute pas.

![ERROR 02 DIV BY ZERO](img/erreur_div.png)

Deux conséquences :

- il faut vérifier les nombres avant un calcul qui peut échouer (un diviseur nul, par exemple) ;
- ce que le programme devait remettre en ordre avant de quitter (drapeaux, page mémoire, interruption) ne le sera pas. Mieux vaut calculer avant de modifier l'état du système, ou après l'avoir rétabli.

## Le hasard

`_RANDOM` rend un réel entre 0 et 1. Pour un entier entre 0 et N - 1 : multiplier par N, puis convertir.

```
        call _RANDOM            ; OP1 entre 0 et 1
        call _OP2SET8
        call _FPMULT            ; entre 0 et 8
        call _CONVOP1           ; A = 0 a 7
```

Pour un jeu, c'est beaucoup de calcul pour un seul nombre. `out_alea`, dans `lib/outils.asm`, rend un octet au hasard en quelques instructions ([référence de la bibliothèque](reference-bibliotheque.md)).

## Ce qui a été essayé

Tous les appels des tableaux de ce chapitre ont été lancés au moins une fois avec un résultat connu, sauf `_COS`, `_TAN` et les copies entre registres autres que `_OP1TOOP2`. Les autres fonctions de `ti86.inc` (trigonométrie inverse, hyperbolique, logarithme décimal) portent les noms de Texas Instruments et n'ont pas été essayées.

## Pour aller plus loin

La documentation de la ROM, dans ce dépôt, décrit le code du système sur ce sujet : [contextes, erreurs et nombres](../../1.6%20firmware%20docu/24_contextes_erreurs_et_nombres.md), [fonctions mathématiques](../../1.6%20firmware%20docu/29_fonctions_mathematiques.md).

---
[Sommaire](../README.md) | [Précédent : variables de la calculatrice](07-variables.md) | [Suivant : interruptions](09-interruptions.md)
