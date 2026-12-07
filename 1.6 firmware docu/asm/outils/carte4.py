"""Code non atteint par le parcours : récupération prudente dans les zones non typées, puis nouvelle recherche de tables."""
import sys, re, pickle, collections
sys.path.insert(0, '.')
from carte import *
from carte2 import grow
from carte3 import classify
import bisect
def spec_run(F, o, lo, hi, pending):
    """suite linéaire à partir de o, dans [lo, hi[ ; s'arrête en rejoignant une suite déjà candidate.
    Rend (instructions, nombre de liens vers du code connu, cibles à valider) ou None"""
    run = {}; q = o
    while True:
        if q in pending and run: break
        if q >= hi or F.owner[q]: return None
        try: l, t, T, end, far = F.step(q)
        except Exception: return None
        if q + l > hi or any(F.owner[q + k] for k in range(l)): return None
        m = re.match(r'LD \(([0-9A-F]{4})\),', t)
        if m and int(m.group(1), 16) < 0x8000: return None
        run[q] = (l, t, T, end, far)
        if end: break
        q += l
        if len(run) > 500: return None
    if implausible(run, True): return None
    hits = 0; inner = []
    for q, v in run.items():
        for tp, ta in v[2]:
            if ta >= 0x8000 or (ta >= 0x4000 and tp == 0): continue
            to = foff(tp, ta)
            if to in F.code: hits += 1
            elif to in run: pass
            elif F.owner[to]: return None            # vise le milieu d'une instruction connue
            else: inner.append(to)
    return run, hits, inner
def recover(F, seg):
    """code non atteint : suites candidates dans les zones non typées, validées ensemble.
    Une cible de saut l'emporte sur un découpage linéaire qui ne tombe pas dessus."""
    zones = sorted((o, o + n) for o, n, t, d in seg if t == 'data' and n >= 3); starts = [z[0] for z in zones]
    def zone_of(x):
        k = bisect.bisect_right(starts, x) - 1
        return zones[k] if k >= 0 and zones[k][0] <= x < zones[k][1] else None
    pending = {}; runs = []; byte_run = {}
    def add(run, inner, hits):
        rid = len(runs); runs.append((run, inner, hits))
        for q, v in run.items():
            pending[q] = v
            for k in range(v[0]): byte_run[q + k] = rid
        return rid
    def remove(rid):
        if runs[rid] is None: return
        for q, v in runs[rid][0].items():
            if byte_run.get(q) == rid: pending.pop(q, None)
            for k in range(v[0]):
                if byte_run.get(q + k) == rid: byte_run.pop(q + k, None)
        runs[rid] = None
    work = []
    for lo, hi in zones:
        pos = lo; prev_end = None
        while pos < hi:
            r = spec_run(F, pos, lo, hi, pending)
            if r is None: pos += 1; continue
            run, hits, inner = r
            if not run: pos += 1; continue
            last = run[max(run)][1]; end = max(run) + run[max(run)][0]
            if hits == 0 and not inner and not (prev_end == pos and last == 'RET' and 2 <= len(run) <= 12): pos += 1; continue
            add(run, inner, hits); work += inner; pos = end; prev_end = end
    guard = 0
    while work and guard < 20000:
        guard += 1; to = work.pop()
        if to in pending or to in F.code: continue
        z = zone_of(to)
        if z is None: continue
        if to in byte_run: remove(byte_run[to])
        r = spec_run(F, to, z[0], z[1], pending)
        if r is None or not r[0]: continue
        run, hits, inner = r
        for q, v in run.items():
            for k in range(v[0]):
                if (q + k) in byte_run and q not in pending: remove(byte_run[q + k])
        add(run, inner, hits); work += inner
    while True:
        bad = [k for k, r in enumerate(runs) if r is not None and any(x not in pending and x not in F.code for x in r[1])]
        if not bad: break
        for k in bad: remove(k)
    # cohérence finale : aucune instruction candidate ne doit en chevaucher une autre
    occ = {}
    for q in sorted(pending):
        for k in range(pending[q][0]):
            if (q + k) in occ:
                rid = byte_run.get(q)
                if rid is not None: remove(rid)
                break
            occ[q + k] = q
    while True:
        bad = [k for k, r in enumerate(runs) if r is not None and any(x not in pending and x not in F.code for x in r[1])]
        if not bad: break
        for k in bad: remove(k)
    if pending:
        F.commit(pending, sure=False)
        for q in pending: F.guess.add(q)
    return sum(v[0] for v in pending.values()), sum(1 for r in runs if r is not None)
