# Routines de la page 05h

[Sommaire](../README.md) | [Index](../18_index_des_routines.md)

Calcul numérique : fMin et fMax, solveur, fnInt, équations différentielles et leurs champs, valeurs propres, interpolation.

389 routines. Une routine commence à toute adresse visée par un appel, un relais, une entrée système ou une table. Colonnes : taille en octets, nombre d'appelants, puis ce que la routine touche directement (ports, cases de RAM nommées, autres pages).

| Adresse | Nom | Taille | Appelants | Entrée système | Touche | Note |
|---|---|---|---|---|---|---|
| 4000h |  | 3 | 1 |  |  | FMAX au graphe : retenue mise, puis code commun de fMin et fMax |
| 4003h |  | 16 | 1 |  |  | FMIN au graphe : retenue nulle, puis code commun de fMin et fMax |
| 4013h |  | 525 | 1 |  | `_OP3`, `_OP1` | fMin et fMax : recherche d'un extremum par la section dorée (constante 437Fh) |
| 4220h |  | 253 | 0 |  | `_OP6`, `_OP1` | reprise après une erreur, filet posé en 05:422A |
| 431Dh |  | 47 | 2 |  |  | fMin : range x dans la variable, évalue l'expression, change le signe pour fMax |
| 434Ch |  | 51 | 0 |  |  | reprise après une erreur, filet posé en 05:409D |
| 4389h |  | 16 | 2 |  |  | fMin : compare (borne - x) × q à p |
| 4399h |  | 34 | 2 |  |  |  |
| 43BBh |  | 78 | 1 |  |  |  |
| 4409h |  | 16 | 1 |  |  |  |
| 4419h |  | 8 | 0 |  |  | reprise après une erreur, filet posé en 05:4409 |
| 4421h |  | 3 | 2 |  |  | équations différentielles : élément 1 des conditions initiales, puis préparation (4427h) |
| 4424h |  | 3 | 1 |  |  |  |
| 4427h |  | 479 | 1 |  |  | équations différentielles : préparation, t = tMin, conditions initiales, pas |
| 4606h |  | 70 | 2 |  |  |  |
| 464Ch |  | 3 | 2 |  |  | Euler : EStep pas de longueur tStep/EStep |
| 464Fh |  | 131 | 1 |  |  |  |
| 46D2h |  | 686 | 1 |  | `_OP1` | équations différentielles : calcul jusqu'à l'instant tracé suivant |
| 4980h |  | 7 | 2 |  |  |  |
| 4987h |  | 10 | 1 |  |  |  |
| 4991h |  | 5 | 5 |  |  |  |
| 4996h |  | 6 | 6 |  |  |  |
| 499Ch |  | 59 | 4 |  |  |  |
| 49D7h |  | 2 | 3 |  |  |  |
| 49D9h |  | 17 | 5 |  |  |  |
| 49EAh |  | 5 | 8 |  |  |  |
| 49EFh |  | 6 | 4 |  |  |  |
| 49F5h |  | 54 | 3 |  |  |  |
| 4A2Bh |  | 8 | 5 |  |  |  |
| 4A33h |  | 2 | 5 |  |  |  |
| 4A35h |  | 17 | 5 |  |  |  |
| 4A46h |  | 12 | 2 |  |  |  |
| 4A98h |  | 56 | 3 |  |  |  |
| 4AD0h |  | 71 | 2 |  |  |  |
| 4B17h |  | 51 | 3 |  |  |  |
| 4B4Ah |  | 12 | 2 |  |  |  |
| 4B56h |  | 10 | 9 |  |  | OP1 = valeur de la variable t |
| 4B60h |  | 10 | 11 |  |  | range OP1 dans la variable t |
| 4B6Ah |  | 29 | 2 |  |  |  |
| 4B87h |  | 8 | 0 |  |  | reprise après une erreur, filet posé en 05:44C8 ; équations différentielles : filet de la préparation, UNDEFINED devient DIF EQ SETUP |
| 4B8Fh |  | 76 | 0 |  |  | équations différentielles : filet d'erreur d'un pas, reprise ou arrêt de la courbe ; reprise après une erreur, filets posés en 05:4650, 05:4713, 05:4922 |
| 4BDBh |  | 2 | 2 |  |  |  |
| 4BDDh |  | 13 | 1 |  |  |  |
| 4BEAh |  | 23 | 5 |  | `_OP2EXPM`, `_OP2` | multiplie OP1 par 0,AAA... : mantisse de OP2 remplie du chiffre A (5/9, 8/9) ; OP2 = chiffre de A répété dans la mantisse (22h donne 2/9), puis OP1 × OP2 |
| 4C01h |  | 5 | 13 |  |  | Z si la méthode est RK, NZ si Euler (bit 5 de (IY+26)) |
| 4C06h |  | 170 | 1 |  |  | dessine le champ de pentes (SlpFld) : un segment de pente Q'n par point de la grille |
| 4CB0h |  | 13 | 0 |  |  | reprise après une erreur, filet posé en 05:4C2E |
| 4CBDh |  | 14 | 2 |  |  |  |
| 4CCBh |  | 12 | 2 |  |  |  |
| 4CD7h |  | 19 | 3 |  |  |  |
| 4CEAh |  | 22 | 2 |  |  |  |
| 4D00h |  | 16 | 2 |  |  |  |
| 4D10h |  | 15 | 2 |  |  |  |
| 4D1Fh |  | 21 | 2 |  |  |  |
| 4D34h |  | 270 | 1 |  |  | dessine le champ de directions (DirFld) à t = dTime : un segment dans la direction des deux équations |
| 4E42h |  | 13 | 0 |  |  | reprise après une erreur, filets posés en 05:4D6E, 05:4D9C |
| 4E4Fh |  | 122 | 2 |  |  | grille des champs : écart = 126 / fldRes arrondi au-dessus, 126 unités en largeur, 94 en hauteur, neuf nombres sur la pile |
| 4EC9h |  | 2 | 2 |  |  |  |
| 4ECBh |  | 84 | 1 |  |  |  |
| 4F1Fh |  | 29 | 2 |  |  |  |
| 4F3Ch |  | 404 | 1 |  | `_OP6`, `_OP6EXPM`, `_OP6EXPL`, `_OP3M`, `_OP4M`, `_OP5` | valeurs propres : équilibrage, forme de Hessenberg, itérations QR (méthodes d'EISPACK) |
| 50D0h |  | 3 | 1 |  |  |  |
| 50D3h |  | 7 | 1 |  |  |  |
| 50DAh |  | 8 | 19 |  |  |  |
| 50E2h |  | 35 | 2 |  | `_OP5EXPL`, `_OP6EXPM`, `_OP6` |  |
| 5105h |  | 879 | 1 |  | `_OP6EXPM`, `_OP6`, `_OP6EXPL`, `_OP5EXPL`, `_OP5M`, `_OP4M` |  |
| 5474h |  | 6 | 2 |  |  |  |
| 547Ah |  | 3 | 1 |  |  |  |
| 547Dh |  | 6 | 1 |  |  |  |
| 5483h |  | 17 | 2 |  | `_OP6` | eigVc : matrice de passage = identité n × n |
| 5494h |  | 10 | 3 |  |  |  |
| 549Eh |  | 18 | 1 |  |  |  |
| 54B0h |  | 12 | 1 |  |  |  |
| 54BCh |  | 3 | 1 |  |  |  |
| 54BFh |  | 7 | 1 |  |  |  |
| 54C6h |  | 288 | 1 |  | `_OP5`, `_OP5EXPL`, `_OP1`, `_OP6EXPM`, `_OP6` |  |
| 55E6h |  | 11 | 2 |  |  | valeurs propres : compte les itérations, Z à la 10e (décalage exceptionnel) |
| 55F1h |  | 13 | 2 |  | `_OP6` | valeurs propres : budget de 30 itérations par ligne (HL = 30 × n) |
| 55FEh |  | 78 | 2 |  | `_OP5` |  |
| 564Ch |  | 16 | 5 |  | `_OP6EXPL`, `_OP6` |  |
| 565Ch |  | 3 | 1 |  |  |  |
| 565Fh |  | 5 | 4 |  |  |  |
| 5664h |  | 5 | 7 |  |  |  |
| 5669h |  | 5 | 5 |  |  |  |
| 566Eh |  | 3 | 1 |  |  |  |
| 5671h |  | 5 | 2 |  |  |  |
| 5676h |  | 5 | 4 |  |  |  |
| 567Bh |  | 3 | 2 |  |  |  |
| 567Eh |  | 7 | 4 |  |  |  |
| 5685h |  | 3 | 3 |  |  |  |
| 5688h |  | 4 | 1 |  |  |  |
| 568Ch |  | 5 | 8 |  | `_OP5` |  |
| 5691h |  | 5 | 8 |  | `_OP6` |  |
| 5696h |  | 3 | 18 |  | `_OP6` |  |
| 5699h |  | 6 | 1 |  |  |  |
| 569Fh |  | 5 | 1 |  | `_OP6EXPM` |  |
| 56A4h |  | 5 | 15 |  | `_OP6` |  |
| 56A9h |  | 5 | 5 |  | `_OP5` |  |
| 56AEh |  | 9 | 11 |  | `_OP6` |  |
| 56B7h |  | 15 | 2 |  |  |  |
| 56C6h |  | 12 | 2 |  |  |  |
| 56D2h |  | 25 | 2 |  |  |  |
| 56EBh |  | 5 | 14 |  |  |  |
| 56F0h |  | 9 | 2 |  |  |  |
| 56F9h |  | 3 | 2 |  |  |  |
| 56FCh |  | 5 | 1 |  |  |  |
| 5701h |  | 10 | 2 |  |  |  |
| 570Bh |  | 48 | 2 |  |  |  |
| 573Bh |  | 13 | 2 |  |  |  |
| 5748h |  | 6 | 2 |  |  |  |
| 574Eh |  | 6 | 1 |  |  |  |
| 5754h |  | 1 | 1 |  |  |  |
| 5755h |  | 6 | 5 |  |  |  |
| 575Bh |  | 9 | 2 |  |  |  |
| 5764h |  | 7 | 2 |  |  |  |
| 576Bh |  | 1715 | 1 |  | `_OP5`, `_OP6EXPL`, `_OP6`, `_OP5EXPL`, `_OP6EXPM`, `_OP2M` |  |
| 5E1Eh |  | 9 | 2 |  |  |  |
| 5E27h |  | 13 | 1 |  |  |  |
| 5E34h |  | 1 | 2 |  |  |  |
| 5E35h |  | 608 | 1 |  | `_OP6EXPL`, `_OP6`, `_OP5EXPL`, `_OP6EXPM` |  |
| 6095h |  | 6 | 2 |  |  |  |
| 609Bh |  | 10 | 3 |  |  |  |
| 60A5h |  | 15 | 3 |  |  |  |
| 60B4h |  | 12 | 3 |  |  |  |
| 60C0h |  | 3 | 2 |  |  |  |
| 60C3h |  | 1071 | 7 |  | `_OP6`, `_OP5`, `_OP5EXPM`, `_OP6EXPL`, `_OP6EXPM`, `_OP4M` |  |
| 6510h |  | 19 | 10 |  |  |  |
| 6523h |  | 7 | 3 |  | `_OP6`, `_OP6EXPM` |  |
| 652Ah |  | 4 | 8 |  |  |  |
| 652Eh |  | 5 | 4 |  | `_OP5EXPL` |  |
| 6533h |  | 5 | 6 |  | `_OP6EXPL` |  |
| 6538h |  | 7 | 7 |  | `_OP6`, `_OP6EXPL` |  |
| 653Fh |  | 4 | 12 |  |  |  |
| 6543h |  | 5 | 3 |  | `_OP5EXPL` |  |
| 6548h |  | 5 | 20 |  |  | Z si eigVc (vecteurs demandés) : bit 1 de (IY+0) à 0 |
| 654Dh |  | 5 | 5 |  | `_OP6EXPL` |  |
| 6552h |  | 6 | 2 |  | `_OP5EXPM` |  |
| 6558h |  | 5 | 5 |  | `_OP5` |  |
| 655Dh |  | 5 | 3 |  | `_OP5` |  |
| 6562h |  | 5 | 1 |  | `_OP5EXPL` |  |
| 6567h |  | 6 | 2 |  | `_OP5EXPL` |  |
| 656Dh |  | 6 | 1 |  | `_OP5EXPL` |  |
| 6573h |  | 5 | 2 |  | `_OP5EXPM` |  |
| 6578h |  | 5 | 2 |  | `_OP5EXPM` |  |
| 657Dh |  | 7 | 2 |  | `_OP6EXPL` |  |
| 6584h |  | 5 | 2 |  | `_OP5` |  |
| 6589h |  | 5 | 4 |  | `_OP5EXPL` |  |
| 658Eh |  | 5 | 5 |  | `_OP6EXPL` |  |
| 6593h |  | 8 | 2 |  | `_OP6EXPM` |  |
| 659Bh |  | 6 | 2 |  | `_OP6EXPM` |  |
| 65A1h |  | 5 | 2 |  | `_OP5EXPL` |  |
| 65A6h |  | 5 | 3 |  | `_OP5` |  |
| 65ABh |  | 6 | 1 |  | `_OP5` |  |
| 65B1h |  | 6 | 2 |  | `_OP5` |  |
| 65B7h |  | 7 | 1 |  | `_OP5` |  |
| 65BEh |  | 6 | 1 |  | `_OP6EXPL` |  |
| 65C4h |  | 10 | 1 |  | `_OP5`, `_OP6EXPM` |  |
| 65CEh |  | 5 | 5 |  | `_OP5M` |  |
| 65D3h |  | 3 | 1 |  |  |  |
| 65D6h |  | 6 | 1 |  | `_OP5` |  |
| 65DCh |  | 5 | 2 |  | `_OP5` |  |
| 65E1h |  | 13 | 1 |  | `_OP5`, `_OP6EXPL` |  |
| 65EEh |  | 17 | 1 |  | `_OP6EXPL` |  |
| 65FFh |  | 5 | 2 |  |  |  |
| 6604h |  | 5 | 1 |  | `_OP6EXPL` |  |
| 6609h |  | 5 | 5 |  | `_OP5` |  |
| 660Eh |  | 3 | 7 |  |  |  |
| 6611h |  | 6 | 1 |  | `_OP5` |  |
| 6617h |  | 6 | 1 |  | `_OP6EXPL` |  |
| 661Dh |  | 10 | 11 |  | `_OP6EXPL`, `_OP6EXPM` |  |
| 6627h |  | 5 | 2 |  | `_OP5EXPL` |  |
| 662Ch |  | 5 | 5 |  | `_OP5` |  |
| 6631h |  | 5 | 2 |  | `_OP5` |  |
| 6636h |  | 10 | 1 |  | `_OP6EXPL`, `_OP5` |  |
| 6640h |  | 5 | 2 |  | `_OP5` |  |
| 6645h |  | 5 | 2 |  | `_OP5` |  |
| 664Ah |  | 7 | 13 |  | `_OP6EXPM` |  |
| 6651h |  | 3 | 4 |  |  |  |
| 6654h |  | 6 | 4 |  | `_OP5` |  |
| 665Ah |  | 8 | 1 |  | `_OP5` |  |
| 6662h |  | 7 | 2 |  | `_OP6EXPM` |  |
| 6669h |  | 7 | 1 |  | `_OP5EXPL` |  |
| 6670h |  | 10 | 1 |  | `_OP5EXPL` |  |
| 667Ah |  | 11 | 1 |  | `_OP5` |  |
| 6685h |  | 5 | 1 |  | `_OP5` |  |
| 668Ah |  | 3 | 5 |  |  |  |
| 668Dh |  | 6 | 6 |  | `_OP6EXPM` |  |
| 6693h |  | 5 | 1 |  | `_OP5M` |  |
| 6698h |  | 6 | 2 |  | `_OP5EXPL` |  |
| 669Eh |  | 5 | 1 |  | `_OP6EXPL` |  |
| 66A3h |  | 5 | 2 |  | `_OP6EXPM` |  |
| 66A8h |  | 5 | 1 |  | `_OP5` |  |
| 66ADh |  | 7 | 1 |  | `_OP5` |  |
| 66B4h |  | 5 | 1 |  | `_OP5` |  |
| 66B9h |  | 3 | 5 |  |  |  |
| 66BCh |  | 6 | 2 |  | `_OP5` |  |
| 66C2h |  | 19 | 1 |  | `_OP6EXPL`, `_OP6EXPM` |  |
| 66D5h |  | 5 | 1 |  | `_OP6EXPM` |  |
| 66DAh |  | 5 | 7 |  | `_OP5` |  |
| 66DFh |  | 5 | 2 |  | `_OP6EXPL` |  |
| 66E4h |  | 5 | 3 |  | `_OP5` |  |
| 66E9h |  | 8 | 1 |  | `_OP6EXPL` |  |
| 66F1h |  | 5 | 1 |  | `_OP5` |  |
| 66F6h |  | 3 | 1 |  |  |  |
| 66F9h |  | 3 | 1 |  |  |  |
| 66FCh |  | 6 | 1 |  | `_OP5EXPL` |  |
| 6702h |  | 6 | 1 |  | `_OP5` |  |
| 6708h |  | 6 | 1 |  | `_OP6EXPL` |  |
| 670Eh |  | 5 | 1 |  | `_OP5` |  |
| 6713h |  | 13 | 1 |  | `_OP5`, `_OP6EXPM` |  |
| 6720h |  | 5 | 1 |  | `_OP5` |  |
| 6725h |  | 5 | 2 |  | `_OP6EXPL` |  |
| 672Ah |  | 7 | 2 |  | `_OP5EXPL` |  |
| 6731h |  | 27 | 1 |  |  |  |
| 674Ch |  | 10 | 2 |  | `_OP6EXPL`, `_OP6EXPM` |  |
| 6756h |  | 6 | 1 |  | `_OP6EXPL` |  |
| 675Ch |  | 5 | 1 |  | `_OP5` |  |
| 6761h |  | 6 | 2 |  | `_OP6EXPL` |  |
| 6767h |  | 11 | 1 |  | `_OP6EXPM`, `_OP5` |  |
| 6772h |  | 5 | 5 |  | `_OP6EXPM` |  |
| 6777h |  | 5 | 1 |  | `_OP5` |  |
| 677Ch |  | 9 | 1 |  | `_OP5`, `_OP6EXPL` |  |
| 6785h |  | 5 | 1 |  | `_OP5` |  |
| 678Ah |  | 6 | 3 |  | `_OP6EXPL` |  |
| 6790h |  | 9 | 1 |  | `_OP6EXPM`, `_OP5` |  |
| 6799h |  | 9 | 2 |  | `_OP6EXPM`, `_OP5EXPL` |  |
| 67A2h |  | 16 | 1 |  | `_OP6EXPM`, `_OP6EXPL` |  |
| 67B2h |  | 5 | 1 |  | `_OP5` |  |
| 67B7h |  | 5 | 1 |  | `_OP5` |  |
| 67BCh |  | 5 | 1 |  | `_OP5` |  |
| 67C1h |  | 13 | 2 |  | `_OP5` |  |
| 67CEh |  | 6 | 4 |  | `_OP5` |  |
| 67D4h |  | 9 | 1 |  | `_OP6EXPL`, `_OP5` |  |
| 67DDh |  | 7 | 1 |  | `_OP5EXPL` |  |
| 67E4h |  | 10 | 1 |  | `_OP5EXPL`, `_OP6EXPM` |  |
| 67EEh |  | 5 | 20 |  |  |  |
| 67F3h |  | 5 | 1 |  |  |  |
| 67F8h |  | 3 | 9 |  |  |  |
| 67FBh |  | 3 | 31 |  |  |  |
| 67FEh |  | 6 | 1 |  |  |  |
| 6804h |  | 5 | 2 |  |  |  |
| 6809h |  | 5 | 17 |  |  |  |
| 680Eh |  | 9 | 14 |  |  |  |
| 6817h |  | 5 | 2 |  |  |  |
| 681Ch |  | 5 | 27 |  |  |  |
| 6821h |  | 3 | 2 |  |  |  |
| 6824h |  | 11 | 20 |  |  |  |
| 682Fh |  | 5 | 3 |  |  |  |
| 6834h |  | 5 | 24 |  |  |  |
| 6839h |  | 7 | 17 |  |  |  |
| 6840h |  | 5 | 29 |  |  |  |
| 6845h |  | 3 | 1 |  |  |  |
| 6848h |  | 7 | 31 |  |  | inter : interpolation |
| 684Fh |  | 5 | 16 |  |  |  |
| 6854h |  | 3 | 15 |  |  |  |
| 6857h |  | 6 | 1 |  |  |  |
| 685Dh |  | 5 | 23 |  |  |  |
| 6862h |  | 7 | 24 |  |  |  |
| 6869h |  | 5 | 9 |  |  |  |
| 686Eh |  | 7 | 12 |  |  |  |
| 6875h |  | 5 | 12 |  |  |  |
| 687Ah |  | 7 | 10 |  |  |  |
| 6881h |  | 5 | 9 |  |  |  |
| 6886h |  | 7 | 7 |  |  |  |
| 688Dh |  | 5 | 1 |  |  |  |
| 6892h |  | 5 | 6 |  |  |  |
| 6897h |  | 3 | 10 |  |  |  |
| 689Ah |  | 4 | 1 |  |  |  |
| 689Eh |  | 5 | 5 |  |  |  |
| 68A3h |  | 7 | 7 |  |  |  |
| 68AAh |  | 5 | 4 |  |  |  |
| 68AFh |  | 7 | 10 |  |  |  |
| 68B6h |  | 5 | 15 |  |  |  |
| 68BBh |  | 7 | 8 |  |  |  |
| 68C2h |  | 7 | 4 |  |  |  |
| 68C9h |  | 7 | 6 |  |  |  |
| 68D0h |  | 21 | 1 |  |  |  |
| 68E5h |  | 7 | 6 |  |  |  |
| 68ECh |  | 5 | 1 |  |  |  |
| 68F1h |  | 5 | 1 |  |  |  |
| 68F6h |  | 9 | 16 |  |  |  |
| 68FFh |  | 3 | 10 |  |  |  |
| 6902h |  | 11 | 26 |  |  |  |
| 6914h |  | 5 | 1 |  |  |  |
| 6919h |  | 4 | 12 |  |  |  |
| 691Dh |  | 3 | 2 |  |  |  |
| 6920h |  | 2 | 3 |  |  |  |
| 6922h |  | 5 | 3 |  |  |  |
| 6927h |  | 4 | 26 |  |  |  |
| 692Bh |  | 5 | 1 |  |  |  |
| 6930h |  | 4 | 21 |  |  |  |
| 6934h |  | 5 | 1 |  |  |  |
| 6939h |  | 4 | 20 |  |  |  |
| 693Dh |  | 4 | 21 |  |  |  |
| 6941h |  | 12 | 13 |  |  |  |
| 694Dh |  | 4 | 2 |  |  |  |
| 6951h |  | 4 | 5 |  |  |  |
| 6955h |  | 4 | 5 |  |  |  |
| 6959h |  | 4 | 1 |  |  |  |
| 695Dh |  | 4 | 1 |  |  |  |
| 6961h |  | 8 | 2 |  |  |  |
| 696Dh |  | 4 | 6 |  |  |  |
| 6971h |  | 5 | 7 |  |  |  |
| 6976h |  | 4 | 8 |  |  |  |
| 697Ah |  | 4 | 14 |  |  |  |
| 697Eh |  | 4 | 6 |  |  |  |
| 6982h |  | 4 | 3 |  |  |  |
| 6986h |  | 4 | 1 |  |  |  |
| 698Ah |  | 4 | 3 |  |  |  |
| 698Eh |  | 4 | 2 |  |  |  |
| 6992h |  | 8 | 3 |  |  |  |
| 699Ah |  | 9 | 3 |  |  |  |
| 69A3h |  | 7 | 3 |  | `_OP6EXPM` |  |
| 69ADh |  | 7 | 1 |  |  |  |
| 69B4h |  | 9 | 3 |  | `_OP6EXPL` |  |
| 69BDh |  | 15 | 2 |  |  |  |
| 69CCh |  | 5 | 1 |  | `_OP6EXPL` |  |
| 69D1h |  | 14 | 2 |  | `_OP5` |  |
| 69DFh |  | 6 | 2 |  | `_OP6EXPM` |  |
| 69E5h |  | 6 | 3 |  | `_OP6EXPL` |  |
| 69EBh |  | 9 | 5 |  | `_OP5EXPL` |  |
| 69F4h |  | 19 | 4 |  | `_OP5` |  |
| 6A07h |  | 6 | 3 |  | `_OP5EXPL` |  |
| 6A0Dh |  | 9 | 2 |  | `_OP6EXPL` |  |
| 6A16h |  | 6 | 2 |  | `_OP5` |  |
| 6A1Ch |  | 6 | 2 |  | `_OP6EXPL` |  |
| 6A22h |  | 6 | 1 |  | `_OP6EXPM` |  |
| 6A28h |  | 6 | 7 |  | `_OP6EXPL` |  |
| 6A2Eh |  | 7 | 2 |  | `_OP6EXPL` |  |
| 6A35h |  | 7 | 1 |  | `_OP6EXPL` |  |
| 6A3Ch |  | 5 | 2 |  |  |  |
| 6A41h |  | 15 | 2 |  | `_OP5`, `_OP1EXPM` |  |
| 6A50h |  | 17 | 1 |  | `_OP2EXPM`, `_OP5` | équilibrage d'une matrice complexe : même puissance de 10 sur l'exposant de la partie imaginaire (OP2) |
| 6A61h |  | 16 | 2 |  | `_OP1EXPM`, `_OP5` |  |
| 6A71h |  | 16 | 1 |  | `_OP2EXPM`, `_OP5` |  |
| 6A81h |  | 5 | 1 |  |  |  |
| 6A86h |  | 24 | 2 |  | `_OP5EXPL` |  |
| 6A9Eh |  | 5 | 1 |  |  |  |
| 6AA3h |  | 235 | 1 |  | `_OP1EXPL` |  |
| 6B8Eh |  | 12 | 0 |  |  | reprise après une erreur, filet posé en 05:6AE7 |
| 6B9Ah |  | 47 | 3 |  |  |  |
| 6BC9h |  | 15 | 4 |  |  |  |
| 6BD8h |  | 588 | 2 |  | `_OP2`, `_OP2EXPM`, `_OP1EXPM`, `_OP1`, `_OP6`, `_OP6EXPL` | fnInt : intégrale numérique |
| 6E24h |  | 265 | 2 |  | `_OP6` | applique la règle de Gauss-Kronrod à 7 points (nœuds et poids en 6F76h à 6FB2h) ; fnInt : règle de Gauss-Kronrod à 7 points sur le sous-intervalle i, ajoute K à la somme, rend G - K |
| 6F2Dh |  | 8 | 1 |  |  |  |
| 6F35h |  | 46 | 7 |  |  | fnInt : range la valeur dans la variable d'intégration et évalue l'expression |
| 6F63h |  | 19 | 0 |  |  | reprise après une erreur, filet posé en 05:6C54 |
| 6FC6h |  | 6 | 5 |  |  | fnInt : met le bit d'échec (OP6 + 4) |
| 6FCCh |  | 21 | 1 |  |  | fnInt : tolérance globale, la plus grande de tol et 1E-12 × |somme| |
| 6FE1h |  | 8 | 2 |  |  |  |
| 6FE9h |  | 27 | 2 |  |  | fnInt : remet un sous-intervalle en attente (trois nombres) |
| 7004h |  | 8 | 3 |  |  |  |
| 700Ch |  | 33 | 1 |  |  |  |
| 702Dh |  | 16 | 2 |  |  |  |
| 7047h |  | 23 | 2 |  |  |  |
| 705Eh |  | 116 | 1 |  |  | ∫f(x) au graphe : intégrale entre lower et upper (6BD8h) |
| 70D2h |  | 9 | 0 |  |  | reprise après une erreur, filet posé en 05:70A4 |
| 70DBh |  | 19 | 1 |  |  | ISECT au graphe : solveur entre xMin et xMax |
| 70EEh |  | 19 | 1 |  |  | ROOT au graphe : solveur entre lower (C6A4h) et upper (C6AEh) |
| 7101h |  | 21 | 1 |  |  | Solver à quatre arguments ; Solver à 4 arguments : bornes lues dans une liste de deux éléments |
| 7116h |  | 297 | 1 |  | `_OP1EXPM` | Solver à trois arguments ; Solver à 3 arguments : bornes -1E99 et 1E99 |
| 723Fh |  | 1116 | 2 |  | `_OP6`, `_OP2`, `_OP1` |  |
| 769Bh |  | 6 | 5 |  |  | solveur : NZ si OP1 et OP2 sont de signes opposés |
| 76A1h |  | 13 | 1 |  | `_OP1`, `_OP2` |  |
| 76AEh |  | 3 | 2 |  |  | solveur : critère d'arrêt, demi-écart <= 1E-13 fois le point |
| 76B1h |  | 75 | 2 |  | `_OP4` |  |
| 76FCh |  | 3 | 3 |  |  |  |
| 76FFh |  | 62 | 14 |  | `_OP1` | solveur : évalue la fonction au point de OP1, retenue mise si le point est sans valeur ; solveur : calcule la fonction ; retenue si erreur 1 à 5 ou résultat non réel |
| 773Dh |  | 13 | 0 |  |  | reprise après une erreur, filet posé en 05:7716 ; solveur : filet d'erreur du calcul de la fonction, erreurs 1 à 5 absorbées |
| 7772h |  | 15 | 4 |  |  |  |
| 7781h |  | 24 | 2 |  |  | solveur : la liste doit avoir deux éléments, sinon DIMENSION |
| 7799h |  | 21 | 2 |  |  |  |
| 77AEh |  | 6 | 4 |  |  |  |
| 77B4h |  | 7 | 1 |  |  |  |
| 77BBh |  | 7 | 8 |  |  |  |
| 77C2h |  | 6 | 1 |  |  |  |
| 77C8h |  | 7 | 2 |  |  |  |
| 77CFh |  | 25 | 3 |  |  | solveur : retenue si OP1 sort des bornes |
| 77E8h |  | 39 | 2 |  | `_OP1EXPM` | solveur : tolérance 1E-13 × |b|, ou 1E-999 si b est nul |
| 780Fh |  | 6 | 2 |  |  |  |
| 7815h |  | 10 | 3 |  |  |  |
| 781Fh |  | 15 | 2 |  |  | solveur : point hors des bornes, erreur BAD GUESS |
| 782Eh |  | 7 | 1 |  |  |  |
| 7835h |  | 22 | 2 |  |  | solveur : met en b le point où |f| est le plus petit |
| 784Bh |  | 13 | 2 |  |  |  |
| 7858h |  | 41 | 2 |  |  | solveur : évalue une borne ; retenue si elle n'a pas de valeur ou pas de signe opposé au meilleur point |
| 7881h |  | 29 | 2 |  |  | solveur : second point sous l'estimation, au moins la borne basse |
| 789Eh |  | 15 | 3 |  |  | OP1 = min(OP1, OP2) |
| 78ADh |  | 15 | 5 |  |  | OP1 = max(OP1, OP2) |
