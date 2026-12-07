# Routines de la page 00h

[Sommaire](../README.md) | [Index](../18_index_des_routines.md)

Noyau : démarrage, interruptions, clavier, relais entre pages, registres OP1 à OP6, recherche des variables, adressage absolu de la RAM, gestionnaire d'erreur.

1591 routines. Une routine commence à toute adresse visée par un appel, un relais, une entrée système ou une table. Colonnes : taille en octets, nombre d'appelants, puis ce que la routine touche directement (ports, cases de RAM nommées, autres pages).

| Adresse | Nom | Taille | Appelants | Entrée système | Touche | Note |
|---|---|---|---|---|---|---|
| 0000h |  | 7 | 1 |  | port 4 |  |
| 0008h |  | 3 | 189 |  |  | copie OP1 dans OP2 |
| 000Bh |  | 5 | 30 | 4000h |  | teste le bit 0 de (IY+7) : une valeur est-elle présente dans OP1 |
| 0010h |  | 3 | 310 |  |  | `_FINDSYM` |
| 0013h |  | 5 | 45 | 4004h |  |  |
| 0018h |  | 8 | 253 |  |  | range OP1 sur la pile des valeurs |
| 0020h |  | 3 | 155 |  |  | copie dans OP1 les 10 octets désignés par HL |
| 0023h |  | 5 | 5 | 4008h |  |  |
| 0028h |  | 3 | 238 |  |  |  |
| 002Bh |  | 5 | 12 | 400Ch |  |  |
| 0030h |  | 3 | 186 |  |  |  |
| 0033h |  | 5 | 48 | 4010h, 5928h |  | charge dans HL le mot rangé à l'adresse HL |
| 0038h |  | 46 | 0 |  |  |  |
| 0066h |  | 34 | 0 |  | port 3, port 1 |  |
| 0088h |  | 61 | 1 | 4014h | port 3, port 1 |  |
| 00C5h |  | 7 | 12 | 4018h |  | remet le bit 2 de (IY+27) et marque le graphe à retracer (graphdraw, par 001Bh) |
| 00CCh |  | 10 | 24 | 401Ch |  | marque le graphe à retracer (graphdraw) |
| 00D6h |  | 16 | 1 | 4020h |  | graphe à retracer : comme 00CCh, sans lever le bit 1 de (IY+21) |
| 00E6h |  | 8 | 5 | 4024h |  | graphe à retracer et, hors calcul du graphe ou de la table, table à recalculer (bit 1 de (IY+22)) ; appelée à la suppression d'une variable marquée par le bit 6 de son type |
| 00EEh |  | 5 | 37 | 4028h |  |  |
| 00F3h |  | 5 | 47 | 402Ch |  |  |
| 00F8h |  | 5 | 35 | 4030h |  |  |
| 00FDh |  | 5 | 57 | 4034h |  |  |
| 0102h |  | 5 | 59 | 4038h |  |  |
| 0107h |  | 6 | 146 | 403Ch |  |  |
| 010Dh |  | 6 | 6 | 4040h |  | `_putc` ; avec A = 3Ah |
| 0113h |  | 2 | 3 | 4044h |  |  |
| 0115h |  | 1 | 3 | 4048h |  |  |
| 0116h |  | 15 | 0 |  |  |  |
| 0125h |  | 5 | 2 | 404Ch |  |  |
| 012Ah |  | 42 | 3 | 4050h |  | fait tourner le motif de l'indicateur d'activité, une fois tous les 28 appels |
| 0170h |  | 4 | 2 | 4058h |  | à chaque interruption d'horloge : compteur d'attente C00Bh et compteur d'extinction automatique C009h |
| 0174h |  | 32 | 0 |  |  |  |
| 0194h |  | 7 | 4 | 405Ch |  | attend une interruption si le compteur C00Bh est à zéro |
| 019Bh |  | 6 | 8 | 4060h |  | relance le compteur d'extinction automatique (A1h dans C00Ah) |
| 01A1h |  | 77 | 2 | 4064h |  |  |
| 01EEh |  | 42 | 1 |  |  |  |
| 0218h |  | 17 | 0 |  |  |  |
| 0229h |  | 15 | 2 |  | port 1 |  |
| 0238h |  | 13 | 1 |  |  |  |
| 0245h |  | 13 | 6 | 4068h |  |  |
| 0252h |  | 7 | 2 | 406Ch |  |  |
| 0259h |  | 4 | 31 | 4070h |  |  |
| 025Dh |  | 14 | 5 | 4074h |  |  |
| 026Bh |  | 6 | 2 | 4078h |  |  |
| 0271h |  | 4 | 10 | 407Ch |  |  |
| 0275h |  | 16 | 2 | 4080h |  |  |
| 0285h |  | 83 | 2 | 4084h |  |  |
| 02D8h |  | 40 | 1 | 4088h |  |  |
| 0300h |  | 161 | 0 |  | port 5 |  |
| 03A1h |  | 95 | 1 | 408Ch |  |  |
| 0400h |  | 41 | 0 |  |  |  |
| 0429h |  | 136 | 2 |  |  |  |
| 04B1h |  | 42 | 5 | 4090h |  | reprend un caractère de la file de touches C1C6h (retenue s'il y en a un) |
| 04DBh |  | 21 | 7 | 4094h |  | range un caractère dans la file de 16 touches (C1C6h) |
| 04F0h |  | 20 | 1 |  |  |  |
| 0504h |  | 4 | 0 |  |  |  |
| 0508h |  | 2 | 1 |  |  | met de côté l'écran courant (routines, numéro, drapeaux, pile 1 des menus) avant d'ouvrir un écran par-dessus |
| 050Ah |  | 29 | 0 |  |  |  |
| 0527h |  | 50 | 5 | 4098h |  | rétablit l'écran mis de côté par 0508h et recalcule la place des menus |
| 0559h |  | 21 | 1 |  |  | remplace l'enregistrement HL par celui dont l'adresse le précède, si son bit 7 est mis et que le bit 0 de (IY+9) l'est aussi |
| 056Eh |  | 9 | 2 | 409Ch, 5ABCh |  | touche QUIT : pile du processeur remise à C1D6h, retour à l'écran de calcul ; reprise après une erreur, filets posés en 09:5315, 09:4A18 |
| 0577h |  | 20 | 1 | 409Fh |  |  |
| 058Bh |  | 21 | 1 | 40A2h |  |  |
| 05A0h |  | 20 | 7 | 40A5h |  |  |
| 05B4h |  | 13 | 1 | 40A9h |  | reprise après une erreur : pile remise à C1D6h, ouverture du message d'erreur (écran 98h) ; reprise après une erreur, filets posés en 0B:47DF, 0B:4E1D, 0B:5131, 0B:60E1, 06:7C05, 0B:75A9 et 33 autres |
| 05C1h |  | 11 | 9 | 40ADh | port 5 |  |
| 05CCh |  | 3 | 1 | 59E8h | port 5 |  |
| 05CFh |  | 236 | 8 | 40B1h |  | ouvre l'écran d'un enregistrement de genre 1 : sortie de l'écran courant, mise de côté s'il est couvert, installation du nouveau |
| 06BBh |  | 3 | 3 | 40B5h |  | quitte le contexte d'écran courant (deux étapes) |
| 06BEh |  | 3 | 1 |  |  |  |
| 06C1h |  | 9 | 13 | 40B9h |  |  |
| 06CAh |  | 14 | 6 | 40BDh |  | appelle l'adresse 2 du contexte courant |
| 06D8h |  | 19 | 5 | 40C1h |  | appelle l'adresse 3 du contexte courant |
| 06EBh |  | 17 | 7 | 40C5h |  | appelle l'adresse 6 du contexte courant |
| 06FCh |  | 3 | 2 | 40C9h |  | appelle l'adresse 5 du contexte courant |
| 06FFh |  | 15 | 3 |  | port 5 | appelle la routine HL dans la page du contexte courant |
| 070Eh |  | 15 | 3 | 40CDh | port 5 | appelle l'adresse 1 du contexte courant (traitement d'une touche) |
| 071Dh |  | 1 | 1 | 40D1h |  | routine de contexte, rangée comme deuxième routine en 09:64AA |
| 071Eh |  | 17 | 3 |  |  |  |
| 072Fh |  | 127 | 11 | 40D5h |  | retire un menu ; sans menu, quitte l'écran courant ou revient à l'écran qu'il couvrait |
| 07AEh |  | 14 | 4 | 40D9h |  | quitte le graphe du solveur : bit 1 de (IY+8) remis, variable temporaire effacée, graphe à retracer |
| 07BCh |  | 15 | 1 | 40DDh |  | reprise après une erreur, filets posés en 00:0D47, 00:07BC |
| 07CBh |  | 6 | 4 | 40E1h |  | installe un contexte d'écran (variante) |
| 07D1h |  | 8 | 12 | 40E5h |  | installe un contexte d'écran : copie le descripteur HL en C1A7h |
| 07D9h |  | 3 | 6 | 40E9h |  |  |
| 07DCh |  | 16 | 29 | 40EDh | port 5 |  |
| 0B19h |  | 6 | 1 | 40F1h |  | enregistrement INITC (écran 53h), exécuté aussi comme code : LD B,C, NOP, LD D,E, puis JP 3F6Eh |
| 0B25h |  | 6 | 1 | 40F5h |  | enregistrement EDIT (écran 53h), exécuté aussi comme code : LD B,C, NOP, LD D,E, puis JP 3F6Eh |
| 0BD5h |  | 4 | 1 | 40F9h |  | enregistrement QUIT (genre 4), exécuté aussi comme code : INC B, puis JP 056Eh |
| 0BDEh |  | 86 | 2 | 40FDh | port 3, port 6 |  |
| 0C34h |  | 51 | 1 | 4101h | port 3 |  |
| 0C67h |  | 100 | 1 | 4105h | port 6, port 3 |  |
| 0CCBh |  | 17 | 0 |  | port 3 |  |
| 0CDCh |  | 87 | 2 |  | port 1, port 4, port 6, port 3 |  |
| 0D33h |  | 30 | 1 | 4109h |  |  |
| 0D51h |  | 18 | 1 | 410Dh | port 3 |  |
| 0D63h |  | 71 | 1 | 4111h | port 2, port 3 |  |
| 0DAAh |  | 86 | 3 | 4115h |  |  |
| 0E00h |  | 14 | 2 | 4119h |  | vide la zone et les emplacements des applications installées (D621h = haut de la zone) |
| 0E0Eh |  | 9 | 0 |  |  |  |
| 0E17h |  | 35 | 2 |  | port 6 |  |
| 0E3Ah |  | 16 | 4 |  |  |  |
| 0E4Ah |  | 58 | 1 | 4129h | port 4, port 0, port 2, port 7, port 3 |  |
| 0E84h |  | 4 | 1 | 412Dh |  | lève l'erreur 35 « AXES » |
| 0E88h |  | 4 | 1 | 4130h |  | lève l'erreur 36 « FLD-ORDER » |
| 0E8Ch |  | 4 | 1 | 4133h |  | lève l'erreur 34 « STAT PLOT » |
| 0E90h |  | 4 | 1 | 4136h |  | lève l'erreur 1 « OVERFLOW » |
| 0E94h |  | 4 | 1 | 4139h |  | lève l'erreur 2 « DIV BY ZERO » |
| 0E98h |  | 4 | 1 | 413Ch |  | lève l'erreur 3 « SINGULAR MAT » |
| 0E9Ch |  | 4 | 1 | 413Fh |  | lève l'erreur 4 « DOMAIN » |
| 0EA0h |  | 4 | 1 | 4142h |  | lève l'erreur 5 « INCREMENT » |
| 0EA4h |  | 4 | 4 | 4145h |  | lève l'erreur 7 « SYNTAX » |
| 0EA8h |  | 4 | 1 | 4148h |  | lève l'erreur 8 « NUMBER BASE » |
| 0EACh |  | 4 | 1 | 414Bh |  | lève l'erreur 9 « MODE » |
| 0EB0h |  | 4 | 4 | 414Eh, 60F7h |  | lève l'erreur 10 « DATA TYPE » |
| 0EB4h |  | 4 | 1 | 4151h |  | lève l'erreur 11 « ARGUMENT » |
| 0EB8h |  | 4 | 1 | 4154h |  | lève l'erreur 12 « DIM MISMATCH » |
| 0EBCh |  | 4 | 1 | 4157h |  | lève l'erreur 13 « DIMENSION » |
| 0EC0h |  | 4 | 2 | 415Ah |  | lève l'erreur 14 « UNDEFINED » |
| 0EC4h |  | 4 | 2 | 415Dh, 4160h |  | lève l'erreur 15 « MEMORY » |
| 0EC8h |  | 5 | 5 | 4163h |  |  |
| 0ECDh |  | 4 | 1 | 4166h |  | lève l'erreur 15 « MEMORY » ; reprise après une erreur, filets posés en 06:4BE1, 06:75DE, 0C:65D5, 0C:57B9, 0C:5B31, 06:5892 |
| 0ED1h |  | 4 | 1 | 4169h |  | lève l'erreur 16 « RESERVED » |
| 0ED5h |  | 4 | 1 | 416Ch |  | lève l'erreur 17 « INVALID » |
| 0ED9h |  | 4 | 1 | 416Fh |  | lève l'erreur 18 « ILLEGAL NEST » |
| 0EDDh |  | 4 | 1 | 4172h |  | lève l'erreur 19 « BOUND » |
| 0EE1h |  | 4 | 1 | 4175h |  | lève l'erreur 20 « GRAPH WINDOW » |
| 0EE5h |  | 4 | 1 | 4178h |  | lève l'erreur 21 « ZOOM » |
| 0EE9h |  | 4 | 1 | 417Bh |  | lève l'erreur 6 « BREAK » |
| 0EEDh |  | 4 | 1 | 417Eh |  | lève l'erreur 23 « STAT » |
| 0EF1h |  | 4 | 1 | 4181h |  | lève l'erreur 24 « CONVERSION » |
| 0EF5h |  | 4 | 1 | 4184h |  | lève l'erreur 25 « SOLVER » |
| 0EF9h |  | 4 | 1 | 5732h |  | lève l'erreur 27 « NO SIGN CHNG » |
| 0EFDh |  | 4 | 1 | 4187h |  | lève l'erreur 28 « ITERATIONS » |
| 0F01h |  | 4 | 1 | 418Ah |  | lève l'erreur 29 « BAD GUESS » |
| 0F05h |  | 4 | 1 | 418Dh |  | lève l'erreur 30 « DIF EQ SETUP » |
| 0F09h |  | 4 | 1 | 4190h |  | lève l'erreur 32 « POLY » |
| 0F0Dh |  | 4 | 1 | 4193h |  | lève l'erreur 33 « TOL NOT MET » |
| 0F11h |  | 2 | 1 | 4196h |  | lève l'erreur 37 « LINK » |
| 0F13h |  | 3 | 1 | 4199h |  | lève l'erreur A |
| 0F16h |  | 42 | 2 | 419Ch, 57D2h, 5D70h | port 7, port 5 | lève de nouveau l'erreur notée en C381h |
| 0F40h |  | 1 | 0 |  |  | routine de contexte, rangée comme cinquième routine en 04:4D88 |
| 0F41h |  | 38 | 192 | 41A1h | port 5 | pose un filet d'erreur, reprise en HL |
| 0F67h |  | 24 | 161 | 41A4h, 57CBh, 6124h |  | retire le dernier filet d'erreur |
| 0FB1h |  | 6 | 5 | 41B7h |  | copie 10 octets de 0F9Dh à l'adresse donnée par DE |
| 0FB7h |  | 6 | 1 | 41BBh |  | copie 10 octets de 0FA7h à l'adresse donnée par DE |
| 0FBDh |  | 12 | 31 | 41BFh |  | multiplie HL par 10 ; retenue si le résultat dépasse 16 bits ; HL = HL × 10 |
| 0FC9h |  | 3 | 20 | 41C3h | `_OP1` |  |
| 0FCCh |  | 5 | 3 | 41C7h |  |  |
| 0FD1h |  | 6 | 110 | 41CBh | `_OP1` | rend le type de la variable nommée dans OP1 : (C089h) masqué par 1Fh |
| 0FD7h |  | 9 | 1 | 41CFh |  |  |
| 0FE0h |  | 3 | 1 | 41D3h |  |  |
| 0FE3h |  | 3 | 7 | 41D7h, 41DBh |  |  |
| 0FE6h |  | 5 | 1 | 41DFh |  |  |
| 0FEBh |  | 3 | 12 | 41E3h |  |  |
| 0FEEh |  | 3 | 11 | 41E7h |  |  |
| 0FF1h |  | 15 | 9 | 41EBh | `_OP1`, `_OP2` |  |
| 1000h |  | 6 | 0 |  | `_OP2` |  |
| 1006h |  | 8 | 3 | 41EFh |  |  |
| 100Eh |  | 5 | 8 | 41F3h |  |  |
| 1013h |  | 6 | 30 | 41F7h |  |  |
| 1019h |  | 71 | 141 | 41FBh | `_OP1M`, `_OP2M`, `_OP1`, `_OP2`, `_OP2EXPM`, `_OP1EXPM` |  |
| 1060h |  | 21 | 1 | 41FFh | `_OP1EXPM`, `_OP2EXPM` |  |
| 1075h | `_OP3TOOP4` | 9 | 7 | 4203h |  |  |
| 107Eh | `_OP1TOOP4` | 9 | 134 | 4207h |  |  |
| 1087h | `_OP2TOOP4` | 3 | 30 | 420Bh |  |  |
| 108Ah |  | 6 | 1 | 420Fh |  | copie dans OP4 les 11 octets désignés par HL |
| 1090h | `_OP4TOOP2` | 9 | 90 | 4213h |  |  |
| 1099h | `_OP4TOOP3` | 9 | 1 | 4217h |  |  |
| 10A2h | `_OP3TOOP2` | 8 | 24 | 421Bh |  |  |
| 10AAh | `_OP1TOOP3` | 3 | 74 | 421Fh |  |  |
| 10ADh |  | 5 | 1 | 4223h |  | copie 11 octets de OP1 à l'adresse donnée par DE |
| 10B2h | `_OP5TOOP2` | 8 | 62 | 4227h |  |  |
| 10BAh | `_OP5TOOP6` | 8 | 2 | 422Bh |  |  |
| 10C2h | `_OP5TOOP4` | 8 | 3 | 422Fh |  |  |
| 10CAh | `_OP1TOOP2` | 3 | 7 | 4233h |  |  |
| 10CDh |  | 5 | 1 | 4237h |  | copie dans OP2 les 11 octets désignés par HL |
| 10D2h | `_OP6TOOP2` | 8 | 38 | 423Bh |  |  |
| 10DAh | `_OP6TOOP1` | 5 | 32 | 423Fh |  |  |
| 10DFh | `_OP4TOOP1` | 5 | 89 | 4243h |  |  |
| 10E4h | `_OP5TOOP1` | 5 | 54 | 4247h |  |  |
| 10E9h | `_OP3TOOP1` | 5 | 85 | 424Bh |  |  |
| 10EEh | `_OP4TOOP5` | 8 | 3 | 424Fh |  |  |
| 10F6h | `_OP3TOOP5` | 8 | 4 | 4253h |  |  |
| 10FEh | `_OP2TOOP5` | 3 | 6 | 4257h |  |  |
| 1101h |  | 5 | 2 | 425Bh |  | copie dans OP5 les 11 octets désignés par HL |
| 1106h | `_OP2TOOP6` | 8 | 11 | 425Fh |  |  |
| 110Eh | `_OP1TOOP6` | 3 | 50 | 4263h |  |  |
| 1111h |  | 5 | 1 | 4267h |  | copie dans OP6 les 11 octets désignés par HL |
| 1116h | `_OP1TOOP5` | 8 | 82 | 426Bh |  |  |
| 111Eh | `_OP2TOOP1` | 3 | 68 | 426Fh |  |  |
| 1121h |  | 3 | 2 | 4273h |  |  |
| 1124h |  | 2 | 4 | 4277h |  |  |
| 1126h | `_MOV10B` | 2 | 67 | 427Bh |  |  |
| 1128h | `_MOV18` | 2 | 26 | 427Fh, 4283h, 5CBFh |  |  |
| 112Ah | `_MOV8B` | 2 | 3 | 4287h |  |  |
| 112Ch | `_MOV7B` | 2 | 3 | 428Bh, 428Fh |  |  |
| 112Eh | `_MOV6B` | 2 | 1 | 4293h |  |  |
| 1130h | `_MOV5B` | 2 | 1 | 4297h |  |  |
| 1132h | `_MOV4B` | 2 | 1 | 429Bh |  |  |
| 1134h | `_MOV3B` | 2 | 4 | 429Fh |  |  |
| 1136h | `_MOV2B` | 5 | 1 | 42A3h |  |  |
| 113Bh |  | 8 | 1 | 42A7h |  | copie 8 octets de OP2+3 vers OP4+3 |
| 1143h |  | 8 | 5 | 42ABh |  | copie 8 octets de OP1+3 vers OP4+3 |
| 114Bh |  | 5 | 2 | 42AFh |  | copie 8 octets de OP4+3 vers OP1+3 |
| 1150h |  | 8 | 2 | 42B3h |  | copie 8 octets de OP2+3 vers OP1+3 |
| 1158h |  | 8 | 2 | 42B7h |  | copie 7 octets de OP3+3 vers OP2+3 |
| 1160h |  | 8 | 2 | 42BBh |  | copie 7 octets de OP5+3 vers OP1+3 |
| 1168h |  | 8 | 3 | 42BFh |  | copie 7 octets de OP3+3 vers OP1+3 |
| 1170h |  | 8 | 3 | 42C3h |  | copie 8 octets de OP3+3 vers OP1+3 |
| 1178h |  | 5 | 3 | 42C7h |  | copie dans OP3+3 les 7 octets désignés par HL |
| 117Dh | `_OP2TOOP3` | 3 | 10 | 42CBh |  |  |
| 1180h |  | 5 | 1 | 42CFh |  | copie dans OP3 les 11 octets désignés par HL |
| 1185h | `_OP4TOOP6` | 8 | 3 | 42D3h |  |  |
| 118Dh | `_MOV10TOOP1` | 6 | 4 | 42D7h |  |  |
| 1193h |  | 1 | 4 | 42DBh |  |  |
| 1194h | `_MOV10TOOP2` | 6 | 102 | 42DFh |  |  |
| 119Ah | `_MOVFROP1` | 6 | 88 | 42E3h |  |  |
| 11A0h | `_OP4SET1` | 5 | 3 | 42E7h |  |  |
| 11A5h | `_OP3SET1` | 5 | 2 | 42EBh |  |  |
| 11AAh | `_OP2SET8` | 3 | 4 | 42EFh |  |  |
| 11ADh |  | 4 | 2 | 42F3h |  |  |
| 11B1h | `_OP2SET5` | 7 | 2 | 42F7h |  |  |
| 11B8h | `_OP2SET4` | 3 | 2 | 42FBh |  |  |
| 11BBh |  | 4 | 1 | 42FFh |  |  |
| 11BFh | `_OP2SET3` | 3 | 10 | 4303h |  |  |
| 11C2h |  | 4 | 1 | 4307h |  |  |
| 11C6h |  | 1 | 1 | 430Bh |  |  |
| 11C7h | `_op1set1` | 5 | 71 | 430Fh |  |  |
| 11CCh | `_OP1SET4` | 7 | 3 | 4313h |  |  |
| 11D3h | `_OP1SET3` | 7 | 2 | 4317h |  |  |
| 11DAh | `_OP3SET2` | 5 | 3 | 431Bh |  |  |
| 11DFh | `_OP1SET2` | 5 | 6 | 431Fh |  |  |
| 11E4h | `_OP2SET2` | 3 | 4 | 4323h |  |  |
| 11E7h |  | 4 | 1 | 4327h |  |  |
| 11EBh |  | 4 | 5 | 432Bh |  |  |
| 11EFh | `_OP2SET1` | 3 | 28 | 432Fh |  |  |
| 11F2h |  | 2 | 3 | 4333h |  |  |
| 11F4h |  | 8 | 1 | 4337h |  |  |
| 11FCh |  | 1 | 1 | 433Bh |  |  |
| 11FDh |  | 4 | 1 | 433Fh |  |  |
| 1201h |  | 1 | 3 | 4343h |  |  |
| 1202h |  | 1 | 2 | 4347h |  |  |
| 1203h |  | 1 | 1 | 434Bh |  |  |
| 1204h |  | 14 | 2 | 434Fh |  |  |
| 1212h | `_OP4SET0` | 5 | 16 | 4353h |  |  |
| 1217h | `_OP3SET0` | 5 | 3 | 4357h |  |  |
| 121Ch | `_OP2SET0` | 5 | 49 | 435Bh |  |  |
| 1221h | `_OP1SET0` | 3 | 91 | 435Fh |  |  |
| 1224h |  | 3 | 8 | 4363h |  |  |
| 1227h | `_ZEROOP1M` | 5 | 5 | 4367h |  |  |
| 122Ch | `_ZEROOP1` | 5 | 15 | 436Bh |  |  |
| 1231h | `_ZEROOP2` | 5 | 6 | 436Fh |  |  |
| 1236h | `_ZEROOP3` | 3 | 5 | 4373h |  |  |
| 1239h |  | 8 | 2 | 4377h |  |  |
| 1241h |  | 6 | 5 | 437Bh |  |  |
| 1247h |  | 1 | 1 | 437Fh |  |  |
| 1248h |  | 7 | 23 | 4383h |  |  |
| 124Fh |  | 1 | 2 | 4387h |  |  |
| 1250h |  | 5 | 15 | 438Bh |  |  |
| 1255h |  | 6 | 2 | 438Fh |  |  |
| 125Bh |  | 5 | 1 | 4393h |  |  |
| 1260h |  | 3 | 3 | 4397h |  |  |
| 1263h |  | 1 | 1 | 439Bh |  |  |
| 1264h |  | 5 | 2 | 439Fh |  |  |
| 1269h |  | 3 | 7 | 43A3h |  |  |
| 126Ch |  | 1 | 8 | 43A7h |  |  |
| 126Dh |  | 3 | 2 | 43ABh |  |  |
| 1270h |  | 22 | 3 | 43AFh |  |  |
| 1286h |  | 5 | 1 | 43B3h |  |  |
| 128Bh |  | 6 | 6 | 43B7h |  |  |
| 1291h |  | 3 | 2 | 43BBh |  |  |
| 1294h |  | 4 | 2 | 43BFh |  |  |
| 1298h |  | 5 | 1 | 43C3h |  |  |
| 129Dh |  | 3 | 8 | 43C7h |  |  |
| 12A0h |  | 4 | 2 | 43CBh |  |  |
| 12A4h |  | 22 | 1 | 43CFh |  |  |
| 12BAh |  | 3 | 4 | 43D3h | `_OP2` |  |
| 12BDh |  | 5 | 2 | 43D7h |  |  |
| 12C2h |  | 2 | 1 | 43DBh |  |  |
| 12C4h |  | 5 | 4 | 43DFh |  |  |
| 12C9h |  | 5 | 2 | 43E3h |  |  |
| 12CEh |  | 3 | 4 | 43E7h |  |  |
| 12D1h |  | 43 | 1 | 43EBh |  |  |
| 12FCh |  | 19 | 0 |  |  |  |
| 130Fh |  | 2 | 2 | 43EFh |  |  |
| 1311h |  | 2 | 2 | 43F3h |  |  |
| 1313h |  | 1 | 3 | 43F7h |  |  |
| 1314h |  | 10 | 1 | 43FBh |  |  |
| 131Eh |  | 9 | 3 | 43FFh | `_OP2` |  |
| 1327h |  | 4 | 2 | 4403h |  |  |
| 132Bh |  | 8 | 5 | 4407h |  |  |
| 1333h |  | 8 | 2 | 440Bh |  |  |
| 133Bh |  | 8 | 5 | 440Fh |  |  |
| 1343h |  | 5 | 2 | 4413h |  |  |
| 1348h |  | 9 | 2 | 4417h |  |  |
| 1351h |  | 6 | 6 | 441Bh |  |  |
| 1357h |  | 6 | 4 | 441Fh |  |  |
| 135Dh |  | 36 | 2 | 4423h |  |  |
| 1381h |  | 7 | 1 | 4427h |  |  |
| 1388h |  | 5 | 3 | 442Bh | `_OP5` |  |
| 138Dh |  | 11 | 2 | 442Fh |  |  |
| 1398h |  | 16 | 2 | 4433h | `_OP5` |  |
| 13A8h |  | 9 | 3 | 4437h |  |  |
| 13B1h |  | 8 | 3 | 443Bh |  |  |
| 13B9h |  | 5 | 8 | 443Fh |  |  |
| 13BEh |  | 8 | 3 | 4443h |  |  |
| 13C6h |  | 6 | 5 | 4447h |  |  |
| 13CCh |  | 6 | 4 | 444Bh |  |  |
| 13D2h |  | 12 | 1 | 444Fh |  |  |
| 13DEh |  | 6 | 1 | 4453h |  |  |
| 13E4h |  | 6 | 2 | 4457h |  |  |
| 13EAh |  | 19 | 1 | 445Bh |  |  |
| 13FDh |  | 6 | 3 | 445Fh |  |  |
| 1403h |  | 6 | 1 | 4463h |  |  |
| 1409h |  | 9 | 2 | 4467h |  |  |
| 1412h |  | 9 | 3 | 446Bh |  |  |
| 141Bh |  | 5 | 2 | 446Fh |  |  |
| 1420h |  | 8 | 2 | 4473h |  |  |
| 1428h |  | 5 | 6 | 4477h |  |  |
| 142Dh |  | 5 | 8 | 447Bh |  |  |
| 1432h |  | 5 | 6 | 447Fh |  |  |
| 1437h |  | 8 | 2 | 4483h |  |  |
| 143Fh |  | 5 | 15 | 4487h |  |  |
| 1444h |  | 5 | 15 | 448Bh |  |  |
| 1449h |  | 8 | 36 | 448Fh |  |  |
| 1451h |  | 10 | 3 | 4493h |  |  |
| 145Bh |  | 5 | 8 | 4497h | `_OP2M` |  |
| 1460h |  | 3 | 95 | 449Bh | `_OP1M` |  |
| 1463h |  | 2 | 1 | 449Fh |  |  |
| 1465h |  | 5 | 35 | 44A3h | `_OP2M` |  |
| 146Ah |  | 6 | 14 | 44A7h | `_OP1` |  |
| 1470h |  | 6 | 4 | 44ABh | `_OP1M` |  |
| 1476h |  | 6 | 10 | 44AFh | `_OP1` |  |
| 147Ch |  | 3 | 8 | 44B3h |  |  |
| 147Fh |  | 4 | 6 | 44B7h |  |  |
| 1483h |  | 3 | 1 | 44BBh |  |  |
| 1486h |  | 52 | 3 | 44BFh |  |  |
| 14BAh |  | 4 | 4 | 44C3h |  |  |
| 14BEh |  | 1 | 3 | 44C7h |  |  |
| 14BFh |  | 6 | 2 | 44CBh |  |  |
| 14C5h |  | 2 | 1 | 44CFh |  |  |
| 14C7h |  | 1 | 1 | 44D3h |  |  |
| 14C8h |  | 6 | 1 | 44D7h |  |  |
| 14CEh |  | 30 | 1 | 44DBh | `_OP5` |  |
| 14ECh |  | 7 | 1 | 44DFh |  |  |
| 14F3h |  | 5 | 1 |  |  |  |
| 14F8h |  | 5 | 6 | 44E3h |  |  |
| 14FDh |  | 3 | 6 | 44E7h |  | met dans OP2 la constante numéro A de la table 1510h (0 : 180/π, 1 : π/2, 2 : π/4, 3 : log(e), 4 : π, 5 : π/180, 6 : ln(10)) |
| 1500h |  | 16 | 0 |  |  |  |
| 1572h |  | 51 | 2 | 4503h | `_OP1EXPL`, `_OP1EXPM` |  |
| 15A5h |  | 9 | 2 |  |  |  |
| 15AEh |  | 34 | 3 | 4507h |  |  |
| 15D0h |  | 4 | 2 |  |  |  |
| 15D4h |  | 5 | 1 |  |  |  |
| 15D9h |  | 6 | 14 | 450Bh | `_OP2` |  |
| 15DFh |  | 6 | 40 | 450Fh | `_OP1` |  |
| 15E5h |  | 5 | 11 | 4513h |  |  |
| 15EAh |  | 7 | 48 | 4517h |  |  |
| 15F1h |  | 3 | 4 | 451Bh |  |  |
| 15F4h |  | 11 | 6 | 451Fh |  |  |
| 15FFh |  | 8 | 10 | 4523h | `_OP1EXPM` |  |
| 1607h |  | 3 | 10 | 4527h |  | OP1 = OP1 × 10 (exposant + 1), OVERFLOW au dépassement |
| 160Ah |  | 8 | 2 | 452Bh |  |  |
| 1612h |  | 70 | 42 | 452Fh | `_OP1`, `_OP2M`, `_OP2`, `_OP2EXPM`, `_OP1M`, `_OP1EXPM` |  |
| 1658h |  | 13 | 2 |  |  |  |
| 1665h |  | 3 | 20 | 4533h | `_OP1EXPM` |  |
| 1668h |  | 4 | 3 | 4537h |  |  |
| 166Ch |  | 3 | 11 | 453Bh, 453Fh | `_OP1EXPL` |  |
| 166Fh |  | 9 | 1 | 4543h |  |  |
| 1678h |  | 12 | 15 | 4547h |  |  |
| 1684h |  | 5 | 2 | 454Bh |  |  |
| 1689h |  | 5 | 11 | 454Fh |  |  |
| 1695h |  | 4 | 1 | 4553h |  |  |
| 1699h |  | 7 | 31 | 4557h |  |  |
| 16A0h |  | 5 | 5 | 455Bh |  |  |
| 16A5h |  | 5 | 7 | 455Fh |  |  |
| 16AAh |  | 5 | 18 | 4563h |  |  |
| 16AFh |  | 5 | 7 | 4567h |  |  |
| 16B4h |  | 6 | 9 | 456Bh |  | met dans OP1 le nom de la variable θ |
| 16BAh |  | 5 | 5 | 456Fh |  | met dans OP1 le nom de la variable r |
| 16BFh |  | 7 | 13 | 4573h | `_OP1EXPM` | met dans OP1 le nom de la variable x |
| 16C6h |  | 5 | 5 | 4577h |  | met dans OP1 le nom de la variable y |
| 16CBh |  | 5 | 7 | 457Bh |  | met dans OP1 le nom de la variable t |
| 16D0h |  | 7 | 16 | 457Fh |  |  |
| 16D7h |  | 8 | 13 | 4583h |  |  |
| 16DFh |  | 1 | 6 | 4587h |  |  |
| 16E0h |  | 12 | 3 | 458Bh |  |  |
| 16ECh |  | 4 | 17 | 458Fh |  |  |
| 16F0h |  | 6 | 13 | 4593h |  |  |
| 16F6h |  | 5 | 62 | 4597h |  | teste le bit 0 de (IY+0) : éléments complexes |
| 16FBh |  | 5 | 40 | 459Bh |  | lève le bit 0 de (IY+0) : éléments complexes |
| 1700h |  | 6 | 5 | 459Fh | `_OP2EXPM` | compare l'exposant de OP1 à celui de OP2 |
| 1706h |  | 3 | 3 | 45A3h |  | compare l'exposant de OP1 à 1 |
| 1709h |  | 1 | 6 | 45A7h |  |  |
| 170Ah |  | 6 | 2 | 45ABh | `_OP1EXPM` |  |
| 1710h |  | 5 | 4 | 45AFh |  | compare l'exposant de OP1 à -1 : retenue sous 0,1 |
| 1715h |  | 5 | 2 | 45B3h |  |  |
| 171Ah |  | 7 | 21 | 45B7h |  |  |
| 1721h |  | 7 | 23 | 45BBh |  |  |
| 1728h |  | 5 | 15 | 45BFh |  | teste le bit 5 de (IY+29h) |
| 172Dh |  | 5 | 21 | 45C3h |  | baisse le bit 0 de (IY+0) : éléments réels |
| 1732h |  | 7 | 2 | 45C7h |  |  |
| 1739h |  | 5 | 2 | 45CBh |  |  |
| 173Eh |  | 5 | 3 | 45CFh |  |  |
| 1743h |  | 3 | 5 | 45D3h |  |  |
| 1746h |  | 6 | 4 | 45D7h |  |  |
| 174Ch |  | 8 | 13 | 45DBh |  | Z si le type est une équation : 0Ah ou 14h |
| 1754h |  | 8 | 4 | 45DFh |  |  |
| 175Ch |  | 5 | 61 | 45E3h |  |  |
| 1761h |  | 3 | 24 | 45E7h |  |  |
| 1764h |  | 5 | 27 | 45EBh |  |  |
| 1769h |  | 14 | 2 | 45EFh |  |  |
| 1777h |  | 7 | 6 | 45F3h |  |  |
| 177Eh |  | 6 | 3 | 45F7h |  |  |
| 1784h |  | 6 | 44 | 45FBh |  |  |
| 178Ah |  | 9 | 31 | 45FFh |  |  |
| 1793h |  | 6 | 1 | 4603h |  |  |
| 1799h |  | 6 | 61 | 4607h, 5EF1h |  |  |
| 179Fh |  | 14 | 3 | 460Bh |  |  |
| 17ADh |  | 6 | 8 | 460Fh |  |  |
| 17B3h |  | 5 | 6 | 4613h |  |  |
| 17B8h |  | 28 | 10 | 4617h |  |  |
| 17D4h |  | 60 | 27 | 461Bh | `_OP2`, `_OP2M` |  |
| 1810h |  | 12 | 0 |  |  |  |
| 181Ch |  | 2 | 0 |  |  |  |
| 181Eh |  | 25 | 3 |  |  |  |
| 1837h |  | 20 | 3 | 461Fh |  |  |
| 184Bh |  | 7 | 1 |  | port 5 |  |
| 1852h |  | 5 | 4 | 4623h |  |  |
| 1857h |  | 24 | 2 | 4627h |  |  |
| 186Fh |  | 17 | 2 | 462Bh |  |  |
| 1880h | `_load_ram_ahl` | 8 | 47 | 462Fh | port 6 |  |
| 1888h |  | 70 | 6 | 4633h |  |  |
| 18CEh | `_inc_ptr_ahl` | 9 | 155 | 4637h |  |  |
| 18D7h | `_dec_ptr_ahl` | 11 | 56 | 463Bh |  |  |
| 18E2h | `_inc_ptr_bde` | 13 | 60 | 463Fh |  |  |
| 18EFh | `_dec_ptr_dbe` | 18 | 8 | 4643h |  |  |
| 1901h | `_SET_ABS_SRC_ADDR` | 7 | 118 | 4647h | `_ABS_SRC_ADDR` |  |
| 1908h |  | 7 | 12 | 464Bh |  | rend dans A et HL les trois octets rangés en D29Dh |
| 190Fh | `_SET_MM_NUM_BYTES` | 7 | 35 | 464Fh | `_MM_NUM_BYTES` |  |
| 1916h |  | 41 | 5 | 4653h | `_OP1EXPM` |  |
| 193Fh |  | 28 | 2 | 4657h | `_OP1` |  |
| 1985h |  | 4 | 1 | 465Bh |  |  |
| 1996h |  | 9 | 8 | 465Fh |  | rend les résultats statistiques périmés si OP1 désigne xStat, yStat ou fStat |
| 199Fh |  | 33 | 7 | 4663h |  | rend les résultats statistiques périmés : 0Bh dans les 32 cases, suppression de PRegC |
| 19C0h |  | 5 | 16 | 4667h |  |  |
| 19E8h |  | 24 | 10 | 467Fh |  | octet de l'axe horizontal selon le format du champ |
| 1A00h |  | 25 | 9 | 4683h |  | octet de l'axe vertical selon le format du champ |
| 1A19h |  | 5 | 6 | 4687h |  | met dans OP1 le nom de l'image FldPic |
| 1A26h |  | 25 | 7 | 468Bh | `_OP1EXPM` |  |
| 1A3Fh |  | 4 | 2 | 468Fh |  |  |
| 1A43h |  | 116 | 5 | 4693h | `_OP2` |  |
| 1AB7h |  | 20 | 13 | 4697h |  | adresse du cinquième octet de l'entrée d'une variable (numéro d'équation attachée) ; 0 pour une variable temporaire |
| 1ACBh |  | 46 | 3 | 469Bh | `_curRow` |  |
| 1B0Eh |  | 3 | 8 | 469Fh |  | reconnaît un nom d'équation des graphes dans OP1 (r, Q, x, y...) |
| 1B11h |  | 70 | 2 | 46A3h |  |  |
| 1B62h |  | 70 | 4 | 46ABh |  | le programme peut-il s'ouvrir dans l'éditeur ? Z (refus) pour un assembleur compilé, 8Eh 28h ou 8Eh 29h |
| 1BA8h |  | 33 | 3 | 46AFh |  | C = 0 si les données commencent par 8Eh 27h, 28h ou 29h (programme assembleur) ; A = second octet |
| 1BC9h |  | 28 | 4 | 46B3h |  | saute un jeton d'application (8Eh 32h) dans le texte d'un programme |
| 1BE5h |  | 19 | 1 | 46B7h |  | saute à l'entrée de la table HL choisie par le numéro de fonction (D623h) |
| 1BF8h |  | 35 | 5 | 46BBh |  | rend dans AHL la mémoire libre : bas de la table des variables (D29Ah) moins fin des données (D29Dh), moins 2 |
| 1C1Bh | `_dec_ptr_ade` | 6 | 3 | 46BFh |  |  |
| 1C21h | `_GETB_AHL` | 5 | 118 | 46C3h |  |  |
| 1C26h |  | 21 | 23 | 46C7h |  |  |
| 1C3Bh | `_FINDSYM` | 103 | 3 | 46CBh | `_OP1EXPL`, `_OP1EXPM`, `_OP1EXT`, `_OP1` |  |
| 1CA2h |  | 122 | 1 |  | `_OP1`, `_OP1M`, `_OP1EXPM` |  |
| 1D1Ch |  | 30 | 0 |  |  |  |
| 1D3Ah |  | 14 | 1 |  |  |  |
| 1D48h |  | 14 | 12 | 46CFh |  |  |
| 1D56h |  | 50 | 3 | 46D3h |  |  |
| 1D88h |  | 29 | 19 | 46D7h |  |  |
| 1DA5h |  | 64 | 6 | 46DBh |  |  |
| 1DE5h |  | 31 | 8 |  | `_OP1M`, `_OP1EXPM` | fabrique en OP1 un nom de variable temporaire : $ suivi du compteur D293h, augmenté de 1 |
| 1E04h |  | 83 | 1 | 46DFh | `_OP4` |  |
| 1E57h |  | 15 | 4 | 46E3h | `_OP1EXPM` |  |
| 1E66h |  | 6 | 2 |  |  |  |
| 1E6Ch |  | 23 | 1 |  | `_OP1` |  |
| 1E83h |  | 61 | 2 | 46E7h | `_OP2EXPM`, `_OP1EXPL`, `_OP1EXPM`, `_OP1M`, `_OP1` |  |
| 1EC0h | `_CREATEREAL` | 6 | 6 | 46EBh |  |  |
| 1EC6h | `_CREATERCONST` | 4 | 3 | 46EFh |  |  |
| 1ECAh | `_CREATECCONST` | 4 | 2 | 46F3h |  |  |
| 1ECEh | `_CREATECPLX` | 7 | 2 | 46F7h |  |  |
| 1ED5h |  | 9 | 5 | 46FBh |  |  |
| 1EDEh | `_CREATERVECT` | 36 | 5 | 46FFh | `_OP4` |  |
| 1F02h |  | 9 | 4 | 4703h |  |  |
| 1F0Bh | `_CREATECVECT` | 8 | 3 | 4707h |  |  |
| 1F13h |  | 5 | 15 | 470Bh |  |  |
| 1F18h | `_CREATERLIST` | 34 | 18 | 470Fh |  |  |
| 1F3Ah |  | 5 | 5 | 4713h |  |  |
| 1F3Fh | `_CREATECLIST` | 6 | 3 | 4717h |  |  |
| 1F45h |  | 5 | 14 | 471Bh |  |  |
| 1F4Ah | `_CREATERMAT` | 8 | 7 | 471Fh |  |  |
| 1F52h |  | 5 | 8 | 4723h |  |  |
| 1F57h | `_CREATECMAT` | 9 | 4 | 4727h |  |  |
| 1F60h |  | 5 | 8 | 472Bh |  |  |
| 1F65h | `_CREATESTRNG` | 15 | 5 | 472Fh |  |  |
| 1F74h |  | 5 | 5 | 4733h |  |  |
| 1F79h | `_CREATEEQU` | 4 | 17 | 4737h |  |  |
| 1F7Dh | `_CREATEPICT` | 7 | 2 | 473Bh |  |  |
| 1F84h |  | 4 | 2 | 473Fh |  |  |
| 1F88h |  | 4 | 2 | 4743h |  |  |
| 1F8Ch |  | 4 | 2 | 4747h |  |  |
| 1F90h |  | 4 | 2 | 474Bh |  |  |
| 1F94h | `_CREATEPROG` | 4 | 5 | 474Fh |  |  |
| 1F98h |  | 10 | 4 | 4753h | `_OP1` |  |
| 1FA2h |  | 65 | 8 | 4757h | `_OP4` |  |
| 1FE3h |  | 34 | 3 | 475Bh |  | retire un bloc de données de la mémoire en faisant descendre ce qui suit |
| 2005h | `_delvar` | 4 | 52 | 475Fh, 60B7h |  | supprime une variable (entrée de table et données), puis l'équation qui lui est attachée |
| 2009h |  | 63 | 2 | 4763h | `_OP1M` |  |
| 2048h |  | 33 | 1 |  |  | retire l'entrée d'une variable de la table, puis ses données |
| 2069h |  | 15 | 0 |  |  |  |
| 2078h |  | 4 | 0 |  |  |  |
| 207Ch |  | 5 | 6 | 4767h |  |  |
| 2081h |  | 8 | 2 | 476Bh |  |  |
| 2089h |  | 3 | 1 | 476Fh |  |  |
| 208Ch |  | 26 | 1 | 4773h |  |  |
| 20EEh |  | 11 | 3 | 4777h |  |  |
| 20F9h |  | 3 | 3 | 477Bh |  |  |
| 20FCh |  | 4 | 0 |  |  |  |
| 2100h |  | 68 | 15 | 477Fh |  |  |
| 2144h |  | 18 | 28 | 4783h, 5DABh |  | empile B puis C sur la pile des opérateurs |
| 2156h |  | 27 | 6 | 4787h |  |  |
| 2171h |  | 9 | 24 | 478Bh |  |  |
| 217Ah |  | 21 | 9 | 478Fh |  | empile A sur la pile des opérateurs |
| 218Fh |  | 7 | 17 | 4793h |  | retire le sommet de la pile des opérateurs et le rend dans A |
| 2196h |  | 16 | 2 | 4797h | `_OP5` |  |
| 21A6h |  | 16 | 12 | 479Bh | `_OP3` |  |
| 21B6h |  | 12 | 61 | 479Fh, 59B0h |  | reprise après une erreur, filet posé en 0D:57B0 |
| 21C2h |  | 5 | 12 | 47A3h |  |  |
| 21C7h |  | 5 | 7 | 47A7h |  |  |
| 21CCh |  | 5 | 13 | 47ABh |  |  |
| 21D1h |  | 5 | 27 | 47AFh |  |  |
| 21D6h |  | 5 | 53 | 47B3h |  |  |
| 21DBh |  | 3 | 117 | 47B7h |  |  |
| 21DEh |  | 5 | 2 | 47BBh |  |  |
| 21E3h |  | 3 | 23 | 47BFh |  |  |
| 21E6h |  | 3 | 3 | 47C3h |  |  |
| 21E9h |  | 7 | 1 | 47C7h |  |  |
| 21F0h |  | 3 | 22 | 47CBh |  |  |
| 21F3h |  | 3 | 51 | 47CFh |  |  |
| 21F6h |  | 8 | 3 | 47D3h |  |  |
| 21FEh |  | 4 | 4 | 47D7h |  |  |
| 2202h |  | 11 | 16 | 47DBh |  |  |
| 220Dh |  | 2 | 23 | 47DFh |  |  |
| 220Fh | `_RAM_PAGE_1` | 7 | 8 | 47E3h | port 6 |  |
| 2216h |  | 5 | 7 | 47E7h |  | charge le sommet de la seconde pile interne (D291h) |
| 221Bh |  | 5 | 8 | 47EBh |  |  |
| 2220h |  | 5 | 16 | 47EFh |  | charge le sommet de la première pile interne (D28Dh) |
| 2225h | `_RAM_PAGE_7` | 5 | 65 | 47F3h, 61DAh |  |  |
| 222Ah |  | 3 | 1 | 47F7h |  |  |
| 222Dh |  | 9 | 14 | 47FBh |  |  |
| 2236h |  | 5 | 15 | 47FFh |  |  |
| 223Bh |  | 5 | 8 | 4803h |  |  |
| 2240h |  | 5 | 53 | 4807h |  |  |
| 2245h |  | 5 | 18 | 480Bh |  |  |
| 224Ah |  | 5 | 28 | 480Fh |  |  |
| 224Fh |  | 3 | 211 | 4813h |  |  |
| 2252h |  | 26 | 6 | 4817h |  |  |
| 226Ch |  | 14 | 2 | 481Bh | `_OP5` |  |
| 227Ah |  | 19 | 7 | 481Fh | `_OP3`, `_OP4` |  |
| 228Dh |  | 5 | 10 | 4823h |  |  |
| 2292h |  | 10 | 5 | 4827h |  | range OP1 sur la pile des valeurs |
| 229Ch |  | 3 | 86 | 482Bh |  |  |
| 229Fh |  | 20 | 2 | 482Fh |  |  |
| 22B3h |  | 21 | 4 | 4833h |  |  |
| 22C8h |  | 12 | 2 | 4837h |  |  |
| 22D4h |  | 10 | 1 | 483Bh |  | copie dans OP1 la valeur placée en 12e position depuis le sommet de la pile des valeurs |
| 22DEh |  | 3 | 2 | 483Fh |  | copie dans OP1 la valeur placée en 7e position depuis le sommet de la pile des valeurs |
| 22E1h |  | 7 | 1 | 4843h |  |  |
| 22E8h |  | 10 | 3 | 4847h |  | copie dans OP1 la valeur placée en 9e position depuis le sommet de la pile des valeurs |
| 22F2h |  | 3 | 3 | 484Bh |  |  |
| 22F5h |  | 3 | 7 | 484Fh |  | copie dans OP1 la valeur placée en 6e position depuis le sommet de la pile des valeurs |
| 22F8h |  | 7 | 3 | 4853h |  |  |
| 22FFh |  | 10 | 7 | 4857h |  | copie dans OP2 la valeur placée en 5e position depuis le sommet de la pile des valeurs |
| 2309h |  | 10 | 3 | 485Bh |  | copie dans OP2 la valeur placée en 6e position depuis le sommet de la pile des valeurs |
| 2313h |  | 5 | 1 | 485Fh |  | copie dans OP6 la valeur placée en 4e position depuis le sommet de la pile des valeurs |
| 2318h |  | 5 | 2 | 4863h |  | copie dans OP6 la valeur placée en 3e position depuis le sommet de la pile des valeurs |
| 231Dh |  | 3 | 13 | 4867h |  | copie dans OP2 la valeur placée en 4e position depuis le sommet de la pile des valeurs |
| 2320h |  | 2 | 0 |  |  | utilisée seulement par `_PDspGrph` |
| 2322h |  | 3 | 4 | 486Bh |  |  |
| 2325h |  | 3 | 28 | 486Fh |  | copie dans OP1 la valeur placée en 4e position depuis le sommet de la pile des valeurs |
| 2328h |  | 3 | 1 | 4873h |  |  |
| 232Bh |  | 4 | 1 | 4877h |  |  |
| 232Fh |  | 5 | 14 | 487Bh |  | copie dans OP1 la valeur placée en 5e position depuis le sommet de la pile des valeurs |
| 2334h |  | 7 | 2 | 487Fh |  | copie dans OP3 la valeur placée en 3e position depuis le sommet de la pile des valeurs |
| 233Bh |  | 5 | 1 | 4883h |  |  |
| 2340h |  | 5 | 5 | 4887h |  |  |
| 2345h |  | 5 | 8 | 488Bh |  |  |
| 234Ah |  | 5 | 13 | 488Fh |  |  |
| 234Fh |  | 5 | 64 | 4893h |  |  |
| 2354h |  | 3 | 101 | 4897h |  |  |
| 2357h |  | 3 | 2 | 489Bh |  |  |
| 235Ah |  | 2 | 1 | 489Fh |  |  |
| 235Ch |  | 12 | 4 | 48A3h |  |  |
| 2368h |  | 3 | 2 | 48A7h |  |  |
| 236Bh |  | 5 | 7 | 48ABh |  | copie dans OP3 la valeur placée en 2e position depuis le sommet de la pile des valeurs |
| 2370h |  | 5 | 35 | 48AFh |  | copie dans OP2 la valeur placée en 2e position depuis le sommet de la pile des valeurs |
| 2375h |  | 3 | 4 | 48B3h |  |  |
| 2378h |  | 3 | 71 | 48B7h |  | copie dans OP1 la valeur placée en 2e position depuis le sommet de la pile des valeurs |
| 237Bh |  | 3 | 5 | 48BBh |  |  |
| 237Eh |  | 4 | 1 | 48BFh |  |  |
| 2382h |  | 5 | 27 | 48C3h |  | copie dans OP2 la valeur placée en 3e position depuis le sommet de la pile des valeurs |
| 2387h |  | 3 | 51 | 48C7h |  | copie dans OP1 la valeur placée en 3e position depuis le sommet de la pile des valeurs |
| 238Ah |  | 3 | 3 | 48CBh |  |  |
| 238Dh |  | 4 | 1 | 48CFh |  |  |
| 2391h |  | 5 | 3 | 48D3h |  |  |
| 2396h |  | 5 | 10 | 48D7h |  |  |
| 239Bh |  | 5 | 2 | 48DBh |  |  |
| 23A0h |  | 3 | 48 | 48DFh |  |  |
| 23A3h |  | 3 | 4 | 48E3h |  |  |
| 23A6h |  | 2 | 1 | 48E7h |  |  |
| 23A8h |  | 13 | 3 | 48EBh |  |  |
| 23B5h |  | 5 | 1 | 48EFh |  |  |
| 23BAh |  | 3 | 2 | 48F3h |  |  |
| 23BDh |  | 3 | 33 | 48F7h |  |  |
| 23C0h |  | 3 | 3 | 48FBh |  |  |
| 23C3h |  | 4 | 1 | 48FFh |  |  |
| 23C7h |  | 5 | 2 | 4903h |  |  |
| 23CCh |  | 5 | 1 | 4907h |  |  |
| 23D1h |  | 5 | 2 | 490Bh |  |  |
| 23D6h |  | 3 | 22 | 490Fh |  |  |
| 23D9h |  | 3 | 2 | 4913h |  |  |
| 23DCh |  | 4 | 1 | 4917h |  |  |
| 23E0h |  | 5 | 1 | 491Bh |  |  |
| 23E5h |  | 3 | 2 | 491Fh |  |  |
| 23E8h |  | 3 | 18 | 4923h |  |  |
| 23EBh |  | 3 | 3 | 4927h |  |  |
| 23EEh |  | 4 | 1 | 492Bh |  |  |
| 23F2h |  | 3 | 5 | 492Fh |  |  |
| 23F5h |  | 3 | 1 | 4933h |  |  |
| 23F8h |  | 4 | 1 | 4937h |  |  |
| 23FCh |  | 10 | 2 | 493Bh |  |  |
| 2406h |  | 10 | 2 | 493Fh |  |  |
| 2410h |  | 10 | 2 | 4943h |  |  |
| 241Ah |  | 7 | 17 | 4947h |  |  |
| 2421h |  | 12 | 3 |  |  |  |
| 242Dh |  | 8 | 6 | 494Bh |  |  |
| 2435h |  | 11 | 3 |  |  |  |
| 2440h |  | 46 | 1 | 494Fh | `_curRow` | affiche « Enter self test?     1.6 » |
| 246Eh |  | 55 | 1 | 4953h | `_curRow` |  |
| 24A5h |  | 19 | 5 | 4957h |  |  |
| 24B8h |  | 8 | 6 | 495Bh |  |  |
| 24C0h |  | 7 | 5 | 495Fh |  |  |
| 24C7h |  | 38 | 15 | 4963h, 592Eh, 5CC8h |  |  |
| 24EDh |  | 3 | 4 | 4967h |  | adresse et masque du bit A du tableau CF8Bh (numéros d'équations attachées) |
| 24F0h |  | 27 | 10 | 496Bh |  |  |
| 2913h |  | 8 | 1 | 4973h | port 5 |  |
| 291Bh |  | 15 | 1 | 4976h | port 5 |  |
| 292Ah |  | 6 | 2 | 4979h, 56BBh |  | relais vers 0C:596B |
| 2930h |  | 6 | 1 | 56B0h |  | relais vers 0C:528F |
| 2936h |  | 6 | 1 | 56B4h |  | relais vers 0C:53AA |
| 293Ch |  | 12 | 1 | 56ACh |  | routine de contexte, rangée comme cinquième routine en 0B:74C7 ; routine de contexte, rangée comme cinquième routine en 0B:76AF |
| 2948h |  | 12 | 6 |  |  |  |
| 2954h |  | 6 | 2 |  |  | relais vers 0C:570E |
| 295Ah |  | 6 | 1 |  |  | relais vers 0C:568D |
| 2960h |  | 6 | 1 |  |  | relais vers 0C:56E5 |
| 2966h |  | 6 | 1 | 567Ah |  | relais vers 0B:7435 |
| 296Ch |  | 6 | 1 | 567Dh |  | relais vers 0B:74A7 |
| 2972h |  | 6 | 2 | 5681h |  | relais vers 0B:7574 |
| 2978h |  | 6 | 3 | 5685h |  | relais vers 0B:785C |
| 297Eh |  | 6 | 3 | 5689h |  | relais vers 0B:785F |
| 2984h |  | 6 | 1 | 568Dh |  | routine de contexte, rangée comme sixième routine en 0C:514D ; relais vers 0B:7946 |
| 298Ah |  | 6 | 2 | 5691h |  | relais vers 0B:7ABD |
| 2990h |  | 6 | 1 | 5695h |  | relais vers 0B:7B4B |
| 2996h |  | 6 | 1 | 5657h |  | relais vers 0B:6656 |
| 299Ch |  | 6 | 2 | 56CDh |  | relais vers 0C:6596 |
| 29A2h |  | 6 | 3 | 56D5h |  | relais vers 0C:6615 |
| 29A8h |  | 6 | 3 | 56D1h |  | relais vers 0C:65A0 |
| 29AEh |  | 6 | 2 | 56C9h |  | relais vers 0C:6408 |
| 29B4h |  | 6 | 3 | 561Ch |  | routine de contexte, rangée comme troisième routine en 0B:74C1 ; routine de contexte, rangée comme troisième routine en 0C:53E3 ; routine de contexte, rangée comme troisième routine en 0B:76A9 ; relais vers 0B:4F37 |
| 29BAh |  | 6 | 2 |  |  | relais vers 0D:5A70 |
| 29C0h |  | 6 | 2 |  |  | relais vers 0D:57F9 |
| 29C6h |  | 6 | 8 |  |  | relais vers 0D:5A40 |
| 29CCh |  | 6 | 1 | 5548h |  | relais vers 0A:537F |
| 29D2h |  | 6 | 2 | 53CEh |  | relais vers 09:5ED7 |
| 29D8h |  | 6 | 2 | 5410h |  | relais vers 09:601D |
| 29DEh |  | 6 | 2 | 5432h |  | relais vers 09:61E3 |
| 29E4h |  | 6 | 5 | 543Ah |  | relais vers 09:6276 |
| 29EAh |  | 6 | 2 | 55EDh |  | relais vers 0B:4274 |
| 29F0h |  | 6 | 1 |  |  | relais vers 0D:58BA |
| 29F6h |  | 6 | 1 | 537Dh |  | relais vers 09:4817 |
| 29FCh |  | 6 | 2 | 5381h |  | relais vers 09:4855 |
| 2A02h |  | 6 | 1 | 571Ch |  | relais vers 09:5418 |
| 2A08h |  | 6 | 2 | 555Fh |  | relais vers 0A:5B4F |
| 2A0Eh |  | 6 | 2 | 5643h |  | relais vers 0B:614A |
| 2A14h |  | 6 | 3 | 56D9h |  | relais vers 0C:66E5 |
| 2A1Ah |  | 6 | 2 | 527Dh |  | relais vers 08:470E |
| 2A20h |  | 6 | 4 | 52D5h |  | relais vers 08:5002 |
| 2A26h |  | 6 | 2 | 51C9h |  | relais vers 07:63AD |
| 2A2Ch |  | 6 | 1 |  |  | relais vers 0D:59FB |
| 2A32h |  | 6 | 3 | 515Fh |  | relais vers 07:4889 |
| 2A38h |  | 6 | 2 | 5163h |  | relais vers 07:4895 |
| 2A3Eh |  | 6 | 1 | 5167h |  | relais vers 07:48B4 |
| 2A44h |  | 6 | 1 | 516Ah |  | relais vers 07:48C2 |
| 2A4Ah |  | 6 | 1 | 5171h |  | relais vers 07:48D0 |
| 2A50h |  | 6 | 1 | 5178h |  | relais vers 07:48DE |
| 2A56h |  | 6 | 1 | 517Fh |  | relais vers 07:48EC |
| 2A5Ch |  | 6 | 1 | 5186h |  | relais vers 07:48FA |
| 2A62h |  | 6 | 2 | 519Dh |  | relais vers 07:5576 |
| 2A68h |  | 6 | 2 | 51ADh |  | relais vers 07:5793 |
| 2A6Eh |  | 6 | 3 | 51B1h |  | relais vers 07:5797 |
| 2A74h |  | 6 | 8 | 51B5h |  | relais vers 07:5798 |
| 2A7Ah |  | 6 | 3 | 5201h |  | relais vers 08:4476 |
| 2A80h |  | 6 | 2 | 5676h |  | relais vers 0B:7388 |
| 2A86h |  | 6 | 3 | 5107h |  | relais vers 07:4057 |
| 2A8Ch |  | 6 | 4 | 510Bh |  | relais vers 07:40A9 |
| 2A92h |  | 6 | 3 | 510Fh |  | relais vers 07:410C |
| 2A98h |  | 6 | 3 | 5117h |  | relais vers 07:4198 |
| 2A9Eh |  | 6 | 2 | 5133h |  | relais vers 07:43DC |
| 2AA4h |  | 6 | 2 | 5137h |  | relais vers 07:4443 |
| 2AAAh |  | 6 | 2 | 5153h |  | relais vers 07:4620 |
| 2AB0h |  | 6 | 7 | 5157h |  | relais vers 07:4682 |
| 2AB6h |  | 6 | 1 | 4125h |  | relais vers 07:4765 |
| 2ABCh |  | 6 | 3 | 53B6h |  | relais vers 09:5E44 |
| 2AC2h |  | 6 | 6 | 5618h |  | relais vers 0B:4F1E |
| 2AC8h |  | 6 | 2 | 50C1h |  | relais vers 06:73E2 |
| 2ACEh |  | 6 | 2 | 50D1h |  | relais vers 06:7B19 |
| 2AD4h |  | 6 | 2 | 50D5h |  | relais vers 06:7B1E |
| 2ADAh |  | 6 | 4 | 5628h |  | relais vers 0B:502D |
| 2AE0h |  | 6 | 3 | 5351h |  | relais vers 08:6271 |
| 2AE6h |  | 6 | 3 | 5369h |  | relais vers 08:7D35 |
| 2AECh |  | 6 | 2 | 51A1h |  | relais vers 07:566B |
| 2AF2h |  | 6 | 1 | 50B2h |  | relais vers 06:714E |
| 2AF8h |  | 6 | 1 | 50B5h |  | relais vers 06:7177 |
| 2AFEh |  | 6 | 1 | 50BBh |  | relais vers 06:719B |
| 2B04h |  | 6 | 1 | 50B8h |  | relais vers 06:719B |
| 2B0Ah |  | 6 | 2 | 56A8h |  | relais vers 0C:507E |
| 2B10h |  | 6 | 2 | 5620h |  | relais vers 0B:4FE8 |
| 2B16h |  | 6 | 1 | 5609h |  | relais vers 0B:4CDC |
| 2B1Ch |  | 6 | 6 | 512Fh |  | relais vers 07:43A6 |
| 2B22h |  | 6 | 7 | 512Bh |  | relais vers 07:436A |
| 2B28h |  | 6 | 2 | 562Ch |  | relais vers 0B:5037 |
| 2B2Eh |  | 6 | 1 |  |  | relais vers 0C:5656 |
| 2B34h |  | 6 | 3 | 5095h |  | relais vers 06:61B8 |
| 2B3Ah |  | 6 | 5 | 5099h |  | relais vers 06:6202 |
| 2B40h |  | 12 | 2 | 509Dh |  |  |
| 2B4Ch |  | 6 | 2 | 5460h |  | relais vers 09:6510 |
| 2B52h |  | 6 | 2 | 51C1h |  | relais vers 07:6213 |
| 2B58h |  | 6 | 1 | 55F1h |  | relais vers 0B:4310 |
| 2B5Eh |  | 12 | 2 | 5426h |  |  |
| 2B6Ah |  | 6 | 2 | 5067h |  | relais vers 06:5B4C |
| 2B70h |  | 6 | 4 | 5083h |  | relais vers 06:5DD5 |
| 2B76h |  | 6 | 4 | 507Bh |  | relais vers 06:5D7E |
| 2B7Ch |  | 6 | 5 | 5446h |  | relais vers 09:6291 |
| 2B82h |  | 6 | 4 | 53FEh |  | relais vers 09:5FA3 |
| 2B88h |  | 6 | 6 | 5405h |  | relais vers 09:5FDA |
| 2B8Eh |  | 6 | 9 | 53C2h |  | relais vers 09:5E9C |
| 2B94h |  | 6 | 3 | 541Ch |  | relais vers 09:60D3 |
| 2B9Ah |  | 6 | 16 | 51DDh |  | relais vers 07:67E2 |
| 2BA0h |  | 6 | 7 | 53C6h |  | relais vers 09:5EAF |
| 2BA6h |  | 6 | 9 | 5442h |  | relais vers 09:6289 |
| 2BACh |  | 6 | 6 | 5624h |  | routine de contexte, rangée comme troisième routine en 0B:7450 ; routine de contexte, rangée comme troisième routine en 06:5765 ; relais vers 0B:501D |
| 2BB2h |  | 6 | 2 | 5091h |  | relais vers 06:618F |
| 2BB8h |  | 6 | 5 | 5191h |  | relais vers 07:4FA2 |
| 2BBEh |  | 6 | 6 | 5195h |  | relais vers 07:51E0 |
| 2BC4h |  | 6 | 3 | 5605h |  | relais vers 0B:4C91 |
| 2BCAh |  | 6 | 1 | 50CDh |  | relais vers 06:7AD3 |
| 2BD0h |  | 6 | 2 | 5189h |  | relais vers 07:491E |
| 2BD6h |  | 6 | 3 | 505Ch |  | relais vers 06:55C6 |
| 2BDCh |  | 6 | 27 | 53D2h |  | relais vers 09:5EE0 |
| 2BE2h |  | 6 | 6 | 53F0h |  | relais vers 09:5F76 |
| 2BE8h |  | 6 | 5 | 53FAh |  | relais vers 09:5F92 |
| 2BEEh |  | 6 | 4 | 544Eh |  | relais vers 09:62F5 |
| 2BF4h |  | 6 | 2 | 5414h |  | relais vers 09:6032 |
| 2BFAh |  | 6 | 2 | 53BAh |  | relais vers 09:5E72 |
| 2C00h |  | 6 | 43 | 53AEh |  | relais vers 09:5E07 |
| 2C06h |  | 6 | 10 | 53AAh |  | relais vers 09:5DF2 |
| 2C0Ch |  | 6 | 2 | 4FACh |  | relais vers 06:4B1F |
| 2C12h |  | 6 | 2 | 4FB0h |  | relais vers 06:4BA1 |
| 2C18h |  | 6 | 2 | 4FB4h |  | relais vers 06:4BA5 |
| 2C1Eh |  | 6 | 1 | 4FCCh |  | relais vers 06:4BF1 |
| 2C24h |  | 6 | 2 | 4FD7h |  | relais vers 06:4CB1 |
| 2C2Ah |  | 6 | 2 | 4FE7h |  | relais vers 06:4D16 |
| 2C30h |  | 6 | 2 | 4FEBh |  | relais vers 06:4D28 |
| 2C36h |  | 6 | 3 | 4FEFh |  | relais vers 06:4D41 |
| 2C3Ch |  | 6 | 6 | 4FF3h |  | relais vers 06:4D5E |
| 2C42h |  | 6 | 11 | 4FF7h |  | relais vers 06:4E27 |
| 2C48h |  | 6 | 2 | 5007h |  | relais vers 06:4EB7 |
| 2C4Eh |  | 6 | 3 | 500Bh |  | relais vers 06:4EBF |
| 2C54h |  | 6 | 1 | 500Fh, 6152h |  | relais vers 06:4EC4 |
| 2C5Ah |  | 6 | 8 | 5012h, 5EDDh, 61EDh |  | relais vers 06:4EFD |
| 2C60h |  | 6 | 5 | 501Eh |  | relais vers 06:4FA2 |
| 2C66h |  | 6 | 2 | 5022h |  | relais vers 06:4FA5 |
| 2C6Ch |  | 6 | 1 | 5026h |  | relais vers 06:4FB9 |
| 2C72h |  | 6 | 1 | 5029h |  | relais vers 06:4FC7 |
| 2C78h |  | 6 | 1 | 5030h |  | relais vers 06:4FD7 |
| 2C7Eh |  | 6 | 1 | 5034h |  | relais vers 06:4FE4 |
| 2C84h |  | 6 | 3 | 503Ch |  | relais vers 06:5088 |
| 2C8Ah |  | 6 | 1 | 5040h |  | relais vers 06:508C |
| 2C90h |  | 6 | 1 | 504Ah |  | relais vers 06:50CC |
| 2C96h |  | 6 | 4 | 4FD0h, 6098h |  | relais vers 06:4C5F |
| 2C9Ch |  | 6 | 6 | 4FC0h |  | relais vers 06:4BBF |
| 2CA2h |  | 6 | 2 | 5634h |  | relais vers 0B:5086 |
| 2CA8h |  | 6 | 4 | 4FB8h |  | relais vers 06:4BB4 |
| 2CAEh |  | 6 | 2 | 560Ch |  | relais vers 0B:4D3B |
| 2CB4h |  | 6 | 4 | 50C9h |  | relais vers 06:78DA |
| 2CBAh |  | 6 | 3 | 4FDBh |  | relais vers 06:4CE8 |
| 2CC0h |  | 6 | 3 | 5003h |  | relais vers 06:4EB3 |
| 2CC6h |  | 6 | 3 | 4FDFh |  | relais vers 06:4CFC |
| 2CCCh |  | 6 | 4 | 4FFFh, 6128h |  | relais vers 06:4EAC |
| 2CD2h |  | 6 | 2 | 507Fh |  | relais vers 06:5DD2 |
| 2CD8h |  | 6 | 1 | 50EDh |  | relais vers 06:7C1A |
| 2CDEh |  | 6 | 1 | 5059h |  | relais vers 06:537A |
| 2CE4h |  | 6 | 6 | 5087h |  | relais vers 06:5DEA |
| 2CEAh |  | 6 | 3 | 50E9h |  | relais vers 06:7C05 |
| 2CF0h |  | 6 | 5 | 514Fh |  | relais vers 07:456F |
| 2CF6h |  | 6 | 10 | 4FFBh |  | relais vers 06:4E82 |
| 2CFCh |  | 6 | 2 | 50C5h |  | relais vers 06:75C8 |
| 2D02h |  | 6 | 6 | 4FC4h |  | relais vers 06:4BCA |
| 2D08h |  | 6 | 3 | 4FBCh |  | relais vers 06:4BB7 |
| 2D0Eh |  | 6 | 4 | 5038h |  | routine de contexte, rangée comme quatrième routine en 06:576B ; relais vers 06:5084 |
| 2D14h |  | 6 | 2 | 5043h |  | routine de contexte, rangée comme cinquième routine en 06:4A41 ; routine de contexte, rangée comme cinquième routine en 06:43AE ; routine de contexte, rangée comme cinquième routine en 06:736B ; routine de contexte, rangée comme cinquième routine en 06:4A60 ; routine de contexte, rangée comme cinquième routine en 06:5777 ; routine de contexte, rangée comme cinquième routine en 06:7579 ; relais vers 06:508C |
| 2D1Ah |  | 6 | 4 | 5016h |  | relais vers 06:4F5E |
| 2D20h |  | 6 | 5 | 51A9h |  | relais vers 07:574A |
| 2D26h |  | 6 | 23 | 53B2h |  | relais vers 09:5E1A |
| 2D2Ch |  | 6 | 11 | 5610h |  | relais vers 0B:4D85 |
| 2D32h |  | 6 | 4 | 5436h |  | relais vers 09:6233 |
| 2D38h |  | 6 | 13 | 4F9Ah |  | relais vers 06:414F |
| 2D3Eh |  | 6 | 6 | 5265h |  | relais vers 08:46E5 |
| 2D44h |  | 6 | 2 | 4EFEh |  | relais vers 05:67FE |
| 2D4Ah |  | 6 | 2 | 4F32h |  | relais vers 05:6857 |
| 2D50h |  | 6 | 2 | 4F16h |  | relais vers 05:682F |
| 2D56h |  | 6 | 3 | 4F02h |  | relais vers 05:6804 |
| 2D5Ch |  | 6 | 4 | 5593h |  | relais vers 0A:6473 |
| 2D62h |  | 6 | 1 | 4ED6h |  | relais vers 05:4A98 |
| 2D68h |  | 6 | 5 | 4F5Ah |  | relais vers 05:6902 |
| 2D6Eh |  | 6 | 4 | 4F72h |  | relais vers 05:6941 |
| 2D74h |  | 6 | 3 | 4F62h |  | relais vers 05:6927 |
| 2D7Ah |  | 6 | 3 | 4F3Eh |  | relais vers 05:6869 |
| 2D80h |  | 6 | 3 | 4F0Ah |  | relais vers 05:680E |
| 2D86h |  | 6 | 2 | 4F6Eh |  | relais vers 05:693D |
| 2D8Ch |  | 6 | 4 | 4F22h |  | relais vers 05:6840 |
| 2D92h |  | 6 | 3 | 4F5Eh |  | relais vers 05:6919 |
| 2D98h |  | 6 | 4 | 4F46h |  | relais vers 05:6875 |
| 2D9Eh |  | 6 | 2 | 4F52h |  | relais vers 05:68A3 |
| 2DA4h |  | 6 | 2 | 4F4Ah |  | relais vers 05:687A |
| 2DAAh |  | 6 | 3 | 4F4Eh |  | relais vers 05:6881 |
| 2DB0h |  | 6 | 4 | 4F42h |  | relais vers 05:686E |
| 2DB6h |  | 6 | 2 | 4F36h |  | relais vers 05:685D |
| 2DBCh |  | 6 | 3 | 4F12h |  | relais vers 05:6824 |
| 2DC2h |  | 6 | 1 | 502Ch |  | relais vers 06:4FD3 |
| 2DC8h |  | 6 | 3 | 5557h |  | relais vers 0A:59EC |
| 2DCEh |  | 6 | 3 | 55E2h |  | relais vers 0A:6F3F |
| 2DD4h |  | 6 | 2 | 411Dh |  | relais vers 07:4712 |
| 2DDAh |  | 6 | 1 |  |  | relais vers 0D:5A98 |
| 2DE0h |  | 6 | 2 | 52B9h |  | relais vers 08:4A19 |
| 2DE6h |  | 6 | 2 | 4EDAh |  | relais vers 05:4C06 |
| 2DECh |  | 6 | 2 | 4EDEh |  | relais vers 05:4D34 |
| 2DF2h |  | 6 | 4 | 530Dh |  | relais vers 08:5B6B |
| 2DF8h |  | 6 | 4 | 529Dh |  | relais vers 08:488B |
| 2DFEh |  | 6 | 3 | 52A1h |  | relais vers 08:48DC |
| 2E04h |  | 6 | 3 | 4EE2h |  | relais vers 05:4EC9 |
| 2E0Ah |  | 6 | 2 | 52D9h |  | relais vers 08:5006 |
| 2E10h |  | 6 | 2 | 4ECAh |  | relais vers 05:4427 |
| 2E16h |  | 6 | 2 | 4ED2h |  | relais vers 05:46D2 |
| 2E1Ch |  | 6 | 3 | 4E91h |  | relais vers 04:7437 |
| 2E22h |  | 6 | 2 | 4E95h |  | relais vers 04:7A21 |
| 2E28h |  | 6 | 6 | 4E6Dh |  | relais vers 04:7075 |
| 2E2Eh |  | 6 | 2 | 5073h |  | relais vers 06:5CCF |
| 2E34h |  | 6 | 2 | 506Fh |  | relais vers 06:5C59 |
| 2E3Ah |  | 6 | 1 | 5047h |  | relais vers 06:508F |
| 2E40h |  | 6 | 26 | 5614h |  | relais vers 0B:4E0B |
| 2E46h |  | 6 | 1 | 4FD4h |  | relais vers 06:4C67 |
| 2E4Ch |  | 6 | 4 | 4FE3h |  | relais vers 06:4D13 |
| 2E52h |  | 6 | 10 | 5630h |  | relais vers 0B:5044 |
| 2E58h |  | 6 | 15 | 501Ah, 610Ah |  | relais vers 06:4F8D |
| 2E5Eh |  | 6 | 3 | 4E55h |  | relais vers 04:6F2A |
| 2E64h |  | 6 | 2 | 5315h |  | relais vers 08:5EA9 |
| 2E6Ah |  | 6 | 2 | 4F8Ah |  | relais vers 05:70DB |
| 2E70h |  | 6 | 3 | 4F7Eh |  | relais vers 05:6BC9 |
| 2E76h |  | 6 | 2 | 4EBAh |  | relais vers 05:4003 |
| 2E7Ch |  | 6 | 2 | 4EB6h |  | relais vers 05:4000 |
| 2E82h |  | 6 | 2 | 4F86h |  | relais vers 05:705E |
| 2E88h |  | 6 | 4 | 4E4Dh |  | relais vers 04:6E12 |
| 2E8Eh |  | 6 | 3 | 4E49h |  | relais vers 04:6E09 |
| 2E94h |  | 18 | 2 | 5295h |  |  |
| 2EA6h |  | 6 | 3 | 50F5h |  | relais vers 06:7C4A |
| 2EACh |  | 6 | 5 | 52CDh |  | relais vers 08:4F43 |
| 2EB2h |  | 6 | 2 | 52C1h |  | relais vers 08:4A4A |
| 2EB8h |  | 6 | 6 | 506Bh |  | relais vers 06:5B7E |
| 2EBEh |  | 6 | 2 | 52C9h |  | relais vers 08:4C20 |
| 2EC4h |  | 6 | 2 | 50F9h |  | relais vers 06:7C4E |
| 2ECAh |  | 6 | 2 | 52B5h |  | relais vers 08:49FB |
| 2ED0h |  | 6 | 3 | 52ADh |  | relais vers 08:49B6 |
| 2ED6h |  | 6 | 6 | 4FC8h |  | relais vers 06:4BDE |
| 2EDCh |  | 6 | 3 | 5329h |  | relais vers 08:5F7C |
| 2EE2h |  | 6 | 5 | 52DDh |  | relais vers 08:500A |
| 2EE8h |  | 6 | 8 | 532Dh |  | relais vers 08:5FCE |
| 2EEEh |  | 6 | 3 | 5319h |  | relais vers 08:5ED7 |
| 2EF4h |  | 6 | 5 | 5339h |  | relais vers 08:5FEE |
| 2EFAh |  | 6 | 3 | 5311h |  | relais vers 08:5D93 |
| 2F00h |  | 6 | 7 | 4EBEh |  | relais vers 05:43BB |
| 2F06h |  | 6 | 16 | 52E5h |  | relais vers 08:51F9 |
| 2F0Ch |  | 6 | 2 | 531Dh |  | relais vers 08:5F1D |
| 2F12h |  | 6 | 3 | 4EA1h |  | relais vers 04:7D19 |
| 2F18h |  | 6 | 6 | 5335h |  | relais vers 08:5FDF |
| 2F1Eh |  | 6 | 9 | 52E9h |  | relais vers 08:51FD |
| 2F24h |  | 6 | 2 | 4EC2h |  | relais vers 05:4409 |
| 2F2Ah |  | 6 | 2 | 4ECEh |  | relais vers 05:4606 |
| 2F30h | `_ABS_MOV10B_SET_D` | 6 | 5 | 523Dh |  | relais vers 08:46A6 `_ABS_MOV10B_SET_D` |
| 2F36h |  | 6 | 2 | 558Bh |  | relais vers 0A:6207 |
| 2F3Ch |  | 6 | 3 | 558Fh |  | relais vers 0A:626A |
| 2F42h |  | 6 | 3 | 52A5h |  | relais vers 08:4916 |
| 2F48h | `_ILine` | 6 | 4 | 4E51h |  | relais vers 04:6E14 `_ILine` |
| 2F4Eh |  | 6 | 2 | 4DC1h |  | relais vers 04:4F66 |
| 2F54h |  | 12 | 2 | 4DC9h |  |  |
| 2F60h |  | 6 | 3 | 4DD1h |  | relais vers 04:633F |
| 2F66h |  | 6 | 2 | 4DD5h |  | relais vers 04:6348 |
| 2F6Ch |  | 6 | 4 | 4DE1h |  | relais vers 04:6428 |
| 2F72h |  | 6 | 5 | 4DE5h |  | relais vers 04:6480 |
| 2F78h |  | 6 | 4 | 4DEDh |  | relais vers 04:6508 |
| 2F7Eh |  | 6 | 2 | 4DF5h |  | relais vers 04:6599 |
| 2F84h |  | 6 | 2 | 4DF9h |  | relais vers 04:65CD |
| 2F8Ah |  | 6 | 2 | 4E05h |  | relais vers 04:6745 |
| 2F90h |  | 6 | 2 | 4E31h |  | relais vers 04:6A99 |
| 2F96h |  | 6 | 3 | 4E45h |  | relais vers 04:6D47 |
| 2F9Ch |  | 6 | 1 | 5718h |  | relais vers 04:6DC7 |
| 2FA2h |  | 6 | 1 |  |  | relais vers 0D:5970 |
| 2FA8h |  | 6 | 2 | 5325h |  | relais vers 08:5F61 |
| 2FAEh |  | 12 | 2 | 5321h |  |  |
| 2FBAh |  | 6 | 2 | 4DABh |  | relais vers 04:4950 |
| 2FC0h |  | 18 | 3 | 4DAFh |  |  |
| 2FD2h |  | 6 | 3 | 51EDh |  | relais vers 08:4070 |
| 2FD8h |  | 6 | 4 | 4E71h |  | relais vers 04:70BB |
| 2FDEh |  | 6 | 15 | 518Dh |  | relais vers 07:4CBA |
| 2FE4h |  | 6 | 3 | 556Bh |  | relais vers 0A:5CCB |
| 2FEAh |  | 6 | 2 | 5563h |  | relais vers 0A:5CA0 |
| 2FF0h |  | 6 | 2 | 4EA9h |  | relais vers 04:7DCE |
| 2FF6h |  | 6 | 2 | 4E09h |  | relais vers 04:680E |
| 2FFCh |  | 6 | 2 | 4E9Dh |  | relais vers 04:7BDA |
| 3002h | `_CLine` | 6 | 6 | 51E9h |  | relais vers 08:4064 `_CLine` |
| 3008h |  | 6 | 2 | 4DA3h |  | relais vers 04:47ED |
| 300Eh |  | 6 | 2 | 4DA7h |  | relais vers 04:4802 |
| 3014h | `_IPoint` | 6 | 2 | 4E59h |  | relais vers 04:6F2C `_IPoint` |
| 301Ah |  | 6 | 10 | 5464h |  | relais vers 0A:4000 |
| 3020h |  | 6 | 5 | 546Ch |  | relais vers 0A:4024 |
| 3026h |  | 6 | 4 | 4D47h |  | relais vers 04:4000 |
| 302Ch |  | 6 | 2 | 4D4Bh |  | relais vers 04:400E |
| 3032h |  | 6 | 3 | 4D4Fh |  | relais vers 04:402B |
| 3038h |  | 6 | 3 | 4D53h |  | relais vers 04:4031 |
| 303Eh |  | 6 | 3 | 4D57h |  | relais vers 04:406F |
| 3044h |  | 6 | 3 | 4D5Bh |  | relais vers 04:4076 |
| 304Ah |  | 6 | 2 | 4D5Fh |  | relais vers 04:4098 |
| 3050h |  | 6 | 2 | 4D63h |  | relais vers 04:40B2 |
| 3056h |  | 6 | 4 | 4D67h |  | relais vers 04:4103 |
| 305Ch |  | 6 | 6 | 4D6Bh |  | relais vers 04:4110 |
| 3062h |  | 6 | 7 | 543Eh |  | relais vers 09:6277 |
| 3068h |  | 6 | 5 | 542Eh |  | relais vers 09:61DA |
| 306Eh |  | 6 | 76 | 53DAh |  | relais vers 09:5F29 |
| 3074h |  | 6 | 8 | 51BDh |  | relais vers 07:5CA5 |
| 307Ah |  | 6 | 24 | 544Ah |  | relais vers 09:62CF |
| 3080h |  | 6 | 1 | 53F4h |  | relais vers 09:5F76 |
| 3086h |  | 6 | 1 | 53F7h |  | relais vers 09:5F92 |
| 308Ch |  | 6 | 1 | 5402h |  | relais vers 09:5FA3 |
| 3092h |  | 6 | 1 | 5409h |  | relais vers 09:5FDA |
| 3098h |  | 6 | 1 | 53EAh |  | relais vers 09:5F4D |
| 309Eh |  | 6 | 1 | 53EDh |  | relais vers 09:5F66 |
| 30A4h |  | 6 | 1 | 5452h |  | relais vers 09:62F5 |
| 30AAh |  | 6 | 15 | 53BEh |  | relais vers 09:5E88 |
| 30B0h |  | 6 | 1 | 5423h |  | relais vers 09:6160 |
| 30B6h |  | 6 | 6 | 542Ah |  | relais vers 09:61D1 |
| 30BCh |  | 6 | 13 | 53E6h |  | relais vers 09:5F3E |
| 30C2h |  | 6 | 1 | 5077h |  | relais vers 06:5CE0 |
| 30C8h |  | 6 | 4 | 5418h |  | relais vers 09:60A9 |
| 30CEh |  | 6 | 1 | 5420h |  | relais vers 09:60D3 |
| 30D4h |  | 6 | 7 | 53CAh |  | relais vers 09:5ED6 |
| 30DAh |  | 6 | 5 | 51D9h |  | relais vers 07:67B5 |
| 30E0h |  | 6 | 5 | 540Ch |  | relais vers 09:6004 |
| 30E6h |  | 6 | 2 | 51D5h |  | relais vers 07:6790 |
| 30ECh |  | 6 | 6 | 515Bh |  | relais vers 07:47B7 |
| 30F2h |  | 6 | 6 | 51A5h |  | relais vers 07:571C |
| 30F8h |  | 6 | 2 | 5182h |  | relais vers 07:48FA |
| 30FEh |  | 6 | 2 | 516Dh |  | relais vers 07:48D0 |
| 3104h |  | 6 | 2 | 5174h |  | relais vers 07:48DE |
| 310Ah |  | 6 | 2 | 517Bh |  | relais vers 07:48EC |
| 3110h |  | 6 | 7 | 51E1h |  | relais vers 07:67E9 |
| 3116h |  | 6 | 4 | 51B9h |  | relais vers 07:57C6 |
| 311Ch |  | 6 | 9 | 4E75h |  | relais vers 04:70BE |
| 3122h |  | 6 | 5 | 4E79h |  | relais vers 04:70DA |
| 3128h |  | 6 | 1 |  |  | relais vers 0D:598F |
| 312Eh |  | 6 | 2 | 5231h |  | relais vers 08:4685 |
| 3134h |  | 6 | 5 | 51E5h |  | relais vers 07:6839 |
| 313Ah | `_getky` | 6 | 2 | 5371h |  | relais vers 08:7F06 `_getky` |
| 3140h |  | 6 | 2 | 55DEh |  | relais vers 0A:6EAF |
| 3146h |  | 6 | 2 | 55B2h |  | relais vers 0A:6C77 |
| 314Ch |  | 6 | 2 | 536Dh |  | relais vers 08:7D3A |
| 3152h |  | 6 | 3 | 4E81h |  | relais vers 04:70ED |
| 3158h |  | 6 | 10 | 4E7Dh |  | relais vers 04:70DE |
| 315Eh |  | 6 | 2 | 559Bh |  | relais vers 0A:64BD |
| 3164h |  | 6 | 2 | 559Fh |  | relais vers 0A:65D4 |
| 316Ah |  | 6 | 1 |  |  | relais vers 0D:5D73 |
| 3170h |  | 6 | 1 |  |  | relais vers 0D:5CE7 |
| 3176h |  | 6 | 1 |  |  | relais vers 0D:59BB |
| 317Ch |  | 6 | 2 | 511Bh |  | relais vers 07:4272 |
| 3182h |  | 6 | 2 | 511Fh |  | relais vers 07:4276 |
| 3188h |  | 6 | 2 | 51C5h |  | relais vers 07:6225 |
| 318Eh |  | 6 | 1 |  |  | relais vers 0D:5CCC |
| 3194h |  | 6 | 1 |  |  | relais vers 0D:5CFE |
| 319Ah |  | 6 | 2 | 557Bh |  | relais vers 0A:5E34 |
| 31A0h |  | 6 | 2 |  |  | relais vers 0D:5A1A |
| 31A6h |  | 6 | 4 | 5113h |  | relais vers 07:416A |
| 31ACh |  | 6 | 3 | 513Bh |  | relais vers 07:4477 |
| 31B2h |  | 6 | 2 | 5385h |  | relais vers 09:4A88 |
| 31B8h |  | 6 | 6 | 4FA1h |  | relais vers 06:445D |
| 31BEh |  | 6 | 13 | 4C43h |  | relais vers 03:5756 |
| 31C4h |  | 6 | 8 | 4C47h |  | relais vers 03:575C |
| 31CAh |  | 6 | 7 | 4C4Fh |  | relais vers 03:57A7 |
| 31D0h |  | 6 | 1 |  |  | relais vers 03:5823 |
| 31D6h |  | 6 | 9 | 4C57h |  | relais vers 03:5826 |
| 31DCh |  | 6 | 2 | 4C5Fh |  | relais vers 03:598F |
| 31E2h |  | 6 | 2 | 4C63h |  | relais vers 03:59AF |
| 31E8h |  | 12 | 5 | 4C6Fh |  |  |
| 31F4h |  | 6 | 3 | 4C7Fh |  | relais vers 03:5C27 |
| 31FAh |  | 6 | 2 | 4C83h |  | relais vers 03:5E10 |
| 3200h |  | 6 | 7 | 4C87h |  | relais vers 03:5E11 |
| 3206h |  | 6 | 2 | 4C8Bh |  | relais vers 03:5E1B |
| 320Ch |  | 6 | 2 | 4C8Fh |  | relais vers 03:60B2 |
| 3212h |  | 6 | 2 | 4C93h |  | relais vers 03:6174 |
| 3218h |  | 6 | 2 |  |  | relais vers 03:6182 |
| 321Eh |  | 6 | 1 |  |  | relais vers 03:6193 |
| 3224h |  | 6 | 2 | 4C97h |  | relais vers 03:61C8 |
| 322Ah |  | 6 | 16 | 4C9Bh |  | relais vers 03:6250 |
| 3230h |  | 6 | 1 |  |  | relais vers 03:6265 |
| 3236h |  | 6 | 9 | 4CA3h |  | relais vers 03:628A |
| 323Ch |  | 6 | 3 |  |  | relais vers 03:62AD |
| 3242h |  | 6 | 4 | 4CABh |  | relais vers 03:62B3 |
| 3248h |  | 6 | 4 | 4CAFh |  | relais vers 03:62B9 |
| 324Eh |  | 6 | 4 | 4CB3h |  | relais vers 03:62BF |
| 3254h |  | 6 | 7 | 4CB7h |  | relais vers 03:62C5 |
| 325Ah |  | 6 | 9 | 4CBBh |  | relais vers 03:62CB |
| 3260h |  | 6 | 6 | 4CC3h |  | relais vers 03:639C |
| 3266h |  | 6 | 3 | 4CCBh |  | relais vers 03:6663 |
| 326Ch |  | 6 | 2 | 4CCFh |  | relais vers 03:6667 |
| 3272h |  | 6 | 2 | 4CD3h |  | relais vers 03:6728 |
| 3278h |  | 6 | 10 | 4CD7h |  | relais vers 03:676F |
| 327Eh |  | 6 | 1 |  |  | relais vers 03:6778 |
| 3284h |  | 6 | 4 | 4CDBh |  | relais vers 03:677D |
| 328Ah |  | 6 | 2 | 5753h, 59A9h |  | relais vers 03:6893 |
| 3290h |  | 6 | 1 | 5756h |  | relais vers 03:695D |
| 3296h |  | 6 | 1 |  |  | relais vers 03:6C62 |
| 329Ch |  | 6 | 3 | 4D17h |  | relais vers 03:76EA |
| 32A2h |  | 6 | 2 | 4D2Bh |  | relais vers 03:7AB8 |
| 32A8h |  | 6 | 2 | 4D2Fh |  | relais vers 03:7BC4 |
| 32AEh |  | 6 | 2 | 4D33h |  | relais vers 03:7C72 |
| 32B4h |  | 6 | 2 | 4D37h |  | relais vers 03:7C88 |
| 32BAh |  | 6 | 1 | 5714h |  | relais vers 03:7CCC |
| 32C0h |  | 6 | 2 | 55A3h |  | relais vers 0A:66E8 |
| 32C6h |  | 6 | 4 | 4D1Bh |  | relais vers 03:7738 |
| 32CCh |  | 6 | 2 |  |  | relais vers 0D:5764 |
| 32D2h |  | 6 | 2 | 5597h |  | relais vers 0A:6498 |
| 32D8h |  | 6 | 2 | 4CA7h |  | relais vers 03:6296 |
| 32DEh |  | 6 | 10 | 4D13h |  | relais vers 03:76BF |
| 32E4h |  | 6 | 2 | 53A2h |  | relais vers 09:579A |
| 32EAh |  | 6 | 4 | 4D03h |  | relais vers 03:75F3 |
| 32F0h |  | 6 | 3 | 4CFBh |  | relais vers 03:75E6 |
| 32F6h |  | 6 | 3 | 4D23h |  | relais vers 03:775F |
| 32FCh |  | 6 | 2 | 51CDh |  | relais vers 07:6516 |
| 3302h |  | 6 | 2 | 51D1h |  | relais vers 07:6586 |
| 3308h |  | 6 | 3 | 50AEh |  | relais vers 06:6FB6 |
| 330Eh | `_PDspGrph` | 6 | 12 | 4D6Fh |  | relais vers 04:4191 `_PDspGrph` |
| 3314h |  | 6 | 5 | 4DC5h |  | relais vers 04:4FAB |
| 331Ah |  | 6 | 5 | 4D1Fh |  | relais vers 03:773B |
| 3320h |  | 6 | 3 | 4D3Bh |  | relais vers 03:7E78 |
| 3326h |  | 6 | 2 | 563Bh |  | relais vers 0B:54CE |
| 332Ch |  | 6 | 2 | 563Fh |  | relais vers 0B:5E74 |
| 3332h |  | 6 | 3 | 5199h |  | relais vers 07:556D |
| 3338h |  | 6 | 2 | 4D43h |  | relais vers 03:7EE7 |
| 333Eh |  | 6 | 2 | 5394h |  | relais vers 09:527A |
| 3344h |  | 6 | 2 | 52A9h |  | relais vers 08:499B |
| 334Ah |  | 6 | 2 | 52B1h |  | relais vers 08:49F0 |
| 3350h |  | 6 | 2 | 52BDh |  | relais vers 08:4A47 |
| 3356h |  | 6 | 2 | 52C5h |  | relais vers 08:4C1D |
| 335Ch |  | 6 | 2 | 4E01h |  | relais vers 04:6702 |
| 3362h |  | 6 | 2 | 4DFDh |  | relais vers 04:66EA |
| 3368h |  | 6 | 3 | 5291h |  | relais vers 08:47AE |
| 336Eh |  | 6 | 3 | 52F5h |  | relais vers 08:5746 |
| 3374h |  | 6 | 3 | 4DE9h |  | relais vers 04:64E8 |
| 337Ah |  | 6 | 3 | 4E35h |  | relais vers 04:6AD1 |
| 3380h |  | 6 | 4 | 4E89h |  | relais vers 04:7116 |
| 3386h |  | 6 | 2 | 4E2Dh |  | relais vers 04:6A3E |
| 338Ch |  | 6 | 3 | 5299h |  | relais vers 08:4829 |
| 3392h |  | 6 | 2 | 4E29h |  | relais vers 04:69C0 |
| 3398h |  | 6 | 2 | 4E21h |  | relais vers 04:6923 |
| 339Eh |  | 6 | 2 | 4E1Dh |  | relais vers 04:68FF |
| 33A4h |  | 6 | 2 | 4E25h |  | relais vers 04:6951 |
| 33AAh |  | 6 | 3 | 52D1h |  | relais vers 08:4FFD |
| 33B0h |  | 6 | 2 | 556Fh |  | relais vers 0A:5CF2 |
| 33B6h |  | 6 | 3 | 4D8Fh |  | relais vers 04:4354 |
| 33BCh |  | 6 | 2 | 4D97h |  | relais vers 04:458E |
| 33C2h |  | 6 | 2 | 4CFFh |  | relais vers 03:75F0 |
| 33C8h |  | 6 | 3 | 5331h |  | relais vers 08:5FD7 |
| 33CEh |  | 6 | 6 | 4E69h |  | relais vers 04:7054 |
| 33D4h |  | 6 | 2 | 5583h |  | relais vers 0A:6091 |
| 33DAh | `_RCLX` | 6 | 19 | 4CE3h |  | relais vers 03:6787 `_RCLX` |
| 33E0h | `_RCLY` | 6 | 10 | 4CDFh |  | relais vers 03:6782 `_RCLY` |
| 33E6h |  | 6 | 2 | 4E8Dh |  | relais vers 04:7125 |
| 33ECh |  | 6 | 2 | 4DB3h |  | relais vers 04:4B9C |
| 33F2h |  | 6 | 3 | 4D9Fh |  | relais vers 04:47E6 |
| 33F8h |  | 6 | 2 | 5587h |  | relais vers 0A:614A |
| 33FEh |  | 6 | 2 | 4D87h |  | relais vers 04:4208 |
| 3404h |  | 6 | 2 | 4D8Bh |  | relais vers 04:4250 |
| 340Ah |  | 6 | 2 | 4D93h |  | relais vers 04:440B |
| 3410h |  | 6 | 2 | 52F9h |  | relais vers 08:5857 |
| 3416h |  | 6 | 2 | 52FDh |  | relais vers 08:5A47 |
| 341Ch |  | 6 | 2 | 5301h |  | relais vers 08:5A53 |
| 3422h |  | 6 | 2 | 5305h |  | relais vers 08:5B57 |
| 3428h |  | 6 | 2 | 5309h |  | relais vers 08:5B5F |
| 342Eh |  | 6 | 2 | 534Dh |  | relais vers 08:626B |
| 3434h |  | 6 | 2 | 5349h |  | relais vers 08:621D |
| 343Ah |  | 6 | 2 | 557Fh |  | relais vers 0A:5FAB |
| 3440h |  | 6 | 2 | 51F1h |  | relais vers 08:4352 |
| 3446h |  | 6 | 2 | 4D7Fh |  | relais vers 04:41FB |
| 344Ch |  | 6 | 2 | 4D7Bh |  | relais vers 04:41E9 |
| 3452h |  | 6 | 2 | 4D9Bh |  | relais vers 04:460A |
| 3458h |  | 6 | 2 | 4D77h |  | relais vers 04:41D4 |
| 345Eh |  | 6 | 2 | 4D73h |  | relais vers 04:41BD |
| 3464h |  | 6 | 2 | 5647h |  | relais vers 0B:64EE |
| 346Ah |  | 6 | 2 | 5279h |  | relais vers 08:4708 |
| 3470h |  | 6 | 2 | 564Bh |  | relais vers 0B:6529 |
| 3476h |  | 6 | 2 | 564Fh |  | relais vers 0B:656F |
| 347Ch |  | 6 | 11 | 513Fh |  | relais vers 07:4495 |
| 3482h |  | 6 | 2 | 538Ch |  | relais vers 09:51F7 |
| 3488h |  | 6 | 3 | 4CEFh |  | relais vers 03:6EDC |
| 348Eh |  | 6 | 5 | 4CF3h |  | relais vers 03:6EE5 |
| 3494h |  | 6 | 2 | 5390h |  | relais vers 09:51FC |
| 349Ah |  | 6 | 2 | 5573h |  | relais vers 0A:5DE8 |
| 34A0h |  | 6 | 3 | 4C0Fh |  | relais vers 03:42F6 |
| 34A6h |  | 6 | 4 | 4C17h |  | relais vers 03:4346 |
| 34ACh |  | 6 | 1 | 4C23h |  | relais vers 03:4442 |
| 34B2h |  | 6 | 1 |  |  | relais vers 03:4B39 |
| 34B8h |  | 6 | 2 | 4C27h |  | relais vers 03:4D5C |
| 34BEh |  | 6 | 2 | 4C2Bh |  | relais vers 03:4D5F |
| 34C4h |  | 6 | 1 |  |  | relais vers 03:4E76 |
| 34CAh |  | 6 | 1 |  |  | relais vers 03:5139 |
| 34D0h |  | 6 | 1 |  |  | relais vers 03:5145 |
| 34D6h |  | 6 | 1 |  |  | relais vers 03:5152 |
| 34DCh |  | 6 | 1 |  |  | relais vers 03:515F |
| 34E2h |  | 6 | 1 |  |  | relais vers 03:516C |
| 34E8h |  | 6 | 1 | 5759h |  | relais vers 03:5248 |
| 34EEh |  | 6 | 3 | 4C2Fh |  | relais vers 03:524D |
| 34F4h |  | 6 | 5 | 4C3Fh |  | relais vers 03:555C |
| 34FAh |  | 6 | 8 | 4F3Ah |  | relais vers 05:6862 |
| 3500h |  | 6 | 8 | 5127h |  | relais vers 07:435B |
| 3506h |  | 6 | 4 | 4F1Ah |  | relais vers 05:6834 |
| 350Ch |  | 6 | 2 | 4C0Bh |  | relais vers 02:7FD3 |
| 3512h |  | 6 | 24 | 5209h |  | relais vers 08:458B |
| 3518h | `_ABS_MOVFROP1_SET_D` | 6 | 17 | 5241h |  | relais vers 08:46AB `_ABS_MOVFROP1_SET_D` |
| 351Eh | `_ACOS` | 6 | 2 | 5508h |  | relais vers 0A:4CE3 `_ACOS` |
| 3524h |  | 6 | 6 | 552Ch |  | relais vers 0A:4FE8 |
| 352Ah | `_ABS_MOV10TOOP1` | 6 | 30 | 5235h |  | relais vers 08:469F `_ABS_MOV10TOOP1` |
| 3530h |  | 6 | 2 | 4EEEh |  | relais vers 05:668A |
| 3536h |  | 6 | 2 | 4F76h |  | relais vers 05:6A22 |
| 353Ch |  | 6 | 2 | 4EF2h |  | relais vers 05:66D5 |
| 3542h |  | 6 | 4 | 5271h |  | relais vers 08:46FA |
| 3548h |  | 6 | 4 | 5261h |  | relais vers 08:46DE |
| 354Eh |  | 6 | 4 | 4BB3h |  | relais vers 02:71A8 |
| 3554h |  | 6 | 9 | 4BB7h |  | relais vers 02:71AA |
| 355Ah |  | 6 | 4 | 4BBBh |  | relais vers 02:71E9 |
| 3560h |  | 6 | 6 | 4BCBh |  | relais vers 02:7223 |
| 3566h |  | 6 | 2 | 4BCFh |  | relais vers 02:7231 |
| 356Ch |  | 6 | 7 | 4BD3h |  | relais vers 02:723D |
| 3572h |  | 6 | 2 | 4BD7h |  | relais vers 02:724D |
| 3578h |  | 6 | 9 | 4BDFh |  | relais vers 02:7255 |
| 357Eh |  | 6 | 2 | 4BEFh |  | relais vers 02:7A1D |
| 3584h |  | 6 | 2 | 4BF3h |  | relais vers 02:7A99 |
| 358Ah |  | 6 | 2 | 4BF7h |  | relais vers 02:7AA2 |
| 3590h |  | 6 | 2 | 4BFBh |  | relais vers 02:7AB7 |
| 3596h |  | 6 | 5 | 4C07h |  | relais vers 02:7C0D |
| 359Ch | `_writeb_inc_ahl` | 6 | 9 | 5567h |  | relais vers 0A:5CAC `_writeb_inc_ahl` |
| 35A2h |  | 6 | 4 | 4F8Eh |  | relais vers 05:70EE |
| 35A8h |  | 6 | 1 |  |  | relais vers 02:7068 |
| 35AEh |  | 6 | 3 | 4B9Fh |  | relais vers 02:711B |
| 35B4h |  | 6 | 2 | 4BA3h |  | relais vers 02:7123 |
| 35BAh |  | 6 | 5 | 4BA7h |  | relais vers 02:712B |
| 35C0h |  | 6 | 3 | 4BABh |  | relais vers 02:7145 |
| 35C6h |  | 6 | 2 | 4BAFh |  | relais vers 02:7192 |
| 35CCh |  | 6 | 2 | 54A0h |  | relais vers 0A:4264 |
| 35D2h |  | 6 | 7 | 4F06h |  | relais vers 05:6809 |
| 35D8h |  | 6 | 7 | 4F0Eh |  | relais vers 05:681C |
| 35DEh |  | 6 | 11 | 4F2Ah |  | relais vers 05:684F |
| 35E4h |  | 6 | 4 | 4F66h |  | relais vers 05:6930 |
| 35EAh |  | 6 | 8 | 4EF6h |  | relais vers 05:67EE |
| 35F0h |  | 6 | 13 | 4F1Eh |  | relais vers 05:6839 |
| 35F6h |  | 6 | 3 | 4F6Ah |  | relais vers 05:6939 |
| 35FCh |  | 6 | 29 | 4C3Bh |  | relais vers 03:53D9 |
| 3602h |  | 6 | 1 |  |  | relais vers 02:6F8B |
| 3608h |  | 6 | 1 |  |  | relais vers 02:7010 |
| 360Eh | `_ABS_MOV10B` | 6 | 29 | 5249h |  | relais vers 08:46B5 `_ABS_MOV10B` |
| 3614h | `_ABS_MOVFROP1` | 6 | 9 | 5245h |  | relais vers 08:46AE `_ABS_MOVFROP1` |
| 361Ah |  | 6 | 2 | 5365h |  | relais vers 08:7A3F |
| 3620h |  | 6 | 2 | 5345h |  | relais vers 08:6045 |
| 3626h |  | 6 | 5 | 5341h |  | relais vers 08:6028 |
| 362Ch |  | 6 | 3 | 533Dh |  | relais vers 08:6014 |
| 3632h |  | 6 | 3 | 4C7Bh |  | relais vers 03:5B0A |
| 3638h |  | 6 | 5 | 4B53h |  | relais vers 02:6923 |
| 363Eh |  | 6 | 3 | 4B63h |  | relais vers 02:6977 |
| 3644h |  | 6 | 4 | 4B67h |  | relais vers 02:697A |
| 364Ah |  | 6 | 8 | 4B6Fh |  | relais vers 02:698A |
| 3650h |  | 6 | 2 | 4B8Fh |  | relais vers 02:6B8B |
| 3656h |  | 6 | 3 | 4EA5h |  | relais vers 04:7DCB |
| 365Ch |  | 6 | 3 | 4DD9h |  | relais vers 04:63A2 |
| 3662h |  | 6 | 3 | 52E1h |  | relais vers 08:500B |
| 3668h |  | 6 | 3 | 4E99h |  | relais vers 04:7A24 |
| 366Eh |  | 6 | 4 | 4EC6h |  | relais vers 05:4421 |
| 3674h |  | 6 | 5 | 4EE6h |  | relais vers 05:4ECB |
| 367Ah |  | 6 | 7 | 4C4Bh |  | relais vers 03:577C |
| 3680h |  | 6 | 3 | 4B4Fh |  | relais vers 02:66CD |
| 3686h |  | 6 | 3 | 5540h |  | relais vers 0A:524B |
| 368Ch |  | 6 | 3 | 553Ch |  | relais vers 0A:5165 |
| 3692h |  | 6 | 3 | 5544h |  | relais vers 0A:5350 |
| 3698h |  | 6 | 2 | 4D83h |  | relais vers 04:4203 |
| 369Eh |  | 6 | 1 | 55BAh |  | relais vers 0A:6D64 |
| 36A4h |  | 6 | 1 | 55BEh |  | relais vers 0A:6D71 |
| 36AAh |  | 6 | 1 | 55C2h |  | relais vers 0A:6D7E |
| 36B0h |  | 6 | 2 | 55B6h |  | relais vers 0A:6D5E |
| 36B6h |  | 6 | 1 |  |  | relais vers 02:6E7C |
| 36BCh |  | 6 | 1 |  |  | relais vers 02:6E8F |
| 36C2h |  | 6 | 6 | 4B57h |  | relais vers 02:694B |
| 36C8h |  | 6 | 2 | 4B6Bh |  | relais vers 02:6987 |
| 36CEh |  | 6 | 3 | 4B73h |  | relais vers 02:699F |
| 36D4h |  | 6 | 31 | 525Dh |  | relais vers 08:46D7 |
| 36DAh |  | 6 | 12 | 5355h |  | relais vers 08:6F14 |
| 36E0h |  | 6 | 3 | 5123h |  | relais vers 07:433D |
| 36E6h |  | 6 | 5 | 4BBFh |  | relais vers 02:71F7 |
| 36ECh |  | 6 | 25 | 5259h |  | relais vers 08:46D0 |
| 36F2h |  | 6 | 12 | 4BC7h |  | relais vers 02:71FF |
| 36F8h |  | 6 | 48 | 5255h |  | relais vers 08:46C9 |
| 36FEh |  | 6 | 25 | 5269h |  | relais vers 08:46EC |
| 3704h |  | 6 | 2 | 5534h |  | relais vers 0A:5048 |
| 370Ah |  | 6 | 9 | 54C0h |  | relais vers 0A:4475 |
| 3710h |  | 6 | 3 | 54B8h |  | relais vers 0A:444C |
| 3716h |  | 6 | 2 | 4BFFh |  | relais vers 02:7B0B |
| 371Ch |  | 6 | 11 | 5281h |  | relais vers 08:4719 |
| 3722h |  | 6 | 6 | 5205h |  | relais vers 08:4584 |
| 3728h |  | 6 | 3 | 4B8Bh |  | relais vers 02:6B75 |
| 372Eh | `_RANDOM` | 6 | 3 | 55DAh |  | relais vers 0A:6E70 `_RANDOM` |
| 3734h |  | 6 | 2 | 4BE3h |  | relais vers 02:7272 |
| 373Ah |  | 6 | 12 | 526Dh |  | relais vers 08:46F3 |
| 3740h |  | 6 | 3 | 5052h |  | relais vers 06:5258 |
| 3746h |  | 6 | 8 | 4CF7h |  | relais vers 03:75C1 |
| 374Ch |  | 6 | 3 | 5699h |  | relais vers 0C:4000 |
| 3752h | `_LOGXP` | 6 | 2 | 54CCh |  | relais vers 0A:44FC `_LOGXP` |
| 3758h | `_TENX` | 6 | 2 | 54D8h |  | relais vers 0A:46F6 `_TENX` |
| 375Eh | `_LNXP` | 6 | 2 | 54C8h |  | relais vers 0A:44ED `_LNXP` |
| 3764h |  | 6 | 2 | 55C6h |  | relais vers 0A:6D8B |
| 376Ah | `_SIN` | 6 | 8 | 54E0h |  | relais vers 0A:483D `_SIN` |
| 3770h | `_ASIN` | 6 | 3 | 5514h |  | relais vers 0A:4D00 `_ASIN` |
| 3776h | `_COS` | 6 | 2 | 54E4h |  | relais vers 0A:4841 `_COS` |
| 377Ch | `_ACOSP` | 6 | 2 | 550Ch |  | relais vers 0A:4CEB `_ACOSP` |
| 3782h | `_TAN` | 6 | 2 | 54E8h |  | relais vers 0A:4845 `_TAN` |
| 3788h | `_ATAN` | 6 | 2 | 5510h |  | relais vers 0A:4CF8 `_ATAN` |
| 378Eh | `_SINH` | 6 | 2 | 54F8h |  | relais vers 0A:4C32 `_SINH` |
| 3794h | `_COSH` | 6 | 2 | 54F4h |  | relais vers 0A:4C2E `_COSH` |
| 379Ah | `_ACOSH` | 6 | 2 | 5528h |  | relais vers 0A:4F87 `_ACOSH` |
| 37A0h | `_TANH` | 6 | 3 | 54F0h |  | relais vers 0A:4C2A `_TANH` |
| 37A6h | `_SQROOTP` | 6 | 2 | 54B0h |  | relais vers 0A:4378 `_SQROOTP` |
| 37ACh |  | 6 | 2 | 554Ch |  | relais vers 0A:549D |
| 37B2h |  | 6 | 2 | 4BEBh |  | relais vers 02:73E8 |
| 37B8h |  | 6 | 2 | 4B87h |  | relais vers 02:6B5F |
| 37BEh |  | 6 | 4 | 4B7Fh |  | relais vers 02:6B46 |
| 37C4h |  | 6 | 4 | 4B83h |  | relais vers 02:6B54 |
| 37CAh |  | 6 | 3 | 4B93h |  | relais vers 02:6D06 |
| 37D0h |  | 6 | 2 | 55CAh |  | relais vers 0A:6DB8 |
| 37D6h |  | 6 | 2 | 55D2h |  | relais vers 0A:6E13 |
| 37DCh |  | 6 | 2 | 55CEh |  | relais vers 0A:6DBC |
| 37E2h |  | 6 | 2 | 55D6h |  | relais vers 0A:6E17 |
| 37E8h |  | 6 | 5 | 5530h |  | relais vers 0A:5002 |
| 37EEh |  | 6 | 3 | 55AEh |  | relais vers 0A:6BED |
| 37F4h |  | 6 | 2 | 4EEAh |  | relais vers 05:4F3C |
| 37FAh |  | 6 | 10 | 5103h |  | relais vers 07:4000 |
| 3800h | `_RNDGUARD` | 6 | 26 | 54BCh |  | relais vers 0A:4459 `_RNDGUARD` |
| 3806h |  | 6 | 3 | 54B4h |  | relais vers 0A:443D |
| 380Ch |  | 6 | 2 | 504Eh |  | relais vers 06:50E9 |
| 3812h |  | 6 | 3 | 5359h |  | relais vers 08:7481 |
| 3818h |  | 6 | 3 | 535Dh |  | relais vers 08:755E |
| 381Eh |  | 6 | 2 | 4B77h |  | relais vers 02:69A2 |
| 3824h |  | 6 | 2 | 4F7Ah |  | relais vers 05:6AA3 |
| 382Ah |  | 6 | 2 | 5480h |  | relais vers 0A:40FF |
| 3830h |  | 6 | 6 | 547Ch |  | relais vers 0A:40F6 |
| 3836h |  | 6 | 22 | 524Dh |  | relais vers 08:46B9 |
| 383Ch |  | 6 | 2 | 4F96h |  | relais vers 05:7116 |
| 3842h |  | 6 | 10 | 4B7Bh |  | relais vers 02:69A7 |
| 3848h |  | 6 | 2 | 4C1Fh |  | relais vers 03:443F |
| 384Eh |  | 6 | 10 | 5147h |  | relais vers 07:4534 |
| 3854h |  | 6 | 3 | 4F82h |  | relais vers 05:6BD8 |
| 385Ah |  | 6 | 2 | 4F92h |  | relais vers 05:7101 |
| 3860h |  | 6 | 2 | 4B9Bh |  | relais vers 02:6E94 |
| 3866h |  | 6 | 3 | 4BE7h |  | relais vers 02:7374 |
| 386Ch |  | 6 | 17 | 4CC7h |  | relais vers 03:664D |
| 3872h |  | 6 | 7 | 4BDBh |  | relais vers 02:7251 |
| 3878h |  | 12 | 26 | 4BC3h |  |  |
| 3884h | `_ABS_MOV10TOOP1_noset` | 6 | 6 | 5239h |  | relais vers 08:46A2 `_ABS_MOV10TOOP1_noset` |
| 388Ah |  | 6 | 5 | 5251h |  | relais vers 08:46C3 |
| 3890h |  | 6 | 2 | 4B97h |  | relais vers 02:6E14 |
| 3896h |  | 6 | 12 | 4F26h |  | relais vers 05:6848 |
| 389Ch |  | 6 | 20 | 4B5Fh |  | relais vers 02:6953 |
| 38A2h |  | 6 | 7 | 5275h |  | relais vers 08:4701 |
| 38A8h |  | 6 | 2 | 5361h |  | relais vers 08:76E3 |
| 38AEh |  | 6 | 2 | 5289h |  | relais vers 08:4751 |
| 38B4h |  | 6 | 2 | 528Dh |  | relais vers 08:47A4 |
| 38BAh |  | 6 | 2 | 4B1Fh |  | relais vers 02:4D29 |
| 38C0h |  | 6 | 1 |  |  | relais vers 02:56C4 |
| 38C6h |  | 6 | 2 | 4B23h |  | relais vers 02:57B2 |
| 38CCh |  | 6 | 3 | 4B27h |  | relais vers 02:5808 |
| 38D2h |  | 6 | 2 | 4B2Bh |  | relais vers 02:582C |
| 38D8h |  | 6 | 4 | 4B2Fh |  | relais vers 02:5872 |
| 38DEh |  | 6 | 2 | 4B33h |  | relais vers 02:587F |
| 38E4h |  | 6 | 1 | 5720h |  | relais vers 02:5897 |
| 38EAh |  | 6 | 5 | 4B3Bh |  | relais vers 02:59FD |
| 38F0h |  | 6 | 2 | 4B3Fh |  | relais vers 02:6141 |
| 38F6h |  | 6 | 2 | 4B43h |  | relais vers 02:62D2 |
| 38FCh |  | 6 | 2 | 4B47h |  | relais vers 02:64AA |
| 3902h |  | 6 | 4 | 4B4Bh |  | relais vers 02:6561 |
| 3908h |  | 6 | 5 | 4B37h |  | relais vers 02:588F |
| 390Eh |  | 6 | 2 | 4B1Bh |  | relais vers 02:4D21 |
| 3914h |  | 6 | 11 | 5143h |  | relais vers 07:44CD |
| 391Ah |  | 6 | 8 | 4F2Eh |  | relais vers 05:6854 |
| 3920h |  | 6 | 7 | 4F56h |  | relais vers 05:68F6 |
| 3926h |  | 6 | 12 | 4CE7h |  | relais vers 03:678A |
| 392Ch |  | 6 | 8 | 4CEBh |  | relais vers 03:67B3 |
| 3932h |  | 6 | 8 | 4EFAh |  | relais vers 05:67FB |
| 3938h |  | 6 | 12 | 4C5Bh |  | relais vers 03:5835 |
| 393Eh |  | 6 | 5 | 4C03h |  | relais vers 02:7B5B |
| 3944h |  | 6 | 1 |  |  | relais vers 02:5805 |
| 394Ah |  | 6 | 16 | 4B5Bh |  | relais vers 02:694E |
| 3950h |  | 6 | 1 |  |  | relais vers 02:45D4 |
| 3956h |  | 6 | 1 |  |  | relais vers 02:49CB |
| 395Ch |  | 6 | 1 |  |  | relais vers 02:4A9C |
| 3962h |  | 6 | 1 |  |  | relais vers 02:4BBE |
| 3968h |  | 6 | 1 |  |  | relais vers 02:4BC2 |
| 396Eh |  | 6 | 1 |  |  | relais vers 02:4BC6 |
| 3974h |  | 6 | 1 |  |  | relais vers 02:4BE6 |
| 397Ah |  | 6 | 1 |  |  | relais vers 02:4BEA |
| 3980h |  | 6 | 1 |  |  | relais vers 02:4BEE |
| 3986h |  | 6 | 11 | 5490h |  | relais vers 0A:4214 |
| 398Ch | `_FPSUB` | 6 | 101 | 5474h |  | relais vers 0A:402C `_FPSUB` |
| 3992h | `_SQROOT` | 6 | 20 | 54ACh |  | relais vers 0A:4373 `_SQROOT` |
| 3998h | `_FPSQUARE` | 6 | 39 | 5488h |  | relais vers 0A:4115 `_FPSQUARE` |
| 399Eh | `_TIMESPT5` | 6 | 29 | 5484h |  | relais vers 0A:410D `_TIMESPT5` |
| 39A4h | `_FPDIV` | 6 | 105 | 54A8h |  | relais vers 0A:429F `_FPDIV` |
| 39AAh |  | 6 | 6 | 54DCh |  | relais vers 0A:4839 |
| 39B0h |  | 6 | 4 | 54ECh |  | relais vers 0A:4C26 |
| 39B6h | `_MINUS1` | 6 | 10 | 5470h |  | relais vers 0A:4029 `_MINUS1` |
| 39BCh |  | 6 | 3 | 54FCh |  | relais vers 0A:4CCD |
| 39C2h |  | 6 | 2 | 5504h |  | relais vers 0A:4CDE |
| 39C8h | `_ASINH` | 6 | 3 | 5524h |  | relais vers 0A:4F79 `_ASINH` |
| 39CEh |  | 6 | 6 | 5500h |  | relais vers 0A:4CD8 |
| 39D4h |  | 6 | 17 | 5498h |  | relais vers 0A:4228 |
| 39DAh | `_LNX` | 6 | 7 | 54C4h |  | relais vers 0A:44E5 `_LNX` |
| 39E0h | `_LOGX` | 6 | 3 | 54D0h |  | relais vers 0A:4500 `_LOGX` |
| 39E6h |  | 6 | 3 | 5520h |  | relais vers 0A:4F67 |
| 39ECh | `_ATANH` | 6 | 3 | 551Ch |  | relais vers 0A:4F29 `_ATANH` |
| 39F2h | `_ETOX` | 6 | 9 | 54D4h |  | relais vers 0A:46EC `_ETOX` |
| 39F8h | `_FPRECIP` | 6 | 12 | 54A4h |  | relais vers 0A:429B `_FPRECIP` |
| 39FEh | `_YTOX` | 6 | 5 | 5538h |  | relais vers 0A:5057 `_YTOX` |
| 3A04h | `_FRAC` | 6 | 12 | 549Ch |  | relais vers 0A:423F `_FRAC` |
| 3A0Ah | `_INTGR` | 6 | 11 | 5468h |  | relais vers 0A:4005 `_INTGR` |
| 3A10h |  | 6 | 5 | 4ADFh |  | relais vers 02:4000 |
| 3A16h |  | 6 | 11 | 4AE3h |  | relais vers 02:4003 |
| 3A1Ch |  | 6 | 2 | 4AE7h |  | relais vers 02:4012 |
| 3A22h |  | 6 | 7 | 4AEBh |  | relais vers 02:4015 |
| 3A28h |  | 6 | 8 | 4AEFh |  | relais vers 02:404D |
| 3A2Eh |  | 6 | 8 | 4AF3h |  | relais vers 02:4098 |
| 3A34h |  | 6 | 5 | 4AF7h |  | relais vers 02:40C2 |
| 3A3Ah |  | 6 | 2 | 4AFBh |  | relais vers 02:40D3 |
| 3A40h |  | 6 | 2 | 4AFFh |  | relais vers 02:41D7 |
| 3A46h |  | 6 | 2 | 4B03h |  | relais vers 02:41DB |
| 3A4Ch |  | 18 | 2 | 4B07h |  |  |
| 3A5Eh |  | 12 | 2 | 4B0Bh |  |  |
| 3A6Ah |  | 6 | 2 | 4B0Fh |  | relais vers 02:4536 |
| 3A70h |  | 6 | 7 | 4B13h |  | relais vers 02:453C |
| 3A76h |  | 6 | 11 | 4B17h |  | relais vers 02:4550 |
| 3A7Ch |  | 6 | 2 | 569Dh |  | relais vers 0C:42AF |
| 3A82h |  | 6 | 5 | 53A6h |  | relais vers 09:5DD1 |
| 3A88h |  | 6 | 3 | 56A1h |  | relais vers 0C:499F |
| 3A8Eh |  | 6 | 9 | 4A2Fh |  | relais vers 01:725E |
| 3A94h | `_putps` | 6 | 6 | 4A3Bh |  | relais vers 01:7318 `_putps` |
| 3A9Ah |  | 6 | 3 | 4A3Fh |  | relais vers 01:7332 |
| 3AA0h |  | 6 | 14 | 4A43h |  | relais vers 01:7360 |
| 3AA6h |  | 6 | 7 | 4A47h |  | relais vers 01:7406 |
| 3AACh |  | 6 | 4 | 4A4Bh |  | relais vers 01:741A |
| 3AB2h |  | 6 | 8 | 4A4Fh |  | relais vers 01:7435 |
| 3AB8h |  | 6 | 10 | 4A53h |  | relais vers 01:7491 |
| 3ABEh |  | 6 | 33 | 4A57h |  | relais vers 01:749B |
| 3AC4h |  | 6 | 10 | 4A6Bh |  | relais vers 01:7576 |
| 3ACAh |  | 6 | 1 | 4A6Fh |  | relais vers 01:75CB |
| 3AD0h |  | 6 | 8 | 4A7Ah |  | relais vers 01:75EE |
| 3AD6h |  | 6 | 1 | 4A8Eh |  | relais vers 01:7717 |
| 3ADCh |  | 6 | 2 | 4A9Dh |  | relais vers 01:7757 |
| 3AE2h | `_vputmap` | 6 | 37 | 4AA1h |  | relais vers 01:775D `_vputmap` |
| 3AE8h | `_vputs` | 6 | 18 | 4AA5h |  | relais vers 01:7885 `_vputs` |
| 3AEEh |  | 6 | 4 | 4AB5h |  | relais vers 01:78D2 |
| 3AF4h |  | 6 | 1 | 4ABDh |  | relais vers 01:78E7 |
| 3AFAh |  | 6 | 6 | 4AB9h |  | relais vers 01:78E7 |
| 3B00h |  | 6 | 1 | 4AC0h |  | relais vers 01:7902 |
| 3B06h |  | 6 | 16 | 4AC3h |  | relais vers 01:7902 |
| 3B0Ch |  | 6 | 2 | 4AC7h |  | relais vers 01:7947 |
| 3B12h |  | 6 | 5 | 4ACFh |  | relais vers 01:7963 |
| 3B18h |  | 6 | 3 | 4AD3h |  | relais vers 01:7992 |
| 3B1Eh |  | 6 | 2 | 56DDh |  | relais vers 0C:6896 |
| 3B24h |  | 6 | 2 | 5664h |  | relais vers 0B:68DC |
| 3B2Ah |  | 6 | 1 | 5661h |  | relais vers 0B:6836 |
| 3B30h |  | 12 | 1 | 5668h |  |  |
| 3B3Ch |  | 6 | 5 | 4E0Dh |  | relais vers 04:6871 |
| 3B42h |  | 6 | 5 | 4E11h |  | relais vers 04:6896 |
| 3B48h |  | 6 | 5 | 4E15h |  | relais vers 04:68A9 |
| 3B4Eh |  | 6 | 5 | 4E19h |  | relais vers 04:68BC |
| 3B54h |  | 6 | 6 | 4A0Ah, 5724h, 5760h |  | relais vers 01:6816 |
| 3B5Ah |  | 6 | 1 |  |  | relais vers 01:68A3 |
| 3B60h |  | 6 | 3 | 4A14h |  | relais vers 01:693B |
| 3B66h |  | 6 | 3 | 4A18h |  | relais vers 01:6946 |
| 3B6Ch |  | 6 | 1 | 4A1Ch |  | relais vers 01:695A |
| 3B72h |  | 6 | 4 | 4A1Fh |  | relais vers 01:6960 |
| 3B78h |  | 6 | 2 | 4A23h |  | relais vers 01:6A40 |
| 3B7Eh |  | 6 | 2 | 55F9h |  | relais vers 0B:495E |
| 3B84h |  | 6 | 2 | 55FDh |  | relais vers 0B:49DA |
| 3B8Ah |  | 6 | 2 | 5063h |  | relais vers 06:5AB9 |
| 3B90h |  | 6 | 2 | 5601h |  | relais vers 0B:4C37 |
| 3B96h |  | 6 | 2 | 55E9h |  | relais vers 0B:4169 |
| 3B9Ch |  | 6 | 2 | 55F5h |  | relais vers 0B:48FB |
| 3BA2h |  | 6 | 2 | 4ACBh |  | relais vers 01:7954 |
| 3BA8h | `_vputsn` | 6 | 4 | 4AA9h |  | relais vers 01:7896 `_vputsn` |
| 3BAEh |  | 6 | 7 | 4E61h |  | relais vers 04:704E |
| 3BB4h |  | 6 | 7 | 4E5Dh |  | relais vers 04:704A |
| 3BBAh |  | 6 | 4 | 50E5h |  | relais vers 06:7B38 |
| 3BC0h |  | 6 | 9 | 4E65h |  | relais vers 04:7052 |
| 3BC6h |  | 6 | 8 | 514Bh |  | relais vers 07:456C |
| 3BCCh |  | 6 | 9 | 4DBDh |  | relais vers 04:4C96 |
| 3BD2h |  | 6 | 9 | 4D0Fh |  | relais vers 03:76BC |
| 3BD8h |  | 6 | 2 | 5672h |  | relais vers 0B:7283 |
| 3BDEh |  | 6 | 2 | 49A0h |  | relais vers 01:45E0 |
| 3BE4h |  | 6 | 2 | 49A4h |  | relais vers 01:45FC |
| 3BEAh |  | 6 | 2 | 49ACh |  | relais vers 01:465B |
| 3BF0h |  | 6 | 6 | 49B0h |  | relais vers 01:4671 |
| 3BF6h |  | 6 | 24 | 49B8h |  | relais vers 01:4694 |
| 3BFCh |  | 6 | 2 | 49BCh |  | relais vers 01:469A |
| 3C02h |  | 6 | 2 | 49C0h |  | relais vers 01:469F |
| 3C08h |  | 6 | 3 | 49C4h |  | relais vers 01:46A3 |
| 3C0Eh |  | 6 | 1 | 49C8h |  | relais vers 01:46AE |
| 3C14h |  | 6 | 3 | 49CCh |  | relais vers 01:4706 |
| 3C1Ah |  | 6 | 2 | 49D8h |  | relais vers 01:479B |
| 3C20h |  | 6 | 2 | 49E4h |  | relais vers 01:47D1 |
| 3C26h |  | 6 | 2 | 49F0h |  | relais vers 01:4AA0 |
| 3C2Ch |  | 6 | 3 | 4A02h |  | relais vers 01:4D70 |
| 3C32h |  | 6 | 1 | 4A06h |  | relais vers 01:5632 |
| 3C38h | `_GRBUFCPY` | 6 | 4 | 4E39h |  | relais vers 04:6B72 `_GRBUFCPY` |
| 3C3Eh |  | 6 | 4 | 4DDDh |  | relais vers 04:6401 |
| 3C44h |  | 6 | 3 | 4E3Dh |  | relais vers 04:6C02 |
| 3C4Ah |  | 6 | 2 | 4E41h |  | relais vers 04:6C0F |
| 3C50h |  | 6 | 13 | 4A99h |  | relais vers 01:7741 |
| 3C56h |  | 6 | 3 | 53D6h |  | relais vers 09:5F17 |
| 3C5Ch |  | 6 | 2 | 53E2h |  | relais vers 09:5F32 |
| 3C62h |  | 6 | 2 | 565Ah |  | relais vers 0B:6755 |
| 3C68h |  | 6 | 2 | 566Eh |  | relais vers 0B:7112 |
| 3C6Eh |  | 6 | 3 | 4998h |  | relais vers 01:4526 |
| 3C74h |  | 6 | 8 | 4FA8h |  | relais vers 06:4B0C |
| 3C7Ah |  | 6 | 27 | 49A8h |  | relais vers 01:4655 |
| 3C80h |  | 6 | 46 | 4A86h |  | relais vers 01:76A3 |
| 3C86h |  | 6 | 2 | 50A4h |  | relais vers 06:68A1 |
| 3C8Ch |  | 6 | 6 | 4A76h |  | relais vers 01:75DF |
| 3C92h |  | 6 | 10 | 4A67h |  | relais vers 01:7568 |
| 3C98h |  | 6 | 3 | 4A63h |  | relais vers 01:7544 |
| 3C9Eh | `_newline` | 6 | 20 | 4A5Fh |  | relais vers 01:74D5 `_newline` |
| 3CA4h |  | 6 | 10 | 4A5Bh |  | relais vers 01:74CB |
| 3CAAh |  | 6 | 7 | 49ECh |  | relais vers 01:4916 |
| 3CB0h |  | 6 | 5 | 4A72h |  | relais vers 01:75CB |
| 3CB6h |  | 6 | 27 | 4A8Ah, 5EBBh |  | relais vers 01:76F4 |
| 3CBCh |  | 6 | 16 | 4A95h |  | relais vers 01:7736 |
| 3CC2h |  | 6 | 16 | 4A91h |  | relais vers 01:7717 |
| 3CC8h | `_putmap` | 6 | 22 | 4A27h |  | relais vers 01:7164 `_putmap` |
| 3CCEh |  | 6 | 2 | 4D0Bh |  | relais vers 03:7604 |
| 3CD4h |  | 6 | 2 | 4C33h |  | relais vers 03:53C7 |
| 3CDAh | `_CONVOP1` | 6 | 24 | 5577h |  | relais vers 0A:5E0E `_CONVOP1` |
| 3CE0h |  | 6 | 11 | 4D27h |  | relais vers 03:7783 |
| 3CE6h |  | 6 | 2 | 4D07h |  | relais vers 03:75FE |
| 3CECh |  | 6 | 7 | 4C77h |  | relais vers 03:5A6E |
| 3CF2h |  | 6 | 2 | 4C37h |  | relais vers 03:53D0 |
| 3CF8h |  | 6 | 3 | 4C1Bh |  | relais vers 03:434D |
| 3CFEh |  | 6 | 3 | 4980h |  | relais vers 01:434E |
| 3D04h |  | 6 | 2 | 4984h |  | relais vers 01:43B0 |
| 3D0Ah |  | 24 | 7 | 4A33h |  |  |
| 3D22h |  | 6 | 2 | 5229h |  | relais vers 08:45E7 |
| 3D28h |  | 6 | 2 | 51F9h |  | relais vers 08:4431 |
| 3D2Eh |  | 6 | 3 | 522Dh |  | relais vers 08:465D |
| 3D34h |  | 6 | 3 | 51FDh |  | relais vers 08:4447 |
| 3D3Ah | `_SET_ABS_DEST_ADDR` | 6 | 76 | 5285h |  | relais vers 08:4720 `_SET_ABS_DEST_ADDR` |
| 3D40h | `_mm_lddr` | 6 | 7 | 52F1h |  | relais vers 08:54A1 `_mm_lddr` |
| 3D46h |  | 6 | 6 | 520Dh |  | relais vers 08:4592 |
| 3D4Ch |  | 6 | 9 | 5211h |  | relais vers 08:4599 |
| 3D52h |  | 6 | 21 | 5221h |  | relais vers 08:45C4 |
| 3D58h |  | 6 | 9 | 5215h |  | relais vers 08:45A0 |
| 3D5Eh |  | 6 | 44 | 5219h |  | relais vers 08:45A7 |
| 3D64h | `_mm_ldir` | 6 | 25 | 52EDh, 5839h |  | relais vers 08:530E `_mm_ldir` |
| 3D6Ah |  | 6 | 2 | 5225h |  | relais vers 08:45DA |
| 3D70h |  | 6 | 2 | 51F5h |  | relais vers 08:4423 |
| 3D76h |  | 6 | 2 | 5518h |  | relais vers 0A:4D62 |
| 3D7Ch |  | 6 | 4 | 50DDh |  | relais vers 06:7B30 |
| 3D82h |  | 6 | 5 | 50E1h |  | relais vers 06:7B35 |
| 3D88h |  | 6 | 4 | 50D9h |  | relais vers 06:7B2B |
| 3D8Eh |  | 6 | 37 | 5494h |  | relais vers 0A:4217 |
| 3D94h |  | 6 | 86 | 521Dh |  | relais vers 08:45AE |
| 3D9Ah |  | 6 | 12 | 4E85h |  | relais vers 04:70F9 |
| 3DA0h |  | 6 | 9 | 4C6Bh |  | relais vers 03:59F1 |
| 3DA6h |  | 6 | 8 | 50F1h |  | relais vers 06:7C40 |
| 3DACh |  | 6 | 1 |  |  | relais vers 03:69CD |
| 3DB2h |  | 6 | 2 | 4C53h |  | relais vers 03:5817 |
| 3DB8h |  | 6 | 2 | 4C73h |  | relais vers 03:5A67 |
| 3DBEh |  | 6 | 35 | 4CBFh |  | relais vers 03:62CF |
| 3DC4h |  | 6 | 7 | 4C67h |  | relais vers 03:59B8 |
| 3DCAh | `_clrLCD` | 6 | 5 | 4A7Eh |  | relais vers 01:7669 `_clrLCD` |
| 3DD0h | `_puts` | 6 | 56 | 4A37h |  | relais vers 01:72FF `_puts` |
| 3DD6h |  | 6 | 2 | 4C13h |  | relais vers 03:4327 |
| 3DDCh |  | 6 | 3 | 5653h |  | relais vers 0B:6633 |
| 3DE2h |  | 6 | 2 | 4990h |  | relais vers 01:44E3 |
| 3DE8h |  | 6 | 1 |  |  | relais vers 0D:5951 |
| 3DEEh | `_clrScrn` | 6 | 39 | 4A82h |  | relais vers 01:768D `_clrScrn` |
| 3DF4h |  | 6 | 3 | 555Bh |  | relais vers 0A:5A0C |
| 3DFAh |  | 6 | 2 |  |  | relais vers 0D:5932 |
| 3E00h |  | 6 | 2 | 539Bh |  | relais vers 09:53C9 |
| 3E06h |  | 6 | 1 | 5398h |  | relais vers 09:5360 |
| 3E0Ch |  | 6 | 1 |  |  | relais vers 07:46B2 |
| 3E12h |  | 6 | 1 |  |  | relais vers 07:473B |
| 3E18h |  | 6 | 3 | 4121h |  | relais vers 07:4776 |
| 3E1Eh |  | 6 | 6 | 4C9Fh |  | relais vers 03:6284 |
| 3E24h |  | 6 | 2 | 499Ch |  | relais vers 01:45D5 |
| 3E2Ah |  | 6 | 3 | 4D3Fh |  | relais vers 03:7EBE |
| 3E30h |  | 6 | 4 | 4DCDh |  | relais vers 04:504F |
| 3E36h | `_runindicoff` | 6 | 5 | 4AB1h |  | relais vers 01:78BA `_runindicoff` |
| 3E3Ch |  | 6 | 6 | 4994h |  | relais vers 01:4516 |
| 3E42h |  | 6 | 3 | 5375h |  | relais vers 09:401E |
| 3E48h |  | 6 | 2 | 5379h |  | relais vers 09:41D6 |
| 3E4Eh | `_getkey` | 6 | 14 | 55AAh |  | relais vers 0A:68B7 `_getkey` |
| 3E54h |  | 6 | 6 | 4AD7h |  | relais vers 01:79B9 |
| 3E5Ah |  | 6 | 9 | 498Ch |  | relais vers 01:44CD |
| 3E60h | `_runindicon` | 6 | 2 | 4AADh |  | relais vers 01:78A2 `_runindicon` |
| 3E66h |  | 6 | 5 | 49F7h |  | relais vers 01:4ADB |
| 3E6Ch |  | 6 | 4 | 49FBh |  | relais vers 01:4AF6 |
| 3E72h |  | 6 | 2 | 49B4h |  | relais vers 01:4679 |
| 3E78h |  | 6 | 2 | 4ADBh |  | relais vers 01:79EC |
| 3E7Eh |  | 6 | 3 | 53DEh |  | relais vers 09:5F2D |
| 3E84h |  | 6 | 2 | 4DF1h |  | relais vers 04:656D |
| 3E8Ah |  | 6 | 10 | 49E0h |  | relais vers 01:47C5 |
| 3E90h |  | 6 | 11 | 49E8h |  | relais vers 01:4872 |
| 3E96h |  | 12 | 35 | 49DCh |  |  |
| 3EA2h |  | 6 | 3 | 49D0h |  | relais vers 01:4779 |
| 3EA8h |  | 6 | 3 | 49D4h |  | relais vers 01:478A |
| 3EAEh |  | 6 | 3 | 5550h |  | relais vers 0A:5602 |
| 3EB4h |  | 6 | 2 | 56BFh |  | relais vers 0C:5C6C |
| 3EBAh |  | 6 | 4 | 545Ch |  | relais vers 09:64B6 |
| 3EC0h |  | 6 | 5 | 5458h |  | relais vers 09:6497 |
| 3EC6h |  | 6 | 1 | 5554h |  | relais vers 0A:5602 |
| 3ECCh |  | 6 | 1 | 5056h |  | relais vers 06:52D6 |
| 3ED2h |  | 6 | 1 | 508Eh |  | relais vers 06:5F7A |
| 3ED8h |  | 6 | 1 | 56B8h |  | relais vers 0C:5770 |
| 3EDEh |  | 6 | 1 | 539Fh |  | relais vers 09:5467 |
| 3EE4h |  | 6 | 1 | 4F9Eh |  | relais vers 06:4339 |
| 3EEAh |  | 6 | 1 | 56C3h |  | relais vers 0C:5F0E |
| 3EF0h |  | 6 | 1 | 56A5h |  | relais vers 0C:506D |
| 3EF6h |  | 6 | 1 | 5060h |  | relais vers 06:5830 |
| 3EFCh |  | 6 | 1 | 4DBAh |  | relais vers 04:4C12 |
| 3F02h |  | 6 | 1 | 4DB7h |  | relais vers 04:4BD7 |
| 3F08h |  | 6 | 1 | 56C6h |  | relais vers 0C:6085 |
| 3F0Eh |  | 6 | 1 | 508Bh |  | relais vers 06:5E7F |
| 3F14h |  | 6 | 1 | 4A11h |  | relais vers 01:68DD |
| 3F1Ah |  | 6 | 1 | 5100h |  | relais vers 06:7D06 |
| 3F20h |  | 6 | 1 | 55E6h |  | relais vers 0B:4031 |
| 3F26h |  | 6 | 1 | 566Bh |  | relais vers 0B:69C8 |
| 3F2Ch |  | 6 | 1 | 497Dh |  | relais vers 01:4000 |
| 3F32h |  | 6 | 1 | 4A0Eh |  | relais vers 01:6827 |
| 3F38h |  | 6 | 1 | 5455h |  | relais vers 09:631A |
| 3F3Eh |  | 6 | 1 | 4FA5h |  | relais vers 06:47D5 |
| 3F44h |  | 6 | 1 | 50A1h |  | relais vers 06:67FF |
| 3F4Ah |  | 6 | 1 | 5638h |  | relais vers 0B:5488 |
| 3F50h |  | 6 | 1 | 565Eh |  | relais vers 0B:67FB |
| 3F56h |  | 6 | 1 | 50A8h |  | relais vers 06:6AC2 |
| 3F5Ch |  | 6 | 1 | 50ABh |  | relais vers 06:6B66 |
| 3F62h |  | 6 | 1 | 50BEh |  | relais vers 06:7267 |
| 3F68h |  | 18 | 1 | 50FDh |  |  |
| 3F7Ah |  | 6 | 1 | 4EADh |  | relais vers 04:7E49 |
| 3F80h |  | 6 | 1 | 4EB0h |  | relais vers 04:7E4E |
| 3F86h |  | 6 | 1 | 4EB3h |  | relais vers 04:7E53 |
| 3F8Ch |  | 12 | 1 | 5389h |  |  |
| 3F98h |  | 12 | 1 | 55A7h |  |  |
| 3FA4h |  | 6 | 1 | 49F4h |  | relais vers 01:4AAA |
| 3FAAh |  | 6 | 1 | 49FFh |  | relais vers 01:4D0E |
| 3FB0h |  | 6 | 2 | 4988h |  | relais vers 01:4499 |
| 3FB6h | `_putc` | 6 | 128 | 4A2Bh |  | relais vers 01:7236 `_putc` |
| 3FBCh | `_FPMULT` | 6 | 6 | 548Ch |  | relais vers 0A:4116 `_FPMULT` |
| 3FC2h | `_FPADD` | 6 | 5 | 5478h |  | relais vers 0A:4033 `_FPADD` |
