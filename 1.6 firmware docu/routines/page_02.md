# Routines de la page 02h

[Sommaire](../README.md) | [Index](../18_index_des_routines.md)

Calcul de chaque jeton selon le type de ses arguments : opérateurs et fonctions sur réels, complexes, listes, vecteurs et matrices, de 1 à 5 arguments.

362 routines. Une routine commence à toute adresse visée par un appel, un relais, une entrée système ou une table. Colonnes : taille en octets, nombre d'appelants, puis ce que la routine touche directement (ports, cases de RAM nommées, autres pages).

| Adresse | Nom | Taille | Appelants | Entrée système | Touche | Note |
|---|---|---|---|---|---|---|
| 4000h |  | 3 | 3 |  |  |  |
| 4003h |  | 3 | 1 |  |  |  |
| 4006h |  | 12 | 1 |  |  |  |
| 4012h |  | 3 | 1 |  |  |  |
| 4015h |  | 43 | 4 |  |  |  |
| 4040h |  | 13 | 2 |  | `_OP3M` |  |
| 404Dh |  | 75 | 3 |  |  |  |
| 4098h |  | 11 | 10 |  |  |  |
| 40A3h |  | 16 | 1 |  | `_OP1EXPM` |  |
| 40B3h |  | 15 | 2 |  | `_OP1EXPM` |  |
| 40C2h |  | 3 | 6 |  |  | OP1 = OP1² + OP2² |
| 40C5h |  | 9 | 1 |  |  |  |
| 40CEh |  | 5 | 1 |  |  |  |
| 40D3h |  | 260 | 1 |  | `_OP2`, `_OP5`, `_OP6`, `_OP2EXPM`, `_OP2M` |  |
| 41D7h |  | 4 | 1 |  |  |  |
| 41DBh |  | 4 | 1 |  |  |  |
| 41DFh |  | 284 | 1 |  | `_OP6EXPL`, `_OP6M`, `_OP2`, `_OP1EXPM`, `_OP1`, `_OP6` |  |
| 42FBh |  | 43 | 2 |  |  |  |
| 4326h |  | 30 | 2 |  |  |  |
| 4344h |  | 31 | 1 |  |  |  |
| 4363h |  | 240 | 1 |  |  |  |
| 4453h |  | 174 | 1 |  | `_OP1EXPM`, `_OP1M` |  |
| 4501h |  | 40 | 1 |  | `_OP3M`, `_OP3` |  |
| 4529h |  | 7 | 5 |  |  |  |
| 4530h |  | 6 | 2 |  |  |  |
| 4536h |  | 6 | 2 |  |  |  |
| 453Ch |  | 20 | 2 |  |  |  |
| 4550h |  | 76 | 4 |  |  |  |
| 459Ch |  | 3 | 2 |  |  |  |
| 459Fh |  | 7 | 3 |  |  |  |
| 45A6h |  | 46 | 2 |  | `_OP1EXPM` |  |
| 45D4h |  | 29 | 1 |  |  |  |
| 45F1h |  | 46 | 4 |  |  |  |
| 461Fh |  | 59 | 3 |  |  |  |
| 465Ah |  | 9 | 2 |  |  |  |
| 4663h |  | 5 | 1 |  |  |  |
| 4668h |  | 25 | 3 |  | `_OP1` |  |
| 4681h |  | 8 | 1 |  |  |  |
| 4689h |  | 12 | 1 |  |  | calcule ⁻ (jeton A1h, routine à 1 argument) |
| 4695h |  | 5 | 1 |  |  |  |
| 469Ah |  | 3 | 1 |  |  |  |
| 469Dh |  | 4 | 3 |  |  |  |
| 46A1h |  | 9 | 6 |  |  | calcule + (jeton 60h, routine à 2 arguments) |
| 46AAh |  | 3 | 1 |  |  |  |
| 46ADh |  | 5 | 3 |  |  |  |
| 46B2h |  | 8 | 1 |  |  |  |
| 46BAh |  | 30 | 2 |  |  | calcule ⁻¹ (jeton 49h, routine à 1 argument) |
| 46D8h |  | 13 | 1 |  |  |  |
| 46E5h |  | 3 | 1 |  |  |  |
| 46E8h |  | 6 | 1 |  |  |  |
| 46EEh |  | 26 | 7 |  |  |  |
| 4708h |  | 8 | 2 |  |  |  |
| 4710h |  | 66 | 1 |  |  |  |
| 4752h |  | 71 | 3 |  |  |  |
| 4799h |  | 12 | 2 |  |  |  |
| 47A5h |  | 6 | 2 |  |  |  |
| 47ABh |  | 7 | 2 |  |  |  |
| 47B2h |  | 5 | 19 |  |  |  |
| 47B7h |  | 7 | 1 |  |  |  |
| 47BEh |  | 23 | 1 |  |  |  |
| 47D5h |  | 16 | 2 |  |  |  |
| 47E5h |  | 4 | 3 |  |  |  |
| 47E9h |  | 7 | 2 |  |  |  |
| 47F0h |  | 16 | 1 |  |  |  |
| 4800h |  | 56 | 1 |  |  |  |
| 4838h |  | 6 | 1 |  |  |  |
| 483Eh |  | 4 | 1 |  |  |  |
| 4842h |  | 3 | 1 |  |  |  |
| 4845h |  | 163 | 3 |  |  | calcule / (jeton 71h, routine à 2 arguments) |
| 48E8h |  | 51 | 1 |  |  |  |
| 491Bh |  | 9 | 2 |  | `_OP1M` |  |
| 4924h |  | 5 | 1 |  |  | calcule ^ (jeton F0h, routine à 2 arguments) |
| 4929h |  | 6 | 3 |  |  |  |
| 492Fh |  | 9 | 2 |  |  |  |
| 4938h |  | 6 | 3 |  |  |  |
| 493Eh |  | 6 | 4 |  |  |  |
| 4944h |  | 7 | 2 |  |  |  |
| 494Bh |  | 3 | 2 |  |  |  |
| 494Eh |  | 6 | 3 |  |  |  |
| 4954h |  | 9 | 3 |  |  |  |
| 495Dh |  | 6 | 3 |  |  |  |
| 4963h |  | 5 | 3 |  |  |  |
| 4968h |  | 7 | 2 |  |  |  |
| 496Fh |  | 6 | 1 |  |  |  |
| 4975h |  | 9 | 2 |  |  |  |
| 497Eh |  | 5 | 11 |  |  | calcule ² (jeton 4Ah, routine à 1 argument) |
| 4983h |  | 7 | 3 |  |  |  |
| 498Ah |  | 19 | 2 |  |  |  |
| 499Dh |  | 6 | 1 |  |  |  |
| 49A3h |  | 3 | 3 |  |  |  |
| 49A6h |  | 7 | 1 |  |  |  |
| 49ADh |  | 30 | 2 |  |  |  |
| 49CBh |  | 69 | 1 |  |  |  |
| 4A10h |  | 46 | 1 |  |  |  |
| 4A3Eh |  | 15 | 10 |  |  | calcule - (jeton 61h, routine à 2 arguments) |
| 4A4Dh |  | 3 | 1 |  |  |  |
| 4A50h |  | 29 | 4 |  |  |  |
| 4A6Dh |  | 44 | 1 |  |  |  |
| 4A99h |  | 3 | 1 |  |  |  |
| 4A9Ch |  | 290 | 7 |  | `_OP1` |  |
| 4BBEh |  | 4 | 2 |  |  |  |
| 4BC2h |  | 4 | 2 |  |  |  |
| 4BC6h |  | 4 | 2 |  |  |  |
| 4BCAh |  | 4 | 1 |  |  |  |
| 4BCEh |  | 4 | 1 |  |  |  |
| 4BD2h |  | 20 | 1 |  |  |  |
| 4BE6h |  | 4 | 11 |  |  |  |
| 4BEAh |  | 4 | 15 |  |  |  |
| 4BEEh |  | 4 | 13 |  |  |  |
| 4BF2h |  | 4 | 6 |  |  |  |
| 4BF6h |  | 4 | 7 |  |  |  |
| 4BFAh |  | 18 | 9 |  |  |  |
| 4C0Ch |  | 6 | 4 |  |  |  |
| 4C12h |  | 5 | 8 |  |  |  |
| 4C17h |  | 35 | 1 |  |  | utilisée seulement par du calcul de nDer |
| 4C3Ah |  | 8 | 0 |  |  | reprise après une erreur, filets posés en 02:4C50, 02:4C28 |
| 4C42h |  | 135 | 1 |  | `_OP1` |  |
| 4CC9h |  | 16 | 2 |  |  |  |
| 4CD9h |  | 12 | 1 |  | `_OP1` |  |
| 4CE5h |  | 29 | 2 |  | `_OP1` |  |
| 4D02h |  | 11 | 2 |  |  |  |
| 4D21h |  | 8 | 4 |  |  | calcule une fonction ou un opérateur à 2 arguments |
| 4D29h |  | 357 | 11 |  | `_OP3` |  |
| 4E8Eh |  | 135 | 1 |  | `_OP6` |  |
| 4F15h |  | 32 | 2 |  | `_OP6` |  |
| 4F35h |  | 3 | 3 |  | `_OP6` |  |
| 4F38h |  | 42 | 1 |  | `_OP6` |  |
| 4F62h |  | 205 | 2 |  | `_OP6` |  |
| 502Fh |  | 8 | 1 |  |  | utilisée seulement par du calcul de == |
| 5037h |  | 453 | 1 |  | `_OP1M`, `_OP6`, `_OP1EXPM` | utilisée seulement par du calcul de == |
| 51FCh |  | 3 | 2 |  |  |  |
| 51FFh |  | 59 | 3 |  |  |  |
| 523Ah |  | 342 | 1 |  | `_OP6`, `_OP1` |  |
| 5390h |  | 298 | 2 |  | `_OP6`, `_OP1` |  |
| 54BAh |  | 199 | 1 |  | `_OP6` |  |
| 5581h |  | 147 | 1 |  | `_OP2M` |  |
| 5614h |  | 12 | 4 |  |  |  |
| 5620h |  | 164 | 3 |  | `_OP4EXPM`, `_OP3EXPL`, `_OP6` |  |
| 56C4h |  | 78 | 1 |  | `_OP6` |  |
| 5712h |  | 36 | 5 |  | `_OP1EXPL`, `_OP1M` |  |
| 5736h |  | 20 | 6 |  |  |  |
| 574Ah |  | 104 | 2 |  | `_OP1` |  |
| 57B2h |  | 14 | 13 |  |  |  |
| 57C0h |  | 25 | 2 |  | `_OP6` |  |
| 57D9h |  | 44 | 9 |  | `_OP1` |  |
| 5805h |  | 3 | 4 |  |  |  |
| 5808h |  | 3 | 23 |  |  |  |
| 580Bh |  | 22 | 1 |  | `_OP6` |  |
| 5821h |  | 3 | 2 |  |  |  |
| 5824h |  | 8 | 6 |  | `_OP6` |  |
| 582Ch |  | 5 | 10 |  |  |  |
| 5831h |  | 13 | 5 |  |  |  |
| 583Eh |  | 3 | 3 |  |  |  |
| 5841h |  | 9 | 8 |  | `_OP6` |  |
| 584Ah |  | 6 | 4 |  |  |  |
| 5850h |  | 15 | 2 |  |  |  |
| 585Fh |  | 19 | 5 |  | `_OP6` |  |
| 5872h |  | 13 | 8 |  |  |  |
| 587Fh |  | 16 | 1 |  |  | conversion d'unités de chaque élément d'une liste |
| 588Fh |  | 8 | 14 |  |  | calcule une fonction ou un opérateur à 1 argument |
| 5897h |  | 312 | 2 |  |  |  |
| 59CFh |  | 12 | 1 |  |  | utilisée seulement par du calcul de ! |
| 59DBh |  | 31 | 1 |  | `_OP6` |  |
| 59FAh |  | 3 | 2 |  |  |  |
| 59FDh |  | 595 | 4 |  | `_OP1EXPL`, `_OP6`, `_OP4`, `_OP1` |  |
| 5C50h |  | 155 | 4 |  |  |  |
| 5CEBh |  | 340 | 1 |  |  |  |
| 5E3Fh |  | 11 | 2 |  |  |  |
| 5E4Ah |  | 10 | 1 |  |  | utilisée seulement par du calcul de ►Rec |
| 5E54h |  | 284 | 1 |  | `_OP6` |  |
| 5F70h |  | 19 | 7 |  |  |  |
| 5F83h |  | 3 | 1 |  |  |  |
| 5F86h |  | 8 | 1 |  |  |  |
| 5F8Eh |  | 12 | 1 |  | `_OP6` |  |
| 5F9Ah |  | 197 | 3 |  |  |  |
| 605Fh |  | 1 | 2 |  |  |  |
| 6060h |  | 68 | 1 |  |  |  |
| 60A4h |  | 157 | 2 |  |  |  |
| 6141h |  | 77 | 1 |  | `_OP3` | calcule une fonction à 3 arguments |
| 618Eh |  | 264 | 1 |  | `_OP6`, `_OP6EXPL`, `_OP1` | utilisée seulement par du calcul de randNorm |
| 6296h |  | 19 | 4 |  |  |  |
| 62A9h |  | 41 | 0 |  |  | reprise après une erreur, filet posé en 02:6280 |
| 62D2h |  | 69 | 1 |  |  | calcule une fonction à 4 arguments |
| 6317h |  | 128 | 2 |  | `_OP6` |  |
| 6397h |  | 41 | 2 |  | `_OP6`, `_OP1` |  |
| 63C0h |  | 6 | 11 |  |  |  |
| 63C6h |  | 79 | 2 |  | `_OP6` | utilisée seulement par du calcul de LU |
| 6415h |  | 104 | 4 |  | `_OP6`, `_OP1`, `_OP2` |  |
| 647Dh |  | 15 | 5 |  |  |  |
| 648Ch |  | 20 | 1 |  |  |  |
| 64A0h |  | 10 | 6 |  |  |  |
| 64AAh |  | 76 | 1 |  |  | calcule une fonction à 5 arguments |
| 64F6h |  | 6 | 5 |  |  |  |
| 64FCh |  | 3 | 2 |  |  |  |
| 64FFh |  | 9 | 1 |  |  |  |
| 6508h |  | 12 | 3 |  |  |  |
| 6514h |  | 14 | 2 |  | `_OP6` |  |
| 6522h |  | 47 | 5 |  |  |  |
| 6551h |  | 16 | 2 |  |  | non atteinte par le parcours |
| 6561h |  | 236 | 2 |  | `_OP6` |  |
| 664Dh |  | 83 | 1 |  |  |  |
| 66A0h |  | 11 | 0 |  |  | reprise après une erreur, filet posé en 02:6673 |
| 66ABh |  | 23 | 3 |  |  |  |
| 66C2h |  | 11 | 1 |  |  |  |
| 66CDh |  | 5 | 1 |  |  |  |
| 66D2h |  | 302 | 1 |  | `_OP2EXPL`, `_OP1`, `_OP1EXPL`, `_OP1M`, `_OP1EXPM` |  |
| 6800h |  | 3 | 0 |  |  | reprise après une erreur, filet posé en 02:6828 |
| 6803h |  | 220 | 0 |  | `_OP2`, `_OP2EXPL`, `_OP1EXPL`, `_OP1` | reprise après une erreur, filets posés en 02:67CF, 02:6815, 02:6714 |
| 68DFh |  | 32 | 1 |  |  |  |
| 68FFh |  | 31 | 2 |  |  |  |
| 691Eh |  | 5 | 2 |  |  |  |
| 6923h |  | 33 | 6 |  |  |  |
| 6944h |  | 7 | 1 |  |  |  |
| 694Bh |  | 3 | 4 |  | `_OP6` |  |
| 694Eh |  | 5 | 9 |  |  |  |
| 6953h |  | 36 | 4 |  | `_ABS_DEST_ADDR` |  |
| 6977h |  | 3 | 1 |  | `_OP6` |  |
| 697Ah |  | 13 | 1 |  |  |  |
| 6987h |  | 3 | 2 |  | `_OP6` |  |
| 698Ah |  | 6 | 1 |  |  |  |
| 6990h |  | 15 | 1 |  | `_OP6` |  |
| 699Fh |  | 3 | 2 |  | `_OP6` |  |
| 69A2h |  | 5 | 7 |  |  |  |
| 69A7h |  | 28 | 3 |  | `_OP1` |  |
| 69C3h |  | 4 | 1 |  |  | utilisée seulement par du calcul de sortD |
| 69C7h |  | 1 | 1 |  |  | utilisée seulement par du calcul de sortA |
| 69C8h |  | 202 | 1 |  | `_OP3`, `_OP3EXPM`, `_OP3EXPL` |  |
| 6A92h |  | 18 | 2 |  | `_OP3EXPM`, `_OP3EXPL` |  |
| 6AA4h |  | 77 | 3 |  |  |  |
| 6AF3h |  | 83 | 1 |  | `_OP6` |  |
| 6B46h |  | 14 | 1 |  | `_OP6` |  |
| 6B54h |  | 11 | 1 |  |  |  |
| 6B5Fh |  | 22 | 1 |  |  |  |
| 6B75h |  | 12 | 2 |  | `_OP6` |  |
| 6B81h |  | 10 | 4 |  | `_OP6` |  |
| 6B8Bh |  | 37 | 1 |  | `_OP1EXPM`, `_OP1` |  |
| 6BB0h |  | 38 | 1 |  | `_OP6` |  |
| 6BD6h |  | 35 | 1 |  |  |  |
| 6BF9h |  | 23 | 1 |  | `_OP6` |  |
| 6C10h |  | 34 | 1 |  |  |  |
| 6C32h |  | 106 | 1 |  | `_OP1EXT`, `_OP2EXT`, `_OP2EXPM`, `_OP1EXPM`, `_OP5`, `_OP1` |  |
| 6C9Ch |  | 106 | 1 |  | `_OP2EXPM` |  |
| 6D06h |  | 270 | 1 |  | `_OP1EXPM`, `_OP1M`, `_OP1`, `_OP2`, `_OP2EXPM` |  |
| 6E14h |  | 58 | 2 |  |  |  |
| 6E4Eh |  | 6 | 2 |  |  |  |
| 6E54h |  | 6 | 2 |  |  |  |
| 6E5Ah |  | 34 | 2 |  |  |  |
| 6E7Ch |  | 19 | 1 |  |  |  |
| 6E8Fh |  | 5 | 1 |  |  |  |
| 6E94h |  | 206 | 2 |  | `_OP1EXPM` | arc : intégrale de √(1+der1(...)²) par la routine de fnInt |
| 6F62h |  | 3 | 3 |  |  |  |
| 6F65h |  | 38 | 1 |  | `_OP1EXPM` |  |
| 6F8Bh |  | 74 | 1 |  | `_OP1EXPM`, `_OP1EXPL` |  |
| 6FD5h |  | 59 | 2 |  |  |  |
| 7010h |  | 68 | 1 |  | `_OP1EXPM` |  |
| 7054h |  | 20 | 3 |  |  | remplace der1 par nDer dans l'expression construite, en mode dxNDer |
| 7068h |  | 179 | 1 |  | `_MM_NUM_BYTES` | INFLC au graphe : solveur sur der2(expression,x,x), ou nDer(nDer(...)) en mode dxNDer |
| 711Bh |  | 8 | 1 |  |  | dy/dx au point courant : der1, ou nDer en mode dxNDer |
| 7123h |  | 8 | 2 |  |  | dr/dθ au point courant : der1, ou nDer en mode dxNDer |
| 712Bh |  | 26 | 3 |  |  | dy/dt ou dx/dt au point courant : der1, ou nDer en mode dxNDer |
| 7145h |  | 77 | 1 |  |  | dy/dx en mode polaire : à partir de dr/dθ, de r et de θ |
| 7192h |  | 22 | 1 |  |  | dy/dx en mode paramétrique : quotient de dy/dt par dx/dt |
| 71A8h |  | 2 | 3 |  |  |  |
| 71AAh |  | 59 | 6 |  |  |  |
| 71E9h |  | 5 | 4 |  |  |  |
| 71EEh |  | 9 | 2 |  | `_OP6` |  |
| 71F7h |  | 4 | 17 |  | `_OP6` |  |
| 71FBh |  | 3 | 13 |  |  |  |
| 71FEh |  | 1 | 2 |  |  |  |
| 71FFh |  | 36 | 2 |  | `_ABS_DEST_ADDR` |  |
| 7223h |  | 6 | 1 |  |  |  |
| 7229h |  | 4 | 1 |  | `_OP6` |  |
| 722Dh |  | 4 | 2 |  |  |  |
| 7231h |  | 8 | 3 |  |  |  |
| 7239h |  | 4 | 4 |  | `_OP6` |  |
| 723Dh |  | 5 | 5 |  |  |  |
| 7242h |  | 11 | 2 |  |  | utilisée seulement par du calcul de aug |
| 724Dh |  | 4 | 2 |  | `_OP6` |  |
| 7251h |  | 4 | 6 |  |  |  |
| 7255h |  | 29 | 1 |  | `_OP1` |  |
| 7272h |  | 7 | 7 |  | `_OP6` |  |
| 7279h |  | 12 | 4 |  | `_OP6` |  |
| 7285h |  | 12 | 1 |  | `_OP6` |  |
| 7291h |  | 7 | 1 |  | `_OP6` |  |
| 7298h |  | 7 | 1 |  |  |  |
| 729Fh |  | 7 | 2 |  |  |  |
| 72A6h |  | 14 | 2 |  |  |  |
| 72B4h |  | 4 | 1 |  |  | utilisée seulement par du calcul de + |
| 72B8h |  | 40 | 1 |  | `_OP6` |  |
| 72E0h |  | 60 | 4 |  | `_OP6` |  |
| 731Ch |  | 29 | 2 |  | `_OP3` |  |
| 7339h |  | 28 | 1 |  |  |  |
| 7355h |  | 11 | 1 |  |  | utilisée seulement par du calcul de + |
| 7360h |  | 12 | 1 |  |  | utilisée seulement par du calcul de unitV |
| 736Ch |  | 8 | 1 |  |  |  |
| 7374h |  | 21 | 8 |  | `_OP6EXPM`, `_OP6` |  |
| 7389h |  | 4 | 4 |  |  |  |
| 738Dh |  | 91 | 3 |  | `_OP6`, `_OP6EXPM` |  |
| 73E8h |  | 17 | 4 |  | `_OP6` | remplit une matrice n × n avec l'identité (ident, eigVc) |
| 73F9h |  | 23 | 1 |  | `_OP6`, `_OP6EXPM` |  |
| 7410h |  | 27 | 1 |  | `_OP6` | utilisée seulement par du calcul de dot |
| 742Bh |  | 9 | 1 |  | `_OP6` |  |
| 7434h |  | 26 | 1 |  | `_OP6EXPM` |  |
| 744Eh |  | 24 | 1 |  |  | utilisée seulement par du calcul de cross |
| 7466h |  | 6 | 4 |  |  |  |
| 746Ch |  | 24 | 3 |  |  | utilisée seulement par du calcul de cross |
| 7484h |  | 19 | 2 |  |  | utilisée seulement par du calcul de cross |
| 7497h |  | 38 | 1 |  | `_OP6` | utilisée seulement par du calcul de ᵀ |
| 74BDh |  | 3 | 1 |  |  | utilisée seulement par du calcul de rSwap |
| 74C0h |  | 48 | 1 |  | `_OP6` |  |
| 74F0h |  | 63 | 1 |  |  |  |
| 752Fh |  | 3 | 1 |  |  | utilisée seulement par du calcul de rAdd |
| 7532h |  | 86 | 1 |  | `_OP6` | utilisée seulement par du calcul de mRAdd |
| 7588h |  | 112 | 1 |  |  | utilisée seulement par du calcul de multR |
| 75F8h |  | 44 | 2 |  |  |  |
| 7624h |  | 60 | 2 |  | `_OP6EXPM` |  |
| 7660h |  | 2 | 1 |  |  |  |
| 7662h |  | 3 | 1 |  | `_OP6` |  |
| 7665h |  | 3 | 1 |  |  |  |
| 7668h |  | 63 | 2 |  | `_OP6EXPM`, `_OP6` |  |
| 76A7h |  | 25 | 1 |  | `_OP6` | utilisée seulement par du calcul de simult |
| 76C0h |  | 415 | 3 |  | `_OP6`, `_OP2EXPM` |  |
| 785Fh |  | 15 | 2 |  |  |  |
| 786Eh |  | 13 | 1 |  |  | utilisée seulement par du calcul de simult |
| 787Bh |  | 3 | 1 |  |  |  |
| 787Eh |  | 191 | 1 |  | `_OP6`, `_OP6EXPM` |  |
| 793Dh |  | 74 | 2 |  | `_OP6EXPM`, `_OP6` |  |
| 7987h |  | 29 | 1 |  | `_OP6EXPM` | utilisée seulement par du calcul de unitV |
| 79A6h |  | 7 | 1 |  | `_OP6` |  |
| 79ADh |  | 60 | 1 |  |  |  |
| 79E9h |  | 18 | 1 |  | `_OP6` |  |
| 79FBh |  | 34 | 1 |  | `_OP6` |  |
| 7A1Dh |  | 60 | 4 |  | `_OP6` |  |
| 7A59h |  | 19 | 1 |  | `_OP6EXPM` | utilisée seulement par du calcul de ►Cyl |
| 7A6Ch |  | 6 | 1 |  |  |  |
| 7A72h |  | 39 | 1 |  | `_OP6EXPM` |  |
| 7A99h |  | 9 | 1 |  |  |  |
| 7AA2h |  | 3 | 1 |  |  |  |
| 7AA5h |  | 12 | 1 |  |  |  |
| 7AB1h |  | 6 | 3 |  |  |  |
| 7AB7h |  | 49 | 1 |  |  |  |
| 7AE8h |  | 5 | 2 |  |  |  |
| 7AEDh |  | 30 | 2 |  |  |  |
| 7B0Bh |  | 12 | 2 |  | `_OP6` |  |
| 7B17h |  | 68 | 1 |  | `_OP6` | utilisée seulement par du calcul de aug |
| 7B5Bh |  | 9 | 2 |  |  |  |
| 7B64h |  | 7 | 2 |  |  |  |
| 7B6Bh |  | 16 | 3 |  |  |  |
| 7B7Bh |  | 3 | 4 |  |  |  |
| 7B7Eh |  | 2 | 4 |  |  |  |
| 7B80h |  | 141 | 2 |  | `_OP6`, `_OP1` |  |
| 7C0Dh |  | 22 | 1 |  | `_OP6` |  |
| 7C23h |  | 220 | 1 |  | `_OP6`, `_OP2EXPM`, `_OP6EXPM` |  |
| 7CFFh |  | 209 | 2 |  | `_OP6`, `_OP6EXPM`, `_OP6EXPL` |  |
| 7DD0h |  | 220 | 1 |  | `_OP6` | applique e^, sin ou cos (jeton dans A) à OP1 |
| 7EACh |  | 3 | 2 |  |  |  |
| 7EAFh |  | 29 | 1 |  |  |  |
| 7ECCh |  | 3 | 4 |  |  |  |
| 7ECFh |  | 9 | 1 |  |  |  |
| 7ED8h |  | 251 | 1 |  | `_OP3` |  |
| 7FD3h |  | 34 | 2 |  |  |  |
| 7FF5h |  | 10 | 0 |  |  | reprise après une erreur, filet posé en 02:7F11 |
