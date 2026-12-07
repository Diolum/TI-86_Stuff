# 23. Drapeaux système

[Sommaire](README.md) | [Précédent](22_carte_de_la_ram.md) | [Suivant](24_contextes_erreurs_et_nombres.md)

Le registre IY pointe en permanence sur une table de drapeaux. Le code les teste et les modifie par des instructions `BIT`, `SET` et `RES` sur `(IY+n)`. Le tableau donne, pour chaque bit utilisé, le rôle relevé quand il est établi dans les autres chapitres, puis le nombre d'instructions de chaque sorte dans toute la ROM.

Les noms viennent du fichier `TI86ASM.INC` de Texas Instruments, qui n'en nomme que 35. Les autres bits sont utilisés par le système sans nom public.

## IY+0 (octet 00h) : `trigflags`

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  | éléments complexes dans la liste, le vecteur ou la matrice en cours (`16FBh`, `172Dh`, [chapitre 35](35_calcul_selon_les_types.md)) | 2 | 3 | 6 |
| 1 |  | `eigVl` : valeurs propres seules, sans les vecteurs (`02:5F2Ch`, test `05:6548h`) | 3 | 1 | 1 |
| 2 | `trigdeg` |  | 13 | 1 | 2 |
| 3 |  |  | 1 | 1 | 1 |
| 4 |  |  | 1 | 1 | 1 |
| 5 |  | `Done` à écrire après l'exécution (`07:4889h`) ; remis par `Outpt(` | 1 | 5 | 1 |
| 6 |  |  | 3 | 1 | 2 |
| 7 |  |  | 5 | 1 | 2 |

## IY+1 (octet 01h)

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  |  | 2 | 1 | 3 |
| 1 |  |  | 1 | 1 | 1 |
| 2 |  | une édition est ouverte ([chapitre 38](38_tampon_d_edition.md)) | 29 | 1 | 1 |
| 3 |  | dernier résultat affiché en mode défilant : les flèches le décalent ([chapitre 36](36_ecran_de_calcul.md)) | 5 | 2 | 9 |
| 4 |  |  | 9 | 4 | 8 |
| 5 |  |  | 1 | 1 | 2 |
| 6 |  |  | 1 | 1 | 1 |

## IY+2 (octet 02h) : `plotflags`, `grfmodeflags`

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  | mis pendant une trace, à 0 pour le curseur libre ([chapitre 30](30_graphique.md)) | 20 | 7 | 8 |
| 1 | `plotloc` |  | 2 | 8 | 10 |
| 2 | `plotdisp` |  | 5 | 2 | 2 |
| 3 |  | passage de `ZFIT` : le retracé ne vide pas le tampon ([chapitre 30](30_graphique.md)) | 17 | 1 | 2 |
| 4 | `grffuncm` | mode fonction ([chapitre 30](30_graphique.md)) | 1 | 1 | 1 |
| 5 | `grfpolarm` | mode polaire | 1 | 1 | 1 |
| 6 | `grfparamm` | mode paramétrique | 3 | 1 | 1 |
| 7 | `grfrecurm` | mode des équations différentielles | 3 | 1 | 1 |

## IY+3 (octet 03h) : `graphflags`

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 | `graphdraw` | graphe à retracer avant l'affichage ([chapitre 30](30_graphique.md)) | 13 | 2 | 3 |
| 1 |  | équations en cours de calcul pour le graphe (`04:7235h`) ou la table (`0B:57B1h`) : une variable lue par son nom reçoit le bit 6 de son type ([chapitre 27](27_variables.md)) | 6 | 3 | 6 |
| 2 | `graphcursor` |  | 9 | 2 | 3 |
| 3 |  |  | 3 | 4 | 4 |
| 4 |  | trace : dernier déplacement vers la gauche (`04:5D44h`), remis pour la droite (`04:5DB3h`) | 15 | 2 | 3 |
| 5 |  |  | 25 | 14 | 16 |
| 6 |  | x du curseur incalculable : sa valeur n'est pas écrite sous le graphe (`04:64C0h`, [chapitre 30](30_graphique.md)) | 7 | 1 | 2 |
| 7 |  | y du curseur incalculable : sa valeur n'est pas écrite sous le graphe (`04:6471h`) | 9 | 2 | 3 |

