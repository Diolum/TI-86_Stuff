# 7. Variables de la calculatrice

[Sommaire](../README.md) | [Précédent : dessiner](06-dessin.md) | [Suivant : nombres flottants](08-nombres.md)

Un programme assembleur peut lire, créer, modifier et supprimer les variables de la calculatrice : nombres, chaînes, listes, programmes. C'est le seul moyen de garder une valeur d'un lancement à l'autre, puisque le programme lui-même est recopié neuf à chaque `Asm(`.

Exemple complet : [`compteur.asm`](../examples/compteur.asm), qui compte ses propres lancements dans une chaîne.

![compteur](img/compteur.png)

## Désigner une variable : OP1

Le système désigne une variable par son type et son nom, rangés dans `_OP1`, une zone de 11 octets :

| Octet | Contenu |
|---|---|
| 0 | le type |
| 1 | la longueur du nom, de 1 à 8 |
| 2 et suivants | le nom |

Le plus simple est de préparer ces octets dans le programme et de les recopier d'un coup. `rst 20h` copie 10 octets de l'adresse HL vers OP1 (c'est l'appel `_MOV10TOOP1`, en un seul octet de code).

```
nom:    db T_CHAINE,7,"NBLANCE",0       ; 10 octets en tout

        ld hl,nom
        rst 20h                         ; OP1 = type, longueur, nom
```

Le bloc doit faire 10 octets : avec un nom court, compléter par des zéros.

| Type | Constante | Type | Constante |
|---|---|---|---|
| nombre réel | `T_REEL` (0) | équation | `T_EQUATION` (0Ah) |
| nombre complexe | `T_COMPLEXE` (1) | chaîne | `T_CHAINE` (0Ch) |
| vecteur | `T_VECTEUR` (2) | image | `T_IMAGE` (11h) |
| liste | `T_LISTE` (4) | programme | `T_PROGRAMME` (12h) |
| matrice | `T_MATRICE` (6) | constante | `T_CONSTANTE` (8) |

Majuscules et minuscules comptent dans les noms : `Score` et `SCORE` sont deux variables.

## Chercher : `_FINDSYM`

`rst 10h` (ou `call _FINDSYM`) cherche la variable nommée dans OP1.

- Retenue levée : la variable n'existe pas.
- Sinon : B, D et E donnent l'adresse de ses données, sur trois octets.

```
        ld hl,nom
        rst 20h
        rst 10h
        jr c,absente
        ; ici B:DE = adresse des donnees
```

## Les adresses sur trois octets

Les variables sont réparties dans les pages 1 à 7 de la RAM, et le processeur n'en voit qu'une à la fois, entre `8000h` et `BFFFh`. Une adresse de variable tient donc sur trois octets : elle désigne un octet dans toute la RAM, quelle que soit la page en place.

`_load_ram_ahl` fait le nécessaire : elle prend l'adresse dans A (poids fort) et HL, met la bonne page en place et rend dans HL l'adresse à utiliser.

```
        ld a,b                  ; B:DE -> A:HL
        ex de,hl
        call _load_ram_ahl      ; HL pointe maintenant les donnees
```

Trois précautions :

- **Remettre la page d'origine.** Le programme note la valeur du port 6 avant de commencer et la réécrit à la fin :

```
        in a,(P_PAGE8000)
        ld (page),a
        ...
        ld a,(page)
        out (P_PAGE8000),a
```

- **Ne pas garder l'adresse.** Créer ou supprimer une variable déplace les autres. Après une création ou une suppression, il faut refaire la recherche.
- **Attention au bord de page.** Une variable longue peut commencer dans une page et finir dans la suivante. Pour quelques octets en tête de variable, le risque est faible ; pour parcourir une variable entière, mieux vaut garder l'adresse sur trois octets dans B:DE et lire par `_GETB_AHL`, qui rend dans A l'octet de l'adresse A:HL ; `_inc_ptr_bde` avance B:DE de 1, d'une page à l'autre s'il le faut :

