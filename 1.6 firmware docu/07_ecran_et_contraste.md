# 7. Écran et contraste

[Sommaire](README.md) | [Précédent](06_alimentation_et_piles.md) | [Suivant](08_port_link.md)

## L'idée générale

Le programme ne « parle » jamais à l'écran. Il écrit des octets dans une zone de RAM, et le T6A43 se charge tout seul, en permanence, d'envoyer cette zone aux deux circuits de la carte écran. Il n'y a donc pas de commandes d'écran à connaître, seulement une mémoire à remplir et trois réglages.

## Côté logiciel

- La mémoire d'écran fait 1024 octets, de `FC00h` à `FFFFh`. L'écran a 128 points de large et 64 de haut : chaque ligne occupe 16 octets, le bit de poids fort d'un octet est le point le plus à gauche, un bit à 1 donne un point noir.
- Port 0 : octet haut de l'adresse de cette mémoire. La ROM n'y écrit que `7Ch` (écran en `FC00h`), au démarrage et dans le chargeur flash. Changer cette valeur fait afficher une autre zone de RAM sans rien copier.
- Port 3, bit 3 : écran allumé ou éteint.
- Port 2 : contraste, voir plus bas.

Les routines de texte et de dessin de la ROM (affichage d'un caractère, d'une chaîne, effacement) ne font qu'écrire dans cette mémoire.

## Côté matériel : ce qui sort du T6A43

| Signal | Broche | Rôle |
|---|---|---|
| `DI1` à `DI4` | 47 à 44 | 4 points à la fois, pour le pilote de colonnes |
| `SCP` | 43 | horloge de décalage : un coup par groupe de 4 points |
| `LP` | 42 | fin de ligne : les 128 points reçus passent sur les sorties, et le pilote de lignes avance d'une ligne |
| `DIO1` | 41 | début d'image : marque la première ligne |
| `FR` | 40 | inversion de polarité, pour que le cristal liquide ne voie jamais de tension continue |
| `CO1`, `CO2` | 39, 38 | créneaux de la pompe de charge qui fabrique la tension négative |

Une image se déroule ainsi :

1. Pour chaque ligne, le T6A43 lit 16 octets dans la mémoire d'écran et les envoie par paquets de 4 bits sur `DI1` à `DI4`, avec 32 coups de `SCP`.
2. `LP` recopie ces 128 bits sur les sorties du pilote de colonnes et fait avancer le pilote de lignes.
3. Sur la première ligne, `DIO1` charge un « 1 » dans le registre du pilote de lignes ; ce « 1 » descend ensuite d'une ligne à chaque `LP`, 64 fois.
4. `FR` change d'état régulièrement pour inverser les tensions.

Ces chronogrammes sont produits par le matériel. Leur cadence exacte ne se lit pas dans le code.

## Les deux pilotes de la carte écran

### U7, T6A23, pilote de colonnes (sur son film souple)

- il a 8 entrées de données ; `DI5` à `DI8` sont au +, seules `DI1` à `DI4` servent, et les broches `DF1` (au +) et `DF2` (à la masse) le règlent sur ce mode 4 bits ;
- son entrée de validation `EIO1` est reliée à `LP` : il se remet au début de la ligne à chaque fin de ligne ; `EIO2`, sa sortie de chaînage, ne va qu'au connecteur de test CONN4 ;
- `DIR` à la masse fixe le sens de remplissage.

### U6, T6A40, pilote de lignes

- son entrée d'horloge reçoit `LP` (un pas par ligne), `DIO1` est son entrée de départ, `DIO2` sa sortie de chaînage (non utilisée) ;
- `DIR` et `TSW` au +, `DUAL` à la masse ;
- ses sorties `O1` à `O64` vont aux contacts des lignes de la dalle (LCD1).

## Les dessins des caractères

Les deux polices sont en page 0Ch, sous forme de tables. Chaque caractère y occupe 7 octets, et son adresse se calcule : début de la table, plus 7 fois le code du caractère.

| Police | Table | Caractères | Les 7 octets |
|---|---|---|---|
| grande, 8 lignes de 21 caractères | `432Bh` à `499Eh` | `01h` à `ECh` | 7 lignes de 5 points, une par octet, le point de gauche dans le bit 4 |
| petite, à largeur variable | `4A1Bh` à `5064h` | `01h` à `E6h` | la largeur en points, puis 6 lignes |

La routine `42B5h` charge `4324h`, c'est-à-dire le début de la grande table moins 7 : le caractère `00h` n'a pas de dessin. La routine `49A5h` fait de même avec `4A14h` pour la petite.

Le chargeur flash de la page 0Fh a sa propre copie de la grande police (`45BBh` à `4C28h`), pour pouvoir écrire à l'écran sans dépendre du reste de la ROM. Elle est identique octet pour octet à celle de la page 0Ch sur les 234 premiers caractères.

Le fichier `asm/page_0C.asm` montre chaque caractère avec son dessin, par exemple pour la lettre A : `.###./#...#/#...#/#####/#...#/#...#/#...#`.


<img src="images/41_police_1.png" alt="Codes 00h à 7Fh" width="256"> <img src="images/41_police_2.png" alt="Codes 80h à FFh" width="256">

*Les 256 codes écrits par `_putc` : `01h` à `ECh` ont leur dessin, `00h` et les codes au-delà de `ECh` donnent le pavé de `D0h` (programme POLICE du [chapitre 41](41_curiosites.md)).*

## Les tensions de l'écran

Un écran de ce type a besoin de six niveaux de tension, du + jusqu'à une tension négative.

- Tension négative `V5` : pompe de charge autour de C20, C19, C18, C38 et des diodes D4 à D6 et D10 à D12 de la carte écran, attaquée par `CO1` et `CO2`.
- Niveaux intermédiaires : l'échelle de résistances R21 à R25, entre `VCC` et `V5`, donne `V1` à `V4`. Les quatre amplis du NJM064M (U8) les recopient pour qu'ils ne s'écroulent pas sous la charge de la dalle. U8 est alimenté entre `VCC` et `V5`.
- Contraste : les 5 bits du port 2 sortent sur `CONTRAST1` à `CONTRAST5`. Les résistances R26 à R30 les additionnent en une seule tension (`CONTRAST`), chaque bit étant filtré par un condensateur (C27 à C31). Cette tension attaque la base de Q3. Q3 a son collecteur au + et son émetteur sur `CO2` : il règle l'amplitude dont dispose la pompe de charge, donc la valeur de `V5`, donc le contraste.

## Contraste : le code

- Valeur de 0 à `1Fh`, gardée en `C008h`. `0Ah` au démarrage (`0E6Ah`) et après une perte de mémoire (`0D18h`), `0Fh` dans le chargeur flash.
- `0D74h` la remet sur le port au réveil. Page 7, `46B2h` : remise à `0Ah`.
- Réglage au clavier (page 10, `69B1h`) : une touche augmente la valeur jusqu'à `1Fh`, l'autre la diminue jusqu'à 0. La nouvelle valeur est rangée en `C008h`, écrite sur le port 2, et un caractère pris dans la table `6A85h` est affiché en haut à droite : c'est le chiffre qu'on voit en appuyant sur [2nd] puis une flèche. La correspondance entre les codes et les deux flèches n'est pas vérifiée.
- L'ordre des 5 bits sur les broches 33 à 37 n'est pas vérifié.

---
[Sommaire](README.md) | [Précédent](06_alimentation_et_piles.md) | [Suivant](08_port_link.md)
