# Routines de la page 08h

[Sommaire](../README.md) | [Index](../18_index_des_routines.md)

Régressions statistiques, images et bases graphiques, zooms ZINT et ZFIT, parcours des équations du graphe, blocs en RAM paginée, getKy.

254 routines. Une routine commence à toute adresse visée par un appel, un relais, une entrée système ou une table. Colonnes : taille en octets, nombre d'appelants, puis ce que la routine touche directement (ports, cases de RAM nommées, autres pages).

| Adresse | Nom | Taille | Appelants | Entrée système | Touche | Note |
|---|---|---|---|---|---|---|
| 4000h |  | 21 | 4 |  |  | utilisée seulement par `_CLine` |
| 4015h |  | 36 | 3 |  |  | utilisée seulement par `_CLine` |
| 4039h |  | 20 | 2 |  |  |  |
| 404Dh |  | 23 | 2 |  |  |  |
| 4064h | `_CLine` | 12 | 10 |  |  |  |
| 4070h |  | 488 | 1 |  |  | trace un segment entre deux points pris sur la pile des valeurs (quatre nombres) |
| 4258h |  | 185 | 2 |  | `_OP1EXPM`, `_OP2EXPM` |  |
| 4311h |  | 65 | 2 |  | `_OP1EXPM`, `_OP2EXPM` |  |
| 4352h |  | 209 | 1 |  | `_OP1EXT`, `_OP1EXPM`, `_OP1EXPL` |  |
| 4423h |  | 14 | 1 |  |  |  |
| 4431h |  | 15 | 1 |  |  |  |
| 4440h |  | 7 | 1 |  |  | range A et HL, trois octets, en D288h |
| 4447h |  | 47 | 1 |  |  |  |
| 4476h |  | 270 | 1 |  |  |  |
| 4584h |  | 7 | 3 |  |  | range A et HL, trois octets, en C0EAh |
| 458Bh |  | 7 | 12 |  | `_ABS_SRC_ADDR` | rend dans A et HL les trois octets rangés en _ABS_SRC_ADDR (C392h) |
| 4592h |  | 7 | 2 |  |  | range A et HL, trois octets, en C0EDh |
| 4599h |  | 7 | 2 |  |  | rend dans A et HL les trois octets rangés en C0EDh |
| 45A0h |  | 7 | 2 |  |  | rend dans A et HL les trois octets rangés en C0EAh |
| 45A7h |  | 7 | 19 |  |  | rend dans A et HL les trois octets rangés en C0E7h |
| 45AEh |  | 22 | 31 |  |  |  |
| 45C4h |  | 22 | 4 |  |  |  |
| 45DAh |  | 13 | 1 |  |  | corrige les pointeurs vers la table des variables (D298h, D075h, D27Eh) après le retrait d'une entrée |
| 45E7h |  | 118 | 1 |  |  |  |
| 465Dh |  | 40 | 1 |  |  |  |
| 4685h |  | 7 | 1 |  |  | range A et HL, trois octets, en CE1Eh |
| 468Ch |  | 19 | 29 |  |  | utilisée seulement par `_CLine` |
| 469Fh | `_ABS_MOV10TOOP1` | 3 | 2 |  |  |  |
| 46A2h | `_ABS_MOV10TOOP1_noset` | 4 | 2 |  |  |  |
| 46A6h | `_ABS_MOV10B_SET_D` | 5 | 1 |  |  |  |
| 46ABh | `_ABS_MOVFROP1_SET_D` | 3 | 3 |  |  |  |
| 46AEh | `_ABS_MOVFROP1` | 7 | 7 |  |  |  |
| 46B5h | `_ABS_MOV10B` | 4 | 19 |  |  |  |
| 46B9h |  | 7 | 10 |  |  |  |
| 46C3h |  | 6 | 2 |  |  |  |
| 46C9h |  | 7 | 15 |  |  | rend dans A et HL les trois octets rangés en C0D8h |
| 46D0h |  | 7 | 5 |  |  | rend dans A et HL les trois octets rangés en C0DBh |
| 46D7h |  | 7 | 13 |  |  | rend dans A et HL les trois octets rangés en C0DEh |
| 46DEh |  | 7 | 22 |  |  | rend dans A et HL les trois octets rangés en C0E1h |
| 46E5h |  | 7 | 8 |  |  | rend dans A et HL les trois octets rangés en C0E4h |
| 46ECh |  | 7 | 17 |  |  | range A et HL, trois octets, en C0D8h |
| 46F3h |  | 7 | 5 |  |  | range A et HL, trois octets, en C0DEh |
| 46FAh |  | 7 | 7 |  |  | range A et HL, trois octets, en C0E1h |
| 4701h |  | 7 | 6 |  |  | range A et HL, trois octets, en C0E4h |
| 4708h |  | 6 | 1 |  |  |  |
| 470Eh |  | 11 | 2 |  |  |  |
| 4719h |  | 7 | 12 |  |  | range A et HL, trois octets, en C0E7h |
| 4720h | `_SET_ABS_DEST_ADDR` | 7 | 26 |  | `_ABS_DEST_ADDR` |  |
| 4727h |  | 42 | 2 |  |  |  |
| 4751h |  | 83 | 1 |  |  |  |
| 47A4h |  | 10 | 1 |  |  |  |
| 47AEh |  | 76 | 1 |  | `_OP1EXPM` | ZINT : une unité par point autour du point choisi, arrondi ; x0 ± 63, y0 ± 31, graduations à 10 |
| 47FAh |  | 42 | 1 |  |  | range les nouvelles bornes de la fenêtre (xMax, yMax, xMin, yMin) après BOX |
| 4824h |  | 5 | 3 |  |  |  |
| 4829h |  | 88 | 1 |  | `_OP1` | ZFIT : un passage du tracé sans dessin, puis yMin et yMax aux extrêmes trouvés |
| 4881h |  | 10 | 0 |  |  | reprise après une erreur, filet posé en 08:4829 |
| 488Bh |  | 68 | 1 |  | `_OP1`, `_OP2EXPM`, `_OP2` | contrôle de la plage du paramètre : (max - min) du signe du pas, (max - min) / pas sous 65 536, sinon erreur GRAPH WINDOW |
| 48CFh |  | 3 | 0 |  |  | reprise après une erreur, filet posé en 08:488E |
| 48DCh |  | 45 | 1 |  |  | mode polaire : r et θ convertis en x et y, rangés dans les variables x et y (adresses en C814h, C81Ah) |
| 4909h |  | 13 | 0 |  | `_OP1`, `_OP2` | reprise après une erreur, filet posé en 08:48E4 ; point polaire sans valeur : OP1 et OP2 marqués du type 20h |
| 4916h |  | 133 | 1 |  |  |  |
| 499Bh |  | 27 | 1 |  |  |  |
| 49B6h |  | 58 | 1 |  | `_OP1` | range le tampon du graphe dans l'image nommée dans OP1, créée si besoin |
| 49F0h |  | 11 | 1 |  |  |  |
| 49FBh |  | 30 | 1 |  |  |  |
| 4A19h |  | 46 | 1 |  |  | superpose au tampon du graphe l'image nommée dans OP1 (OU sur 1008 octets) |
| 4A47h |  | 3 | 1 |  |  |  |
| 4A4Ah |  | 455 | 1 |  | `_OP3EXPL`, `_OP1`, `_OP1EXPL` | STGDB : crée la base de données graphique du mode courant (types 0Dh à 10h) |
| 4C11h |  | 6 | 4 |  | `_OP3` |  |
| 4C1Dh |  | 3 | 1 |  |  |  |
| 4C20h |  | 774 | 1 |  | `_OP3EXPL`, `_OP3`, `_OP1EXPL` | RCGDB : recopie une base de données graphique |
| 4F26h |  | 7 | 0 |  |  | reprise après une erreur, filet posé en 08:4D68 |
| 4F2Dh |  | 22 | 4 |  | `_OP1EXPL` |  |
| 4F43h |  | 17 | 3 |  | `_OP1` |  |
| 4F54h |  | 38 | 2 |  |  | bloc des styles du mode : 50 octets, ou 5 en mode différentiel |
| 4F7Ah |  | 57 | 2 |  | `_MM_NUM_BYTES` | bloc de RAM du mode courant pour une base de graphe : début en HL, longueur en C399h |
| 4FB3h |  | 57 | 2 |  |  |  |
| 4FECh |  | 4 | 1 |  |  | StGDB : compte les équations du mode (C0A1h) et leur taille (C09Fh) |
| 4FF0h |  | 13 | 1 |  | `_OP3`, `_OP3EXPL` |  |
| 4FFDh |  | 5 | 2 |  | `_OP2EXPL` | parcours des équations du mode, action en A (C096h) : 1 type 14h vers 0Ah, 3 FnOn, 4 FnOff, 5 suppression |
| 5002h |  | 4 | 1 |  |  |  |
| 5006h |  | 4 | 1 |  |  |  |
| 500Ah |  | 1 | 1 |  |  |  |
| 500Bh |  | 494 | 1 |  | `_OP2EXPL`, `_OP1EXPM`, `_OP3M`, `_OP3`, `_OP1EXPL` |  |
| 51F9h |  | 4 | 3 |  |  |  |
| 51FDh |  | 37 | 1 |  |  |  |
| 5222h |  | 16 | 1 |  |  |  |
| 5262h |  | 29 | 4 |  |  |  |
| 527Fh |  | 5 | 6 |  | port 6 |  |
| 5284h |  | 138 | 1 |  |  |  |
| 530Eh | `_mm_ldir` | 265 | 10 |  |  |  |
| 5417h |  | 138 | 1 |  |  |  |
| 54A1h | `_mm_lddr` | 267 | 2 |  |  |  |
| 55ACh |  | 5 | 2 |  |  |  |
| 55B1h |  | 198 | 3 |  | `_OP6`, `_OP6EXPL` |  |
| 5677h |  | 91 | 3 |  | `_OP6` |  |
| 56D2h |  | 27 | 1 |  |  |  |
| 56EDh |  | 31 | 1 |  |  |  |
| 570Ch |  | 31 | 1 |  |  |  |
| 572Bh |  | 27 | 1 |  |  |  |
| 5746h |  | 158 | 1 |  | `_OP2M`, `_OP2`, `_OP2EXPM` |  |
| 57E4h |  | 44 | 1 |  |  |  |
| 5810h |  | 71 | 2 |  | `_OP2EXPM`, `_OP2M` |  |
| 5857h |  | 8 | 1 |  |  |  |
| 585Fh |  | 10 | 3 |  |  |  |
| 5869h |  | 19 | 3 |  |  |  |
| 587Ch |  | 311 | 1 |  |  |  |
| 59B3h |  | 25 | 1 |  |  |  |
| 59CCh |  | 36 | 1 |  |  |  |
| 59F0h |  | 23 | 2 |  |  |  |
| 5A07h |  | 29 | 3 |  |  |  |
| 5A24h |  | 35 | 2 |  |  |  |
| 5A47h |  | 12 | 1 |  |  |  |
| 5A53h |  | 169 | 1 |  |  |  |
| 5AFCh |  | 10 | 3 |  |  |  |
| 5B06h |  | 49 | 2 |  |  |  |
| 5B37h |  | 32 | 2 |  |  |  |
| 5B57h |  | 8 | 1 |  |  |  |
| 5B5Fh |  | 12 | 1 |  |  |  |
| 5B6Bh |  | 266 | 1 |  | `_OP6`, `_OP6EXPL` |  |
| 5C75h |  | 32 | 2 |  | `_OP6` |  |
| 5C95h |  | 11 | 2 |  |  |  |
| 5CA0h |  | 13 | 2 |  |  |  |
| 5CADh |  | 11 | 2 |  |  |  |
| 5CB8h |  | 3 | 3 |  |  |  |
| 5CBBh |  | 50 | 4 |  |  |  |
| 5CFCh |  | 59 | 5 |  |  |  |
| 5D37h |  | 16 | 1 |  |  |  |
| 5D47h |  | 12 | 1 |  |  |  |
| 5D53h |  | 30 | 1 |  |  |  |
| 5D71h |  | 34 | 3 |  |  |  |
| 5D93h |  | 145 | 1 |  |  |  |
| 5E24h |  | 103 | 1 |  | `_OP1`, `_OP1EXPL` |  |
| 5E8Bh |  | 3 | 2 |  |  |  |
| 5E8Eh |  | 21 | 9 |  |  |  |
| 5EA9h |  | 46 | 1 |  | `_penCol` | trace d'un tracé statistique : P et son numéro en haut à droite, puis les coordonnées selon le type |
| 5ED7h |  | 70 | 1 |  |  |  |
| 5F1Dh |  | 48 | 1 |  |  |  |
| 5F4Dh |  | 20 | 2 |  | `_OP2` |  |
| 5F61h |  | 27 | 2 |  | `_OP2`, `_OP2EXPL` |  |
| 5F7Ch |  | 39 | 1 |  |  |  |
| 5FA3h |  | 20 | 2 |  |  |  |
| 5FB7h |  | 23 | 2 |  |  |  |
| 5FCEh |  | 9 | 1 |  |  |  |
| 5FD7h |  | 8 | 1 |  |  |  |
| 5FDFh |  | 15 | 1 |  |  |  |
| 5FEEh |  | 30 | 1 |  |  |  |
| 600Ch |  | 8 | 4 |  | `_OP6` |  |
| 6014h |  | 14 | 2 |  |  |  |
| 6022h |  | 6 | 6 |  | `_OP6` |  |
| 6028h |  | 15 | 4 |  |  |  |
| 6037h |  | 14 | 1 |  | `_OP1EXPL`, `_OP1EXPM` |  |
| 6045h |  | 224 | 6 |  | `_OP6`, `_OP6EXPL` |  |
| 6125h |  | 7 | 5 |  |  |  |
| 612Ch |  | 7 | 7 |  |  | rend dans A et HL les trois octets rangés en C814h |
| 613Dh |  | 5 | 10 |  |  | teste le bit 5 de (IY+25h) |
| 6142h |  | 28 | 4 |  |  |  |
| 615Eh |  | 20 | 3 |  |  |  |
| 6172h |  | 7 | 2 |  |  | rend dans A et HL les trois octets rangés en C823h |
| 6179h |  | 7 | 11 |  |  |  |
| 6180h |  | 11 | 2 |  | `_OP1EXPM` |  |
| 618Bh |  | 9 | 0 |  |  | reprise après une erreur, filet posé en 08:6330 |
| 6194h |  | 15 | 1 |  |  |  |
| 61A3h |  | 122 | 2 |  | `_OP3`, `_OP3EXPM` |  |
| 621Dh |  | 68 | 1 |  | `_OP2` | calcul statistique : entrée commune des régressions et de TwoVar, numéro de modèle dans B |
| 626Bh |  | 6 | 1 |  |  | calcul statistique : entrée de OneVar |
| 6271h |  | 532 | 1 |  | `_OP6` |  |
| 6485h |  | 3 | 3 |  |  |  |
| 6488h |  | 5 | 1 |  |  |  |
| 648Dh |  | 619 | 1 |  | `_OP6`, `_OP6EXPL`, `_OP6M` |  |
| 66F8h |  | 394 | 1 |  | `_OP6`, `_OP6EXPM` | met à 1 le bit 6 de (IY+29h) |
| 6882h |  | 5 | 2 |  |  |  |
| 6887h |  | 15 | 2 |  |  |  |
| 6896h |  | 1571 | 2 |  | `_OP6`, `_OP2`, `_OP1EXPM`, `_OP4`, `_OP2M`, `_OP3` |  |
| 6EB9h |  | 3 | 4 |  |  | SinR : produit ajouté à une case du système |
| 6EBCh |  | 1 | 3 |  |  |  |
| 6EBDh |  | 19 | 6 |  |  |  |
| 6ED0h |  | 8 | 4 |  |  | ln x si le bit 1 du modèle est mis (LnR, PwrR), ln y si le bit 0 l'est (ExpR, PwrR) |
| 6ED8h |  | 6 | 3 |  |  |  |
| 6EDEh |  | 4 | 2 |  | `_OP6` |  |
| 6EE2h |  | 3 | 1 |  |  |  |
| 6EE5h |  | 20 | 6 |  |  |  |
| 6EF9h |  | 9 | 4 |  | `_OP6` |  |
| 6F02h |  | 5 | 2 |  |  |  |
| 6F07h |  | 13 | 3 |  |  |  |
| 6F14h |  | 7 | 6 |  |  | range A et HL, trois octets, en C0DBh |
| 6F1Bh |  | 15 | 1 |  |  |  |
| 6F2Ah |  | 79 | 2 |  | `_OP6` |  |
| 6F79h |  | 741 | 1 |  | `_OP6`, `_OP6EXPL`, `_OP4`, `_OP1`, `_OP1EXPM` |  |
| 725Eh |  | 16 | 4 |  |  | LgstR : produit d'une correction par le terme du second membre gardé avant la résolution, cumulé dans OP4 |
| 726Eh |  | 8 | 1 |  |  |  |
| 7276h |  | 87 | 2 |  |  | LgstR : somme des carrés des écarts, pondérée par les fréquences, sur la forme m + h·tanh(k(x - x0) + φ) |
| 72CDh |  | 373 | 1 |  | `_OP5` |  |
| 7442h |  | 27 | 2 |  | `_OP5` |  |
| 7478h |  | 9 | 3 |  |  |  |
| 7481h |  | 16 | 1 |  |  |  |
| 7491h |  | 13 | 1 |  |  |  |
| 749Eh |  | 7 | 7 |  |  | `_MOV10TOOP2` ; avec HL = C4DDh |
| 74A5h |  | 7 | 7 |  |  | `_MOV10TOOP2` ; avec HL = C4E7h |
| 74ACh |  | 7 | 4 |  |  | `_MOV10TOOP2` ; avec HL = C4F1h |
| 74B3h |  | 7 | 5 |  |  | `_MOV10TOOP2` ; avec HL = C4FBh |
| 74BAh |  | 63 | 2 |  |  |  |
| 74F9h |  | 101 | 1 |  |  |  |
| 755Eh |  | 116 | 1 |  |  |  |
| 75D2h |  | 230 | 2 |  | `_OP6`, `_OP1EXPM` |  |
| 76B8h |  | 43 | 1 |  |  |  |
| 76E3h |  | 527 | 4 |  | `_OP6`, `_OP6EXPL`, `_OP1`, `_OP1EXPL`, `_OP2M` |  |
| 78F2h |  | 11 | 7 |  |  |  |
| 78FDh |  | 7 | 1 |  |  |  |
| 7904h |  | 4 | 4 |  |  |  |
| 7908h |  | 4 | 5 |  |  |  |
| 790Ch |  | 4 | 1 |  |  |  |
| 7910h |  | 16 | 5 |  |  |  |
| 7920h |  | 52 | 2 |  | `_OP6` |  |
| 7954h |  | 14 | 3 |  | `_OP6` |  |
| 7962h |  | 160 | 6 |  | `_OP6`, `_OP6EXPL` |  |
| 7A02h |  | 15 | 2 |  |  |  |
| 7A11h |  | 19 | 1 |  | `_OP6`, `_OP6EXPL` |  |
| 7A24h |  | 10 | 5 |  | `_OP6` |  |
| 7A2Eh |  | 9 | 0 |  |  | reprise après une erreur, filet posé en 08:7746 |
| 7A37h |  | 8 | 6 |  | `_OP6` |  |
| 7A3Fh |  | 14 | 1 |  |  |  |
| 7A4Dh |  | 502 | 2 |  | `_OP1EXPM`, `_OP6EXPL`, `_OP6` |  |
| 7C43h |  | 11 | 2 |  |  | OP1 = somme des trois nombres qui se suivent à partir de HL |
| 7C4Eh |  | 17 | 2 |  | `_OP6` |  |
| 7C5Fh |  | 12 | 2 |  | `_OP6` |  |
| 7C6Bh |  | 11 | 2 |  | `_OP6` |  |
| 7C76h |  | 28 | 2 |  |  |  |
| 7C92h |  | 22 | 2 |  |  |  |
| 7CA8h |  | 12 | 2 |  |  |  |
| 7CB4h |  | 44 | 2 |  | `_OP6EXPL`, `_OP6` |  |
| 7CE0h |  | 7 | 3 |  |  |  |
| 7CFBh |  | 11 | 5 |  |  | copie dans OP1 la valeur placée en 7e position depuis le sommet de la pile des valeurs |
| 7D06h |  | 4 | 1 |  |  | copie dans OP1 la valeur placée en 8e position depuis le sommet de la pile des valeurs |
| 7D0Ah |  | 4 | 1 |  |  | copie dans OP1 la valeur placée en 10e position depuis le sommet de la pile des valeurs |
| 7D0Eh |  | 4 | 1 |  |  | copie dans OP1 la valeur placée en 9e position depuis le sommet de la pile des valeurs |
| 7D12h |  | 4 | 1 |  |  | copie dans OP1 la valeur placée en 11e position depuis le sommet de la pile des valeurs |
| 7D16h |  | 7 | 3 |  |  | copie dans OP2 la valeur placée en 6e position depuis le sommet de la pile des valeurs |
| 7D1Dh |  | 4 | 1 |  |  | copie dans OP2 la valeur placée en 7e position depuis le sommet de la pile des valeurs |
| 7D21h |  | 4 | 1 |  |  | copie dans OP2 la valeur placée en 8e position depuis le sommet de la pile des valeurs |
| 7D25h |  | 4 | 2 |  |  | copie dans OP2 la valeur placée en 5e position depuis le sommet de la pile des valeurs |
| 7D29h |  | 12 | 29 |  |  | range OP1 dans le résultat statistique de rang A |
| 7D35h |  | 5 | 1 |  |  | copie dans OP1 le résultat statistique de rang A |
| 7D3Ah |  | 7 | 1 |  |  | adresse du résultat statistique de rang A ; erreur UNDEFINED si les résultats ne sont pas à jour |
| 7D41h |  | 33 | 2 |  |  | rend dans HL l'adresse du résultat statistique de rang A : C415h + 10 × A |
| 7D62h |  | 15 | 1 |  |  |  |
| 7D71h |  | 45 | 1 |  |  |  |
| 7D9Eh |  | 51 | 1 |  |  |  |
| 7DD1h |  | 13 | 4 |  | port 6 |  |
| 7DDEh |  | 145 | 1 |  | port 2, `_curRow` |  |
| 7E6Fh |  | 7 | 4 |  |  |  |
| 7E76h |  | 20 | 3 |  |  |  |
| 7E8Ah |  | 26 | 1 |  | `_curRow` | affiche « FAIL » |
| 7F06h | `_getky` | 27 | 1 |  |  | getKy : lit et efface C006h, traduit le code de balayage par la table 7F21h, nombre dans OP1 |
