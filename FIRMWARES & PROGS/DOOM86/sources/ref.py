"""Rendu de reference, en entiers, exactement comme le fera le code Z80 (memes arrondis, memes coupures)."""
import math
import carte

NEAR = 8
VUE = 56                 # lignes 0 a 55 : la vue ; 56 a 63 : la barre d'etat
HORIZ = 28
OEIL = 41
SIN = [int(round(127 * math.sin(2 * math.pi * a / 256))) for a in range(256)]


def sgn(v): return -1 if v < 0 else 1
def mulsh(a, b, sh):      # signe * ((|a| * |b|) >> sh), comme la multiplication non signee du Z80 suivie du signe
    return sgn(a) * sgn(b) * ((abs(a) * abs(b)) >> sh)


class Monde:
    def __init__(self):
        self.racine, self.sommets = carte.tout()
        self.idx = {v: i for i, v in enumerate(self.sommets)}
        self.secteurs = [(s[1], s[2]) for s in carte.SECTEURS]


def camera(px, py, ang, v):
    c, s = SIN[(ang + 64) & 255], SIN[ang]
    dx, dy = v[0] - px, v[1] - py
    z = mulsh(dx, c, 7) + mulsh(dy, s, 7)
    x = mulsh(dx, s, 7) - mulsh(dy, c, 7)
    return x, z


def camera_s(px, py, ang, v):
    """Sommet de la carte : sommes exactes puis decalage (arrondi vers le bas), comme les tables du Z80."""
    c, s = SIN[(ang + 64) & 255], SIN[ang]
    dx, dy = v[0] - px, v[1] - py
    return (dx * s - dy * c) >> 7, (dx * c + dy * s) >> 7


def couper(p1, p2, f1, f2):
    """Point de p1 vers p2 ou la fonction lineaire f s'annule (f1 < 0 <= f2)."""
    t = ((-f1) << 8) // (f2 - f1)
    return (p1[0] + mulsh(p2[0] - p1[0], t, 8), p1[1] + mulsh(p2[1] - p1[1], t, 8))


def feuille_de(m, px, py):
    n = m.racine
    while not n & 0x8000:
        (x, y, dx, dy), av, ar = carte.NOEUDS[n]
        n = ar if dx * (py - y) - dy * (px - x) > 0 else av
    return n & 0x7FFF


def hors_champ(x, y, dy, px, py, ang):
    """Le demi-plan au-dela de la partition (cote oppose au joueur) est-il hors du champ de 90 degres ?
    Ses directions vues du joueur sont l'intervalle ouvert (L, L + 128) ; le champ va de ang - 32 a ang + 32."""
    if dy == 0: L = 0 if py < y else 128          # partition horizontale : au nord ou au sud
    else: L = 192 if px < x else 64              # verticale : a l'est ou a l'ouest
    return ((ang - L - 160) & 255) <= 64


