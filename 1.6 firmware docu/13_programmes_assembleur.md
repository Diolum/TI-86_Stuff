# 13. Programmes assembleur et appels système

[Sommaire](README.md) | [Précédent](12_brochage_du_T6A43.md) | [Suivant](14_ti_basic.md)

Un programme en langage machine dispose de trois choses : la table des appels système, les variables du système et les points d'entrée que la ROM lui laisse.

## La table des appels système

Quand un programme tourne, la page 13 de la ROM (`0Dh`) est visible de `4000h` à `7FFFh`. Cette page ne contient presque pas de code : c'est une longue table de points d'entrée fixes, 1531 en tout, de `4000h` à `61EDh`. Chaque entrée fait 3 ou 4 octets :

- `CALL xxxx` puis `RET` (4 octets), ou
- `JP xxxx` (3 octets),

où `xxxx` est une adresse de la page 0. Très souvent cette adresse est elle-même un relais vers une autre page (voir le chapitre sur la pagination).

L'intérêt : l'adresse d'une entrée ne change pas d'une version de ROM à l'autre, alors que le code derrière bouge. Un programme écrit `CALL 4A37h` pour afficher une chaîne et n'a pas à savoir que la routine réelle est en `72FFh` de la page 1.

Exemple suivi de bout en bout : `CALL 4A37h` arrive sur `CALL 3DD0h ; RET` ; en `3DD0h` se trouve le relais `CALL 28EEh` suivi de `FF 72 01` ; `28EEh` met la page 1 en `4000h`, saute en `72FFh`, et au retour remet la page 13.

La table complète, avec la routine réelle derrière chaque entrée, est au [chapitre 16](16_table_des_appels_systeme.md).

## Quelques entrées et leur nom d'usage

Les noms sont ceux en usage chez les programmeurs de la TI-86 ; ceux que Texas Instruments a publiés figurent dans la table du chapitre 16. La colonne « recoupé » dit si le code confirme le rôle.

| Entrée | Nom | Rôle | Relais | Routine réelle | Recoupé |
|---|---|---|---|---|---|
| `4010h` | `_ldHLind` | lit le mot pointé par HL | `0033h` | page 0 | non |
| `46CBh` | `_FindSym` | cherche une variable par son nom | `1C3Bh` | page 0 | oui |
| `474Fh` | `_CreateProg` | crée un programme | `1F94h` | page 0 | non |
| `4A2Bh` | `_putc` | affiche un caractère | `3FB6h` | 01:7236 | non |
| `4A33h` | `_dispAHL` | affiche un nombre | `3D0Ah` | 01:72D6 | oui |
| `4A37h` | `_puts` | affiche une chaîne terminée par 0 | `3DD0h` | 01:72FF | oui |
| `4A5Fh` | `_newline` | passe à la ligne | `3C9Eh` | 01:74D5 | non |
| `4A7Eh` | `_clrLCD` | efface l'écran | `3DCAh` | 01:7669 | oui |
| `4A82h` | `_clrScrn` | efface l'écran et la mémoire de texte | `3DEEh` | 01:768D | oui |
| `4A95h` | `_homeUp` | curseur en haut à gauche | `3CBCh` | 01:7736 | non |
| `4AA5h` | `_vputs` | affiche une chaîne en petits caractères | `3AE8h` | 01:7885 | non |
| `55AAh` | `_getkey` | attend une touche et rend son code | `3E4Eh` | 0A:68B7 | oui |

## Les `RST`

Les huit raccourcis d'un octet du Z80 mènent en page 0 :

| Instruction | Saut vers | Rôle |
|---|---|---|
| `RST 00h` | `0000h` | redémarrage |
| `RST 08h` | `10CAh` | non identifié ici |
| `RST 10h` | `1C3Bh` | recherche d'une variable (même routine que l'entrée `46CBh`) |
| `RST 18h` | `2292h` | non identifié ici |
| `RST 20h` | `118Dh` | non identifié ici |
| `RST 28h` | `014Ch` | non identifié ici |
| `RST 30h` | `0150h` | non identifié ici |
| `RST 38h` | `0038h` | interruption |

Entre deux vecteurs, la ROM a casé de toutes petites routines : en `0033h`, par exemple, la lecture du mot pointé par HL.

## Ce que le système attend d'un programme

- IY vaut `C3E5h` en permanence : c'est la base des drapeaux du système, testés partout par `BIT n,(IY+d)`. Un programme qui modifie IY doit le remettre.
- Les interruptions passent par `0038h`. Un programme peut y accrocher sa propre routine : il la copie en `D2FEh`, calcule l'octet de contrôle en `D2FDh` (voir le chapitre sur les interruptions) et met le bit 2 de `(IY+35)`.
- La pile est en haut de la RAM, sous l'écran (`FBCEh` au démarrage).
- Les pages : un programme peut changer la page de `8000h` par le port 6 pour atteindre toute la RAM. S'il touche au port 5, il perd la table des appels système tant qu'il n'a pas remis la page 13.

## Le lancement : `Asm(`

Sur l'écran de calcul, `Asm(` suivi du nom du programme lance un programme assembleur. La ROM traite cette commande en page 13, de `5818h` à `58B9h`.

