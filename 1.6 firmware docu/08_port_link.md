# 8. Port link : du fil au paquet

[Sommaire](README.md) | [Précédent](07_ecran_et_contraste.md) | [Suivant](09_chargeur_flash.md)

Le port link a trois contacts : deux fils de données et une masse. Sur le jack de la carte (CONN2) : `LINK_ROUGE`, `LINK_BLANC`, `LINK_MASSE`. Tout le protocole est fait par programme ; le T6A43 ne fournit que quatre broches.

## Niveau 1 : l'électricité

- Au repos les deux fils sont au niveau haut, tenus par des résistances de rappel.
- Chaque appareil peut tirer un fil à la masse, jamais le pousser vers le haut. Deux appareils peuvent donc tirer en même temps sans dégât.
- Sur la carte, chaque fil a une sortie (`COM1_OUT`, `COM2_OUT`, broches 56 et 57, qui commandent Q2 et Q1) et une entrée (`COM1_IN`, `COM2_IN`, broches 54 et 55, à travers D3 et D2). L3, L4, L5, C15 et C16 filtrent les parasites au ras du jack.
- Q1 et Q2 sont des NPN 2SC2412K (marquage BR), avec 470 ohms dans le collecteur (R16 et R2). D2 et D3 sont des diodes Schottky BAT54 (marquage L4).

## Niveau 2 : le port 7

| Sens | Valeur | Effet |
|---|---|---|
| lecture | bit 0 | état du fil rouge (1 = repos) |
| lecture | bit 1 | état du fil blanc (1 = repos) |
| écriture | `C0h` | rien n'est tiré |
| écriture | `D4h` | fil rouge tiré à la masse |
| écriture | `E8h` | fil blanc tiré à la masse |
| écriture | `FCh` | les deux fils tirés |

Les bits 2 et 4 commandent le rouge, les bits 3 et 5 le blanc. Le code écrit toujours les deux bits ensemble.

## Niveau 3 : un bit

Il n'y a pas d'horloge commune : chaque bit est un échange à quatre temps, et chacun attend l'autre.

1. L'émetteur tire le rouge pour un 0, le blanc pour un 1.
2. Le récepteur le voit et tire l'autre fil : c'est son accusé de réception.
3. L'émetteur relâche son fil.
4. Le récepteur relâche le sien. Les deux fils sont revenus au repos, on peut passer au bit suivant.

Un appareil lent ralentit simplement l'échange. Si rien ne répond, un compteur (`FFFFh` tours) finit par déclencher l'erreur de liaison (`0F11h`).

## Niveau 4 : un octet

Huit bits, poids faible d'abord. Émission : page 9, `40F3h`. Réception : page 9, `4255h` (valeur lue 1 sur le port = bit à 1, valeur 2 = bit à 0). Avant d'émettre, le code vérifie que les deux fils sont bien au repos (`40D0h`).

## Niveau 5 : un paquet

Tout ce qui circule est rangé en paquets.

| Octets | Contenu |
|---|---|
| 1 | appareil : `86h` quand c'est une TI-86 qui parle, `06h` quand c'est un ordinateur qui s'adresse à une TI-86 |
| 1 | commande |
| 2 | longueur des données, poids faible d'abord |
| n | données, seulement pour certaines commandes |
| 2 | somme de contrôle : addition de tous les octets de données, 16 bits, poids faible d'abord ; présente seulement s'il y a des données |

Commandes, toutes retrouvées comme constantes dans le code de la page 9 :

| Code | Nom d'usage | Sens | Exemple d'adresse |
|---|---|---|---|
| `06h` | VAR | en-tête de variable : taille, type, nom | `4220h` |
| `09h` | CTS | « vas-y, envoie les données » | `4657h` |
| `15h` | DATA | les données elles-mêmes | `4150h` |
| `36h` | SKIP ou EXIT | refus ou abandon, avec un octet de raison : `01h` pour EXIT (et pour une demande `A2h` ou `B7h` impossible), `02h` pour SKIP, `03h` pour une mémoire pleine | `465Bh` |
| `56h` | ACK | « bien reçu » | `40A9h` |
| `5Ah` | ERR | « somme de contrôle fausse, recommence ». La calculatrice l'envoie quand la somme d'un paquet reçu ne correspond pas, puis abandonne la réception sur une erreur | `41CFh` |
| `68h` | RDY | demande de présence | `4201h` |
| `6Dh` | SCR | demande de copie d'écran | `490Dh` |
| `92h` | EOT | fin de transmission | `4576h` |
| `A2h` | REQ | demande d'une variable | `4916h` |
| `C9h` | RTS | annonce l'envoi d'une variable | `49F7h` |

