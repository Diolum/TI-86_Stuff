# Référence : appels du système

[Sommaire](../README.md) | [Précédent : dépannage](12-depannage.md) | [Suivant : mémoire et drapeaux](reference-memoire.md)

Les routines du système s'appellent par `call` suivi de leur nom. Les adresses sont celles de la table des appels, en page `0Dh` de la ROM : elles ne changent pas d'une version de ROM à l'autre. Les noms viennent des fichiers publiés par Texas Instruments ; ceux que ce kit ajoute sont signalés.

La colonne « Essayé » marque les appels lancés dans un programme d'essai, avec les entrées indiquées et l'effet relevé à l'écran ou en mémoire. Les autres lignes reprennent ce que le nom et le code de la ROM laissent attendre : à vérifier avant de s'y fier.

Sauf mention contraire, un appel peut modifier A, BC, DE et HL.

## Texte, grande police

Grille de 8 lignes de 21 caractères. Curseur : `_curRow` (`C00Fh`) et `_curCol` (`C010h`). [Chapitre 4](04-texte.md).

| Appel | Adresse | Entrée | Effet | Essayé |
|---|---|---|---|---|
| `_clrLCD` | `4A7Eh` |  | met à zéro la mémoire de l'écran | oui |
| `_clrScrn` | `4A82h` |  | efface l'écran et la copie que le système garde de l'écran de calcul | oui |
| `_homeUp` | `4A95h` |  | curseur en haut à gauche. Nom d'usage, absent des fichiers de TI | oui |
| `_putc` | `4A2Bh` | A = caractère | écrit le caractère et avance le curseur ; passe à la ligne après la colonne 20 | oui |
| `_putmap` | `4A27h` | A = caractère | écrit le caractère sans déplacer le curseur | oui |
| `_puts` | `4A37h` | HL = texte terminé par 0 | écrit le texte ; au retour HL pointe après l'octet nul | oui |
| `_putps` | `4A3Bh` | HL = texte précédé de sa longueur | écrit le texte ; au retour HL pointe après le dernier caractère | oui |
| `_newline` | `4A5Fh` |  | curseur au début de la ligne suivante ; fait défiler l'écran en bas | oui |
| `_dispAHL` | `4A33h` | A:HL = nombre, de 0 à 99 999 | écrit le nombre en décimal sur 5 caractères, cadré à droite. Nom d'usage | oui |

## Texte, petite police

Au point près. Crayon : `_penCol` (`C37Ch`, de 0 à 127) et `_penRow` (`C37Dh`, de 0 à 57).

| Appel | Adresse | Entrée | Effet | Essayé |
|---|---|---|---|---|
| `_vputmap` | `4AA1h` | A = caractère | écrit le caractère et avance le crayon de sa largeur | oui |
| `_vputs` | `4AA5h` | HL = texte terminé par 0 | écrit le texte ; au retour HL pointe après l'octet nul | oui |
| `_vputsn` | `4AA9h` | HL = texte, B = nombre de caractères | écrit B caractères | oui |

## Indicateur d'activité

| Appel | Adresse | Entrée | Effet | Essayé |
|---|---|---|---|---|
| `_runindicoff` | `4AB1h` |  | arrête le motif qui tourne en haut à droite de l'écran | oui |
| `_runindicon` | `4AADh` |  | le remet en marche | oui |

## Clavier

[Chapitre 5](05-clavier.md) et [table des codes](reference-touches.md).

| Appel | Adresse | Entrée | Effet | Essayé |
|---|---|---|---|---|
| `_getkey` | `55AAh` |  | attend une touche ; A = code `kXxx`, 2nd et ALPHA compris. Rétablit les interruptions | oui |
| `_getky` | `5371h` |  | n'attend pas ; A = code de balayage `K_xxx`, 0 si aucune touche. Rétablit les interruptions | oui |

## Variables

Le nom de la variable est dans OP1 : type, longueur du nom, nom. [Chapitre 7](07-variables.md).

