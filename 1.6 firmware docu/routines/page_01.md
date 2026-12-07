# Routines de la page 01h

[Sommaire](../README.md) | [Index](../18_index_des_routines.md)

Affichage du texte en grande et petite police, menus et leurs libellés, tables de touches.

170 routines. Une routine commence à toute adresse visée par un appel, un relais, une entrée système ou une table. Colonnes : taille en octets, nombre d'appelants, puis ce que la routine touche directement (ports, cases de RAM nommées, autres pages).

| Adresse | Nom | Taille | Appelants | Entrée système | Touche | Note |
|---|---|---|---|---|---|---|
| 4000h |  | 43 | 1 |  |  | installe le contexte 01:402Bh : catalogue des commandes (CATALOG) |
| 4038h |  | 420 | 0 |  | `_curRow` | partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) |
| 41DCh |  | 52 | 2 |  |  | partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) |
| 4210h |  | 20 | 0 |  |  | partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) |
| 4224h |  | 1 | 0 |  |  | partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) |
| 4225h |  | 35 | 2 |  |  |  |
| 4248h |  | 33 | 0 |  | `_curRow` | partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) |
| 4269h |  | 32 | 3 |  | `_curCol` | partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) |
| 4289h |  | 3 | 1 |  |  | partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) |
| 428Ch |  | 3 | 4 |  |  | partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) |
| 428Fh |  | 28 | 1 |  |  | partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) |
| 42ABh |  | 58 | 2 |  |  | partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) |
| 42E5h |  | 19 | 3 |  |  | partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) |
| 42F8h |  | 3 | 0 |  |  | touche QUIT : pile du processeur remise à C1D6h, retour à l'écran de calcul ; reprise après une erreur, filets posés en 09:5315, 09:4A18 |
| 42FBh |  | 10 | 3 |  |  | partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) |
| 4305h |  | 12 | 3 |  |  | partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) |
| 4311h |  | 40 | 3 |  | `_curRow` | partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) |
| 4339h |  | 11 | 2 |  | `_curCol` | partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) |
| 4344h |  | 10 | 4 |  | `_curCol` | partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) |
| 434Eh |  | 16 | 1 |  |  |  |
| 435Eh |  | 55 | 1 |  | `_OP1EXPL` |  |
| 4395h |  | 18 | 2 |  |  |  |
| 43A7h |  | 9 | 3 |  |  |  |
| 43B0h |  | 181 | 1 |  |  |  |
| 4499h |  | 52 | 1 |  | `_penCol` | fait clignoter le curseur : compteur C00Eh, puis effacement ou dessin selon curOn |
| 44CDh |  | 22 | 1 |  |  |  |
| 44E3h |  | 51 | 2 |  |  |  |
| 4516h |  | 16 | 1 |  |  |  |
| 4526h |  | 124 | 2 |  |  |  |
| 45A2h |  | 31 | 2 |  |  |  |
| 45D5h |  | 11 | 1 |  |  | trois cases d'applications du menu MATH sans effet (genre 6), puis menus 04h et 0Ah reconstruits |
| 45E0h |  | 19 | 1 |  |  | reconstruit en RAM les deux copies du menu MATH (04h en D64Ch, 0Ah en D62Ch) depuis le modèle 45C1h |
| 45F3h |  | 9 | 2 |  |  |  |
| 45FCh |  | 89 | 1 |  | `_curRow` |  |
| 4655h |  | 6 | 3 |  |  | ouvre le menu de numéro A comme menu d'écran (pile 1) |
| 465Bh |  | 22 | 1 |  |  |  |
| 4671h |  | 8 | 3 |  |  |  |
| 4679h |  | 27 | 1 |  |  | ouvre le menu désigné par un article de genre 2 ou 5 |
| 4694h |  | 6 | 1 |  |  | ouvre le menu de numéro A |
| 469Ah |  | 5 | 1 |  |  |  |
| 469Fh |  | 4 | 1 |  |  |  |
| 46A3h |  | 11 | 2 |  |  |  |
| 46AEh |  | 88 | 2 |  |  | ouvre la définition de menu désignée par HL selon son octet d'options |
| 4706h |  | 115 | 1 |  |  |  |
| 4779h |  | 17 | 1 |  |  | retire un menu de la pile 2 |
| 478Ah |  | 17 | 1 |  |  | retire un menu de la pile 1 |
| 479Bh |  | 12 | 1 |  |  |  |
| 47A7h |  | 25 | 3 |  |  | vide les deux piles de menus et rend à l'écran ses 8 lignes |
| 47C0h |  | 5 | 1 |  |  |  |
| 47C5h |  | 12 | 6 |  |  | vide la pile 2 des menus |
| 47D1h |  | 12 | 5 |  |  | vide la pile 1 des menus |
| 47DDh |  | 53 | 3 |  |  |  |
| 4812h |  | 13 | 3 |  |  |  |
| 481Fh |  | 83 | 2 |  |  | recopie dans un tampon de rangée les adresses des cinq articles affichés, ou appelle la routine d'un menu de noms |
| 4872h |  | 164 | 3 |  |  | choisit et dessine les deux rangées de menu |
| 4916h |  | 127 | 2 |  |  |  |
| 499Bh |  | 209 | 2 |  | `_penRow` | dessine une rangée de cinq cases |
| 4A6Ch |  | 41 | 1 |  | `_penCol` |  |
| 4A95h |  | 11 | 2 |  |  |  |
| 4AA0h |  | 10 | 2 |  |  | D13Eh = 8 moins le nombre de rangées de menu |
| 4AAAh |  | 49 | 1 |  |  | touche MORE : avance de cinq articles dans le menu du bas |
| 4ADBh |  | 27 | 6 |  |  | IX = niveau de pile du menu de la rangée du bas |
| 4AF6h |  | 42 | 2 |  |  | IX = niveau de pile du menu de la rangée du haut |
| 4B20h |  | 4 | 0 |  |  | routine du menu 1Ah ; menu des noms de constantes |
| 4B24h |  | 4 | 0 |  |  | routine du menu 1Dh ; menu des noms de vecteurs |
| 4B28h |  | 4 | 0 |  |  | routine du menu 23h ; menu des noms de matrices |
| 4B2Ch |  | 8 | 0 |  |  | routine du menu 29h ; routine du menu 2Ah ; menu des noms de programmes |
| 4B34h |  | 10 | 0 |  |  | routine du menu 36h ; menu des noms de listes, avec xStat, yStat et fStat en tête |
| 4B3Eh |  | 4 | 0 |  |  | routine du menu 5Ah ; menu des noms de listes |
| 4B42h |  | 4 | 0 |  |  | routine du menu 64h ; menu des noms de équations |
| 4B46h |  | 4 | 0 |  |  | routine du menu 69h ; menu des noms de images |
| 4B4Ah |  | 45 | 0 |  |  | routine du menu 6Ah ; menu des noms de bases de données graphiques du mode courant |
| 4B77h |  | 51 | 1 |  |  |  |
| 4BAAh |  | 140 | 2 |  |  |  |
| 4C36h |  | 71 | 4 |  | `_OP1` |  |
| 4C7Dh |  | 41 | 3 |  | `_OP1` |  |
| 4CA6h |  | 40 | 1 |  | `_OP1` |  |
| 4CCEh |  | 14 | 2 |  |  |  |
| 4CDCh |  | 15 | 2 |  |  |  |
| 4CEBh |  | 14 | 4 |  | `_OP1` |  |
| 4CF9h |  | 21 | 2 |  |  |  |
| 4D0Eh |  | 98 | 1 |  |  |  |
| 4D70h |  | 101 | 1 |  |  | lit un nom d'unité dans le programme et rend son code dans A |
| 4DD5h |  | 9 | 2 |  |  | met une lettre minuscule en majuscule |
| 4DDEh |  | 26 | 1 |  |  |  |
| 6816h |  | 7 | 1 |  |  | appel d'une fonction numérotée de la page 01h (entrée système 5724h) |
| 6827h |  | 15 | 1 |  |  | installe le contexte 01:68D0h : réglages de mode (MODE) |
| 6836h |  | 24 | 1 |  |  |  |
| 684Eh |  | 16 | 3 |  |  | pose une liste de réglages : adresse en D137h, nombre d'articles en D139h, article 0 |
| 685Eh |  | 24 | 1 |  |  | fonction 01h de la page 01h ; redessine l'écran de réglages : chaque article de la liste par 6AA4h |
| 6876h |  | 1 | 0 |  |  |  |
| 6877h |  | 13 | 0 |  |  | partie de l'écran réglages d'un tracé statistique, sur le modèle de MODE (contexte 01:692Eh) |
| 6884h |  | 30 | 0 |  |  | partie de l'écran format du graphe (FORMT) (contexte 01:6921h) |
| 68A2h |  | 1 | 0 |  |  |  |
| 68A3h |  | 35 | 1 |  |  |  |
| 68DDh |  | 68 | 1 |  |  | installe le contexte 01:6921h : format du graphe (FORMT) |
| 693Bh |  | 11 | 1 |  |  | installe le contexte 01:692Eh : réglages d'un tracé statistique, sur le modèle de MODE |
| 6946h |  | 20 | 1 |  |  |  |
| 695Ah |  | 6 | 1 |  |  | installe le contexte 01:6921h : format du graphe (FORMT) |
| 6960h |  | 5 | 1 |  |  |  |
| 6965h |  | 16 | 0 |  |  | fonction 02h de la page 01h ; pose la liste de réglages HL de A articles, article 0, puis redessine |
| 6975h |  | 13 | 0 |  |  | partie de l'écran réglages d'un tracé statistique, sur le modèle de MODE (contexte 01:692Eh) |
| 6982h |  | 124 | 0 |  |  | fonction 03h de la page 01h ; touches d'un écran de réglages : ENTER, flèches vers les voisins de l'article courant |
| 69FEh |  | 66 | 1 |  |  |  |
| 6A40h |  | 13 | 1 |  | `_curRow`, `_curCol` |  |
| 6A4Dh |  | 87 | 5 |  |  | fonction 00h de la page 01h ; IX = adresse de l'article de réglage courant (liste + 17 × D13Ah), aussi rangée en D13Bh |
| 6AA4h |  | 75 | 4 |  | `_curRow` | écrit le libellé de l'article de réglage IX, en vidéo inverse s'il est le réglage en cours |
| 6AEFh |  | 52 | 69 |  |  | fonction 04h de la page 01h ; applique l'article de réglage IX : valeur à la place des bits du masque dans l'octet réglé, puis drapeaux selon l'octet d'options |
| 6B23h |  | 9 | 2 |  |  |  |
| 6B2Ch |  | 11 | 0 |  |  |  |
| 6B37h |  | 5 | 0 |  |  |  |
| 6B3Ch |  | 12 | 2 |  | `_curRow` |  |
| 6B48h |  | 12 | 1 |  | `_curRow` | écrit la flèche 1Eh en haut à droite de l'écran (ligne 0, colonne 20) |
| 6C6Fh |  | 4 | 0 |  |  | fonction 04h de la page 01h ; applique l'article de réglage IX : valeur à la place des bits du masque dans l'octet réglé, puis drapeaux selon l'octet d'options |
| 7164h | `_putmap` | 191 | 12 |  | `_curCol` |  |
| 7223h |  | 19 | 4 |  |  | prépare une ligne de points d'un caractère, inversée si textInverse est mis |
| 7236h | `_putc` | 40 | 12 |  | `_curRow` |  |
| 725Eh |  | 120 | 1 |  | `_curRow`, `_curCol` |  |
| 72D6h |  | 41 | 1 |  | `_OP1` | écrit HL en décimal sur cinq caractères, zéros de tête remplacés par des espaces |
| 72FFh | `_puts` | 25 | 3 |  | `_curRow` |  |
| 7318h | `_putps` | 10 | 1 |  |  |  |
| 7322h |  | 16 | 1 |  |  |  |
| 7332h |  | 46 | 1 |  | `_curRow` |  |
| 7360h |  | 166 | 4 |  | `_curRow`, `_curCol` |  |
| 7406h |  | 20 | 1 |  | `_curRow` |  |
| 741Ah |  | 27 | 1 |  | `_curRow`, `_curCol` |  |
| 7435h |  | 68 | 1 |  | `_curRow`, `_curCol` |  |
| 7479h |  | 24 | 0 |  |  |  |
| 7491h |  | 10 | 2 |  |  |  |
| 749Bh |  | 39 | 1 |  | `_curRow`, `_curCol` |  |
| 74C2h |  | 9 | 1 |  |  |  |
| 74CBh |  | 10 | 3 |  | `_curRow` |  |
| 74D5h | `_newline` | 111 | 6 |  | `_curCol` |  |
| 7544h |  | 36 | 4 |  | `_curCol` | recule le curseur à la fin de la ligne précédente |
| 7568h |  | 14 | 2 |  | `_curRow` | curseur une ligne plus bas, sans dépasser la dernière ligne (D13Eh) |
| 7576h |  | 85 | 2 |  |  |  |
| 75CBh |  | 20 | 3 |  | `_curRow` |  |
| 75DFh |  | 15 | 2 |  | `_curRow` | curseur une ligne plus haut, sans dépasser la première (D13Dh) |
| 75EEh |  | 94 | 2 |  |  |  |
| 764Ch |  | 15 | 3 |  |  |  |
| 765Bh |  | 14 | 3 |  |  |  |
| 7669h | `_clrLCD` | 23 | 2 |  |  |  |
| 7680h |  | 13 | 2 |  |  |  |
| 768Dh | `_clrScrn` | 22 | 3 |  |  |  |
| 76A3h |  | 81 | 2 |  |  | efface la zone de texte de l'écran et sa copie en mémoire, curseur en haut |
| 76F4h |  | 35 | 6 |  | `_curCol` | remplit d'espaces la fin de la ligne de texte |
| 7717h |  | 31 | 3 |  | `_curRow` |  |
| 7736h |  | 11 | 4 |  | `_curRow` |  |
| 7741h |  | 22 | 5 |  | `_curRow` | rend dans HL l'adresse, dans _textShadow, de la case du curseur |
| 7757h |  | 6 | 1 |  |  |  |
| 775Dh | `_vputmap` | 246 | 3 |  | `_penCol` |  |
| 7853h |  | 22 | 0 |  |  |  |
| 7870h |  | 21 | 2 |  |  |  |
| 7885h | `_vputs` | 17 | 1 |  |  |  |
| 7896h | `_vputsn` | 12 | 2 |  |  |  |
| 78A2h | `_runindicon` | 24 | 2 |  |  |  |
| 78BAh | `_runindicoff` | 13 | 2 |  |  |  |
| 78C7h |  | 11 | 0 |  |  | partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) |
| 78D2h |  | 21 | 1 |  | `_curRow` |  |
| 78E7h |  | 27 | 3 |  | `_curRow` |  |
| 7902h |  | 14 | 2 |  |  |  |
| 7910h |  | 55 | 0 |  | `_curRow` |  |
| 7947h |  | 13 | 1 |  |  |  |
| 7954h |  | 15 | 3 |  | `_curRow` |  |
| 7963h |  | 47 | 1 |  | `_curRow`, `_curCol` |  |
| 7992h |  | 39 | 1 |  |  |  |
| 79B9h |  | 14 | 1 |  |  |  |
| 79C7h |  | 29 | 0 |  |  | utilisée seulement par `_getkey` |
| 79E4h |  | 8 | 8 |  |  |  |
| 79ECh |  | 71 | 1 |  |  |  |
