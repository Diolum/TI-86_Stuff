# Référence : l'assembleur `asm86.py`

[Sommaire](../README.md) | [Précédent : bibliothèque](reference-bibliotheque.md) | [Suivant : fichiers](reference-fichiers.md)

`asm86.py` lit un source Z80 et écrit le fichier à envoyer à la calculatrice. Il tient en un fichier Python, sans dépendance.

## La ligne de commande

```
python3 tools/asm86.py source.asm [options]
```

| Option | Effet |
|---|---|
| (aucune) | écrit `SOURCE.86p` à côté du source |
| `-o fichier` | choisit le fichier de sortie |
| `-n NOM` | choisit le nom de la variable dans la calculatrice : une lettre, puis lettres ou chiffres, 8 caractères au plus |
| `-I dossier` | ajoute un dossier où chercher les `include` ; peut être répétée |
| `-l fichier` | écrit un listing : adresse, octets et ligne source, puis la table des symboles |
| `--etiquettes fichier` | écrit les étiquettes du programme pour l'[émulateur du dépôt](../../TI86_Emulateur/README.md) (menu Fichier, « Charger un fichier d'étiquettes... ») |
| `--bin fichier` | écrit aussi le code machine brut, sans en-tête |
| `--hexa fichier` | écrit le programme en chiffres hexadécimaux précédés de `AsmPrgm`, pour le taper sur la calculatrice |
| `--chaine` | écrit une variable chaîne (`.86s`) au lieu d'un programme : pour des données |

Sans `-n`, le nom de la variable est celui du fichier source, en majuscules, réduit aux lettres et aux chiffres et coupé à 8 caractères.

L'assembleur répond par une ligne qui donne la taille et les adresses occupées. En cas d'erreur, il donne le fichier, le numéro de ligne et la raison, et n'écrit rien.

## La forme d'une ligne

```
etiquette:  instruction operandes    ; commentaire
```

- Tout ce qui suit un point-virgule est un commentaire.
- Les instructions, les registres et les directives s'écrivent en majuscules ou en minuscules, au choix.
- **Les noms d'étiquettes et de constantes distinguent majuscules et minuscules** : `_clrLCD` n'est pas `_clrlcd`. C'est nécessaire parce que les fichiers de Texas Instruments contiennent des noms qui ne diffèrent que par la casse.

### Étiquettes

- Une étiquette suivie de deux-points peut se placer n'importe où en début de ligne.
- Sans deux-points, elle doit commencer en première colonne.
- Un nom commence par une lettre, `_` ou `.`, et continue par des lettres, des chiffres ou `_`.
- Une étiquette ne peut pas porter le nom d'une instruction (`res`, `set`, `in`...).
- Une étiquette qui commence par un point est locale : elle appartient à la dernière étiquette ordinaire qui la précède. Deux routines peuvent ainsi avoir chacune leur `.boucle`.

```
efface: ld b,16
.boucle:
        ld (hl),0
        inc hl
        djnz .boucle
        ret
```

### Constantes

```
LARGEUR equ 128
HAUTEUR = 64
```

## Les nombres et les expressions

| Écriture | Sens |
|---|---|
| `200` | décimal |
| `0C8h`, `$C8`, `0xC8` | hexadécimal ; avec `h`, le nombre commence par un chiffre |
| `11001000b`, `%11001000` | binaire |
| `'A'` | le code du caractère |
| `$` | l'adresse de la ligne en cours |

Opérateurs : `+ - * /` (division entière), `%` (reste), `&` (et), `|` (ou), `^` (ou exclusif), `~` (inversion), `<<` et `>>` (décalages), parenthèses. `HIGH(x)` et `LOW(x)` donnent l'octet haut et l'octet bas d'une valeur.

```
        ld hl,ECRAN+16*20+3
        ld a,HIGH(image)
        ld bc,fin-debut
        ld hl,4*256+2
```

