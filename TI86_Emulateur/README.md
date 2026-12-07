# Émulateur TI-86 1.0

Émulateur de la calculatrice TI-86 écrit en Java 8. Il reproduit le matériel de la carte d'après son schéma (processeur T6A43, ROM ou flash de 256 Ko, RAM de 128 Ko). Aucune routine de ROM n'y est reconnue ni remplacée, si bien que n'importe quelle image de ROM de 256 Ko peut y être chargée. Le code en cours d'exécution se lit sous forme de listing désassemblé ou de graphe de blocs, la mémoire se lit et se modifie, et chaque lecture ou écriture du processeur est notée avec sa valeur.

## Lancement

Java 8 ou une version plus récente suffit.

| Système | Lancement |
|---|---|
| macOS | double-clic sur `Lancer_emulateur.command` (ou sur `TI86_Emulateur.jar`) |
| Windows | double-clic sur `Lancer_emulateur.bat` (ou sur `TI86_Emulateur.jar`) |
| ligne de commande | `java -jar TI86_Emulateur.jar` ou `java -jar TI86_Emulateur.jar --rom fichier.rom` |

Au premier lancement, une fenêtre demande l'image de la ROM. La dernière ROM ouverte est rouverte aux lancements suivants. La calculatrice démarre éteinte, comme la vraie après la mise en place des piles : la touche ON l'allume.

macOS peut refuser d'ouvrir un fichier `.command` téléchargé. Un clic droit sur le fichier puis « Ouvrir » lève ce blocage une fois pour toutes.

L'option `--essai image.png` démarre la ROM sans fenêtre, appuie sur ON, tape 2 + 3 ENTER et enregistre l'écran obtenu dans `image.png`. Avec la ROM prototype, l'écran affiche « 2+3 » puis « 5 ».

## La fenêtre

À gauche, la calculatrice : la face avant aux couleurs de la vraie TI-86 (boîtier noir mat, tour de l'écran noir brillant, touches noires, chiffres et croix directionnelle gris foncé, touche 2nd orange pâle, touche ALPHA bleu gris, fonctions de 2nd en orange et lettres d'ALPHA en bleu au-dessus des touches), avec l'écran de 128 x 64 points à la place de l'écran dessiné, en points sombres sur fond vert gris comme un afficheur à cristaux liquides. Comme sur la vraie calculatrice, les points ne vont pas jusqu'au bord de la vitre : une bande vide, large de deux points, les entoure. Au centre, six onglets. À droite, les registres du processeur.

La calculatrice garde sa taille quand la fenêtre change de taille ; si la fenêtre est trop basse, sa colonne défile. Le menu Affichage choisit la taille (de 40 à 100 % du dessin) et revient au dessin noir et blanc de la notice. L'écran est redessiné dès que son contenu change, que la souris soit sur la calculatrice ou non.

### La calculatrice

Un clic sur une touche l'enfonce tant que le bouton de la souris reste appuyé. Un clic droit la maintient enfoncée jusqu'au clic droit suivant, ce qui permet de tenir plusieurs touches à la fois. Une bulle sur chaque touche indique son groupe et sa ligne dans la matrice du clavier.

Le clavier du PC agit sur la calculatrice quand elle a le focus (un clic sur son image le lui donne).

| Touche du PC | Touche de la TI-86 |
|---|---|
| chiffres, `+ - * / . , ( ) ^` | touches correspondantes ; en AZERTY, avec ou sans Maj |
| `[` et `]` | `(` et `)` |
| Entrée | ENTER |
| Retour arrière, Suppr | DEL |
| Fin | CLEAR |
| Maj tapée seule | 2nd |
| Ctrl tapée seule | ALPHA |
| Échap | EXIT |
| Page suivante, Inser | MORE |
| flèches | flèches |
| F1 à F5 | F1 à F5 |
| Début, F12 | ON |
| Tab | (-) |
| `²`, Q | x² |
| R, `=` | STO |
| G, T, P, U | GRAPH, TABLE, PRGM, CUSTOM |
| L, S, C, N, E, X | LOG, SIN, COS, LN, EE, x-VAR |