```
        ld a,b                  ; B:DE -> A:HL
        ld h,d
        ld l,e
        push bc
        push de
        call _GETB_AHL          ; A = l'octet
        pop de
        pop bc
        ; ... se servir de A ...
        call _inc_ptr_bde       ; octet suivant
```

## Ce que contiennent les données

| Type | Données |
|---|---|
| réel | 10 octets : le nombre ([chapitre 8](08-nombres.md)) |
| complexe | 20 octets : deux nombres |
| chaîne, programme, équation | la longueur sur 2 octets (poids faible d'abord), puis les octets |
| liste | le nombre d'éléments sur 2 octets, puis 10 octets par élément |
| matrice | le nombre de colonnes, le nombre de lignes, puis 10 octets par élément |
| image | 2 octets (`03F0h`), puis 1 008 octets : 63 lignes de 128 points |

Lire une chaîne revient donc à lire sa longueur, puis ses caractères :

```
        call _load_ram_ahl
        ld c,(hl)               ; longueur (octet bas)
        inc hl
        inc hl                  ; premier caractere
```

## Créer

Chaque type a son appel. Le nom est dans OP1 ; la taille, quand il en faut une, est dans HL. Au retour, B:DE donne l'adresse des données, comme après une recherche.

| Appel | Crée | Entrée |
|---|---|---|
| `_CREATEREAL` | un réel | |
| `_CREATESTRNG` | une chaîne | HL = nombre d'octets |
| `_CREATERLIST` | une liste de réels | HL = nombre d'éléments |
| `_CREATERMAT` | une matrice de réels | H = lignes, L = colonnes |
| `_CREATEPROG` | un programme | HL = nombre d'octets |

La liste complète est dans la [référence](reference-appels.md).

```
        ld hl,nom
        rst 20h
        ld hl,2                 ; une chaine de 2 octets
        call _CREATESTRNG
        ld a,b
        ex de,hl
        call _load_ram_ahl
        inc hl
        inc hl                  ; apres la longueur
        ld (hl),0               ; premier octet
```

Deux points à surveiller :

- **Créer une variable qui existe déjà** en fabrique une seconde du même nom. Il faut d'abord chercher, puis créer seulement si la recherche échoue, ou supprimer l'ancienne.
- **La mémoire peut manquer.** Le système lève alors une erreur et le programme ne reprend pas la main.

## Supprimer : `_delvar`

`_delvar` supprime la variable que la recherche vient de trouver : elle se sert de ce que `_FINDSYM` a laissé dans les registres.

```
        ld hl,nom
        rst 20h
        rst 10h
        call nc,_delvar         ; seulement si elle existe
```

## Une chaîne comme fichier de données

Une chaîne peut contenir n'importe quels octets : c'est le rangement tout trouvé pour un score, une sauvegarde ou des niveaux de jeu.

- **Garder un score.** `compteur.asm` montre la marche : chercher, créer si absente, lire, modifier sur place. La chaîne apparaît dans le menu MEM de la calculatrice et s'efface comme n'importe quelle variable.
- **Fournir des données avec le programme.** `asm86.py --chaine` assemble un fichier en variable chaîne (`.86s`) au lieu d'un programme. Le programme principal la cherche au lancement et y lit ses tables. C'est la façon de dépasser les 8 984 octets d'un programme : le code reste dans le programme, les données vont dans une ou plusieurs chaînes.

## Les appels testés

`_FINDSYM`, `_CREATESTRNG`, `_CREATEREAL`, `_delvar`, `_load_ram_ahl`, `_GETB_AHL` et `_inc_ptr_bde` ont été essayés tels qu'ils sont décrits ici. Les autres créations portent les entrées que donne Texas Instruments ; elles n'ont pas été essayées une par une.

## Pour aller plus loin

La documentation de la ROM, dans ce dépôt, décrit le code du système sur ce sujet : [variables](../../1.6%20firmware%20docu/27_variables.md).

---
[Sommaire](../README.md) | [Précédent : dessiner](06-dessin.md) | [Suivant : nombres flottants](08-nombres.md)
