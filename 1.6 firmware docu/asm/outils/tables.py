"""Mise en forme, dans les listings, des tables dont la structure est établie (polices, tables de jetons)."""
import sys
sys.path.insert(0, '.')
from carte import ROM, foff, addr, pageof
from carte3 import KNOWN, MENUITEMS, MENUS
from jetons import ch, txt, U
U[0xD2] = '-'
H = lambda b: ','.join('%02Xh' % x for x in b)
import re
KNAME = {}
for _l in open('ti86asm/TI86ASM.INC', encoding='latin1'):
    _m = re.match(r'^(k[A-Za-z0-9_]+)\s+equ\s+0?([0-9A-Fa-f]{1,3})h', _l)
    if _m: KNAME.setdefault(int(_m.group(2), 16), _m.group(1))
def keytext(o):
    """enregistrement de texte d'une touche : (genre, texte, longueur)"""
    e = ROM.index(0, o + 1); return ROM[o], ROM[o + 1:e], e + 1 - o
def keyaction(c):
    v = ROM[0x7EA + 2 * c] | ROM[0x7EA + 2 * c + 1] << 8
    if v == 0xFF00: return v, 'rien'
    if v >> 8 == 0xFF: return v, 'tape le caractère ' + car(v & 255)
    if 0x08FC <= v <= 0x0949: return v, 'insère le texte « %s »' % txt(keytext(v)[1])
    return v, 'enregistrement en %04Xh' % v
# débuts de noms : toutes les adresses rangées dans les tables de pointeurs vers des noms
NAMESTART = set()
for p, a, b, k, lab, first in KNOWN:
    if k == 'nameptr':
        for o in range(foff(p, a), foff(p, b), 2):
            v = ROM[o] | ROM[o + 1] << 8
            if 0x4000 <= v < 0x8000: NAMESTART.add(foff(p, v))
def zname(o):
    e = ROM.index(0, o); return ROM[o:e]
def menuitem(x):
    if x == 0: return 'case vide'
    if x >> 8 == 0xFF: return 'caractère ' + ch(x & 255)
    if x in MENUITEMS: return txt(MENUITEMS[x][2])
    if x >= 0x8000: return 'article en RAM'
    o = foff(1, x) if x >= 0x4000 else x; g = ROM[o] & 7; p = o + 1
    if g == 2: p += 1
    elif g == 3: p += 2 if ROM[p] == 0xFE else 1
    elif g == 4: p += 3
    elif g != 0: return 'article de genre %d' % g
    e = ROM.index(0, p)
    return txt(ROM[p:e]) if 0 < e - p <= 9 else 'article en %04Xh' % x