Maj et Ctrl ne touchent la calculatrice que tapées seules : tenues avec une autre touche, elles servent au clavier du PC (les chiffres d'un clavier AZERTY demandent Maj).

### Barre d'outils et menus

| Commande | Effet |
|---|---|
| Ouvrir une ROM | charge une image de ROM, vide la RAM et remet le processeur à zéro |
| Marche, Pause (F5) | lance ou arrête l'exécution |
| Pas (F7) | exécute une instruction |
| Pas par-dessus (F8) | exécute un CALL et la routine appelée, puis s'arrête après le CALL |
| Jusqu'au retour (Maj F8) | continue jusqu'au retour de la routine en cours |
| Remise à zéro | broche RESET : le processeur repart de 0000h, la RAM garde son contenu |
| ON | touche ON |
| Vitesse | réelle (6 MHz), x2, x4, x10 ou maximale |

Des fichiers de la TI-86 déposés sur la calculatrice partent par le câble link, comme depuis l'onglet du câble.

Le menu Fichier enregistre le contenu de U2 (ROM ou flash, avec ce que la ROM y a écrit) et de U3, recharge une image de RAM, enregistre et recharge l'état complet de la machine (ROM, RAM, registres, ports), et charge un fichier d'étiquettes. Le menu Machine retire toutes les piles (RAM effacée). Le menu Affichage montre les zones sensibles des touches, choisit la taille de la calculatrice, passe de la face en couleur au dessin de la notice et règle les niveaux de gris (voir plus bas).

### Onglet Graphe

La routine en cours est découpée en blocs d'instructions reliés par des flèches, comme dans un désassembleur interactif : vert quand la condition d'un saut est remplie, rouge quand elle ne l'est pas, bleu pour un enchaînement sans condition, pointillé pour un retour en arrière (une boucle). Le bloc qui contient PC est encadré en orange et l'instruction en cours est surlignée.

La case « Suivre la routine en cours » fait suivre le graphe pendant l'exécution. La routine en cours est celle du dernier CALL encore actif. Un double clic sur un CALL ouvre la routine appelée, y compris à travers les relais d'appel entre pages de la ROM (CALL 28EEh ou 291Bh suivi de l'adresse et de la page). « Retour » revient au graphe précédent, « Tout voir » montre le graphe entier, « Aller à » ouvre le graphe d'une adresse (`aaaa` dans l'espace du processeur, `pp:aaaa` pour l'adresse aaaa de la page pp de la ROM). La molette zoome, un glisser déplace la vue, le clic droit ouvre un menu (point d'arrêt, exécution jusqu'à l'instruction, listing, note).

### Onglet Code

Le listing désassemblé, avec l'adresse, les octets, l'instruction et le commentaire. Les adresses des pages de la ROM s'écrivent `pp:aaaa`. Un clic dans la marge pose ou retire un point d'arrêt. Le clic droit ouvre le menu : point d'arrêt, exécution jusqu'ici, graphe depuis l'instruction, note, déplacement de PC sur l'instruction, saut à la destination.

### Onglet Mémoire

Trois vues : la ROM ou flash U2 (256 Ko, adresses physiques), la RAM U3 (128 Ko) et l'espace de 64 Ko tel que le processeur le voit avec les pages en place. Chaque octet est modifiable en tapant sa nouvelle valeur. Un octet lu depuis peu est coloré en bleu, un octet écrit depuis peu en rouge, la couleur s'effaçant avec le temps. Le clic droit pose un arrêt à la lecture ou à l'écriture de l'octet. Les boutons PC, SP et Écran amènent la vue sur le code en cours, sur la pile ou sur la mémoire d'écran.

### Onglet Valeurs lues et écrites

Le journal des accès du processeur : cycle, instruction qui a fait l'accès, type (code, lecture, écriture, écriture refusée, entrée ou sortie de port, interruption), adresse vue par le processeur, puce et adresse physique, valeur en hexadécimal et en binaire. Les cases filtrent les types, deux champs limitent la plage d'adresses. « Figer » arrête le défilement, « Enregistrer en CSV » écrit le journal dans un fichier. Les 131 072 derniers accès sont gardés.

### Onglet Matériel (schéma)

L'état des broches du T6A43, avec leurs numéros, relevé une quinzaine de fois par seconde. Chaque voyant résume ce que sa broche a fait depuis l'image précédente : éteint si elle est restée au repos, allumé si elle est restée active, à demi allumé si elle a changé ; pour les sélections de puces et l'écriture, l'éclat suit la part des accès où la broche était active. Les broches suivies : adresse physique A17 à A0, données D7 à D0, sélection de U2 (ROM_CE_CPU, ROM_OE), de U3 (RAM_CE1) et écriture (WE) ; groupes du clavier écrits sur le port 1 (KEY_L9, KEY_C1 à KEY_C6), lignes lues (KEY_L1 à KEY_L8), BAT_THR et ON ; interruptions ; bits de contraste ; mémoire d'écran ; lignes du port link. Le tableau de la matrice du clavier montre les touches enfoncées. Les cases du haut choisissent le type de U2 (flash ou ROM masquée), simulent des piles faibles et tirent les fils du link depuis l'extérieur.

### Registres

Tous les registres se modifient d'un double clic, les indicateurs d'une case. En dessous : cycles écoulés, état des interruptions, valeur et sens des ports 0 à 7, haut de la pile. La liste des appels en cours donne pour chaque CALL ou interruption la routine appelée et l'adresse de retour ; un double clic ouvre son graphe.

### Onglet Câble link

Le port link est émulé fil par fil. Le câble relie des appareils qui ne peuvent que tirer un fil à la masse, comme sur la carte : la calculatrice par ses sorties `COM1_OUT` et `COM2_OUT`, et un appareil virtuel qui joue le rôle de l'autre bout du câble. Cet appareil échange les bits exactement comme le fait la ROM (le fil rouge tiré pour un 0, le blanc pour un 1, l'accusé sur l'autre fil, puis les deux relâchés), avec un délai de réaction de 5 µs et une pause de 1 ms avant chaque paquet. Il ne lit jamais la mémoire de la calculatrice : tout passe par le port 7, si bien qu'une ROM modifiée ou un autre système qui utilise le port link se comporte comme avec un vrai câble. Le temps de l'appareil est celui de la calculatrice, en cycles : l'échange se déroule de la même façon à vitesse réelle ou à vitesse maximale, et il attend quand l'émulation est à l'arrêt.

| Commande | Effet |
|---|---|
| Envoyer des fichiers | un ou plusieurs fichiers de la TI-86, choisis ensemble dans le sélecteur (Cmd-clic ou Maj-clic sur macOS, Ctrl-clic ou Maj-clic ailleurs), ou déposés sur l'onglet ou sur la calculatrice ; un envoi demandé pendant un échange attend son tour et part dès la fin du précédent, et « Arrêter l'échange » vide aussi cette file d'attente (`.86p`, `.86s`, `.86l`, `.86m`, `.86v`, `.86n`, `.86c`, `.86k`, `.86e`, `.86d`, `.86i`, `.86w`, `.86g` à plusieurs variables, `.86b` sauvegarde complète) |
| automatique (choix par défaut) | d'abord comme une autre TI-86 ; si la calculatrice n'accuse pas l'en-tête dans la seconde, elle n'est pas dans LINK RECV, et l'envoi reprend comme un ordinateur, sans rien lui demander |
| comme une autre TI-86 | paquets d'en-tête `06h` avec l'octet d'appareil `86h` : la calculatrice doit attendre dans LINK, RECV ; elle pose ses questions comme avec une vraie calculatrice (nom déjà pris, sauvegarde complète à confirmer par CONT) |
| comme un ordinateur, sans rien demander | paquets `C9h` avec l'octet `06h`, reçus pendant l'attente d'une touche, sans aucune manipulation sur la calculatrice ; la calculatrice prend une variable par échange, si bien qu'une pause de 1,2 s sépare deux variables, et un en-tête non accusé est renvoyé jusqu'à trois fois ; une sauvegarde complète ne passe pas par ce chemin |
| au chargeur flash du prototype | blocs de 256 octets envoyés au chargeur de la page 0Fh, lancé par [2nd] [MODE] puis [ALPHA] [LN] (écran « Waiting ») |
| Se présenter comme | octet d'appareil des réponses : `86h` comme une TI-86, `06h` comme un ordinateur |
| Recevoir ce que la calculatrice envoie | dès que la calculatrice tire un fil, l'appareil répond comme une TI-86 dans RECV : il accepte chaque variable (LINK, SEND, puis XMIT) et l'enregistre dans le dossier de réception, un fichier par variable, nommé d'après la variable ; une sauvegarde complète (BCKUP) donne un fichier `.86b` |
| Récupérer des variables | demande la liste des variables (`A2h` de type 15h), puis les variables choisies une à une (`A2h`), sans rien toucher sur la calculatrice, qui doit seulement attendre une touche ; elles sont enregistrées dans le dossier de réception |
| Copie d'écran par le câble | demande `6Dh` : la calculatrice envoie les 1 024 octets de son écran, enregistrés en PNG dans le dossier de réception |
| Arrêter l'échange | abandonne l'échange en cours et relâche les deux fils |
| Brancher une seconde TI-86 émulée | ouvre une seconde fenêtre avec la même ROM et une RAM vide, branchée sur le même câble (aussi dans le menu Machine) |

Le journal de l'onglet montre chaque paquet dans les deux sens : octet d'appareil, commande, longueur, et le début des données.

Pour essayer un système qui utilise le port link, la classe `LinkPeer` accepte des échanges écrits à la main : `custom(nom, corps)` lance une suite d'appels à `packetSend` (octet d'appareil, commande, données ou longueur) et `packetRecv` (délai en secondes), qui passent par les mêmes bits que le reste.

Avec la seconde TI-86, les deux calculatrices sont exécutées par la même boucle, en alternance par tranches de 48 cycles (8 µs). Chacune voit donc les fils bouger au plus 8 µs après l'autre, bien plus vite que les boucles d'attente de la ROM. Un transfert se fait comme entre deux vraies calculatrices : LINK, RECV sur l'une, LINK, SEND, XMIT sur l'autre, dans les deux sens. La réception automatique de l'appareil virtuel est coupée tant que la seconde TI-86 est branchée, pour ne pas intercepter leurs échanges. Fermer la seconde fenêtre la débranche.

Format des fichiers de variables : « `**TI86**` », 1Ah 0Ah 00h, 42 octets de commentaire, la taille des données sur deux octets, puis chaque variable (0Ch 00h, taille, type, longueur du nom, nom sur 8 octets complété par des espaces, taille, données) et enfin la somme des octets des données sur 16 bits. Une sauvegarde complète a un en-tête de 9 octets (taille du bloc 1, type 1Dh, tailles des blocs 2 à 4), suivi des quatre blocs, chacun précédé de sa taille.

Fichiers pour le chargeur flash :

- `.86u` ou `.hex` : texte Intel HEX, avec ou sans en-tête binaire devant la première ligne `:` ; un enregistrement de type 02h donne le numéro de page de la ROM, comme dans les fichiers de mise à jour des calculatrices TI ; les adresses sont prises dans la page (0000h à 3FFFh ou 4000h à 7FFFh) ;
- `.rom` ou `.bin` : image brute, découpée en pages de 16 Ko à partir de la page 0.

Chaque bloc part avec un en-tête de 10 octets (taille 0100h, type 16h, adresse dans la fenêtre 4000h à 7FFFh, page), puis ses 256 octets ; le chargeur les écrit dans la flash par le port 5 à `page OR C0h`. Les octets d'un bloc absents du fichier sont repris de la ROM émulée, et la case « seulement les blocs qui diffèrent » évite de réécrire ce qui est déjà en place. U2 doit être en mode flash (onglet Matériel). À la fin, le chargeur affiche « Done » et redémarre la calculatrice, qui attend ON.

## Le matériel émulé

### Carte mémoire du processeur

| Adresses | Contenu |
|---|---|
| 0000h à 3FFFh | page 0 de la ROM, toujours en place |
| 4000h à 7FFFh | choisie par le port 5 |
| 8000h à BFFFh | choisie par le port 6 |
| C000h à FFFFh | page 0 de la RAM, toujours en place |

Les bits 7 et 6 de la valeur écrite sur le port 5 ou 6 choisissent la puce :

| Bits 7 et 6 | Fenêtre |
|---|---|
| 00 | page `v & 0Fh` de la ROM, en lecture seule |
| 01 | page `v & 07h` de la RAM |
| 10 | aucune puce : lecture à FFh, écriture sans effet |
| 11 | page `v & 0Fh` de la ROM avec l'écriture permise (programmation de la flash) |

La valeur 80h ne peut pas être une écriture en flash : la ROM prototype l'écrit sur le port 6 avant de ranger un code de touche en 8000h, à un moment où rien ne doit changer dans la ROM.

### Ports

| Port | Lecture | Écriture |
|---|---|---|
| 0 | dernière valeur écrite | base de la mémoire d'écran : C000h + (bits 5 à 0) x 100h |
| 1 | lignes du clavier, 0 = touche enfoncée | groupes du clavier (bit à 0 = groupe interrogé), bit 7 BAT_THR |
| 2 | dernière valeur écrite | contraste, 0 à 1Fh |
| 3 | bit 0 interruption ON en attente, bit 1 interruption d'horloge en attente, bit 3 état de ON (0 = enfoncée) | bit 0 autorise l'interruption ON, bit 1 autorise l'horloge (0 l'acquitte), bit 3 allume l'écran |
| 4 | dernière valeur écrite | alimentation |
| 5, 6 | dernière valeur écrite | page des fenêtres 4000h et 8000h |
| 7 | bit 0 fil rouge, bit 1 fil blanc (1 = au repos), bits 7 à 2 de la dernière valeur écrite | bits 2 et 4 tirent le rouge, bits 3 et 5 tirent le blanc |

### Clavier

| Groupe (bit du port 1) | Lignes 0 à 7 |
|---|---|
| 0 | BAS, GAUCHE, DROITE, HAUT |
| 1 | ENTER, +, -, x, /, ^, CLEAR |
| 2 | (-), 3, 6, 9, ), TAN, CUSTOM |
| 3 | ., 2, 5, 8, (, COS, PRGM, DEL |
| 4 | 0, 1, 4, 7, EE, SIN, TABLE, x-VAR |
| 5 | (ligne 0 libre), STO, virgule, x², LN, LOG, GRAPH, ALPHA |
| 6 | F5, F4, F3, F2, F1, 2nd, EXIT, MORE |

ON est câblée à part, sur la broche 15 du T6A43.

### Horloge et interruptions

Le processeur tourne à 6 MHz. L'interruption d'horloge arrive tous les 30 000 cycles, soit environ 200 fois par seconde, et l'appui sur ON déclenche sa propre interruption quand le port 3 l'autorise. Le processeur se met en mode 1 (saut en 0038h) ou en mode 2 selon le programme. Une instruction HALT attend la prochaine interruption.

### Écran et niveaux de gris

Les cristaux liquides de la vraie calculatrice mettent quelques dizaines de millisecondes à changer d'état. Un programme qui alterne assez vite deux images (par le port 0, qui choisit la zone de RAM affichée) fait donc voir leur moyenne : c'est ainsi que les jeux et les démos obtiennent des gris sur un écran qui n'a que deux états par point.

L'option « Niveaux de gris (persistance de l'écran) » du menu Affichage, cochée au départ, reproduit cet effet. L'émulateur note ce que montre l'écran par tranches de 5 ms et affiche pour chaque point la proportion du temps où il était noir pendant les 30 dernières millisecondes, en nuances entre le fond et l'encre. Une image fixe s'affiche telle quelle ; un point montré deux tops sur trois sort en gris foncé, un top sur trois en gris clair. Décochée, l'écran montre seulement la dernière image envoyée, ce qui fait clignoter les programmes en niveaux de gris.

