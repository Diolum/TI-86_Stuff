"""Conversions d'unités : noms (page 01h), listes de facteurs et mantisses (page 0Ch)."""
import sys; sys.path.insert(0, '.')
from carte import ROM, foff
from jetons import txt
b = lambda a: ROM[foff(0xC, a)]
w = lambda a: b(a) | b(a + 1) << 8
CATS = [w(0x40CB + 2 * i) for i in range(11)]      # une liste de facteurs par catégorie
LENS = [w(0x40E1 + 2 * i) for i in range(8)]       # une table de mantisses par longueur
MEND = 0x42AF
ENDS = sorted([x for x in CATS if x] + [0x4151, 0x41BB])
def factor(a):
    """enregistrement de deux octets -> (chiffres de la mantisse, exposant)"""
    e, m = b(a), b(a + 1); n, k = m >> 4, m & 15; mp = LENS[n] + k * n
    return ''.join('%02X' % b(mp + i) for i in range(n)), (e if e < 0x50 else e - 256)
def plain(d, e):
    """écriture décimale, ou mantisse et puissance de dix quand le nombre est très grand ou très petit"""
    d = d.rstrip('0') or '0'
    if e > 8 or e < -6: return '%s%s × 10^%d' % (d[0], (',' + d[1:]) if d[1:] else '', e)
    if e >= 0: i, f = d[:e + 1].ljust(e + 1, '0'), d[e + 1:]
    else: i, f = '0', '0' * (-e - 1) + d
    return i + ((',' + f) if f else '')
def units(ci):
    a = CATS[ci]
    if not a: return []
    end = min(x for x in ENDS if x > a); return [(a + 2 * u, factor(a + 2 * u)) for u in range((end - a) // 2)]
CODE = {a: ci << 4 | u for ci in range(11) for u, (a, f) in enumerate(units(ci))}   # adresse de l'enregistrement -> code
NAME = {}; NAMEAT = {}                              # code -> nom, adresse du nom en page 01h
_o = foff(1, 0x6424); _e = foff(1, 0x664E); _i = _o
while _i < _e:
    _j = ROM.index(0, _i + 1); NAME[ROM[_j + 1]] = txt(ROM[_i + 1:_j]); NAMEAT[ROM[_j + 1]] = _i - _o + 0x6424; _i = _j + 2
def mantissas():
    for n in range(1, 8):
        stop = LENS[n + 1] if n < 7 else MEND
        for k in range((stop - LENS[n]) // n):
            a = LENS[n] + k * n; yield a, n, k, ''.join('%02X' % b(a + i) for i in range(n))
CATNAME = {0: 'Longueur', 1: 'Surface', 2: 'Volume', 3: 'Temps', 4: 'Température', 5: 'Vitesse', 6: 'Masse', 7: 'Force', 8: 'Pression', 9: 'Énergie', 10: 'Puissance'}
def base(ci):
    """unité de base d'une catégorie : celle dont le facteur vaut 1"""
    return [NAME[CODE[a]] for a, (d, e) in units(ci) if d.rstrip('0') == '1' and e == 0][0]
if __name__ == '__main__':
    print(len(NAME), 'noms ;', len(CODE), 'facteurs ;', len(list(mantissas())), 'mantisses')
    for ci in range(11):
        if CATS[ci]: print(CATNAME[ci], base(ci), ' '.join('%s=%s' % (NAME[CODE[a]], plain(*f)) for a, f in units(ci))[:230])
