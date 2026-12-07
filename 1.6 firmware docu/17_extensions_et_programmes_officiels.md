# 17. Extensions : comment un programme ajoute des menus

[Sommaire](README.md) | [Précédent](16_table_des_appels_systeme.md) | [Suivant](18_index_des_routines.md)

## Principe

Texas Instruments a distribué pour la TI-86 des programmes (finances, statistiques inférentielles) qui, une fois installés, ajoutent des menus et des fonctions comme s'ils faisaient partie de la machine. La ROM d'une machine de série ne peut pourtant pas être réécrite.

Ces programmes ne modifient pas la ROM. Ils restent en RAM, et la ROM leur passe la main à des moments précis : elle est écrite pour cela.

## Ce que la ROM prévoit

Des programmes au nom réservé. La page 13 contient une liste de noms qui commencent par le caractère racine carrée (code `10h`) : `EXPR`, `PARSE`, `EXEC`, `FORM`, `CMDTOK`, `HOME`, `KEY`, `GRF` (fichier `3598Ah` à `35AB8h`). Si un programme portant l'un de ces noms existe en mémoire et que le drapeau correspondant est mis, la ROM l'appelle à l'événement concerné : une touche vient d'être appuyée (`KEY`), une expression va être analysée (`PARSE`), exécutée (`EXEC`), un résultat va être mis en forme (`FORM`), l'écran de calcul est affiché (`HOME`), et ainsi de suite. Un programme qui intercepte les touches et l'analyse des expressions peut donc ajouter une entrée dans un menu et de nouvelles fonctions.

Quatre routines utilisateur en RAM, de 200 octets chacune, protégées par un octet de contrôle que la ROM vérifie avant de les appeler :

| Drapeau | Octet de contrôle | Routine | Vérifiée en | Moment de l'appel |
|---|---|---|---|---|
| bit 2 de `(IY+23h)` | `D2FDh` | `D2FEh` | page 0, `0040h` | à chaque interruption |
| bit 4 de `(IY+23h)` | `D3C6h` | `D3C7h` | page 9, `48A6h` | dans le code du port link |
| bit 3 de `(IY+23h)` | `D48Fh` | `D490h` | page 0Dh, `5932h` | au réveil, juste avant de rendre la main au clavier (`0CA7h` et `0CB6h`) |
| bit 7 de `(IY+23h)` | `D558h` | `D559h` | page 0Dh, `5951h` | à l'extinction, avant l'arrêt du processeur (`0C34h`) |

Les quatre sont lus dans le code. La ROM teste d'abord le drapeau, puis l'octet de contrôle : il doit valoir la somme de six octets pris dans la routine, un tous les quarante octets environ (pour la troisième : `D490h`, `D4B7h`, `D4DFh`, `D507h`, `D52Fh`, `D557h`). Si la somme est juste, elle saute dans la routine.

Les programmes au nom réservé ont eux aussi chacun leur drapeau. Chaque routine de recherche est en page 0Dh ; elle est appelée par un relais depuis l'endroit de la ROM où l'extension peut intervenir.

| Programme | Drapeau | Cherché par | Appelé depuis |
|---|---|---|---|
| `PARSE` | bit 0 de `(IY+24h)` | `598Fh` | page 03h, `5850h`, avant l'entrée dans l'interpréteur |
| `FORM` | bit 1 de `(IY+24h)` | `59FBh` | page 07h, `47BBh`, avant la mise en forme d'un résultat ([chapitre 36](36_ecran_de_calcul.md)) |
| `EXEC` | bit 2 de `(IY+24h)` | `59BBh` | page 03h, `6C4Ch` |
| `HOME` | bit 4 de `(IY+24h)` | `5A40h` | page 0Ah, au début de chaque routine de l'écran de calcul (huit étapes, voir plus bas) |
| `CMDTOK` | bit 5 de `(IY+24h)` | `5A1Ah` | page 03h, `74DFh` et `76ACh`, avant l'exécution d'une commande |
| `KEY` | bit 6 de `(IY+24h)` et bit 5 de `(IY+23h)` | `5A70h` | page 0Ah, dans `_getkey` : avant l'attente d'une touche (`68BFh`, bit 5 de `(IY+23h)`) et après sa lecture (`68E8h`, bit 6 de `(IY+24h)`) |
| `GRF` | bit 7 de `(IY+24h)` | `5A98h` | page 04h, `712Eh`, dans le code de l'écran du graphe |
| `EXPR` | bit 6 de `(IY+23h)` | `5970h` | page 04h, `4959h` |

