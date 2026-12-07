"""Carte de la ROM TI-86 : parcours récursif strict, puis classement de chaque octet."""
import sys, re, json, pickle, collections
sys.path.insert(0, '.')
from z80 import dis
ROM = open('ti86v16_flash.rom', 'rb').read(); N = len(ROM)
def foff(page, a): return a if a < 0x4000 else page * 0x4000 + (a - 0x4000)
def addr(o): return o if o < 0x4000 else 0x4000 + (o & 0x3FFF)
def pageof(o): return o >> 14
RELAY = {0x28EE: 'appel', 0x291B: 'saut'}
SAME = {'LD %s,%s' % (r, r) for r in 'BCDEHLA'}
def implausible(run, weak=False):
    """vrai si une suite d'instructions ressemble a des donnees decodees par erreur.
    weak : suite atteinte seulement par une table (entree exportee, table de pointeurs) : filtre plus severe"""
    prev = None; nbytes = 0; txt = 0
    for o in sorted(run):
        l, t = run[o][0], run[o][1]
        if t == 'RST 38' or t in SAME: return True
        m = re.match(r'(?:OUT \(([0-9A-F]{2})\),A|IN A,\(([0-9A-F]{2})\))$', t)
        if m and int(m.group(1) or m.group(2), 16) > 7: return True
        if weak:
            if t == 'RST 00' or (t == 'NOP' and prev == 'NOP'): return True
            if re.match(r'(CALL|JP|RET) (PO|PE)', t) or re.match(r'CALL (M|P),', t): return True
        prev = t; nbytes += l; txt += sum(1 for k in range(l) if 32 <= ROM[o + k] < 127)
    return weak and nbytes >= 6 and txt * 10 >= nbytes * 9
