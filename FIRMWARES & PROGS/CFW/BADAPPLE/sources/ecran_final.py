"""Dessine l'ecran de fin (128 x 64 points, noir et blanc) : texte blanc sur fond noir, sans niveaux de gris.

  python3 ecran_final.py "DEMO|DIOLUM.fr" ecran_final.png

| separe les lignes. La premiere ligne est en grand, les suivantes plus petites ; chaque ligne est reduite si
elle depasse 120 points de large. La police est cherchee parmi quelques polices grasses courantes.
"""
import os, sys
from PIL import Image, ImageDraw, ImageFont

POLICES = ['/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf', '/Library/Fonts/Arial Bold.ttf',
           '/System/Library/Fonts/Supplemental/Arial Bold.ttf', 'C:/Windows/Fonts/arialbd.ttf', 'DejaVuSans-Bold.ttf']


def police(taille):
    for p in POLICES:
        try:
            return ImageFont.truetype(p, taille)
        except OSError:
            pass
    raise SystemExit('aucune police grasse trouvee : ajouter son chemin a POLICES')


texte, sortie = sys.argv[1], sys.argv[2]
lignes = texte.split('|')
im = Image.new('1', (128, 64), 0)                     # 0 = noir (point allume)
d = ImageDraw.Draw(im)
blocs = []
for i, l in enumerate(lignes):
    t = 26 if i == 0 else 15
    f = police(t)
    while d.textbbox((0, 0), l, font=f)[2] > 120 and t > 8:
        t -= 1
        f = police(t)
    blocs.append((l, f, d.textbbox((0, 0), l, font=f)))
ecart = 6
total = sum(bb[3] - bb[1] for _, _, bb in blocs) + ecart * (len(blocs) - 1)
y = (64 - total) // 2
for l, f, bb in blocs:
    d.text(((128 - (bb[2] - bb[0])) // 2 - bb[0], y - bb[1]), l, font=f, fill=1)
    y += bb[3] - bb[1] + ecart
im.save(sortie)
print('ecran de fin ecrit dans %s' % sortie)
