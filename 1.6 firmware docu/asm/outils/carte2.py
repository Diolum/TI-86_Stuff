"""Suite de la carte : tables de pointeurs, code atteint par table, étiquettes de données."""
import sys, re, pickle, collections
sys.path.insert(0, '.')
from carte import *
from gaps import gaps_of
RX = re.compile(r'LD (HL|DE|BC|IX|IY),([0-9A-F]{4})$')
def data_refs(F):
    D = collections.defaultdict(set)
    for o, v in F.code.items():
        m = RX.match(v[1])
        if not m: continue
        x = int(m.group(2), 16); pg = pageof(o)
        if x < 0x100: continue
        if x < 0x4000: t = x
        elif x < 0x8000 and pg: t = foff(pg, x)
        else: continue
        if not F.owner[t] and ROM[t] != 0xFF or (not F.owner[t] and ROM[t:t + 2] != b'\xff\xff'): D[t].add(o)
    return D
def word_table(F, t, tables, minlen=3):
    """essaie de lire en t une table de mots pointant sur du code de la même page ou de la page 0"""
    pg = pageof(t); ent = []; o = t; known = 0
    while o + 1 < N and pageof(o + 1) == pg and not F.owner[o] and not F.owner[o + 1] and (o == t or o not in tables):
        w = ROM[o] | (ROM[o + 1] << 8)
        if w < 0x100 or w >= 0x8000: break
        if w >= 0x4000 and pg == 0: break
        tg = (0 if w < 0x4000 else pg, w); to = foff(*tg)
        if to in F.code: known += 1
        elif not local_ok(F, tg, 2): break
        if t <= to < o + 2: break      # une table ne pointe pas dans elle-même
        ent.append(tg); o += 2
    if len(ent) >= minlen or (len(ent) == 2 and known == 2): return ent
    return None
def far_table(F, t, minlen=3):
    pg = pageof(t); ent = []; o = t
    while o + 2 < N and pageof(o + 2) == pg and not any(F.owner[o + k] for k in range(3)):
        w = ROM[o] | (ROM[o + 1] << 8); p = ROM[o + 2]
        if not (0x4000 <= w < 0x8000 and 1 <= p <= 15): break
        tg = (p, w)
        if foff(*tg) not in F.code and not local_ok(F, tg, 2): break
        ent.append(tg); o += 3
    return ent if len(ent) >= minlen else None
MANUAL = [(3, 0x4A64, 30), (0xA, 0x5E43, 36), (3, 0x7510, 10)]
RXLD = re.compile(r'LD HL,([0-9A-F]{4})$')
SLOTS = {'LD (C1A7),HL', 'LD (C1A9),HL', 'LD (C1AB),HL', 'LD (C1AD),HL', 'LD (C1AF),HL', 'LD (C1B1),HL'}
def in_known(t):
    from carte3 import KNOWN
    for p, a, b, k, lab, first in KNOWN:
        if foff(p, a) <= t <= foff(p, b): return True
    return False
def callbacks(F):
    """adresses de code chargées dans HL puis confiées au filet d'erreur (CALL 0F41) ou à une case de routine de contexte (C1A7h à C1B1h),
    et routines nommées par les définitions de menus de la page 01h (octet d'options avec le bit 4)"""
    out = set()
    for o, v in list(F.code.items()):
        m = RXLD.match(v[1])
        if not m: continue
        nx = F.code.get(o + 3)
        if not nx: continue
        ok = nx[1] == 'CALL 0F41' or nx[1] in SLOTS
        mt = re.match(r'(CALL|JP) ([0-9A-F]{4})$', nx[1])
        if not ok and mt:
            # appel d'un trampoline JP (HL), ou d'une routine qui range HL dans une case de routine de contexte
            y = int(mt.group(2), 16); pg0 = pageof(o)
            if not (y >= 0x4000 and not pg0):
                q = foff(pg0 if y >= 0x4000 else 0, y)
                for _ in range(4):
                    v2 = F.code.get(q)
                    if not v2: break
                    if v2[1] == 'JP (HL)' or v2[1] in SLOTS: ok = True; break
                    q += v2[0]
        if not ok: continue
        x = int(m.group(1), 16); pg = pageof(o)
        if x < 0x100 or x >= 0x8000 or (x >= 0x4000 and not pg): continue
        out.add((0 if x < 0x4000 else pg, x))
    for i in range(140):
        d = ROM[foff(1, 0x4E68 + 2 * i)] | ROM[foff(1, 0x4E68 + 2 * i) + 1] << 8
        if 0x4000 <= d < 0x8000 and ROM[foff(1, d)] & 0x10:
            r = ROM[foff(1, d) + 1] | ROM[foff(1, d) + 2] << 8
            if 0x4000 <= r < 0x8000: out.add((1, r))
    # articles de menu de genre 4 (premier octet & 07h = 4) : une instruction JP vers la routine de l'article
    for i in range(140):
        d = ROM[foff(1, 0x4E68 + 2 * i)] | ROM[foff(1, 0x4E68 + 2 * i) + 1] << 8
        if not 0x4000 <= d < 0x8000 or ROM[foff(1, d)] & 0x10: continue
        c = ROM[foff(1, d) + 1]
        if c > 40: continue
        for k in range(c):
            ia = ROM[foff(1, d) + 2 + 2 * k] | ROM[foff(1, d) + 3 + 2 * k] << 8
            if ia < 0x100 or ia >= 0x8000: continue
            ip = 0 if ia < 0x4000 else 1; io = foff(ip, ia)
            if ROM[io] & 7 == 4 and ROM[io + 1] == 0xC3:
                out.add((ip, ia + 1))   # l'instruction JP de l'article est exécutée en place (00:04AFh : INC HL, JP (HL))
    from enreg0 import jp_targets
    for t in jp_targets(): out.add((0, t))
    return out
