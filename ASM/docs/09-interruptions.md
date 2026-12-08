# 9. Interruptions

[Sommaire](../README.md) | [Précédent : nombres flottants](08-nombres.md) | [Suivant : ports](10-ports.md)

Environ 200 fois par seconde, une horloge interrompt le processeur. Il laisse ce qu'il faisait, exécute une routine du système, puis reprend. Un programme peut vivre sans le savoir. Il a pourtant intérêt à connaître ce mécanisme dès qu'il mesure le temps, lit le clavier lui-même ou cherche la vitesse.

## Ce que fait le système à chaque interruption

Toute interruption mène à l'adresse `0038h`, dans la ROM. La routine du système :

1. passe sur le second jeu de registres (`ex af,af'` et `exx`), ce qui lui évite de sauvegarder ceux du programme ;
2. appelle la routine de l'utilisateur, s'il y en a une d'installée (voir plus bas) ;
3. regarde d'où vient l'interruption : l'horloge ou la touche ON ;
4. pour l'horloge : fait tourner l'indicateur d'activité, lit le clavier, fait clignoter le curseur, tient ses compteurs ;
5. revient au premier jeu de registres et rend la main.

La routine ne distingue que ces deux sources.

## La fréquence de l'horloge

Le chiffre habituel est de 200 interruptions par seconde. Une mesure publiée sur de vraies TI-85 et TI-86 donne environ 175, et plusieurs programmeurs de l'époque notent que la cadence baisse avec la tension des piles. Un programme ne peut donc pas compter sur une durée exacte : une attente de 100 interruptions dure à peu près une demi-seconde.

## Attendre : `halt`

`halt` arrête le processeur jusqu'à la prochaine interruption. C'est la façon la plus simple de mesurer le temps, et la plus économe : un processeur arrêté consomme moins qu'une boucle qui tourne à vide.

```
; attend A interruptions (lib/outils.asm)
out_attend:
        halt
        dec a
        jr nz,out_attend
        ret
```

Dans une animation, un `halt` par image cale la vitesse sur l'horloge plutôt que sur la longueur du code.

**`halt` avec les interruptions coupées bloque la calculatrice.** Plus rien ne peut réveiller le processeur ; il ne reste qu'à retirer une pile.

## Couper et rétablir : `di` et `ei`

`di` interdit les interruptions, `ei` les permet à nouveau. Un programme les coupe dans trois cas :

- pour un passage qui ne doit pas être interrompu, comme la lecture du clavier par le port 1 ([chapitre 5](05-clavier.md)) ;
- pour se servir du second jeu de registres ;
- pour gagner du temps : la routine du système prend sa part du processeur 200 fois par seconde.

Tant qu'elles sont coupées :

- l'indicateur d'activité ne tourne plus et le système ne lit plus le clavier ;
- `halt` ne doit pas être exécuté ;
- `_getkey` et `_getky` rétablissent les interruptions d'eux-mêmes : après l'un de ces appels, il faut refaire `di` si le programme y tient.

**Les interruptions doivent être permises quand le programme rend la main.** Un `ei` juste avant le `ret` final ne coûte rien.

## Le second jeu de registres

`ex af,af'` et `exx` donnent accès à sept registres de plus, précieux dans une routine gourmande. Mais la routine d'interruption du système s'en sert sans rien sauvegarder : si une interruption survient pendant que le programme travaille dessus, leur contenu est perdu.

La règle est simple : `di` avant de toucher au second jeu, et aussi longtemps que son contenu compte.

## Faire tourner sa propre routine sous interruption

Le système prévoit une place pour une routine de l'utilisateur, appelée à chaque interruption, y compris quand le programme qui l'a installée est terminé. L'exemple [`horloge.asm`](../examples/horloge.asm) fait clignoter un carré dans un coin de l'écran pendant que la calculatrice sert normalement.

![horloge](img/horloge.png)

### L'installation

1. Copier la routine à l'adresse `_alt_interrupt_exec`. La place est de 200 octets.
2. Calculer la somme de contrôle : l'addition, sur 8 bits, des octets de la zone aux positions 0, 39, 79, 119, 159 et 199. La ranger dans `_alt_int_chksum`.
3. Lever le drapeau `alt_int`.

```
        ld hl,routine
        ld de,_alt_interrupt_exec
        ld bc,fin_routine-routine
        ldir

        ld a,(_alt_interrupt_exec)
        ld hl,_alt_interrupt_exec+39
        add a,(hl)
        ld hl,_alt_interrupt_exec+79
        add a,(hl)
        ld hl,_alt_interrupt_exec+119
        add a,(hl)
        ld hl,_alt_interrupt_exec+159
        add a,(hl)
        ld hl,_alt_interrupt_exec+199
        add a,(hl)
        ld (_alt_int_chksum),a

        set alt_int,(iy+exceptionflg)
```

À chaque interruption, le système refait la somme. Si elle ne correspond plus, il baisse le drapeau et n'appelle pas la routine : c'est une protection contre une zone abîmée.

Pour retirer la routine : `res alt_int,(iy+exceptionflg)`.

### Les règles que la routine doit suivre

- **Elle ne tourne pas à l'adresse où elle a été assemblée.** Elle est écrite dans le programme, puis recopiée ailleurs. Les sauts relatifs (`jr`, `djnz`) restent justes ; toute adresse interne doit être calculée depuis `_alt_interrupt_exec` :

```
routine:
        ld hl,_alt_interrupt_exec+(compte-routine)
        inc (hl)
        ...
        ret
compte: db 0
fin_routine:
```

- **Elle est appelée sur le second jeu de registres** : A, BC, DE et HL sont libres. IX et IY doivent ressortir intacts.
- **Elle finit par `ret`**, pas par `reti` ni `ei` : c'est le système qui termine l'interruption.
- **Elle doit être courte.** Elle passe 200 fois par seconde ; tout le temps qu'elle prend est retiré au reste.
- **Elle ne doit rien appeler qui dépende de l'état du moment** : écrire du texte ou toucher aux variables depuis une interruption dérange le programme interrompu. Écrire quelques octets à l'écran ou tenir un compteur ne pose pas de problème.
- **Elle reste en place après le programme.** Elle ne peut donc compter que sur ce qui se trouve dans ses 200 octets : le reste du programme aura disparu au prochain `Asm(`.

La routine survit à l'extinction de la calculatrice : au rallumage, elle tourne toujours.

### Une horloge pour un jeu

La même technique donne un compteur de temps à un programme : la routine incrémente un octet, le programme le lit. Le programme doit alors retirer la routine avant de rendre la main, sinon elle continue de tourner pour rien.

## Ce qui a été essayé

L'installation, le clignotement, le maintien après extinction et rallumage, le retrait par un second lancement et le comportement de `_getkey` et `_getky` après `di` ont été essayés. La fréquence de l'horloge n'a pas été mesurée ici : les chiffres viennent des sources citées dans le [sommaire](../README.md).

## Pour aller plus loin

La documentation de la ROM, dans ce dépôt, décrit le code du système sur ce sujet : [démarrage et interruptions](../../1.6%20firmware%20docu/04_demarrage_et_interruptions.md).

---
[Sommaire](../README.md) | [Précédent : nombres flottants](08-nombres.md) | [Suivant : ports](10-ports.md)
