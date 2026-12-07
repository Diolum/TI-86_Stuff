"""Met en couleur le dessin de la face avant de la TI-86 (ti86_face.png) d'après une photo de la vraie calculatrice :
boîtier noir mat, tour de l'écran noir brillant, touches noires, chiffres et croix directionnelle gris foncé,
2nd orange pâle, ALPHA bleu gris, fonctions de 2nd en orange et lettres d'ALPHA en bleu au-dessus des touches.
Sortie : ti86_face_couleur.png, même taille, fond transparent autour du boîtier."""
import sys, numpy as np
from PIL import Image
from scipy import ndimage as nd

SRC, OUT = sys.argv[1], sys.argv[2]
KEYS = [("F1",77,554,87,31),("F2",193,554,87,31),("F3",307,554,87,31),("F4",423,554,86,31),("F5",537,554,86,31),
 ("UP",475,630,108,46),("DOWN",475,758,108,47),("LEFT",420,668,52,99),("RIGHT",586,668,52,99),
 ("2nd",76,677,89,46),("EXIT",190,677,89,46),("MORE",305,677,89,46),("ALPHA",76,758,89,46),("x-VAR",190,758,89,46),("DEL",305,758,89,46)]
cols = [76,190,305,420,533]
rows = [("GRAPH","TABLE","PRGM","CUSTOM","CLEAR",841),("LOG","SIN","COS","TAN","^",922),("LN","EE","(",")","/",1005),
        ("x2","7","8","9","*",1088),(",","4","5","6","-",1171),("STO","1","2","3","+",1251),("ON","0",".","(-)","ENTER",1334)]
for r in rows:
    for i in range(5): KEYS.append((r[i], cols[i], r[5], 89, 60 if r[i] == "ENTER" else 46))

BODY_TOP, BODY_KB = (10, 10, 11), (27, 27, 29)
BEZEL_IN = (6, 6, 7)
KEY = (17, 17, 19); KEY_F = (17, 17, 19); KEY_NUM = (74, 76, 80); KEY_ARROW = (84, 86, 90)
KEY_2ND = (242, 184, 100); KEY_ALPHA = (108, 140, 176)
NUM_KEYS = {"0", "1", "2", "3", "4", "5", "6", "7", "8", "9", ".", "(-)"}
TXT_KEY = (242, 242, 242); TXT_2ND = (247, 190, 104); TXT_ALPHA = (128, 170, 222); TXT_LOGO = (226, 226, 226)
TXT_PAD = (232, 212, 150)
EDGE_BODY = (4, 4, 5); EDGE_LINE = (52, 52, 56)
def key_color(name):
    return KEY_2ND if name == "2nd" else KEY_ALPHA if name == "ALPHA" else KEY_NUM if name in NUM_KEYS else KEY_ARROW if name in ("UP", "DOWN", "LEFT", "RIGHT") else KEY_F if name.startswith("F") else KEY
def lighter(c, d): return tuple(min(255, v + d) for v in c)

im = np.asarray(Image.open(SRC).convert("L")).astype(np.float32)
H, W = im.shape
ink = im < 200
w = np.clip((255 - im) / 255 * 1.25, 0, 1)

# zones blanches séparées par le trait
lab, n = nd.label(~ink)
# silhouette du boîtier : tout ce que le trait du contour enferme, coins arrondis compris.
# Le bord du haut est très pâle au milieu du dessin (et manque sur quelques colonnes) : il est refait
# colonne par colonne, à la hauteur du trait visible, avant de chercher l'extérieur.
bord = ink.copy()
haut = {}
for x in range(W):
    col = np.nonzero(im[:30, x] < 200)[0]
    if col.size and col[0] < 25: haut[x] = col[0]
xs_h = np.array(sorted(haut)); ys_h = nd.median_filter(np.array([haut[x] for x in xs_h]), size=9, mode="nearest")
for x in range(xs_h.min(), xs_h.max() + 1):
    y = int(round(np.interp(x, xs_h, ys_h)))
    bord[y:y + 2, x] = True
# extérieur : le blanc relié aux bords de l'image, le trait épaissi d'un point pour fermer les petites coupures
ferme = nd.binary_dilation(bord, structure=np.ones((3, 3)))
lab_ext, _ = nd.label(~ferme)
bords_img = np.unique(np.concatenate([lab_ext[0], lab_ext[-1], lab_ext[:, 0], lab_ext[:, -1]]))
outside = np.isin(lab_ext, bords_img[bords_img > 0])
# l'épaississement du trait ne doit pas grignoter l'extérieur : on lui rend les points clairs voisins
outside |= nd.binary_dilation(outside) & ~bord & (im > 240)
areas = nd.sum(np.ones_like(lab), lab, index=np.arange(n + 1))
color_of = {}
def at(x, y): return lab[y, x]
# boîtier : haut (écran) et clavier
SEP = 600
for v in range(1, n + 1):
    if areas[v] < 600: continue
    ys, xs = np.nonzero(lab == v) if areas[v] < 200000 else (None, None)
    color_of[v] = None
lcd_v = at(350, 290)
key_v = {}
for k in KEYS:
    name, x, y, kw, kh = k
    # la plus grande zone blanche dans le rectangle de la touche (le centre peut tomber dans le creux d'un chiffre)
    sub = lab[y + 6:y + kh - 6, x + 6:x + kw - 6].ravel()
    sub = sub[sub > 0]
    if sub.size: key_v[name] = np.bincount(sub).argmax()
