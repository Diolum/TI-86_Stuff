#!/usr/bin/env python3
"""asm86 : assembleur Z80 pour la TI-86. Il lit un fichier source et ecrit directement le fichier a envoyer
a la calculatrice (.86p), sans autre outil. Python 3 seul, aucune bibliotheque a installer.

    python3 asm86.py source.asm                     -> SOURCE.86p a cote du source
    python3 asm86.py source.asm -o jeu.86p -n JEU   -> fichier et nom de variable choisis
    python3 asm86.py source.asm -l source.lst       -> avec un listing (adresse, octets, ligne)

La syntaxe complete est decrite dans docs/reference-assembleur.md.
"""
import os
import re
import sys

EXEC = 0xD748            # adresse ou la TI-86 recopie un programme assembleur avant de le lancer
LIMITE = 0xFA70          # au-dela, le programme ecrase la pile du processeur

R8 = {'b': 0, 'c': 1, 'd': 2, 'e': 3, 'h': 4, 'l': 5, '(hl)': 6, 'a': 7}
RP = {'bc': 0, 'de': 1, 'hl': 2, 'sp': 3}
RP2 = {'bc': 0, 'de': 1, 'hl': 2, 'af': 3}
CC = {'nz': 0, 'z': 1, 'nc': 2, 'c': 3, 'po': 4, 'pe': 5, 'p': 6, 'm': 7}
ALU = {'add': 0, 'adc': 1, 'sub': 2, 'sbc': 3, 'and': 4, 'xor': 5, 'or': 6, 'cp': 7}
ROT = {'rlc': 0, 'rrc': 1, 'rl': 2, 'rr': 3, 'sla': 4, 'sra': 5, 'sll': 6, 'srl': 7}
SIMPLE = {'nop': [0x00], 'rlca': [0x07], 'rrca': [0x0F], 'rla': [0x17], 'rra': [0x1F], 'daa': [0x27], 'cpl': [0x2F],
          'scf': [0x37], 'ccf': [0x3F], 'halt': [0x76], 'exx': [0xD9], 'di': [0xF3], 'ei': [0xFB], 'neg': [0xED, 0x44],
          'reti': [0xED, 0x4D], 'retn': [0xED, 0x45], 'ldi': [0xED, 0xA0], 'ldir': [0xED, 0xB0], 'ldd': [0xED, 0xA8],
          'lddr': [0xED, 0xB8], 'cpi': [0xED, 0xA1], 'cpir': [0xED, 0xB1], 'cpd': [0xED, 0xA9], 'cpdr': [0xED, 0xB9],
          'outi': [0xED, 0xA3], 'otir': [0xED, 0xB3], 'outd': [0xED, 0xAB], 'otdr': [0xED, 0xBB], 'ini': [0xED, 0xA2],
          'inir': [0xED, 0xB2], 'ind': [0xED, 0xAA], 'indr': [0xED, 0xBA], 'rld': [0xED, 0x6F], 'rrd': [0xED, 0x67]}
MNEMO = set(SIMPLE) | set(ALU) | set(ROT) | {'ld', 'push', 'pop', 'inc', 'dec', 'bit', 'set', 'res', 'jp', 'jr', 'djnz',
                                               'call', 'ret', 'rst', 'im', 'ex', 'in', 'out'}
# directives : nom courant, et les autres ecritures acceptees (avec ou sans point, facon TASM ou Zilog)
DIRECTIVES = {'org': 'org', 'equ': 'equ', 'db': 'db', 'byte': 'db', 'defb': 'db', 'defm': 'db', 'text': 'db',
              'dw': 'dw', 'word': 'dw', 'defw': 'dw', 'ds': 'ds', 'block': 'ds', 'defs': 'ds', 'align': 'align',
              'include': 'include', 'incbin': 'incbin', 'end': 'end'}
NOM = r'[A-Za-z_.][A-Za-z0-9_.]*'


class AsmError(Exception):
    pass


def directive(mot):
    m = mot.lower().lstrip('.#')
    return DIRECTIVES.get(m)


