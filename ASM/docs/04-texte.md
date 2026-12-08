# 4. Écrire du texte

[Sommaire](../README.md) | [Précédent : le Z80 en bref](03-z80.md) | [Suivant : lire le clavier](05-clavier.md)

Le système sait écrire avec deux polices. La grande range les caractères dans une grille ; la petite les place au point près. Exemple complet : [`examples/texte.asm`](../examples/texte.asm).

![texte](img/texte.png)

## La grande police

L'écran est une grille de 8 lignes de 21 caractères. Chaque case fait 6 points de large et 8 de haut. Le curseur est rangé dans deux octets voisins : `_curRow` (la ligne, de 0 à 7) et `_curCol` (la colonne, de 0 à 20).

| Appel | Entrée | Effet |
|---|---|---|
| `_clrScrn` | | efface l'écran |
| `_homeUp` | | place le curseur en haut à gauche |
| `_putc` | A = caractère | écrit le caractère et avance le curseur |
| `_putmap` | A = caractère | écrit le caractère sans déplacer le curseur |
| `_puts` | HL = adresse du texte | écrit jusqu'à l'octet nul qui termine le texte |
| `_putps` | HL = adresse du texte | écrit un texte dont le premier octet donne la longueur |
| `_newline` | | passe au début de la ligne suivante |
| `_dispAHL` | A:HL = nombre | écrit le nombre en décimal sur 5 caractères, cadré à droite |

```
        call _clrScrn
        call _homeUp
        ld hl,texte
        call _puts
        ...
texte:  db "Bonjour",0
```

### Placer le curseur

Comme `_curCol` suit `_curRow` en mémoire, un seul chargement règle les deux : L reçoit la ligne, H la colonne.

```
        ld hl,4*256+2           ; colonne 4, ligne 2
        ld (_curRow),hl
```

### Ce qui se passe au bord

- Après la 21e colonne, `_putc` passe seul à la ligne suivante.
- En bas de l'écran, le texte défile vers le haut, comme sur l'écran de calcul.
- `_puts` s'arrête si le curseur sort de l'écran.

Au retour de `_puts`, HL pointe sur l'octet qui suit le zéro final : des textes rangés à la suite s'écrivent l'un après l'autre sans recharger HL.

### Écrire un nombre

`_dispAHL` écrit le nombre formé par A (poids fort) et HL, de 0 à 99 999. Pour un nombre sur 16 bits, A doit valoir zéro :

```
        xor a
        ld hl,1986
        call _dispAHL           ; ecrit " 1986"
```

Au-delà de 99 999 l'affichage est faux. Pour l'hexadécimal, `lib/outils.asm` fournit `out_hex`.

### Blanc sur noir

Un drapeau du système inverse les caractères écrits ensuite :

```
        set textInverse,(iy+textflags)
        ld hl,titre
        call _puts
        res textInverse,(iy+textflags)  ; a remettre avant de quitter
```

## La petite police

Les caractères ont chacun leur largeur et font 6 points de haut. Leur position est celle du crayon, en points : `_penCol` (de 0 à 127) et `_penRow` (de 0 à 57 pour qu'un caractère tienne en entier).

| Appel | Entrée | Effet |
|---|---|---|
| `_vputmap` | A = caractère | écrit le caractère et avance le crayon de sa largeur |
| `_vputs` | HL = adresse du texte | écrit jusqu'à l'octet nul |
| `_vputsn` | HL = adresse, B = nombre | écrit B caractères |

```
        ld a,48
        ld (_penRow),a
        ld a,20
        ld (_penCol),a
        ld hl,texte
        call _vputs
```

Un caractère qui dépasserait le bord droit n'est pas écrit. Après l'appel, `_penCol` donne la colonne qui suit le texte : c'est le moyen de mesurer sa largeur.

Avec le drapeau `textwrite`, la petite police s'écrit dans le tampon du graphe au lieu de l'écran. Un programme qui dessine ses images hors de l'écran s'en sert pour y mettre du texte ([chapitre 6](06-dessin.md), exemple `mur.asm`).

## Les caractères

Les codes de `20h` à `7Eh` sont ceux de l'ASCII : un texte entre guillemets s'écrit tel quel. Les autres codes donnent les symboles mathématiques, les lettres accentuées et les lettres grecques. La [table complète](reference-caracteres.md) montre les 256 codes. `ti86.inc` donne un nom à chacun (`Lpi`, `LeAcute`, `Lstore`...).

`asm86.py` convertit lui-même les lettres accentuées, les lettres grecques et les signes courants tapés dans un texte ; les autres caractères se donnent par leur nom.

```
prix:   db "Crédit",0
somme:  db LcapSigma,"x=",0             ; la meme chose par les noms : Σx=
```

## L'indicateur d'activité

Pendant qu'un programme tourne, le système fait tourner un petit motif dans le coin en haut à droite. Il gêne un programme qui dessine à cet endroit.

```
        call _runindicoff       ; au debut du programme
```

## Effacer

`_clrLCD` met à zéro la mémoire de l'écran. `_clrScrn` fait de même et vide aussi la copie que le système garde de l'écran de calcul : c'est celui qu'il faut appeler avant de rendre la main, pour que l'écran de calcul reparte d'une page blanche.

## Pour aller plus loin

La documentation de la ROM, dans ce dépôt, décrit le code du système sur ce sujet : [affichage du texte](../../1.6%20firmware%20docu/32_affichage_du_texte.md).

---
[Sommaire](../README.md) | [Précédent : le Z80 en bref](03-z80.md) | [Suivant : lire le clavier](05-clavier.md)
