# DOOM86 : un épisode complet de DOOM en fil de fer pour la TI-86

Neuf niveaux jouables en vue subjective sur une TI-86 d'origine : huit qui s'enchaînent et un niveau secret. Six sortes d'ennemis, huit armes, trois clés, des portes, des passages secrets, des sols toxiques, des barils qui explosent, tous les objets à ramasser du jeu d'origine, une carte, une barre d'état, trois difficultés, un bilan à la fin de chaque niveau et un écran de fin. Tout est dessiné en traits : les murs, les portes, les ennemis, les objets et l'arme.

L'aperçu `apercu.mp4` (92 s) montre le titre et le choix du niveau, une partie dans le premier niveau avec le passage en bas détail et la carte, les huit armes essayées dans le niveau secret, puis le niveau 3 parcouru jusqu'à son bilan et le départ du niveau suivant.

DOOM est une marque d'id Software. DOOM86 est un projet d'amateur, indépendant. Le moteur reprend les principes de celui de DOOM, mais le code, les neuf cartes, les figures et les textes sont des créations originales : le jeu ne contient ni code ni données du jeu d'origine, et aucune de ses cartes n'est recopiée.

## Nouveautés de cette version

- **Neuf niveaux.** Le jeu passe d'un niveau à l'autre en gardant la santé, l'armure, les armes et les munitions. Le niveau 3 cache une sortie secrète qui mène au neuvième. Le niveau de départ se choisit à l'écran titre.
- **Huit armes.** Poing, tronçonneuse, pistolet, fusil à pompe, mitrailleuse, lance-roquettes, fusil à plasma et canon BFG, avec quatre sortes de munitions.
- **Six ennemis.** Le sergent, le démon, le spectre et le baron rejoignent le soldat et le diable.
- **Tous les objets.** Trois clés, soins, armures, munitions, sac à dos, rage, invulnérabilité, invisibilité, combinaison, carte du niveau, lunettes.
- **Un mode bas détail.** F5 passe du détail haut au bas, puis au mode automatique (bas détail seulement quand le joueur bouge).
- **Un rendu plus rapide.** 8,25 images par seconde en moyenne sur la démo, contre 7,9, et 8,8 sur sa première demi-minute en bas détail (détail dans « Cadence »).

Le jeu tient maintenant en trois variables : `DOOM86`, `DOOM86D` et `DOOM86N`. Elles ont changé ensemble et doivent être renvoyées toutes les trois.

## Les niveaux

| N° | Nom | Ce qu'on y trouve |
|---|---|---|
| 1 | ACCUEIL | soldats et diables ; la clé rouge ; le fusil dans un passage secret |
| 2 | ENTREPOTS | les premiers sergents ; la clé bleue ; le fusil sur un socle ; tronçonneuse, armure et casques derrière un pan de mur |
| 3 | CUVES | les premiers démons ; une cuve toxique avec la clé jaune sur son îlot, une combinaison ; la mitrailleuse ; une pièce secrète avec la sortie secrète |
| 4 | ARCHIVES | des spectres entre les rayonnages ; clés rouge et bleue ; le lance-roquettes sur une estrade |
| 5 | RESERVOIRS | une passerelle entre deux bassins toxiques ; la clé jaune et le sac à dos ; invisibilité ; sphère et invulnérabilité dans le secret |
| 6 | ATELIERS | une salle centrale et quatre ailes ; clés rouge et bleue ; le fusil à plasma ; rage ; armure bleue, batterie et lunettes dans le secret |
| 7 | GALERIES | une galerie en U, un anneau et une chambre forte ; les trois clés ; carte du niveau, invisibilité |
| 8 | LE PUITS | une arène à quatre piliers autour d'un puits toxique ; deux barons dans leurs alcôves, qui gardent les clés de la sortie |
| 9 | LA SOUTE | niveau secret : le canon BFG sur une estrade, des démons, des spectres et un baron ; sa sortie ramène au niveau 4 |

Chaque niveau a au plus 15 secteurs, 8 portes et 40 choses. Les niveaux 2 à 9 sont dessinés en cases de 32 unités dans `niveaux.py` ; le premier est dessiné point par point.

## Les ennemis

