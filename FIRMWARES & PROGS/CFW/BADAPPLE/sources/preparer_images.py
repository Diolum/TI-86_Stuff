"""Prepare les images de la video pour le codeur : 80 x 64 points en noir et blanc, 24 images par seconde.

  python3 preparer_images.py video.mp4 images.bin

1. ffmpeg recadre l'image au centre au format 5:4 de la zone affichee (600 x 480 pour une video 4:3 de 640 x 480 ;
   les points non carres sont pris en compte), puis la reduit a 80 x 64 par moyenne de surface, en niveaux de gris.
2. Seuil avec hysteresis : un point devient noir sous 112, blanc au-dessus de 144, et garde sa couleur de
   l'image precedente entre les deux (premiere image : seuil a 128). Les points qui hesitent d'une image a
   l'autre ne clignotent donc pas, ce qui evite des changements inutiles a coder.
3. Chaque image est ecrite en 64 lignes de 10 octets, bit de poids fort a gauche, 1 = noir.
"""
import subprocess, sys
import numpy as np

video, sortie = sys.argv[1], sys.argv[2]
cmd = ['ffmpeg', '-v', 'error', '-i', video, '-map', '0:v:0', '-vf', "crop=w='trunc(ih*5/4/sar)':h=ih,scale=80:64:flags=area",
       '-pix_fmt', 'gray', '-f', 'rawvideo', '-']
gris = np.frombuffer(subprocess.run(cmd, stdout=subprocess.PIPE, check=True).stdout, np.uint8).reshape(-1, 64, 80)
noir = np.empty(gris.shape, bool)
prec = gris[0] < 128
for t in range(gris.shape[0]):
    cur = prec.copy()
    cur[gris[t] < 112] = True
    cur[gris[t] > 144] = False
    noir[t] = prec = cur
np.packbits(noir.astype(np.uint8), axis=2).tofile(sortie)
print('%d images de 80 x 64 ecrites dans %s' % (gris.shape[0], sortie))