## IY+4 (octet 04h) : `grfdbflags`

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 | `grfdot` |  | 3 | 0 | 0 |
| 1 | `grfsimul` |  | 3 | 0 | 0 |
| 2 | `grfgrid` |  | 1 | 0 | 0 |
| 3 | `grfpolar` |  | 3 | 1 | 1 |
| 4 | `grfnocoord` |  | 4 | 1 | 1 |
| 5 | `grfnoaxis` |  | 3 | 0 | 0 |
| 6 | `grflabel` |  | 1 | 1 | 1 |
| 7 |  | une fenêtre est gardée en `C826h` pour `ZPREV` ([chapitre 30](30_graphique.md)) | 1 | 1 | 0 |

## IY+5 (octet 05h) : `textflags`

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 1 | `textEraseBelow` |  | 3 | 16 | 14 |
| 2 | `textScrolled` |  | 6 | 3 | 8 |
| 3 | `textInverse` |  | 6 | 14 | 12 |
| 4 |  | mode insertion ([chapitre 38](38_tampon_d_edition.md)) | 6 | 2 | 15 |
| 5 |  |  | 16 | 10 | 5 |
| 6 |  |  | 1 | 10 | 5 |
| 7 |  |  | 1 | 1 | 1 |

## IY+6 (octet 06h)

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  |  | 1 | 1 | 1 |
| 1 |  |  | 7 | 2 | 1 |
| 2 |  |  | 1 | 1 | 2 |
| 3 |  |  | 1 | 1 | 0 |
| 4 |  |  | 1 | 1 | 0 |
| 5 |  |  | 2 | 1 | 1 |
| 6 |  |  | 4 | 2 | 1 |
| 7 |  |  | 5 | 1 | 1 |

## IY+7 (octet 07h)

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  | une valeur est présente dans OP1 | 1 | 9 | 13 |
| 1 |  | `fnInt` en cours : un second `fnInt` ou un `arc` lève ILLEGAL NEST (`05:6BD8h`, `02:6E94h`) | 2 | 1 | 2 |
| 2 |  |  | 9 | 2 | 2 |
| 3 |  |  | 22 | 2 | 1 |
| 4 |  |  | 1 | 1 | 1 |
| 5 |  |  | 1 | 1 | 2 |
| 6 |  |  | 1 | 1 | 2 |

## IY+8 (octet 08h)

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  | mode `dxNDer` : dérivées numériques par `nDer` au lieu de `der1` (`0A:5EB4h`, `02:7131h`) | 5 | 1 | 2 |
| 1 |  | graphe tracé depuis l'écran du solveur : style unique (`04:7A8Ah`), mis en `0C:5D31h`, remis par `07AEh` à l'ouverture d'un autre écran | 1 | 1 | 6 |
| 2 |  |  | 1 | 2 | 1 |
| 3 |  |  | 0 | 4 | 2 |
| 4 |  | la machine s'est éteinte d'elle-même, par l'extinction automatique (`018Dh`) | 0 | 1 | 2 |
| 5 |  |  | 2 | 2 | 5 |
| 6 |  | le menu `36h` ne propose pas `xStat`, `yStat`, `fStat` ([chapitre 26](26_menus.md)) | 3 | 1 | 4 |
| 7 |  |  | 7 | 1 | 1 |

## IY+9 (octet 09h) : `onflags`

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  | les touches prennent leur enregistrement de remplacement : éditeur de programmes, `Input` ([chapitre 5](05_clavier.md)) | 9 | 2 | 2 |
| 1 |  |  | 2 | 1 | 1 |
| 2 |  |  | 0 | 1 | 1 |
| 3 | `onRunning` |  | 2 | 4 | 1 |
| 4 | `onInterrupt` |  | 1 | 1 | 7 |

## IY+10 (octet 0Ah) : `fmtflags`

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 | `fmtExponent` |  | 0 | 2 | 1 |
| 1 | `fmtEng` |  | 1 | 1 | 1 |
| 2 |  |  | 5 | 0 | 0 |
| 3 |  |  | 5 | 0 | 0 |
| 4 |  |  | 5 | 0 | 0 |
| 5 |  |  | 0 | 1 | 1 |
| 6 |  |  | 2 | 2 | 1 |
| 7 |  |  | 1 | 1 | 1 |

## IY+11 (octet 0Bh)

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 5 |  |  | 1 | 1 | 1 |
| 6 |  |  | 2 | 1 | 1 |
| 7 |  |  | 1 | 0 | 0 |

## IY+12 (octet 0Ch) : `curflags`

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  |  | 5 | 7 | 6 |
| 1 |  |  | 1 | 1 | 1 |
| 2 | `curAble` |  | 2 | 3 | 5 |
| 3 | `curOn` |  | 3 | 1 | 4 |
| 4 | `curLock` |  | 1 | 22 | 33 |
| 5 |  |  | 1 | 6 | 4 |
| 6 |  | levé pendant l'exécution d'une ligne de l'écran de calcul (`0A:57DAh`) | 11 | 1 | 7 |
| 7 |  |  | 1 | 1 | 1 |

