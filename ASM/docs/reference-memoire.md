# Référence : mémoire et drapeaux

[Sommaire](../README.md) | [Précédent : appels du système](reference-appels.md) | [Suivant : touches](reference-touches.md)

## La mémoire vue par le processeur

| Adresses | Contenu | Choisi par |
|---|---|---|
| `0000h` à `3FFFh` | page 0 de la ROM : démarrage, interruption, routines de base | fixe |
| `4000h` à `7FFFh` | une page de la ROM ; pendant un programme, la page `0Dh` : la table des appels | port 5 |
| `8000h` à `BFFFh` | une page de la RAM ; au lancement, la page 1 | port 6 |
| `C000h` à `FFFFh` | page 0 de la RAM : système, programme, pile, écran | fixe |

## La page 0 de la RAM

| Adresses | Contenu |
|---|---|
| `C000h` à `D747h` | variables du système |
| `D748h` à `FA6Fh` | zone des programmes assembleur : 8 984 octets, moins la place des applications installées, qui descendent depuis `FA70h` |
| `FA70h` à `FBFFh` | pile du processeur |
| `FC00h` à `FFFFh` | mémoire de l'écran |

## L'état au lancement d'un programme

Relevé à la première instruction d'un programme lancé par `Asm(`, avec la ROM 1.6.

| Élément | Valeur |
|---|---|
| PC | `D748h` |
| SP | `FBDCh` environ |
| IY | `C3E5h`, la base des drapeaux |
| port 5 | `0Dh` |
| port 6 | `41h` (page 1 de la RAM) |
| interruptions | permises |

## Adresses utiles

| Nom | Adresse | Taille | Rôle |
|---|---|---|---|
| `_asm_exec_ram` | `D748h` | | début de tout programme assembleur |
| `ASM_LIMITE` | `FA70h` | | fin de la zone des programmes quand aucune application n'est installée |
| `ASM_PLAFOND` | `D621h` | 2 | mot qui donne l'adresse à ne pas atteindre : `FA70h`, ou moins si des applications sont installées |
| `ECRAN` | `FC00h` | 1 024 | mémoire de l'écran : 64 lignes de 16 octets, bit 7 à gauche |
| `_plotSScreen` | `C9FAh` | 1 024 | tampon du graphe ; sert d'image de travail |
| `_textShadow` | `C0F9h` | 168 | copie de l'écran de calcul en codes de caractères : 8 lignes de 21 |
| `_curRow` | `C00Fh` | 1 | ligne du curseur de la grande police, de 0 à 7 |
| `_curCol` | `C010h` | 1 | colonne du curseur, de 0 à 20 |
| `_penCol` | `C37Ch` | 1 | colonne du crayon de la petite police, de 0 à 127 |
| `_penRow` | `C37Dh` | 1 | ligne du crayon, de 0 à 57 |
| `_contraste` | `C008h` | 1 | contraste courant, de 0 à 31 |
| `_OP1` à `_OP6` | `C089h` | 11 chacun | registres des nombres flottants |
| `_alt_int_chksum` | `D2FDh` | 1 | somme de contrôle de la routine sous interruption |
| `_alt_interrupt_exec` | `D2FEh` | 200 | routine de l'utilisateur appelée à chaque interruption |

`ti86.inc` contient d'autres adresses nommées par Texas Instruments (`_cmdShadow`, `_asm_reg_af` et voisines) dont ce dossier ne se sert pas.

## Les drapeaux du système

IY vaut toujours `C3E5h`. Un drapeau est un bit d'un octet proche : `(iy+décalage)`. Chaque octet a un nom de groupe, chaque bit un nom.

```
        set textInverse,(iy+textflags)
        bit onInterrupt,(iy+onflags)
        res indicOnly,(iy+indicflags)
```

La colonne « Essayé » marque les drapeaux dont l'effet a été vérifié dans un programme. Le rôle des autres vient du nom que leur donne Texas Instruments.

