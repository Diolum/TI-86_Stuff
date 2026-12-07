# Routines de la page 03h

[Sommaire](../README.md) | [Index](../18_index_des_routines.md)

Exécution des commandes et des programmes : deux grandes tables de sauts, rappel des variables.

434 routines. Une routine commence à toute adresse visée par un appel, un relais, une entrée système ou une table. Colonnes : taille en octets, nombre d'appelants, puis ce que la routine touche directement (ports, cases de RAM nommées, autres pages).

| Adresse | Nom | Taille | Appelants | Entrée système | Touche | Note |
|---|---|---|---|---|---|---|
| 409Eh |  | 4 | 0 |  |  | exécute la commande AsmComp |
| 40A2h |  | 31 | 0 |  |  | exécute la commande Asm |
| 40C1h |  | 14 | 0 |  |  | exécute la commande RK ; RK : méthode de Runge-Kutta pour les équations différentielles |
| 40CFh |  | 14 | 0 |  |  | exécute la commande Euler ; Euler : méthode d'Euler pour les équations différentielles |
| 40DDh |  | 29 | 0 |  |  | exécute la commande FldOff ; FldOff : aucun champ |
| 40FAh |  | 4 | 0 |  |  | exécute la commande DirFld ; DirFld : champ de directions |
| 40FEh |  | 4 | 0 |  |  | exécute la commande SlpFld ; SlpFld : champ de pentes |
| 4102h |  | 9 | 0 |  |  | exécute la commande LCust |
| 410Bh |  | 9 | 0 |  |  | exécute la commande StReg |
| 4114h |  | 4 | 0 |  |  | exécute la commande ClrLsts |
| 4118h |  | 12 | 0 |  |  | exécute la commande IAsk |
| 4124h |  | 9 | 0 |  |  | exécute la commande IAuto |
| 412Dh |  | 89 | 0 |  |  | exécute la commande Form |
| 4186h |  | 18 | 0 |  |  | exécute la commande ClrEnt |
| 4198h |  | 20 | 0 |  |  | exécute la commande DelVar |
| 41ACh |  | 4 | 0 |  |  | exécute la commande Horiz |
| 41B0h |  | 5 | 0 |  |  | exécute la commande Text |
| 41B5h |  | 4 | 0 |  |  | exécute la commande GrStl |
| 41B9h |  | 20 | 0 |  |  | exécute la commande ClTbl |
| 41CDh |  | 80 | 4 |  |  |  |
| 421Dh |  | 122 | 5 |  |  | fonction 00h de la page 03h : avance jusqu'à la fin de l'instruction en sautant les données écrites en clair |
| 4297h |  | 47 | 0 |  |  | exécute la commande If |
| 42C6h |  | 13 | 0 |  |  | exécute la commande While |
| 42D3h |  | 13 | 0 |  |  | exécute la commande Repeat |
| 42E0h |  | 22 | 0 |  |  | exécute la commande For |
| 42F6h |  | 8 | 18 |  |  |  |
| 42FEh |  | 2 | 0 |  |  | exécute la commande End |
| 4300h |  | 26 | 0 |  | `_OP3` |  |
| 431Ah |  | 4 | 0 |  |  | exécute la commande Else |
| 431Eh |  | 9 | 1 |  |  | exécute la commande Return |
| 4327h |  | 7 | 17 |  |  | range A et HL, trois octets, en CE1Bh |
| 432Eh |  | 24 | 0 |  |  | exécute la commande Stop |
| 4346h |  | 4 | 9 |  |  | attend la fin de l'instruction, éventuellement après une parenthèse fermante ; sinon SYNTAX |
| 434Ah |  | 3 | 3 |  |  |  |
| 434Dh |  | 14 | 2 |  |  |  |
| 435Bh |  | 3 | 0 |  |  | exécute la commande IS> |
| 435Eh |  | 121 | 0 |  |  | exécute la commande DS< |
| 43D7h |  | 104 | 0 |  | `_OP1EXPL` | exécute la commande Eq►St |
| 443Fh |  | 3 | 3 |  |  |  |
| 4442h |  | 12 | 4 |  |  |  |
| 444Eh |  | 3 | 0 |  |  | lève l'erreur 10 « DATA TYPE » |
| 4451h |  | 112 | 0 |  | `_OP1EXPL` | exécute la commande St►Eq |
| 44C1h |  | 17 | 0 |  |  | exécute la commande Solver |
| 44D2h |  | 12 | 0 |  |  | exécute la commande ShwSt |
| 44DEh |  | 7 | 0 |  |  | exécute la commande SinR |
| 44E5h |  | 7 | 0 |  |  | exécute la commande LgstR |
| 44ECh |  | 5 | 0 |  |  | exécute la commande TwoVar |
| 44F1h |  | 5 | 0 |  |  | exécute la commande LinR |
| 44F6h |  | 5 | 0 |  |  | exécute la commande ExpR |
| 44FBh |  | 5 | 0 |  |  | exécute la commande LnR |
| 4500h |  | 5 | 0 |  |  | exécute la commande PwrR |
| 4505h |  | 5 | 0 |  |  | exécute la commande P2Reg |
| 450Ah |  | 5 | 0 |  |  | exécute la commande P3Reg |
| 450Fh |  | 68 | 0 |  | `_OP3` | exécute la commande P4Reg |
| 4553h |  | 30 | 0 |  |  |  |
| 4571h |  | 100 | 1 |  | `_OP1` |  |
| 45D5h |  | 30 | 0 |  |  | exécute la commande OneVar |
| 45F3h |  | 11 | 5 |  |  |  |
| 45FEh |  | 44 | 3 |  |  |  |
| 462Ah |  | 40 | 2 |  |  |  |
| 4652h |  | 59 | 0 |  |  | exécute la commande Hist |
| 468Dh |  | 7 | 0 |  |  | exécute la commande Box |
| 4694h |  | 7 | 0 |  |  | exécute la commande MBox |
| 469Bh |  | 7 | 0 |  |  | exécute la commande xyline |
| 46A2h |  | 7 | 0 |  |  | exécute la commande Scatter |
| 46A9h |  | 7 | 0 |  |  | exécute la commande Sortx |
| 46B0h |  | 20 | 0 |  |  | exécute la commande Sorty |
| 46C4h |  | 87 | 0 |  |  | exécute la commande LU |
| 471Bh |  | 9 | 0 |  |  | exécute la commande InpSt |
| 4724h |  | 139 | 0 |  | `_OP1` | exécute la commande Input |
| 47AFh |  | 64 | 2 |  |  |  |
| 47EFh |  | 26 | 2 |  |  |  |
| 4809h |  | 23 | 1 |  |  |  |
| 4820h |  | 64 | 0 |  | `_OP1`, `_OP1EXPL` | exécute la commande Prompt |
| 4860h |  | 48 | 0 |  |  | exécute la commande Disp |
| 4890h |  | 131 | 0 |  | `_curRow` | exécute la commande DispT |
| 4913h |  | 18 | 0 |  | `_curRow` | reprise après une erreur, filets posés en 03:489D, 03:48D5 |
| 4925h |  | 31 | 4 |  |  |  |
| 4944h |  | 3 | 0 |  |  | exécute la commande Then |
| 4947h |  | 32 | 0 |  |  | exécute la commande Pause |
| 4967h |  | 7 | 0 |  |  | exécute la commande ClLCD |
| 496Eh |  | 13 | 0 |  |  | exécute la commande Lbl |
| 497Bh |  | 139 | 0 |  |  | exécute la commande Goto |
| 4A06h |  | 9 | 0 |  |  | exécute la commande DispG |
| 4A0Fh |  | 66 | 0 |  |  | exécute la commande Outpt |
| 4A51h |  | 14 | 0 |  |  |  |
| 4A5Fh |  | 5 | 0 |  |  | exécute la commande Send |
| 4AA0h |  | 6 | 0 |  |  | exécute la commande StPic |
| 4AA6h |  | 5 | 0 |  |  | exécute la commande RcPic |
| 4AABh |  | 5 | 0 |  |  | exécute la commande StGDB |
| 4AB0h |  | 5 | 0 |  |  | exécute la commande RcGDB |
| 4AB5h |  | 7 | 0 |  |  | exécute la commande ClDrw |
| 4ABCh |  | 12 | 1 |  |  |  |
| 4AC8h |  | 10 | 0 |  |  | reprise après une erreur, filets posés en 03:4AD2, 03:4ADB |
| 4AD2h |  | 9 | 0 |  |  | exécute la commande ZIn |
| 4ADBh |  | 21 | 0 |  |  | exécute la commande ZOut |
| 4AF0h |  | 8 | 0 |  |  | exécute la commande ZInt |
| 4AF8h |  | 8 | 0 |  |  | exécute la commande ZData |
| 4B00h |  | 18 | 0 |  |  | exécute la commande ZStd |
| 4B12h |  | 5 | 0 |  |  | exécute la commande ZTrig |
| 4B17h |  | 5 | 0 |  |  | exécute la commande ZFit |
| 4B1Ch |  | 5 | 0 |  |  | exécute la commande ZSqr |
| 4B21h |  | 5 | 0 |  |  | exécute la commande ZPrev |
| 4B26h |  | 5 | 0 |  |  | exécute la commande ZDecm |
| 4B2Bh |  | 5 | 0 |  |  | exécute la commande ZRcl |
| 4B30h |  | 9 | 0 |  |  | exécute la commande PlOn |
| 4B39h |  | 9 | 1 |  |  |  |
| 4B42h |  | 14 | 2 |  |  |  |
| 4B50h |  | 11 | 0 |  |  | exécute la commande PlOff |
| 4B5Bh |  | 13 | 0 |  |  | exécute la commande FnOn |
| 4B68h |  | 11 | 0 |  |  | exécute la commande FnOff |
| 4B73h |  | 37 | 0 |  |  | exécute la commande Fill |
| 4B98h |  | 4 | 0 |  |  | exécute la commande PtOn |
| 4B9Ch |  | 4 | 0 |  |  | exécute la commande PtOff |
| 4BA0h |  | 2 | 0 |  |  | exécute la commande PtChg |
| 4BA2h |  | 10 | 1 |  |  |  |
| 4BACh |  | 6 | 1 |  |  | empile B puis C sur la pile des opérateurs ; avec C = 01h |
| 4BB2h |  | 4 | 0 |  |  | exécute la commande Line |
| 4BB6h |  | 4 | 0 |  |  | exécute la commande Circl |
| 4BBAh |  | 10 | 0 |  |  | exécute la commande Vert |
| 4BC4h |  | 4 | 0 |  |  | exécute la commande PxOn |
| 4BC8h |  | 4 | 0 |  |  | exécute la commande PxOff |
| 4BCCh |  | 4 | 0 |  |  | exécute la commande PxChg |
| 4BD0h |  | 2 | 0 |  |  | exécute la commande TanLn |
| 4BD2h |  | 19 | 1 |  |  |  |
| 4BE5h |  | 24 | 0 |  |  | exécute la commande Shade |
| 4BFDh |  | 43 | 0 |  |  | exécute la commande DrEqu |
| 4C29h |  | 15 | 0 |  |  | exécute la commande DrawF |
| 4C38h |  | 10 | 1 |  |  |  |
| 4C42h |  | 1 | 0 |  |  |  |
| 4C43h |  | 16 | 0 |  |  | exécute la commande DrInv |
| 4C53h |  | 31 | 0 |  |  | exécute la commande Axes |
| 4C72h |  | 1 | 1 |  |  | utilisée seulement par la commande Axes |
| 4C73h |  | 14 | 1 |  |  |  |
| 4C81h |  | 83 | 3 |  | `_OP1EXPL`, `_OP1`, `_OP1EXPM`, `_OP1M` |  |
| 4CD4h |  | 94 | 0 |  |  | exécute la commande SetLEdit |
| 4D32h |  | 42 | 0 |  |  | exécute la commande Select |
| 4D5Ch |  | 3 | 4 |  |  |  |
| 4D5Fh |  | 34 | 1 |  |  |  |
| 4D81h |  | 82 | 1 |  |  |  |
| 4DD3h |  | 5 | 0 |  |  | exécute la commande Plot2 |
| 4DD8h |  | 5 | 0 |  |  | exécute la commande Plot3 |
| 4DDDh |  | 9 | 0 |  |  | exécute la commande Plot1 |
| 4DE6h |  | 144 | 0 |  |  | exécute la commande Trace |
| 4E76h |  | 151 | 1 |  |  | EXPLR : trace une seule solution depuis le point du curseur |
| 4F0Dh |  | 23 | 2 |  |  | fin de EXPLR : rend tMin et les valeurs des axes |
| 4F24h |  | 4 | 2 |  |  |  |
| 4F28h |  | 20 | 2 |  |  |  |
| 4F3Ch |  | 260 | 0 |  |  | reprise après une erreur, filet posé en 03:4E9A |
| 5040h |  | 5 | 0 |  |  | reprise après une erreur, filet posé en 03:4F73 |
| 5093h |  | 11 | 0 |  |  |  |
| 509Eh |  | 20 | 0 |  |  |  |
| 50B2h |  | 47 | 0 |  |  |  |
| 50E1h |  | 64 | 0 |  |  |  |
| 5121h |  | 19 | 3 |  |  |  |
| 5134h |  | 5 | 0 |  |  |  |
| 5139h |  | 8 | 1 |  |  |  |
| 5141h |  | 4 | 0 |  |  |  |
| 5145h |  | 8 | 1 |  |  |  |
| 514Dh |  | 5 | 0 |  |  |  |
| 5152h |  | 8 | 1 |  |  |  |
| 515Ah |  | 5 | 0 |  |  |  |
| 515Fh |  | 8 | 1 |  |  |  |
| 5167h |  | 5 | 0 |  |  |  |
| 516Ch |  | 8 | 1 |  |  |  |
| 5174h |  | 59 | 3 |  |  |  |
| 51AFh |  | 20 | 0 |  |  |  |
| 51C3h |  | 13 | 2 |  |  |  |
| 51D0h |  | 11 | 0 |  |  |  |
| 51DBh |  | 4 | 0 |  |  |  |
| 51DFh |  | 4 | 0 |  |  |  |
| 51E3h |  | 4 | 0 |  |  |  |
| 51E7h |  | 4 | 0 |  |  |  |
| 51EBh |  | 4 | 0 |  |  |  |
| 51EFh |  | 4 | 0 |  |  |  |
| 51F3h |  | 4 | 0 |  |  |  |
| 51F7h |  | 6 | 0 |  |  |  |
| 51FDh |  | 3 | 0 |  |  |  |
| 5200h |  | 5 | 0 |  |  |  |
| 5205h |  | 3 | 0 |  |  |  |
| 5208h |  | 8 | 0 |  |  |  |
| 5210h |  | 4 | 0 |  |  |  |
| 5214h |  | 4 | 0 |  |  |  |
| 5218h |  | 4 | 0 |  |  |  |
| 521Ch |  | 10 | 0 |  |  |  |
| 5226h |  | 18 | 0 |  |  |  |
| 5238h |  | 16 | 0 |  |  | Fix, arguments évalués : un entier de 0 à 11, rangé en D148h |
| 5248h |  | 5 | 1 |  |  |  |
| 524Dh |  | 38 | 4 |  | `_OP1`, `_OP1EXT`, `_OP1M`, `_OP1EXPM` |  |
| 5273h |  | 16 | 0 |  |  |  |
| 5283h |  | 17 | 0 |  |  |  |
| 5294h |  | 15 | 0 |  |  |  |
| 52A3h |  | 15 | 0 |  |  |  |
| 52B2h |  | 33 | 0 |  |  |  |
| 52D3h |  | 238 | 1 |  | `_OP1EXT`, `_OP6` | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 53C1h |  | 6 | 0 |  |  | reprise après une erreur, filet posé en 03:52F3 |
| 53C7h |  | 9 | 4 |  |  |  |
| 53D0h |  | 9 | 10 |  |  |  |
| 53D9h |  | 7 | 10 |  | `_ABS_DEST_ADDR` | rend dans A et HL les trois octets rangés en _ABS_DEST_ADDR (C395h) |
| 53E0h |  | 27 | 2 |  |  |  |
| 540Ch |  | 72 | 0 |  | `_OP1` | exécute la commande Get |
| 5454h |  | 14 | 0 |  |  | reprise après une erreur, filet posé en 03:5445 |
| 5462h |  | 126 | 0 |  | `_OP1` | reprise après une erreur, filet posé en 03:5454 |
| 54E0h |  | 37 | 2 |  | `_OP2EXT` |  |
| 5505h |  | 37 | 2 |  |  |  |
| 552Ah |  | 43 | 2 |  | `_OP1EXT` |  |
| 5555h |  | 7 | 3 |  |  | rend dans A et HL les trois octets rangés en C820h |
| 555Ch |  | 7 | 3 |  |  |  |
| 56DCh |  | 79 | 2 |  |  |  |
| 572Bh |  | 3 | 3 |  |  |  |
| 572Eh |  | 14 | 1 |  |  |  |
| 573Ch |  | 14 | 1 |  |  |  |
| 574Ah |  | 12 | 4 |  |  |  |
| 5756h |  | 6 | 1 |  |  |  |
| 575Ch |  | 32 | 1 |  |  |  |
| 577Ch |  | 16 | 1 |  |  |  |
| 578Ch |  | 27 | 0 |  |  | reprise après une erreur, filet posé en 03:5769 |
| 57A7h |  | 33 | 1 |  |  |  |
| 57C8h |  | 25 | 0 |  |  | reprise après une erreur, filet posé en 03:57AA |
| 57E1h |  | 14 | 2 |  |  |  |
| 57EFh |  | 4 | 5 |  |  |  |
| 57F3h |  | 21 | 3 |  |  |  |
| 5808h |  | 12 | 1 |  |  |  |
| 5814h |  | 3 | 7 |  |  |  |
| 5817h |  | 12 | 2 |  |  |  |
| 5823h |  | 3 | 1 |  |  |  |
| 5826h |  | 15 | 1 |  |  |  |
| 5835h |  | 254 | 1 |  |  |  |
| 5933h |  | 92 | 0 |  |  | lève l'erreur 7 « SYNTAX » |
| 598Fh |  | 32 | 1 |  |  |  |
| 59AFh |  | 6 | 1 |  |  | fonction 13h de la page 03h : relève les variables de l'équation nommée dans OP1 (écran « eqn: » du solveur), par la fonction 14h |
| 59B5h |  | 3 | 4 |  |  |  |
| 59B8h |  | 57 | 3 |  | `_OP1EXPM` |  |
| 59F1h |  | 14 | 6 |  |  |  |
| 59FFh |  | 20 | 4 |  |  | lance le programme nommé dans OP1 : UNDEFINED s'il manque, conversion en jetons si besoin |
| 5A13h |  | 26 | 1 |  |  |  |
| 5A2Dh |  | 46 | 2 |  | `_OP1EXPL` |  |
| 5A5Bh |  | 12 | 3 |  |  |  |
| 5A67h |  | 7 | 3 |  |  |  |
| 5A6Eh |  | 84 | 31 |  | `_OP2M` | range B:DE comme position courante (CE1Bh, CE1Ch) |
| 5AC2h |  | 72 | 1 |  |  |  |
| 5B0Ah |  | 10 | 23 |  |  |  |
| 5B14h |  | 275 | 3 |  | `_OP1EXPM`, `_OP1M`, `_OP2`, `_OP1` | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 5C27h |  | 13 | 3 |  | `_OP2M` |  |
| 5C34h |  | 2 | 1 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 5C36h |  | 38 | 1 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 5C5Ch |  | 6 | 1 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 5C62h |  | 430 | 1 |  | `_OP1EXPM`, `_OP1`, `_OP1M`, `_OP1EXPL` | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 5E10h |  | 1 | 4 |  |  |  |
| 5E11h |  | 10 | 8 |  |  |  |
| 5E1Bh |  | 11 | 7 |  |  |  |
| 5E26h |  | 5 | 3 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 5E2Bh |  | 647 | 11 |  | `_OP1`, `_OP1M`, `_OP1EXPL` | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 60B2h |  | 50 | 2 |  |  | cherche le nom de OP1 dans la table des 32 résultats statistiques (60E4h) et lit la case correspondante |
| 6174h |  | 14 | 2 |  |  |  |
| 6182h |  | 3 | 2 |  |  |  |
| 6185h |  | 14 | 2 |  | `_OP4` | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 6193h |  | 42 | 2 |  | `_OP1EXPL` |  |
| 61C8h |  | 5 | 4 |  |  |  |
| 61CDh |  | 47 | 1 |  |  | adresse de la variable intégrée de numéro A, par la table 61FCh |
| 6250h |  | 21 | 1 |  | `_OP4EXPM`, `_OP4EXPL` | range OP1 dans la variable intégrée de numéro A |
| 6265h |  | 31 | 1 |  | `_OP1` |  |
| 6284h |  | 6 | 4 |  |  |  |
| 628Ah |  | 12 | 1 |  |  |  |
| 6296h |  | 23 | 2 |  | `_OP1` |  |
| 62ADh |  | 6 | 1 |  |  |  |
| 62B3h |  | 6 | 1 |  |  | retrouve la variable θ et garde ses adresses |
| 62B9h |  | 6 | 1 |  |  | retrouve la variable r et garde ses adresses |
| 62BFh |  | 6 | 1 |  |  | retrouve la variable y et garde ses adresses |
| 62C5h |  | 6 | 1 |  |  | retrouve la variable t et garde ses adresses |
| 62CBh |  | 4 | 1 |  |  | retrouve la variable x et garde ses adresses |
| 62CFh |  | 11 | 9 |  | `_OP1` |  |
| 62DAh |  | 4 | 1 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 62DEh |  | 24 | 1 |  | `_OP1` |  |
| 62F6h |  | 60 | 1 |  | `_OP4EXPM`, `_OP1`, `_OP4EXPL` |  |
| 6338h |  | 100 | 1 |  | `_OP4EXPL` | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 639Ch |  | 2 | 1 |  |  |  |
| 639Eh |  | 431 | 1 |  | `_OP1EXPM`, `_OP2EXPM`, `_OP1M`, `_OP4`, `_OP1` | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 654Dh |  | 5 | 0 |  |  | appelle la création d'une variable de type 08h (constante réelle) |
| 6552h |  | 64 | 0 |  |  | appelle la création d'une variable de type 00h (réel) |
| 6592h |  | 5 | 0 |  |  | appelle la création d'une variable de type 09h (constante complexe) |
| 6597h |  | 23 | 0 |  |  | appelle la création d'une variable de type 01h (complexe) |
| 65AEh |  | 82 | 0 |  | `_OP1`, `_OP4`, `_OP1EXPL` | appelle la création d'une variable de type 02h (vecteur réel) |
| 6600h |  | 6 | 0 |  |  | appelle la création d'une variable de type 03h (vecteur complexe) |
| 6606h |  | 5 | 0 |  |  | appelle la création d'une variable de type 04h (liste réelle) |
| 660Bh |  | 5 | 0 |  |  | appelle la création d'une variable de type 05h (liste complexe) |
| 6610h |  | 5 | 0 |  |  | appelle la création d'une variable de type 06h (matrice réelle) |
| 6615h |  | 5 | 0 |  |  | appelle la création d'une variable de type 07h (matrice complexe) |
| 661Ah |  | 20 | 0 |  | `_OP1M` | appelle la création d'une variable de type 0Ah (équation) |
| 662Eh |  | 5 | 0 |  |  | appelle la création d'une variable de type 0Ch (chaîne) |
| 664Dh |  | 22 | 7 |  |  | erreur DATA TYPE pour les types 08h, 09h et 0Dh à 12h (AND 1Fh) |
| 6663h |  | 4 | 2 |  |  |  |
| 6667h |  | 157 | 3 |  | `_OP1M`, `_OP1EXPL` |  |
| 6704h |  | 36 | 2 |  | `_OP1EXPM`, `_OP1EXPL` | crée l'équation partenaire xt ou yt de même numéro |
| 6728h |  | 59 | 1 |  |  | valeur de départ d'une solution ; pendant EXPLR, coordonnée du point choisi |
| 6763h |  | 12 | 1 |  |  |  |
| 676Fh |  | 9 | 1 |  |  |  |
| 6778h |  | 5 | 1 |  |  |  |
| 677Dh |  | 5 | 1 |  |  |  |
| 6782h | `_RCLY` | 5 | 2 |  |  |  |
| 6787h | `_RCLX` | 3 | 3 |  |  |  |
| 678Ah |  | 4 | 2 |  |  |  |
| 678Eh |  | 37 | 3 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 67B3h |  | 20 | 1 |  |  |  |
| 67C7h |  | 2 | 5 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 67C9h |  | 202 | 2 |  | `_OP1`, `_OP1EXPL` | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 6893h |  | 202 | 1 |  |  |  |
| 695Dh |  | 103 | 1 |  |  | retour à la boucle après un jeton |
| 69C4h |  | 9 | 1 |  |  | utilisée seulement par la commande ClrLsts |
| 69CDh |  | 8 | 1 |  |  |  |
| 69E3h |  | 29 | 4 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 6A00h |  | 18 | 3 |  |  | empile un jeton en attente sur la seconde pile ; empile une fonction placée avant son argument |
| 6A12h |  | 6 | 6 |  |  | multiplication sous-entendue : fait passer l'opérateur 70h si une valeur est présente |
| 6A18h |  | 45 | 4 |  |  | opérateur : compare son niveau (quartet haut du code) au sommet de la pile des opérateurs, puis l'empile ou exécute le sommet |
| 6A45h |  | 29 | 4 |  |  |  |
| 6A62h |  | 351 | 2 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 6BC1h |  | 25 | 1 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 6BDAh |  | 136 | 4 |  |  | exécute le jeton A retiré de la pile des opérateurs, avec le nombre d'arguments de CE21h |
| 6C62h |  | 112 | 1 |  |  |  |
| 6CD2h |  | 25 | 5 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 6CEBh |  | 22 | 1 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 6D01h |  | 44 | 2 |  | `_OP1M` | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 6D2Dh |  | 431 | 1 |  | `_OP2EXPL`, `_OP2EXPM`, `_OP1EXT`, `_OP1` | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 6EDCh |  | 9 | 2 |  |  |  |
| 6EE5h |  | 8 | 2 |  | `_OP2EXPL` |  |
| 6EEDh |  | 704 | 1 |  | `_OP1`, `_OP4`, `_OP2EXPL` | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 71ADh |  | 29 | 3 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 71CAh |  | 8 | 5 |  | `_OP2EXPL` | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 71D2h |  | 21 | 4 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 71E7h |  | 31 | 3 |  |  |  |
| 7206h |  | 182 | 1 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 72BCh |  | 40 | 1 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 72E4h |  | 218 | 2 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 73BEh |  | 7 | 2 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 73C5h |  | 331 | 1 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 7524h |  | 19 | 0 |  |  | conversion ►Pol (jeton 02h), par la table 7510h |
| 7537h |  | 7 | 0 |  |  | conversion ►Cyl (jeton 03h), par la table 7510h |
| 753Eh |  | 43 | 0 |  |  | conversion ►Sph (jeton 04h), par la table 7510h |
| 7569h |  | 32 | 0 |  |  | conversion ►Rec (jeton 01h), par la table 7510h |
| 7589h |  | 7 | 0 |  |  | conversion ►DMS (jeton 05h), par la table 7510h |
| 7590h |  | 14 | 0 |  |  | conversion ►Frac (jeton 0Ah), par la table 7510h |
| 759Eh |  | 4 | 0 |  |  | conversion ►Bin (jeton 06h), par la table 7510h |
| 75A2h |  | 4 | 0 |  |  | conversion ►Hex (jeton 07h), par la table 7510h |
| 75A6h |  | 4 | 0 |  |  | conversion ►Oct (jeton 08h), par la table 7510h |
| 75AAh |  | 23 | 0 |  |  | conversion ►Dec (jeton 09h), par la table 7510h |
| 75C1h |  | 20 | 8 |  |  |  |
| 75D5h |  | 17 | 3 |  |  |  |
| 75E6h |  | 3 | 7 |  |  | avance et lit le jeton ; ARGUMENT s'il termine l'instruction |
| 75E9h |  | 7 | 2 |  |  |  |
| 75F0h |  | 3 | 2 |  |  |  |
| 75F3h |  | 11 | 7 |  |  | Z sur une virgule ; ARGUMENT en fin d'instruction, SYNTAX sur un autre jeton |
| 75FEh |  | 6 | 5 |  |  | met de côté l'argument suivant, dernier ou non, dans une équation temporaire |
| 7604h |  | 3 | 7 |  |  | met de côté l'argument suivant, qui ne doit pas être le dernier, dans une équation temporaire |
| 7607h |  | 15 | 2 |  |  | fonction 01h de la page 03h : argument délimité par 782Ch : lecture replacée sur le jeton d'arrêt, puis fonction 02h |
| 7616h |  | 10 | 0 |  |  | fonction 02h de la page 03h : retenue : ARGUMENT (A = 0) ou SYNTAX ; argument vide : SYNTAX ; sinon fonction 03h |
| 7620h |  | 85 | 7 |  |  | fonction 03h de la page 03h : recopie HL octets du programme dans une équation temporaire, après le nom du programme (CE0Fh) ; nom dans OP1 |
| 7675h |  | 70 | 7 |  |  | fonction 04h de la page 03h : mesure l'expression qui suit jusqu'à la fin de l'instruction : longueur dans HL, Z si vide |
| 76BBh |  | 1 | 2 |  |  | saute à la routine HL avec A = (CE21h) |
| 76BCh |  | 3 | 14 |  |  |  |
| 76BFh |  | 11 | 39 |  |  | avance d'un octet dans le programme et lit le jeton |
| 76CAh |  | 24 | 3 |  |  | lit le jeton à la position courante ; rend 0 après la fin du programme |
| 76E2h |  | 8 | 22 |  |  | fonction 06h de la page 03h : lit le jeton qui suit sans déplacer la position (adresse dans B:DE) |
| 76EAh |  | 6 | 10 |  |  | rend dans A le sommet de la pile des opérateurs, sans le retirer |
| 76F0h |  | 6 | 5 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 76F6h |  | 18 | 6 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 7708h |  | 8 | 6 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 7710h |  | 40 | 3 |  |  | fonction 07h de la page 03h : lit un nom de variable en argument : nom en clair, xStat, yStat, fStat ou FldPic |
| 7738h |  | 3 | 7 |  |  |  |
| 773Bh |  | 30 | 4 |  |  |  |
| 7759h |  | 6 | 1 |  |  | fonction 08h de la page 03h : met dans OP1 le nom de variable écrit en clair (jetons 32h à 3Dh), puis teste la fin d'instruction |
| 775Fh |  | 36 | 10 |  |  |  |
| 7783h |  | 3 | 46 |  |  | lit le jeton suivant sans avancer ; Z sur :, fin de ligne ou fin du programme |
| 7786h |  | 3 | 2 |  |  |  |
| 7789h |  | 5 | 1 |  |  | teste la fin d'instruction (00h ou 6Fh) |
| 778Eh |  | 14 | 2 |  |  |  |
| 779Ch |  | 10 | 3 |  | `_OP1` |  |
| 77A6h |  | 27 | 1 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 77C1h |  | 11 | 2 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 77CCh |  | 21 | 4 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 77E1h |  | 25 | 1 |  | `_OP3`, `_OP1M` | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 77FAh |  | 46 | 2 |  | `_OP2M` | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 7828h |  | 4 | 4 |  |  | fonction 09h de la page 03h : cherche la fin de l'expression (fin d'instruction ou parenthèse fermante de trop) sans bouger |
| 782Ch |  | 246 | 6 |  |  | fonction 12h de la page 03h : cherche la fin de l'argument (virgule, ∠, parenthèse fermante de trop, fin d'instruction) sans bouger |
| 7922h |  | 8 | 2 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 792Ah |  | 310 | 1 |  | `_OP6`, `_OP6EXPM` | fonction 14h de la page 03h : parcourt l'équation : crée les variables absentes, marque les autres (bit 7), suit les équations citées (bit 6) |
| 7A60h |  | 10 | 1 |  |  | solveur : crée comme réel une variable absente de l'équation |
| 7A6Ah |  | 13 | 2 |  | `_OP1EXPL` |  |
| 7A77h |  | 57 | 2 |  | `_OP1EXPL` |  |
| 7AB0h |  | 8 | 2 |  |  | contrôle des noms dans une équation : QIn refusé (INVALID), solution hors des axes du champ (FLD-ORDER) |
| 7AB8h |  | 91 | 1 |  | `_OP1EXPM` |  |
| 7B13h |  | 13 | 1 |  | `_OP1EXPM` | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 7B20h |  | 21 | 2 |  |  |  |
| 7B35h |  | 53 | 1 |  | `_OP3` | solveur : descend au bas de la table des symboles l'entrée de la variable (HL) |
| 7B6Ah |  | 13 | 2 |  | `_OP1EXPM`, `_OP1M` |  |
| 7B77h |  | 6 | 8 |  |  |  |
| 7B7Dh |  | 26 | 4 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 7B97h |  | 25 | 2 |  | `_OP6` | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 7BB0h |  | 7 | 18 |  |  | charge la position courante dans le programme (CE1Bh, CE1Ch) |
| 7BB7h |  | 7 | 4 |  |  | rend dans A et HL les trois octets rangés en CE18h |
| 7BBEh |  | 6 | 2 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 7BC4h |  | 34 | 4 |  |  | détache et supprime l'équation attachée à une variable |
| 7BE6h |  | 61 | 1 |  | `_OP1M`, `_OP1` | utilisée seulement par la commande ClrLsts |
| 7C23h |  | 50 | 1 |  | `_OP1` | cherche le premier numéro libre d'équation attachée (tableau CF8Bh) |
| 7C55h |  | 14 | 7 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 7C63h |  | 7 | 3 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 7C6Ah |  | 8 | 1 |  |  |  |
| 7C72h |  | 22 | 3 |  | `_OP1EXPM`, `_OP1M`, `_OP1` |  |
| 7C88h |  | 26 | 2 |  | `_OP1EXPM`, `_OP1M` |  |
| 7CCCh |  | 7 | 1 |  |  | appel d'une fonction numérotée de la page 03h (entrée système 5714h) |
| 7CD3h |  | 40 | 1 |  |  | installe le contexte 03:7CFBh : réponse à `Input` ou `InpSt` pendant un programme |
| 7D08h |  | 80 | 0 |  | `_OP1` | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 7D58h |  | 130 | 0 |  |  | reprise après une erreur, filet posé en 03:7D34 |
| 7DDAh |  | 23 | 0 |  | `_curRow`, `_curCol` | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 7DF1h |  | 4 | 0 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 7DF5h |  | 3 | 0 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 7DF8h |  | 31 | 0 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 7E17h |  | 6 | 0 |  |  | reprise après une erreur, filet posé en 03:7E01 |
| 7E1Dh |  | 9 | 0 |  |  | partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) |
| 7E26h |  | 7 | 1 |  |  |  |
| 7E2Dh |  | 42 | 1 |  |  |  |
| 7E57h |  | 18 | 1 |  |  | fonction 0Ah de la page 03h ; Prompt : copie le nom rangé dans OP1 en C324h et l'écrit suivi de « =? » (texte 7E69h), puis 24B8h |
| 7E6Ch |  | 5 | 1 |  |  | fonction 0Bh de la page 03h ; variante de 7E57h appelée par Prompt après 30E6h |
| 7E71h |  | 7 | 5 |  | `_OP1EXPM` |  |
| 7E78h |  | 8 | 2 |  |  |  |
| 7E80h |  | 6 | 1 |  |  | fonction 0Ch de la page 03h : saisie d'une chaîne (exemple de Texas Instruments) ; attend la réponse à Input (écran 15h) |
| 7E86h |  | 41 | 1 |  |  | fonction 0Dh de la page 03h ; attend la réponse à InpSt (écran 15h) |
| 7EAFh |  | 15 | 1 |  |  | utilisée seulement par la commande ClLCD |
| 7EBEh |  | 27 | 5 |  |  |  |
| 7ED9h |  | 14 | 1 |  |  | fonction 0Eh de la page 03h ; Disp d'une valeur : OP1 écrit comme un résultat (07:47B7h) |
| 7EE7h |  | 29 | 2 |  |  | Pause sans argument : attend ENTER, puis efface C006h et rétablit le numéro d'écran |
| 7F04h |  | 72 | 1 |  |  | fonction 0Fh de la page 03h ; Pause avec une valeur : l'écrit, puis attend ENTER ; les flèches font défiler l'affichage |
| 7F4Ch |  | 14 | 4 |  |  | fonction 10h de la page 03h ; met de côté le numéro d'écran (C1B4h remis à 0, ancien numéro rendu sur la pile) et le motif AAh de l'indicateur d'activité |
| 7F5Ah |  | 141 | 1 |  | `_curRow` | fonction 11h de la page 03h ; Outpt( : colonne 1 à 21 et ligne 1 à D13Eh, sinon erreur DOMAIN ; place le curseur et écrit la valeur |
| 7FE7h |  | 7 | 0 |  | `_curRow` | reprise après une erreur, filet posé en 03:7F80 |