# Caracteres hors ASCII acceptes dans un texte "..." ou une constante 'c' : leur code dans la police de la TI-86.
TI_CAR = {}
for _code, _cars in ((0x8A, 'ÁÀÂÄáàâäÉÈÊËéèêëÍÌÎÏíìîïÓÒÔÖóòôöÚÙÛÜúùûüÇçÑñ'), (0xBB, 'αβγΔδεθλμπρΣστφΩ'), (0x80, '₀₁₂₃₄₅₆₇₈₉')):
    for _i, _c in enumerate(_cars): TI_CAR[_c] = _code + _i
TI_CAR.update({'∫': 0x08, '×': 0x09, '√': 0x10, '²': 0x12, '∠': 0x13, '°': 0x14, '≤': 0x17, '≠': 0x18, '≥': 0x19, '→': 0x1C,
               '↑': 0x1E, '↓': 0x1F, '¿': 0xB9, '¡': 0xBA, 'µ': 0xC3, '…': 0xCE, '³': 0xD5})


def code_ti(c):
    """Code d'un caractere dans la police de la TI-86."""
    if ord(c) < 0x80: return ord(c)
    if c in TI_CAR: return TI_CAR[c]
    raise AsmError('le caractere %s n\'a pas d\'equivalent connu sur la TI-86 : le donner par son code ou son nom (docs/reference-caracteres.md)' % c)


def sans_commentaire(s):
    """Coupe la ligne au premier ; qui n'est ni dans une chaine "..." ni dans une constante 'c'."""
    i, n = 0, len(s)
    while i < n:
        ch = s[i]
        if ch == '"':
            j = s.find('"', i + 1)
            if j < 0: raise AsmError('guillemet non ferme')
            i = j + 1; continue
        if ch == "'" and i + 2 < n and s[i + 2] == "'":
            i += 3; continue
        if ch == ';': return s[:i]
        i += 1
    return s


