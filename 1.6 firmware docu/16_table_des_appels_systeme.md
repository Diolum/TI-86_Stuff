# 16. Table des appels système

[Sommaire](README.md) | [Précédent](15_composants_et_pistes.md) | [Suivant](17_extensions_et_programmes_officiels.md)

La page 0Dh de la ROM commence par une table de 1559 entrées. C'est par elle que les programmes assembleur appellent le système : l'adresse d'une entrée ne change pas d'une version de ROM à l'autre, alors que la routine visée peut bouger.

Une entrée est soit `CALL adresse` suivi de `RET`, soit `JP adresse`. Quand la routine est dans une autre page, l'entrée vise un relais de la page 0 qui change de page, appelle la routine et revient.

152 entrées portent un nom dans les fichiers de Texas Instruments. 17 entrées ne visent pas du code mais une donnée (constante, table) : elles sont marquées « donnée ».

La dernière colonne reprend le rôle de la routine visée quand il est établi ; le même rôle figure dans les listings de `asm/`.

| Entrée | Nom TI | Vise | Routine réelle | Nature | Rôle |
|---|---|---|---|---|---|
| 4000h |  | 000Bh |  | code | teste le bit 0 de (IY+7) : une valeur est-elle présente dans OP1 |
| 4004h |  | 0013h |  | code |  |
| 4008h |  | 0023h |  | code |  |
| 400Ch |  | 002Bh |  | code |  |
| 4010h |  | 0033h |  | code | charge dans HL le mot rangé à l'adresse HL |
| 4014h |  | 0088h |  | code |  |
| 4018h |  | 00C5h |  | code | remet le bit 2 de (IY+27) et marque le graphe à retracer (graphdraw, par 001Bh) |
| 401Ch |  | 00CCh |  | code | marque le graphe à retracer (graphdraw) |
| 4020h |  | 00D6h |  | code | graphe à retracer : comme 00CCh, sans lever le bit 1 de (IY+21) |
| 4024h |  | 00E6h |  | code | graphe à retracer et, hors calcul du graphe ou de la table, table à recalculer (bit 1 de (IY+22)) ; appelée à la suppression d'une... |
| 4028h |  | 00EEh |  | code |  |
| 402Ch |  | 00F3h |  | code |  |
| 4030h |  | 00F8h |  | code |  |
| 4034h |  | 00FDh |  | code |  |
| 4038h |  | 0102h |  | code |  |
| 403Ch |  | 0107h |  | code |  |
| 4040h |  | 010Dh |  | code | `_putc` ; avec A = 3Ah |
| 4044h |  | 0113h |  | code |  |
| 4048h |  | 0115h |  | code |  |
| 404Ch |  | 0125h |  | code |  |
| 4050h |  | 012Ah |  | code | fait tourner le motif de l'indicateur d'activité, une fois tous les 28 appels |
| 4054h |  | 0154h |  | donnée |  |
| 4058h |  | 0170h |  | code | à chaque interruption d'horloge : compteur d'attente C00Bh et compteur d'extinction automatique C009h |
| 405Ch |  | 0194h |  | code | attend une interruption si le compteur C00Bh est à zéro |
| 4060h |  | 019Bh |  | code | relance le compteur d'extinction automatique (A1h dans C00Ah) |
| 4064h |  | 01A1h |  | code |  |
| 4068h |  | 0245h |  | code |  |
| 406Ch |  | 0252h |  | code |  |
| 4070h |  | 0259h |  | code |  |
| 4074h |  | 025Dh |  | code |  |
| 4078h |  | 026Bh |  | code |  |
| 407Ch |  | 0271h |  | code |  |
| 4080h |  | 0275h |  | code |  |
| 4084h |  | 0285h |  | code |  |
| 4088h |  | 02D8h |  | code |  |
| 408Ch |  | 03A1h |  | code |  |
| 4090h |  | 04B1h |  | code | reprend un caractère de la file de touches C1C6h (retenue s'il y en a un) |
| 4094h |  | 04DBh |  | code | range un caractère dans la file de 16 touches (C1C6h) |
| 4098h |  | 0527h |  | code | rétablit l'écran mis de côté par 0508h et recalcule la place des menus |
| 409Ch |  | 056Eh |  | code | touche QUIT : pile du processeur remise à C1D6h, retour à l'écran de calcul ; reprise après une erreur, filets posés en 09:5315, 09:4A18 |
| 409Fh |  | 0577h |  | code |  |
| 40A2h |  | 058Bh |  | code |  |
| 40A5h |  | 05A0h |  | code |  |
| 40A9h |  | 05B4h |  | code | reprise après une erreur : pile remise à C1D6h, ouverture du message d'erreur (écran 98h) ; reprise après une erreur, filets posés en... |
| 40ADh |  | 05C1h |  | code |  |
| 40B1h |  | 05CFh |  | code | ouvre l'écran d'un enregistrement de genre 1 : sortie de l'écran courant, mise de côté s'il est couvert, installation du nouveau |
| 40B5h |  | 06BBh |  | code | quitte le contexte d'écran courant (deux étapes) |
| 40B9h |  | 06C1h |  | code |  |
| 40BDh |  | 06CAh |  | code | appelle l'adresse 2 du contexte courant |
| 40C1h |  | 06D8h |  | code | appelle l'adresse 3 du contexte courant |
| 40C5h |  | 06EBh |  | code | appelle l'adresse 6 du contexte courant |
| 40C9h |  | 06FCh |  | code | appelle l'adresse 5 du contexte courant |
| 40CDh |  | 070Eh |  | code | appelle l'adresse 1 du contexte courant (traitement d'une touche) |
| 40D1h |  | 071Dh |  | code | routine de contexte, rangée comme deuxième routine en 09:64AA |
| 40D5h |  | 072Fh |  | code | retire un menu ; sans menu, quitte l'écran courant ou revient à l'écran qu'il couvrait |
| 40D9h |  | 07AEh |  | code | quitte le graphe du solveur : bit 1 de (IY+8) remis, variable temporaire effacée, graphe à retracer |
| 40DDh |  | 07BCh |  | code | reprise après une erreur, filets posés en 00:0D47, 00:07BC |
| 40E1h |  | 07CBh |  | code | installe un contexte d'écran (variante) |
| 40E5h |  | 07D1h |  | code | installe un contexte d'écran : copie le descripteur HL en C1A7h |
| 40E9h |  | 07D9h |  | code |  |
| 40EDh |  | 07DCh |  | code |  |
| 40F1h |  | 0B19h |  | code | enregistrement INITC (écran 53h), exécuté aussi comme code : LD B,C, NOP, LD D,E, puis JP 3F6Eh |
| 40F5h |  | 0B25h |  | code | enregistrement EDIT (écran 53h), exécuté aussi comme code : LD B,C, NOP, LD D,E, puis JP 3F6Eh |
| 40F9h |  | 0BD5h |  | code | enregistrement QUIT (genre 4), exécuté aussi comme code : INC B, puis JP 056Eh |
| 40FDh |  | 0BDEh |  | code |  |
| 4101h |  | 0C34h |  | code |  |
| 4105h |  | 0C67h |  | code |  |
| 4109h |  | 0D33h |  | code |  |
| 410Dh |  | 0D51h |  | code |  |
| 4111h |  | 0D63h |  | code |  |
| 4115h |  | 0DAAh |  | code |  |
| 4119h |  | 0E00h |  | code | vide la zone et les emplacements des applications installées (D621h = haut de la zone) |
| 411Dh |  | 2DD4h | 07:4712 | relais |  |
| 4121h |  | 3E18h | 07:4776 | relais |  |
| 4125h |  | 2AB6h | 07:4765 | relais |  |
| 4129h |  | 0E4Ah |  | code |  |
| 412Dh |  | 0E84h |  | code | lève l'erreur 35 « AXES » |
| 4130h |  | 0E88h |  | code | lève l'erreur 36 « FLD-ORDER » |
| 4133h |  | 0E8Ch |  | code | lève l'erreur 34 « STAT PLOT » |
| 4136h |  | 0E90h |  | code | lève l'erreur 1 « OVERFLOW » |
| 4139h |  | 0E94h |  | code | lève l'erreur 2 « DIV BY ZERO » |
| 413Ch |  | 0E98h |  | code | lève l'erreur 3 « SINGULAR MAT » |
| 413Fh |  | 0E9Ch |  | code | lève l'erreur 4 « DOMAIN » |
| 4142h |  | 0EA0h |  | code | lève l'erreur 5 « INCREMENT » |
| 4145h |  | 0EA4h |  | code | lève l'erreur 7 « SYNTAX » |
| 4148h |  | 0EA8h |  | code | lève l'erreur 8 « NUMBER BASE » |
| 414Bh |  | 0EACh |  | code | lève l'erreur 9 « MODE » |
| 414Eh |  | 0EB0h |  | code | lève l'erreur 10 « DATA TYPE » |
| 4151h |  | 0EB4h |  | code | lève l'erreur 11 « ARGUMENT » |
| 4154h |  | 0EB8h |  | code | lève l'erreur 12 « DIM MISMATCH » |
| 4157h |  | 0EBCh |  | code | lève l'erreur 13 « DIMENSION » |
| 415Ah |  | 0EC0h |  | code | lève l'erreur 14 « UNDEFINED » |
| 415Dh |  | 0EC4h |  | code | lève l'erreur 15 « MEMORY » |
| 4160h |  | 0EC4h |  | code | lève l'erreur 15 « MEMORY » |
| 4163h |  | 0EC8h |  | code |  |
| 4166h |  | 0ECDh |  | code | lève l'erreur 15 « MEMORY » ; reprise après une erreur, filets posés en 06:4BE1, 06:75DE, 0C:65D5, 0C:57B9, 0C:5B31, 06:5892 |
| 4169h |  | 0ED1h |  | code | lève l'erreur 16 « RESERVED » |
| 416Ch |  | 0ED5h |  | code | lève l'erreur 17 « INVALID » |
| 416Fh |  | 0ED9h |  | code | lève l'erreur 18 « ILLEGAL NEST » |
| 4172h |  | 0EDDh |  | code | lève l'erreur 19 « BOUND » |
| 4175h |  | 0EE1h |  | code | lève l'erreur 20 « GRAPH WINDOW » |
| 4178h |  | 0EE5h |  | code | lève l'erreur 21 « ZOOM » |
| 417Bh |  | 0EE9h |  | code | lève l'erreur 6 « BREAK » |
| 417Eh |  | 0EEDh |  | code | lève l'erreur 23 « STAT » |
| 4181h |  | 0EF1h |  | code | lève l'erreur 24 « CONVERSION » |
| 4184h |  | 0EF5h |  | code | lève l'erreur 25 « SOLVER » |
| 4187h |  | 0EFDh |  | code | lève l'erreur 28 « ITERATIONS » |
| 418Ah |  | 0F01h |  | code | lève l'erreur 29 « BAD GUESS » |
| 418Dh |  | 0F05h |  | code | lève l'erreur 30 « DIF EQ SETUP » |
| 4190h |  | 0F09h |  | code | lève l'erreur 32 « POLY » |
| 4193h |  | 0F0Dh |  | code | lève l'erreur 33 « TOL NOT MET » |
| 4196h |  | 0F11h |  | code | lève l'erreur 37 « LINK » |
| 4199h |  | 0F13h |  | code | lève l'erreur A |
| 419Ch |  | 0F16h |  | code | lève de nouveau l'erreur notée en C381h |
| 41A1h |  | 0F41h |  | code | pose un filet d'erreur, reprise en HL |
| 41A4h |  | 0F67h |  | code | retire le dernier filet d'erreur |
| 41A7h |  | 0F7Fh |  | donnée |  |
| 41ABh |  | 0F80h |  | donnée |  |
| 41AFh |  | 0F89h |  | donnée |  |
| 41B3h |  | 0F9Dh |  | donnée |  |
| 41B7h |  | 0FB1h |  | code | copie 10 octets de 0F9Dh à l'adresse donnée par DE |
| 41BBh |  | 0FB7h |  | code | copie 10 octets de 0FA7h à l'adresse donnée par DE |
| 41BFh |  | 0FBDh |  | code | multiplie HL par 10 ; retenue si le résultat dépasse 16 bits ; HL = HL × 10 |
| 41C3h |  | 0FC9h |  | code |  |
| 41C7h |  | 0FCCh |  | code |  |
| 41CBh |  | 0FD1h |  | code | rend le type de la variable nommée dans OP1 : (C089h) masqué par 1Fh |
| 41CFh |  | 0FD7h |  | code |  |
| 41D3h |  | 0FE0h |  | code |  |
| 41D7h |  | 0FE3h |  | code |  |
| 41DBh |  | 0FE3h |  | code |  |
| 41DFh |  | 0FE6h |  | code |  |
| 41E3h |  | 0FEBh |  | code |  |
| 41E7h |  | 0FEEh |  | code |  |
| 41EBh |  | 0FF1h |  | code |  |
| 41EFh |  | 1006h |  | code |  |
| 41F3h |  | 100Eh |  | code |  |
| 41F7h |  | 1013h |  | code |  |
| 41FBh |  | 1019h |  | code |  |
| 41FFh |  | 1060h |  | code |  |
| 4203h | `_OP3TOOP4` | 1075h |  | code |  |
| 4207h | `_OP1TOOP4` | 107Eh |  | code |  |
| 420Bh | `_OP2TOOP4` | 1087h |  | code |  |
| 420Fh |  | 108Ah |  | code | copie dans OP4 les 11 octets désignés par HL |
| 4213h | `_OP4TOOP2` | 1090h |  | code |  |
| 4217h | `_OP4TOOP3` | 1099h |  | code |  |
| 421Bh | `_OP3TOOP2` | 10A2h |  | code |  |
| 421Fh | `_OP1TOOP3` | 10AAh |  | code |  |
| 4223h |  | 10ADh |  | code | copie 11 octets de OP1 à l'adresse donnée par DE |
| 4227h | `_OP5TOOP2` | 10B2h |  | code |  |
| 422Bh | `_OP5TOOP6` | 10BAh |  | code |  |
| 422Fh | `_OP5TOOP4` | 10C2h |  | code |  |
| 4233h | `_OP1TOOP2` | 10CAh |  | code |  |
| 4237h |  | 10CDh |  | code | copie dans OP2 les 11 octets désignés par HL |
| 423Bh | `_OP6TOOP2` | 10D2h |  | code |  |
| 423Fh | `_OP6TOOP1` | 10DAh |  | code |  |
| 4243h | `_OP4TOOP1` | 10DFh |  | code |  |
| 4247h | `_OP5TOOP1` | 10E4h |  | code |  |
| 424Bh | `_OP3TOOP1` | 10E9h |  | code |  |
| 424Fh | `_OP4TOOP5` | 10EEh |  | code |  |
| 4253h | `_OP3TOOP5` | 10F6h |  | code |  |
| 4257h | `_OP2TOOP5` | 10FEh |  | code |  |
| 425Bh |  | 1101h |  | code | copie dans OP5 les 11 octets désignés par HL |
| 425Fh | `_OP2TOOP6` | 1106h |  | code |  |
| 4263h | `_OP1TOOP6` | 110Eh |  | code |  |
| 4267h |  | 1111h |  | code | copie dans OP6 les 11 octets désignés par HL |
| 426Bh | `_OP1TOOP5` | 1116h |  | code |  |
| 426Fh | `_OP2TOOP1` | 111Eh |  | code |  |
| 4273h |  | 1121h |  | code |  |
| 4277h |  | 1124h |  | code |  |
| 427Bh | `_MOV10B` | 1126h |  | code |  |
| 427Fh | `_MOV18` | 1128h |  | code |  |
| 4283h | `_mov9b` | 1128h |  | code |  |
| 4287h | `_MOV8B` | 112Ah |  | code |  |
| 428Bh | `_MOV7B` | 112Ch |  | code |  |
| 428Fh |  | 112Ch |  | code |  |
| 4293h | `_MOV6B` | 112Eh |  | code |  |
| 4297h | `_MOV5B` | 1130h |  | code |  |
| 429Bh | `_MOV4B` | 1132h |  | code |  |
| 429Fh | `_MOV3B` | 1134h |  | code |  |
| 42A3h | `_MOV2B` | 1136h |  | code |  |
| 42A7h |  | 113Bh |  | code | copie 8 octets de OP2+3 vers OP4+3 |
| 42ABh |  | 1143h |  | code | copie 8 octets de OP1+3 vers OP4+3 |
| 42AFh |  | 114Bh |  | code | copie 8 octets de OP4+3 vers OP1+3 |
| 42B3h |  | 1150h |  | code | copie 8 octets de OP2+3 vers OP1+3 |
| 42B7h |  | 1158h |  | code | copie 7 octets de OP3+3 vers OP2+3 |
| 42BBh |  | 1160h |  | code | copie 7 octets de OP5+3 vers OP1+3 |
| 42BFh |  | 1168h |  | code | copie 7 octets de OP3+3 vers OP1+3 |
| 42C3h |  | 1170h |  | code | copie 8 octets de OP3+3 vers OP1+3 |
| 42C7h |  | 1178h |  | code | copie dans OP3+3 les 7 octets désignés par HL |
| 42CBh | `_OP2TOOP3` | 117Dh |  | code |  |
| 42CFh |  | 1180h |  | code | copie dans OP3 les 11 octets désignés par HL |
| 42D3h | `_OP4TOOP6` | 1185h |  | code |  |
| 42D7h | `_MOV10TOOP1` | 118Dh |  | code |  |
| 42DBh |  | 1193h |  | code |  |
| 42DFh | `_MOV10TOOP2` | 1194h |  | code |  |
| 42E3h | `_MOVFROP1` | 119Ah |  | code |  |
| 42E7h | `_OP4SET1` | 11A0h |  | code |  |
| 42EBh | `_OP3SET1` | 11A5h |  | code |  |
| 42EFh | `_OP2SET8` | 11AAh |  | code |  |
| 42F3h |  | 11ADh |  | code |  |
| 42F7h | `_OP2SET5` | 11B1h |  | code |  |
| 42FBh | `_OP2SET4` | 11B8h |  | code |  |
| 42FFh |  | 11BBh |  | code |  |
| 4303h | `_OP2SET3` | 11BFh |  | code |  |
| 4307h |  | 11C2h |  | code |  |
| 430Bh |  | 11C6h |  | code |  |
| 430Fh | `_op1set1` | 11C7h |  | code |  |
| 4313h | `_OP1SET4` | 11CCh |  | code |  |
| 4317h | `_OP1SET3` | 11D3h |  | code |  |
| 431Bh | `_OP3SET2` | 11DAh |  | code |  |
| 431Fh | `_OP1SET2` | 11DFh |  | code |  |
| 4323h | `_OP2SET2` | 11E4h |  | code |  |
| 4327h |  | 11E7h |  | code |  |
| 432Bh |  | 11EBh |  | code |  |
| 432Fh | `_OP2SET1` | 11EFh |  | code |  |
| 4333h |  | 11F2h |  | code |  |
| 4337h |  | 11F4h |  | code |  |
| 433Bh |  | 11FCh |  | code |  |
| 433Fh |  | 11FDh |  | code |  |
| 4343h |  | 1201h |  | code |  |
| 4347h |  | 1202h |  | code |  |
| 434Bh |  | 1203h |  | code |  |
| 434Fh |  | 1204h |  | code |  |
| 4353h | `_OP4SET0` | 1212h |  | code |  |
| 4357h | `_OP3SET0` | 1217h |  | code |  |
| 435Bh | `_OP2SET0` | 121Ch |  | code |  |
| 435Fh | `_OP1SET0` | 1221h |  | code |  |
| 4363h |  | 1224h |  | code |  |
| 4367h | `_ZEROOP1M` | 1227h |  | code |  |
| 436Bh | `_ZEROOP1` | 122Ch |  | code |  |
| 436Fh | `_ZEROOP2` | 1231h |  | code |  |
| 4373h | `_ZEROOP3` | 1236h |  | code |  |
| 4377h |  | 1239h |  | code |  |
| 437Bh |  | 1241h |  | code |  |
| 437Fh |  | 1247h |  | code |  |
| 4383h |  | 1248h |  | code |  |
| 4387h |  | 124Fh |  | code |  |
| 438Bh |  | 1250h |  | code |  |
| 438Fh |  | 1255h |  | code |  |
| 4393h |  | 125Bh |  | code |  |
| 4397h |  | 1260h |  | code |  |
| 439Bh |  | 1263h |  | code |  |
| 439Fh |  | 1264h |  | code |  |
| 43A3h |  | 1269h |  | code |  |
| 43A7h |  | 126Ch |  | code |  |
| 43ABh |  | 126Dh |  | code |  |
| 43AFh |  | 1270h |  | code |  |
| 43B3h |  | 1286h |  | code |  |
| 43B7h |  | 128Bh |  | code |  |
| 43BBh |  | 1291h |  | code |  |
| 43BFh |  | 1294h |  | code |  |
| 43C3h |  | 1298h |  | code |  |
| 43C7h |  | 129Dh |  | code |  |
| 43CBh |  | 12A0h |  | code |  |
| 43CFh |  | 12A4h |  | code |  |
| 43D3h |  | 12BAh |  | code |  |
| 43D7h |  | 12BDh |  | code |  |
| 43DBh |  | 12C2h |  | code |  |
| 43DFh |  | 12C4h |  | code |  |
| 43E3h |  | 12C9h |  | code |  |
| 43E7h |  | 12CEh |  | code |  |
| 43EBh |  | 12D1h |  | code |  |
| 43EFh |  | 130Fh |  | code |  |
| 43F3h |  | 1311h |  | code |  |
| 43F7h |  | 1313h |  | code |  |
| 43FBh |  | 1314h |  | code |  |
| 43FFh |  | 131Eh |  | code |  |
| 4403h |  | 1327h |  | code |  |
| 4407h |  | 132Bh |  | code |  |
| 440Bh |  | 1333h |  | code |  |
| 440Fh |  | 133Bh |  | code |  |
| 4413h |  | 1343h |  | code |  |
| 4417h |  | 1348h |  | code |  |
| 441Bh |  | 1351h |  | code |  |
| 441Fh |  | 1357h |  | code |  |
| 4423h |  | 135Dh |  | code |  |
| 4427h |  | 1381h |  | code |  |
| 442Bh |  | 1388h |  | code |  |
| 442Fh |  | 138Dh |  | code |  |
| 4433h |  | 1398h |  | code |  |
| 4437h |  | 13A8h |  | code |  |
| 443Bh |  | 13B1h |  | code |  |
| 443Fh |  | 13B9h |  | code |  |
| 4443h |  | 13BEh |  | code |  |
| 4447h |  | 13C6h |  | code |  |
| 444Bh |  | 13CCh |  | code |  |
| 444Fh |  | 13D2h |  | code |  |
| 4453h |  | 13DEh |  | code |  |
| 4457h |  | 13E4h |  | code |  |
| 445Bh |  | 13EAh |  | code |  |
| 445Fh |  | 13FDh |  | code |  |
| 4463h |  | 1403h |  | code |  |
| 4467h |  | 1409h |  | code |  |
| 446Bh |  | 1412h |  | code |  |
| 446Fh |  | 141Bh |  | code |  |
| 4473h |  | 1420h |  | code |  |
| 4477h |  | 1428h |  | code |  |
| 447Bh |  | 142Dh |  | code |  |
| 447Fh |  | 1432h |  | code |  |
| 4483h |  | 1437h |  | code |  |
| 4487h |  | 143Fh |  | code |  |
| 448Bh |  | 1444h |  | code |  |
| 448Fh |  | 1449h |  | code |  |
| 4493h |  | 1451h |  | code |  |
| 4497h |  | 145Bh |  | code |  |
| 449Bh |  | 1460h |  | code |  |
| 449Fh |  | 1463h |  | code |  |
| 44A3h |  | 1465h |  | code |  |
| 44A7h |  | 146Ah |  | code |  |
| 44ABh |  | 1470h |  | code |  |
| 44AFh |  | 1476h |  | code |  |
| 44B3h |  | 147Ch |  | code |  |
| 44B7h |  | 147Fh |  | code |  |
| 44BBh |  | 1483h |  | code |  |
| 44BFh |  | 1486h |  | code |  |
| 44C3h |  | 14BAh |  | code |  |
| 44C7h |  | 14BEh |  | code |  |
| 44CBh |  | 14BFh |  | code |  |
| 44CFh |  | 14C5h |  | code |  |
| 44D3h |  | 14C7h |  | code |  |
| 44D7h |  | 14C8h |  | code |  |
| 44DBh |  | 14CEh |  | code |  |
| 44DFh |  | 14ECh |  | code |  |
| 44E3h |  | 14F8h |  | code |  |
| 44E7h |  | 14FDh |  | code | met dans OP2 la constante numéro A de la table 1510h (0 : 180/π, 1 : π/2, 2 : π/4, 3 : log(e), 4 : π, 5 : π/180, 6 : ln(10)) |
| 44EBh |  | 151Ah |  | donnée |  |
| 44EFh |  | 1524h |  | donnée |  |
| 44F3h |  | 1556h |  | donnée |  |
| 44F7h |  | 155Dh |  | donnée |  |
| 44FBh |  | 1564h |  | donnée |  |
| 44FFh |  | 156Bh |  | donnée |  |
| 4503h |  | 1572h |  | code |  |
| 4507h |  | 15AEh |  | code |  |
| 450Bh |  | 15D9h |  | code |  |
| 450Fh |  | 15DFh |  | code |  |
| 4513h |  | 15E5h |  | code |  |
| 4517h |  | 15EAh |  | code |  |
| 451Bh |  | 15F1h |  | code |  |
| 451Fh |  | 15F4h |  | code |  |
| 4523h |  | 15FFh |  | code |  |
| 4527h |  | 1607h |  | code | OP1 = OP1 × 10 (exposant + 1), OVERFLOW au dépassement |
| 452Bh |  | 160Ah |  | code |  |
| 452Fh |  | 1612h |  | code |  |
| 4533h |  | 1665h |  | code |  |
| 4537h |  | 1668h |  | code |  |
| 453Bh |  | 166Ch |  | code |  |
| 453Fh |  | 166Ch |  | code |  |
| 4543h |  | 166Fh |  | code |  |
| 4547h |  | 1678h |  | code |  |
| 454Bh |  | 1684h |  | code |  |
| 454Fh |  | 1689h |  | code |  |
| 4553h |  | 1695h |  | code |  |
| 4557h |  | 1699h |  | code |  |
| 455Bh |  | 16A0h |  | code |  |
| 455Fh |  | 16A5h |  | code |  |
| 4563h |  | 16AAh |  | code |  |
| 4567h |  | 16AFh |  | code |  |
| 456Bh |  | 16B4h |  | code | met dans OP1 le nom de la variable θ |
| 456Fh |  | 16BAh |  | code | met dans OP1 le nom de la variable r |
| 4573h |  | 16BFh |  | code | met dans OP1 le nom de la variable x |
| 4577h |  | 16C6h |  | code | met dans OP1 le nom de la variable y |
| 457Bh |  | 16CBh |  | code | met dans OP1 le nom de la variable t |
| 457Fh |  | 16D0h |  | code |  |
| 4583h |  | 16D7h |  | code |  |
| 4587h |  | 16DFh |  | code |  |
| 458Bh |  | 16E0h |  | code |  |
| 458Fh |  | 16ECh |  | code |  |
| 4593h |  | 16F0h |  | code |  |
| 4597h |  | 16F6h |  | code | teste le bit 0 de (IY+0) : éléments complexes |
| 459Bh |  | 16FBh |  | code | lève le bit 0 de (IY+0) : éléments complexes |
| 459Fh |  | 1700h |  | code | compare l'exposant de OP1 à celui de OP2 |
| 45A3h |  | 1706h |  | code | compare l'exposant de OP1 à 1 |
| 45A7h |  | 1709h |  | code |  |
| 45ABh |  | 170Ah |  | code |  |
| 45AFh |  | 1710h |  | code | compare l'exposant de OP1 à -1 : retenue sous 0,1 |
| 45B3h |  | 1715h |  | code |  |
| 45B7h |  | 171Ah |  | code |  |
| 45BBh |  | 1721h |  | code |  |
| 45BFh |  | 1728h |  | code | teste le bit 5 de (IY+29h) |
| 45C3h |  | 172Dh |  | code | baisse le bit 0 de (IY+0) : éléments réels |
| 45C7h |  | 1732h |  | code |  |
| 45CBh |  | 1739h |  | code |  |
| 45CFh |  | 173Eh |  | code |  |
| 45D3h |  | 1743h |  | code |  |
| 45D7h |  | 1746h |  | code |  |
| 45DBh |  | 174Ch |  | code | Z si le type est une équation : 0Ah ou 14h |
| 45DFh |  | 1754h |  | code |  |
| 45E3h |  | 175Ch |  | code |  |
| 45E7h |  | 1761h |  | code |  |
| 45EBh |  | 1764h |  | code |  |
| 45EFh |  | 1769h |  | code |  |
| 45F3h |  | 1777h |  | code |  |
| 45F7h |  | 177Eh |  | code |  |
| 45FBh |  | 1784h |  | code |  |
| 45FFh |  | 178Ah |  | code |  |
| 4603h |  | 1793h |  | code |  |
| 4607h |  | 1799h |  | code |  |
| 460Bh |  | 179Fh |  | code |  |
| 460Fh |  | 17ADh |  | code |  |
| 4613h |  | 17B3h |  | code |  |
| 4617h |  | 17B8h |  | code |  |
| 461Bh |  | 17D4h |  | code |  |
| 461Fh |  | 1837h |  | code |  |
| 4623h |  | 1852h |  | code |  |
| 4627h |  | 1857h |  | code |  |
| 462Bh |  | 186Fh |  | code |  |
| 462Fh | `_load_ram_ahl` | 1880h |  | code |  |
| 4633h |  | 1888h |  | code |  |
| 4637h | `_inc_ptr_ahl` | 18CEh |  | code |  |
| 463Bh | `_dec_ptr_ahl` | 18D7h |  | code |  |
| 463Fh | `_inc_ptr_bde` | 18E2h |  | code |  |
| 4643h | `_dec_ptr_dbe` | 18EFh |  | code |  |
| 4647h | `_SET_ABS_SRC_ADDR` | 1901h |  | code |  |
| 464Bh |  | 1908h |  | code | rend dans A et HL les trois octets rangés en D29Dh |
| 464Fh | `_SET_MM_NUM_BYTES` | 190Fh |  | code |  |
| 4653h |  | 1916h |  | code |  |
| 4657h |  | 193Fh |  | code |  |
| 465Bh |  | 1985h |  | code |  |
| 465Fh |  | 1996h |  | code | rend les résultats statistiques périmés si OP1 désigne xStat, yStat ou fStat |
| 4663h |  | 199Fh |  | code | rend les résultats statistiques périmés : 0Bh dans les 32 cases, suppression de PRegC |
| 4667h |  | 19C0h |  | code |  |
| 466Bh |  | 19C5h |  | donnée |  |
| 466Fh |  | 19C9h |  | donnée |  |
| 4673h |  | 19CFh |  | donnée |  |
| 4677h |  | 19D4h |  | donnée |  |
| 467Bh |  | 19DEh |  | donnée |  |
| 467Fh |  | 19E8h |  | code | octet de l'axe horizontal selon le format du champ |
| 4683h |  | 1A00h |  | code | octet de l'axe vertical selon le format du champ |
| 4687h |  | 1A19h |  | code | met dans OP1 le nom de l'image FldPic |
| 468Bh |  | 1A26h |  | code |  |
| 468Fh |  | 1A3Fh |  | code |  |
| 4693h |  | 1A43h |  | code |  |
| 4697h |  | 1AB7h |  | code | adresse du cinquième octet de l'entrée d'une variable (numéro d'équation attachée) ; 0 pour une variable temporaire |
| 469Bh |  | 1ACBh |  | code |  |
| 469Fh |  | 1B0Eh |  | code | reconnaît un nom d'équation des graphes dans OP1 (r, Q, x, y...) |
| 46A3h |  | 1B11h |  | code |  |
| 46A7h |  | 1B57h |  | donnée |  |
| 46ABh |  | 1B62h |  | code | le programme peut-il s'ouvrir dans l'éditeur ? Z (refus) pour un assembleur compilé, 8Eh 28h ou 8Eh 29h |
| 46AFh |  | 1BA8h |  | code | C = 0 si les données commencent par 8Eh 27h, 28h ou 29h (programme assembleur) ; A = second octet |
| 46B3h |  | 1BC9h |  | code | saute un jeton d'application (8Eh 32h) dans le texte d'un programme |
| 46B7h |  | 1BE5h |  | code | saute à l'entrée de la table HL choisie par le numéro de fonction (D623h) |
| 46BBh |  | 1BF8h |  | code | rend dans AHL la mémoire libre : bas de la table des variables (D29Ah) moins fin des données (D29Dh), moins 2 |
| 46BFh | `_dec_ptr_ade` | 1C1Bh |  | code |  |
| 46C3h | `_GETB_AHL` | 1C21h |  | code |  |
| 46C7h |  | 1C26h |  | code |  |
| 46CBh | `_FINDSYM` | 1C3Bh |  | code |  |
| 46CFh |  | 1D48h |  | code |  |
| 46D3h |  | 1D56h |  | code |  |
| 46D7h |  | 1D88h |  | code |  |
| 46DBh |  | 1DA5h |  | code |  |
| 46DFh |  | 1E04h |  | code |  |
| 46E3h |  | 1E57h |  | code |  |
| 46E7h |  | 1E83h |  | code |  |
| 46EBh | `_CREATEREAL` | 1EC0h |  | code |  |
| 46EFh | `_CREATERCONST` | 1EC6h |  | code |  |
| 46F3h | `_CREATECCONST` | 1ECAh |  | code |  |
| 46F7h | `_CREATECPLX` | 1ECEh |  | code |  |
| 46FBh |  | 1ED5h |  | code |  |
| 46FFh | `_CREATERVECT` | 1EDEh |  | code |  |
| 4703h |  | 1F02h |  | code |  |
| 4707h | `_CREATECVECT` | 1F0Bh |  | code |  |
| 470Bh |  | 1F13h |  | code |  |
| 470Fh | `_CREATERLIST` | 1F18h |  | code |  |
| 4713h |  | 1F3Ah |  | code |  |
| 4717h | `_CREATECLIST` | 1F3Fh |  | code |  |
| 471Bh |  | 1F45h |  | code |  |
| 471Fh | `_CREATERMAT` | 1F4Ah |  | code |  |
| 4723h |  | 1F52h |  | code |  |
| 4727h | `_CREATECMAT` | 1F57h |  | code |  |
| 472Bh |  | 1F60h |  | code |  |
| 472Fh | `_CREATESTRNG` | 1F65h |  | code |  |
| 4733h |  | 1F74h |  | code |  |
| 4737h | `_CREATEEQU` | 1F79h |  | code |  |
| 473Bh | `_CREATEPICT` | 1F7Dh |  | code |  |
| 473Fh |  | 1F84h |  | code |  |
| 4743h |  | 1F88h |  | code |  |
| 4747h |  | 1F8Ch |  | code |  |
| 474Bh |  | 1F90h |  | code |  |
| 474Fh | `_CREATEPROG` | 1F94h |  | code |  |
| 4753h |  | 1F98h |  | code |  |
| 4757h |  | 1FA2h |  | code |  |
| 475Bh |  | 1FE3h |  | code | retire un bloc de données de la mémoire en faisant descendre ce qui suit |
| 475Fh | `_delvar` | 2005h |  | code | supprime une variable (entrée de table et données), puis l'équation qui lui est attachée |
| 4763h |  | 2009h |  | code |  |
| 4767h |  | 207Ch |  | code |  |
| 476Bh |  | 2081h |  | code |  |
| 476Fh |  | 2089h |  | code |  |
| 4773h |  | 208Ch |  | code |  |
| 4777h |  | 20EEh |  | code |  |
| 477Bh |  | 20F9h |  | code |  |
| 477Fh |  | 2100h |  | code |  |
| 4783h |  | 2144h |  | code | empile B puis C sur la pile des opérateurs |
| 4787h |  | 2156h |  | code |  |
| 478Bh |  | 2171h |  | code |  |
| 478Fh |  | 217Ah |  | code | empile A sur la pile des opérateurs |
| 4793h |  | 218Fh |  | code | retire le sommet de la pile des opérateurs et le rend dans A |
| 4797h |  | 2196h |  | code |  |
| 479Bh |  | 21A6h |  | code |  |
| 479Fh |  | 21B6h |  | code | reprise après une erreur, filet posé en 0D:57B0 |
| 47A3h |  | 21C2h |  | code |  |
| 47A7h |  | 21C7h |  | code |  |
| 47ABh |  | 21CCh |  | code |  |
| 47AFh |  | 21D1h |  | code |  |
| 47B3h |  | 21D6h |  | code |  |
| 47B7h |  | 21DBh |  | code |  |
| 47BBh |  | 21DEh |  | code |  |
| 47BFh |  | 21E3h |  | code |  |
| 47C3h |  | 21E6h |  | code |  |
| 47C7h |  | 21E9h |  | code |  |
| 47CBh |  | 21F0h |  | code |  |
| 47CFh |  | 21F3h |  | code |  |
| 47D3h |  | 21F6h |  | code |  |
| 47D7h |  | 21FEh |  | code |  |
| 47DBh |  | 2202h |  | code |  |
| 47DFh |  | 220Dh |  | code |  |
| 47E3h | `_RAM_PAGE_1` | 220Fh |  | code |  |
| 47E7h |  | 2216h |  | code | charge le sommet de la seconde pile interne (D291h) |
| 47EBh |  | 221Bh |  | code |  |
| 47EFh |  | 2220h |  | code | charge le sommet de la première pile interne (D28Dh) |
| 47F3h | `_RAM_PAGE_7` | 2225h |  | code |  |
| 47F7h |  | 222Ah |  | code |  |
| 47FBh |  | 222Dh |  | code |  |
| 47FFh |  | 2236h |  | code |  |
| 4803h |  | 223Bh |  | code |  |
| 4807h |  | 2240h |  | code |  |
| 480Bh |  | 2245h |  | code |  |
| 480Fh |  | 224Ah |  | code |  |
| 4813h |  | 224Fh |  | code |  |
| 4817h |  | 2252h |  | code |  |
| 481Bh |  | 226Ch |  | code |  |
| 481Fh |  | 227Ah |  | code |  |
| 4823h |  | 228Dh |  | code |  |
| 4827h |  | 2292h |  | code | range OP1 sur la pile des valeurs |
| 482Bh |  | 229Ch |  | code |  |
| 482Fh |  | 229Fh |  | code |  |
| 4833h |  | 22B3h |  | code |  |
| 4837h |  | 22C8h |  | code |  |
| 483Bh |  | 22D4h |  | code | copie dans OP1 la valeur placée en 12e position depuis le sommet de la pile des valeurs |
| 483Fh |  | 22DEh |  | code | copie dans OP1 la valeur placée en 7e position depuis le sommet de la pile des valeurs |
| 4843h |  | 22E1h |  | code |  |
| 4847h |  | 22E8h |  | code | copie dans OP1 la valeur placée en 9e position depuis le sommet de la pile des valeurs |
| 484Bh |  | 22F2h |  | code |  |
| 484Fh |  | 22F5h |  | code | copie dans OP1 la valeur placée en 6e position depuis le sommet de la pile des valeurs |
| 4853h |  | 22F8h |  | code |  |
| 4857h |  | 22FFh |  | code | copie dans OP2 la valeur placée en 5e position depuis le sommet de la pile des valeurs |
| 485Bh |  | 2309h |  | code | copie dans OP2 la valeur placée en 6e position depuis le sommet de la pile des valeurs |
| 485Fh |  | 2313h |  | code | copie dans OP6 la valeur placée en 4e position depuis le sommet de la pile des valeurs |
| 4863h |  | 2318h |  | code | copie dans OP6 la valeur placée en 3e position depuis le sommet de la pile des valeurs |
| 4867h |  | 231Dh |  | code | copie dans OP2 la valeur placée en 4e position depuis le sommet de la pile des valeurs |
| 486Bh |  | 2322h |  | code |  |
| 486Fh |  | 2325h |  | code | copie dans OP1 la valeur placée en 4e position depuis le sommet de la pile des valeurs |
| 4873h |  | 2328h |  | code |  |
| 4877h |  | 232Bh |  | code |  |
| 487Bh |  | 232Fh |  | code | copie dans OP1 la valeur placée en 5e position depuis le sommet de la pile des valeurs |
| 487Fh |  | 2334h |  | code | copie dans OP3 la valeur placée en 3e position depuis le sommet de la pile des valeurs |
| 4883h |  | 233Bh |  | code |  |
| 4887h |  | 2340h |  | code |  |
| 488Bh |  | 2345h |  | code |  |
| 488Fh |  | 234Ah |  | code |  |
| 4893h |  | 234Fh |  | code |  |
| 4897h |  | 2354h |  | code |  |
| 489Bh |  | 2357h |  | code |  |
| 489Fh |  | 235Ah |  | code |  |
| 48A3h |  | 235Ch |  | code |  |
| 48A7h |  | 2368h |  | code |  |
| 48ABh |  | 236Bh |  | code | copie dans OP3 la valeur placée en 2e position depuis le sommet de la pile des valeurs |
| 48AFh |  | 2370h |  | code | copie dans OP2 la valeur placée en 2e position depuis le sommet de la pile des valeurs |
| 48B3h |  | 2375h |  | code |  |
| 48B7h |  | 2378h |  | code | copie dans OP1 la valeur placée en 2e position depuis le sommet de la pile des valeurs |
| 48BBh |  | 237Bh |  | code |  |
| 48BFh |  | 237Eh |  | code |  |
| 48C3h |  | 2382h |  | code | copie dans OP2 la valeur placée en 3e position depuis le sommet de la pile des valeurs |
| 48C7h |  | 2387h |  | code | copie dans OP1 la valeur placée en 3e position depuis le sommet de la pile des valeurs |
| 48CBh |  | 238Ah |  | code |  |
| 48CFh |  | 238Dh |  | code |  |
| 48D3h |  | 2391h |  | code |  |
| 48D7h |  | 2396h |  | code |  |
| 48DBh |  | 239Bh |  | code |  |
| 48DFh |  | 23A0h |  | code |  |
| 48E3h |  | 23A3h |  | code |  |
| 48E7h |  | 23A6h |  | code |  |
| 48EBh |  | 23A8h |  | code |  |
| 48EFh |  | 23B5h |  | code |  |
| 48F3h |  | 23BAh |  | code |  |
| 48F7h |  | 23BDh |  | code |  |
| 48FBh |  | 23C0h |  | code |  |
| 48FFh |  | 23C3h |  | code |  |
| 4903h |  | 23C7h |  | code |  |
| 4907h |  | 23CCh |  | code |  |
| 490Bh |  | 23D1h |  | code |  |
| 490Fh |  | 23D6h |  | code |  |
| 4913h |  | 23D9h |  | code |  |
| 4917h |  | 23DCh |  | code |  |
| 491Bh |  | 23E0h |  | code |  |
| 491Fh |  | 23E5h |  | code |  |
| 4923h |  | 23E8h |  | code |  |
| 4927h |  | 23EBh |  | code |  |
| 492Bh |  | 23EEh |  | code |  |
| 492Fh |  | 23F2h |  | code |  |
| 4933h |  | 23F5h |  | code |  |
| 4937h |  | 23F8h |  | code |  |
| 493Bh |  | 23FCh |  | code |  |
| 493Fh |  | 2406h |  | code |  |
| 4943h |  | 2410h |  | code |  |
| 4947h |  | 241Ah |  | code |  |
| 494Bh |  | 242Dh |  | code |  |
| 494Fh |  | 2440h |  | code | affiche « Enter self test?     1.6 » |
| 4953h |  | 246Eh |  | code |  |
| 4957h |  | 24A5h |  | code |  |
| 495Bh |  | 24B8h |  | code |  |
| 495Fh |  | 24C0h |  | code |  |
| 4963h |  | 24C7h |  | code |  |
| 4967h |  | 24EDh |  | code | adresse et masque du bit A du tableau CF8Bh (numéros d'équations attachées) |
| 496Bh |  | 24F0h |  | code |  |
| 4973h |  | 2913h |  | code |  |
| 4976h |  | 291Bh |  | code |  |
| 4979h |  | 292Ah | 0C:596B | relais |  |
| 497Dh |  | 3F2Ch | 01:4000 | relais | installe le contexte 01:402Bh : catalogue des commandes (CATALOG) |
| 4980h |  | 3CFEh | 01:434E | relais |  |
| 4984h |  | 3D04h | 01:43B0 | relais |  |
| 4988h |  | 3FB0h | 01:4499 | relais | fait clignoter le curseur : compteur C00Eh, puis effacement ou dessin selon curOn |
| 498Ch |  | 3E5Ah | 01:44CD | relais |  |
| 4990h |  | 3DE2h | 01:44E3 | relais |  |
| 4994h |  | 3E3Ch | 01:4516 | relais |  |
| 4998h |  | 3C6Eh | 01:4526 | relais |  |
| 499Ch |  | 3E24h | 01:45D5 | relais | trois cases d'applications du menu MATH sans effet (genre 6), puis menus 04h et 0Ah reconstruits |
| 49A0h |  | 3BDEh | 01:45E0 | relais | reconstruit en RAM les deux copies du menu MATH (04h en D64Ch, 0Ah en D62Ch) depuis le modèle 45C1h |
| 49A4h |  | 3BE4h | 01:45FC | relais |  |
| 49A8h |  | 3C7Ah | 01:4655 | relais | ouvre le menu de numéro A comme menu d'écran (pile 1) |
| 49ACh |  | 3BEAh | 01:465B | relais |  |
| 49B0h |  | 3BF0h | 01:4671 | relais |  |
| 49B4h |  | 3E72h | 01:4679 | relais | ouvre le menu désigné par un article de genre 2 ou 5 |
| 49B8h |  | 3BF6h | 01:4694 | relais | ouvre le menu de numéro A |
| 49BCh |  | 3BFCh | 01:469A | relais |  |
| 49C0h |  | 3C02h | 01:469F | relais |  |
| 49C4h |  | 3C08h | 01:46A3 | relais |  |
| 49C8h |  | 3C0Eh | 01:46AE | relais | ouvre la définition de menu désignée par HL selon son octet d'options |
| 49CCh |  | 3C14h | 01:4706 | relais |  |
| 49D0h |  | 3EA2h | 01:4779 | relais | retire un menu de la pile 2 |
| 49D4h |  | 3EA8h | 01:478A | relais | retire un menu de la pile 1 |
| 49D8h |  | 3C1Ah | 01:479B | relais |  |
| 49DCh |  | 3E96h | 01:47A7 | relais | vide les deux piles de menus et rend à l'écran ses 8 lignes |
| 49E0h |  | 3E8Ah | 01:47C5 | relais | vide la pile 2 des menus |
| 49E4h |  | 3C20h | 01:47D1 | relais | vide la pile 1 des menus |
| 49E8h |  | 3E90h | 01:4872 | relais | choisit et dessine les deux rangées de menu |
| 49ECh |  | 3CAAh | 01:4916 | relais |  |
| 49F0h |  | 3C26h | 01:4AA0 | relais | D13Eh = 8 moins le nombre de rangées de menu |
| 49F4h |  | 3FA4h | 01:4AAA | relais | touche MORE : avance de cinq articles dans le menu du bas |
| 49F7h |  | 3E66h | 01:4ADB | relais | IX = niveau de pile du menu de la rangée du bas |
| 49FBh |  | 3E6Ch | 01:4AF6 | relais | IX = niveau de pile du menu de la rangée du haut |
| 49FFh |  | 3FAAh | 01:4D0E | relais |  |
| 4A02h |  | 3C2Ch | 01:4D70 | relais | lit un nom d'unité dans le programme et rend son code dans A |
| 4A06h |  | 3C32h | 01:5632 | relais |  |
| 4A0Ah |  | 3B54h | 01:6816 | relais | appel d'une fonction numérotée de la page 01h (entrée système 5724h) |
| 4A0Eh |  | 3F32h | 01:6827 | relais | installe le contexte 01:68D0h : réglages de mode (MODE) |
| 4A11h |  | 3F14h | 01:68DD | relais | installe le contexte 01:6921h : format du graphe (FORMT) |
| 4A14h |  | 3B60h | 01:693B | relais | installe le contexte 01:692Eh : réglages d'un tracé statistique, sur le modèle de MODE |
| 4A18h |  | 3B66h | 01:6946 | relais |  |
| 4A1Ch |  | 3B6Ch | 01:695A | relais | installe le contexte 01:6921h : format du graphe (FORMT) |
| 4A1Fh |  | 3B72h | 01:6960 | relais |  |
| 4A23h |  | 3B78h | 01:6A40 | relais |  |
| 4A27h | `_putmap` | 3CC8h | 01:7164 | relais |  |
| 4A2Bh | `_putc` | 3FB6h | 01:7236 | relais |  |
| 4A2Fh |  | 3A8Eh | 01:725E | relais |  |
| 4A33h |  | 3D0Ah | 01:72D6 | relais | écrit HL en décimal sur cinq caractères, zéros de tête remplacés par des espaces |
| 4A37h | `_puts` | 3DD0h | 01:72FF | relais |  |
| 4A3Bh | `_putps` | 3A94h | 01:7318 | relais |  |
| 4A3Fh |  | 3A9Ah | 01:7332 | relais |  |
| 4A43h |  | 3AA0h | 01:7360 | relais |  |
| 4A47h |  | 3AA6h | 01:7406 | relais |  |
| 4A4Bh |  | 3AACh | 01:741A | relais |  |
| 4A4Fh |  | 3AB2h | 01:7435 | relais |  |
| 4A53h |  | 3AB8h | 01:7491 | relais |  |
| 4A57h |  | 3ABEh | 01:749B | relais |  |
| 4A5Bh |  | 3CA4h | 01:74CB | relais |  |
| 4A5Fh | `_newline` | 3C9Eh | 01:74D5 | relais |  |
| 4A63h |  | 3C98h | 01:7544 | relais | recule le curseur à la fin de la ligne précédente |
| 4A67h |  | 3C92h | 01:7568 | relais | curseur une ligne plus bas, sans dépasser la dernière ligne (D13Eh) |
| 4A6Bh |  | 3AC4h | 01:7576 | relais |  |
| 4A6Fh |  | 3ACAh | 01:75CB | relais |  |
| 4A72h |  | 3CB0h | 01:75CB | relais |  |
| 4A76h |  | 3C8Ch | 01:75DF | relais | curseur une ligne plus haut, sans dépasser la première (D13Dh) |
| 4A7Ah |  | 3AD0h | 01:75EE | relais |  |
| 4A7Eh | `_clrLCD` | 3DCAh | 01:7669 | relais |  |
| 4A82h | `_clrScrn` | 3DEEh | 01:768D | relais |  |
| 4A86h |  | 3C80h | 01:76A3 | relais | efface la zone de texte de l'écran et sa copie en mémoire, curseur en haut |
| 4A8Ah |  | 3CB6h | 01:76F4 | relais | remplit d'espaces la fin de la ligne de texte |
| 4A8Eh |  | 3AD6h | 01:7717 | relais |  |
| 4A91h |  | 3CC2h | 01:7717 | relais |  |
| 4A95h |  | 3CBCh | 01:7736 | relais |  |
| 4A99h |  | 3C50h | 01:7741 | relais | rend dans HL l'adresse, dans _textShadow, de la case du curseur |
| 4A9Dh |  | 3ADCh | 01:7757 | relais |  |
| 4AA1h | `_vputmap` | 3AE2h | 01:775D | relais |  |
| 4AA5h | `_vputs` | 3AE8h | 01:7885 | relais |  |
| 4AA9h | `_vputsn` | 3BA8h | 01:7896 | relais |  |
| 4AADh | `_runindicon` | 3E60h | 01:78A2 | relais |  |
| 4AB1h | `_runindicoff` | 3E36h | 01:78BA | relais |  |
| 4AB5h |  | 3AEEh | 01:78D2 | relais |  |
| 4AB9h |  | 3AFAh | 01:78E7 | relais |  |
| 4ABDh |  | 3AF4h | 01:78E7 | relais |  |
| 4AC0h |  | 3B00h | 01:7902 | relais |  |
| 4AC3h |  | 3B06h | 01:7902 | relais |  |
| 4AC7h |  | 3B0Ch | 01:7947 | relais |  |
| 4ACBh |  | 3BA2h | 01:7954 | relais |  |
| 4ACFh |  | 3B12h | 01:7963 | relais |  |
| 4AD3h |  | 3B18h | 01:7992 | relais |  |
| 4AD7h |  | 3E54h | 01:79B9 | relais |  |
| 4ADBh |  | 3E78h | 01:79EC | relais |  |
| 4ADFh |  | 3A10h | 02:4000 | relais |  |
| 4AE3h |  | 3A16h | 02:4003 | relais |  |
| 4AE7h |  | 3A1Ch | 02:4012 | relais |  |
| 4AEBh |  | 3A22h | 02:4015 | relais |  |
| 4AEFh |  | 3A28h | 02:404D | relais |  |
| 4AF3h |  | 3A2Eh | 02:4098 | relais |  |
| 4AF7h |  | 3A34h | 02:40C2 | relais | OP1 = OP1² + OP2² |
| 4AFBh |  | 3A3Ah | 02:40D3 | relais |  |
| 4AFFh |  | 3A40h | 02:41D7 | relais |  |
| 4B03h |  | 3A46h | 02:41DB | relais |  |
| 4B07h |  | 3A4Ch | 02:41DF | relais |  |
| 4B0Bh |  | 3A5Eh | 02:4363 | relais |  |
| 4B0Fh |  | 3A6Ah | 02:4536 | relais |  |
| 4B13h |  | 3A70h | 02:453C | relais |  |
| 4B17h |  | 3A76h | 02:4550 | relais |  |
| 4B1Bh |  | 390Eh | 02:4D21 | relais | calcule une fonction ou un opérateur à 2 arguments |
| 4B1Fh |  | 38BAh | 02:4D29 | relais |  |
| 4B23h |  | 38C6h | 02:57B2 | relais |  |
| 4B27h |  | 38CCh | 02:5808 | relais |  |
| 4B2Bh |  | 38D2h | 02:582C | relais |  |
| 4B2Fh |  | 38D8h | 02:5872 | relais |  |
| 4B33h |  | 38DEh | 02:587F | relais | conversion d'unités de chaque élément d'une liste |
| 4B37h |  | 3908h | 02:588F | relais | calcule une fonction ou un opérateur à 1 argument |
| 4B3Bh |  | 38EAh | 02:59FD | relais |  |
| 4B3Fh |  | 38F0h | 02:6141 | relais | calcule une fonction à 3 arguments |
| 4B43h |  | 38F6h | 02:62D2 | relais | calcule une fonction à 4 arguments |
| 4B47h |  | 38FCh | 02:64AA | relais | calcule une fonction à 5 arguments |
| 4B4Bh |  | 3902h | 02:6561 | relais |  |
| 4B4Fh |  | 3680h | 02:66CD | relais |  |
| 4B53h |  | 3638h | 02:6923 | relais |  |
| 4B57h |  | 36C2h | 02:694B | relais |  |
| 4B5Bh |  | 394Ah | 02:694E | relais |  |
| 4B5Fh |  | 389Ch | 02:6953 | relais |  |
| 4B63h |  | 363Eh | 02:6977 | relais |  |
| 4B67h |  | 3644h | 02:697A | relais |  |
| 4B6Bh |  | 36C8h | 02:6987 | relais |  |
| 4B6Fh |  | 364Ah | 02:698A | relais |  |
| 4B73h |  | 36CEh | 02:699F | relais |  |
| 4B77h |  | 381Eh | 02:69A2 | relais |  |
| 4B7Bh |  | 3842h | 02:69A7 | relais |  |
| 4B7Fh |  | 37BEh | 02:6B46 | relais |  |
| 4B83h |  | 37C4h | 02:6B54 | relais |  |
| 4B87h |  | 37B8h | 02:6B5F | relais |  |
| 4B8Bh |  | 3728h | 02:6B75 | relais |  |
| 4B8Fh |  | 3650h | 02:6B8B | relais |  |
| 4B93h |  | 37CAh | 02:6D06 | relais |  |
| 4B97h |  | 3890h | 02:6E14 | relais |  |
| 4B9Bh |  | 3860h | 02:6E94 | relais | arc : intégrale de √(1+der1(...)²) par la routine de fnInt |
| 4B9Fh |  | 35AEh | 02:711B | relais | dy/dx au point courant : der1, ou nDer en mode dxNDer |
| 4BA3h |  | 35B4h | 02:7123 | relais | dr/dθ au point courant : der1, ou nDer en mode dxNDer |
| 4BA7h |  | 35BAh | 02:712B | relais | dy/dt ou dx/dt au point courant : der1, ou nDer en mode dxNDer |
| 4BABh |  | 35C0h | 02:7145 | relais | dy/dx en mode polaire : à partir de dr/dθ, de r et de θ |
| 4BAFh |  | 35C6h | 02:7192 | relais | dy/dx en mode paramétrique : quotient de dy/dt par dx/dt |
| 4BB3h |  | 354Eh | 02:71A8 | relais |  |
| 4BB7h |  | 3554h | 02:71AA | relais |  |
| 4BBBh |  | 355Ah | 02:71E9 | relais |  |
| 4BBFh |  | 36E6h | 02:71F7 | relais |  |
| 4BC3h |  | 3878h | 02:71FB | relais |  |
| 4BC7h |  | 36F2h | 02:71FF | relais |  |
| 4BCBh |  | 3560h | 02:7223 | relais |  |
| 4BCFh |  | 3566h | 02:7231 | relais |  |
| 4BD3h |  | 356Ch | 02:723D | relais |  |
| 4BD7h |  | 3572h | 02:724D | relais |  |
| 4BDBh |  | 3872h | 02:7251 | relais |  |
| 4BDFh |  | 3578h | 02:7255 | relais |  |
| 4BE3h |  | 3734h | 02:7272 | relais |  |
| 4BE7h |  | 3866h | 02:7374 | relais |  |
| 4BEBh |  | 37B2h | 02:73E8 | relais | remplit une matrice n × n avec l'identité (ident, eigVc) |
| 4BEFh |  | 357Eh | 02:7A1D | relais |  |
| 4BF3h |  | 3584h | 02:7A99 | relais |  |
| 4BF7h |  | 358Ah | 02:7AA2 | relais |  |
| 4BFBh |  | 3590h | 02:7AB7 | relais |  |
| 4BFFh |  | 3716h | 02:7B0B | relais |  |
| 4C03h |  | 393Eh | 02:7B5B | relais |  |
| 4C07h |  | 3596h | 02:7C0D | relais |  |
| 4C0Bh |  | 350Ch | 02:7FD3 | relais |  |
| 4C0Fh |  | 34A0h | 03:42F6 | relais |  |
| 4C13h |  | 3DD6h | 03:4327 | relais | range A et HL, trois octets, en CE1Bh |
| 4C17h |  | 34A6h | 03:4346 | relais | attend la fin de l'instruction, éventuellement après une parenthèse fermante ; sinon SYNTAX |
| 4C1Bh |  | 3CF8h | 03:434D | relais |  |
| 4C1Fh |  | 3848h | 03:443F | relais |  |
| 4C23h |  | 34ACh | 03:4442 | relais |  |
| 4C27h |  | 34B8h | 03:4D5C | relais |  |
| 4C2Bh |  | 34BEh | 03:4D5F | relais |  |
| 4C2Fh |  | 34EEh | 03:524D | relais |  |
| 4C33h |  | 3CD4h | 03:53C7 | relais |  |
| 4C37h |  | 3CF2h | 03:53D0 | relais |  |
| 4C3Bh |  | 35FCh | 03:53D9 | relais | rend dans A et HL les trois octets rangés en _ABS_DEST_ADDR (C395h) |
| 4C3Fh |  | 34F4h | 03:555C | relais |  |
| 4C43h |  | 31BEh | 03:5756 | relais |  |
| 4C47h |  | 31C4h | 03:575C | relais |  |
| 4C4Bh |  | 367Ah | 03:577C | relais |  |
| 4C4Fh |  | 31CAh | 03:57A7 | relais |  |
| 4C53h |  | 3DB2h | 03:5817 | relais |  |
| 4C57h |  | 31D6h | 03:5826 | relais |  |
| 4C5Bh |  | 3938h | 03:5835 | relais |  |
| 4C5Fh |  | 31DCh | 03:598F | relais |  |
| 4C63h |  | 31E2h | 03:59AF | relais | fonction 13h de la page 03h : relève les variables de l'équation nommée dans OP1 (écran « eqn: » du solveur), par la fonction 14h |
| 4C67h |  | 3DC4h | 03:59B8 | relais |  |
| 4C6Bh |  | 3DA0h | 03:59F1 | relais |  |
| 4C6Fh |  | 31E8h | 03:5A5B | relais |  |
| 4C73h |  | 3DB8h | 03:5A67 | relais |  |
| 4C77h |  | 3CECh | 03:5A6E | relais | range B:DE comme position courante (CE1Bh, CE1Ch) |
| 4C7Bh |  | 3632h | 03:5B0A | relais |  |
| 4C7Fh |  | 31F4h | 03:5C27 | relais |  |
| 4C83h |  | 31FAh | 03:5E10 | relais |  |
| 4C87h |  | 3200h | 03:5E11 | relais |  |
| 4C8Bh |  | 3206h | 03:5E1B | relais |  |
| 4C8Fh |  | 320Ch | 03:60B2 | relais | cherche le nom de OP1 dans la table des 32 résultats statistiques (60E4h) et lit la case correspondante |
| 4C93h |  | 3212h | 03:6174 | relais |  |
| 4C97h |  | 3224h | 03:61C8 | relais |  |
| 4C9Bh |  | 322Ah | 03:6250 | relais | range OP1 dans la variable intégrée de numéro A |
| 4C9Fh |  | 3E1Eh | 03:6284 | relais |  |
| 4CA3h |  | 3236h | 03:628A | relais |  |
| 4CA7h |  | 32D8h | 03:6296 | relais |  |
| 4CABh |  | 3242h | 03:62B3 | relais | retrouve la variable θ et garde ses adresses |
| 4CAFh |  | 3248h | 03:62B9 | relais | retrouve la variable r et garde ses adresses |
| 4CB3h |  | 324Eh | 03:62BF | relais | retrouve la variable y et garde ses adresses |
| 4CB7h |  | 3254h | 03:62C5 | relais | retrouve la variable t et garde ses adresses |
| 4CBBh |  | 325Ah | 03:62CB | relais | retrouve la variable x et garde ses adresses |
| 4CBFh |  | 3DBEh | 03:62CF | relais |  |
| 4CC3h |  | 3260h | 03:639C | relais |  |
| 4CC7h |  | 386Ch | 03:664D | relais | erreur DATA TYPE pour les types 08h, 09h et 0Dh à 12h (AND 1Fh) |
| 4CCBh |  | 3266h | 03:6663 | relais |  |
| 4CCFh |  | 326Ch | 03:6667 | relais |  |
| 4CD3h |  | 3272h | 03:6728 | relais | valeur de départ d'une solution ; pendant EXPLR, coordonnée du point choisi |
| 4CD7h |  | 3278h | 03:676F | relais |  |
| 4CDBh |  | 3284h | 03:677D | relais |  |
| 4CDFh | `_RCLY` | 33E0h | 03:6782 | relais |  |
| 4CE3h | `_RCLX` | 33DAh | 03:6787 | relais |  |
| 4CE7h |  | 3926h | 03:678A | relais |  |
| 4CEBh |  | 392Ch | 03:67B3 | relais |  |
| 4CEFh |  | 3488h | 03:6EDC | relais |  |
| 4CF3h |  | 348Eh | 03:6EE5 | relais |  |
| 4CF7h |  | 3746h | 03:75C1 | relais |  |
| 4CFBh |  | 32F0h | 03:75E6 | relais | avance et lit le jeton ; ARGUMENT s'il termine l'instruction |
| 4CFFh |  | 33C2h | 03:75F0 | relais |  |
| 4D03h |  | 32EAh | 03:75F3 | relais | Z sur une virgule ; ARGUMENT en fin d'instruction, SYNTAX sur un autre jeton |
| 4D07h |  | 3CE6h | 03:75FE | relais | met de côté l'argument suivant, dernier ou non, dans une équation temporaire |
| 4D0Bh |  | 3CCEh | 03:7604 | relais | met de côté l'argument suivant, qui ne doit pas être le dernier, dans une équation temporaire |
| 4D0Fh |  | 3BD2h | 03:76BC | relais |  |
| 4D13h |  | 32DEh | 03:76BF | relais | avance d'un octet dans le programme et lit le jeton |
| 4D17h |  | 329Ch | 03:76EA | relais | rend dans A le sommet de la pile des opérateurs, sans le retirer |
| 4D1Bh |  | 32C6h | 03:7738 | relais |  |
| 4D1Fh |  | 331Ah | 03:773B | relais |  |
| 4D23h |  | 32F6h | 03:775F | relais |  |
| 4D27h |  | 3CE0h | 03:7783 | relais | lit le jeton suivant sans avancer ; Z sur :, fin de ligne ou fin du programme |
| 4D2Bh |  | 32A2h | 03:7AB8 | relais |  |
| 4D2Fh |  | 32A8h | 03:7BC4 | relais | détache et supprime l'équation attachée à une variable |
| 4D33h |  | 32AEh | 03:7C72 | relais |  |
| 4D37h |  | 32B4h | 03:7C88 | relais |  |
| 4D3Bh |  | 3320h | 03:7E78 | relais |  |
| 4D3Fh |  | 3E2Ah | 03:7EBE | relais |  |
| 4D43h |  | 3338h | 03:7EE7 | relais | Pause sans argument : attend ENTER, puis efface C006h et rétablit le numéro d'écran |
| 4D47h |  | 3026h | 04:4000 | relais |  |
| 4D4Bh |  | 302Ch | 04:400E | relais |  |
| 4D4Fh |  | 3032h | 04:402B | relais |  |
| 4D53h |  | 3038h | 04:4031 | relais |  |
| 4D57h |  | 303Eh | 04:406F | relais |  |
| 4D5Bh |  | 3044h | 04:4076 | relais |  |
| 4D5Fh |  | 304Ah | 04:4098 | relais |  |
| 4D63h |  | 3050h | 04:40B2 | relais |  |
| 4D67h |  | 3056h | 04:4103 | relais | ligne du point de l'ordonnée y : (y - yMin) × (1/Δy) + 1, entier dans A |
| 4D6Bh |  | 305Ch | 04:4110 | relais | colonne du point de l'abscisse x : (x - C572h) × (1/Δx) - C57Ch, entier dans A |
| 4D6Fh | `_PDspGrph` | 330Eh | 04:4191 | relais |  |
| 4D73h |  | 345Eh | 04:41BD | relais |  |
| 4D77h |  | 3458h | 04:41D4 | relais |  |
| 4D7Bh |  | 344Ch | 04:41E9 | relais |  |
| 4D7Fh |  | 3446h | 04:41FB | relais |  |
| 4D83h |  | 3698h | 04:4203 | relais | PxTest : teste le point (ligne, colonne) par _IPoint, 0 ou 1 |
| 4D87h |  | 33FEh | 04:4208 | relais |  |
| 4D8Bh |  | 3404h | 04:4250 | relais |  |
| 4D8Fh |  | 33B6h | 04:4354 | relais |  |
| 4D93h |  | 340Ah | 04:440B | relais | Shade( : résolution (1 à 8) en CECDh, motif (1 à 4) moins 1 en CEC0h |
| 4D97h |  | 33BCh | 04:458E | relais |  |
| 4D9Bh |  | 3452h | 04:460A | relais | commande Circl : cercle dans la fenêtre de l'utilisateur |
| 4D9Fh |  | 33F2h | 04:47E6 | relais | rend dans A et HL les trois octets rangés en C814h |
| 4DA3h |  | 3008h | 04:47ED | relais | rend dans A et HL les trois octets rangés en C81Ah |
| 4DA7h |  | 300Eh | 04:4802 | relais | rend dans A et HL les trois octets rangés en C820h |
| 4DABh |  | 2FBAh | 04:4950 | relais | affiche en haut à droite le numéro A de la courbe suivie ; le programme EXPR peut le remplacer |
| 4DAFh |  | 2FC0h | 04:49E4 | relais | écrit A en deux chiffres décimaux : dizaines dans A (Z si nulles), unités dans B |
| 4DB3h |  | 33ECh | 04:4B9C | relais | affiche « Again? » |
| 4DB7h |  | 3F02h | 04:4BD7 | relais | installe le contexte 04:4CB6h : graphe et dessin |
| 4DBAh |  | 3EFCh | 04:4C12 | relais | installe le contexte 04:4CB6h : graphe et dessin |
| 4DBDh |  | 3BCCh | 04:4C96 | relais |  |
| 4DC1h |  | 2F4Eh | 04:4F66 | relais | TEXT : écrit le caractère A sur le graphe à la position du curseur, en petite police |
| 4DC5h |  | 3314h | 04:4FAB | relais |  |
| 4DC9h |  | 2F54h | 04:5047 | relais |  |
| 4DCDh |  | 3E30h | 04:504F | relais | affichage sous le graphe selon l'opération en cours (C555h) |
| 4DD1h |  | 2F60h | 04:633F | relais |  |
| 4DD5h |  | 2F66h | 04:6348 | relais |  |
| 4DD9h |  | 365Ch | 04:63A2 | relais |  |
| 4DDDh |  | 3C3Eh | 04:6401 | relais |  |
| 4DE1h |  | 2F6Ch | 04:6428 | relais |  |
| 4DE5h |  | 2F72h | 04:6480 | relais |  |
| 4DE9h |  | 3374h | 04:64E8 | relais | garde la fenêtre courante (et xRes en mode fonction) en C826h pour ZPREV ; met le bit 7 de (IY+4) |
| 4DEDh |  | 2F78h | 04:6508 | relais | remet à 0 les bits 6 et 7 de (IY+3), coordonnées calculables |
| 4DF1h |  | 3E84h | 04:656D | relais |  |
| 4DF5h |  | 2F7Eh | 04:6599 | relais |  |
| 4DF9h |  | 2F84h | 04:65CD | relais | remet tous les réglages du graphe à leurs valeurs de départ |
| 4DFDh |  | 3362h | 04:66EA | relais |  |
| 4E01h |  | 335Ch | 04:6702 | relais |  |
| 4E05h |  | 2F8Ah | 04:6745 | relais |  |
| 4E09h |  | 2FF6h | 04:680E | relais |  |
| 4E0Dh |  | 3B3Ch | 04:6871 | relais | passe en mode fonction : format et fenêtre de ce mode |
| 4E11h |  | 3B42h | 04:6896 | relais | passe en mode polaire : format et fenêtre de ce mode |
| 4E15h |  | 3B48h | 04:68A9 | relais | passe en mode paramétrique : format et fenêtre de ce mode |
| 4E19h |  | 3B4Eh | 04:68BC | relais | passe en mode équations différentielles : format et fenêtre de ce mode |
| 4E1Dh |  | 339Eh | 04:68FF | relais | ZDECM : x de -6,3 à 6,3, y de -3,1 à 3,1 |
| 4E21h |  | 3398h | 04:6923 | relais | ZPREV : échange la fenêtre et la copie de C826h |
| 4E25h |  | 33A4h | 04:6951 | relais | ZRCL : fenêtre reprise de la mémoire de zoom |
| 4E29h |  | 3392h | 04:69C0 | relais | ZSQR : Δx = 0,8363636 × Δy autour du centre de la fenêtre |
| 4E2Dh |  | 3386h | 04:6A3E | relais | ZTRIG : x de -472,5 à 472,5 degrés, y de -4 à 4 |
| 4E31h |  | 2F90h | 04:6A99 | relais |  |
| 4E35h |  | 337Ah | 04:6AD1 | relais | ZSTD : fenêtre de -10 à 10, graduations à 1, bornes standard du mode |
| 4E39h | `_GRBUFCPY` | 3C38h | 04:6B72 | relais | recopie le tampon graphique dans la mémoire de l'écran : 768, 896 ou 1024 octets selon D13Eh |
| 4E3Dh |  | 3C44h | 04:6C02 | relais |  |
| 4E41h |  | 3C4Ah | 04:6C0F | relais |  |
| 4E45h |  | 2F96h | 04:6D47 | relais | marque d'un tracé statistique : 0 petit carré creux, 1 petite croix ; 2 sans dessin, retenue nulle |
| 4E49h |  | 2E8Eh | 04:6E09 | relais | droite verticale à la colonne du point C558h |
| 4E4Dh |  | 2E88h | 04:6E12 | relais | trait du point (B, C) au point (D, E) |
| 4E51h | `_ILine` | 2F48h | 04:6E14 | relais |  |
| 4E55h |  | 2E5Eh | 04:6F2A | relais |  |
| 4E59h | `_IPoint` | 3014h | 04:6F2C | relais | point au curseur : allumé (D = 1), éteint (D = 0) ou inversé (D = 2) |
| 4E5Dh |  | 3BB4h | 04:704A | relais | fabrique le nom de la variable intégrée de numéro A (3Dh, A) ; avec A = 35h |
| 4E61h |  | 3BAEh | 04:704E | relais | fabrique le nom de la variable intégrée de numéro A (3Dh, A) ; avec A = 34h |
| 4E65h |  | 3BC0h | 04:7052 | relais |  |
| 4E69h |  | 33CEh | 04:7054 | relais | fabrique le nom de la variable intégrée de numéro A (3Dh, A) |
| 4E6Dh |  | 2E28h | 04:7075 | relais |  |
| 4E71h |  | 2FD8h | 04:70BB | relais |  |
| 4E75h |  | 311Ch | 04:70BE | relais |  |
| 4E79h |  | 3122h | 04:70DA | relais |  |
| 4E7Dh |  | 3158h | 04:70DE | relais |  |
| 4E81h |  | 3152h | 04:70ED | relais |  |
| 4E85h |  | 3D9Ah | 04:70F9 | relais | copie 10 octets de 70FFh vers OP1 |
| 4E89h |  | 3380h | 04:7116 | relais | retracé complet du graphe : programme GRF, xRes, Δx et Δy, effacement du tampon, dessin |
| 4E8Dh |  | 33E6h | 04:7125 | relais |  |
| 4E91h |  | 2E1Ch | 04:7437 | relais |  |
| 4E95h |  | 2E22h | 04:7A21 | relais |  |
| 4E99h |  | 3668h | 04:7A24 | relais |  |
| 4E9Dh |  | 2FFCh | 04:7BDA | relais |  |
| 4EA1h |  | 2F12h | 04:7D19 | relais | pas suivant de t (équations différentielles, bloc C793h) |
| 4EA5h |  | 3656h | 04:7DCB | relais |  |
| 4EA9h |  | 2FF0h | 04:7DCE | relais | range A et HL, trois octets, en C820h |
| 4EADh |  | 3F7Ah | 04:7E49 | relais | installe le contexte 04:7E77h : confirmation d'une remise à zéro (« Are you sure? ») |
| 4EB0h |  | 3F80h | 04:7E4E | relais | installe le contexte 04:7E84h : confirmation d'une remise à zéro |
| 4EB3h |  | 3F86h | 04:7E53 | relais | installe le contexte 04:7E91h : confirmation d'une remise à zéro |
| 4EB6h |  | 2E7Ch | 05:4000 | relais | FMAX au graphe : retenue mise, puis code commun de fMin et fMax |
| 4EBAh |  | 2E76h | 05:4003 | relais | FMIN au graphe : retenue nulle, puis code commun de fMin et fMax |
| 4EBEh |  | 2F00h | 05:43BB | relais |  |
| 4EC2h |  | 2F24h | 05:4409 | relais |  |
| 4EC6h |  | 366Eh | 05:4421 | relais | équations différentielles : élément 1 des conditions initiales, puis préparation (4427h) |
| 4ECAh |  | 2E10h | 05:4427 | relais | équations différentielles : préparation, t = tMin, conditions initiales, pas |
| 4ECEh |  | 2F2Ah | 05:4606 | relais |  |
| 4ED2h |  | 2E16h | 05:46D2 | relais | équations différentielles : calcul jusqu'à l'instant tracé suivant |
| 4ED6h |  | 2D62h | 05:4A98 | relais |  |
| 4EDAh |  | 2DE6h | 05:4C06 | relais | dessine le champ de pentes (SlpFld) : un segment de pente Q'n par point de la grille |
| 4EDEh |  | 2DECh | 05:4D34 | relais | dessine le champ de directions (DirFld) à t = dTime : un segment dans la direction des deux équations |
| 4EE2h |  | 2E04h | 05:4EC9 | relais |  |
| 4EE6h |  | 3674h | 05:4ECB | relais |  |
| 4EEAh |  | 37F4h | 05:4F3C | relais | valeurs propres : équilibrage, forme de Hessenberg, itérations QR (méthodes d'EISPACK) |
| 4EEEh |  | 3530h | 05:668A | relais |  |
| 4EF2h |  | 353Ch | 05:66D5 | relais |  |
| 4EF6h |  | 35EAh | 05:67EE | relais |  |
| 4EFAh |  | 3932h | 05:67FB | relais |  |
| 4EFEh |  | 2D44h | 05:67FE | relais |  |
| 4F02h |  | 2D56h | 05:6804 | relais |  |
| 4F06h |  | 35D2h | 05:6809 | relais |  |
| 4F0Ah |  | 2D80h | 05:680E | relais |  |
| 4F0Eh |  | 35D8h | 05:681C | relais |  |
| 4F12h |  | 2DBCh | 05:6824 | relais |  |
| 4F16h |  | 2D50h | 05:682F | relais |  |
| 4F1Ah |  | 3506h | 05:6834 | relais |  |
| 4F1Eh |  | 35F0h | 05:6839 | relais |  |
| 4F22h |  | 2D8Ch | 05:6840 | relais |  |
| 4F26h |  | 3896h | 05:6848 | relais | inter : interpolation |
| 4F2Ah |  | 35DEh | 05:684F | relais |  |
| 4F2Eh |  | 391Ah | 05:6854 | relais |  |
| 4F32h |  | 2D4Ah | 05:6857 | relais |  |
| 4F36h |  | 2DB6h | 05:685D | relais |  |
| 4F3Ah |  | 34FAh | 05:6862 | relais |  |
| 4F3Eh |  | 2D7Ah | 05:6869 | relais |  |
| 4F42h |  | 2DB0h | 05:686E | relais |  |
| 4F46h |  | 2D98h | 05:6875 | relais |  |
| 4F4Ah |  | 2DA4h | 05:687A | relais |  |
| 4F4Eh |  | 2DAAh | 05:6881 | relais |  |
| 4F52h |  | 2D9Eh | 05:68A3 | relais |  |
| 4F56h |  | 3920h | 05:68F6 | relais |  |
| 4F5Ah |  | 2D68h | 05:6902 | relais |  |
| 4F5Eh |  | 2D92h | 05:6919 | relais |  |
| 4F62h |  | 2D74h | 05:6927 | relais |  |
| 4F66h |  | 35E4h | 05:6930 | relais |  |
| 4F6Ah |  | 35F6h | 05:6939 | relais |  |
| 4F6Eh |  | 2D86h | 05:693D | relais |  |
| 4F72h |  | 2D6Eh | 05:6941 | relais |  |
| 4F76h |  | 3536h | 05:6A22 | relais |  |
| 4F7Ah |  | 3824h | 05:6AA3 | relais |  |
| 4F7Eh |  | 2E70h | 05:6BC9 | relais |  |
| 4F82h |  | 3854h | 05:6BD8 | relais | fnInt : intégrale numérique |
| 4F86h |  | 2E82h | 05:705E | relais | ∫f(x) au graphe : intégrale entre lower et upper (6BD8h) |
| 4F8Ah |  | 2E6Ah | 05:70DB | relais | ISECT au graphe : solveur entre xMin et xMax |
| 4F8Eh |  | 35A2h | 05:70EE | relais | ROOT au graphe : solveur entre lower (C6A4h) et upper (C6AEh) |
| 4F92h |  | 385Ah | 05:7101 | relais | Solver à quatre arguments ; Solver à 4 arguments : bornes lues dans une liste de deux éléments |
| 4F96h |  | 383Ch | 05:7116 | relais | Solver à trois arguments ; Solver à 3 arguments : bornes -1E99 et 1E99 |
| 4F9Ah |  | 2D38h | 06:414F | relais | range A et HL, trois octets, en D05Ch |
| 4F9Eh |  | 3EE4h | 06:4339 | relais | installe le contexte 06:4363h : éditeur des constantes |
| 4FA1h |  | 31B8h | 06:445D | relais |  |
| 4FA5h |  | 3F3Eh | 06:47D5 | relais | installe le contexte 06:4850h : écran INTERPOLATE |
| 4FA8h |  | 3C74h | 06:4B0C | relais | écrit le titre d'un éditeur sur la première ligne |
| 4FACh |  | 2C0Ch | 06:4B1F | relais | affiche les lignes de la liste D069h (écrans de réglage comme WINDOW) |
| 4FB0h |  | 2C12h | 06:4BA1 | relais |  |
| 4FB4h |  | 2C18h | 06:4BA5 | relais |  |
| 4FB8h |  | 2CA8h | 06:4BB4 | relais |  |
| 4FBCh |  | 2D08h | 06:4BB7 | relais |  |
| 4FC0h |  | 2C9Ch | 06:4BBF | relais |  |
| 4FC4h |  | 2D02h | 06:4BCA | relais |  |
| 4FC8h |  | 2ED6h | 06:4BDE | relais |  |
| 4FCCh |  | 2C1Eh | 06:4BF1 | relais |  |
| 4FD0h |  | 2C96h | 06:4C5F | relais |  |
| 4FD4h |  | 2E46h | 06:4C67 | relais |  |
| 4FD7h |  | 2C24h | 06:4CB1 | relais |  |
| 4FDBh |  | 2CBAh | 06:4CE8 | relais |  |
| 4FDFh |  | 2CC6h | 06:4CFC | relais |  |
| 4FE3h |  | 2E4Ch | 06:4D13 | relais |  |
| 4FE7h |  | 2C2Ah | 06:4D16 | relais |  |
| 4FEBh |  | 2C30h | 06:4D28 | relais |  |
| 4FEFh |  | 2C36h | 06:4D41 | relais |  |
| 4FF3h |  | 2C3Ch | 06:4D5E | relais |  |
| 4FF7h |  | 2C42h | 06:4E27 | relais |  |
| 4FFBh |  | 2CF6h | 06:4E82 | relais |  |
| 4FFFh |  | 2CCCh | 06:4EAC | relais |  |
| 5003h |  | 2CC0h | 06:4EB3 | relais |  |
| 5007h |  | 2C48h | 06:4EB7 | relais |  |
| 500Bh |  | 2C4Eh | 06:4EBF | relais |  |
| 500Fh |  | 2C54h | 06:4EC4 | relais |  |
| 5012h |  | 2C5Ah | 06:4EFD | relais |  |
| 5016h |  | 2D1Ah | 06:4F5E | relais |  |
| 501Ah |  | 2E58h | 06:4F8D | relais | reprise après une erreur, filet posé en 06:4FD7 |
| 501Eh |  | 2C60h | 06:4FA2 | relais |  |
| 5022h |  | 2C66h | 06:4FA5 | relais |  |
| 5026h |  | 2C6Ch | 06:4FB9 | relais |  |
| 5029h |  | 2C72h | 06:4FC7 | relais |  |
| 502Ch |  | 2DC2h | 06:4FD3 | relais |  |
| 5030h |  | 2C78h | 06:4FD7 | relais |  |
| 5034h |  | 2C7Eh | 06:4FE4 | relais |  |
| 5038h |  | 2D0Eh | 06:5084 | relais |  |
| 503Ch |  | 2C84h | 06:5088 | relais |  |
| 5040h |  | 2C8Ah | 06:508C | relais |  |
| 5043h |  | 2D14h | 06:508C | relais |  |
| 5047h |  | 2E3Ah | 06:508F | relais |  |
| 504Ah |  | 2C90h | 06:50CC | relais |  |
| 504Eh |  | 380Ch | 06:50E9 | relais |  |
| 5052h |  | 3740h | 06:5258 | relais |  |
| 5056h |  | 3ECCh | 06:52D6 | relais | installe le contexte 06:52EFh : saisie des systèmes SIMULT et des polynômes POLY |
| 5059h |  | 2CDEh | 06:537A | relais |  |
| 505Ch |  | 2BD6h | 06:55C6 | relais |  |
| 5060h |  | 3EF6h | 06:5830 | relais | éditeur de programmes : titre PROGRAM et saisie du nom ; installe le contexte 06:586Ch : éditeur de programmes |
| 5063h |  | 3B8Ah | 06:5AB9 | relais |  |
| 5067h |  | 2B6Ah | 06:5B4C | relais |  |
| 506Bh |  | 2EB8h | 06:5B7E | relais |  |
| 506Fh |  | 2E34h | 06:5C59 | relais |  |
| 5073h |  | 2E2Eh | 06:5CCF | relais |  |
| 5077h |  | 30C2h | 06:5CE0 | relais |  |
| 507Bh |  | 2B76h | 06:5D7E | relais |  |
| 507Fh |  | 2CD2h | 06:5DD2 | relais | commence la saisie d'un nom sur la deuxième ligne |
| 5083h |  | 2B70h | 06:5DD5 | relais |  |
| 5087h |  | 2CE4h | 06:5DEA | relais | à la touche ENTER, recopie le nom tapé en OP1 (C08Ah) |
| 508Bh |  | 3F0Eh | 06:5E7F | relais | installe le contexte 06:5ECDh : réglage de la fenêtre (WINDOW) |
| 508Eh |  | 3ED2h | 06:5F7A | relais | installe le contexte 06:52EFh : saisie des systèmes SIMULT et des polynômes POLY |
| 5091h |  | 2BB2h | 06:618F | relais |  |
| 5095h |  | 2B34h | 06:61B8 | relais |  |
| 5099h |  | 2B3Ah | 06:6202 | relais |  |
| 509Dh |  | 2B40h | 06:65D5 | relais |  |
| 50A1h |  | 3F44h | 06:67FF | relais | installe le contexte 06:6817h : second éditeur de listes, choix du nom |
| 50A4h |  | 3C86h | 06:68A1 | relais |  |
| 50A8h |  | 3F56h | 06:6AC2 | relais | installe le contexte 06:6AE1h : calculs statistiques (menu CALC) |
| 50ABh |  | 3F5Ch | 06:6B66 | relais | routine de contexte, rangée comme première routine en 06:6B33 |
| 50AEh |  | 3308h | 06:6FB6 | relais | écran des résultats statistiques : titre (6E34h), lignes (6E4Eh), équation (6EF8h), noms des rangs (6F76h) ; modèle 0Ah pour OneVar |
| 50B2h |  | 2AF2h | 06:714E | relais | écran des statistiques : une ligne vers le haut |
| 50B5h |  | 2AF8h | 06:7177 | relais | écran des statistiques : une ligne vers le bas |
| 50B8h |  | 2B04h | 06:719B | relais |  |
| 50BBh |  | 2AFEh | 06:719B | relais |  |
| 50BEh |  | 3F62h | 06:7267 | relais | installe le contexte 06:72A4h : prévision statistique (FORECAST) |
| 50C1h |  | 2AC8h | 06:73E2 | relais |  |
| 50C5h |  | 2CFCh | 06:75C8 | relais |  |
| 50C9h |  | 2CB4h | 06:78DA | relais |  |
| 50CDh |  | 2BCAh | 06:7AD3 | relais |  |
| 50D1h |  | 2ACEh | 06:7B19 | relais |  |
| 50D5h |  | 2AD4h | 06:7B1E | relais |  |
| 50D9h |  | 3D88h | 06:7B2B | relais |  |
| 50DDh |  | 3D7Ch | 06:7B30 | relais |  |
| 50E1h |  | 3D82h | 06:7B35 | relais |  |
| 50E5h |  | 3BBAh | 06:7B38 | relais |  |
| 50E9h |  | 2CEAh | 06:7C05 | relais |  |
| 50EDh |  | 2CD8h | 06:7C1A | relais |  |
| 50F1h |  | 3DA6h | 06:7C40 | relais | écrit en OP1 le nom d'une équation attachée : 3Fh, puis A |
| 50F5h |  | 2EA6h | 06:7C4A | relais |  |
| 50F9h |  | 2EC4h | 06:7C4E | relais |  |
| 50FDh |  | 3F68h | 06:7CDA | relais | installe le contexte 06:7CEFh : réglage de la tolérance |
| 5100h |  | 3F1Ah | 06:7D06 | relais | installe le contexte 06:7D18h : facteurs de zoom (ZOOM FACTORS) |
| 5103h |  | 37FAh | 07:4000 | relais |  |
| 5107h |  | 2A86h | 07:4057 | relais |  |
| 510Bh |  | 2A8Ch | 07:40A9 | relais |  |
| 510Fh |  | 2A92h | 07:410C | relais |  |
| 5113h |  | 31A6h | 07:416A | relais |  |
| 5117h |  | 2A98h | 07:4198 | relais |  |
| 511Bh |  | 317Ch | 07:4272 | relais |  |
| 511Fh |  | 3182h | 07:4276 | relais |  |
| 5123h |  | 36E0h | 07:433D | relais |  |
| 5127h |  | 3500h | 07:435B | relais |  |
| 512Bh |  | 2B22h | 07:436A | relais |  |
| 512Fh |  | 2B1Ch | 07:43A6 | relais |  |
| 5133h |  | 2A9Eh | 07:43DC | relais | prête la mémoire libre à la variable éditée : les données suivantes montent contre la table |
| 5137h |  | 2AA4h | 07:4443 | relais | rend la mémoire prêtée à la fin d'une édition : les données redescendent |
| 513Bh |  | 31ACh | 07:4477 | relais |  |
| 513Fh |  | 347Ch | 07:4495 | relais |  |
| 5143h |  | 3914h | 07:44CD | relais |  |
| 5147h |  | 384Eh | 07:4534 | relais |  |
| 514Bh |  | 3BC6h | 07:456C | relais | nom suivant, par ordre alphabétique, dans la famille du type de OP1 |
| 514Fh |  | 2CF0h | 07:456F | relais | nom précédent, par ordre alphabétique, dans la famille du type de OP1 |
| 5153h |  | 2AAAh | 07:4620 | relais |  |
| 5157h |  | 2AB0h | 07:4682 | relais | famille d'un type : réel et complexe réunis, bases graphiques réunies en 0Dh, 14h compté avec les équations |
| 515Bh |  | 30ECh | 07:47B7 | relais |  |
| 515Fh |  | 2A32h | 07:4889 | relais | écrit Done à partir de la colonne 17 (texte 2583h) |
| 5163h |  | 2A38h | 07:4895 | relais |  |
| 5167h |  | 2A3Eh | 07:48B4 | relais | écran des statistiques : coefficients PRegC un caractère vers la gauche |
| 516Ah |  | 2A44h | 07:48C2 | relais | écran des statistiques : coefficients PRegC un caractère vers la droite |
| 516Dh |  | 30FEh | 07:48D0 | relais | résultat défilant : un caractère vers la gauche |
| 5171h |  | 2A4Ah | 07:48D0 | relais | résultat défilant : un caractère vers la gauche |
| 5174h |  | 3104h | 07:48DE | relais | résultat défilant : une ligne vers le haut |
| 5178h |  | 2A50h | 07:48DE | relais | résultat défilant : une ligne vers le haut |
| 517Bh |  | 310Ah | 07:48EC | relais | résultat défilant : une ligne vers le bas |
| 517Fh |  | 2A56h | 07:48EC | relais | résultat défilant : une ligne vers le bas |
| 5182h |  | 30F8h | 07:48FA | relais | résultat défilant : un caractère vers la droite |
| 5186h |  | 2A5Ch | 07:48FA | relais | résultat défilant : un caractère vers la droite |
| 5189h |  | 2BD0h | 07:491E | relais |  |
| 518Dh |  | 2FDEh | 07:4CBA | relais | texte décimal de OP1 à 14 chiffres, sans le mode Fix (champs modifiables) |
| 5191h |  | 2BB8h | 07:4FA2 | relais | texte décimal de OP1 dans OP3 : 12 chiffres, modes Normal, Sci, Eng et Fix ; A = place permise |
| 5195h |  | 2BBEh | 07:51E0 | relais | met le complexe de OP1 en texte : deux parties séparées par une virgule, en polaire si le mode le demande |
| 5199h |  | 3332h | 07:556D | relais |  |
| 519Dh |  | 2A62h | 07:5576 | relais | l'écran remonte d'une ligne : D142h suit pour un résultat de plusieurs lignes |
| 51A1h |  | 2AECh | 07:566B | relais |  |
| 51A5h |  | 30F2h | 07:571C | relais |  |
| 51A9h |  | 2D20h | 07:574A | relais |  |
| 51ADh |  | 2A68h | 07:5793 | relais |  |
| 51B1h |  | 2A6Eh | 07:5797 | relais |  |
| 51B5h |  | 2A74h | 07:5798 | relais |  |
| 51B9h |  | 3116h | 07:57C6 | relais |  |
| 51BDh |  | 3074h | 07:5CA5 | relais | convertit en jetons le texte du tampon d'édition |
| 51C1h |  | 2B52h | 07:6213 | relais | liste 2 : 62 variables intégrées (771Dh), comparaison exacte |
| 51C5h |  | 3188h | 07:6225 | relais | cherche un nom dans l'index des fonctions des applications installées (C = emplacement) |
| 51C9h |  | 2A26h | 07:63AD | relais | nombre de caractères qu'un jeton donnera en texte |
| 51CDh |  | 32FCh | 07:6516 | relais |  |
| 51D1h |  | 3302h | 07:6586 | relais |  |
| 51D5h |  | 30E6h | 07:6790 | relais |  |
| 51D9h |  | 30DAh | 07:67B5 | relais | convertit des jetons en texte dans le tampon d'édition |
| 51DDh |  | 2B9Ah | 07:67E2 | relais | range A et HL, trois octets, en D05Fh |
| 51E1h |  | 3110h | 07:67E9 | relais |  |
| 51E5h |  | 3134h | 07:6839 | relais | convertit en jetons une variable rangée en texte (programme commençant par 00h, équation) |
| 51E9h | `_CLine` | 3002h | 08:4064 | relais |  |
| 51EDh |  | 2FD2h | 08:4070 | relais | trace un segment entre deux points pris sur la pile des valeurs (quatre nombres) |
| 51F1h |  | 3440h | 08:4352 | relais |  |
| 51F5h |  | 3D70h | 08:4423 | relais |  |
| 51F9h |  | 3D28h | 08:4431 | relais |  |
| 51FDh |  | 3D34h | 08:4447 | relais |  |
| 5201h |  | 2A7Ah | 08:4476 | relais |  |
| 5205h |  | 3722h | 08:4584 | relais | range A et HL, trois octets, en C0EAh |
| 5209h |  | 3512h | 08:458B | relais | rend dans A et HL les trois octets rangés en _ABS_SRC_ADDR (C392h) |
| 520Dh |  | 3D46h | 08:4592 | relais | range A et HL, trois octets, en C0EDh |
| 5211h |  | 3D4Ch | 08:4599 | relais | rend dans A et HL les trois octets rangés en C0EDh |
| 5215h |  | 3D58h | 08:45A0 | relais | rend dans A et HL les trois octets rangés en C0EAh |
| 5219h |  | 3D5Eh | 08:45A7 | relais | rend dans A et HL les trois octets rangés en C0E7h |
| 521Dh |  | 3D94h | 08:45AE | relais |  |
| 5221h |  | 3D52h | 08:45C4 | relais |  |
| 5225h |  | 3D6Ah | 08:45DA | relais | corrige les pointeurs vers la table des variables (D298h, D075h, D27Eh) après le retrait d'une entrée |
| 5229h |  | 3D22h | 08:45E7 | relais |  |
| 522Dh |  | 3D2Eh | 08:465D | relais |  |
| 5231h |  | 312Eh | 08:4685 | relais | range A et HL, trois octets, en CE1Eh |
| 5235h | `_ABS_MOV10TOOP1` | 352Ah | 08:469F | relais |  |
| 5239h | `_ABS_MOV10TOOP1_noset` | 3884h | 08:46A2 | relais |  |
| 523Dh | `_ABS_MOV10B_SET_D` | 2F30h | 08:46A6 | relais |  |
| 5241h | `_ABS_MOVFROP1_SET_D` | 3518h | 08:46AB | relais |  |
| 5245h | `_ABS_MOVFROP1` | 3614h | 08:46AE | relais |  |
| 5249h | `_ABS_MOV10B` | 360Eh | 08:46B5 | relais |  |
| 524Dh |  | 3836h | 08:46B9 | relais |  |
| 5251h |  | 388Ah | 08:46C3 | relais |  |
| 5255h |  | 36F8h | 08:46C9 | relais | rend dans A et HL les trois octets rangés en C0D8h |
| 5259h |  | 36ECh | 08:46D0 | relais | rend dans A et HL les trois octets rangés en C0DBh |
| 525Dh |  | 36D4h | 08:46D7 | relais | rend dans A et HL les trois octets rangés en C0DEh |
| 5261h |  | 3548h | 08:46DE | relais | rend dans A et HL les trois octets rangés en C0E1h |
| 5265h |  | 2D3Eh | 08:46E5 | relais | rend dans A et HL les trois octets rangés en C0E4h |
| 5269h |  | 36FEh | 08:46EC | relais | range A et HL, trois octets, en C0D8h |
| 526Dh |  | 373Ah | 08:46F3 | relais | range A et HL, trois octets, en C0DEh |
| 5271h |  | 3542h | 08:46FA | relais | range A et HL, trois octets, en C0E1h |
| 5275h |  | 38A2h | 08:4701 | relais | range A et HL, trois octets, en C0E4h |
| 5279h |  | 346Ah | 08:4708 | relais |  |
| 527Dh |  | 2A1Ah | 08:470E | relais |  |
| 5281h |  | 371Ch | 08:4719 | relais | range A et HL, trois octets, en C0E7h |
| 5285h | `_SET_ABS_DEST_ADDR` | 3D3Ah | 08:4720 | relais |  |
| 5289h |  | 38AEh | 08:4751 | relais |  |
| 528Dh |  | 38B4h | 08:47A4 | relais |  |
| 5291h |  | 3368h | 08:47AE | relais | ZINT : une unité par point autour du point choisi, arrondi ; x0 ± 63, y0 ± 31, graduations à 10 |
| 5295h |  | 2E94h | 08:47FA | relais | range les nouvelles bornes de la fenêtre (xMax, yMax, xMin, yMin) après BOX |
| 5299h |  | 338Ch | 08:4829 | relais | ZFIT : un passage du tracé sans dessin, puis yMin et yMax aux extrêmes trouvés |
| 529Dh |  | 2DF8h | 08:488B | relais | contrôle de la plage du paramètre : (max - min) du signe du pas, (max - min) / pas sous 65 536, sinon erreur GRAPH WINDOW |
| 52A1h |  | 2DFEh | 08:48DC | relais | mode polaire : r et θ convertis en x et y, rangés dans les variables x et y (adresses en C814h, C81Ah) |
| 52A5h |  | 2F42h | 08:4916 | relais |  |
| 52A9h |  | 3344h | 08:499B | relais |  |
| 52ADh |  | 2ED0h | 08:49B6 | relais | range le tampon du graphe dans l'image nommée dans OP1, créée si besoin |
| 52B1h |  | 334Ah | 08:49F0 | relais |  |
| 52B5h |  | 2ECAh | 08:49FB | relais |  |
| 52B9h |  | 2DE0h | 08:4A19 | relais | superpose au tampon du graphe l'image nommée dans OP1 (OU sur 1008 octets) |
| 52BDh |  | 3350h | 08:4A47 | relais |  |
| 52C1h |  | 2EB2h | 08:4A4A | relais | STGDB : crée la base de données graphique du mode courant (types 0Dh à 10h) |
| 52C5h |  | 3356h | 08:4C1D | relais |  |
| 52C9h |  | 2EBEh | 08:4C20 | relais | RCGDB : recopie une base de données graphique |
| 52CDh |  | 2EACh | 08:4F43 | relais |  |
| 52D1h |  | 33AAh | 08:4FFD | relais | parcours des équations du mode, action en A (C096h) : 1 type 14h vers 0Ah, 3 FnOn, 4 FnOff, 5 suppression |
| 52D5h |  | 2A20h | 08:5002 | relais |  |
| 52D9h |  | 2E0Ah | 08:5006 | relais |  |
| 52DDh |  | 2EE2h | 08:500A | relais |  |
| 52E1h |  | 3662h | 08:500B | relais |  |
| 52E5h |  | 2F06h | 08:51F9 | relais |  |
| 52E9h |  | 2F1Eh | 08:51FD | relais |  |
| 52EDh | `_mm_ldir` | 3D64h | 08:530E | relais |  |
| 52F1h | `_mm_lddr` | 3D40h | 08:54A1 | relais |  |
| 52F5h |  | 336Eh | 08:5746 | relais |  |
| 52F9h |  | 3410h | 08:5857 | relais |  |
| 52FDh |  | 3416h | 08:5A47 | relais |  |
| 5301h |  | 341Ch | 08:5A53 | relais |  |
| 5305h |  | 3422h | 08:5B57 | relais |  |
| 5309h |  | 3428h | 08:5B5F | relais |  |
| 530Dh |  | 2DF2h | 08:5B6B | relais |  |
| 5311h |  | 2EFAh | 08:5D93 | relais |  |
| 5315h |  | 2E64h | 08:5EA9 | relais | trace d'un tracé statistique : P et son numéro en haut à droite, puis les coordonnées selon le type |
| 5319h |  | 2EEEh | 08:5ED7 | relais |  |
| 531Dh |  | 2F0Ch | 08:5F1D | relais |  |
| 5321h |  | 2FAEh | 08:5F4D | relais |  |
| 5325h |  | 2FA8h | 08:5F61 | relais |  |
| 5329h |  | 2EDCh | 08:5F7C | relais |  |
| 532Dh |  | 2EE8h | 08:5FCE | relais |  |
| 5331h |  | 33C8h | 08:5FD7 | relais |  |
| 5335h |  | 2F18h | 08:5FDF | relais |  |
| 5339h |  | 2EF4h | 08:5FEE | relais |  |
| 533Dh |  | 362Ch | 08:6014 | relais |  |
| 5341h |  | 3626h | 08:6028 | relais |  |
| 5345h |  | 3620h | 08:6045 | relais |  |
| 5349h |  | 3434h | 08:621D | relais | calcul statistique : entrée commune des régressions et de TwoVar, numéro de modèle dans B |
| 534Dh |  | 342Eh | 08:626B | relais | calcul statistique : entrée de OneVar |
| 5351h |  | 2AE0h | 08:6271 | relais |  |
| 5355h |  | 36DAh | 08:6F14 | relais | range A et HL, trois octets, en C0DBh |
| 5359h |  | 3812h | 08:7481 | relais |  |
| 535Dh |  | 3818h | 08:755E | relais |  |
| 5361h |  | 38A8h | 08:76E3 | relais |  |
| 5365h |  | 361Ah | 08:7A3F | relais |  |
| 5369h |  | 2AE6h | 08:7D35 | relais | copie dans OP1 le résultat statistique de rang A |
| 536Dh |  | 314Ch | 08:7D3A | relais | adresse du résultat statistique de rang A ; erreur UNDEFINED si les résultats ne sont pas à jour |
| 5371h | `_getky` | 313Ah | 08:7F06 | relais | getKy : lit et efface C006h, traduit le code de balayage par la table 7F21h, nombre dans OP1 |
| 5375h |  | 3E42h | 09:401E | relais | envoie un refus 36h d'un octet : la raison passée dans A |
| 5379h |  | 3E48h | 09:41D6 | relais | envoie un accusé de réception |
| 537Dh |  | 29F6h | 09:4817 | relais |  |
| 5381h |  | 29FCh | 09:4855 | relais |  |
| 5385h |  | 31B2h | 09:4A88 | relais |  |
| 5389h |  | 3F8Ch | 09:4B16 | relais | installe le contexte 09:4D5Dh : écran LINK (touche kLinkIO) |
| 538Ch |  | 3482h | 09:51F7 | relais |  |
| 5390h |  | 3494h | 09:51FC | relais |  |
| 5394h |  | 333Eh | 09:527A | relais |  |
| 5398h |  | 3E06h | 09:5360 | relais |  |
| 539Bh |  | 3E00h | 09:53C9 | relais |  |
| 539Fh |  | 3EDEh | 09:5467 | relais | installe le contexte 09:54A8h : liste des variables (VARS, CATALOG, MEM DELET) |
| 53A2h |  | 32E4h | 09:579A | relais |  |
| 53A6h |  | 3A82h | 09:5DD1 | relais | recule le curseur d'un caractère dans le tampon |
| 53AAh |  | 2C06h | 09:5DF2 | relais | avance le curseur d'un caractère dans le tampon |
| 53AEh |  | 2C00h | 09:5E07 | relais | insère le caractère A au curseur du tampon d'édition ; Z s'il n'y a plus de place |
| 53B2h |  | 2D26h | 09:5E1A | relais |  |
| 53B6h |  | 2ABCh | 09:5E44 | relais |  |
| 53BAh |  | 2BFAh | 09:5E72 | relais | remplace par A le caractère qui suit le curseur |
| 53BEh |  | 30AAh | 09:5E88 | relais | efface le caractère qui suit le curseur (D05Fh avance) |
| 53C2h |  | 2B8Eh | 09:5E9C | relais | lit le caractère qui suit le curseur ; Z en fin de texte |
| 53C6h |  | 2BA0h | 09:5EAF | relais | porte le curseur à la fin du tampon |
| 53CAh |  | 30D4h | 09:5ED6 | relais | ouvre l'édition de la variable nommée dans OP1, curseur après son texte |
| 53CEh |  | 29D2h | 09:5ED7 | relais |  |
| 53D2h |  | 2BDCh | 09:5EE0 | relais | ramène le curseur au début du tampon |
| 53D6h |  | 3C56h | 09:5F17 | relais | Z si le trou du tampon est plein |
| 53DAh |  | 306Eh | 09:5F29 | relais | Z si le tampon d'édition est vide |
| 53DEh |  | 3E7Eh | 09:5F2D | relais | Z si le curseur est au début du tampon |
| 53E2h |  | 3C5Ch | 09:5F32 | relais | Z si le curseur est à la fin du tampon |
| 53E6h |  | 30BCh | 09:5F3E | relais | vide le tampon d'édition |
| 53EAh |  | 3098h | 09:5F4D | relais | touche début de ligne : recule jusqu'après le D6h précédent |
| 53EDh |  | 309Eh | 09:5F66 | relais | touche fin de ligne : avance jusqu'au D6h suivant |
| 53F0h |  | 2BE2h | 09:5F76 | relais | touche gauche : recule d'un caractère dans le tampon et à l'écran |
| 53F4h |  | 3080h | 09:5F76 | relais | touche gauche : recule d'un caractère dans le tampon et à l'écran |
| 53F7h |  | 3086h | 09:5F92 | relais | touche droite : avance d'un caractère dans le tampon et à l'écran |
| 53FAh |  | 2BE8h | 09:5F92 | relais | touche droite : avance d'un caractère dans le tampon et à l'écran |
| 53FEh |  | 2B82h | 09:5FA3 | relais | touche haut : recule jusqu'à la même colonne de la ligne d'écran précédente |
| 5402h |  | 308Ch | 09:5FA3 | relais | touche haut : recule jusqu'à la même colonne de la ligne d'écran précédente |
| 5405h |  | 2B88h | 09:5FDA | relais | touche bas : avance jusqu'à la même colonne de la ligne d'écran suivante |
| 5409h |  | 3092h | 09:5FDA | relais | touche bas : avance jusqu'à la même colonne de la ligne d'écran suivante |
| 540Ch |  | 30E0h | 09:6004 | relais |  |
| 5410h |  | 29D8h | 09:601D | relais | insère au curseur une chaîne terminée par 0, en l'affichant |
| 5414h |  | 2BF4h | 09:6032 | relais | NZ si le caractère avant le curseur termine un nom ou un nombre et que le texte inséré demande un espace |
| 5418h |  | 30C8h | 09:60A9 | relais | insère un espace avant un mot qui suivrait un nom ou un nombre |
| 541Ch |  | 2B94h | 09:60D3 | relais | frappe le caractère A : insertion (avec les caractères en attente) ou remplacement, puis affichage |
| 5420h |  | 30CEh | 09:60D3 | relais | frappe le caractère A : insertion (avec les caractères en attente) ou remplacement, puis affichage |
| 5423h |  | 30B0h | 09:6160 | relais | réécrit à l'écran le texte qui suit le curseur, puis efface la fin de la zone de texte |
| 5426h |  | 2B5Eh | 09:619A | relais |  |
| 542Ah |  | 30B6h | 09:61D1 | relais | recule jusqu'au début du tampon en reculant à l'écran |
| 542Eh |  | 3068h | 09:61DA | relais | avance jusqu'à la fin du tampon en affichant le texte |
| 5432h |  | 29DEh | 09:61E3 | relais | ouvre la ligne de saisie ! de l'écran de calcul et remet le curseur à la position D057h |
| 5436h |  | 2D32h | 09:6233 | relais | range A et HL, trois octets, en D059h |
| 543Ah |  | 29E4h | 09:6276 | relais | ouvre l'édition de la variable nommée dans OP1, ligne vide |
| 543Eh |  | 3062h | 09:6277 | relais |  |
| 5442h |  | 2BA6h | 09:6289 | relais | range A et HL, trois octets, en D062h |
| 5446h |  | 2B7Ch | 09:6291 | relais | ouvre un programme dans l'éditeur : texte gardé (00h retiré) ou jetons reconvertis en texte ; type 15h pendant l'édition |
| 544Ah |  | 307Ah | 09:62CF | relais | ferme l'édition : la variable reprend la taille de son texte |
| 544Eh |  | 2BEEh | 09:62F5 | relais | touche INS : bascule le mode insertion (bit 4 de (IY+5)) |
| 5452h |  | 30A4h | 09:62F5 | relais | touche INS : bascule le mode insertion (bit 4 de (IY+5)) |
| 5455h |  | 3F38h | 09:631A | relais | installe le contexte 09:638Dh : message d'erreur (GOTO, QUIT) |
| 5458h |  | 3EC0h | 09:6497 | relais |  |
| 545Ch |  | 3EBAh | 09:64B6 | relais |  |
| 5460h |  | 2B4Ch | 09:6510 | relais | affiche le numéro de l'erreur en décimal |
| 5464h |  | 301Ah | 0A:4000 | relais |  |
| 5468h | `_INTGR` | 3A0Ah | 0A:4005 | relais |  |
| 546Ch |  | 3020h | 0A:4024 | relais |  |
| 5470h | `_MINUS1` | 39B6h | 0A:4029 | relais |  |
| 5474h | `_FPSUB` | 398Ch | 0A:402C | relais |  |
| 5478h | `_FPADD` | 3FC2h | 0A:4033 | relais |  |
| 547Ch |  | 3830h | 0A:40F6 | relais |  |
| 5480h |  | 382Ah | 0A:40FF | relais |  |
| 5484h | `_TIMESPT5` | 399Eh | 0A:410D | relais |  |
| 5488h | `_FPSQUARE` | 3998h | 0A:4115 | relais |  |
| 548Ch | `_FPMULT` | 3FBCh | 0A:4116 | relais |  |
| 5490h |  | 3986h | 0A:4214 | relais |  |
| 5494h |  | 3D8Eh | 0A:4217 | relais |  |
| 5498h |  | 39D4h | 0A:4228 | relais |  |
| 549Ch | `_FRAC` | 3A04h | 0A:423F | relais |  |
| 54A0h |  | 35CCh | 0A:4264 | relais |  |
| 54A4h | `_FPRECIP` | 39F8h | 0A:429B | relais |  |
| 54A8h | `_FPDIV` | 39A4h | 0A:429F | relais |  |
| 54ACh | `_SQROOT` | 3992h | 0A:4373 | relais |  |
| 54B0h | `_SQROOTP` | 37A6h | 0A:4378 | relais |  |
| 54B4h |  | 3806h | 0A:443D | relais |  |
| 54B8h |  | 3710h | 0A:444C | relais |  |
| 54BCh | `_RNDGUARD` | 3800h | 0A:4459 | relais |  |
| 54C0h |  | 370Ah | 0A:4475 | relais | arrondit OP1 à D décimales |
| 54C4h | `_LNX` | 39DAh | 0A:44E5 | relais |  |
| 54C8h | `_LNXP` | 375Eh | 0A:44ED | relais |  |
| 54CCh | `_LOGXP` | 3752h | 0A:44FC | relais |  |
| 54D0h | `_LOGX` | 39E0h | 0A:4500 | relais |  |
| 54D4h | `_ETOX` | 39F2h | 0A:46EC | relais |  |
| 54D8h | `_TENX` | 3758h | 0A:46F6 | relais |  |
| 54DCh |  | 39AAh | 0A:4839 | relais | sinus et cosinus en radians quel que soit le mode (code 81h), pour SinR |
| 54E0h | `_SIN` | 376Ah | 0A:483D | relais |  |
| 54E4h | `_COS` | 3776h | 0A:4841 | relais |  |
| 54E8h | `_TAN` | 3782h | 0A:4845 | relais |  |
| 54ECh |  | 39B0h | 0A:4C26 | relais |  |
| 54F0h | `_TANH` | 37A0h | 0A:4C2A | relais |  |
| 54F4h | `_COSH` | 3794h | 0A:4C2E | relais |  |
| 54F8h | `_SINH` | 378Eh | 0A:4C32 | relais |  |
| 54FCh |  | 39BCh | 0A:4CCD | relais | sin⁻¹ et cos⁻¹ réels : racine de (1+x)(1-x), puis arc tangente à deux arguments ; avec A = 01h, B = 20h |
| 5500h |  | 39CEh | 0A:4CD8 | relais |  |
| 5504h |  | 39C2h | 0A:4CDE | relais |  |
| 5508h | `_ACOS` | 351Eh | 0A:4CE3 | relais |  |
| 550Ch | `_ACOSP` | 377Ch | 0A:4CEB | relais |  |
| 5510h | `_ATAN` | 3788h | 0A:4CF8 | relais |  |
| 5514h | `_ASIN` | 3770h | 0A:4D00 | relais |  |
| 5518h |  | 3D76h | 0A:4D62 | relais | arc tangente de OP1 sur OP2 : signes et plus grand notés dans D, pseudo-division, quadrant |
| 551Ch | `_ATANH` | 39ECh | 0A:4F29 | relais |  |
| 5520h |  | 39E6h | 0A:4F67 | relais |  |
| 5524h | `_ASINH` | 39C8h | 0A:4F79 | relais |  |
| 5528h | `_ACOSH` | 379Ah | 0A:4F87 | relais |  |
| 552Ch |  | 3524h | 0A:4FE8 | relais | OP1 = r cos θ, OP2 = r sin θ, depuis r dans OP1 et θ dans OP2 |
| 5530h |  | 37E8h | 0A:5002 | relais | ►Pol : passage en coordonnées polaires |
| 5534h |  | 3704h | 0A:5048 | relais | racine x-ième (ˣ√) |
| 5538h | `_YTOX` | 39FEh | 0A:5057 | relais |  |
| 553Ch |  | 368Ch | 0A:5165 | relais | randNorm : tirage selon la loi normale |
| 5540h |  | 3686h | 0A:524B | relais | randBin : tirage selon la loi binomiale |
| 5544h |  | 3692h | 0A:5350 | relais | randInt : entier tiré entre deux bornes |
| 5548h |  | 29CCh | 0A:537F | relais |  |
| 554Ch |  | 37ACh | 0A:549D | relais | factorielle (!) |
| 5550h |  | 3EAEh | 0A:5602 | relais | installe le contexte 0A:5705h : écran de calcul |
| 5554h |  | 3EC6h | 0A:5602 | relais | installe le contexte 0A:5705h : écran de calcul |
| 5557h |  | 2DC8h | 0A:59EC | relais | installe le contexte 0A:5705h : écran de calcul |
| 555Bh |  | 3DF4h | 0A:5A0C | relais | écran de calcul : remet à zéro la ligne de saisie ! |
| 555Fh |  | 2A08h | 0A:5B4F | relais |  |
| 5563h |  | 2FEAh | 0A:5CA0 | relais |  |
| 5567h | `_writeb_inc_ahl` | 359Ch | 0A:5CAC | relais |  |
| 556Bh |  | 2FE4h | 0A:5CCB | relais |  |
| 556Fh |  | 33B0h | 0A:5CF2 | relais |  |
| 5573h |  | 349Ah | 0A:5DE8 | relais |  |
| 5577h | `_CONVOP1` | 3CDAh | 0A:5E0E | relais |  |
| 557Bh |  | 319Ah | 0A:5E34 | relais | exécute un réglage de mode par la table 5D97h |
| 557Fh |  | 343Ah | 0A:5FAB | relais |  |
| 5583h |  | 33D4h | 0A:6091 | relais |  |
| 5587h |  | 33F8h | 0A:614A | relais |  |
| 558Bh |  | 2F36h | 0A:6207 | relais | octets d'axes de EXPLR en CECEh et CED9h selon le format du champ, erreur AXES |
| 558Fh |  | 2F3Ch | 0A:626A | relais |  |
| 5593h |  | 2D5Ch | 0A:6473 | relais | arrondi à l'entier supérieur : -int(-OP1) |
| 5597h |  | 32D2h | 0A:6498 | relais |  |
| 559Bh |  | 315Eh | 0A:64BD | relais |  |
| 559Fh |  | 3164h | 0A:65D4 | relais |  |
| 55A3h |  | 32C0h | 0A:66E8 | relais |  |
| 55A7h |  | 3F98h | 0A:6777 | relais | affiche l'écran de mémoire : MEM FREE, puis la place prise par chaque sorte de variable ; installe le contexte 0A:6800h : mémoire libre... |
| 55AAh | `_getkey` | 3E4Eh | 0A:68B7 | relais |  |
| 55AEh |  | 37EEh | 0A:6BED | relais |  |
| 55B2h |  | 3146h | 0A:6C77 | relais |  |
| 55B6h |  | 36B0h | 0A:6D5E | relais | and, or, xor bit à bit |
| 55BAh |  | 369Eh | 0A:6D64 | relais |  |
| 55BEh |  | 36A4h | 0A:6D71 | relais |  |
| 55C2h |  | 36AAh | 0A:6D7E | relais |  |
| 55C6h |  | 3764h | 0A:6D8B | relais | not bit à bit |
| 55CAh |  | 37D0h | 0A:6DB8 | relais | rotR |
| 55CEh |  | 37DCh | 0A:6DBC | relais | shftR |
| 55D2h |  | 37D6h | 0A:6E13 | relais | rotL |
| 55D6h |  | 37E2h | 0A:6E17 | relais | shftL |
| 55DAh | `_RANDOM` | 372Eh | 0A:6E70 | relais |  |
| 55DEh |  | 3140h | 0A:6EAF | relais |  |
| 55E2h |  | 2DCEh | 0A:6F3F | relais |  |
| 55E6h |  | 3F20h | 0B:4031 | relais | installe le contexte 0B:41E6h : éditeur de listes (LIST EDIT, STAT EDIT) |
| 55E9h |  | 3B96h | 0B:4169 | relais |  |
| 55EDh |  | 29EAh | 0B:4274 | relais |  |
| 55F1h |  | 2B58h | 0B:4310 | relais | routine de contexte, rangée comme première routine en 0B:412D ; routine de contexte, rangée comme première routine en 0B:467C ; routine... |
| 55F5h |  | 3B9Ch | 0B:48FB | relais |  |
| 55F9h |  | 3B7Eh | 0B:495E | relais |  |
| 55FDh |  | 3B84h | 0B:49DA | relais |  |
| 5601h |  | 3B90h | 0B:4C37 | relais |  |
| 5605h |  | 2BC4h | 0B:4C91 | relais |  |
| 5609h |  | 2B16h | 0B:4CDC | relais |  |
| 560Ch |  | 2CAEh | 0B:4D3B | relais |  |
| 5610h |  | 2D2Ch | 0B:4D85 | relais |  |
| 5614h |  | 2E40h | 0B:4E0B | relais |  |
| 5618h |  | 2AC2h | 0B:4F1E | relais |  |
| 561Ch |  | 29B4h | 0B:4F37 | relais |  |
| 5620h |  | 2B10h | 0B:4FE8 | relais | routine de contexte, rangée comme troisième routine en 0B:462B |
| 5624h |  | 2BACh | 0B:501D | relais |  |
| 5628h |  | 2ADAh | 0B:502D | relais | reprise après une erreur, filets posés en 0B:4FB2, 0B:5021 |
| 562Ch |  | 2B28h | 0B:5037 | relais |  |
| 5630h |  | 2E52h | 0B:5044 | relais |  |
| 5634h |  | 2CA2h | 0B:5086 | relais |  |
| 5638h |  | 3F4Ah | 0B:5488 | relais | installe le contexte 0B:5DA2h : table de valeurs (TABLE) |
| 563Bh |  | 3326h | 0B:54CE | relais |  |
| 563Fh |  | 332Ch | 0B:5E74 | relais |  |
| 5643h |  | 2A0Eh | 0B:614A | relais | `_vputmap` ; avec A = 20h |
| 5647h |  | 3464h | 0B:64EE | relais |  |
| 564Bh |  | 3470h | 0B:6529 | relais |  |
| 564Fh |  | 3476h | 0B:656F | relais |  |
| 5653h |  | 3DDCh | 0B:6633 | relais |  |
| 5657h |  | 2996h | 0B:6656 | relais | installe le contexte 0B:666Bh : ligne des tracés (Plot1, Plot2, Plot3) en haut de l'éditeur des équations |
| 565Ah |  | 3C62h | 0B:6755 | relais |  |
| 565Eh |  | 3F50h | 0B:67FB | relais | installe le contexte 0B:684Ch : réglage de la table (TABLE SETUP) |
| 5661h |  | 3B2Ah | 0B:6836 | relais |  |
| 5664h |  | 3B24h | 0B:68DC | relais |  |
| 5668h |  | 3B30h | 0B:69A3 | relais | installe le contexte 0B:6AF1h : définition d'un tracé statistique (« Xlist Name= ») |
| 566Bh |  | 3F26h | 0B:69C8 | relais | installe le contexte 0B:6AE4h : tracés statistiques (STAT PLOTS) |
| 566Eh |  | 3C68h | 0B:7112 | relais |  |
| 5672h |  | 3BD8h | 0B:7283 | relais | routine de contexte, rangée comme deuxième routine en 0B:6C7D ; routine de contexte, rangée comme troisième routine en 0B:6C83 |
| 5676h |  | 2A80h | 0B:7388 | relais |  |
| 567Ah |  | 2966h | 0B:7435 | relais |  |
| 567Dh |  | 296Ch | 0B:74A7 | relais | routine de contexte, rangée comme première routine en 0B:743F |
| 5681h |  | 2972h | 0B:7574 | relais |  |
| 5685h |  | 2978h | 0B:785C | relais |  |
| 5689h |  | 297Eh | 0B:785F | relais |  |
| 568Dh |  | 2984h | 0B:7946 | relais |  |
| 5691h |  | 298Ah | 0B:7ABD | relais |  |
| 5695h |  | 2990h | 0B:7B4B | relais |  |
| 5699h |  | 374Ch | 0C:4000 | relais | convertit OP1 de l'unité H vers l'unité L |
| 569Dh |  | 3A7Ch | 0C:42AF | relais |  |
| 56A1h |  | 3A88h | 0C:499F | relais |  |
| 56A5h |  | 3EF0h | 0C:506D | relais | installe le contexte 0C:508Dh : éditeur de matrices |
| 56A8h |  | 2B0Ah | 0C:507E | relais |  |
| 56ACh |  | 293Ch | 0C:520B | relais | routine de contexte, rangée comme cinquième routine en 0C:53E9 |
| 56B0h |  | 2930h | 0C:528F | relais |  |
| 56B4h |  | 2936h | 0C:53AA | relais | routine de contexte, rangée comme première routine en 0C:52C7 |
| 56B8h |  | 3ED8h | 0C:5770 | relais | installe le contexte 0C:5804h : solveur (« eqn: ») |
| 56BBh |  | 292Ah | 0C:596B | relais |  |
| 56BFh |  | 3EB4h | 0C:5C6C | relais | efface la variable temporaire de la courbe du solveur (nom 2Ah) |
| 56C3h |  | 3EEAh | 0C:5F0E | relais | installe le contexte 0C:5F22h : éditeur de vecteurs |
| 56C6h |  | 3F08h | 0C:6085 | relais | installe le contexte 0C:60CDh : éditeur des équations du graphe (y(x)=) |
| 56C9h |  | 29AEh | 0C:6408 | relais |  |
| 56CDh |  | 299Ch | 0C:6596 | relais |  |
| 56D1h |  | 29A8h | 0C:65A0 | relais |  |
| 56D5h |  | 29A2h | 0C:6615 | relais |  |
| 56D9h |  | 2A14h | 0C:66E5 | relais |  |
| 56DDh |  | 3B1Eh | 0C:6896 | relais |  |
| 56E1h |  | 57F9h |  | code en page 0D |  |
| 56E4h |  | 58BAh |  | code en page 0D | entrée 56E4h : charge au besoin le programme principal de l'application en D748h et appelle la routine HL |
| 56E7h |  | 58E0h |  | code en page 0D | écran d'application (numéro de 28h ou plus) : emplacement, programme de l'application chargé en D748h si besoin, puis routine... |
| 56EAh |  | 5932h |  | code en page 0D | routine utilisateur du réveil : contrôle de D48Fh puis saut en D490h |
| 56EDh |  | 5951h |  | code en page 0D | routine utilisateur de l'extinction : contrôle de D558h puis saut en D559h |
| 56F0h |  | 5970h |  | code en page 0D | cherche et lance le programme √EXPR |
| 56F3h |  | 598Fh |  | code en page 0D | cherche et lance le programme √PARSE |
| 56F6h |  | 59BBh |  | code en page 0D | cherche et lance le programme √EXEC |
| 56F9h |  | 59FBh |  | code en page 0D | cherche et lance le programme √FORM |
| 56FCh |  | 5A1Ah |  | code en page 0D | cherche et lance le programme √CMDTOK |
| 56FFh |  | 5A40h |  | code en page 0D | cherche et lance le programme √HOME |
| 5702h |  | 5A70h |  | code en page 0D | cherche et lance le programme √KEY |
| 5705h |  | 5A98h |  | code en page 0D | cherche et lance le programme √GRF |
| 5708h |  | 5CCCh |  | code en page 0D | adresse de la fonction A dans la table d'une application installée (D710h) |
| 570Bh |  | 5CE7h |  | code en page 0D |  |
| 570Eh |  | 5CFEh |  | code en page 0D | appelle une fonction d'application : programme chargé en D748h si besoin, appel sous filet, programme précédent rechargé |
| 5711h |  | 5D73h |  | code en page 0D |  |
| 5714h |  | 32BAh | 03:7CCC | relais | appel d'une fonction numérotée de la page 03h (entrée système 5714h) |
| 5718h |  | 2F9Ch | 04:6DC7 | relais | appel d'une fonction numérotée de la page 04h (entrée système 5718h) |
| 571Ch |  | 2A02h | 09:5418 | relais | appel d'une fonction numérotée de la page 09h (entrée système 571Ch) |
| 5720h |  | 38E4h | 02:5897 | relais |  |
| 5724h |  | 3B54h | 01:6816 | relais | appel d'une fonction numérotée de la page 01h (entrée système 5724h) |
| 5728h |  | 590Ah |  | code en page 0D | rang (1, 2 ou 3) de l'application nommée dans OP1 parmi les applications installées |
| 572Ch |  | 591Dh |  | code en page 0D | mot rangé en D718h pour l'application nommée dans OP1 |
| 5732h |  | 0EF9h |  | code | lève l'erreur 27 « NO SIGN CHNG » |
| 5735h |  | 609Ch |  | code en page 0D | écran de saisie d'application : range la valeur tapée dans la variable de la ligne courante |
| 5738h |  | 5DF8h |  | code en page 0D | écran de saisie d'application : affiche les lignes de la liste D069h |
| 573Bh |  | 5E50h |  | code en page 0D | écran de saisie d'application : affiche une ligne (repère, libellé, =, valeur) |
| 573Eh |  | 5EA4h |  | code en page 0D | écran de saisie d'application : affiche la valeur d'une ligne |
| 5741h |  | 5EFAh |  | code en page 0D | écran de saisie d'application : ouvre l'édition de la ligne courante |
| 5744h |  | 5FCAh |  | code en page 0D | écran de saisie d'application : traite une touche |
| 5747h |  | 610Eh |  | code en page 0D | écran de saisie d'application : réaffiche la valeur de la ligne courante |
| 574Ah |  | 611Bh |  | code en page 0D | écran de saisie d'application : range la valeur, sous un filet d'erreur |
| 574Dh |  | 612Ch |  | code en page 0D |  |
| 5750h |  | 5DB6h |  | code en page 0D | écran de saisie d'application : crée les variables de la liste qui manquent |
| 5753h |  | 328Ah | 03:6893 | relais |  |
| 5756h |  | 3290h | 03:695D | relais | retour à la boucle après un jeton |
| 5759h |  | 34E8h | 03:5248 | relais |  |
| 575Ch |  | 5ABFh |  | code en page 0D | installe une application ; messages « Already Installed » et « No room to install » ; installe une application : emplacement, blocs... |
| 5760h |  | 3B54h | 01:6816 | relais | appel d'une fonction numérotée de la page 01h (entrée système 5724h) |
| 57CBh |  | 0F67h |  | code | retire le dernier filet d'erreur |
| 57D2h |  | 0F16h |  | code | lève de nouveau l'erreur notée en C381h |
| 5839h |  | 3D64h | 08:530E | relais |  |
| 5928h |  | 0033h |  | code | charge dans HL le mot rangé à l'adresse HL |
| 592Eh |  | 24C7h |  | code |  |
| 59A9h |  | 328Ah | 03:6893 | relais |  |
| 59B0h |  | 21B6h |  | code | reprise après une erreur, filet posé en 0D:57B0 |
| 59E8h |  | 05CCh |  | code |  |
| 5ABCh |  | 056Eh |  | code | touche QUIT : pile du processeur remise à C1D6h, retour à l'écran de calcul ; reprise après une erreur, filets posés en 09:5315, 09:4A18 |
| 5CBFh |  | 1128h |  | code |  |
| 5CC8h |  | 24C7h |  | code |  |
| 5D70h |  | 0F16h |  | code | lève de nouveau l'erreur notée en C381h |
| 5DABh |  | 2144h |  | code | empile B puis C sur la pile des opérateurs |
| 5DB2h |  | 24C7h |  | code |  |
| 5EBBh |  | 3CB6h | 01:76F4 | relais | remplit d'espaces la fin de la ligne de texte |
| 5EDDh |  | 2C5Ah | 06:4EFD | relais |  |
| 5EF1h |  | 1799h |  | code |  |
| 600Eh |  | 3B54h | 01:6816 | relais | appel d'une fonction numérotée de la page 01h (entrée système 5724h) |
| 6098h |  | 2C96h | 06:4C5F | relais |  |
| 60B7h |  | 2005h |  | code | supprime une variable (entrée de table et données), puis l'équation qui lui est attachée |
| 60F7h |  | 0EB0h |  | code | lève l'erreur 10 « DATA TYPE » |
| 610Ah |  | 2E58h | 06:4F8D | relais | reprise après une erreur, filet posé en 06:4FD7 |
| 6124h |  | 0F67h |  | code | retire le dernier filet d'erreur |
| 6128h |  | 2CCCh | 06:4EAC | relais |  |
| 6152h |  | 2C54h | 06:4EC4 | relais |  |
| 61DAh |  | 2225h |  | code |  |
| 61EDh |  | 2C5Ah | 06:4EFD | relais |  |

---
[Sommaire](README.md) | [Précédent](15_composants_et_pistes.md) | [Suivant](17_extensions_et_programmes_officiels.md)
