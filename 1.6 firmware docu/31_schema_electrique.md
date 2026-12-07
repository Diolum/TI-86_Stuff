# 31. Le schéma électrique, bloc par bloc

[Sommaire](README.md) | [Précédent](30_graphique.md) | [Suivant](32_affichage_du_texte.md)

Le schéma complet tient sur une seule feuille : [schema/TI86_schematics.pdf](schema/TI86_schematics.pdf), et en image [schema/TI86_schematics.png](schema/TI86_schematics.png). Il réunit les deux cartes de la calculatrice, la carte principale et la carte de l'écran, reliées par une nappe. Le cartouche porte les références des deux cartes, 9TILEOMB-30G et 9TILEOLB-30D.

La feuille est découpée en blocs encadrés, chacun avec un titre en anglais. Les signaux passent d'un bloc à l'autre par leur nom : un même nom désigne une même liaison partout sur la feuille. Les valeurs notées « ? » ne sont pas connues, les composants marqués « not fitted » ont leur place sur la carte mais ne sont pas montés.

## Le processeur

![Bloc du processeur T6A43](schema/processeur.png)

U5 est le T6A43 de Toshiba, un circuit de 80 broches qui contient un cœur Z80 et tout ce qui l'entoure : décodage de la mémoire, pagination, lecture du clavier, commande de l'écran, port link. Autour du symbole se répartissent les adresses et les données, les lignes du clavier, les sélections de la mémoire, les signaux de l'écran, ceux du link et les bits de contraste.
Le processeur n'a pas de quartz. Son horloge, environ 6 MHz, vient de R12 (2,7 k) et C13 (20 pF) sur `OSC1` et `OSC2`. Un second réseau, R10 (6,8 k) de la broche 13 à la broche 14 et C12 (1200 pF) de la broche 14 à la masse, forme un autre oscillateur RC.

Voir aussi : [chapitre 12, brochage](12_brochage_du_T6A43.md), [chapitre 6, horloges](06_alimentation_et_piles.md).

## Le clavier

![Bloc de la matrice du clavier](schema/clavier.png)

Les touches forment une matrice. Les huit lignes horizontales, `KEY_L1` à `KEY_L8`, sont lues par le processeur sur les bits 0 à 7 du port 1. Les sept colonnes, `KEY_L9` et `KEY_C1` à `KEY_C6`, sont des sorties que le programme met à la masse une à une pour choisir le groupe de touches à lire. Une touche appuyée relie sa colonne à sa ligne.
La touche ON est à part : elle relie directement le signal `ON` à la masse et se lit sur le bit 3 du port 3, ce qui lui permet de réveiller la machine éteinte.

Voir aussi : [chapitre 5, clavier](05_clavier.md), [chapitre 3, ports](03_les_ports.md).

## La RAM

![Bloc de la RAM TC551001](schema/ram.png)

U3 est une RAM statique TC551001 de 128 Ko, en boîtier TSOP de 32 broches. Elle est sélectionnée par `RAM_CE1`, venu du processeur. Sa masse n'est pas la masse générale : sa broche de masse est sur `RAM_GND`, ce qui permet de la garder alimentée seule par la pile bouton. C39 filtre le signal d'écriture `WE`.

Voir aussi : [chapitre 2, mémoire et pagination](02_memoire_et_pagination.md).

## La sauvegarde de la RAM

![Bloc de la sauvegarde de la RAM](schema/sauvegarde_ram.png)

La pile bouton CR2032 (BATT2) a son plus sur `VDD`. Le boîtier D1, trois diodes Schottky RB731XN, ramène `RAM_GND` à la masse générale par une diode, et au moins de la pile bouton par les deux autres en série. Tant que les piles AA sont là, la pile bouton ne débite pas ; quand on les retire, seule la RAM reste alimentée. C2, C36 et C14 découplent la RAM autour de cette masse séparée.
R9, une résistance de 0 ohm, relie `VBATT` à `VDD` à la place de la diode D9, qui n'est pas montée.

Voir aussi : [chapitre 6, alimentation et piles](06_alimentation_et_piles.md).

## La ROM

![Bloc de la ROM](schema/rom.png)

U2 est la ROM de 256 Ko, en boîtier PLCC de 32 broches. L'empreinte est celle de la ROM masquée des machines de série (LH532KZ9) ; le prototype étudié porte à sa place une mémoire flash AT29C020, que le chargeur de la page 0Fh sait réécrire. Les adresses hautes `A14` à `A17` viennent de la pagination du processeur.

