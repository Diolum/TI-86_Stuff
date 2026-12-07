# Démo TI-86 calculée en temps réel

Une démo graphique en sept parties pour la TI-86. Aucune image n'est enregistrée : chaque écran est calculé par le Z80 à 6 MHz au moment où il s'affiche, en quatre niveaux de gris. ENTER passe à la partie suivante, et la plupart des parties se pilotent avec les flèches.

La démo existe sous deux formes, construites à partir des mêmes sources :

- un **programme assembleur** à envoyer à la calculatrice et à lancer par `Asm(DEMO86)` : le système de la calculatrice et ses variables restent en place, ON ramène à l'écran principal ;
- une **image de ROM** de 256 Ko qui remplace le système de la calculatrice.

L'aperçu `apercu.mp4` (1 min) montre l'écran pendant un tour complet, avec des appuis sur les touches dans chaque partie et un passage de l'aide.

## Contenu

| Fichier | Rôle |
|---|---|
| `programme/DEMO86.86g` | le programme `DEMO86` et ses données `DEMO86D`, en un seul fichier à envoyer |
| `programme/DEMO86.86p`, `programme/DEMO86D.86s` | les deux mêmes variables, chacune dans son fichier |
| `demo86.rom` | l'image de 256 Ko à charger à la place de la ROM de la calculatrice |
| `apercu.mp4` | l'écran enregistré pendant un tour de la démo, en niveaux de gris |
| `sources/noyau.asm` | démarrage, interruption, gris, clavier, enchaînement des parties, calculs |
| `sources/traces.asm` | traits, polygones, découpage, disques, textes, rotations 3D, perspective, cases tramées |
| `sources/p1_logo.asm` à `p10_fin.asm` | les sept parties |
| `sources/prg_*.asm` | ce qui ne sert qu'au programme : amorce, deuxième étage, décompression, chargement des parties, sortie |
| `sources/essai.asm` | une partie d'essai du noyau, ajoutée en tête de la ROM avec `ESSAI=1` |
| `sources/build.py` | engendre les tables et le code répétitif, assemble, place les pages, écrit la ROM |
| `sources/build_prg.py` | assemble le noyau et chaque partie pour le programme, compresse, écrit les fichiers de la calculatrice |
| `sources/z80asm.py`, `lz86.py`, `ti86file.py`, `polices.py` | l'assembleur Z80, la compression, l'écriture des fichiers 86, les deux polices |
| `verification/` | les programmes qui pilotent la calculatrice émulée sans fenêtre : captures, envoi par le câble, vidéo, profil, essais des calculs |

## Le programme

### Envoyer

`DEMO86.86g` s'envoie comme n'importe quel groupe de variables (TI-Graph Link, TiLP). Il contient le programme `DEMO86` (914 octets), qui ne sert qu'à démarrer, et la chaîne `DEMO86D` (39 022 octets) qui porte toute la démo, compressée. Les deux variables peuvent aussi être envoyées une par une avec `DEMO86.86p` et `DEMO86D.86s`.

### Lancer

Sur l'écran principal : `Asm(` se trouve dans le catalogue (2nd CUSTOM), puis PRGM et NAMES donnent `DEMO86`. La ligne `Asm(DEMO86)` se valide par ENTER. Après la sortie, ENTER sur une ligne vide relance la dernière commande, donc la démo.

### Mémoire libre nécessaire

Pendant qu'elle tourne, la démo travaille dans la mémoire libre de la calculatrice : deux pages entières de 16 Ko (la partie en cours et ses grandes tables) et 15 Ko pour mettre de côté la mémoire du système. Selon la place des variables, il faut entre 48 000 et 64 000 octets libres une fois `DEMO86` et `DEMO86D` reçus (MEM FREE dans 2nd MEM, RAM). À partir de 64 000 octets, le lancement est garanti. Sur une calculatrice dont la mémoire vient d'être remise à zéro, il en reste environ 58 300 et la démo se lance.

Les messages possibles au lancement, après lesquels la calculatrice revient à l'écran principal sans que rien n'ait changé :

| Message | Cause |
|---|---|
| `DEMO86D manque : envoyer aussi la variable DEMO86D.` | la chaîne de données n'est pas sur la calculatrice |
| `DEMO86D n'est pas pour ce programme.` | `DEMO86` et `DEMO86D` ne viennent pas de la même construction |
| `Pas assez de memoire libre : il faut environ 64 Ko.` | effacer des variables et relancer |

### En sortant