def car(c): return ch(c) if c != 0x20 else 'espace'
def tab_lines(so, n, d):
    kind, label, first = d; out = ['; ' + label]; pg = pageof(so); end = so + n
    if kind in ('font', 'sfont'):
        c = first
        for o in range(so, end, 7):
            g = ROM[o:min(o + 7, end)]
            if len(g) < 7: out.append('  %04X  db %s   ; fin de table, caractère incomplet' % (addr(o), H(g))); break
            if kind == 'font': rows = '/'.join(''.join('#' if r >> (4 - b) & 1 else '.' for b in range(5)) for r in g); extra = ''
            else:
                wd = g[0] if 1 <= g[0] <= 8 else 6
                rows = '/'.join(''.join('#' if r >> (wd - 1 - b) & 1 else '.' for b in range(wd)) for r in g[1:]); extra = ' largeur %d' % g[0]
            out.append('  %04X  db %s   ; %02Xh %s%s  %s' % (addr(o), H(g), c, car(c), extra, rows)); c += 1
    elif kind == 'nameptr':
        for i, o in enumerate(range(so, end, 2)):
            v = ROM[o] | ROM[o + 1] << 8; idx = ('%02Xh ' % (first + i)) if first is not None else ''
            nm = txt(zname(foff(pg, v))) if 0x4000 <= v < 0x8000 else 'aucun'
            out.append('  %04X  dw %04Xh        ; %s%s' % (addr(o), v, idx, nm))
    elif kind == 'names':
        o = so
        while o < end:
            if o in NAMESTART or (o == so):
                b = zname(o); k = min(o + len(b) + 1, end)
                out.append('  %04X  db %s   ; %s' % (addr(o), H(ROM[o:k]), txt(b))); o = k
            else: out.append('  %04X  db %02Xh             ; code du nom qui précède' % (addr(o), ROM[o])); o += 1
    elif kind == 'menuitems':
        o = so
        while o < end:
            t, key, lab, ln = MENUITEMS[addr(o)]
            out.append('  %04X  db %s   ; %s : %s' % (addr(o), H(ROM[o:o + ln]), txt(lab), ('ouvre le menu %02Xh' % key) if t == 2 else ('touche %s' % (('%04Xh' % key) if key > 255 else '%02Xh' % key)))); o += ln
    elif kind == 'menu':
        f, r, c, ws, a0, nums = MENUS[addr(so)]
        num = 'menu ' + ', '.join('%02Xh' % n for n in nums)
        if r is not None:
            out.append('  %04X  db %02Xh             ; %s : options' % (addr(so), f, num)); out.append('  %04X  dw %04Xh           ; routine qui remplit les cases avec des noms de variables' % (addr(so) + 1, r))
        else: out.append('  %04X  db %02Xh,%02Xh         ; %s : options, %d cases' % (addr(so), f, c, num, c))
        for i, x in enumerate(ws): out.append('  %04X  dw %04Xh        ; %s' % (a0 + 2 * i, x, menuitem(x)))
    elif kind == 'keytab':
        for i, o in enumerate(range(so, end, 2)):
            c = first + i; v, act = keyaction(c)
            out.append('  %04X  dw %04Xh        ; %02Xh %s : %s' % (addr(o), v, c, KNAME.get(c, ''), act))
    elif kind == 'records':
        from enreg0 import parse
        for pos, n, k, d in parse():
            if pos < so < pos + n:
                q = min(pos + n, end); out.append('  %04X  db %s   ; suite de l\'enregistrement %04Xh, après l\'instruction exécutée' % (so, H(ROM[so:q]), pos)); continue
            if not so <= pos < end: continue
            if pos + n > end: n = end - pos
            if k == 'alt':
                what = 'aucun' if d == 0 else (('texte « %s »' % txt(keytext(d)[1])) if d < 0x094C else 'enregistrement %04Xh' % d)
                out.append('  %04X  dw %04Xh           ; remplaçant pendant l\'édition d\'un programme ou un Input : %s' % (pos, d, what)); continue
            if k == 'byte': out.append('  %04X  db %02Xh' % (pos, d)); continue
            b0, g, f, lab = d
            if g == 0: eff = 'texte « %s »' % txt(f)
            elif g == 1: eff = 'ouvre l\'écran %02Xh, paramètre %d, installation par %04Xh' % (ROM[pos + 2], ROM[pos + 1], ROM[pos + 4] | ROM[pos + 5] << 8)
            elif g == 2: eff = 'ouvre le menu %02Xh' % ROM[pos + 1]
            elif g == 3: eff = 'envoie la touche %s' % (('FEh %02Xh' % ROM[pos + 2]) if ROM[pos + 1] == 0xFE else KNAME.get(ROM[pos + 1], '%02Xh' % ROM[pos + 1]))
            elif g == 4: eff = 'saute en %04Xh' % (ROM[pos + 2] | ROM[pos + 3] << 8)
            elif g == 5: eff = 'ouvre la définition de menu %04Xh' % (ROM[pos + 1] | ROM[pos + 2] << 8)
            else: eff = 'sans effet'
            out.append('  %04X  db %s   ; genre %d%s : %s%s' % (pos, H(ROM[pos:pos + n]), g, ', bit 7' if b0 & 0x80 else '', eff, (', libellé « %s »' % txt(lab)) if lab else ''))
    elif kind == 'keytext':
        o = so
        while o < end:
            g, t, ln = keytext(o); out.append('  %04X  db %s   ; genre %02Xh, « %s »' % (addr(o), H(ROM[o:o + ln]), g, txt(t))); o += ln
    elif kind == 'fc10':
        for i, o in enumerate(range(so, end, 10)):
            e = (ROM[o] | ROM[o + 1] << 8) - 0xFC00; m = ROM[o + 2:o + 10].hex()
            out.append('  %04X  db %s   ; constante %d : %s = %s,%s x 10^%d' % (addr(o), H(ROM[o:o + 10]), i, first[i], m[0], m[1:], e))
    elif kind == 'bcd7':
        for i, o in enumerate(range(so, end, 7)):
            m = ROM[o:o + 7].hex(); out.append('  %04X  db %s   ; %s : %s,%s' % (addr(o), H(ROM[o:o + 7]), first[i], m[0], m[1:]))
    elif kind == 'lexstate':
        for o in range(so, end, 2):
            w = ROM[o] | ROM[o + 1] << 8; op = w & 15; g = w >> 4
            if g >= 0x800: g -= 0x1000
            a = addr(o)
            if op in (0, 3): t = 'fin : rend le résultat retenu (table 77D5h)'
            elif op == 1: t = 'avance tant que le caractère est dans le dernier ensemble testé' if g == -1 else 'alternative : garde la position, essaie la suite, sinon reprend en %04Xh' % (a + g)
            elif op == 2: t = 'saut en %04Xh' % (a + g)
            elif op == 4: t = 'retient le résultat %d si la lecture est allée plus loin, puis revient à la dernière alternative' % g
            elif op == 5: t = 'le caractère suivant doit être %s (%02Xh)' % (car(g & 255), g & 255)
            elif op == 6: t = "le caractère suivant doit être dans l'ensemble %d" % g
            elif op == 7: t = 'compare désormais sans tenir compte des minuscules'
            else: t = 'passe un caractère'
            out.append('  %04X  dw %04Xh        ; %s' % (a, w, t))
    elif kind == 'statnames':
        o = so
        while o < end:
            n_ = ROM[o]; out.append('  %04X  db %s   ; %s, rang %02Xh' % (addr(o), H(ROM[o:o + n_ + 2]), txt(ROM[o + 1:o + 1 + n_]), ROM[o + 1 + n_])); o += n_ + 2
    elif kind == 'bcd8':
        for i, o in enumerate(range(so, end, 8)):
            dg = ROM[o:o + 8].hex(); out.append('  %04X  db %s   ; %s : %s' % (addr(o), H(ROM[o:o + 8]), first[i] if i < len(first) else '', dg))
    elif kind == 'unitnames':
        o = so
        while o < end:
            j = ROM.index(0, o + 1); k = min(j + 2, end)
            out.append('  %04X  db %s   ; %s : unité %02Xh' % (addr(o), H(ROM[o:k]), txt(ROM[o + 1:j]), ROM[j + 1])); o = k
    elif kind == 'unitfac':
        import unites
        for o in range(so, end, 2):
            a = addr(o); d_, e_ = unites.factor(a); c = unites.CODE.get(a)
            out.append('  %04X  db %s       ; unité %02Xh %s : %s' % (a, H(ROM[o:o + 2]), c, unites.NAME.get(c, ''), unites.plain(d_, e_)))
    elif kind == 'unitmant':
        import unites
        for a, n_, k_, dg in unites.mantissas():
            o = foff(pg, a); out.append('  %04X  db %s   ; mantisse de %d octet%s, rang %d : %s,%s' % (a, H(ROM[o:o + n_]), n_, 's' if n_ > 1 else '', k_, dg[0], dg[1:]))
    elif kind == 'ascii':
        parts = []; cur = ''
        for c in ROM[so:so + n]:
            if 32 <= c < 127 and c != 34: cur += chr(c)
            else:
                if cur: parts.append('"%s"' % cur); cur = ''
                parts.append('%02Xh' % c)
        if cur: parts.append('"%s"' % cur)
        out.append('  %04X  db %s' % (addr(so), ','.join(parts)))
    elif kind == 'words':
        for i in range(0, n, 16): out.append('  %04X  dw %s' % (addr(so + i), ','.join('%04Xh' % (ROM[so + j] | ROM[so + j + 1] << 8) for j in range(i, min(n, i + 16), 2))))
    else:
        for i in range(0, n, 16): out.append('  %04X  db %s' % (addr(so + i), H(ROM[so + i:so + min(n, i + 16)])))
    return out
