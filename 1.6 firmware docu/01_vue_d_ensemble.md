 # 1. Vue d'ensemble

[Sommaire](README.md) | [Suivant](02_memoire_et_pagination.md)

La TI-86 est construite autour d'un seul gros circuit, le T6A43 de Toshiba. Il contient un coeur Z80, le contrôleur de l'écran, l'interface du clavier, celle du port link et la logique de pagination de la mémoire. Autour de lui : une ROM de 256 Ko, une RAM de 128 Ko, et sur la carte écran deux pilotes (T6A40 pour les lignes, T6A23 pour les colonnes).

Le logiciel parle au matériel par huit ports d'entrée et sortie, numérotés de 0 à 7. Les chapitres 3 à 8 décrivent chaque périphérique : les ports qu'il utilise, les routines de la ROM qui s'en servent et les broches de la carte correspondantes.

## La ROM étudiée

`ti86v16_flash.rom` est une ROM de prototype. C'est la version 1.6 du commerce avec 3121 octets en plus :

- un saut ajouté en `6A93h` vers un petit bout de code en `7F00h` ;
- un chargeur complet de `3C000h` à `3CC28h` (page 15, vide dans la 1.6), qui reçoit des blocs par le port link et les écrit dans la mémoire flash ;
- le dernier octet (`3FFFFh`), qui équilibre la somme de contrôle vérifiée par l'autotest.

La ROM de cette carte est donc une mémoire flash réinscriptible (AT29C020), là où les machines de série ont une ROM masquée.

## Portée et limites de ce travail

- Les 262 144 octets sont tous classés : 174 549 octets de code (66,6 %), soit 77 147 instructions, 27 726 octets de données et 59 869 octets vides. Le détail est dans la [carte de la mémoire](20_carte_de_la_memoire.md) et la [carte de la ROM](21_carte_de_la_rom.md).
- Le résultat est un désassemblage commenté par programme ; aucun code C n'est reconstitué. Les routines et les cases de mémoire que Texas Instruments a nommées portent leur nom officiel ; les autres n'ont que leur adresse.
- Le code est suivi depuis les vecteurs, les 965 appels entre pages, la table des appels système et les tables de sauts. Ce que ce parcours n'atteint pas mais qui se lit comme du code est rangé à part (1 675 octets).
- Les routines expliquées en détail sont celles des chapitres : ce qui touche au matériel, le port link, les jetons, les extensions. Les calculs, le graphique, les menus et les éditeurs sont désassemblés et indexés dans `asm/` et `routines/`, sans explication routine par routine.
- Rien n'a été essayé sur une calculatrice.

## Comment lire les fichiers `.asm`

Le dossier `asm` contient un fichier par page de ROM. Chaque ligne donne l'adresse vue par le processeur, les octets, l'instruction, puis un commentaire quand il y en a un :

- `L03_4297:` est une étiquette : page 03h, adresse `4297h`. La suite de la ligne donne le rôle de la routine quand il est établi, l'entrée système qui y mène et les adresses d'où elle est appelée (`vient de 03:6550`).
- Un nom qui commence par `_`, comme `_CREATEREAL`, est un nom publié par Texas Instruments.
- `; lecture port 1 : clavier` signale un accès à un périphérique.
- `; appel inter-pages -> 08:7DDE` donne la vraie cible d'un relais.
- `db` introduit des données, `dw` une table d'adresses ; le commentaire dit ce que chaque ligne contient.

Une routine citée dans un chapitre se retrouve par son adresse dans le fichier de sa page. Sans indication de page, l'adresse est en page 0.

---
[Sommaire](README.md) | [Suivant](02_memoire_et_pagination.md)
