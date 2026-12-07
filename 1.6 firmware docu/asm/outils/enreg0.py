"""Enregistrements de touches, de menus et d'écrans de la page 0 (094Ch à 0BDDh) : lecture par leur forme."""
import sys; sys.path.insert(0, '.')
from carte import ROM, foff
LO, HI = 0x094C, 0x0BDE
def w(a): return ROM[a] | ROM[a + 1] << 8
def starts():
    S = set(); ALT = {}
    for c in range(1, 0x89):
        v = w(0x07EA + 2 * c)
        if LO <= v < HI: S.add(v)
    # articles de menus (page 01h) rangés en page 0
    T0 = 0x4E68
    for n in range(140):
        d = w(foff(1, T0 + 2 * n))
        if not 0x4000 <= d < 0x8000: continue
        o = foff(1, d); f = ROM[o]
        if f & 0x10: continue
        c = ROM[o + 1]
        if c > 40: continue
        for k in range(c):
            x = w(o + 2 + 2 * k)
            if LO <= x < HI: S.add(x)
    # enregistrements d'ouverture d'écran (genre 1) : JP vers un relais de la page 0
    for o in range(LO, HI - 6):
        if ROM[o] & 0x3F == 1 and ROM[o + 3] == 0xC3 and 0x3E00 <= w(o + 4) < 0x4000: S.add(o)
    S |= {0x0BC4}
    # enregistrements de remplacement : bit 7 du premier octet, adresse rangée deux octets avant
    changed = True
    while changed:
        changed = False
        for s in sorted(S):
            if ROM[s] & 0x80 and ROM[s] & 7 and s - 2 >= LO and s - 2 not in ALT:
                a = w(s - 2)
                if a == 0 or 0x08FC <= a < HI:
                    ALT[s - 2] = a
                    if a and LO <= a and a not in S: S.add(a); changed = True
    return S, ALT
FIX = {0: None, 1: 6, 2: 2, 3: None, 4: 4, 5: 3, 6: 1}
def parse():
    S, ALT = starts(); out = []; pos = LO
    while pos < HI:
        if pos in ALT:
            out.append((pos, 2, 'alt', ALT[pos])); pos += 2; continue
        if pos in S:
            b = ROM[pos]; g = b & 7
            if g == 0:
                e = ROM.index(0, pos + 1); out.append((pos, e + 1 - pos, 'rec', (b, g, ROM[pos + 1:e], None))); pos = e + 1; continue
            n = FIX[g] if g != 3 else (3 if ROM[pos + 1] == 0xFE else 2)
            lab = None; q = pos + n
            if q not in S and q not in ALT:
                try: e = ROM.index(0, q)
                except ValueError: e = q + 99
                if 0 < e - q <= 8 and all(c >= 0x20 for c in ROM[q:e]): lab = ROM[q:e]; n = e + 1 - pos
            out.append((pos, n, 'rec', (b, g, ROM[pos + 1:pos + FIX.get(g, 2) if g != 3 else pos + (3 if ROM[pos + 1] == 0xFE else 2)], lab))); pos += n; continue
        out.append((pos, 1, 'byte', ROM[pos])); pos += 1
    return out
def jp_targets():
    """cibles des instructions JP contenues dans les enregistrements de genre 1 et 4 (exécutées par JP (HL))"""
    T = set()
    for pos, n, k, d in parse():
        if k == 'rec':
            b, g, f, lab = d
            if g == 1 and ROM[pos + 3] == 0xC3: T.add(w(pos + 4))
            if g == 4 and ROM[pos + 1] == 0xC3: T.add(w(pos + 2))
    return T
if __name__ == '__main__':
    P = parse()
    for pos, n, k, d in P: print('%04X %d %s %s' % (pos, n, k, d if k != 'rec' else (hex(d[0]), d[1], d[2].hex(), d[3])))
    print('octets bruts :', sum(1 for x in P if x[2] == 'byte'), 'cibles JP :', ' '.join('%04X' % t for t in sorted(jp_targets())))