## IY+13 (octet 0Dh) : `appflags`

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  |  | 1 | 0 | 0 |
| 1 | `appTextSave` |  | 6 | 6 | 5 |
| 2 | `appAutoScroll` |  | 2 | 4 | 7 |
| 3 |  | un menu s'ouvre sur place ([chapitre 26](26_menus.md)) | 2 | 3 | 6 |
| 4 |  | l'écran refuse les menus | 2 | 3 | 1 |
| 5 |  |  | 4 | 2 | 6 |
| 6 |  |  | 2 | 2 | 3 |
| 7 |  | l'écran traite lui-même `EXIT` | 1 | 2 | 0 |

## IY+14 (octet 0Eh)

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  |  | 6 | 3 | 7 |
| 1 |  |  | 2 | 3 | 11 |
| 2 |  | résultat défilant : lignes cachées en haut | 3 | 2 | 0 |
| 3 |  | résultat défilant : lignes cachées en bas | 3 | 1 | 0 |
| 4 |  | résultat défilant : caractères cachés à gauche | 5 | 1 | 0 |
| 5 |  | résultat défilant : caractères cachés à droite | 5 | 1 | 0 |
| 6 |  |  | 8 | 5 | 4 |
| 7 |  |  | 11 | 1 | 1 |

## IY+15 (octet 0Fh)

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  | équations différentielles : pas refusé, à recommencer avec un pas plus court (`05:485Ah`, test `05:48F2h`) | 1 | 1 | 3 |
| 1 |  | équations différentielles : courbe arrêtée, plus aucun pas (`05:4BD6h`, tests `05:46D2h`, `04:79FDh`) | 5 | 1 | 2 |
| 2 |  | équations différentielles : pas déjà repris après une erreur de calcul (`05:4BC5h`) | 1 | 2 | 3 |
| 3 |  |  | 3 | 1 | 1 |
| 4 |  | réinstallation silencieuse : le programme d'une application se réinstalle sans écran d'accueil (`09:5881h`, [chapitre 40](40_programmes_et_applications.md)) | 1 | 1 | 1 |
| 5 |  |  | 1 | 0 | 2 |
| 6 |  |  | 1 | 0 | 2 |
| 7 |  |  | 2 | 1 | 0 |

## IY+16 (octet 10h)

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 3 |  | ajouter ► après le texte de l'article ([chapitre 26](26_menus.md)) | 1 | 0 | 0 |
| 4 |  | espace avant le texte de l'article ([chapitre 38](38_tampon_d_edition.md)) | 0 | 1 | 3 |
| 7 |  |  | 1 | 0 | 1 |

## IY+17 (octet 11h)

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 1 |  |  | 3 | 1 | 2 |
| 2 |  |  | 3 | 2 | 12 |
| 3 |  | ouverture d'un menu de noms : `46AEh` le range dans la pile 1 ([chapitre 26](26_menus.md)) | 1 | 2 | 1 |
| 4 |  |  | 1 | 1 | 1 |
| 5 |  |  | 2 | 3 | 3 |
| 6 |  |  | 1 | 1 | 2 |
| 7 |  | seuls les articles au bit 6 sont acceptés : saisie de nom, tracés statistiques ([chapitre 26](26_menus.md)) | 3 | 6 | 1 |

## IY+18 (octet 12h) : `indicflags`, `shiftflags`

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 | `indicRun` |  | 1 | 1 | 1 |
| 1 |  |  | 2 | 1 | 2 |
| 2 | `indicOnly` |  | 1 | 21 | 4 |
| 3 | `shift2nd` |  | 2 | 2 | 2 |
| 4 | `shiftAlpha` |  | 4 | 3 | 1 |
| 5 | `shiftLwrAlph` |  | 3 | 1 | 3 |
| 6 | `shiftALock` |  | 3 | 3 | 1 |
| 7 |  |  | 1 | 1 | 2 |

## IY+19 (octet 13h)

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  |  | 1 | 1 | 2 |
| 1 |  | une espace est due avant le jeton suivant, au retour des jetons en texte (`07:63A8h`, [chapitre 14](14_ti_basic.md)) | 2 | 1 | 2 |
| 2 |  |  | 3 | 1 | 1 |
| 3 |  |  | 1 | 1 | 1 |
| 4 |  | flèche de conversion lue : ► à écrire après le nom d'unité suivant (`07:66A9h`, [chapitre 28](28_conversions_d_unites.md)) | 1 | 1 | 3 |
| 5 |  |  | 14 | 8 | 8 |
| 6 |  | SinR : premier tour, un pivot nul est admis (`08:6BE1h`, [chapitre 33](33_statistiques.md)) | 1 | 1 | 1 |
| 7 |  |  | 4 | 2 | 4 |