def recover2(F, seg):
    """code non atteint : parcours normal lancé depuis les zones non typées ; un essai n'est gardé que s'il est
    entièrement cohérent (aucune suite écartée) et relié à du code déjà connu"""
    zones = sorted((o, o + n) for o, n, t, d in seg if t == 'data' and n >= 3); got = 0; changed = True; tour = 0
    mask = bytearray(N)
    for lo, hi in zones: mask[lo:hi] = b'\x01' * (hi - lo)
    while changed and tour < 3:
        changed = False; tour += 1
        for lo, hi in zones:
            pos = lo
            while pos < hi:
                if F.owner[pos]: pos += 1; continue
                # essai rapide : la première suite doit se décoder et avoir au moins un saut ou un appel
                q = pos; nb = 0; br = False; fine = True
                while nb < 160:
                    if F.owner[q] and q not in F.code: fine = False; break
                    if q in F.code: break
                    try: l, t, T, end, far = F.step(q)
                    except Exception: fine = False; break
                    br = br or bool(T); nb += 1
                    if end: break
                    q += l
                if not fine or not br or nb < 2 or nb >= 160: pos += 1; continue
                fails = []; new = F.trial([(pageof(pos), addr(pos))], fails, weak=True)
                ok = bool(new) and not fails and pos in new and len(new) >= 2
                if ok:
                    hits = 0
                    for q, v in new.items():
                        if not mask[q]: ok = False; break
                        for tp, ta in v[2]:
                            if ta < 0x8000 and not (ta >= 0x4000 and tp == 0):
                                to = foff(tp, ta)
                                if to in F.code: hits += 1
                                elif to not in new: ok = False
                    if hits == 0 or new[pos][1] == 'NOP': ok = False
                if not ok: pos += 1; continue
                F.commit(new, sure=False); got += sum(v[0] for v in new.values()); changed = True
                for q in new: F.guess.add(q)
                pos += new[pos][0]
    return got, 0
def add_installed(F, D2, T2):
    """descripteurs reconnus par leur installation : LD HL,adresse puis CALL ou JP vers 07D1h, 07D9h, 07DCh ou 07CBh (octet de drapeaux quelconque)"""
    n = 0
    for o in sorted(F.code):
        if ROM[o] == 0x21 and o + 3 in F.code and ROM[o + 3] in (0xCD, 0xC3) and (ROM[o + 4] | ROM[o + 5] << 8) in (0x07D1, 0x07D9, 0x07DC, 0x07CB):
            x = ROM[o + 1] | ROM[o + 2] << 8; t = foff(pageof(o), x) if 0x4000 <= x < 0x8000 else x
            if t in D2: continue
            ent = [(0 if w < 0x4000 else pageof(t), w) for w in (ROM[t + 2 * i] | ROM[t + 2 * i + 1] << 8 for i in range(6))]
            if not all(w < 0x8000 for p_, w in ent): continue
            D2[t] = ent; T2.pop(t, None); n += 1
            for tg in ent:
                if foff(*tg) not in F.code: F.commit(F.trial([tg], [], weak=True), sure=False)
    return n
RXL = re.compile(r'LD (HL|DE|BC),([0-9A-F]{4})$')
_HALF = {'HL': ('H', 'L'), 'DE': ('D', 'E'), 'BC': ('B', 'C')}
def _writes(t, r):
    h, l = _HALF[r]
    if re.match(r'(LD|POP|INC|DEC|ADD|ADC|SBC) %s\b' % r, t): return True
    if re.match(r'(LD|INC|DEC|POP) (%s|%s)\b' % (h, l), t): return True
    if t in ('EX DE,HL', 'EXX') or t.startswith('EX (SP)'): return True
    return bool(re.match(r'(RL|RR|SLA|SRA|SRL|RLC|RRC|SET|RES) [0-7,]*(%s|%s)$' % (h, l), t))
def _safe_call(F, y, r):
    """vrai si la routine appelée en y revient par RET, en ligne droite, sans modifier r ni rien appeler"""
    q = y
    for _ in range(12):
        v = F.code.get(q)
        if not v: return False
        t = v[1]
        if t == 'RET': return True
        if _writes(t, r) or t.startswith(('CALL', 'JP', 'JR', 'RST', 'DJNZ', 'RET', 'PUSH', 'POP', 'HALT')): return False
        q += v[0]
    return False
