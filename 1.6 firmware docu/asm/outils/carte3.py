"""Classement de tout ce qui n'est pas du code atteint : remplissage, tables, textes, constantes, code non atteint, données."""
import sys, re, pickle, collections
sys.path.insert(0, '.')
from carte import *
from carte2 import data_refs
from gaps import gaps_of
def is_float(o):
    b = ROM[o:o + 10]
    if len(b) < 10 or b[0] not in (0x00, 0x80): return False
    e = b[1] | (b[2] << 8)
    if not (0xFB00 <= e <= 0xFCFF): return False
    m = b[3:10]
    if any((x >> 4) > 9 or (x & 15) > 9 for x in m): return False
    return (m[0] >> 4) >= 1 or not any(m)
# tables dont la structure est établie : (page, début, fin incluse, genre, libellé, premier indice)
KNOWN = [
 (0x00, 0x07EC, 0x08FB, 'keytab', "Action de chaque touche, par code de touche (01h à 88h) : FFxxh tape le caractère xx, FF00h ne fait rien, sinon adresse d'un enregistrement de la page 0", 1),
 (0x00, 0x094C, 0x0B18, 'records', "Enregistrements des touches, des cases de menu et des écrans : premier octet (genre dans les bits 0 à 2), suite selon le genre, libellé facultatif ; devant un enregistrement dont le bit 7 est mis, l'adresse de celui qui le remplace pendant l'édition d'un programme ou un Input", None),
 (0x00, 0x0B1F, 0x0B24, 'records', "Enregistrements des touches, des cases de menu et des écrans : premier octet (genre dans les bits 0 à 2), suite selon le genre, libellé facultatif ; devant un enregistrement dont le bit 7 est mis, l'adresse de celui qui le remplace pendant l'édition d'un programme ou un Input", None),
 (0x00, 0x0B2B, 0x0BD4, 'records', "Enregistrements des touches, des cases de menu et des écrans : premier octet (genre dans les bits 0 à 2), suite selon le genre, libellé facultatif ; devant un enregistrement dont le bit 7 est mis, l'adresse de celui qui le remplace pendant l'édition d'un programme ou un Input", None),
 (0x00, 0x0BD9, 0x0BDD, 'records', "Enregistrements des touches, des cases de menu et des écrans : premier octet (genre dans les bits 0 à 2), suite selon le genre, libellé facultatif ; devant un enregistrement dont le bit 7 est mis, l'adresse de celui qui le remplace pendant l'édition d'un programme ou un Input", None),
 (0x03, 0x61FC, 0x624F, 'words', "Adresse de la valeur de chaque variable intégrée, par numéro (les numéros à partir de 36h rangés 13h places plus bas)", None),
 (0x04, 0x68CF, 0x68FE, 'words', "Adresses des six nombres de la fenêtre de chaque mode : fonction (68CFh), polaire (68DBh), paramétrique (68E7h), équations différentielles (68F3h)", None),
 (0x08, 0x7F21, 0x7F58, 'bytes', "getKy : nombre rendu pour chaque code de balayage 01h à 38h (dizaines = rangée, unités = colonne)", 0),
 (0x06, 0x6D8D, 0x6DC1, 'bytes', "Écran des résultats statistiques : listes de lignes (octet d'options, rangs, FDh équation, FEh PRegC, FFh fin)", 0),
 (0x06, 0x6E34, 0x6E4D, 'words', "Écran des résultats statistiques : titre de chaque modèle 00h à 0Ch", None),
 (0x06, 0x6E4E, 0x6E81, 'words', "Écran des résultats statistiques : début et fin de la liste de lignes de chaque modèle", None),
 (0x06, 0x6EF8, 0x6F11, 'words', "Écran des résultats statistiques : équation de chaque modèle (0 pour 09h et 0Ah)", None),
 (0x06, 0x6F76, 0x6FB5, 'words', "Écran des résultats statistiques : nom de chaque rang de résultat 00h à 1Fh", None),
 (0x00, 0x1AF9, 0x1B0D, 'ascii', "Message de la routine 1ADBh, que rien n'appelle", 0),
 (0x00, 0x016A, 0x016F, 'bytes', "Octets sans référence, avant la routine d'horloge (0170h)", 0),
 (0x04, 0x6044, 0x6053, 'bytes', "Codes des zooms et des dessins pilotés au curseur (second octet après FEh) : BOX, ZIN, ZOUT, PTON, PTOFF, PTCHG, VERT, CIRCL, PEN, ZOOMX, ZOOMY, ZINT, LINE, TEXT, HORIZ, EXPLR", 0),
 (0x04, 0x6054, 0x6064, 'bytes', "Octet nul, puis le numéro d'opération de chaque code (C555h), lu en sens inverse après la recherche CPIR de 6065h", 0),
 (0x09, 0x5402, 0x5417, 'ascii', "Fin d'un message : « change of », « batteries. »", 0),
 (0x0A, 0x67DF, 0x67FF, 'bytes', "Onze types de variables : adresse du nom dans la page 0 (REAL, CPLX, LIST, VECT, MATR, STRN, EQU, CONS, PRGM, GDB, PIC), puis un décalage multiple de 3", 0),
 (0x0A, 0x6A85, 0x6AA4, 'ascii', "Chiffre affiché pour chaque niveau de contraste 0 à 31 (C008h), lu en 69F5h", 0),
 (0x0B, 0x742E, 0x7431, 'bytes', "Fin de la table de noms de listes qui précède (« 1 » complété d'espaces, octet nul)", 0),
 (0x0A, 0x5A62, 0x5A6B, 'words', "Adresses des coefficients e, d, c, b et a du bloc statistique (C505h à C4DDh), lues à rebours depuis 5A6Ah par 5A47h", None),
 (0x01, 0x6806, 0x6815, 'bytes', "Deux articles de genre 4 (JP 4AAAh, la touche MORE ; libellés A-B et E-F) de la définition de menu 504Eh, que la table des numéros de menu ne désigne pas", 0),
 (0x0B, 0x73A8, 0x73C5, 'bytes', "Ligne des tracés de l'éditeur des équations : trois articles de 10 octets (voisins, ligne, colonne, options, puis deux fois le décalage de l'octet de marche du tracé à partir de C86Bh)", 0),
 (0x04, 0x5A11, 0x5A20, 'bytes', "Codes de TRACE et des articles du menu MATH (second octet après FEh)", 0),
 (0x04, 0x5A21, 0x5A30, 'bytes', "Numéros d'opération, lus en sens inverse de la table 5A11h", 0),
 (0x04, 0x5A31, 0x5A38, 'bytes', "Colonne de départ de TRACE selon xRes = 1 à 8", 0),
 (0x04, 0x4CC3, 0x4CCB, 'bytes', "Codes pour lesquels l'ouverture du graphe ne retrace rien d'abord", 0),
 (0x08, 0x7EA4, 0x7F05, 'bytes', "Test du clavier : 49 couples, code de touche attendu puis nombre affiché", 0),
 (0x00, 0x08FC, 0x094B, 'keytext', "Textes insérés par les touches : un octet de genre, le texte, un octet nul", None),
 (0x01, 0x6424, 0x664D, 'unitnames', "Noms des 90 unités de conversion : octet 98h, nom, octet nul, code de l'unité", None),
 (0x0C, 0x40CB, 0x40E0, 'words', "Conversions d'unités : adresse de la liste de facteurs de chaque catégorie, de 0 à Ah (0000h pour les températures)", None),
 (0x0C, 0x40E1, 0x40F0, 'words', "Conversions d'unités : adresse de la table de mantisses de chaque longueur, de 0 à 7 octets", None),
 (0x0C, 0x40F1, 0x4150, 'unitfac', "Facteurs de conversion des catégories 0 à 3 : exposant, puis longueur et rang de la mantisse", None),
 (0x0C, 0x416F, 0x41BA, 'unitfac', "Facteurs de conversion des catégories 5 à Ah : exposant, puis longueur et rang de la mantisse", None),
 (0x0C, 0x41BB, 0x42AE, 'unitmant', "Mantisses des facteurs de conversion, en BCD, rangées par longueur", None),
 (0x09, 0x6564, 0x65AF, 'nameptr', "Adresse du message de chaque erreur, par numéro (01h à 26h)", 1),
 (0x01, 0x4E68, 0x4F7F, 'words', "Adresse de la définition de chaque menu, par numéro (00h à 8Bh)", None),
 (0x0A, 0x4663, 0x46E2, 'bcd8', "Logarithmes décimaux : log(2), puis log(1 + 10^-k) pour k de 1 à 15 ; 16 chiffres BCD, sans exposant", ['log(2)'] + ['log(1 + 10^-%d)' % k for k in range(1, 16)]),
 (0x0A, 0x4B26, 0x4BA5, 'bcd8', "Arcs tangentes circulaires et hyperboliques de 10^-k, pour k de 1 à 8, par paires ; 16 chiffres BCD, sans exposant", [f % k for k in range(1, 9) for f in ('atan(10^-%d)', 'atanh(10^-%d)')]),
 (0x0A, 0x4BA6, 0x4C25, 'bcd8', "Corrections de gain des rotations, circulaires et hyperboliques, pour k de 1 à 8, par paires ; 16 chiffres BCD", [f % k for k in range(1, 9) for f in ('produit des (1 + 10^-2j)^-5 pour j >= %d', 'produit des (1 - 10^-2j)^-5 pour j >= %d')]),
 (0x00, 0x1510, 0x1555, 'fc10', "Constantes numérotées de 0 à 6, copiées dans OP2 par 14FDh : exposant sur deux octets (FC00h pour 10^0), puis 16 chiffres BCD", ['180/π', 'π/2', 'π/4', 'log(e)', 'π', 'π/180', 'ln(10)']),
 (0x00, 0x1556, 0x1571, 'bcd7', "Mantisses de 14 chiffres : 2π, π, π/4, π/2", ['2π', 'π', 'π/4', 'π/2']),
 (0x03, 0x60E4, 0x6173, 'statnames', "Noms des 32 résultats statistiques : longueur, caractères, rang de la case dans le bloc C415h", None),
 (0x0C, 0x432B, 0x499E, 'font', 'Grande police : caractères 01h à ECh, 7 octets par caractère, une ligne de 5 points par octet', 1),
 (0x0C, 0x4A1B, 0x5064, 'sfont', 'Petite police : caractères 01h à E6h, 7 octets par caractère : largeur, puis 6 lignes', 1),
 (0x0F, 0x45BB, 0x4C28, 'font', 'Grande police, copie du chargeur flash : caractères 01h à EBh, 7 octets par caractère', 1),
 (0x07, 0x6882, 0x6980, 'bytes', "Classe de chaque jeton d'un octet (indice = code du jeton, 01h à FFh)", 1),
 (0x07, 0x6981, 0x6B7E, 'nameptr', "Adresse du nom de chaque jeton d'un octet (indice = code du jeton, 01h à FFh)", 1),
 (0x07, 0x6B7F, 0x6CE6, 'nameptr', "Index alphabétique des noms de jetons d'un octet (180 adresses, recherche par dichotomie)", None),
 (0x07, 0x6CE7, 0x7295, 'names', "Noms des jetons d'un octet ; un nom de l'index alphabétique est suivi de son code", None),
 (0x07, 0x7296, 0x72C8, 'bytes', 'Classe de chaque jeton 8Eh xx (indice = second octet)', 0),
 (0x07, 0x72C9, 0x7330, 'nameptr', 'Adresse du nom de chaque jeton 8Eh xx (indice = second octet, 00h à 33h)', 0),
 (0x07, 0x7331, 0x738E, 'nameptr', 'Index alphabétique des noms de jetons 8Eh xx (47 adresses)', None),
 (0x07, 0x738F, 0x74F7, 'names', 'Noms des jetons 8Eh xx, chacun suivi de son second octet', None),
 (0x07, 0x74F8, 0x7535, 'bytes', 'Longueur du nom de chaque variable intégrée (indice = numéro, 00h à 3Dh)', 0),
 (0x07, 0x7536, 0x75B1, 'nameptr', 'Adresse du nom de chaque variable intégrée (jeton 3Dh xx, indice = xx)', 0),
 (0x07, 0x75B2, 0x771E, 'names', 'Noms des variables intégrées, chacun suivi de son numéro', None),
 (0x07, 0x771F, 0x779A, 'nameptr', 'Index alphabétique des variables intégrées (62 adresses)', None),
 (0x07, 0x779B, 0x77C5, 'names', 'Noms de résultats statistiques', None),
 (0x07, 0x77C6, 0x77D5, 'nameptr', 'Index alphabétique de ces huit noms', None),
 (0x07, 0x77D6, 0x782E, 'bytes', "Codes de jetons rendus par l'analyseur de texte (indice = numéro de l'état final)", 1),
 (0x07, 0x782F, 0x792E, 'bytes', 'Huit ensembles de caractères de 32 octets, un bit par caractère : chiffres binaires, octaux, décimaux, hexadécimaux, lettres, lettres et chiffres, chiffres 1 à 9, chiffres 0 à 5', None),
 (0x07, 0x792F, 0x7D64, 'lexstate', "Programme de l'analyseur de texte (601Fh) : 539 instructions de 2 octets, opération dans les 4 bits bas, argument signé dans les 12 bits hauts", None),
]
def menus_p1():
    """articles et définitions de menus de la page 1, lus par leur forme : rend (régions, articles, menus)"""
    lo, hi = foff(1, 0x57E0), foff(1, 0x6800); o = lo; items = {}
    while o < hi:
        if ROM[o] in (2, 3):
            k = o + 1; key = ROM[k]; k += 1
            if key == 0xFE and ROM[o] == 3: key = 0xFE00 | ROM[k]; k += 1
            e = ROM.find(b'\0', k)
            if 0 < e - k <= 8 and all(32 <= c < 0xD8 for c in ROM[k:e]): items[addr(o)] = (ROM[o], key, ROM[k:e], e + 1 - o); o = e + 1; continue
        o += 1
    # suites d'au moins trois articles qui se touchent
    runs = []; cur = []
    for a in sorted(items):
        if cur and cur[-1] + items[cur[-1]][3] == a: cur.append(a)
        else:
            if len(cur) >= 3: runs.append(cur)
            cur = [a]
    if len(cur) >= 3: runs.append(cur)
    keep = {a for r in runs for a in r}; items = {a: v for a, v in items.items() if a in keep}
    w = lambda a: ROM[foff(1, a)] | ROM[foff(1, a) + 1] << 8
    # définitions : lues par la table des numéros de menu (4E68h, 140 numéros)
    menus = {}; nums = {}
    for n in range(140):
        d = w(0x4E68 + 2 * n)
        if not 0x4000 <= d < 0x8000: continue
        f = ROM[foff(1, d)]
        if f & 0x10: r, f2, c, a0 = w(d + 1), None, 0, d + 3
        else: r, f2, c, a0 = None, f, ROM[foff(1, d) + 1], d + 2
        if c > 40: continue
        nums.setdefault(d, []).append(n)
        menus[d] = (f, r, c, [w(a0 + 2 * i) for i in range(c)], a0)
    last = 0
    for d in sorted(menus):
        if d < last: del menus[d]; continue
        last = menus[d][4] + 2 * menus[d][2]
    for d in menus: menus[d] = menus[d] + (nums[d],)
    reg = [(1, r[0], r[-1] + items[r[-1]][3] - 1, 'menuitems', "Articles de menu : genre (02h sous-menu, 03h touche), numéro du sous-menu ou code de touche (FEh annonce un code de deux octets), libellé, octet nul", None) for r in runs]
    reg += [(1, a, m[4] + 2 * m[2] - 1, 'menu', "Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)", None) for a, m in sorted(menus.items())]
    return reg, items, menus