Voir aussi : [chapitre 9, chargeur flash](09_chargeur_flash.md), [chapitre 2, pagination](02_memoire_et_pagination.md).

## La sélection de la ROM

![Bloc de la sélection de la ROM](schema/selection_rom.png)

Le circuit U10 était prévu entre la sortie `ROM_CE_CPU` du processeur (broche 58) et l'entrée `ROM_CE` de la ROM. Il n'est pas monté, et le strap S4 relie directement les deux signaux : la broche 58 sélectionne la ROM sans intermédiaire.

Voir aussi : [chapitre 15, composants](15_composants_et_pistes.md).

## La remise à zéro

![Bloc du générateur de remise à zéro](schema/remise_a_zero.png)

U4 est un détecteur de tension en boîtier SOT-89, marqué C0 EE. Il mesure, par le pont R7 (82,5 k) et R11 (1 M) filtré par C10, la tension du rail des piles `VBATT`. Sa sortie `RESET`, rappelée au plus par R8 (100 k) et ralentie par C11, va à la broche 53 du processeur. Le titre du bloc dit « probable » : ce rôle de remise à zéro tant que la tension est trop basse n'est pas confirmé par une mesure.

Voir aussi : [chapitre 19, points ouverts](19_points_a_verifier.md).

## Le détecteur de piles

![Bloc du détecteur de niveau des piles](schema/detecteur_piles.png)

U1 est le même détecteur que U4. Il mesure `VBATT` par le pont R1 (75 k) et R6 (1 M), filtré par C4, et sa sortie, rappelée par R5 (100 k) et filtrée par C3, arrive sur `KEY_L1` : le programme lit l'état des piles comme une touche.
Le seuil se règle par logiciel. Trois résistances partent du point de mesure vers `KEY_C1` (R3, 301 k), `KEY_L9` (R7b, 301 k) et `BAT_THR` (R4, 210 k) ; mettre l'un de ces signaux à la masse abaisse la tension vue par le détecteur, qui bascule alors pour une tension de piles plus élevée. `BAT_THR` est la broche 31 du processeur, sortie du bit 7 du port 1.

Voir aussi : [chapitre 6, mesure des piles](06_alimentation_et_piles.md).

## L'alimentation