ON quitte la démo depuis n'importe quelle partie. Le programme remet la mémoire du système à sa place, les ports, l'écran et le mode d'interruption tels que le système les attend, puis rend la main : l'écran principal affiche `Done`. Les variables, les réglages et la mémoire libre sont ceux d'avant le lancement. Le tout a été essayé avec les ROM de série 1.2 et 1.6 et avec la ROM du prototype : envoi, lancement, chaque partie, retour en arrière, sortie, relance, et une variable réelle créée avant le lancement relue après la sortie.

## L'image de ROM

Dans l'émulateur TI-86, charger `demo86.rom` comme image de ROM, puis appuyer sur ON. L'option « Niveaux de gris (persistance de l'écran) » du menu Affichage, cochée au départ, doit le rester : sans elle, l'émulateur montre chaque plan tel quel et l'image clignote.

Sur la calculatrice, l'image doit être écrite dans la mémoire flash de la ROM à la place du système d'origine. Il vaut mieux garder une copie de la ROM d'origine pour pouvoir revenir en arrière.

Avec la ROM, la calculatrice se comporte comme avec son système pour la marche et l'arrêt : elle démarre éteinte, ON l'allume sur la première partie, 2nd puis ON l'éteint vraiment, et au rallumage la démo reprend du début.

## Touches

| Touche | Effet |
|---|---|
| ENTER | partie suivante (après la dernière, retour à la première) |
| EXIT | partie précédente |
| F1 | affiche ou cache l'aide de la partie en cours, en petit sur un bandeau en bas de l'écran |
| F5 | affiche ou cache le nombre d'images par seconde, en haut à droite |
| ON | programme : quitte la démo et revient à l'écran principal ; ROM : allume la calculatrice |
| 2nd puis ON | ROM seulement : éteint la calculatrice ; 2nd peut être relâchée avant ON, et un second appui sur 2nd annule le premier |

## Les parties

| Partie | Ce qui est calculé | Touches | Images par seconde |
|---|---|---|---|
| 1. Logo | le texte TI86 en 3D, lettres pleines faites de pavés, faces cachées et éclairées selon leur orientation, sur un ciel étoilé ; la rotation avance par 1/1024 de tour | flèches : tourner le texte ; + et - : approcher, éloigner ; sans touche pendant deux secondes, il tourne seul | 9 |
| 2. Boules | huit boules ombrées qui tombent et rebondissent dans une pièce en 3D, sur le sol, les murs et entre elles, avec leurs ombres ; les arêtes de la pièce passent devant ou derrière elles ; la rotation avance par 1/1024 de tour | flèches : tourner autour de la pièce, monter ou descendre ; + et - : distance | 8 |
| 3. Plasma | trois ondes qui glissent à des vitesses différentes, sur une palette de 13 gris qui tourne | gauche, droite et haut, bas : vitesse des ondes | 17 |
| 4. Feu | un feu qui monte de bas en haut, noir quand il est froid et blanc au plus chaud ; le texte « TI-86 » brûle devant les flammes | haut, bas : force du feu ; gauche, droite : vent | 10 |
| 5. Points | un nuage de 256 points en 3D qui passe d'une forme à l'autre : sphère, tore, cube, double hélice, « TI-86 » en relief, vague ; points noirs sur fond blanc, sans gris | flèches : tourner ; + et - : zoom ; F2 : forme suivante (sinon toutes les 6,5 s) | 22 |
| 6. Vol | un avion vu de derrière au-dessus de montagnes en voxels, sur un ciel blanc : prairies, forêts, rochers, neige sur les sommets, eau noire, une face au soleil et l'autre à l'ombre, crêtes et ligne du ciel en noir, brume au loin ; le terrain garde sa forme quand l'avion avance ; l'horizon s'incline dans les virages | gauche, droite : virer ; haut : monter, bas : descendre ; + et - : vitesse | 8 |
| 7. Générique | un champ d'étoiles qui fonce vers l'écran et le texte de fin qui monte, en fondu aux bords | ENTER : retour au début | 16 |

Les cadences sont mesurées sur l'émulateur, à 6 MHz, partie installée depuis quelques secondes ; elles sont les mêmes avec le programme et avec la ROM. Chaque partie mesure le temps écoulé à chaque image et avance d'autant : le mouvement garde la même vitesse quand la cadence varie.

## Niveaux de gris

L'écran de la TI-86 n'a que deux états par point. Les gris viennent de la lenteur des cristaux liquides : deux plans d'image alternent assez vite pour que l'œil voie leur moyenne. Le plan foncé est montré deux tops d'horloge sur trois, le plan clair un top sur trois, ce qui donne quatre niveaux : blanc, gris clair, gris foncé, noir. L'interruption d'horloge choisit le plan à chaque top en écrivant le port 0.

Il y a deux paires de plans (`E000h` et `E400h`, `E800h` et `EC00h` avec la ROM ; `F000h` et `F400h`, `F800h` et `FC00h` avec le programme). Une partie dessine dans la paire cachée pendant que l'autre s'affiche, puis les deux s'échangent d'un coup : rien ne se dessine sous les yeux.

Les surfaces pleines utilisent sept nuances, dont trois tramées. Le plasma, le feu et le vol travaillent sur une grille de 64 x 32 cases de 2 x 2 points, chacune entre 0 et 12 : une trame ordonnée de Bayer répartit ces 13 valeurs sur les quatre niveaux de l'écran. Les cases sont lues deux par deux par la pile (interruptions coupées le temps d'une ligne) et chaque groupe de quatre donne, par deux tables, un octet de chacune des quatre lignes d'écran concernées : environ 130 000 cycles pour tout l'écran.