## IY+20 (octet 14h)

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  |  | 2 | 0 | 1 |
| 1 |  |  | 2 | 0 | 1 |
| 3 |  |  | 4 | 9 | 14 |
| 4 |  |  | 16 | 1 | 9 |
| 5 |  |  | 1 | 1 | 1 |
| 6 |  | `Shade(` : l'écart des hachures vient de sa résolution (`04:4555h`, [chapitre 30](30_graphique.md)) | 3 | 1 | 2 |
| 7 |  |  | 1 | 1 | 1 |

## IY+21 (octet 15h)

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  | des équations ont seulement été ajoutées depuis le dernier tracé : le suivant garde l'image et ne trace que celles de type 14h (`04:71E0h`, [chapitre 30](30_graphique.md)) | 0 | 2 | 1 |
| 1 |  | retracé complet demandé (levé par `00CCh`), remis en fin de tracé (`04:73E4h`) | 2 | 13 | 1 |
| 2 |  |  | 1 | 1 | 1 |
| 3 |  |  | 1 | 1 | 4 |
| 4 |  |  | 2 | 1 | 4 |
| 5 |  |  | 1 | 3 | 4 |
| 6 |  | liaison : se présenter comme une TI-85 (octet d'appareil 85h, `09:52F0h`) | 2 | 5 | 4 |
| 7 |  |  | 1 | 1 | 1 |

## IY+22 (octet 16h)

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  |  | 2 | 1 | 1 |
| 1 |  | valeurs de la table à recalculer (testé en `0B:5958h` et `0B:598Dh`, levé par `00E0h`) | 2 | 9 | 3 |
| 2 |  |  | 1 | 1 | 1 |
| 4 |  |  | 7 | 1 | 3 |
| 5 |  |  | 0 | 1 | 3 |
| 6 |  |  | 0 | 1 | 2 |
| 7 |  |  | 0 | 1 | 1 |

## IY+23 (octet 17h)

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  |  | 1 | 1 | 1 |
| 1 |  |  | 4 | 1 | 4 |
| 2 |  |  | 2 | 1 | 3 |
| 3 |  |  | 2 | 1 | 3 |
| 4 |  |  | 2 | 1 | 3 |
| 5 |  |  | 1 | 1 | 5 |
| 6 |  |  | 3 | 1 | 2 |
| 7 |  |  | 0 | 3 | 0 |

## IY+24 (octet 18h) : `new_grf_flgs`

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  |  | 2 | 1 | 2 |
| 1 |  |  | 0 | 1 | 2 |
| 2 |  |  | 19 | 2 | 4 |
| 3 |  |  | 1 | 1 | 0 |
| 4 |  |  | 2 | 0 | 3 |
| 5 |  |  | 1 | 1 | 3 |
| 6 | `textwrite` | les textes écrits sur le graphe vont aussi dans le tampon | 1 | 1 | 1 |
| 7 |  |  | 1 | 2 | 3 |

## IY+25 (octet 19h)

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  | copié dans le bit 6 de `(IY+21)` au début d'un échange par la liaison | 5 | 1 | 3 |
| 1 |  |  | 3 | 2 | 1 |
| 2 |  |  | 3 | 2 | 1 |
| 3 |  |  | 2 | 1 | 1 |
| 4 |  |  | 2 | 0 | 2 |
| 5 |  |  | 1 | 1 | 8 |
| 7 |  |  | 1 | 1 | 3 |

## IY+26 (octet 1Ah)

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  | champ de pentes, `SlpFld` (`03:40FEh`) | 4 | 0 | 0 |
| 1 |  | champ de directions, `DirFld` (`03:40FAh`) | 4 | 0 | 0 |
| 2 |  | pas de champ, `FldOff` (`03:40DDh`) | 7 | 0 | 0 |
| 3 |  | équation évaluée pour un champ de pentes (`05:4C22h`) ; contrôle FLD-ORDER (`03:7ACEh`) | 1 | 1 | 9 |
| 4 |  | équation évaluée pour un champ de directions (`05:4D62h`) | 1 | 2 | 8 |
| 5 |  | méthode `Euler` pour les équations différentielles ; à 0, `RK` (`03:40CFh`, `03:40C1h`) | 5 | 1 | 1 |
| 6 |  | tracé d'une seule solution par `EXPLR` (`03:4EA0h`) : champ non redessiné, départ au point choisi | 11 | 2 | 2 |
| 7 |  | colonne négative après un pas vers la gauche (`04:62B3h`) : la colonne de `C56Fh` est prise avec le signe opposé (`04:40B2h`) | 2 | 1 | 2 |

## IY+27 (octet 1Bh)

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  |  | 1 | 1 | 5 |
| 1 |  |  | 3 | 1 | 3 |
| 2 |  |  | 4 | 1 | 2 |
| 3 |  | petite police limitée à la colonne de `D082h` dans l'éditeur de listes ([chapitre 32](32_affichage_du_texte.md)) | 1 | 1 | 5 |
| 4 |  |  | 1 | 1 | 1 |
| 5 |  |  | 2 | 1 | 6 |
| 6 |  |  | 2 | 1 | 4 |
| 7 |  | image du champ `FldPic` à jour (`04:72D2h`) ; remis à 0 quand le graphe est à retracer (`00:00DCh`) | 4 | 6 | 2 |

## IY+28 (octet 1Ch)

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  |  | 4 | 1 | 5 |
| 1 |  |  | 2 | 1 | 1 |
| 6 |  |  | 2 | 2 | 3 |
| 7 |  | bloc long du mode différentiel dans une base de graphe ([chapitre 27](27_variables.md)) | 8 | 2 | 1 |

## IY+29 (octet 1Dh)

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  |  | 1 | 1 | 2 |
| 2 |  |  | 0 | 1 | 1 |
| 3 |  |  | 2 | 1 | 1 |
| 4 |  | résultats statistiques à afficher après la commande (`06:6FB6h`) | 6 | 2 | 4 |
| 5 |  | `OneVar` : l'écran des résultats prend le modèle `0Ah` (`06:6FC7h`) | 2 | 2 | 2 |
| 6 |  | le bloc statistique contient des résultats à jour ([chapitre 33](33_statistiques.md)) | 8 | 1 | 2 |
| 7 |  |  | 0 | 1 | 2 |

## IY+30 (octet 1Eh)

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  | empêche l'écriture des coordonnées sous le graphe (`04:50F8h`) | 19 | 3 | 1 |
| 1 |  |  | 3 | 2 | 1 |
| 2 |  | mis quand les coordonnées ont été écrites (`04:50FDh`) et par l'opération `TEXT` (`04:505Bh`) | 2 | 11 | 15 |
| 3 |  |  | 4 | 1 | 19 |
| 4 |  |  | 1 | 1 | 2 |
| 5 |  |  | 1 | 1 | 1 |
| 6 |  |  | 3 | 1 | 1 |
| 7 |  |  | 2 | 1 | 1 |

## IY+31 (octet 1Fh)

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  |  | 1 | 1 | 1 |
| 1 |  |  | 3 | 1 | 1 |
| 2 |  |  | 0 | 0 | 10 |
| 3 |  |  | 0 | 1 | 1 |
| 4 |  |  | 1 | 0 | 0 |

## IY+35 (octet 23h)

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  |  | 1 | 0 | 0 |
| 1 |  |  | 1 | 0 | 0 |
| 2 |  |  | 1 | 0 | 1 |
| 3 |  |  | 2 | 0 | 0 |
| 4 |  |  | 1 | 0 | 0 |
| 5 |  | programme `KEY` avant l'attente d'une touche ([chapitre 17](17_extensions_et_programmes_officiels.md)) | 1 | 0 | 1 |
| 6 |  | programme `EXPR` | 1 | 0 | 1 |
| 7 |  |  | 1 | 0 | 0 |

## IY+36 (octet 24h)

| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |
|---|---|---|---|---|---|
| 0 |  | programme `PARSE` ([chapitre 17](17_extensions_et_programmes_officiels.md)) | 1 | 0 | 1 |
| 1 |  | programme `FORM` | 1 | 0 | 1 |
| 2 |  | programme `EXEC` | 1 | 0 | 1 |
| 4 |  | programme `HOME` | 8 | 0 | 1 |
| 5 |  | programme `CMDTOK` | 2 | 0 | 1 |
| 6 |  | programme `KEY` après la lecture d'une touche | 1 | 0 | 1 |
| 7 |  | programme `GRF` | 1 | 0 | 1 |

---
[Sommaire](README.md) | [Précédent](22_carte_de_la_ram.md) | [Suivant](24_contextes_erreurs_et_nombres.md)
