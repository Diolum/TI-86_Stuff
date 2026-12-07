"""Petit assembleur Z80 en deux passes, pour le micrologiciel de démonstration de la TI-86.

Syntaxe : une instruction par ligne, commentaires après « ; », étiquettes suivies de « : »,
étiquettes locales commençant par « . » (rattachées à la dernière étiquette globale),
directives ORG, EQU (nom EQU expr), DB, DW, DS (taille[, valeur]), ALIGN (pas), INCBIN "fichier",
BANK n (page de ROM : les adresses de deux banques différentes peuvent se recouvrir).
Expressions : nombres décimaux, 0x.., ..h, $.., %..; + - * / % << >> & | ^ ~ et parenthèses,
HIGH(x) et LOW(x), $ pour l'adresse courante, chaînes 'c' d'un caractère.
"""
import re, sys

R8 = {'b': 0, 'c': 1, 'd': 2, 'e': 3, 'h': 4, 'l': 5, '(hl)': 6, 'a': 7}
RP = {'bc': 0, 'de': 1, 'hl': 2, 'sp': 3}
RP2 = {'bc': 0, 'de': 1, 'hl': 2, 'af': 3}
CC = {'nz': 0, 'z': 1, 'nc': 2, 'c': 3, 'po': 4, 'pe': 5, 'p': 6, 'm': 7}
ALU = {'add': 0, 'adc': 1, 'sub': 2, 'sbc': 3, 'and': 4, 'xor': 5, 'or': 6, 'cp': 7}
ROT = {'rlc': 0, 'rrc': 1, 'rl': 2, 'rr': 3, 'sla': 4, 'sra': 5, 'sll': 6, 'srl': 7}
SIMPLE = {'nop': [0x00], 'rlca': [0x07], 'rrca': [0x0F], 'rla': [0x17], 'rra': [0x1F], 'daa': [0x27], 'cpl': [0x2F], 'scf': [0x37],
          'ccf': [0x3F], 'halt': [0x76], 'exx': [0xD9], 'di': [0xF3], 'ei': [0xFB], 'neg': [0xED, 0x44], 'reti': [0xED, 0x4D],
          'retn': [0xED, 0x45], 'ldi': [0xED, 0xA0], 'ldir': [0xED, 0xB0], 'ldd': [0xED, 0xA8], 'lddr': [0xED, 0xB8],
          'cpi': [0xED, 0xA1], 'cpir': [0xED, 0xB1], 'cpd': [0xED, 0xA9], 'cpdr': [0xED, 0xB9], 'outi': [0xED, 0xA3], 'otir': [0xED, 0xB3], 'outd': [0xED, 0xAB], 'otdr': [0xED, 0xBB], 'ini': [0xED, 0xA2], 'inir': [0xED, 0xB2], 'rld': [0xED, 0x6F], 'rrd': [0xED, 0x67]}


class AsmError(Exception):
    pass


