"""Construit le micrologiciel Bad Apple de la TI-86 : badapple.rom (256 Ko).

  python3 build.py flux.bin rapide.bin huffman.bin calendrier.txt ecran_final.png [badapple.rom]

flux.bin : la video compressee par codec.c (decodeur MQ), placee a partir de la page 1 de la ROM.
rapide.bin : le flux des images en mode rapide (codes de Huffman), place juste apres.
huffman.bin : les arbres du mode rapide (256 octets de noeuds, 256 octets de symboles, les deux racines).
La cadence de la video (24 par defaut) se donne par la variable IPS.
calendrier.txt : pour chaque image decodee, son numero d'image source et son mode (0 MQ, 1 rapide).
ecran_final.png : l'ecran de fin, 128 x 64 points, noir = point allume (voir ecran_final.py).
Ecrit aussi badapple_gen.asm (source complet apres generation) et badapple.lst (adresses des etiquettes).
"""
import os, sys
from PIL import Image
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from z80asm import assemble

ICI = os.path.dirname(os.path.abspath(__file__))
LFSR = 0x1C80                      # registre de Galois de 13 bits, periode 8191

# --------------------------------------------------------------------------------- tables MQ (T.88)
QE = [0x5601, 0x3401, 0x1801, 0x0AC1, 0x0521, 0x0221, 0x5601, 0x5401, 0x4801, 0x3801, 0x3001, 0x2401, 0x1C01, 0x1601,
      0x5601, 0x5401, 0x5101, 0x4801, 0x3801, 0x3401, 0x3001, 0x2801, 0x2401, 0x2201, 0x1C01, 0x1801, 0x1601, 0x1401, 0x1201,
      0x1101, 0x0AC1, 0x09C1, 0x08A1, 0x0521, 0x0441, 0x02A1, 0x0221, 0x0141, 0x0111, 0x0085, 0x0049, 0x0025, 0x0015, 0x0009,
      0x0005, 0x0001, 0x5601]
NMPS = [1, 2, 3, 4, 5, 38, 7, 8, 9, 10, 11, 12, 13, 29, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32,
        33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 45, 46]
NLPS = [1, 6, 9, 12, 29, 33, 6, 14, 14, 14, 17, 18, 20, 21, 14, 14, 15, 16, 17, 18, 19, 19, 20, 21, 22, 23, 24, 25, 26, 27,
        28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 46]
SWITCH = [1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1] + [0] * 32


def mq_tables():
    """Pour chaque etat : etat suivant, puis Qe haut et Qe bas de cet etat suivant (symbole probable, puis improbable)."""
    t = [bytearray(256) for _ in range(6)]
    for i in range(47):
        for mps in (0, 1):
            st = i * 2 + mps
            for k, n in ((0, NMPS[i] * 2 + mps), (3, NLPS[i] * 2 + (mps ^ SWITCH[i]))):
                t[k][st] = n
                t[k + 1][st] = QE[n >> 1] >> 8
                t[k + 2][st] = QE[n >> 1] & 255
    return t


# --------------------------------------------------------------------------------- tables des contextes des points
# Flux de colonnes -2 a 9 autour de l'octet decode, 2 bits par colonne (image precedente ligne y, puis image en cours
# ligne y-1), du bit de poids fort au bit de poids faible : Q0 = colonnes -2 a 1, Q1 = 2 a 5, Q2 = 6 a 9.
def col_tables(xpart):
    s = 0 if xpart else 1          # bit de chaque colonne : 1 pour l'image precedente, 0 pour l'image en cours
    def put(cols):                 # cols : liste de (colonne dans l'octet de 0 a 3, valeur du bit)
        v = 0
        for c, b in cols:
            v |= b << (7 - 2 * c - (1 - s))
        return v
    a0h, a1h, a1l, b1, b2 = [bytearray(256) for _ in range(5)]
    for v in range(256):
        bit = lambda k: (v >> k) & 1
        a0h[v] = put([(0, bit(1)), (1, bit(0))])                       # colonnes -2, -1 : bits 1 et 0 de l'octet c-1
        a1h[v] = put([(2, bit(7)), (3, bit(6))])                       # colonnes 0, 1 : bits 7 et 6 de l'octet c
        a1l[v] = put([(0, bit(5)), (1, bit(4)), (2, bit(3)), (3, bit(2))])   # colonnes 2 a 5
        b1[v] = put([(0, bit(1)), (1, bit(0))])                        # colonnes 6, 7
        b2[v] = put([(2, bit(7)), (3, bit(6))])                        # colonnes 8, 9 : bits 7 et 6 de l'octet c+1
    return a0h, a1h, a1l, b1, b2


