# 22. Carte de la RAM

[Sommaire](README.md) | [Précédent](21_carte_de_la_rom.md) | [Suivant](23_drapeaux_systeme.md)

Toutes les cases de RAM que le code de la ROM désigne par une adresse fixe : 744 adresses. Pour chacune, le nombre d'instructions qui la lisent, qui l'écrivent, ou qui en prennent l'adresse (pour parcourir une zone), et les pages de ROM concernées.

Les noms qui commencent par `_` viennent des fichiers d'en-tête de Texas Instruments. Les notes en clair viennent de l'analyse du code. Une case sans nom ni note est utilisée, mais son rôle n'est pas établi.

Les accès indirects (par HL, par IX, par la pile) ne sont pas comptés : une zone parcourue par un pointeur n'apparaît que par son adresse de début.

## Fenêtre 8000h à BFFFh : page de RAM choisie par le port 6

| Adresse | Nom ou note | Lue | Écrite | Adresse prise | Pages |
|---|---|---|---|---|---|
| 8000h |  | 0 | 1 | 0 | 0A |

## C000h à C0FFh : clavier, curseur, registres OP1 à OP6

| Adresse | Nom ou note | Lue | Écrite | Adresse prise | Pages |
|---|---|---|---|---|---|
| C000h |  | 0 | 1 | 2 | 00 |
| C001h |  | 0 | 0 | 2 | 00 |
| C002h |  | 0 | 2 | 1 | 00 |
| C003h |  | 0 | 3 | 2 | 00, 06, 0A, 0C |
| C004h |  | 0 | 1 | 1 | 00 |
| C005h | code de la touche courante (aussi écrit par la commande link 87h) | 9 | 12 | 2 | 00, 01, 03, 06, 09, 0A, 0C, 0D |
| C006h | copie du dernier code de balayage, lue et remise à zéro par getKy (08:7F06h) | 0 | 9 | 1 | 00, 03, 08, 0A, 0B |
| C007h | second octet de touche (touche étendue) | 3 | 5 | 0 | 00, 03, 04, 09 |
| C008h | contraste courant, 0 à 1Fh | 3 | 2 | 1 | 00, 07, 08, 0A |
| C009h |  | 0 | 0 | 1 | 00 |
| C00Ah |  | 0 | 0 | 1 | 00 |
| C00Bh |  | 1 | 2 | 1 | 00, 07 |
| C00Ch |  | 2 | 1 | 0 | 00, 0F |
| C00Dh |  | 3 | 4 | 1 | 0F |
| C00Eh |  | 4 | 5 | 2 | 01, 0F |
| C00Fh | `_curRow` | 182 | 254 | 28 | 00, 01, 03, 04, 06, 07, 08, 09, 0A, 0B, 0C, 0D |
| C010h | `_curCol` | 23 | 107 | 14 | 01, 03, 06, 07, 09, 0A, 0B, 0C, 0D |
| C011h |  | 1 | 1 | 0 | 01 |
| C012h |  | 1 | 1 | 0 | 06 |
| C013h |  | 0 | 0 | 2 | 06 |
| C077h |  | 1 | 3 | 0 | 07 |
| C078h |  | 1 | 3 | 0 | 07 |
| C07Ah |  | 7 | 2 | 0 | 07 |
| C07Ch |  | 5 | 5 | 1 | 07 |
| C07Dh |  | 20 | 7 | 0 | 07 |
| C07Eh |  | 2 | 2 | 0 | 07 |
| C07Fh |  | 0 | 0 | 2 | 01 |
| C087h |  | 0 | 1 | 4 | 00, 01, 0F |
| C088h |  | 0 | 9 | 1 | 00, 01, 03, 0B |
| C089h | `_OP1` | 107 | 97 | 171 | 00, 01, 02, 03, 04, 05, 06, 07, 08, 09, 0A, 0B, 0D |
| C08Ah | `_OP1EXPM` | 101 | 86 | 67 | 00, 01, 02, 03, 04, 05, 06, 07, 08, 09, 0A, 0B, 0C, 0D |
| C08Bh | `_OP1EXPL` | 55 | 30 | 27 | 00, 01, 02, 03, 04, 05, 06, 07, 08, 09, 0A, 0B, 0C, 0D |
| C08Ch | `_OP1M` | 50 | 29 | 35 | 00, 02, 03, 04, 05, 06, 07, 08, 09, 0A |
| C08Dh | `_OP1+4` | 5 | 4 | 4 | 00, 01, 02, 03, 04, 08, 0A, 0B, 0D |
| C08Eh | `_OP1+5` | 5 | 4 | 3 | 00, 01, 04, 0A |
| C08Fh | `_OP1+6` | 3 | 1 | 1 | 00, 09, 0D |
| C090h | `_OP1+7` | 5 | 1 | 0 | 04, 0A |
| C091h | `_OP1+8` | 1 | 3 | 0 | 04, 05, 0D |
| C092h | `_OP1+9` | 2 | 0 | 10 | 00, 07, 0A |
| C093h | `_OP1EXT` | 3 | 16 | 18 | 00, 02, 03, 06, 07, 08, 0A |
| C094h | `_OP2` | 35 | 30 | 98 | 00, 02, 03, 04, 05, 06, 07, 08, 09, 0A, 0B, 0D |
| C095h | `_OP2EXPM` | 23 | 18 | 15 | 00, 02, 03, 04, 05, 06, 07, 08, 0A, 0C |
| C096h | `_OP2EXPL` | 21 | 9 | 3 | 00, 02, 03, 06, 07, 08, 0A, 0C, 0D |
| C097h | `_OP2M` | 15 | 8 | 17 | 00, 02, 03, 04, 05, 08, 0A, 0C |
| C098h | `_OP2+4` | 2 | 1 | 0 | 07, 08 |
| C099h | `_OP2+5` | 1 | 1 | 2 | 00, 0A |
| C09Bh | `_OP2+7` | 1 | 0 | 1 | 0A |
| C09Dh | `_OP2+9` | 1 | 1 | 6 | 00, 07, 0A |
| C09Eh | `_OP2EXT` | 1 | 10 | 12 | 00, 02, 03, 07, 09, 0A |
| C09Fh | `_OP3` | 43 | 26 | 94 | 00, 02, 03, 04, 05, 06, 07, 08, 09, 0A, 0B, 0C, 0D |
| C0A0h | `_OP3EXPM` | 10 | 11 | 2 | 02, 05, 07, 08, 0A |
| C0A1h | `_OP3EXPL` | 9 | 6 | 5 | 02, 08, 09, 0A, 0D |
| C0A2h | `_OP3M` | 4 | 4 | 13 | 00, 02, 03, 05, 08, 0A, 0D |
| C0A3h | `_OP3+4` | 2 | 3 | 0 | 09, 0A |
| C0A4h | `_OP3+5` | 1 | 0 | 0 | 0D |
| C0A5h | `_OP3+6` | 1 | 2 | 1 | 09, 0A |
| C0A6h | `_OP3+7` | 1 | 0 | 0 | 0D |
| C0A7h | `_OP3+8` | 4 | 4 | 0 | 09 |
| C0A8h | `_OP3+9` | 0 | 0 | 6 | 00, 07 |
| C0A9h | `_OP3EXT` | 0 | 0 | 11 | 00, 0A |
| C0AAh | `_OP4` | 22 | 10 | 41 | 00, 02, 03, 04, 05, 07, 08, 09, 0A, 0C, 0D |
| C0ABh | `_OP4EXPM` | 4 | 4 | 2 | 02, 03, 05, 09 |
| C0ACh | `_OP4EXPL` | 4 | 1 | 0 | 03, 0D |
| C0ADh | `_OP4M` | 4 | 0 | 9 | 00, 05, 0A, 0D |
| C0AFh | `_OP4+5` | 1 | 0 | 0 | 0D |
| C0B1h | `_OP4+7` | 1 | 0 | 0 | 0D |
| C0B2h | `_OP4+8` | 0 | 0 | 1 | 07 |
| C0B3h | `_OP4+9` | 0 | 0 | 2 | 00, 07 |
| C0B4h | `_OP4EXT` | 0 | 1 | 4 | 00, 03, 0A |
| C0B5h | `_OP5` | 49 | 15 | 33 | 00, 02, 04, 05, 07, 08, 09, 0A, 0B |
| C0B6h | `_OP5EXPM` | 11 | 4 | 14 | 00, 05, 07, 09, 0A |
| C0B7h | `_OP5EXPL` | 29 | 9 | 9 | 05 |
| C0B8h | `_OP5M` | 6 | 1 | 1 | 00, 05, 0A |
| C0B9h | `_OP5+4` | 0 | 1 | 2 | 05 |
| C0BAh | `_OP5+5` | 3 | 0 | 0 | 05 |
| C0BBh | `_OP5+6` | 23 | 2 | 0 | 05 |
| C0BCh | `_OP5+7` | 25 | 5 | 7 | 05 |
| C0BDh | `_OP5+8` | 1 | 1 | 0 | 05 |
| C0C0h | `_OP6` | 117 | 70 | 46 | 00, 02, 03, 04, 05, 06, 07, 08, 0A, 0C |
| C0C1h | `_OP6EXPM` | 54 | 26 | 14 | 02, 03, 05, 06, 08 |
| C0C2h | `_OP6EXPL` | 61 | 33 | 15 | 02, 05, 06, 08 |
| C0C3h | `_OP6M` | 3 | 1 | 0 | 02, 08 |
| C0C4h | `_OP6+4` | 30 | 24 | 6 | 02, 05, 06, 08 |
| C0C5h | `_OP6+5` | 31 | 9 | 9 | 02, 05 |
| C0C6h | `_OP6+6` | 27 | 8 | 3 | 02, 05, 08 |
| C0C7h | `_OP6+7` | 1 | 1 | 0 | 05 |
| C0C8h | `_OP6+8` | 22 | 46 | 3 | 02, 05, 06, 07, 08 |
| C0C9h | `_OP6+9` | 5 | 3 | 0 | 02, 06 |
| C0D5h |  | 0 | 1 | 1 | 0F |
| C0D7h |  | 10 | 11 | 9 | 02, 09 |
| C0D8h |  | 1 | 2 | 1 | 02, 08 |
| C0D9h |  | 2 | 3 | 0 | 02, 06, 08 |
| C0DBh |  | 2 | 2 | 0 | 02, 08 |
| C0DCh |  | 2 | 2 | 2 | 02, 06, 08, 09 |
| C0DEh |  | 1 | 2 | 0 | 02, 08 |
| C0DFh |  | 1 | 2 | 0 | 02, 08 |
| C0E1h |  | 1 | 1 | 0 | 08 |
| C0E2h |  | 1 | 1 | 0 | 08 |
| C0E3h |  | 2 | 4 | 0 | 0F |
| C0E4h |  | 2 | 3 | 0 | 02, 08 |
| C0E5h |  | 1 | 2 | 0 | 02, 08 |
| C0E7h |  | 1 | 2 | 32 | 03, 07, 08 |
| C0E8h |  | 5 | 6 | 0 | 03, 08 |
| C0EAh |  | 1 | 1 | 6 | 07, 08 |
| C0EBh |  | 3 | 4 | 0 | 08 |
| C0ECh |  | 1 | 0 | 0 | 07 |
| C0EDh |  | 4 | 2 | 0 | 07, 08, 0B |
| C0EEh |  | 5 | 2 | 0 | 07, 08, 0B |
| C0F1h |  | 1 | 1 | 0 | 07 |
| C0F3h |  | 0 | 0 | 3 | 09 |
| C0F7h |  | 0 | 0 | 1 | 09 |
| C0F8h |  | 0 | 1 | 2 | 01, 0F |
| C0F9h | `_textShadow` | 2 | 1 | 10 | 01, 0A, 0B, 0F |
| C0FAh |  | 1 | 1 | 1 | 01, 0F |
| C0FCh |  | 1 | 1 | 0 | 0F |
| C0FEh |  | 0 | 0 | 2 | 0F |

