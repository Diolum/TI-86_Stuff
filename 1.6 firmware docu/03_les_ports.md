# 3. Les huit ports, un par un

[Sommaire](README.md) | [Précédent](02_memoire_et_pagination.md) | [Suivant](04_demarrage_et_interruptions.md)

Chaque port est décrit avec ce que la ROM y écrit, ce qu'elle y lit, et la confiance qu'on peut avoir. « Lu dans le code » veut dire que l'instruction figure dans le désassemblage ; « déduit » que le sens vient du contexte.

## Port 0 : adresse de la mémoire d'écran

- Écriture seulement. La valeur est l'octet haut de l'adresse où le contrôleur d'écran va chercher l'image.
- La ROM n'écrit que `7Ch`, ce qui place l'écran en `FC00h`, et une seule fois, au démarrage (`0E64h`). Le chargeur flash contient une autre écriture de cette valeur (page 0Fh, `459Bh`), qu'aucune instruction n'appelle.
- Un programme peut y écrire autre chose pour afficher une autre zone de mémoire sans rien copier.

![La RAM vue par l'écran](images/41_ram_1.png)

*Le port 0 à 0 : l'écran montre la RAM à partir de C000h, un point par bit (programme RAM du [chapitre 41](41_curiosites.md)).*

## Port 1 : clavier, et mesure des piles

- Écriture : un bit par sortie, 0 = sortie tirée à la masse. Bits 0 à 6 : les sept groupes de touches (`KEY_L9`, `KEY_C1` à `KEY_C6`, broches 24 à 30). Bit 7 : `BAT_THR` (broche 31), qui ne va à aucune touche mais au détecteur de piles.
- Lecture : un bit par ligne, 0 = touche appuyée. Bits 0 à 7 : `KEY_L1` à `KEY_L8` (broches 16 à 23). Le bit 0 reçoit aussi la sortie du détecteur de piles.
- Valeurs écrites par la ROM : `FFh` repos, `80h` tous les groupes à la fois, `FEh` décalé pour un groupe, `F8h` et `7Fh` pour la mesure des piles.
- Détail : chapitres 5 et 6.

## Port 2 : contraste

- Écriture seulement, valeur de 0 (clair) à `1Fh` (sombre), 5 bits utiles.
- Sorties `CONTRAST1` à `CONTRAST5` (broches 37 à 33), converties en tension par R26 à R30 sur la carte écran.
- Détail : chapitre 7.

## Port 3 : interruptions, touche ON, allumage de l'écran

- Lecture : bit 0 = une interruption ON est en attente ; bit 1 = une interruption d'horloge est en attente ; bit 3 = état de la touche ON (0 = appuyée).
- Écriture : bit 0 = autoriser l'interruption ON ; bit 1 = autoriser l'interruption d'horloge ; bit 3 = écran allumé. Écrire un bit d'autorisation à 0 puis à 1 acquitte l'interruption correspondante.
- Valeurs écrites par la ROM : `00h`, `01h` (machine éteinte, seule ON réveille), `02h`, `08h`, `09h` et `0Ah` (acquittements), `0Bh` (marche normale).
- Le rôle du bit 2 n'apparaît pas dans le code lu.

## Port 4 : alimentation et horloge

- Écriture seulement dans le code lu. Trois valeurs : `57h` en marche (démarrage), `56h` au réveil, `16h` pendant l'écriture de la flash.
- Entre `57h` et `56h` seul le bit 0 change ; entre `56h` et `16h` seul le bit 6. Le code ne suffit pas à établir le rôle de chaque bit : ce port règle la cadence de l'interruption d'horloge et le mode d'alimentation, sans plus de précision ici.

## Port 5 : page visible de 4000h à 7FFFh

- Écriture : bits 0 à 3 = numéro de page ; bit 6 = RAM au lieu de ROM.
- Lecture : la valeur courante, que les routines sauvent avant de changer de page.
- Pendant l'écriture de la flash, le chargeur met en plus les bits 6 et 7 (`page OR C0h`).

## Port 6 : page visible de 8000h à BFFFh

- Même format que le port 5. `40h` + n donne la page n de la RAM (l'autotest parcourt 0 à 7).
- La ROM écrit `41h` au réveil et `00h` à l'arrêt ; lire 0 sert à savoir que la machine était éteinte.
- La valeur `80h` n'apparaît qu'à un endroit : la sortie de `_getkey` (`0A:694Ah` à `6966h`). Le code de touche converti y est rangé en `8000h` le temps d'une écriture, le port 6 étant à `80h`, puis l'ancienne valeur du port est remise (`0A:6957h`, `695Ch`, `695Fh`, `6963h`). Tous les chemins de la conversion passent par là : touche seule, touche après [2nd], touche après [ALPHA]. Chaque touche lue par `_getkey` donne donc une écriture à cette adresse.

### Où va l'écriture en 8000h

Le code écarte deux des lectures possibles.

- La page 0 de la RAM : l'écriture tomberait en `C000h`, la case où l'interruption range le code brut du clavier (`0238h`) et que la routine `0245h` lit au tour suivant de `_getkey` (`0A:68CDh`). Chaque touche serait suivie d'une seconde, fantôme : `kEnter` (`06h`) relu comme un code brut, par exemple. La calculatrice ne se comporte pas ainsi.
- La page 0 de la ROM ouverte à l'écriture : le chargeur de la flash écrit sans aucune séquence de déverrouillage ([chapitre 9](09_chargeur_flash.md)), donc la puce n'a pas de protection logicielle active. Un octet écrit seul ouvrirait le chargement du secteur `0000h` à `00FFh`, et les 255 autres octets du secteur seraient perdus (la fiche de l'AT29C020 les dit indéterminés après la programmation). Ce secteur porte le démarrage et le vecteur d'interruption `0038h` : la première touche rendrait la calculatrice inutilisable.

Restent les lectures qui laissent intact le contenu des deux puces : aucune puce n'est choisie et l'octet ne fait que passer sur le bus, ou la ROM est choisie sans que l'écriture lui parvienne (le chargeur, lui, passe aussi le port 4 à `16h` avant d'écrire). Les deux seules sélections de puce relevées sur le T6A43 vont à la ROM (`ROM_CE_CPU`, broche 58) et à la RAM (`RAM_CE1`, broche 59). Une écriture qui ne modifie rien sur la carte ne sert qu'à un appareil qui observe le bus : un banc de test ou une sonde de développement qui relèverait les touches tapées est l'explication la plus simple, sans preuve dans le code. La mesure qui tranche est au [chapitre 19](19_points_a_verifier.md).

## Port 7 : port link

- Lecture : bit 0 = fil rouge, bit 1 = fil blanc, 1 = au repos.
- Écriture : `C0h` repos, `D4h` tire le rouge, `E8h` tire le blanc, `FCh` tire les deux.
- Détail : chapitre 8.

---
[Sommaire](README.md) | [Précédent](02_memoire_et_pagination.md) | [Suivant](04_demarrage_et_interruptions.md)