STEP_CACHE = {}
class Flow:
    def __init__(s):
        s.code = {}            # offset -> (longueur, texte, cibles[(page,adr)], fin, far)
        s.owner = bytearray(N) # 1 = octet d'instruction, 2 = opérande d'un relais inter-pages
        s.xref = collections.defaultdict(set); s.far = {}; s.calls = collections.defaultdict(set); s.sure = set(); s.black = set()
    def step(s, o):
        c = STEP_CACHE.get(o)
        if c is None:
            try: c = s.step0(o)
            except Exception as e: c = e
            STEP_CACHE[o] = c
        if isinstance(c, Exception): raise c
        return c
    def step0(s, o):
        a = addr(o); page = pageof(o)
        l, t, tg, end = dis(ROM, o, a - o)
        if t.startswith('DB ED'): raise ValueError('code invalide')
        T = []; far = None; kind = t.split(' ')[0]
        if kind == 'CALL' and tg and tg[-1] in RELAY and ' ' in t and t.split(' ')[1].count(',') == 0:
            ta = ROM[o + 3] | (ROM[o + 4] << 8); tp = ROM[o + 5]
            if not (tp < 16 and ta < 0x8000): raise ValueError('relais invalide')
            far = (tp if ta >= 0x4000 else 0, ta); T.append(far); end = True; l += 3
        else:
            for x in tg:
                if x < 0x4000: T.append((0, x))
                elif x < 0x8000:
                    if page == 0:
                        if kind in ('JR', 'DJNZ'): raise ValueError('saut relatif hors de la page 0')
                        # page 0 : LD A,n ; OUT (05),A ; JP/CALL 4xxx -> la page est connue
                        if o >= 4 and ROM[o - 4] == 0x3E and ROM[o - 2] == 0xD3 and ROM[o - 1] == 0x05 and not ROM[o - 3] & 0x40: T.append((ROM[o - 3] & 0x0F, x))
                    else: T.append((page, x))
        if (o & 0x3FFF) + l > 0x4000: raise ValueError('instruction a cheval sur deux pages')
        return l, t, T, end, far
    def trial(s, seeds, fails=None, weak=False):
        """parcours : chaque suite linéaire d'instructions est validée d'un bloc ; une suite invalide est écartée seule.
        weak : le filtre sévère s'applique aux suites de départ seulement, pas à ce qu'elles atteignent"""
        new = {}; todo = [(p, a, weak) for p, a in seeds]; seen = set(); occ = set()
        while todo:
            page, a, wk = todo.pop()
            if a >= 0x8000 or (a >= 0x4000 and page == 0): continue
            o = foff(page, a)
            if o in s.code or o in new or o in seen: continue
            if (page, a) in s.black: continue
            seen.add(o); run = {}; ok = True; start = o
            while True:
                if o in s.code or o in new: break
                if s.owner[o]: ok = False; break
                try: l, t, T, end, far = s.step(o)
                except Exception as e: ok = False; break
                if any(s.owner[o + k] for k in range(l)): ok = False; break
                run[o] = (l, t, T, end, far)
                if end: break
                o += l
                if (o & 0x3FFF) == 0: ok = False; break
            if ok:
                for q, v in run.items():
                    if any((q + k) in occ for k in range(v[0])) and q not in new: ok = False; break
            if ok and implausible(run, wk): ok = False; o = start
            if not ok:
                if fails is not None: fails.append((start, o))
                continue
            for q, v in run.items():
                new[q] = v; occ.update(range(q, q + v[0]))
                for tp, ta in v[2]: todo.append((tp, ta, False))
        return new
    def closure(s, seeds, limit=4000):
        """parcours atomique pour une entrée douteuse : tout ce qui est atteint doit être vraisemblable, sinon rien n'est retenu"""
        new = {}; todo = list(seeds)
        while todo:
            page, a = todo.pop()
            if a >= 0x8000: continue
            if a >= 0x4000 and page == 0: return None
            o = foff(page, a)
            if o in s.code or o in new: continue
            if s.owner[o]: return None
            run = {}
            while True:
                if o in s.code or o in new: break
                if s.owner[o]: return None
                try: l, t, T, end, far = s.step(o)
                except Exception: return None
                if any(s.owner[o + k] for k in range(l)): return None
                m = re.match(r'LD \(([0-9A-F]{4})\),', t)
                if m and int(m.group(1), 16) < 0x8000: return None
                run[o] = (l, t, T, end, far)
                if end: break
                o += l
                if (o & 0x3FFF) == 0 or len(run) > 600: return None
            if implausible(run, True): return None
            occ = set()
            for q, v in new.items(): occ.update(range(q, q + v[0]))
            for q, v in run.items():
                if any((q + k) in occ for k in range(v[0])): return None
            for q, v in run.items():
                new[q] = v
                for tp, ta in v[2]: todo.append((tp, ta))
            if len(new) > limit: return None
        return new
    def commit(s, new, sure=True):
        for o, v in new.items():
            s.code[o] = v
            for k in range(v[0]): s.owner[o + k] = 1
            if v[4]:
                for k in range(3, 6): s.owner[o + k] = 2
                s.far[o] = v[4]
            for tp, ta in v[2]:
                if ta < 0x8000 and not (ta >= 0x4000 and tp == 0): s.xref[foff(tp, ta)].add(o)
            if sure: s.sure.add(o)
    def run(s, seeds, sure=True):
        n = 0
        for sd in seeds:
            new = s.trial([sd])
            if new is None: continue
            s.commit(new, sure); n += len(new)
        return n
def base_seeds():
    S = [(0, v) for v in (0, 8, 0x10, 0x18, 0x20, 0x28, 0x30, 0x38, 0x66)]
    S += [(0x0D, e[0]) for e in json.load(open('romcalls.json'))]
    return S
def stubs_page0():
    """relais inter-pages de la page 0 : CALL 28EE ou CALL 291B, puis adresse (4000h a 7FFFh) et page (1 a 15)"""
    S = []
    for o in range(0, 0x4000 - 5):
        if ROM[o] == 0xCD and (ROM[o + 1], ROM[o + 2]) in ((0xEE, 0x28), (0x1B, 0x29)):
            ta = ROM[o + 3] | (ROM[o + 4] << 8); tp = ROM[o + 5]
            if 0x4000 <= ta < 0x8000 and 1 <= tp <= 15: S.append(o)
    return S
