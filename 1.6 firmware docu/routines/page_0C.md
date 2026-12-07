# Routines de la page 0Ch

[Sommaire](../README.md) | [Index](../18_index_des_routines.md)

Conversions d'unités, dessins des caractères, éditeurs de matrices, de vecteurs et des équations du graphe, écran du solveur.

157 routines. Une routine commence à toute adresse visée par un appel, un relais, une entrée système ou une table. Colonnes : taille en octets, nombre d'appelants, puis ce que la routine touche directement (ports, cases de RAM nommées, autres pages).

| Adresse | Nom | Taille | Appelants | Entrée système | Touche | Note |
|---|---|---|---|---|---|---|
| 4000h |  | 127 | 1 |  |  | convertit OP1 de l'unité H vers l'unité L |
| 407Fh |  | 25 | 2 |  |  | rend HL = adresse lue dans la table HL au rang du quartet haut de A, plus B fois le quartet bas de A |
| 4098h |  | 51 | 2 |  | `_OP2EXPM`, `_OP2EXPL` | met dans OP2 le facteur de conversion de l'unité A |
| 42AFh |  | 124 | 1 |  | port 6 |  |
| 499Fh |  | 124 | 1 |  | port 6 |  |
| 506Dh |  | 17 | 1 |  |  | installe le contexte 0C:508Dh : éditeur de matrices |
| 507Eh |  | 15 | 1 |  |  |  |
| 509Ah |  | 6 | 2 |  |  | partie de l'écran éditeur de matrices (contexte 0C:508Dh) |
| 50A0h |  | 1 | 0 |  |  | partie de l'écran éditeur de matrices (contexte 0C:508Dh) |
| 50A1h |  | 100 | 2 |  |  |  |
| 5105h |  | 64 | 0 |  |  | éditeur de matrices : routine des touches (première adresse du descripteur 0C:508Dh) |
| 517Ch |  | 26 | 1 |  |  |  |
| 5196h |  | 52 | 1 |  | `_curCol` |  |
| 51CAh |  | 59 | 0 |  |  | routine de contexte, rangée comme cinquième routine en 0C:52D2 ; routine de contexte, rangée comme cinquième routine en 0C:5153 ; routine de contexte, rangée comme cinquième routine en 0C:6006 |
| 5205h |  | 6 | 0 |  |  | reprise après une erreur, filet posé en 0C:51D3 |
| 520Bh |  | 31 | 1 |  | `_curRow` | routine de contexte, rangée comme cinquième routine en 0C:53E9 |
| 522Ah |  | 14 | 2 |  |  | partie de l'écran éditeur de matrices (contexte 0C:508Dh) |
| 5238h |  | 13 | 2 |  |  |  |
| 5245h |  | 56 | 4 |  |  |  |
| 527Dh |  | 18 | 2 |  |  |  |
| 528Fh |  | 283 | 1 |  | `_curRow`, `_curCol` |  |
| 53AAh |  | 72 | 1 |  |  | routine de contexte, rangée comme première routine en 0C:52C7 |
| 53F2h |  | 31 | 2 |  | `_curCol` |  |
| 5411h |  | 5 | 1 |  |  |  |
| 5416h |  | 21 | 2 |  |  |  |
| 542Bh |  | 83 | 1 |  | `_curRow` |  |
| 547Eh |  | 40 | 2 |  | `_curRow` |  |
| 54A6h |  | 44 | 1 |  |  |  |
| 54D2h |  | 258 | 1 |  | `_curRow` |  |
| 55D4h |  | 24 | 5 |  |  |  |
| 55ECh |  | 24 | 6 |  |  |  |
| 5604h |  | 5 | 1 |  |  | partie de l'écran éditeur de vecteurs (contexte 0C:5F22h) |
| 5609h |  | 77 | 1 |  | `_curRow` |  |
| 5656h |  | 50 | 3 |  | `_curCol` |  |
| 5688h |  | 5 | 2 |  |  |  |
| 568Dh |  | 25 | 5 |  | `_curRow`, `_curCol` | affiche « MATRX » |
| 56A6h |  | 30 | 1 |  | `_curCol` | partie de l'écran éditeur de matrices (contexte 0C:508Dh) |
| 56C4h |  | 12 | 1 |  |  |  |
| 56D0h |  | 11 | 1 |  |  |  |
| 56DBh |  | 10 | 2 |  | `_curCol` |  |
| 56E5h |  | 19 | 4 |  | `_curCol` |  |
| 56F8h |  | 6 | 2 |  |  |  |
| 56FEh |  | 16 | 1 |  |  |  |
| 570Eh |  | 6 | 2 |  |  |  |
| 5714h |  | 5 | 2 |  |  |  |
| 5719h |  | 27 | 1 |  |  |  |
| 5734h |  | 22 | 1 |  |  | routine de contexte, rangée comme troisième routine en 0C:52D8 ; routine de contexte, rangée comme troisième routine en 0C:5159 |
| 574Ah |  | 5 | 0 |  |  | reprise après une erreur, filet posé en 0C:5734 |
| 574Fh |  | 7 | 4 |  |  |  |
| 5756h |  | 26 | 1 |  |  |  |
| 5770h |  | 125 | 1 |  |  | installe le contexte 0C:5804h : solveur (« eqn: ») |
| 57EDh |  | 20 | 0 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5801h |  | 3 | 0 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5811h |  | 243 | 0 |  | `_curRow`, `_curCol` | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5904h |  | 100 | 0 |  |  | reprise après une erreur, filets posés en 0C:58DF, 0C:5924 |
| 5968h |  | 3 | 1 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 596Bh |  | 44 | 1 |  | `_curRow` |  |
| 5997h |  | 8 | 0 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 599Fh |  | 10 | 1 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 59A9h |  | 33 | 1 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 59CAh |  | 14 | 5 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 59D8h |  | 76 | 1 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5A24h |  | 9 | 4 |  |  |  |
| 5A2Dh |  | 21 | 4 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5A42h |  | 9 | 4 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5A4Bh |  | 30 | 1 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5A69h |  | 12 | 3 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5A75h |  | 37 | 1 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5A9Ah |  | 27 | 2 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5AB5h |  | 20 | 1 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5AC9h |  | 12 | 3 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5AD5h |  | 19 | 1 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5AE8h |  | 20 | 2 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5AFCh |  | 7 | 4 |  |  | écran « eqn: » : relève les variables de l'équation (03:59AFh) |
| 5B03h |  | 11 | 3 |  |  |  |
| 5B0Eh |  | 14 | 1 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5B1Ch |  | 15 | 10 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5B2Bh |  | 54 | 1 |  | `_OP1EXPM` | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5B61h |  | 8 | 6 |  | `_OP1EXPM` | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5B69h |  | 7 | 2 |  | `_curCol` | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5B70h |  | 123 | 4 |  | `_curRow`, `_curCol` | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5BEBh |  | 7 | 2 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5BF2h |  | 15 | 1 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5C01h |  | 64 | 4 |  | `_curRow` | affiche « left-rt= » |
| 5C41h |  | 43 | 1 |  | `_curRow`, `_curCol` | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5C6Ch |  | 10 | 3 |  |  | efface la variable temporaire de la courbe du solveur (nom 2Ah) |
| 5C76h |  | 216 | 2 |  | `_OP6`, `_curRow` |  |
| 5D4Eh |  | 7 | 2 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5D55h |  | 49 | 1 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5D86h |  | 52 | 1 |  | `_curRow`, `_curCol` | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5DBAh |  | 51 | 1 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5DEDh |  | 30 | 2 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5E0Bh |  | 89 | 0 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5E64h |  | 75 | 1 |  | `_curRow` | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5EAFh |  | 26 | 0 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5EC9h |  | 32 | 0 |  |  | reprise après une erreur, filet posé en 0C:5EBB |
| 5EE9h |  | 20 | 1 |  |  | reprise après une erreur, filet posé en 0C:5EDD |
| 5EFDh |  | 7 | 12 |  |  | partie de l'écran solveur (« eqn: ») (contexte 0C:5804h) |
| 5F04h |  | 10 | 4 |  |  | rend dans A et HL les trois octets rangés en D078h |
| 5F0Eh |  | 20 | 1 |  |  | installe le contexte 0C:5F22h : éditeur de vecteurs |
| 5F2Fh |  | 6 | 2 |  |  | partie de l'écran éditeur de vecteurs (contexte 0C:5F22h) |
| 5F35h |  | 1 | 0 |  |  | partie de l'écran éditeur de vecteurs (contexte 0C:5F22h) |
| 5F36h |  | 111 | 0 |  |  | partie de l'écran éditeur de vecteurs (contexte 0C:5F22h) |
| 5FA5h |  | 61 | 0 |  |  | routine de contexte, rangée comme première routine en 0C:53DD |
| 5FE2h |  | 6 | 1 |  | `_curRow` |  |
| 5FE8h |  | 87 | 1 |  | `_curCol`, `_curRow` |  |
| 603Fh |  | 12 | 0 |  |  | routine de contexte, rangée comme sixième routine en 0C:6000 |
| 604Bh |  | 22 | 1 |  |  | routine de contexte, rangée comme troisième routine en 0C:600C |
| 6061h |  | 5 | 0 |  |  | reprise après une erreur, filet posé en 0C:604B |
| 6066h |  | 31 | 1 |  | `_curCol` | partie de l'écran éditeur de vecteurs (contexte 0C:5F22h) |
| 6085h |  | 72 | 1 |  | `_curRow` | installe le contexte 0C:60CDh : éditeur des équations du graphe (y(x)=) |
| 60DAh |  | 156 | 0 |  | `_curRow` | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 61C5h |  | 265 | 2 |  | `_curRow`, `_curCol` | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 62CEh |  | 3 | 0 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 62D1h |  | 16 | 1 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 62E1h |  | 66 | 0 |  |  | reprise après une erreur, filet posé en 0C:62D1 |
| 6323h |  | 1 | 0 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 6324h |  | 7 | 0 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 632Bh |  | 85 | 0 |  | `_curRow` | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 6380h |  | 81 | 1 |  | `_curRow` |  |
| 63D1h |  | 6 | 0 |  |  | reprise après une erreur, filet posé en 0C:6371 |
| 63D7h |  | 11 | 1 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 63E2h |  | 6 | 1 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 63E8h |  | 25 | 4 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 6401h |  | 7 | 0 |  |  | reprise après une erreur, filet posé en 0C:63F0 |
| 6408h |  | 5 | 8 |  |  |  |
| 640Dh |  | 100 | 2 |  | `_curCol` | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 6471h |  | 80 | 15 |  | `_OP1EXPM` |  |
| 64CEh |  | 15 | 2 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 64DDh |  | 8 | 5 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 64E5h |  | 67 | 6 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 6528h |  | 66 | 2 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 656Ah |  | 27 | 1 |  |  | ouvre le menu de l'éditeur d'équations selon le mode de graphe (54h à 57h) |
| 6585h |  | 17 | 1 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 6596h |  | 10 | 1 |  |  |  |
| 65A0h |  | 25 | 7 |  |  |  |
| 65B9h |  | 19 | 2 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 65CCh |  | 50 | 3 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 65FEh |  | 23 | 0 |  |  | reprise après une erreur, filet posé en 0C:65EE |
| 6615h |  | 119 | 4 |  | `_curRow`, `_curCol` |  |
| 668Ch |  | 47 | 1 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 66BBh |  | 9 | 1 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 66C4h |  | 33 | 1 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 66E5h |  | 258 | 3 |  | `_curRow`, `_curCol`, `_OP1EXPM` |  |
| 67E7h |  | 8 | 10 |  |  |  |
| 67EFh |  | 8 | 3 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 67F7h |  | 12 | 4 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 6803h |  | 6 | 3 |  |  |  |
| 6809h |  | 17 | 8 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 681Ah |  | 42 | 2 |  | `_penCol` | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 6844h |  | 24 | 2 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 685Ch |  | 58 | 3 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 6896h |  | 171 | 3 |  | `_curRow`, `_curCol` |  |
| 6941h |  | 28 | 1 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 695Dh |  | 26 | 1 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 6977h |  | 36 | 3 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
| 699Bh |  | 11 | 1 |  |  | partie de l'écran éditeur des équations du graphe (y(x)=) (contexte 0C:60CDh) |
