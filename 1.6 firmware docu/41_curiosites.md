# 41. Curiosités à essayer depuis l'éditeur de programmes

[Sommaire](README.md) | [Précédent](40_programmes_et_applications.md)

Quelques effets cachés ou peu connus se lancent sans câble ni ordinateur : un message que rien dans le système n'affiche, l'avertissement des piles faibles, l'écran qui montre la mémoire vive, toute la police, le texte en vidéo inverse. Tous passent par un petit programme assembleur tapé en chiffres hexadécimaux dans l'éditeur de programmes ([chapitre 13](13_programmes_assembleur.md)), sauf la lecture du numéro de version, qui se fait au clavier.

Pour chaque curiosité, ce chapitre donne le programme à créer, ce que fait chacune de ses instructions, et les octets qui changent selon la version de la ROM.

## Lire la version de la ROM

Le numéro de version s'affiche sur l'invite de l'autotest ([chapitre 10](10_autotest.md)) :

1. 2nd puis MORE : écran MODE ;
2. ALPHA puis 6 : la lettre S.

![Invite de l'autotest avec le numéro de version](images/41_version.png)

L'écran affiche « Enter self test? » et, en dessous, la version : `1.2`, `1.3`, `1.4`, `1.5` ou `1.6` (le prototype à mémoire flash affiche `1.6`).

**ENTER lance l'autotest, qui efface toute la mémoire.** Pour sortir sans rien changer, il faut appuyer sur EXIT, ou sur n'importe quelle autre touche que ENTER.

Le numéro sert pour la seule curiosité dont les octets changent d'une version à l'autre : le message caché.

## Taper un programme assembleur sur la calculatrice

Le système accepte un programme écrit en texte : la commande `AsmPrgm` au tout début, puis le code en chiffres hexadécimaux, deux caractères par octet. Au lancement par `Asm(`, il convertit les chiffres en octets à partir de `D748h` et les exécute ([chapitre 13](13_programmes_assembleur.md), [chapitre 40](40_programmes_et_applications.md)).

1. PRGM, puis F2 (EDIT). À l'invite `Name=`, les lettres sont déjà verrouillées : taper le nom, puis ENTER.
2. Dans l'éditeur, 2nd puis CUSTOM ouvre le catalogue. `AsmPrgm` suit `Asm(` et `AsmComp(`. ENTER la place sur la première ligne, ENTER passe à la ligne suivante.
3. Taper les chiffres. Les chiffres 0 à 9 sont sur leurs touches ; chaque lettre de A à F demande ALPHA juste avant.
4. 2nd puis EXIT (QUIT) range le programme et ramène à l'écran de calcul.
5. Lancer : `Asm(` se prend dans le catalogue (deux lignes au-dessus de `AsmPrgm`), puis PRGM, F1 (NAMES) et le nom du programme. ENTER exécute la ligne `Asm(NOM)`.

![Le catalogue, sur AsmPrgm](images/41_catalogue.png)

Les lignes peuvent être coupées par ENTER : le chargeur saute les fins de ligne. Les programmes de ce chapitre sont donnés en lignes de 16 caractères, qui tiennent sur la largeur de l'éditeur.

| Lettre | Touche après ALPHA |
|---|---|
| A | LOG |
| B | SIN |
| C | COS |
| D | TAN |
| E | ^ |
| F | LN |

Pour les noms des programmes, l'alpha est verrouillé et chaque touche donne sa lettre :

| Lettres | Touches |
|---|---|
| A à E | LOG, SIN, COS, TAN, ^ |
| F à J | LN, EE, (, ), ÷ |
| K à O | x², 7, 8, 9, × |
| P à T | virgule, 4, 5, 6, − |
| U à X | 1, 2, 3, + |
| Y et Z | 0, point |

Un caractère qui n'est pas un chiffre hexadécimal fait échouer le lancement. Une faute sur un chiffre, en revanche, donne un autre programme, qui peut bloquer la calculatrice : il faut alors retirer une pile, et la mémoire peut être perdue. Mieux vaut relire chaque ligne avant de lancer.

## Le message caché : « Willy DO BE DO BE DO »

La page 0 de la ROM contient une routine complète que rien n'appelle, ni une instruction, ni une table, ni une touche ([chapitre 39](39_code_non_atteint.md)). Elle efface l'écran, écrit « Willy DO BE DO BE DO » sur la quatrième ligne (ligne 3, colonne 0), attend un peu plus d'une seconde, puis revient seule à l'écran de calcul. Un saut suffit pour la lancer.

Le programme `WILLY` (touches du nom : 3, ), 7, 7, 0), pour la version 1.6 :