MENUREG, MENUITEMS, MENUS = menus_p1()
KNOWN += MENUREG
def _genre4():
    """articles de menu de genre 4 : l'octet de genre, une instruction JP exécutée en place, le libellé et l'octet nul"""
    out = []; vus = set(); w = lambda a: ROM[foff(1, a)] | ROM[foff(1, a) + 1] << 8
    for n in range(140):
        d = w(0x4E68 + 2 * n)
        if not 0x4000 <= d < 0x8000 or ROM[foff(1, d)] & 0x10 or ROM[foff(1, d) + 1] > 40: continue
        for k in range(ROM[foff(1, d) + 1]):
            ia = w(d + 2 + 2 * k)
            if ia < 0x100 or ia >= 0x8000 or ia in vus: continue
            ip = 0 if ia < 0x4000 else 1; io = foff(ip, ia)
            if ROM[io] & 7 != 4 or ROM[io + 1] != 0xC3: continue
            vus.add(ia); e = ROM.find(b'\0', io + 4)
            if not 0 <= e - io - 4 <= 9: continue
            out.append((ip, ia, ia, 'bytes', "Article de menu de genre 4 : octet de genre ; l'instruction JP qui suit est exécutée en place (00:04AFh)", 0))
            out.append((ip, ia + 4, ia + (e - io), 'bytes', "libellé de l'article de genre 4, puis l'octet nul", 0))
    return out