## Le noyau

- **Multiplication** par carrés quarts : `xy = G(x + y) - G(x - y)` avec `G(u) = u² / 4` en table, environ 185 cycles pour deux octets signés.
- **Perspective** : `X F / Z` par une multiplication puis une division sur 32 bits, boucles déroulées. Quand plusieurs coordonnées partagent la même profondeur (le centre d'une boule, son rayon), `PROJZ` calcule une fois `F 65536 / Z` et `PROJR` n'a plus qu'une multiplication par coordonnée.
- **Polygones convexes** : découpage de Sutherland et Hodgman aux bords de l'écran, pente de chaque bord par une table des inverses `65536 / dy`, puis segments écrits octet par octet dans les deux plans, avec des boucles à part pour les nuances pleines.
- **Traits** : découpage de Cohen et Sutherland, puis tracé par pas fixes.
- **Rotations 3D** : matrice lacet, tangage, roulis à l'échelle 127 ; pour les objets faits de points d'une grille (logo, coins de la pièce), le point tourné est la somme de contributions calculées une fois par axe.
- **Rotations fines** : pour le logo et la pièce des boules, les angles tiennent sur 16 bits et le sinus est lu au 1/1024 de tour dans une table d'un quart de tour (`SIN16`, valeurs sur 16384) ; la matrice est calculée sur 16 bits (`MULQ`, produit signé divisé par 16384) et les contributions gardent une partie fractionnaire, arrondie seulement à la fin. Le mouvement ne saute plus d'un pas de 1,4 degré à l'autre.
- **Clavier** : l'interruption surveille ENTER, EXIT, F1, F5, + et - tous les quatre tops, pour qu'un appui bref ne se perde pas entre deux images lentes ; la lecture du clavier tient compte de ce que l'interruption a déjà vu, pour ne jamais compter deux fois le même appui. Avec le programme, l'interruption de la touche ON demande la sortie.
- **Aide** : chaque partie déclare deux ou trois lignes d'aide ; le noyau les écrit en petite police, centrées, en blanc sur un bandeau noir, après l'image de la partie.

## Ce que fait chaque partie

**Logo.** Les lettres sont quinze pavés posés sur une grille. Les coins tournés se calculent par sommes de contributions en 8.8 (une partie entière, une partie au 1/256 de point), la projection est orthographique avec un facteur d'échelle réglable. Seules les faces tournées vers l'écran sont remplies, triées du fond vers l'avant, et leur nuance vient du produit de leur normale par une direction de lumière.

**Boules.** La physique tourne en virgule fixe avec le temps écoulé de chaque image : pesanteur, rebonds amortis, chocs entre boules par échange des vitesses quand elles se rapprochent. Les boules ombrées sont dessinées une fois pour toutes à l'entrée de la partie (douze rayons, huit décalages, dans une page de RAM), d'où le message « CALCUL DES BOULES » pendant deux secondes. Chaque image les copie ensuite avec leur masque, triées en profondeur. Les coins et le quadrillage de la pièce sont calculés en quarts d'unité avec la matrice sur 16 bits ; la perspective n'en voit que les rapports. Les faces de la pièce tournées vers la caméra se déduisent de la troisième ligne de la matrice : les arêtes des autres faces sont tracées avant les boules, celles de ces faces après, si bien que les boules passent derrière les arêtes de devant.

**Plasma.** Pour chaque image : une onde par colonne, une par ligne, une diagonale. Chaque case additionne ses trois valeurs et passe par une palette cyclique de 13 gris (période 32) qui avance à chaque image.

**Feu.** Un tampon de 64 x 36 températures : chaque case prend la moyenne arrondie de trois cases du dessous et de celle d'encore en dessous, moins un refroidissement de 0 à 4 tiré d'une table au hasard (1,6 en moyenne). La palette va du noir (froid) au blanc (44 et plus) en 13 gris. Le fond est attisé au hasard, les lettres restent brûlantes, et le texte est posé par-dessus en blanc cerné de noir à partir de deux listes préparées à l'entrée.

**Points.** À chaque image, neuf tables de 256 valeurs (`m(i, j) x c / 128` pour toutes les valeurs de `c`) sont refaites à partir de la matrice de rotation, en quatre instructions par valeur. Un point tourné ne coûte alors que neuf lectures et six additions. La perspective lit une table de 16 Ko qui contient `x s / 128` pour 64 échelles `s`. Le passage d'une forme à l'autre gagne 16 points par image, dans l'ordre des points ; chaque point déjà parti fait à chaque image le quart du chemin qui lui reste, puis tous rejoignent exactement leur place. Le fond est blanc et chaque point est noir, sur les deux plans : un point isolé en gris ne se voit pas sur le vrai écran. Au plus près, le point devient un carré de 2 x 2.

**Vol.** Le relief vient d'une carte de base de 64 x 64 hauteurs sur 6 bits, engendrée à la construction : des collines basses, une douzaine de montagnes coniques entaillées d'arêtes, l'eau dans les creux. À l'entrée de la partie, le Z80 en tire la carte de 128 x 128 (chaque case intermédiaire est la moyenne de ses voisines), puis l'ombre de chaque case d'après ses pentes mesurées sur 8 cases, sur deux bits : au soleil, à plat, à l'ombre, à l'ombre franche. Le soleil venant d'un côté, chaque montagne a une face claire et une face sombre. La couleur dépend de la hauteur (prairie, forêt, rocher, neige au-dessus de 38 sur 63), de l'ombre et de la brume ; l'eau est noire.

Pour chacune des 64 colonnes de cases, un rayon avance de 20 pas, en 4 bandes de 5 pas de longueur 1, 2, 4 et 8. Les pas d'une bande sont tenus sur des lignes fixes du terrain, perpendiculaires au cap : la bande de pas s est reculée de `p mod s`, `p` étant l'avance de l'avion le long du cap, comptée sans erreur cumulée à partir des mêmes nombres que son déplacement. En vol droit, chaque pas lit donc les mêmes cases d'une image à l'autre et seule sa distance change ; il passe à la ligne suivante quand `p` franchit un multiple de s, là où le pas voisin lisait déjà. Les montagnes lointaines ne changent plus de forme en avançant. D'une bande à la suivante, le pas vaut 2s, ou s quand le bit s de la partie entière de `p` est mis. Comme la distance de chaque pas change à chaque image, ses tables de projection sont refaites à chaque image : `T(h) = 48 + horizon + (altitude - 2h) x 10 / z`, ligne du haut du terrain de hauteur h, avec `20 / z` lu dans une table au 1/16 de distance ; le rayon n'a plus qu'une lecture à faire par pas.

À chaque pas, si le terrain dépasse ce qui est déjà dessiné, la colonne est remplie jusqu'à lui. Quand le terrain réapparaît derrière une crête après des pas cachés, la première case remplie au-dessus de la crête reçoit un trait noir sur sa ligne du bas : le haut de chaque crête qui en masque une autre est souligné. La case la plus haute de la colonne reçoit un trait sur sa ligne du haut, ce qui trace la ligne du ciel. Ces traits sont notés pendant les rayons puis tracés directement à l'écran après les cases : ils font un point de haut, et non les deux d'une case. Le roulis décale l'horizon de chaque colonne, le tangage le monte ou le descend. L'avion regarde le sol sous lui et devant lui jusqu'à 32 unités et monte en douceur pour rester 14 unités au-dessus du plus haut : il passe les sommets sans sauter. Sa position et son avance sont tenues au 1/65536 de case. Ses polygones sont tournés à l'avance pour 25 angles de roulis.

**Générique.** Les étoiles se rapprochent à vitesse constante et leur position à l'écran vient d'une table des inverses. Le texte monte d'environ 12 points par seconde ; les lignes qui entrent par le bas ou sortent par le haut passent par le gris clair et le gris foncé.

## Comment tourne le programme

`Asm(` recopie le programme en `D748h` et l'exécute. Ce premier étage (`prg_amorce.asm`) :

1. cherche `DEMO86D` et vérifie qu'elle commence par « D86 » et le numéro de version ;
2. prend les bornes de la mémoire libre (fin des données des variables, bas de la table des variables) et y choisit deux pages de RAM entières, A et B, puis la place où mettre de côté la mémoire du système : une troisième page entière s'il y en a une, sinon ce qui reste avant ou après les deux pages ;
3. coupe les interruptions, place la page A en `4000h`, y recopie le deuxième étage en `7E00h` avec ses paramètres et saute dessus.

Le deuxième étage (`prg_etage2.asm`) recopie `C000h` à `FBFFh` dans la place réservée, décompresse le noyau en `C700h`, passe en mode d'interruption 2 et lance la démo. La table du mode 2 occupe `C700h` à `C800h` (257 fois `C8h`) et renvoie à `C8C8h`, qui saute à l'interruption du noyau.

Chaque partie est décompressée dans la page A quand elle commence ; ses grandes tables vont dans la page B (table de projection des points, carte du vol) ou y sont calculées (boules, travail du feu). Le noyau ne garde que ce qui sert à toutes les parties ; les sections de `traces.asm` qui ne servent qu'à quelques-unes (traits, polygones, disques, rotations, rotations fines, points, perspective, cases) sont assemblées avec chacune de ces parties.

En sortant, une petite routine recopiée en `7E00h` remet `C000h` à `FBFFh` à sa place sans se servir de la pile. Le premier étage revient ainsi en `D748h` avec le reste, et la routine saute à sa fin, qui rétablit la pile du système, IY, les ports 5 et 6, l'écran et le mode d'interruption 1, puis revient au système.

`DEMO86D` commence par « D86 », la version (1), puis un annuaire de 6 octets par entrée (position dans la chaîne, longueur décompressée, adresse de destination) : 0 le noyau, 1 à 7 les parties, 8 la table de projection des points (16 Ko), 9 la carte de base du vol (4 Ko). Chaque entrée est compressée par un LZ simple : un octet inférieur à `80h` annonce `t + 1` octets recopiés tels quels, un octet `t` à partir de `80h` une copie de `(t & 7Fh) + 3` octets pris plus haut, à la distance donnée par les deux octets suivants.

| Mémoire du programme | Contenu |
|---|---|
| `C000h` | variables du noyau, puis `C100h` variables de la partie en cours |
| `C300h` à `C6FFh` | travail commun des parties |
| `C700h` | table du mode 2, paramètres, puis le noyau de `C8C8h` à `DF29h` |
| `E000h` à `E83Fh` | cases de 2 x 2 points |
| `EE00h` à `EFFFh` | pile |
| `F000h` à `FFFFh` | les deux paires de plans d'écran |
| `4000h` à `7FFFh` | page A : la partie en cours et ses zones de travail ; `7E00h` sert au démarrage et à la sortie |
| `8000h` à `BFFFh` | page B : les grandes tables de la partie |

## Organisation de la ROM

| Page | Contenu |
|---|---|
| 0 | noyau, routines de tracé et tables (12 558 octets) |
| 2 | partie 1, logo |
| 5 | partie 2, boules |
| 7 | partie 3, plasma (la partie d'essai du noyau s'ajoute en `6000h`) |
| 9 | partie 4, feu |
| 10 | partie 5, points |
| 11 | table de projection de la partie 5 |
| 12 | partie 7, générique |
| 13 | partie 6, vol, avec sa carte de base |
| 1, 3, 4, 6, 8, 14, 15 | libres |

Mémoire vive : variables du noyau en `C000h`, variables de la partie en cours en `C100h`, travail des parties de `C300h` à `DDFFh`, pile sous `E000h`, les deux paires d'écrans de `E000h` à `EFFFh`, cases de 2 x 2 points en `F000h`. Le vol range ses tables de projection de `C400h` à `C8FFh` et la liste de ses traits noirs en `C900h`. Les boules prennent aussi la page 1 de la RAM pour leurs dessins, le vol la page 2 pour sa carte.

## Reconstruire

Il faut Python 3 avec numpy (pour la carte du vol) :

```
cd sources
python3 build.py ../demo86.rom
python3 build_prg.py ../programme
```

`build.py` écrit aussi `demo86.lst` (l'adresse de chaque étiquette, utile aux programmes de vérification) et `demo86_gen.asm` (le source complet tel qu'assemblé). Avec `ESSAI=1`, la partie d'essai du noyau s'ajoute en tête.

`build_prg.py` assemble d'abord le noyau avec une table des parties provisoire pour connaître ses adresses, puis chaque partie en `4000h` avec ces adresses et ses sections de tracé, puis le noyau avec la vraie table (ses adresses doivent rester les mêmes). Il vérifie que chaque image tient dans sa place, que la décompression redonne chaque image à l'octet près, et range dans `prg_gen/` les sources assemblés et les tables des étiquettes.