```
:AsmPrgm
:C3DB1A
```

| Octets | Instruction | Effet |
|---|---|---|
| `C3 DB 1A` | `JP 1ADBh` | saute au début de la routine cachée |

![Le programme WILLY dans l'éditeur](images/41_editeur_willy.png)

![La ligne de lancement](images/41_lancement.png)

![Le message](images/41_willy.png)

La routine fait 30 octets dans toutes les versions, avec le même texte juste derrière elle, mais elle n'est pas à la même adresse :

| Version | Routine | Programme à taper | Retour à l'écran de calcul |
|---|---|---|---|
| 1.2 | `1AC1h` | `C3C11A` | `JP 0563h` |
| 1.3 | `1ACFh` | `C3CF1A` | `JP 0563h` |
| 1.4 | `1AD0h` | `C3D01A` | `JP 0563h` |
| 1.5 | `1ADBh` | `C3DB1A` | `JP 056Eh` |
| 1.6 et prototype | `1ADBh` | `C3DB1A` | `JP 056Eh` |

Ce que fait la routine, à l'adresse de la version 1.6 :

| Adresse | Instruction | Effet |
|---|---|---|
| `1ADBh` | `CALL 3DCAh` | efface l'écran (relais vers `01:764Dh`) |
| `1ADEh` | `LD HL,0003h` | ligne 3, colonne 0 |
| `1AE1h` | `LD (C00Fh),HL` | position du curseur (`_curRow`, puis `_curCol`) |
| `1AE4h` | `LD HL,1AF9h` | le texte, juste après la routine |
| `1AE7h` | `CALL 3DD0h` | `_puts` : écrit le texte |
| `1AEAh` | `LD B,05h` | cinq tours de la boucle extérieure |
| `1AECh` | `LD HL,FFFFh` | 65 535 tours de la boucle intérieure |
| `1AEFh` | `DEC HL`, `LD A,H`, `OR L`, `JR NZ` | boucle d'attente : 26 cycles par tour, environ 1,4 s en tout à 6 MHz |
| `1AF4h` | `DJNZ 1AECh` | tour suivant |
| `1AF6h` | `JP 056Eh` | retour à la boucle de l'écran de calcul |

La routine ne revient pas dans le programme : elle rejoint l'écran de calcul, qui garde le message affiché jusqu'au prochain effacement (CLEAR).

## La mémoire vive à l'écran

L'écran n'a pas de mémoire à lui : il lit 1 Ko de la page 0 de la RAM, dont le port 0 donne l'adresse ([chapitre 3](03_les_ports.md), [chapitre 7](07_ecran_et_contraste.md)). Seuls les six bits du bas de la valeur comptent : la valeur n place l'écran en `C000h` + 256 × (n ET `3Fh`). La ROM y écrit `7Ch`, soit `FC00h` ; `3Ch` donne la même adresse. En changeant la valeur du port 0, le programme `RAM` montre toute la page 0, de `C000h` à `FFFFh`, un point par bit : les variables du système, les registres OP1 à OP6, la table des drapeaux, le programme lui-même en `D748h`, la pile, puis l'écran normal en `FC00h`.

Touches : toute touche passe à l'écran suivant (1 Ko plus loin), la flèche haut revient au précédent, EXIT remet l'écran normal et quitte.

Le programme `RAM` (touches du nom : 5, LOG, 8), identique pour toutes les versions :

```
:AsmPrgm
:AFD30047C5CDAA55
:C1FE07280FFE0378
:2804C6041802D604
:E63F18E53E3CD300
:C3824A
```

![Le programme RAM dans l'éditeur](images/41_editeur_ram.png)

| Adresse | Octets | Instruction | Effet |
|---|---|---|---|
| `D748h` | `AF` | `XOR A` | A = 0 : on part de `C000h` |
| `D749h` | `D3 00` | `OUT (00h),A` | l'écran montre la RAM à partir de `C000h` + 256 × A |
| `D74Bh` | `47` | `LD B,A` | garde la position |
| `D74Ch` | `C5` | `PUSH BC` | |
| `D74Dh` | `CD AA 55` | `CALL 55AAh` | `_getkey` : attend une touche, rend son code dans A |
| `D750h` | `C1` | `POP BC` | |
| `D751h` | `FE 07` | `CP 07h` | EXIT (`kExit`) ? |
| `D753h` | `28 0F` | `JR Z,D764h` | oui : sortie |
| `D755h` | `FE 03` | `CP 03h` | flèche haut (`kUp`) ? |
| `D757h` | `78` | `LD A,B` | reprend la position |
| `D758h` | `28 04` | `JR Z,D75Eh` | oui : recul |
| `D75Ah` | `C6 04` | `ADD A,04h` | 1 Ko plus loin |
| `D75Ch` | `18 02` | `JR D760h` | |
| `D75Eh` | `D6 04` | `SUB 04h` | 1 Ko plus tôt |
| `D760h` | `E6 3F` | `AND 3Fh` | reste entre `C000h` et `FFFFh`, en faisant le tour |
| `D762h` | `18 E5` | `JR D749h` | écran suivant |
| `D764h` | `3E 3C` | `LD A,3Ch` | écran normal, en `FC00h` |
| `D766h` | `D3 00` | `OUT (00h),A` | |
| `D768h` | `C3 82 4A` | `JP 4A82h` | `_clrScrn` : efface l'écran, puis retour au système |

Le programme n'utilise que le port 0 et deux entrées publiées de la table des appels système, les mêmes dans toutes les versions.

![Le début de la RAM, en C000h](images/41_ram_1.png)

![Deux écrans plus loin](images/41_ram_2.png)

## Tous les caractères de la grande police

La grande police dessine les codes `01h` à `ECh` ([chapitre 7](07_ecran_et_contraste.md)). Beaucoup ne s'obtiennent par aucune touche : lettres accentuées, lettres grecques, petites lettres ᵇ ʰ ᵒ ᵈ des bases, symboles des menus. Le programme `POLICE` les écrit tous, les codes `00h` à `7Fh` sur un premier écran, `80h` à `FFh` sur un second. `_putc` remplace le code `00h` et ceux au-delà de `ECh` par `D0h`, un pavé noir : c'est ce pavé qui se répète à la fin du second écran ([chapitre 32](32_affichage_du_texte.md)). Une touche passe au second écran, une autre efface et quitte.

Le programme `POLICE` (touches du nom : virgule, ×, 7, ), COS, ^), identique pour toutes les versions :

```
:AsmPrgm
:AFCD54D73E80CD54
:D7C3824AF5CD824A
:CD954AF10680F5C5
:CD2B4AC1F13C10F6
:C3AA55
```

| Adresse | Octets | Instruction | Effet |
|---|---|---|---|
| `D748h` | `AF` | `XOR A` | premier caractère : `00h` |
| `D749h` | `CD 54 D7` | `CALL D754h` | écrit 128 caractères, attend une touche |
| `D74Ch` | `3E 80` | `LD A,80h` | premier caractère : `80h` |
| `D74Eh` | `CD 54 D7` | `CALL D754h` | |
| `D751h` | `C3 82 4A` | `JP 4A82h` | `_clrScrn`, puis retour au système |
| `D754h` | `F5` | `PUSH AF` | début de la routine d'un écran |
| `D755h` | `CD 82 4A` | `CALL 4A82h` | `_clrScrn` : efface l'écran |
| `D758h` | `CD 95 4A` | `CALL 4A95h` | `_homeup` : curseur en haut à gauche |
| `D75Bh` | `F1` | `POP AF` | |
| `D75Ch` | `06 80` | `LD B,80h` | 128 caractères |
| `D75Eh` | `F5` | `PUSH AF` | |
| `D75Fh` | `C5` | `PUSH BC` | |
| `D760h` | `CD 2B 4A` | `CALL 4A2Bh` | `_putc` : écrit le caractère A et avance le curseur |
| `D763h` | `C1` | `POP BC` | |
| `D764h` | `F1` | `POP AF` | |
| `D765h` | `3C` | `INC A` | caractère suivant |
| `D766h` | `10 F6` | `DJNZ D75Eh` | 128 fois |
| `D768h` | `C3 AA 55` | `JP 55AAh` | `_getkey` : attend une touche, puis revient à l'appelant |

Les deux `CALL D754h` visent une adresse du programme lui-même : elles supposent qu'il tourne en `D748h`, ce que fait toujours `Asm(`.

![Codes 00h à 7Fh](images/41_police_1.png)

![Codes 80h à FFh](images/41_police_2.png)

## Le texte en vidéo inverse

Le bit 3 de `(IY+5)`, que Texas Instruments nomme `textInverse` ([chapitre 23](23_drapeaux_systeme.md)), fait écrire le texte en clair sur fond noir. Le système le lève et le baisse lui-même pour quelques éléments ; mis à 1 par un programme, il s'applique à tout le texte : écran de calcul, résultats, écrans de réglages, messages d'erreur.

Le programme `INVERSE` (touches du nom : ), 9, 2, ^, 5, 6, ^), identique pour toutes les versions :

