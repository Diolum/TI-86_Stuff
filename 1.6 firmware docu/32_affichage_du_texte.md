# 32. Affichage du texte

[Sommaire](README.md) | [Précédent](31_schema_electrique.md) | [Suivant](33_statistiques.md)

Le texte s'écrit de deux façons. La grande police sert à l'écran de calcul et aux éditeurs : chaque caractère occupe une case fixe d'une grille. La petite police sert aux écrans graphiques et aux menus : les caractères ont chacun leur largeur et se placent au pixel près. Les routines sont en page 01h ; Texas Instruments en publie les noms et les entrées système. Les dessins des caractères sont décrits au [chapitre 7](07_ecran_et_contraste.md).

## La grande police

L'écran est vu comme une grille de 8 lignes de 21 caractères. Chaque case fait 6 points de large et 8 de haut : les 7 lignes du dessin, puis une ligne vide. La position du curseur est dans `_curRow` (`C00Fh`) et `_curCol` (`C010h`).

### Un caractère : `_putmap` (`7164h`)

La routine écrit le caractère A à la position du curseur sans la changer. Un code nul ou supérieur à `ECh` est remplacé par `D0h`. Le dessin est trouvé par `3A7Ch`, qui mène à `42AFh` en page 0Ch. L'adresse dans la mémoire de l'écran se calcule ainsi : 128 octets par ligne de texte, puis 3 octets pour 4 caractères, puisque quatre cases de 6 points font 24 bits. Selon le reste de la colonne divisée par 4, le dessin est décalé et fondu avec les bits voisins, ligne par ligne sur 8 lignes de points.

La dernière colonne de la grille, la 21e (colonne 20), reçoit un traitement à part (`01:71BCh` à `71D3h`). Chaque dessin de la grande police occupe les 5 bits de droite de sa case de 6 points, le point de gauche restant blanc, si bien que le caractère de la colonne 20 couvre les points 121 à 125 de la ligne. Les deux derniers points de l'écran, 126 et 127, sont hors de la grille. En écrivant dans cette colonne, `_putmap` efface le point 126 (masque `FDh`) et ne touche pas au point 127. C'est là que l'indicateur d'activité dessine son motif, sur le seul bit 0 des octets `FC0Fh`, `FC1Fh` et suivants (`012Ah` à `0149h`) : la colonne blanche du point 126 sépare toujours le texte de l'indicateur, même en écriture inversée, où la case entière, point de gauche compris, devient noire.

Deux drapeaux changent le résultat. Avec `textInverse` (bit 3 de `(IY+5)`), chaque ligne du dessin est inversée : le caractère s'écrit en blanc sur noir. Avec `appTextSave` (bit 1 de `(IY+13)`), le code du caractère est aussi rangé dans `_textShadow` (`C0F9h`), une copie de l'écran en 168 codes, 8 lignes de 21. Cette copie permet de redessiner l'écran de calcul après un menu ou un graphe.

### `_putc` (`7236h`) et le passage à la ligne

`_putc` écrit le caractère, puis avance le curseur d'une colonne. À la 21e colonne, elle appelle `_newline`. Le code `D6h` n'est pas dessiné : il signifie fin de ligne. La routine `76F4h` remplit alors le reste de la ligne d'espaces, puis le curseur passe à la ligne suivante.

`_newline` (`74D5h`) remet la colonne à 0 et descend d'une ligne. Si la ligne suivante dépasse la zone de texte, et seulement si `appAutoScroll` (bit 2 de `(IY+13)`) est mis, l'écran défile : chaque ligne de texte remonte de 128 octets dans la mémoire de l'écran, la dernière est effacée, et le drapeau `textScrolled` (bit 2 de `(IY+5)`) est levé. Quand `appTextSave` est mis, `_textShadow` défile de même et sa dernière ligne est remplie d'espaces.

