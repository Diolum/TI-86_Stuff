#!/usr/bin/env python3
"""Construit la demo en programme assembleur de la TI-86 : DEMO86 (programme, lance par Asm(DEMO86)) et DEMO86D
(chaine de donnees : noyau et parties compresses).

Usage : python3 build_prg.py [dossier de sortie]
Ecrit DEMO86.86p, DEMO86D.86s et DEMO86.86g (les deux variables dans un seul fichier), et prg_gen/ (sources
assembles, tables des symboles).

Memoire du programme : voir prg_debut.asm. Le noyau garde ce qui sert a tout le monde ; les sections de traces.asm
qui ne servent qu'a quelques parties (traits, polygones, disques, rotations, points, perspective, cases) sont
assemblees avec chacune de ces parties, dans sa page A.
"""
import os, re, sys
ICI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, ICI)
import z80asm, build, lz86


# sections de traces.asm (titre de la regle) qui restent dans le noyau ; les autres sont des bibliotheques
NOYAU_TRACES = {'debut', 'reglage des traits', 'texte'}
LIBS = {
    'TRAITS': (['traits'], []),
    'POLY': (['polygones convexes'], ['RCPT']),
    'DISQ': (['disques et boules'], ['DISQUES']),
    'ROT': (['rotations 3D'], []),
    'ROT16': (['rotations fines'], ['SIN16']),
    'PTS': (['points'], []),
    'PERSP': (['perspective'], []),
    'CASES': (['cases de 2 x 2 points'], ['CASES']),
}
PART_LIBS = {
    'LOGO': ['POLY', 'ROT', 'ROT16', 'PTS', 'PERSP'],
    'BOULES': ['TRAITS', 'POLY', 'DISQ', 'ROT', 'ROT16', 'PERSP'],
    'PLASMA': ['CASES'],
    'FEU': ['CASES'],
    'POINTS': ['ROT'],
    'VOL': ['CASES', 'POLY'],
    'FIN': ['PTS', 'PERSP'],
}
NOYAU_TABLES = ['GTAB', 'SINTAB', 'MASKS', 'XT', 'SHADEPAT', 'FONTS']
LIMITE = {'POINTS': 0x7000}                                              # PTAB des points en 7000h
NOYAU_MAX = 0xE000                                                       # cases en E000h, pile EE00h a EFFFh


def sections(texte):
    """Decoupe traces.asm aux regles '; ----- titre' : {titre: texte}, 'debut' pour ce qui precede la premiere."""
    morceaux = re.split(r'(?m)^(; -{30,}[^\n]*)\n', texte)
    out = {'debut': morceaux[0]}
    for i in range(1, len(morceaux), 2):
        out[morceaux[i].strip('; -').strip()] = morceaux[i] + '\n' + morceaux[i + 1]
    return out


def octets(out, debut, fin):
    """Octets assembles de debut a fin (exclu), toutes pages confondues ; 0 la ou rien n'est ecrit."""
    d = {k & 0xFFFF: v for k, v in out.items() if debut <= (k & 0xFFFF) < fin}
    if not d: return b''
    hi = max(d) + 1
    return bytes(d.get(a, 0) for a in range(debut, hi))


def equs(sym):
    return '\n'.join('%s equ %d' % (n, v & 0xFFFF) for n, v in sorted(sym.items()) if '.' not in n) + '\n'


def assemble(texte, nom, dossier):
    open(os.path.join(dossier, nom + '.asm'), 'w', encoding='utf-8').write(texte)
    a, out = z80asm.assemble(texte, ICI)
    with open(os.path.join(dossier, nom + '.lst'), 'w') as f:
        for n, v in sorted(a.sym.items(), key=lambda kv: kv[1] & 0xFFFF):
            f.write('%04X %s\n' % (v & 0xFFFF, n))
    return a, out


def db_lignes(data):
    return '\n'.join('        db ' + ','.join(str(b) for b in data[i:i + 16]) for i in range(0, len(data), 16)) + '\n'


