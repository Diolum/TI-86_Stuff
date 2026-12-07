# 9. Chargeur flash du prototype

[Sommaire](README.md) | [Précédent](08_port_link.md) | [Suivant](10_autotest.md)

La page 0Fh de la ROM prototype contient un petit programme qui reçoit par le câble un nouveau contenu de ROM et l'écrit dans la flash. Il travaille presque seul : interruptions coupées, routines du port link à lui, affichage du texte à lui, avec sa propre copie de la grande police (`0F:45BBh`). Du système, il ne garde que la position du curseur (`C00Dh`, `C00Eh`) et le drapeau de la vidéo inverse (bit 3 de `(IY+5)`).

## Le lancement

Sur un écran de réglages comme MODE, la routine des touches commune à ces écrans (`01:6A66h`) passe le caractère tapé à `01:7F00h`. La lettre F, que donnent ALPHA puis LN, déclenche le chargeur. La routine écrit d'abord `7463h` en `C1D8h`, la case où l'arrêt range la somme de contrôle de la RAM ([chapitre 6](06_alimentation_et_piles.md)), puis appelle `184Bh`, qui place la page 0Fh en `4000h` (`OUT (05),0Fh`) et saute en `0F:4000h`. La lettre S, tapée sur l'écran `21h`, mène de la même façon à l'autotest ([chapitre 10](10_autotest.md)).

La valeur `7463h` ne correspond pas, sauf hasard, à la somme de la RAM. Après le redémarrage qui suit une mise à jour réussie, la somme recalculée diffère donc, et le système efface toute la RAM : l'écran annonce « Mem cleared » et « Defaults set ». Le chargeur s'assure ainsi qu'aucune donnée laissée par l'ancienne ROM ne survit au changement.

## Le déroulement

1. `DI`, puis la pile est gardée en `C0FCh`. La fenêtre de texte est vidée (`0F:45A5h`) : la mémoire de l'écran, de `FC00h` à `FFFFh`, est mise à zéro (`0F:4532h`), et le texte est limité aux lignes 1 à 5 (`D0B0h`, `D0B1h`). Les ports 0, 2 et 3 ne sont pas touchés : l'écran reste là où le système l'avait placé. Une suite qui écrirait `7Ch` dans le port 0, `08h` dans le port 3 et `0Fh` dans le port 2 existe en `0F:459Bh`, mais aucune instruction ne l'appelle.
2. « Waiting » s'affiche, et le chargeur attend le premier bit d'un paquet (`0F:427Dh`). L'attente compte 60 fois 65 536 tours de 136 cycles, soit environ une minute et demie à 6 MHz ; au-delà, c'est l'erreur. Dans la boucle, l'appel à `0F:4350h` tient la place d'un test de touche, mais cette routine se réduit à `XOR A` et `RET` : aucune touche n'interrompt l'attente.
3. Un paquet arrive : « Receiving » remplace « Waiting ». L'identifiant de l'expéditeur doit être `85h`, `05h`, `15h` ou `09h` (`0F:4257h`) ; tout autre octet mène à l'erreur.
4. Le premier paquet doit être un en-tête, commande `06h`, de 10 octets exactement (`0F:4049h`). Les 10 octets sont reçus en `C47Bh` et leur somme vérifiée, puis le chargeur accuse réception. L'octet 4 de l'en-tête (`C47Fh`) doit valoir `16h` ; l'adresse de destination est prise aux octets 6 et 7 (`C481h`), la page à l'octet 8 (`C483h`).
5. Le chargeur envoie CTS (`09h`) et attend l'accusé de l'ordinateur (`0F:4136h`).
6. Le paquet suivant doit être des données, commande `15h`, de 256 octets au plus (`0F:4074h`). Elles sont reçues en `C0FEh`, la somme est vérifiée, et le chargeur accuse réception.
7. Quand la page de destination change d'un bloc à l'autre, un point s'écrit à la suite du texte (`0F:4092h`) : l'écran compte ainsi les pages touchées.
8. Le bloc est écrit (voir plus bas), puis le chargeur attend le paquet suivant. Un nouvel en-tête reprend à l'étape 4. La fin de transmission, commande `92h`, reçoit son accusé ; « Done » s'affiche, une pause suit, puis `OUT (06),00h` et `RST 00h` relancent la machine. Elle s'arrête alors comme si elle avait été éteinte, et la touche ON la rallume sur la RAM effacée.
9. Toute autre commande reçoit d'abord un accusé, puis le refus `36h` avec la raison `01h` (`0F:40B7h`), et c'est l'erreur. Un en-tête dont l'octet 4 n'est pas `16h` reçoit le même refus (`0F:405Ch`).

![Waiting](images/09_waiting.png)

*Le chargeur lancé par ALPHA F sur l'écran MODE du prototype : « Waiting », en attente du premier paquet.*

## Les paquets