```
:AsmPrgm
:FDCB05DEC9
```

| Octets | Instruction | Effet |
|---|---|---|
| `FD CB 05 DE` | `SET 3,(IY+5)` | lève `textInverse` |
| `C9` | `RET` | retour au système |

Le programme `NORMAL` (touches du nom : 9, ×, 5, 8, LOG, 7) remet le texte à l'endroit :

```
:AsmPrgm
:FDCB059EC9
```

| Octets | Instruction | Effet |
|---|---|---|
| `FD CB 05 9E` | `RES 3,(IY+5)` | baisse `textInverse` |
| `C9` | `RET` | retour au système |

Le réglage est rangé dans la table des drapeaux, en RAM : il reste en place après l'extinction, jusqu'au lancement de `NORMAL` ou à une remise à zéro de la mémoire.

![L'écran de calcul en vidéo inverse](images/41_inverse_1.png)

![L'écran MODE en vidéo inverse](images/41_inverse_2.png)

## L'avertissement des piles faibles

Au réveil, quand la mesure des piles donne une tension trop basse, le système efface l'écran et écrit « Your batteries are low. Recommend change of batteries. » avant de reprendre ([chapitre 6](06_alimentation_et_piles.md)). L'entrée `5398h` de la table des appels système mène à cet écran dans toutes les versions : un saut suffit pour le voir sans attendre que les piles faiblissent.

Le programme `PILES` (touches du nom : virgule, ), 7, ^, 6), identique pour toutes les versions :

```
:AsmPrgm
:C39853
```

| Octets | Instruction | Effet |
|---|---|---|
| `C3 98 53` | `JP 5398h` | saute à l'entrée système de l'avertissement |

![Le programme PILES dans l'éditeur](images/41_editeur_piles.png)

![L'avertissement](images/41_piles.png)

L'entrée `5398h` est un simple saut vers un relais de la page 0, qui mène à la routine de la page 9. Seules les adresses intermédiaires changent :

| Version | Relais de la page 0 | Routine |
|---|---|---|
| 1.2 | `3DE3h` | `09:5342h` |
| 1.3 | `3DF1h` | `09:5354h` |
| 1.4 | `3DF2h` | `09:5360h` |
| 1.5, 1.6 et prototype | `3E06h` | `09:5360h` |

La routine coupe l'indicateur d'activité, écrit les cinq lignes du message (lignes 1, 2, 4, 5 et 6) dans la place que laissent les menus, puis reprend comme après un réveil (`JP 0D51h`). Le message reste affiché jusqu'au prochain effacement de l'écran.

## À ne pas lancer

- L'autotest (2nd MODE, ALPHA S, puis ENTER) efface toute la mémoire ([chapitre 10](10_autotest.md)).
- Sur le prototype à mémoire flash, ALPHA F sur un écran de réglages lance le chargeur de la flash ([chapitre 9](09_chargeur_flash.md)). Aucune touche ne l'interrompt, et il marque d'abord la RAM comme altérée : elle est effacée au rallumage.
- Le vieil éditeur des listes statistiques (`06:7391h`, [chapitre 39](39_code_non_atteint.md)), lancé par un appel entre pages (`CD EE 28 91 73 06 C9` en version 1.6), affiche bien un écran de l'ancienne génération, avec les invites « xlist Name=xStat » et « ylist Name=yStat » et le menu `CALC`, `EDIT`, `DRAW`, `FCST` au-dessus de `xStat`, `yStat`, `fStat`. La calculatrice ne répond plus ensuite aux touches.

![L'écran du vieil éditeur des listes](images/41_ancien_editeur.png)

---
[Sommaire](README.md) | [Précédent](40_programmes_et_applications.md)
