# 12. Dépannage

[Sommaire](../README.md) | [Précédent : bonnes pratiques](11-bonnes-pratiques.md) | [Suivant : référence des appels](reference-appels.md)

Les pannes sont rangées dans l'ordre où elles arrivent : à l'assemblage, au lancement, pendant l'exécution, à la sortie.

## L'assembleur refuse le source

`asm86.py` donne le fichier, la ligne et la raison, puis recopie la ligne fautive.

| Message | Cause habituelle |
|---|---|
| `symbole inconnu : _clrlcd (majuscules et minuscules comptent : _clrLCD existe)` | une faute de casse dans un nom |
| `symbole inconnu : ...` | une étiquette mal orthographiée, ou `include "ti86.inc"` oublié |
| `symbole defini deux fois : boucle` | deux étiquettes du même nom ; les étiquettes locales (`.boucle`) évitent le problème |
| `saut relatif trop loin (140 octets) : utiliser JP` | un `jr` ou un `djnz` dont la cible est à plus de 127 octets |
| `chargement impossible : ld (score), b` | une combinaison que le Z80 n'a pas, comme `ld (score),b` ou `ld hl,de` |
| `instruction ou directive inconnue : ...` | une faute de frappe, ou une étiquette sans deux-points placée en retrait |
| `valeur hors d'un octet` | un nombre supérieur à 255 là où un octet est attendu |
| `fichier introuvable : ...` | un `include` dont le fichier n'est ni à côté du source, ni dans `include/`, ni dans `lib/` |
| `le programme commence en ...` | un `org` autre que `_asm_exec_ram` |
| `nom de variable refuse` | un nom de fichier qui commence par un chiffre ou dépasse 8 caractères : option `-n` |

L'avertissement `le programme depasse FA70h` n'empêche pas l'écriture du fichier, mais le programme ne doit pas être lancé tel quel ([chapitre 11](11-bonnes-pratiques.md)).

## La calculatrice refuse de lancer le programme

| Ce qui s'affiche | Cause |
|---|---|
| `ERROR 07 SYNTAX` | le programme a été lancé par son nom seul. Un programme assembleur se lance par `Asm(NOM)` |
| `ERROR 10 DATA TYPE` | `Asm(` a reçu un programme qui n'est pas en assembleur |
| le nom n'est pas dans PRGM, NAMES | le transfert n'a pas eu lieu, ou le fichier contenait une chaîne (`.86s`) et non un programme |

## Le programme se lance, puis une erreur s'affiche

| Erreur | Cause |
|---|---|
| `ERROR 06 BREAK` | la touche ON a été enfoncée pendant le programme et le drapeau `onInterrupt` n'a pas été baissé ([chapitre 5](05-clavier.md)) |
| `ERROR 02 DIV BY ZERO`, `ERROR 04 DOMAIN` | un calcul flottant impossible : division par zéro, racine d'un nombre négatif ([chapitre 8](08-nombres.md)) |
| `ERROR 13 DIMENSION` | `_CONVOP1` a reçu un nombre de 10 000 ou plus |
| `ERROR 15 MEMORY` | une création de variable sans place libre |

Dans tous ces cas le système a repris la main au milieu du programme : ce qui suivait n'a pas été exécuté, ménage de sortie compris.

## Rien ne s'affiche, ou pas ce qui est attendu

- **L'écran reste vide.** `_puts` attend l'adresse du texte dans HL, et le texte doit finir par un octet nul. Un curseur placé hors de l'écran (ligne au-delà de 7, colonne au-delà de 20) n'écrit rien.
- **Le texte arrive au mauvais endroit.** Dans `ld hl,colonne*256+ligne`, c'est la colonne qui est multipliée par 256.
- **Des caractères étranges suivent le texte.** L'octet nul de fin manque.
- **Le dessin est décalé ou coupé.** Les coordonnées sortent de l'écran : les routines de `lib/ecran.asm` ne vérifient rien.
- **Un nombre affiché est faux.** `_dispAHL` écrit A et HL ensemble : A doit valoir 0 pour un nombre sur 16 bits.
- **Un registre a changé sans raison.** Un appel du système l'a modifié : `push` avant, `pop` après.
- **La lecture du clavier par le port 1 rate des touches.** Le système lit le clavier en même temps : lever `indicOnly` ou couper les interruptions pendant la lecture ([chapitre 5](05-clavier.md)).

