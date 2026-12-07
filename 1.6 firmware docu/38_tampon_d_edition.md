# 38. Le tampon d'édition

[Sommaire](README.md) | [Précédent](37_ecrans_et_editeurs.md) | [Suivant](39_code_non_atteint.md)

Une ligne tapée sur l'écran de calcul, un programme ouvert dans son éditeur ou une équation du solveur s'écrivent directement dans la variable qui les garde. Pendant la saisie, toute la mémoire libre est prêtée à cette variable, et un trou sépare le texte placé avant le curseur du texte placé après. Taper un caractère le pose au début du trou ; déplacer le curseur fait passer un caractère d'un côté du trou à l'autre. Les routines qui tiennent ce tampon sont en page 09h, de `5DD1h` à `6313h`, et le reste de la ROM les appelle par des relais de la page 0.

## Les quatre pointeurs

Le tampon est décrit par quatre pointeurs de trois octets, une page de RAM puis une adresse, sous la forme que lit `_load_ram_ahl` ([chapitre 20](20_carte_de_la_memoire.md)).

| Case | Ce qu'elle désigne | Écriture | Lecture |
|---|---|---|---|
| `D059h` | le début du texte | `09:6233h` (relais `2D32h`) | `09:6305h` |
| `D05Ch` | le curseur : la fin du texte placé avant lui, le début du trou | `06:414Fh` (relais `2D38h`) | `09:6313h` |
| `D05Fh` | la fin du trou, le début du texte placé après le curseur | `07:67E2h` (relais `2B9Ah`) | `09:62FEh` |
| `D062h` | la fin du texte | `09:6289h` (relais `2BA6h`) | `09:630Ch` |

Le texte placé avant le curseur va de `D059h` à `D05Ch`, le trou de `D05Ch` à `D05Fh`, le texte placé après le curseur de `D05Fh` à `D062h`. Le bit 2 de `(IY+1)` indique qu'une édition est ouverte. Les lignes d'un programme sont séparées par le caractère `D6h` (↵), que l'affichage montre sous la forme d'un deux-points en début de ligne (`01:725Eh`).

## Ouvrir et fermer une édition

La routine `09:6222h` prépare l'édition de la variable que vient de trouver `RST 10h`. Elle appelle `07:43DCh` (relais `2A9Eh`), qui déplace vers le haut de la mémoire libre, contre le bas de la table des variables, les données de toutes les variables placées après celle-ci, puis corrige leurs adresses dans la table (`D27Ah`, `208Ch`). La mémoire libre suit alors directement le texte de la variable. La routine lève le bit 2 de `(IY+1)` et range en `D059h` l'adresse qui suit les deux octets de taille.

Deux entrées s'en servent :

- `09:6276h` (relais `29E4h`) place le curseur au début : l'ancien contenu de la variable tombe dans le trou et la saisie repart d'une ligne vide ;
- `09:5ED6h` (relais `30D4h`) place le curseur après le texte existant, qui reste en place.

Dans les deux cas, `09:623Ah` fixe la fin du trou et la fin du texte deux octets avant les données déplacées, et limite le trou à 65 435 octets. Les adresses y sont sur trois octets, A et HL, parce que la mémoire libre peut dépasser 64 Ko. La routine calcule la place disponible entre le début du trou et cette fin (`09:6255h` à `09:6258h`). Si l'octet haut de la différence n'est pas nul, c'est-à-dire au-delà de 65 535 octets, ou si la différence atteint 65 436 octets, la fin du trou est ramenée 65 435 octets après son début (`09:6269h` à `09:6270h`) ; le reste de la mémoire libre demeure hors du trou. Une édition dispose donc d'au plus 65 435 octets pour ses ajouts, quelle que soit la mémoire disponible. S'il n'y a pas de place, la routine appelante lève l'erreur 15, « MEMORY » (`09:6212h`).

La fermeture, `09:62CFh` (relais `307Ah`), ne fait rien si le bit 2 de `(IY+1)` n'est pas mis. Sinon elle rapproche le texte placé après le curseur de celui placé avant (`09:5EAFh`), écrit la nouvelle taille, écart entre le curseur et le début, dans les deux octets de taille (`08:45C4h`), fait redescendre les données des autres variables (`07:4443h`, relais `2AA4h`) et efface le bit 2.

## Les opérations de base

| Routine | Relais | Effet |
|---|---|---|
| `5E07h` | `2C00h` | insère le caractère A au curseur ; rend Z s'il n'y a plus de place |
| `5E72h` | `2BFAh` | remplace par A le caractère qui suit le curseur |
| `5E88h` | `30AAh` | efface le caractère qui suit le curseur : la fin du trou avance d'un octet |
| `5E9Ch` | `2B8Eh` | lit le caractère qui suit le curseur sans bouger ; Z en fin de texte |
| `5DD1h` | `3A82h` | recule le curseur d'un caractère : le caractère passe après le trou |
| `5DF2h` | `2C06h` | avance le curseur d'un caractère |
| `5EE0h` | `2BDCh` | ramène le curseur au début : tout le texte passe après le trou, par une seule copie de bloc |
| `5EAFh` | `2BA0h` | porte le curseur à la fin |
| `5F29h` | `306Eh` | rend Z si le tampon est vide |
| `5F2Dh` | `3E7Eh` | rend Z si le curseur est au début |
| `5F32h` | `3C5Ch` | rend Z si le curseur est à la fin |
| `5F17h` | `3C56h` | rend Z si le trou est plein |
| `5F3Eh` | `30BCh` | vide le tampon : curseur au début, fin du trou à la fin |
| `601Dh` | `29D8h` | insère une chaîne terminée par un octet nul, désignée par HL, en l'affichant |

