"""Rôles tirés de la forme du code : petites routines qui copient un registre de calcul, lisent la pile des valeurs,
lèvent une erreur, lisent ou rangent une case de RAM, testent ou changent un drapeau. Chaque rôle vient d'une exécution
du code en ligne droite depuis le début de la routine, sauts sans condition compris, jusqu'au premier retour."""
import sys, re; sys.path.insert(0, '.')
from modele import F, RSTART, RNAME, RAMN, FLAGBIT, FLAGBYTE, pageof, addr, foff
from carte import ROM
OPS = {0xC089: 'OP1', 0xC094: 'OP2', 0xC09F: 'OP3', 0xC0AA: 'OP4', 0xC0B5: 'OP5', 0xC0C0: 'OP6'}
def ram(x):
    if x in OPS: return OPS[x]
    for b, n in OPS.items():
        if b < x < b + 11: return '%s+%d' % (n, x - b)
    if x in RAMN: return '%s (%04Xh)' % (RAMN[x], x)
    return '%04Xh' % x
def errmsg(n):
    p = ROM[foff(9, 0x6564 + 2 * (n - 1))] | ROM[foff(9, 0x6564 + 2 * (n - 1)) + 1] << 8; o = foff(9, p)
    from jetons import txt
    return txt(ROM[o:ROM.index(0, o)])
def flag(d, b):
    nm = FLAGBIT.get((d, b)); by = '/'.join(FLAGBYTE.get(d, []))
    return 'bit %d de (IY+%02Xh)%s' % (b, d, (' : ' + nm) if nm else '')
R8 = 'ABCDEHL'
def run(o):
    st = {}; out = []; n = 0; pg = pageof(o)
    while n < 14:
        v = F.code.get(o)
        if not v: return None
        t = v[1]; n += 1; a = addr(o)
        m = re.match(r'LD ([ABCDEHL]),([0-9A-F]{2})$', t)
        if m: st[m.group(1)] = int(m.group(2), 16); o += v[0]; continue
        m = re.match(r'LD (BC|DE|HL),([0-9A-F]{4})$', t)
        if m: st[m.group(1)[0]] = int(m.group(2), 16) >> 8; st[m.group(1)[1]] = int(m.group(2), 16) & 255; st[m.group(1)] = int(m.group(2), 16); o += v[0]; continue
        if t == 'LD HL,(D28D)': st['HL'] = 'FPS'; o += v[0]; continue
        if t == 'XOR A': st['A'] = 0; o += v[0]; continue
        m = re.match(r'(JR|JP) ([0-9A-F]{4})$', t)
        if m:
            x = int(m.group(2), 16)
            if pg == 0 or x < 0x4000: tgt = (0, x)
            else: tgt = (pg, x)
            if tgt[0] == 0: r = terminal(x, st)
            else: r = None
            if r: return r
            o = foff(*tgt); pg = tgt[0]; continue
        m = re.match(r'CALL ([0-9A-F]{4})$', t)
        if m and int(m.group(1), 16) < 0x4000:
            r = terminal(int(m.group(1), 16), st)
            nx = F.code.get(o + v[0])
            if r and nx and nx[1] == 'RET': return r
        return None
    return None
