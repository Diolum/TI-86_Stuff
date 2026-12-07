# 10. Autotest

[Sommaire](README.md) | [Précédent](09_chargeur_flash.md) | [Suivant](11_touches_cachees_et_programmes.md)

Attention : l'autotest efface toute la mémoire. Il écrit dans toute la RAM et se termine par la remise à zéro complète de la machine.

Entrée : même routine de touches que le flash (`6A66h`, écrans à liste d'options comme MODE). Caractère `53h` (S) avec l'écran courant `C1B4h` égal à `21h` : saut en `2440h`, qui affiche « Enter self test?     1.6 ». ENTER (touche 06) lance le test, toute autre touche en sort.

Le test se déroule en trois temps.

### 1. Boucle mémoire, sans fin tant qu'aucune touche n'est appuyée (`246Eh`)

- Le numéro de la passe (`C555h`) est affiché, puis augmenté.
- ROM : pour chacune des 16 pages, la page est mise en `4000h` par le port 5 et tous ses octets sont additionnés. Le total des 16 pages doit être nul ; c'est le rôle du dernier octet de la ROM (`3FFFFh`), qui a d'ailleurs changé entre la 1.6 et ce prototype. Sinon : « ROM FAIL ».
- RAM (page 8, `7D62h`) : les 8 pages de RAM sont remplies d'un compteur qui avance d'un à chaque octet, puis relues. La page 0 est testée de `C58Dh` à `FBFFh` (au-dessus de la pile du test, en dessous de l'écran), les pages 1 à 7 de `8000h` à `BFFFh` par le port 6 (`40h` + numéro de page). Une différence donne « RAM FAIL ».
- Si aucune touche n'a été appuyée, nouvelle passe. Sinon, suite.

### 2. Écran et contraste (page 8, `7DDEh`)

Chaque étape attend une touche :

1. écran tout noir (`FFh` partout) ;
2. écran tout blanc ;
3. damier fin (`55h` et `AAh` une ligne sur deux) ;
4. bandes (lignes à `00h` et `FFh` alternées) ;
5. balayage du contraste de `1Fh` vers 0, puis retour à la valeur d'origine.

### 3. Clavier (page 8, `7E38h`)

Une table de 49 couples en `7EA4h` donne, dans l'ordre, la touche attendue et ce qu'il faut afficher. Le test attend chaque touche l'une après l'autre : c'est le contrôle des 49 touches de la matrice (ON est à part). À la fin il affiche « OK », attend une touche, puis saute en `0D33h` : effacement de `C000h` à `FFFFh` et redémarrage à neuf.

Pendant tout le test, la touche ON mène aussi à `0D33h`.

Messages utilisés : « ROM » (`26A4h`), « RAM » (`268Fh`), « FAIL » (`25C5h`), « OK » (`264Dh`).

---
[Sommaire](README.md) | [Précédent](09_chargeur_flash.md) | [Suivant](11_touches_cachees_et_programmes.md)
