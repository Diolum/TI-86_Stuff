"""Désassemblage complet de la ROM TI-86 (16 pages de 16 Ko) avec appels inter-pages, étiquettes, ports et chaînes."""
import sys, re, collections, pickle
sys.path.insert(0, '.')
from z80 import dis
ROM = open('ti86v16_flash.rom', 'rb').read()
PORTS = {0: 'LCD : adresse de la memoire ecran', 1: 'clavier', 2: 'contraste', 3: 'interruptions, touche ON, ecran', 4: 'alimentation et horloge', 5: 'page memoire en 4000h', 6: 'page memoire en 8000h', 7: 'port link'}
def foff(page, a): return a if a < 0x4000 else page * 0x4000 + (a - 0x4000)
def pg_of(page, a): return 0 if a < 0x4000 else page
code = {}      # offset fichier -> (longueur, texte, cibles [(page, adr)], fin, note)
data_inline = set(); xref = collections.defaultdict(set); far = {}
def run(seeds):
    todo = list(seeds)
    while todo:
        page, a = todo.pop()
        while True:
            if not (0 <= a < 0x8000) or (a >= 0x4000 and page == 0): break
            o = foff(page, a)
            if o in code or o in data_inline or o >= len(ROM) - 3: break
            try: l, t, tg, end = dis(ROM, o, a - o)
            except Exception: break
            if any((o + k) in code or (o + k) in data_inline for k in range(1, l)): break
            note = ''; T = []
            if t in ('CALL 28EE', 'CALL 291B'):
                ta = ROM[o + 3] | (ROM[o + 4] << 8); tp = ROM[o + 5]
                for k in range(3, 6): data_inline.add(o + k)
                if tp < 16 and ta < 0x8000:
                    note = 'appel inter-pages -> %02X:%04X' % (tp, ta); T.append((tp if ta >= 0x4000 else 0, ta)); far[o] = (tp, ta)
                end = True; l += 3
            else:
                for x in tg:
                    if x < 0x4000: T.append((0, x))
                    elif x < 0x8000 and page: T.append((page, x))
            code[o] = (l, t, T, end, note)
            for tp, ta in T:
                xref[foff(tp, ta)].add(o); todo.append((tp, ta))
            if end: break
            a += l
def printable(o):
    n = 0
    while o + n < len(ROM) and 32 <= ROM[o + n] < 127: n += 1
    return n
if __name__ == '__main__':
    seeds = [(0, v) for v in (0, 8, 0x10, 0x18, 0x20, 0x28, 0x30, 0x38, 0x66)] + [(15, 0x4000)]
    for m in re.finditer(b'\xcd(\xee\x28|\x1b\x29)', ROM):
        o = m.start(); ta = ROM[o + 3] | (ROM[o + 4] << 8); tp = ROM[o + 5]
        if tp < 16 and 0x4000 <= ta < 0x8000: seeds.append((tp, ta))
    run(seeds); n1 = len(code)
    # code qui suit du code : départ juste après une fin de flux, si ce n'est pas un texte
    for _ in range(40):
        ends = sorted(o + v[0] for o, v in code.items() if v[3]); new = []
        for o in ends:
            if o in code or o in data_inline or o >= len(ROM) - 4 or ROM[o] in (0xFF, 0x00) or printable(o) >= 4: continue
            page = o // 0x4000; a = o if page == 0 else 0x4000 + o % 0x4000; new.append((page, a))
        before = len(code); run(new)
        if len(code) == before: break
    cov = sum(v[0] for v in code.values()); print('instructions', n1, '->', len(code), '; octets de code', cov, 'sur', len(ROM), '; appels inter-pages', len(far))
    pickle.dump({'code': code, 'xref': dict(xref), 'far': far, 'inline': data_inline}, open('./dis.pkl', 'wb'))
    # écriture des listings
    for page in range(16):
        out = ['; TI-86, ROM prototype 1.6 avec chargeur flash : page %02X (fichier %05X a %05X)' % (page, page * 0x4000, page * 0x4000 + 0x3FFF), '; adresses CPU : %s' % ('0000h a 3FFFh, toujours visible' if page == 0 else '4000h a 7FFFh quand le port 5 vaut %02Xh' % page), '']
        o = page * 0x4000; endp = o + 0x4000
        while o < endp:
            a = o if page == 0 else 0x4000 + o % 0x4000
            if o in code:
                l, t, T, end, note = code[o]
                if o in xref: out.append('L%02X_%04X:' % (page, a) + ('' if len(xref[o]) > 6 else '      ; appele depuis ' + ', '.join('%05X' % x for x in sorted(xref[o]))))
                c = note; m = re.match(r'(OUT|IN) .*\((0[0-7])\)', t)
                if m: c = ('ecriture ' if m.group(1) == 'OUT' else 'lecture ') + 'port %d : %s' % (int(m.group(2), 16), PORTS[int(m.group(2), 16)])
                out.append('  %04X  %-14s %-22s%s' % (a, ROM[o:o + l].hex(), t, ('; ' + c) if c else '')); o += l
                if end: out.append('')
            else:
                n = printable(o)
                if n >= 4: out.append('  %04X  DB "%s"' % (a, ROM[o:o + n].decode('ascii').replace('"', "'"))); o += n
                else:
                    k = o
                    while k < endp and k not in code and k - o < 16 and (printable(k) < 4 or k == o): k += 1
                    if ROM[o:endp].count(0xFF) == endp - o: out.append('  %04X  ; %d octets FFh (vide)' % (a, endp - o)); o = endp
                    else: out.append('  %04X  DB %s' % (a, ','.join('%02X' % x for x in ROM[o:k]))); o = k
        open('./asm/page_%02X.asm' % page, 'w').write('\n'.join(out) + '\n')
