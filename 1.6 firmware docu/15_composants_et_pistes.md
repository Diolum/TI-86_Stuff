# 15. Rôle des composants et des pistes

[Sommaire](README.md) | [Précédent](14_ti_basic.md) | [Suivant](16_table_des_appels_systeme.md)

Les tableaux donnent le rôle de chaque composant et le signal que transporte chaque piste. Les valeurs de la carte principale viennent de schémas relevés en 2018 ; celles de la carte écran ne sont pas connues.

Quand le rôle est écrit en toutes lettres, il est établi par le code ou par le câblage. Quand il est du genre « rappel de X vers Y », il est déduit des deux pistes entre lesquelles le composant est soudé.

## Carte principale

| Repère | Valeur | Entre | Rôle |
|---|---|---|---|
| BATT1 | 4xAA | `4xAA+` , `4xAA-` | quatre piles AA, alimentation principale |
| BATT2 | CR2032 | `VDD` , `CR2032-` | pile CR2032, garde la RAM quand on change les piles |
| C1 | 130nF | `GND` , `VDD` | découplage de `VDD` |
| C2 | 120nF | `RAM_GND` , `VDD` | condensateur entre `RAM_GND` et `VDD` |
| C3 | 130pF | `KEY_L1` , `GND` | filtre la sortie du détecteur de piles |
| C4 | 120pF | `BAT_SENSE` , `GND` | filtre le point de mesure des piles |
| C5 | 130nF | `VDD` , `GND` | découplage de `VDD` |
| C7 | 1200pF | `4xAA-` , `4xAA+` | découplage de `4xAA+` |
| C8 | 120pF | `4xAA-` , `4xAA+` | découplage de `4xAA+` |
| C9 | 100 µF 10 V tantale (marqué 100 10E) | `GND` , `VBATT` | réservoir du rail des piles ; le + est côté `VBATT` |
| C10 | 120pF | `RST_SENSE` , `GND` | retarde et filtre la mesure du détecteur de remise à zéro |
| C11 | 120pF | `RESET` , `GND` | allonge l'impulsion de remise à zéro |
| C12 | 1200pF | `GND` , `CLK_CAP` | condensateur du second réseau RC, avec R10 |
| C13 | 20pF | `GND` , `OSC1` | fixe avec R12 la fréquence de l'horloge du processeur, environ 6 MHz ; l'enlever accélère la machine |
| C14 | 135nF | `RAM_GND` , `GND` | filtrage de `RAM_GND` |
| C15 | 220pF | `L4_1` , `4xAA-` | filtrage de `L4_1` |
| C16 | 220pF | `4xAA-` , `L3_1` | filtrage de `L3_1` |
| C34 | 200pF | `GND` , `VDD` | découplage de `VDD` |
| C35 | 130pF | `VDD` , `GND` | découplage de `VDD` |
| C36 | 120pF | `RAM_GND` , `VDD` | condensateur entre `RAM_GND` et `VDD` |
| C39 | 130pF | `GND` , `WE` | filtrage de `WE` |
| C42 | 130nF | `VDD` , `GND` | découplage de `VDD` |
| CONN1 | LCD ribbon | 18 broches | nappe vers la carte écran |
| CONN2 | link jack 2.5mm | `LINK_ROUGE` , `LINK_MASSE` , `LINK_BLANC` | jack 2,5 mm du port link |
| D1 | RB731XN, marquage D3P | 6 broches | trois diodes Schottky : une ramène `RAM_GND` à la masse, les deux autres, en série par `D1_MID`, la ramènent au moins de la pile bouton |
| D2 | BAT54, marquage L4 | `COM2_IN` , `D2_3` | lecture du fil blanc par `COM2_IN` |
| D3 | BAT54, marquage L4 | `COM1_IN` , `D3_3` | lecture du fil rouge par `COM1_IN` |
| D9 | non monté | `VBATT` , `VDD` | emplacement d'une diode entre le rail des piles et `VDD` ; vide, R9 la remplace |
| F1 | 250 mA (marqué 250mA) | `F1_1` , `VCC2` | fusible de 250 mA sur le + des piles ; la carte de série porte un fusible de 1/2 A, marqué 1/2 |
| L1 | 2,7 µH (marqué 2R7) | `F1_1` , `4xAA+` | self de filtrage sur le + des piles |
| L2 | 2,7 µH (marqué 2R7) | `4xAA-` , `GND` | relie le moins des piles à la masse logique |
| L3 | 2,7 µH (marqué 2R7) | `L3_1` , `LINK_BLANC` | filtre le fil blanc au ras du jack |
| L4 | 2,7 µH (marqué 2R7) | `L4_1` , `LINK_ROUGE` | filtre le fil rouge au ras du jack |
| L5 | 2,7 µH (marqué 2R7) | `4xAA-` , `LINK_MASSE` | relie la masse du jack au moins des piles |
| Q1 | 2SC2412K (NPN), marquage BR | `Q1_1` , `4xAA-` , `Q1_3` | tire le fil blanc du link à la masse |
| Q2 | 2SC2412K (NPN), marquage BR | `Q2_1` , `4xAA-` , `Q2_3` | tire le fil rouge du link à la masse |
| R1 | 75k | `BAT_SENSE` , `VBATT` | haut du pont de mesure des piles |
| R2 | 470 | `D3_3` , `Q2_3` | résistance de collecteur de Q2, vers le fil rouge ; 420 ohms mesurés en circuit |
| R3 | 301k | `KEY_C1` , `BAT_SENSE` | abaisse le point de mesure quand `KEY_C1` est à la masse |
| R4 | 210k | `BAT_SENSE` , `BAT_THR` | abaisse le point de mesure quand `BAT_THR` est à la masse |
| R5 | 100k | `KEY_L1` , `VBATT` | rappel de la sortie du détecteur de piles |
| R6 | 1M | `GND` , `BAT_SENSE` | bas du pont de mesure des piles |
| R7b | 301k | `BAT_SENSE` , `KEY_L9` | abaisse le point de mesure quand `KEY_L9` est à la masse |
| R7 | 82.5k | `RST_SENSE` , `VBATT` | alimente le détecteur de remise à zéro depuis les piles |
| R8 | 100k | `VBATT` , `RESET` | rappel de `RESET` |
| R9 | 0 | `VBATT` , `VDD` | résistance de 0 ohm : relie directement le rail des piles à `VDD`, à la place de D9 qui n'est pas monté |
| R10 | 6.8k | `CLK_CAP` , `CLK_RC` | résistance du second réseau RC, avec C12 |
| R11 | 1M | `RST_SENSE` , `GND` | bas du pont du détecteur de remise à zéro |
| R12 | 2.7k | `OSC1` , `OSC2` | résistance de l'horloge du processeur, avec C13 |
| R13 | 10k | `COM2_IN` , `VDD` | rappel de `COM2_IN` vers `VDD` |
| R14 | 10k | `COM1_IN` , `VDD` | rappel de `COM1_IN` vers `VDD` |
| R15 | 100 | `L3_1` , `D2_3` | résistance en série entre `L3_1` et `D2_3` |
| R16 | 470 | `Q1_3` , `D2_3` | résistance en série entre `Q1_3` et `D2_3` |
| R17 | 33k (marqué 333) | `Q1_1` , `COM2_OUT` | résistance en série entre `Q1_1` et `COM2_OUT` |
| R18 | 100 | `D3_3` , `L4_1` | résistance en série entre `D3_3` et `L4_1` |
| R28 | 33k (marqué 333) | `Q2_1` , `COM1_OUT` | résistance en série entre `Q2_1` et `COM1_OUT` |
| S1 | 0 | `VBATT` , `VCC2` | strap : alimente le rail `VBATT` |
| S2 | 0 (not fitted) | `VCC` , `VDD` | strap non monté entre `VCC` et `VDD` |
| S3 | 0 | `VCC2` , `VCC` | strap : alimente `VCC` |
| S4 | 0 | `ROM_CE_CPU` , `ROM_CE` | résistance de 0 ohm : la broche 58 commande directement `ROM_CE` |
| U1 | détecteur de tension, SOT-89, marquage C0 EE | `KEY_L1` , `GND` , `BAT_SENSE` | détecteur de tension : surveille les piles, sortie lue sur `KEY_L1` |
| U2 | LH532KZ9 / AT27C020 | 32 broches | ROM de 256 Ko (sur ce prototype, EPROM AT27C020 programmable une seule fois, marquée ATMEL AT27C020 15JC 9725) |
| U3 | TC551001 TSOP32 | 32 broches | RAM statique de 128 Ko, gardée par la pile CR2032 |
| U4 | détecteur de tension, SOT-89, marquage C0 EE | `RESET` , `GND` , `RST_SENSE` | détecteur de tension : tient `RESET` tant que l'alimentation est trop basse (rôle probable) |
| U5 | T6A43 | 80 broches | T6A43 : processeur Z80, contrôleur d'écran, clavier, link, pagination |
| U10 | non monté | 5 broches | emplacement d'une porte logique sur la sélection de la ROM ; vide, S4 la remplace |

