"""Arme, etiquette DEMO, texte de la barre d'etat et table des sinus pour doom86.asm (dessins originaux)."""
from ref import SIN, VUE

ARME = [
    "......XXXX......",
    "......X..X......",
    "......X..X......",
    "......X..X......",
    ".....XXXXXX.....",
    ".....X....X.....",
    "....XX.XX.XX....",
    "...X..X..X..X...",
    "...X..X..X..X...",
    "..X...XXXX...X..",
    "..X..........X..",
    ".X............X.",
    ".X............X.",
    "X..............X",
]
FUSIL = [
    "....XXXXXXXX....",
    "....X..XX..X....",
    "....X..XX..X....",
    "....X..XX..X....",
    "....X..XX..X....",
    "....X..XX..X....",
    "....XXXXXXXX....",
    "....X......X....",
    "...XX.XXXX.XX...",
    "..X..X....X..X..",
    "..X..XXXXXX..X..",
    ".X............X.",
    ".X............X.",
    "X..............X",
]
FLAMME2 = [
    "..X..X....X..X..",
    "...XXXX..XXXX...",
    ".XXX..XXXX..XXX.",
    "...XXXX..XXXX...",
    "..X..X....X..X..",
    "................",
]
POING = [
    "................",
    "................",
    "................",
    ".....XXXXXX.....",
    "....X.X.X.XX....",
    "....X.X.X.X.X...",
    "....X.X.X.X.X...",
    "....XXXXXXX.X...",
    "....X.......X...",
    "....X......X....",
    ".....X.....X....",
    ".....X.....X....",
    "....X.......X...",
    "...X.........X..",
]
SCIE = [
    ".......XX.......",
    "......X..X......",
    "......X.XX......",
    "......XX.X......",
    "......X.XX......",
    "......XX.X......",
    "......X.XX......",
    "....XXXXXXXX....",
    "...X........X...",
    "...X..XXXX..X...",
    "..XX..X..X..XX..",
    ".X....XXXX....X.",
    ".X............X.",
    "X..............X",
]
MITR = [
    ".....X.XX.X.....",
    ".....X.XX.X.....",
    ".....X.XX.X.....",
    "....XXXXXXXX....",
    "....X.X..X.X....",
    "....X.X..X.X....",
    "....XXXXXXXX....",
    "...X........X...",
    "...X.XXXXXX.X...",
    "..X..X....X..X..",
    "..X..XXXXXX..X..",
    ".X............X.",
    ".X............X.",
    "X..............X",
]
LROQ = [
    ".....XXXXXX.....",
    "....X......X....",
    "....X.XXXX.X....",
    "....X.X..X.X....",
    "....X.XXXX.X....",
    "....X......X....",
    "....XXXXXXXX....",
    ".....X....X.....",
    "....XX....XX....",
    "...X..XXXX..X...",
    "..X..........X..",
    ".X............X.",
    ".X............X.",
    "X..............X",
]
PLASMA = [
    "......XXXX......",
    ".....X....X.....",
    ".....XXXXXX.....",
    ".....X.XX.X.....",
    ".....XXXXXX.....",
    ".....X.XX.X.....",
    "....XXXXXXXX....",
    "....X......X....",
    "...XX.XXXX.XX...",
    "..X...X..X...X..",
    "..X...XXXX...X..",
    ".X............X.",
    ".X............X.",
    "X..............X",
]
BFG = [
    "...XXXXXXXXXX...",
    "..X..........X..",
    "..X.XXXXXXXX.X..",
    "..X.X......X.X..",
    "..X.X.XXXX.X.X..",
    "..X.X.X..X.X.X..",
    "..X.X.XXXX.X.X..",
    "..X.X......X.X..",
    "..X.XXXXXXXX.X..",
    "..X..........X..",
    ".XXXXXXXXXXXXXX.",
    ".X............X.",
    ".X............X.",
    "X..............X",
]
# armes dans l'ordre du jeu : poing, tronconneuse, pistolet, fusil, mitrailleuse, lance-roquettes, plasma, BFG
ARMES = [POING, SCIE, ARME, FUSIL, MITR, LROQ, PLASMA, BFG]
FLAMMES = [0, 0, 1, 2, 1, 2, 1, 2]              # 0 : pas de flamme, 1 : FLAMME, 2 : FLAMME2
LETTRES = {"D": ["XX.", "X.X", "X.X", "X.X", "XX."], "E": ["XXX", "X..", "XX.", "X..", "XXX"],
           "M": ["X.X", "XXX", "X.X", "X.X", "X.X"], "O": [".X.", "X.X", "X.X", "X.X", ".X."]}
