#!/usr/bin/env python3
"""Verification du programme dans la calculatrice emulee (avec Prg.java, voir LISEZMOI).

  python3 verif_rr.py commandes travail/rick.lst NOMBRE > commandes.txt
      commandes de Prg qui, apres le lancement, s'arretent a chacune des NOMBRE premieres images montrees
      (INT.mont) et vident les deux ecrans et l'etat (vMONT, vPEND, vPHASE, vTICK) dans le dossier v/

  python3 verif_rr.py comparer travail/niveaux.npy DOSSIER NOMBRE
      compare chaque ecran montre a l'image attendue (l'entree puis la boucle) et donne les durees en tops
"""
import os, sys
import numpy as np


def commandes(lst, n):
    sym = dict((k, int(a, 16)) for a, k in (l.split() for l in open(lst)))
    c = ['until %04X 2; dump v/%04d.bin %04X 6; dump v/%04d_e.bin E800 1000' % (sym['INT.mont'], i, sym['vMONT'], i)
         for i in range(n)]
    print('; '.join(c))


def comparer(niv, dossier, n):
    N = np.load(niv)
    boucle = list(range(len(N))) * (2 if len(N) % 2 else 1)
    attendu = boucle[-2:] + boucle * 10
    faux, tops = [], []
    for i in range(n):
        etat = open(os.path.join(dossier, '%04d.bin' % i), 'rb').read()
        e = np.frombuffer(open(os.path.join(dossier, '%04d_e.bin' % i), 'rb').read(), np.uint8)
        base = (etat[0] & 0x3F) * 256 + 0xC000 - 0xE800
        f = e[base:base + 1024].reshape(64, 16)[:, 4:12]
        c = e[base + 1024:base + 2048].reshape(64, 16)[:, 4:12]
        niveaux = 2 * np.unpackbits(f, axis=1) + np.unpackbits(c, axis=1)
        if not np.array_equal(niveaux, N[attendu[i]]):
            faux.append(i)
        tops.append(etat[4] | etat[5] << 8)
    d = np.diff(tops)
    print('%d images montrees, %d differentes de l\'attendu%s' % (n, len(faux), (' : ' + ' '.join(map(str, faux[:20]))) if faux else ''))
    print('ecarts en tops : %s ; moyenne %.3f (de la 3e a la derniere)' % (sorted(set(d.tolist())), d[2:].mean()))
    print('phase au moment ou l\'image change : %s' % sorted(set(open(os.path.join(dossier, '%04d.bin' % i), 'rb').read()[3] for i in range(n))))
    return not faux


if __name__ == '__main__':
    if sys.argv[1] == 'commandes':
        commandes(sys.argv[2], int(sys.argv[3]))
    else:
        sys.exit(0 if comparer(sys.argv[2], sys.argv[3], int(sys.argv[4])) else 1)