![Bloc de l'alimentation principale](schema/alimentation.png)

Les quatre piles AA (BATT1) passent par la self L1 et le fusible F1 de 500 mA pour donner `VCC2`. Le strap S1 en tire le rail `VBATT`, avec le condensateur au tantale C9 de 100 µF comme réserve. Le strap S3 relie `VCC2` à `VCC`, le rail de la carte écran. La self L2 relie le moins des piles à la masse logique, C7 et C8 découplent les piles. Le strap S2, entre `VCC` et `VDD`, n'est pas monté.

Voir aussi : [chapitre 6, alimentation](06_alimentation_et_piles.md), [chapitre 15, composants](15_composants_et_pistes.md).

## Les découplages

![Bloc des découplages de la carte principale](schema/decouplage_principal.png)

Sur la carte principale, C1, C5, C34, C35 et C42 sont placés entre `VDD` et la masse, au plus près des circuits. Sur la carte écran, C21, C24 et C37 jouent le même rôle sur `VCC` (bloc « Display board decoupling »).

## Le port link

![Bloc du port link](schema/link.png)

Le jack de 2,5 mm (CONN2) porte deux fils, rouge et blanc, et une masse. Chaque fil a son entrée et sa sortie.
En sortie, `COM1_OUT` et `COM2_OUT` commandent par R28 (390 k) et R17 (470 k) les transistors NPN Q2 et Q1, qui tirent le fil à la masse à travers R2 et R16 (470 ohms). En entrée, le fil revient par R18 ou R15 (100 ohms) et par la diode Schottky D3 ou D2 sur `COM1_IN` et `COM2_IN`, rappelés au plus par R14 et R13 (10 k). Les selfs L3, L4, L5 et les condensateurs C15, C16 filtrent les parasites au ras du jack. Aucun des deux côtés ne peut pousser un fil vers le haut : c'est ce qui permet à deux calculatrices de tirer en même temps sans dommage.

Voir aussi : [chapitre 8, port link](08_port_link.md).

## La nappe

![Bloc de la nappe entre les deux cartes](schema/nappe.png)

CONN1, sur la carte principale, et CONN3, sur la carte écran, sont les deux bouts de la même nappe de 18 conducteurs. Elle transporte les alimentations (`VCC2`, `VCC`, `GND`), les données de l'écran (`DI1` à `DI4`, `SCP`, `LP`, `DIO1`, `FR`), les deux créneaux de la pompe de charge (`CO1`, `CO2`) et les cinq bits de contraste.

Voir aussi : [chapitre 7, écran](07_ecran_et_contraste.md).

## Le contraste

![Bloc du convertisseur de contraste](schema/contraste.png)

Les cinq bits de contraste du port 2 arrivent sur `CONTRAST1` à `CONTRAST5`. Chacun passe par une résistance (R26 à R30) vers un point commun, `CONTRAST`, et est filtré par un condensateur (C27 à C31). Ce petit convertisseur numérique analogique donne une tension qui commande la base de Q3 ; Q3, collecteur au plus et émetteur sur `CO2`, règle l'amplitude dont dispose la pompe de charge, donc la tension négative de l'écran, donc le contraste.

Voir aussi : [chapitre 7, contraste](07_ecran_et_contraste.md).

## La pompe de charge

![Bloc de la pompe de charge négative](schema/pompe_de_charge.png)

Un écran à cristaux liquides de ce type a besoin d'une tension négative, `V5`, que les piles ne fournissent pas. Les créneaux `CO1` et `CO2` du processeur chargent tour à tour les condensateurs C20, C19 et C38 à travers les diodes D4, D5, D6, D10, D11 et D12, ce qui fait descendre `V5` sous la masse. C18 la lisse.

Voir aussi : [chapitre 7, tensions de l'écran](07_ecran_et_contraste.md).

## La polarisation de l'écran

![Bloc de l'échelle de polarisation](schema/polarisation_ecran.png)

Entre `VCC` et `V5`, les résistances R21 à R25 forment une échelle qui donne quatre tensions intermédiaires. Les quatre amplificateurs du NJM064M (U8), alimenté lui aussi entre `VCC` et `V5`, les recopient en `V1` à `V4` pour qu'elles tiennent sous la charge de la dalle. C17 et C22 les découplent.

Voir aussi : [chapitre 7, tensions de l'écran](07_ecran_et_contraste.md).

## Le pilote des colonnes

![Bloc du pilote de colonnes T6A23](schema/pilote_colonnes.png)

U7, le T6A23, est monté sur son film souple (TCP) et commande les 128 colonnes de la dalle. Il reçoit les points quatre par quatre sur `DI1` à `DI4`, au rythme de `SCP`, et les applique tous ensemble à chaque impulsion `LP`. Il reçoit aussi `FR` et les tensions de polarisation. CONN4 est une rangée de 16 pastilles de test qui reprend ses signaux.

Voir aussi : [chapitre 7, pilotes de l'écran](07_ecran_et_contraste.md).

## Le pilote des lignes

![Bloc du pilote de lignes T6A40](schema/pilote_lignes.png)

U6, le T6A40, commande les 64 lignes. `DIO1` marque la première ligne d'une image, puis chaque `LP` fait avancer la ligne active d'un cran. Ses sorties `O1` à `O64` vont aux 64 contacts de la dalle, représentés à droite par LCD1.

Voir aussi : [chapitre 7, pilotes de l'écran](07_ecran_et_contraste.md).

## Du schéma au code

Plusieurs blocs se retrouvent directement dans le code de la ROM : le clavier (port 1, [chapitre 5](05_clavier.md)), le détecteur de piles lu comme une touche ([chapitre 6](06_alimentation_et_piles.md)), le contraste (port 2, [chapitre 7](07_ecran_et_contraste.md)), le port link (port 7, [chapitre 8](08_port_link.md)) et la sélection de la mémoire ([chapitre 2](02_memoire_et_pagination.md)). Le rôle de chaque composant est repris en tableau au [chapitre 15](15_composants_et_pistes.md), et les points que le schéma ne tranche pas sont au [chapitre 19](19_points_a_verifier.md).

---
[Sommaire](README.md) | [Précédent](30_graphique.md) | [Suivant](32_affichage_du_texte.md)
