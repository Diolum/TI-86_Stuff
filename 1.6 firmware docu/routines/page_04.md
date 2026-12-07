# Routines de la page 04h

[Sommaire](../README.md) | [Index](../18_index_des_routines.md)

Graphique : tracé de points et de lignes, copie du tampon graphique, affichage du graphe.

330 routines. Une routine commence à toute adresse visée par un appel, un relais, une entrée système ou une table. Colonnes : taille en octets, nombre d'appelants, puis ce que la routine touche directement (ports, cases de RAM nommées, autres pages).

| Adresse | Nom | Taille | Appelants | Entrée système | Touche | Note |
|---|---|---|---|---|---|---|
| 4000h |  | 14 | 3 |  |  |  |
| 400Eh |  | 29 | 5 |  | `_OP1EXPM` |  |
| 402Bh |  | 6 | 3 |  |  |  |
| 4031h |  | 25 | 1 |  |  |  |
| 404Ah |  | 37 | 7 |  |  | fonction 00h de la page 04h : compare le nombre en HL aux bornes rangées en DE et DE+10 : bit 1 de A s'il est sous la première, bit 0 s'il dépasse la seconde |
| 406Fh |  | 2 | 1 |  |  |  |
| 4071h |  | 5 | 1 |  |  |  |
| 4076h |  | 34 | 1 |  |  |  |
| 4098h |  | 12 | 3 |  |  |  |
| 40A4h |  | 3 | 3 |  |  | fonction 01h de la page 04h ; coordonnées du point (B, C) de l'écran : x = C572h + Δx × (B + C57Ch) dans OP1, y = yMin + Δy × (C - 1) dans OP4 |
| 40A7h |  | 3 | 1 |  |  | fonction 02h de la page 04h ; coordonnées du point (B, C) : x dans OP1, y à l'adresse HL |
| 40AAh |  | 8 | 1 |  |  | fonction 03h de la page 04h ; coordonnées du point (B, C) : x à l'adresse DE, y à l'adresse HL |
| 40B2h |  | 20 | 7 |  |  |  |
| 40C6h |  | 54 | 2 |  |  | fonction 04h de la page 04h ; ordonnée de la ligne A, yMin + Δy × (A - 1), rangée à l'adresse HL |
| 40FCh |  | 7 | 2 |  |  | fonction 05h de la page 04h : OP1 = (BC) + (DE) × k, k = compteur C56Fh, rangé aussi à l'adresse HL |
| 4103h |  | 13 | 4 |  |  | ligne du point de l'ordonnée y : (y - yMin) × (1/Δy) + 1, entier dans A |
| 4110h |  | 7 | 5 |  |  | colonne du point de l'abscisse x : (x - C572h) × (1/Δx) - C57Ch, entier dans A |
| 4117h |  | 36 | 1 |  |  | utilisée seulement par `_PDspGrph` |
| 413Bh |  | 30 | 1 |  |  | fonction 06h de la page 04h : colonne de l'abscisse OP1, arrondie à un multiple de xRes, moins C57Ch |
| 4159h |  | 31 | 1 |  | `_OP1EXPM` | utilisée seulement par `_PDspGrph` |
| 4178h |  | 25 | 1 |  | `_OP1M` |  |
| 4191h | `_PDspGrph` | 33 | 8 |  |  |  |
| 41B2h |  | 11 | 2 |  |  |  |
| 41BDh |  | 23 | 1 |  |  |  |
| 41D4h |  | 21 | 2 |  |  |  |
| 41E9h |  | 18 | 1 |  |  |  |
| 41FBh |  | 8 | 1 |  |  |  |
| 4203h |  | 5 | 1 |  |  | PxTest : teste le point (ligne, colonne) par _IPoint, 0 ou 1 |
| 4208h |  | 29 | 1 |  |  |  |
| 4225h |  | 28 | 2 |  | `_OP1EXPM` |  |
| 4241h |  | 15 | 1 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 4250h |  | 260 | 1 |  | `_OP1EXPL`, `_OP1` |  |
| 4354h |  | 84 | 3 |  |  |  |
| 43A8h |  | 19 | 2 |  |  |  |
| 43BBh |  | 3 | 5 |  |  | fonction 07h de la page 04h ; garde en C8E3h la valeur du paramètre du tracé (adresse en C820h) |
| 43BEh |  | 12 | 1 |  |  | fonction 08h de la page 04h ; copie 10 octets d'une adresse absolue de la RAM à une autre |
| 43CAh |  | 5 | 2 |  |  | utilisée seulement par `_PDspGrph` |
| 43CFh |  | 3 | 5 |  |  | fonction 09h de la page 04h ; rend au paramètre du tracé la valeur gardée en C8E3h |
| 43D2h |  | 13 | 1 |  |  | fonction 0Ah de la page 04h ; copie 10 octets d'une adresse absolue de la RAM à une autre |
| 43DFh |  | 3 | 2 |  |  |  |
| 43E2h |  | 14 | 1 |  |  |  |
| 43F0h |  | 27 | 2 |  | `_OP1M` |  |
| 440Bh |  | 376 | 1 |  | `_OP1`, `_OP2` | Shade( : résolution (1 à 8) en CECDh, motif (1 à 4) moins 1 en CEC0h |
| 4583h |  | 11 | 1 |  |  |  |
| 458Eh |  | 124 | 1 |  |  |  |
| 460Ah |  | 12 | 1 |  |  | commande Circl : cercle dans la fenêtre de l'utilisateur |
| 4616h |  | 165 | 2 |  | `_OP1M` | trace un cercle : 61 points tous les 6 degrés reliés par _CLine (CIRCL et Circl) |
| 46BBh |  | 10 | 0 |  | `_OP1`, `_OP2` | reprise après une erreur, filet posé en 04:4648 |
| 46C5h |  | 151 | 1 |  |  | fonction 0Bh de la page 04h : CIRCL : rayon et cercle dans une fenêtre provisoire de 0 à 57,96 sur 0 à 34,1, puis fenêtre remise |
| 475Ch |  | 32 | 1 |  |  |  |
| 477Ch |  | 3 | 2 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 477Fh |  | 6 | 10 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 4785h |  | 6 | 0 |  |  | reprise après une erreur, filet posé en 04:46F2 |
| 47C7h |  | 23 | 1 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 47DEh |  | 8 | 4 |  |  |  |
| 47E6h |  | 7 | 6 |  |  | rend dans A et HL les trois octets rangés en C814h |
| 47EDh |  | 7 | 2 |  |  | rend dans A et HL les trois octets rangés en C81Ah |
| 47F4h |  | 14 | 2 |  |  | range A et HL, trois octets, en C814h |
| 4802h |  | 7 | 21 |  |  | rend dans A et HL les trois octets rangés en C820h |
| 4809h |  | 11 | 1 |  |  | copie dans OP1 la valeur placée en 7e position depuis le sommet de la pile des valeurs |
| 4814h |  | 1 | 11 |  |  | fonction 0Ch de la page 04h ; place le crayon graphique : colonne 0, ligne 8 × (D13Eh) - 7 ; crayon en colonne 0 sur la dernière ligne de texte, ligne 8 × (D13Eh) - 7 |
| 4815h |  | 15 | 1 |  | `_penCol`, `_penRow` |  |
| 4824h |  | 4 | 4 |  |  | crayon en colonne 64 sur la dernière ligne de texte |
| 4828h |  | 1 | 7 |  |  | crayon en colonne 0 sur l'avant-dernière ligne de texte, ligne 8 × (D13Eh) - 13 |
| 4829h |  | 15 | 1 |  | `_penCol`, `_penRow` | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 4838h |  | 12 | 1 |  |  | affiche r= et sa valeur, sauf si le bit 6 de (IY+3) est mis |
| 4844h |  | 18 | 1 |  |  | affiche θ= et sa valeur sur l'avant-dernière ligne |
| 4856h |  | 9 | 4 |  |  | affiche t= et sa valeur sur l'avant-dernière ligne |
| 485Fh |  | 15 | 2 |  |  | affiche x= et sa valeur, sauf si le bit 6 de (IY+3) est mis |
| 486Eh |  | 3 | 1 |  |  | coordonnées x et y |
| 4871h |  | 110 | 1 |  | `_OP1EXPM` | affiche y= et sa valeur en colonne 64, sauf si le bit 7 de (IY+3) est mis |
| 48DFh |  | 11 | 1 |  |  |  |
| 48EAh |  | 19 | 1 |  |  | utilisée seulement par `_PDspGrph` |
| 48FDh |  | 83 | 1 |  | `_penCol` | utilisée seulement par `_PDspGrph` |
| 4950h |  | 57 | 5 |  | `_penCol` | affiche en haut à droite le numéro A de la courbe suivie ; le programme EXPR peut le remplacer |
| 4989h |  | 68 | 1 |  |  | affiche « dy/dx= », « ROOT » |
| 49CDh |  | 3 | 2 |  |  | affiche le nombre de A:HL sur 12 caractères, suivi de deux espaces |
| 49D0h |  | 2 | 1 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 49D2h |  | 12 | 1 |  |  | utilisée seulement par `_PDspGrph` |
| 49DEh |  | 6 | 11 |  |  | `_vputmap` ; avec A = 20h |
| 49E4h |  | 116 | 2 |  | `_penRow`, `_penCol` | écrit A en deux chiffres décimaux : dizaines dans A (Z si nulles), unités dans B |
| 4A75h |  | 80 | 1 |  |  | coordonnées de la trace d'un histogramme : Min, Max et n |
| 4AC5h |  | 19 | 1 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 4AD8h |  | 51 | 1 |  |  | coordonnées de la trace d'une boîte : minX, Q1, Med, Q3 ou maxX selon la position |
| 4B0Bh |  | 9 | 1 |  |  |  |
| 4B14h |  | 3 | 1 |  |  |  |
| 4B17h |  | 10 | 1 |  |  | utilisée seulement par `_PDspGrph` |
| 4B2Bh |  | 48 | 0 |  |  | fonction 0Dh de la page 04h ; coordonnées de la trace en mode des équations différentielles : t au-dessus quand aucun axe n'est t, puis les deux axes (D1AEh, D1AFh) |
| 4B5Bh |  | 65 | 1 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 4B9Ch |  | 27 | 1 |  |  | affiche « Again? » |
| 4BB7h |  | 7 | 1 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 4BBEh |  | 8 | 10 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 4BC6h |  | 17 | 2 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 4BD7h |  | 59 | 1 |  |  | installe le contexte 04:4CB6h : graphe et dessin |
| 4C12h |  | 132 | 1 |  |  | installe le contexte 04:4CB6h : graphe et dessin |
| 4C96h |  | 11 | 5 |  |  |  |
| 4CA1h |  | 21 | 1 |  |  | curseur libre au centre de l'écran (colonne 63, ligne 32) |
| 4CE1h |  | 70 | 0 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 4D27h |  | 31 | 0 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 4D46h |  | 52 | 0 |  |  | routine de contexte, rangée comme cinquième routine en 04:59BD |
| 4D7Ah |  | 3 | 3 |  |  |  |
| 4D7Dh |  | 18 | 1 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 4D8Fh |  | 195 | 1 |  |  | fonction 0Eh de la page 04h ; traitement d'une touche sur l'écran du graphe (descripteur 4CB6h) |
| 4E52h |  | 136 | 1 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 4EDAh |  | 22 | 1 |  |  | non atteinte par le parcours |
| 4EF0h |  | 112 | 3 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 4F60h |  | 6 | 0 |  |  | fonction 10h de la page 04h ; TEXT : écrit sur le graphe le caractère de la touche (4F66h), puis reprend l'affichage du curseur (501Ch) |
| 4F66h |  | 69 | 2 |  | `_penCol` | TEXT : écrit le caractère A sur le graphe à la position du curseur, en petite police |
| 4FABh |  | 156 | 1 |  |  |  |
| 5047h |  | 8 | 4 |  |  |  |
| 504Fh |  | 59 | 2 |  |  | affichage sous le graphe selon l'opération en cours (C555h) |
| 508Ah |  | 267 | 2 |  |  |  |
| 5195h |  | 535 | 0 |  | `_OP1`, `_OP1M`, `_OP1EXPM` | reprise après une erreur, filet posé en 04:5140 |
| 53ACh |  | 467 | 1 |  | `_OP1EXPL` | affiche « dy/dx= » |
| 557Fh |  | 181 | 0 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 5634h |  | 360 | 0 |  |  | reprise après une erreur, filet posé en 04:55EF |
| 579Ch |  | 8 | 0 |  |  | reprise après une erreur, filet posé en 04:57A7 |
| 57A4h |  | 453 | 1 |  |  |  |
| 5969h |  | 91 | 1 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 59C4h |  | 67 | 2 |  |  | affiche « Eval » |
| 5A07h |  | 10 | 1 |  | `_curRow` | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 5A39h |  | 40 | 3 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 5A61h |  | 297 | 1 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 5B8Ah |  | 273 | 0 |  |  | fonction 0Fh de la page 04h ; flèches pendant la trace (A = 1 droite, 2 gauche, 3 haut, 4 bas) |
| 5C9Bh |  | 239 | 2 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 5D8Ah |  | 587 | 6 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 5FD5h |  | 6 | 1 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 5FDBh |  | 86 | 1 |  | `_OP1EXPL` | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 6031h |  | 19 | 0 |  |  | reprise après une erreur, filet posé en 04:6019 |
| 60A6h |  | 13 | 1 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 60B3h |  | 3 | 0 |  |  | reprise après une erreur, filet posé en 04:60B6 |
| 60B6h |  | 593 | 2 |  | `_OP1EXPM` | trace : décale la fenêtre de 8 colonnes (C57Ch), recalcule xMin et xMax |
| 6307h |  | 15 | 2 |  |  |  |
| 6316h |  | 18 | 2 |  |  |  |
| 6328h |  | 23 | 2 |  | `_OP1` | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 633Fh |  | 3 | 2 |  |  |  |
| 6342h |  | 1 | 1 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 6343h |  | 5 | 2 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 6348h |  | 90 | 2 |  |  |  |
| 63A2h |  | 11 | 2 |  |  |  |
| 63ADh |  | 33 | 1 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 63CEh |  | 24 | 4 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 63E6h |  | 27 | 5 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 6401h |  | 21 | 12 |  |  |  |
| 6416h |  | 13 | 2 |  |  |  |
| 6423h |  | 5 | 3 |  |  | ligne du curseur d'après y, rangée en C556h ; y incalculable : bit 7 de (IY+3) |
| 6428h |  | 71 | 1 |  |  |  |
| 646Fh |  | 12 | 1 |  |  | reprise après une erreur, filet posé en 04:6428 |
| 647Bh |  | 5 | 4 |  |  | colonne du curseur d'après x, rangée en C557h ; x incalculable : bit 6 de (IY+3) |
| 6480h |  | 62 | 2 |  |  |  |
| 64BEh |  | 12 | 1 |  |  | reprise après une erreur, filet posé en 04:6480 |
| 64CAh |  | 5 | 3 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 64CFh |  | 13 | 2 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 64DCh |  | 12 | 8 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 64E8h |  | 23 | 9 |  |  | garde la fenêtre courante (et xRes en mode fonction) en C826h pour ZPREV ; met le bit 7 de (IY+4) |
| 64FFh |  | 3 | 2 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 6502h |  | 6 | 4 |  |  |  |
| 6508h |  | 13 | 7 |  |  | remet à 0 les bits 6 et 7 de (IY+3), coordonnées calculables |
| 6515h |  | 29 | 2 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 6532h |  | 9 | 1 |  |  |  |
| 6548h |  | 6 | 2 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 654Eh |  | 4 | 8 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 6552h |  | 11 | 0 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 655Dh |  | 16 | 0 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 656Dh |  | 16 | 1 |  |  |  |
| 657Dh |  | 28 | 0 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 6599h |  | 12 | 1 |  |  |  |
| 65A5h |  | 40 | 10 |  |  |  |
| 65CDh |  | 206 | 2 |  | `_OP1EXPM`, `_OP1M` | remet tous les réglages du graphe à leurs valeurs de départ |
| 669Bh |  | 15 | 1 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 66AAh |  | 5 | 2 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 66AFh |  | 7 | 1 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 66B6h |  | 23 | 1 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 66CDh |  | 3 | 3 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 66D0h |  | 26 | 1 |  | `_OP1EXPM` | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 66EAh |  | 24 | 2 |  |  |  |
| 6702h |  | 11 | 1 |  |  |  |
| 670Dh |  | 56 | 2 |  |  | ZIN, ZOUT, ZOOMX, ZOOMY : nouvelles bornes autour du point choisi, facteurs (HL) pour y et (DE) pour x, inverses si retenue ; fenêtre précédente gardée |
| 6745h |  | 30 | 1 |  |  |  |
| 6763h |  | 31 | 2 |  |  | un axe d'un zoom par facteur : demi-largeur × facteur (ou son inverse si retenue) de part et d'autre du centre |
| 6782h |  | 25 | 1 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 679Bh |  | 9 | 4 |  |  | Δy = (yMax - yMin) / 62 en C647h, inverse arrondi en C65Bh |
| 67A4h |  | 87 | 1 |  | `_OP1EXPM` |  |
| 67FBh |  | 12 | 3 |  |  | Δx = (xMax - xMin) / 126 en C63Dh, inverse arrondi en C651h ; erreur GRAPH WINDOW si la fenêtre est vide ou renversée |
| 6807h |  | 7 | 1 |  |  |  |
| 680Eh |  | 44 | 2 |  | `_OP1M`, `_OP2M`, `_OP1EXPM`, `_OP2EXPM` |  |
| 683Ah |  | 13 | 4 |  |  | range le format courant (IY+4) dans la case du mode quitté et efface les bits de mode |
| 6847h |  | 42 | 1 |  |  | partie de l'écran confirmation d'une remise à zéro (contexte 04:7E84h) |
| 6871h |  | 7 | 1 |  |  | passe en mode fonction : format et fenêtre de ce mode |
| 6878h |  | 30 | 1 |  |  | partie de l'écran confirmation d'une remise à zéro (contexte 04:7E84h) |
| 6896h |  | 19 | 1 |  |  | passe en mode polaire : format et fenêtre de ce mode |
| 68A9h |  | 19 | 1 |  |  | passe en mode paramétrique : format et fenêtre de ce mode |
| 68BCh |  | 19 | 1 |  |  | passe en mode équations différentielles : format et fenêtre de ce mode |
| 68FFh |  | 36 | 2 |  | `_OP1M` | ZDECM : x de -6,3 à 6,3, y de -3,1 à 3,1 |
| 6923h |  | 46 | 2 |  |  | ZPREV : échange la fenêtre et la copie de C826h |
| 6951h |  | 74 | 2 |  |  | ZRCL : fenêtre reprise de la mémoire de zoom |
| 699Bh |  | 16 | 2 |  |  | copie les six nombres de la fenêtre du mode courant depuis DE (retenue mise) ou vers DE |
| 69ABh |  | 18 | 2 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 69BDh |  | 3 | 1 |  |  | ZSTO : fenêtre copiée dans la mémoire de zoom |
| 69C0h |  | 106 | 2 |  |  | ZSQR : Δx = 0,8363636 × Δy autour du centre de la fenêtre |
| 6A2Ah |  | 10 | 0 |  |  | filet d'erreur de ZSQR : une erreur de numéro 1 à 5 devient l'erreur 21 ZOOM ; reprise après une erreur, filets posés en 04:55C8, 04:5669, 04:5689, 04:5696, 04:69C9 |
| 6A3Eh |  | 62 | 2 |  | `_OP1EXPM`, `_OP1`, `_OP1M` | ZTRIG : x de -472,5 à 472,5 degrés, y de -4 à 4 |
| 6A7Ch |  | 4 | 1 |  |  | yMin = -OP1 et yMax = OP1 |
| 6A80h |  | 25 | 3 |  |  | xMin = -OP1 et xMax = OP1 |
| 6A99h |  | 56 | 1 |  |  |  |
| 6AD1h |  | 49 | 3 |  |  | ZSTD : fenêtre de -10 à 10, graduations à 1, bornes standard du mode |
| 6B02h |  | 10 | 1 |  |  | bornes standard de θ ou de t : 0, 2π et π/24 (360 et 7,5 en degrés) ; avec HL = C6C5h |
| 6B0Ch |  | 45 | 1 |  | `_OP1EXPM` |  |
| 6B39h |  | 3 | 1 |  |  |  |
| 6B3Ch |  | 40 | 2 |  | `_OP1M` | bornes standard de θ ou de t : 0, 2π et π/24 (360 et 7,5 en degrés) |
| 6B64h |  | 14 | 1 |  |  | fonction 11h de la page 04h ; efface le tampon graphique _plotSScreen (1024 octets) |
| 6B72h | `_GRBUFCPY` | 31 | 25 |  |  | recopie le tampon graphique dans la mémoire de l'écran : 768, 896 ou 1024 octets selon D13Eh |
| 6B91h |  | 15 | 1 |  |  |  |
| 6BA0h |  | 15 | 1 |  |  |  |
| 6BAFh |  | 4 | 1 |  |  |  |
| 6BB3h |  | 12 | 2 |  |  |  |
| 6BBFh |  | 53 | 1 |  |  |  |
| 6BF4h |  | 14 | 2 |  |  |  |
| 6C02h |  | 13 | 1 |  |  |  |
| 6C0Fh |  | 188 | 1 |  |  |  |
| 6CCBh |  | 51 | 3 |  |  | dessine le curseur du graphe : motif de 04:6D8Bh choisi d'après l'opération (A) ; croix en X pour le curseur libre, carré aux coins prolongés pour TRACE et MATH |
| 6CFEh |  | 73 | 2 |  |  | fonction 12h de la page 04h ; dessine point par point un motif de 5 lignes (HL) centré en (B, C), mode D |
| 6D47h |  | 34 | 1 |  |  | marque d'un tracé statistique : 0 petit carré creux, 1 petite croix ; 2 sans dessin, retenue nulle |
| 6D69h |  | 16 | 1 |  |  | efface le cercle à l'écran en y recopiant le tampon (mode 4) |
| 6D79h |  | 1 | 0 |  |  | utilisée seulement par `_PDspGrph` |
| 6D7Ah |  | 8 | 1 |  |  | dessine le cercle de la trajectoire à l'écran (mode 1) ; met le bit 4 de (IY+20) |
| 6DC2h |  | 5 | 2 |  |  |  |
| 6DC7h |  | 7 | 1 |  |  | appel d'une fonction numérotée de la page 04h (entrée système 5718h) |
| 6DFEh |  | 11 | 2 |  |  | droite horizontale à la ligne du point C558h |
| 6E09h |  | 9 | 3 |  |  | droite verticale à la colonne du point C558h |
| 6E12h |  | 2 | 2 |  |  | trait du point (B, C) au point (D, E) |
| 6E14h | `_ILine` | 118 | 5 |  |  |  |
| 6E8Ah |  | 8 | 4 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 6E92h |  | 152 | 1 |  |  | fonction 13h de la page 04h ; hachure : colonne de points espacés de CEC4h, vers le haut (style 2) ou le bas (style 3), motif selon CEC0h |
| 6F2Ah |  | 2 | 2 |  |  |  |
| 6F2Ch | `_IPoint` | 120 | 6 |  |  | point au curseur : allumé (D = 1), éteint (D = 0) ou inversé (D = 2) |
| 6FA4h |  | 97 | 8 |  |  | écrit le point (B, C) selon le mode D : 0 éteint, 1 allume, 2 inverse, 3 teste, 4 recopie de l'autre zone |
| 7005h |  | 34 | 3 |  |  | fonction 14h de la page 04h ; position du point (B, C) dans l'écran : HL = 16 × (63 - C) + B / 8, A = masque du bit (table 7027h) |
| 702Fh |  | 20 | 2 |  |  | fonction 15h de la page 04h ; rend la retenue si le point (B, C) est hors de l'écran : B doit être inférieur à 127, C compris entre 1 et 63 |
| 7043h |  | 7 | 2 |  |  | utilisée seulement par `_ILine` |
| 704Ah |  | 4 | 2 |  |  | fabrique le nom de la variable intégrée de numéro A (3Dh, A) ; avec A = 35h |
| 704Eh |  | 4 | 2 |  |  | fabrique le nom de la variable intégrée de numéro A (3Dh, A) ; avec A = 34h |
| 7052h |  | 2 | 2 |  |  |  |
| 7054h |  | 33 | 1 |  | `_OP1EXPM`, `_OP1M`, `_OP1` | fabrique le nom de la variable intégrée de numéro A (3Dh, A) |
| 7075h |  | 54 | 1 |  | `_OP1EXPM`, `_OP1M` |  |
| 70ABh |  | 16 | 1 |  | `_OP1EXPM` | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 70BBh |  | 3 | 11 |  |  |  |
| 70BEh |  | 28 | 1 |  | `_OP1` |  |
| 70DAh |  | 4 | 2 |  |  |  |
| 70DEh |  | 15 | 2 |  | `_OP1M`, `_OP1EXPM` |  |
| 70EDh |  | 12 | 2 |  | `_OP1EXPM`, `_OP1M` |  |
| 70F9h |  | 6 | 2 |  |  | copie 10 octets de 70FFh vers OP1 |
| 7106h |  | 9 | 3 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 710Fh |  | 7 | 1 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 7116h |  | 15 | 5 |  |  | retracé complet du graphe : programme GRF, xRes, Δx et Δy, effacement du tampon, dessin |
| 7125h |  | 648 | 1 |  | `_OP1EXPM`, `_OP1` |  |
| 73ADh |  | 121 | 0 |  |  | reprise après une erreur, filet posé en 04:7833 |
| 7426h |  | 9 | 2 |  |  | utilisée seulement par `_PDspGrph` |
| 742Fh |  | 8 | 1 |  |  | utilisée seulement par `_PDspGrph` |
| 7437h |  | 114 | 1 |  |  |  |
| 74A9h |  | 15 | 2 |  |  | colonne suivante : C56Fh + xRes tant que la colonne est en deçà de 126 |
| 74B8h |  | 3 | 2 |  |  | temporisation du cercle animé : calcule le sinus de 1 sans utiliser le résultat |
| 74BBh |  | 867 | 5 |  | `_OP2`, `_OP1EXPL` | `_SIN` |
| 781Eh |  | 27 | 0 |  |  | reprise après une erreur, filet posé en 04:72B5 |
| 7839h |  | 445 | 0 |  | `_OP2`, `_OP1` | reprise après une erreur, filet posé en 04:7285 |
| 79F6h |  | 43 | 3 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 7A21h |  | 3 | 3 |  |  |  |
| 7A24h |  | 53 | 1 |  |  |  |
| 7A59h |  | 11 | 1 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 7A64h |  | 11 | 4 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 7A6Fh |  | 13 | 2 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 7A7Ch |  | 8 | 0 |  |  | filet autour du calcul des équations différentielles : BREAK absorbé, autres erreurs relevées ; reprise après une erreur, filets posés en 04:7A6F, 04:7A64, 04:7A59 |
| 7A84h |  | 3 | 3 |  |  | style de l'équation C559h dans CEC6h (demi-octets de CEEFh, ou 0 / 6 selon grfdot) ; motif de hachure suivant pour les styles 2 et 3 |
| 7A87h |  | 3 | 4 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 7A8Ah |  | 61 | 2 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 7AC7h |  | 69 | 1 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 7B0Ch |  | 7 | 2 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 7B13h |  | 11 | 1 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 7B1Eh |  | 49 | 3 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 7B4Fh |  | 49 | 4 |  |  | passage de ZFIT : compare la valeur aux deux extrêmes gardés sur la pile des nombres |
| 7B80h |  | 36 | 12 |  |  | après chaque point du tracé : ENTER met en pause (Pause), ON arrête le tracé ; pendant ZFIT, ON lève BREAK |
| 7BA4h |  | 25 | 3 |  |  | tracé simultané : équation suivante de la colonne, rang en C558h ; Z quand la colonne est finie |
| 7BBDh |  | 13 | 8 |  |  |  |
| 7BCAh |  | 5 | 2 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 7BCFh |  | 11 | 2 |  |  | élément de liste 1, nombre d'éléments 0 |
| 7BDAh |  | 17 | 3 |  |  |  |
| 7BEBh |  | 31 | 4 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 7C0Ah |  | 20 | 5 |  |  | élément suivant d'une équation à liste (D1AAh jusqu'à D1ACh) |
| 7C1Eh |  | 11 | 3 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 7C29h |  | 15 | 2 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 7C38h |  | 11 | 9 |  |  |  |
| 7C43h |  | 5 | 3 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 7C48h |  | 6 | 1 |  |  | relit dans OP4 la valeur précédente de l'équation de rang C558h (case de 10 octets) ; DE = adresse de la case |
| 7C4Eh |  | 22 | 2 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 7C64h |  | 7 | 2 |  |  | dessine le point de l'équation selon son style (CEC6h) |
| 7C6Bh |  | 13 | 1 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 7C78h |  | 24 | 8 |  |  | fonction 16h de la page 04h ; relie le point courant au précédent selon le style (CEC6h) |
| 7C90h |  | 66 | 1 |  |  | styles 4 et 5 : cercle effacé au point précédent, dessiné au point courant ; trait seulement pour le style 4 |
| 7CD2h |  | 26 | 1 |  |  | utilisée seulement par `_PDspGrph` |
| 7CECh |  | 30 | 2 |  |  | utilisée seulement par `_PDspGrph` |
| 7D0Ah |  | 4 | 1 |  |  | utilisée seulement par `_PDspGrph` |
| 7D0Eh |  | 11 | 3 |  |  | équation suivante à tracer (2F06h), numéro en C559h ; Z s'il n'y en a plus |
| 7D19h |  | 5 | 3 |  |  | pas suivant de t (équations différentielles, bloc C793h) |
| 7D1Eh |  | 5 | 2 |  |  | pas suivant de θ (bloc C6C5h) |
| 7D23h |  | 14 | 2 |  |  | pas suivant de t (mode paramétrique, bloc C722h) |
| 7D31h |  | 86 | 2 |  |  | fonction 17h de la page 04h : t ou θ au pas k (C56Fh) : min + k × pas, depuis BC (min, max, pas) ; retenue au-delà de max |
| 7D87h |  | 11 | 3 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 7D92h |  | 15 | 3 |  |  | mode polaire : paramètre θ, départ θMin |
| 7DA1h |  | 15 | 3 |  |  | mode paramétrique : paramètre t, départ tMin |
| 7DB0h |  | 27 | 2 |  |  | mode fonction : paramètre x, départ xMin ; début du tracé d'une équation : colonne 0 |
| 7DCBh |  | 3 | 2 |  |  |  |
| 7DCEh |  | 29 | 3 |  | `_OP4` | range A et HL, trois octets, en C820h |
| 7DEBh |  | 7 | 1 |  |  | utilisée seulement par `_PDspGrph` |
| 7DF2h |  | 8 | 2 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 7DFAh |  | 23 | 5 |  |  | début du tracé : adresses des données des variables x et y gardées en C814h et C81Ah |
| 7E11h |  | 23 | 4 |  |  |  |
| 7E28h |  | 15 | 1 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 7E37h |  | 2 | 2 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 7E39h |  | 9 | 5 |  |  | remet à zéro le bit 6 du premier octet de B nombres à partir de HL |
| 7E42h |  | 7 | 5 |  |  | partie de l'écran graphe et dessin (contexte 04:4CB6h) |
| 7E49h |  | 5 | 1 |  |  | installe le contexte 04:7E77h : confirmation d'une remise à zéro (« Are you sure? ») |
| 7E4Eh |  | 5 | 1 |  |  | installe le contexte 04:7E84h : confirmation d'une remise à zéro |
| 7E53h |  | 36 | 1 |  | `_curRow` | installe le contexte 04:7E91h : confirmation d'une remise à zéro |
| 7E9Eh |  | 4 | 0 |  |  | met à 0 le bit 4 de (IY+12h) : shiftAlpha |
| 7EA2h |  | 1 | 0 |  |  |  |
| 7EA3h |  | 26 | 0 |  |  | affiche « Mem cleared » |
| 7EBDh |  | 26 | 2 |  | `_curRow` |  |
| 7ED7h |  | 66 | 0 |  |  | affiche « Defaults set » |
| 7F19h |  | 18 | 0 |  |  | partie de l'écran confirmation d'une remise à zéro (contexte 04:7E91h) |
| 7F2Bh |  | 3 | 0 |  |  | touche QUIT : pile du processeur remise à C1D6h, retour à l'écran de calcul ; reprise après une erreur, filets posés en 09:5315, 09:4A18 |
