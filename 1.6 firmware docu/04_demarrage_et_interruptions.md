# 4. Démarrage et interruptions

[Sommaire](README.md) | [Précédent](03_les_ports.md) | [Suivant](05_clavier.md)

## Démarrage

1. `OUT (04),57h`, puis saut en `0E4Ah`.
2. Petite attente, pile en `FBCEh`.
3. `OUT (04),57h` ; `OUT (00),7Ch` (écran en `FC00h`) ; mode d'interruption 1 ; `OUT (02),0Ah` (contraste par défaut) ; `OUT (07),C0h` (link au repos) ; `OUT (03),00h` puis `01h` ; `EI` ; `HALT`.

La machine attend donc la touche ON, seule interruption autorisée à ce moment.

## La routine d'interruption

Le processeur tourne en mode d'interruption 1 : toute interruption saute en `0038h`. La routine commence par passer sur le second jeu de registres (`EX AF,AF'` et `EXX`), ce qui lui évite de sauvegarder les registres du programme interrompu.

1. Routine utilisateur. Si le bit 2 de `(IY+35)` est mis, le code soustrait de l'octet `D2FDh` les octets `D2FEh`, `D325h`, `D34Dh`, `D375h`, `D39Dh` et `D3C5h`. Si le résultat est nul, il appelle la routine placée en `D2FEh` ; sinon il efface le bit. C'est le point d'entrée prévu pour un programme assembleur qui veut tourner sous interruption, protégé par cette somme de contrôle (voir le [chapitre 17](17_extensions_et_programmes_officiels.md)).
2. Source. `IN A,(03)` dit d'où vient l'interruption : bit 0 pour la touche ON, bit 1 pour l'horloge.
3. Touche ON (`008Fh`) : appel de `0BDEh`, qui traite l'appui (voir le [chapitre 6](06_alimentation_et_piles.md)), puis acquittement par `OUT (03),0Ah`.
4. Horloge (`0096h`), dans cet ordre :

   - si `indicRun` (bit 0 de `(IY+18)`) est mis, `012Ah` fait tourner l'indicateur d'activité dans le coin de l'écran ([chapitre 32](32_affichage_du_texte.md)) ;
   - sauf si le bit 2 de `(IY+18)` est mis, `01A1h` lit le clavier ([chapitre 5](05_clavier.md)) ;
   - si `curAble` (bit 2 de `(IY+12)`) est mis, le relais `3FB0h` mène à `01:4499h`, qui fait clignoter le curseur : le compteur `C00Eh` descend d'une unité à chaque passage et, à zéro, le curseur est effacé ou redessiné selon `curOn` (bit 3) ;
   - `0170h` tient deux compteurs : `C00Bh`, qui descend jusqu'à zéro et sert d'attente au reste du système (`0194h` attend sur lui), et le compteur d'extinction automatique, décrit plus bas ;
   - acquittement par `OUT (03),09h`.

5. Contrôle des piles. Avant de rendre la main, si le bit 6 de `(IY+30)` est mis, la routine lit le port 1 : la mesure des piles préparée au passage précédent arrive sur le bit 0. S'il vaut 0, les piles sont trop faibles et la machine s'éteint par `0C67h`. Le port 1 est ensuite remis à `FFh`, et, au passage de l'horloge, `7Fh` y est écrit pour préparer la mesure suivante.
6. Fin : `OUT (03),0Bh`, retour au premier jeu de registres, `EI`, `RETI`.

### L'extinction automatique

Elle n'est active que si les bits 2 et 3 de `(IY+8)` sont mis tous les deux. Le compteur est un mot de 16 bits en `C009h` : il descend d'une unité à chaque interruption d'horloge. Quand il atteint zéro, la routine baisse le bit 3, lève le bit 4 de `(IY+8)` et saute à `0C34h`, qui éteint la machine. Plusieurs routines relancent le compteur par `019Bh`, qui écrit `A1h` dans son octet haut : la lecture des touches de `_getkey` (`0A:6920h`), le réveil (`0C72h`) et plusieurs étapes du link (page 09h). Sans activité, la calculatrice s'éteint donc au bout d'environ 41 000 interruptions. La fréquence de l'horloge n'étant pas connue avec précision, cette durée n'est pas convertie en minutes.

Valeurs écrites sur le port 3 : `00h` tout coupé, `01h` ON seule (machine éteinte), `0Bh` marche normale (ON, horloge, écran allumé), `08h` écran allumé sans interruption, `09h` et `0Ah` acquittements, `02h` horloge seule.

---
[Sommaire](README.md) | [Précédent](03_les_ports.md) | [Suivant](05_clavier.md)
