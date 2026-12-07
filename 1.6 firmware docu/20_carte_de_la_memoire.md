# 20. Carte de la mémoire

[Sommaire](README.md) | [Précédent](19_points_a_verifier.md) | [Suivant](21_carte_de_la_rom.md)

La TI-86 a 256 Ko de ROM et 128 Ko de RAM, mais son processeur ne voit que 64 Ko à la fois. Trois vues décrivent ce qu'il y a à chaque adresse : la fenêtre de 64 Ko du processeur, la ROM page par page, la RAM page par page. Le détail est dans les trois chapitres suivants : [la ROM](21_carte_de_la_rom.md), [la RAM](22_carte_de_la_ram.md), [les drapeaux](23_drapeaux_systeme.md).

## La fenêtre de 64 Ko

| Adresses | Ce qu'on y trouve | Qui choisit |
|---|---|---|
| `0000h` à `3FFFh` | page 0 de la ROM, toujours | personne, c'est fixe |
| `4000h` à `7FFFh` | une page de ROM (0 à 15), ou une page de RAM si le bit 6 est à 1 | le port 5 |
| `8000h` à `BFFFh` | une page de RAM (bit 6 à 1), ou une page de ROM | le port 6 |
| `C000h` à `FFFFh` | page 0 de la RAM, toujours | personne, c'est fixe |

Le code du système s'exécute en `0000h` à `7FFFh`. Les données de l'utilisateur sont lues par la fenêtre `8000h` à `BFFFh`. La page 0 de la RAM contient tout ce que le système doit avoir sous la main en permanence, pile et écran compris.

## La ROM : 16 pages de 16 Ko

| Page | Fichier | Rôle |
|---|---|---|
| 00h | `00000h` | noyau : démarrage, interruptions, clavier, relais entre pages, registres OP1 à OP6, recherche des variables |
| 01h | `04000h` | affichage du texte, menus et leurs libellés |
| 02h | `08000h` | calcul de chaque jeton selon le type de ses arguments |
| 03h | `0C000h` | exécution des commandes et des programmes |
| 04h | `10000h` | graphique |
| 05h | `14000h` | calcul numérique : solveur, intégrale, extremums, équations différentielles, valeurs propres |
| 06h | `18000h` | écrans de saisie et de résultats |
| 07h | `1C000h` | jetons : noms, conversion, analyseur du texte tapé |
| 08h | `20000h` | régressions, images et bases graphiques, zooms, blocs en RAM paginée |
| 09h | `24000h` | port link et messages d'erreur |
| 0Ah | `28000h` | fonctions mathématiques et mise en forme des nombres |
| 0Bh | `2C000h` | éditeurs à l'écran |
| 0Ch | `30000h` | conversions d'unités, polices de caractères, éditeurs, écran du solveur |
| 0Dh | `34000h` | table des appels système, installateur des extensions |
| 0Eh | `38000h` | vide |
| 0Fh | `3C000h` | chargeur flash du prototype |

Sur les 262 144 octets :