Une expression peut citer une étiquette définie plus bas dans le source, sauf quand elle fixe une taille ou une adresse (`org`, `ds`, `align`) : l'assembleur le signale.

## Les directives

Chaque directive s'écrit aussi avec un point devant (`.db`, `.org`).

| Directive | Autres noms | Effet |
|---|---|---|
| `org adresse` | | fixe l'adresse de ce qui suit. Un programme commence en `_asm_exec_ram` ; sans `org`, c'est l'adresse prise par défaut |
| `db v, v, "texte"` | `byte`, `defb`, `defm`, `text` | octets et textes |
| `dw v, v` | `word`, `defw` | mots de 16 bits, poids faible d'abord |
| `ds n` ou `ds n,v` | `block`, `defs` | n octets à zéro, ou de valeur v |
| `align n` | | ajoute des zéros jusqu'à une adresse multiple de n |
| `include "fichier"` | | insère un autre source à cet endroit |
| `incbin "fichier"` | | insère les octets d'un fichier tels quels : une image, une table |
| `NOM equ valeur` | `NOM = valeur` | donne un nom à une valeur |
| `end` | | arrête la lecture du fichier |

Les fichiers d'`include` et d'`incbin` sont cherchés à côté du source, puis dans les dossiers de `-I`, puis dans `include/` et `lib/`.

## Les textes

Dans un `db`, un texte entre guillemets donne un octet par caractère. Les lettres accentuées, les lettres grecques et quelques signes sont convertis dans le code de la calculatrice ; la liste est dans la [référence des caractères](reference-caracteres.md). Le source peut être en UTF-8 ou en Windows-1252.

Un texte ne peut pas contenir de guillemet : le caractère se donne par son code, `22h`.

```
texte:  db "Il dit ",22h,"oui",22h,0
```

## Les instructions

Toutes les instructions documentées du Z80 sont reconnues, ainsi que les plus courantes des non documentées : `sll` et les moitiés des registres d'index (`ixh`, `ixl`, `iyh`, `iyl`). Deux écritures non documentées sont refusées : `in f,(c)` et `out (c),0`.

Plusieurs écritures d'une même instruction sont acceptées :

| Forme | Autre forme |
|---|---|
| `sub b`, `and 7`, `cp 10` | `sub a,b`, `and a,7`, `cp a,10` |
| `add a,b`, `adc a,b`, `sbc a,b` | `add b`, `adc b`, `sbc b` |
| `jp (hl)` | `jp hl` |
| `ex af,af'` | `ex af,af` |

`rst` prend l'adresse : `rst 10h`, de `00h` à `38h` par pas de 8.

## Les contrôles

- Un saut relatif hors de portée est refusé, avec la distance.
- Une valeur trop grande pour un octet ou pour un mot est refusée.
- Un programme qui ne commence pas en `D748h` est refusé (sauf avec `--chaine`).
- Un trou dans le code, laissé par un `org` vers l'avant, est refusé : remplir avec `ds`.
- Un programme qui dépasse `FA70h` produit un avertissement.

## Ce que l'assembleur ne fait pas

L'assembleur n'a ni macros, ni assemblage conditionnel, ni édition de liens : un programme est un source, avec ses `include`. Pour ces besoins, [spasm-ng](https://github.com/alberthdev/spasm-ng) est un assembleur plus complet qui sait aussi écrire les fichiers `.86p` ; sa syntaxe diffère sur quelques points, et `ti86.inc` devra peut-être être adapté.

## Depuis un autre script

```
import sys
sys.path.insert(0, 'tools')
import asm86, ti86file

a, octets = asm86.assemble('jeu.asm', ['include', 'lib'])
debut, code = asm86.bloc(octets)
ti86file.write('JEU.86p', [ti86file.program('JEU', code)])
```

`a.sym` contient tous les symboles et leur valeur.

---
[Sommaire](../README.md) | [Précédent : bibliothèque](reference-bibliotheque.md) | [Suivant : fichiers](reference-fichiers.md)