class Asm:
    def __init__(self, chemins=()):
        self.sym = {}
        self.out = {}            # adresse -> octet
        self.pc = None           # None tant que rien n'est ecrit : ORG par defaut = D748h
        self.lastglobal = ''
        self.pass_ = 1
        self.chemins = list(chemins)
        self.listing = []        # (adresse, octets, fichier, numero, texte)
        self.etiq = set()        # noms definis comme etiquettes (pas par EQU)
        self.courant = []        # octets de la ligne en cours

    # ------------------------------------------------------------ expressions
    def name(self, n):
        return self.lastglobal + n if n.startswith('.') else n

    def ici(self):
        return EXEC if self.pc is None else self.pc

    def ev(self, s):
        s = s.strip()
        if not s: raise AsmError('expression vide')
        py = []; i = 0; n = len(s); operande = True       # operande : on attend un nombre, un nom ou une parenthese
        while i < n:
            ch = s[i]
            if ch in ' \t': i += 1; continue
            reste = s[i:]
            if operande:
                m = (re.match(r'0[xX][0-9a-fA-F]+', reste) or re.match(r'\$[0-9a-fA-F]+', reste)
                     or re.match(r'%[01]+', reste) or re.match(r'[0-9][0-9a-fA-F]*[hH](?![A-Za-z0-9_])', reste)
                     or re.match(r'[01]+[bB](?![A-Za-z0-9_])', reste) or re.match(r'\d+(?![A-Za-z0-9_])', reste))
                if m:
                    t = m.group(0).lower()
                    if t.startswith('0x'): v = int(t, 16)
                    elif t.startswith('$'): v = int(t[1:], 16)
                    elif t.startswith('%'): v = int(t[1:], 2)
                    elif t.endswith('h'): v = int(t[:-1], 16)
                    elif t.endswith('b'): v = int(t[:-1], 2)
                    else: v = int(t)
                    py.append(str(v)); i += len(t); operande = False; continue
                if ch == "'" and i + 2 < n and s[i + 2] == "'":
                    py.append(str(code_ti(s[i + 1]))); i += 3; operande = False; continue
                if ch == '$': py.append(str(self.ici())); i += 1; operande = False; continue
                m = re.match(NOM, reste)
                if m:
                    t = m.group(0)
                    if t.lower() in ('high', 'low') and reste[len(t):].lstrip().startswith('('):
                        py.append('_' + t.lower()); i += len(t); continue
                    nom = self.name(t)
                    if nom in self.sym: py.append(str(self.sym[nom]))
                    elif self.pass_ == 1: py.append('0')
                    else:
                        proches = [k for k in self.sym if k.lower() == nom.lower()]
                        raise AsmError('symbole inconnu : ' + t + (' (majuscules et minuscules comptent : %s existe)' % proches[0] if proches else ''))
                    i += len(t); operande = False; continue
                if ch in '-+~': py.append(ch); i += 1; continue
                if ch == '(': py.append(ch); i += 1; continue
                raise AsmError('expression illisible : ' + s)
            if reste[:2] in ('<<', '>>'): py.append(reste[:2]); i += 2; operande = True; continue
            if ch in '+-*%&|^': py.append(ch); i += 1; operande = True; continue
            if ch == '/': py.append('//'); i += 1; operande = True; continue
            if ch == ')': py.append(ch); i += 1; continue
            raise AsmError('expression illisible : ' + s)
        try:
            return int(eval(' '.join(py), {'__builtins__': {}, '_high': lambda v: (v >> 8) & 255, '_low': lambda v: v & 255}))
        except Exception:
            raise AsmError('expression fausse : ' + s)

    # ------------------------------------------------------------ sortie
    def emit(self, bs):
        if self.pc is None: self.pc = EXEC
        for b in bs:
            if self.pass_ == 2:
                if self.pc in self.out: raise AsmError('adresse %04Xh ecrite deux fois' % self.pc)
                if self.pc > 0xFFFF: raise AsmError('adresse au-dela de FFFFh')
                self.out[self.pc] = b & 255
                self.courant.append(b & 255)
            self.pc += 1

    def b8(self, v):
        if self.pass_ == 2 and not (-128 <= v <= 255): raise AsmError('valeur hors d\'un octet : %d' % v)
        return v & 255

    def w16(self, v):
        if self.pass_ == 2 and not (-32768 <= v <= 65535): raise AsmError('valeur hors de 16 bits : %d' % v)
        return [v & 255, (v >> 8) & 255]

    # ------------------------------------------------------------ operandes
    @staticmethod
    def split_ops(s):
        ops, depth, cur, i, n = [], 0, '', 0, len(s)
        while i < n:
            ch = s[i]
            if ch == '"':
                j = s.find('"', i + 1); cur += s[i:j + 1]; i = j + 1; continue
            if ch == "'" and i + 2 < n and s[i + 2] == "'":
                cur += s[i:i + 3]; i += 3; continue
            if ch == '(': depth += 1
            if ch == ')': depth -= 1
            if ch == ',' and depth == 0: ops.append(cur.strip()); cur = ''
            else: cur += ch
            i += 1
        if cur.strip(): ops.append(cur.strip())
        return ops

    def idx(self, op):
        """(ix+d) ou (iy+d) : rend (prefixe, deplacement) ou None"""
        m = re.fullmatch(r'\(\s*(ix|iy)\s*([+-].*)?\)', op, re.I)
        if not m: return None
        d = self.ev(m.group(2)) if m.group(2) else 0
        if self.pass_ == 2 and not -128 <= d <= 127: raise AsmError('deplacement hors de -128..127')
        return (0xDD if m.group(1).lower() == 'ix' else 0xFD), d & 255

    @staticmethod
    def is_mem(op):
        if not (op.startswith('(') and op.endswith(')')): return False
        d = 0
        for ch in op[1:-1]:
            d += ch == '('; d -= ch == ')'
            if d < 0: return False
        return d == 0

    # ------------------------------------------------------------ instructions
    def instr(self, mn, ops):
        lo = [o.lower().replace(' ', '') if not o.startswith(('"', "'")) else o for o in ops]
        half = [o for o in lo if o in ('ixh', 'ixl', 'iyh', 'iyl')]
        if half:                 # moities de IX et IY : prefixe DD ou FD devant l'instruction ecrite avec H ou L
            pre = 0xDD if half[0].startswith('ix') else 0xFD
            if any(o in ('h', 'l', '(hl)') or o.startswith('(i') for o in lo) or len({h[:2] for h in half}) > 1:
                raise AsmError('melange interdit avec ' + half[0])
            self.emit([pre])
            return self.instr(mn, [o[-1] if o.lower() in ('ixh', 'ixl', 'iyh', 'iyl') else o for o in ops])
        n = len(ops)
        e = self.emit
        try:
            if mn in SIMPLE and n == 0: return e(SIMPLE[mn])
            if mn == 'ld' and n == 2: return self.ld(ops, lo)
            if mn in ('push', 'pop') and n == 1:
                if lo[0] in RP2: return e([(0xC5 if mn == 'push' else 0xC1) | RP2[lo[0]] << 4])
                if lo[0] in ('ix', 'iy'): return e([0xDD if lo[0] == 'ix' else 0xFD, 0xE5 if mn == 'push' else 0xE1])
            if mn in ALU and n in (1, 2):
                if n == 2 and lo[0] == 'a': ops, lo, n = ops[1:], lo[1:], 1
                if n == 2 and lo[0] == 'hl' and mn in ('add', 'adc', 'sbc') and lo[1] in RP:
                    r = RP[lo[1]]
                    if mn == 'add': return e([0x09 | r << 4])
                    return e([0xED, (0x4A if mn == 'adc' else 0x42) | r << 4])
                if n == 2 and lo[0] in ('ix', 'iy') and mn == 'add':
                    r = {'bc': 0, 'de': 1, lo[0]: 2, 'sp': 3}[lo[1]]
                    return e([0xDD if lo[0] == 'ix' else 0xFD, 0x09 | r << 4])
                if n == 1:
                    a = ALU[mn]
                    if lo[0] in R8: return e([0x80 | a << 3 | R8[lo[0]]])
                    x = self.idx(ops[0])
                    if x: return e([x[0], 0x86 | a << 3, x[1]])
                    if lo[0] not in RP and lo[0] not in ('ix', 'iy', 'af'): return e([0xC6 | a << 3, self.b8(self.ev(ops[0]))])
            if mn in ('inc', 'dec') and n == 1:
                d = mn == 'dec'
                if lo[0] in R8: return e([(0x05 if d else 0x04) | R8[lo[0]] << 3])
                if lo[0] in RP: return e([(0x0B if d else 0x03) | RP[lo[0]] << 4])
                if lo[0] in ('ix', 'iy'): return e([0xDD if lo[0] == 'ix' else 0xFD, 0x2B if d else 0x23])
                x = self.idx(ops[0])
                if x: return e([x[0], 0x35 if d else 0x34, x[1]])
            if mn in ROT and n == 1:
                r = ROT[mn]
                if lo[0] in R8: return e([0xCB, r << 3 | R8[lo[0]]])
                x = self.idx(ops[0])
                if x: return e([x[0], 0xCB, x[1], r << 3 | 6])
            if mn in ('bit', 'set', 'res') and n == 2:
                b = self.ev(ops[0]); base = {'bit': 0x40, 'res': 0x80, 'set': 0xC0}[mn]
                if not 0 <= b <= 7: raise AsmError('numero de bit hors de 0..7')
                if lo[1] in R8: return e([0xCB, base | b << 3 | R8[lo[1]]])
                x = self.idx(ops[1])
                if x: return e([x[0], 0xCB, x[1], base | b << 3 | 6])
            if mn == 'jp':
                if n == 1 and lo[0] in ('(hl)', 'hl'): return e([0xE9])
                if n == 1 and lo[0] in ('(ix)', '(iy)', 'ix', 'iy'): return e([0xDD if 'ix' in lo[0] else 0xFD, 0xE9])
                if n == 2 and lo[0] in CC: return e([0xC2 | CC[lo[0]] << 3] + self.w16(self.ev(ops[1])))
                if n == 1: return e([0xC3] + self.w16(self.ev(ops[0])))
            if mn in ('jr', 'djnz') and n in (1, 2):
                tgt = self.ev(ops[-1]); rel = tgt - (self.ici() + 2)
                if self.pass_ == 2 and not -128 <= rel <= 127:
                    raise AsmError('saut relatif trop loin (%d octets) : utiliser JP' % rel)
                if mn == 'djnz' and n == 1: return e([0x10, rel & 255])
                if mn == 'jr' and n == 2 and lo[0] in ('nz', 'z', 'nc', 'c'):
                    return e([{'nz': 0x20, 'z': 0x28, 'nc': 0x30, 'c': 0x38}[lo[0]], rel & 255])
                if mn == 'jr' and n == 2: raise AsmError('JR n\'accepte que les conditions NZ, Z, NC et C')
                if mn == 'jr': return e([0x18, rel & 255])
            if mn == 'call':
                if n == 2 and lo[0] in CC: return e([0xC4 | CC[lo[0]] << 3] + self.w16(self.ev(ops[1])))
                if n == 1: return e([0xCD] + self.w16(self.ev(ops[0])))
            if mn == 'ret':
                if n == 1 and lo[0] in CC: return e([0xC0 | CC[lo[0]] << 3])
                if n == 0: return e([0xC9])
            if mn == 'rst' and n == 1:
                v = self.ev(ops[0])
                if v not in (0, 8, 16, 24, 32, 40, 48, 56): raise AsmError('RST : 00h, 08h, 10h, 18h, 20h, 28h, 30h ou 38h')
                return e([0xC7 | v])
            if mn == 'im' and n == 1: return e([0xED, {0: 0x46, 1: 0x56, 2: 0x5E}[self.ev(ops[0])]])
            if mn == 'ex' and n == 2:
                if lo == ['de', 'hl']: return e([0xEB])
                if lo in (['af', "af'"], ['af', 'af']): return e([0x08])
                if lo == ['(sp)', 'hl']: return e([0xE3])
                if lo in (['(sp)', 'ix'], ['(sp)', 'iy']): return e([0xDD if lo[1] == 'ix' else 0xFD, 0xE3])
            if mn == 'out' and n == 2:
                if lo[0] == '(c)' and lo[1] in R8 and lo[1] != '(hl)': return e([0xED, 0x41 | R8[lo[1]] << 3])
                if lo[1] == 'a' and self.is_mem(ops[0]): return e([0xD3, self.b8(self.ev(ops[0][1:-1]))])
            if mn == 'in' and n == 2:
                if lo[1] == '(c)' and lo[0] in R8 and lo[0] != '(hl)': return e([0xED, 0x40 | R8[lo[0]] << 3])
                if lo[0] == 'a' and self.is_mem(ops[1]): return e([0xDB, self.b8(self.ev(ops[1][1:-1]))])
        except KeyError:
            pass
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
        if xd and not xs and s not in RP and s not in ('ix', 'iy'): return e([xd[0], 0x36, xd[1], self.b8(self.ev(ops[1]))])
        mem_s, mem_d = self.is_mem(ops[1]), self.is_mem(ops[0])
        reg16 = set(RP) | {'ix', 'iy', 'af'}
        if d == 'a' and mem_s: return e([0x3A] + self.w16(self.ev(ops[1][1:-1])))
        if s == 'a' and mem_d: return e([0x32] + self.w16(self.ev(ops[0][1:-1])))
        if d in R8 and not mem_s and s not in reg16: return e([0x06 | R8[d] << 3, self.b8(self.ev(ops[1]))])
        if d in RP and not mem_s and s not in reg16 and s not in R8: return e([0x01 | RP[d] << 4] + self.w16(self.ev(ops[1])))
        if d in ('ix', 'iy') and not mem_s and s not in reg16 and s not in R8:
            return e([0xDD if d == 'ix' else 0xFD, 0x21] + self.w16(self.ev(ops[1])))
        if d == 'hl' and mem_s: return e([0x2A] + self.w16(self.ev(ops[1][1:-1])))
        if s == 'hl' and mem_d: return e([0x22] + self.w16(self.ev(ops[0][1:-1])))
        if d in ('ix', 'iy') and mem_s: return e([0xDD if d == 'ix' else 0xFD, 0x2A] + self.w16(self.ev(ops[1][1:-1])))
        if s in ('ix', 'iy') and mem_d: return e([0xDD if s == 'ix' else 0xFD, 0x22] + self.w16(self.ev(ops[0][1:-1])))
        if d in RP and mem_s: return e([0xED, 0x4B | RP[d] << 4] + self.w16(self.ev(ops[1][1:-1])))
        if s in RP and mem_d: return e([0xED, 0x43 | RP[s] << 4] + self.w16(self.ev(ops[0][1:-1])))
        raise AsmError('chargement impossible : ld %s' % ', '.join(ops))

    # ------------------------------------------------------------ lecture des sources
    def trouver(self, nom, dossier):
        for d in [dossier] + self.chemins:
            p = os.path.join(d, nom)
            if os.path.isfile(p): return p
        raise AsmError('fichier introuvable : %s (cherche dans %s)' % (nom, ', '.join([dossier] + self.chemins)))

    def lire(self, chemin, pile=()):
        """Lignes du fichier et de ses INCLUDE, dans l'ordre : (fichier, numero, texte)."""
        if chemin in pile: raise AsmError('inclusion en boucle : ' + chemin)
        with open(chemin, 'rb') as f: octets = f.read()
        try: texte = octets.decode('utf-8-sig')          # UTF-8, avec ou sans marque de debut
        except UnicodeDecodeError: texte = octets.decode('cp1252', 'replace')
        brut = texte.replace('\r', '').split('\n')
        lignes = []
        for no, raw in enumerate(brut, 1):
            try:
                s = sans_commentaire(raw).strip()
                mots = s.split(None, 1)
                if mots and directive(mots[0]) == 'include' and (mots[0][0] in '.#' or mots[0].lower() == 'include'):
                    nom = mots[1].strip().strip('"<>') if len(mots) > 1 else ''
                    lignes += self.lire(self.trouver(nom, os.path.dirname(chemin) or '.'), pile + (chemin,))
                    continue
            except AsmError as ex:
                raise AsmError('%s, ligne %d : %s\n    %s' % (chemin, no, ex, raw.strip()))
            lignes.append((chemin, no, raw))
        return lignes

    # ------------------------------------------------------------ passes
    def run(self, chemin):
        lignes = self.lire(chemin)
        premier = {}
        for self.pass_ in (1, 2):
            self.pc = None; self.lastglobal = ''; self.fini = False
            for fichier, no, raw in lignes:
                if self.fini: break
                self.courant = []; adr = self.ici()
                try:
                    self.line(raw, os.path.dirname(fichier) or '.')
                except AsmError as ex:
                    raise AsmError('%s, ligne %d : %s\n    %s' % (fichier, no, ex, raw.strip()))
                if self.pass_ == 2: self.listing.append((adr, bytes(self.courant), fichier, no, raw))
            if self.pass_ == 1: premier = dict(self.sym)
        for k, v in self.sym.items():
            if premier.get(k) != v:
                raise AsmError('%s : le symbole %s change de valeur entre les deux passes (%s puis %s). Une taille (DS, ORG, ALIGN) '
                               'depend sans doute d\'un symbole defini plus bas.' % (chemin, k, premier.get(k), v))
        return self.out

    def line(self, raw, dossier):
        s = sans_commentaire(raw)
        colonne0 = bool(s) and s[0] not in ' \t'
        s = s.strip()
        if not s: return
        m = re.match(r'^(%s)\s*:\s*(.*)$' % NOM, s)
        if m and m.group(1).lower() in MNEMO:
            raise AsmError('etiquette refusee : %s est le nom d\'une instruction' % m.group(1))
        if m:
            lab = m.group(1)
            s = m.group(2).strip()
        else:
            lab = None
            mots = s.split(None, 1)
            # etiquette sans deux-points : en colonne 0, et le mot n'est ni une instruction ni une directive
            suite = mots[1].strip() if len(mots) > 1 else ''
            est_equ = re.match(r'^(?:\.?equ\s|=)', suite, re.I) is not None      # NOM equ valeur, meme en retrait
            if re.fullmatch(NOM, mots[0]) and (est_equ or (colonne0 and mots[0].lower() not in MNEMO and not directive(mots[0]))):
                lab = mots[0]; s = suite
        m = re.match(r'^(?:\.?equ\s+|=\s*)(.*)$', s, re.I) if lab else None
        if m:
            self.define(self.name(lab), self.ev(m.group(1))); return
        if lab:
            if not lab.startswith('.'): self.lastglobal = lab
            self.define(self.name(lab), self.ici())
            self.etiq.add(self.name(lab))
            if not s: return
        parts = s.split(None, 1)
        mot = parts[0]; rest = parts[1].strip() if len(parts) > 1 else ''
        d = directive(mot) if (mot[0] in '.#' or mot.lower() in DIRECTIVES) else None
        if d == 'org':
            v = self.ev(rest)
            if not 0 <= v <= 0xFFFF: raise AsmError('ORG hors de 0000h..FFFFh')
            self.pc = v; return
        if d == 'end': self.fini = True; return
        if d == 'equ': raise AsmError('EQU s\'ecrit : NOM equ valeur')
        if d == 'align':
            a = self.ev(rest)
            if a < 1: raise AsmError('ALIGN attend un pas positif')
            while self.ici() % a: self.emit([0])
            return
        if d == 'ds':
            ops = self.split_ops(rest); n = self.ev(ops[0]); v = self.ev(ops[1]) if len(ops) > 1 else 0
            if n < 0: raise AsmError('DS attend une taille positive')
            self.emit([self.b8(v)] * n); return
        if d == 'db':
            ops = self.split_ops(rest)
            if not ops: raise AsmError('DB sans valeur')
            for op in ops:
                if op.startswith('"') and op.endswith('"') and len(op) >= 2: self.emit([code_ti(c) for c in op[1:-1]])
                else: self.emit([self.b8(self.ev(op))])
            return
        if d == 'dw':
            ops = self.split_ops(rest)
            if not ops: raise AsmError('DW sans valeur')
            for op in ops: self.emit(self.w16(self.ev(op)))
            return
        if d == 'incbin':
            with open(self.trouver(rest.strip().strip('"'), dossier), 'rb') as f: self.emit(list(f.read()))
            return
        if d == 'include': raise AsmError('INCLUDE doit etre seul sur sa ligne')
        mn = mot.lower()
        if mn not in MNEMO: raise AsmError('instruction ou directive inconnue : ' + mot)
        self.instr(mn, self.split_ops(rest))

    def define(self, n, v):
        if self.pass_ == 1 and n in self.sym and self.sym[n] != v: raise AsmError('symbole defini deux fois : ' + n)
        self.sym[n] = v