Chaque routine copie le nom dans OP1, cherche la variable (`RST 10h`) et lance le programme par `5764h`. Quand le programme n'existe pas, elle remet son bit à zéro pour ne plus le chercher (`59ACh` pour `PARSE`).

Le nom est rangé dans la ROM juste après une instruction `RET` (`C9h`) : la routine charge l'adresse de cet octet et le copie avec le nom dans OP1 (`RST 20h`), où il tient lieu d'octet de type, que la recherche ne compare pas.

Le programme appelé rend la main par un `RET` ordinaire, et ses drapeaux décident de la suite : les endroits d'appel sont écrits `CALL NZ,relais` puis `RET NZ`, si bien qu'un programme qui rend NZ remplace le traitement de la ROM, et qu'un programme qui rend Z le laisse se faire. Quand le programme manque, `HOME`, `CMDTOK`, `KEY` et `GRF` passent par `5A5Ch`, qui rend Z (`LD B,00` puis `BIT 0,B`) : la ROM continue comme si rien n'avait été installé.

Pour `HOME`, le registre B porte le numéro de l'étape de l'écran de calcul :

| B | Routine | Étape |
|---|---|---|
| 0 | `0A:5602h` | installation de l'écran |
| 1 | `0A:5712h` | traitement d'une touche |
| 2 | `0A:5A0Ch` | remise à zéro de la ligne de saisie |
| 3 | `0A:593Ah` | sortie de l'écran, première étape |
| 4 | `0A:5961h` | sortie de l'écran, seconde étape |
| 5 | `0A:562Ah` | réaffichage |
| 6 | `0A:597Ch` | après une erreur |
| 7 | `0A:59A0h` | changement de la place laissée par les menus ; le numéro d'origine passe dans C |

Le petit programme `REMOVE` que Texas Instruments joignait à sa démonstration fait une seule chose : il met à zéro `(IY+23h)` et `(IY+24h)`. Il coupe donc d'un coup les quatre routines et tous les programmes au nom réservé.

## Conservation en mémoire

Tout cela vit en RAM. Sur une machine de série il n'y a aucune mémoire réinscriptible qui tienne sans courant :

- la ROM est masquée ;
- la RAM est alimentée par `VDD`, qui vient des piles AA ou, quand on les enlève, de la pile CR2032.

Un programme installé survit donc au changement des piles AA. Si les quatre piles AA et la pile bouton sont retirées en même temps, il ne reste que quelques condensateurs sur `VDD` : la RAM peut tenir un court moment, pas plus. Au rallumage la ROM recalcule la somme de contrôle de la RAM, et si elle ne correspond plus elle efface tout et affiche « Mem cleared » (voir le [chapitre 6](06_alimentation_et_piles.md)).

La carte étudiée ici est un cas à part : c'est un prototype avec une ROM en mémoire flash, que son chargeur peut réécrire. Les machines vendues n'ont ni cette puce ni ce chargeur.

## Les deux applications officielles, fichier par fichier

Les deux fichiers de Texas Instruments sont des groupes de programmes assembleur. Chaque programme commence par les deux octets `8Eh 28h`, la marque d'un programme assembleur déjà compilé (voir le chapitre 13), suivis du code machine.

| Fichier | Programme | Taille | Rôle lu dans le code |
|---|---|---|---|
| `FINANCE1.86G` | `Finance` | 2494 octets | celui qu'on lance : il affiche un écran et installe l'application |
| `FINANCE1.86G` | `finexec` | 3097 octets | le module que le système rappelle ensuite |
| `INFSTAT1.86G` | `Infstats` | 4228 octets | celui qu'on lance |
| `INFSTAT1.86G` | `statedit`, `exstats`, `exstats2` | 3765, 4666 et 4558 octets | les modules rappelés |

Les modules rappelés commencent tous par les mêmes instructions :

- `BIT 2,(IY+1Fh)` puis `JP Z,416Ch` : si ce n'est pas le système qui appelle, le module rend la main tout de suite. Le lancer à la main ne fait donc rien ;
- lecture de la case `D623h`, que l'exemple de Texas Instruments nomme `_asap_ind` : c'est le numéro de la fonction demandée ;
- saut par une table d'adresses placée au début du module (`D75Eh`), une adresse par fonction.

