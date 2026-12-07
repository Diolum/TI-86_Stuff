"""Parcours d'une routine : suit les sauts internes (JR, JP, conditionnels compris), s'arrête aux retours, rend les appels rencontrés."""
import sys, re; sys.path.insert(0, '.')
from modele import F, pageof, addr, foff
from carte import ROM
RX = re.compile(r'^(CALL|JP|JR|DJNZ)( (NZ|Z|NC|C|PO|PE|P|M),)? ?([0-9A-F]{4})$')
def relay(x):
    if x < 0x4000 and ROM[x:x + 3] in (bytes([0xCD, 0xEE, 0x28]), bytes([0xCD, 0x1B, 0x29])): return ROM[x + 5], ROM[x + 3] | ROM[x + 4] << 8
def walk(o, limit=600, follow_calls_in_page=False, follow_far=False):
    """rend (instructions visitées, appels [(page, adresse)] en ordre de rencontre)"""
    pg = pageof(o); seen = set(); todo = [o]; calls = []
    while todo and len(seen) < limit:
        q = todo.pop()
        while q in F.code and q not in seen and len(seen) < limit:
            seen.add(q); v = F.code[q]; t = v[1]; nx = q + v[0]
            m = RX.match(t)
            if t.startswith('RET') and ' ' not in t: break
            if t.startswith('JP (') : break
            if m:
                k, cond, x = m.group(1), m.group(2), int(m.group(4), 16)
                tgt = (0, x) if x < 0x4000 else (pg, x)
                if k == 'CALL':
                    r = relay(x); calls.append(r if r else tgt)
                    if follow_calls_in_page and tgt[0] == pg: todo.append(foff(*tgt))
                    elif follow_far: todo.append(foff(*(r if r else tgt)))
                elif k in ('JP', 'JR', 'DJNZ'):
                    r = relay(x)
                    if r or (tgt[0] != pg):
                        calls.append(r if r else tgt)
                        if follow_far: todo.append(foff(*(r if r else tgt)))
                    else: todo.append(foff(*tgt))
                    if not cond and k != 'DJNZ': break
            elif t.startswith('RST '):
                calls.append((0, int(t[4:6], 16)))
            q = nx
    return seen, calls
