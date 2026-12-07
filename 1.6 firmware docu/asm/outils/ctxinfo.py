"""Contextes d'écran : pour chaque descripteur, installateurs, menus et textes rencontrés autour de l'installation et dans ses routines."""
import sys, re, collections, pickle, bisect; sys.path.insert(0, '.')
from modele import *
from carte3 import MENUS
import jetons
_F, _e, _a, _T2, _fa, D2, seg = pickle.load(open('travail/flow3.pkl', 'rb'))
TXT = {s[0] for s in seg if s[2] == 'text'}
code = sorted(F.code)
NOMS = {0x4B20: 'noms des constantes', 0x4B24: 'noms des vecteurs', 0x4B28: 'noms des matrices', 0x4B2C: 'noms des programmes',
        0x4B34: 'noms des listes', 0x4B3E: 'noms des listes', 0x4B42: 'noms des équations', 0x4B46: 'noms des images',
        0x4B4A: 'noms des bases de données graphiques'}
def menuname(n):
    d = ROM[foff(1, 0x4E68 + 2 * n)] | ROM[foff(1, 0x4E68 + 2 * n) + 1] << 8
    if d in MENUS and MENUS[d][1]:
        return NOMS.get(MENUS[d][1], 'noms de variables')
    if d in MENUS:
        from tables import menuitem
        return ' '.join(menuitem(x).replace('caractère ', '') for x in MENUS[d][3][:5] if x and not menuitem(x).startswith(('article', 'case')))
    return ''
def text_at(t):
    e = ROM.index(0, t); s = jetons.txt(ROM[t:e]).strip()
    return s if 2 <= len(s) <= 24 else None
def scan(starts, n=80):
    """lit le code en ligne depuis chaque adresse : menus (LD A,n puis CALL 3C7A), textes, numéro de contexte"""
    menus, texts, ctx = set(), [], set()
    for o0 in starts:
        i = bisect.bisect_left(code, o0)
        for q in code[i:i + n]:
            if pageof(q) != pageof(o0): break
            t = F.code[q][1]; prev = F.code.get(code[bisect.bisect_left(code, q) - 1])
            if t in ('CALL 3C7A', 'JP 3C7A') and prev and re.match(r'LD A,[0-9A-F]{2}$', prev[1]): menus.add(int(prev[1][-2:], 16))
            if t == 'LD (C1B4),A' and prev and re.match(r'LD A,[0-9A-F]{2}$', prev[1]): ctx.add(int(prev[1][-2:], 16))
            m = re.match(r'LD (HL|DE),([0-9A-F]{4})$', t)
            if m:
                x = int(m.group(2), 16); tt = foff(pageof(q), x) if 0x4000 <= x < 0x8000 else (x if x < 0x4000 else None)
                if tt is not None and tt in TXT:
                    s = text_at(tt)
                    if s and s not in texts: texts.append(s)
    return menus, texts, ctx
def installers(d):
    a = addr(d); pg = pageof(d); out = []
    for o, v in F.code.items():
        if re.match(r'LD (HL|DE|BC),%04X$' % a, v[1]) and (pageof(o) == pg or pg == 0): out.append(o)
    return out
