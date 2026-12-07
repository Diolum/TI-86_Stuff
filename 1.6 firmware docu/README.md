# TI-86 : wiki de la ROM et du matériel

Documentation tirée du désassemblage de la ROM prototype `ti86v16_flash.rom` et du relevé de la carte. Aucun essai n'a été fait sur une calculatrice en marche : chaque chapitre distingue ce qui est lu dans le code de ce qui en est déduit.

## Sommaire

1. [Vue d'ensemble](01_vue_d_ensemble.md)
2. [Mémoire et pagination](02_memoire_et_pagination.md)
3. [Les huit ports, un par un](03_les_ports.md)
4. [Démarrage et interruptions](04_demarrage_et_interruptions.md)
5. [Clavier](05_clavier.md)
6. [Alimentation, piles, arrêt et réveil](06_alimentation_et_piles.md)
7. [Écran et contraste](07_ecran_et_contraste.md)
8. [Port link : du fil au paquet](08_port_link.md)
9. [Chargeur flash du prototype](09_chargeur_flash.md)
10. [Autotest](10_autotest.md)
11. [Combinaisons de touches et programmes](11_touches_cachees_et_programmes.md)
12. [Brochage du T6A43](12_brochage_du_T6A43.md)
13. [Programmes assembleur et appels système](13_programmes_assembleur.md)
14. [TI-BASIC : comment les programmes sont rangés](14_ti_basic.md)
15. [Rôle des composants et des pistes](15_composants_et_pistes.md)
16. [Table des appels système](16_table_des_appels_systeme.md)
17. [Extensions : comment un programme ajoute des menus](17_extensions_et_programmes_officiels.md)
18. [Index des routines](18_index_des_routines.md)
19. [Points ouverts et contrôles de la carte](19_points_a_verifier.md)
20. [Carte de la mémoire](20_carte_de_la_memoire.md)
21. [Carte de la ROM](21_carte_de_la_rom.md)
22. [Carte de la RAM](22_carte_de_la_ram.md)
23. [Drapeaux système](23_drapeaux_systeme.md)
24. [Contextes d'écran, erreurs et nombres](24_contextes_erreurs_et_nombres.md)
25. [L'interpréteur et les fonctions numérotées](25_interpreteur_et_fonctions_numerotees.md)
26. [Menus](26_menus.md)
27. [Variables : types, création, recherche](27_variables.md)
28. [Conversions d'unités](28_conversions_d_unites.md)
29. [Fonctions mathématiques : constantes et tables](29_fonctions_mathematiques.md)
30. [Graphique : tampon, points, lignes, images](30_graphique.md)
31. [Le schéma électrique, bloc par bloc](31_schema_electrique.md)
32. [Affichage du texte](32_affichage_du_texte.md)
33. [Statistiques](33_statistiques.md)
34. [Calcul numérique : extremum, intégrale, solveur](34_calcul_numerique.md)
35. [Calcul sur les objets : un code par paire de types](35_calcul_selon_les_types.md)
36. [L'écran de calcul : de ENTER au résultat](36_ecran_de_calcul.md)
37. [Écrans et éditeurs : numéros, ouverture, retour, éditeurs](37_ecrans_et_editeurs.md)
38. [Le tampon d'édition : saisie, curseur et touches d'édition](38_tampon_d_edition.md)
39. [Le code que rien n'atteint : chemins indirects et code mort](39_code_non_atteint.md)
40. [Programmes : écriture, rangement, transfert et applications](40_programmes_et_applications.md)
41. [Curiosités à essayer depuis l'éditeur de programmes](41_curiosites.md)

## État du désassemblage

Les 262 144 octets de la ROM sont classés, sans reste :

| Nature | Octets | Part |
|---|---|---|
| code atteint depuis les points d'entrée | 172 874 | 65,9 % |
| code cohérent mais dont l'appelant n'est pas retrouvé | 1 675 | 0,6 % |
| tables décrites (polices, jetons, articles de menu, actions des touches, conversions d'unités) | 18 337 | 7,0 % |
| textes | 4 322 | 1,6 % |
| tables d'adresses et nombres | 2 276 | 0,9 % |
| autres données, listées mais non décrites champ par champ | 2 791 | 1,1 % |
| remplissage `FFh` | 59 869 | 22,8 % |

Portée de ce classement :

- chaque octet a une nature, chaque instruction est désassemblée, chacune des 5207 routines a sa ligne dans `routines/` ;
- les 153 entrées système, 49 cases de RAM et tous les drapeaux nommés par Texas Instruments portent leur nom officiel ;
- 1710 routines portent en plus un rôle établi par la lecture du code : celle de chaque commande du TI-BASIC et de chaque calcul de la page 02h, les routines des chapitres 24 à 40, les petites routines reconnues à leur forme, et les routines rattachées à l'écran qui seul les utilise ;
- les autres routines de calcul, de graphique et d'édition sont listées et situées, sans commentaire routine par routine.

## Fichiers joints

- `asm/page_00.asm` à `asm/page_0F.asm` : le désassemblage complet, une page de ROM par fichier. Le code porte ses étiquettes, les noms officiels et les cases de RAM touchées ; les données sont typées (textes, tables d'adresses, nombres, polices avec le dessin de chaque caractère, tables de jetons avec les noms).
- `routines/page_00.md` à `routines/page_0F.md` : l'index de toutes les routines, page par page. La page 0Eh, entièrement vide, n'a pas de fichier.
- `asm/outils/` : les programmes Python qui produisent ces fichiers, avec leur mode d'emploi.
- `asm/fulldis.py` : un désassembleur linéaire, qui lit la ROM d'un bout à l'autre sans séparer le code des données. Les listings de `asm/` viennent des outils de `asm/outils/`.
- `schema/` : le schéma électrique complet, en PDF et en image, et une image par bloc (chapitre 31).
- `images/` : les planches du chapitre 19 et les captures d'écran de la calculatrice (chapitres 3, 5 à 11, 13, 24, 26 à 28, 30, 32, 34, 36, 37 et 41).

## Points non traités

- Une partie des calculs n'est décrite qu'à grands traits : les boucles de pseudo-division et de rotation des fonctions transcendantes (chapitre 29). Les calculs de la page 02h que l'évaluateur d'expressions appelle ne sont pas décrits un par un.
- Les 1 675 octets de code non atteint n'ont pas d'appelant connu : vieil éditeur des listes statistiques, routines complètes sans appel, entrées voisines inutilisées, branches de tests que rien ne rejoint ([chapitre 39](39_code_non_atteint.md)).
- Le sens de nombreuses cases de RAM sans nom officiel n'est pas établi : seules leurs lectures et leurs écritures sont recensées.
- Le rôle de chaque bit du port 4 n'est pas établi, ni celui de la broche 61, qui ne va qu'à un emplacement vide sur cette carte.
- La référence des détecteurs de tension U1 et U4 (marquage C0 EE) n'est pas retrouvée.
- Le rôle de la broche 53 (remise à zéro) et celui du second oscillateur des broches 13 et 14 ne sont pas confirmés par une mesure sous tension.

