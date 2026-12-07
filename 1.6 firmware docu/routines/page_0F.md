# Routines de la page 0Fh

[Sommaire](../README.md) | [Index](../18_index_des_routines.md)

Chargeur flash du prototype, avec sa propre copie des caractères.

34 routines. Une routine commence à toute adresse visée par un appel, un relais, une entrée système ou une table. Colonnes : taille en octets, nombre d'appelants, puis ce que la routine touche directement (ports, cases de RAM nommées, autres pages).

| Adresse | Nom | Taille | Appelants | Entrée système | Touche | Note |
|---|---|---|---|---|---|---|
| 4000h |  | 183 | 0 |  | port 6, `_textShadow` | chargeur flash : attente, en-tête, CTS, données, écriture, fin |
| 40B7h |  | 109 | 1 |  |  | envoie le refus 36h avec la raison A |
| 4124h |  | 18 | 2 |  |  | pause de 65 535 tours |
| 4136h |  | 2 | 1 |  |  | envoie CTS (85 09) et attend l'accusé |
| 4138h |  | 10 | 1 |  |  |  |
| 4142h |  | 13 | 1 |  |  | envoie un octet de données en l'ajoutant à la somme |
| 414Fh |  | 47 | 3 |  | port 7 | envoie l'en-tête C472h à C475h, après 250 tours et un test des fils au repos |
| 417Eh |  | 66 | 5 |  | port 7 | envoie l'octet A, bit de poids faible d'abord |
| 41C0h |  | 37 | 1 |  |  | reçoit les 10 octets de l'en-tête en C47Bh |
| 41EBh |  | 76 | 1 |  |  | reçoit C474h octets et leur somme ; ERR (5Ah) si elle est fausse, sinon accusé |
| 4237h |  | 12 | 2 |  |  | envoie l'accusé (85 56) avec la longueur du dernier paquet |
| 4243h |  | 9 | 1 |  |  | remet l'en-tête gardé en C487h |
| 424Ch |  | 8 | 2 |  |  | garde l'en-tête C472h en C487h |
| 4254h |  | 3 | 2 |  |  | reçoit un en-tête : identifiant 85h, 05h, 15h ou 09h, commande, longueur |
| 4257h |  | 38 | 1 |  |  |  |
| 427Dh |  | 38 | 1 |  | port 7 | attend le premier bit d'un paquet, environ une minute et demie |
| 42A3h |  | 117 | 7 |  | port 7 | reçoit un octet, bit de poids faible d'abord |
| 4318h |  | 10 | 3 |  |  | attend et lit un en-tête ; commande dans A |
| 4340h |  | 9 | 3 |  |  | écrit un message en tête de ligne 0 |
| 4349h |  | 7 | 1 |  |  | écrit une chaîne terminée par un octet nul ; avec HL = C087h |
| 4350h |  | 2 | 1 |  |  | place d'un test de touche : XOR A, RET |
| 4352h |  | 26 | 2 |  |  | copie un message de 11 octets en C087h |
| 436Ch |  | 25 | 1 |  |  | copie en C087h la routine d'écriture et l'exécute |
| 4385h |  | 2 | 1 |  |  |  |
| 43D8h |  | 180 | 2 |  |  | dessine un caractère de 6 points de large |
| 448Ch |  | 19 | 4 |  |  | fond une ligne du caractère avec l'écran, inverse si demandé |
| 449Fh |  | 40 | 3 |  |  | écrit un caractère ; D6h passe à la ligne |
| 44C7h |  | 25 | 1 |  |  | écrit une chaîne terminée par un octet nul |
| 44E0h |  | 67 | 3 |  |  | passe à la ligne, avec défilement en bas de la fenêtre |
| 4523h |  | 15 | 1 |  |  |  |
| 4532h |  | 14 | 1 |  |  | met à zéro l'écran FC00h à FFFFh |
| 4540h |  | 66 | 2 |  |  | complète la ligne par des espaces |
| 4583h |  | 14 | 1 |  |  | adresse du caractère A dans la police : DE + 7 × A |
| 45A5h |  | 22 | 3 |  |  | vide l'écran et limite le texte aux lignes 1 à 5 |