Le format est celui des échanges de la calculatrice ([chapitre 8](08_port_link.md)) : identifiant, commande, longueur sur deux octets, données, somme sur deux octets. Le chargeur se présente avec l'identifiant `85h`, celui d'une TI-85. Un accusé ou un CTS reprend dans son champ de longueur la longueur du dernier paquet reçu (`0F:4237h`). Un échange complet pour un bloc de 256 octets destiné à l'adresse `7F00h` de la page 0Dh :

| Sens | Paquet | Rôle |
|---|---|---|
| ordinateur | `05 06 0A 00` puis `00 01 00 00 16 00 00 7F 0D 00` et la somme | en-tête : type `16h`, adresse `7F00h`, page `0Dh` |
| chargeur | `85 56 0A 00` | accusé |
| chargeur | `85 09 0A 00` | CTS |
| ordinateur | `05 56 00 00` | accusé |
| ordinateur | `05 15 00 01` puis 256 octets et la somme | données |
| chargeur | `85 56 00 01` | accusé, puis écriture du bloc |
| ordinateur | `05 92 00 00` | fin de transmission |
| chargeur | `85 56 00 00` | accusé, puis « Done » et redémarrage |

Une somme fausse fait envoyer `85 5A` (ERR) ; le chargeur attend la réponse de l'ordinateur, puis affiche l'erreur sans attendre de nouvelle copie (`0F:422Ah`).

Chaque bit se transmet comme dans le système : l'émetteur tire un fil, rouge pour 0 (`OUT (07),D4h`), blanc pour 1 (`OUT (07),E8h`), le récepteur répond en tirant l'autre, puis chacun relâche (`0F:417Fh` pour l'envoi, `0F:42A3h` pour la réception). Chaque attente de ligne compte 65 535 tours, un peu moins d'une seconde ; au-delà, c'est l'erreur. Avant d'envoyer un en-tête, le chargeur laisse passer 250 tours et vérifie que les deux fils sont au repos (`0F:414Fh`).

## L'écriture d'un bloc

La flash ne peut pas fournir d'instructions au processeur pendant qu'elle se programme. La routine d'écriture est donc recopiée en RAM avant chaque bloc : `0F:436Ch` lit sa longueur, 79 octets, en `0F:4387h`, la copie à partir de `C087h`, la zone d'OP1, et l'exécute là.

1. Elle garde les quatre bits bas du port 5.
2. `OUT (05), page OR C0h` : les bits 6 et 7 du port 5 à 1 choisissent la ROM avec écriture ([chapitre 2](02_memoire_et_pagination.md)). Puis `OUT (04),16h`.
3. Un `LDIR` copie les 256 octets de `C0FEh` vers l'adresse de destination, dans la fenêtre `4000h` à `7FFFh`.
4. Elle relit le dernier octet écrit et le compare à la source, `044Ch` fois au plus (`CPI` en `C0A4h`) : la puce rend autre chose que la donnée tant que la programmation n'est pas finie.
5. Une pause de `0728h` tours, puis le port 5 retrouve sa valeur et le port 4 reçoit `56h`, et non `57h`, la valeur de marche ; elle y reste jusqu'au redémarrage. La routine se termine par `RETN`.

Le code n'envoie aucune séquence de déverrouillage : soit la puce est une AT29C020 avec sa protection logicielle désactivée, soit les bits 6 et 7 du port 5 et le port 4 suffisent côté matériel. Ce point reste à confirmer sur la carte, à la broche WE de la ROM. La copie compte toujours 256 octets (`LD BC,0100h` en `C099h`), même quand le paquet de données en apportait moins : le reste vient de ce que contenait la zone de réception.

## Le texte

Les messages sont écrits par les routines du chargeur, pas par celles du système. `0F:449Fh` écrit un caractère et passe à la ligne sur le code `D6h` ; `0F:43D8h` dessine un caractère de 6 points de large d'après la copie de la police, 7 octets par caractère, dans l'une des quatre positions possibles à l'intérieur des octets de l'écran ; un code nul ou à partir de `E8h` est remplacé par `D0h`. Le texte défile vers le haut quand il atteint le bas de la fenêtre (`0F:44E0h`).

## Après une erreur

`0F:410Dh` reprend la pile du départ, écrit « ERROR! » et attend un peu (`0F:4124h`), puis revient par `RET`. Le retour mène à `7F0Dh`, l'instruction qui suivait l'appel en page 01h, mais la fenêtre `4000h` à `7FFFh` montre toujours la page 0Fh : à cette adresse, elle ne contient que des octets `FFh`, que le processeur exécute comme autant de `RST 38h`. Le chargeur ne prévoit donc aucun retour propre après une erreur : la suite dépend du contenu de la mémoire, et seule une remise à zéro rend la calculatrice utilisable.

---
[Sommaire](README.md) | [Précédent](08_port_link.md) | [Suivant](10_autotest.md)