### Flash AT29C020

En mode flash, U2 reconnaît les séquences de commande de l'AT29C020 : écriture par secteurs de 256 octets, directe tant que la protection logicielle est inactive et précédée de la séquence AAh, 55h, A0h une fois qu'elle est active ; mise en place et levée de cette protection ; lecture de l'identifiant (1Fh, DAh). La puce démarre sans protection, comme le suppose le chargeur de la ROM prototype, qui écrit sans séquence. Un secteur chargé est écrit dans la puce quand le programme passe à un autre secteur, relit U2 ou cesse d'écrire pendant 150 µs ; les octets du secteur qui n'ont pas été chargés passent à FFh (la fiche de l'AT29C020 les dit indéterminés). En mode ROM masquée, toute écriture dans U2 est sans effet et notée « écriture refusée ».

### N'importe quelle ROM

Aucune routine de la ROM n'est reconnue ni remplacée : tout passe par le processeur, la mémoire et les ports décrits ci-dessus. Une image plus courte que 256 Ko est complétée par des octets FFh, une image plus longue est coupée à 256 Ko.

## Face avant en couleur

Le dessin en couleur (`res/fr/diolum/ti86/ti86_face_couleur.png`) est tiré du dessin de la notice par `outils/colorise_face.py` (Python 3, avec numpy, scipy et Pillow), d'après une photo de la calculatrice : boîtier noir mat, tour de l'écran noir brillant, touches noires, chiffres, point, (-) et croix directionnelle gris foncé, 2nd orange pâle et ALPHA bleu gris ; au-dessus des touches, les fonctions de 2nd (dont M1 à M5 et alpha) sont en orange, de la teinte de la touche 2nd, et les lettres d'ALPHA en bleu, de la teinte de la touche ALPHA. Le script reconnaît chaque touche par sa place dans le dessin et sépare, au-dessus d'elle, la fonction de 2nd (à gauche) de la lettre d'ALPHA (le dernier mot court, à droite). Le boîtier est colorié jusqu'au trait du contour, coins arrondis compris, et rien n'est peint au-dehors. Le trait du haut, presque effacé au milieu du dessin de la notice, a été redessiné dans `ti86_face.png`.

