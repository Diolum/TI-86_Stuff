# 5. Lire le clavier

[Sommaire](../README.md) | [Précédent : écrire du texte](04-texte.md) | [Suivant : dessiner](06-dessin.md)

Il y a trois façons de lire le clavier. Elles ne rendent pas les mêmes codes et ne servent pas aux mêmes programmes.

| Méthode | Attend ? | Rend | Pour quoi faire |
|---|---|---|---|
| `_getkey` | oui | un code de touche, 2nd et ALPHA compris | menus, saisie, « appuyer sur une touche » |
| `_getky` | non | un code de balayage, une touche à la fois | boucle qui continue de tourner entre deux touches |
| port 1 | non | l'état de toutes les touches d'un groupe | jeux : plusieurs touches à la fois, touche maintenue |

Les tables de tous les codes sont dans la [référence des touches](reference-touches.md).

## Attendre une touche : `_getkey`

`_getkey` rend la main quand une touche est frappée, avec son code dans A.

```
        call _getkey
        cp kExit
        jr z,sortie
        cp kEnter
        jr z,valide
```

Pendant l'attente, la calculatrice se comporte comme d'habitude : 2nd et ALPHA modifient la touche suivante, et 2nd suivi des flèches haut et bas règle le contraste. Le code rendu dépend de ce qui précède : la touche LOG donne `kLog`, ALPHA puis LOG donne `kCapA`, 2nd ALPHA puis LOG donne `ka`.

![touches](img/touches.png)

L'exemple [`touches.asm`](../examples/touches.asm) affiche le code de chaque touche frappée : ici ENTER, F1, la flèche haut, 2nd SIN et ALPHA LOG.

## Regarder sans attendre : `_getky`

`_getky` rend tout de suite. A vaut 0 si aucune touche n'a été frappée depuis le dernier appel, sinon le code de balayage de la touche (`K_ENTER`, `K_EXIT`, `K_F1`...).

```
boucle:
        call _getky
        cp K_EXIT
        jr z,sortie
        cp K_UP
        call z,monte
        ; ... le reste de la boucle ...
        jr boucle
```

Ces codes ne tiennent pas compte de 2nd ni de ALPHA, qui sont des touches comme les autres (`K_SECOND`, `K_ALPHA`). La lecture repose sur l'interruption du système, qui balaie le clavier. `_getky` et `_getkey` rétablissent donc les interruptions : un programme qui les avait coupées par `di` les retrouve permises au retour.

## Lire plusieurs touches à la fois : le port 1

Le clavier est une grille. Sept fils de groupe sortent du processeur, huit fils de ligne y rentrent, et chaque touche relie un groupe à une ligne. Pour savoir quelles touches d'un groupe sont enfoncées, le programme :

1. écrit sur le port 1 un octet dont le bit du groupe est à 0 et tous les autres à 1 ;
2. attend un instant ;
3. lit le port 1 : chaque bit à 0 est une touche enfoncée.

`lib/clavier.asm` fait ce travail. `cla_groupe` prend le masque du groupe dans A et rend les touches dans A, inversées pour être plus commodes : un bit à 1 signifie « enfoncée ».

```
        ld a,KG_0               ; le groupe des fleches
        call cla_groupe
        bit 3,a                 ; haut
        call nz,monte
        bit 0,a                 ; bas
        call nz,descend
```

| Groupe | bit 0 | bit 1 | bit 2 | bit 3 | bit 4 | bit 5 | bit 6 | bit 7 |
|---|---|---|---|---|---|---|---|---|
| `KG_0` | bas | gauche | droite | haut | | | | |
| `KG_1` | ENTER | + | - | × | ÷ | ^ | CLEAR | |
| `KG_6` | F5 | F4 | F3 | F2 | F1 | 2nd | EXIT | MORE |

Les quatre autres groupes sont dans la [référence](reference-touches.md).

### Ne pas se disputer le clavier avec le système

Environ 200 fois par seconde, l'interruption du système balaie elle aussi le clavier par le port 1. Si elle tombe entre l'écriture et la lecture du programme, la lecture est fausse pour cette fois. Deux remèdes :

- demander au système de ne plus lire le clavier tant que le programme s'en charge :

```
        set indicOnly,(iy+indicflags)   ; au debut du programme
        ...
        res indicOnly,(iy+indicflags)   ; avant _getkey, _getky, et avant de quitter
```

- ou couper les interruptions par `di` le temps de la lecture, voire pendant tout le programme ([chapitre 9](09-interruptions.md)).

Tant que `indicOnly` est levé, `_getkey` ne rend plus la main. Un programme qui quitte sans le baisser laisse une calculatrice sourde : plus aucune touche ne répond, et il faut retirer une pile.

### Attendre le relâchement

Un programme qui sort dès que EXIT est enfoncée rend la main alors que la touche est encore appuyée : la calculatrice la relit et agit. Avant de quitter, `cla_relache` attend que plus aucune touche ne soit enfoncée.

```
        call cla_relache
        res indicOnly,(iy+indicflags)
        ret
```

L'exemple [`sprite.asm`](../examples/sprite.asm) déplace un dessin avec les flèches, en diagonale quand deux flèches sont enfoncées.

![sprite](img/sprite.png)

## La touche ON

ON n'est pas dans la grille. Son état se lit sur le bit 3 du port 3 : 0 quand elle est enfoncée. `cla_on` rend Z dans ce cas.

Le système remarque lui aussi l'appui et lève un drapeau. Si le programme rend la main sans le baisser, la calculatrice annonce une interruption :

![ERROR 06 BREAK](img/erreur_break.png)

```
attente:
        call cla_on             ; Z tant que ON est enfoncee
        jr z,attente
        res onInterrupt,(iy+onflags)
        ret
```

L'exemple [`ports.asm`](../examples/ports.asm) sort de cette façon.

## Lequel choisir

- Un menu, une question, une pause : `_getkey`.
- Une boucle simple où une touche à la fois suffit : `_getky`.
- Un jeu où le joueur maintient des touches : le port 1.

## Pour aller plus loin

La documentation de la ROM, dans ce dépôt, décrit le code du système sur ce sujet : [clavier](../../1.6%20firmware%20docu/05_clavier.md).

---
[Sommaire](../README.md) | [Précédent : écrire du texte](04-texte.md) | [Suivant : dessiner](06-dessin.md)
