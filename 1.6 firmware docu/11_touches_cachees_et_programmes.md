# 11. Combinaisons de touches et programmes

[Sommaire](README.md) | [Précédent](10_autotest.md) | [Suivant](12_brochage_du_T6A43.md)

## Combinaisons de touches

| Séquence | Effet | Sûreté |
|---|---|---|
| [2nd] [MODE], [ALPHA] [6] (S), [ENTER] | autotest, qui efface toute la mémoire | code lu : la lettre S n'est acceptée que sur l'écran MODE, dont le numéro de contexte est `21h` ; « Enter self test? » et « 1.6 » s'affichent avant le départ |
| [2nd] [MODE], [ALPHA] [LN] (F) | chargeur flash, prototype seulement | code lu : la lettre F est acceptée sur tous les écrans de réglages qui passent par `01:6A66h`, sauf les contextes `25h` et `62h` ; « Waiting » s'affiche, et une mise à jour efface la RAM au rallumage ([chapitre 9](09_chargeur_flash.md)) |

Les textes de la ROM ne montrent aucun autre menu caché, et la routine qui reconnaît ces deux séquences n'en traite pas d'autre.

## Programmes assembleur

Voir le chapitre [Programmes assembleur et appels système](13_programmes_assembleur.md) et le chapitre [Extensions](17_extensions_et_programmes_officiels.md).

---
[Sommaire](README.md) | [Précédent](10_autotest.md) | [Suivant](12_brochage_du_T6A43.md)
