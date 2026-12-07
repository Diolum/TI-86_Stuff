#!/usr/bin/env python3
"""Construit demo86.rom (256 Ko) : noyau en page 0, parties et tables (projections, carte) dans les pages suivantes.

Usage : python3 build.py [sortie.rom]
Ecrit aussi demo86.lst (page:adresse nom de chaque etiquette) et demo86_gen.asm (source complet).
"""
import math, os, random, sys
ICI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, ICI)
import z80asm, polices

# parties, dans l'ordre de la demo : (fichier, prefixe des etiquettes)
PARTIES = [
    ('p1_logo.asm', 'LOGO'),
    ('p3_boules.asm', 'BOULES'),
    ('p5_plasma.asm', 'PLASMA'),
    ('p7_feu.asm', 'FEU'),
    ('p8_points.asm', 'POINTS'),
    ('p9_vol.asm', 'VOL'),
    ('p10_fin.asm', 'FIN'),
]
PROJPAGE = 11


def variante(texte, prg):
    """Blocs propres a une version : ';@ROM{' ... ';@}' (ROM seule), ';@PRG{' ... ';@}' (programme seul)."""
    out, garde = [], True
    for l in texte.split('\n'):
        t = l.strip()
        if t == ';@ROM{': garde = not prg; continue
        if t == ';@PRG{': garde = prg; continue
        if t == ';@}': garde = True; continue
        if garde: out.append(l)
    return '\n'.join(out)


def db(vals, per=16):
    out = []
    for i in range(0, len(vals), per):
        out.append('        db ' + ','.join(str(v & 255) for v in vals[i:i + per]))
    return '\n'.join(out)


def tables():
    """Toutes les tables du noyau de la ROM, dans l'ordre (les alignements en dependent)."""
    return '; ---------------------------------------------- tables engendrees par build.py\n' + ''.join(b for n, b in blocs_tables())