def assemble(chemin, chemins=()):
    """Assemble le fichier : rend (assembleur, {adresse: octet})."""
    a = Asm(chemins)
    return a, a.run(chemin)


def bloc(out):
    """Octets de la plus basse a la plus haute adresse ecrite ; les trous sont refuses."""
    lo, hi = min(out), max(out)
    trous = [x for x in range(lo, hi + 1) if x not in out]
    if trous: raise AsmError('trou dans le code a l\'adresse %04Xh : un ORG a saute des octets (remplir avec DS)' % trous[0])
    return lo, bytes(out[x] for x in range(lo, hi + 1))


def ecrire_listing(a, chemin):
    with open(chemin, 'w', encoding='utf-8') as f:
        for adr, octets, fichier, no, raw in a.listing:
            h = ' '.join('%02X' % b for b in octets[:6]) + (' ...' if len(octets) > 6 else '')
            f.write('%04X  %-22s %s\n' % (adr, h, raw.rstrip()))
        f.write('\n; Symboles\n')
        for k in sorted(a.sym, key=lambda k: (a.sym[k], k)):
            f.write('; %04Xh  %s\n' % (a.sym[k] & 0xFFFF, k))


def ecrire_etiquettes(a, chemin, nom):
    """Etiquettes du programme, au format que lit l'emulateur du depot (menu Fichier)."""
    with open(chemin, 'w', encoding='utf-8') as f:
        f.write('# Etiquettes du programme %s (asm86.py)\n' % nom)
        for k in sorted(a.etiq, key=lambda k: (a.sym[k], k)):
            v = a.sym[k] & 0xFFFF
            if v < 0xC000: continue                               # hors de la page 0 de la RAM
            f.write('U %05X %s\n' % (0x40000 + v - 0xC000, k))     # note a l'adresse physique : ligne du listing, cible des CALL
            f.write('M %04X %s\n' % (v, k))                        # nom de la case : instructions qui la lisent ou l'ecrivent


