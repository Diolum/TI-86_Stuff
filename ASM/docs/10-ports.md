# 10. Ports

[Sommaire](../README.md) | [Précédent : interruptions](09-interruptions.md) | [Suivant : bonnes pratiques](11-bonnes-pratiques.md)

Le processeur commande le matériel par huit ports, lus par `in a,(n)` et écrits par `out (n),a`. `ti86.inc` leur donne un nom.

| Port | Nom | Rôle | Pour un programme |
|---|---|---|---|
| 0 | `P_ECRAN` | adresse de la mémoire affichée | utile |
| 1 | `P_CLAVIER` | clavier | utile |
| 2 | `P_CONTRASTE` | contraste de l'écran | utile |
| 3 | `P_ON` | interruptions, touche ON, allumage de l'écran | lecture utile |
| 4 | `P_ALIM` | alimentation et horloge | ne pas y toucher |
| 5 | `P_PAGE4000` | page visible de `4000h` à `7FFFh` | à laisser au système |
| 6 | `P_PAGE8000` | page visible de `8000h` à `BFFFh` | utile, avec précaution |
| 7 | `P_LINK` | prise link | utile |

Exemple complet : [`ports.asm`](../examples/ports.asm), qui règle le contraste et lit la touche ON.

![ports](img/ports.png)

## Port 0 : où l'écran va chercher son image

L'écran affiche 1 024 octets de la mémoire vive. Le port 0 dit lesquels : la valeur écrite, de `00h` à `3Fh`, place le début de l'image à l'adresse `C000h + 256 × valeur`. Seuls les six bits bas comptent : la ROM écrit `7Ch` au démarrage, ce qui donne `FC00h` comme `3Ch`.

Le port ne se lit pas.

L'intérêt est de changer d'image sans rien copier. Le programme dessine dans une zone à lui, alignée sur 256 octets, puis demande à l'écran de la montrer :

```
        ld a,HIGH(image)        ; l'adresse est C000h + 256 x n : la valeur a ecrire est n
        and 3Fh
        out (P_ECRAN),a
        ...
        ld a,7Ch                ; avant de quitter : la valeur d'origine
        out (P_ECRAN),a
        ret

        align 256
image:  ds 1024
```

Avec deux zones, le programme dessine dans l'une pendant que l'écran montre l'autre, puis échange : l'image change d'un coup, sans copie.

Les routines d'affichage du système continuent d'écrire en `FC00h`. Tant que l'écran regarde ailleurs, leur texte ne se voit pas.

## Port 1 : le clavier

Écriture : un bit par groupe de touches, 0 pour choisir le groupe. Lecture : un bit par ligne, 0 pour une touche enfoncée. Le [chapitre 5](05-clavier.md) explique la méthode et `lib/clavier.asm` la contient.

Après une lecture, le port doit revenir à `FFh` (aucun groupe choisi). `cla_groupe` le fait.

## Port 2 : le contraste

Écriture seulement : une valeur de 0 (clair) à 31 (sombre). Le système garde la valeur courante dans l'octet `_contraste` ; le port ne se relit pas.

```
        ld a,(_contraste)
        inc a
        ld (_contraste),a       ; pour que le systeme connaisse la nouvelle valeur
        out (P_CONTRASTE),a
```

Le programme doit vérifier lui-même que la valeur reste entre 0 et 31.

## Port 3 : interruptions et touche ON

Lecture :

| Bit | Sens |
|---|---|
| 0 | une interruption de la touche ON est en attente |
| 1 | une interruption de l'horloge est en attente |
| 3 | état de la touche ON : 0 quand elle est enfoncée |

```
        in a,(P_ON)
        bit 3,a
        jr z,on_enfoncee
```

Écriture : les bits 0 et 1 autorisent les deux interruptions, le bit 3 allume l'écran. En marche normale, la ROM y laisse `0Bh`. Un programme n'a pas de raison d'écrire sur ce port tant qu'il laisse le système gérer les interruptions.

## Port 4 : alimentation

La ROM y écrit `57h` au démarrage et `56h` au réveil. Le rôle de chaque bit n'est pas établi. Ne pas y écrire.

## Ports 5 et 6 : les pages de mémoire

Le processeur ne voit que 64 Ko à la fois. Deux fenêtres de 16 Ko montrent une page au choix ([chapitre 2](02-la-machine.md)).

| Valeur écrite | Page montrée |
|---|---|
| `00h` à `0Fh` | page 0 à 15 de la ROM |
| `40h` à `47h` | page 0 à 7 de la RAM |

Les deux ports se relisent : `in a,(P_PAGE8000)` donne la page en place.

- **Port 5** (`4000h` à `7FFFh`) : pendant un programme, il montre la page `0Dh` de la ROM, celle de la table des appels. Tous les `call _xxx` passent par elle. La changer, c'est perdre les appels du système.
- **Port 6** (`8000h` à `BFFFh`) : il montre une page de la RAM, celle des variables. Un programme le change pour lire une variable ([chapitre 7](07-variables.md)), par `_load_ram_ahl` de préférence, et le remet à sa valeur d'origine ensuite.

```
        in a,(P_PAGE8000)
        push af
        ; ... travailler dans une autre page ...
        pop af
        out (P_PAGE8000),a
```

La page 0 de la RAM est déjà visible en permanence de `C000h` à `FFFFh` : la mettre aussi en `8000h` montre la même mémoire à deux adresses.

## Port 7 : la prise link

La prise a deux fils de données, que la calculatrice et l'appareil d'en face peuvent tirer à la masse.

| Sens | Valeur | Effet |
|---|---|---|
| lecture | bit 0 | fil rouge : 1 au repos, 0 quand il est tiré |
| lecture | bit 1 | fil blanc : 1 au repos, 0 quand il est tiré |
| écriture | `C0h` | repos : les deux fils sont lâchés |
| écriture | `D4h` | tire le fil rouge |
| écriture | `E8h` | tire le fil blanc |
| écriture | `FCh` | tire les deux |

C'est par là que passent les transferts avec l'ordinateur, et un programme peut s'en servir pour dialoguer avec une autre calculatrice ou un montage électronique. Ces valeurs sont celles que la ROM emploie ; aucun programme de ce dossier ne s'en sert, et elles n'ont pas été essayées ici.

## Ce qui a été essayé

Les ports 0, 1, 2 et 6, ainsi que la lecture de la touche ON sur le port 3, ont été essayés dans des programmes. Le reste du chapitre décrit ce que fait le code de la ROM.

## Pour aller plus loin

La documentation de la ROM, dans ce dépôt, décrit le code du système sur ce sujet : [les huit ports](../../1.6%20firmware%20docu/03_les_ports.md), [port link](../../1.6%20firmware%20docu/08_port_link.md).

---
[Sommaire](../README.md) | [Précédent : interruptions](09-interruptions.md) | [Suivant : bonnes pratiques](11-bonnes-pratiques.md)
