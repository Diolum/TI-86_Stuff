# 1. Démarrer

[Sommaire](../README.md) | [Suivant : la machine](02-la-machine.md)

Ce chapitre mène au premier programme qui s'exécute sur la calculatrice. Aucune connaissance de l'assembleur n'est supposée.

## Ce qu'il faut

| | Rôle | Remarques |
|---|---|---|
| Une TI-86, ou un émulateur | faire tourner le programme | la calculatrice sait lancer un programme assembleur sans rien y ajouter |
| Un ordinateur avec Python 3 | assembler | Windows, macOS ou Linux ; aucune bibliothèque à installer |
| Un éditeur de texte | écrire le source | n'importe lequel, pourvu qu'il enregistre du texte brut |
| Un câble et un logiciel de transfert | envoyer le fichier à une vraie calculatrice | inutile avec un émulateur |

Vérifier Python :

```
python3 --version
```

Sous Windows, la commande s'appelle souvent `python` ou `py`. Toute version 3 récente convient.

## Assembler le premier programme

Depuis le dossier `ASM` :

```
python3 tools/asm86.py examples/bonjour.asm
```

L'assembleur répond par une ligne :

```
examples/BONJOUR.86p : 38 octets de D748h a D76Dh, variable BONJOUR
```

`BONJOUR.86p` est le fichier à donner à la calculatrice. Il contient une variable de type programme, nommée `BONJOUR`. Le nom vient du nom du fichier source, mis en majuscules et limité à 8 caractères ; l'option `-n` en impose un autre.

`python3 construire.py` assemble d'un coup tous les exemples et range les fichiers dans `examples/bin/`.

## Envoyer le fichier à la calculatrice

La TI-86 se relie à l'ordinateur par sa prise link, une prise jack de 2,5 mm sous la calculatrice. Texas Instruments a vendu plusieurs câbles : les TI-Graph Link série (gris, puis noir) et le câble USB, souvent appelé SilverLink.

Le logiciel libre [TiLP](https://github.com/debrouxl/tilp) tourne sous Linux, Windows et macOS, reconnaît ces câbles et sait envoyer et recevoir les variables d'une TI-86.

1. Brancher le câble, allumer la calculatrice et la laisser sur l'écran de calcul.
2. Dans le logiciel, choisir le câble et le modèle TI-86.
3. Envoyer `BONJOUR.86p`.

La calculatrice n'a rien à faire pendant le transfert. Le programme apparaît ensuite dans PRGM, NAMES.

## Lancer le programme

Sur l'écran de calcul, il faut écrire la ligne `Asm(BONJOUR)` :

1. 2nd puis CUSTOM ouvre le catalogue. Descendre jusqu'à `Asm(` et valider par ENTER.
2. PRGM, puis F1 (NAMES) : choisir `BONJOUR` avec la touche de fonction placée sous son nom.
3. ENTER lance la ligne.

![bonjour](img/bonjour.png)

Le programme écrit son texte et attend une touche. À son retour, la calculatrice écrit `Done`.

Pour relancer le même programme, il suffit d'appuyer de nouveau sur ENTER : l'écran de calcul rejoue la dernière ligne.

## Sans calculatrice : les émulateurs

Un émulateur reproduit la calculatrice sur l'ordinateur. C'est le moyen le plus rapide d'essayer un programme, et le plus sûr : un programme assembleur qui se trompe peut bloquer une vraie calculatrice et lui faire perdre sa mémoire.

### L'émulateur du dépôt

Le dossier [`TI86_Emulateur/`](../../TI86_Emulateur/README.md) contient un émulateur de la TI-86. Il demande Java 8 ou plus récent.

1. Le lancer : double clic sur `Lancer_emulateur.command` (macOS) ou `Lancer_emulateur.bat` (Windows), ou `java -jar TI86_Emulateur.jar`.
2. Au premier lancement, choisir une image de ROM dans [`FIRMWARES & PROGS/`](../../FIRMWARES%20%26%20PROGS/), par exemple `ti86v16.bin`.
3. Allumer la calculatrice par ON.
4. Envoyer `BONJOUR.86p` depuis l'onglet « Câble link », ou en déposant le fichier sur la calculatrice.
5. Taper `Asm(BONJOUR)` comme sur la vraie.

L'émulateur montre le code en cours d'exécution, la mémoire et les registres, et sait s'arrêter sur un point d'arrêt : c'est l'outil de mise au point de ce SDK. Son [mode d'emploi](../../TI86_Emulateur/README.md) détaille les fenêtres.

### Les autres émulateurs

- [TilEm](https://sourceforge.net/projects/tilem/) émule les calculatrices à Z80 de Texas Instruments, TI-86 comprise. Il tourne sous Linux et Windows et contient un débogueur.
- [Wabbitemu](https://github.com/sputt/wabbitemu) prend aussi en charge la TI-86 et contient lui aussi un débogueur.

Les deux ont besoin d'une image de la ROM. Le fichier `.86p` s'y charge comme s'il arrivait par le câble.

## Sans ordinateur : taper le programme

La TI-86 accepte un programme assembleur écrit à la main, en chiffres hexadécimaux. L'assembleur sait produire cette liste :

```
python3 tools/asm86.py examples/bonjour.asm --hexa bonjour.txt
```

`bonjour.txt` commence par `AsmPrgm`, suivi du code, 16 chiffres par ligne. Sur la calculatrice :

1. PRGM, puis F2 (EDIT). Taper un nom, puis ENTER.
2. 2nd puis CUSTOM ouvre le catalogue : placer `AsmPrgm` sur la première ligne, puis ENTER.
3. Taper les chiffres. Les lettres A à F demandent ALPHA juste avant : A est sur LOG, B sur SIN, C sur COS, D sur TAN, E sur ^, F sur LN.
4. 2nd puis EXIT range le programme.
5. Lancer par `Asm(` suivi du nom, comme plus haut.

Un caractère qui n'est pas un chiffre hexadécimal fait échouer le lancement. Une faute sur un chiffre donne un autre programme, qui peut bloquer la calculatrice : chaque ligne mérite d'être relue avant le premier lancement.

## Écrire son propre programme

1. Copier `modele/squelette.asm` sous un nouveau nom, par exemple `essai.asm`.
2. Le modifier.
3. L'assembler : `python3 tools/asm86.py essai.asm`.
4. Envoyer `ESSAI.86p` et lancer `Asm(ESSAI)`.

Le squelette contient déjà ce que tout programme doit faire : inclure `ti86.inc`, commencer à l'adresse `_asm_exec_ram`, et se terminer par `ret` après avoir laissé un écran propre.

```
        include "ti86.inc"

        org _asm_exec_ram

        call _clrScrn           ; ecran vide
        call _homeUp            ; curseur en haut a gauche
        ld hl,texte
        call _puts              ; ecrit le texte
        call _getkey            ; attend une touche
        call _clrScrn
        call _homeUp
        ret                     ; retour a la calculatrice

texte:  db "Mon programme",0
```

Le [chapitre 3](03-z80.md) explique chacune de ces lignes. Le [chapitre 2](02-la-machine.md) décrit d'abord la machine sur laquelle elles tournent.

## Avant de lancer un programme sur une vraie calculatrice

- Un programme assembleur a tous les droits. S'il boucle sans fin, seul le retrait d'une pile l'arrête, et la mémoire peut être perdue.
- Sauvegarder d'abord ce qui compte : le logiciel de transfert sait recopier toute la mémoire sur l'ordinateur.
- Essayer chaque nouvelle version dans un émulateur quand c'est possible.

---
[Sommaire](../README.md) | [Suivant : la machine](02-la-machine.md)