ECRAN = {(4, 0x7E77): 'confirmation d\'une remise à zéro (« Are you sure? »)', (4, 0x7E84): "confirmation d'une remise à zéro", (4, 0x7E91): "confirmation d'une remise à zéro",
 (6, 0x4363): 'éditeur des constantes', (6, 0x4529): 'conditions initiales des équations différentielles', (6, 0x4850): 'écran INTERPOLATE',
 (6, 0x52EF): 'saisie des systèmes SIMULT et des polynômes POLY', (6, 0x586C): 'éditeur de programmes', (6, 0x5ECD): 'réglage de la fenêtre (WINDOW)',
 (6, 0x6817): 'second éditeur de listes, choix du nom', (6, 0x6824): 'second éditeur de listes', (6, 0x6AE1): 'calculs statistiques (menu CALC)', (6, 0x72A4): 'prévision statistique (FORECAST)',
 (6, 0x7CEF): 'réglage de la tolérance', (6, 0x7D18): 'facteurs de zoom (ZOOM FACTORS)', (9, 0x4D5D): 'écran LINK (touche kLinkIO)',
 (9, 0x54A8): 'liste des variables (VARS, CATALOG, MEM DELET)', (0xA, 0x6800): 'mémoire libre (MEM FREE)', (0xB, 0x684C): 'réglage de la table (TABLE SETUP)',
 (0xB, 0x666B): 'ligne des tracés (Plot1, Plot2, Plot3) en haut de l\'éditeur des équations', (0xB, 0x6AE4): 'tracés statistiques (STAT PLOTS)', (0xC, 0x508D): 'éditeur de matrices', (0xC, 0x5F22): 'éditeur de vecteurs', (0xA, 0x5705): 'écran de calcul',
 (1, 0x402B): 'catalogue des commandes (CATALOG)', (1, 0x68D0): 'réglages de mode (MODE)', (1, 0x6921): 'format du graphe (FORMT)',
 (1, 0x692E): "réglages d'un tracé statistique, sur le modèle de MODE", (3, 0x7CFB): 'réponse à `Input` ou `InpSt` pendant un programme',
 (4, 0x4CB6): 'graphe et dessin', (6, 0x5BE6): "ligne de saisie d'un nom", (6, 0x5F99): 'coefficients d\'un système SIMULT',
 (9, 0x638D): "message d'erreur (GOTO, QUIT)", (0xB, 0x41E6): 'éditeur de listes (LIST EDIT, STAT EDIT)', (0xB, 0x5DA2): 'table de valeurs (TABLE)',
 (0xB, 0x5DAF): 'table de valeurs, saisie d\'une valeur de x', (0xB, 0x5DBC): 'table de valeurs, équation modifiée depuis l\'en-tête d\'une colonne',
 (6, 0x405F): 'réglage des axes (AXES)', (6, 0x7420): 'éditeur des listes de statistiques, dans du code que rien n\'atteint (menus `36h` et `38h`)',
 (0xB, 0x6AF1): "définition d'un tracé statistique (« Xlist Name= »)", (0xC, 0x5804): 'solveur (« eqn: »)', (0xC, 0x60CD): 'éditeur des équations du graphe (y(x)=)'}
INFO = {}
for d in sorted(D2):
    ws = [ROM[d + 2 * i] | ROM[d + 2 * i + 1] << 8 for i in range(6)]
    ins = installers(d)
    m1, t1, c1 = scan([rstart_of(o) for o in ins if rstart_of(o) is not None], 60)
    m2, t2, c2 = scan([foff(pageof(d), w) for w in ws if w >= 0x4000], 50)
    INFO[d] = dict(routines=ws, flags=ROM[d + 12], inst=ins, menus=sorted(m1 | m2), texts=(t1 + [x for x in t2 if x not in t1]), ctx=sorted(c1 | c2))
if __name__ == '__main__':
    for d, I in INFO.items():
        print('%02X:%04X dr%02X inst %s ctx %s' % (pageof(d), addr(d), I['flags'], ','.join('%02X:%04X' % (pageof(o), addr(o)) for o in I['inst'][:3]), ['%02X' % c for c in I['ctx']]))
        print('    menus', ['%02X %s' % (m, menuname(m)[:40]) for m in I['menus']][:4], '| textes', I['texts'][:7])
def members():
    """routines dont tous les appelants sont dans le code atteint depuis un seul contexte nommé : rend {routine: clé du contexte}"""
    from cfg import walk
    from modele import CALLERS, RSTART
    RS = set(RSTART); reach = collections.defaultdict(set); area = {}
    for d, I in INFO.items():
        k = (pageof(d), addr(d)); seen = set()
        for s0 in [foff(k[0], w) for w in I['routines'] if w >= 0x4000] + list(I['inst']):
            sn, calls = walk(s0, limit=6000, follow_calls_in_page=True); seen |= sn
        area[k] = seen
        for o in seen:
            if o in RS: reach[o].add(k)
    out = {}
    for o, ks in reach.items():
        if len(ks) != 1: continue
        k = list(ks)[0]
        if k not in ECRAN: continue
        if all(c in area[k] for c in CALLERS.get(o, ())): out[o] = k
    return out