def _follow(F, o, r):
    """suit le code qui suit LD r,x, par toutes les branches : 'jp' si r = HL arrive à JP (HL) (directement ou par CALL d'un JP (HL)),
    'push' si r est empilé (PUSH r, ou CALL 2144h pour BC, qui l'empile sur la pile des opérateurs), sans que r soit modifié entre-temps.
    Un CALL n'est franchi que vers une courte routine qui ne touche pas r."""
    pg0 = pageof(o)
    def tgt(y):
        if y >= 0x4000 and not pg0: return None
        return foff(pg0 if y >= 0x4000 else 0, y)
    st = [(o + F.code[o][0], 0)]; seen = set(); found = None
    while st:
        q, d = st.pop()
        if q in seen or d > 24: continue
        seen.add(q); v = F.code.get(q)
        if not v: continue
        t = v[1]
        if r == 'HL' and t == 'JP (HL)': return 'jp'
        if t == 'PUSH ' + r or (r == 'BC' and t == 'CALL 2144'): found = found or 'push'; continue
        if _writes(t, r): continue
        m = re.match(r'(JR|JP) (?:(N?Z|N?C|P|M|PO|PE),)?([0-9A-F]{4})$', t)
        if m:
            y = tgt(int(m.group(3), 16))
            if y is not None: st.append((y, d + 1))
            if m.group(2): st.append((q + v[0], d + 1))
            continue
        mc = re.match(r'CALL (?:(N?Z|N?C|P|M|PO|PE),)?([0-9A-F]{4})$', t)
        if mc:
            y = tgt(int(mc.group(2), 16)); w = F.code.get(y) if y is not None else None
            if r == 'HL' and w and w[1] == 'JP (HL)': return 'jp'
            if y is not None and _safe_call(F, y, r): st.append((q + v[0], d + 1))
            continue
        if re.match(r'RET (N?Z|N?C|P|M|PO|PE)$', t): st.append((q + v[0], d + 1)); continue
        if t.startswith(('RET', 'JP (', 'RST', 'DJNZ', 'HALT')): continue
        st.append((q + v[0], d + 1))
    return found
# continuation que l'analyse ne peut pas déduire : 02:5C74h empile 79E8h (XOR A, puis la suite commune 79E9h), comme 5B5Fh et 5D14h empilent 79E0h et 79DCh
EXTRA = [(2, 0x79E8)]
def promote(F, roots):
    """retire de F.guess tout le code atteint à partir de roots"""
    st = list(roots); seen = set(); n = 0
    while st:
        q = st.pop()
        if q in seen or q not in F.code: continue
        seen.add(q)
        if q not in F.guess: continue
        F.guess.discard(q); v = F.code[q]; n += v[0]
        for tp, ta in v[2]:
            if ta < 0x8000 and not (ta >= 0x4000 and tp == 0): st.append(foff(tp, ta))
        if not v[3]: st.append(q + v[0])
    return n
def indirect(F):
    """adresses de code chargées dans HL, DE ou BC puis exécutées par JP (HL) ou empilées comme adresse de retour"""
    roots = []
    for o, v in sorted(F.code.items()):
        if o in F.guess: continue
        m = RXL.match(v[1])
        if not m: continue
        x = int(m.group(2), 16); pg = pageof(o)
        if x < 0x100 or x >= 0x8000 or (x >= 0x4000 and not pg): continue
        k = _follow(F, o, m.group(1))
        if not k: continue
        tg = (0 if x < 0x4000 else pg, x); t = foff(*tg)
        if k == 'jp':
            if t not in F.code: F.commit(F.trial([tg], [], weak=True), sure=False)
            roots.append(t)
        elif t in F.guess: roots.append(t)
    for tg in EXTRA:
        t = foff(*tg)
        if t not in F.code: F.commit(F.trial([tg], [], weak=True), sure=False)
        roots.append(t)
    return promote(F, roots)
if __name__ == '__main__':
    F, exported, accepted, tables, fartables, desc = pickle.load(open('travail/flow2.pkl', 'rb'))
    F.guess = set(); T2 = dict(tables); D2 = dict(desc)
    for it in range(6):
        added = add_installed(F, D2, T2)
        seg = classify(F, T2, fartables, D2, text=False)
        got, zones = recover2(F, seg)
        t3, f3, d3, fails = grow(F, verbose=False); T2.update(t3); D2.update(d3)
        code = sum(1 for x in F.owner if x)
        print('tour', it, ': code recupere', got, 'dans', zones, 'zones ; tables', len(T2), 'descripteurs', len(D2), '; code total', code, '; ecartees', len(fails))
        if not got and not added: break
    while indirect(F): pass
    code = sum(1 for x in F.owner if x)
    seg = classify(F, T2, fartables, D2)
    tot = collections.Counter(); cnt = collections.Counter()
    for o, n, t, d in seg: tot[t] += n; cnt[t] += 1
    print('code', code, 'dont non atteint', sum(F.code[q][0] for q in F.guess), '|', ' '.join('%s %d (%d)' % (t, tot[t], cnt[t]) for t in tot), '| total', code + sum(tot.values()))
    viol = [(o, foff(tp, ta)) for o, v in F.code.items() for tp, ta in v[2] if ta < 0x8000 and not (ta >= 0x4000 and tp == 0) and foff(tp, ta) not in F.code and (tp, ta) not in F.black]
    print('cibles hors debut d instruction', len(viol))
    big = sorted([s for s in seg if s[2] == 'data'], key=lambda s: -s[1])[:30]
    print('donnees non typees restantes :', ' '.join('%02X:%04X+%d' % (pageof(o), addr(o), n) for o, n, t, d in big))
    pickle.dump((F, exported, accepted, T2, fartables, D2, seg), open('travail/flow3.pkl', 'wb'))