| Ennemi | Points de vie | Attaque |
|---|---|---|
| soldat | 20 | tir de loin, 3 à 10 points ; laisse un chargeur |
| sergent | 30 | tir de fusil, 9 à 30 points ; laisse son fusil, ou des cartouches si le joueur en a déjà un |
| diable | 60 | griffes de près (8 à 15), boule de feu de loin (6 à 21) |
| démon | 150 | morsure de près seulement (8 à 23) ; il court plus vite que les autres |
| spectre | 150 | un démon à moitié invisible, dessiné en pointillés |
| baron | 250 | griffes (10 à 41), grosse boule de feu (8 à 39) ; il sent rarement la douleur |

Un ennemi touché s'arrête un instant, plus ou moins souvent selon son espèce. Les tireurs visent moins bien un joueur invisible.

## Les armes

F2 passe à l'arme suivante parmi celles que le joueur possède, F1 à la précédente. Quand une arme est vide, la meilleure arme encore chargée vient en main.

| Arme | Munitions | Effet |
|---|---|---|
| poing | aucune | 5 à 15 points, à moins de 72 unités ; huit fois plus avec la rage |
| tronçonneuse | aucune | 5 à 15 points à chaque image, au contact |
| pistolet | 1 balle | 5 à 15 points, un coup toutes les 3 images |
| fusil à pompe | 1 cartouche | 15 à 45 points, un coup toutes les 7 images ; touche aussi une cible décalée de 8 colonnes |
| mitrailleuse | 1 balle | 5 à 15 points à chaque image |
| lance-roquettes | 1 roquette | 30 à 50 points au but, puis une explosion qui blesse tout ce qui se trouve à moins de 112 unités, joueur compris |
| fusil à plasma | 1 cellule | 10 à 30 points, un tir à chaque image |
| canon BFG | 40 cellules | 120 points à chaque ennemi visible à l'écran |

Le joueur emporte au plus 200 balles, 50 cartouches, 50 roquettes et 200 cellules ; 250, 100, 100 et 250 avec le sac à dos. Roquettes et boules de plasma sont de vrais projectiles : elles avancent de deux pas par image et s'arrêtent sur le premier mur, ennemi ou baril rencontré.

## Les objets

| Objet | Effet |
|---|---|
| chargeur, boîte de balles | + 10 ou + 50 balles |
| cartouches, boîte de cartouches | + 4 ou + 20 cartouches |
| roquette, caisse de roquettes | + 1 ou + 5 roquettes |
| cellule, batterie | + 20 ou + 100 cellules |
| sac à dos | relève les plafonds de munitions, et donne un peu de chaque |
| seringue, trousse de soins | + 10 % ou + 25 % de santé, jusqu'à 100 % |
| fiole | + 1 % de santé, jusqu'à 200 % |
| sphère de vie | + 100 % de santé, jusqu'à 200 % |
| armure verte | armure à 100 % ; elle prend le tiers de chaque blessure |
| armure bleue | armure à 200 % ; elle en prend la moitié |
| casque | + 1 % d'armure, jusqu'à 200 % |
| clés rouge, bleue, jaune | ouvrent les portes de leur couleur ; trois petites marques au bout de la barre d'état, dans cet ordre |
| rage | santé remontée à 100 %, poing en main, huit fois plus fort jusqu'à la fin du niveau |
| invulnérabilité | plus aucune blessure pendant environ 30 secondes |
| invisibilité | les tirs des soldats et des sergents manquent une fois sur deux, pendant environ une minute |
| combinaison | le sol toxique ne blesse plus, pendant environ une minute |
| carte du niveau | tous les murs apparaissent sur la carte |
| lunettes | comptent dans le bilan ; le rendu n'a pas de niveaux de lumière, elles ne changent donc rien à l'image |
| baril | 20 points de vie ; explose, blesse tout autour et fait sauter ses voisins ; barre le passage tant qu'il est entier |
| colonne, lampe | décor ; barrent le passage |
| interrupteur | termine le niveau ; celui de la pièce secrète du niveau 3 mène au niveau 9 |

Une arme, une trousse ou des munitions dont le joueur n'a pas l'usage (santé déjà pleine, munitions au plafond) restent sur place. Les objets laissés par les ennemis ne comptent pas dans le bilan. Un sol toxique enlève 5 points toutes les 8 images.

Le joueur commence avec le poing, le pistolet, 50 balles et 100 % de santé. Après une mort, le niveau recommence avec cet équipement de départ.

## Touches

