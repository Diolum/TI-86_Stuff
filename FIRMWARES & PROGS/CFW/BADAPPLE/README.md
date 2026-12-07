# Bad Apple!! sur TI-86

Un micrologiciel complet de 256 Ko pour la TI-86 qui joue le clip Bad Apple!! en noir et blanc, sans niveaux de gris, puis termine sur un écran « DEMO / DIOLUM.fr ». Il remplace le système de la calculatrice et se comporte comme elle pour la marche et l'arrêt : ON l'allume et lance la vidéo, 2nd puis ON l'éteint.

La vidéo source est le clip d'origine : 6572 images à 30 images par seconde, soit 3 min 39 s. Chaque image est réduite à 80 x 64 points, centrée sur l'écran de 128 x 64 avec des bandes noires de chaque côté, et décodée en direct par le Z80 à partir de la ROM.

Un aperçu, `apercu.mp4`, montre l'écran de la calculatrice pendant toute la lecture, avec la bande son du clip calée dessus. Il se termine par le fondu vers l'écran final, un appui sur ENTER et le redémarrage de la vidéo.

## Contenu

| Fichier | Rôle |
|---|---|
| `badapple.rom` | l'image de 256 Ko à charger à la place de la ROM de la calculatrice |
| `apercu.mp4` | l'écran de la calculatrice enregistré pendant la lecture, avec le son |
| `sources/badapple.asm` | le programme Z80, commenté |
| `sources/build.py` | génère le code répétitif, assemble, place les tables, le calendrier et les flux, écrit la ROM |
| `sources/z80asm.py` | un petit assembleur Z80 en deux passes, sans dépendance |
| `sources/codec.c` | le codeur, qui sert aussi de référence exacte au décodeur de la calculatrice |
| `sources/preparer_images.py` | de la vidéo aux images 80 x 64 en noir et blanc |
| `sources/ecran_final.py` | dessine l'écran de fin à partir d'un texte |
| `sources/construire.py` | enchaîne tout, de la vidéo à `badapple.rom` |
| `donnees/` | les flux, les arbres et le calendrier de cette ROM, pour la reconstruire sans repasser par le codeur |
| `verification/` | les programmes de test qui pilotent l'émulateur sans fenêtre |

## Essayer

Dans l'émulateur TI-86, il suffit de charger `badapple.rom` comme image de ROM et de lancer. La calculatrice démarre éteinte, comme la vraie : ON l'allume, et la première image s'affiche 80 ms après l'allumage de l'écran. À la fin, la dernière image se dissout point par point vers l'écran final en un peu plus d'une seconde. ENTER relance la vidéo depuis le début.

