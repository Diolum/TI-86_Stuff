; =====================================================================================================
; Programme : debut de l'image du noyau en page 0 de la RAM (C700h a DFFFh au plus). L'amorce l'y decompresse apres avoir
; sauve la page 0 du systeme (C000h a FBFFh), qu'elle rend a la sortie.
; Memoire pendant la demo : C000h variables, C300h travail commun, C700h table du mode 2 et parametres,
; C8C8h noyau, E000h cases (2 x 2 points), EE00h pile, F000h et F800h les deux paires d'ecrans ; 4000h page A
; (la partie), 8000h page B (ses grandes tables). A, B et la sauvegarde sont pris dans la memoire libre du systeme.
; =====================================================================================================
        org 0C700h
IM2TAB: ds 257,0C8h             ; vecteurs du mode 2 : toute interruption saute en C8C8h
PRM:                            ; parametres ecrits par l'amorce (hors de VARS, que DEMO remet a zero)
pPAGEA: db 0                    ; port 5 de la partie : 40h + page de RAM vue en 4000h
vPAGEB: db 0                    ; port 6 de la partie : 40h + page de RAM vue en 8000h
pDATA:  ds 3                    ; adresse absolue du contenu de la variable de donnees
pSAVE:  ds 3                    ; adresse absolue de la sauvegarde de C000h a FBFFh
pBOOT:  dw 0                    ; fin de l'amorce : remet les ports et rend la main au systeme
vQUIT:  db 0                    ; ON : retour au systeme
vSRCW:  db 0                    ; decompression : octet haut de la fenetre de lecture (40h ou 80h)
vSRCPT: db 0                    ; port de cette fenetre (5 ou 6)
vSRCP:  db 0                    ; page lue en ce moment (40h + page)
vLZC:   dw 0                    ; octets restant a produire
vLZO:   dw 0                    ; distance d'une copie, ou valeur de passage
PRMEND:
        org 0C8C8h
        jp INT