Les 50 touches ne sont pas des composants : ce sont des contacts de cuivre sous la membrane. Leur place dans la matrice est donnée au chapitre du clavier.

## Carte écran

| Repère | Valeur | Entre | Rôle |
|---|---|---|---|
| C17 |  | `VCC` , `V5` | condensateur entre `VCC` et `V5` |
| C18 |  | `V5` , `GND` | filtrage de `V5` |
| C19 |  | `D4_2` , `CO2` | condensateur entre `D4_2` et `CO2` |
| C20 |  | `D10_LCD_1` , `CO1` | condensateur entre `D10_LCD_1` et `CO1` |
| C21 |  | `GND` , `VCC` | découplage de `VCC` |
| C22 |  | `GND` , `VCC` | découplage de `VCC` |
| C24 |  | `VCC` , `GND` | découplage de `VCC` |
| C27 |  | `GND` , `CONTRAST1` | filtrage de `CONTRAST1` |
| C28 |  | `GND` , `CONTRAST2` | filtrage de `CONTRAST2` |
| C29 |  | `CONTRAST3` , `GND` | filtrage de `CONTRAST3` |
| C30 |  | `CONTRAST4` , `GND` | filtrage de `CONTRAST4` |
| C31 |  | `GND` , `CONTRAST5` | filtrage de `CONTRAST5` |
| C37 |  | `VCC` , `GND` | découplage de `VCC` |
| C38 |  | `D10_LCD_2` , `CO2` | condensateur entre `D10_LCD_2` et `CO2` |
| CONN3 | ribbon to CONN1 | 18 broches | nappe vers la carte principale |
| CONN4 | connecteur FFC/FPC, 16 contacts au pas de 0,5 mm | 16 broches | connecteur de nappe des signaux du pilote d'écran ; non monté sur le prototype, dont les pastilles sont nues |
| D4 |  | `V5` , `D4_2` | diode de `V5` vers `D4_2` |
| D5 |  | `D10_LCD_1` , `CO2` | diode de `D10_LCD_1` vers `CO2` |
| D6 |  | `D10_LCD_1` , `D4_2` | diode de `D10_LCD_1` vers `D4_2` |
| D10 (écran) |  | `D10_LCD_1` , `D10_LCD_2` | diode de `D10_LCD_1` vers `D10_LCD_2` |
| D11 |  | `D10_LCD_2` , `D11_2` | diode de `D10_LCD_2` vers `D11_2` |
| D12 |  | `CO1` , `D11_2` | diode de `CO1` vers `D11_2` |
| LCD1 | LCD rows | 64 broches | contacts des 64 lignes de la dalle |
| Q3 | NPN | `CONTRAST` , `CO2` , `VCC` | règle l'amplitude de la pompe de charge d'après la tension de contraste |
| R21 |  | `U8_3` , `VCC` | rappel de `U8_3` vers `VCC` |
| R22 |  | `U8_5` , `U8_3` | résistance en série entre `U8_5` et `U8_3` |
| R23 |  | `U8_10` , `U8_5` | résistance en série entre `U8_10` et `U8_5` |
| R24 |  | `U8_10` , `U8_12` | résistance en série entre `U8_10` et `U8_12` |
| R25 |  | `U8_12` , `V5` | résistance en série entre `U8_12` et `V5` |
| R26 | 10k (marqué 103) | `CONTRAST` , `CONTRAST1` | résistance en série entre `CONTRAST` et `CONTRAST1` |
| R27 | 20k (marqué 203) | `CONTRAST` , `CONTRAST2` | résistance en série entre `CONTRAST` et `CONTRAST2` |
| R28 (écran) | 39k (marqué 393) | `CONTRAST3` , `CONTRAST` | résistance en série entre `CONTRAST3` et `CONTRAST` |
| R29 | 82k (marqué 823, lecture à confirmer) | `CONTRAST4` , `CONTRAST` | résistance en série entre `CONTRAST4` et `CONTRAST` |
| R30 | 150k (marqué 154) | `CONTRAST5` , `CONTRAST` | résistance en série entre `CONTRAST5` et `CONTRAST` |
| U6 | T6A40 | 100 broches | T6A40, pilote des 64 lignes de l'écran |
| U7 | T6A23 (TCP) | 30 broches | T6A23, pilote des 128 colonnes, sur film souple |
| U8 | NJM064M | 14 broches | NJM064M, quatre amplis qui recopient les tensions de polarisation de l'écran |