Ces noms sont ceux de la documentation publique du protocole ; la ROM ne contient que les codes. Le test de l'octet d'appareil `86h` est en `421Ch`, `4833h` et `52D2h`.

## Niveau 6 : les échanges

Chaque paquet est suivi d'un ACK de l'autre côté. Les trois dialogues courants suivent le protocole de liaison des calculatrices TI, avec les codes lus dans la ROM. Toutes les branches du code ne sont pas suivies jusqu'au bout.

### Envoyer une variable

1. émetteur : VAR ou RTS, avec l'en-tête (taille, type, nom) ;
2. récepteur : ACK, puis CTS s'il accepte, ou SKIP/EXIT s'il refuse ;
3. émetteur : ACK, puis DATA avec le contenu ;
4. récepteur : ACK ;
5. émetteur : EOT quand il n'a plus rien à envoyer.

<img src="images/08_link.png" alt="Menu LINK" width="256"> <img src="images/08_link_send.png" alt="Menu SEND" width="256">

*2nd LINK : le menu `SEND`, `RECV`, `SND85`, puis, sous `SEND`, le choix de ce qu'il faut envoyer.*

Demander une variable : REQ avec l'en-tête de ce qu'on veut ; l'autre répond ACK puis VAR, et l'échange continue comme ci-dessus.

Copie d'écran : SCR ; la calculatrice répond ACK puis un DATA de 1024 octets, qui est la mémoire d'écran telle quelle.

Si une somme de contrôle est fausse, le récepteur répond ERR au lieu d'ACK et le paquet est renvoyé.

## La liaison silencieuse : ce que la calculatrice accepte sans qu'on touche à rien

Quand la calculatrice attend une touche et qu'un fil du link bouge, elle lit un paquet et le traite toute seule. Le tri se fait en page 9, à partir de `48D2h`, sur l'octet de commande rangé en `C33Eh`.

| Commande | Ce que fait la calculatrice | Adresse |
|---|---|---|
| `68h` | répond par un accusé de réception, qui confirme sa présence | `48D5h` |
| `6Dh` | accuse réception, puis envoie l'écran | `490Dh`, routine `402Bh` |
| `87h` | accuse réception, puis prend l'octet reçu comme une touche | `4950h` |
| `A2h` | reçoit un en-tête de variable et envoie la variable demandée ; le type `15h` demande la liste des variables | `4916h` |
| `C9h` | reçoit un en-tête, puis la variable qu'on lui envoie | `49F7h` |
| `92h` | fin de transmission | `4A43h` |
| `47h` | reçoit 32 octets, rangés en `C35Ch` (voir plus bas) | `48DEh` |
| `74h` | renvoie ces 32 octets, dans un paquet de commande `47h` | `48FAh` |
| `B7h` | envoie un élément d'une liste ou d'une matrice (voir plus bas) | `497Ch` |

Les commandes `47h`, `74h` et `B7h` ne figurent pas dans les descriptions habituelles du protocole. Le code et des échanges réels permettent de les décrire.

### 47h et 74h : un dépôt de 32 octets

La commande `47h` porte exactement 32 octets ; une autre longueur lève l'erreur de liaison (`48EFh`, `0F13h`). Les octets sont rangés en `C35Ch` à `C37Bh`, puis la calculatrice accuse réception. La commande `74h`, sans données, les fait renvoyer dans un paquet de commande `47h`, après quoi la calculatrice attend l'accusé de l'autre côté. Aucune autre partie de la ROM ne lit ni n'écrit ces 32 octets : c'est un dépôt qu'un appareil branché peut remplir puis relire, sans effet sur la calculatrice.

| Sens | Octets | Sens du paquet |
|---|---|---|
| ordinateur vers TI | `06 47 20 00`, 32 octets, somme | dépôt |
| TI vers ordinateur | `86 56 20 00` | accusé de réception |
| ordinateur vers TI | `06 74 00 00` | demande du dépôt |
| TI vers ordinateur | `86 47 20 00`, les mêmes 32 octets, somme | le dépôt |
| ordinateur vers TI | `06 56 00 00` | accusé de réception |

### B7h : lire un élément à distance

La commande `B7h` demande un seul élément d'une variable, sans transférer toute la variable. Ses données ont la forme d'un en-tête de variable, mais le champ de taille donne la position voulue :

- pour une liste, le numéro de l'élément, à partir de 1, sur deux octets ;
- pour une matrice, le numéro de colonne puis le numéro de ligne, un octet chacun.

Suivent le type, la longueur du nom et le nom. La calculatrice cherche la variable (`4987h`) et compare la famille de son type à celle qui est demandée, sans tenir compte du bit 0 qui distingue réel et complexe (`AND 1Eh`, `4999h`). Si la variable manque, si les types diffèrent ou si la position dépasse les dimensions, elle répond par un refus `36h` dont l'octet de raison vaut `01h` (`49F2h`).