def blocs_tables():
    """Tables engendrees, en blocs nommes : (nom, texte). Chaque bloc qui doit commencer sur 256 octets porte son align."""
    B = []
    t = ['        align 256']
    g = [((u - 256) ** 2) // 4 for u in range(512)]
    t += ['GTAB:   ; G(u) = (u - 256)^2 / 4 : octets bas (u 0..511), puis octets hauts', db([v & 255 for v in g]), db([v >> 8 for v in g])]
    B.append(('GTAB', t)); t = []
    t += ['SINTAB: ; sinus * 127 sur 256 pas', db([round(127 * math.sin(2 * math.pi * i / 256)) for i in range(256)])]
    B.append(('SINTAB', t)); t = []
    q = [round(16384 * math.sin(math.pi * k / 512)) for k in range(257)]
    t += ['SIN16Q: ; sinus * 16384 sur un quart de tour, 257 valeurs (pas de 1/1024 de tour)']
    t += ['        dw ' + ','.join(str(v) for v in q[j:j + 16]) for j in range(0, 257, 16)]
    B.append(('SIN16', t)); t = []
    t += ['MASKS:', 'LMASK   equ MASKS', 'RMASK   equ MASKS+8', 'BITMASK equ MASKS+16',
          db([0xFF >> k for k in range(8)] + [(0xFF << (7 - k)) & 0xFF for k in range(8)] + [0x80 >> k for k in range(8)])]
    pat = [(0, 0, 0, 0), (0, 0, 0xAA, 0x55), (0, 0, 0xFF, 0xFF), (0xAA, 0x55, 0x55, 0xAA),
           (0xFF, 0xFF, 0, 0), (0xFF, 0xFF, 0xAA, 0x55), (0xFF, 0xFF, 0xFF, 0xFF)]
    B.append(('MASKS', t)); t = []
    t += ['        align 256', 'XT:     ; octet de x, puis masque gauche de x ; page suivante : masque droit de x',
          db([x >> 3 for x in range(128)] + [0xFF >> (x & 7) for x in range(128)]),
          db([(0xFF << (7 - (x & 7))) & 0xFF for x in range(128)])]
    # cases 2 x 2 : niveau de chaque point = (v + seuil) / 4, seuils de Bayer 0 2 / 3 1
    th = [[0, 2], [3, 1]]
    def gray(v, px, py): return min(3, (v + th[py][px]) // 4)
    tabs = {}
    for plane in (0, 1):                   # 0 : plan fonce (bit 1 du gris), 1 : plan clair (bit 0)
        for row in (0, 1):
            for half in (0, 1):            # 0 : quatre points de gauche (bits 7 a 4), 1 : de droite (3 a 0)
                tb = []
                for idx in range(256):
                    a, b = idx >> 4, idx & 15
                    bits = 0
                    for k, (v, px) in enumerate(((a, 0), (a, 1), (b, 0), (b, 1))):
                        g = gray(min(v, 12), px, row)
                        bit = (g >> 1) & 1 if plane == 0 else g & 1
                        if bit: bits |= 0x80 >> (k + 4 * half)
                    tb.append(bits)
                tabs[(plane, row, half)] = tb
    B.append(('XT', t)); t = []
    t += ['        align 256', 'CTH:    ; cases : moitie gauche ; pages : fonce ligne 0, fonce ligne 1, clair ligne 1, clair ligne 0']
    for plane, row in ((0, 0), (0, 1), (1, 1), (1, 0)):
        t.append(db(tabs[(plane, row, 0)]))
    t += ['CTL:    ; moitie droite, meme ordre']
    for plane, row in ((0, 0), (0, 1), (1, 1), (1, 0)):
        t.append(db(tabs[(plane, row, 1)]))
    t += ['SH4:    ; v x 16 (deux cases en un indice)', db([(v << 4) & 255 for v in range(256)])]
    B.append(('CASES', t)); t = []
    t += ['SHADEPAT: ; nuances 0 a 6 : plan fonce lignes paires, impaires, plan clair lignes paires, impaires',
          db([b for p in pat for b in p])]
    # disques : demi-largeurs pour |dy| = 0..r
    rows, ofs = [], []
    for r in range(32):
        ofs.append(len(rows))
        for k in range(r + 1):
            v = (r + 0.35) ** 2 - k * k
            rows.append(int(math.sqrt(v)) if v > 0 else 0)
    B.append(('SHADEPAT', t)); t = []
    t += ['CIRCOFS:'] + ['        dw CIRCDAT+%d' % o for o in ofs]
    t += ['CIRCDAT:', db(rows)]
    bt = []
    for r in range(32):
        bt += [round(0.70 * r), round(0.16 * r), round(0.42 * r), round(0.28 * r), round(0.16 * r) if r >= 4 else 0, round(0.38 * r)]
    t += ['BALLT:  ; boules : (rayon, decalage) des trois disques clairs', db(bt)]
    B.append(('DISQUES', t)); t = []
    t += ['FONT:', db(polices.octets(polices.GRANDE, 7))]
    t += ['SFONT:', db(polices.octets(polices.PETITE, 5))]
    B.append(('FONTS', t)); t = []
    t += ['RCPT:   ; 65536 / dy pour dy de 2 a 64 (pentes des aretes de polygones)', '        dw ' + ','.join(str(round(65536 / d)) if d >= 2 else '0' for d in range(65))]
    B.append(('RCPT', t))
    return [(n, '\n'.join(x) + '\n') for n, x in B]



def lignes():
    """Boucles des traits : x ou y majeur, vers le bas ou le haut, allumer ou eteindre."""
    plot = {'S': ['ld a,(hl)', 'or c', 'ld (hl),a'], 'C': ['ld a,c', 'cpl', 'and (hl)', 'ld (hl),a']}
    ystep = {'D': ['ld a,l', 'add a,16', 'ld l,a', 'jr nc,.n', 'inc h'], 'U': ['ld a,l', 'sub 16', 'ld l,a', 'jr nc,.n', 'dec h']}
    out = []
    for op in 'SC':
        for d in 'DU':
            n = 'LX%s%s' % (d, op)
            out += ['%s:' % n, 'ld b,d', 'inc b', 'ld a,d', 'srl a', "ex af,af'", '.l:'] + plot[op] + [
                'rrc c', 'jr nc,.s', 'inc l', '.s:', "ex af,af'", 'sub e', 'jr c,.y', "ex af,af'", 'djnz .l', 'ret',
                '.y:', 'add a,d', "ex af,af'"] + ystep[d] + ['.n:', 'djnz .l', 'ret']
            n = 'LY%s%s' % (d, op)
            out += ['%s:' % n, 'ld b,e', 'inc b', 'ld a,e', 'srl a', "ex af,af'", '.l:'] + plot[op] + ystep[d] + [
                '.n:', "ex af,af'", 'sub d', 'jr c,.x', "ex af,af'", 'djnz .l', 'ret',
                '.x:', 'add a,e', "ex af,af'", 'rrc c', 'jr nc,.k', 'inc l', '.k:', 'djnz .l', 'ret']
    res = []
    for l in out:
        res.append(l if l.endswith(':') and not l.startswith('.') else ('        ' + l if not l.startswith('.') else l))
    return '\n'.join(res)


def pleines():
    """Boucles de segments pour les nuances pleines : chaque plan est allume (S) ou eteint (C) sous le masque."""
    def op(x, m):   # operation sur (HL) avec le masque dans le registre m
        return ['ld a,(hl)', 'or %s' % m, 'ld (hl),a'] if x == 'S' else ['ld a,%s' % m, 'cpl', 'and (hl)', 'ld (hl),a']
    out = []
    for d in 'SC':
        for c in 'SC':
            vd, vc = ('0FFh' if d == 'S' else '0'), ('0FFh' if c == 'S' else '0')
            out += ['PSOL_%s%s:' % (d, c),
                    '.row:', 'ld a,(de)', 'ld c,a', 'set 6,e', 'ld a,(de)', 'res 6,e', 'cp c', 'jp c,.next',
                    'ld ixl,a', 'ld a,(bc)', 'or l', 'ld l,a', 'set 7,c', 'ld a,(bc)', 'ld ixh,a', 'ld c,ixl', 'inc b',
                    'ld a,(bc)', 'dec b', 'ld ixl,a', 'ld a,(bc)', 'xor l', 'and 0Fh', 'xor l', 'sub l', 'jr nz,.multi',
                    'ld a,ixh', 'and ixl', 'ld c,a'] + op(d, 'c') + ['set 2,h'] + op(c, 'c') + ['res 2,h', 'jr .fin',
                    '.multi:', 'ld b,a', 'ld c,ixh'] + op(d, 'c') + ['set 2,h'] + op(c, 'c') + ['res 2,h', 'inc l', 'dec b', 'jr z,.last',
                    '.mid:', 'ld (hl),%s' % vd, 'set 2,h', 'ld (hl),%s' % vc, 'res 2,h', 'inc l', 'djnz .mid',
                    '.last:', 'ld c,ixl'] + op(d, 'c') + ['set 2,h'] + op(c, 'c') + ['res 2,h', 'ld b,XT >> 8',
                    '.fin:', 'ld a,l', 'and 0F0h', 'ld l,a',
                    '.next:', 'ld a,(vYMAX)', 'cp e', 'ret z', 'inc e', 'ld a,l', 'add a,16', 'ld l,a', 'jp nc,.row', 'inc h', 'jp .row']
    return '\n'.join(l if (l.endswith(':') and not l.startswith('.')) or l.startswith('.') else '        ' + l for l in out)


def gen_logo():
    """Lettres TI86 en paves sur une grille ; sommets uniques ; table des inverses pour la perspective."""
    X = [-92, -77, -67, -52, -36, -29, -19, -12, 4, 14, 34, 44, 52, 62, 82, 92]
    Y = [-28, -18, -5, 5, 18, 28]
    xi, yi = X.index, Y.index
    F, B, L, R, D, T = 1, 2, 4, 8, 16, 32          # faces : avant, arriere, gauche, droite, dessous, dessus
    ALL = 63
    boxes = [(-92, -52, 18, 28, ALL), (-77, -67, -28, 18, ALL & ~T),                      # T
             (-36, -12, 18, 28, ALL), (-29, -19, -18, 18, ALL & ~T & ~D), (-36, -12, -28, -18, ALL),  # I
             (4, 14, -28, 28, ALL), (34, 44, -28, 28, ALL), (14, 34, 18, 28, ALL & ~L & ~R),
             (14, 34, -5, 5, ALL & ~L & ~R), (14, 34, -28, -18, ALL & ~L & ~R),             # 8
             (52, 62, -28, 28, ALL), (62, 92, 18, 28, ALL & ~L), (62, 82, -5, 5, ALL & ~L & ~R),
             (62, 82, -28, -18, ALL & ~L & ~R), (82, 92, -28, 5, ALL)]                       # 6
    verts, corner = [], []
    for a, b, c, d, m in boxes:
        row = []
        for k in range(8):
            v = (xi(b) if k & 1 else xi(a), yi(d) if k & 2 else yi(c), 1 if k & 4 else 0)
            if v not in verts: verts.append(v)
            row.append(verts.index(v))
        corner.append(row)
    t = ['LG_NX equ %d' % len(X), 'LG_NB equ %d' % len(boxes), 'LG_NV equ %d' % len(verts),
         'LGXS:', db([v & 255 for v in X]), 'LGYS:', db([v & 255 for v in Y]), 'LGZS:', db([-9 & 255, 9])]
    t += ['LGBOX:  ; faces de chaque pave'] + [db([m]) for a, b, c, d, m in boxes]
    t += ['LGBV:   ; sommets (uniques) des 8 coins de chaque pave'] + [db(r) for r in corner]
    # faces : coins (bit 0 x, bit 1 y, bit 2 z) et direction de la normale (0 +x, 1 -x, 2 +y, 3 -y, 4 +z, 5 -z)
    t += ['LGFACE:', db([0, 1, 3, 2, 5, 4, 6, 7, 5, 4, 0, 2, 6, 4, 1, 1, 5, 7, 3, 0, 0, 4, 5, 1, 3, 2, 3, 7, 6, 2])]
    # chaque sommet : somme des contributions de la grille, puis projection (LGPROJ1)
    # projection orthogonale : la grille est deja a l'echelle de l'ecran ; x = 64 + X, y = 27 - Y
    code = ['LGALLV:']
    for u, (i, j, k) in enumerate(verts):
        # sommes 8.8 (l'arrondi est dans LGXC) : x = 64 + X, y = 27 - Y, profondeur Z
        code += ['        ld hl,(LGXC+%d)' % (6 * i), '        ld de,(LGYC+%d)' % (6 * j), '        add hl,de',
                 '        ld de,(LGZC+%d)' % (6 * k), '        add hl,de', '        ld e,h', '        ld a,h', '        rla',
                 '        sbc a,a', '        ld d,a', '        ld hl,64', '        add hl,de', '        ld (LGU+%d),hl' % (4 * u)]
        code += ['        ld hl,(LGXC+%d)' % (6 * i + 2), '        ld de,(LGYC+%d)' % (6 * j + 2), '        add hl,de',
                 '        ld de,(LGZC+%d)' % (6 * k + 2), '        add hl,de', '        ld e,h', '        ld a,h', '        rla',
                 '        sbc a,a', '        ld d,a', '        ld hl,27', '        or a', '        sbc hl,de', '        ld (LGU+%d),hl' % (4 * u + 2)]
        code += ['        ld hl,(LGXC+%d)' % (6 * i + 4), '        ld de,(LGYC+%d)' % (6 * j + 4), '        add hl,de',
                 '        ld de,(LGZC+%d)' % (6 * k + 4), '        add hl,de', '        ld a,h', '        ld (LGUZ+%d),a' % u]
    code.append('        ret')
    t += code
    t += ['LGREC:  ; 118 x 128 / k, k = distance + profondeur', db([min(255, round(118 * 128 / k)) if k else 255 for k in range(512)])]
    t += ['        align 256', 'LGSREC: ; etoiles : 2048 / z', db([min(255, round(2048 / z)) if z else 255 for z in range(256)])]
    return '\n'.join(t) + '\n'


def gen_plasma():
    t = ['        align 256', 'PLS16:', db([round(8 + 8 * math.sin(2 * math.pi * i / 256)) for i in range(256)]),
         'PLS8:', db([round(4 + 4 * math.sin(2 * math.pi * i / 256)) for i in range(256)]),
         'PLPAL:', db([round(6 - 6 * math.cos(2 * math.pi * i / 32)) for i in range(256)])]
    return '\n'.join(t) + '\n'


def gen_feu():
    pal = []
    for t in range(256):
        b = min(1.0, t / 44.0)                      # clarte de 0 (froid, noir) a 1 (chaud, blanc)
        pal.append(12 - round(12 * (b ** 1.2)))
    rnd = random.Random(86)
    cool = [rnd.choice([0, 0, 1, 1, 1, 2, 2, 2, 3, 4]) for _ in range(256)]
    return '\n'.join(['        align 256', 'PALF:', db(pal), 'RNDF:', db(cool)]) + '\n'


def formes():
    """Les 6 formes du nuage de points : 256 points chacune, coordonnees entieres, rayon au plus 118."""
    F = []
    pts = []                                            # sphere (spirale de Fibonacci)
    for i in range(256):
        y = 1 - 2 * (i + 0.5) / 256
        r = math.sqrt(1 - y * y)
        a = i * math.pi * (3 - math.sqrt(5))
        pts.append((100 * r * math.cos(a), 100 * y, 100 * r * math.sin(a)))
    F.append(('SPHERE', pts))
    pts = []                                            # tore
    for i in range(16):
        for j in range(16):
            u, v = 2 * math.pi * i / 16, 2 * math.pi * (j + i * 0.5) / 16
            R = 72 + 32 * math.cos(v)
            pts.append((R * math.cos(u), 32 * math.sin(v), R * math.sin(u)))
    F.append(('TORE', pts))
    pts = []                                            # aretes d'un cube
    c = [(x, y, z) for x in (-62, 62) for y in (-62, 62) for z in (-62, 62)]
    ar = [(a, b) for a in range(8) for b in range(a + 1, 8) if sum(c[a][k] != c[b][k] for k in range(3)) == 1]
    for a, b in ar:
        for t in range(21):
            pts.append(tuple(c[a][k] + (c[b][k] - c[a][k]) * t / 21 for k in range(3)))
    pts += c[:256 - len(pts)]
    F.append(('CUBE', pts))
    pts = []                                            # double helice avec ses barreaux
    for i in range(96):
        a = 2 * math.pi * 2.5 * i / 96
        y = -100 + 200 * i / 95
        pts.append((46 * math.cos(a), y, 46 * math.sin(a)))
        pts.append((-46 * math.cos(a), y, -46 * math.sin(a)))
    for i in range(16):
        k = 6 * i + 3
        a = 2 * math.pi * 2.5 * k / 96
        y = -100 + 200 * k / 95
        for t in (-0.6, -0.2, 0.2, 0.6):
            pts.append((46 * t * math.cos(a), y, 46 * t * math.sin(a)))
    F.append(('HELICE', pts))
    px = []                                             # "TI-86" en relief
    for n, ch in enumerate('TI-86'):
        for r, row in enumerate(polices.GRANDE[ch]):
            for k, cc in enumerate(row):
                if cc == '#': px.append((n * 6 + k, r))
    pts = []
    zs = [-15, 15, -5, 5]
    for z in zs:
        for gx, gy in px:
            if len(pts) < 256: pts.append(((gx - 14) * 7.4, (3 - gy) * 7.4, z))
    while len(pts) < 256: pts.append(pts[len(pts) % len(px)])
    F.append(('TI-86', pts))
    pts = []                                            # vague
    for i in range(16):
        for j in range(16):
            x, z = (i - 7.5) * 10.5, (j - 7.5) * 10.5
            d = math.hypot(x, z)
            pts.append((x, 16 * math.cos(d / 12), z))
    F.append(('VAGUE', pts))
    out = []
    for nom, pts in F:
        assert len(pts) == 256, nom
        q = [tuple(int(round(v)) for v in p) for p in pts]
        assert max(math.sqrt(x * x + y * y + z * z) for x, y, z in q) <= 120, nom
        out.append((nom, q))
    return out


def gen_points():
    F = formes()
    t = ['        align 256', 'SHAPES:']
    for nom, q in F:
        for k in range(3): t.append(db([p[k] for p in q]))
    t.append('PTSZ:   ; echelle de chaque profondeur (page de projection 80h + s), pour 16 zooms')
    for z in range(16):
        K = 9000 * (24000 / 9000) ** (z / 15)
        t.append(db([0x80 + min(63, int(round(K / (500 + i - 128)))) for i in range(256)]))
    t.append('PTCLS:  ; classe de profondeur : 3 tout pres ... 0 au fond')
    t.append(db([3 if i - 128 < -66 else 2 if i - 128 < -10 else 1 if i - 128 < 48 else 0 for i in range(256)]))
    t.append('PXT:    ; octet de x, puis bit de x')
    t.append(db([x >> 3 for x in range(128)] + [0x80 >> (x & 7) for x in range(128)]))
    t.append('PTROW:')
    t += ['        ld a,h\n        ld (bc),a\n        inc c\n        add hl,de'] * 256
    t.append('        ret')
    t.append('PTNAMES:' + ''.join('\n        dw PTN%d' % i for i in range(len(F))))
    for i, (nom, q) in enumerate(F): t.append('PTN%d:   db "%s",0' % (i, nom))
    return '\n'.join(t) + '\n'


def projections():
    """Page de ROM : ligne s (0 a 63), colonne x (octet signe) : x * s / 128 arrondi."""
    b = bytearray()
    for sc in range(64):
        for v in range(256):
            x = v - 256 if v >= 128 else v
            b.append(int(math.floor(x * sc / 128 + 0.5)) & 255)
    return bytes(b)


GENERIQUE = ["TI-86", "LA DEMO", "", "TOUT EST CALCULE", "EN DIRECT PAR LE Z80", "A 6 MHZ", "", "4 NIVEAUX DE GRIS",
             "PAR PERSISTANCE", "DE L'ECRAN", "", "LOGO EN RELIEF", "BOULES", "PLASMA",
             "FEU", "NUAGE DE POINTS", "VOL EN MONTAGNE", "", "", "DIOLUM.FR", "", "", "ENTER : ON REPART"]


def gen_fin():
    t = ['        align 256', 'FNREC:  ; etoiles : 2048 / z', db([min(255, round(2048 / z)) if z else 255 for z in range(256)])]
    fade = []
    for i in range(256):
        y = i - 8
        fade.append(2 if y < 0 or y > 56 else 1 if y < 6 or y > 50 else 0)
    t += ['FNFADE: ; gris du texte selon la ligne + 8', db(fade), 'FNTXT:']
    for l in GENERIQUE:
        assert len(l) <= 21 and all(32 <= ord(c) < 96 for c in l), l
        t.append('        db "%s",0' % l if l else '        db 0')
    t.append('        db 0FFh')
    return '\n'.join(t) + '\n'


VOL_Z = [7, 8, 9, 10, 11, 13, 15, 17, 19, 21, 25, 29, 33, 37, 41, 49, 57, 65, 73, 81]
VOL_PLANE = [(4, [(-26, 0), (26, 0), (24, 3), (-24, 3)]), (4, [(-10, -3), (10, -3), (9, -1), (-9, -1)]),
             (6, [(-4, -3), (4, -3), (5, 1), (3, 5), (-3, 5), (-5, 1)]), (1, [(-2, -3), (2, -3), (1, -5), (-1, -5)]),
             (6, [(-1, -3), (1, -3), (1, -11), (0, -11)]), (0, [(-1, 1), (1, 1), (1, 3), (-1, 3)])]


VOL_W6 = 11                                             # niveau de l'eau (hauteurs sur 6 bits)
VOL_N1, VOL_N2, VOL_N3 = 22, 30, 38                     # prairie, foret, rocher, puis neige
VOL_SUN = (-0.9, -0.3, 0.8)                             # direction du soleil
VOL_OMBRE = (1.1, 0.92, 0.7)                            # seuils : soleil, plat, ombre, ombre franche


def terrain64():
    """Carte de base du vol : 64 x 64 hauteurs sur 6 bits (11 a 63), periodique : des collines basses, une douzaine
    de montagnes coniques entaillees d'aretes, l'eau dans les creux. Le Z80 l'agrandit en 128 x 128 et l'ombre."""
    import numpy as np
    n = 64
    rng = np.random.default_rng(6)
    fx = np.fft.fftfreq(n)[:, None]
    fy = np.fft.fftfreq(n)[None, :]
    f = np.hypot(fx, fy)
    f[0, 0] = 1

    def bande(lo, hi):
        spec = (rng.normal(size=(n, n)) + 1j * rng.normal(size=(n, n))) * ((f >= lo) & (f < hi)) / f
        h = np.real(np.fft.ifft2(spec))
        return h / np.abs(h).max()
    yy, xx = np.mgrid[0:n, 0:n]
    base = bande(0.0, 0.06) * 0.5 + 0.5
    arete = 1 - np.abs(bande(0.04, 0.12))
    h = 0.38 * base
    for k in range(12):
        cx, cy = rng.uniform(0, n, 2)
        r = rng.uniform(6, 11)
        a = rng.uniform(0.5, 1.0)
        dx = (xx - cx + n / 2) % n - n / 2
        dy = (yy - cy + n / 2) % n - n / 2
        m = np.clip(1 - np.hypot(dx, dy) / r, 0, 1) ** 1.3 * a * (0.55 + 0.45 * arete)
        h = np.maximum(h, 0.38 * base * 0.6 + m)
    h = (h - h.min()) / (h.max() - h.min())
    lac = 0.10
    x = np.clip((h - lac) / (1 - lac), 0, 1)
    H = np.where(h < lac, VOL_W6, np.round(VOL_W6 + 1 + 51 * x)).clip(VOL_W6, 63).astype(int)
    return bytes(H.reshape(-1).tolist())


def vol_couleur(h, s, fog):
    """Couleur d'une case (0 blanc a 12 noir) : eau noire ; prairie, foret, rocher, neige selon la hauteur, plus
    claire au soleil (s = 0) et plus sombre a l'ombre (s = 2 et 3) ; la brume rapproche du gris clair (3), moins sur
    l'eau."""
    if h <= VOL_W6:
        c, f = 12, fog * 0.5
    else:
        f = fog
        base = 9 if h < VOL_N1 else 8 if h < VOL_N2 else 7 if h < VOL_N3 else 2
        c = max(0, min(12, base + (-5, -2, 2, 3)[s]))
    return int(round(c + (3 - c) * f))


def vshd():
    """Table d'ombrage : indice 16 qx + qy (pentes en x et en y, 8 = plat) -> ombre x 64. La pente est mesuree sur
    8 cases : d = h(x + 4) - h(x - 4), q = (d + 2) / 4 + 8, soit a peu pres une unite de hauteur par case et par pas
    de q. Le soleil vient d'un cote : les pentes tournees vers lui sont claires, les autres sombres."""
    sx, sy, sz = VOL_SUN
    m = math.sqrt(sx * sx + sy * sy + sz * sz); sx, sy, sz = sx / m, sy / m, sz / m
    out = []
    for qx in range(16):
        for qy in range(16):
            gx, gy = qx - 8, qy - 8
            r = (-gx * sx - gy * sy + sz) / math.sqrt(gx * gx + gy * gy + 1) / sz
            a, b, c = VOL_OMBRE
            s = 0 if r >= a else 1 if r >= b else 2 if r >= c else 3
            out.append(s << 6)
    return out


def carte128(base):
    """Ce que font VEXPAND puis VSHADE sur la calculatrice (sert aux essais et aux apercus)."""
    b = [list(base[64 * r:64 * r + 64]) for r in range(64)]
    m = []
    for y in range(128):
        r0, r1 = y >> 1, ((y >> 1) + 1) & 63
        t = b[r0] if y % 2 == 0 else [(b[r0][c] + b[r1][c]) >> 1 for c in range(64)]
        t = t + [t[0]]
        row = []
        for c in range(64):
            row += [t[c], (t[c] + t[c + 1]) >> 1]
        m.append(row)
    sh = vshd()
    q = lambda d: max(0, min(15, ((d + 2) >> 2) + 8))
    out = []
    for y in range(128):
        for x in range(128):
            gx = m[y][(x + 4) & 127] - m[y][(x - 4) & 127]
            gy = m[(y + 4) & 127][x] - m[(y - 4) & 127][x]
            out.append(m[y][x] | sh[q(gx) * 16 + q(gy)])
    return bytes(out)


def gen_vol(prg=False):
    t = []
    if prg:
        t += ['        align 256', 'VTR:    ds 1280                 ; tables T des 20 pas (4 par page, 64 hauteurs chacune)']
    t.append('VZT:    ; pour chaque pas : distance nominale (8.8), bande x 2, page et position (+ 8) de sa table T')
    for i, z in enumerate(VOL_Z):
        t.append('        dw %d' % (z * 256))
        t.append('        db %d,(VTR >> 8) + %d,%d' % ((i // 5) * 2, i // 4, (i % 4) * 64 + 8))
    t.append('VNZ     equ %d' % len(VOL_Z))
    t.append('RZ:     ; k = 20 x 256 / z (8.8) pour z = n / 16, n de 96 a 1296')
    rz = [int(round(81920 / (n + 0.5))) for n in range(96, 1297)]
    for j in range(0, len(rz), 16):
        t.append('        dw ' + ','.join(str(v) for v in rz[j:j + 16]))
    t.append('        align 256')
    t.append('VCOL:   ; couleur (0 blanc a 12 noir) selon la hauteur et l\'ombre, 4 brumes de plus en plus fortes')
    for fog in (0, 0.25, 0.45, 0.65):
        t.append(db([vol_couleur(b & 63, b >> 6, fog) for b in range(256)]))
    t.append('VSHD:   ; ombre (bits 7 et 6) selon les pentes : indice 16 qx + qy')
    t.append(db(vshd()))
    t.append('R64:    ; 64 v sur 16 bits : octets bas, puis octets hauts')
    t.append(db([(64 * v) & 255 for v in range(256)]))
    t.append(db([(64 * v) >> 8 for v in range(256)]))
    t.append('VSKY:   ; ciel, de la ligne 0 a 31 : blanc')
    t.append(db([0] * 32))
    t.append('VPLT:   ; avion tourne : un jeu de polygones par roulis (roulis + 48) / 4, angle (roulis / 2) pas sur 256')
    t.append('        dw ' + ','.join('VPL%d' % k for k in range(25)))
    for k in range(25):
        ang = (k * 4 - 48) / 2 * 2 * math.pi / 256
        c, sn = math.cos(ang), math.sin(ang)
        out = []
        for shade, pts in VOL_PLANE:
            out += [shade, len(pts)]
            for x, y in pts:
                out += [int(round(64 + x * c - y * sn)), int(round(47 + x * sn + y * c))]
        t.append('VPL%d:' % k)
        t.append(db(out + [255]))
    # VTU : remplissage rapide d'une table T, hauteurs 8 a 63, deroule ; un saut vers VZERO apres chaque groupe de 16
    t.append('VTU:    ; T = H, HL -= DE, pour les hauteurs 8 a 63 (BC : la table, retenue nulle a l\'entree)')
    n = 56
    for j in range(n):
        g = j // 16
        t += ['        ld a,h', '        ld (bc),a', '        inc c']
        if j < n - 1:
            t += ['        sbc hl,de', '        jr c,VZ%d' % g]
        if j % 16 == 15 and j < n - 1:
            t += ['        jr $+5', 'VZ%d:    jp VZERO' % g]
    t += ['        ret', 'VZ%d:    jp VZERO' % ((n - 2) // 16)]
    t.append('VRAY:   ; un rayon : %d pas, longueur doublee tous les 5 pas (sauf si p le demande, voir VSLICE)' % len(VOL_Z))
    for i in range(len(VOL_Z)):
        if i and i % 5 == 0:
            t += ['        ld a,(vaP+2)', '        and %d' % (1 << (i // 5 - 1)), '        jr z,$+10',
                  '        or a', '        sbc hl,de', '        exx', '        or a', '        sbc hl,de', '        exx',
                  '        ex de,hl', '        add hl,hl', '        ex de,hl', '        exx', '        ex de,hl', '        add hl,hl',
                  '        ex de,hl', '        exx']
        t += ['        add hl,de', '        ld a,h', '        add a,a', '        exx', '        add hl,de', '        ld c,a', '        ld a,h',
              '        rra', '        rr c', '        and 3Fh', '        or 80h', '        ld b,a', '        ld a,(bc)', '        exx',
              '        ld ixl,a', '        and 63']
        if i % 4: t.append('        or %d' % ((i % 4) * 64))
        t += ['        ld c,a', '        ld b,(VTR >> 8) + %d' % (i // 4), '        ld a,(bc)',
              '        cp iyl', '        jr nc,$+11', '        ld c,ixl', '        ld b,(VCOL >> 8) + %d' % (i // 5),
              '        call FILLV', '        jr $+4', '        inc iyh']
    t += ['        ld a,(vTOPU)            ; fin du rayon : trait noir en haut de la case du haut du terrain (ligne du ciel)',
          '        add a,32', '        cp iyl', '        jr z,$+9', '        ld hl,(vPTOP)', '        xor a', '        call VEDGE']
    t.append('VCOLEND:')
    t.append('        ret')
    if not prg:
        t.append('VBASE:  ; carte de base 64 x 64 (hauteurs sur 6 bits), recopiee en B000h de la page de la carte')
        t.append(db(list(terrain64())))
    return '\n'.join(t) + '\n'


GENS = {'LOGO': gen_logo, 'PLASMA': gen_plasma, 'FEU': gen_feu, 'POINTS': gen_points, 'FIN': gen_fin, 'VOL': gen_vol}


def prepare(prg):
    """Sources du noyau (noyau.asm, traces.asm) pour la ROM ou le programme, avec le code deroule engendre."""
    src = variante(open(os.path.join(ICI, 'noyau.asm'), encoding='utf-8').read(), prg)
    src = src.replace(';@ PUSH64', '\n'.join(['        push bc'] * 64))
    m32 = []
    for i in range(16):
        m32 += ['        add hl,hl', '        rl e', '        rl d', '        jr nc,$+6', '        add hl,bc', '        jr nc,$+3', '        inc de']
    src = src.replace(';@ MUL32STEPS', '\n'.join(m32))
    d32 = []
    for i in range(16):
        d32 += ['        sla e', '        rl d', '        adc hl,hl', '        jr c,.ov%d' % i, '        sbc hl,bc', '        jr nc,.k%d' % i,
                '        add hl,bc', '        jr .n%d' % i, '.ov%d:   or a' % i, '        sbc hl,bc', '.k%d:    inc e' % i, '.n%d:' % i]
    src = src.replace(';@ DIV32STEPS', '\n'.join(d32))
    tr = variante(open(os.path.join(ICI, 'traces.asm'), encoding='utf-8').read(), prg).replace(';@ LINELOOPS', lignes()).replace(';@ SOLIDROWS', pleines())
    return src, tr


def main():
    sortie = sys.argv[1] if len(sys.argv) > 1 else os.path.join(ICI, 'demo86.rom')
    src, tr = prepare(False)
    parts = [p for p in PARTIES if os.path.exists(os.path.join(ICI, p[0]))]
    if os.environ.get('ESSAI'): parts = [('essai.asm', 'ESSAI')] + parts
    head = ['NSCENES equ %d' % len(parts)]
    tab = ['SCENETAB:'] + ['        db %s_BANK\n        dw %s_INIT\n        dw %s_FRAME\n        dw %s_HELP\n        db 0' % (n, n, n, n) for f, n in parts]
    full = '\n'.join(head) + '\n' + src + '\n' + tr + '\n' + '\n'.join(tab) + '\n' + tables()
    for f, n in parts:
        full += '\n' + variante(open(os.path.join(ICI, f), encoding='utf-8').read(), False)
        if n in GENS: full += GENS[n]()
    open(os.path.join(ICI, 'demo86_gen.asm'), 'w', encoding='utf-8').write(full)
    a, out = z80asm.assemble(full, ICI)
    rom = bytearray(b'\xff' * 262144)
    rom[PROJPAGE * 16384:(PROJPAGE + 1) * 16384] = projections()
    used = {}
    for k, v in out.items():
        bank, addr = k >> 16, k & 0xFFFF
        if bank == 0:
            assert addr < 0x4000, 'page 0 : adresse %04Xh hors de 0000h-3FFFh' % addr
        else:
            assert 0x4000 <= addr < 0xC000, 'page %d : adresse %04Xh hors de 4000h-BFFFh' % (bank, addr)
            assert bank != PROJPAGE, 'la page %d est reservee aux tables' % bank
        rom[bank * 16384 + (addr & 0x3FFF)] = v
        used[bank] = used.get(bank, 0) + 1
    open(sortie, 'wb').write(rom)
    with open(os.path.join(ICI, 'demo86.lst'), 'w') as f:
        for n, v in sorted(a.sym.items(), key=lambda kv: (a.banksym.get(kv[0], 0), kv[1])):
            f.write('%X:%04X %s\n' % (a.banksym.get(n, 0), v & 0xFFFF, n))
    fin0 = max(k & 0xFFFF for k in out if k >> 16 == 0)
    print('page 0 : %d octets (fin en %04Xh) ; ' % (used.get(0, 0), fin0) +
          ', '.join('page %d : %d octets' % (b, n) for b, n in sorted(used.items()) if b) + ' ; %d parties' % len(parts))


if __name__ == '__main__':
    main()