## Les déplacements et l'affichage

Les routines employées par les touches déplacent le curseur dans le tampon et à l'écran en même temps. Elles se servent de `_putc` (`01:7236h`, relais `3FB6h`) pour écrire et de `01:725Eh` (relais `3A8Eh`) pour reculer d'un caractère à l'écran.

| Touche | Routine | Effet |
|---|---|---|
| ◀ (`kLeft`) | `5F76h` | recule d'un caractère |
| ▶ (`kRight`) | `5F92h` | avance d'un caractère |
| ▲ (`kUp`) | `5FA3h` | recule jusqu'à la même colonne de la ligne d'écran précédente |
| ▼ (`kDown`) | `5FDAh` | avance jusqu'à la même colonne de la ligne d'écran suivante, sans dépasser un `D6h` |
| début de ligne (`kBOL`) | `5F4Dh` | recule jusqu'au caractère qui suit le `D6h` précédent, ou jusqu'au début |
| fin de ligne (`kEOL`) | `5F66h` | avance jusqu'au `D6h` suivant, ou jusqu'à la fin |
| INS (`kIns`) | `62F5h` | bascule le bit 4 de `(IY+5)`, le mode insertion |
| DEL (`kDel`) | `5E88h`, puis `6160h` | efface le caractère qui suit et redessine la suite |
| un caractère | `60A9h`, puis `60D3h` | ajoute un espace si besoin (voir plus bas), puis insère ou remplace |

La routine `6160h` (relais `30B0h`) réécrit à l'écran le texte placé après le curseur, jusqu'à la dernière ligne de la zone de texte (`D13Eh`), puis efface le reste de la zone (`01:7717h`) ; elle remet ensuite le curseur d'écran à sa place. `61DAh` (relais `3068h`) avance jusqu'à la fin en affichant le texte, `61D1h` (relais `30B6h`) recule jusqu'au début.

`60D3h` (relais `2B94h`) frappe le caractère A. En mode insertion, elle l'insère, puis insère aussitôt les caractères qui attendent dans la file des touches (`04B1h`) : un texte venu d'une case de menu entre donc d'un bloc. Le reste de la ligne n'est redessiné que s'il y avait du texte après le curseur. Hors du mode insertion, le caractère remplace celui qui suit le curseur, sauf en fin de texte et devant un `D6h`, où il est inséré : une frappe ne fait jamais disparaître une fin de ligne.

## L'espace avant un mot

Sur la TI-86, `sin` ou `Ans` sont tapés lettre par lettre. Choisis juste après un nom ou un nombre, ils s'y colleraient : `xsin` serait lu comme un seul nom. La routine `60A9h` (relais `30C8h`) l'évite. Quand le texte vient d'un enregistrement dont le premier octet a le bit 4 (`10h`, `30h` ou `70h`, recopié dans `(IY+16)`), `09:6032h` regarde le caractère placé avant le curseur. Si c'est une lettre, un chiffre ou un des caractères `01h` à `03h`, `0Ah` à `0Fh`, `8Ah` à `B4h`, `BBh` à `C3h`, `C5h` à `CAh` et `D3h` à `D5h`, un espace (`20h`) est inséré avant le premier caractère du texte ; si le caractère suivant est déjà un espace, le curseur passe simplement dessus. Le bit 4 est effacé aussitôt, si bien que seul le premier caractère du texte est concerné. Quand le bit 3 de `(IY+16)` est mis, l'espace est évité après le caractère `05h` (►). Le bit 5 agit à l'autre bout du texte : quand la file des caractères est vide, la routine de lecture `04B1h` rend encore un caractère, une espace (`20h`), ou une parenthèse ouvrante (`28h`) si le bit 6 est mis aussi, puis efface le bit 5 (`04C9h`). Un texte marqué `30h` est ainsi suivi d'une espace, un texte marqué `60h` ou `70h` d'une parenthèse. Un octet qui aurait les bits 4 et 6 sans le bit 5, ce qu'aucun texte de la ROM ne porte, voit son bit 6 remplacé par le bit 5 (`09:604Fh`) : le texte est alors suivi d'une espace.

## L'écran de calcul

La ligne de saisie de l'écran de calcul est l'équation `!`. L'installation de l'écran l'ouvre par `09:61E3h` (relais `29DEh`), qui garde son texte et remet le curseur à la position notée en `D057h` (`09:6215h`). Quand l'écran est quitté, sa troisième routine (`0A:593Ah`) note dans `D057h` l'écart entre le curseur et le début, puis ferme l'édition. La touche ENTER remet cette position à zéro ([chapitre 36](36_ecran_de_calcul.md)).

Sa routine des touches (`0A:5712h`) répartit les touches d'édition comme dans le tableau plus haut. La touche CLEAR efface la ligne (`61D1h`, `01:7717h`, puis `5F3Eh`) ; si la ligne est déjà vide, elle efface toute la zone de texte de l'écran et sa copie en mémoire (`01:76A3h`). La touche de rappel `kRecall` mène à `06:5CE0h`.

## Voir aussi

Le bit 3 de `(IY+1)`, qui détourne les flèches de l'écran de calcul vers le défilement du dernier résultat, est décrit au [chapitre 36](36_ecran_de_calcul.md).

---
[Sommaire](README.md) | [Précédent](37_ecrans_et_editeurs.md) | [Suivant](39_code_non_atteint.md)