Le sens des diodes de la carte écran n'a pas été relevé.

## Les pistes

| Signaux | Rôle |
|---|---|
| `A0` à `A17` (18 signaux) | ligne d'adresse du processeur vers la ROM et la RAM |
| `BAT_SENSE` | point de mesure du détecteur de piles |
| `BAT_THR` | port 1 bit 7 : change le seuil du détecteur de piles |
| `CLK_RC`, `CLK_CAP` | second réseau RC (broches 13 et 14), horloge lente probable |
| `D1_MID` | point milieu des deux diodes en série de D1 |
| `CO1` | créneau de la pompe de charge |
| `CO2` | créneau de la pompe de charge, réglé par Q3 |
| `COM1_IN`, `COM2_IN` | entrée du port link |
| `COM1_OUT`, `COM2_OUT` | sortie du port link vers son transistor |
| `CONTRAST` | tension de contraste, vers la base de Q3 |
| `CONTRAST1`, `CONTRAST2`, `CONTRAST3`, `CONTRAST4`, `CONTRAST5` | bit de contraste, port 2 |
| `CR2032-` | moins de la pile de sauvegarde |
| `D0`, `D1`, `D2`, `D3`, `D4`, `D5`, `D6`, `D7` | ligne de données entre le processeur, la ROM et la RAM |
| `DI1`, `DI2`, `DI3`, `DI4` | donnée d'écran, 4 points à la fois |
| `DIO1` | début d'image |
| `DIO2` | sortie de chaînage du pilote de lignes |
| `EIO2` | sortie de chaînage du pilote de colonnes |
| `FR` | inversion de polarité de l'écran |
| `GND` | masse logique |
| `KEY_C1`, `KEY_C2`, `KEY_C3`, `KEY_C4`, `KEY_C5`, `KEY_C6`, `KEY_L9` | groupe de touches, commandé par le port 1 |
| `KEY_L1`, `KEY_L2`, `KEY_L3`, `KEY_L4`, `KEY_L5`, `KEY_L6`, `KEY_L7`, `KEY_L8` | ligne du clavier, lue sur le port 1 |
| `LINK_BLANC` | fil blanc du link |
| `LINK_MASSE` | masse du jack |
| `LINK_ROUGE` | fil rouge du link |
| `LP` | fin de ligne de l'écran |
| `O1` à `O68` (68 signaux) | sortie du pilote de lignes vers la dalle |
| `ON` | touche ON, port 3 bit 3 |
| `OSC1`, `OSC2` | horloge du processeur |
| `RAM_CE1` | sélection de la RAM |
| `RAM_GND` | masse de la RAM, à travers D1 |
| `RESET` | sortie du détecteur U4 vers la broche 53 (probable) |
| `ROM_CE` | sélection de la ROM, commandée par la broche 58 à travers S4 |
| `ROM_OE` | lecture de la ROM |
| `RST_SENSE` | point de mesure du détecteur U4 |
| `SCP` | horloge de points de l'écran |
| `ROM_CE_CPU` | sortie de sélection de la ROM, broche 58, avant S4 |
| `CPU_61` | broche 61 : ne va qu'à l'emplacement vide U10 |
| `V1`, `V2`, `V3`, `V4` | tension de polarisation de l'écran |
| `V5` | tension négative de l'écran |
| `VBATT` | rail des piles après S1, alimente les deux détecteurs |
| `VCC` | alimentation de la logique et de la carte écran |
| `VCC2` | plus des piles après L1 et F1 |
| `VDD` | alimentation sauvegardée : processeur, RAM, ROM |
| `WE` | écriture en mémoire |
| `4xAA+` | plus des piles, avant filtre et fusible |
| `4xAA-` | moins des piles et masse du jack link |

