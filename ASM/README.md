# ASM : programmer la TI-86 en assembleur

Tout ce qu'il faut pour écrire un programme en langage machine pour la calculatrice TI-86 et le voir tourner : un assembleur qui écrit directement le fichier à envoyer, le fichier des adresses du système, une petite bibliothèque, onze exemples commentés et une documentation qui part de zéro.

Ce SDK ne demande que Python 3. Il n'y a rien à compiler ni à installer. Les programmes s'essaient dans l'[émulateur du dépôt](../TI86_Emulateur/README.md) ou sur une vraie calculatrice.

| | |
|---|---|
| ![bonjour](docs/img/bonjour.png) | ![pixels](docs/img/pixels.png) |
| ![mur](docs/img/mur.png) | ![calcul](docs/img/calcul.png) |

## En cinq minutes

Depuis le dossier `ASM` :

```
python3 tools/asm86.py examples/bonjour.asm
```

La commande écrit `examples/BONJOUR.86p`. Ce fichier s'envoie à la calculatrice avec un logiciel de transfert, ou se charge dans un émulateur. Sur l'écran de calcul, le programme se lance par :

```
Asm(BONJOUR)
```

`Asm(` se trouve dans le catalogue (2nd CUSTOM), le nom du programme dans PRGM puis NAMES. Le [chapitre 1](docs/01-demarrer.md) détaille chaque étape, câble et émulateurs compris.

## Contenu du dossier

| Dossier | Contenu |
|---|---|
| [`docs/`](docs/) | la documentation, à lire dans l'ordre ou par thème |
| [`tools/asm86.py`](tools/asm86.py) | l'assembleur Z80 : source `.asm` en entrée, fichier `.86p` en sortie ; listing, étiquettes pour l'émulateur, textes accentués convertis dans le code de la calculatrice |
| [`tools/ti86file.py`](tools/ti86file.py) | lecture et écriture des fichiers `.86p`, `.86s` et `.86g` |
| [`include/ti86.inc`](include/ti86.inc) | adresses des routines du système, variables, ports, drapeaux, codes des touches |
| [`lib/`](lib/) | routines prêtes à inclure : dessin, clavier, outils |
| [`examples/`](examples/) | onze programmes commentés, du premier texte au petit jeu ; les fichiers assemblés sont dans `examples/bin/` |
| [`modele/squelette.asm`](modele/squelette.asm) | point de départ d'un nouveau programme |
| [`construire.py`](construire.py) | assemble tous les exemples d'un coup |

## La documentation

Pour apprendre, dans l'ordre :

1. [Démarrer](docs/01-demarrer.md) : outils, premier programme, envoi, lancement
2. [La machine](docs/02-la-machine.md) : processeur, mémoire, écran, ce que le système prête à un programme
3. [Le Z80 en bref](docs/03-z80.md) : registres, instructions, boucles, sous-programmes
4. [Écrire du texte](docs/04-texte.md) : grande et petite police, nombres, inverse vidéo
5. [Lire le clavier](docs/05-clavier.md) : attendre une touche, ou lire plusieurs touches à la fois
6. [Dessiner](docs/06-dessin.md) : points, traits, sprites, animation sans scintillement
7. [Variables de la calculatrice](docs/07-variables.md) : chercher, lire, créer, garder un score
8. [Nombres flottants](docs/08-nombres.md) : calculer avec les routines de la calculatrice
9. [Interruptions et temps](docs/09-interruptions.md) : cadence, attente, routine qui tourne en fond
10. [Les ports](docs/10-ports.md) : écran, clavier, contraste, touche ON, pages de mémoire, link
11. [Bonnes pratiques](docs/11-bonnes-pratiques.md) : sortir proprement, pièges, vitesse, taille
12. [Dépannage](docs/12-depannage.md) : erreurs de l'assembleur, programme qui plante

Pour chercher :

- [Appels du système](docs/reference-appels.md)
- [Mémoire et drapeaux](docs/reference-memoire.md)
- [Touches](docs/reference-touches.md)
- [Caractères](docs/reference-caracteres.md)
- [Bibliothèque `lib/`](docs/reference-bibliotheque.md)
- [Assembleur `asm86.py`](docs/reference-assembleur.md)
- [Fichiers `.86p`, `.86s`, `.86g`](docs/reference-fichiers.md)

## Les exemples