def terminal(x, st):
    if 0x1124 <= x <= 0x113A and not (x - 0x1124) % 2 and isinstance(st.get('HL'), int) and isinstance(st.get('DE'), int):
        k = 11 - (x - 0x1124) // 2; s, d = st['HL'], st['DE']
        if k >= 10 and s in OPS and d in OPS: return 'copie %s dans %s' % (OPS[s], OPS[d]) + ('' if k == 11 else ' (10 premiers octets)')
        return 'copie %d octets de %s vers %s' % (k, ram(s), ram(d))
    if 0x1124 <= x <= 0x113A and not (x - 0x1124) % 2:
        k = 11 - (x - 0x1124) // 2; s, d = st.get('HL'), st.get('DE')
        if isinstance(d, int) and not isinstance(s, int): return 'copie dans %s les %d octets désignés par HL' % (ram(d), k)
        if isinstance(s, int) and not isinstance(d, int): return "copie %d octets de %s à l'adresse donnée par DE" % (k, ram(s))
    if x == 0x235C and st.get('HL') == 'FPS' and isinstance(st.get('DE'), int) and isinstance(st.get('C'), int) and st['C'] % 10 == 0:
        k = st['C'] // 10
        return "copie dans %s la valeur placée %s de la pile des valeurs" % (ram(st['DE']), 'au sommet' if k == 1 else 'en %de position depuis le sommet' % k)
    if x == 0x0F13 and isinstance(st.get('A'), int):
        n = st['A'] & 0x7F
        if 1 <= n <= 37: return "lève l'erreur %d « %s »" % (n, errmsg(min(n, 37) if n < 37 else 37))
    return None
def simple(o):
    """formes en deux instructions : lecture ou rangement de AHL, test ou changement d'un drapeau"""
    v = F.code.get(o)
    if not v: return None
    a, b = v[1], (F.code.get(o + v[0]) or (0, ''))[1]; c = (F.code.get(o + v[0] + (F.code.get(o + v[0]) or (0,))[0]) or (0, ''))[1]
    m1 = re.match(r'LD A,\(([0-9A-F]{4})\)$', a); m2 = re.match(r'LD HL,\(([0-9A-F]{4})\)$', b)
    if m1 and m2 and int(m2.group(1), 16) == int(m1.group(1), 16) + 1 and c == 'RET':
        x = int(m1.group(1), 16); return 'rend dans A et HL les trois octets rangés en %s' % ram(x)
    m1 = re.match(r'LD \(([0-9A-F]{4})\),A$', a); m2 = re.match(r'LD \(([0-9A-F]{4})\),HL$', b)
    if m1 and m2 and int(m2.group(1), 16) == int(m1.group(1), 16) + 1 and c == 'RET':
        x = int(m1.group(1), 16); return 'range A et HL, trois octets, en %s' % ram(x)
    m = re.match(r'(BIT|SET|RES) ([0-7]),\(IY\+([0-9A-F]{2})\)$', a)
    if m and b == 'RET':
        d, bit = int(m.group(3), 16), int(m.group(2))
        return {'BIT': 'teste le ', 'SET': 'met à 1 le ', 'RES': 'met à 0 le '}[m.group(1)] + flag(d, bit)
    m = re.match(r'LD HL,\(([0-9A-F]{4})\)$', a)
    if m and b == 'RET': return 'rend dans HL le mot rangé en %s' % ram(int(m.group(1), 16))
    m = re.match(r'LD \(([0-9A-F]{4})\),HL$', a)
    if m and b == 'RET': return 'range HL en %s' % ram(int(m.group(1), 16))
    m = re.match(r'LD A,\(([0-9A-F]{4})\)$', a)
    if m and b == 'RET': return "rend dans A l'octet rangé en %s" % ram(int(m.group(1), 16))
    m = re.match(r'LD \(([0-9A-F]{4})\),A$', a)
    if m and b == 'RET': return 'range A en %s' % ram(int(m.group(1), 16))
    return None
import pickle as _pk, bisect as _bi
_SEG = _pk.load(open('travail/flow3.pkl', 'rb'))[6]
_TXT = {x[0] for x in _SEG if x[2] == 'text'}
_PUT = {'3DD0': 'grande police', '3AE8': 'petite police', '3A94': 'grande police', '3AEE': 'petite police'}
_CODE = sorted(F.code)
from jetons import txt as _txt
def shows(o, span=60):
    """textes que la routine affiche : LD HL,texte suivi, à moins de quatre instructions, d'un appel d'affichage"""
    i = _bi.bisect_left(_CODE, o); L = _CODE[i:i + span]; out = []
    rs = set(RSTART)
    for k, q in enumerate(L):
        if k and q in rs: break
        m = re.match(r'LD HL,([0-9A-F]{4})$', F.code[q][1])
        if not m: continue
        x = int(m.group(1), 16); t = foff(pageof(q), x) if 0x4000 <= x < 0x8000 else (x if x < 0x4000 else None)
        if t is None or t not in _TXT: continue
        for q2 in L[k + 1:k + 5]:
            mm = re.match(r'(CALL|JP) ([0-9A-F]{4})$', F.code[q2][1])
            if mm and mm.group(2) in _PUT:
                e = ROM.index(0, t); s = _txt(ROM[t:e]).strip()
                if 1 <= len(s) <= 26 and s not in out: out.append(s)
                break
    return out
