#!/usr/bin/env python3
"""Du GIF aux images de la calculatrice : 128 x 64 points en 4 niveaux de gris (0 blanc a 3 noir).

  python3 images_rr.py anim.gif niveaux.npy [planche.png]

1. Chaque image du GIF (640 x 640) est reduite a 64 x 64 par moyenne de surface : toute sa hauteur, au milieu
   de l'ecran entre deux bandes blanches.
2. Clarte : la luminance, plus trois fois l'exces de bleu sur le rouge (B - R) : le vitrail du fond, bleute,
   part vers le blanc, la peau et les cheveux (plus rouges que bleus) gardent leur valeur.
3. Accentuation (masque flou de rayon 1), puis noirceur : blanc au-dessus de 0,82, noir sous 0,10, courbe 1,3.
4. Quatre niveaux sans tramage, arrondis : des aplats nets, stables d'une image a l'autre.
5. Nettoyage : un point isole, entoure de quatre voisins d'un meme autre niveau, prend leur niveau.
"""
import sys
import numpy as np
from PIL import Image, ImageSequence, ImageFilter

TAILLE = (64, 64)
K_BLEU, BLANC, NOIR, COURBE, NET = 3.0, 0.82, 0.10, 1.3, 1.0


def clarte(a):
    R, G, B = a[..., 0], a[..., 1], a[..., 2]
    l = (0.299 * R + 0.587 * G + 0.114 * B) / 255
    return np.clip(l + K_BLEU * np.maximum(0, B - R) / 255, 0, 1)


def noirceur(a):
    g = Image.fromarray((clarte(a) * 255).round().astype('uint8')).resize(TAILLE, Image.BOX)
    g0 = np.asarray(g, float) / 255
    b = np.asarray(g.filter(ImageFilter.GaussianBlur(1.0)), float) / 255
    g1 = np.clip(g0 + NET * (g0 - b), 0, 1)
    return np.clip((BLANC - g1) / (BLANC - NOIR), 0, 1) ** COURBE * 3


def nettoie(n):
    o = n.copy()
    p = np.pad(n, 1, mode='edge')
    h, w = n.shape
    for y in range(h):
        for x in range(w):
            v = [p[y, x + 1], p[y + 2, x + 1], p[y + 1, x], p[y + 1, x + 2]]
            if v[0] == v[1] == v[2] == v[3] != n[y, x]:
                o[y, x] = v[0]
    return o


def niveaux(gif):
    """Toutes les images du GIF : tableau (images, 64, 64) de niveaux 0 a 3."""
    im = Image.open(gif)
    N = [np.clip(np.round(noirceur(np.asarray(f.convert('RGB'), float))), 0, 3).astype(np.uint8)
         for f in ImageSequence.Iterator(im)]
    return np.stack([nettoie(n) for n in N])


def ecran(n, z=4):
    """Image de l'ecran de 128 x 64 (l'image de 64 x 64 au milieu), agrandie z fois."""
    if n.shape[1] == 64:
        m = np.zeros((64, 128), np.uint8)
        m[:, 32:96] = n
        n = m
    FOND = np.array([163, 170, 151.]); ENC = np.array([27, 32, 27.])
    a = FOND + (ENC - FOND) * (n[..., None] / 3.0)
    return Image.fromarray(a.astype('uint8')).resize((128 * z, 64 * z), Image.NEAREST)


if __name__ == '__main__':
    N = niveaux(sys.argv[1])
    np.save(sys.argv[2], N)
    print(N.shape, 'niveaux', np.bincount(N.ravel(), minlength=4) / N.size)
    if len(sys.argv) > 3:
        W = Image.new('RGB', (6 * 256 + 5 * 4, 9 * 128 + 8 * 4), 'white')
        for i, n in enumerate(N):
            W.paste(ecran(n, 2), ((i % 6) * 260, (i // 6) * 132))
        W.save(sys.argv[3])