class Asm:
    def __init__(self):
        self.sym = {}
        self.out = {}          # adresse -> octet
        self.pc = 0
        self.bank = 0
        self.lastglobal = ''
        self.pass_ = 1
        self.lines = []

    # ------------------------------------------------------------ expressions
    def name(self, n):
        return self.lastglobal + n if n.startswith('.') else n

    def ev(self, s):
        s = s.strip()
        if not s:
            raise AsmError('expression vide')
        toks = re.findall(r"\$[0-9a-fA-F]+|%[01]+|0x[0-9a-fA-F]+|[0-9][0-9a-fA-F]*[hH]\b|\d+|'.'|<<|>>|[A-Za-z_.][A-Za-z0-9_.]*|\$|[-+*/%&|^~()]", s)
        if ''.join(toks).replace(' ', '') != s.replace(' ', ''):
            raise AsmError('expression illisible : ' + s)
        py = []
        for t in toks:
            tl = t.lower()
            if re.fullmatch(r'\$[0-9a-f]+', tl): py.append(str(int(tl[1:], 16)))
            elif re.fullmatch(r'%[01]+', tl): py.append(str(int(tl[1:], 2)))
            elif tl.startswith('0x'): py.append(str(int(tl, 16)))
            elif re.fullmatch(r'[0-9][0-9a-f]*h', tl): py.append(str(int(tl[:-1], 16)))
            elif tl.isdigit(): py.append(tl)
            elif t.startswith("'"): py.append(str(ord(t[1])))
            elif t == '$': py.append(str(self.pc))
            elif tl in ('high', 'low'): py.append('_' + tl)
            elif re.fullmatch(r'[A-Za-z_.][A-Za-z0-9_.]*', t):
                n = self.name(t)
                if n in self.sym: py.append(str(self.sym[n]))
                elif self.pass_ == 1: py.append('0')
                else: raise AsmError('symbole inconnu : ' + t)
            elif t == '/': py.append('//')
            else: py.append(t)
        try:
            return int(eval(' '.join(py), {'_high': lambda v: (v >> 8) & 255, '_low': lambda v: v & 255}))
        except Exception as e:
            raise AsmError('expression fausse : %s (%s)' % (s, e))

    # ------------------------------------------------------------ sortie
    def emit(self, bs):
        for b in bs:
            if self.pass_ == 2:
                k = self.bank << 16 | self.pc
                if k in self.out: raise AsmError('adresse %Xh:%04Xh écrite deux fois' % (self.bank, self.pc))
                self.out[k] = b & 255
            self.pc += 1

    def b8(self, v, signed=False):
        if self.pass_ == 2 and not (-128 <= v <= 255): raise AsmError('valeur hors d\'un octet : %d' % v)
        return v & 255

    def w16(self, v):
        if self.pass_ == 2 and not (-32768 <= v <= 65535): raise AsmError('valeur hors de 16 bits : %d' % v)
        return [v & 255, (v >> 8) & 255]

    # ------------------------------------------------------------ opérandes
    @staticmethod
    def split_ops(s):
        ops, depth, cur, q, dq = [], 0, '', False, False
        for ch in s:
            if ch == "'" and not dq: q = not q
            if ch == '"' and not q: dq = not dq
            if ch == '(' and not q and not dq: depth += 1
            if ch == ')' and not q and not dq: depth -= 1
            if ch == ',' and depth == 0 and not q and not dq: ops.append(cur.strip()); cur = ''
            else: cur += ch
        if cur.strip(): ops.append(cur.strip())
        return ops

    def idx(self, op):
        """(ix+d) ou (iy+d) : rend (préfixe, déplacement) ou None"""
        m = re.fullmatch(r'\(\s*(ix|iy)\s*([+-].*)?\)', op, re.I)
        if not m: return None
        d = self.ev(m.group(2)) if m.group(2) else 0
        if self.pass_ == 2 and not -128 <= d <= 127: raise AsmError('déplacement trop grand')
        return (0xDD if m.group(1).lower() == 'ix' else 0xFD), d & 255

    @staticmethod
    def is_mem(op):
        return op.startswith('(') and op.endswith(')') and Asm.balanced(op[1:-1])

    @staticmethod
    def balanced(s):
        d = 0
        for ch in s:
            d += ch == '('; d -= ch == ')'
            if d < 0: return False
        return d == 0

    # ------------------------------------------------------------ instructions
    def instr(self, mn, ops):
        lo = [o.lower() for o in ops]
        # moities des registres d'index (IXH, IXL, IYH, IYL) : prefixe DD ou FD devant l'instruction avec H ou L
        half = [o for o in lo if o in ('ixh', 'ixl', 'iyh', 'iyl')]
        if half:
            pre = 0xDD if half[0].startswith('ix') else 0xFD
            if any(o in ('h', 'l', '(hl)') or o.startswith('(i') for o in lo) or len({h[:2] for h in half}) > 1:
                raise AsmError('melange interdit avec ' + half[0])
            rest = [o[-1] if o in ('ixh', 'ixl', 'iyh', 'iyl') else o for o in ops]
            self.emit([pre])
            return self.instr(mn, rest)
        n = len(ops)
        e = self.emit
        if mn in SIMPLE and n == 0: return e(SIMPLE[mn])
        if mn == 'ld': return self.ld(ops, lo)
        if mn in ('push', 'pop'):
            base = 0xC5 if mn == 'push' else 0xC1
            if lo[0] in RP2: return e([base | RP2[lo[0]] << 4])
            if lo[0] in ('ix', 'iy'): return e([0xDD if lo[0] == 'ix' else 0xFD, 0xE5 if mn == 'push' else 0xE1])
        if mn in ALU:
            if n == 2 and lo[0] == 'a': ops, lo, n = ops[1:], lo[1:], 1
            if n == 2 and lo[0] == 'hl' and mn in ('add', 'adc', 'sbc'):
                r = RP[lo[1]]
                if mn == 'add': return e([0x09 | r << 4])
                return e([0xED, (0x4A if mn == 'adc' else 0x42) | r << 4])
            if n == 2 and lo[0] in ('ix', 'iy') and mn == 'add':
                p = 0xDD if lo[0] == 'ix' else 0xFD
                r = {'bc': 0, 'de': 1, 'ix': 2, 'iy': 2, 'sp': 3}[lo[1]]
                return e([p, 0x09 | r << 4])
            a = ALU[mn]
            if lo[0] in R8: return e([0x80 | a << 3 | R8[lo[0]]])
            x = self.idx(ops[0])
            if x: return e([x[0], 0x86 | a << 3, x[1]])
            return e([0xC6 | a << 3, self.b8(self.ev(ops[0]))])
        if mn in ('inc', 'dec'):
            d = mn == 'dec'
            if lo[0] in R8: return e([(0x05 if d else 0x04) | R8[lo[0]] << 3])
            if lo[0] in RP: return e([(0x0B if d else 0x03) | RP[lo[0]] << 4])
            if lo[0] in ('ix', 'iy'): return e([0xDD if lo[0] == 'ix' else 0xFD, 0x2B if d else 0x23])
            x = self.idx(ops[0])
            if x: return e([x[0], 0x35 if d else 0x34, x[1]])
        if mn in ROT:
            r = ROT[mn]
            if lo[0] in R8: return e([0xCB, r << 3 | R8[lo[0]]])
            x = self.idx(ops[0])
            if x: return e([x[0], 0xCB, x[1], r << 3 | 6])
        if mn in ('bit', 'set', 'res'):
            b = self.ev(ops[0]); base = {'bit': 0x40, 'res': 0x80, 'set': 0xC0}[mn]
            if lo[1] in R8: return e([0xCB, base | b << 3 | R8[lo[1]]])
            x = self.idx(ops[1])
            if x: return e([x[0], 0xCB, x[1], base | b << 3 | 6])
        if mn == 'jp':
            if n == 1 and lo[0] in ('(hl)', 'hl'): return e([0xE9])
            if n == 1 and lo[0] in ('(ix)', '(iy)'): return e([0xDD if 'ix' in lo[0] else 0xFD, 0xE9])
            if n == 2: return e([0xC2 | CC[lo[0]] << 3] + self.w16(self.ev(ops[1])))
            return e([0xC3] + self.w16(self.ev(ops[0])))
        if mn in ('jr', 'djnz'):
            tgt = self.ev(ops[-1]); rel = tgt - (self.pc + 2)
            if self.pass_ == 2 and not -128 <= rel <= 127: raise AsmError('saut relatif trop loin (%d)' % rel)
            if mn == 'djnz': return e([0x10, rel & 255])
            if n == 2: return e([{'nz': 0x20, 'z': 0x28, 'nc': 0x30, 'c': 0x38}[lo[0]], rel & 255])
            return e([0x18, rel & 255])
        if mn == 'call':
            if n == 2: return e([0xC4 | CC[lo[0]] << 3] + self.w16(self.ev(ops[1])))
            return e([0xCD] + self.w16(self.ev(ops[0])))
        if mn == 'ret':
            if n == 1: return e([0xC0 | CC[lo[0]] << 3])
            return e([0xC9])
        if mn == 'rst': return e([0xC7 | self.ev(ops[0])])
        if mn == 'im': return e([0xED, {0: 0x46, 1: 0x56, 2: 0x5E}[self.ev(ops[0])]])
        if mn == 'ex':
            if lo == ['de', 'hl']: return e([0xEB])
            if lo in (['af', "af'"], ['af', 'af']): return e([0x08])
            if lo == ['(sp)', 'hl']: return e([0xE3])
        if mn == 'ex' and lo in (['(sp)', 'ix'], ['(sp)', 'iy']): return e([0xDD if lo[1] == 'ix' else 0xFD, 0xE3])
        if mn == 'out' and lo[0] == '(c)' and lo[1] in R8 and lo[1] != '(hl)': return e([0xED, 0x41 | R8[lo[1]] << 3])
        if mn == 'in' and lo[1] == '(c)' and lo[0] in R8 and lo[0] != '(hl)': return e([0xED, 0x40 | R8[lo[0]] << 3])
        if mn == 'out' and lo[1] == 'a' and self.is_mem(ops[0]) and lo[0] != '(c)': return e([0xD3, self.b8(self.ev(ops[0][1:-1]))])
        if mn == 'in' and lo[0] == 'a' and self.is_mem(ops[1]) and lo[1] != '(c)': return e([0xDB, self.b8(self.ev(ops[1][1:-1]))])
        raise AsmError('instruction inconnue : %s %s' % (mn, ', '.join(ops)))

    def ld(self, ops, lo):
        e = self.emit
        d, s = lo
        if d in R8 and s in R8 and not (d == '(hl)' and s == '(hl)'): return e([0x40 | R8[d] << 3 | R8[s]])
        if d == 'a' and s == '(bc)': return e([0x0A])
        if d == 'a' and s == '(de)': return e([0x1A])
        if d == '(bc)' and s == 'a': return e([0x02])
        if d == '(de)' and s == 'a': return e([0x12])
        if d == 'sp' and s == 'hl': return e([0xF9])
        if d == 'sp' and s in ('ix', 'iy'): return e([0xDD if s == 'ix' else 0xFD, 0xF9])
        if d in ('i', 'r') and s == 'a': return e([0xED, 0x47 if d == 'i' else 0x4F])
        if d == 'a' and s in ('i', 'r'): return e([0xED, 0x57 if s == 'i' else 0x5F])
        xd, xs = self.idx(ops[0]), self.idx(ops[1])
        if xd and s in R8 and s != '(hl)': return e([xd[0], 0x70 | R8[s], xd[1]])
        if xs and d in R8 and d != '(hl)': return e([xs[0], 0x46 | R8[d] << 3, xs[1]])
        if xd: return e([xd[0], 0x36, xd[1], self.b8(self.ev(ops[1]))])
        mem_s, mem_d = self.is_mem(ops[1]), self.is_mem(ops[0])
        if d == 'a' and mem_s: return e([0x3A] + self.w16(self.ev(ops[1][1:-1])))
        if d in R8: return e([0x06 | R8[d] << 3, self.b8(self.ev(ops[1]))])
        if d in RP and not mem_s: return e([0x01 | RP[d] << 4] + self.w16(self.ev(ops[1])))
        if d in ('ix', 'iy') and not mem_s: return e([0xDD if d == 'ix' else 0xFD, 0x21] + self.w16(self.ev(ops[1])))
        if d == 'a' and mem_s: return e([0x3A] + self.w16(self.ev(ops[1][1:-1])))
        if s == 'a' and mem_d: return e([0x32] + self.w16(self.ev(ops[0][1:-1])))
        if d == 'hl' and mem_s: return e([0x2A] + self.w16(self.ev(ops[1][1:-1])))
        if s == 'hl' and mem_d: return e([0x22] + self.w16(self.ev(ops[0][1:-1])))
        if d in ('ix', 'iy') and mem_s: return e([0xDD if d == 'ix' else 0xFD, 0x2A] + self.w16(self.ev(ops[1][1:-1])))
        if s in ('ix', 'iy') and mem_d: return e([0xDD if s == 'ix' else 0xFD, 0x22] + self.w16(self.ev(ops[0][1:-1])))
        if d in RP and mem_s: return e([0xED, 0x4B | RP[d] << 4] + self.w16(self.ev(ops[1][1:-1])))
        if s in RP and mem_d: return e([0xED, 0x43 | RP[s] << 4] + self.w16(self.ev(ops[0][1:-1])))
        raise AsmError('chargement inconnu : ld %s' % ', '.join(ops))

    # ------------------------------------------------------------ passes
    def run(self, text, path='.'):
        for self.pass_ in (1, 2):
            self.pc = 0; self.bank = 0; self.lastglobal = ''; self.banksym = {}
            for no, raw in enumerate(text.split('\n'), 1):
                try:
                    self.line(raw, path)
                except AsmError as ex:
                    raise AsmError('ligne %d : %s\n  %s' % (no, ex, raw.strip()))
        return self.out

    def line(self, raw, path):
        s = raw
        # commentaire (hors chaînes)
        q = False; cut = len(s)
        for i, ch in enumerate(s):
            if ch in '"\'' : q = not q if ch == '"' else q
            if ch == ';' and not q: cut = i; break
        s = s[:cut].strip()
        if not s: return
        m = re.match(r'^([A-Za-z_.][A-Za-z0-9_.]*)\s*:\s*(.*)$', s)
        if m:
            lab = m.group(1)
            if not lab.startswith('.'): self.lastglobal = lab
            self.define(self.name(lab), self.pc)
            s = m.group(2).strip()
            if not s: return
        m = re.match(r'^([A-Za-z_.][A-Za-z0-9_.]*)\s+(equ|=)\s+(.*)$', s, re.I)
        if m:
            self.define(self.name(m.group(1)), self.ev(m.group(3))); return
        parts = s.split(None, 1)
        mn = parts[0].lower(); rest = parts[1] if len(parts) > 1 else ''
        if mn == 'org': self.pc = self.ev(rest); return
        if mn == 'bank': self.bank = self.ev(rest); return
        if mn == 'align':
            a = self.ev(rest)
            while self.pc % a: self.emit([0xFF])
            return
        if mn == 'ds':
            ops = self.split_ops(rest); n = self.ev(ops[0]); v = self.ev(ops[1]) if len(ops) > 1 else 0
            self.emit([v] * n); return
        if mn == 'db':
            for op in self.split_ops(rest):
                if op.startswith('"'): self.emit(list(op[1:-1].encode('latin1')))
                else: self.emit([self.b8(self.ev(op))])
            return
        if mn == 'dw':
            for op in self.split_ops(rest): self.emit(self.w16(self.ev(op)))
            return
        if mn == 'incbin':
            import os
            data = open(os.path.join(path, rest.strip().strip('"')), 'rb').read()
            self.emit(list(data)); return
        self.instr(mn, self.split_ops(rest))

    def define(self, n, v):
        if self.pass_ == 1 and n in self.sym and self.sym[n] != v: raise AsmError('symbole défini deux fois : ' + n)
        self.sym[n] = v
        self.banksym[n] = self.bank


def assemble(text, path='.'):
    a = Asm(); out = a.run(text, path); return a, out


if __name__ == '__main__':
    a, out = assemble(open(sys.argv[1]).read())
    lo, hi = min(out), max(out)
    print('%d octets de %04Xh à %04Xh' % (len(out), lo, hi))
