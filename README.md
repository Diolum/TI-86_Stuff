# TI-86 Stuff

Rétro-ingénierie de la calculatrice TI-86 de Texas Instruments : documentation de sa ROM et de son matériel, schéma électrique, émulateur, micrologiciels personnalisés et programmes assembleur.

## Un projet d'essai avec l'IA

Ce dépôt est d'abord une expérience sur ce qu'une intelligence artificielle sait faire sur une machine réelle.

La documentation de la ROM est un test de décompilation par IA. Le désassemblage de l'image de la ROM, le classement de chaque octet, l'identification des routines et la rédaction des chapitres ont été faits par une IA. Les chapitres séparent ce qui est lu dans le code de ce qui en est déduit, mais des erreurs restent possibles.

Les micrologiciels personnalisés (`DEMO` et `BADAPPLE`) et les programmes assembleur sont un test de firmware custom écrit par IA, du code Z80 jusqu'aux outils qui les construisent.

L'émulateur a lui aussi été écrit avec une IA.

## Le schéma électrique

Le schéma vient de relevés personnels faits sur la carte d'une TI-86 : pistes, vias, composants et leurs marquages. Il ne provient en aucun cas de Texas Instruments.

Il est dans [`1.6 firmware docu/schema/`](1.6%20firmware%20docu/schema/), en PDF et en image, avec une image par bloc. Le [chapitre 31](1.6%20firmware%20docu/31_schema_electrique.md) le décrit bloc par bloc.

## Contenu

| Dossier | Contenu |
|---|---|
| [`1.6 firmware docu/`](1.6%20firmware%20docu/README.md) | la documentation de la ROM et du matériel en 40 chapitres (mémoire et pagination, ports, interruptions, clavier, écran, port link, appels système, TI-BASIC, variables, graphique, calcul), l'index des 5207 routines page par page dans `routines/` et le schéma dans `schema/` |
| [`FIRMWARES & PROGS/`](FIRMWARES%20%26%20PROGS/) | les images de ROM de la TI-86 (versions 1.2 à 1.6, et la 1.6 du prototype à mémoire flash, `ti86v16_flash.bin`) |
| [`FIRMWARES & PROGS/CFW/DEMO/`](FIRMWARES%20%26%20PROGS/CFW/DEMO/README.md) | une démo graphique en sept parties calculée en temps réel, en quatre niveaux de gris : en image de ROM (`demo86.rom`) et en programme (`sources/programme/DEMO86.86g`) |
| [`FIRMWARES & PROGS/CFW/BADAPPLE/`](FIRMWARES%20%26%20PROGS/CFW/BADAPPLE/README.md) | un micrologiciel qui joue tout le clip Bad Apple!! (3 min 39 s, 80 x 64 points) : `badapple.rom` |
| [`TI86_Emulateur/`](TI86_Emulateur/README.md) | l'émulateur en Java 8, avec ses sources : listing désassemblé et graphe du code en cours, mémoire, points d'arrêt, état des broches du processeur, câble link |
| [`TI86_Emulateur/progs/Rickroll_TI86/`](TI86_Emulateur/progs/Rickroll_TI86/LISEZMOI.md) | un programme assembleur qui fait tourner un GIF en boucle, en quatre niveaux de gris |

Chaque dossier a son propre README, avec le mode d'emploi, le fonctionnement et la façon de tout reconstruire.

## Essayer

### Dans l'émulateur

Il faut Java 8 ou plus récent. Dans `TI86_Emulateur/`, un double clic sur `Lancer_emulateur.command` (macOS) ou `Lancer_emulateur.bat` (Windows) lance l'émulateur, de même que `java -jar TI86_Emulateur.jar`. Au premier lancement, il demande une image de ROM : une ROM de `FIRMWARES & PROGS/` ou un micrologiciel de `CFW/`. La calculatrice démarre éteinte : ON l'allume.

Les programmes (`.86g`, `.86p`) s'envoient depuis l'onglet « Câble link », ou en les déposant sur la calculatrice. Ils se lancent par `Asm(NOM)` sur l'écran de calcul.

### Sur une calculatrice

Les programmes `DEMO86.86g` et `RICKROLL.86g` sont faits pour une TI-86 ordinaire. Ils s'envoient avec un câble link (TI-Graph Link, TiLP) et laissent le système et les variables en place : ON ramène à l'écran principal. Ils ont été testés et vérifiés sur une vraie TI-86 avec le système 1.6, et dans l'émulateur avec les ROM 1.2, 1.6 et prototype.

Les micrologiciels (`.rom`) remplacent le système de la calculatrice. Il faut les écrire dans la puce de ROM, ce qui n'est possible que sur une carte dont la ROM est une mémoire flash, comme le prototype étudié ici (AT29C020). Les TI-86 du commerce ont une ROM masquée, qui ne se réécrit pas. Avant d'écrire une image, mieux vaut garder une copie de la ROM d'origine.

## Mentions

TI-86 est une marque de Texas Instruments. Ce dépôt est un projet personnel et indépendant, sans aucun lien avec Texas Instruments.

Tout ce qui est ici est fourni tel quel, sans garantie : écrire une image dans la ROM d'une calculatrice se fait à ses propres risques.

Pages du projet : [diolum.fr/ti-86](https://diolum.fr/ti-86)
