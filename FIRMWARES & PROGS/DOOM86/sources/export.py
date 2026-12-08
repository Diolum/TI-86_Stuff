"""Donnees du jeu : la variable DOOM86D (sinus, demo, figures, logo, table des ennemis, assemblee en 4000h) et la
variable DOOM86N (les tables de chaque niveau : carte, BSP, grille, choses, portes, zones)."""
import carte, physique, ref, figures

GW = 64                      # largeur de ligne de la grille (58 cases utiles, le reste bloque)


def octets(nom, data, par=16):
    out = [nom + ":"]
    for i in range(0, len(data), par):
        out.append("        db " + ",".join("%03Xh" % (v & 255) for v in data[i:i + par]))
    if not data: out.append("        ; vide")
    return "\n".join(out)


def mots(v): return [v & 255, (v >> 8) & 255]


def grille4(g):
    """Deux cases par octet (case paire dans le quartet haut) ; 0Fh = hors de la carte."""
    n = [0x0F if v == 0xFF else v for v in g]
    assert max(n) <= 0x0F and all(v != 0x0F for v in g if v != 0xFF) and len(n) % 2 == 0
    return [(n[i] << 4) | n[i + 1] for i in range(0, len(n), 2)]


def zones():
    """Zone de chaque secteur : les secteurs ordinaires relies entre eux (8 zones au plus) ; les deux zones de chaque porte."""
    portes = {p[0] for p in carte.PORTES}
    n = len(carte.SECTEURS)
    par = list(range(n))
    def f(a):
        while par[a] != a: a = par[a]
        return a
    voisins = {p: set() for p in portes}
    for s in carte.SEGS:
        a, b = s["front"], s["back"]
        if b is None: continue
        if a in portes and b not in portes: voisins[a].add(b)
        elif b in portes and a not in portes: voisins[b].add(a)
        elif a not in portes and b not in portes: par[f(a)] = f(b)
    ids = {}
    z = [0 if s in portes else ids.setdefault(f(s), len(ids)) for s in range(n)]
    assert len(ids) <= 8, len(ids)
    dz = []
    for s, h, g in carte.PORTES:                    # une porte compte dans la zone de sa premiere piece
        v = sorted({z[x] for x in voisins[s]})
        assert len(v) == 2, (s, v)
        z[s] = v[0]
        dz += [v[0], v[0], v[1]]
    return z, dz


NIV = 0x8000                 # le niveau charge, au debut de la page A
ENTETE = [("RACINE", 0), ("NCHOSES", 1), ("NPORTES", 2), ("NMON", 3), ("NOBJ", 4), ("NSECR", 5), ("DEPX", 6), ("DEPY", 8),
          ("DEPA", 10), ("NK", 11), ("NSUIV", 12), ("NSUIVS", 13), ("NSEG", 14), ("NNUM", 15), ("NNOM", 16)]
CASES = [("SECTEURS", 0x20, 64), ("STYPE", 0x60, 16), ("PORTES", 0x70, 64), ("ZONES", 0xB0, 16), ("DZONES", 0xC0, 24),
         ("SOMK", 0x100, 256), ("SOMMETS", 0x200, 512), ("CHOSES", 0x400, 256), ("FEUILLES", 0x500, 512),
         ("NOEUDS", 0x700, 768), ("SEGMENTS", 0xA00, 1280), ("GRILLE", 0xF00, 2048)]
NIVFIN = 0x1700
MAXCHOSES = 40               # choses d'un niveau (la table du jeu en garde 48 : objets laisses par les ennemis)
NON_OBJETS = (14, 17, 43, 44, 45)


def equates():
    """Adresses des tables du niveau charge, pour l'assembleur."""
    out = ["; cases du niveau charge (page A), generees par export.py", "NIV     equ 0%04Xh" % NIV]
    for nom, off in ENTETE: out.append("%-8s equ NIV+%d" % (nom, off))
    for nom, off, t in CASES: out.append("%-8s equ NIV+0%04Xh" % (nom, off))
    out += ["NIVFIN  equ NIV+0%04Xh" % NIVFIN, "GW      equ %d" % GW, "GH      equ 64"]
    return "\n".join(out) + "\n"