def main(argv):
    import argparse
    p = argparse.ArgumentParser(description='Assembleur Z80 pour la TI-86 : source .asm -> fichier .86p')
    p.add_argument('source')
    p.add_argument('-o', '--sortie', help='fichier a ecrire (.86p, ou .86s avec --chaine)')
    p.add_argument('-n', '--nom', help='nom de la variable dans la calculatrice (8 caracteres au plus)')
    p.add_argument('-I', '--include', action='append', default=[], help='dossier ou chercher les INCLUDE')
    p.add_argument('-l', '--listing', help='ecrit un listing : adresse, octets, ligne source, puis les symboles')
    p.add_argument('--bin', help='ecrit aussi les octets bruts dans ce fichier')
    p.add_argument('--etiquettes', help='ecrit les etiquettes du programme pour l\'emulateur du depot (menu Fichier)')
    p.add_argument('--hexa', help='ecrit le programme en chiffres hexadecimaux, a taper sur la calculatrice apres AsmPrgm')
    p.add_argument('--chaine', action='store_true', help='ecrit une variable chaine (.86s) : donnees ou code a charger soi-meme')
    o = p.parse_args(argv)
    ici = os.path.dirname(os.path.abspath(__file__))
    sys.path.insert(0, ici)
    import ti86file
    chemins = o.include + [os.path.join(ici, '..', 'include'), os.path.join(ici, '..', 'lib')]
    try:
        a, out = assemble(o.source, chemins)
        if not out: raise AsmError(o.source + ' : aucun octet produit')
        debut, code = bloc(out)
        base = os.path.splitext(os.path.basename(o.source))[0]
        nom = o.nom or re.sub(r'[^A-Za-z0-9]', '', base)[:8].upper()
        if not nom or not re.fullmatch(r'[A-Za-z][A-Za-z0-9]{0,7}', nom):
            raise AsmError('nom de variable refuse : %r (une lettre, puis lettres ou chiffres, 8 caracteres au plus ; option -n)' % nom)
        ext = '.86s' if o.chaine else '.86p'
        sortie = o.sortie or os.path.join(os.path.dirname(o.source) or '.', nom + ext)
        if not o.chaine and debut != EXEC:
            raise AsmError('%s : le programme commence en %04Xh. Un programme lance par Asm( tourne en D748h : '
                           'mettre « org _asm_exec_ram » (ou rien) avant la premiere instruction.' % (o.source, debut))
        ti86file.write(sortie, [ti86file.string(nom, code) if o.chaine else ti86file.program(nom, code)])
        if o.bin:
            with open(o.bin, 'wb') as f: f.write(code)
        if o.listing: ecrire_listing(a, o.listing)
        if o.etiquettes: ecrire_etiquettes(a, o.etiquettes, nom)
        if o.hexa:
            with open(o.hexa, 'w') as f:
                f.write('AsmPrgm\n' + ''.join(code[i:i + 8].hex().upper() + '\n' for i in range(0, len(code), 8)))
    except AsmError as ex:
        print('Erreur : %s' % ex, file=sys.stderr)
        return 1
    print('%s : %d octets de %04Xh a %04Xh, variable %s' % (sortie, len(code), debut, debut + len(code) - 1, nom))
    if not o.chaine and debut + len(code) > LIMITE:
        print('Attention : le programme depasse FA70h (%d octets de trop). Il ecraserait la pile du processeur.'
              % (debut + len(code) - LIMITE), file=sys.stderr)
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
