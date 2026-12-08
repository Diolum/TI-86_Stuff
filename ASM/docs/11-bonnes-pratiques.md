# 11. Bonnes pratiques

[Sommaire](../README.md) | [Précédent : ports](10-ports.md) | [Suivant : dépannage](12-depannage.md)

Un programme assembleur n'a aucun garde-fou : une erreur ne donne pas de message, elle fige la calculatrice ou efface sa mémoire. Les habitudes de ce chapitre évitent la plupart des accidents.

## Rendre la calculatrice comme on l'a trouvée

Avant le `ret` final, le programme défait ce qu'il a fait.

| Si le programme a... | Avant de quitter |
|---|---|
| levé `textInverse` | `res textInverse,(iy+textflags)` |
| levé `textwrite` | `res textwrite,(iy+new_grf_flgs)` |
| levé `indicOnly` | `res indicOnly,(iy+indicflags)` |
| dessiné dans `_plotSScreen` | `set graphdraw,(iy+graphflags)` |
| changé le port 6 | remettre la valeur lue au début |
| changé le port 0 | `ld a,7Ch` puis `out (P_ECRAN),a` |
| coupé les interruptions | `ei` |
| lu la touche ON | attendre son relâchement, puis `res onInterrupt,(iy+onflags)` |
| lu le clavier par le port 1 | `call cla_relache` |
| installé une routine sous interruption pour lui seul | `res alt_int,(iy+exceptionflg)` |
| rempli l'écran | `call _clrScrn` puis `call _homeUp` |

Le plus sûr est de n'avoir qu'une sortie : une étiquette `quitter:` qui fait tout le ménage, et vers laquelle sautent tous les chemins de fin. Le [squelette](../modele/squelette.asm) est construit ainsi.

## Garder IY

IY pointe sur les drapeaux du système, et toutes les routines de la ROM comptent dessus, celle des interruptions comprise. Un programme qui veut s'en servir doit couper les interruptions, n'appeler aucune routine du système pendant ce temps, et remettre la valeur d'origine :

```
        di
        push iy
        ; ... IY libre, sans aucun appel au systeme ...
        pop iy
        ei
```

## La pile

- Autant de `pop` que de `push` sur chaque chemin, y compris les sorties anticipées d'un sous-programme.
- La pile n'est pas grande : environ 360 octets séparent `FA70h` de son sommet au lancement, soit 180 adresses de retour, moins ce que consomment les routines du système. Des appels imbriqués sur quelques dizaines de niveaux passent ; une récursion profonde descend sur la zone des programmes.
- Pour sortir du programme depuis un sous-programme profond, une méthode sûre est de noter SP au départ et de le rétablir :

```
        ld (pile),sp            ; au debut du programme
        ...
quitter:
        ld sp,(pile)            ; depuis n'importe ou
        ; ... menage ...
        ret
pile:   dw 0
```

## Ce que modifient les appels du système

Sauf indication contraire, un appel du système peut modifier A, BC, DE et HL. Ce qui doit survivre à l'appel se met de côté :

```
        push bc
        push hl
        call _putc
        pop hl
        pop bc
```

Les routines de `lib/` disent dans leur en-tête ce qu'elles gardent.

## La taille

- La zone des programmes va de `D748h` à `FA70h` : 8 984 octets, code et données ensemble. `asm86.py` prévient au-delà.
- Le haut de cette zone sert aussi aux applications de Texas Instruments qui s'installent dans les menus (Finance, Infstats). Installées toutes les deux, elles occupent 2 034 octets sous `FA70h` : il reste 6 950 octets. Le mot rangé en `ASM_PLAFOND` donne l'adresse à ne pas atteindre ; il vaut `FA70h` quand rien n'est installé.
- Les grosses données (niveaux, images) peuvent vivre dans des variables chaîne, lues au lancement ([chapitre 7](07-variables.md)).
- `ds` produit de vrais octets dans le fichier. Un tampon de 1 024 octets coûte 1 024 octets de mémoire, deux fois pendant l'exécution : dans la variable du programme et dans sa copie en `D748h`.
- Une zone de travail qui n'a pas besoin de valeur de départ peut se placer après la fin du programme, sans rien ajouter au fichier. Le programme vérifie au lancement que la place existe :

```
        ld hl,(ASM_PLAFOND)     ; l'adresse a ne pas atteindre
        ld de,tampon+1024       ; la fin de la zone de travail
        or a
        sbc hl,de
        jr c,pas_de_place       ; retenue : la zone deborderait
        ...
fin_du_programme:
tampon  equ fin_du_programme    ; 1 024 octets de travail, hors du fichier
```

## Le programme est recopié à chaque lancement

`Asm(` recopie la variable du programme en `D748h`. Ce que le programme modifie dans ses propres données est donc perdu à la fin : au lancement suivant, tout a repris sa valeur d'origine. C'est commode (pas d'initialisation à refaire) et c'est la raison pour laquelle un score se garde dans une variable.

## La vitesse

- Mesurer avant d'optimiser : le listing (`-l`) donne les adresses et la taille de chaque routine.
- Dans les boucles, préférer HL à IX et IY, les registres aux cases mémoire, `djnz` aux compteurs sur 16 bits.
- Multiplier ou diviser par 2 se fait par décalage (`add a,a`, `add hl,hl`, `srl a`).
- Une table précalculée remplace souvent un calcul : 64 adresses de début de ligne, un sinus, des masques de bits.
- Écrire à l'écran par octets entiers plutôt que par points ([chapitre 6](06-dessin.md)).
- Les interruptions prennent du temps 200 fois par seconde. `set indicOnly,(iy+indicflags)` les raccourcit ; `di` les supprime.

## L'organisation du source

- Un `include "ti86.inc"` en tête, les `include` des bibliothèques à la fin, après le dernier `ret`.
- Des noms plutôt que des nombres : `ECRAN+16*ligne`, `K_ENTER`, `LARGEUR equ 128`.
- Un commentaire en tête de chaque routine : ce qu'elle attend, ce qu'elle rend, ce qu'elle modifie.
- Les étiquettes locales (commençant par un point) évitent d'inventer cent noms de boucles :

```
efface_ligne:
        ld b,16
.boucle:
        ld (hl),0
        inc hl
        djnz .boucle
        ret
```

## Essayer sans risque

- Garder une sauvegarde de la mémoire de la calculatrice sur l'ordinateur avant d'essayer un programme neuf : un plantage peut tout effacer.
- Essayer d'abord dans un émulateur, qui montre les registres et la mémoire pas à pas ([chapitre 1](01-demarrer.md)).
- Avancer par petits pas : assembler et lancer après chaque ajout. Une erreur se trouve vite dans dix lignes neuves, difficilement dans deux cents.

## Avant de publier un programme

- Dire sur quelle version de ROM il a tourné.
- Fournir le source, le fichier `.86p`, et une ligne sur la façon de le lancer.
- Signaler les variables qu'il crée et ce qu'il laisse derrière lui (une routine sous interruption, par exemple).

---
[Sommaire](../README.md) | [Précédent : ports](10-ports.md) | [Suivant : dépannage](12-depannage.md)
