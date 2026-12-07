# Routines de la page 09h

[Sommaire](../README.md) | [Index](../18_index_des_routines.md)

Port link (émission, réception, liaison silencieuse) et messages d'erreur.

220 routines. Une routine commence à toute adresse visée par un appel, un relais, une entrée système ou une table. Colonnes : taille en octets, nombre d'appelants, puis ce que la routine touche directement (ports, cases de RAM nommées, autres pages).

| Adresse | Nom | Taille | Appelants | Entrée système | Touche | Note |
|---|---|---|---|---|---|---|
| 4000h |  | 2 | 2 |  |  | envoie l'en-tête d'une variable : paquet 06h de 12 octets (taille, type, longueur du nom, nom) |
| 4002h |  | 18 | 1 |  |  | fonction 00h de la page 09h ; envoie l'en-tête d'une variable : DE = taille, nom copié depuis OP1 en C348h, commande dans A |
| 4014h |  | 2 | 3 |  |  |  |
| 4016h |  | 8 | 2 |  |  | fonction 01h de la page 09h ; envoie un paquet dont les données sont rangées à partir de C346h |
| 401Eh |  | 3 | 6 |  |  | envoie un refus 36h d'un octet : la raison passée dans A |
| 4021h |  | 10 | 0 |  |  | fonction 02h de la page 09h ; envoie un refus 36h, raison dans A, longueur fixée par l'appelant |
| 402Bh |  | 9 | 2 |  |  | fonction 03h de la page 09h : envoie l'écran par le link ; envoie un accusé de réception puis les 1024 octets de l'écran ; accusé de réception, puis les 1 024 octets de l'écran (commande 15h) |
| 4034h |  | 2 | 1 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4036h |  | 2 | 6 |  |  | fonction 04h de la page 09h ; envoie un paquet de données (commande 15h) : DE = longueur, HL = adresse |
| 4038h |  | 21 | 1 |  |  | fonction 05h de la page 09h ; envoie un paquet : A = commande, HL = données, DE = longueur ; envoie un paquet : appareil, commande A, longueur DE, données à partir de HL avec somme de contrôle en C341h, puis la somme |
| 404Dh |  | 73 | 0 |  |  | fonction 06h de la page 09h : envoie C33Fh octets lus à l'adresse absolue A:HL, puis leur somme de contrôle (C341h), et attend l'accusé |
| 4096h |  | 25 | 0 |  |  | fonction 07h de la page 09h ; lit l'en-tête de la réponse ; erreur de liaison si ce n'est pas un accusé de réception 56h |
| 40AFh |  | 4 | 2 |  |  | envoie une fin de transmission 92h et attend l'accusé |
| 40B3h |  | 2 | 3 |  |  | envoie un accord 09h et attend l'accusé |
| 40B5h |  | 15 | 1 |  |  | fonction 08h de la page 09h ; envoie un paquet sans données (commande H) et attend l'accusé |
| 40C4h |  | 47 | 3 |  | port 7 | fonction 09h de la page 09h ; attend que les deux fils du link soient au repos, 250 essais au plus |
| 40F3h |  | 1 | 5 |  |  | fonction 0Ah de la page 09h ; envoie sur le link l'octet A, bit par bit |
| 40F4h |  | 65 | 1 |  | port 7 | fonction 0Bh de la page 09h ; envoie sur le link l'octet C, bit par bit |
| 4135h |  | 9 | 6 |  |  | fonction 0Ch de la page 09h ; reçoit les données du paquet en cours dans le tampon C346h, avec la somme de contrôle |
| 413Eh |  | 32 | 6 |  |  | fonction 0Dh de la page 09h ; reçoit un paquet de données directement dans la variable (adresse absolue), après contrôle de la commande 15h et de la longueur |
| 415Eh |  | 7 | 3 |  |  |  |
| 4165h |  | 74 | 1 |  | `_ABS_DEST_ADDR` |  |
| 41AFh |  | 39 | 0 |  |  | fonction 0Eh de la page 09h : reçoit la somme de contrôle et la compare à C341h : accusé si elle est juste, sinon refus 5Ah puis erreur |
| 41D6h |  | 14 | 10 |  |  | envoie un accusé de réception |
| 41E4h |  | 9 | 2 |  |  | copie 9 octets de C352h vers C33Dh |
| 41EDh |  | 8 | 3 |  |  | copie 9 octets de C33Dh vers C352h |
| 41F5h |  | 3 | 3 |  |  | fonction 10h de la page 09h ; reçoit l'en-tête d'un paquet : octet d'appareil en C33Dh, commande en C33Eh, longueur en C33Fh |
| 41F8h |  | 40 | 2 |  |  | fonction 11h de la page 09h ; reçoit un en-tête de paquet : appareil en C33Dh, commande en C33Eh, longueur en C33Fh |
| 4220h |  | 21 | 0 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4235h |  | 7 | 1 |  |  | fonction 12h de la page 09h ; attend une activité sur la liaison, puis reçoit un octet |
| 423Ch |  | 17 | 1 |  | port 7 | fonction 13h de la page 09h ; attend qu'un fil du link quitte le repos, en dormant (HALT) entre deux lectures du port 7 |
| 424Dh |  | 8 | 1 |  |  | fonction 14h de la page 09h ; reçoit un octet en montrant l'indicateur d'activité |
| 4255h |  | 280 | 7 |  | port 7, `_OP3`, `_OP3EXPL` | fonction 15h de la page 09h ; reçoit un octet sur le link ; l'erreur 37 « LINK » est levée si rien n'arrive |
| 43E0h |  | 121 | 2 |  | `_OP3`, `_OP1` | fonction 16h de la page 09h ; trie l'en-tête reçu selon le type : variable (4425h), réglages de fenêtre 17h à 1Ah, mémoire de zoom 1Bh (43FDh), au-delà erreur de liaison |
| 4459h |  | 67 | 0 |  | `_OP3` | fonction 17h de la page 09h ; réception : remplace une variable existante (l'ancienne est supprimée) |
| 449Ch |  | 476 | 0 |  | `_OP1M`, `_OP1EXPM`, `_OP3`, `_curRow`, `_OP1EXPL`, `_OP3EXPL` | fonction 18h de la page 09h : réception : place, puis création ; une équation xt ou yt absente fait d'abord créer sa compagne vide |
| 4678h |  | 122 | 0 |  | `_curRow`, `_OP3`, `_OP3EXPL` | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 46F2h |  | 293 | 1 |  | `_OP1`, `_OP1EXPM`, `_OP3` | fonction 19h de la page 09h : écrit Done une ligne plus bas, à partir de la colonne 17 (07:4889h), puis remonte le curseur de deux lignes |
| 4817h |  | 45 | 1 |  |  |  |
| 4844h |  | 6 | 14 |  |  | reprise après une erreur, filet posé en 09:4817 |
| 484Ah |  | 11 | 0 |  |  | reprise après une erreur, filets posés en 09:520D, 09:5282 |
| 4855h |  | 116 | 1 |  | port 7 |  |
| 4A54h |  | 34 | 0 |  |  | reprise après une erreur, filet posé en 09:488E |
| 4A76h |  | 7 | 1 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4A7Dh |  | 11 | 1 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4A88h |  | 54 | 4 |  |  |  |
| 4ABEh |  | 7 | 1 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4AC5h |  | 81 | 1 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4B16h |  | 39 | 2 |  |  | installe le contexte 09:4D5Dh : écran LINK (touche kLinkIO) |
| 4B3Dh |  | 19 | 0 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4B50h |  | 12 | 6 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4B5Ch |  | 205 | 3 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4C29h |  | 136 | 1 |  | `_OP1M` |  |
| 4CB1h |  | 9 | 0 |  | `_OP3` | reprise après une erreur, filet posé en 09:4CCD |
| 4CBAh |  | 157 | 1 |  | `_OP3`, `_OP2`, `_OP1` |  |
| 4D57h |  | 6 | 4 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4D6Ah |  | 35 | 0 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4D8Dh |  | 1 | 0 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4E18h |  | 1 | 2 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4E19h |  | 13 | 1 |  | `_curRow` | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4E26h |  | 6 | 1 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4E2Ch |  | 11 | 4 |  | `_curRow` |  |
| 4E37h |  | 55 | 2 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4E6Eh |  | 60 | 2 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4EAAh |  | 12 | 2 |  | `_curCol` | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4EB6h |  | 28 | 1 |  | `_curCol` | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4ED2h |  | 13 | 2 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4EDFh |  | 26 | 5 |  | `_curCol` | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4EF9h |  | 22 | 0 |  | `_curCol` | fonction 21h de la page 09h : écrit à la colonne A le nom du type rangé en C1EEh (PRGM pour 12h), colonne de droite des listes d'envoi |
| 4F0Fh |  | 3 | 3 |  |  |  |
| 4F12h |  | 25 | 1 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4F2Bh |  | 49 | 1 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4F5Ch |  | 35 | 1 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4F7Fh |  | 9 | 2 |  |  | copie 10 octets de OP4 vers C1EEh |
| 4F88h |  | 5 | 11 |  |  | copie 10 octets de C1EEh vers OP1 |
| 4F8Dh |  | 17 | 3 |  |  | copie 10 octets de C1EEh vers OP4 |
| 4F9Eh |  | 5 | 8 |  |  | copie 10 octets de OP1 vers C1EEh |
| 4FA3h |  | 9 | 3 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4FACh |  | 5 | 4 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4FB1h |  | 56 | 1 |  | `_OP1EXPM` | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4FE9h |  | 15 | 1 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 4FF8h |  | 65 | 1 |  | `_OP1`, `_OP1EXPM` | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 5039h |  | 17 | 1 |  | `_curCol` | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 5090h |  | 7 | 4 |  |  |  |
| 5097h |  | 7 | 1 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 509Eh |  | 44 | 4 |  |  |  |
| 50CAh |  | 25 | 0 |  |  | reprise après une erreur, filets posés en 09:440E, 09:4500 |
| 50E3h |  | 11 | 0 |  |  | reprise après une erreur, filet posé en 09:4744 |
| 50EEh |  | 37 | 0 |  |  | reprise après une erreur, filets posés en 09:4560, 09:4BBD, 09:4370, 09:47F3, 09:4605, 09:42C9 |
| 5146h |  | 8 | 2 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 514Eh |  | 8 | 1 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 5156h |  | 20 | 4 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 516Ah |  | 8 | 1 |  |  | fonction 1Eh de la page 09h ; comme 5172h, sans les préparatifs de 4235h |
| 5172h |  | 13 | 7 |  |  | fonction 1Dh de la page 09h ; attend une activité, reçoit l'en-tête d'un paquet et rend la commande dans A |
| 517Fh |  | 20 | 2 |  |  |  |
| 5193h |  | 28 | 2 |  |  |  |
| 51AFh |  | 33 | 1 |  | port 7 |  |
| 51D0h |  | 14 | 2 |  |  | partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) |
| 51DEh |  | 1 | 0 |  |  | reprise après une erreur, filet posé en 09:51D0 |
| 51DFh |  | 15 | 1 |  | `_OP1EXPL` |  |
| 51EEh |  | 9 | 2 |  | `_OP1EXPL` | échange x et y dans la première lettre du nom (OP1) : xt et yt |
| 51F7h |  | 5 | 1 |  |  |  |
| 51FCh |  | 73 | 1 |  |  |  |
| 5245h |  | 53 | 0 |  | `_OP2EXT` |  |
| 527Ah |  | 34 | 1 |  |  |  |
| 529Ch |  | 6 | 1 |  | `_OP1` |  |
| 52A2h |  | 78 | 2 |  | `_OP1` | fonction 1Ch de la page 09h ; cherche la variable nommée dans OP1 ; si elle manque, refus 36h de raison 01h |
| 52F0h |  | 10 | 3 |  |  | choisit l'identifiant de machine, 86h ou 85h ; octet d'appareil à envoyer : 86h, ou 85h si le bit 6 de (IY+21) est mis |
| 52FAh |  | 24 | 2 |  |  | fonction 20h de la page 09h ; fin d'une session de liaison : écran effacé si besoin, sortie de l'écran courant |
| 5312h |  | 47 | 0 |  |  | fonction 1Fh de la page 09h ; liste des variables (demande A2h de type 15h) : envoie d'abord la mémoire libre, 3 octets dans un paquet de données |
| 5341h |  | 31 | 0 |  |  |  |
| 5360h |  | 76 | 1 |  | `_curRow` |  |
| 53ACh |  | 4 | 4 |  | `_curRow` |  |
| 53B0h |  | 25 | 1 |  | `_curRow` |  |
| 53C9h |  | 23 | 1 |  |  |  |
| 5418h |  | 7 | 1 |  |  | appel d'une fonction numérotée de la page 09h (entrée système 571Ch) |
| 5467h |  | 65 | 1 |  |  | installe le contexte 09:54A8h : liste des variables (VARS, CATALOG, MEM DELET) |
| 54B5h |  | 153 | 0 |  |  | partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) |
| 554Eh |  | 110 | 0 |  |  | partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) |
| 55BCh |  | 408 | 3 |  | `_curRow` | partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) |
| 5754h |  | 21 | 0 |  |  | partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) |
| 5769h |  | 1 | 0 |  |  | partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) |
| 576Ah |  | 48 | 0 |  | `_curRow` | partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) |
| 579Ah |  | 22 | 1 |  | `_OP1M` |  |
| 57B0h |  | 53 | 1 |  | `_OP1EXPL`, `_OP1M` | partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) |
| 57E5h |  | 25 | 2 |  |  | partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) |
| 57FEh |  | 93 | 1 |  |  | fonction 23h de la page 09h ; le programme d'une application a disparu : zone vidée, applications restantes réinstallées |
| 585Bh |  | 24 | 3 |  | `_OP2` | appelle pour un emplacement la routine désignée par le dernier mot du second descripteur (D722h + 2 × emplacement) |
| 5873h |  | 28 | 3 |  | `_OP1EXPM` |  |
| 588Fh |  | 1 | 0 |  |  | reprise après une erreur, filets posés en 09:587B, 09:5863 |
| 5890h |  | 7 | 4 |  |  |  |
| 5897h |  | 10 | 2 |  |  |  |
| 58A1h |  | 95 | 3 |  | `_curCol`, `_curRow` | partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) |
| 592Ah |  | 6 | 1 |  |  | partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) |
| 5930h |  | 3 | 3 |  |  | partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) |
| 5933h |  | 28 | 2 |  |  | partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) |
| 594Fh |  | 9 | 7 |  |  | copie 10 octets de C1EEh vers OP1 |
| 5958h |  | 9 | 3 |  |  | copie 9 octets de C1EFh vers OP4+1 |
| 5961h |  | 9 | 1 |  |  | copie 9 octets de OP4+1 vers C1EFh |
| 596Ah |  | 104 | 4 |  | `_OP1`, `_OP1EXPM` | partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) |
| 59D2h |  | 5 | 10 |  |  | partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) |
| 59D7h |  | 3 | 2 |  |  | partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) |
| 59DAh |  | 22 | 1 |  |  | partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) |
| 59F0h |  | 111 | 3 |  | `_OP1`, `_OP1EXPL`, `_OP5` | partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) |
| 5A5Fh |  | 6 | 1 |  |  | partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) |
| 5A65h |  | 12 | 3 |  |  | partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) |
| 5A71h |  | 7 | 1 |  |  | partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) |
| 5A78h |  | 10 | 2 |  | `_curCol` | partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) |
| 5A82h |  | 10 | 4 |  | `_curCol` | partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) |
| 5A8Ch |  | 11 | 1 |  |  | partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) |
| 5CD0h |  | 61 | 5 |  | `_OP1`, `_OP1EXPM` | fonction 1Ah de la page 09h : variable suivante dans l'ordre de XMIT : par familles de types, puis par ordre alphabétique ; retenue à la fin |
| 5D0Dh |  | 50 | 4 |  | `_OP1`, `_OP1EXPM` | fonction 1Bh de la page 09h : variable précédente dans l'ordre de XMIT ; retenue au début |
| 5D3Fh |  | 73 | 1 |  |  | famille qui suit A dans l'ordre de XMIT ; retenue après les chaînes |
| 5D88h |  | 73 | 1 |  |  | famille qui précède A dans l'ordre de XMIT ; retenue avant les programmes |
| 5DD1h |  | 33 | 3 |  |  | recule le curseur d'un caractère dans le tampon |
| 5DF2h |  | 21 | 5 |  |  | avance le curseur d'un caractère dans le tampon |
| 5E07h |  | 5 | 4 |  |  | insère le caractère A au curseur du tampon d'édition ; Z s'il n'y a plus de place |
| 5E0Ch |  | 14 | 2 |  |  |  |
| 5E1Ah |  | 42 | 1 |  |  |  |
| 5E44h |  | 39 | 1 |  |  |  |
| 5E6Bh |  | 7 | 1 |  |  |  |
| 5E72h |  | 22 | 2 |  |  | remplace par A le caractère qui suit le curseur |
| 5E88h |  | 20 | 4 |  |  | efface le caractère qui suit le curseur (D05Fh avance) |
| 5E9Ch |  | 19 | 7 |  |  | lit le caractère qui suit le curseur ; Z en fin de texte |
| 5EAFh |  | 39 | 3 |  |  | porte le curseur à la fin du tampon |
| 5ED6h |  | 1 | 2 |  |  | ouvre l'édition de la variable nommée dans OP1, curseur après son texte |
| 5ED7h |  | 9 | 2 |  |  |  |
| 5EE0h |  | 55 | 3 |  |  | ramène le curseur au début du tampon |
| 5F17h |  | 9 | 2 |  |  | Z si le trou du tampon est plein |
| 5F20h |  | 9 | 1 |  |  |  |
| 5F29h |  | 4 | 2 |  |  | Z si le tampon d'édition est vide |
| 5F2Dh |  | 5 | 5 |  |  | Z si le curseur est au début du tampon |
| 5F32h |  | 12 | 4 |  |  | Z si le curseur est à la fin du tampon |
| 5F3Eh |  | 15 | 3 |  |  | vide le tampon d'édition |
| 5F4Dh |  | 25 | 1 |  |  | touche début de ligne : recule jusqu'après le D6h précédent |
| 5F66h |  | 16 | 1 |  |  | touche fin de ligne : avance jusqu'au D6h suivant |
| 5F76h |  | 28 | 4 |  |  | touche gauche : recule d'un caractère dans le tampon et à l'écran |
| 5F92h |  | 17 | 4 |  |  | touche droite : avance d'un caractère dans le tampon et à l'écran |
| 5FA3h |  | 55 | 2 |  | `_curRow`, `_curCol` | touche haut : recule jusqu'à la même colonne de la ligne d'écran précédente |
| 5FDAh |  | 42 | 2 |  | `_curRow`, `_curCol` | touche bas : avance jusqu'à la même colonne de la ligne d'écran suivante |
| 6004h |  | 25 | 1 |  |  |  |
| 601Dh |  | 21 | 1 |  |  | insère au curseur une chaîne terminée par 0, en l'affichant |
| 6032h |  | 119 | 2 |  |  | NZ si le caractère avant le curseur termine un nom ou un nombre et que le texte inséré demande un espace |
| 60A9h |  | 42 | 1 |  |  | insère un espace avant un mot qui suivrait un nom ou un nombre |
| 60D3h |  | 22 | 2 |  |  | frappe le caractère A : insertion (avec les caractères en attente) ou remplacement, puis affichage |
| 60E9h |  | 41 | 1 |  |  |  |
| 6112h |  | 78 | 1 |  | `_curRow`, `_curCol` |  |
| 6160h |  | 58 | 2 |  | `_curRow` | réécrit à l'écran le texte qui suit le curseur, puis efface la fin de la zone de texte |
| 619Ah |  | 55 | 1 |  | `_curCol` |  |
| 61D1h |  | 9 | 3 |  |  | recule jusqu'au début du tampon en reculant à l'écran |
| 61DAh |  | 9 | 1 |  |  | avance jusqu'à la fin du tampon en affichant le texte |
| 61E3h |  | 50 | 1 |  |  | ouvre la ligne de saisie ! de l'écran de calcul et remet le curseur à la position D057h |
| 6215h |  | 13 | 1 |  |  |  |
| 6222h |  | 17 | 2 |  |  | prépare l'édition d'une variable : mémoire libre prêtée, début du tampon en D059h |
| 6233h |  | 7 | 1 |  |  | range A et HL, trois octets, en D059h |
| 623Ah |  | 60 | 2 |  |  | fixe la fin du trou et du texte d'une édition qui s'ouvre |
| 6276h |  | 1 | 1 |  |  | ouvre l'édition de la variable nommée dans OP1, ligne vide |
| 6277h |  | 3 | 1 |  |  |  |
| 627Ah |  | 12 | 2 |  |  |  |
| 6286h |  | 3 | 1 |  |  |  |
| 6289h |  | 7 | 1 |  |  | range A et HL, trois octets, en D062h |
| 6291h |  | 56 | 1 |  |  | ouvre un programme dans l'éditeur : texte gardé (00h retiré) ou jetons reconvertis en texte ; type 15h pendant l'édition |
| 62C9h |  | 6 | 0 |  |  | reprise après une erreur, filet posé en 09:62AD |
| 62CFh |  | 38 | 2 |  |  | ferme l'édition : la variable reprend la taille de son texte |
| 62F5h |  | 9 | 2 |  |  | touche INS : bascule le mode insertion (bit 4 de (IY+5)) |
| 62FEh |  | 7 | 9 |  |  | rend dans A et HL les trois octets rangés en D05Fh |
| 6305h |  | 7 | 7 |  |  | rend dans A et HL les trois octets rangés en D059h |
| 630Ch |  | 7 | 5 |  |  | rend dans A et HL les trois octets rangés en D062h |
| 6313h |  | 7 | 9 |  |  | rend dans A et HL les trois octets rangés en D05Ch |
| 631Ah |  | 71 | 1 |  |  | installe le contexte 09:638Dh : message d'erreur (GOTO, QUIT) |
| 6361h |  | 44 | 0 |  |  | partie de l'écran message d'erreur (GOTO, QUIT) (contexte 09:638Dh) |
| 639Ah |  | 143 | 0 |  |  | partie de l'écran message d'erreur (GOTO, QUIT) (contexte 09:638Dh) |
| 6429h |  | 110 | 1 |  | `_OP1EXPL` | partie de l'écran message d'erreur (GOTO, QUIT) (contexte 09:638Dh) |
| 6497h |  | 31 | 1 |  |  |  |
| 64B6h |  | 8 | 1 |  |  |  |
| 64BEh |  | 81 | 2 |  | `_curRow` | fonction 22h de la page 09h ; affiche l'écran d'erreur : efface l'écran, écrit le titre, puis le numéro et le message |
| 650Fh |  | 1 | 0 |  |  |  |
| 6510h |  | 9 | 2 |  |  | affiche le numéro de l'erreur en décimal |
| 6519h |  | 6 | 1 |  |  |  |
| 651Fh |  | 69 | 1 |  |  | partie de l'écran message d'erreur (GOTO, QUIT) (contexte 09:638Dh) |
