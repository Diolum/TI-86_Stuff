# 2. Mémoire et pagination

[Sommaire](README.md) | [Précédent](01_vue_d_ensemble.md) | [Suivant](03_les_ports.md)

| Adresses CPU | Contenu | Choisi par |
|---|---|---|
| `0000h` à `3FFFh` | page 0 de la ROM, toujours présente | |
| `4000h` à `7FFFh` | une page de ROM (0 à 15), ou de RAM si le bit 6 est mis | port 5 |
| `8000h` à `BFFFh` | une page de RAM ou de ROM | port 6 |
| `C000h` à `FFFFh` | page 0 de la RAM : variables système, pile, écran en `FC00h` | |

Les bits 7 et 6 de la valeur écrite sur le port 5 ou 6 disent ce que montre la fenêtre. La ROM en emploie trois combinaisons :

| Bits 7 et 6 | Exemple | Fenêtre |
|---|---|---|
| 00 | `0Ah` | page de ROM, numéro dans les bits 3 à 0 |
| 01 | `41h` | page de RAM, numéro dans les bits 2 à 0 |
| 11 | `CFh` | page de ROM ouverte à l'écriture, pendant la programmation de la flash ([chapitre 9](09_chargeur_flash.md)) |
| 10 | `80h` | un seul usage, à la sortie de `_getkey` ([chapitre 3](03_les_ports.md#port-6--page-visible-de-8000h-à-bfffh)) |

### Appels entre pages

Une routine d'une autre page s'appelle par un relais de 6 octets : `CALL 28EEh` suivi de l'adresse (2 octets) et du numéro de page (1 octet). Exemple en `3DCAh` : `CD EE 28 4D 76 01`, soit la routine `764Dh` de la page 1.

- `28EEh` lit ces 3 octets derrière son adresse de retour, range la page courante (lue sur le port 5) et l'adresse `2913h` sur la pile, écrit la nouvelle page sur le port 5 et saute à la routine.
- Au `RET` de la routine, `2913h` remet l'ancienne page sur le port 5 et revient à l'appelant.
- `291Bh` est une variante utilisée de la même façon.
- La page 0 contient une table de ces relais de `3D00h` à `3FFFh` environ : c'est par elle que le code de la page 0 atteint les autres pages. Les fichiers `.asm` donnent la cible en commentaire (`appel inter-pages -> 01:764D`).

Autres accès directs au port 5 : `05C5h`, `06FFh`, `0F44h` sauvent la page, en mettent une autre le temps d'un appel, puis la remettent.

La carte complète (ROM page par page, RAM, adresses sur trois octets, table des variables) est au [chapitre 20](20_carte_de_la_memoire.md).

## Variables système relevées

| Adresse | Rôle |
|---|---|
| `C000h` | dernier code de touche brut |
| `C001h` à `C004h` | touche précédente, anti-rebond, répétition |
| `C008h` | contraste |
| `C00Ch` | pile sauvée à l'arrêt |
| `C00Fh`, `C010h` | position du curseur texte |
| `C1B4h` | numéro de l'écran courant |
| `C1D8h` | somme de contrôle de la RAM, ou marque `A55Ah` |
| `C3E5h` | base des drapeaux système (registre IY) |
| `D2FDh`, `D2FEh` | somme et code de la routine utilisateur sous interruption |
| `FC00h` | mémoire d'écran |

---
[Sommaire](README.md) | [Précédent](01_vue_d_ensemble.md) | [Suivant](03_les_ports.md)