La zone de texte est bornée par deux cases : `D13Dh` donne sa première ligne, `D13Eh` le nombre de lignes utilisables. Avec un menu en bas de l'écran, `D13Eh` vaut 7 ; c'est la même case qui règle la hauteur de la copie du graphe ([chapitre 30](30_graphique.md)).

### Les chaînes

- `_puts` (`72FFh`) écrit une chaîne terminée par un octet nul, caractère par caractère par `_putc`. Elle rend la retenue quand toute la chaîne a été écrite, et s'arrête sans retenue si le curseur sort de la zone de texte.
- `_putps` (`7318h`) écrit une chaîne dont le premier octet donne la longueur.
- `72D6h` écrit HL en décimal sur cinq caractères : elle forme les chiffres à partir de `C089h`, remplace les zéros de tête par des espaces, puis passe la chaîne à `_puts`.

## La petite police

`_vputmap` (`775Dh`) écrit un caractère à la position du crayon, `_penCol` (`C37Ch`) et `_penRow` (`C37Dh`), en pixels. Le dessin, trouvé par `3A88h`, commence par sa largeur, qui est ajoutée à `_penCol`. Si le caractère dépasse le bord droit (colonne 128, ou une limite propre à un contexte), il n'est pas écrit. Le dessin compte 6 lignes, ou 7 quand `textEraseBelow` (bit 1 de `(IY+5)`) demande d'effacer aussi la ligne de dessous.

![Petite police](images/32_petite_police.png)

*Les menus s'écrivent en petite police (ici 2nd CHAR puis GREEK) ; la grande police reste celle des lignes de texte.*

Cette limite propre sert à l'éditeur de listes (contexte `0Eh`). Le nom de chaque colonne y est écrit en tête par `0B:5292h`, qui range en `D082h` la colonne de départ plus 33 points et lève le bit 3 de `(IY+27)` le temps de l'écriture. Tant que ce bit est levé et que l'écran courant est `0Eh`, `_vputmap` compare la fin du caractère à `D082h` au lieu de 128 (`01:777Bh` à `01:778Fh`) : un nom trop long pour sa colonne s'arrête au dernier caractère qui tient. Une colonne sans liste montre `________` (texte `28DAh`).

Le caractère va dans la mémoire de l'écran, ou dans le tampon graphique `_plotSScreen` quand le bit 6 de `(IY+24)` est mis : c'est ainsi que les textes d'un graphe restent dans le tampon et réapparaissent quand le graphe est recopié.

`_vputs` (`7885h`) écrit une chaîne terminée par un octet nul, `_vputsn` (`7896h`) un nombre donné de caractères.

## Effacer l'écran

`_clrLCD` (`7669h`) met à zéro les 1024 octets de la mémoire de l'écran. Pendant l'effacement, elle met de côté le bit 0 de `C3F7h`, qui est `indicRun` (`(IY+18)`), le remet à zéro et le rétablit ensuite (`01:7680h`) : l'interruption ne fait donc pas tourner l'indicateur d'activité dans la mémoire de l'écran pendant qu'elle est vidée. `_clrScrn` (`768Dh`) fait la même chose et, si `appTextSave` est mis, remplit `_textShadow` d'espaces.

## L'indicateur d'activité

Pendant un calcul ou un programme, un petit motif tourne dans le coin en haut à droite. `_runindicon` (`78A2h`) lève `indicRun` (bit 0 de `(IY+18)`) et prépare deux cases : `C087h`, un compteur, et `C088h`, le motif. L'interruption d'horloge appelle `012Ah` tant que le drapeau est levé (`00A0h`). Tous les 28 appels, la routine fait tourner le motif d'un bit et l'écrit sur 8 lignes de la dernière colonne de points, le bit 0 des octets `FC0Fh`, `FC1Fh` et suivants. `_runindicoff` (`78BAh`) baisse le drapeau et efface cette colonne sur 9 lignes.

---
[Sommaire](README.md) | [Précédent](31_schema_electrique.md) | [Suivant](33_statistiques.md)