## Le programme ne rend pas la main

- **Une boucle sans sortie.** Vérifier la condition : `jr nz` au lieu de `jr z`, un compteur qui ne passe jamais par zéro, un `djnz` dont B est modifié dans la boucle.
- **`halt` avec les interruptions coupées.** Rien ne peut réveiller le processeur.
- **`_getkey` avec `indicOnly` levé.** L'appel attend une touche que le système ne lit plus.
- **Une pile déséquilibrée.** Un `push` sans `pop`, et le `ret` part à une adresse quelconque.
- **Le processeur exécute des données.** Un `ret` manque avant une table ou un texte.

## Après le programme, la calculatrice se comporte bizarrement

| Symptôme | Oubli |
|---|---|
| plus aucune touche ne répond | `res indicOnly,(iy+indicflags)` |
| tout s'écrit en blanc sur noir | `res textInverse,(iy+textflags)` |
| le texte de la petite police n'apparaît plus | `res textwrite,(iy+new_grf_flgs)` |
| l'écran du graphe montre les restes du programme | `set graphdraw,(iy+graphflags)` |
| la calculatrice reste sur l'écran du graphe | `_GRBUFCPY` a été appelé ([chapitre 6](06-dessin.md)) |
| une touche agit toute seule au retour | la touche de sortie était encore enfoncée : `call cla_relache` avant de quitter |
| l'écran montre n'importe quoi | le port 0 n'a pas été remis à `7Ch` |
| un carré clignote, ou la machine ralentit | une routine sous interruption est restée installée |

## La calculatrice est figée

Si plus rien ne répond, pas même ON :

1. retirer une des piles AAA quelques secondes, puis la remettre ;
2. appuyer sur ON.

La calculatrice repart. Sa mémoire est le plus souvent effacée (`Mem cleared`) : c'est la raison de sauvegarder avant d'essayer un programme neuf, et d'essayer d'abord dans un émulateur.

## Chercher une erreur

- **Réduire.** Mettre en commentaire la moitié du programme et relancer. L'erreur est dans la moitié qui fait revenir la panne.
- **Poser des balises.** Un `call _getkey` arrête le programme à un endroit choisi : s'il attend la touche, tout ce qui précède a tourné. `out_hex` écrit la valeur d'un registre à l'écran.

```
        push af
        call out_hex            ; montre A
        call _getkey            ; attend avant de continuer
        pop af
```

- **Lire le listing.** L'option `-l` écrit l'adresse et les octets de chaque ligne, puis la table des symboles. C'est le moyen de savoir à quelle ligne correspond une adresse.
- **Suivre le programme dans l'émulateur.** L'[émulateur du dépôt](../../TI86_Emulateur/README.md) montre le code en cours, les registres et la mémoire, et s'arrête sur un point d'arrêt. Un programme lancé par `Asm(` commence toujours en `D748h` : c'est là que se pose le premier point d'arrêt. L'option `--etiquettes` de `asm86.py` écrit les noms du programme dans un fichier que l'émulateur sait lire (menu Fichier, « Charger un fichier d'étiquettes... ») : le listing de l'émulateur affiche alors `boucle`, `dessine` ou `score` en face des adresses.

```
python3 tools/asm86.py jeu.asm -l jeu.lst --etiquettes jeu.labels.txt
```

---
[Sommaire](../README.md) | [Précédent : bonnes pratiques](11-bonnes-pratiques.md) | [Suivant : référence des appels](reference-appels.md)