`Asm(`, `AsmComp(` et `AsmPrgm` sont des jetons de deux octets : le préfixe `8Eh` puis `25h`, `26h` ou `27h`. Leurs noms sont dans la table des jetons de deux octets de la page 7 (voir le [chapitre 14](14_ti_basic.md)).

Un programme assembleur peut exister sous deux formes, et le chargeur regarde ses deux premiers octets pour savoir laquelle il a devant lui.

Forme compilée : le programme commence par `8Eh 28h`. Le reste est du code machine tel quel. Le chargeur le recopie d'un bloc à l'adresse `D748h` (`582Ah`).

Forme texte : le programme commence par `AsmPrgm`, suivi du code écrit en chiffres hexadécimaux, deux caractères par octet. Le chargeur (`5847h`) lit les caractères deux par deux, saute les fins de ligne (caractère `D6h`), convertit `0` à `9` et `A` à `F` en valeurs, range chaque octet obtenu à partir de `D748h` et s'arrête à la fin du programme. Tout autre caractère provoque une erreur (`0EA4h`). C'est ce qui permet de taper un programme assembleur directement sur la calculatrice (marche à suivre et exemples au [chapitre 41](41_curiosites.md)) ; `AsmComp(` sert à fabriquer une fois pour toutes la forme compilée, plus courte et plus rapide à lancer.

![Programme AsmPrgm](images/41_editeur_willy.png)

*Un programme en forme texte dans l'éditeur : `AsmPrgm`, puis le code en chiffres hexadécimaux (ici `JP 1ADBh`, [chapitre 41](41_curiosites.md)).*

Avant de lire ces octets, le chargeur convertit en jetons un programme encore rangé sous forme de texte (`3134h`, voir le [chapitre 40](40_programmes_et_applications.md)). Dans les deux cas l'exécution démarre ensuite par un simple saut en `D748h` (`58B6h`). Un programme assembleur est donc toujours assemblé pour cette adresse, et il se termine par `RET`.

Un second octet égal à `29h` mène à une erreur (`0EB0h`) dont le message n'est pas relevé.

## Sortir autrement que par `RET`

Un programme qui se termine par `RET` revient à l'interpréteur, qui écrit « Done ». Trois autres sorties servent dans les recettes du [chapitre 41](41_curiosites.md) :

- `JP` vers une routine qui ne revient pas, comme la remise à l'écran de calcul (`056Eh` ou `0563h` selon la version, que le message caché utilise) ;
- un menu ouvert juste avant le `RET` (entrée `49B8h`, menu de numéro A) : l'écran de calcul le garde à l'écran et en traite ensuite les cases ;
- l'abandon complet : `LD SP,(C1D6h)` remet la pile du processeur comme le fait 2nd QUIT, puis `JP 4084h` entre dans la boucle des touches (`0285h`), qui ne revient jamais. C'est la seule façon de lancer un écran installé par une routine qui compte sur cette boucle, comme l'ancien éditeur des listes : appelé comme une routine depuis le programme, il ne rendrait pas la main.

Pour atteindre une routine d'une autre page, l'entrée `4976h` (relais `291Bh`) sert de saut entre pages : placée derrière un `CALL`, elle lit les trois octets qui suivent (adresse, puis page), met la page en `4000h` et y saute, sans retour vers l'appelant. La page 13 (`0Dh`) doit être remise par le port 5 avant de revenir aux entrées système.

## Un exemple de Texas Instruments : demander une chaîne

Le petit programme `strprmpt.asm` de Texas Instruments montre comment un programme assembleur fait travailler le système. Il tient en une dizaine d'appels :

1. il efface l'écran et remet le curseur en haut à gauche (`_clrScrn`, `_homeup`) ;
2. il copie son texte d'invite dans le tampon d'invite du système (`_mov10b` vers `_ioprompt`) ;
3. il écrit `0Ch` dans `_asap_ind` : c'est le numéro de la fonction « saisir une chaîne » ;
4. il appelle `_exec_pg3`, qui exécute la fonction demandée et laisse dans OP1 le nom de la variable créée ;
5. il range le résultat dans `Ans` (`_stoans`) et revient.

Deux points en ressortent. Un programme assembleur réutilise les fonctions de l'interpréteur en lui donnant un numéro de fonction, comme le système le fait avec les applications du chapitre 17. Il doit aussi sauver puis remettre le repère des variables temporaires (`_CLEANTMP`), sinon une erreur de saisie détruirait la variable qu'il vient d'obtenir.

Les noms `_ioprompt`, `_asap_ind`, `_exec_pg3`, `_stoans` et `_CLEANTMP` viennent du fichier `ram86.inc`, absent des sources utilisées : leurs adresses ne sont pas reportées ici, sauf deux, retrouvées dans le code : `_asap_ind` est la case `D623h` et `_exec_pg3` l'entrée système `5714h` (voir le [chapitre 25](25_interpreteur_et_fonctions_numerotees.md)).

---
[Sommaire](README.md) | [Précédent](12_brochage_du_T6A43.md) | [Suivant](14_ti_basic.md)