def grow(F, verbose=True):
    """tables de mots vers du code. Cas particulier : le descripteur de contexte, 6 pointeurs et 1 octet (13 octets)"""
    tables = {}; fartables = {}; desc = {}; fails = []
    # tables de sauts dont la base chargée par le code n'est pas le premier élément (indice = code du jeton)
    for pg, a, n in MANUAL:
        t = foff(pg, a); ent = []
        for i in range(n):
            w = ROM[t + 2 * i] | (ROM[t + 2 * i + 1] << 8); ent.append((0 if w < 0x4000 else pg, w))
        tables[t] = ent
        for tg in ent:
            if foff(*tg) not in F.code: F.commit(F.trial([tg], fails, weak=True), sure=False)
    for it in range(12):
        D = data_refs(F); n0 = sum(1 for x in F.owner if x); added = 0
        for tg in sorted(callbacks(F)):
            if foff(*tg) not in F.code:
                F.commit(F.trial([tg], fails, weak=True), sure=False); added += foff(*tg) in F.code
        for t in sorted(D):
            if t in tables or t in fartables or t in desc or F.owner[t] or in_known(t): continue
            ent = word_table(F, t, tables)
            if ent and len(ent) in (6, 7) and ROM[t + 12] < 0x40 and (len(ent) == 6 or foff(pageof(t), addr(t) + 13) in F.code or (t + 13) in D):
                ent = ent[:6]; desc[t] = ent
            elif ent: tables[t] = ent
            else:
                ent = far_table(F, t)
                if ent: fartables[t] = ent
            if ent:
                for tg in ent:
                    if foff(*tg) not in F.code: F.commit(F.trial([tg], fails, weak=True), sure=False)
                added += 1
        # descripteurs enchaînés : celui qui suit un descripteur
        for t in sorted(desc):
            u = t + 13
            if u in desc or u in tables or F.owner[u]: continue
            ent = word_table(F, u, tables)
            if ent and len(ent) in (6, 7) and ROM[u + 12] < 0x40:
                desc[u] = ent[:6]; added += 1
                for tg in ent[:6]:
                    if foff(*tg) not in F.code: F.commit(F.trial([tg], fails, weak=True), sure=False)
        n1 = sum(1 for x in F.owner if x)
        if verbose: print(' passe', it, ': tables', len(tables), ', descripteurs', len(desc), ', tables lointaines', len(fartables), ', code', n0, '->', n1)
        if not added: break
    return tables, fartables, desc, fails
if __name__ == '__main__':
    F, fails0, exported, accepted = pickle.load(open('travail/flow1.pkl', 'rb'))
    tables, fartables, desc, fails = grow(F)
    cov = sum(1 for x in F.owner if x)
    print('code', cov, '; entrees de tables', sum(len(v) for v in tables.values()), '+', sum(len(v) for v in fartables.values()), '; suites ecartees', len(fails))
    for p in range(16): print('page %02X : code %5d' % (p, sum(1 for x in F.owner[p * 0x4000:(p + 1) * 0x4000] if x)), end=' | ' if p % 4 != 3 else '\n')
    print('tables de mots :', ' '.join('%02X:%04X(%d)' % (pageof(t), addr(t), len(e)) for t, e in sorted(tables.items()))[:1800])
    print('tables lointaines :', ' '.join('%02X:%04X(%d)' % (pageof(t), addr(t), len(e)) for t, e in sorted(fartables.items()))[:600])
    print('ecartees :', ' '.join('%02X:%04X' % (pageof(a), addr(a)) for a, b in sorted(fails))[:600])
    print('descripteurs :', ' '.join('%02X:%04X' % (pageof(t), addr(t)) for t in sorted(desc)))
    pickle.dump((F, exported, accepted, tables, fartables, desc), open('travail/flow2.pkl', 'wb'))
