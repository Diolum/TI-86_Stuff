# 18. Index des routines

[Sommaire](README.md) | [Précédent](17_extensions_et_programmes_officiels.md) | [Suivant](19_points_a_verifier.md)

La ROM contient 5207 routines. Chacune a sa ligne dans un fichier par page : adresse, nom officiel quand il existe, taille, nombre d'appelants, entrée système, ports et cases de RAM touchés.

| Page | Rôle | Routines | Nommées | Non atteintes | Fichier |
|---|---|---|---|---|---|
| 00h | Noyau : démarrage, interruptions, clavier, relais entre pages, registres OP1 à OP6, recherche des variables, adressage absolu de la RAM, gestionnaire d'erreur | 1591 | 151 | 0 | [routines/page_00.md](routines/page_00.md) |
| 01h | Affichage du texte en grande et petite police, menus et leurs libellés, tables de touches | 170 | 12 | 0 | [routines/page_01.md](routines/page_01.md) |
| 02h | Calcul de chaque jeton selon le type de ses arguments : opérateurs et fonctions sur réels, complexes, listes, vecteurs et matrices, de 1 à 5 arguments | 362 | 0 | 1 | [routines/page_02.md](routines/page_02.md) |
| 03h | Exécution des commandes et des programmes : deux grandes tables de sauts, rappel des variables | 434 | 2 | 0 | [routines/page_03.md](routines/page_03.md) |
| 04h | Graphique : tracé de points et de lignes, copie du tampon graphique, affichage du graphe | 330 | 4 | 1 | [routines/page_04.md](routines/page_04.md) |
| 05h | Calcul numérique : fMin et fMax, solveur, fnInt, équations différentielles et leurs champs, valeurs propres, interpolation | 389 | 0 | 0 | [routines/page_05.md](routines/page_05.md) |
| 06h | Écrans de saisie et de résultats : axes, constantes, conditions initiales, SIMULT et POLY, INTERPOLATE, éditeur de programmes, saisie des noms, calculs statistiques | 406 | 0 | 10 | [routines/page_06.md](routines/page_06.md) |
| 07h | Jetons : table des noms de jetons, passage du texte aux jetons et retour | 172 | 0 | 0 | [routines/page_07.md](routines/page_07.md) |
| 08h | Régressions statistiques, images et bases graphiques, zooms ZINT et ZFIT, parcours des équations du graphe, blocs en RAM paginée, getKy | 254 | 11 | 0 | [routines/page_08.md](routines/page_08.md) |
| 09h | Port link (émission, réception, liaison silencieuse) et messages d'erreur | 220 | 0 | 0 | [routines/page_09.md](routines/page_09.md) |
| 0Ah | Fonctions mathématiques flottantes (sinus, logarithme, puissance...) et mise en forme des nombres | 233 | 37 | 0 | [routines/page_0A.md](routines/page_0A.md) |
| 0Bh | Éditeurs à l'écran : listes, statistiques, tables | 394 | 0 | 1 | [routines/page_0B.md](routines/page_0B.md) |
| 0Ch | Conversions d'unités, dessins des caractères, éditeurs de matrices, de vecteurs et des équations du graphe, écran du solveur | 157 | 0 | 0 | [routines/page_0C.md](routines/page_0C.md) |
| 0Dh | Table des appels système, puis installateur des extensions | 61 | 0 | 0 | [routines/page_0D.md](routines/page_0D.md) |
| 0Fh | Chargeur flash du prototype, avec sa propre copie des caractères | 34 | 0 | 0 | [routines/page_0F.md](routines/page_0F.md) |

Les 217 noms viennent des fichiers `TI86ASM.INC`, `TI86OPS.INC`, `TI86MATH.INC` et `TI86ABS.INC` de Texas Instruments. Une routine sans nom n'en a pas de public : son rôle se lit dans le listing de sa page.

La page 0 compte beaucoup de routines parce que les 965 relais entre pages y sont, chacun compté comme une routine de 6 octets.

## Routines citées dans les chapitres

Adresses vues par le processeur. Sans page indiquée, c'est la page 0.

| Adresse | Page | Rôle |
|---|---|---|
| `0000h` | 0 | départ : port 4, saut en `0E4Ah` |
| `0038h` | 0 | routine d'interruption |
| `00B2h` | 0 | écriture de `7Fh` sur le port 1 (seuil des piles) |
| `0107h` | 0 | comparaison de HL et DE |
| `0170h` | 0 | extinction automatique |
| `01A1h` | 0 | lecture du clavier avec anti-rebond et répétition |
| `01EEh` | 0 | balayage de la matrice, rend le code de touche brut |
| `0229h` | 0 | écriture d'un masque sur le port 1 et lecture des lignes |
| `0238h` | 0 | range le code de touche en `C000h` |
| `05C5h`, `06FFh`, `0F44h` | 0 | appels avec changement provisoire de page |
| `0BDEh` | 0 | anti-rebond de la touche ON |
| `0C23h` | 0 | arrêt de la machine |
| `0C67h` | 0 | arrêt immédiat pour piles faibles |
| `0CDCh` | 0 | mesure des piles (`F8h` sur le port 1) |
| `0CFDh` | 0 | réveil |
| `0D33h` | 0 | effacement de la RAM et réinitialisation |
| `0D74h` | 0 | remise du contraste |
| `0E17h` | 0 | somme de contrôle de la RAM |
| `0E4Ah` | 0 | initialisation des ports |
| `184Bh` | 0 | passage en page 15 et saut au chargeur flash |
| `2440h` | 0 | « Enter self test? » |
| `246Eh` | 0 | boucle de l'autotest, somme des ROM |
| `28EEh`, `291Bh` | 0 | appel d'une routine d'une autre page |
| `2913h` | 0 | retour d'un appel entre pages |
| `3D00h` et suivantes | 0 | table des relais vers les autres pages |
| `3E4Eh` | 0 | relais : attendre une touche |
| `6A66h` | 1 | touches des écrans à liste d'options |
| `7F00h` | 1 | test des lettres F et S (ajout du prototype) |
| `46B2h` | 7 | contraste par défaut et link au repos |
| `7D62h` | 8 | autotest : RAM |
| `7DDEh` | 8 | autotest : écran et contraste |
| `7E38h` | 8 | autotest : clavier |
| `40F3h` | 9 | link : émission d'un octet |
| `4255h` | 9 | link : réception d'un octet |
| `69B1h` | 10 | réglage du contraste au clavier |
| `4000h` | 15 | chargeur flash : boucle principale |
| `4387h` | 15 | chargeur flash : écriture d'un bloc |
| `459Bh` | 15 | chargeur flash : initialisation de l'écran |

---
[Sommaire](README.md) | [Précédent](17_extensions_et_programmes_officiels.md) | [Suivant](19_points_a_verifier.md)