| Touche | Effet |
|---|---|
| flèche haut, flèche bas | avancer, reculer |
| flèche gauche, flèche droite | tourner |
| ALPHA tenue avec flèche gauche ou droite | pas de côté |
| x-VAR tenue | courir |
| 2nd | tirer |
| F1, F2 | arme précédente, arme suivante |
| F5 | détail haut, bas, automatique |
| DEL ou ENTER | ouvrir une porte, actionner un interrupteur |
| MORE | afficher ou cacher la carte |
| EXIT | revenir à l'écran titre (à l'écran titre : quitter) |
| à l'écran titre, flèches gauche et droite | choisir la difficulté |
| à l'écran titre, flèches haut et bas | choisir le niveau de départ |
| ON | quitter tout de suite |

Les appuis brefs sur 2nd, EXIT, MORE, ENTER, F1, F2 et F5 sont relevés plusieurs fois pendant le calcul de chaque image, pendant les fondus et pendant le dessin du titre : un appui très court n'est pas perdu.

## Écrans

- **Titre** : le logo en relief, « ENTER : JOUER » qui clignote, « EXIT : QUITTER », la difficulté entre deux flèches et le niveau de départ. La démo démarre environ 7 secondes après le dernier appui sur une flèche.
- **Démo** : une partie enregistrée dans le premier niveau (« DEMO » en haut à droite). Le joueur y est invulnérable et les ennemis ne lui barrent pas le passage. Une touche ramène au titre.
- **Jeu** : la vue, l'arme en main, la barre d'état. AMMO compte les munitions de l'arme en main (un tiret pour le poing et la tronçonneuse). Le nom du niveau s'affiche à son départ, puis un message pour chaque objet ramassé, devant une porte dont la clé manque, à la découverte d'un secret et quand l'arme est vide.
- **Carte** : les murs déjà vus, nord en haut, centrée sur le joueur. Le jeu continue pendant ce temps.
- **Mort** : la vue descend au ras du sol, « VOUS ETES MORT » s'affiche. ENTER recommence le niveau, EXIT ramène au titre.
- **Bilan** : à l'interrupteur, la part des ennemis tués, des objets ramassés et des secrets trouvés. ENTER lance le niveau suivant, EXIT ramène au titre.
- **Fin** : après le niveau 8, « FIN DE L'EPISODE ».

## Envoyer et lancer

Le jeu tient en trois variables, à envoyer toutes les trois (TI-Graph Link, TiLP) :

| Fichier | Variable | Taille |
|---|---|---|
| `programme/DOOM86.86p` | programme assembleur `DOOM86` | 7 792 octets |
| `programme/DOOM86D.86s` | chaîne `DOOM86D` (données communes et une partie du code) | 15 486 octets |
| `programme/DOOM86N.86s` | chaîne `DOOM86N` (les neuf niveaux) | 15 936 octets |
| `programme/DOOM86.86g` | les trois à la fois | |

Sur l'écran principal : `Asm(` se trouve dans le catalogue (2nd CUSTOM), puis PRGM et NAMES donnent `DOOM86`. La ligne `Asm(DOOM86)` se valide par ENTER.

**Mémoire.** Les trois variables occupent environ 39 Ko. Au lancement, le programme prend en plus deux blocs entiers de 16 Ko dans la mémoire libre : l'un reçoit la copie de `DOOM86D`, l'autre le niveau en cours et les tables de calcul. Il faut donc encore 32 Ko libres après l'envoi, 48 Ko pour être sûr d'y trouver deux blocs entiers : en pratique, une calculatrice presque vide. Le programme le dit si la place manque, si `DOOM86D` ou `DOOM86N` est absente, ou si `DOOM86D` n'est pas de la même version, et rend la main sans rien toucher.

En sortant, le programme remet les ports et les drapeaux du système tels qu'il les a trouvés, efface l'écran et rend la main : l'écran principal affiche `Done`. Le tampon du graphe a servi d'image de travail : le graphe sera retracé à son prochain affichage. Les deux blocs de travail restent de la mémoire libre.

## Le principe

### Le moteur, celui de DOOM

