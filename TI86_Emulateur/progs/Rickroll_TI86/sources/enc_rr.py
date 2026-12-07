"""Codage des images en flux pour le lecteur (voir rick.asm, DECODE).

Une image tassee fait 1024 octets : le plan fonce (64 lignes de 8 octets), puis le plan clair. Le lecteur a deux
tampons tasses, PA et PB : l'image k se decode dans P[k mod 2], par-dessus l'image k - 2, et peut copier des octets
de l'image k - 1 (l'autre tampon) ou de ce qu'elle a deja ecrit. Operations (premier octet) :
  00nnnnnn                      n + 1 octets tels quels (1 a 64), qui suivent
  01nnnnnn aaaaaaaa 00000aaa    copier n + 10 octets (10 a 73) depuis PA + a (a sur 11 bits, octet bas d'abord)
  10nnnnnn                      garder n + 1 octets de l'image k - 2 (1 a 64)
  11nnnaaa aaaaaaaa             copier n + 2 octets (2 a 9) depuis PA + a (PA, puis PB juste apres)
Une copie lit les octets au moment ou elle ecrit (comme LDIR) : depuis une position deja ecrite de l'image k, la
copie peut se recouvrir (repetition d'un motif).
"""
import numpy as np

TP = 1024
LIT_MAX, SKIP_MAX, CP_MIN, CP_MAX, LG_MIN, LG_MAX = 64, 64, 2, 9, 10, 73


def tasse(n):
    """niveaux (64, 64) -> 1024 octets : plan fonce (bit 1 du niveau), puis plan clair (bit 0)."""
    f = np.packbits((n >> 1) & 1, axis=1).ravel()
    c = np.packbits(n & 1, axis=1).ravel()
    return bytes(np.concatenate([f, c]))


def longueurs(t, src):
    """M[i, s] = longueur commune de t[i:] et src[s:] (bornee a 255)."""
    t = np.frombuffer(t, np.uint8); src = np.frombuffer(src, np.uint8)
    n, m = len(t), len(src)
    M = np.zeros((n + 1, m + 1), np.int16)
    for i in range(n - 1, -1, -1):
        eq = t[i] == src
        M[i, :m] = np.where(eq, np.minimum(M[i + 1, 1:m + 1] + 1, 255), 0)
    return M[:n, :m]


def code_image(t, ancien, autre, k):
    """Ops d'une image. t, ancien (image k - 2, meme tampon), autre (image k - 1) : 1024 octets chacun.
    k : rang de l'image (sa parite donne son tampon). Rend les octets du flux."""
    moi = 0 if k % 2 == 0 else TP           # decalage de mon tampon depuis PA
    lui = TP - moi
    Mself = longueurs(t, t)                   # sources s < i dans mon tampon (deja ecrites)
    Mold = longueurs(t, ancien)               # s >= i dans mon tampon (encore l'image k - 2)
    Moth = longueurs(t, autre)                # l'autre tampon
    n = TP
    INF = 1 << 30
    cout = [INF] * (n + 1); cout[0] = 0
    choix = [None] * (n + 1)
    for i in range(n):
        c = cout[i]
        if c == INF:
            continue
        # garder (sauter)
        L = int(Mold[i, i])
        for l in range(1, min(L, SKIP_MAX, n - i) + 1):
            if c + 1 < cout[i + l]:
                cout[i + l] = c + 1; choix[i + l] = ('g', i, l, 0)
        # copies : meilleure source de chaque sorte
        best = []
        if i > 0:
            r = Mself[i, :i]; s = int(np.argmax(r)); best.append((int(r[s]), moi + s))
        r = Mold[i, i + 1:]
        if len(r):
            s = int(np.argmax(r)); best.append((int(r[s]), moi + i + 1 + s))
        r = Moth[i]; s = int(np.argmax(r)); best.append((int(r[s]), lui + s))
        for L, a in best:
            for l in range(CP_MIN, min(L, LG_MAX, n - i) + 1):
                cc = c + (2 if l <= CP_MAX else 3)
                if cc < cout[i + l]:
                    cout[i + l] = cc; choix[i + l] = ('c', i, l, a)
        # octets tels quels
        for l in range(1, min(LIT_MAX, n - i) + 1):
            if c + 1 + l < cout[i + l]:
                cout[i + l] = c + 1 + l; choix[i + l] = ('l', i, l, 0)
    ops = []
    j = n
    while j > 0:
        op = choix[j]; ops.append(op); j = op[1]
    ops.reverse()
    out = bytearray()
    for o, i, l, a in ops:
        if o == 'l':
            out.append(l - 1); out += t[i:i + l]
        elif o == 'g':
            out.append(0x80 | (l - 1))
        elif l <= CP_MAX:
            out.append(0xC0 | (l - CP_MIN) << 3 | a >> 8); out.append(a & 255)
        else:
            out.append(0x40 | (l - LG_MIN)); out.append(a & 255); out.append(a >> 8)
    return bytes(out)


def decode_image(flux, p, buf, k):
    """Decodeur de reference : buf = 2048 octets (PA puis PB), l'image k ecrite dans son tampon. Rend la position."""
    d = (k % 2) * TP
    fin = d + TP
    while d < fin:
        b = flux[p]; p += 1
        if b < 0x40:
            l = b + 1; buf[d:d + l] = flux[p:p + l]; p += l; d += l
        elif b < 0x80:
            l = (b & 0x3F) + LG_MIN; a = flux[p] | flux[p + 1] << 8; p += 2
            for t in range(l):
                buf[d + t] = buf[a + t]
            d += l
        elif b < 0xC0:
            d += (b & 0x3F) + 1
        else:
            l = ((b >> 3) & 7) + CP_MIN; a = (b & 7) << 8 | flux[p]; p += 1
            for t in range(l):
                buf[d + t] = buf[a + t]
            d += l
    assert d == fin, 'operation a cheval sur la fin de l\'image'
    return p