# --------------------------------------------------------------------------------- ecran final
def ecran_png(chemin):
    """Image de 128 x 64 points (noir = point allume) vers 1024 octets de l'ecran."""
    im = Image.open(chemin).convert('L')
    if im.size != (128, 64):
        raise SystemExit('%s : il faut une image de 128 x 64 points' % chemin)
    px = im.load()
    out = bytearray(1024)
    for y in range(64):
        for x in range(128):
            if px[x, y] < 128:
                out[y * 16 + x // 8] |= 0x80 >> (x & 7)
    return out


# --------------------------------------------------------------------------------- code genere
def disp(r, k):
    return '(%s%+d)' % (r, k) if k else '(%s)' % r


def gen_pixels():
    o = ['; Les 8 points d\'un octet. P<i>_<w> : point i, point de gauche w (0 blanc, 1 noir). Deux chaines,',
         '; une par valeur de w : un point egal a celui de gauche passe au suivant de la meme chaine sans saut.',
         '; Registres secondaires : HL\' = flux des colonnes (octet haut = contexte), E\' = Q2, D\' = octet',
         '; avant decodage, B\' = points decodes. Registres principaux : DE, BC, A\' = etat du decodeur MQ.']
    stubs = []
    for w in (0, 1):
        for i in range(9):
            o.append('P%d_%d:' % (i, w))
            o.append('        exx')
            o += ['        sla b'] if w == 0 else ['        sll b']
            if i == 8:
                o += ['        ld a,b', '        exx', '        ld (iy+0),a', '        ret']
                continue
            if i == 7:
                o += ['        ld a,b              ; les 7 premiers points egaux a ceux d\'avant :',
                      '        add a,a             ; le dernier en differe forcement',
                      '        xor d', '        and 0FEh', '        jp z,F7_%d' % w]
            o.append('        ld a,h')
            if i == 4:
                o.append('        ld l,e')
            if i < 7:
                o += ['        add hl,hl', '        add hl,hl']
            o += ['        exx', '        ld l,a', '        ld h,PX%d' % w,
                  '        ld a,e', '        sub (hl)', '        ld e,a', '        inc h', '        ld a,d', '        sbc a,(hl)',
                  '        ld d,a', '        jp c,L%d_%d' % (i, w), '        inc h', '        ld a,(hl)', '        rra',
                  ('        jp c,P%d_1' % (i + 1)) if w == 0 else ('        jp nc,P%d_0' % (i + 1))]
            stubs += ['L%d_%d:  call SLOW' % (i, w), '        jp c,P%d_1' % (i + 1), '        jp P%d_0' % (i + 1)]
            if i == 7:
                stubs += ['F7_%d:   ld a,d' % w, '        xor 1', '        exx', '        ld (iy+0),a', '        ret']
    return o + stubs


def gen_copyall():
    o = ['; Recopie des blocs changes a l\'image precedente (bit 0 de leur case) : l\'image en cours devient',
         '; l\'image precedente partout, puis elle est decodee sur place.',
         'COPYALL:', '        ld ix,(vCTX)', '        ld a,ixl', '        add a,FL+1', '        ld ixl,a',
         '        ld hl,(vXB)', '        ld a,h', '        xor 08h', '        ld h,a', '        ld l,3', '        ld (vYROW),hl',
         '        ld a,8', '        ld (vBY),a', '.rang:']
    for k in range(10):
        o += ['        bit 0,%s' % disp('ix', k), '        jr z,.n%d' % k, '        ld a,%d' % k, '        call COPYB', '.n%d:' % k]
    o += ['        ld a,ixl', '        add a,FL', '        ld ixl,a',
          '        ld hl,(vYROW)', '        ld a,l', '        add a,128', '        ld l,a', '        jr nc,.r', '        inc h',
          '.r:     ld (vYROW),hl', '        ld hl,vBY', '        dec (hl)', '        jp nz,.rang', '        ret']
    return o


def gen_pass():
    o = ['; Chaque bloc dans l\'ordre de l\'image : son drapeau, puis s\'il a change ses lignes et ses points.',
         '; IX = case du bloc dans le tableau de cette image, IY = meme case dans celui de l\'image suivante.',
         '; Un bloc change pousse son bit dans le contexte de ses voisins encore a decoder (a droite, en dessous)',
         '; et dans celui de l\'image suivante (lui-meme, a gauche, au-dessus). Les tableaux tiennent dans une page.',
         'PASS:   ld ix,(vCTX)', '        ld a,ixl', '        add a,FL+1', '        ld ixl,a',
         '        ld iy,(vNXT)', '        ld a,iyl', '        add a,FL+1', '        ld iyl,a',
         '        ld hl,(vXB)', '        ld l,3', '        ld (vXROW),hl', '        ld a,8', '        ld (vBY),a', '.rang:']
    for k in range(10):
        o += ['        ld l,%s' % disp('ix', k), '        ld h,PMI',
              '        ld a,e', '        sub (hl)', '        ld e,a', '        inc h', '        ld a,d', '        sbc a,(hl)', '        ld d,a',
              '        jp c,.s%d' % k, '        inc h', '        ld a,(hl)', '        rra', '        jp c,.u%d' % k, '.n%d:' % k]
    o += ['        ld a,ixl', '        add a,FL', '        ld ixl,a', '        ld a,iyl', '        add a,FL', '        ld iyl,a',
          '        ld hl,(vXROW)', '        ld a,l', '        add a,128', '        ld l,a', '        jr nc,.r', '        inc h',
          '.r:     ld (vXROW),hl', '        ld hl,vBY', '        dec (hl)', '        jp nz,.rang', '        ret']
    for k in range(10):
        o += ['.s%d:    call SLOW' % k, '        jp nc,.n%d' % k,
              '.u%d:    set 1,%s' % (k, disp('ix', k + 1)), '        set 2,%s' % disp('ix', k + FL),
              '        set 3,%s' % disp('ix', k + FL + 1), '        set 4,%s' % disp('ix', k + FL - 1),
              '        set 0,%s' % disp('iy', k), '        set 5,%s' % disp('iy', k - 1), '        set 6,%s' % disp('iy', k - FL),
              '        push ix', '        push iy']
        if k:
            o += ['        ld a,ixl', '        add a,%d' % k, '        ld ixl,a']
        o += ['        ld hl,(vXROW)', '        ld a,l', '        add a,%d' % k, '        ld l,a', '        ld (vXR),hl',
              '        call BLOCK', '        pop iy', '        pop ix', '        jp .n%d' % k]
    return o


def gen_rows():
    o = ['; Les 8 lignes d\'un bloc change. ROW<r>_<s> : ligne r ; s = 0 aucune ligne changee avant,',
         '; 1 la ligne precedente n\'a pas change mais une autre si, 2 la ligne precedente a change.',
         '; Contexte : 128 + (r et 3) + 4 x (ligne precedente) + 16 x (bloc change avant) + 32 x (r >= 4).']
    for r in range(8):
        for s in ((0,) if r == 0 else (0, 1, 2)):
            o.append('ROW%d_%d:' % (r, s))
            nxt = 'ROW%d_%d' % (r + 1, 0 if s == 0 else 1)
            if r == 7 and s == 0:
                o.append('        jp ROW7_D            ; un bloc change a au moins une ligne changee')
                continue
            o += ['        ld a,ixl', '        add a,%d' % ((r & 3) + 32 * (r >= 4) + 4 * (s == 2)), '        ld l,a', '        ld h,PMI',
                  '        ld a,e', '        sub (hl)', '        ld e,a', '        inc h', '        ld a,d', '        sbc a,(hl)', '        ld d,a',
                  '        jp c,.l', '        inc h', '        ld a,(hl)', '        rra', '        jp nc,' + nxt]
            o.append('        jp ROW%d_D' % r if (s != 2 and r != 0) else '        jr ROW%d_D' % r)
            o += ['.l:     call SLOW', '        jp nc,' + nxt, '        jp ROW%d_D' % r]
        o += ['ROW%d_D:' % r, '        ld iy,(vXR)']
        if r:
            o += ['        ld a,iyl', '        add a,%d' % (16 * r), '        ld iyl,a']
        o += ['        call JV', '        jp ROW%d_2' % (r + 1)]
    o += ['ROW8_0:', 'ROW8_1:', 'ROW8_2:', '        ret']
    return o


FL = 12


def main():
    flux = open(sys.argv[1], 'rb').read()
    rapide = open(sys.argv[2], 'rb').read()
    huff = open(sys.argv[3], 'rb').read()
    cal = [tuple(int(v) for v in l.split()) for l in open(sys.argv[4]) if l.strip()]
    ecran = ecran_png(sys.argv[5])
    sortie = sys.argv[6] if len(sys.argv) > 6 else os.path.join(ICI, 'badapple.rom')
    from fractions import Fraction
    per = Fraction(200, int(os.environ.get('IPS', '24')))   # interruptions d'horloge par image source
    debut_rapide = 0x4000 + len(flux)                 # adresse dans la ROM
    rawpage, rawptr = debut_rapide >> 14, 0x8000 | (debut_rapide & 0x3FFF)
    src = open(os.path.join(ICI, 'badapple.asm'), encoding='utf-8').read()
    src = src.replace(';@ PIXELS', '\n'.join(gen_pixels())).replace(';@ COPYALL', '\n'.join(gen_copyall()))
    src = src.replace(';@ PASS', '\n'.join(gen_pass())).replace(';@ ROWS', '\n'.join(gen_rows()))
    src = src.replace('NFRAMES equ 1 ', 'NFRAMES equ %d ' % len(cal))
    src += '\nLFSRH   equ %d\nLFSRL   equ %d\nRAWPAGE equ %d\nRAWPTR  equ %d\n' % (LFSR >> 8, LFSR & 255, rawpage, rawptr)
    src += 'ROOT0   equ %d\nROOT1   equ %d\n' % (huff[512], huff[513])
    src += 'PERQ    equ %d\nPERR    equ %d\nPERD    equ %d\n' % (per.numerator // per.denominator, per.numerator % per.denominator, per.denominator)
    open(os.path.join(ICI, 'badapple_gen.asm'), 'w', encoding='utf-8').write(src)
    a, code = assemble(src, ICI)
    fin = max(code) + 1
    rom = bytearray(b'\xFF' * 0x40000)
    for k, v in code.items():
        rom[k] = v
    if fin > 0x2400:
        raise SystemExit('le programme deborde sur les tables : fin en %04Xh' % fin)
    ta0h, ta1h, ta1l, tb1, tb2 = col_tables(False)
    xa0h, xa1h, xa1l, xb1, xb2 = col_tables(True)       # ligne y-1 : seul l'octet c compte
    tables = list(mq_tables()) + [ta0h, ta1h, ta1l, tb1, tb2, xa1h, xa1l, xb1]
    for i, t in enumerate(tables):
        rom[0x3000 + 256 * i:0x3100 + 256 * i] = t
    rom[0x3E00:0x4000] = huff[:512]                 # arbres du mode rapide
    rom[0x2C00:0x3000] = ecran
    sched, rawmap = bytearray(1024), bytearray(1024)
    garde = [t for t, m in cal]
    if garde[0] != 0:
        raise SystemExit('la premiere image decodee doit etre l\'image source 0')
    for t in garde + [garde[-1] + 1]:              # un bit de plus apres la derniere image : fin du calendrier
        sched[t >> 3] |= 0x80 >> (t & 7)
    for k, (t, m) in enumerate(cal):
        if m:
            rawmap[k >> 3] |= 0x80 >> (k & 7)
    rom[0x2800:0x2C00] = sched
    rom[0x2400:0x2800] = rawmap
    if len(flux) + len(rapide) > 15 * 0x4000:
        raise SystemExit('flux trop longs : %d + %d octets' % (len(flux), len(rapide)))
    rom[0x4000:0x4000 + len(flux)] = flux
    rom[debut_rapide:debut_rapide + len(rapide)] = rapide
    open(sortie, 'wb').write(rom)
    with open(os.path.join(ICI, 'badapple.lst'), 'w') as f:
        for n, v in sorted(a.sym.items(), key=lambda kv: kv[1]):
            f.write('%04X %s\n' % (v & 0xFFFF, n))
    print('programme : %d octets (0000h a %04Xh) ; flux MQ %d octets, rapide %d octets ; %d images decodees dont %d en mode rapide ; libre : %d octets'
          % (fin, fin - 1, len(flux), len(rapide), len(cal), sum(m for t, m in cal), 15 * 16384 - len(flux) - len(rapide)))


if __name__ == '__main__':
    main()
