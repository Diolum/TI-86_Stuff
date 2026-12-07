"""Rattachement : une routine sans rôle dont tous les appelants sont dans le code d'une seule fonction décrite (commande, calcul d'un jeton, fonction publiée)."""
import sys, collections; sys.path.insert(0, '.')
from modele import RSTART, RNAME, CALLERS, F, foff, pageof, addr
from cfg import walk
def anchors(roles):
    A = {}
    for o, r in roles.items():
        if r.startswith('exécute la commande '): A[o] = 'la commande ' + r.split('exécute la commande ')[1].split(' ;')[0]
        elif r.startswith('calcul de ') and ', ' in r: A[o] = 'du calcul de ' + r[len('calcul de '):].split(',')[0]
    for o, n in RNAME.items():
        if o >= 0x4000 * 2 and n.startswith('_') and o in F.code: A.setdefault(o, '`%s`' % n)
    return A
def members(roles, limit=3000):
    A = anchors(roles); RS = set(RSTART); reach = collections.defaultdict(set); area = {}
    for o, nm in A.items():
        seen, calls = walk(o, limit=limit, follow_calls_in_page=True, follow_far=True)
        area[o] = seen
        for q in seen:
            if q in RS and q != o: reach[q].add(o)
    out = {}
    for q, ks in reach.items():
        if len(ks) != 1 or q in roles or q in RNAME: continue
        k = list(ks)[0]
        if all(c in area[k] for c in CALLERS.get(q, ())): out[q] = A[k]
    return out
