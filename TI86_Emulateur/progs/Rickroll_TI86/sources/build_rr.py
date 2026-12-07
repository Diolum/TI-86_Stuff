#!/usr/bin/env python3
"""Construit le programme RICKROLL de la TI-86 a partir d'un GIF anime.

  python3 build_rr.py anim.gif [dossier_de_sortie]

Ecrit RICKROLL.86p (le programme), RICKD.86s (les images compressees) et RICKROLL.86g (les deux ensemble), et
dans travail/ : niveaux.npy, flux.bin, planche.png.

Contenu de RICKD : "RICK", version 1, images d'entree, images de la boucle, tops d'horloge par image (a 200 par
seconde), decalage du debut de la boucle (2 octets), puis le flux (voir enc_rr.py).
L'entree, ce sont les deux dernieres images de la boucle, codees sur des tampons vides : apres elles, chaque
tampon tient l'image que la boucle attend. La boucle compte un nombre pair d'images (le GIF deux fois de suite si
son nombre d'images est impair), pour que chaque image retombe toujours dans le meme tampon.
"""
import os, struct, sys
import numpy as np
from PIL import Image, ImageSequence
ICI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, ICI)
import enc_rr as E
import images_rr as I
import ti86file
from z80asm import assemble

TOPS = 200                                  # interruptions d'horloge par seconde


def main():
    gif = sys.argv[1]
    sortie = sys.argv[2] if len(sys.argv) > 2 else os.path.join(ICI, 'programme')
    travail = os.path.join(ICI, 'travail')
    os.makedirs(sortie, exist_ok=True)
    os.makedirs(travail, exist_ok=True)

    N = I.niveaux(gif)
    np.save(os.path.join(travail, 'niveaux.npy'), N)
    durees = [f.info.get('duration', 100) or 100 for f in ImageSequence.Iterator(Image.open(gif))]
    tpi = max(1, round(np.mean(durees) * TOPS / 1000))
    T = [E.tasse(n) for n in N]
    boucle = list(range(len(T))) * (2 if len(T) % 2 else 1)
    if len(boucle) > 255:
        raise SystemExit('trop d\'images : %d (255 au plus)' % len(boucle))
    entree = boucle[-2:]

    buf = [bytes(E.TP), bytes(E.TP)]
    flux = bytearray()
    tailles = []
    for k, f in enumerate(entree + boucle):          # k : rang dans le flux, sa parite donne le tampon
        b = E.code_image(T[f], buf[k % 2], buf[1 - k % 2], k)
        flux += b
        tailles.append(len(b))
        buf[k % 2] = T[f]
    debut = sum(tailles[:len(entree)])

    mem = bytearray(2 * E.TP)                        # verification : l'entree, puis deux tours de boucle
    p = 0
    for k, f in enumerate(entree + boucle + boucle):
        if k == len(entree) + len(boucle):
            assert p == len(flux)
            p = debut
        p = E.decode_image(flux, p, mem, k)
        assert bytes(mem[(k % 2) * E.TP:(k % 2 + 1) * E.TP]) == T[f], 'image %d (rang %d)' % (f, k)
    open(os.path.join(travail, 'flux.bin'), 'wb').write(flux)

    NHDR = 10
    rickd = b'RICK\x01' + bytes((len(entree), len(boucle), tpi)) + struct.pack('<H', NHDR + debut) + bytes(flux)
    if len(rickd) > 65000:
        raise SystemExit('images trop grosses pour une chaine : %d octets (65000 au plus)' % len(rickd))
    a, out = assemble(open(os.path.join(ICI, 'rick.asm'), encoding='utf-8').read(), ICI)
    prog = bytes(out.get(k, 0) for k in range(0xD748, max(out) + 1))
    assert a.sym['FINPRG'] <= 0xE000, 'le programme deborde sur les tampons'
    with open(os.path.join(travail, 'rick.lst'), 'w') as fl:
        for k, v in sorted(a.sym.items(), key=lambda kv: kv[1] & 0xFFFF):
            fl.write('%04X %s\n' % (v & 0xFFFF, k))
    vp = ti86file.program('RICKROLL', prog)
    vd = ti86file.string('RICKD', rickd)
    ti86file.write(os.path.join(sortie, 'RICKROLL.86p'), [vp], 'RICKROLL TI-86')
    ti86file.write(os.path.join(sortie, 'RICKD.86s'), [vd], 'RICKROLL TI-86 : images')
    ti86file.write(os.path.join(sortie, 'RICKROLL.86g'), [vp, vd], 'RICKROLL TI-86 : programme et images')

    W = Image.new('RGB', (6 * 256 + 5 * 4, ((len(N) + 5) // 6) * 132 - 4), 'white')
    for i, n in enumerate(N):
        W.paste(I.ecran(n, 2), ((i % 6) * 260, (i // 6) * 132))
    W.save(os.path.join(travail, 'planche.png'))
    print('%d images de %d ms (%d tops), boucle de %d, entree %d ; flux %d octets (%d par image en moyenne, %d au plus)'
          % (len(N), round(np.mean(durees)), tpi, len(boucle), len(entree), len(flux),
             round(np.mean(tailles[len(entree):])), max(tailles)))
    print('RICKROLL %d octets (D748h a %04Xh), RICKD %d octets' % (len(prog), 0xD748 + len(prog) - 1, len(rickd)))


if __name__ == '__main__':
    main()
