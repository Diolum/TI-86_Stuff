"""Le niveau courant (voir niveaux.py : cartes originales) et la construction de son arbre BSP.

Unites : celles de DOOM (oeil a 41 au-dessus du sol, marche franchissable de 24, rayon du joueur 16).
Chaque secteur est un polygone donne dans le sens trigonometrique, avec ses trous (piliers) dans l'autre sens.
Un segment garde son secteur a droite, comme le cote avant d'une ligne de DOOM."""
from math import gcd

SECTEURS, PORTES, CHOSES, DEPART, STYPE, NIVEAU = [], [], [], (0, 0, 0), {}, 0
ASPECT = {0: 0, 1: 1, 2: 2, 3: 1, 4: 1}       # genre de porte -> dessin : 0 porte, 1 porte a cle (traits serres), 2 secret


def charger(n):
    """Rend courant le niveau n de niveaux.py (les autres modules lisent carte.SECTEURS, carte.PORTES...)."""
    global SECTEURS, PORTES, CHOSES, DEPART, STYPE, NIVEAU
    import niveaux
    d = niveaux.NIVEAUX[n]
    SECTEURS, PORTES, CHOSES, DEPART, STYPE, NIVEAU = d["secteurs"], d["portes"], d["choses"], d["depart"], d.get("stype", {}), n
    return d


def segments():
    """Segments orientes, secteur avant a droite ; une arete commune a deux secteurs donne deux segments."""
    aretes = {}
    for s, (nom, sol, pl, cont, trous) in enumerate(SECTEURS):
        for poly in [cont] + trous:
            for i in range(len(poly)):
                a, b = poly[i], poly[(i + 1) % len(poly)]
                assert (a, b) not in aretes, (nom, a, b)
                aretes[(a, b)] = s
    segs = []
    for (a, b), s in aretes.items():
        arr = aretes.get((b, a))
        segs.append(dict(v1=b, v2=a, front=s, back=arr, r1=True, r2=True))
    return segs


def cote(part, p):
    """Produit vectoriel : > 0 a gauche de la direction de la partition, < 0 a droite."""
    x, y, dx, dy = part
    return dx * (p[1] - y) - dy * (p[0] - x)


def ligne(seg):
    (x1, y1), (x2, y2) = seg["v1"], seg["v2"]
    dx, dy = x2 - x1, y2 - y1
    g = gcd(abs(dx), abs(dy))
    return (x1, y1, dx // g, dy // g)


def convexe(segs):
    """Une feuille : chaque segment a tous les autres devant lui (a sa droite), aucun segment de sens oppose sur sa ligne."""
    for s in segs:
        p = ligne(s)
        for t in segs:
            c1, c2 = cote(p, t["v1"]), cote(p, t["v2"])
            if c1 > 0 or c2 > 0:
                return False
            if c1 == 0 and c2 == 0 and (t["v2"][0] - t["v1"][0]) * p[2] + (t["v2"][1] - t["v1"][1]) * p[3] < 0:
                return False
    return True


def couper(part, s):
    c1, c2 = cote(part, s["v1"]), cote(part, s["v2"])
    if c1 <= 0 and c2 <= 0:
        if c1 == 0 and c2 == 0:      # sur la ligne : avant si meme sens
            x, y, dx, dy = part
            ex, ey = s["v2"][0] - s["v1"][0], s["v2"][1] - s["v1"][1]
            return ([s], []) if ex * dx + ey * dy > 0 else ([], [s])
        return [s], []
    if c1 >= 0 and c2 >= 0:
        return [], [s]
    t = c1 / (c1 - c2)
    (x1, y1), (x2, y2) = s["v1"], s["v2"]
    xi, yi = x1 + (x2 - x1) * t, y1 + (y2 - y1) * t
    assert abs(xi - round(xi)) < 1e-6 and abs(yi - round(yi)) < 1e-6, "coupure hors grille"
    m = (int(round(xi)), int(round(yi)))
    a = dict(s, v2=m, r2=False)
    b = dict(s, v1=m, r1=False)
    return ([a], [b]) if c1 < 0 else ([b], [a])


NOEUDS, FEUILLES, SEGS = [], [], []


def construire(segs):
    if convexe(segs):
        f = len(FEUILLES)
        assert len({s["front"] for s in segs}) == 1, "feuille a plusieurs secteurs"
        FEUILLES.append((len(SEGS), len(segs), segs[0]["front"]))
        SEGS.extend(segs)
        return 0x8000 | f
    meilleur = None
    for s in segs:
        p = ligne(s)
        av, ar, coup = 0, 0, 0
        for t in segs:
            a, b = couper(p, t)
            if a and b: coup += 1
            av += len(a); ar += len(b)
        if av == 0 or ar == 0: continue
        cout = coup * 4 + abs(av - ar)
        if meilleur is None or cout < meilleur[0]:
            meilleur = (cout, p)
    p = meilleur[1]
    av, ar = [], []
    for t in segs:
        a, b = couper(p, t); av += a; ar += b
    n = len(NOEUDS); NOEUDS.append(None)
    NOEUDS[n] = (p, construire(av), construire(ar))
    return n


def tout():
    NOEUDS.clear(); FEUILLES.clear(); SEGS.clear()
    racine = construire(segments())
    sommets = sorted({s["v1"] for s in SEGS} | {s["v2"] for s in SEGS})
    portes = {s: ASPECT[g] for s, h, g in PORTES}
    for s in SEGS:                 # face d'une porte vue de la piece : dessin de la porte (0, 1 a cle, 2 secret)
        s["porte"] = portes.get(s["back"]) if s["back"] is not None else None
    return racine, sommets


def barres(porte, plancher, haut):
    """Hauteurs des traits horizontaux d'une porte (ils montent avec elle) : tous les 48 (porte), 24 (porte a cle)."""
    if porte not in (0, 1): return []
    pas = 48 if porte == 0 else 24
    return [plancher + k * pas for k in range(1, 9) if plancher + k * pas < haut]


def dans_polygone(p, poly):
    x, y = p; c = False
    for i in range(len(poly)):
        (x1, y1), (x2, y2) = poly[i], poly[(i + 1) % len(poly)]
        if (y1 > y) != (y2 > y) and x < x1 + (y - y1) * (x2 - x1) / (y2 - y1):
            c = not c
    return c


def secteur_de(p):
    for s, (nom, sol, pl, cont, trous) in enumerate(SECTEURS):
        if dans_polygone(p, cont) and not any(dans_polygone(p, t) for t in trous):
            return s
    return None


def _essai():
    r, som = tout()
    print("noeuds", len(NOEUDS), "feuilles", len(FEUILLES), "segments", len(SEGS), "sommets", len(som), "racine", hex(r))


charger(0)
if __name__ == "__main__": _essai()