Un module est donc une petite bibliothèque : le système choisit la fonction par son numéro et le module saute dessus. Les tables comptent 13 adresses dans `finexec` (table en `D771h`), 10 dans `statedit` et 29 dans `exstats2` (table en `D75Eh`), 17 dans `exstats` (table en `D784h`) ; les mots suivants ne désignent plus le module, qui occupe `D748h` à `E35Ch`, `E5F8h`, `E911h` ou `E97Dh`. `exstats` lit le numéro de fonction en `D62Ah` au lieu de `D623h`, et `finexec` passe d'abord par une routine commune (`DAECh`) pour les numéros 0, 2 à 4 et 7 à 9.

Les applications `Finance` et `Infstats` ne créent aucun programme au nom réservé et ne lèvent aucun des drapeaux de `(IY+23h)` et `(IY+24h)` : elles s'installent par le cadre des applications de la ROM, décrit au [chapitre 40](40_programmes_et_applications.md). La démonstration des magasins, elle, utilise `√KEY` et deux routines utilisateur.

### Le code qui cherche les programmes au nom en racine

La page 0Dh, après la table des appels système, contient une routine par nom réservé. Celle de `598Fh`, qui cherche `PARSE`, montre le principe : elle copie le nom dans OP1, appelle la recherche de variable (`RST 10h`), et si le programme existe elle range les registres dans `_asm_reg_af` et suivants (`5764h`) puis l'exécute. S'il n'existe pas, elle efface le bit 0 de `(IY+36)` pour ne plus chercher.

La même zone contient l'installateur, avec ses deux messages : « Already Installed » et « No room to install ».

### Les entrées réservées aux applications

La table des appels système se termine, de `56E1h` à `575Ch`, par des entrées qui visent des routines de la page 0Dh elle-même. Rien dans la ROM ne passe par ces entrées : ce sont les programmes `Finance` et `Infstats` qui s'en servent, et le tableau compte les appels relevés dans leurs fichiers.

| Entrée | Routine en page 0Dh | Rôle | Appels |
|---|---|---|---|
| `56E1h` | `57F9h` | cherche le programme nommé dans OP1 et vérifie que c'est un programme assembleur ; erreur sinon |  |
| `56E4h` | `58BAh` | appelle une routine d'application sous un filet d'erreur (`58DDh`) | Finance (1), Infstats (1) |
| `56E7h` | `58E0h` | ouvre un écran d'application (numéro `28h` ou plus) : charge le programme de l'application en `D748h` s'il le faut ([chapitre 40](40_programmes_et_applications.md)) |  |
| `56EAh` | `5932h` | contrôle la routine utilisateur du réveil, puis l'appelle |  |
| `56EDh` | `5951h` | contrôle la routine utilisateur de l'extinction, puis l'appelle |  |
| `56F0h` | `5970h à 5A98h` | huit entrées : recherche et lancement de `EXPR`, `PARSE`, `EXEC`, `FORM`, `CMDTOK`, `HOME`, `KEY` et `GRF` |  |
| `5708h` | `5CCCh` | adresse de la fonction A dans la table d'une application installée (`D710h`) ; erreur UNDEFINED si elle manque |  |
| `5728h` | `590Ah` | compare le nom d'OP1 à ceux des deux premières applications installées (`D6D8h`, `D6E1h`) et rend 1, 2 ou, à défaut, 3 dans C | Finance (1), Infstats (1) |
| `572Ch` | `591Dh` | même recherche, puis lecture du mot rangé pour cette application en `D718h` | Finance (3), Infstats (3) |
| `5730h` | `5764h` | lance le programme nommé dans OP1 en lui passant AF, BC, DE et HL (`D624h` à `D62Bh`), puis rend ses registres ; l'entrée est un saut relatif de deux octets | Finance (2), Infstats (10) |
| `5735h` | `609Ch` | range la valeur tapée dans la variable de la ligne courante | Finance (1) |
| `5738h` | `5DF8h` | affiche toutes les lignes de la liste, de la ligne courante au bas de la zone de texte | Finance (1), Infstats (1) |
| `573Bh` | `5E50h` | affiche une ligne : repère ↑ ou ↓ en première colonne, libellé, `=`, puis la valeur | Finance (1) |
| `573Eh` | `5EA4h` | affiche la valeur de la variable d'une ligne | Finance (1) |
| `5741h` | `5EFAh` | ouvre l'édition de la valeur de la ligne courante | Finance (1), Infstats (1) |
| `5744h` | `5FCAh` | traite une touche : ▲ et ▼ rangent la valeur et changent de ligne ; ENTER fait de même vers le bas, sauf quand le bit 0 de `(IY+31)` est mis : elle appelle alors l'application | Finance (2), Infstats (1) |
| `5747h` | `610Eh` | réaffiche la valeur de la ligne courante |  |
| `574Ah` | `611Bh` | comme `5735h`, sous un filet d'erreur | Finance (2) |
| `574Dh` | `612Ch` | reçoit un nombre de lignes dans B ; la retenue choisit le traitement. Sans retenue, la zone de texte défile vers le haut si ces lignes dépassent la septième ligne de l'écran (`01:75CBh`) ; sinon, quand la liste continue au-delà de la ligne 7 - B, un ↓ s'écrit en tête de cette ligne (`06:4EC4h`). Avec la retenue, l'entrée qui tombe sur la ligne 7 - B est réaffichée (`5E50h`) après effacement de la marque de la ligne du dessus (`06:4EBFh`) ; quand la liste s'arrête avant, c'est l'entrée de la ligne du haut de la zone (`D13Dh`) | Infstats (1) |
| `5750h` | `5DB6h` | parcourt la liste depuis la ligne courante et crée, sous forme de réels, les variables qui manquent ; les entrées de genre `15h` sont sautées, et une entrée de genre `0Ah` ne crée rien : si son nom désigne une variable qui n'est pas une équation (`174Ch`), cette variable est supprimée (`_delvar`) |  |
| `575Ch` | `5ABFh` | installe une application ; affiche « Already Installed » ou « No room to install » en cas d'échec | Finance (1), Infstats (1) |

