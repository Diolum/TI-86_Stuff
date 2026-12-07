# 36. L'écran de calcul : de ENTER au résultat

[Sommaire](README.md) | [Précédent](35_calcul_selon_les_types.md) | [Suivant](37_ecrans_et_editeurs.md)

L'écran de calcul est un contexte comme les autres (voir le [chapitre 24](24_contextes_erreurs_et_nombres.md)). Son descripteur est en `0A:5705h` ; il est installé en de nombreux endroits, et sa routine d'installation range `01h` dans la case du numéro de contexte, `C1B4h`. Sa première routine, `0A:5712h`, reçoit chaque touche.

## La touche ENTER

Chacune des routines de l'écran commence par consulter le bit 4 de `(IY+36)` : s'il est mis, le programme d'extension `HOME` est appelé avec le numéro de l'étape dans B, et il peut prendre la place de la routine ([chapitre 17](17_extensions_et_programmes_officiels.md)). La ligne en cours de saisie est l'équation `!`, tenue dans le tampon d'édition ([chapitre 38](38_tampon_d_edition.md)).

Quand la touche est ENTER (code `06h`), la routine enchaîne les étapes suivantes.

1. Elle remet à zéro `CEADh`, la position de rappel dans l'historique (`1852h`).
2. Elle remet à zéro `D057h`, la position du curseur gardée pour le retour sur l'écran, porte le curseur en fin de ligne (`09:61DAh`) et vérifie que la ligne n'est pas vide (`09:5F29h`). Elle passe ensuite à la ligne d'écran suivante (`01:74D5h`), fait écrire l'octet `FFh` en fin de ligne (`07:5CA5h`) et ferme l'édition (`09:62CFh`) : l'équation `!` reprend la taille de son texte.
3. Elle range dans l'historique l'équation `#`, c'est-à-dire la ligne exécutée la fois précédente, si elle fait de 1 à 126 octets (étape détaillée plus bas).
4. Elle cherche `#`, puis `!`, et échange leurs noms en écrivant directement dans la table des variables : la ligne qui vient d'être tapée devient `#`, et l'ancienne `#` devient `!`. Cette dernière est aussitôt rouverte vide (`09:6276h`) puis refermée : elle servira de ligne de saisie la fois suivante.
5. Elle lance l'interpréteur (`03:5823h`, voir le [chapitre 25](25_interpreteur_et_fonctions_numerotees.md)), qui commence par chercher `#` (`16A5h`). Juste avant, elle remet à zéro `C006h`, la touche en attente pour `getKy` ([chapitre 5](05_clavier.md)) ; pendant l'exécution, le bit 6 de `(IY+12)` est levé. Quand la ligne tapée est vide, les étapes 3 et 4 sont sautées : l'interpréteur exécute de nouveau `#`, la ligne précédente.
6. Elle affiche le résultat. Si une valeur est présente (bit 0 de `(IY+7)`), elle passe à `07:47B7h`, la mise en forme du résultat, où le programme d'extension `FORM` peut intervenir ([chapitre 17](17_extensions_et_programmes_officiels.md)) ; sinon, quand le bit 4 de `(IY+29)` est mis, ce que fait le calcul d'une régression (`08:642Ah`), `06:6FB6h` affiche les résultats statistiques ([chapitre 33](33_statistiques.md)) ; à défaut, si le bit 5 de `(IY+0)`, levé avant l'exécution (`0A:57DEh`), l'est encore, `07:4889h` écrit `Done` à partir de la colonne 17. La seule instruction qui remet ce bit à zéro est dans `Outpt(` (`03:7FE2h`). Tout cela n'a lieu que si le bit 2 de `(IY+2)` (`plotdisp`) est à zéro : sinon l'écran du graphe s'ouvre à la place (`0A:57EFh`).

## Un résultat plus large que l'écran

Un nombre dont le texte tient sur la ligne est écrit aligné à droite, précédé d'autant d'espaces qu'il en faut pour remplir 21 colonnes (`07:55B9h`). Les autres résultats passent par un affichage qui peut défiler : un vecteur, une liste, une matrice, une chaîne, et un nombre réel ou complexe dont le texte compte 22 caractères ou plus (tests en `07:47D0h` et `07:47ECh`). La ligne montre alors le début du résultat, et le caractère `…` prend la place de la première ou de la dernière colonne quand une partie reste cachée de ce côté. Un résultat de ce genre qui tient dans la largeur est poussé à droite par un décalage négatif (`07:55C6h`, `07:4833h`). Une matrice occupe une ligne par rangée, dans la limite des lignes libres (`07:5681h`).

Ce mode est marqué par le bit 3 de `(IY+1)` (`07:5664h`, `07:56B5h`). Deux cases gardent la position : `D140h` compte les caractères cachés à gauche, `D142h` les lignes cachées en haut. Les bits 2 à 5 de `(IY+14)` disent dans quel sens il reste quelque chose à voir : en haut, en bas, à gauche, à droite. Le texte affiché n'est gardé nulle part : à chaque décalage, `07:4914h` rappelle le dernier résultat (`3284h`, vers `03:677Dh`) et le réécrit en entier à la nouvelle position.

Tant que la marque est là, les flèches ne déplacent plus le curseur de la ligne de saisie. La routine des touches de l'écran (`0A:585Ah`) les envoie vers `07:48D0h` pour la gauche, `07:48FAh` pour la droite, `07:48DEh` pour le haut et `07:48ECh` pour le bas ; chacune décale d'un caractère ou d'une ligne si le bit du sens le permet, et ne fait rien sinon. Toute autre touche efface la marque (`0A:5840h`), et l'édition reprend. Quand l'écran remonte d'une ligne alors qu'un résultat de plusieurs lignes est affiché, `07:5576h` ajoute 1 à `D142h` pour que la position suive.

Une liste de douze nombres, `{1234.5678 2469.1356 …}`, s'affiche d'abord sous la forme `{1234.5678 2469.1356 …`. Après quatre appuis sur la flèche droite, la ligne devient `….5678 2469.1356 370…` : quatre caractères sont passés à gauche, et les deux bords portent le signe de la suite cachée.

![Liste tronquée puis décalée](images/36_liste.png)

*La liste de l'exemple, puis la même ligne après quatre appuis sur la flèche droite.*

## L'historique des lignes

Les dernières lignes exécutées sont gardées dans une zone de 128 octets, de `CE2Ch` à `CEABh`. La case `CEACh` compte les lignes gardées, `CE2Ah` pointe sur la fin de la zone. Avant d'ajouter une ligne, la routine retire les plus anciennes (`186Fh`) jusqu'à ce que la nouvelle tienne, puis décale le contenu (`LDDR`) et recopie la ligne en tête.

La touche de rappel de la dernière entrée (`kLastEnt`, code `77h`) passe par `1857h` : la position `CEADh` avance d'une ligne à chaque appui, et revient à zéro après la plus ancienne. À la position zéro, c'est l'équation `#` qui est rappelée.

## Voir aussi

Les lignes de l'écran des résultats statistiques et leur défilement sont décrits au [chapitre 33](33_statistiques.md). La mise en texte d'un nombre selon les modes d'affichage est décrite au [chapitre 24](24_contextes_erreurs_et_nombres.md).

---
[Sommaire](README.md) | [Précédent](35_calcul_selon_les_types.md) | [Suivant](37_ecrans_et_editeurs.md)