- **Arbre BSP.** Chaque carte est découpée une fois pour toutes, sur l'ordinateur, par un arbre BSP (`carte.py`). La calculatrice le parcourt du côté du joueur d'abord, donc les murs arrivent du plus proche au plus lointain. Quand le plan de coupure est horizontal ou vertical et que le joueur regarde franchement à l'opposé, la moitié de l'arbre qui se trouve derrière lui n'est pas visitée.
- **Segments.** Chaque morceau de mur est ramené dans le repère de la caméra, coupé par le plan proche et par les deux bords du champ de vision de 90 degrés, puis projeté. Un mur vu de dos est écarté avant tout calcul.
- **Colonnes.** Le dessin se fait colonne par colonne. Deux tableaux de 128 colonnes gardent la ligne du haut et la ligne du bas encore visibles, comme `ceilingclip` et `floorclip` dans DOOM. Un mur plein ferme sa colonne ; une marche, une fenêtre ou une porte entrouverte la rétrécit seulement. Le parcours s'arrête dès que les 128 colonnes sont fermées.
- **Hauteurs du moment.** Le sol et le plafond de chaque secteur sont gardés en mémoire vive : une porte qui s'ouvre est un secteur dont le plafond monte de 4 unités par image.

### Le bas détail

En bas détail, le moteur ne calcule qu'une colonne sur deux et trace chaque point de mur sur deux points de large. Les coupures, les pentes et les tableaux de colonnes sont les mêmes : seules les boucles de colonnes existent en deux exemplaires, produits à partir du même texte par `gabarit.py`. Les ennemis, les objets, l'arme et la barre d'état gardent tout leur détail. En mode automatique, une image est calculée en bas détail quand la position ou l'angle du joueur ont changé depuis l'image précédente, en haut détail sinon : l'image se précise dès que le joueur s'arrête.

### Les niveaux en mémoire

`DOOM86N` range les neuf niveaux l'un après l'autre, chacun sous forme d'enregistrements (adresse, longueur, données), la grille de collision étant comprimée par répétitions. Au départ d'un niveau, le programme lit ses enregistrements directement dans la variable et les recopie à leur place dans le second bloc de travail : sommets, segments, arbre, secteurs, portes, choses, grille, et un en-tête (départ du joueur, totaux du bilan, niveau suivant, niveau de la sortie secrète, nom). Le reste du code ne connaît que ces adresses fixes.

### Les portes

La face d'une porte est la bande de mur entre son plafond et celui de la pièce voisine. Le moteur y trace des traverses horizontales, toutes les 48 unités, toutes les 24 pour une porte à clé, et un montant vertical au milieu. Un passage secret reste dessiné comme un mur.

### Armes, projectiles et barils

Les armes à balles et le corps à corps cherchent, parmi les ennemis debout et les barils entiers, celui dont la figure couvre le milieu de la vue et qui est le plus proche, à condition qu'il soit devant le mur de la colonne centrale. Une table donne pour chaque arme ses munitions, sa cadence, la largeur de sa visée et le nombre de tirages de dégâts.

Roquettes, plasma et boules de feu partagent six places de projectiles. Une roquette qui s'arrête recule d'un pas, pour sortir du mur, puis explose : tout ce qui se trouve à moins de 112 unités (sur le plus grand des deux écarts, en x et en y) perd 112 moins cette distance. Un baril fait de même quand il n'a plus de points de vie, et les barils voisins sautent à l'image suivante.

### Les objets devant ou derrière les murs

Pendant le tracé des murs, un troisième tableau retient pour chaque colonne la profondeur du mur qui l'a fermée. Les ennemis, les objets et les projectiles sont tracés après les murs : un point d'une figure ne s'affiche que dans les colonnes où la figure est plus proche que ce mur. Une figure que les murs cachent sur toute sa largeur n'est pas tracée du tout.

Les figures sont des dessins en traits, faits de points et d'arêtes (`figures.py`) : six poses par ennemi, une par objet, deux pour l'explosion, 73 figures en tout. De loin, une silhouette plus simple remplace l'ennemi. Le spectre reprend les figures du démon, tracées un point sur deux.

### Les ennemis

- Voir : un ennemi endormi regarde toutes les 8 images. Il voit le joueur si la ligne qui les relie ne traverse ni mur ni porte fermée.
- Entendre : un coup de feu réveille les ennemis des pièces reliées à celle du joueur par des portes ouvertes. Le poing ne fait pas de bruit.
- Poursuivre : un ennemi éveillé avance vers le joueur, glisse le long des murs, et part quelques pas au hasard s'il est coincé.
- Attaquer : de temps en temps, s'il voit le joueur, il tire, griffe, mord ou lance une boule de feu, selon son espèce. Le démon et le spectre n'attaquent qu'au contact.