### Pistes sans nom

17 signaux gardent un nom automatique, formé d'un repère et d'un numéro de broche : `D10_LCD_1`, `D10_LCD_2`, `D11_2`, `D2_3`, `D3_3`, `D4_2`, `F1_1`, `L3_1`, `L4_1`, `Q1_1`, `Q1_3`, `Q2_1`, `Q2_3`, `U8_10`, `U8_12`, `U8_3`, `U8_5`. Ce sont pour la plupart des noeuds internes d'un montage (base d'un transistor, point milieu d'une échelle de résistances).

## Observations sur une photo de la carte de série

Une photo annotée de la carte de série montre chaque repère et le numéro de chaque patte.

- C9 est un condensateur au tantale. Le boîtier est marqué 100 10E (100 µF, 10 V) et sa bande repère le +, côté `VBATT`. C'est le réservoir du rail des piles.
- R9 et S4 sont marqués 000 : ce sont des straps de 0 ohm. R9 court-circuite donc D9, et `VDD` est relié directement au rail des piles sur cette carte.
- U10 n'est pas monté sur la carte de la photo : on ne voit que ses cinq pastilles. Avec S4 en strap, la broche 58 du processeur commande donc directement `ROM_CE`. Il en va de même sur le prototype à mémoire flash : U10 est absent et S4 est une résistance de 0 ohm.
- U1 et U4 sont en boîtier SOT-89, trois pattes et une semelle. C'est le boîtier habituel des détecteurs de tension, avec la sortie sur la patte 1, la mesure sur la semelle et la masse sur la patte 3 : c'est ce que montre le câblage.
- Q1 et Q2 ont trois pattes : base sur la 1, masse du link sur la 2, fil du link sur la 3 à travers une résistance. Ce montage ne peut fonctionner qu'avec un NPN.

