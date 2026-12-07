# 19. Points ouverts et contrôles de la carte

[Sommaire](README.md) | [Précédent](18_index_des_routines.md) | [Suivant](20_carte_de_la_memoire.md)

Les coordonnées sont en millimètres, origine en bas à gauche du relevé de la carte.

## Points ouverts

Aucune liaison de la carte n'est douteuse. Quatre points restent sans réponse, et aucun ne se règle à l'ohmmètre.

### 1. Les hypothèses à confirmer sous tension

Ces mesures demandent une carte alimentée et restent à faire.

- RESET : la broche 53 du processeur est pilotée par la sortie du détecteur U4. Ce rôle est probable et reste à prouver. La mesure se fait au voltmètre sur le test point `RESET`, en (41,99 ; 94,93).
- Second oscillateur : R10 entre les broches 13 et 14, C12 de la broche 14 à la masse. Le rôle d'horloge lente est probable. La mesure se fait à l'oscilloscope sur les test points `CLK_RC` (70,72 ; 101,68) et `CLK_CAP` (68,58 ; 110,81).

![Sous tension](images/6_sous_tension.jpg)

### 2. La référence des détecteurs U1 et U4

Les deux portent le même marquage, C0 EE, en boîtier SOT-89. C'est donc le même détecteur de tension aux deux endroits, et ce sont les résistances autour qui fixent chaque seuil. La référence exacte n'est pas retrouvée : les tables de marquage consultées ne donnent aucun détecteur SOT-89 marqué C0.

### 3. La broche 61 du processeur

Elle ne va qu'à la pastille 2 de l'emplacement U10, qui est vide. Elle est donc sans emploi sur cette carte, et son rôle reste inconnu.

### 4. La valeur 80h des ports 5 et 6

À chaque touche, `_getkey` range le code de la touche en `8000h` avec le port 6 à `80h` (`0A:695Fh`, [chapitre 3](03_les_ports.md#où-va-lécriture-en-8000h)). La puce choisie par cette valeur n'est pas connue. La mesure se fait à l'analyseur logique sur `ROM_CE_CPU` (broche 58), `RAM_CE1` (broche 59) et `WE` (broche 62) pendant l'appui sur une touche : si aucune des deux sélections ne descend pendant l'écriture, la valeur `80h` ne choisit aucune puce de la carte.

## Points réglés par des mesures sur le prototype

| Point | Relevé | Conséquence |
|---|---|---|
| Touche ^ | la piste `KEY_L6` rejoint la via, et la via rejoint le test point par une piste | piste prolongée de 0,7 mm jusqu'à la via ; le signal `KEY_CARET` disparaît, la touche est sur `KEY_C1` et `KEY_L6` |
| R2 | 420 ohms en circuit | 470 ohms, comme R16 |
| S4 | résistance de 0 ohm | la broche 58 commande directement `ROM_CE` ; son signal s'appelle `ROM_CE_CPU` avant S4 |
| U10 | absent | noté non monté |
| D9 | absent | noté non monté ; `VDD` vient du rail des piles par R9 seule |
| R9 | 0 ohm | confirme la photo de la carte de série |
| D2, D3 | marquage L4 | BAT54, diode Schottky simple |
| Q1, Q2 | marquage BR, avec un petit 22 tourné de 90 degrés | 2SC2412K de rang R, un NPN, comme le montage l'impose ; le 22 est un code de lot |
| U1, U4 | marquage C0 EE | même détecteur aux deux endroits, référence non retrouvée |
| C13 | 20 pF | cohérent avec une horloge de quelques MHz sur R12 de 2,7 k |
| C9, noté D10 sur le dessin | marquage 100 10E, bande à droite | tantale 100 µF 10 V, lecture la plus probable du marquage pour un boîtier de 7,3 mm ; le + est côté `VBATT` |



## Vias et test points sur les scans

Règle de lecture : un rond avec un trou est une via, une pastille complètement unie est un test point.

### La carte écran

- 137 des 138 ronds de cuivre ont un trou : ce sont des vias.
- Le dernier, en (8,78 ; 141,67), est un trou nu de 1,3 mm, sans cuivre autour.
- Le plan de masse a une via de plus en (66,18 ; 154,14), où les deux faces sont à la masse.
- La carte n'a aucune pastille ronde pleine.

![Carte écran](images/7_controle_carte_ecran.jpg)

### Les pastilles pleines de la carte principale

Les 88 pastilles pleines (48 dessus, 40 dessous) n'ont de trou sur aucun des deux scans : ce sont des test points.

253 ronds ont un trou et sont des vias. Le scan du dessous ne montre aucun autre trou.

![Pastilles pleines](images/8_controle_pastilles_pleines.jpg)

### Deux test points voisins d'une piste

- D1 et A15 : le rond en (51,04 ; 69,86) est un test point. Il ne descend pas sur la piste `A15`. Le signal qu'il porte avec les pattes 1 et 4 de D1 s'appelle `D1_MID` : c'est le point milieu des deux diodes en série qui ramènent la masse de la RAM vers le moins de la pile bouton.
- Broche 14 et KEY_L4 : le rond en (68,58 ; 110,81) est un test point. La broche 14, R10 et C12 forment le signal `CLK_CAP`, séparé de `KEY_L4`. Celle-ci va d'un seul tenant jusqu'à la broche 19.

## Valeurs tirées de relevés antérieurs

Condensateurs mesurés (relevé manuscrit, composants dessoudés) : C1 127 nF, C2 127 nF, C3 129 pF, C4 115 pF, C5 126 nF, C7 1097 pF, C8 120 pF, C10 120 pF, C11 120 pF, C12 1107 pF, C14 133 nF, C15 200 pF, C16 222 pF, C34 182 pF, C35 121 pF, C36 120 pF, C39 137 pF, C42 134 nF. Les valeurs du schéma en sont des arrondis. C13 et C9 ne sont pas mesurés. Les selfs mesurent 1 ohm ; leur inductance n'est pas connue.

Résistances : les marquages lisibles sur la photo confirment le schéma (R7 près de U1 : 3013, soit 301 k ; R7 près de U4 : 8252, soit 82,5 k ; R28 : 39x). R9 et S4 sont à 0 ohm, sur la photo comme sur le prototype, et R2 vaut 470 ohms.

La sérigraphie porte deux fois le repère R7. Dans le schéma, la résistance de 301 k placée près de U1 est nommée R7b.

---
[Sommaire](README.md) | [Précédent](18_index_des_routines.md) | [Suivant](20_carte_de_la_memoire.md)