| Programme | Ce qu'il montre | Chapitre |
|---|---|---|
| [`bonjour.asm`](examples/bonjour.asm) | le plus petit programme utile | 1 |
| [`touches.asm`](examples/touches.asm) | le code de chaque touche | 5 |
| [`texte.asm`](examples/texte.asm) | les deux polices, le curseur, l'inverse vidéo, un nombre | 4 |
| [`pixels.asm`](examples/pixels.asm) | points, cadre, écriture directe dans l'écran | 6 |
| [`sprite.asm`](examples/sprite.asm) | un dessin déplacé aux flèches | 5 et 6 |
| [`rebond.asm`](examples/rebond.asm) | une animation dessinée hors de l'écran | 6 |
| [`compteur.asm`](examples/compteur.asm) | une valeur gardée d'un lancement à l'autre | 7 |
| [`calcul.asm`](examples/calcul.asm) | racine, produit, quotient, hasard, variable réelle | 8 |
| [`horloge.asm`](examples/horloge.asm) | une routine sous interruption qui survit au programme | 9 |
| [`ports.asm`](examples/ports.asm) | contraste et touche ON | 10 |
| [`mur.asm`](examples/mur.asm) | un petit jeu : balle, raquette, score | 6 |

## Ce qui a été vérifié

- **Les adresses.** Celles des routines et des variables du système viennent des fichiers d'en-tête publiés par Texas Instruments en 1997. `ti86.inc` est fabriqué à partir de ces fichiers, puis relu par l'assembleur : les 621 noms d'origine y figurent avec la même valeur.
- **Les appels.** Chaque appel marqué « essayé » dans `ti86.inc` et dans la [référence](docs/reference-appels.md) a été lancé dans un programme, et son effet relevé à l'écran ou en mémoire. Les autres portent le nom et l'adresse que leur donne Texas Instruments, sans essai.
- **Les exemples.** Les onze programmes et le squelette ont tourné dans l'émulateur du dépôt, avec les ROM 1.2 et 1.6. Les captures de la documentation viennent de ces essais.
- **La documentation.** Les extraits de code des chapitres ont tous été passés à l'assembleur.
- **L'assembleur.** 1 780 instructions, tous préfixes compris, ont été désassemblées par un outil indépendant, réassemblées par `asm86.py` et comparées octet par octet. Deux écritures non documentées sont refusées (`in f,(c)` et `out (c),0`).
- **Ce qui ne l'a pas été.** Rien de ce dossier n'a été essayé sur une vraie calculatrice, ni avec d'autres versions de ROM que 1.2 et 1.6. La cadence des interruptions dépend du matériel : les durées données sont des ordres de grandeur.

Comme le reste du dépôt, ce dossier a été écrit avec une IA. Ce qu'il affirme s'appuie sur les essais décrits ci-dessus et sur les sources ci-dessous.

## Dans le reste du dépôt

| Dossier | Ce qu'un programmeur y trouve |
|---|---|
| [`TI86_Emulateur/`](../TI86_Emulateur/README.md) | l'émulateur : listing désassemblé du code en cours, mémoire, points d'arrêt, câble link pour charger un `.86p` |
| [`FIRMWARES & PROGS/`](../FIRMWARES%20%26%20PROGS/) | les images de ROM à donner à l'émulateur |
| [`1.6 firmware docu/`](../1.6%20firmware%20docu/README.md) | la documentation de la ROM : pour savoir ce que fait une routine du système au-delà de ce qui est résumé ici |

## Sources et liens

- Fichiers d'en-tête de Texas Instruments pour la TI-86 (`ti86asm.inc`, `ti86abs.inc`, `ti86math.inc`, `ti86ops.inc`, 1997) : les noms et les adresses du système.
- [ticalc.org, page de la TI-86](https://ticalc.org/basics/calculators/ti-86.html) : caractéristiques, guides, archives de programmes.
- [ticalc.org, 86ports.txt](https://www.ticalc.org/pub/text/calcinfo/86ports.txt) : notes d'époque sur les ports.
- Archives de la liste assembly-86 de ticalc.org sur la cadence des interruptions : [200 par seconde avec des piles neuves](https://www.ticalc.org/archives/oldmail/assembly-86/1998_November/msg00153.html), [une mesure à 175 environ](https://www.ticalc.org/archives/oldmail/assembly-83/2001_November/msg00522.html).
- [ticalc.org, câbles](https://ticalc.org/hardware/cables) et [liste des émulateurs](https://ticalc.org/programming/emulators/software.html).
- [TiLP](https://github.com/debrouxl/tilp) : transfert entre l'ordinateur et la calculatrice.
- [TilEm](https://sourceforge.net/projects/tilem/) et [Wabbitemu](https://github.com/sputt/wabbitemu) : émulateurs.
- [spasm-ng](https://github.com/alberthdev/spasm-ng) : un autre assembleur, qui sait écrire les fichiers `.86p`.

Texas Instruments et TI-86 sont des marques de Texas Instruments. Ce projet est indépendant de Texas Instruments.