def local_ok(F, tgt, depth=3, seen=None):
    """test local d'une cible douteuse : sa suite d'instructions est vraisemblable, et ses cibles directes aussi"""
    seen = seen if seen is not None else set()
    page, a = tgt
    if a >= 0x8000: return True
    if a >= 0x4000 and page == 0: return False
    o = foff(page, a)
    if o in F.code: return True
    if o in seen: return True
    seen.add(o)
    if F.owner[o]: return False
    run = {}
    while True:
        if o in F.code: break
        if F.owner[o]: return False
        try: l, t, T, end, far = F.step(o)
        except Exception: return False
        if any(F.owner[o + k] for k in range(l)): return False
        m = re.match(r'LD \(([0-9A-F]{4})\),', t)
        if m and int(m.group(1), 16) < 0x8000: return False
        run[o] = (l, t, T, end, far)
        if end: break
        o += l
        if (o & 0x3FFF) == 0 or len(run) > 400: return False
    if implausible(run, True): return False
    if depth > 0:
        for q, v in run.items():
            for T in v[2]:
                if not local_ok(F, T, depth - 1, seen): return False
    return True
# cibles qui ne sont pas du code : deux relais de la page 0 pointent sur des donnees, et un saut du code vise le milieu d'une instruction
BLACK = {(1, 0x5632), (6, 0x50CC), (8, 0x7441)}
# entrée de la table des appels système (0D:574Dh) dont la cible se lit bien comme du code (JR C, CALL, JP P) mais que le test local refuse
WHITE = [(0x0D, 0x612C)]
# code des réglages des écrans MODE, FORMT, table et tracés statistiques : quatre octets par enregistrement, exécutés par JP (HL) sur IX+11 (01:69CFh)
import reglages as _rg
WHITE += _rg.seeds()
def build(white=(), black=()):
    F = Flow(); F.black = set(black); fails = []; R = json.load(open('romcalls.json'))
    seeds = [(0, v) for v in (0, 8, 0x10, 0x18, 0x20, 0x28, 0x30, 0x38, 0x66)] + [(15, 0x4000)] + [(0, o) for o in stubs_page0()] + list(white)
    F.commit(F.trial(seeds, fails)); n_strong = sum(1 for x in F.owner if x)
    exported = []; F.entries = {}; accepted = []
    for e in R:
        o = foff(0x0D, e[0])
        try: l, t, T, end, far = F.step(o)
        except Exception: continue
        if not (t.startswith('CALL ') or t.startswith('JP ')) or not T: continue
        stub = {o: (l, t, T, end, far)}
        if not end:
            try: l2, t2, T2, end2, far2 = F.step(o + l)
            except Exception: continue
            if t2 != 'RET': continue
            stub[o + l] = (l2, t2, T2, end2, far2)
        if any(F.owner[q + k] and q not in F.code for q, v in stub.items() for k in range(v[0])): continue
        F.commit({q: v for q, v in stub.items() if q not in F.code}); F.entries[e[0]] = T[-1]
    for ent, tgt in sorted(F.entries.items()):
        if foff(*tgt) in F.code: continue
        if tgt in black or not local_ok(F, tgt): exported.append((ent, tgt)); continue
        new = F.trial([tgt], fails, weak=True); F.commit(new, sure=False); accepted.append((ent, tgt))
    return F, fails, exported, accepted, n_strong
if __name__ == '__main__':
    F, fails, exported, accepted, n_strong = build(white=WHITE, black=BLACK)
    cov = sum(1 for x in F.owner if x)
    print('relais de la page 0 :', len(stubs_page0()), '; code atteint (vecteurs + relais)', n_strong, '; avec les appels systeme', cov, '; instructions', len(F.code), '; suites ecartees', len(fails))
    for p in range(16): print('page %02X : code %5d' % (p, sum(1 for x in F.owner[p * 0x4000:(p + 1) * 0x4000] if x)), end=' | ' if p % 4 != 3 else '\n')
    print('entrees de table', len(F.entries), '; cibles acceptees par le test local', len(accepted), '; refusees', len(exported))
    print('refusees :', ' '.join('%04X>%02X:%04X' % (e, t[0], t[1]) for e, t in exported))
    print('acceptees :', ' '.join('%02X:%04X' % t for e, t in accepted))
    print('ecartees :', ' '.join('%02X:%04X' % (pageof(a), addr(a)) for a, b in sorted(fails)))
    pickle.dump((F, fails, exported, accepted), open('travail/flow1.pkl', 'wb'))
