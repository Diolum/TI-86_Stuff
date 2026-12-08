"""Niveaux dessines en caracteres : une case = 32 unites, une lettre = un secteur, '#' ou ' ' = plein.

La premiere ligne du dessin est le nord. Les coordonnees des choses et du depart sont en cases (2.5 = milieu de la
troisieme case), a partir du coin sud-ouest. Les contours des secteurs sont deduits du dessin, avec un sommet
partout ou le voisin change, pour que deux secteurs voisins partagent exactement les memes aretes."""
CASE = 32


def contours(lignes):
    """lettre -> (contour, trous) en unites, contour dans le sens trigonometrique, trous dans l'autre sens."""
    H = len(lignes); W = max(len(l) for l in lignes)
    g = [[' '] * W for _ in range(H)]
    for r, l in enumerate(lignes):
        for i, ch in enumerate(l):
            g[H - 1 - r][i] = ' ' if ch in '#. ' else ch
    def cel(i, j): return g[j][i] if 0 <= i < W and 0 <= j < H else ' '
    lettres = sorted({ch for row in g for ch in row if ch != ' '})
    res = {}
    for L in lettres:
        ar = {}                                             # depart -> liste (arrivee, voisin)
        for j in range(H):
            for i in range(W):
                if g[j][i] != L: continue
                for (a, b, vi, vj) in (((i, j), (i + 1, j), i, j - 1), ((i + 1, j), (i + 1, j + 1), i + 1, j),
                                       ((i + 1, j + 1), (i, j + 1), i, j + 1), ((i, j + 1), (i, j), i - 1, j)):
                    v = cel(vi, vj)
                    if v != L: ar.setdefault(a, []).append((b, v))
        boucles = []
        while ar:
            dep = min(ar); a = dep; pts = []; dprec = None
            while True:
                sorties = ar[a]
                if len(sorties) > 1 and dprec is not None:      # coin pince : on tourne a gauche
                    def angle(s):
                        d = (s[0][0] - a[0], s[0][1] - a[1])
                        return (dprec[0] * d[1] - dprec[1] * d[0], dprec[0] * d[0] + dprec[1] * d[1])
                    sorties.sort(key=angle, reverse=True)
                b, v = sorties.pop(0)
                if not sorties: del ar[a]
                pts.append((a, b, v)); dprec = (b[0] - a[0], b[1] - a[1]); a = b
                if a == dep: break
            # aretes alignees de meme voisin : une seule
            poly = []
            n = len(pts)
            for k in range(n):
                a, b, v = pts[k]; pa, pb, pv = pts[k - 1]
                meme = (pb[0] - pa[0], pb[1] - pa[1]) == (b[0] - a[0], b[1] - a[1]) and pv == v
                if not meme: poly.append((a[0] * CASE, a[1] * CASE))
            aire = sum(poly[k - 1][0] * poly[k][1] - poly[k][0] * poly[k - 1][1] for k in range(len(poly)))
            boucles.append((aire, poly))
        ext = [p for a, p in boucles if a > 0]; trous = [p for a, p in boucles if a < 0]
        assert len(ext) == 1, ("secteur en plusieurs morceaux", L, len(ext))
        res[L] = (ext[0], trous)
    return res, W, H


def niveau(nom, carte, secteurs, portes, depart, choses, stype=None, suivant=None, secret=None):
    """secteurs : lettre -> (sol, plafond) ; portes : lettre -> (hauteur ouverte, genre) ; stype : lettre -> bits ;
    depart : (colonne, ligne, angle) ; choses : genre -> "colonne,ligne colonne,ligne" (cases comptees depuis le coin
    nord-ouest, la chose est au milieu de sa case). L'ordre des secteurs est celui du dictionnaire secteurs."""
    L = len(carte[0])
    assert all(len(l) == L for l in carte), (nom, [len(l) for l in carte])
    c, W, H = contours(carte)
    assert set(c) == set(secteurs), (nom, sorted(set(c) ^ set(secteurs)))
    ordre = list(secteurs)
    sect = [(l, secteurs[l][0], secteurs[l][1], c[l][0], c[l][1]) for l in ordre]
    def pos(col, lig): return (int(col * CASE) + CASE // 2, int((H - 1 - lig) * CASE) + CASE // 2)
    ch = []
    for g in sorted(choses):
        for p in choses[g].split():
            col, lig = map(int, p.split(","))
            assert carte[lig][col] not in "#. ", (nom, g, col, lig)
            ch.append((g,) + pos(col, lig))
    return dict(nom=nom, secteurs=sect, portes=[(ordre.index(l), h, g) for l, (h, g) in portes.items()], choses=ch,
                depart=pos(depart[0], depart[1]) + (depart[2],), stype={ordre.index(l): b for l, b in (stype or {}).items()},
                suivant=suivant, secret=secret)