KNOWN += _genre4()
# listes de réglages des écrans MODE, FORMT, table et tracés statistiques (page 01h) : la partie donnée de chaque enregistrement de 17 octets
import reglages as _rg
KNOWN += _rg.known()
KSTART = {foff(p, a): (foff(p, b) + 1, k, lab, first) for p, a, b, k, lab, first in KNOWN}
def subgaps(s, e):
    """découpe un intervalle sans code autour des tables connues : (début, fin, table ou None)"""
    out = []; pos = s
    for ks in sorted(k for k in KSTART if s <= k < e):
        ke = KSTART[ks][0]; assert ke <= e, 'table connue coupee par du code en %05X' % ks
        if ks > pos: out.append((pos, ks, None))
        out.append((ks, ke, KSTART[ks][1:])); pos = ke
    if pos < e: out.append((pos, e, None))
    return out
def classify(F, tables, fartables, desc, text=True):
    T = dict(tables); T.update(desc); seg = []   # (offset, longueur, type, détail)
    D = data_refs(F); labels = set(D)
    for s0, n0 in gaps_of(F.owner):
      for s, e, known in subgaps(s0, s0 + n0):
        if known: seg.append((s, e - s, 'tab', known)); continue
        pos = s; pg = pageof(s); dstart = None
        def flush(upto):
            nonlocal dstart
            if dstart is not None and upto > dstart: seg.append((dstart, upto - dstart, 'data', None))
            dstart = None
        while pos < e:
            b = ROM[pos]
            # 1. remplissage
            k = pos
            while k < e and ROM[k] == b: k += 1
            if (b == 0xFF and k - pos >= 4) or (b == 0x00 and k - pos >= 8):
                flush(pos); seg.append((pos, k - pos, 'fill', b)); pos = k; continue
            # 2. tables connues
            if pos in T:
                ln = 2 * len(T[pos]) + (1 if pos in desc else 0)
                if pos + ln <= e:
                    flush(pos); seg.append((pos, ln, 'desc' if pos in desc else 'ptr', T[pos])); pos += ln; continue
            # 3. mots vers des débuts d'instruction
            k = pos; ent = []
            while k + 1 < e and (k == pos or k not in labels):
                w = ROM[k] | (ROM[k + 1] << 8)
                if w < 0x100 or w >= 0x8000 or (w >= 0x4000 and pg == 0): break
                to = foff(0 if w < 0x4000 else pg, w)
                if to not in F.code or to not in F.xref and False: break
                ent.append((0 if w < 0x4000 else pg, w)); k += 2
            if len(ent) >= 4 and len(set(ent)) >= 2:
                flush(pos); seg.append((pos, 2 * len(ent), 'ptr', ent)); pos = k; continue
            # 4. pointeurs lointains (adresse, page)
            k = pos; ent = []
            while k + 2 < e:
                w = ROM[k] | (ROM[k + 1] << 8); p = ROM[k + 2]
                if not (0x4000 <= w < 0x8000 and 1 <= p <= 15) or foff(p, w) not in F.code: break
                ent.append((p, w)); k += 3
            if len(ent) >= 3:
                flush(pos); seg.append((pos, 3 * len(ent), 'farptr', ent)); pos = k; continue
            # 5. constante flottante
            if pos + 10 <= e and is_float(pos):
                flush(pos); seg.append((pos, 10, 'float', None)); pos += 10; continue
            # 6. texte
            k = pos
            while k < e and 32 <= ROM[k] < 127: k += 1
            if text and k - pos >= 4:
                if k < e and ROM[k] == 0: k += 1
                flush(pos); seg.append((pos, k - pos, 'text', None)); pos = k; continue
            if dstart is None: dstart = pos
            pos += 1
        flush(e)
    return seg
if __name__ == '__main__':
    F, exported, accepted, tables, fartables, desc = pickle.load(open('travail/flow2.pkl', 'rb'))
    seg = classify(F, tables, fartables, desc)
    tot = collections.Counter(); cnt = collections.Counter()
    for o, n, t, d in seg: tot[t] += n; cnt[t] += 1
    code = sum(1 for x in F.owner if x)
    print('code', code, '|', ' '.join('%s %d (%d zones)' % (t, tot[t], cnt[t]) for t in tot), '| total', code + sum(tot.values()))
    big = sorted([s for s in seg if s[2] == 'data'], key=lambda s: -s[1])[:45]
    print('plus grandes zones de donnees non typees :', ' '.join('%02X:%04X+%d' % (pageof(o), addr(o), n) for o, n, t, d in big))
    pickle.dump(seg, open('travail/seg0.pkl', 'wb'))