Sinon l'élément est copié dans OP1 (`389Ch` pour une liste, `36F2h` pour une matrice), et la calculatrice l'envoie comme une petite variable : un en-tête de 12 octets fait par `4000h`, qui recopie OP1 à la place du type et du nom, puis, après l'accord, un paquet de données de 10 octets, ou 21 pour un complexe (`49CDh` à `49DCh`). Exemple avec une liste réelle `LST` qui vaut {5, 6, 7} :

| Sens | Octets | Sens du paquet |
|---|---|---|
| ordinateur vers TI | `06 B7 07 00`, puis `02 00 04 03 4C 53 54`, puis `FC 00` | élément 2 de la liste réelle `LST` |
| TI vers ordinateur | `86 56 07 00` | accusé de réception |
| TI vers ordinateur | `86 06 0C 00`, puis `0A 00 00 00 FC 60 00 00 00 00 00 00`, puis `66 01` | en-tête : taille 10, puis la valeur 6 à la place du type et du nom |
| ordinateur vers TI | `06 56 00 00` | accusé de réception |
| ordinateur vers TI | `06 09 00 00` | accord |
| TI vers ordinateur | `86 56 00 00` | accusé de réception |
| TI vers ordinateur | `86 15 0A 00`, puis `00 00 FC 60 00 00 00 00 00 00`, puis `5C 01` | la valeur 6 |
| ordinateur vers TI | `06 56 00 00` | accusé de réception |

Pour une matrice réelle `MA` qui vaut [[1, 2], [3, 4]], la position `02 01` rend 2 (ligne 1, colonne 2) et la position `01 02` rend 3 (ligne 2, colonne 1).

L'octet d'appareil de la réponse vaut `86h`. Il passe à `85h` quand le bit 6 de `(IY+21)` est à 1 : c'est le mode où la calculatrice se fait passer pour une TI-85 (routine `52F0h`).

### A2h : la liste des variables, puis une variable

La demande `A2h` porte un en-tête de variable dont la taille est nulle. Avec le type `15h` et un nom vide, elle demande la liste des variables (`09:4916h`). La calculatrice répond d'abord par sa mémoire libre, trois octets dans un paquet de données (`09:5312h`, valeur rendue par `1BF8h`) : l'octet de poids fort, puis les deux autres, poids faible d'abord. Viennent ensuite un en-tête de 12 octets par variable, chacun accusé par l'autre côté, et la fin de transmission. Avec une liste réelle `LST` dans la calculatrice :

| Sens | Octets | Sens du paquet |
|---|---|---|
| ordinateur vers TI | `06 A2 04 00`, puis `00 00 15 00`, puis `15 00` | demande de la liste |
| TI vers ordinateur | `86 56 04 00` | accusé de réception |
| TI vers ordinateur | `86 15 03 00`, puis `01 89 7F`, puis `09 01` | mémoire libre : `017F89h`, soit 98 185 octets |
| ordinateur vers TI | `06 56 00 00` | accusé de réception |
| TI vers ordinateur | `86 06 0C 00`, puis `02 00 04 05 78 53 74 61 74 20 20 20`, somme | `xStat`, liste réelle de 2 octets (vide) |
| ordinateur vers TI | `06 56 00 00` | accusé, et de même pour `yStat`, `fStat`, `LST` |
| TI vers ordinateur | `86 92 0C 00` | fin de la liste |
| ordinateur vers TI | `06 56 00 00` | accusé de réception |

Avec le type et le nom d'une variable, la même demande la fait envoyer. L'échange suit celui d'un envoi ordinaire, accord compris, mais aucune fin de transmission ne suit : une demande porte sur une seule variable.

| Sens | Octets | Sens du paquet |
|---|---|---|
| ordinateur vers TI | `06 A2 07 00`, puis `00 00 04 03 4C 53 54`, puis `FA 00` | demande de la liste réelle `LST` |
| TI vers ordinateur | `86 56 07 00` | accusé de réception |
| TI vers ordinateur | `86 06 0C 00`, puis `20 00 04 03 4C 53 54 20 20 20 20 20`, somme | en-tête : 32 octets de données |
| ordinateur vers TI | `06 56 00 00` | accusé de réception |
| ordinateur vers TI | `06 09 00 00` | accord |
| TI vers ordinateur | `86 56 00 00` | accusé de réception |
| TI vers ordinateur | `86 15 20 00`, les 32 octets, somme | données : le nombre d'éléments, puis 3 réels |
| ordinateur vers TI | `06 56 00 00` | accusé de réception |

### Copie d'écran, octet par octet

C'est ce que fait le programme Arduino `Screenshot86.ino`. L'échange complet tient en quatre paquets.

