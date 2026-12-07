# 11. Combinaisons de touches et programmes

[Sommaire](README.md) | [Précédent](10_autotest.md) | [Suivant](12_brochage_du_T6A43.md)

## Combinaisons de touches

| Séquence | Effet | Sûreté |
|---|---|---|
| [2nd] [MODE] (2nd puis MORE), [ALPHA] [6] (S), [EXIT] | affiche « Enter self test? » et le numéro de version de la ROM, puis sort sans rien changer : toute autre touche que ENTER quitte l'invite | code lu, voir le [chapitre 41](41_curiosites.md) |
| [2nd] [MODE], [ALPHA] [6] (S), [ENTER] | autotest, qui efface toute la mémoire | code lu : la lettre S n'est acceptée que sur l'écran MODE, dont le numéro de contexte est `21h` ; « Enter self test? » et « 1.6 » s'affichent avant le départ |
| [2nd] [MODE], [ALPHA] [LN] (F) | chargeur flash, prototype seulement | code lu : la lettre F est acceptée sur tous les écrans de réglages qui passent par `01:6A66h`, sauf les contextes `25h` et `62h` ; « Waiting » s'affiche, et une mise à jour efface la RAM au rallumage ([chapitre 9](09_chargeur_flash.md)) |

Les textes de la ROM ne montrent aucun autre menu caché, et la routine qui reconnaît ces deux séquences n'en traite pas d'autre. Ce que les touches n'atteignent pas se lance par un petit programme tapé sur la calculatrice : le message caché « Willy DO BE DO BE DO », l'écran qui montre la mémoire vive, toute la police, le texte en vidéo inverse ([chapitre 41](41_curiosites.md)).

![Invite de l'autotest](images/41_version.png)

*L'invite de l'autotest avec le numéro de version. EXIT en sort sans rien changer.*

## Programmes assembleur

Voir le chapitre [Programmes assembleur et appels système](13_programmes_assembleur.md), le chapitre [Extensions](17_extensions_et_programmes_officiels.md) et, pour des programmes à taper directement sur la calculatrice, le chapitre [Curiosités à essayer depuis l'éditeur de programmes](41_curiosites.md).

---
[Sommaire](README.md) | [Précédent](10_autotest.md) | [Suivant](12_brochage_du_T6A43.md)