| Appel | Adresse | Entrée | Effet | Essayé |
|---|---|---|---|---|
| `_FINDSYM` | `46CBh` | OP1 = nom | cherche la variable. Retenue : absente. Sinon B:DE = adresse des données. Aussi `rst 10h` | oui |
| `_delvar` | `475Fh` | registres laissés par `_FINDSYM` | supprime la variable trouvée | oui |
| `_CREATEREAL` | `46EBh` | OP1 = nom | crée la variable (réel) ; B:DE = adresse des données | oui |
| `_CREATECPLX` | `46F7h` | OP1 = nom | crée la variable (complexe) ; B:DE = adresse des données |  |
| `_CREATERCONST` | `46EFh` | OP1 = nom | crée la variable (constante réelle) ; B:DE = adresse des données |  |
| `_CREATECCONST` | `46F3h` | OP1 = nom | crée la variable (constante complexe) ; B:DE = adresse des données |  |
| `_CREATERVECT` | `46FFh` | OP1 = nom ; L = nombre d'éléments | crée la variable (vecteur réel) ; B:DE = adresse des données |  |
| `_CREATECVECT` | `4707h` | OP1 = nom ; L = nombre d'éléments | crée la variable (vecteur complexe) ; B:DE = adresse des données |  |
| `_CREATERLIST` | `470Fh` | OP1 = nom ; HL = nombre d'éléments | crée la variable (liste réelle) ; B:DE = adresse des données |  |
| `_CREATECLIST` | `4717h` | OP1 = nom ; HL = nombre d'éléments | crée la variable (liste complexe) ; B:DE = adresse des données |  |
| `_CREATERMAT` | `471Fh` | OP1 = nom ; H = lignes, L = colonnes | crée la variable (matrice réelle) ; B:DE = adresse des données |  |
| `_CREATECMAT` | `4727h` | OP1 = nom ; H = lignes, L = colonnes | crée la variable (matrice complexe) ; B:DE = adresse des données |  |
| `_CREATESTRNG` | `472Fh` | OP1 = nom ; HL = nombre d'octets | crée la variable (chaîne) ; B:DE = adresse des données | oui |
| `_CREATEEQU` | `4737h` | OP1 = nom ; HL = nombre d'octets | crée la variable (équation) ; B:DE = adresse des données |  |
| `_CREATEPICT` | `473Bh` | OP1 = nom | crée la variable (image) ; B:DE = adresse des données |  |
| `_CREATEPROG` | `474Fh` | OP1 = nom ; HL = nombre d'octets | crée la variable (programme) ; B:DE = adresse des données |  |

### Adresses sur trois octets

Une adresse de variable désigne un octet dans toute la RAM. Elle se tient dans A:HL ou dans B:DE, poids fort dans A ou B.

| Appel | Adresse | Entrée | Effet | Essayé |
|---|---|---|---|---|
| `_load_ram_ahl` | `462Fh` | A:HL = adresse | met la page voulue en `8000h` (port 6) ; HL = adresse à utiliser | oui |
| `_GETB_AHL` | `46C3h` | A:HL = adresse | A = l'octet à cette adresse | oui |
| `_inc_ptr_bde` | `463Fh` | B:DE = adresse | B:DE + 1 | oui |
| `_writeb_inc_ahl` | `5567h` | A:HL = adresse, C = octet | écrit l'octet, puis A:HL + 1 |  |

Autres noms de Texas Instruments dans cette famille, non essayés : `_inc_ptr_ahl` (`4637h`), `_dec_ptr_ahl` (`463Bh`), `_dec_ptr_bde` (`4643h`), `_dec_ptr_dbe` (`4643h`), `_dec_ptr_ade` (`46BFh`), `_RAM_PAGE_1` (`47E3h`), `_RAM_PAGE_7` (`47F3h`), `_SET_ABS_SRC_ADDR` (`4647h`), `_SET_ABS_DEST_ADDR` (`5285h`), `_SET_MM_NUM_BYTES` (`464Fh`), `_mm_ldir` (`52EDh`), `_mm_lddr` (`52F1h`), `_ABS_MOV10TOOP1` (`5235h`), `_ABS_MOV10TOOP1_noset` (`5239h`), `_ABS_MOV10B_SET_D` (`523Dh`), `_ABS_MOV10B` (`5249h`), `_ABS_MOVFROP1_SET_D` (`5241h`), `_ABS_MOVFROP1` (`5245h`). `_dec_ptr_bde` est le nom corrigé de `_dec_ptr_dbe`, écrit ainsi dans le fichier d'origine.

## Nombres flottants

Registres `_OP1` à `_OP6`, 11 octets chacun, à partir de `C089h`. [Chapitre 8](08-nombres.md).