def main():
    sortie = sys.argv[1] if len(sys.argv) > 1 else os.path.join(ICI, 'prg')
    gen = os.path.join(ICI, 'prg_gen')
    os.makedirs(sortie, exist_ok=True); os.makedirs(gen, exist_ok=True)
    parts = [(f, n) for f, n in build.PARTIES]
    src, tr = build.prepare(True)
    secs = sections(tr)
    inconnues = set(secs) - NOYAU_TRACES - {s for l in LIBS.values() for s in l[0]}
    assert not inconnues, 'sections sans destination : %s' % inconnues
    tabs = dict(build.blocs_tables())
    lire = lambda f: open(os.path.join(ICI, f), encoding='utf-8').read()

    # routine de sortie (7E00h, sans symbole du noyau autre que les parametres, d'adresse fixe)
    prm = '\n'.join(l for l in lire('prg_debut.asm').split('\n') if 'org 0C8C8h' not in l and 'jp INT' not in l)
    a_x, out_x = assemble(prm + '\n' + lire('prg_sortie.asm'), 'sortie', gen)
    xstub = octets(out_x, 0x7E00, 0x8000)

    def noyau(scenetab):
        t = src.replace(';@ PRGDEBUT', lire('prg_debut.asm'))
        t = 'NSCENES equ %d\n' % len(parts) + t
        t += '\n' + ''.join(secs[s] for s in ['debut', 'reglage des traits', 'texte'])
        t += '\nSCENETAB:\n' + scenetab + '\n'
        t += ''.join(tabs[n] for n in NOYAU_TABLES)
        t += lire('prg_noyau.asm').replace(';@ XSTUB', db_lignes(xstub))
        return t

    # 1. noyau avec une table des parties provisoire (meme taille), pour connaitre ses symboles
    provisoire = '\n'.join('        db 0\n        dw 0\n        dw 0\n        dw 0\n        db 0' for _ in parts)
    a_k, out_k = assemble(noyau(provisoire), 'noyau1', gen)
    ksym = {n: v for n, v in a_k.sym.items() if '.' not in n}

    # 2. parties : symboles du noyau + partie + tables engendrees + bibliotheques, en 4000h
    images, adresses = [], {}
    for i, (f, n) in enumerate(parts):
        t = build.variante(lire(f), True)
        t = re.sub(r'\bld a,(SPRP|VOLMAP|PROJPAGE)\b', 'ld a,(vPAGEB)', t)
        if n == 'FEU':
            t = 'FWORK   equ 8000h               ; programme : travail du feu dans la page B\n' + re.sub(r'\bWORK\b', 'FWORK', t)
        if n in build.GENS:
            t += build.GENS[n](prg=True) if n == 'VOL' else build.GENS[n]()
        for l in PART_LIBS.get(n, []):
            secs_l, tabs_l = LIBS[l]
            t += '\n' + ''.join(secs[s] for s in secs_l) + ''.join(tabs[x] for x in tabs_l)
        a_p, out_p = assemble(equs(ksym) + t, 'partie_' + n.lower(), gen)
        img = octets(out_p, 0x4000, 0x8000)
        fin = 0x4000 + len(img)
        assert fin <= LIMITE.get(n, 0x7E00), '%s : image jusqu\'en %04Xh, au-dela de %04Xh' % (n, fin, LIMITE.get(n, 0x7E00))
        images.append(img)
        adresses[n] = (a_p.sym[n + '_INIT'], a_p.sym[n + '_FRAME'], a_p.sym[n + '_HELP'])
        print('%-7s %5d octets en page A (fin %04Xh)' % (n, len(img), fin))

    # images de page B : projections des points, carte de base du vol
    pages_b = {'POINTS': (0x8000, build.projections()), 'VOL': (0xB000, build.terrain64())}
    entrees = []                                   # (destination, donnees)
    entrees.append(None)                           # 0 : noyau, plus bas
    for i, img in enumerate(images): entrees.append((0x4000, img))
    idx_b = {}
    for n, (dest, data) in pages_b.items():
        idx_b[n] = len(entrees); entrees.append((dest, data))

    # 3. noyau avec la vraie table des parties : memes symboles
    vraie = '\n'.join('        db %d\n        dw %d\n        dw %d\n        dw %d\n        db %d' % (
        1 + i, adresses[n][0], adresses[n][1], adresses[n][2], idx_b.get(n, 255)) for i, (f, n) in enumerate(parts))
    a_k2, out_k2 = assemble(noyau(vraie), 'noyau', gen)
    for n, v in ksym.items():
        assert a_k2.sym.get(n) == v, 'le noyau a bouge : %s' % n
    kimg = octets(out_k2, 0xC700, 0x10000)
        # le noyau ne doit pas deborder sur la pile
    assert 0xC700 + len(kimg) <= NOYAU_MAX, 'noyau jusqu\'en %04Xh' % (0xC700 + len(kimg))
    entrees[0] = (0xC700, kimg)
    print('noyau   %5d octets en page 0 (C700h a %04Xh)' % (len(kimg), 0xC700 + len(kimg)))

    # 4. variable de donnees : "D86", version, annuaire, images compressees
    blocs = [lz86.compresse(d) for dest, d in entrees]
    for (dest, d), c in zip(entrees, blocs): assert lz86.decompresse(c, len(d)) == d
    tete = 4 + 6 * len(entrees)
    contenu = bytearray(b'D86\x01')
    pos = tete
    for (dest, d), c in zip(entrees, blocs):
        contenu += bytes((pos & 255, pos >> 8, len(d) & 255, len(d) >> 8, dest & 255, dest >> 8))
        pos += len(c)
    for c in blocs: contenu += c
    assert len(contenu) < 65000
    print('donnees %5d octets (%s)' % (len(contenu), ', '.join(str(len(c)) for c in blocs)))

    # 5. amorce : deuxieme etage (7E00h) puis premier etage (D748h)
    a_2, out_2 = assemble(equs(ksym) + lire('prg_etage2.asm'), 'etage2', gen)
    etage2 = octets(out_2, 0x7E00, 0x8000)
    s2prm = a_2.sym['S2PRM'] - 0x7E00
    t = lire('prg_amorce.asm').replace(';@ ETAGE2', db_lignes(etage2))
    t = 'S2PRMOFS equ %d\n' % s2prm + t
    a_1, out_1 = assemble(t, 'amorce', gen)
    prog = octets(out_1, 0xD748, 0x10000)
    assert 0xD748 + len(prog) < 0xF000
    print('DEMO86  %5d octets (D748h a %04Xh)' % (len(prog), 0xD748 + len(prog)))

    import ti86file
    vp = ti86file.program('DEMO86', prog)
    vd = ti86file.string('DEMO86D', contenu)
    ti86file.write(os.path.join(sortie, 'DEMO86.86p'), [vp], 'Demo TI-86, diolum.fr')
    ti86file.write(os.path.join(sortie, 'DEMO86D.86s'), [vd], 'Demo TI-86 : donnees')
    ti86file.write(os.path.join(sortie, 'DEMO86.86g'), [vp, vd], 'Demo TI-86 : programme et donnees')
    with open(os.path.join(gen, 'symboles.lst'), 'w') as f:
        for n, v in sorted(a_k2.sym.items(), key=lambda kv: kv[1] & 0xFFFF):
            f.write('%04X %s\n' % (v & 0xFFFF, n))


if __name__ == '__main__':
    main()