- 174 549 octets de code (66,6 %), dont 172 874 atteints en suivant le programme depuis ses points d'entrée et 1 675 qui se désassemblent de façon cohérente et dont l'appelant n'est pas identifié ;
- 59 869 octets de remplissage `FFh` (22,8 %) : la page 0Eh entière, et la fin de plusieurs pages ;
- 27 726 octets de données (10,6 %) : 18 337 octets de tables décrites (les deux polices de caractères, les tables de jetons, les articles de menu, la table des actions de touches, les tables de conversion d'unités), 4 322 octets de textes, 2 276 octets de tables d'adresses et de nombres, et 2 791 octets d'autres tables.

Le rôle des pages 02h, 05h et 08h, qui n'ont ni texte ni nom officiel, vient de l'étude de leurs routines : l'index du [chapitre 18](18_index_des_routines.md) les détaille.

### Comment le code passe d'une page à l'autre

La page 0 contient 965 petits relais de 6 octets : `CALL 28EEh` (appel avec retour) ou `CALL 291Bh` (saut), suivi de l'adresse et de la page de la routine visée. Le relais note la page courante, écrit la nouvelle sur le port 5, appelle, puis remet l'ancienne page. Toute routine d'une page 1 à 15 appelée depuis une autre page a son relais.

Deux de ces relais ne visent pas du code mais des données (`01:5632h` et `06:50CCh`) : ce sont des tables rendues visibles de la même façon.

### Les descripteurs de contexte

La ROM contient 42 blocs de 13 octets : six adresses de routines et un octet de drapeaux. Chaque écran du système (éditeur, graphe, menu de statistiques...) a le sien. Le noyau copie le bloc de l'écran affiché en RAM et appelle ses routines par six relais de la page 0. Une grande partie du code n'est atteinte que par ces blocs. Le [chapitre 24](24_contextes_erreurs_et_nombres.md) décrit le mécanisme.

## La RAM : 8 pages de 16 Ko

| Page | Vue par | Contenu |
|---|---|---|
| 0 | `C000h` à `FFFFh`, toujours | variables du système, écran texte, tampon graphique, pile, mémoire de l'écran |
| 1 | `8000h` à `BFFFh` avec le port 6 à `41h` | pile des nombres flottants (c'est le nom que lui donne Texas Instruments) |
| 2 à 6 | `8000h` à `BFFFh` avec le port 6 à `42h` ... `46h` | variables de l'utilisateur |
| 7 | `8000h` à `BFFFh` avec le port 6 à `47h` | table des variables, qui part de `BFFFh` et descend |

### Les adresses sur trois octets

Une variable peut être n'importe où dans les pages 1 à 7. Le système la désigne par une adresse absolue de 3 octets, notée AHL (A pour l'octet de poids fort). La routine `1888h` la traduit en une page et une adresse dans la fenêtre `8000h` :

| Adresse absolue | Page de RAM | Adresse dans la fenêtre |
|---|---|---|
| `00xxxxh` | aucune, l'adresse est prise telle quelle | la même |
| `010000h` à `013FFFh` | 1 | `8000h` à `BFFFh` |
| `014000h` à `017FFFh` | 2 | `8000h` à `BFFFh` |
| `018000h` à `01BFFFh` | 3 | `8000h` à `BFFFh` |
| `01C000h` à `01FFFFh` | 4 | `8000h` à `BFFFh` |
| `020000h` à `023FFFh` | 5 | `8000h` à `BFFFh` |
| `024000h` à `027FFFh` | 6 | `8000h` à `BFFFh` |
| `028000h` et au-delà | 7 | `8000h` à `BFFFh` |

Aucune page n'est attribuée d'avance à une variable. Ses données sont rangées à la suite de celles qui existent déjà, et la fin de l'ensemble est gardée en `D29Dh` ([chapitre 27](27_variables.md)) : la page où tombe une variable dépend de la place qu'occupent celles qui la précèdent, et la même variable peut se trouver dans une autre page d'une calculatrice à l'autre.

L'appel système `_load_ram_ahl` (`462Fh`) fait cette traduction et écrit la page sur le port 6. `_GETB_AHL` lit un octet, `_writeb_inc_ahl` en écrit un, `_mm_ldir` copie un bloc d'une adresse absolue à une autre : ce sont les équivalents, sur 3 octets, des instructions du Z80.

### La table des variables

Elle occupe la page 7 et grandit vers le bas à partir de `BFFFh`. La case `D298h` garde l'adresse de sa fin. La recherche d'une variable (`RST 10h`, routine `1C3Bh`, appel système `_FINDSYM`) charge la page 7, puis remonte la table entrée par entrée en comparant la longueur du nom, puis le nom, lu à l'envers. Quand elle trouve, elle rend le type de la variable et l'adresse absolue de ses données dans B, D et E.

Les variables temporaires, dont le nom commence par `$`, sont cherchées à partir d'un second repère, `D29Bh`.

### La page 0 de la RAM, zone par zone

| Adresses | Contenu | Source |
|---|---|---|
| `C000h` à `C00Eh` | clavier : touche courante (`C005h`), touche étendue (`C007h`), contraste (`C008h`) | code |
| `C00Fh`, `C010h` | `_curRow`, `_curCol` : curseur du texte. `_curRow` est la case la plus utilisée de toute la ROM (460 instructions) | TI |
| `C089h` à `C0CAh` | `_OP1` à `_OP6` : six registres de 11 octets où se font tous les calculs | TI |
| `C0F9h` | `_textShadow` : copie du texte affiché | TI |
| `C33Bh` à `C37Bh` | état du port link : paquet en cours, en-tête de variable, somme de contrôle | code |
| `C37Ch`, `C37Dh` | `_penCol`, `_penRow` : position d'écriture en petite police | TI |
| `C1A7h` à `C1B4h` | contexte d'écran courant : six adresses, page de ROM, numéro | code |
| `C381h`, `C382h` | numéro de l'erreur en cours, adresse du filet d'erreur en place | code |
| `C392h` à `C39Ah` | `_ABS_SRC_ADDR`, `_ABS_DEST_ADDR`, `_MM_NUM_BYTES` : les trois compteurs de 3 octets des copies de blocs | TI |
| `C3E5h` et suivants | drapeaux du système : c'est là que pointe le registre IY | code |
| `C9FAh` | `_plotSScreen` : tampon du graphique, 1024 octets | TI |
| `CFABh` | `_cmdShadow` : copie de l'écran de calcul | TI |
| `D298h`, `D29Bh` | repères de la table des variables | code |
| `D2FDh` à `D3C6h` | routine utilisateur d'interruption et sa somme de contrôle | code |
| `D623h` | indice de la fonction demandée à une application (voir le chapitre 17) | code et exemple TI |
| `D624h` à `D62Bh` | `_asm_reg_af` à `_asm_reg_d` : registres passés à un module assembleur | TI |
| `D748h` | `_asm_exec_ram` : là où tout programme assembleur est copié puis lancé | TI |
| sous `FBCEh` | pile du processeur, qui descend | code (`0E5Bh`) |
| `FC00h` à `FFFFh` | mémoire de l'écran : 64 lignes de 16 octets | code |

Le chapitre 22 liste les 747 cases que le code désigne par leur adresse, avec le nombre de lectures et d'écritures de chacune.

## Points non établis

- La structure interne des tables rangées en « autres données » (8 099 octets, dont une partie des définitions de menus de la page 01h) : chaque octet est listé, mais les champs ne sont pas nommés.
- Le rôle de la plupart des cases de RAM sans nom officiel : on sait qui les lit et qui les écrit, pas toujours ce qu'elles veulent dire.

---
[Sommaire](README.md) | [Précédent](19_points_a_verifier.md) | [Suivant](21_carte_de_la_rom.md)
