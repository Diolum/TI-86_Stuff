; lib/clavier.asm : lecture directe du clavier, plusieurs touches a la fois
;
;       include "clavier.asm"
;
; Le clavier est une grille : 7 groupes en ecriture, 8 lignes en lecture (table dans docs/reference-touches.md).
; Tant que le programme lit le clavier lui-meme, il peut demander au systeme de ne plus le faire :
;       set indicOnly,(iy+indicflags)   ; au debut
;       res indicOnly,(iy+indicflags)   ; avant _getkey, _getky et avant de quitter

; cla_groupe : A = masque du groupe (KG_0 a KG_6) -> A = touches du groupe, bit a 1 = touche appuyee.
; Garde BC, DE, HL.
cla_groupe:
        out (P_CLAVIER),a
        nop                     ; le temps que les lignes s'etablissent
        nop
        in a,(P_CLAVIER)
        cpl
        push af
        ld a,0FFh
        out (P_CLAVIER),a       ; repos : aucun groupe choisi
        pop af
        ret

; cla_relache : attend que plus aucune touche ne soit appuyee. Garde BC, DE, HL.
cla_relache:
        xor a                   ; tous les groupes a la fois
        call cla_groupe
        or a
        jr nz,cla_relache
        ret

; cla_on : Z si la touche ON est appuyee. Garde tout sauf A.
cla_on:
        in a,(P_ON)
        bit 3,a
        ret
