"""Tables des jetons de la page 7 : noms, classes, index alphabétiques."""
import sys, re
sys.path.insert(0, '.')
from carte import ROM, foff, addr, pageof
U = {0x01: 'ᵇ', 0x02: 'ᵒ', 0x03: 'ᵈ', 0x04: 'ʰ', 0x05: '►', 0x06: '⬆', 0x07: '⬇', 0x08: '∫', 0x09: '×', 0x0A: 'A', 0x0B: 'B', 0x0C: 'C', 0x0D: 'D', 0x0E: 'E', 0x0F: 'F',
     0x10: '√', 0x11: '⁻¹', 0x12: '²', 0x13: '∠', 0x14: '°', 0x15: 'ʳ', 0x16: 'ᵀ', 0x17: '≤', 0x18: '≠', 0x19: '≥', 0x1A: '⁻', 0x1B: 'ᴇ', 0x1C: '→', 0x1D: '₁₀', 0x1E: '↑', 0x1F: '↓',
     0x7F: '=', 0xB6: '´', 0xB7: '`', 0xB8: '¨', 0xB9: '¿', 0xBA: '¡', 0xBB: 'α', 0xBC: 'β', 0xBD: 'γ', 0xBE: 'Δ', 0xBF: 'δ', 0xC0: 'ε', 0xC1: 'θ', 0xC2: 'λ', 0xC3: 'μ', 0xC4: 'π', 0xC5: 'ρ',
     0xC6: 'Σ', 0xC7: 'σ', 0xC8: 'τ', 0xC9: 'φ', 0xCA: 'Ω', 0xCB: 'x̄', 0xCC: 'ȳ', 0xCD: 'ˣ', 0xCE: '…', 0xCF: '◄', 0xD0: '■', 0xD1: '⁄', 0xD2: '‐', 0xD3: '²', 0xD4: '°', 0xD5: '³', 0xD6: '↵', 0xD7: '▶'}
for i in range(10): U[0x80 + i] = '₀₁₂₃₄₅₆₇₈₉'[i]
for i, c in enumerate('ÁÀÂÄáàâäÉÈÊËéèêëÍÌÎÏíìîïÓÒÔÖóòôöÚÙÛÜúùûüÇçÑñ'): U[0x8A + i] = c
def ch(x): return chr(x) if 32 <= x < 127 else U.get(x, '<%02X>' % x)
def txt(b): return ''.join(ch(x) for x in b)
P = 7
w = lambda a: ROM[foff(P, a)] | ROM[foff(P, a) + 1] << 8
def zs(a):
    o = foff(P, a); return ROM[o:ROM.index(0, o)]
TOK = {}
for c in range(1, 256):
    p = w(0x697F + 2 * c)
    if p: TOK[c] = (p, zs(p), ROM[foff(P, 0x6881 + c)])
TOK2 = {}
for c in range(0, 0x34):
    p = w(0x72C9 + 2 * c)
    if 0x4000 <= p < 0x8000: TOK2[c] = (p, zs(p), ROM[foff(P, 0x7296 + c)])
def alpha(base, hi): return [w(base + 2 * i) for i in range(1, hi)]
ALPHA = {0: (0x6B7D, 0xB5), 1: (0x771D, 0x3F), 2: (0x732F, 0x30), 3: (0x77C4, 0x09)}
if __name__ == '__main__':
    print(len(TOK), 'jetons a un octet ;', len(TOK2), 'jetons 8E xx')
    print(' '.join('%02X=%s' % (c, txt(TOK[c][1])) for c in sorted(TOK)))
    print(' '.join('8E%02X=%s' % (c, txt(TOK2[c][1])) for c in sorted(TOK2)))
    ptrs = sorted(v[0] for v in TOK.values()); print('noms 1 octet : %04X a %04X' % (ptrs[0], ptrs[-1] + len(zs(ptrs[-1]))))
    ptrs = sorted(v[0] for v in TOK2.values()); print('noms 8E : %04X a %04X' % (ptrs[0], ptrs[-1] + len(zs(ptrs[-1]))))
    for k, (b, hi) in ALPHA.items():
        A = alpha(b, hi); print('index', k, '%04X-%04X' % (b + 2, b + 2 * hi - 1), len(A), 'noms de %04X a %04X :' % (min(A), max(A)), ' '.join(txt(zs(a)) for a in A[:14]), '...', txt(zs(A[-1])))
    import collections
    print('classes', sorted(collections.Counter(v[2] for v in TOK.values()).items()))