def _target(x, pg):
    """cible réelle d'un appel ou d'un saut : relais de la page 0 suivi"""
    if x < 0x4000:
        r = ROM[x:x + 6]
        if r[:3] in (bytes([0xCD, 0xEE, 0x28]), bytes([0xCD, 0x1B, 0x29])): return foff(r[5], r[3] | r[4] << 8)
        return x
    return foff(pg, x) if pg else None
def _desc(t, known, out):
    if t in RNAME: return '`%s`' % RNAME[t]
    r = known.get(t) or out.get(t)
    return r
def _nice(d, regs):
    m = re.match(r"calcule une fonction ou un opérateur à (\d) arguments?", d)
    a = [r for r in regs if r.startswith('A = ')]
    if m and a:
        from jetons import TOK, txt as _t
        c = int(a[0][4:6], 16)
        if c in TOK: return 'calcule %s (jeton %02Xh, routine à %s argument%s)' % (_t(TOK[c][1]).strip(), c, m.group(1), 's' if m.group(1) != '1' else '')
    return d + (' ; avec ' + ', '.join(regs) if regs else '')
def wrapper(o, known, out):
    """routine courte qui prépare des registres puis passe la main à une routine décrite"""
    pg = pageof(o); regs = []; q = o
    for _ in range(5):
        v = F.code.get(q)
        if not v: return None
        t = v[1]
        m = re.match(r'LD (A|B|C|D|E|H|L|BC|DE|HL),([0-9A-F]{2,4})$', t)
        if m: regs.append('%s = %sh' % (m.group(1), m.group(2))); q += v[0]; continue
        m = re.match(r'(JP|JR) ([0-9A-F]{4})$', t)
        if m:
            tg = _target(int(m.group(2), 16), pg); d = _desc(tg, known, out) if tg is not None else None
            if not d: return None
            return _nice(d, regs)
        m = re.match(r'CALL ([0-9A-F]{4})$', t)
        if m:
            nx = F.code.get(q + v[0])
            if not nx or nx[1] != 'RET': return None
            tg = _target(int(m.group(1), 16), pg); d = _desc(tg, known, out) if tg is not None else None
            if not d: return None
            return _nice(d, regs)
        return None
    return None
def auto(known):
    out = {}
    for o in RSTART:
        if o in RNAME or o in known: continue
        r = simple(o) or run(o)
        if not r:
            t = shows(o)
            if t: r = 'affiche ' + ', '.join('« %s »' % x for x in t[:3]) + (' et %d autres textes' % (len(t) - 3) if len(t) > 3 else '')
        if r: out[o] = r
    # routines d'appoint : préparent des registres puis passent la main à une routine décrite, jusqu'à stabilité
    for _ in range(6):
        add = {}
        for o in RSTART:
            if o in RNAME or o in known or o in out: continue
            r = wrapper(o, known, out)
            if r and len(r) < 220: add[o] = r
        if not add: break
        out.update(add)
    return out
if __name__ == '__main__':
    import collections
    A = auto({}); print(len(A), 'rôles tirés de la forme')
    c = collections.Counter(r.split(' ')[0] + ' ' + r.split(' ')[1] for r in A.values()); print(c.most_common(12))
    for o in list(A)[:12] + list(A)[200:208]: print('%02X:%04X %s' % (pageof(o), addr(o), A[o]))
