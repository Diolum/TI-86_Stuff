# Routines de la page 0Ah

[Sommaire](../README.md) | [Index](../18_index_des_routines.md)

Fonctions mathématiques flottantes (sinus, logarithme, puissance...) et mise en forme des nombres.

233 routines. Une routine commence à toute adresse visée par un appel, un relais, une entrée système ou une table. Colonnes : taille en octets, nombre d'appelants, puis ce que la routine touche directement (ports, cases de RAM nommées, autres pages).

| Adresse | Nom | Taille | Appelants | Entrée système | Touche | Note |
|---|---|---|---|---|---|---|
| 4000h |  | 5 | 1 |  |  |  |
| 4005h | `_INTGR` | 21 | 3 |  | `_OP1` |  |
| 401Ah |  | 5 | 3 |  |  |  |
| 401Fh |  | 5 | 3 |  |  |  |
| 4024h |  | 5 | 1 |  |  |  |
| 4029h | `_MINUS1` | 3 | 5 |  |  |  |
| 402Ch | `_FPSUB` | 7 | 4 |  |  |  |
| 4033h | `_FPADD` | 9 | 1 |  |  |  |
| 403Ch |  | 172 | 5 |  | `_OP2M`, `_OP1M`, `_OP1EXPM`, `_OP2`, `_OP1` |  |
| 40E8h |  | 4 | 2 |  |  | multiplie OP1 par π/180 (degrés vers radians) |
| 40ECh |  | 1 | 2 |  |  | multiplie OP1 par 180/π (radians vers degrés) |
| 40EDh |  | 3 | 3 |  |  |  |
| 40F0h |  | 6 | 7 |  |  |  |
| 40F6h |  | 6 | 1 |  |  |  |
| 40FCh |  | 3 | 0 |  |  |  |
| 40FFh |  | 14 | 1 |  |  |  |
| 410Dh | `_TIMESPT5` | 8 | 4 |  |  |  |
| 4115h | `_FPSQUARE` | 1 | 4 |  |  |  |
| 4116h | `_FPMULT` | 26 | 1 |  | `_OP1M`, `_OP2M`, `_OP1EXPM` |  |
| 4130h |  | 214 | 1 |  | `_OP1`, `_OP1M`, `_OP3EXPL` |  |
| 4206h |  | 7 | 1 |  | `_OP5` |  |
| 420Dh |  | 7 | 1 |  | `_OP1` |  |
| 4214h |  | 3 | 1 |  |  |  |
| 4217h |  | 17 | 8 |  | `_OP1M`, `_OP1` |  |
| 4228h |  | 23 | 3 |  | `_OP2M`, `_OP2`, `_OP1` |  |
| 423Fh | `_FRAC` | 8 | 5 |  | `_OP1EXT` |  |
| 4247h |  | 29 | 0 |  | `_OP1EXPL` |  |
| 4264h |  | 14 | 2 |  | `_OP2EXPL`, `_OP2EXPM` |  |
| 4272h |  | 35 | 1 |  | `_OP2EXPM`, `_OP1EXPM`, `_OP2` |  |
| 4295h |  | 6 | 4 |  |  |  |
| 429Bh | `_FPRECIP` | 4 | 5 |  |  |  |
| 429Fh | `_FPDIV` | 200 | 10 |  | `_OP2M`, `_OP1M`, `_OP3`, `_OP3EXPM`, `_OP1EXPL`, `_OP2` |  |
| 4367h |  | 12 | 1 |  |  |  |
| 4373h | `_SQROOT` | 5 | 3 |  |  |  |
| 4378h | `_SQROOTP` | 197 | 1 |  | `_OP1EXPM`, `_OP3EXPM`, `_OP2`, `_OP1`, `_OP1EXPL` |  |
| 443Dh |  | 15 | 1 |  |  |  |
| 444Ch |  | 13 | 1 |  |  |  |
| 4459h | `_RNDGUARD` | 2 | 7 |  |  |  |
| 445Bh |  | 26 | 1 |  | `_OP1EXPM` |  |
| 4475h |  | 112 | 4 |  | `_OP1`, `_OP1EXPM`, `_OP1EXPL` | arrondit OP1 à D décimales |
| 44E5h | `_LNX` | 8 | 4 |  |  |  |
| 44EDh | `_LNXP` | 15 | 1 |  |  |  |
| 44FCh | `_LOGXP` | 4 | 1 |  |  |  |
| 4500h | `_LOGX` | 2 | 2 |  |  |  |
| 4502h |  | 5 | 1 |  |  |  |
| 4507h |  | 322 | 1 |  | `_OP1`, `_OP3`, `_OP1EXPM`, `_OP1EXPL` |  |
| 4649h |  | 3 | 2 |  |  |  |
| 464Ch |  | 23 | 5 |  | `_OP1M` |  |
| 46ECh | `_ETOX` | 10 | 3 |  |  |  |
| 46F6h | `_TENX` | 3 | 1 |  |  |  |
| 46F9h |  | 225 | 2 |  | `_OP1EXPM`, `_OP1EXPL`, `_OP3` |  |
| 47DAh |  | 95 | 2 |  |  |  |
| 4839h |  | 4 | 1 |  |  | sinus et cosinus en radians quel que soit le mode (code 81h), pour SinR |
| 483Dh | `_SIN` | 4 | 2 |  |  |  |
| 4841h | `_COS` | 4 | 1 |  |  |  |
| 4845h | `_TAN` | 324 | 1 |  | `_OP4`, `_OP3M`, `_OP1EXPM`, `_OP1M`, `_OP1`, `_OP3` |  |
| 4989h |  | 413 | 1 |  | `_OP5`, `_OP5EXPM`, `_OP3`, `_OP2EXPM`, `_OP2`, `_OP1` | cœur commun des fonctions trigonométriques et hyperboliques : rotations décimales sur la table 4B26h |
| 4C26h |  | 4 | 1 |  |  |  |
| 4C2Ah | `_TANH` | 4 | 1 |  |  |  |
| 4C2Eh | `_COSH` | 4 | 1 |  |  |  |
| 4C32h | `_SINH` | 31 | 1 |  | `_OP4` |  |
| 4C51h |  | 93 | 0 |  |  |  |
| 4CAEh |  | 17 | 2 |  | `_OP1EXPM` |  |
| 4CBFh |  | 14 | 2 |  | `_OP5EXPM`, `_OP2`, `_OP3` |  |
| 4CCDh |  | 11 | 1 |  |  | sin⁻¹ et cos⁻¹ réels : racine de (1+x)(1-x), puis arc tangente à deux arguments ; avec A = 01h, B = 20h |
| 4CD8h |  | 6 | 1 |  |  |  |
| 4CDEh |  | 5 | 1 |  |  |  |
| 4CE3h | `_ACOS` | 8 | 1 |  |  |  |
| 4CEBh | `_ACOSP` | 13 | 1 |  |  |  |
| 4CF8h | `_ATAN` | 8 | 1 |  |  |  |
| 4D00h | `_ASIN` | 98 | 1 |  | `_OP4EXT` |  |
| 4D62h |  | 1 | 2 |  |  | arc tangente de OP1 sur OP2 : signes et plus grand notés dans D, pseudo-division, quadrant |
| 4D63h |  | 95 | 1 |  | `_OP2EXPM`, `_OP1EXPM` |  |
| 4DC2h |  | 359 | 2 |  | `_OP2EXPM`, `_OP5`, `_OP3`, `_OP3EXPL`, `_OP5EXPM` |  |
| 4F29h | `_ATANH` | 62 | 1 |  | `_OP1M` |  |
| 4F67h |  | 18 | 2 |  |  |  |
| 4F79h | `_ASINH` | 14 | 1 |  | `_OP1EXPM` |  |
| 4F87h | `_ACOSH` | 97 | 1 |  |  |  |
| 4FE8h |  | 26 | 1 |  |  | OP1 = r cos θ, OP2 = r sin θ, depuis r dans OP1 et θ dans OP2 |
| 5002h |  | 30 | 1 |  |  | ►Pol : passage en coordonnées polaires |
| 5020h |  | 20 | 4 |  |  | Z si OP1 est nul ; retenue si |OP1| dépasse 1 |
| 5034h |  | 12 | 0 |  |  |  |
| 5040h |  | 8 | 16 |  | `_OP1EXT`, `_OP2EXT` | remet à zéro le onzième octet de OP1 et de OP2 |
| 5048h |  | 15 | 1 |  |  | racine x-ième (ˣ√) |
| 5057h | `_YTOX` | 239 | 1 |  | `_OP2EXPM`, `_OP2M`, `_OP1` |  |
| 5146h |  | 1 | 2 |  |  | copie dans la mantisse de OP4 log(1 + 10^-k), ou log(2) pour le rang 0 |
| 5147h |  | 3 | 1 |  |  |  |
| 514Ah |  | 9 | 1 |  | `_OP3` | copie dans la mantisse de OP2 log(1 + 10^-k), ou log(2) pour le rang 0 |
| 5153h |  | 9 | 1 |  |  | copie dans la mantisse de OP2 la correction de gain des rotations restantes, circulaires ou hyperboliques selon le bit 7 de OP5 |
| 515Ch |  | 3 | 1 |  |  |  |
| 515Fh |  | 6 | 1 |  |  | copie dans la mantisse d'OP4 atan(10^-k) ou, si le bit 7 de OP5 est mis, atanh(10^-k), avec k donné par B |
| 5165h |  | 24 | 1 |  |  | randNorm : tirage selon la loi normale |
| 517Dh |  | 147 | 1 |  | `_OP1EXPM`, `_OP1M`, `_OP6`, `_OP1` |  |
| 5210h |  | 18 | 2 |  |  |  |
| 5222h |  | 34 | 3 |  |  |  |
| 5244h |  | 7 | 3 |  |  |  |
| 524Bh |  | 66 | 1 |  |  | randBin : tirage selon la loi binomiale |
| 528Dh |  | 15 | 2 |  |  |  |
| 5350h |  | 47 | 1 |  |  | randInt : entier tiré entre deux bornes |
| 537Fh |  | 175 | 2 |  | `_OP2EXPM`, `_OP1EXT`, `_OP2EXT` |  |
| 5439h |  | 3 | 2 |  |  |  |
| 543Ch |  | 12 | 1 |  |  |  |
| 5448h |  | 19 | 5 |  |  |  |
| 549Dh |  | 3 | 1 |  |  | factorielle (!) |
| 54A0h |  | 190 | 1 |  | `_OP1EXT` |  |
| 5602h |  | 40 | 2 |  |  | installe le contexte 0A:5705h : écran de calcul |
| 562Ah |  | 167 | 0 |  | `_OP1EXPM`, `_OP1`, `_OP1EXT` | utilisée seulement par `_PDspGrph` |
| 56D7h |  | 1 | 2 |  |  | partie de l'écran écran de calcul (contexte 0A:5705h) |
| 56D8h |  | 45 | 1 |  |  | partie de l'écran écran de calcul (contexte 0A:5705h) |
| 5712h |  | 373 | 0 |  |  | partie de l'écran écran de calcul (contexte 0A:5705h) |
| 5887h |  | 179 | 0 |  |  | partie de l'écran écran de calcul (contexte 0A:5705h) |
| 593Ah |  | 39 | 0 |  |  | partie de l'écran écran de calcul (contexte 0A:5705h) |
| 5961h |  | 27 | 0 |  |  | partie de l'écran écran de calcul (contexte 0A:5705h) |
| 597Ch |  | 36 | 0 |  |  | partie de l'écran écran de calcul (contexte 0A:5705h) |
| 59A0h |  | 76 | 0 |  | `_curRow` | partie de l'écran écran de calcul (contexte 0A:5705h) |
| 59ECh |  | 32 | 1 |  |  | installe le contexte 0A:5705h : écran de calcul |
| 5A0Ch |  | 20 | 4 |  |  | écran de calcul : remet à zéro la ligne de saisie ! |
| 5A20h |  | 9 | 1 |  |  | partie de l'écran écran de calcul (contexte 0A:5705h) |
| 5A44h |  | 30 | 2 |  |  |  |
| 5B4Fh |  | 311 | 1 |  |  |  |
| 5C86h |  | 13 | 0 |  |  |  |
| 5C93h |  | 6 | 0 |  |  | reprise après une erreur, filet posé en 0A:5B5A |
| 5C99h |  | 7 | 13 |  |  |  |
| 5CA0h |  | 12 | 6 |  |  |  |
| 5CACh | `_writeb_inc_ahl` | 12 | 29 |  |  |  |
| 5CB8h |  | 15 | 2 |  |  |  |
| 5CCBh |  | 39 | 13 |  |  |  |
| 5CF2h |  | 102 | 1 |  |  |  |
| 5D58h |  | 91 | 3 |  | `_OP1EXPM` |  |
| 5DB3h |  | 53 | 2 |  | `_OP1EXPM`, `_OP1EXPL`, `_OP1M` |  |
| 5DE8h |  | 17 | 4 |  | `_OP1EXT` |  |
| 5DF9h |  | 21 | 2 |  | `_OP1EXPM` |  |
| 5E0Eh | `_CONVOP1` | 38 | 3 |  | `_OP1M`, `_OP1EXPM` |  |
| 5E34h |  | 12 | 1 |  |  | exécute un réglage de mode par la table 5D97h |
| 5E40h |  | 3 | 0 |  |  | lève l'erreur A |
| 5E8Bh |  | 9 | 0 |  |  | exécute le réglage Normal |
| 5E94h |  | 6 | 0 |  |  | exécute le réglage Sci |
| 5E9Ah |  | 9 | 0 |  |  | exécute le réglage Eng |
| 5EA3h |  | 6 | 0 |  |  | exécute le réglage Float |
| 5EA9h |  | 11 | 0 |  |  | exécute le réglage dxDer1 |
| 5EB4h |  | 11 | 0 |  |  | exécute le réglage dxNDer |
| 5EBFh |  | 11 | 0 |  |  | exécute le réglage Radian |
| 5ECAh |  | 11 | 0 |  |  | exécute le réglage Degree |
| 5ED5h |  | 19 | 0 |  |  | exécute le réglage Hex |
| 5EE8h |  | 7 | 0 |  |  | exécute le réglage Dec |
| 5EEFh |  | 11 | 0 |  |  | exécute le réglage Oct |
| 5EFAh |  | 9 | 0 |  |  | exécute le réglage Bin |
| 5F03h |  | 9 | 0 |  |  | exécute le réglage RectV |
| 5F0Ch |  | 6 | 0 |  |  | exécute le réglage CylV |
| 5F12h |  | 9 | 0 |  |  | exécute le réglage SphereV |
| 5F1Bh |  | 5 | 0 |  |  | exécute le réglage PolarC |
| 5F20h |  | 5 | 0 |  |  | exécute le réglage RectC |
| 5F25h |  | 4 | 0 |  |  | exécute le réglage Func |
| 5F29h |  | 4 | 0 |  |  | exécute le réglage Param |
| 5F2Dh |  | 4 | 0 |  |  | exécute le réglage Pol |
| 5F31h |  | 4 | 0 |  |  | exécute le réglage DifEq |
| 5F35h |  | 9 | 0 |  |  | exécute le réglage PolarGC |
| 5F3Eh |  | 5 | 0 |  |  | exécute le réglage RectGC |
| 5F43h |  | 5 | 0 |  |  | exécute le réglage CoordOn |
| 5F48h |  | 5 | 0 |  |  | exécute le réglage CoordOff |
| 5F4Dh |  | 14 | 0 |  |  | exécute le réglage SeqG |
| 5F5Bh |  | 11 | 0 |  |  | exécute le réglage SimulG |
| 5F66h |  | 20 | 0 |  |  | exécute le réglage DrawLine |
| 5F7Ah |  | 11 | 0 |  |  | exécute le réglage DrawDot |
| 5F85h |  | 7 | 0 |  |  | exécute le réglage AxesOn |
| 5F8Ch |  | 7 | 0 |  |  | exécute le réglage AxesOff |
| 5F93h |  | 7 | 0 |  |  | exécute le réglage GridOn |
| 5F9Ah |  | 7 | 0 |  |  | exécute le réglage GridOff |
| 5FA1h |  | 5 | 0 |  |  | exécute le réglage LabelOn |
| 5FA6h |  | 5 | 0 |  |  | exécute le réglage LabelOff |
| 5FABh |  | 123 | 1 |  |  |  |
| 6026h |  | 7 | 0 |  |  |  |
| 602Dh |  | 39 | 2 |  |  |  |
| 6054h |  | 22 | 2 |  |  |  |
| 606Ah |  | 9 | 3 |  |  |  |
| 6073h |  | 30 | 2 |  |  |  |
| 6091h |  | 185 | 1 |  | `_OP2` |  |
| 614Ah |  | 132 | 1 |  | `_OP1EXPL` |  |
| 61CEh |  | 31 | 1 |  |  |  |
| 61EDh |  | 15 | 4 |  |  |  |
| 61FCh |  | 11 | 2 |  |  |  |
| 6207h |  | 99 | 1 |  |  | octets d'axes de EXPLR en CECEh et CED9h selon le format du champ, erreur AXES |
| 626Ah |  | 335 | 1 |  | `_OP5`, `_OP5EXPM`, `_OP5M` |  |
| 63B9h |  | 6 | 1 |  |  |  |
| 63BFh |  | 28 | 1 |  |  |  |
| 63DBh |  | 61 | 3 |  | `_OP5EXPM` |  |
| 6418h |  | 59 | 2 |  |  |  |
| 6453h |  | 1 | 2 |  |  |  |
| 6454h |  | 31 | 0 |  |  |  |
| 6473h |  | 10 | 2 |  |  | arrondi à l'entier supérieur : -int(-OP1) |
| 647Dh |  | 27 | 2 |  |  |  |
| 6498h |  | 37 | 1 |  |  |  |
| 64BDh |  | 279 | 1 |  | `_OP1EXPL`, `_OP1EXT`, `_OP1EXPM`, `_OP1` |  |
| 65D4h |  | 276 | 1 |  | `_OP1`, `_OP4` |  |
| 66E8h |  | 89 | 1 |  | `_OP2EXPL` |  |
| 6741h |  | 48 | 1 |  | `_OP1`, `_OP2EXPL` |  |
| 6771h |  | 6 | 0 |  |  | reprise après une erreur, filet posé en 0A:670A |
| 6777h |  | 95 | 1 |  | `_curCol` | affiche l'écran de mémoire : MEM FREE, puis la place prise par chaque sorte de variable ; installe le contexte 0A:6800h : mémoire libre (MEM FREE) |
| 67D6h |  | 9 | 0 |  |  | partie de l'écran mémoire libre (MEM FREE) (contexte 0A:6800h) |
| 680Dh |  | 4 | 0 |  |  | met à 0 le bit 4 de (IY+12h) : shiftAlpha |
| 6811h |  | 1 | 0 |  |  | partie de l'écran mémoire libre (MEM FREE) (contexte 0A:6800h) |
| 6812h |  | 3 | 0 |  |  | touche QUIT : pile du processeur remise à C1D6h, retour à l'écran de calcul ; reprise après une erreur, filets posés en 09:5315, 09:4A18 |
| 6815h |  | 20 | 0 |  |  | partie de l'écran mémoire libre (MEM FREE) (contexte 0A:6800h) |
| 6829h |  | 110 | 1 |  |  | additionne, type par type, la place prise par chaque variable et son entrée de table (compteurs dans OP4 à OP6) |
| 68B7h | `_getkey` | 89 | 1 |  | port 7 |  |
| 6AA5h |  | 84 | 1 |  | `_curRow` | utilisée seulement par `_getkey` |
| 6AF9h |  | 18 | 3 |  |  | utilisée seulement par `_getkey` |
| 6BEBh |  | 2 | 3 |  |  |  |
| 6BEDh |  | 138 | 3 |  | `_OP1`, `_OP1EXPM`, `_OP2EXT`, `_OP3EXPM` |  |
| 6C77h |  | 132 | 1 |  | `_OP1`, `_OP2`, `_OP3EXPM`, `_OP3`, `_OP1EXPM` |  |
| 6CFBh |  | 17 | 3 |  |  |  |
| 6D0Ch |  | 14 | 1 |  | `_OP2EXT` | utilisée seulement par `_YTOX` |
| 6D1Ah |  | 42 | 2 |  | `_OP1` |  |
| 6D44h |  | 4 | 2 |  |  |  |
| 6D48h |  | 22 | 3 |  | `_OP1` |  |
| 6D5Eh |  | 6 | 1 |  |  | and, or, xor bit à bit |
| 6D64h |  | 13 | 1 |  |  |  |
| 6D71h |  | 13 | 1 |  |  |  |
| 6D7Eh |  | 13 | 1 |  |  |  |
| 6D8Bh |  | 9 | 1 |  |  | not bit à bit |
| 6D94h |  | 12 | 2 |  |  |  |
| 6DA0h |  | 24 | 3 |  |  |  |
| 6DB8h |  | 4 | 1 |  |  | rotR |
| 6DBCh |  | 87 | 1 |  | `_OP1` | shftR |
| 6E13h |  | 4 | 1 |  |  | rotL |
| 6E17h |  | 67 | 1 |  | `_OP1` | shftL |
| 6E5Ah |  | 22 | 2 |  |  |  |
| 6E70h | `_RANDOM` | 63 | 4 |  |  |  |
| 6EAFh |  | 67 | 1 |  | `_OP1EXPM` |  |
| 6EF2h |  | 3 | 2 |  |  |  |
| 6EF5h |  | 74 | 1 |  |  | utilisée seulement par `_RANDOM` |
| 6F3Fh |  | 12 | 2 |  |  |  |
| 6F4Bh |  | 14 | 3 |  |  | utilisée seulement par `_RANDOM` |