Les entrées `570Bh`, `570Eh` et `5711h` (`5CE7h`, `5CFEh`, `5D73h`) font appeler une fonction d'application par l'interpréteur. `5711h` range le numéro de la fonction (A) en `CE27h` et l'adresse reçue dans HL en `CE21h` ; quand le bit 3 de `(IY+7)` est mis, elle exige un mot non nul en `C9E6h` (erreur 17, « INVALID », sinon), puis rejoint `570Bh` après son premier contrôle. `570Bh` n'accepte que A = 0 ou `11h` (erreur 7, « SYNTAX », sinon ; `11h` passe d'abord par `03:5B0Ah`), retire le sommet de la pile des opérateurs dans B (`218Fh`), prend le numéro de fonction de `CE27h` dans C et lève le bit 7 de `(IY+22)`. `570Eh` empile OP1 (`RST 18h`), retrouve l'application et contrôle son programme (`5CA8h`, `5CC2h`, `57F9h`), garde sur la pile des opérateurs les cinq mots de `D6FCh` à `D705h` (`5D8Bh`) et y recopie OP1 (`_MOVFROP1`). La fonction est ensuite appelée par son adresse (`5CCCh`, `58B9h`) sous un filet d'erreur (`5D6Dh`) ; au retour comme en cas d'erreur, `57A5h` remet les cinq mots en place.

### Les écrans de saisie des applications

Les entrées `5735h` à `5750h` forment un petit moteur d'écran : une liste de variables affichées une par ligne sous la forme « libellé=valeur », que l'utilisateur parcourt et modifie. La case `D069h` désigne l'entrée de la ligne courante. Une entrée compte un octet d'état (`FFh` en tête termine la liste), un octet de genre, l'adresse du libellé, puis le nom de la variable, sa longueur en tête. La routine `5E27h` passe à l'entrée suivante en sautant la longueur du nom plus 5.

Une entrée de genre `15h` n'a pas de variable : l'application la dessine et la gère elle-même. Le moteur range alors le numéro de fonction dans `D623h` (0, puis 1) et appelle l'application par le relais `3B54h`. La touche ENTER, quand le bit 0 de `(IY+31)` est mis, appelle la fonction 4 du module, dont l'adresse est prise à partir de `D13Bh`.

Le premier caractère de chaque ligne signale ce qui dépasse de l'écran : `1Eh` (↑) sur la première ligne quand des entrées précèdent, `1Fh` (↓) sur la dernière quand d'autres suivent, sinon un espace.

## Points non établis

Le rôle de chaque fonction des quatre modules n'est pas décrit une à une : seules sont relevées leurs tables d'adresses et les entrées de la ROM qu'elles appellent.

---
[Sommaire](README.md) | [Précédent](16_table_des_appels_systeme.md) | [Suivant](18_index_des_routines.md)