colors = np.zeros((H, W, 3), np.float32)
assigned = np.zeros((H, W), bool)
yy = np.arange(H)[:, None].repeat(W, 1)
for v in range(1, n + 1):
    if areas[v] < 600: continue
    m = lab == v
    if (m & outside).sum() > m.sum() // 2: continue
    c = None
    for name, kv in key_v.items():
        if kv == v:
            c = key_color(name)
    if c is None:
        if v == lcd_v: c = BEZEL_IN
        else:
            ys = np.nonzero(m)[0]
            c = BODY_TOP if ys.mean() < SEP else BODY_KB
    colors[m] = c; assigned |= m
    if c not in (BODY_TOP, BODY_KB, BEZEL_IN):
        ys = np.nonzero(m)[0]; y0, y1 = ys.min(), ys.max()
        t = (yy[m] - y0) / max(1, y1 - y0)                     # touche : plus claire en haut, plus sombre en bas
        colors[m] = np.clip(np.array(c, np.float32)[None, :] * (1.12 - 0.24 * t)[:, None] + 6 * (1 - t)[:, None], 0, 255)
# fond des traits et des petites zones : couleur de la zone assignée la plus proche
idx = nd.distance_transform_edt(~assigned, return_distances=False, return_indices=True)
bg = colors[idx[0], idx[1]]
body_mask = ~outside
# tour de l'écran noir brillant : reflet diagonal clair en haut à gauche ; clavier noir mat, sans reflet
top = body_mask & (yy < SEP)
xx = np.arange(W)[None, :].repeat(H, 0)
gloss = np.clip(1 - ((xx / W) * 0.8 + (yy / SEP) * 1.2), 0, 1) ** 2 * 26
bg = np.where(top[..., None], bg + gloss[..., None], bg)

# classement des traits
cl, cn = nd.label(ink, structure=np.ones((3, 3)))
objs = nd.find_objects(cl)
inkcol = np.zeros((cn + 1, 3), np.float32); inkcol[:] = EDGE_LINE
def inside(b, r, pad=3):
    return b[1].start >= r[1] - pad and b[1].stop <= r[1] + r[3] + pad and b[0].start >= r[2] - pad and b[0].stop <= r[2] + r[4] + pad
labels_by_key = {}
for i, b in enumerate(objs, 1):
    if b is None: continue
    bw, bh = b[1].stop - b[1].start, b[0].stop - b[0].start
    if bw > 300 or bh > 300: inkcol[i] = EDGE_BODY; continue
    k = next((k for k in KEYS if inside(b, k)), None)
    if k:
        if bw >= k[3] * 0.8 and bh >= k[4] * 0.6: inkcol[i] = lighter(key_color(k[0]), 34)
        else: inkcol[i] = TXT_KEY
        continue
    if b[0].stop < 140: inkcol[i] = TXT_LOGO; continue
    # étiquette au-dessus d'une touche
    cx = (b[1].start + b[1].stop) / 2
    k = next((k for k in KEYS if k[1] - 12 <= cx <= k[1] + k[3] + 12 and 0 <= k[2] - b[0].stop <= 34 and bh < 30), None)
    if k: labels_by_key.setdefault(k[0], []).append(i); continue
    if bw < 40 and bh < 60 and 680 < b[0].start < 745 and 495 < b[1].start < 565: inkcol[i] = TXT_PAD   # repère du pavé de flèches
# mots au-dessus des touches : le dernier mot court à droite est la lettre ALPHA
for name, comps in labels_by_key.items():
    k = next(k for k in KEYS if k[0] == name)
    comps.sort(key=lambda i: objs[i - 1][1].start)
    words = []
    for i in comps:
        b = objs[i - 1]
        if words and b[1].start - words[-1][1] <= 7: words[-1][0].append(i); words[-1][1] = max(words[-1][1], b[1].stop)
        else: words.append([[i], b[1].stop, b[1].start])
    for j, (ids, stop, start) in enumerate(words):
        alpha = len(words) >= 2 and j == len(words) - 1 and stop - start <= 22 and start > k[1] + k[3] * 0.5
        for i in ids: inkcol[i] = TXT_ALPHA if alpha else TXT_2ND
ic = inkcol[cl]
# trait anticrénelé : poids w sur le fond
final = bg * (1 - w[..., None]) + ic * w[..., None]
final = np.where(ink[..., None], final, np.where(body_mask[..., None], bg, final))
# hors du boîtier, seul le bord anticrénelé du trait reste visible ; les grains du papier disparaissent
pres = nd.binary_dilation(body_mask, iterations=2)
alpha = np.where(body_mask, 255, np.where(pres, np.clip(w * 255, 0, 255), 0)).astype(np.uint8)
rgb = np.clip(final, 0, 255).astype(np.uint8)
# hors du boîtier, le trait garde la couleur du bord
rgb[~body_mask] = EDGE_BODY
Image.fromarray(np.dstack([rgb, alpha]), "RGBA").save(OUT, optimize=True)
print("zones", n, "traits", cn, "étiquettes", sum(len(v) for v in labels_by_key.values()))
