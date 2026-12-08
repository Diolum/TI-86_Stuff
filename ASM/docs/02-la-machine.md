# 2. La machine

[Sommaire](../README.md) | [Précédent : démarrer](01-demarrer.md) | [Suivant : le Z80 en bref](03-z80.md)

Un programme assembleur parle directement au matériel. Ce chapitre décrit ce matériel et ce que le système laisse à la disposition d'un programme.

## En bref

| | |
|---|---|
| Processeur | Z80 à 6 MHz |
| Mémoire vive | 128 Ko, en 8 pages de 16 Ko ; environ 96 Ko pour l'utilisateur |
| Mémoire morte | 256 Ko, en 16 pages de 16 Ko |
| Écran | 128 × 64 points, noir ou blanc, sans niveaux de gris |
| Clavier | 49 touches en grille, plus la touche ON |
| Liaison | une prise link à deux fils |

## La mémoire vue par le processeur

Le Z80 ne voit que 64 Ko à la fois. Ces 64 Ko sont découpés en quatre tranches de 16 Ko :

| Adresses | Contenu | Réglé par |
|---|---|---|
| `0000h` à `3FFFh` | page 0 de la ROM, toujours là : démarrage, interruptions, cœur du système | |
| `4000h` à `7FFFh` | une page de ROM au choix | port 5 |
| `8000h` à `BFFFh` | une page de RAM au choix | port 6 |
| `C000h` à `FFFFh` | page 0 de la RAM, toujours là : variables du système, programme en cours, pile, écran | |

Pendant qu'un programme tourne, la deuxième tranche montre la page 13 de la ROM. Cette page contient la table des appels du système : chaque routine utile y a une entrée à une adresse fixe, la même d'une version de ROM à l'autre. `call _puts` s'assemble en `call 4A37h`, une entrée de cette table.

La troisième tranche montre la page 1 de la RAM. Les variables de l'utilisateur (nombres, listes, programmes) sont réparties dans les pages 1 à 7 : pour en lire une, un programme fait venir la bonne page dans cette tranche. Le [chapitre 7](07-variables.md) montre comment.

## La page 0 de la RAM

C'est là que vit le programme.

| Adresses | Contenu |
|---|---|
| `C000h` à `D747h` | variables du système : curseur, registres de calcul, tampons, drapeaux |
| `C9FAh` à `CDF9h` | dans cette zone, le tampon du graphe (`_plotSScreen`), 1 024 octets |
| `D748h` à `FA6Fh` | la place du programme assembleur : 8 984 octets |
| `FA70h` à `FBFFh` | la pile du processeur, qui descend depuis le haut de cette zone, juste sous l'écran |
| `FC00h` à `FFFFh` | la mémoire de l'écran : 1 024 octets |

## Comment un programme est lancé

Un programme assembleur est une variable de type programme dont le contenu commence par les deux octets `8Eh 28h`, suivis du code machine. `asm86.py` écrit ces deux octets lui-même.

À la commande `Asm(NOM)`, le système :

1. cherche la variable et vérifie que c'est un programme ;
2. recopie son code à l'adresse `D748h`, que Texas Instruments nomme `_asm_exec_ram` ;
3. saute à cette adresse.

Le programme s'exécute donc toujours à `D748h`, quel que soit l'endroit où la variable est rangée. C'est pour cela que tout source commence par `org _asm_exec_ram`. Il se termine par `ret`, qui rend la main au système.

Conséquences pratiques :

- **Le programme est en mémoire vive.** Il peut contenir ses propres variables et les modifier : `compteur: db 0` suivi de `ld (compteur),a` fonctionne.
- **Ces modifications sont perdues à la sortie.** Au prochain lancement, le système recopie le code d'origine. Pour garder un score, il faut une variable de la calculatrice ([chapitre 7](07-variables.md)).
- **La taille est limitée.** La zone va de `D748h` à `FA70h`, soit 8 984 octets. Un code plus long déborderait sur la pile. `asm86.py` prévient quand la limite est dépassée. Les applications de Texas Instruments qui s'installent dans les menus (Finance, Infstats) prennent leur place en haut de cette zone : installées toutes les deux, elles laissent 6 950 octets ([chapitre 11](11-bonnes-pratiques.md)).
- **Les deux exemplaires coûtent de la mémoire.** La variable occupe sa taille dans la mémoire de l'utilisateur, et sa copie de travail occupe la zone `D748h`.

## L'état à l'entrée du programme

Relevé au premier octet d'un programme lancé par `Asm(` :

| | Valeur | Ce que cela veut dire |
|---|---|---|
| IY | `C3E5h` | base des drapeaux du système. Le système s'en sert sans cesse : un programme qui modifie IY doit le remettre avant tout appel et avant de sortir |
| SP | vers `FBDCh` | environ 360 octets de pile disponibles |
| Port 5 | `0Dh` | la table des appels est en place |
| Port 6 | `41h` | la page 1 de la RAM est en `8000h` |
| Interruptions | permises | le système lit le clavier et fait tourner son indicateur d'activité environ 200 fois par seconde |

## L'écran

L'écran n'a pas de mémoire à lui : il affiche en continu les 1 024 octets qui commencent en `FC00h`. Écrire un octet à cet endroit change huit points à l'écran, tout de suite.

- Une ligne de points occupe 16 octets ; il y a 64 lignes.
- Dans un octet, le bit 7 est le point de gauche, le bit 0 celui de droite.
- Un bit à 1 donne un point noir.

L'octet du point (x, y) est donc à l'adresse `FC00h + 16 × y + x / 8`, et son bit est `7 - (x modulo 8)`.

```
        ld hl,ECRAN+10*16       ; debut de la ligne 10
        ld (hl),0FFh            ; huit points noirs a gauche de l'ecran
```

Le système propose deux polices pour écrire du texte ([chapitre 4](04-texte.md)). Pour dessiner, le plus simple et le plus rapide est d'écrire directement dans cette mémoire ([chapitre 6](06-dessin.md)).

## Le temps

À 6 MHz, le Z80 exécute plusieurs centaines de milliers d'instructions par seconde. Chaque instruction coûte un nombre connu de cycles d'horloge (4 pour les plus courtes, 21 pour un octet copié par `ldir`), et un cycle dure 1/6 de microseconde. Effacer l'écran par `ldir` prend ainsi environ 3,6 millisecondes.

Une interruption d'horloge arrive environ 200 fois par seconde. Elle sert de base de temps aux programmes ([chapitre 9](09-interruptions.md)).

## Versions de ROM

Pour un programme, la version de la ROM importe peu : les entrées de la table des appels ne bougent pas d'une version à l'autre. Les exemples de ce dossier ont tourné avec les versions 1.2 et 1.6.

Le numéro se lit sur la calculatrice : 2nd MORE ouvre l'écran MODE, puis ALPHA et la touche 6 (la lettre S) affichent `Enter self test?` et, dessous, le numéro. EXIT en sort sans rien changer. Il ne faut surtout pas répondre par ENTER : l'autotest efface toute la mémoire.

## Pour aller plus loin

La documentation de la ROM, dans ce dépôt, décrit le code du système sur ce sujet : [mémoire et pagination](../../1.6%20firmware%20docu/02_memoire_et_pagination.md), [carte de la mémoire](../../1.6%20firmware%20docu/20_carte_de_la_memoire.md), [programmes assembleur](../../1.6%20firmware%20docu/13_programmes_assembleur.md).

---
[Sommaire](../README.md) | [Précédent : démarrer](01-demarrer.md) | [Suivant : le Z80 en bref](03-z80.md)
