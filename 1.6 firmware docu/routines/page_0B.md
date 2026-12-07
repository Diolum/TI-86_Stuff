# Routines de la page 0Bh

[Sommaire](../README.md) | [Index](../18_index_des_routines.md)

Éditeurs à l'écran : listes, statistiques, tables.

394 routines. Une routine commence à toute adresse visée par un appel, un relais, une entrée système ou une table. Colonnes : taille en octets, nombre d'appelants, puis ce que la routine touche directement (ports, cases de RAM nommées, autres pages).

| Adresse | Nom | Taille | Appelants | Entrée système | Touche | Note |
|---|---|---|---|---|---|---|
| 4016h |  | 17 | 2 |  |  |  |
| 4027h |  | 10 | 1 |  |  |  |
| 4031h |  | 160 | 1 |  |  | installe le contexte 0B:41E6h : éditeur de listes (LIST EDIT, STAT EDIT) |
| 40D1h |  | 38 | 2 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 40F7h |  | 8 | 4 |  |  | installe le contexte 0B:41E6h : éditeur de listes (LIST EDIT, STAT EDIT) |
| 40FFh |  | 15 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 410Eh |  | 43 | 7 |  |  |  |
| 4139h |  | 48 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4169h |  | 50 | 3 |  |  |  |
| 419Bh |  | 10 | 2 |  | `_penCol`, `_penRow` | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 41A5h |  | 65 | 0 |  | `_curRow` | routine de contexte, rangée comme sixième routine en 0B:434B ; routine de contexte, rangée comme sixième routine en 0B:4302 ; routine de contexte, rangée comme sixième routine en 0B:4409 |
| 41F3h |  | 129 | 0 |  | `_curRow` | routine de contexte, rangée comme cinquième routine en 0B:51E3 |
| 4274h |  | 27 | 2 |  |  |  |
| 428Fh |  | 52 | 1 |  |  |  |
| 42C3h |  | 77 | 1 |  |  |  |
| 4310h |  | 137 | 1 |  | `_OP1EXPM` | routine de contexte, rangée comme première routine en 0B:412D ; routine de contexte, rangée comme première routine en 0B:467C ; routine de contexte, rangée comme première routine en 0B:4330 ; routine de contexte, rangée comme première routine en 0B:42E8 ; routine de contexte, rangée comme première routine en 0B:415F |
| 4399h |  | 70 | 1 |  |  |  |
| 43DFh |  | 42 | 0 |  | `_curRow` | routine de contexte, rangée comme cinquième routine en 0B:45AE ; routine de contexte, rangée comme cinquième routine en 0B:5077 ; routine de contexte, rangée comme cinquième routine en 0B:4631 |
| 4409h |  | 342 | 0 |  | `_curRow` | routine de contexte, rangée comme cinquième routine en 0B:43D5 |
| 455Fh |  | 8 | 2 |  |  |  |
| 4567h |  | 59 | 3 |  |  |  |
| 45A2h |  | 77 | 1 |  |  |  |
| 45EFh |  | 46 | 2 |  | `_curRow` | routine de contexte, rangée comme première routine en 0B:44AF |
| 461Dh |  | 110 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 468Bh |  | 114 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 46FDh |  | 119 | 2 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4774h |  | 259 | 3 |  | `_OP1`, `_curRow` | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4877h |  | 10 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4881h |  | 10 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 488Bh |  | 21 | 2 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 48A0h |  | 91 | 0 |  |  | routine de contexte, rangée comme première routine en 0B:4625 |
| 48FBh |  | 4 | 6 |  |  |  |
| 48FFh |  | 44 | 5 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 492Bh |  | 3 | 13 |  |  |  |
| 492Eh |  | 14 | 2 |  |  |  |
| 493Ch |  | 22 | 1 |  | `_penCol` | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4952h |  | 12 | 2 |  | `_curRow`, `_penRow` | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 495Eh |  | 24 | 6 |  | `_curRow` |  |
| 4976h |  | 3 | 10 |  |  |  |
| 4979h |  | 10 | 3 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4983h |  | 33 | 3 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 49A4h |  | 23 | 0 |  |  | reprise après une erreur, filet posé en 0B:498B |
| 49BBh |  | 31 | 3 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 49DAh |  | 256 | 5 |  |  |  |
| 4ADAh |  | 6 | 2 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4AE0h |  | 53 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4B15h |  | 14 | 1 |  |  | affiche « ________ » |
| 4B23h |  | 53 | 2 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4B58h |  | 6 | 2 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4B5Eh |  | 30 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4B7Ch |  | 9 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4B85h |  | 12 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4B91h |  | 10 | 2 |  |  |  |
| 4B9Bh |  | 31 | 2 |  |  |  |
| 4BC2h |  | 5 | 4 |  |  |  |
| 4BC7h |  | 8 | 1 |  |  |  |
| 4BCFh |  | 24 | 7 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4BE7h |  | 7 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4BEEh |  | 16 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4BFEh |  | 8 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4C06h |  | 19 | 6 |  |  |  |
| 4C19h |  | 30 | 5 |  | `_curRow`, `_penCol` |  |
| 4C37h |  | 41 | 4 |  |  |  |
| 4C60h |  | 14 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4C6Eh |  | 8 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4C76h |  | 8 | 1 |  |  | affiche « Name= » |
| 4C7Eh |  | 3 | 23 |  |  |  |
| 4C81h |  | 1 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4C82h |  | 15 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4C91h |  | 5 | 1 |  |  |  |
| 4C96h |  | 46 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4CC4h |  | 24 | 3 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4CDCh |  | 8 | 1 |  |  |  |
| 4CE4h |  | 8 | 8 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4CECh |  | 79 | 3 |  | `_curRow` | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4D3Bh |  | 64 | 1 |  |  |  |
| 4D7Bh |  | 10 | 3 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4D85h |  | 10 | 3 |  |  |  |
| 4D8Fh |  | 21 | 4 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4DA4h |  | 4 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4DA8h |  | 2 | 2 |  |  |  |
| 4DAAh |  | 30 | 1 |  |  |  |
| 4DC8h |  | 2 | 5 |  |  |  |
| 4DCAh |  | 24 | 1 |  |  |  |
| 4DE2h |  | 41 | 1 |  |  |  |
| 4E0Bh |  | 10 | 14 |  |  |  |
| 4E15h |  | 24 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4E2Dh |  | 80 | 2 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4E7Dh |  | 112 | 5 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4EEDh |  | 49 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 4F1Eh |  | 9 | 1 |  |  |  |
| 4F27h |  | 16 | 2 |  | `_OP1EXPM`, `_OP1EXPL` |  |
| 4F37h |  | 32 | 3 |  |  |  |
| 4F57h |  | 33 | 1 |  |  |  |
| 4F78h |  | 55 | 1 |  |  |  |
| 4FAFh |  | 14 | 0 |  |  | reprise après une erreur, filets posés en 0B:4F7C, 0B:4F57 |
| 4FBDh |  | 5 | 0 |  |  | reprise après une erreur, filets posés en 0B:4FEF, 0B:4FC6, 0B:4F37 |
| 4FC2h |  | 32 | 1 |  |  | routine de contexte, rangée comme troisième routine en 0B:45A8 ; routine de contexte, rangée comme troisième routine en 0B:5071 |
| 4FE2h |  | 6 | 1 |  |  | routine de contexte, rangée comme troisième routine en 0B:43CF |
| 4FE8h |  | 32 | 2 |  |  | routine de contexte, rangée comme troisième routine en 0B:462B |
| 5008h |  | 9 | 2 |  |  |  |
| 5011h |  | 12 | 0 |  |  | routine de contexte, rangée comme troisième routine en 0B:4336 ; routine de contexte, rangée comme troisième routine en 0B:42EE |
| 501Dh |  | 16 | 1 |  |  |  |
| 502Dh |  | 10 | 1 |  |  | reprise après une erreur, filets posés en 0B:4FB2, 0B:5021 |
| 5037h |  | 13 | 1 |  |  |  |
| 5044h |  | 22 | 4 |  |  |  |
| 505Dh |  | 6 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 5063h |  | 35 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 5086h |  | 31 | 1 |  |  |  |
| 50A5h |  | 50 | 0 |  |  | routine de contexte, rangée comme première routine en 0B:45A2 ; routine de contexte, rangée comme première routine en 0B:506B |
| 50D7h |  | 90 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 5131h |  | 13 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 513Eh |  | 91 | 2 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 5199h |  | 33 | 3 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 51BAh |  | 13 | 8 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 51C7h |  | 46 | 0 |  |  | reprise après une erreur, filet posé en 0B:51A1 |
| 51F5h |  | 71 | 10 |  | `_curCol` |  |
| 523Ch |  | 13 | 6 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 5249h |  | 25 | 1 |  | `_curRow` | partie de l'écran ligne des tracés (Plot1, Plot2, Plot3) en haut de l'éditeur des équations (contexte 0B:666Bh) |
| 5262h |  | 48 | 2 |  |  | éditeur de listes : noms des colonnes |
| 5292h |  | 44 | 1 |  | `_penCol` | éditeur de listes : nom de colonne en petite police, limité à 33 points (D082h), ou ________ |
| 52BEh |  | 2 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 52C0h |  | 18 | 1 |  | `_penCol` | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 52D2h |  | 12 | 2 |  | `_OP1EXPM`, `_OP1EXPL` | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 52DEh |  | 19 | 4 |  | `_penRow`, `_penCol` |  |
| 52F1h |  | 6 | 1 |  |  | `_vputmap` ; avec A = D8h |
| 52F7h |  | 28 | 2 |  |  |  |
| 5313h |  | 22 | 2 |  |  |  |
| 5329h |  | 7 | 8 |  |  |  |
| 5330h |  | 38 | 1 |  | `_penRow`, `_penCol` |  |
| 5356h |  | 50 | 1 |  | `_curRow` | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 5388h |  | 58 | 1 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 53C2h |  | 49 | 2 |  | `_curRow`, `_curCol` |  |
| 53F3h |  | 66 | 2 |  | `_curRow` |  |
| 5435h |  | 12 | 1 |  |  |  |
| 5441h |  | 12 | 1 |  |  |  |
| 544Dh |  | 45 | 1 |  | `_curRow` |  |
| 547Ah |  | 1 | 0 |  |  | routine de contexte, rangée comme sixième routine en 0B:431A ; routine de contexte, rangée comme sixième routine en 0B:42F7 ; routine de contexte, rangée comme sixième routine en 0B:43A8 ; routine de contexte, rangée comme sixième routine en 0B:43EE ; routine de contexte, rangée comme sixième routine en 0B:441E |
| 547Bh |  | 13 | 1 |  |  |  |
| 5488h |  | 61 | 1 |  |  | installe le contexte 0B:5DA2h : table de valeurs (TABLE) |
| 54C5h |  | 1 | 0 |  |  | routine de contexte, rangée comme sixième routine en 0B:54A2 |
| 54C6h |  | 8 | 8 |  |  | installe le contexte 0B:5DA2h : table de valeurs (TABLE) |
| 54CEh |  | 27 | 1 |  |  |  |
| 54E9h |  | 5 | 2 |  |  |  |
| 54EEh |  | 49 | 2 |  |  |  |
| 551Fh |  | 74 | 1 |  |  |  |
| 5569h |  | 4 | 0 |  |  | reprise après une erreur, filet posé en 0B:553C |
| 556Dh |  | 6 | 1 |  | `_OP1` |  |
| 5579h |  | 7 | 5 |  |  |  |
| 5580h |  | 3 | 2 |  |  |  |
| 5583h |  | 6 | 4 |  |  |  |
| 5589h |  | 5 | 4 |  |  |  |
| 558Eh |  | 4 | 1 |  |  |  |
| 5592h |  | 42 | 1 |  |  |  |
| 55BCh |  | 14 | 2 |  |  |  |
| 55CAh |  | 10 | 2 |  |  |  |
| 55D4h |  | 8 | 1 |  |  | partie de l'écran table de valeurs (TABLE) (contexte 0B:5DA2h) |
| 55DCh |  | 12 | 1 |  |  | partie de l'écran table de valeurs (TABLE) (contexte 0B:5DA2h) |
| 55E8h |  | 22 | 1 |  |  |  |
| 55FEh |  | 22 | 1 |  |  |  |
| 5614h |  | 82 | 1 |  |  | partie de l'écran table de valeurs (TABLE) (contexte 0B:5DA2h) |
| 5666h |  | 88 | 1 |  |  | partie de l'écran table de valeurs (TABLE) (contexte 0B:5DA2h) |
| 56BEh |  | 8 | 3 |  |  | partie de l'écran table de valeurs (TABLE) (contexte 0B:5DA2h) |
| 56C6h |  | 13 | 2 |  |  | partie de l'écran table de valeurs (TABLE) (contexte 0B:5DA2h) |
| 56D3h |  | 12 | 3 |  |  |  |
| 56DFh |  | 14 | 1 |  |  | partie de l'écran table de valeurs (TABLE) (contexte 0B:5DA2h) |
| 56EDh |  | 5 | 2 |  |  |  |
| 56F2h |  | 47 | 1 |  |  |  |
| 5721h |  | 7 | 5 |  |  |  |
| 5728h |  | 5 | 12 |  |  |  |
| 572Dh |  | 20 | 2 |  |  |  |
| 5741h |  | 7 | 1 |  |  |  |
| 5748h |  | 27 | 5 |  |  |  |
| 5763h |  | 12 | 1 |  |  |  |
| 576Fh |  | 142 | 9 |  |  |  |
| 57FDh |  | 4 | 0 |  |  | reprise après une erreur, filets posés en 0B:579C, 0B:57D2 |
| 5801h |  | 12 | 0 |  |  | reprise après une erreur, filet posé en 0B:57B9 |
| 580Dh |  | 45 | 2 |  |  |  |
| 583Ah |  | 12 | 2 |  |  |  |
| 5846h |  | 14 | 3 |  |  |  |
| 5854h |  | 22 | 2 |  |  |  |
| 586Ah |  | 9 | 1 |  |  | partie de l'écran table de valeurs (TABLE) (contexte 0B:5DA2h) |
| 5873h |  | 16 | 2 |  |  |  |
| 5883h |  | 6 | 1 |  |  |  |
| 5889h |  | 21 | 3 |  |  |  |
| 589Eh |  | 21 | 1 |  |  |  |
| 58B3h |  | 116 | 2 |  |  |  |
| 5927h |  | 4 | 0 |  |  | reprise après une erreur, filets posés en 0B:58BA, 0B:58FE |
| 592Bh |  | 12 | 0 |  |  | reprise après une erreur, filet posé en 0B:58E5 |
| 5937h |  | 33 | 2 |  |  |  |
| 5958h |  | 46 | 2 |  |  | table : valeurs recalculées si le bit 1 de (IY+22) est levé, puis bit remis |
| 5986h |  | 7 | 1 |  |  |  |
| 598Dh |  | 58 | 1 |  |  | table : valeurs recalculées si le bit 1 de (IY+22) est levé, puis bit remis |
| 59E7h |  | 10 | 4 |  |  |  |
| 59F1h |  | 11 | 2 |  |  |  |
| 59FCh |  | 8 | 3 |  |  |  |
| 5A04h |  | 8 | 2 |  |  |  |
| 5A0Ch |  | 4 | 6 |  |  |  |
| 5A10h |  | 76 | 7 |  | `_curRow` |  |
| 5A5Ch |  | 19 | 2 |  | `_curRow` |  |
| 5A6Fh |  | 16 | 3 |  |  |  |
| 5A7Fh |  | 12 | 3 |  |  |  |
| 5A8Bh |  | 15 | 3 |  | `_curRow` |  |
| 5A9Ah |  | 123 | 3 |  | `_OP1EXPM` |  |
| 5B15h |  | 72 | 4 |  | `_curRow` |  |
| 5B5Dh |  | 4 | 1 |  |  |  |
| 5B61h |  | 24 | 3 |  | `_OP1` |  |
| 5B79h |  | 4 | 1 |  |  |  |
| 5B7Dh |  | 9 | 1 |  | `_curCol` |  |
| 5B86h |  | 20 | 3 |  | `_OP1EXPM` |  |
| 5B9Ah |  | 11 | 2 |  |  |  |
| 5BA5h |  | 28 | 1 |  |  |  |
| 5BC1h |  | 12 | 2 |  |  |  |
| 5BCDh |  | 12 | 2 |  |  |  |
| 5BD9h |  | 51 | 8 |  |  |  |
| 5C0Ch |  | 9 | 1 |  |  |  |
| 5C15h |  | 11 | 3 |  |  |  |
| 5C20h |  | 37 | 3 |  |  |  |
| 5C45h |  | 32 | 6 |  |  |  |
| 5C65h |  | 12 | 3 |  |  |  |
| 5C71h |  | 26 | 4 |  |  |  |
| 5C8Bh |  | 56 | 1 |  |  |  |
| 5CC3h |  | 13 | 1 |  |  |  |
| 5CD0h |  | 13 | 1 |  |  |  |
| 5CDDh |  | 8 | 1 |  |  |  |
| 5CE5h |  | 49 | 1 |  |  |  |
| 5D16h |  | 3 | 1 |  |  |  |
| 5D19h |  | 20 | 1 |  | `_OP3` |  |
| 5D2Dh |  | 38 | 1 |  | `_curRow` |  |
| 5D53h |  | 2 | 1 |  |  |  |
| 5D55h |  | 29 | 1 |  |  |  |
| 5D72h |  | 17 | 1 |  |  |  |
| 5D83h |  | 4 | 4 |  |  |  |
| 5D87h |  | 27 | 4 |  | `_OP1` |  |
| 5DC9h |  | 138 | 0 |  | `_curCol`, `_curRow` | routine de contexte, rangée comme sixième routine en 0B:54AE |
| 5E53h |  | 5 | 11 |  |  | teste le bit 0 de (IY+22h) |
| 5E5Ah |  | 5 | 9 |  |  |  |
| 5E5Fh |  | 5 | 9 |  |  |  |
| 5E64h |  | 6 | 2 |  |  | partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) |
| 5E6Ah |  | 10 | 3 |  |  |  |
| 5E74h |  | 13 | 1 |  |  |  |
| 5E81h |  | 483 | 1 |  |  | installe le contexte 0B:5DAFh : table de valeurs, saisie d'une valeur de x |
| 6064h |  | 117 | 0 |  |  |  |
| 60D9h |  | 32 | 2 |  |  |  |
| 60F9h |  | 10 | 1 |  |  |  |
| 6103h |  | 31 | 2 |  |  |  |
| 6122h |  | 40 | 3 |  | `_penCol` |  |
| 614Ah |  | 6 | 1 |  |  | `_vputmap` ; avec A = 20h |
| 6150h |  | 52 | 1 |  |  | installe le contexte 0B:5DBCh : table de valeurs, équation modifiée depuis l'en-tête d'une colonne |
| 6184h |  | 12 | 0 |  |  |  |
| 6190h |  | 324 | 1 |  |  |  |
| 62D4h |  | 62 | 2 |  | `_curRow` |  |
| 6312h |  | 14 | 1 |  |  | non atteinte par le parcours |
| 6320h |  | 15 | 2 |  |  |  |
| 632Fh |  | 9 | 1 |  |  |  |
| 6338h |  | 55 | 1 |  |  |  |
| 636Fh |  | 2 | 0 |  |  | reprise après une erreur, filet posé en 0B:633F |
| 6371h |  | 50 | 0 |  | `_curRow` |  |
| 63A3h |  | 24 | 1 |  |  |  |
| 63BBh |  | 56 | 1 |  |  |  |
| 63F3h |  | 37 | 0 |  | `_curRow` |  |
| 6418h |  | 21 | 1 |  |  |  |
| 642Dh |  | 19 | 1 |  |  |  |
| 6440h |  | 12 | 1 |  |  |  |
| 644Ch |  | 162 | 1 |  |  |  |
| 64EEh |  | 59 | 1 |  |  |  |
| 6529h |  | 70 | 1 |  |  |  |
| 656Fh |  | 196 | 1 |  |  |  |
| 6633h |  | 35 | 1 |  |  |  |
| 6656h |  | 21 | 1 |  |  | installe le contexte 0B:666Bh : ligne des tracés (Plot1, Plot2, Plot3) en haut de l'éditeur des équations |
| 6678h |  | 87 | 0 |  |  | touches de la ligne des tracés : ENTER ou A2h inverse le tracé, flèches vers les voisins, FFh sort de la ligne |
| 66CFh |  | 20 | 1 |  |  | partie de l'écran ligne des tracés (Plot1, Plot2, Plot3) en haut de l'éditeur des équations (contexte 0B:666Bh) |
| 66E3h |  | 1 | 0 |  |  |  |
| 66E4h |  | 24 | 0 |  | `_curRow` | partie de l'écran ligne des tracés (Plot1, Plot2, Plot3) en haut de l'éditeur des équations (contexte 0B:666Bh) |
| 66FCh |  | 3 | 0 |  |  |  |
| 66FFh |  | 19 | 0 |  |  |  |
| 6712h |  | 16 | 0 |  |  | partie de l'écran ligne des tracés (Plot1, Plot2, Plot3) en haut de l'éditeur des équations (contexte 0B:666Bh) |
| 6722h |  | 19 | 1 |  |  | partie de l'écran ligne des tracés (Plot1, Plot2, Plot3) en haut de l'éditeur des équations (contexte 0B:666Bh) |
| 6735h |  | 32 | 1 |  |  | partie de l'écran ligne des tracés (Plot1, Plot2, Plot3) en haut de l'éditeur des équations (contexte 0B:666Bh) |
| 6755h |  | 105 | 3 |  | `_curRow`, `_penCol` |  |
| 67BEh |  | 21 | 2 |  |  | partie de l'écran ligne des tracés (Plot1, Plot2, Plot3) en haut de l'éditeur des équations (contexte 0B:666Bh) |
| 67D3h |  | 24 | 1 |  |  | partie de l'écran ligne des tracés (Plot1, Plot2, Plot3) en haut de l'éditeur des équations (contexte 0B:666Bh) |
| 67EBh |  | 16 | 2 |  |  | octet de marche du tracé de l'article IX : C86Bh + (IX+8) / 2 |
| 67FBh |  | 45 | 1 |  |  | installe le contexte 0B:684Ch : réglage de la table (TABLE SETUP) |
| 6828h |  | 7 | 1 |  |  | partie de l'écran réglage de la table (TABLE SETUP) (contexte 0B:684Ch) |
| 682Fh |  | 7 | 1 |  |  | installe le contexte 0B:684Ch : réglage de la table (TABLE SETUP) |
| 6836h |  | 7 | 1 |  |  |  |
| 683Dh |  | 15 | 0 |  | `_curRow` | partie de l'écran réglage de la table (TABLE SETUP) (contexte 0B:684Ch) |
| 6859h |  | 89 | 0 |  | `_curRow` | partie de l'écran réglage de la table (TABLE SETUP) (contexte 0B:684Ch) |
| 68B2h |  | 12 | 4 |  |  |  |
| 68BEh |  | 18 | 4 |  |  | partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) |
| 68D0h |  | 12 | 3 |  |  | partie de l'écran tracés statistiques (STAT PLOTS) (contexte 0B:6AE4h) |
| 68DCh |  | 27 | 3 |  |  |  |
| 68F7h |  | 140 | 1 |  |  | partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) |
| 6983h |  | 9 | 2 |  |  |  |
| 698Ch |  | 23 | 3 |  |  | partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) |
| 69A3h |  | 25 | 2 |  |  | installe le contexte 0B:6AF1h : définition d'un tracé statistique (« Xlist Name= ») |
| 69BCh |  | 12 | 1 |  |  |  |
| 69C8h |  | 27 | 1 |  |  | installe le contexte 0B:6AE4h : tracés statistiques (STAT PLOTS) |
| 69E3h |  | 257 | 1 |  | `_curRow`, `_penCol`, `_curCol`, `_penRow` | affiche « K(Q(W(ᵇ » |
| 6AFEh |  | 4 | 0 |  |  | affiche « K(Q(W(ᵇ » |
| 6B02h |  | 25 | 0 |  |  | partie de l'écran tracés statistiques (STAT PLOTS) (contexte 0B:6AE4h) |
| 6B1Bh |  | 11 | 3 |  |  | partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) |
| 6B26h |  | 197 | 2 |  | `_curRow` |  |
| 6BEBh |  | 28 | 1 |  | `_curCol` | partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) |
| 6C07h |  | 131 | 0 |  | `_curRow` | partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) |
| 6C8Ah |  | 796 | 0 |  | `_curRow` | partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) |
| 6FA6h |  | 22 | 1 |  |  | partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) |
| 6FBCh |  | 78 | 3 |  |  |  |
| 700Ah |  | 10 | 8 |  | `_curRow` |  |
| 7014h |  | 36 | 4 |  |  |  |
| 7038h |  | 36 | 4 |  |  |  |
| 705Ch |  | 36 | 4 |  |  |  |
| 7080h |  | 21 | 2 |  |  |  |
| 7095h |  | 10 | 3 |  |  |  |
| 709Fh |  | 25 | 1 |  | `_penCol`, `_curRow` |  |
| 70B8h |  | 24 | 2 |  | `_curRow` |  |
| 70D0h |  | 66 | 2 |  | `_penCol` |  |
| 7112h |  | 39 | 1 |  | `_curRow` |  |
| 7139h |  | 13 | 3 |  |  |  |
| 7146h |  | 13 | 3 |  |  |  |
| 7153h |  | 10 | 9 |  |  |  |
| 715Dh |  | 7 | 12 |  |  |  |
| 7164h |  | 13 | 1 |  |  | partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) |
| 7171h |  | 8 | 3 |  |  |  |
| 7179h |  | 21 | 1 |  |  | partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) |
| 718Eh |  | 11 | 3 |  |  |  |
| 7199h |  | 8 | 12 |  |  |  |
| 71A1h |  | 8 | 13 |  |  |  |
| 71A9h |  | 8 | 14 |  |  |  |
| 71B1h |  | 15 | 3 |  |  | partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) |
| 71C0h |  | 11 | 15 |  |  | partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) |
| 71EBh |  | 68 | 1 |  | `_curRow` |  |
| 722Fh |  | 11 | 4 |  |  |  |
| 723Ah |  | 11 | 3 |  |  |  |
| 7245h |  | 25 | 5 |  |  |  |
| 725Eh |  | 37 | 3 |  |  | partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) |
| 7283h |  | 132 | 1 |  |  | routine de contexte, rangée comme deuxième routine en 0B:6C7D ; routine de contexte, rangée comme troisième routine en 0B:6C83 |
| 7307h |  | 9 | 3 |  |  |  |
| 7310h |  | 20 | 2 |  |  | partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) |
| 7324h |  | 18 | 1 |  |  | partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) |
| 7336h |  | 47 | 9 |  | `_OP1EXPM`, `_OP1EXPL` | partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) |
| 7365h |  | 1 | 0 |  |  | routine de contexte, rangée comme sixième routine en 0B:7355 ; routine de contexte, rangée comme sixième routine en 0B:6C77 |
| 7366h |  | 34 | 6 |  | `_OP1EXPM`, `_OP1EXPL` | partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) |
| 7388h |  | 12 | 1 |  |  |  |
| 7435h |  | 10 | 1 |  |  |  |
| 743Fh |  | 32 | 4 |  |  |  |
| 745Fh |  | 9 | 2 |  |  |  |
| 7468h |  | 9 | 1 |  |  |  |
| 7471h |  | 14 | 0 |  |  | routine de contexte, rangée comme cinquième routine en 0B:744A |
| 747Fh |  | 6 | 5 |  |  |  |
| 7485h |  | 18 | 4 |  |  |  |
| 7497h |  | 8 | 1 |  |  |  |
| 749Fh |  | 8 | 5 |  |  |  |
| 74A7h |  | 205 | 1 |  | `_curRow` | routine de contexte, rangée comme première routine en 0B:743F |
| 7574h |  | 91 | 1 |  |  |  |
| 75CFh |  | 238 | 1 |  | `_curRow` |  |
| 76BDh |  | 5 | 1 |  |  |  |
| 76C2h |  | 10 | 1 |  |  |  |
| 76CCh |  | 12 | 1 |  |  |  |
| 76D8h |  | 10 | 1 |  |  |  |
| 76E2h |  | 24 | 3 |  | `_curRow` |  |
| 76FAh |  | 322 | 0 |  |  | routine de contexte, rangée comme première routine en 0B:74B6 ; routine de contexte, rangée comme première routine en 0B:769E |
| 783Ch |  | 27 | 1 |  |  |  |
| 7857h |  | 5 | 5 |  |  |  |
| 785Ch |  | 3 | 1 |  |  |  |
| 785Fh |  | 153 | 4 |  | `_penCol` |  |
| 78F8h |  | 20 | 2 |  |  |  |
| 790Ch |  | 27 | 1 |  | `_curCol` |  |
| 7927h |  | 5 | 2 |  |  |  |
| 7932h |  | 20 | 1 |  |  |  |
| 7946h |  | 81 | 1 |  | `_curRow` |  |
| 7997h |  | 36 | 2 |  |  |  |
| 79BBh |  | 70 | 1 |  |  |  |
| 7A01h |  | 27 | 1 |  |  |  |
| 7A1Ch |  | 84 | 1 |  | `_curRow`, `_OP1` |  |
| 7A70h |  | 35 | 2 |  | `_OP1` |  |
| 7A93h |  | 8 | 4 |  |  |  |
| 7A9Bh |  | 8 | 1 |  |  |  |
| 7AA3h |  | 13 | 3 |  |  |  |
| 7AB0h |  | 13 | 5 |  |  |  |
| 7ABDh |  | 29 | 3 |  |  |  |
| 7ADAh |  | 10 | 2 |  |  |  |
| 7AE4h |  | 37 | 1 |  |  |  |
| 7B09h |  | 12 | 1 |  | `_penCol` |  |
| 7B15h |  | 4 | 1 |  |  |  |
| 7B19h |  | 10 | 1 |  |  |  |
| 7B23h |  | 40 | 1 |  | `_curRow`, `_curCol` |  |
| 7B4Bh |  | 45 | 2 |  |  |  |
| 7B78h |  | 24 | 8 |  |  |  |
| 7B90h |  | 29 | 2 |  |  |  |
| 7BADh |  | 28 | 2 |  |  |  |
| 7BC9h |  | 34 | 1 |  |  |  |
| 7BEBh |  | 34 | 2 |  |  |  |