FLAMME = [
    "......X..X......",
    "...X..XXXX..X...",
    "....XXX..XXX....",
    "..XXX......XXX..",
    "....XXX..XXX....",
    "...X..XXXX..X...",
]
CLE = [".XX.....", "X..XXXXX", "X..X.X.X", ".XX.....", "........"]


def masque_arme(ARME=ARME):
    """Opaque : le trait et tout ce qu'il enferme (remplissage depuis les bords haut, gauche et droit)."""
    H, W = len(ARME), 16
    dehors = [[False] * W for _ in range(H)]
    pile = [(0, x) for x in range(W)] + [(y, 0) for y in range(H)] + [(y, W - 1) for y in range(H)]
    while pile:
        y, x = pile.pop()
        if not (0 <= y < H and 0 <= x < W) or dehors[y][x] or ARME[y][x] == "X": continue
        dehors[y][x] = True
        pile += [(y + 1, x), (y - 1, x), (y, x + 1), (y, x - 1)]
    return dehors


def octets_ligne(bits):
    v = int("".join("1" if b else "0" for b in bits), 2)
    return [v >> 8, v & 255]


def sprite(dessin):
    dehors = masque_arme(dessin)
    spr = []
    for y, l in enumerate(dessin):
        m = octets_ligne(dehors[y])                      # 1 = garder le fond
        d = octets_ligne([c == "X" for c in l])
        spr += m + d
    return spr


def donnees():
    spr = sprite(ARME)
    lib = []
    for r in range(5):
        bits = [False] * 16
        x = 1
        for ch in "DEMO":
            for i, c in enumerate(LETTRES[ch][r]):
                bits[x + i] = c == "X"
            x += 4
        lib += octets_ligne(bits)
    return spr, lib


def asm():
    spr, lib = donnees()
    f = lambda v: ",".join("%03Xh" % (b & 255) for b in v)
    out = ["; genere par graphismes.py", "ARMEY   equ %d" % (VUE - len(ARME)), "ARMEH   equ %d" % len(ARME),
           "FLAMH   equ %d" % len(FLAMME)]
    out.append("ARMSPR: dw " + ",".join("SPR%d" % k for k in range(8)))
    out.append("ARMFL:  dw " + ",".join(("0", "FLAMME", "FLAMMEB")[k] for k in FLAMMES))
    for k, dessin in enumerate(ARMES):
        assert len(dessin) == len(ARME) and all(len(l) == 16 for l in dessin), k
        s = sprite(dessin)
        out.append("SPR%d:" % k)
        for i in range(0, len(s), 4): out.append("        db " + f(s[i:i + 4]))
    out.append("LIBELLE:")
    for i in range(0, len(lib), 2): out.append("        db " + f(lib[i:i + 2]))
    assert len(FLAMME2) == len(FLAMME)
    for nom, fl in (("FLAMME", FLAMME), ("FLAMMEB", FLAMME2)):
        out.append(nom + ":")
        for l in fl: out.append("        db " + f(octets_ligne([c == "X" for c in l])))
    return "\n".join(out) + "\n"


def appliquer(buf, demo):
    """Meme effet que ARME et ETIQUETTE sur une image Python (64 x 128)."""
    dehors = masque_arme()
    y0 = VUE - len(ARME)
    for y, l in enumerate(ARME):
        for x in range(16):
            if not dehors[y][x]: buf[y0 + y][56 + x] = 1 if l[x] == "X" else 0
    if demo:
        _, lib = donnees()
        for r in range(5):
            v = (lib[2 * r] << 8) | lib[2 * r + 1]
            for x in range(16):
                if v >> (15 - x) & 1: buf[1 + r][112 + x] = 1
    return buf


if __name__ == "__main__":
    open("graphismes.asm", "w").write(asm())
