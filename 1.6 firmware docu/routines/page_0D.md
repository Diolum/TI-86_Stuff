# Routines de la page 0Dh

[Sommaire](../README.md) | [Index](../18_index_des_routines.md)

Table des appels système, puis installateur des extensions.

61 routines. Une routine commence à toute adresse visée par un appel, un relais, une entrée système ou une table. Colonnes : taille en octets, nombre d'appelants, puis ce que la routine touche directement (ports, cases de RAM nommées, autres pages).

| Adresse | Nom | Taille | Appelants | Entrée système | Touche | Note |
|---|---|---|---|---|---|---|
| 5764h |  | 65 | 9 |  | `_asm_reg_bc`, `_asm_reg_de`, `_asm_reg_l`, `_asm_reg_af` | range les registres en _asm_reg_af et suivants avant de lancer un module ; lance le programme nommé dans OP1 avec AF, BC, DE et HL (D624h à D62Bh) et rend ses registres |
| 57A5h |  | 42 | 5 |  | `_OP1EXPM` | recharge en D748h le programme appelant après l'appel d'un module |
| 57CFh |  | 6 | 0 |  |  | reprise après une erreur, filet posé en 0D:5783 |
| 57D5h |  | 36 | 1 |  | `_OP1`, `_OP1EXPL` |  |
| 57F9h |  | 78 | 7 | 56E1h | `_OP2EXPL` |  |
| 5847h |  | 8 | 1 |  |  |  |
| 584Fh |  | 58 | 1 |  | `_OP2EXPL`, `_OP2` |  |
| 5889h |  | 45 | 2 |  |  |  |
| 58B6h |  | 3 | 1 |  |  |  |
| 58B9h |  | 1 | 3 |  |  |  |
| 58BAh |  | 35 | 2 | 56E4h | `_OP3` | entrée 56E4h : charge au besoin le programme principal de l'application en D748h et appelle la routine HL |
| 58DDh |  | 3 | 0 |  |  | reprise après une erreur, filet posé en 0D:58CE |
| 58E0h |  | 42 | 2 | 56E7h |  | écran d'application (numéro de 28h ou plus) : emplacement, programme de l'application chargé en D748h si besoin, puis routine d'installation ; écran d'application (28h et plus) : programme de l'emplacement chargé en D748h si besoin |
| 590Ah |  | 19 | 2 | 5728h |  | rang (1, 2 ou 3) de l'application nommée dans OP1 parmi les applications installées |
| 591Dh |  | 14 | 1 | 572Ch |  | mot rangé en D718h pour l'application nommée dans OP1 |
| 592Bh |  | 7 | 2 |  |  |  |
| 5932h |  | 31 | 2 | 56EAh |  | routine utilisateur du réveil : contrôle de D48Fh puis saut en D490h |
| 5951h |  | 31 | 2 | 56EDh |  | routine utilisateur de l'extinction : contrôle de D558h puis saut en D559h |
| 5970h |  | 25 | 2 | 56F0h |  | cherche et lance le programme √EXPR |
| 598Fh |  | 37 | 2 | 56F3h |  | cherche et lance le programme √PARSE |
| 59BBh |  | 31 | 2 | 56F6h |  | cherche et lance le programme √EXEC |
| 59DAh |  | 27 | 2 |  |  |  |
| 59FBh |  | 25 | 2 | 56F9h |  | cherche et lance le programme √FORM |
| 5A1Ah |  | 30 | 2 | 56FCh |  | cherche et lance le programme √CMDTOK |
| 5A40h |  | 28 | 2 | 56FFh |  | cherche et lance le programme √HOME |
| 5A5Ch |  | 14 | 2 |  |  |  |
| 5A70h |  | 35 | 2 | 5702h |  | cherche et lance le programme √KEY |
| 5A98h |  | 31 | 2 | 5705h |  | cherche et lance le programme √GRF |
| 5ABCh |  | 3 | 1 |  |  | touche QUIT : pile du processeur remise à C1D6h, retour à l'écran de calcul ; reprise après une erreur, filets posés en 09:5315, 09:4A18 |
| 5ABFh |  | 100 | 1 | 575Ch | `_OP2`, `_OP3`, `_OP4`, `_OP2EXPL` | installe une application ; messages « Already Installed » et « No room to install » ; installe une application : emplacement, blocs copiés sous D621h, menus corrigés, case du menu MATH |
| 5B23h |  | 10 | 3 |  |  |  |
| 5C83h |  | 3 | 1 |  |  |  |
| 5C86h |  | 12 | 4 |  | `_OP2` |  |
| 5C92h |  | 22 | 1 |  |  | cherche un emplacement d'application libre : C = 1 à 3, Z si libre |
| 5CA8h |  | 26 | 2 |  | `_OP1` |  |
| 5CC2h |  | 10 | 5 |  |  |  |
| 5CCCh |  | 27 | 3 | 5708h |  | adresse de la fonction A dans la table d'une application installée (D710h) |
| 5CE7h |  | 23 | 2 | 570Bh |  |  |
| 5CFEh |  | 111 | 2 | 570Eh | `_OP3` | appelle une fonction d'application : programme chargé en D748h si besoin, appel sous filet, programme précédent rechargé |
| 5D6Dh |  | 6 | 0 |  |  | reprise après une erreur, filet posé en 0D:5D23 |
| 5D73h |  | 24 | 2 | 5711h |  |  |
| 5D8Bh |  | 36 | 3 |  |  |  |
| 5DAFh |  | 7 | 1 |  |  |  |
| 5DB6h |  | 66 | 1 | 5750h |  | écran de saisie d'application : crée les variables de la liste qui manquent |
| 5DF8h |  | 47 | 1 | 5738h | `_curCol`, `_curRow` | écran de saisie d'application : affiche les lignes de la liste D069h |
| 5E27h |  | 11 | 6 |  |  | écran de saisie d'application : passe à l'entrée suivante de la liste |
| 5E32h |  | 30 | 3 |  |  |  |
| 5E50h |  | 84 | 6 | 573Bh | `_curCol` | écran de saisie d'application : affiche une ligne (repère, libellé, =, valeur) |
| 5EA4h |  | 61 | 1 | 573Eh |  | écran de saisie d'application : affiche la valeur d'une ligne |
| 5EE1h |  | 20 | 2 |  |  |  |
| 5EFAh |  | 125 | 1 | 5741h |  | écran de saisie d'application : ouvre l'édition de la ligne courante |
| 5F77h |  | 14 | 1 |  |  |  |
| 5F85h |  | 16 | 1 |  |  |  |
| 5F95h |  | 53 | 2 |  | `_curCol` |  |
| 5FCAh |  | 58 | 1 | 5744h |  | écran de saisie d'application : traite une touche |
| 609Ch |  | 110 | 6 | 5735h |  | écran de saisie d'application : range la valeur tapée dans la variable de la ligne courante |
| 610Ah |  | 4 | 0 |  |  | reprise après une erreur, filet posé en 0D:611B |
| 610Eh |  | 13 | 3 | 5747h |  | écran de saisie d'application : réaffiche la valeur de la ligne courante |
| 611Bh |  | 17 | 1 | 574Ah |  | écran de saisie d'application : range la valeur, sous un filet d'erreur |
| 612Ch |  | 154 | 1 | 574Dh | `_curRow`, `_curCol` |  |
| 61DEh |  | 19 | 2 |  |  |  |