### Déplacements

Le joueur est une boîte de 40 unités de côté. Elle ne passe ni dans une case hors de la carte, ni sous un plafond à moins de 56 unités du sol, ni sur une marche de plus de 24 unités. Les ennemis vivants, les barils entiers, les colonnes et les lampes barrent le passage. Les déplacements, les portes et les clés suivent exactement `physique.py`.

### Mémoire

Le programme (en D748h) contient le moteur, les déplacements, la boucle du titre et le chargement. Le premier bloc de travail, placé en 4000h par le port 5, reçoit la copie de `DOOM86D` : les sinus, la démo, les figures, le logo, les dessins des armes, les textes, et le code des ennemis, des armes, des objets, de la carte, du titre, du fondu, du bilan, de la barre d'état et du tracé des traits. Le second, placé en 8000h par le port 6, reçoit le niveau en cours, les variables et les tables de calcul. Les deux ports du système sont remis autour de chaque appel au système (affichage du texte), et un texte rangé dans un bloc est d'abord recopié dans le programme.

## Cadence

Sur la démo du premier niveau, ennemis et objets compris, le Z80 à 6 MHz calcule en haut détail 8,25 images par seconde en moyenne sur la première minute : 7,2 sur la première demi-minute, la plus chargée, 9,3 sur la seconde. La version précédente en faisait 7,9 (7,0 puis 8,8). En bas détail, la première demi-minute passe à 8,8 images par seconde.

Ce qui a été gagné cette fois, en plus du bas détail :

- **Sommets par tables.** Les coordonnées des sommets sont des multiples de 16 : leurs produits par le cosinus et le sinus de l'angle se lisent dans une table refaite quand le joueur tourne, et ramener un sommet dans le repère de la caméra ne demande plus que des additions.
- **Inverses jusqu'à 2 048.** La table des inverses couvre maintenant toutes les profondeurs jusqu'à 2 048 unités : presque plus aucune division pour projeter.
- **Coupures plus courtes.** Le rapport d'une coupure au bord du champ se calcule sur 8 bits.
- **Multiplication de 16 bits par 8** réécrite, plus courte de quelques dizaines de cycles par appel.

## Contenu

| Fichier | Rôle |
|---|---|
| `programme/` | les fichiers à envoyer à la calculatrice |
| `apercu.mp4` | le jeu tel qu'il s'affiche |
| `sources/asm/noyau.asm` | chargement des deux variables de données, lecture d'un niveau, boucle du jeu et du titre, clavier, départ d'un niveau |
| `sources/asm/jeu.asm` | déplacements, collisions, grille, effacement et copie de l'écran |
| `sources/asm/moteur.asm` | parcours de l'arbre, coupures, projection, boucles de colonnes, portes, profondeurs, calculs |
| `sources/asm/choses.asm` | ennemis, objets et projectiles à l'écran |
| `sources/asm/page.asm` | ennemis, projectiles, barils, armes, objets, carte, titre, fondu, bilan, portes, barre d'état, messages, tracé des traits, textes |
| `sources/niveaux.py`, `sources/tuiles.py` | les neuf niveaux, et le passage d'un dessin en cases aux secteurs |
| `sources/carte.py` | le niveau courant et la construction de son arbre BSP |
| `sources/physique.py` | la grille, les déplacements, les portes et les clés, l'enregistrement de la démo |
| `sources/ref.py` | le rendu des murs et des portes en Python, avec les mêmes calculs en entiers que le Z80 |
| `sources/figures.py` | les ennemis, les objets, l'explosion, le logo, la table des ennemis |
| `sources/graphismes.py` | les huit armes, leurs flammes, l'étiquette DEMO |
| `sources/export.py` | les données de `DOOM86D` et de `DOOM86N` |
| `sources/gabarit.py` | les deux exemplaires des boucles de colonnes (haut et bas détail) |
| `sources/verif.py`, `sources/trajets.json` | contrôle des niveaux et trajets d'essai |
| `sources/build.py`, `sources/fixjr2.py` | engendre les données, assemble, écrit `programme/` ; allonge les sauts trop courts |
| `sources/z80asm.py`, `sources/ti86file.py` | l'assembleur Z80 et l'écriture des fichiers 86 |
| `verification/parite.py`, `verification/lance.py`, `verification/mesure.py` | comparaison image par image avec `ref.py`, mesure de la cadence |

