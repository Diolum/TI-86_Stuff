# 12. Brochage du T6A43

[Sommaire](README.md) | [Précédent](11_touches_cachees_et_programmes.md) | [Suivant](13_programmes_assembleur.md)

Le brochage vient de trois sources : le cuivre de la carte, une vue du processeur avec les broches nommées, et le code. La broche 1 est en bas de la colonne de droite, la numérotation tourne dans le sens inverse des aiguilles d'une montre.

| Broches | Signal sur la carte | Rôle | Confirmé par le code |
|---|---|---|---|
| 1 à 3 | `A2`, `A1`, `A0` | adresses | |
| 4 à 11 | `D7` à `D0` | données | |
| 12 | `GND` | masse | |
| 13 | `CLK_RC` | second réseau RC (R10, C12), horloge lente probable | |
| 14 | `CLK_CAP` | autre broche du second réseau RC : R10 vers la broche 13, C12 vers la masse | |
| 15 | `ON` | touche ON | oui, bit 3 du port 3 |
| 16 à 23 | `KEY_L1` à `KEY_L8` | lignes du clavier | oui, port 1 lu |
| 24 | `KEY_L9` | groupe des flèches | oui, bit 0 du port 1 écrit |
| 25 à 30 | `KEY_C1` à `KEY_C6` | groupes de touches | oui, bits 1 à 6 |
| 31 | `BAT_THR` | seuil du détecteur de piles | oui, bit 7 du port 1 écrit |
| 32 | `VDD` | alimentation sauvegardée | |
| 33 à 37 | `CONTRAST5` à `CONTRAST1` | contraste | port 2, ordre des bits non vérifié |
| 38, 39 | `CO2`, `CO1` | pompe de charge de la tension négative de l'écran | |
| 40 à 47 | `FR`, `DIO1`, `LP`, `SCP`, `DI4` à `DI1` | signaux de l'écran | produits par le matériel |
| 48 | `ROM_OE` | lecture de la ROM | |
| 49, 52 | `GND` | masse | |
| 50, 51 | `OSC1`, `OSC2` | horloge du processeur, environ 6 MHz, réglée par R12 (2,7 k) et C13 (20 pF) | |
| 53 | `RESET` | sortie du détecteur U4 | non, rôle probable |
| 54, 55 | `COM1_IN`, `COM2_IN` | link, entrées rouge et blanc | port 7, ordre déduit |
| 56, 57 | `COM1_OUT`, `COM2_OUT` | link, sorties rouge et blanc | port 7, ordre déduit |
| 58 | `ROM_CE_CPU` | sélection de la ROM : va à `ROM_CE` par la résistance de 0 ohm S4, U10 n'étant pas monté | carte, vérifié sur le prototype |
| 61 | `CPU_61` | ne va qu'à l'emplacement U10, qui est vide : sans emploi sur cette carte, rôle non identifié | |
| 59 | `RAM_CE1` | sélection de la RAM | |
| 62 | `WE` | écriture | |
| 60, 63, 64 | | non reliées | |
| 65 à 71 | `A17` à `A11` | adresses | |
| 72 | `VDD` | alimentation | |
| 73 à 80 | `A10` à `A3` | adresses | |

## Signaux nommés d'après leur rôle

| Nom | Ce que c'est |
|---|---|
| `BAT_THR` | broche 31 du T6A43, bit 7 du port 1, vers R4 |
| `BAT_SENSE` | point de mesure du détecteur de piles U1 (pont R1, R6, avec R3, R4, R7b) |
| `RESET` | sortie du détecteur U4 vers la broche 53, avec R8 et C11 ; rôle probable, non démontré par le code |
| `RST_SENSE` | point de mesure de U4 (pont R7, R11, avec C10) |
| `VBATT` | rail des piles après L1, F1 et S1, qui alimente les deux détecteurs |
| `CLK_RC` | broche 13 du T6A43, second réseau RC |
| `CLK_CAP` | broche 14 du T6A43, avec R10 et C12 |
| `D1_MID` | point milieu des deux diodes de D1 vers le moins de la pile bouton |

---
[Sommaire](README.md) | [Précédent](11_touches_cachees_et_programmes.md) | [Suivant](13_programmes_assembleur.md)
