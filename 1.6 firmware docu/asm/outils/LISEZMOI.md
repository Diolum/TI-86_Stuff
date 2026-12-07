# Outils du désassemblage

Programmes Python 3 qui produisent les listings de `asm/`, les cartes des chapitres 16 et 21 à 23 et l'index de `routines/`.

## Ordre de lancement

1. `carte.py` : suit le code depuis les points d'entrée sûrs (vecteurs, relais entre pages, table des appels système).
2. `carte2.py` : ajoute les tables de sauts et les descripteurs de contexte, puis le code qu'ils atteignent.
3. `carte4.py` : ajoute les descripteurs reconnus à leur installation (`LD HL` suivi d'un appel à `07D1h`, `07D9h`, `07DCh` ou `07CBh`), classe ce qui n'est pas du code (`carte3.py`) et récupère le code cohérent que rien n'appelle directement.
4. `sortie.py` : écrit les listings.
5. `cartes_md.py` : écrit les cartes et l'index.

## Fichiers

- `z80.py` : le désassembleur d'une instruction.
- `gaps.py`, `modele.py` : fonctions communes (zones sans code, noms, références aux cases de RAM).
- `jetons.py` : lecture des tables de jetons de la page 7.
- `enreg0.py` : lecture des enregistrements de touches, de menus et d'écrans de la page 0 (`094Ch` à `0BDDh`) ; les sauts qu'ils contiennent servent de points d'entrée.
- `reglages.py` : listes de réglages des écrans `MODE`, `FORMT`, de la table et des tracés statistiques (page 01h, articles de 17 octets) ; les quatre octets de code de chaque article servent de points d'entrée, le reste est typé comme données.
- `tables.py` : mise en forme des polices, des tables de jetons, des menus et des tables d'unités dans les listings.
- `unites.py` : lecture des noms et des facteurs des conversions d'unités (pages 01h et 0Ch).
- `calc.py` : lecture des chaînes de comparaisons de la page 02h, qui mènent de chaque jeton à son calcul.
- `autoroles.py` : rôles tirés de la forme des petites routines (copie d'un registre de calcul, lecture de la pile des valeurs, levée d'une erreur, lecture ou rangement d'une case, test d'un drapeau).
- `ctxinfo.py` : pour chaque contexte d'écran, routines d'installation, menus et textes rencontrés, et écran correspondant quand il est établi.
- `cfg.py` : parcours d'une routine en suivant ses sauts, et au besoin ses appels.
- `membres.py` : rattachement des routines qui ne servent qu'à une seule commande, un seul calcul ou une seule fonction publiée.
- `roles.py` : rôles de routines établis par la lecture du code (commandes du TI-BASIC, fonctions numérotées, routines du noyau).
- `romcalls.json` : les entrées de la table des appels système, y compris celles réservées aux applications (`56E1h` à `575Ch`).
- `names.json` : les noms officiels, tirés des fichiers d'en-tête de Texas Instruments.

## Avant de lancer

Tout se lance depuis ce dossier, avec `python3 nom.py`. Il faut y ajouter la ROM sous le nom `ti86v16_flash.rom`, le fichier d'en-tête `ti86asm/TI86ASM.INC` de Texas Instruments, et créer les dossiers `travail/`, `sortie/asm/` et `sortie/routines/`. La ROM elle-même n'est pas jointe.
