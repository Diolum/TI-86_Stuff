"""Compression LZ simple pour le programme TI-86 (decompresseur UNLZ en Z80, quelques dizaines d'octets).

Flux : une suite de jetons.
  jeton t < 80h  : t + 1 octets suivent tels quels (1 a 128) ;
  jeton t >= 80h : copie de (t & 7Fh) + 3 octets (3 a 130) depuis la sortie, d octets en arriere ; d suit sur 2 octets
                   (poids faible d'abord, 1 a 65535).
La taille a produire est connue du decompresseur : pas de marque de fin.
"""


def compresse(data, fenetre=16384):
    data = bytes(data)
    n = len(data)
    out = bytearray()
    lit = bytearray()
    tete = {}                      # 3 octets -> positions (les plus recentes a la fin)
    i = 0

    def vide():
        k = 0
        while k < len(lit):
            m = min(128, len(lit) - k)
            out.append(m - 1)
            out.extend(lit[k:k + m])
            k += m
        lit.clear()

    def note(p):
        if p + 3 <= n:
            tete.setdefault(data[p:p + 3], []).append(p)

    while i < n:
        meilleur, dist = 0, 0
        if i + 3 <= n:
            for p in reversed(tete.get(data[i:i + 3], [])[-48:]):
                if i - p > fenetre:
                    break
                k = 3
                lim = min(130, n - i)
                while k < lim and data[p + k] == data[i + k]:
                    k += 1
                if k > meilleur:
                    meilleur, dist = k, i - p
                    if k == lim:
                        break
        if meilleur >= 3:
            vide()
            out.append(0x80 | (meilleur - 3))
            out += bytes((dist & 255, dist >> 8))
            for p in range(i, i + meilleur):
                note(p)
            i += meilleur
        else:
            lit.append(data[i])
            note(i)
            i += 1
    vide()
    return bytes(out)


def decompresse(flux, taille):
    out = bytearray()
    i = 0
    while len(out) < taille:
        t = flux[i]; i += 1
        if t < 0x80:
            out += flux[i:i + t + 1]; i += t + 1
        else:
            m = (t & 0x7F) + 3
            d = flux[i] | flux[i + 1] << 8; i += 2
            for _ in range(m):
                out.append(out[-d])
    return bytes(out)


if __name__ == '__main__':
    import os, random
    random.seed(1)
    for essai in [b'', b'a', b'abcabcabcabcabc' * 50, os.urandom(3000), bytes(random.choice(b'ab') for _ in range(5000))]:
        c = compresse(essai)
        assert decompresse(c, len(essai)) == essai
        print(len(essai), '->', len(c))