def tables(n):
    """Tables du niveau n (qui devient le niveau courant) : nom -> octets."""
    import niveaux
    d = carte.charger(n); physique.recharger()
    racine, sommets = carte.tout()
    idx = {v: i for i, v in enumerate(sommets)}
    assert len(sommets) <= 128 and len(carte.SEGS) < 256 and len(carte.NOEUDS) < 128 and len(carte.FEUILLES) <= 128, \
        (n, len(sommets), len(carte.SEGS), len(carte.NOEUDS), len(carte.FEUILLES))
    assert len(carte.SECTEURS) <= 15 and 1 <= len(carte.PORTES) <= 8 and 1 <= len(carte.CHOSES) <= MAXCHOSES, n
    v = []; vk = []
    for x, y in sommets:
        assert 0 <= x <= 1024 and 0 <= y <= 1024 and x % 16 == 0 and y % 16 == 0, "sommet hors de la grille de 16"
        v += mots(x) + mots(y)
        vk += [x // 16, y // 16]
    sec = []
    for s in carte.SECTEURS: sec += mots(s[1]) + mots(s[2])
    sg = []
    for s in carte.SEGS:
        ddx, ddy = s["v2"][0] - s["v1"][0], s["v2"][1] - s["v1"][1]
        assert ddx == 0 or ddy == 0 or abs(ddx) == abs(ddy), "mur ni droit ni a 45 degres"
        sdx, sdy = (ddx > 0) - (ddx < 0), (ddy > 0) - (ddy < 0)
        sg += [idx[s["v1"]], idx[s["v2"]], s["front"], 0xFF if s["back"] is None else s["back"],
               (1 if s["r1"] else 0) | (2 if s["r2"] else 0) | ((sdx + 1) << 2) | ((sdy + 1) << 4)
               | ((s["porte"] + 1) << 6 if s["porte"] is not None else 0)]
    def code(c): return c if c < 0x8000 else 0x80 | (c & 0x7F)
    nd = []
    for (x, y, dx, dy), av, ar in carte.NOEUDS:
        t = {(1, 0): (0, y), (-1, 0): (1, y), (0, 1): (2, x), (0, -1): (3, x)}[(dx, dy)]
        assert t[1] >= 0
        nd += [t[0]] + mots(t[1]) + [code(av), code(ar)]
    fe = []
    for f, c, s in carte.FEUILLES: fe += [f, c, s]
    assert physique.W <= GW and physique.H <= 64
    gr = []
    for j in range(64):
        if j < physique.H: gr += physique.G[j * physique.W:(j + 1) * physique.W] + [0xFF] * (GW - physique.W)
        else: gr += [0xFF] * GW
    ch = []
    for g, x, y in carte.CHOSES:
        assert carte.secteur_de((x, y)) is not None, ("chose hors de la carte", n, g, x, y)
        ch += [g] + mots(x) + mots(y)
    po = []
    for s, h, g in carte.PORTES:
        cx, cy = physique.centre_porte(s)
        po += [s] + mots(h) + [g] + mots(cx) + mots(cy)
    z, dz = zones()
    st = [carte.STYPE.get(s, 0) for s in range(len(carte.SECTEURS))]
    nom = d["nom"].encode("ascii")
    assert len(nom) <= 15
    suiv = lambda k: 0xFF if d.get(k) is None else d[k]
    ent = [code(racine), len(carte.CHOSES), len(carte.PORTES), sum(1 for g, x, y in carte.CHOSES if g < 10),
           sum(1 for g, x, y in carte.CHOSES if g >= 10 and g not in NON_OBJETS), sum(1 for t in st if t & 1)]
    ent += mots(carte.DEPART[0]) + mots(carte.DEPART[1]) + [carte.DEPART[2], max(vk) + 1, suiv("suivant"), suiv("secret"),
                                                             len(carte.SEGS), n + 1]
    ent += list(nom) + [0] * (16 - len(nom))
    return dict(ENTETE=ent, SECTEURS=sec, STYPE=st, PORTES=po, ZONES=z, DZONES=dz, SOMK=vk, SOMMETS=v, CHOSES=ch, FEUILLES=fe,
                NOEUDS=nd, SEGMENTS=sg, GRILLE=grille4(gr))


def rle(data):
    out = []; i = 0
    while i < len(data):
        j = i
        while j < len(data) and data[j] == data[i] and j - i < 255: j += 1
        out += [j - i, data[i]]; i = j
    return out


def blob(n):
    """Le niveau n tel qu'il est range dans DOOM86N : adresse, longueur (bit 15 : paires nombre, valeur), donnees ; 0, 0."""
    t = tables(n)
    cases = dict((nom, (off, taille)) for nom, off, taille in CASES); cases["ENTETE"] = (0, 32)
    out = []
    for nom, data in t.items():
        off, taille = cases[nom]
        assert len(data) <= taille, (n, nom, len(data), taille)
        if not data: continue
        if nom == "GRILLE": r = rle(data); out += mots(NIV + off) + mots(len(data) | 0x8000) + r
        else: out += mots(NIV + off) + mots(len(data)) + list(data)
    return out + [0, 0]


def variable_niveaux():
    """Contenu de la variable DOOM86N : nombre de niveaux, position de chacun, puis les niveaux."""
    import niveaux
    blobs = [blob(n) for n in range(len(niveaux.NIVEAUX))]
    pos = 1 + 2 * len(blobs); out = [len(blobs)]
    for b in blobs: out += mots(pos); pos += len(b)
    for b in blobs: out += b
    carte.charger(0); physique.recharger()
    return bytes(out), [len(b) for b in blobs]


def exporter(trajet=None, niveau=0):
    """Donnees communes (variable DOOM86D, en 4000h) : sinus, demo du niveau 1, figures, logo."""
    carte.charger(niveau); physique.recharger(); carte.tout()
    dem = physique.rle(physique.demo(trajet, trajet is None)) + [0, 0]
    figs, rep = figures.table()
    ft, fd = [], []
    base = 0
    for fg in figs:
        ft.append(base)
        o = figures.octets2(fg)
        fd += o
        base += len(o)
    lp, la = figures.logo3d()
    assert len(lp) < 128 and len(la) < 256
    logo = [len(lp), len(la)]
    for col, b, face in lp: logo += [col, b | (face << 7)]
    for i, j in la: logo += [i, j]
    txt = ["; donnees generees par export.py (variable DOOM86D, recopiee en 4000h)",
           "DMAGIC: db 'D','8','6','M',4", "        align 256",
           octets("SINT", ref.SIN), octets("DEMO", dem),
           "FIGT:"] + ["        dw FIGD+%d" % b for b in ft] + [octets("FIGD", fd), octets("LOGO3", logo)]
    txt += ["%-8s equ %d" % (k, v) for k, v in sorted(rep.items()) if k in ("F_OBJ", "F_BOULE", "F_EXPL")]
    txt.append("MONT:                                ; ennemis : vie, pas, figures, figure de loin, attaque, douleur, objet laisse, pointilles")
    for g in range(1, 7):
        pv, pas, att, mal, laisse, pt = figures.MONSTRES[g]
        txt.append("        db %d,%d,%d,%d,%d,%d,%d,%d" % (pv, pas, rep["F_MON%d" % g], rep["F_LOIN%d" % g], att, mal, laisse, pt))
    return "\n".join(txt) + "\n"


if __name__ == "__main__":
    v, t = variable_niveaux()
    print("DOOM86N :", len(v), "octets ; niveaux :", t)
