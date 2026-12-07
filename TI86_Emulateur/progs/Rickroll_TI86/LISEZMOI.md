# RICKROLL pour la TI-86

Un programme assembleur qui fait tourner le GIF en boucle sur l'écran de la TI-86, en 4 niveaux de gris, jusqu'à un appui sur ON. Le GIF est montré sur toute sa hauteur : 64 x 64 points au milieu de l'écran, entre deux bandes blanches. Les 54 images passent à la vitesse du GIF, 25 images par seconde, soit un tour en 2,16 s.

L'aperçu `apercu.mp4` est l'écran de la calculatrice enregistré pendant deux tours, gris compris.

## Contenu

| Fichier | Rôle |
|---|---|
| `programme/RICKROLL.86g` | le programme et ses images, en un seul fichier à envoyer |
| `programme/RICKROLL.86p`, `programme/RICKD.86s` | les deux mêmes variables, chacune dans son fichier : le programme `RICKROLL` (839 octets) et la chaîne `RICKD` (21 352 octets) qui porte les images compressées |
| `apercu.mp4` | l'écran de la calculatrice pendant deux tours |
| `sources/rick.asm` | le programme Z80 : lancement, interruption et gris, décodage, sortie |
| `sources/images_rr.py` | du GIF aux images de 64 x 64 points en 4 niveaux de gris |
| `sources/enc_rr.py` | la compression des images et son décodeur de référence |
| `sources/build_rr.py` | enchaîne tout, vérifie le flux et écrit les fichiers de la calculatrice |
| `sources/z80asm.py`, `ti86file.py` | l'assembleur Z80 et l'écriture des fichiers 86 |
| `verification/Prg.java`, `verif_rr.py` | pilotage de la calculatrice émulée et comparaison de chaque écran montré à l'image attendue |

## Envoyer et lancer

`RICKROLL.86g` s'envoie comme n'importe quel groupe de variables (TI-Graph Link, TiLP). Les deux variables prennent environ 22 200 octets de mémoire. Le programme n'emprunte rien d'autre : il travaille dans la zone réservée aux programmes assembleur.

Avec Bad Apple sur la calculatrice, la place manque : il faut d'abord effacer `BAPD` et `BAPE` (2nd MEM, DELET).

Sur l'écran principal : `Asm(` se trouve dans le catalogue (2nd CUSTOM), puis PRGM et NAMES donnent `RICKROLL`. La ligne `Asm(RICKROLL)` se valide par ENTER. ON arrête l'animation et ramène à l'écran principal, qui affiche `Done`. Les variables, les réglages et la mémoire libre sont ceux d'avant le lancement. 2nd ENTRY puis ENTER relance l'animation.

Si les gris se distinguent mal, le contraste (2nd et les flèches haut et bas) les rend plus nets.

| Message au lancement | Cause |
|---|---|
| `RICKD manque : envoyer aussi la variable RICKD.` | la chaîne des images n'est pas sur la calculatrice |
| `RICKD ne va pas avec ce programme.` | une chaîne `RICKD` qui ne vient pas de ce programme |

## Comment ça marche

### Les images

Chaque image du GIF (640 x 640) est réduite à 64 x 64 points par moyenne de surface. La clarté retenue est la luminance plus trois fois l'excès de bleu sur le rouge : le vitrail du fond, bleuté, part au blanc, alors que la peau et les cheveux, plus rouges que bleus, gardent leur valeur. Le personnage se détache ainsi sur un fond propre. L'image est ensuite accentuée, puis ramenée à 4 niveaux par simple arrondi, sans tramage : des aplats nets, qui ne grouillent pas d'une image à l'autre. Un point isolé entouré de quatre voisins d'un même autre niveau prend leur niveau.

### Les gris

Chaque écran est fait de deux plans de 1 Ko, un plan foncé et un plan clair. L'interruption d'horloge, environ 200 fois par seconde, montre le plan foncé deux fois sur trois et le plan clair une fois sur trois. Un point vaut donc blanc, gris clair (plan clair seul), gris foncé (plan foncé seul) ou noir. Une nouvelle image ne remplace l'ancienne qu'au début d'un cycle de trois, pour que chaque cycle montre les deux plans d'une même image. Une image dure donc 6 ou 9 tops d'horloge, 8 en moyenne, soit les 40 ms du GIF.

### La compression

Une image tassée fait 1024 octets (le plan foncé, 64 lignes de 8 octets, puis le plan clair). Le programme a deux tampons tassés : chaque image se décode par-dessus l'avant-dernière, en gardant ce qui n'a pas bougé, en copiant des morceaux de l'image précédente ou de ce qu'elle a déjà écrit, et en prenant le reste tel quel dans le flux. Le codeur choisit pour chaque image la suite d'opérations la plus courte. Les 54 images tiennent en 21 342 octets, 378 par image en moyenne au lieu de 1024.

Les images sont lues directement dans `RICKD`, sans copie, par deux fenêtres de la mémoire qui montrent deux pages de RAM qui se suivent. Décoder une image et la recopier dans l'écran de derrière prend de 7 à 12 ms sur les 40 ms d'une image.

### En mémoire

| Zone | Rôle |
|---|---|
| D748h à DA8Eh | le programme et ses variables |
| E000h à E7FFh | les deux tampons tassés |
| E800h à EFFFh | écran A : plan foncé, plan clair |
| F000h à F7FFh | écran B |
| F800h à F9FBh | table et saut de l'interruption en mode 2 |

Tout est dans la zone des programmes assembleur (D748h à FA6Fh). À la sortie, le programme rend l'écran, les ports et l'interruption au système, puis efface l'écran.

## Vérification

Le programme a été essayé dans l'émulateur avec les ROM de série 1.2 et 1.6 et avec la ROM du prototype : envoi, lancement, arrêt par ON, relance par 2nd ENTRY, une variable réelle créée avant le lancement relue après la sortie, mémoire libre identique avant et après, et les deux messages d'erreur.

Avec la ROM 1.6, les 120 premiers écrans montrés (l'entrée et un peu plus de deux tours) ont été vidés au moment où ils paraissent et comparés aux images attendues : ils sont identiques. L'écart entre deux images vaut 6 ou 9 tops, 8,000 en moyenne.

```
javac -cp TI86_Emulateur.jar -d classes verification/Prg.java
java -cp TI86_Emulateur.jar:classes Prg ti86v16.bin essai_ "wait 1; on 0.5; wait 2; send programme/RICKROLL.86g; wait 2; key CLEAR; key 2ND; key CUSTOM; wait 0.3; key F1; wait 0.5; tap DOWN DOWN DOWN DOWN DOWN; key ENTER; key PRGM; key F1; key F1; key ENTER; wait 3; shot anim; key ON; wait 2; shot retour"
```

## Reconstruire

Il faut Python 3 avec numpy et Pillow. Depuis le dossier `sources` :

```
python3 build_rr.py anim.gif
```

Le script écrit les trois fichiers dans `sources/programme/` et, dans `sources/travail/`, une planche des images telles que la calculatrice les montre. Il marche avec un autre GIF carré : la vitesse est lue dans le GIF, la boucle peut compter jusqu'à 255 images (127 pour un nombre impair, car elle fait alors deux tours du GIF) et les images compressées doivent tenir dans 64 Ko.
