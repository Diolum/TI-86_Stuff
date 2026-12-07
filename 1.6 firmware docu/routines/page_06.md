# Routines de la page 06h

[Sommaire](../README.md) | [Index](../18_index_des_routines.md)

Écrans de saisie et de résultats : axes, constantes, conditions initiales, SIMULT et POLY, INTERPOLATE, éditeur de programmes, saisie des noms, calculs statistiques.

406 routines. Une routine commence à toute adresse visée par un appel, un relais, une entrée système ou une table. Colonnes : taille en octets, nombre d'appelants, puis ce que la routine touche directement (ports, cases de RAM nommées, autres pages).

| Adresse | Nom | Taille | Appelants | Entrée système | Touche | Note |
|---|---|---|---|---|---|---|
| 4000h |  | 95 | 1 |  |  | installe le contexte 06:405Fh : réglage des axes (AXES) |
| 4096h |  | 16 | 2 |  |  | partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) |
| 40A6h |  | 76 | 2 |  |  | partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) |
| 40F2h |  | 1 | 0 |  |  | partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) |
| 40F3h |  | 92 | 2 |  |  | partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) |
| 414Fh |  | 7 | 6 |  |  | range A et HL, trois octets, en D05Ch |
| 4156h |  | 62 | 1 |  |  | partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) |
| 4194h |  | 4 | 3 |  |  | partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) |
| 4198h |  | 53 | 2 |  | `_curRow` | partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) |
| 41CDh |  | 39 | 0 |  | `_curRow` | partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) |
| 41F4h |  | 20 | 2 |  |  | partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) |
| 4208h |  | 29 | 2 |  |  | partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) |
| 4225h |  | 71 | 0 |  | `_curRow` | partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) |
| 426Ch |  | 36 | 1 |  | `_curRow` | partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) |
| 4290h |  | 42 | 1 |  | `_curCol`, `_curRow` | partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) |
| 42BAh |  | 11 | 1 |  |  | partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) |
| 42C5h |  | 40 | 3 |  | `_curRow` | partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) |
| 42EDh |  | 12 | 1 |  |  | partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) |
| 42F9h |  | 25 | 2 |  |  | partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) |
| 4339h |  | 42 | 1 |  | `_curRow`, `_curCol` | installe le contexte 06:4363h : éditeur des constantes |
| 4370h |  | 1 | 0 |  |  | partie de l'écran éditeur des constantes (contexte 06:4363h) |
| 4371h |  | 104 | 0 |  | `_curRow`, `_curCol` | partie de l'écran éditeur des constantes (contexte 06:4363h) |
| 43D9h |  | 132 | 0 |  | `_curRow`, `_curCol` | routine de contexte, rangée comme première routine en 06:43CA |
| 445Dh |  | 16 | 2 |  |  |  |
| 446Dh |  | 28 | 1 |  | `_curRow`, `_curCol` | affiche « Value= » |
| 4489h |  | 10 | 2 |  |  | partie de l'écran éditeur des constantes (contexte 06:4363h) |
| 4493h |  | 22 | 4 |  |  |  |
| 44A9h |  | 23 | 2 |  |  |  |
| 44D9h |  | 70 | 1 |  |  | installe le contexte 06:4529h : conditions initiales des équations différentielles |
| 451Fh |  | 10 | 2 |  |  | partie de l'écran conditions initiales des équations différentielles (contexte 06:4529h) |
| 4536h |  | 81 | 2 |  |  | partie de l'écran conditions initiales des équations différentielles (contexte 06:4529h) |
| 4587h |  | 30 | 3 |  |  | partie de l'écran conditions initiales des équations différentielles (contexte 06:4529h) |
| 45A5h |  | 32 | 3 |  |  |  |
| 45C5h |  | 48 | 5 |  | `_curRow` |  |
| 45F5h |  | 18 | 2 |  |  | partie de l'écran conditions initiales des équations différentielles (contexte 06:4529h) |
| 4607h |  | 21 | 1 |  |  | partie de l'écran conditions initiales des équations différentielles (contexte 06:4529h) |
| 461Ch |  | 34 | 1 |  |  | partie de l'écran conditions initiales des équations différentielles (contexte 06:4529h) |
| 463Eh |  | 17 | 2 |  |  | partie de l'écran conditions initiales des équations différentielles (contexte 06:4529h) |
| 464Fh |  | 165 | 0 |  | `_curRow` | routine de contexte, rangée comme première routine en 06:44FB |
| 46F4h |  | 40 | 1 |  | `_curRow` | partie de l'écran conditions initiales des équations différentielles (contexte 06:4529h) |
| 471Ch |  | 122 | 3 |  | `_curRow`, `_curCol` |  |
| 4796h |  | 42 | 4 |  | `_curCol` | affiche « tMin » |
| 47C0h |  | 21 | 3 |  | `_curCol` |  |
| 47D5h |  | 27 | 1 |  |  | installe le contexte 06:4850h : écran INTERPOLATE |
| 47F0h |  | 24 | 3 |  |  |  |
| 4808h |  | 72 | 2 |  | `_curRow` |  |
| 4869h |  | 3 | 2 |  |  |  |
| 486Ch |  | 13 | 1 |  |  |  |
| 4879h |  | 6 | 3 |  |  |  |
| 487Fh |  | 41 | 3 |  |  |  |
| 48A8h |  | 15 | 6 |  |  |  |
| 48B7h |  | 15 | 5 |  |  |  |
| 48C6h |  | 8 | 1 |  |  |  |
| 48CEh |  | 286 | 0 |  | `_curCol`, `_curRow` | routine de contexte, rangée comme première routine en 06:47EA |
| 49ECh |  | 116 | 3 |  |  |  |
| 4A60h |  | 15 | 0 |  |  | routine de contexte, rangée comme cinquième routine en 06:4A2A ; routine de contexte, rangée comme cinquième routine en 06:738A |
| 4A6Fh |  | 43 | 4 |  | `_curCol` |  |
| 4A9Ah |  | 8 | 2 |  |  |  |
| 4AA2h |  | 6 | 1 |  |  |  |
| 4AA8h |  | 28 | 1 |  | `_curCol` | partie de l'écran écran INTERPOLATE (contexte 06:4850h) |
| 4AC4h |  | 72 | 3 |  | `_curRow`, `_curCol` |  |
| 4B0Ch |  | 19 | 12 |  | `_curRow` | écrit le titre d'un éditeur sur la première ligne |
| 4B1Fh |  | 50 | 2 |  | `_curRow`, `_curCol` | affiche les lignes de la liste D069h (écrans de réglage comme WINDOW) |
| 4B51h |  | 80 | 5 |  | `_curCol` | affiche une ligne de réglage : repère, libellé, =, valeur de la variable intégrée |
| 4BA1h |  | 4 | 1 |  |  |  |
| 4BA5h |  | 15 | 2 |  | `_curRow` |  |
| 4BB4h |  | 3 | 1 |  |  |  |
| 4BB7h |  | 8 | 1 |  |  |  |
| 4BBFh |  | 11 | 1 |  |  |  |
| 4BCAh |  | 20 | 9 |  |  |  |
| 4BDEh |  | 19 | 2 |  |  |  |
| 4BF1h |  | 110 | 1 |  | `_curCol`, `_curRow` |  |
| 4C5Fh |  | 8 | 2 |  |  |  |
| 4C67h |  | 33 | 2 |  |  |  |
| 4C88h |  | 41 | 4 |  |  |  |
| 4CB1h |  | 55 | 1 |  |  |  |
| 4CE8h |  | 20 | 9 |  | `_curRow` |  |
| 4CFCh |  | 23 | 9 |  | `_curRow` |  |
| 4D13h |  | 3 | 3 |  |  |  |
| 4D16h |  | 9 | 1 |  |  |  |
| 4D1Fh |  | 4 | 1 |  |  |  |
| 4D23h |  | 5 | 3 |  |  | met à 0 le bit 1 de (IY+14h) |
| 4D28h |  | 25 | 2 |  |  |  |
| 4D41h |  | 29 | 2 |  |  |  |
| 4D5Eh |  | 201 | 4 |  | `_curCol`, `_curRow` |  |
| 4E27h |  | 9 | 9 |  | `_curCol` |  |
| 4E30h |  | 60 | 2 |  | `_curCol` |  |
| 4E6Ch |  | 22 | 2 |  |  |  |
| 4E82h |  | 42 | 12 |  | `_curCol` |  |
| 4EACh |  | 7 | 14 |  |  |  |
| 4EB3h |  | 4 | 16 |  |  |  |
| 4EB7h |  | 8 | 3 |  |  |  |
| 4EBFh |  | 5 | 8 |  | `_curRow` |  |
| 4EC4h |  | 57 | 4 |  | `_curRow`, `_curCol` |  |
| 4EFDh |  | 97 | 5 |  | `_curCol` |  |
| 4F5Eh |  | 18 | 6 |  |  |  |
| 4F70h |  | 26 | 3 |  |  |  |
| 4F8Ah |  | 3 | 1 |  |  | partie de l'écran éditeur des constantes (contexte 06:4363h) |
| 4F8Dh |  | 8 | 11 |  |  | reprise après une erreur, filet posé en 06:4FD7 |
| 4F95h |  | 13 | 2 |  |  |  |
| 4FA2h |  | 3 | 2 |  |  |  |
| 4FA5h |  | 20 | 1 |  |  |  |
| 4FB9h |  | 14 | 2 |  |  |  |
| 4FC7h |  | 12 | 2 |  |  |  |
| 4FD3h |  | 4 | 1 |  |  |  |
| 4FD7h |  | 13 | 1 |  |  |  |
| 4FE4h |  | 156 | 1 |  | `_curRow`, `_curCol` |  |
| 5080h |  | 4 | 0 |  |  | routine de contexte, rangée comme quatrième routine en 06:54B0 ; routine de contexte, rangée comme quatrième routine en 06:6317 |
| 5084h |  | 4 | 1 |  |  |  |
| 5088h |  | 4 | 1 |  |  |  |
| 508Ch |  | 3 | 3 |  |  |  |
| 508Fh |  | 42 | 1 |  |  |  |
| 50B9h |  | 9 | 0 |  |  | reprise après une erreur, filet posé en 06:509B |
| 50C2h |  | 7 | 4 |  |  | rend dans A et HL les trois octets rangés en D05Fh |
| 50D5h |  | 20 | 1 |  | `_OP1` |  |
| 50E9h |  | 47 | 1 |  | `_OP6` |  |
| 5118h |  | 14 | 2 |  |  |  |
| 5126h |  | 306 | 1 |  | `_OP6`, `_OP6EXPL`, `_OP6EXPM`, `_OP2` |  |
| 5258h |  | 126 | 1 |  | `_OP1M`, `_OP6` |  |
| 52D6h |  | 25 | 1 |  |  | installe le contexte 06:52EFh : saisie des systèmes SIMULT et des polynômes POLY |
| 52FCh |  | 3 | 1 |  |  |  |
| 52FFh |  | 18 | 1 |  | `_curRow`, `_curCol` |  |
| 5311h |  | 1 | 0 |  |  |  |
| 5312h |  | 104 | 0 |  | `_curRow` | partie de l'écran saisie des systèmes SIMULT et des polynômes POLY (contexte 06:52EFh) |
| 537Ah |  | 9 | 1 |  |  |  |
| 5383h |  | 44 | 1 |  | `_OP1EXPM` | partie de l'écran saisie des systèmes SIMULT et des polynômes POLY (contexte 06:52EFh) |
| 53AFh |  | 77 | 0 |  | `_curRow` | routine de contexte, rangée comme première routine en 06:5351 |
| 53FCh |  | 236 | 1 |  | `_curRow` |  |
| 54E8h |  | 8 | 15 |  |  |  |
| 54F0h |  | 8 | 6 |  |  |  |
| 54F8h |  | 21 | 4 |  |  |  |
| 550Dh |  | 31 | 1 |  |  |  |
| 552Ch |  | 24 | 2 |  |  |  |
| 5544h |  | 12 | 5 |  |  |  |
| 5550h |  | 5 | 7 |  |  |  |
| 5555h |  | 48 | 7 |  |  |  |
| 5585h |  | 14 | 4 |  |  |  |
| 5593h |  | 45 | 2 |  | `_curRow` |  |
| 55C0h |  | 6 | 4 |  |  |  |
| 55C6h |  | 6 | 3 |  |  |  |
| 55CCh |  | 74 | 2 |  | `_curRow` |  |
| 5616h |  | 21 | 1 |  |  |  |
| 562Bh |  | 26 | 4 |  | `_curCol` |  |
| 5645h |  | 37 | 4 |  | `_curCol` |  |
| 566Ah |  | 49 | 1 |  | `_curRow` |  |
| 569Bh |  | 176 | 0 |  | `_curRow` | routine de contexte, rangée comme première routine en 06:54D7 |
| 574Bh |  | 53 | 0 |  |  | routine de contexte, rangée comme cinquième routine en 06:5485 |
| 5780h |  | 50 | 2 |  |  |  |
| 57B2h |  | 32 | 1 |  |  |  |
| 57D2h |  | 26 | 1 |  |  |  |
| 57ECh |  | 11 | 1 |  |  |  |
| 57F7h |  | 9 | 1 |  |  |  |
| 5800h |  | 16 | 1 |  |  |  |
| 5810h |  | 18 | 1 |  |  |  |
| 5822h |  | 14 | 1 |  |  |  |
| 5830h |  | 60 | 1 |  | `_OP1EXPM` | éditeur de programmes : titre PROGRAM et saisie du nom ; installe le contexte 06:586Ch : éditeur de programmes |
| 5879h |  | 482 | 0 |  | `_curRow` | partie de l'écran éditeur de programmes (contexte 06:586Ch) |
| 5A5Bh |  | 25 | 2 |  |  | partie de l'écran éditeur de programmes (contexte 06:586Ch) |
| 5A74h |  | 54 | 0 |  |  | sortie de l'éditeur de programmes : octet 00h en tête, tampon refermé, type remis à 12h |
| 5AAAh |  | 3 | 0 |  |  | partie de l'écran éditeur de programmes (contexte 06:586Ch) |
| 5AADh |  | 3 | 0 |  |  | partie de l'écran éditeur de programmes (contexte 06:586Ch) |
| 5AB0h |  | 9 | 0 |  |  | partie de l'écran éditeur de programmes (contexte 06:586Ch) |
| 5AB9h |  | 10 | 1 |  |  |  |
| 5AC3h |  | 6 | 1 |  |  | ligne de saisie d'un nom (écran 5BE6h) |
| 5AC9h |  | 5 | 1 |  |  | ligne de saisie d'un nom (écran 5BE6h) |
| 5ACEh |  | 6 | 1 |  |  | ligne de saisie d'un nom (écran 5BE6h) |
| 5AD4h |  | 9 | 2 |  |  |  |
| 5ADDh |  | 11 | 5 |  |  |  |
| 5AE8h |  | 35 | 4 |  |  | installe le contexte 06:5BE6h : ligne de saisie d'un nom |
| 5B0Bh |  | 1 | 0 |  |  |  |
| 5B0Ch |  | 58 | 1 |  | `_curRow` |  |
| 5B46h |  | 6 | 4 |  |  |  |
| 5B4Ch |  | 13 | 4 |  |  |  |
| 5B59h |  | 7 | 1 |  |  |  |
| 5B60h |  | 30 | 10 |  | `_curCol` | affiche « ERR » |
| 5B7Eh |  | 94 | 5 |  | `_curRow` |  |
| 5BDCh |  | 10 | 2 |  | `_curRow` |  |
| 5BF3h |  | 6 | 0 |  |  | partie de l'écran ligne de saisie d'un nom (contexte 06:5BE6h) |
| 5BF9h |  | 91 | 0 |  | `_OP1EXPM` | partie de l'écran ligne de saisie d'un nom (contexte 06:5BE6h) |
| 5C54h |  | 5 | 0 |  |  | routine de contexte, rangée comme sixième routine en 06:5CB6 |
| 5C59h |  | 22 | 1 |  |  |  |
| 5C6Fh |  | 96 | 1 |  | `_curRow`, port 5 | partie de l'écran ligne de saisie d'un nom (contexte 06:5BE6h) |
| 5CCFh |  | 17 | 2 |  | `_curRow` |  |
| 5CE0h |  | 48 | 2 |  |  |  |
| 5D10h |  | 22 | 1 |  | `_OP1EXPM` |  |
| 5D26h |  | 88 | 0 |  | `_OP1EXPM`, `_OP1EXPL` | reprise après une erreur, filet posé en 06:5D17 |
| 5D7Eh |  | 84 | 2 |  | `_OP1EXPL` |  |
| 5DD2h |  | 3 | 3 |  |  | commence la saisie d'un nom sur la deuxième ligne |
| 5DD5h |  | 21 | 1 |  |  |  |
| 5DEAh |  | 149 | 4 |  | `_OP1EXPM` | à la touche ENTER, recopie le nom tapé en OP1 (C08Ah) |
| 5E7Fh |  | 78 | 1 |  |  | installe le contexte 06:5ECDh : réglage de la fenêtre (WINDOW) |
| 5F7Ah |  | 31 | 1 |  |  | installe le contexte 06:52EFh : saisie des systèmes SIMULT et des polynômes POLY |
| 5FA6h |  | 6 | 4 |  |  |  |
| 5FACh |  | 7 | 2 |  |  |  |
| 5FB3h |  | 107 | 0 |  | `_OP6`, `_curRow` | reprise après une erreur, filet posé en 06:5FDA ; installe le contexte 06:5F99h : coefficients d'un système SIMULT |
| 601Eh |  | 8 | 2 |  |  | partie de l'écran coefficients d'un système SIMULT (contexte 06:5F99h) |
| 6026h |  | 60 | 0 |  | `_curRow` | partie de l'écran coefficients d'un système SIMULT (contexte 06:5F99h) |
| 6062h |  | 75 | 1 |  | `_curRow` | partie de l'écran coefficients d'un système SIMULT (contexte 06:5F99h) |
| 60ADh |  | 12 | 1 |  | `_curRow` | partie de l'écran coefficients d'un système SIMULT (contexte 06:5F99h) |
| 60B9h |  | 61 | 2 |  | `_curRow` |  |
| 60F6h |  | 138 | 1 |  |  |  |
| 6180h |  | 5 | 3 |  |  |  |
| 6185h |  | 5 | 2 |  |  |  |
| 618Ah |  | 5 | 2 |  |  |  |
| 618Fh |  | 3 | 3 |  |  |  |
| 6192h |  | 28 | 1 |  | `_OP1` |  |
| 61AEh |  | 10 | 7 |  |  |  |
| 61B8h |  | 50 | 2 |  |  |  |
| 61EAh |  | 8 | 4 |  |  | partie de l'écran coefficients d'un système SIMULT (contexte 06:5F99h) |
| 61F2h |  | 16 | 2 |  |  | partie de l'écran coefficients d'un système SIMULT (contexte 06:5F99h) |
| 6202h |  | 12 | 7 |  |  |  |
| 620Eh |  | 13 | 3 |  |  |  |
| 621Bh |  | 65 | 2 |  | `_curRow` |  |
| 625Ch |  | 6 | 3 |  |  |  |
| 6262h |  | 23 | 1 |  |  |  |
| 6279h |  | 15 | 2 |  | `_curCol` |  |
| 6288h |  | 52 | 4 |  | `_curCol` |  |
| 62BCh |  | 147 | 2 |  | `_curCol` |  |
| 634Fh |  | 38 | 1 |  | `_curRow` | partie de l'écran coefficients d'un système SIMULT (contexte 06:5F99h) |
| 6375h |  | 150 | 0 |  | `_curRow` | routine de contexte, rangée comme première routine en 06:633E |
| 640Bh |  | 63 | 0 |  |  | routine de contexte, rangée comme cinquième routine en 06:62E6 |
| 644Ah |  | 24 | 5 |  |  |  |
| 6462h |  | 13 | 0 |  |  | reprise après une erreur, filets posés en 06:6BC1, 06:644C, 06:57BC, 06:6471 |
| 646Fh |  | 42 | 1 |  |  |  |
| 6499h |  | 30 | 1 |  | `_OP6` |  |
| 64B7h |  | 39 | 1 |  | `_OP6`, `_OP6EXPM` |  |
| 64DEh |  | 19 | 1 |  |  |  |
| 64F1h |  | 3 | 1 |  |  |  |
| 64F4h |  | 12 | 2 |  |  |  |
| 6500h |  | 4 | 1 |  | `_curRow` | partie de l'écran coefficients d'un système SIMULT (contexte 06:5F99h) |
| 6504h |  | 20 | 2 |  | `_curCol` |  |
| 6518h |  | 13 | 4 |  | `_curCol` |  |
| 6525h |  | 7 | 5 |  | `_OP1EXPM` |  |
| 652Ch |  | 12 | 1 |  |  | partie de l'écran coefficients d'un système SIMULT (contexte 06:5F99h) |
| 6538h |  | 19 | 1 |  |  | routine de contexte, rangée comme troisième routine en 06:6311 ; reprise après une erreur, filet posé en 06:652C |
| 654Bh |  | 7 | 0 |  |  | reprise après une erreur, filet posé en 06:6538 |
| 6552h |  | 10 | 7 |  |  |  |
| 655Ch |  | 6 | 1 |  |  |  |
| 6562h |  | 46 | 1 |  |  |  |
| 6590h |  | 25 | 2 |  | `_OP6EXPM` |  |
| 65A9h |  | 21 | 0 |  |  | partie de l'écran coefficients d'un système SIMULT (contexte 06:5F99h) |
| 65BEh |  | 23 | 7 |  |  |  |
| 65D5h |  | 224 | 5 |  | `_curRow` |  |
| 66B5h |  | 226 | 2 |  | `_curCol`, `_curRow` |  |
| 6797h |  | 8 | 3 |  | `_curRow` |  |
| 679Fh |  | 3 | 1 |  |  |  |
| 67A2h |  | 6 | 1 |  |  |  |
| 67A8h |  | 16 | 3 |  | `_curRow` |  |
| 67B8h |  | 11 | 0 |  |  | routine de contexte, rangée comme sixième routine en 06:5357 ; routine de contexte, rangée comme sixième routine en 06:5771 |
| 67C3h |  | 8 | 3 |  |  |  |
| 67CBh |  | 7 | 0 |  |  | routine de contexte, rangée comme sixième routine en 06:54AA |
| 67D2h |  | 6 | 0 |  |  | routine de contexte, rangée comme sixième routine en 06:6338 |
| 67D8h |  | 13 | 0 |  |  | partie de l'écran écran INTERPOLATE (contexte 06:4850h) |
| 67E5h |  | 26 | 0 |  |  | partie de l'écran conditions initiales des équations différentielles (contexte 06:4529h) |
| 67FFh |  | 23 | 1 |  |  | installe le contexte 06:6817h : second éditeur de listes, choix du nom |
| 6816h |  | 1 | 0 |  |  |  |
| 6831h |  | 3 | 2 |  |  |  |
| 6834h |  | 6 | 1 |  |  |  |
| 683Ah |  | 103 | 0 |  | `_curRow` | installe le contexte 06:6824h : second éditeur de listes |
| 68A1h |  | 6 | 3 |  |  |  |
| 68A7h |  | 256 | 0 |  | `_curRow` | partie de l'écran second éditeur de listes (contexte 06:6824h) |
| 69A7h |  | 83 | 1 |  | `_curRow` |  |
| 69FAh |  | 155 | 0 |  | `_curRow` | partie de l'écran second éditeur de listes (contexte 06:6824h) |
| 6A95h |  | 10 | 4 |  |  |  |
| 6A9Fh |  | 14 | 2 |  | `_curRow` |  |
| 6AADh |  | 21 | 1 |  | `_curRow` |  |
| 6AC2h |  | 17 | 1 |  |  | installe le contexte 06:6AE1h : calculs statistiques (menu CALC) |
| 6AD3h |  | 13 | 2 |  |  | partie de l'écran calculs statistiques (menu CALC) (contexte 06:6AE1h) |
| 6AE0h |  | 1 | 0 |  |  | routine de contexte, rangée comme sixième routine en 06:6B3F |
| 6AEEh |  | 97 | 0 |  |  | partie de l'écran calculs statistiques (menu CALC) (contexte 06:6AE1h) |
| 6B4Fh |  | 14 | 2 |  |  |  |
| 6B5Dh |  | 9 | 0 |  |  | routine de contexte, rangée comme cinquième routine en 06:6B45 |
| 6B66h |  | 34 | 1 |  |  | routine de contexte, rangée comme première routine en 06:6B33 |
| 6B88h |  | 55 | 1 |  |  |  |
| 6BBFh |  | 76 | 1 |  |  |  |
| 6C0Bh |  | 66 | 1 |  |  |  |
| 6C4Dh |  | 72 | 1 |  |  |  |
| 6C95h |  | 13 | 2 |  | `_curRow` |  |
| 6CA2h |  | 3 | 1 |  |  |  |
| 6CA5h |  | 6 | 1 |  |  |  |
| 6CABh |  | 7 | 4 |  |  |  |
| 6CB2h |  | 8 | 3 |  |  |  |
| 6CBAh |  | 9 | 2 |  | `_curRow`, `_curCol` |  |
| 6CC3h |  | 14 | 1 |  | `_curRow` | affiche « PRegC » |
| 6D0Bh |  | 15 | 1 |  |  |  |
| 6D1Ah |  | 3 | 1 |  |  |  |
| 6D1Dh |  | 25 | 1 |  |  |  |
| 6D36h |  | 10 | 1 |  |  |  |
| 6D40h |  | 10 | 4 |  |  |  |
| 6D4Ah |  | 4 | 1 |  |  |  |
| 6D50h |  | 3 | 6 |  |  |  |
| 6D53h |  | 6 | 4 |  |  | `_putc` ; avec A = 3Dh |
| 6D71h |  | 3 | 4 |  |  |  |
| 6D74h |  | 25 | 1 |  |  |  |
| 6FB6h |  | 88 | 1 |  | `_curRow` | écran des résultats statistiques : titre (6E34h), lignes (6E4Eh), équation (6EF8h), noms des rangs (6F76h) ; modèle 0Ah pour OneVar |
| 700Eh |  | 181 | 3 |  | `_curRow`, `_OP1` |  |
| 70C3h |  | 19 | 1 |  | `_curRow` |  |
| 70D6h |  | 35 | 3 |  | `_curRow` | écran des statistiques : flèche vers le bas (1Fh) en tête de la dernière ligne |
| 70F9h |  | 41 | 1 |  | `_curRow` |  |
| 7122h |  | 22 | 1 |  | `_curRow` | écran des statistiques : flèche vers le haut (1Eh) en tête de la ligne 1 |
| 7138h |  | 22 | 1 |  | `_curRow` |  |
| 714Eh |  | 41 | 1 |  | `_curRow` | écran des statistiques : une ligne vers le haut |
| 7177h |  | 36 | 1 |  | `_curRow` | écran des statistiques : une ligne vers le bas |
| 719Bh |  | 29 | 2 |  | `_curRow` |  |
| 71B8h |  | 30 | 1 |  |  |  |
| 71D6h |  | 11 | 6 |  |  |  |
| 71E1h |  | 37 | 1 |  | `_curRow` |  |
| 7206h |  | 32 | 1 |  |  |  |
| 7226h |  | 26 | 1 |  |  |  |
| 7240h |  | 39 | 1 |  |  |  |
| 7267h |  | 61 | 1 |  |  | installe le contexte 06:72A4h : prévision statistique (FORECAST) |
| 72B1h |  | 1 | 0 |  |  | partie de l'écran prévision statistique (FORECAST) (contexte 06:72A4h) |
| 72B2h |  | 210 | 0 |  | `_curRow`, `_curCol` | partie de l'écran prévision statistique (FORECAST) (contexte 06:72A4h) |
| 7384h |  | 94 | 2 |  |  | partie de l'écran prévision statistique (FORECAST) (contexte 06:72A4h) |
| 73E2h |  | 62 | 1 |  |  |  |
| 742Dh |  | 1 | 0 |  |  | partie de l'écran éditeur des listes de statistiques, dans du code que rien n'atteint (menus `36h` et `38h`) (contexte 06:7420h) |
| 742Eh |  | 7 | 2 |  |  | non atteinte par le parcours |
| 7435h |  | 26 | 1 |  |  | partie de l'écran second éditeur de listes, choix du nom (contexte 06:6817h) |
| 7580h |  | 14 | 2 |  |  | non atteinte par le parcours |
| 758Eh |  | 2 | 2 |  |  |  |
| 7590h |  | 7 | 1 |  | `_curCol` | partie de l'écran calculs statistiques (menu CALC) (contexte 06:6AE1h) |
| 7597h |  | 2 | 2 |  |  |  |
| 7599h |  | 7 | 1 |  | `_curCol` | partie de l'écran calculs statistiques (menu CALC) (contexte 06:6AE1h) |
| 75A0h |  | 40 | 2 |  | `_curRow`, `_curCol` |  |
| 75C8h |  | 14 | 4 |  |  |  |
| 75D6h |  | 22 | 2 |  |  |  |
| 75ECh |  | 13 | 3 |  | `_curCol` |  |
| 75F9h |  | 6 | 6 |  |  | `_putc` ; avec A = 3Dh |
| 75FFh |  | 3 | 4 |  |  |  |
| 7602h |  | 46 | 1 |  |  |  |
| 7630h |  | 12 | 3 |  |  |  |
| 763Ch |  | 7 | 1 |  |  |  |
| 7643h |  | 9 | 2 |  |  |  |
| 764Ch |  | 36 | 1 |  |  |  |
| 7670h |  | 17 | 1 |  |  |  |
| 7681h |  | 17 | 2 |  |  |  |
| 7692h |  | 4 | 4 |  |  |  |
| 76E8h |  | 17 | 1 |  |  | non atteinte par le parcours |
| 780Ah |  | 85 | 0 |  | `_curRow` |  |
| 785Fh |  | 20 | 1 |  | `_curRow` |  |
| 7873h |  | 15 | 1 |  |  | non atteinte par le parcours |
| 7882h |  | 25 | 1 |  |  | non atteinte par le parcours |
| 789Bh |  | 46 | 2 |  |  | non atteinte par le parcours |
| 78C9h |  | 11 | 2 |  |  | non atteinte par le parcours |
| 78D4h |  | 6 | 5 |  |  |  |
| 78DAh |  | 24 | 2 |  |  |  |
| 78F2h |  | 7 | 2 |  |  |  |
| 78F9h |  | 5 | 1 |  |  |  |
| 78FEh |  | 11 | 1 |  |  |  |
| 7909h |  | 5 | 1 |  |  |  |
| 790Eh |  | 5 | 1 |  |  |  |
| 7913h |  | 3 | 1 |  |  |  |
| 7916h |  | 50 | 4 |  |  |  |
| 7948h |  | 2 | 1 |  |  | non atteinte par le parcours |
| 794Ah |  | 3 | 2 |  | `_curRow` | non atteinte par le parcours |
| 794Dh |  | 45 | 2 |  | `_curRow` |  |
| 797Ah |  | 89 | 1 |  | `_curRow` |  |
| 79D3h |  | 6 | 2 |  |  |  |
| 79D9h |  | 48 | 1 |  |  |  |
| 7A09h |  | 24 | 5 |  |  |  |
| 7A21h |  | 100 | 2 |  |  |  |
| 7A85h |  | 10 | 1 |  |  | partie de l'écran second éditeur de listes (contexte 06:6824h) |
| 7A8Fh |  | 5 | 3 |  |  |  |
| 7A94h |  | 5 | 1 |  |  |  |
| 7A99h |  | 3 | 13 |  |  |  |
| 7A9Ch |  | 8 | 1 |  |  |  |
| 7AA4h |  | 5 | 9 |  |  |  |
| 7AA9h |  | 5 | 4 |  |  |  |
| 7AAEh |  | 10 | 2 |  |  |  |
| 7AB8h |  | 11 | 1 |  |  |  |
| 7AC3h |  | 7 | 2 |  |  |  |
| 7ACAh |  | 4 | 2 |  |  |  |
| 7ACEh |  | 5 | 2 |  | `_curRow` |  |
| 7AD3h |  | 8 | 3 |  | `_curCol` |  |
| 7ADBh |  | 8 | 1 |  |  |  |
| 7AE3h |  | 35 | 1 |  |  |  |
| 7B06h |  | 14 | 1 |  |  |  |
| 7B14h |  | 5 | 1 |  |  | partie de l'écran calculs statistiques (menu CALC) (contexte 06:6AE1h) |
| 7B19h |  | 5 | 1 |  |  |  |
| 7B1Eh |  | 7 | 1 |  |  |  |
| 7B25h |  | 6 | 4 |  |  |  |
| 7B2Bh |  | 5 | 1 |  |  |  |
| 7B30h |  | 5 | 2 |  |  |  |
| 7B35h |  | 3 | 2 |  |  |  |
| 7B38h |  | 10 | 2 |  |  |  |
| 7B42h |  | 12 | 2 |  |  |  |
| 7B4Eh |  | 5 | 1 |  |  |  |
| 7B53h |  | 12 | 1 |  |  |  |
| 7B5Fh |  | 14 | 2 |  |  |  |
| 7B6Dh |  | 17 | 2 |  |  |  |
| 7B7Eh |  | 11 | 1 |  |  | partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) |
| 7B89h |  | 33 | 0 |  |  | reprise après une erreur, filets posés en 06:7B62, 06:7BDF, 06:7B7E, 06:7B6D, 06:7B91 |
| 7BAAh |  | 12 | 1 |  |  | non atteinte par le parcours |
| 7BB6h |  | 23 | 0 |  |  | reprise après une erreur, filet posé en 06:7BAA |
| 7BCDh |  | 9 | 3 |  |  |  |
| 7BD6h |  | 9 | 1 |  |  | routine de contexte, rangée comme troisième routine en 06:6B39 ; routine de contexte, rangée comme troisième routine en 06:54A4 |
| 7BDFh |  | 36 | 1 |  |  | partie de l'écran conditions initiales des équations différentielles (contexte 06:4529h) |
| 7C03h |  | 2 | 2 |  |  |  |
| 7C05h |  | 21 | 3 |  |  |  |
| 7C1Ah |  | 19 | 1 |  |  |  |
| 7C2Dh |  | 19 | 2 |  | `_OP1EXPM` |  |
| 7C40h |  | 10 | 1 |  | `_OP1EXPM`, `_OP1M` | écrit en OP1 le nom d'une équation attachée : 3Fh, puis A |
| 7C4Ah |  | 4 | 6 |  |  |  |
| 7C4Eh |  | 140 | 1 |  | `_OP1EXPL`, `_OP1EXPM` |  |
| 7CDAh |  | 21 | 1 |  |  | installe le contexte 06:7CEFh : réglage de la tolérance |
| 7D06h |  | 18 | 1 |  |  | installe le contexte 06:7D18h : facteurs de zoom (ZOOM FACTORS) |