def rendre(m, px, py, ang, eye=None, haut=None, bas=False):
    """haut : hauteurs (sol, plafond) de chaque secteur a cet instant (portes) ; par defaut celles de la carte."""
    sect = haut if haut is not None else m.secteurs
    buf = [[0] * 128 for _ in range(64)]
    ctop = [0] * 128; cbot = [VUE - 1] * 128
    etat = {"ouvertes": 128}
    if eye is None:
        eye = sect[carte.FEUILLES[feuille_de(m, px, py)][2]][0] + OEIL

    def plot(x, y):
        buf[y][x] = 1

    def fermer(x):
        if ctop[x] <= cbot[x]:
            etat["ouvertes"] -= 1
        ctop[x], cbot[x] = VUE, 0

    def seg(s):
        (x1, y1), (x2, y2) = s["v1"], s["v2"]
        sdx, sdy = (x2 > x1) - (x2 < x1), (y2 > y1) - (y2 < y1)
        if sdx * (py - y1) - sdy * (px - x1) >= 0: return      # vu de dos
        p1 = camera_s(px, py, ang, s["v1"]); p2 = camera_s(px, py, ang, s["v2"])
        r1, r2 = s["r1"], s["r2"]
        def code(p): return (p[1] < NEAR) | ((p[0] + p[1] < 0) << 1) | ((p[1] - p[0] < 0) << 2)
        if code(p1) & code(p2): return                          # les deux extremites hors du champ du meme cote
        for f in (lambda p: p[1] - NEAR, lambda p: p[0] + p[1], lambda p: p[1] - p[0]):
            f1, f2 = f(p1), f(p2)
            if f1 < 0 and f2 < 0: return
            if f1 < 0: p1 = couper(p1, p2, f1, f2); r1 = False
            elif f2 < 0: p2 = couper(p2, p1, f2, f1); r2 = False
        if p1[1] < NEAR: p1 = (p1[0], NEAR)
        if p2[1] < NEAR: p2 = (p2[0], NEAR)
        sc1 = (1 << 18) // p1[1]; sc2 = (1 << 18) // p2[1]
        sx1 = 64 + max(-4096, min(4096, mulsh(p1[0], sc1, 12))); sx2 = 64 + max(-4096, min(4096, mulsh(p2[0], sc2, 12)))
        sx1 = min(max(sx1, 0), 128); sx2 = min(max(sx2, 0), 128)
        px2 = 2 if bas else 1                               # bas detail : colonnes paires, points larges de deux
        if bas: sx1 = (sx1 + 1) & ~1; sx2 = (sx2 + 1) & ~1
        if sx1 >= sx2: return
        fs, fc = sect[s["front"]]
        hauteurs = [fc, fs]
        bk = s["back"]
        if bk is not None:
            bs, bc = sect[bk]
            hauteurs += [bc, bs]
            if bc < fc: hauteurs += carte.barres(s.get("porte"), bc, fc)
        n = (sx2 - sx1) // px2
        sxm = None                                          # porte : un montant au milieu
        if bk is not None and bc < fc and s.get("porte") in (0, 1):
            cm = camera(px, py, ang, ((x1 + x2) // 2, (y1 + y2) // 2))
            if cm[1] >= NEAR:
                scm = (1 << 18) // cm[1]
                sxm = min(max(64 + max(-4096, min(4096, mulsh(cm[0], scm, 12))), 0), 128)
                if bas: sxm = (sxm + 1) & ~1
        lignes = []
        sv1 = sc1 - (sc1 >> 2); sv2 = sc2 - (sc2 >> 2)      # echelle verticale : les trois quarts de l'horizontale
        for h in hauteurs:
            dh = h - eye
            y1 = HORIZ - mulsh(dh, sv1, 12); y2 = HORIZ - mulsh(dh, sv2, 12)
            d = y2 - y1
            pas = sgn(d) * ((abs(d) << 8) // n)
            lignes.append([y1 << 8, pas])
        for x in range(sx1, sx2, px2):
            ys = [a[0] >> 8 for a in lignes]
            for a in lignes: a[0] += a[1]
            t, b = ctop[x], cbot[x]
            if t > b: continue
            bord = (x == sx1 and r1) or (x == sx2 - px2 and r2) or x == sxm
            def pt(y):
                if t <= y <= b:
                    for k in range(px2): plot(x + k, y)
            def vl(y0, y1):
                for y in range(max(y0, t), min(y1, b) + 1):
                    for k in range(px2): plot(x + k, y)
            if bk is None:
                pt(ys[0]); pt(ys[1])
                if bord: vl(ys[0], ys[1])
                for k in range(px2): fermer(x + k)
            else:
                yc, yf, ybc, ybf = ys[:4]
                if bc < fc:
                    pt(yc); pt(ybc)
                    if bord: vl(yc, ybc)
                    for yb in ys[4:]: pt(yb)
                if bs > fs:
                    pt(ybf); pt(yf)
                    if bord: vl(ybf, yf)
                nt = max(yc, ybc) + 1; nb = min(yf, ybf) - 1
                if nt > t: t = nt
                if nb < b: b = nb
                for k in range(px2):
                    if t > b: fermer(x + k)
                    else: ctop[x + k], cbot[x + k] = t, b

    def noeud(n):
        if etat["ouvertes"] == 0: return
        if n & 0x8000:
            f, c, sec = carte.FEUILLES[n & 0x7FFF]
            for s in carte.SEGS[f:f + c]: seg(s)
            return
        (x, y, dx, dy), av, ar = carte.NOEUDS[n]
        cote = dx * (py - y) - dy * (px - x)
        noeud(ar if cote > 0 else av)
        if cote != 0 and hors_champ(x, y, dy, px, py, ang): return
        noeud(av if cote > 0 else ar)
    noeud(m.racine)
    return buf


def image(buf, z=4):
    from PIL import Image
    im = Image.new("RGB", (128, 64), (163, 170, 151))
    px = im.load()
    for y in range(64):
        for x in range(128):
            if buf[y][x]: px[x, y] = (27, 32, 27)
    return im.resize((128 * z, 64 * z), Image.NEAREST)


if __name__ == "__main__":
    import sys
    m = Monde()
    vues = [(96, 64, 64), (256, 200, 64), (256, 320, 64), (256, 330, 200), (480, 192, 0), (600, 192, 0), (700, 300, 32),
            (736, 460, 64), (650, 470, 32), (900, 660, 160)]
    from PIL import Image
    ims = [image(rendre(m, *v), 2) for v in vues]
    o = Image.new("RGB", (2 * 260, 5 * 132), "white")
    for i, im in enumerate(ims): o.paste(im, ((i % 2) * 260, (i // 2) * 132))
    o.save("reference.png")