## Étiquettes et notes

Les commentaires du listing et du graphe viennent d'un fichier d'étiquettes. Celui de la ROM prototype ti86v16 (somme CRC32 DC83123E), tiré du wiki de rétro-ingénierie de la TI-86, est intégré : il est chargé automatiquement quand cette ROM est ouverte. Les notes ajoutées depuis le listing ou le graphe sont enregistrées dans un fichier texte à côté de la ROM, nommé comme elle suivi de `.labels.txt`.

Format d'un fichier d'étiquettes, une entrée par ligne :

| Ligne | Sens |
|---|---|
| `CRC xxxxxxxx` | somme CRC32 de la ROM à laquelle le fichier s'applique |
| `RELAIS aaaa bbbb` | adresses des routines de relais entre pages (suivies dans le code de l'adresse et de la page) |
| `R ooooo texte` | commentaire à l'adresse ooooo de la ROM (adresse physique, 0 à 3FFFFh) |
| `M aaaa nom` | nom d'une case de mémoire vue par le processeur |
| `U ooooo texte` | note de l'utilisateur, à l'adresse physique ooooo (40000h à 5FFFFh pour la RAM) |

Les lignes qui commencent par `#` sont ignorées.

## Ce qui n'est pas émulé

- Le pilote de l'écran est représenté par son résultat : l'image affichée est relue en mémoire à chaque rafraîchissement de la fenêtre, sans le balayage ligne par ligne du T6A43. Le contraste est noté mais n'assombrit pas l'affichage, qui reste en noir et blanc.
- Le câble n'a pas de capacité ni de résistance : un fil change de niveau à l'instant où un appareil le tire ou le relâche.
- Le temps d'accès des mémoires n'ajoute aucun cycle d'attente.

## Recompiler

Les sources sont dans `src`, les ressources (dessin de la calculatrice, étiquettes) dans `res`. `compiler.sh` (macOS, Linux) ou `compiler.bat` (Windows) refait `TI86_Emulateur.jar` avec un JDK 8 ou plus récent ; les classes produites visent Java 8.

| Fichier | Rôle |
|---|---|
| `Z80.java` | processeur Z80 complet, instructions non documentées comprises |
| `TI86.java` | matériel de la carte : pagination, ports, clavier, horloge, flash, journal des accès, points d'arrêt |
| `AccessLog.java` | journal circulaire des accès |
| `Disasm.java` | désassembleur, avec les relais entre pages |
| `Flow.java` | découpage d'une routine en blocs et placement du graphe |
| `Labels.java` | étiquettes et notes |
| `CalcPanel.java` | calculatrice, écran et clavier |
| `CodePanel.java`, `GraphPanel.java`, `HexPanel.java`, `LogPanel.java`, `HardwarePanel.java`, `RegsPanel.java` | onglets et panneau des registres |
| `LinkCable.java` | le câble : deux fils au repos haut, que chaque appareil peut tirer à la masse |
| `LinkPeer.java` | l'appareil virtuel du câble : bits, octets, paquets, envoi, réception, chargeur flash, copie d'écran |
| `TIFile.java` | lecture et écriture des fichiers de la TI-86, lecture des fichiers pour le chargeur flash |
| `LinkPanel.java` | onglet du câble link |
| `MainFrame.java`, `Main.java` | fenêtre, exécution, seconde calculatrice, fichiers, point d'entrée |