### Charger et ranger

| Appel | Adresse | Entrée | Effet | Essayé |
|---|---|---|---|---|
| `_MOV10TOOP1` | `42D7h` | HL = adresse de 10 octets | les copie dans OP1. Aussi `rst 20h` | oui |
| `_MOV10TOOP2` | `42DFh` | HL = adresse de 10 octets | les copie dans OP2 |  |
| `_MOVFROP1` | `42E3h` | DE = adresse | copie les 10 octets de OP1 à cette adresse | oui |
| `_OP1TOOP2` | `4233h` |  | copie OP1 dans OP2 |  |

Les autres copies portent un nom de la même forme, `_OPxTOOPy` : `_OP3TOOP4` (`4203h`), `_OP1TOOP4` (`4207h`), `_OP2TOOP4` (`420Bh`), `_OP4TOOP2` (`4213h`), `_OP4TOOP3` (`4217h`), `_OP3TOOP2` (`421Bh`), `_OP1TOOP3` (`421Fh`), `_OP5TOOP2` (`4227h`), `_OP5TOOP6` (`422Bh`), `_OP5TOOP4` (`422Fh`), `_OP6TOOP2` (`423Bh`), `_OP6TOOP1` (`423Fh`), `_OP4TOOP1` (`4243h`), `_OP5TOOP1` (`4247h`), `_OP3TOOP1` (`424Bh`), `_OP4TOOP5` (`424Fh`), `_OP3TOOP5` (`4253h`), `_OP2TOOP5` (`4257h`), `_OP2TOOP6` (`425Fh`), `_OP1TOOP6` (`4263h`), `_OP1TOOP5` (`426Bh`), `_OP2TOOP1` (`426Fh`), `_OP2TOOP3` (`42CBh`), `_OP4TOOP6` (`42D3h`).

### Constantes

`_OPnSETv` met la valeur v dans le registre n : `_OP4SET1` (`42E7h`), `_OP3SET1` (`42EBh`), `_OP2SET8` (`42EFh`), `_OP2SET5` (`42F7h`), `_OP2SET4` (`42FBh`), `_OP2SET3` (`4303h`), `_op1set1` (`430Fh`), `_OP1SET4` (`4313h`), `_OP1SET3` (`4317h`), `_OP3SET2` (`431Bh`), `_OP1SET2` (`431Fh`), `_OP2SET2` (`4323h`), `_OP2SET1` (`432Fh`), `_OP4SET0` (`4353h`), `_OP3SET0` (`4357h`), `_OP2SET0` (`435Bh`), `_OP1SET0` (`435Fh`). `_OP1SET0`, `_OP1SET2`, `_OP1SET3`, `_OP1SET4`, `_OP2SET0`, `_OP2SET4` et `_OP2SET8` ont été essayés.

Mise à zéro : `_ZEROOP1M` (`4367h`), `_ZEROOP1` (`436Bh`), `_ZEROOP2` (`436Fh`), `_ZEROOP3` (`4373h`).

### Calcul

Le résultat revient dans OP1. Un calcul impossible lève une erreur du système et le programme ne reprend pas la main.