Reconstruire : `python3 build.py` dans `sources` (Python 3 seul). `python3 build.py test` construit une version de contrôle sans ennemis, sans arme ni textes dans la vue, dans `programme_test/`. Des versions d'essai vont dans `programme_essai/` : `essai` (une partie jouée par les touches d'un trajet, sans blessures, jusqu'au bilan), `bas` (bas détail dès le départ) et `armes` (une partie ordinaire avec toutes les armes, leurs munitions, 200 % de santé et d'armure). La variable d'environnement `DOOM_NIV` (1 à 8) fait partir ces versions d'un autre niveau, avec son trajet de `trajets.json`.

## Vérification

**Les niveaux.** `verif.py` promène un joueur dans chaque niveau avec les règles de `physique.py` : il ramasse les clés, ouvre les portes qu'il peut ouvrir, et vérifie que toutes les portes s'ouvrent, que chaque objet, chaque ennemi et chaque secret est atteignable, barils et décors comptés comme des obstacles, et que l'interrupteur de sortie est à portée. Les neuf niveaux passent ce contrôle, et tous les genres d'ennemis et d'objets y figurent au moins une fois. Le trajet trouvé sert ensuite aux essais.

**Le rendu.** Le code Z80 et `ref.py` font les mêmes calculs, avec les mêmes arrondis. La version de contrôle a été lancée dans l'émulateur avec la ROM 1.6 et la mémoire de l'écran relevée après chaque image, puis comparée point par point à l'image calculée en Python :

- niveau 1 : les 532 images de la démo sont identiques, en haut détail et en bas détail ; les 250 premières aussi avec la ROM 1.2 ;
- niveaux 2 à 8 : les 330 premières images du trajet d'essai sont identiques ; niveau 9 : les 243 images du trajet ;
- niveau 7 en bas détail : 300 images identiques.

**En jeu, dans l'émulateur**, ont été vus : le choix du niveau et de la difficulté au titre ; le nom du niveau à son départ ; les huit armes, F1 et F2, les compteurs de munitions ; une roquette et son explosion, le plasma, un tir de BFG qui tue les deux soldats en vue ; le démon, le sergent, le diable, le spectre en pointillés ; la clé jaune ramassée, son message et sa marque dans la barre d'état ; le niveau 3 joué par son trajet jusqu'au bilan, puis le départ du niveau 4 ; le niveau 8 joué jusqu'au bilan, puis l'écran de fin et le retour au titre ; le bas détail et la carte ; la mort du joueur.

**Les objets.** Six niveaux (3, 5, 6, 7, 8 et 9) ont été joués par un trajet qui passe sur tous leurs objets, sans blessures, puis l'inventaire a été relevé en mémoire au bilan : santé, armure et sa sorte, armes possédées, arme en main, sac à dos, les quatre compteurs de munitions, clés, rage, secrets et nombre d'objets pris correspondent à ce que donnent les objets du niveau, plafonds compris, et les soins inutiles à 100 % de santé sont bien restés sur place. Le fusil, la tronçonneuse et le lance-roquettes n'ont pas été ramassés ainsi (niveaux 2 et 4 non joués de cette façon) ; ils passent par le même code que les autres armes.

**La sortie secrète.** Le niveau 3 a été joué jusqu'à l'interrupteur de sa pièce secrète : après le bilan, c'est bien le niveau 9 qui est chargé.

**N'ont pas été vérifiés** : le retour du niveau 9 au niveau 4, les blessures du sol toxique et l'effet de la combinaison, les durées de l'invulnérabilité et de l'invisibilité, les dégâts du poing en rage, la part prise par l'armure bleue, les objets laissés par les ennemis, les barons au combat, les barils qui sautent en chaîne et l'effet des difficultés. L'équilibre des niveaux (nombre d'ennemis, quantité de munitions) n'a pas été éprouvé par de vraies parties complètes. Rien de tout cela n'a été essayé sur une vraie calculatrice.

`parite.py` demande l'émulateur, la classe qui le pilote par commandes et une ROM, dont les chemins sont en tête de `lance.py`.
