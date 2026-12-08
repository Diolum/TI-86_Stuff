# Référence : bibliothèque `lib/`

[Sommaire](../README.md) | [Précédent : caractères](reference-caracteres.md) | [Suivant : assembleur](reference-assembleur.md)

Trois fichiers de routines à inclure dans un programme. Ils se placent après le code, avec les autres routines :

```
        include "ti86.inc"
        org _asm_exec_ram
        ; ... le programme ...
        ret

        include "ecran.asm"
        include "clavier.asm"
        include "outils.asm"
```

`asm86.py` trouve ces fichiers tout seul dans `lib/`. Chaque fichier est inclus en entier : son poids s'ajoute au programme.

| Fichier | Poids | Contenu |
|---|---|---|
| `ecran.asm` | 182 octets | points, traits, cadre, sprite, image de travail |
| `clavier.asm` | 27 octets | lecture directe du clavier, touche ON |
| `outils.asm` | 99 octets | hexadécimal, décimal, hasard, attente, multiplication, division |

Un programme à l'étroit peut recopier les seules routines dont il se sert.

## `ecran.asm`

Coordonnées : B = x, de 0 (gauche) à 127 ; C = y, de 0 (haut) à 63. Aucune routine ne vérifie les coordonnées.

Les routines dessinent dans l'image dont l'adresse est rangée dans le mot `ecr_base`. Il vaut `ECRAN` au départ ; un programme y met l'adresse d'une autre zone de 1 024 octets pour dessiner hors de l'écran ([chapitre 6](06-dessin.md)).

| Routine | Entrée | Sortie, effet | Registres gardés |
|---|---|---|---|
| `ecr_adr` | B = x, C = y | HL = adresse de l'octet du point, A = masque du point | BC, DE |
| `ecr_allume` | B = x, C = y | noircit le point | BC, DE |
| `ecr_eteint` | B = x, C = y | blanchit le point | BC, DE |
| `ecr_inverse` | B = x, C = y | inverse le point | BC, DE |
| `ecr_teste` | B = x, C = y | Z si le point est blanc, NZ s'il est noir | BC, DE |
| `ecr_ligne_h` | B = x, C = y, D = longueur, de 1 à 128 | trait vers la droite | C, E |
| `ecr_ligne_v` | B = x, C = y, D = longueur, de 1 à 64 | trait vers le bas | B, E |
| `ecr_cadre` | B = x, C = y, D = largeur, E = hauteur, 2 au moins | rectangle vide | aucun |
| `ecr_efface` | | met l'image à zéro | aucun |
| `ecr_copie` | | recopie l'image de travail dans l'écran (3,6 ms environ) | aucun |
| `ecr_sprite8` | B = x, de 0 à 120 ; C = y, de 0 à 56 ; HL = dessin | trace un dessin de 8 × 8 points en inversant les points | aucun |

Le dessin d'un sprite tient en 8 octets, un par ligne, le bit 7 à gauche. Comme le tracé inverse les points, un second appel au même endroit efface le dessin.

## `clavier.asm`

| Routine | Entrée | Sortie, effet | Registres gardés |
|---|---|---|---|
| `cla_groupe` | A = masque du groupe (`KG_0` à `KG_6`) | A = touches du groupe, un bit à 1 par touche enfoncée | BC, DE, HL |
| `cla_relache` | | attend que plus aucune touche ne soit enfoncée | BC, DE, HL |
| `cla_on` | | Z si la touche ON est enfoncée | tous sauf A |

Plusieurs groupes peuvent être lus d'un coup en combinant leurs masques par `and` : `ld a,KG_0 & KG_6` lit les flèches et les touches de fonction ensemble, au prix de ne plus savoir de quel groupe vient un bit. Le masque `00h` choisit tous les groupes : c'est ce que fait `cla_relache`.

Les bits de chaque groupe sont dans la [référence des touches](reference-touches.md), la méthode au [chapitre 5](05-clavier.md).

## `outils.asm`

| Routine | Entrée | Sortie, effet | Registres gardés |
|---|---|---|---|
| `out_hex` | A | écrit A en hexadécimal, 2 caractères, au curseur | BC, DE, HL |
| `out_dec` | HL | écrit HL en décimal sur 5 caractères, cadré à droite | aucun |
| `out_alea` | | A = nombre au hasard, de 0 à 255 | BC, DE |
| `out_alea_depart` | | choisit un point de départ différent à chaque lancement | BC, DE |
| `out_attend` | A = nombre d'interruptions | attend ; A = 200 fait une seconde environ | BC, DE, HL |
| `out_mul8` | H, E | HL = H × E | BC |
| `out_div8` | HL, C = diviseur de 1 à 255 | HL = quotient, A = reste | C, DE |

### Le hasard

`out_alea` parcourt une suite de 65 535 valeurs avant de recommencer. Sans autre précaution, elle part du même point à chaque lancement et un jeu se déroule toujours pareil. `out_alea_depart`, appelée une fois au début, tire le point de départ du registre R du processeur ; l'appeler après une attente de touche le rend plus imprévisible encore, puisque le moment de l'appui change.

Pour un nombre entre 0 et N - 1 quand N est une puissance de 2, un masque suffit :

```
        call out_alea
        and 7                   ; de 0 a 7
```

Pour un N quelconque, `out_div8` donne le reste :

```
        call out_alea
        ld l,a
        ld h,0
        ld c,10
        call out_div8           ; A = reste : de 0 a 9
```

### L'attente

`out_attend` exécute un `halt` par interruption : les interruptions doivent être permises. Le compte se fait sur 8 bits : A = 0 attend 256 interruptions.

---
[Sommaire](../README.md) | [Précédent : caractères](reference-caracteres.md) | [Suivant : assembleur](reference-assembleur.md)