| Appel | Adresse | Entrée | Effet | Essayé |
|---|---|---|---|---|
| `_FPADD` | `5478h` | OP1, OP2 | OP1 + OP2 | oui |
| `_FPSUB` | `5474h` | OP1, OP2 | OP1 - OP2 | oui |
| `_FPMULT` | `548Ch` | OP1, OP2 | OP1 × OP2 | oui |
| `_FPDIV` | `54A8h` | OP1, OP2 | OP1 ÷ OP2 | oui |
| `_FPSQUARE` | `5488h` | OP1 | OP1 au carré | oui |
| `_FPRECIP` | `54A4h` | OP1 | 1 ÷ OP1 | oui |
| `_SQROOT` | `54ACh` | OP1 | racine carrée ; erreur 04 DOMAIN si OP1 est négatif | oui |
| `_SQROOTP` | `54B0h` | OP1 | racine carrée, résultat complexe permis |  |
| `_YTOX` | `5538h` | OP1, OP2 | OP1 puissance OP2 | oui |
| `_INTGR` | `5468h` | OP1 | partie entière | oui |
| `_FRAC` | `549Ch` | OP1 | partie décimale | oui |
| `_MINUS1` | `5470h` | OP1 | OP1 - 1 | oui |
| `_TIMESPT5` | `5484h` | OP1 | OP1 ÷ 2 | oui |
| `_RNDGUARD` | `54BCh` | OP1 | arrondit à 12 chiffres | oui |
| `_LNX` | `54C4h` | OP1 | logarithme népérien | oui |
| `_LOGX` | `54D0h` | OP1 | logarithme décimal |  |
| `_ETOX` | `54D4h` | OP1 | exponentielle | oui |
| `_TENX` | `54D8h` | OP1 | 10 puissance OP1 | oui |
| `_SIN` | `54E0h` | OP1 | sinus, dans l'unité d'angle réglée (essayé en radians) | oui |
| `_COS` | `54E4h` | OP1 | cosinus |  |
| `_TAN` | `54E8h` | OP1 | tangente |  |
| `_RANDOM` | `55DAh` |  | OP1 = nombre au hasard entre 0 et 1 | oui |
| `_CONVOP1` | `5577h` | OP1, de 0 à 9 999 | DE = partie entière, A = E ; signe ignoré ; erreur 13 DIMENSION à partir de 10 000 | oui |
| `_op1texte` | `518Dh` | OP1, A = nombre de caractères permis | écrit le nombre en texte dans OP3, terminé par 0. Entrée sans nom chez TI, essayée sur les ROM 1.2 et 1.6 | oui |

Autres fonctions nommées par Texas Instruments, non essayées : `_LNXP` (`54C8h`), `_LOGXP` (`54CCh`), `_TANH` (`54F0h`), `_COSH` (`54F4h`), `_SINH` (`54F8h`), `_ACOS` (`5508h`), `_ACOSP` (`550Ch`), `_ATAN` (`5510h`), `_ASIN` (`5514h`), `_ATANH` (`551Ch`), `_ASINH` (`5524h`), `_ACOSH` (`5528h`).

Copies de quelques octets de l'adresse HL vers l'adresse DE, non essayées : `_MOV10B` (`427Bh`), `_MOV18` (`427Fh`), `_mov9b` (`4283h`), `_MOV8B` (`4287h`), `_MOV7B` (`428Bh`), `_MOV6B` (`4293h`), `_MOV5B` (`4297h`), `_MOV4B` (`429Bh`), `_MOV3B` (`429Fh`), `_MOV2B` (`42A3h`).

## Graphe

Les y sont comptés depuis le bas. Ces routines passent par le tampon du graphe. [Chapitre 6](06-dessin.md).

| Appel | Adresse | Entrée | Effet | Essayé |
|---|---|---|---|---|
| `_IPoint` | `4E59h` | B = x, C = y, D = 0, 1 ou 2 | éteint, allume ou inverse le point | oui |
| `_ILine` | `4E51h` | B, C = départ ; D, E = arrivée ; H = 1 | trace une ligne | oui |
| `_GRBUFCPY` | `4E39h` |  | recopie `_plotSScreen` à l'écran ; la calculatrice reste ensuite sur l'écran du graphe | oui |
| `_RCLX` | `4CE3h` |  | OP1 = valeur de x |  |
| `_RCLY` | `4CDFh` |  | OP1 = valeur de y |  |

Non essayés : `_PDspGrph` (`4D6Fh`), `_CLine` (`51E9h`).

## Divers

| Appel | Adresse | Entrée | Effet | Essayé |
|---|---|---|---|---|
| `_exec_assembly` | `5730h` |  | lance un programme assembleur : c'est l'entrée dont se sert `Asm(`. Ses entrées ne sont pas établies ici |  |

## Raccourcis

| Instruction | Équivaut à | Taille |
|---|---|---|
| `rst 10h` | `call _FINDSYM` | 1 octet au lieu de 3 |
| `rst 20h` | `call _MOV10TOOP1` | 1 octet au lieu de 3 |

## Les autres entrées de la table

La table des appels compte bien plus d'entrées que celles qui ont un nom. La [documentation de la ROM](../../1.6%20firmware%20docu/16_table_des_appels_systeme.md) les donne toutes, avec la routine visée par chacune.

---
[Sommaire](../README.md) | [Précédent : dépannage](12-depannage.md) | [Suivant : mémoire et drapeaux](reference-memoire.md)
