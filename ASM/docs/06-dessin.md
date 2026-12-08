# 6. Dessiner

[Sommaire](../README.md) | [Précédent : lire le clavier](05-clavier.md) | [Suivant : variables de la calculatrice](07-variables.md)

Dessiner, sur la TI-86, c'est écrire des octets dans la mémoire de l'écran. Ce chapitre part de là et arrive à une animation sans scintillement.

## La mémoire de l'écran

L'écran affiche les 1 024 octets qui commencent à l'adresse `ECRAN` (`FC00h`) : 64 lignes de 16 octets. Dans chaque octet, le bit 7 est le point de gauche ; un bit à 1 est un point noir.

```
        ld hl,ECRAN+20*16+3     ; ligne 20, quatrieme octet : points 24 a 31
        ld (hl),11110000b       ; quatre points noirs, quatre blancs
```

Écrire octet par octet est le moyen le plus rapide : une ligne horizontale de 128 points coûte 16 écritures.

## Un point à la fois

Pour un point quelconque (x, y), il faut l'adresse de son octet et le bit qui lui correspond :

- adresse = `ECRAN + 16 × y + x / 8` ;
- bit = 7 - (x modulo 8).

`lib/ecran.asm` contient ce calcul et les routines qui s'en servent. Les coordonnées vont dans B (x, de 0 à 127) et C (y, de 0 à 63, le zéro en haut).

| Routine | Entrée | Effet |
|---|---|---|
| `ecr_allume` | B = x, C = y | noircit le point |
| `ecr_eteint` | B = x, C = y | blanchit le point |
| `ecr_inverse` | B = x, C = y | inverse le point |
| `ecr_teste` | B = x, C = y | Z si le point est blanc |
| `ecr_ligne_h` | B = x, C = y, D = longueur | trait vers la droite |
| `ecr_ligne_v` | B = x, C = y, D = longueur | trait vers le bas |
| `ecr_cadre` | B = x, C = y, D = largeur, E = hauteur | rectangle vide |
| `ecr_sprite8` | B = x, C = y, HL = dessin | dessin de 8 × 8 points |
| `ecr_efface` | | image à zéro |

```
        include "ti86.inc"
        org _asm_exec_ram

        call _runindicoff
        call _clrLCD
        ld bc,0*256+0           ; B = 0, C = 0
        ld de,128*256+64        ; D = 128, E = 64
        call ecr_cadre
        ...
        ret

        include "ecran.asm"
```

![pixels](img/pixels.png)

L'exemple [`pixels.asm`](../examples/pixels.asm) trace ce cadre, deux diagonales et une trame.

Aucune routine ne vérifie les coordonnées : un point hors de l'écran s'écrit ailleurs en mémoire. C'est au programme de rester dans les limites.

## Les sprites

Un sprite est un petit dessin que l'on pose n'importe où. `ecr_sprite8` prend un dessin de 8 octets, un par ligne :

```
bonhomme:
        db 00111100b
        db 01000010b
        db 10100101b
        db 10000001b
        db 10100101b
        db 10011001b
        db 01000010b
        db 00111100b
```

```
        ld bc,60*256+28         ; x = 60, y = 28
        ld hl,bonhomme
        call ecr_sprite8
```

La routine trace en inversant les points (opération OU exclusif). Tracer deux fois au même endroit efface donc le dessin et rend le fond tel qu'il était. Pour déplacer un sprite : un tracé à l'ancienne position, un tracé à la nouvelle.

Limites : x de 0 à 120, y de 0 à 56, pour que le dessin tienne en entier.

## Animer sans scintillement

Effacer puis redessiner directement dans l'écran se voit : entre les deux, l'image est incomplète. Le remède est de préparer chaque image ailleurs, puis de la recopier d'un bloc.

Toutes les routines de `lib/ecran.asm` dessinent dans l'image dont l'adresse est rangée en `ecr_base`. Au départ, c'est l'écran. En y mettant l'adresse d'une zone de 1 024 octets, le dessin se fait hors de l'écran ; `ecr_copie` le montre ensuite.

```
        ld hl,_plotSScreen
        ld (ecr_base),hl        ; on dessine dans le tampon du graphe

image:
        call ecr_efface         ; image vide
        ; ... tout dessiner ...
        call ecr_copie          ; 1 024 octets vers l'ecran
        ld a,3
        call out_attend         ; laisser l'image a l'ecran un instant
        jr image
```

`ecr_copie` est un `ldir` de 1 024 octets : environ 3,6 millisecondes. `ecr_efface` coûte autant.

![rebond](img/rebond.png)

L'exemple [`rebond.asm`](../examples/rebond.asm) anime une balle de cette façon.

### Où prendre 1 024 octets

- **Le tampon du graphe**, `_plotSScreen`. Il ne coûte rien, mais le système y garde le dernier graphe tracé. Avant de quitter, le programme lève le drapeau qui demande de retracer le graphe :

```
        set graphdraw,(iy+graphflags)
```

- **Le programme lui-même** : `image: ds 1024` réserve la place dans le code. Le fichier grossit d'autant, mais le graphe de l'utilisateur est préservé.

### Du texte dans l'image de travail

Avec le drapeau `textwrite`, la petite police s'écrit dans le tampon du graphe au lieu de l'écran. Le jeu [`mur.asm`](../examples/mur.asm) affiche son score ainsi :

```
        set textwrite,(iy+new_grf_flgs)
        ...
        ld hl,chiffres
        call _vputs             ; ecrit dans _plotSScreen
        ...
        res textwrite,(iy+new_grf_flgs) ; avant de quitter
```

## Les routines de dessin du système

Le système a ses propres routines de point et de ligne, celles du graphe. Elles sont utilisables, avec des particularités.

| Appel | Entrée | Effet |
|---|---|---|
| `_IPoint` | B = x, C = y, D = 0, 1 ou 2 | éteint, allume ou inverse un point |
| `_ILine` | B, C = départ ; D, E = arrivée ; H = 1 | trace une ligne |
| `_GRBUFCPY` | | recopie le tampon du graphe à l'écran |

- Les y sont comptés depuis le bas, comme sur un graphe : le point y se trouve sur la ligne 63 - y de l'écran.
- Les routines écrivent dans le tampon du graphe et recopient les octets touchés à l'écran. Ce qu'un programme a écrit directement dans l'écran, au même endroit, est effacé.
- Après `_GRBUFCPY`, la calculatrice reste sur l'écran du graphe quand le programme rend la main.

Pour un jeu ou une animation, les routines de `lib/ecran.asm` sont plus simples à vivre.

## Aller plus vite

- Écrire des octets entiers chaque fois que c'est possible. Dans `mur.asm`, le mur du haut est rempli par 16 écritures au lieu de 128 appels à `ecr_allume`.
- Ne redessiner que ce qui change, quand le décor est fixe.
- Garder l'adresse de l'octet courant dans HL et avancer par `inc hl` ou par une addition de 16, plutôt que de recalculer l'adresse à chaque point.

## Pour aller plus loin

La documentation de la ROM, dans ce dépôt, décrit le code du système sur ce sujet : [écran et contraste](../../1.6%20firmware%20docu/07_ecran_et_contraste.md), [graphique](../../1.6%20firmware%20docu/30_graphique.md).

---
[Sommaire](../README.md) | [Précédent : lire le clavier](05-clavier.md) | [Suivant : variables de la calculatrice](07-variables.md)