| Sens | Octets | Sens du paquet |
|---|---|---|
| Arduino vers TI | `06 6D 00 00` | demande de copie d'écran |
| TI vers Arduino | `86 56 00 00` | accusé de réception |
| TI vers Arduino | `86 15 00 04`, puis 1024 octets, puis 2 octets de somme | l'écran |
| Arduino vers TI | `06 56 00 00` | accusé de réception |

Dans la ROM, la routine `402Bh` envoie l'accusé (`41D6h`), puis charge `DE = 0400h` et `HL = FC00h` et envoie un paquet de données : ce sont les 1024 octets de la mémoire de l'écran, tels quels. La somme de contrôle est l'addition des 1024 octets, sur 16 bits, poids faible d'abord.

L'image se lit ainsi : 64 lignes de 16 octets, du haut vers le bas ; dans chaque octet, le bit de poids fort est le point le plus à gauche ; un bit à 1 est un point noir. Le programme Arduino affiche d'ailleurs un `#` par bit à 1 et passe à la ligne tous les 16 octets.

Rien n'est à préparer sur la calculatrice : il suffit qu'elle soit allumée et qu'elle attende une touche.

### Appuyer sur une touche à distance

Le second programme, `TypeLetter-FullKeyboard.ino`, envoie `06 87 cc 00`, où `cc` est un code de touche. La routine `4950h` répond par un accusé de réception, range `cc` en `C005h` comme si la touche venait d'être lue, et lève le bit 7 de `(IY+21)`. Si le quatrième octet n'est pas nul, les deux octets forment une touche étendue : le second va en `C005h` et le premier en `C007h`.

Les codes sont ceux que rend `_getkey` (les constantes `k...` du fichier `TI86ASM.INC`), pas les numéros de la matrice du clavier.

## Les routines de la page 9

L'en-tête du paquet en cours est rangé en `C33Dh` (appareil), `C33Eh` (commande) et `C33Fh` (longueur, deux octets). La somme de contrôle s'accumule en `C341h`.

- Émission (`09:4038h`) : la routine range l'appareil et la commande, envoie l'en-tête, puis les données octet par octet en ajoutant chacun à la somme (`09:4060h` à `4086h`), enfin les deux octets de la somme (`40F3h`). Ses entrées fixent la commande : `09:4016h` envoie des données rangées à partir de `C346h`, `09:401Eh` un refus `36h` dont l'unique octet de données est la raison passée dans A (`4021h` est la même entrée sans fixer la longueur), `09:402Bh` un accusé de réception suivi des 1 024 octets de l'écran avec la commande `15h`. Un paquet sans données passe par `09:40B5h` : `40AFh` y envoie la fin de transmission `92h`, `40B3h` l'accord `09h`.
- Accusé de réception (`09:4096h`) : la routine lit l'en-tête de la réponse et lève l'erreur de liaison (`0F13h`) si la commande n'est pas `56h`.
- Réception d'un en-tête (`09:41F8h`) : l'appareil va en `C33Dh`, la commande en `C33Eh`, la longueur en `C33Fh`. Les commandes `68h`, `47h` et `74h` sont acceptées quel que soit l'appareil ; pour les autres, l'octet d'appareil doit valoir `05h`, `15h`, `85h`, `86h`, `06h` ou `16h`.
- Attente d'une activité (`09:4235h`, `09:423Ch`) : la boucle lit le port 7 jusqu'à ce qu'un des deux fils quitte le repos, puis reçoit l'octet. Les fonctions numérotées `1Dh` (`09:5172h`) et `1Eh` (`09:516Ah`) enchaînent cette attente et la lecture de l'en-tête, et rendent la commande reçue dans A.
- Fin d'une session (`09:52FAh`) : si le bit 2 de `C3EEh` était mis, il est remis à zéro et l'écran est effacé (`3DEEh`) ; la routine sort ensuite de l'écran courant (`06BBh`).

L'octet d'appareil envoyé vient de `09:52F0h` : `86h` en temps normal, `85h` quand le bit 6 de `(IY+21)` est mis. Au début d'un échange, ce bit reçoit la valeur du bit 0 de `(IY+25)` (`09:42D3h`, `09:46FFh`) : la calculatrice peut ainsi se présenter comme une TI-85.

## Voir aussi

Le contenu de l'en-tête de variable, la réception pas à pas et la sauvegarde complète de la mémoire sont décrits au [chapitre 40](40_programmes_et_applications.md).

Le chargeur flash du prototype utilise ce même format de paquet avec son propre en-tête de 10 octets : voir le [chapitre 9](09_chargeur_flash.md).

---
[Sommaire](README.md) | [Précédent](07_ecran_et_contraste.md) | [Suivant](09_chargeur_flash.md)