## C100h à C3FFh : écran texte, état du système, link, erreurs

| Adresse | Nom ou note | Lue | Écrite | Adresse prise | Pages |
|---|---|---|---|---|---|
| C101h |  | 0 | 0 | 2 | 04 |
| C1A1h |  | 2 | 2 | 0 | 01, 0A |
| C1A3h |  | 2 | 2 | 0 | 01, 0A |
| C1A4h |  | 1 | 2 | 0 | 01, 0A |
| C1A5h |  | 1 | 1 | 0 | 01 |
| C1A6h |  | 1 | 2 | 0 | 00, 01 |
| C1A7h | contexte courant, adresse 1 : traitement de la touche | 10 | 24 | 5 | 00, 06, 0B, 0C |
| C1A9h | contexte courant, adresse 2 : première étape de sortie | 1 | 3 | 0 | 00, 09, 0B |
| C1ABh | contexte courant, adresse 3 : seconde étape de sortie | 1 | 21 | 0 | 00, 06, 09, 0B, 0C |
| C1ADh | contexte courant, adresse 4 | 2 | 3 | 0 | 00, 06, 0B |
| C1AFh | contexte courant, adresse 5 : appelée à l'affichage d'une erreur | 1 | 25 | 0 | 00, 04, 06, 0B, 0C |
| C1B1h | contexte courant, adresse 6 : appelée par la boucle principale sur demande | 5 | 26 | 0 | 00, 06, 0B, 0C |
| C1B3h | page de ROM des six routines du contexte courant | 3 | 9 | 0 | 00, 06, 0B, 0C |
| C1B4h | numéro du contexte courant | 54 | 14 | 2 | 00, 01, 02, 03, 04, 06, 08, 09, 0A, 0B, 0C |
| C1B5h |  | 0 | 0 | 4 | 00, 06 |
| C1BDh |  | 1 | 0 | 0 | 09 |
| C1BFh |  | 1 | 0 | 0 | 06 |
| C1C1h |  | 1 | 0 | 0 | 06 |
| C1C2h |  | 1 | 0 | 0 | 09 |
| C1C4h |  | 3 | 1 | 0 | 00, 04 |
| C1C5h |  | 0 | 1 | 0 | 00 |
| C1C6h |  | 0 | 0 | 2 | 00 |
| C1D6h |  | 9 | 1 | 0 | 00, 09 |
| C1D8h |  | 2 | 3 | 0 | 00, 01 |
| C1DAh |  | 2 | 2 | 0 | 06 |
| C1DCh |  | 2 | 1 | 0 | 00, 06 |
| C1DDh |  | 0 | 1 | 1 | 06 |
| C1DEh |  | 1 | 2 | 0 | 06 |
| C1E0h |  | 1 | 3 | 0 | 06, 0B |
| C1E2h |  | 0 | 0 | 3 | 06 |
| C1EEh |  | 3 | 4 | 4 | 09 |
| C1EFh |  | 1 | 5 | 11 | 09 |
| C1F0h |  | 5 | 0 | 0 | 09 |
| C1F8h |  | 2 | 1 | 0 | 09 |
| C1FAh |  | 2 | 1 | 2 | 09 |
| C1FBh |  | 8 | 9 | 0 | 01 |
| C1FDh |  | 5 | 4 | 6 | 00, 01, 06, 0B |
| C1FEh |  | 10 | 11 | 0 | 00, 01, 06, 09, 0B |
| C1FFh |  | 0 | 0 | 1 | 01 |
| C201h |  | 0 | 0 | 3 | 00, 01 |
| C20Dh |  | 8 | 3 | 0 | 01, 09 |
| C20Fh |  | 10 | 1 | 5 | 00, 01, 04 |
| C210h |  | 2 | 0 | 1 | 01, 0B |
| C21Ch |  | 6 | 3 | 0 | 01 |
| C21Eh |  | 13 | 1 | 2 | 00, 01, 04 |
| C21Fh |  | 0 | 0 | 2 | 00 |
| C22Eh |  | 0 | 0 | 5 | 00, 01, 0B |
| C238h |  | 1 | 1 | 2 | 01 |
| C242h |  | 0 | 0 | 2 | 01 |
| C243h |  | 0 | 0 | 1 | 01 |
| C26Bh |  | 0 | 0 | 1 | 01 |
| C26Ch |  | 0 | 0 | 1 | 0B |
| C274h |  | 0 | 0 | 1 | 0B |
| C29Ch |  | 1 | 1 | 9 | 00, 01, 02, 09, 0B |
| C29Dh |  | 0 | 0 | 2 | 06 |
| C2A6h |  | 0 | 0 | 6 | 02 |
| C2A7h |  | 0 | 0 | 2 | 01 |
| C2B0h |  | 0 | 0 | 3 | 02 |
| C2BAh |  | 0 | 0 | 2 | 02 |
| C30Eh |  | 1 | 1 | 0 | 0C |
| C310h |  | 1 | 1 | 0 | 0C |
| C312h |  | 1 | 1 | 0 | 0C |
| C313h |  | 0 | 0 | 2 | 0C |
| C31Ch |  | 0 | 1 | 3 | 03, 08 |
| C324h |  | 0 | 1 | 9 | 03, 07, 09 |
| C326h |  | 3 | 1 | 2 | 03, 08 |
| C330h |  | 2 | 1 | 2 | 03, 08 |
| C33Ah |  | 6 | 1 | 0 | 09 |
| C33Bh | état du link (sauvé et restauré autour d'un échange) | 20 | 17 | 1 | 03, 09 |
| C33Ch |  | 2 | 2 | 1 | 09 |
| C33Dh | link : identifiant de machine du paquet | 6 | 4 | 2 | 09 |
| C33Eh | link : commande du paquet | 6 | 1 | 0 | 09 |
| C33Fh | link : longueur du paquet (2 octets) | 7 | 2 | 0 | 09 |
| C340h |  | 2 | 1 | 0 | 09 |
| C341h | link : somme de contrôle en cours (2 octets) | 4 | 5 | 0 | 09 |
| C345h | link : octet de donnée pour un paquet court | 2 | 0 | 2 | 09 |
| C346h | link : en-tête de variable, taille (2 octets) | 9 | 8 | 3 | 03, 09 |
| C347h |  | 0 | 1 | 0 | 09 |
| C348h | link : en-tête de variable, type puis nom | 4 | 2 | 6 | 09 |
| C349h |  | 1 | 1 | 0 | 09 |
| C34Bh |  | 1 | 1 | 0 | 09 |
| C34Dh |  | 1 | 1 | 0 | 09 |
| C352h | link : copie de l'en-tête du paquet | 0 | 0 | 2 | 09 |
| C35Ch | link : bloc de 32 octets échangé par les commandes 47h et 74h | 0 | 0 | 2 | 09 |
| C37Ch | `_penCol` | 7 | 28 | 0 | 01, 04, 08, 0B, 0C |
| C37Dh | `_penRow` | 2 | 10 | 2 | 01, 04, 0B |
| C37Eh |  | 6 | 4 | 9 | 00, 06, 07, 09, 0B, 0D |
| C37Fh |  | 8 | 4 | 0 | 00, 03, 06, 09, 0B |
| C381h | numéro de l'erreur en cours | 6 | 4 | 0 | 00, 04, 09, 0B, 0C |
| C382h | pointeur de pile du filet d'erreur en place | 3 | 4 | 0 | 00 |
| C384h |  | 5 | 4 | 0 | 06, 07, 09, 0A |
| C390h | sauvegarde de BC pendant le retrait d'un filet d'erreur | 1 | 1 | 0 | 00 |
| C392h | `_ABS_SRC_ADDR` | 1 | 1 | 32 | 00, 07, 08 |
| C393h |  | 2 | 4 | 0 | 00, 02, 08 |
| C395h | `_ABS_DEST_ADDR` | 3 | 4 | 9 | 02, 03, 07, 08, 09 |
| C396h |  | 8 | 6 | 0 | 01, 02, 03, 08, 09, 0B |
| C398h | `_MM_NUM_BYTES` | 0 | 5 | 13 | 00, 02, 07, 08 |
| C399h |  | 0 | 5 | 0 | 00, 02, 07, 08 |
| C39Bh |  | 4 | 7 | 1 | 01, 08 |
| C39Dh |  | 4 | 6 | 0 | 08 |
| C39Fh |  | 10 | 2 | 0 | 08 |
| C3A0h |  | 6 | 2 | 0 | 08 |
| C3A1h |  | 10 | 10 | 0 | 08 |
| C3A3h |  | 2 | 4 | 0 | 08 |
| C3A5h |  | 0 | 0 | 2 | 08 |
| C3BEh |  | 0 | 0 | 1 | 06 |
| C3E4h |  | 0 | 0 | 2 | 08 |
| C3E5h |  | 0 | 0 | 5 | 00, 04, 09 |
| C3E7h |  | 2 | 2 | 1 | 01, 0A |
| C3EAh |  | 7 | 5 | 3 | 00, 01, 06, 09, 0B |
| C3EDh |  | 1 | 0 | 2 | 00 |
| C3EEh |  | 0 | 0 | 2 | 00, 09 |
| C3EFh |  | 10 | 1 | 0 | 06, 07, 0A, 0B |
| C3F0h |  | 0 | 8 | 0 | 06, 07, 0A, 0B |
| C3F2h |  | 4 | 3 | 0 | 00, 06, 09 |
| C3F3h |  | 6 | 6 | 0 | 06, 07, 0C, 0D |
| C3F5h |  | 0 | 0 | 2 | 00, 09 |
| C3F6h |  | 1 | 1 | 0 | 01 |
| C3F7h |  | 3 | 2 | 1 | 01, 06 |

## C400h à CFFFh : graphique, tampons, fenêtres

| Adresse | Nom ou note | Lue | Écrite | Adresse prise | Pages |
|---|---|---|---|---|---|
| C414h |  | 23 | 2 | 0 | 06, 08, 0A |
| C415h |  | 0 | 0 | 7 | 00, 08 |
| C41Fh |  | 0 | 0 | 1 | 08 |
| C433h |  | 0 | 0 | 1 | 08 |
| C43Dh |  | 0 | 0 | 1 | 08 |
| C447h |  | 0 | 0 | 1 | 08 |
| C470h |  | 0 | 1 | 0 | 0F |
| C472h |  | 2 | 4 | 2 | 0F |
| C473h |  | 4 | 1 | 0 | 0F |
| C474h |  | 7 | 2 | 0 | 0F |
| C475h |  | 1 | 1 | 0 | 0F |
| C476h |  | 4 | 5 | 0 | 0F |
| C479h |  | 0 | 0 | 1 | 08 |
| C47Ah |  | 0 | 0 | 1 | 0F |
| C47Bh |  | 0 | 0 | 1 | 0F |
| C47Fh |  | 1 | 0 | 0 | 0F |
| C481h |  | 1 | 0 | 0 | 0F |
| C483h |  | 1 | 0 | 0 | 0F |
| C487h |  | 0 | 0 | 2 | 0F |
| C48Dh |  | 0 | 0 | 1 | 08 |
| C497h |  | 0 | 0 | 1 | 08 |
| C4A1h |  | 0 | 0 | 1 | 08 |
| C4DDh |  | 0 | 0 | 10 | 08, 0A |
| C4E7h |  | 0 | 0 | 9 | 08, 0A |
| C4F1h |  | 0 | 0 | 3 | 08, 0A |
| C4FBh |  | 0 | 0 | 3 | 08, 0A |
| C50Fh |  | 0 | 0 | 2 | 08 |
| C523h |  | 0 | 0 | 1 | 08 |
| C52Dh |  | 0 | 0 | 2 | 08 |
| C555h | opération en cours sur le graphe : curseur libre, trace, article du menu MATH ou zoom (chapitre 30) | 37 | 22 | 0 | 00, 03, 04, 08 |
| C556h | curseur libre du graphe : ligne, puis colonne en C557h | 24 | 16 | 2 | 03, 04, 08, 0A |
| C557h | colonne du curseur du graphe (04:647Bh) | 1 | 3 | 0 | 04, 08 |
| C558h |  | 21 | 14 | 2 | 04, 05, 0A |
| C559h | numéro de l'équation en cours de tracé | 22 | 14 | 1 | 03, 04, 05, 0A |
| C55Ah |  | 2 | 2 | 0 | 04 |
| C55Bh |  | 0 | 1 | 1 | 00 |
| C55Ch |  | 0 | 1 | 0 | 00 |
| C55Dh | adresse de xMin du mode courant ; suivent celles de xMax, xScl, yMin, yMax et yScl jusqu'à C568h | 31 | 0 | 1 | 03, 04, 05, 08, 0A |
| C55Fh |  | 8 | 0 | 0 | 03, 04, 05, 08, 0A |
| C561h |  | 9 | 0 | 0 | 04, 08, 0A |
| C563h |  | 23 | 0 | 0 | 03, 04, 08, 0A |
| C565h |  | 7 | 0 | 0 | 04, 08, 0A |
| C567h |  | 6 | 0 | 0 | 04, 08, 0A |
| C569h |  | 1 | 1 | 0 | 04 |
| C56Bh | numéro du tracé statistique suivi par la trace, 0 pour une courbe (08:5EA9h) | 17 | 10 | 3 | 03, 04, 08 |
| C56Ch |  | 1 | 2 | 0 | 08 |
| C56Dh |  | 7 | 9 | 1 | 04, 08 |
| C56Fh | colonne du point en cours de tracé ou de trace | 40 | 42 | 0 | 03, 04, 05, 08, 0A |
| C570h |  | 1 | 1 | 0 | 04 |
| C571h |  | 1 | 2 | 0 | 0A |
| C572h | copie de xMin, origine du passage d'une abscisse à une colonne | 0 | 0 | 8 | 04 |
| C57Ch | décalage de la fenêtre en colonnes, 8 de plus ou de moins à chaque décalage de la trace (04:60B6h), 0 après un retracé | 0 | 0 | 5 | 04 |
| C586h |  | 0 | 1 | 0 | 04 |
| C588h | mémoire de zoom : zθMin à zθStep | 0 | 0 | 4 | 04 |
| C58Dh |  | 0 | 0 | 3 | 00, 08 |
| C5A6h | mémoire de zoom : ztPlot | 0 | 0 | 3 | 04 |
| C5B0h | mémoire de zoom : ztMin à ztStep | 0 | 0 | 2 | 04 |
| C5CEh | mémoire de zoom : zxMin à zyScl | 0 | 0 | 3 | 04 |
| C5D8h |  | 0 | 0 | 1 | 04 |
| C5E2h |  | 0 | 0 | 1 | 04 |
| C5ECh |  | 0 | 0 | 1 | 04 |
| C60Ah | mémoire de zoom : zxRes | 0 | 0 | 1 | 04 |
| C614h | partie entière de xRes | 3 | 1 | 3 | 04 |
| C615h |  | 0 | 0 | 3 | 02, 04 |
| C629h |  | 0 | 0 | 3 | 03, 04 |
| C633h |  | 0 | 0 | 3 | 03, 04 |
| C63Dh | Δx = (xMax - xMin) / 126 | 0 | 0 | 9 | 04, 0A |
| C63Eh |  | 1 | 0 | 0 | 04 |
| C647h | Δy = (yMax - yMin) / 62 | 0 | 0 | 5 | 04, 08, 0A |
| C648h |  | 1 | 0 | 0 | 04 |
| C651h | 1 / Δx arrondi | 0 | 0 | 2 | 04 |
| C65Bh | 1 / Δy arrondi | 0 | 0 | 1 | 04 |
| C665h |  | 0 | 1 | 0 | 04 |
| C667h | format du mode fonction | 1 | 2 | 0 | 04 |
| C668h | fenêtre du mode fonction, six nombres | 0 | 0 | 5 | 04, 08 |
| C6A4h |  | 0 | 0 | 17 | 03, 04, 05, 0C |
| C6A6h |  | 0 | 0 | 1 | 04 |
| C6ACh |  | 1 | 0 | 0 | 04 |
| C6AEh |  | 0 | 0 | 13 | 04, 05, 0C |
| C6B8h | xRes | 0 | 0 | 8 | 04, 08 |
| C6C2h |  | 0 | 1 | 0 | 04 |
| C6C4h | format du mode polaire | 1 | 2 | 0 | 04 |
| C6C5h | θMin | 0 | 0 | 13 | 04, 08 |
| C6E3h | fenêtre du mode polaire, six nombres | 0 | 0 | 1 | 04 |
| C71Fh |  | 0 | 1 | 0 | 04 |
| C721h | format du mode paramétrique | 1 | 2 | 0 | 04 |
| C722h | tMin (mode paramétrique) | 0 | 0 | 12 | 04, 08 |
| C740h | fenêtre du mode paramétrique, six nombres | 0 | 0 | 1 | 04 |
| C77Ch |  | 0 | 1 | 0 | 04 |
| C77Eh | format du mode des équations différentielles | 1 | 2 | 0 | 04 |
| C77Fh | difTol | 0 | 0 | 5 | 04, 05, 08 |
| C789h | tPlot | 0 | 0 | 6 | 03, 04, 08 |
| C793h | tMin (mode des équations différentielles) | 0 | 0 | 12 | 03, 04, 05, 06, 08 |
| C79Dh |  | 0 | 0 | 5 | 04, 05, 08 |
| C7A7h |  | 1 | 0 | 4 | 04, 05, 08 |
| C7B1h | fenêtre du mode des équations différentielles, six nombres | 0 | 0 | 3 | 04, 05 |
| C7CFh | yMin du mode des équations différentielles (05:4EA8h) | 0 | 0 | 1 | 05 |
| C7D9h | yMax du mode des équations différentielles (05:4CD2h) | 0 | 0 | 1 | 05 |
| C7EDh | axe horizontal du tracé sans champ (FldOff) et de EXPLR : 0 pour t, 1n pour Qn (00:19E8h) | 3 | 4 | 2 | 00, 03, 04, 06, 0A |
| C7EEh | axe vertical du tracé sans champ et de EXPLR (00:1A00h) | 2 | 3 | 1 | 00, 03 |
| C7EFh | solution de l'axe vertical du champ de pentes, 1n pour Qn | 5 | 2 | 2 | 00, 03, 04, 05, 06, 0A |
| C7F0h | solution de l'axe horizontal du champ de directions | 6 | 2 | 2 | 00, 03, 04, 05, 06, 0A |
| C7F1h | solution de l'axe vertical du champ de directions | 3 | 2 | 1 | 00, 04, 05, 06 |
| C7F2h | dTime | 0 | 0 | 5 | 04, 05, 06 |
| C7FCh | fldRes | 0 | 0 | 5 | 04, 05, 06 |
| C806h | EStep | 0 | 0 | 3 | 04, 05 |
| C810h | nombre d'équations du mode des équations différentielles | 33 | 4 | 0 | 04, 05 |
| C812h |  | 3 | 4 | 0 | 04, 08, 0C |
| C814h | adresse des données de la variable x pendant le tracé (04:7DFAh) | 4 | 4 | 0 | 03, 04, 08 |
| C815h |  | 4 | 4 | 0 | 03, 04, 08 |
| C818h |  | 1 | 2 | 0 | 04, 08 |
| C81Ah | adresse des données de la variable y pendant le tracé (04:7DFAh) | 8 | 5 | 0 | 03, 04, 05, 08 |
| C81Bh |  | 8 | 5 | 0 | 03, 04, 05, 08 |
| C81Eh |  | 5 | 3 | 0 | 04, 08 |
| C820h | adresse des données du paramètre du tracé : x, θ ou t (04:7DCEh) | 6 | 5 | 0 | 03, 04, 05, 08 |
| C821h |  | 9 | 5 | 0 | 03, 04, 05, 08 |
| C823h |  | 3 | 4 | 0 | 08 |
| C824h |  | 2 | 3 | 0 | 08 |
| C826h | fenêtre gardée pour ZPREV (six nombres, puis xRes) | 0 | 0 | 2 | 04 |
| C86Bh |  | 0 | 0 | 2 | 08, 0B |
| C86Ch |  | 0 | 0 | 3 | 03, 0B |
| C86Dh |  | 0 | 0 | 1 | 03 |
| C888h |  | 1 | 0 | 1 | 03, 0C |
| C889h |  | 0 | 0 | 1 | 03 |
| C88Ah |  | 0 | 0 | 1 | 03 |
| C8A5h |  | 1 | 0 | 0 | 0C |
| C8A6h |  | 0 | 0 | 1 | 03 |
| C8A7h |  | 0 | 0 | 1 | 03 |
| C8C2h |  | 1 | 0 | 0 | 0C |
| C8C3h |  | 2 | 0 | 1 | 0B |
| C8C4h |  | 0 | 0 | 1 | 0B |
| C8CDh |  | 0 | 0 | 1 | 0B |
| C8D6h |  | 0 | 0 | 3 | 04, 0B |
| C8E0h |  | 1 | 1 | 0 | 0B |
| C8E1h |  | 11 | 9 | 0 | 03, 0B |
| C8E3h | valeur gardée du paramètre du tracé (04:43BBh) | 0 | 0 | 1 | 04 |
| C8EDh |  | 0 | 0 | 5 | 0B |
| C8F7h |  | 0 | 0 | 3 | 0B |
| C903h |  | 0 | 0 | 3 | 04, 0B |
| C90Dh |  | 0 | 0 | 2 | 0B |
| C917h |  | 0 | 0 | 1 | 03 |
| C918h |  | 0 | 1 | 0 | 0B |
| C919h |  | 11 | 14 | 4 | 0B |
| C91Ah |  | 20 | 10 | 10 | 0B |
| C91Bh |  | 12 | 16 | 2 | 0B |
| C91Eh |  | 2 | 3 | 3 | 03, 0B |
| C920h |  | 0 | 0 | 10 | 0B |
| C92Ah |  | 0 | 0 | 1 | 0B |
| C951h |  | 0 | 0 | 1 | 0B |
| C952h |  | 0 | 0 | 1 | 0B |
| C95Bh |  | 0 | 0 | 1 | 0B |
| C95Ch |  | 0 | 0 | 12 | 0B |
| C98Dh |  | 0 | 0 | 1 | 0B |
| C98Eh |  | 0 | 0 | 1 | 0B |
| C997h |  | 0 | 0 | 1 | 0B |
| C998h |  | 0 | 0 | 10 | 0B |
| C9C9h |  | 0 | 0 | 2 | 0B |
| C9CAh |  | 0 | 0 | 1 | 0B |
| C9D3h |  | 0 | 0 | 2 | 0B |
| C9D4h |  | 2 | 5 | 5 | 0B |
| C9D5h |  | 0 | 1 | 0 | 0B |
| C9D7h |  | 0 | 1 | 0 | 0B |
| C9D8h |  | 0 | 1 | 0 | 0B |
| C9DAh |  | 2 | 1 | 0 | 03, 0B |
| C9DBh |  | 2 | 1 | 0 | 03, 0B |
| C9DEh |  | 4 | 12 | 2 | 02, 03, 0B |
| C9DFh | base des tranches de 10 octets lues par les routines 05:67EEh à 05:697Eh (solveur, équations différentielles) | 22 | 18 | 0 | 00, 02, 05, 06, 08 |
| C9E0h |  | 2 | 1 | 0 | 06 |
| C9E1h |  | 0 | 1 | 0 | 02 |
| C9E2h |  | 3 | 1 | 0 | 02, 03 |
| C9E4h |  | 1 | 1 | 0 | 02 |
| C9E6h |  | 8 | 6 | 0 | 02, 03, 0D |
| C9E8h |  | 0 | 0 | 3 | 02 |
| C9E9h |  | 5 | 3 | 0 | 04, 05 |
| C9EBh |  | 6 | 3 | 0 | 02, 05, 08 |
| C9ECh |  | 6 | 3 | 0 | 02, 05, 08 |
| C9EDh |  | 0 | 0 | 2 | 04, 0C |
| C9EEh | nom de l'inconnue du graphe du solveur, précédé de sa longueur (04:488Dh) | 1 | 1 | 3 | 04, 0C |
| C9F7h |  | 4 | 7 | 0 | 02, 03, 05, 08, 0A |
| C9F8h |  | 6 | 7 | 0 | 02, 03, 05, 08, 0A |
| C9FAh | `_plotSScreen` | 0 | 0 | 8 | 01, 04, 08 |
| C9FBh |  | 0 | 0 | 1 | 04 |
| CA09h |  | 0 | 0 | 1 | 04 |
| CDFAh |  | 0 | 0 | 5 | 0A |
| CE04h |  | 0 | 0 | 4 | 0A |
| CE0Eh |  | 1 | 0 | 7 | 03, 09, 0A |
| CE0Fh |  | 7 | 3 | 3 | 00, 03, 06, 09, 0A |
| CE10h |  | 1 | 0 | 1 | 09, 0A |
| CE18h |  | 2 | 3 | 0 | 03, 08 |
| CE19h |  | 5 | 3 | 0 | 03, 08, 09 |
| CE1Bh |  | 2 | 4 | 1 | 01, 03, 08 |
| CE1Ch |  | 3 | 4 | 0 | 03, 08, 09 |
| CE1Eh |  | 3 | 1 | 0 | 03, 08 |
| CE1Fh |  | 3 | 1 | 0 | 03, 08 |
| CE21h |  | 8 | 7 | 1 | 03, 04, 08, 0D |
| CE22h |  | 1 | 0 | 0 | 03 |
| CE23h |  | 10 | 5 | 0 | 03 |
| CE24h |  | 1 | 1 | 1 | 03 |
| CE25h |  | 5 | 9 | 0 | 00, 02, 03, 05, 0B |
| CE27h |  | 5 | 5 | 0 | 03, 07, 0D |
| CE28h |  | 1 | 1 | 0 | 02 |
| CE2Ah |  | 1 | 4 | 0 | 00, 03, 0A |
| CE2Ch |  | 0 | 0 | 4 | 00, 03, 0A |
| CEACh |  | 2 | 3 | 2 | 00, 03, 0A |
| CEADh |  | 0 | 1 | 1 | 00 |
| CEAEh |  | 2 | 3 | 1 | 03, 04, 08 |
| CEB0h |  | 0 | 3 | 2 | 04, 08 |
| CEB1h |  | 1 | 3 | 0 | 08 |
| CEB3h |  | 1 | 5 | 0 | 04 |
| CEB5h |  | 0 | 0 | 3 | 04 |
| CEBFh |  | 1 | 1 | 0 | 04 |
| CEC0h | compteur des motifs de hachure (0 à 3), FFh au début de chaque retracé | 2 | 3 | 2 | 04 |
| CEC1h |  | 1 | 1 | 0 | 04 |
| CEC2h |  | 1 | 1 | 0 | 04 |
| CEC3h |  | 1 | 1 | 0 | 04 |
| CEC4h |  | 7 | 5 | 0 | 04 |
| CEC5h |  | 0 | 2 | 1 | 04 |
| CEC6h | style de l'équation en cours de tracé (0 trait à 6 points) | 7 | 3 | 2 | 04, 08 |
| CEC7h |  | 2 | 1 | 0 | 08 |
| CEC8h |  | 2 | 1 | 0 | 08 |
| CEC9h |  | 2 | 1 | 0 | 08 |
| CECBh |  | 1 | 3 | 0 | 04 |
| CECDh |  | 1 | 1 | 0 | 04 |
| CECEh | EXPLR : axe horizontal du point choisi, sa coordonnée en CECFh (0A:6207h, 03:4E81h) | 9 | 5 | 3 | 03, 04, 08, 0A |
| CECFh |  | 0 | 0 | 1 | 03 |
| CED9h | EXPLR : axe vertical du point choisi, sa coordonnée en CEDAh (0A:6207h, 03:4E8Fh) | 3 | 3 | 4 | 03, 04, 0A |
| CEDAh |  | 0 | 0 | 1 | 03 |
| CEE4h |  | 3 | 3 | 0 | 04, 08, 0A |
| CEE5h |  | 3 | 2 | 0 | 04, 08, 0A |
| CEE7h |  | 3 | 3 | 0 | 04, 08, 0A |
| CEE8h |  | 3 | 2 | 0 | 04, 08, 0A |
| CEEAh |  | 2 | 3 | 0 | 04, 08, 0A |
| CEEBh |  | 2 | 2 | 0 | 04, 08, 0A |
| CEEDh |  | 2 | 2 | 0 | 04 |
| CEEFh | styles des équations du mode fonction, deux par octet | 0 | 0 | 6 | 04, 07, 08, 0A, 0C |
| CEF0h |  | 0 | 0 | 1 | 07 |
| CF21h | styles des équations du mode paramétrique, deux par octet | 0 | 0 | 6 | 04, 08, 0A, 0C |
| CF53h | styles des équations du mode polaire, deux par octet | 0 | 0 | 6 | 04, 08, 0A, 0C |
| CF85h |  | 0 | 0 | 6 | 04, 08, 0A, 0C |
| CF8Ah |  | 0 | 3 | 5 | 0B, 0C, 0D |
| CF8Bh |  | 0 | 0 | 3 | 00, 03 |
| CFA9h |  | 0 | 0 | 2 | 0B |
| CFABh | `_cmdShadow` | 0 | 0 | 3 | 01, 0A, 0B |
| CFC1h |  | 0 | 0 | 3 | 03, 0B |
| CFC9h |  | 0 | 0 | 1 | 0B |

## D000h à D2FFh : éditeurs, pointeurs de mémoire, table des variables

| Adresse | Nom ou note | Lue | Écrite | Adresse prise | Pages |
|---|---|---|---|---|---|
| D041h |  | 3 | 3 | 0 | 03, 0B |
| D042h |  | 3 | 2 | 0 | 03, 0B |
| D053h |  | 2 | 1 | 0 | 01, 03, 0A |
| D055h |  | 1 | 0 | 0 | 0A |
| D057h |  | 1 | 3 | 0 | 09, 0A |
| D059h |  | 9 | 1 | 9 | 01, 06, 07, 09, 0C |
| D05Ah |  | 18 | 1 | 0 | 01, 06, 07, 09, 0A, 0C |
| D05Bh |  | 1 | 0 | 0 | 07 |
| D05Ch |  | 14 | 2 | 12 | 00, 01, 03, 06, 07, 09, 0B, 0C, 0D |
| D05Dh |  | 31 | 2 | 0 | 00, 01, 03, 06, 07, 09, 0A, 0B, 0C |
| D05Fh |  | 11 | 1 | 5 | 01, 06, 07, 09, 0C |
| D060h |  | 19 | 1 | 0 | 01, 06, 07, 09, 0C |
| D062h |  | 6 | 1 | 5 | 01, 06, 07, 09, 0C |
| D063h |  | 20 | 1 | 0 | 01, 06, 07, 09, 0C |
| D065h |  | 59 | 41 | 16 | 06, 0B, 0C |
| D066h |  | 69 | 40 | 21 | 06, 0B, 0C |
| D067h |  | 19 | 10 | 0 | 0B |
| D069h |  | 52 | 27 | 0 | 06, 0B, 0D |
| D06Ah |  | 1 | 1 | 1 | 06 |
| D06Bh |  | 29 | 17 | 13 | 06, 0B, 0C |
| D06Ch |  | 34 | 14 | 13 | 06, 0B, 0C |
| D06Dh |  | 10 | 5 | 0 | 0B |
| D06Fh |  | 30 | 14 | 13 | 03, 0B, 0C |
| D070h |  | 1 | 1 | 0 | 0B |
| D072h |  | 1 | 1 | 0 | 0B |
| D074h |  | 7 | 4 | 0 | 0B |
| D075h |  | 3 | 4 | 0 | 03, 08, 0B, 0C, 0D |
| D076h | entrée de la table des variables du programme en cours d'édition | 6 | 8 | 0 | 00, 04, 06, 09, 0C, 0D |
| D078h |  | 2 | 5 | 0 | 08, 0C, 0D |
| D079h |  | 2 | 5 | 0 | 08, 0C, 0D |
| D07Bh |  | 15 | 16 | 15 | 0B |
| D07Ch |  | 7 | 8 | 12 | 0B |
| D07Fh |  | 10 | 2 | 4 | 03, 07, 0B |
| D080h |  | 6 | 3 | 2 | 03, 07, 0B |
| D081h |  | 4 | 2 | 2 | 0B |
| D082h |  | 1 | 1 | 0 | 01, 0B |
| D083h |  | 0 | 0 | 3 | 03, 07, 0B |
| D0B0h |  | 0 | 1 | 1 | 0F |
| D0B1h |  | 2 | 1 | 1 | 0F |
| D12Eh |  | 1 | 0 | 0 | 0B |
| D137h |  | 5 | 5 | 0 | 01, 0B, 0D |
| D139h |  | 2 | 5 | 0 | 01, 0B, 0D |
| D13Ah |  | 3 | 7 | 1 | 01, 0B, 0C, 0D |
| D13Bh |  | 4 | 2 | 0 | 01, 0B, 0D |
| D13Dh |  | 24 | 40 | 15 | 01, 03, 04, 06, 07, 09, 0A, 0B, 0C, 0D |
| D13Eh | nombre de lignes de texte libres : 8, ou 7 quand le menu occupe la dernière ligne ; les coordonnées du graphe s'écrivent sur la ligne 8 × D13Eh - 7 (04:4814h) | 48 | 11 | 28 | 00, 01, 03, 04, 06, 07, 09, 0A, 0B, 0C, 0D |
| D13Fh |  | 10 | 12 | 8 | 01, 06, 07, 0C |
| D140h |  | 16 | 11 | 0 | 01, 06, 07 |
| D142h |  | 6 | 8 | 0 | 01, 07, 0C |
| D144h |  | 2 | 2 | 0 | 01, 07 |
| D146h |  | 6 | 8 | 0 | 01, 07 |
| D148h |  | 2 | 5 | 1 | 03, 04, 07, 0A |
| D149h |  | 0 | 2 | 16 | 06, 07, 0B |
| D14Eh |  | 0 | 1 | 0 | 0B |
| D150h |  | 0 | 2 | 0 | 0B |
| D18Ah |  | 0 | 0 | 10 | 06, 07, 0B |
| D19Eh |  | 4 | 3 | 0 | 07 |
| D1A0h |  | 3 | 3 | 0 | 07 |
| D1A2h |  | 1 | 1 | 0 | 08 |
| D1A3h |  | 1 | 1 | 0 | 07 |
| D1A5h |  | 1 | 1 | 6 | 07, 08 |
| D1A6h |  | 1 | 1 | 0 | 08 |
| D1A8h |  | 23 | 5 | 0 | 02, 03, 04, 05, 08, 0B |
| D1AAh | élément de liste pris pour le tracé en cours | 14 | 22 | 0 | 03, 04, 05, 0B |
| D1ACh | nombre d'éléments des listes de l'équation tracée | 16 | 12 | 0 | 03, 04, 05 |
| D1AEh |  | 5 | 8 | 6 | 02, 04, 05, 0C |
| D1AFh |  | 16 | 17 | 6 | 04, 0B, 0C |
| D1B0h |  | 38 | 24 | 7 | 06, 0C |
| D1B1h |  | 0 | 0 | 2 | 06 |
| D1BAh |  | 0 | 0 | 2 | 06 |
| D1C3h |  | 0 | 8 | 2 | 01, 09 |
| D1C4h |  | 0 | 6 | 6 | 01, 09 |
| D1C5h |  | 0 | 0 | 2 | 01 |
| D1C6h |  | 0 | 0 | 1 | 01 |
| D1E3h |  | 0 | 0 | 2 | 01, 09 |
| D279h |  | 2 | 2 | 0 | 07 |
| D27Ah |  | 5 | 5 | 0 | 00, 07, 08, 09 |
| D27Bh |  | 2 | 3 | 0 | 00, 07, 08 |
| D27Dh |  | 2 | 6 | 7 | 02, 06, 08 |
| D27Eh |  | 2 | 4 | 0 | 02, 03, 08 |
| D280h |  | 3 | 3 | 0 | 02, 03, 08 |
| D282h |  | 0 | 3 | 0 | 03, 07 |
| D283h |  | 15 | 11 | 0 | 00, 02, 03, 04, 07, 08, 09, 0A, 0B, 0C |
| D286h |  | 3 | 2 | 0 | 03, 06, 08 |
| D288h |  | 2 | 2 | 1 | 00, 07, 08 |
| D289h |  | 2 | 2 | 0 | 00, 07, 08 |
| D28Bh | base de la première pile interne (profondeur sauvée par le filet d'erreur) | 4 | 2 | 0 | 00, 03, 07, 09 |
| D28Dh | sommet de la première pile interne | 46 | 26 | 0 | 00, 02, 03, 04, 05, 06, 07, 08, 09, 0B |
| D28Fh | base de la seconde pile interne | 3 | 1 | 0 | 00, 03, 07 |
| D290h |  | 1 | 0 | 0 | 00 |
| D291h | sommet de la seconde pile interne | 4 | 4 | 0 | 00, 03, 07 |
| D292h |  | 0 | 1 | 0 | 00 |
| D293h |  | 47 | 36 | 0 | 00, 01, 02, 03, 04, 05, 06, 07, 0B |
| D295h |  | 7 | 9 | 0 | 00, 03, 06, 09 |
| D297h |  | 0 | 1 | 1 | 00 |
| D298h | fin (adresse basse) de la table des variables, en page RAM 7 | 16 | 3 | 0 | 00, 03, 07, 08, 09, 0A, 0C |
| D29Ah |  | 2 | 1 | 3 | 00, 07 |
| D29Bh | début de recherche pour les variables temporaires (nom en $) | 12 | 3 | 0 | 00, 07, 09 |
| D29Dh |  | 1 | 3 | 4 | 00, 07, 08 |
| D29Eh |  | 2 | 3 | 0 | 00, 07, 08 |
| D2A0h |  | 2 | 3 | 0 | 00, 07, 08 |
| D2A1h |  | 2 | 3 | 0 | 00, 07, 08 |
| D2A3h |  | 0 | 0 | 6 | 0B |
| D2B8h |  | 52 | 5 | 0 | 01, 0B |
| D2B9h |  | 9 | 8 | 0 | 0B |
| D2BAh |  | 4 | 3 | 0 | 06 |
| D2BBh |  | 1 | 2 | 0 | 0B |
| D2BCh |  | 2 | 1 | 0 | 01 |
| D2BDh |  | 5 | 1 | 0 | 06 |
| D2BFh |  | 2 | 1 | 0 | 06 |
| D2C1h |  | 9 | 4 | 0 | 06 |
| D2C3h |  | 0 | 2 | 8 | 01, 0C |
| D2C5h |  | 0 | 2 | 0 | 0C |
| D2C7h |  | 0 | 2 | 0 | 0C |
| D2C9h |  | 0 | 2 | 0 | 0C |
| D2CBh |  | 0 | 0 | 2 | 01 |
| D2D3h |  | 2 | 2 | 0 | 07 |
| D2D4h |  | 0 | 1 | 0 | 07 |
| D2D5h |  | 0 | 0 | 2 | 09 |
| D2DFh |  | 1 | 1 | 0 | 00 |
| D2E0h |  | 0 | 0 | 2 | 00 |
| D2EBh | haut de la zone des applications installées (FA70h) | 1 | 1 | 0 | 00 |
| D2EDh |  | 2 | 1 | 1 | 00, 08, 0C |
| D2EEh |  | 2 | 1 | 1 | 00, 08, 0C |
| D2F0h |  | 2 | 1 | 0 | 08, 0C |
| D2F1h |  | 2 | 1 | 0 | 08, 0C |
| D2F3h |  | 1 | 1 | 0 | 08 |
| D2F4h |  | 1 | 1 | 0 | 08 |
| D2F6h |  | 1 | 1 | 0 | 08 |
| D2F7h |  | 1 | 1 | 0 | 08 |
| D2F9h |  | 1 | 0 | 0 | 0D |
| D2FAh |  | 1 | 0 | 0 | 0D |
| D2FBh |  | 1 | 0 | 0 | 0D |
| D2FDh | somme de contrôle de la routine utilisateur d'interruption | 1 | 1 | 0 | 00 |
| D2FEh | routine utilisateur appelée à chaque interruption | 0 | 0 | 1 | 00 |

## D300h à D747h : routines utilisateur et registres des programmes assembleur

| Adresse | Nom ou note | Lue | Écrite | Adresse prise | Pages |
|---|---|---|---|---|---|
| D325h |  | 0 | 0 | 1 | 00 |
| D34Dh |  | 0 | 0 | 1 | 00 |
| D375h |  | 0 | 0 | 1 | 00 |
| D39Dh |  | 0 | 0 | 1 | 00 |
| D3C5h |  | 0 | 0 | 1 | 00 |
| D3C6h |  | 1 | 1 | 0 | 00, 09 |
| D3C7h | routine utilisateur du port link (voir chapitre 17) | 0 | 0 | 1 | 09 |
| D3EEh |  | 0 | 0 | 1 | 09 |
| D416h |  | 0 | 0 | 1 | 09 |
| D43Eh |  | 0 | 0 | 1 | 09 |
| D466h |  | 0 | 0 | 1 | 09 |
| D48Eh |  | 0 | 0 | 1 | 09 |
| D48Fh |  | 1 | 1 | 0 | 00, 0D |
| D490h | routine utilisateur appelée au réveil (voir chapitre 17) | 0 | 0 | 1 | 0D |
| D4B7h |  | 0 | 0 | 1 | 0D |
| D4DFh |  | 0 | 0 | 1 | 0D |
| D507h |  | 0 | 0 | 1 | 0D |
| D52Fh |  | 0 | 0 | 1 | 0D |
| D557h |  | 0 | 0 | 1 | 0D |
| D558h |  | 1 | 1 | 0 | 00, 0D |
| D559h | routine utilisateur appelée à l'extinction (voir chapitre 17) | 0 | 0 | 1 | 0D |
| D580h |  | 0 | 0 | 1 | 0D |
| D5A8h |  | 0 | 0 | 1 | 0D |
| D5D0h |  | 0 | 0 | 1 | 0D |
| D5F8h |  | 0 | 0 | 1 | 0D |
| D620h |  | 0 | 0 | 1 | 0D |
| D621h | bas de la zone des applications installées, qui descend depuis FA70h | 4 | 2 | 0 | 00, 0D |
| D623h | numéro de la fonction demandée à un module assembleur (_asap_ind dans l'exemple de TI) | 1 | 3 | 1 | 00, 0D |
| D624h | `_asm_reg_af` | 1 | 2 | 0 | 0D |
| D626h | `_asm_reg_l` | 0 | 1 | 0 | 0D |
| D628h | `_asm_reg_bc` | 0 | 1 | 0 | 0D |
| D62Ah | `_asm_reg_de` | 0 | 1 | 0 | 0D |
| D62Ch |  | 0 | 0 | 1 | 01 |
| D638h |  | 0 | 1 | 0 | 01 |
| D64Ch |  | 0 | 0 | 1 | 01 |
| D66Ch | case de l'application 1 dans le menu MATH (12 octets) | 0 | 1 | 1 | 01, 0D |
| D678h | case de l'application 2 dans le menu MATH | 0 | 1 | 0 | 01 |
| D684h | case de l'application 3 dans le menu MATH | 0 | 1 | 0 | 01 |
| D6D7h |  | 0 | 0 | 1 | 09 |
| D6D8h | nom de l'application de l'emplacement 1 | 0 | 0 | 6 | 00, 09, 0D |
| D6D9h |  | 0 | 0 | 1 | 00 |
| D6E0h |  | 0 | 0 | 1 | 09 |
| D6E1h | nom de l'application de l'emplacement 2 | 0 | 0 | 5 | 09, 0D |
| D6E9h |  | 0 | 0 | 1 | 09 |
| D6EAh | nom de l'application de l'emplacement 3 | 0 | 0 | 4 | 09, 0D |
| D6FCh | nom du programme présent dans la zone d'exécution D748h | 1 | 0 | 6 | 0A, 0D |
| D6FDh |  | 1 | 3 | 3 | 06, 09, 0A, 0D |
| D6FEh |  | 1 | 0 | 0 | 0D |
| D700h |  | 1 | 0 | 0 | 0D |
| D702h |  | 1 | 0 | 0 | 0D |
| D704h |  | 1 | 0 | 1 | 0D |
| D706h |  | 1 | 0 | 0 | 07 |
| D708h |  | 1 | 0 | 0 | 07 |
| D70Ah |  | 1 | 0 | 0 | 07 |
| D70Dh |  | 0 | 0 | 1 | 0D |
| D70Eh |  | 1 | 0 | 0 | 07 |
| D70Fh |  | 1 | 0 | 0 | 07 |
| D710h |  | 1 | 0 | 2 | 07, 0D |
| D718h |  | 0 | 0 | 2 | 0D |
| D720h |  | 0 | 0 | 1 | 0D |
| D722h |  | 1 | 0 | 0 | 09 |
| D724h |  | 1 | 0 | 0 | 09 |
| D726h |  | 1 | 0 | 0 | 09 |

## D748h à FBFFh : programme assembleur en cours, puis pile

| Adresse | Nom ou note | Lue | Écrite | Adresse prise | Pages |
|---|---|---|---|---|---|
| D748h | `_asm_exec_ram` | 0 | 0 | 4 | 0A, 0D |
| F400h |  | 0 | 0 | 1 | 0A |
| F818h |  | 0 | 0 | 1 | 00 |
| F819h |  | 0 | 0 | 2 | 05 |
| FA70h |  | 0 | 0 | 1 | 00 |
| FBCEh |  | 0 | 0 | 1 | 00 |
| FBF3h |  | 0 | 0 | 2 | 02 |
| FBF4h |  | 0 | 0 | 1 | 03 |
| FBF5h |  | 0 | 0 | 1 | 0A |
| FBF8h |  | 0 | 0 | 1 | 0A |
| FBFBh |  | 0 | 0 | 1 | 04 |
| FBFCh |  | 0 | 0 | 1 | 02 |
| FBFDh |  | 0 | 0 | 3 | 04, 07 |
| FBFFh |  | 0 | 0 | 10 | 00, 01, 03, 04, 05, 08, 0A |

## FC00h à FFFFh : mémoire de l'écran

| Adresse | Nom ou note | Lue | Écrite | Adresse prise | Pages |
|---|---|---|---|---|---|
| FC00h | mémoire de l'écran, 1024 octets jusqu'à FFFFh | 0 | 0 | 24 | 00, 01, 02, 04, 07, 08, 09, 0A, 0F |
| FC01h |  | 0 | 0 | 8 | 00, 01, 03, 06, 08, 0F |
| FC02h |  | 0 | 0 | 5 | 02, 0A |
| FC03h |  | 0 | 0 | 3 | 0A |
| FC04h |  | 0 | 0 | 2 | 02 |
| FC08h |  | 0 | 0 | 1 | 0A |
| FC0Ch |  | 0 | 0 | 1 | 00 |
| FC0Dh |  | 0 | 0 | 1 | 0A |
| FC0Eh |  | 0 | 0 | 2 | 02, 0A |
| FC0Fh |  | 0 | 0 | 6 | 00, 01, 03, 04 |
| FC10h |  | 0 | 0 | 1 | 0A |
| FC63h |  | 0 | 0 | 1 | 05 |
| FC90h |  | 0 | 0 | 1 | 0B |
| FCF0h |  | 0 | 0 | 1 | 0B |
| FD3Dh |  | 0 | 0 | 1 | 03 |
| FDAFh |  | 0 | 0 | 1 | 0B |
| FE0Fh |  | 0 | 0 | 1 | 0B |
| FE6Fh |  | 0 | 0 | 1 | 0B |
| FE9Fh |  | 0 | 0 | 1 | 00 |
| FECFh |  | 0 | 0 | 1 | 0B |
| FF00h |  | 0 | 0 | 2 | 01 |
| FF01h |  | 0 | 0 | 5 | 01, 09 |
| FF0Ah |  | 0 | 0 | 1 | 01 |
| FF4Ch |  | 0 | 0 | 2 | 08 |
| FF60h |  | 0 | 0 | 1 | 05 |
| FF80h |  | 0 | 0 | 4 | 01, 0B |
| FF9Ch |  | 0 | 0 | 3 | 00, 09 |
| FFAFh |  | 0 | 0 | 1 | 01 |
| FFCEh |  | 0 | 0 | 1 | 04 |
| FFCFh |  | 0 | 0 | 1 | 07 |
| FFD8h |  | 0 | 0 | 1 | 08 |
| FFDFh |  | 0 | 0 | 2 | 00, 01 |
| FFE2h |  | 0 | 0 | 5 | 04, 08 |
| FFE4h |  | 0 | 0 | 2 | 08 |
| FFE5h |  | 0 | 0 | 2 | 08 |
| FFE7h |  | 0 | 0 | 1 | 07 |
| FFE9h |  | 0 | 0 | 1 | 0A |
| FFEBh |  | 0 | 0 | 3 | 01, 04, 07 |
| FFECh |  | 0 | 0 | 2 | 00, 04 |
| FFEEh |  | 0 | 0 | 1 | 0A |
| FFF0h |  | 0 | 0 | 1 | 01 |
| FFF4h |  | 0 | 0 | 2 | 04, 0A |
| FFF5h |  | 0 | 0 | 2 | 03, 08 |
| FFF6h |  | 0 | 0 | 18 | 00, 03, 04, 05, 07, 08, 0A, 0B |
| FFF7h |  | 0 | 0 | 2 | 07, 0C |
| FFF8h |  | 0 | 0 | 1 | 01 |
| FFFAh |  | 0 | 0 | 1 | 0A |
| FFFCh |  | 0 | 0 | 8 | 01, 08, 09 |
| FFFDh |  | 0 | 0 | 3 | 06, 08 |
| FFFEh |  | 0 | 0 | 2 | 0B |
| FFFFh |  | 0 | 0 | 21 | 00, 04, 07, 09, 0B, 0F |

---
[Sommaire](README.md) | [Précédent](21_carte_de_la_rom.md) | [Suivant](23_drapeaux_systeme.md)