Sur la photo, les marquages des petits boîtiers sont cachés par des étiquettes. Le rattachement des trois fiches techniques se fait donc par élimination :

- `D3P` : seul boîtier à 6 pattes, c'est D1 (réseau de trois diodes Schottky RB731XN) ;
- `M1M` : diode Schottky MA3X721. Le prototype n'en porte aucune (D2 et D3 sont marquées L4, D9 n'est pas montée) ; sur la version Marketing Sample, D2 et D9 sont des M1M ;
- `BR` : Q1 et Q2. La fiche rangée sous ce marquage (MSB1218A) décrit un PNP, ce que le câblage exclut. Le marquage BR est aussi celui du 2SC2412K de rang R, un NPN : c'est lui qui convient.

## La version Marketing Sample

La version Marketing Sample de la TI-86 diffère du prototype et de la carte de série sur cinq emplacements de la carte principale :

| Repère | Marketing Sample | Prototype et carte de série |
|---|---|---|
| U10 | circuit à 5 pattes marqué Z3 | absent |
| S4 | absent | strap de 0 ohm |
| D9 | diode marquée M1M | absente |
| R9 | absente | strap de 0 ohm |
| D2 | diode marquée M1M | diode marquée L4 (BAT54) |

- Sélection de la ROM : sans S4, la broche 58 du processeur ne commande plus directement `ROM_CE`. U10, une porte logique, fabrique ce signal à partir des broches 58 et 61 (`ROM_CE_CPU` et `CPU_61`) ; la broche 61, sans usage sur les autres cartes, sert donc sur celle-ci. La référence du circuit marqué Z3 n'est pas identifiée.
- Alimentation sauvegardée : sans R9, `VDD` vient du rail des piles à travers D9, une diode Schottky MA3X721 (marquage M1M), au lieu d'un strap.
- D2 porte sur cette version le même marquage M1M que D9.

## Points réglés par des mesures sur le prototype

| Repère | Relevé | Conclusion |
|---|---|---|
| Touche ^ | la piste rejoint la via, la via rejoint le test point | la touche est sur `KEY_C1` et `KEY_L6` |
| R2 | 420 ohms en circuit | 470 ohms, comme R16 |
| S4 | résistance de 0 ohm | la broche 58 commande directement `ROM_CE` |
| U10 | absent | la broche 61 n'est reliée à rien d'utile sur cette carte |
| D9 | absent | `VDD` vient du rail des piles par R9 seule |
| R9 | 0 ohm | confirme la photo de la carte de série |
| D2, D3 | marquage L4 | BAT54, diode Schottky simple |
| Q1, Q2 | marquage BR, avec un petit 22 tourné de 90 degrés | 2SC2412K de rang R, NPN ; le 22 est un code de lot |
| U1, U4 | marquage C0 EE | même détecteur de tension aux deux endroits ; référence non retrouvée |
| C13 | 20 pF | cohérent avec une horloge de quelques MHz sur 2,7 k |
| C9 (noté D10) | marquage 100 10E, bande à droite | tantale 100 µF 10 V, le + côté `VBATT` |

La photo est celle d'une carte de série (ROM masquée Macronix). Les valeurs lues dessus peuvent différer de celles du prototype.

---
[Sommaire](README.md) | [Précédent](14_ti_basic.md) | [Suivant](16_table_des_appels_systeme.md)
