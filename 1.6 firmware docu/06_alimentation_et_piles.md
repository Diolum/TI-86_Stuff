# 6. Alimentation, piles, arrêt et réveil

[Sommaire](README.md) | [Précédent](05_clavier.md) | [Suivant](07_ecran_et_contraste.md)

## Mesure des piles

Le détecteur de tension U1 a sa sortie sur la ligne `KEY_L1` (bit 0 lu). Son seuil dépend de trois résistances que le processeur met à la masse par des sorties du port 1.

| Où | Ce qui est écrit | Résistances mises à la masse | Suite |
|---|---|---|---|
| `0CDCh`, au réveil | `F8h` (bits 0, 1, 2 à 0) | R7b par `KEY_L9`, R3 par `KEY_C1` | bit 0 lu à 0 : la routine ne revient pas ; l'écran est effacé (`3E00h`), l'avertissement « Your batteries are low. Recommend change of batteries. » s'écrit (`3E06h`, puis `09:5360h`), et le réveil continue en `0D51h` |
| `00B2h`, à chaque interruption d'horloge si le bit 6 de `(IY+30)` est mis | `7Fh` (bit 7 à 0) | R4 par la broche 31 | relu à l'interruption suivante en `0077h` ; bit 0 à 0 : extinction immédiate par `0C67h` |

Conséquence pour le brochage : la broche 31 du T6A43 est la sortie du bit 7 du port 1. Elle suit les broches 24 à 30 (bits 0 à 6) et aucun groupe de touches n'y est relié.

![Avertissement des piles faibles](images/06_piles_faibles.png)

*L'avertissement des piles faibles, écrit lignes 1, 2, 4, 5 et 6 (`09:5360h`). L'entrée système `5398h` y mène aussi : le programme PILES du [chapitre 41](41_curiosites.md) l'affiche à la demande.*

## Arrêt et réveil

Arrêt (`0C23h` à `0C65h`) : sauvegarde de l'état, puis en `0C4Ah` calcul d'une somme de contrôle de la RAM (`0E17h`) rangée en `C1D8h`, ou la marque `A55Ah` quand l'arrêt vient de piles faibles (`0C67h`, qui écrit aussi 0 sur le port 6). Ensuite `OUT (03),01h` et boucle `HALT`.

Touche ON (`0BDEh`) : le bit 3 du port 3 doit rester stable pendant `097Ah` lectures. Puis lecture du port 6 : s'il vaut 0, la machine était arrêtée et part en `0CFDh` ou `0E6Ch`.

### Réveil (`0CFDh`)
1. `OUT (04),56h` ; `OUT (06),41h` ; `OUT (03),00h`.
2. Si `C1D8h` contient `A55Ah` : reprise directe, contraste remis (`0D74h`).
3. Sinon nouvelle somme de la RAM : égale, reprise en `0C7Bh` ; différente, effacement de `C000h` à `FFFFh` et réinitialisation complète. C'est le cas « Mem cleared » (texte en `2623h`).

![Mem cleared](images/06_mem_cleared.png)

*Après l'effacement de la RAM : « Mem cleared » et « Defaults set ». La remise à zéro volontaire (2nd MEM, RESET) mène au même écran.*

Port 4 : `57h` en marche, `56h` au réveil, `16h` pendant l'écriture de la flash, et de nouveau `56h` après chaque bloc écrit, jusqu'au redémarrage ([chapitre 9](09_chargeur_flash.md)). Le rôle de chaque bit n'est pas établi.

## Comment la RAM est gardée

Le plus de la pile bouton est en permanence sur `VDD`. La particularité est du côté de la masse : la RAM a sa propre masse, `RAM_GND`, qui ne rejoint la masse générale qu'à travers une diode de D1. Vers le moins de la pile bouton, elle passe par les deux autres diodes de D1 en série ; leur point milieu, `D1_MID`, n'a qu'un test point.

- Piles AA en place : le courant de la RAM retourne à la masse générale par une seule diode. La pile bouton ne débite pas : son moins se retrouve plus haut que la masse de la RAM, et ses deux diodes sont bloquées.
- Piles AA retirées : la masse générale n'est plus reliée à rien. Seule la RAM garde un chemin de retour, vers la pile bouton. Le processeur et la ROM, eux, ne sont plus alimentés.

C2, C36 et C14 découplent la RAM autour de cette masse particulière. Cette lecture repose sur le câblage relevé ; le sens exact de chaque diode dans le boîtier reste à confirmer sur la fiche technique.

## Les horloges

Le T6A43 n'a pas de quartz : sa cadence vient de deux réseaux résistance et condensateur.

- `OSC1` et `OSC2` (broches 50 et 51), avec R12 (2,7 k) et C13 (20 pF) : c'est l'horloge du processeur, environ 6 MHz. Sans C13, la fréquence monte et la calculatrice va presque deux fois plus vite. Cette information vient de l'observation de la carte ; le code ne la donne pas.
- Broches 13 et 14, avec R10 (6,8 k) et C12 (1200 pF) : R10 relie la broche 13 (`CLK_RC`) à la broche 14 (`CLK_CAP`), et C12 va de la broche 14 à la masse. C'est le montage classique d'un second oscillateur RC. Le plus plausible est qu'il cadence l'horloge lente (interruption périodique, extinction automatique), mais rien dans le code ne le prouve.

Le rond de cuivre voisin de la broche 14 est un test point : la broche 14 n'est pas reliée à la ligne de clavier `KEY_L4`, qui passe juste à côté.

---
[Sommaire](README.md) | [Précédent](05_clavier.md) | [Suivant](07_ecran_et_contraste.md)
