# Routines de la page 07h

[Sommaire](../README.md) | [Index](../18_index_des_routines.md)

Jetons : table des noms de jetons, passage du texte aux jetons et retour.

172 routines. Une routine commence à toute adresse visée par un appel, un relais, une entrée système ou une table. Colonnes : taille en octets, nombre d'appelants, puis ce que la routine touche directement (ports, cases de RAM nommées, autres pages).

| Adresse | Nom | Taille | Appelants | Entrée système | Touche | Note |
|---|---|---|---|---|---|---|
| 4000h |  | 87 | 1 |  | `_OP1` |  |
| 4057h |  | 82 | 1 |  | `_OP3` |  |
| 40A9h |  | 99 | 2 |  | `_OP3EXPM`, `_OP3` |  |
| 410Ch |  | 94 | 2 |  | `_OP3`, `_OP3EXPM` |  |
| 416Ah |  | 44 | 1 |  |  |  |
| 4196h |  | 2 | 2 |  |  |  |
| 4198h |  | 32 | 1 |  |  |  |
| 41B8h |  | 7 | 2 |  |  |  |
| 41BFh |  | 3 | 2 |  |  |  |
| 41C2h |  | 14 | 2 |  |  |  |
| 41D0h |  | 19 | 2 |  |  |  |
| 41E3h |  | 44 | 2 |  |  |  |
| 420Fh |  | 99 | 3 |  |  |  |
| 4272h |  | 4 | 1 |  |  |  |
| 4276h |  | 199 | 1 |  | `_OP1EXPM` |  |
| 433Dh |  | 30 | 1 |  | `_OP1` |  |
| 435Bh |  | 15 | 1 |  |  |  |
| 436Ah |  | 60 | 1 |  |  |  |
| 43A6h |  | 42 | 1 |  |  |  |
| 43D0h |  | 12 | 1 |  |  |  |
| 43DCh |  | 103 | 1 |  |  | prête la mémoire libre à la variable éditée : les données suivantes montent contre la table |
| 4443h |  | 52 | 1 |  |  | rend la mémoire prêtée à la fin d'une édition : les données redescendent |
| 4477h |  | 30 | 1 |  |  |  |
| 4495h |  | 56 | 1 |  |  |  |
| 44CDh |  | 93 | 1 |  | `_OP1`, `_OP1EXPM`, `_OP1M` |  |
| 452Ah |  | 10 | 1 |  |  |  |
| 4534h |  | 43 | 1 |  | `_OP1EXPM`, `_OP1M` |  |
| 455Fh |  | 13 | 1 |  |  |  |
| 456Ch |  | 3 | 1 |  |  | nom suivant, par ordre alphabétique, dans la famille du type de OP1 |
| 456Fh |  | 177 | 1 |  | `_OP1`, `_OP2` | nom précédent, par ordre alphabétique, dans la famille du type de OP1 |
| 4620h |  | 61 | 2 |  | `_OP2EXT`, `_OP2EXPL`, `_OP2` |  |
| 465Dh |  | 37 | 3 |  |  |  |
| 4682h |  | 26 | 3 |  |  | famille d'un type : réel et complexe réunis, bases graphiques réunies en 0Dh, 14h compté avec les équations |
| 469Ch |  | 15 | 2 |  |  |  |
| 46ABh |  | 7 | 4 |  |  | range A et HL, trois octets, en D29Dh |
| 46B2h |  | 96 | 1 |  | port 2, port 7, `_curRow` | affiche « Mem cleared », « Defaults set » |
| 4712h |  | 20 | 1 |  |  |  |
| 4726h |  | 21 | 1 |  |  |  |
| 473Bh |  | 42 | 1 |  |  |  |
| 4765h |  | 17 | 2 |  |  |  |
| 4776h |  | 46 | 1 |  |  |  |
| 47B7h |  | 210 | 1 |  | `_OP1` |  |
| 4889h |  | 12 | 1 |  |  | écrit Done à partir de la colonne 17 (texte 2583h) |
| 4895h |  | 31 | 1 |  |  |  |
| 48B4h |  | 14 | 1 |  |  | écran des statistiques : coefficients PRegC un caractère vers la gauche |
| 48C2h |  | 14 | 1 |  |  | écran des statistiques : coefficients PRegC un caractère vers la droite |
| 48D0h |  | 14 | 2 |  |  | résultat défilant : un caractère vers la gauche |
| 48DEh |  | 14 | 2 |  |  | résultat défilant : une ligne vers le haut |
| 48ECh |  | 14 | 2 |  |  | résultat défilant : une ligne vers le bas |
| 48FAh |  | 36 | 2 |  |  | résultat défilant : un caractère vers la droite |
| 491Eh |  | 878 | 1 |  | `_OP1`, `_curRow` |  |
| 4C8Ch |  | 46 | 1 |  |  |  |
| 4CBAh |  | 12 | 1 |  |  | texte décimal de OP1 à 14 chiffres, sans le mode Fix (champs modifiables) |
| 4CC6h |  | 135 | 13 |  |  | met le réel de OP1 en texte dans OP3, dans la base des modes ; A = place permise, longueur dans BC |
| 4D4Dh |  | 454 | 0 |  | `_OP1EXPM`, `_OP1M`, `_OP3` | reprise après une erreur, filet posé en 07:4D36 |
| 4F13h |  | 19 | 2 |  |  |  |
| 4F26h |  | 4 | 3 |  |  |  |
| 4F2Ah |  | 6 | 5 |  |  |  |
| 4F30h |  | 8 | 1 |  |  |  |
| 4F38h |  | 2 | 2 |  |  |  |
| 4F3Ah |  | 7 | 9 |  |  |  |
| 4F41h |  | 19 | 3 |  |  |  |
| 4F54h |  | 13 | 4 |  |  |  |
| 4F61h |  | 49 | 1 |  |  |  |
| 4F92h |  | 16 | 2 |  |  |  |
| 4FA2h |  | 500 | 8 |  | `_OP1EXT`, `_OP1`, `_OP1EXPM`, `_OP5EXPM`, `_OP5`, `_OP6` | texte décimal de OP1 dans OP3 : 12 chiffres, modes Normal, Sci, Eng et Fix ; A = place permise |
| 5196h |  | 17 | 2 |  | `_OP6` |  |
| 51A7h |  | 34 | 3 |  | `_OP6` |  |
| 51C9h |  | 15 | 2 |  |  | base d'affichage tirée des bits 2 à 4 de B (table 51D8h) |
| 51E0h |  | 110 | 11 |  |  | met le complexe de OP1 en texte : deux parties séparées par une virgule, en polaire si le mode le demande |
| 524Eh |  | 8 | 0 |  |  | reprise après une erreur, filet posé en 07:5200 |
| 5256h |  | 298 | 1 |  |  |  |
| 5380h |  | 52 | 0 |  |  | reprise après une erreur, filets posés en 07:52A7, 07:52F4, 07:531F |
| 53B4h |  | 108 | 1 |  |  |  |
| 5420h |  | 74 | 2 |  |  |  |
| 546Ah |  | 49 | 1 |  |  |  |
| 549Bh |  | 6 | 1 |  |  |  |
| 54A1h |  | 204 | 1 |  |  |  |
| 556Dh |  | 9 | 8 |  |  |  |
| 5576h |  | 67 | 1 |  | `_OP1`, `_curRow` | l'écran remonte d'une ligne : D142h suit pour un résultat de plusieurs lignes |
| 55B9h |  | 13 | 2 |  |  | espaces devant un texte de C caractères pour l'aligner à droite sur 21 colonnes |
| 55C6h |  | 9 | 4 |  |  |  |
| 55CFh |  | 11 | 1 |  |  |  |
| 55DAh |  | 66 | 1 |  | `_OP1EXPM` |  |
| 561Ch |  | 7 | 4 |  |  |  |
| 5623h |  | 11 | 4 |  |  |  |
| 562Eh |  | 5 | 9 |  |  |  |
| 5633h |  | 14 | 9 |  |  |  |
| 5641h |  | 26 | 1 |  |  |  |
| 565Bh |  | 9 | 1 |  | `_curRow` |  |
| 5664h |  | 7 | 7 |  |  | passe en mode défilant (bit 3 de (IY+1)) : D140h et D142h à la position de départ |
| 566Bh |  | 22 | 1 |  | `_curRow` |  |
| 5681h |  | 57 | 2 |  | `_curRow` |  |
| 56BAh |  | 8 | 1 |  |  |  |
| 56C2h |  | 16 | 2 |  |  |  |
| 56D2h |  | 29 | 1 |  |  |  |
| 56EFh |  | 31 | 2 |  |  |  |
| 570Eh |  | 14 | 1 |  |  |  |
| 571Ch |  | 46 | 1 |  |  |  |
| 574Ah |  | 73 | 1 |  | `_OP1` |  |
| 5793h |  | 4 | 1 |  |  |  |
| 5797h |  | 1 | 1 |  |  |  |
| 5798h |  | 46 | 1 |  |  |  |
| 57C6h |  | 4 | 2 |  |  |  |
| 57CAh |  | 336 | 1 |  |  |  |
| 591Ah |  | 659 | 0 |  |  | reprise après une erreur, filets posés en 07:5850, 07:5892, 07:58BD |
| 5BADh |  | 134 | 0 |  |  | reprise après une erreur, filet posé en 07:5B51 |
| 5C33h |  | 7 | 7 |  |  |  |
| 5C3Ah |  | 8 | 4 |  |  |  |
| 5C42h |  | 12 | 12 |  |  |  |
| 5C4Eh |  | 20 | 1 |  |  |  |
| 5C62h |  | 6 | 7 |  |  |  |
| 5C68h |  | 6 | 5 |  |  |  |
| 5C6Eh |  | 23 | 16 |  |  |  |
| 5C85h |  | 32 | 17 |  |  |  |
| 5CA5h |  | 88 | 3 |  |  | convertit en jetons le texte du tampon d'édition |
| 5CFDh |  | 296 | 1 |  |  | conversion en jetons : traduit le mot qui commence au curseur, selon la classe rendue par 601Fh |
| 5E25h |  | 122 | 1 |  |  |  |
| 5E9Fh |  | 197 | 2 |  | `_MM_NUM_BYTES` | conversion en jetons : recopie en clair les C07Ah caractères du mot |
| 5F64h |  | 105 | 9 |  |  | conversion en jetons : vérifie que le trou garde E octets, sinon arrêt et bit 2 de (IY+19) |
| 5FCDh |  | 37 | 2 |  |  | copie le mot dans OP1 ; retenue s'il dépasse 8 caractères |
| 5FF2h |  | 16 | 5 |  |  | conversion en jetons : retire le texte du mot (la fin du trou avance de C07Ah) |
| 6002h |  | 11 | 3 |  |  |  |
| 600Dh |  | 18 | 4 |  |  |  |
| 601Fh |  | 311 | 2 |  |  | analyseur du texte tapé : suit la table d'états de 792Fh ; rend la classe (table 77D5h) et la longueur du plus long mot reconnu par l'automate de 792Fh, avec retour arrière |
| 6156h |  | 17 | 2 |  |  |  |
| 6167h |  | 17 | 2 |  |  |  |
| 6178h |  | 149 | 5 |  |  | cherche un nom par dichotomie dans un index alphabétique |
| 620Dh |  | 6 | 2 |  |  | liste 1 de la conversion : 180 mots à jeton d'un octet (6B7Dh) |
| 6213h |  | 6 | 3 |  |  | liste 2 : 62 variables intégrées (771Dh), comparaison exacte |
| 6219h |  | 6 | 1 |  |  | liste 3 : 47 mots à jeton de deux octets (732Fh) |
| 621Fh |  | 6 | 2 |  |  | liste 4 : 8 résultats de nom 3Ch (77C4h), comparaison exacte |
| 6225h |  | 39 | 3 |  |  | cherche un nom dans l'index des fonctions des applications installées (C = emplacement) |
| 624Ch |  | 16 | 3 |  |  |  |
| 625Ch |  | 10 | 1 |  |  | compare OP1 à un nom rangé, à l'octet près ; rend le code qui suit |
| 6266h |  | 25 | 1 |  |  | compare OP1 à un nom rangé, sans tenir compte des majuscules ni des espaces du nom rangé ; rend le code qui suit |
| 627Fh |  | 12 | 2 |  |  |  |
| 628Bh |  | 21 | 1 |  |  |  |
| 62A0h |  | 25 | 2 |  |  |  |
| 62B9h |  | 3 | 2 |  |  |  |
| 62BCh |  | 40 | 1 |  | `_MM_NUM_BYTES` |  |
| 62E4h |  | 38 | 2 |  |  | octet de classe d'un jeton : longueur du nom dans A, bit 7 dans la retenue, bit 6 dans le signe |
| 630Ah |  | 37 | 1 |  |  | taille en octets d'un jeton et de ses données |
| 632Fh |  | 9 | 1 |  |  |  |
| 6338h |  | 17 | 20 |  |  |  |
| 6349h |  | 95 | 3 |  |  |  |
| 63A8h |  | 5 | 5 |  |  | une espace sera due avant le jeton suivant (bit 6 de la classe, ou nom de variable) |
| 63ADh |  | 227 | 3 |  |  | nombre de caractères qu'un jeton donnera en texte |
| 6490h |  | 7 | 3 |  |  | compte l'espace due (bit 1 de (IY+19)) avant un jeton dont la classe a le bit 7 |
| 6497h |  | 62 | 1 |  |  | avant la reconversion en texte : vérifie que le trou suffit pour tous les jetons, MEMORY sinon |
| 64D5h |  | 65 | 1 |  |  |  |
| 6516h |  | 112 | 1 |  | `_OP4`, `_OP1` |  |
| 6586h |  | 123 | 1 |  | `_OP1EXPM`, `_OP5EXPM`, `_OP5` |  |
| 6601h |  | 6 | 0 |  |  | reprise après une erreur, filet posé en 07:65EA |
| 6607h |  | 11 | 2 |  | `_OP1EXPM` |  |
| 6612h |  | 42 | 2 |  |  |  |
| 663Ch |  | 84 | 10 |  |  | met à 0 le bit 1 de (IY+19h) |
| 6690h |  | 3 | 1 |  |  |  |
| 6693h |  | 236 | 1 |  |  |  |
| 677Fh |  | 2 | 2 |  |  |  |
| 6781h |  | 15 | 3 |  |  |  |
| 6790h |  | 11 | 1 |  |  |  |
| 679Bh |  | 13 | 2 |  |  | rend l'adresse du nom de la variable intégrée A |
| 67A8h |  | 5 | 5 |  |  | écrit l'espace due (bit 1 de (IY+19)) avant un jeton dont la classe a le bit 7 |
| 67ADh |  | 8 | 3 |  |  |  |
| 67B5h |  | 45 | 2 |  |  | convertit des jetons en texte dans le tampon d'édition |
| 67E2h |  | 7 | 4 |  |  | range A et HL, trois octets, en D05Fh |
| 67E9h |  | 80 | 1 |  |  |  |
| 6839h |  | 52 | 1 |  |  | convertit en jetons une variable rangée en texte (programme commençant par 00h, équation) |
| 686Dh |  | 7 | 7 |  |  | rend dans A et HL les trois octets rangés en D05Fh |
| 6874h |  | 7 | 4 |  |  | rend dans A et HL les trois octets rangés en D062h |
| 687Bh |  | 7 | 5 |  |  | rend dans A et HL les trois octets rangés en D05Ch |