| Touches | Effet |
|---|---|
| ON | allume la calculatrice ; la vidéo repart de la première image |
| 2nd puis ON | éteint la calculatrice, à tout moment (pendant la vidéo, le fondu ou l'écran final) ; 2nd peut être relâchée avant d'appuyer sur ON ou rester tenue, et un second appui sur 2nd annule le premier |
| ENTER | sur l'écran final, relance la vidéo depuis le début |

Éteindre arrête vraiment la calculatrice, comme le système d'origine : écran éteint, horloge arrêtée, processeur endormi. La lecture en cours est abandonnée et, au rallumage, la vidéo recommence du début, de la même façon que la calculatrice d'origine revient à son écran principal.

Sur la calculatrice, l'image doit être écrite dans la puce de ROM (la flash AT29C020 du prototype) à la place du système d'origine. Il vaut mieux garder une copie de la ROM d'origine pour pouvoir revenir en arrière.

## Ce que donne la lecture

| Mesure | Valeur |
|---|---|
| images source | 6572 (30 par seconde) |
| images décodées et affichées | 5801, soit 88 % |
| dont en mode rapide | 1262 |
| images sautées | 771 |
| cadence moyenne | 26,5 images par seconde |
| cadence la plus basse sur 10 s | 19,8 images par seconde |
| cadence la plus basse sur 2 s | 10,5 images par seconde |
| décodage d'une image | 181 900 cycles en moyenne, soit 30 ms à 6 MHz |
| retard maximal sur l'horloge de la vidéo | 70 ms |

Le programme suit l'horloge de la vidéo et non la vitesse du décodeur : chaque image s'affiche à l'instant où elle passe dans le clip, à 70 ms près. Dans les passages les plus agités, où le décodeur ne tiendrait pas 30 images par seconde, le codeur a choisi à l'avance les images à coder en mode rapide et celles à sauter. La musique jouée à côté reste donc calée du début à la fin.

## Fonctionnement

### Préparation des images

ffmpeg recadre l'image au centre au format 5:4 de la zone affichée, puis la réduit à 80 x 64 par moyenne de surface. Le recadrage tient compte des points non carrés : ce clip est rangé en 640 x 360 avec des points étirés, pour un affichage en 4:3. Le seuil a une hystérésis : un point devient noir sous 112, blanc au-dessus de 144, et garde sa couleur précédente entre les deux. Les contours qui hésitent ne clignotent pas, et ce sont autant de changements en moins à coder.

### Compression

Toutes les décisions passent par le codeur arithmétique binaire MQ, celui de JBIG2, avec des contextes adaptatifs. Chaque image est codée par rapport à la précédente :

1. un drapeau par bloc de 8 x 8 points, qui dit si le bloc a changé. Son contexte tient compte des blocs voisins déjà connus dans cette image et des blocs changés à l'image précédente ;
2. dans un bloc changé, un drapeau par ligne de 8 points (un octet de l'écran) ;
3. dans un octet changé, les 8 points un par un. Le contexte d'un point réunit le point de gauche, déjà décodé, et quatre colonnes autour de lui (x-2 à x+1), chacune avec le point de l'image précédente sur la même ligne et celui de l'image en cours sur la ligne du dessus.

Deux règles économisent des décisions : un octet changé dont les 7 premiers points n'ont pas bougé a forcément changé au dernier, et un bloc changé dont les 7 premières lignes n'ont pas bougé a forcément changé à la dernière.

Les 6572 images codées toutes ainsi prendraient 252 617 octets, un peu plus que les 15 pages disponibles, pour 4 206 080 octets d'images brutes.

### Décodeur

L'image est décodée sur place, dans le tampon qui ne s'affiche pas : il contient l'avant-dernière image, et le programme y recopie d'abord les blocs changés à l'image précédente. Quand l'image est prête, le port 0 bascule l'écran sur ce tampon. Rien ne se dessine donc sous les yeux.

Le décodeur MQ garde son état dans les registres : `DE` contient `M = A - T`, avec `A` l'intervalle et `T = max(D, 8000h)`, `D` étant l'écart entre l'intervalle et le registre de code ; `BC` contient `D - 1` ; le registre secondaire `A'` tient les bits du flux pas encore lus. Un symbole probable qui ne demande pas de renormalisation ne change pas `D` : le chemin rapide se réduit à soustraire de `M` la probabilité `Qe`, rangée directement dans le contexte, et à tester la retenue. Chaque contexte occupe donc trois pages de mémoire : `Qe` bas, `Qe` haut et l'état (index de probabilité et symbole probable). Le chemin lent, une décision sur cinq environ, compare les cas, met l'état à jour par des tables et fait entrer les bits du flux, inversés, dans `BC`.

Pour les points, le flux des colonnes du contexte est préparé une fois par octet dans `HL'` et `E'` (des tables donnent la contribution de chaque octet voisin), puis il glisse de deux bits par point. Le point de gauche ne se calcule pas : il y a deux chaînes de code, une pour un point de gauche blanc et une pour un point de gauche noir, et chaque point saute dans la chaîne qui correspond à sa propre valeur. Un point décodé sans renormalisation coûte environ 125 cycles, un octet changé environ 2000 en tout.

### Mode rapide

Dans une image en mode rapide, les drapeaux de blocs et de lignes restent codés par MQ, mais chaque octet changé vient d'un code de Huffman lu dans un second flux. Le symbole codé est la différence de l'octet (nouveau XOR ancien), elle-même combinée par XOR à la différence de l'octet du dessus dans cette image : quand un contour descend droit, ce symbole vaut zéro. Deux arbres servent selon que l'octet du dessus a changé ou non, chacun avec ses 63 symboles les plus fréquents et un échappement suivi de 8 bits. Il faut 4,6 bits par octet changé, contre environ 2,4 en MQ, mais le décodage tombe à 550 cycles par octet environ. Les arbres sont construits par le codeur à partir des octets réellement codés en mode rapide, en deux passages.

### Tenir le rythme

À 6 MHz et 30 images par seconde, le décodeur dispose de 200 000 cycles par image. La moyenne est en dessous, mais certains passages dépassent nettement. Le codeur connaît le coût de décodage de chaque image : un modèle linéaire mesuré sur le décodeur (renormalisations, décalages, points, lignes, octets changés, bits du mode rapide...) le prédit à 2 % près. Il suit ainsi l'horloge de la calculatrice image par image. Quand une image finirait plus de 80 ms en retard :

* il la code en mode rapide, si son flux rapide ne dépasse pas 90 octets et qu'il reste du budget ;
* sinon il la saute : la précédente reste affichée un temps de plus.

Le seuil de 90 octets réserve le mode rapide aux images qu'il sauve au meilleur prix, et `construire.py` choisit le budget pour remplir les 15 pages de la ROM. Deux cartes d'un bit par image disent au programme quelles images source s'affichent (le calendrier) et quelles images décodées sont en mode rapide.

### Marche et arrêt

La marche et l'arrêt suivent la ROM d'origine (version 1.6, routines en 0BDEh et 0C55h) :

* en marche, le port 3 vaut 0Bh : écran allumé, interruptions d'horloge et de la touche ON ;
* l'interruption d'horloge, un top sur quatre (toutes les 20 ms), lit le groupe de touches de 2nd sur le port 1, puis rend au port le groupe qu'utilise le programme. Chaque nouvel appui sur 2nd inverse l'état « 2nd appuyée », comme l'indicateur 2nd du système d'origine ;
* l'interruption de ON ne fait rien si 2nd n'a pas été appuyée. Sinon, ON doit rester enfoncée environ 20 ms (le même anti-rebond que la ROM d'origine), puis le programme abandonne ce qu'il faisait, remet la pile à son départ, écrit 00h puis 01h sur le port 3 (écran éteint, seule l'interruption de ON en service), libère le port 1 et dort sur `HALT` ;
* au réveil, ON doit de nouveau rester enfoncée environ 20 ms, sinon la calculatrice se rendort. Le programme remet alors le port 4 à 57h et repart de la mise en place complète : tableaux, images, flux, horloge, puis port 3 à 0Bh et première image.

Au démarrage, le programme règle les ports puis entre directement dans l'état éteint : la calculatrice attend ON.

L'interruption compte un top quand le bit 1 du port 3 signale l'horloge, puis acquitte en écrivant la valeur en service du port 3, bits 0 et 1 à zéro, puis cette valeur entière. Elle tient de 0068h à 00DCh, entre la NMI et le programme ; en 0038h, un saut y mène.

### Fin

Après la dernière image, un registre à décalage de 13 bits (période 8191) donne un ordre pseudo-aléatoire des 8192 points de l'écran : 32 points par interruption d'horloge passent de la dernière image à l'écran final. Le programme attend ensuite ENTER, puis remet tout à zéro et relance la vidéo.

## Carte de la ROM

| Adresse | Contenu |
|---|---|
| 0000h | démarrage |
| 0038h | saut vers l'interruption |
| 0068h à 00DCh | interruption : horloge, touche ON, balayage de 2nd, anti-rebond |
| 0100h à 1028h | programme |
| 2400h à 27FFh | carte du mode rapide, un bit par image décodée |
| 2800h à 2BFFh | calendrier, un bit par image source |
| 2C00h à 2FFFh | écran final |
| 3000h à 3DFFh | tables : transitions de probabilité MQ, contributions aux contextes des points |
| 3E00h à 3FFFh | arbres de Huffman du mode rapide |
| pages 1 à 15 | flux MQ (167 774 octets) puis flux rapide (77 122 octets) ; 864 octets libres |

Le flux MQ se lit par la fenêtre 4000h à 7FFFh (port 5), le flux rapide par la fenêtre 8000h à BFFFh (port 6).

## Carte de la mémoire vive

| Adresse | Contenu |
|---|---|
| C000h à C2FFh | contextes des points, point de gauche blanc |
| C300h à C5FFh | contextes des points, point de gauche noir |
| C600h à C8FFh | contextes des blocs et des lignes |
| C900h et CA00h | contextes des blocs de l'image en cours et de la suivante (alternés) |
| CB00h | variables |
| E7F0h à E7FFh | zéros, en face de la ligne -1 de l'image A (mode rapide, ligne 0) |
| EFF0h à F40Fh | image A (écran en F000h), avec une ligne à zéro au-dessus et au-dessous |
| F410h à F7EFh | pile |
| F7F0h à FC0Fh | image B (écran en F800h) |
| FFF0h à FFFFh | zéros, en face de la ligne -1 de l'image B |

Le démarrage reprend les réglages de la ROM d'origine : port 4 à 57h, contraste 0Ah, port 7 à C0h. En marche, le port 3 vaut 0Bh (écran allumé, interruptions d'horloge et de ON), comme avec le système d'origine ; éteinte, 01h (seule l'interruption de la touche ON).

## Reconstruire

Il faut Python 3 avec numpy et Pillow, ffmpeg (avec ffprobe) et un compilateur C.

```
python3 sources/construire.py video.mp4 "DEMO|DIOLUM.fr"
```

La cadence est lue dans la vidéo ; 24, 25 et 30 images par seconde conviennent. Le texte entre guillemets donne l'écran de fin, une ligne par segment séparé par `|`. Les fichiers intermédiaires vont dans `sources/travail/`. Pour reconstruire cette ROM-ci sans repasser par le codeur :

```
python3 sources/ecran_final.py "DEMO|DIOLUM.fr" ecran_final.png
IPS=30 python3 sources/build.py donnees/flux.bin donnees/rapide.bin donnees/huffman.bin donnees/calendrier.txt ecran_final.png badapple.rom
```

Le codeur accepte quelques réglages par variables d'environnement, décrits en tête de `codec.c` : la cadence (`IPS`), le retard admis (`MARGE`, 80 ms par défaut), le seuil du mode rapide (`SEUIL`), les coefficients du modèle de coût (`COUT`), ou `SAUTER=0` pour tout coder sans tenir le rythme. Si le décodeur change, le modèle se recalibre avec `STATS` (compteurs par image côté codeur), `FORCERAPIDE` (une image sur n en mode rapide) et les cycles mesurés par `verification/BA.java`, puis un ajustement par moindres carrés.

#
## Limites

* Le rythme s'appuie sur une interruption d'horloge à environ 200 par seconde, comme dans la ROM d'origine. Si la calculatrice s'en écarte, la vidéo va un peu plus vite ou plus lentement, et le calendrier n'est plus exact.
* Le programme emploie quelques instructions non documentées du Z80 (moitiés de IX et IY, `SLL`), reconnues par les cœurs Z80 courants.
* Le système de la calculatrice disparaît tant que cette ROM est en place.
* Comme le système d'origine abandonne un calcul en cours quand on éteint, le programme ne garde rien de la lecture interrompue : chaque allumage repart de la première image.
