"""Listes de réglages des écrans MODE, FORMT, réglage de la table et tracés statistiques (page 01h).
Chaque réglage occupe 17 octets : voisins (droite, gauche, haut, bas), ligne, colonne, options, libellé (mot),
case réglée (mot), 4 octets de code exécutés par 01:69CFh (JP (HL) sur IX+11), valeur, masque."""
ROM = open('ti86v16_flash.rom', 'rb').read()
LISTES = [(0x6B54, 33, "écran MODE"), (0x6D85, 14, "écran FORMT, première page"), (0x6E73, 5, "écran FORMT, seconde page (équations différentielles)"),
          (0x6EC8, 13, "écran FORMT du mode des équations différentielles"), (0x6FA5, 2, "réglage de la table, Indpnt"),
          (0x6FC7, 2, "tracé statistique 1"), (0x6FE9, 2, "tracé statistique 2"), (0x700B, 2, "tracé statistique 3")]
def _w(a): o = 0x4000 * 1 + (a - 0x4000); return ROM[o] | ROM[o + 1] << 8
def _texte(a):
    o = 0x4000 * 1 + (a - 0x4000); t = ROM[o:o + 20].split(b'\0')[0]
    return t.decode('latin-1')
def reglages():
    for s, n, ecran in LISTES:
        for i in range(n):
            a = s + 17 * i
            yield a, i, ecran, _texte(_w(a + 7))
def seeds():
    return [(1, a + 11) for a, i, e, t in reglages()]
def known():
    out = []
    for a, i, e, t in reglages():
        out.append((1, a, a + 10, 'bytes', "Réglage %d de la liste « %s », libellé « %s » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée" % (i, e, t), 0))
        out.append((1, a + 15, a + 16, 'bytes', "valeur et masque du réglage « %s »" % t, 0))
    return out