| Groupe | Décalage | Bit | Nom | Rôle | Essayé |
|---|---|---|---|---|---|
| `trigflags` | 0 | 2 | `trigdeg` | angles en degrés |  |
| `plotflags` | 2 | 1 | `plotloc` |  |  |
| `plotflags` | 2 | 2 | `plotdisp` |  |  |
| `grfmodeflags` | 2 | 4 | `grffuncm` | graphe de fonctions |  |
| `grfmodeflags` | 2 | 5 | `grfpolarm` | graphe polaire |  |
| `grfmodeflags` | 2 | 6 | `grfparamm` | graphe paramétrique |  |
| `grfmodeflags` | 2 | 7 | `grfrecurm` |  |  |
| `graphflags` | 3 | 0 | `graphdraw` | le graphe est à retracer : à lever après avoir écrit dans `_plotSScreen` | oui |
| `graphflags` | 3 | 2 | `graphcursor` |  |  |
| `grfdbflags` | 4 | 0 | `grfdot` | graphe en points |  |
| `grfdbflags` | 4 | 1 | `grfsimul` | tracé simultané |  |
| `grfdbflags` | 4 | 2 | `grfgrid` | grille |  |
| `grfdbflags` | 4 | 3 | `grfpolar` | coordonnées polaires |  |
| `grfdbflags` | 4 | 4 | `grfnocoord` | coordonnées masquées |  |
| `grfdbflags` | 4 | 5 | `grfnoaxis` | axes masqués |  |
| `grfdbflags` | 4 | 6 | `grflabel` | axes légendés |  |
| `textflags` | 5 | 1 | `textEraseBelow` | la petite police efface la ligne de points sous les caractères |  |
| `textflags` | 5 | 2 | `textScrolled` | l'écran a défilé |  |
| `textflags` | 5 | 3 | `textInverse` | le texte s'écrit en blanc sur noir | oui |
| `onflags` | 9 | 3 | `onRunning` | la calculatrice est en marche |  |
| `onflags` | 9 | 4 | `onInterrupt` | la touche ON a été enfoncée : à baisser avant de quitter, sinon `ERROR 06 BREAK` | oui |
| `fmtflags` | 10 | 0 | `fmtExponent` | notation scientifique |  |
| `fmtflags` | 10 | 1 | `fmtEng` | notation ingénieur |  |
| `curflags` | 12 | 2 | `curAble` | le curseur clignotant est permis |  |
| `curflags` | 12 | 3 | `curOn` | le curseur est affiché en ce moment |  |
| `curflags` | 12 | 4 | `curLock` |  |  |
| `appflags` | 13 | 1 | `appTextSave` |  |  |
| `appflags` | 13 | 2 | `appAutoScroll` |  |  |
| `indicflags` | 18 | 0 | `indicRun` | l'indicateur d'activité tourne |  |
| `indicflags` | 18 | 2 | `indicOnly` | l'interruption ne fait que tourner l'indicateur : plus de lecture du clavier, plus de curseur | oui |
| `shiftflags` | 18 | 3 | `shift2nd` | 2nd est armé |  |
| `shiftflags` | 18 | 4 | `shiftAlpha` | ALPHA est armé |  |
| `shiftflags` | 18 | 5 | `shiftLwrAlph` | minuscules |  |
| `shiftflags` | 18 | 6 | `shiftALock` | ALPHA est verrouillé |  |
| `new_grf_flgs` | 24 | 6 | `textwrite` | la petite police s'écrit dans `_plotSScreen` au lieu de l'écran | oui |
| `exceptionflg` | 35 | 2 | `alt_int` | la routine en `_alt_interrupt_exec` est appelée à chaque interruption | oui |

`exceptionflg` et `alt_int` sont des noms d'usage, absents des fichiers de Texas Instruments.

La [documentation de la ROM](../../1.6%20firmware%20docu/23_drapeaux_systeme.md) recense tous les octets de drapeaux, bit par bit, et sa [carte de la RAM](../../1.6%20firmware%20docu/22_carte_de_la_ram.md) toutes les cases du système.

## Les ports

| Port | Nom | Écriture | Lecture |
|---|---|---|---|
| 0 | `P_ECRAN` | n, de `00h` à `3Fh` : l'image affichée commence en `C000h + 256 × n` | |
| 1 | `P_CLAVIER` | un bit par groupe de touches, 0 = groupe choisi | un bit par ligne, 0 = touche enfoncée |
| 2 | `P_CONTRASTE` | contraste, de 0 à 31 | |
| 3 | `P_ON` | autorisation des interruptions, allumage de l'écran : à laisser au système | bit 3 = touche ON, 0 quand elle est enfoncée |
| 4 | `P_ALIM` | alimentation : ne pas y écrire | |
| 5 | `P_PAGE4000` | page visible de `4000h` à `7FFFh` | la page en place |
| 6 | `P_PAGE8000` | page visible de `8000h` à `BFFFh` : `40h + n` pour la page n de la RAM | la page en place |
| 7 | `P_LINK` | `C0h` repos, `D4h` tire le fil rouge, `E8h` le blanc, `FCh` les deux | bit 0 = fil rouge, bit 1 = fil blanc, 1 au repos |

Détails au [chapitre 10](10-ports.md).

---
[Sommaire](../README.md) | [Précédent : appels du système](reference-appels.md) | [Suivant : touches](reference-touches.md)
