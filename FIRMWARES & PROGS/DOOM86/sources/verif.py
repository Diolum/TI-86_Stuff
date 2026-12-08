"""verif.py : controle des niveaux (tailles, tout est-il atteignable, la sortie aussi) et trajets d'essai (trajets.json).

Le joueur est promene sur une grille de 8 unites avec les regles de physique.py : il prend les cles a sa portee, ouvre les
portes qu'il peut ouvrir, et doit finir devant l'interrupteur de sortie. Barils, colonnes et lampes barrent le passage."""
import sys, json, collections
import niveaux, carte, physique, export

PAS = 8


def explorer(e, depart, blocs):
    """Positions atteignables depuis depart (portes dans leur etat courant) : position -> precedente."""
    vu = {depart: None}; file = collections.deque([depart])
    while file:
        x, y = file.popleft()
        solici = e.sol[e.case(x, y)]
        for dx, dy in ((PAS, 0), (-PAS, 0), (0, PAS), (0, -PAS)):
            q = (x + dx, y + dy)
            if q in vu or e.case(q[0], q[1]) == 0xFF or not e.passe(q[0], q[1], solici): continue
            if any(abs(q[0] - bx) < 36 and abs(q[1] - by) < 36 for bx, by in blocs): continue
            vu[q] = (x, y); file.append(q)
    return vu


def chemin(vu, but):
    out = []
    while but is not None: out.append(but); but = vu[but]
    return out[::-1]


def proche(vu, x, y, portee, depuis):
    """Position atteignable la plus proche du joueur parmi celles a portee de (x, y)."""
    c = [p for p in vu if abs(p[0] - x) <= portee and abs(p[1] - y) <= portee]
    if not c: return None
    return min(c, key=lambda p: len(chemin(vu, p)))


def niveau(n, bavard=True, tout=False):
    t = export.tables(n)
    d = niveaux.NIVEAUX[n]
    e = physique.Etat()
    blocs = [(x, y) for g, x, y in carte.CHOSES if g in (17, 44, 45)]
    x0, y0 = (e.x // PAS) * PAS, (e.y // PAS) * PAS
    assert e.passe(x0, y0, e.sol[e.case(x0, y0)]), "depart dans un mur"
    pos = (x0, y0); trajet = []; cles = set(); ouvertes = set(); faits = set()

    def aller(vu, but):
        nonlocal pos
        ch = chemin(vu, but)
        for i in range(2, len(ch), 2): trajet.append(('va', ch[i][0], ch[i][1], 0))
        if len(ch) > 1: trajet.append(('va', but[0], but[1], 0))
        pos = but

    while True:
        vu = explorer(e, pos, blocs)
        cibles = []
        for i, (g, x, y) in enumerate(carte.CHOSES):          # cles a prendre
            if g in (13, 18, 19) and g not in cles:
                p = proche(vu, x, y, 8, pos)
                if p: cibles.append((len(chemin(vu, p)), 'cle', g, p))
        for i, (s, haut, genre) in enumerate(carte.PORTES):    # portes a ouvrir
            if i in ouvertes: continue
            if genre in physique.CLE_PORTE and physique.CLE_PORTE[genre] not in cles: continue
            cx, cy = physique.centre_porte(s)
            p = proche(vu, cx, cy, 56, pos)
            if p: cibles.append((len(chemin(vu, p)), 'porte', i, p))
        if not cibles: break
        _, quoi, v, p = min(cibles)
        aller(vu, p)
        if quoi == 'cle': cles.add(v)
        else:
            trajet += [('utilise',), ('attend', 30, 0)]
            ouvertes.add(v); s, haut, genre = carte.PORTES[v]; e.plaf[s] = haut
    vu = explorer(e, pos, blocs)
    manque = []
    for g, x, y in carte.CHOSES:
        portee = 44 if g in (14, 43) else 36 if g in (17, 44, 45) else 20
        if g in (17, 44, 45): ok = any(abs(px - x) <= 44 and abs(py - y) <= 44 for px, py in vu)
        else: ok = proche(vu, x, y, portee if g >= 10 else 12, pos) is not None
        if not ok: manque.append((g, x, y))
    if len(ouvertes) != len(carte.PORTES) or manque:
        H = max(y for s in carte.SECTEURS for x, y in s[3]) // 32 + 1
        for r in range(H):
            print(''.join('o' if any((c * 32 + dx, (H - 1 - r) * 32 + dy) in vu for dx in (8, 16, 24) for dy in (8, 16, 24)) else '.'
                          for c in range(physique.W // 2 + 1)))
        print("choses hors d'atteinte (genre, colonne, ligne) :", [(g, x // 32, H - 1 - y // 32) for g, x, y in manque])
    assert len(ouvertes) == len(carte.PORTES), ("portes jamais ouvertes", n, sorted(set(range(len(carte.PORTES))) - ouvertes))
    assert not manque, ("choses hors d'atteinte", n, manque)
    for s, b in carte.STYPE.items():
        if b & 1: assert any(e.case(px, py) == s for px, py in vu), ("secret hors d'atteinte", n, s)
    if tout:                                                  # essai : passer sur tous les objets, du plus proche au plus proche
        reste = [(x, y) for g, x, y in carte.CHOSES if g >= 10 and g not in (14, 17, 43, 44, 45)]
        while reste:
            vu = explorer(e, pos, blocs)
            c = [(len(chemin(vu, p)), p, o) for o in reste for p in [proche(vu, o[0], o[1], 8, pos)] if p]
            if not c: break
            _, p, o = min(c)
            aller(vu, p); reste.remove(o)
        vu = explorer(e, pos, blocs)
    sortie = [(x, y) for g, x, y in carte.CHOSES if g == 14]
    assert len(sortie) == 1, ("il faut un interrupteur de sortie", n)
    p = proche(vu, sortie[0][0], sortie[0][1], 32, pos)
    aller(vu, p)
    trajet.append(('utilise',))
    keys = physique.demo(trajet, True)
    if bavard:
        print("%d %-11s secteurs %2d sommets %3d segments %3d noeuds %3d portes %d choses %2d (ennemis %2d) ; trajet %4d images ; %4d octets"
              % (n + 1, d["nom"], len(carte.SECTEURS), len(t["SOMMETS"]) // 4, len(carte.SEGS), len(carte.NOEUDS), len(carte.PORTES),
                 len(carte.CHOSES), sum(1 for g, x, y in carte.CHOSES if g < 10), len(keys), len(export.blob(n))))
    return trajet


if __name__ == "__main__":
    trajets = {}
    for n in range(len(niveaux.NIVEAUX)):
        trajets[n] = niveau(n)
    genres = collections.Counter(g for d in niveaux.NIVEAUX for g, x, y in d["choses"])
    print("genres absents des niveaux :", [g for g in list(range(1, 7)) + list(range(10, 46)) if g not in genres])
    json.dump(trajets, open("trajets.json", "w"))
    json.dump({n: niveau(n, False, True) for n in range(len(niveaux.NIVEAUX))}, open("trajets_tout.json", "w"))
