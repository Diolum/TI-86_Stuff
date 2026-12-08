"""Etat du jeu qui decide des deplacements (joueur, portes, cle), en entiers comme le code Z80, et enregistrement de la demo."""
import math
import carte
from ref import SIN, mulsh

CASE = 16
DEMI = 20                 # demi-cote de la boite du joueur
MARCHE = 24
HAUTEUR = 56
TOUR = 4
VITESSE, COURSE = 8, 14
PORTEE_PORTE = 72
OUVERTURE = 4             # unites par image
CLE_PORTE = {1: 13, 3: 18, 4: 19}      # genre de porte -> genre de la cle
K_ARR, K_GAU, K_DRO, K_AVA, K_LAT, K_COURT, K_TIR, K_UTIL = 1, 2, 4, 8, 16, 32, 64, 128


def grille():
    """Secteur de chaque case (par son centre), 0FFh hors de la carte ou dans un pilier."""
    W = max(max(x for x, y in s[3]) for s in carte.SECTEURS) // CASE
    H = max(max(y for x, y in s[3]) for s in carte.SECTEURS) // CASE
    g = []
    for j in range(H):
        for i in range(W):
            s = carte.secteur_de((i * CASE + CASE // 2, j * CASE + CASE // 2))
            g.append(0xFF if s is None else s)
    return W, H, g


W, H, G = grille()


def recharger():
    """A appeler apres carte.charger : la grille du niveau courant."""
    global W, H, G
    W, H, G = grille()


def centre_porte(s):
    xs = [x for x, y in carte.SECTEURS[s][3]]; ys = [y for x, y in carte.SECTEURS[s][3]]
    return (min(xs) + max(xs)) // 2, (min(ys) + max(ys)) // 2


class Etat:
    def __init__(self):
        self.x, self.y, self.a = carte.DEPART
        self.sol = [s[1] for s in carte.SECTEURS]
        self.plaf = [s[2] for s in carte.SECTEURS]
        self.portes = [0] * len(carte.PORTES)      # 0 fermee, 1 s'ouvre, 2 ouverte
        self.cles = set()                           # genres des cles ramassees (13 rouge, 18 bleue, 19 jaune)
        self.pris = [False] * len(carte.CHOSES)
        self.fini = 0                               # 1 : sortie, 2 : sortie secrete

    def case(self, x, y):
        if x < 0 or y < 0 or x >= W * CASE or y >= H * CASE: return 0xFF
        return G[(y >> 4) * W + (x >> 4)]

    def passe(self, x, y, solici, demi=DEMI):
        for cx, cy in ((x - demi, y - demi), (x + demi, y - demi), (x - demi, y + demi), (x + demi, y + demi)):
            c = self.case(cx, cy)
            if c == 0xFF: return False
            if self.sol[c] - solici > MARCHE: return False
            if self.plaf[c] - self.sol[c] < HAUTEUR: return False
        return True

    def pas(self, k):
        x, y, a = self.x, self.y, self.a
        if not k & K_LAT:
            if k & K_GAU: a = (a + TOUR) & 255
            if k & K_DRO: a = (a - TOUR) & 255
        v = COURSE if k & K_COURT else VITESSE
        c, s = SIN[(a + 64) & 255], SIN[a]
        fx, fy = mulsh(c, v, 7), mulsh(s, v, 7)
        mx = my = 0
        if k & K_AVA: mx += fx; my += fy
        if k & K_ARR: mx -= fx; my -= fy
        if k & K_LAT:
            if k & K_GAU: mx -= fy; my += fx
            if k & K_DRO: mx += fy; my -= fx
        solici = self.sol[self.case(x, y)]
        if mx or my:
            if self.passe(x + mx, y + my, solici): x, y = x + mx, y + my
            elif self.passe(x + mx, y, solici): x = x + mx
            elif self.passe(x, y + my, solici): y = y + my
        self.x, self.y, self.a = x, y, a
        if k & K_UTIL: self.utiliser()
        for i, (s, haut, genre) in enumerate(carte.PORTES):
            if self.portes[i] == 1:
                self.plaf[s] = min(haut, self.plaf[s] + OUVERTURE)
                if self.plaf[s] == haut: self.portes[i] = 2
        for i, (genre, tx, ty) in enumerate(carte.CHOSES):
            if genre >= 10 and genre not in (14, 17, 43, 44, 45) and not self.pris[i] and abs(self.x - tx) <= 20 and abs(self.y - ty) <= 20:
                self.pris[i] = True
                if genre in (13, 18, 19): self.cles.add(genre)

    def utiliser(self):
        for i, (s, haut, genre) in enumerate(carte.PORTES):
            cx, cy = centre_porte(s)
            if self.portes[i] == 0 and abs(self.x - cx) <= PORTEE_PORTE and abs(self.y - cy) <= PORTEE_PORTE:
                if genre in CLE_PORTE and CLE_PORTE[genre] not in self.cles: continue
                self.portes[i] = 1
        for genre, tx, ty in carte.CHOSES:
            if genre in (14, 43) and abs(self.x - tx) <= 48 and abs(self.y - ty) <= 48:
                self.fini = 1 if genre == 14 else 2


# essai du passage secret et de la porte rouge sans la cle (build.py secret)
TRAJET_SECRET = [('tourne', 0), ('va', 470, 80, 0), ('utilise',), ('attend', 30, 0), ('va', 560, 80, 0), ('attend', 12, 0),
                 ('va', 470, 80, 0), ('va', 430, 200, 0), ('va', 488, 192, 0), ('tourne', 0), ('utilise',), ('attend', 30, 0),
                 ('va', 610, 192, 0), ('va', 656, 192, 0), ('va', 736, 272, 0), ('va', 736, 470, 0), ('tourne', 0),
                 ('va', 896, 470, 0), ('va', 896, 672, 0), ('va', 768, 672, 0), ('tourne', 64), ('utilise',), ('attend', 20, 0)]

TRAJET_FUSIL = [('tourne', 0), ('va', 470, 80, 0), ('utilise',), ('attend', 30, 0), ('va', 560, 80, 0), ('va', 560, 100, 0),
                ('va', 560, 62, 0), ('va', 560, 80, 0), ('va', 470, 80, 0), ('va', 256, 200, 0), ('tourne', 64), ('attend', 30, 1),
                ('attend', 40, 0)]

TRAJET_BARIL = [('va', 240, 240, 0), ('tourne', 64), ('attend', 60, 1), ('attend', 20, 0)]

# trajet de la demo : ('va', x, y, tir), ('tourne', angle), ('attend', images, tir), ('utilise',)
TRAJET = [('va', 256, 190, 0), ('tourne', 64), ('attend', 12, 1), ('va', 256, 300, 0), ('attend', 10, 1), ('tourne', 0),
          ('va', 430, 200, 0), ('va', 488, 192, 0), ('tourne', 0), ('utilise',), ('attend', 30, 0), ('va', 610, 192, 1),
          ('va', 656, 192, 0), ('va', 736, 272, 1), ('va', 736, 470, 0), ('tourne', 0), ('attend', 12, 1), ('va', 896, 470, 0),
          ('va', 896, 672, 1), ('tourne', 128), ('attend', 8, 1), ('va', 640, 672, 0), ('va', 640, 470, 1), ('va', 736, 470, 0),
          ('va', 768, 576, 0), ('va', 768, 676, 0), ('tourne', 64), ('utilise',), ('attend', 32, 0), ('va', 768, 760, 1),
          ('va', 768, 786, 0), ('tourne', 64), ('utilise',)]


def ecart(a, b):
    return ((b - a + 128) & 255) - 128


def demo(trajet=None, fin=True):
    trajet = TRAJET if trajet is None else trajet
    e = Etat()
    keys = []
    tic = [0]

    def jouer(k):
        tic[0] += 1
        keys.append(k); e.pas(k)

    for etape in trajet:
        if etape[0] == 'tourne':
            while abs(ecart(e.a, etape[1])) >= TOUR:
                jouer(K_GAU if ecart(e.a, etape[1]) > 0 else K_DRO)
        elif etape[0] == 'attend':
            for i in range(etape[1]): jouer(K_TIR if etape[2] and i % 6 == 0 else 0)
        elif etape[0] == 'utilise':
            jouer(K_UTIL)
        else:
            _, cx, cy, tir = etape
            n = 0
            while math.hypot(cx - e.x, cy - e.y) > 10:
                ang = int(round(math.atan2(cy - e.y, cx - e.x) * 128 / math.pi)) & 255
                d = ecart(e.a, ang)
                k = 0
                if d >= TOUR: k |= K_GAU
                elif d <= -TOUR: k |= K_DRO
                if abs(d) < 24: k |= K_AVA
                if tir and tic[0] % 8 == 0: k |= K_TIR
                jouer(k)
                n += 1
                assert n < 400, ("bloque", etape, (e.x, e.y, e.a))
    assert e.fini or not fin, "la demo n'atteint pas la sortie"
    return keys


def rle(keys):
    out = []
    i = 0
    while i < len(keys):
        j = i
        while j < len(keys) and keys[j] == keys[i] and j - i < 255: j += 1
        out += [keys[i], j - i]; i = j
    return out


if __name__ == "__main__":
    k = demo()
    print("grille", W, H, "images de demo", len(k), "octets rle", len(rle(k)))
