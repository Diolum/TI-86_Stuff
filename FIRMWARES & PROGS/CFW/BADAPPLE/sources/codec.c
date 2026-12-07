/*
 * Codeur de la video Bad Apple pour la TI-86 : images de 80 x 64 points en noir et blanc, chacune codee par rapport a
 * la precedente avec le codeur arithmetique binaire MQ (celui de JBIG2) et des contextes adaptatifs.
 * Ce fichier sert de reference exacte au decodeur de la calculatrice (badapple.asm), qui suit le meme ordre.
 *
 * Pour chaque image decodee :
 *   1. les blocs de 8 x 8 points changes a l'image precedente sont recopies dans le tampon de l'image en cours, qui
 *      redevient ainsi l'image precedente partout ; l'image est ensuite decodee sur place ;
 *   2. pour chaque bloc, dans l'ordre de l'image : un drapeau (le bloc a-t-il change), contexte tire des blocs voisins
 *      deja connus et de l'image precedente ; puis, si le bloc a change, un drapeau par ligne (octet de 8 points) et
 *      les 8 points de chaque octet change. Contexte d'un point : le point de gauche deja decode, puis quatre colonnes
 *      x-2 a x+1 de deux lignes entrelacees, la ligne y telle qu'avant le decodage de l'octet et la ligne y-1 de
 *      l'image en cours (prise dans l'octet seulement). Un octet change dont les 7 premiers points n'ont pas change
 *      a forcement un dernier point change, et un bloc change dont les 7 premieres lignes n'ont pas change a
 *      forcement sa derniere ligne changee : ces cas ne coutent aucune decision.
 *
 * Tenir le rythme : le codeur estime le temps de decodage de chaque image sur la calculatrice (modele lineaire mesure,
 * en cycles du Z80) et suit l'horloge du decodeur. Une image qui finirait trop tard passe en mode rapide : ses octets
 * changes sont codes par un code de Huffman dans un second flux (bien plus rapide a decoder, un peu plus gros), tant
 * que le budget de ce flux le permet ; sinon elle est sautee et l'image decodee precedente reste a l'ecran.
 *
 * Usage : codec images.bin flux.bin rapide.bin huffman.bin calendrier.txt rapide_max [nombre]
 *   images.bin     : 640 octets par image (64 lignes de 10 octets, 1 = noir), voir preparer_images.py ;
 *   flux.bin       : flux MQ ; rapide.bin : flux du mode rapide ; huffman.bin : ses arbres, pour build.py ;
 *   calendrier.txt : pour chaque image decodee, son numero d'image source et son mode (0 MQ, 1 rapide) ;
 *   rapide_max     : taille maximale du flux rapide, en octets.
 * Variables d'environnement : IPS (images par seconde de la video, 24 par defaut), MARGE (retard admis en ms, 80),
 * SEUIL (taille maximale du flux rapide d'une image, 90 octets ; 0 : budget etale sur toute la video), SURCOUT (marge
 * sur le temps estime, 1.03), COUT (les 11 coefficients du modele), SAUTER=0 (tout coder sans tenir le rythme), STATS
 * (compteurs par image, pour recalibrer le modele), FORCERAPIDE=n (une image sur n en mode rapide, pour la calibration).
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define NBX 10                  /* blocs par ligne de blocs (octets) */
#define NBY 8                   /* lignes de blocs */
#define BHT 8                   /* hauteur d'un bloc */
#define X0 3                    /* premier octet de l'image dans une ligne de l'ecran */
#define STRIDE 16
#define ROWS 66                 /* ligne -1, 64 lignes, ligne 64 */
#define FL 12                   /* largeur du tableau des drapeaux de blocs, avec bordure */

/* ---------------------------------------------------------------- tables MQ (T.88, tableau E.1) */
static const unsigned short QE[47] = {0x5601,0x3401,0x1801,0x0AC1,0x0521,0x0221,0x5601,0x5401,0x4801,0x3801,0x3001,0x2401,0x1C01,0x1601,
 0x5601,0x5401,0x5101,0x4801,0x3801,0x3401,0x3001,0x2801,0x2401,0x2201,0x1C01,0x1801,0x1601,0x1401,0x1201,0x1101,0x0AC1,0x09C1,0x08A1,
 0x0521,0x0441,0x02A1,0x0221,0x0141,0x0111,0x0085,0x0049,0x0025,0x0015,0x0009,0x0005,0x0001,0x5601};
static const unsigned char NMPS[47] = {1,2,3,4,5,38,7,8,9,10,11,12,13,29,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,45,46};
static const unsigned char NLPS[47] = {1,6,9,12,29,33,6,14,14,14,17,18,20,21,14,14,15,16,17,18,19,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,46};
static const unsigned char SWTCH[47] = {1,0,0,0,0,0,1,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0};

/* ---------------------------------------------------------------- codeur */
static unsigned char *out; static long bp, nout;          /* bp : position de l'octet B */
static unsigned int A, C; static int CT;
static void byteout(void) {
    if (out[bp] == 0xFF) { bp++; out[bp] = C >> 20; C &= 0xFFFFF; CT = 7; }
    else if (C < 0x8000000) { bp++; out[bp] = C >> 19; C &= 0x7FFFF; CT = 8; }
    else {
        out[bp]++;
        if (out[bp] == 0xFF) { C &= 0x7FFFFFF; bp++; out[bp] = C >> 20; C &= 0xFFFFF; CT = 7; }
        else { bp++; out[bp] = C >> 19; C &= 0x7FFFF; CT = 8; }
    }
}
static long nren, nshift;
static void renorme(void) { nren++; do { A <<= 1; C <<= 1; CT--; nshift++; if (CT == 0) byteout(); } while (!(A & 0x8000)); }
static void encode(unsigned char *cx, int d) {
    int I = *cx >> 1, mps = *cx & 1; unsigned q = QE[I];
    if (d == mps) {
        A -= q;
        if (!(A & 0x8000)) { if (A < q) A = q; else C += q; *cx = NMPS[I] << 1 | mps; renorme(); }
        else C += q;
    } else {
        A -= q;
        if (A < q) C += q; else A = q;
        if (SWTCH[I]) mps ^= 1;
        *cx = NLPS[I] << 1 | mps; renorme();
    }
}
static void initenc(void) { A = 0x8000; C = 0; CT = 12; bp = 0; out[0] = 0; }   /* out[0] : octet fictif avant le debut */
static void flush(void) {
    unsigned t = C + A; C |= 0xFFFF; if (C >= t) C -= 0x8000;
    C <<= CT; byteout(); C <<= CT; byteout();
    if (out[bp] != 0xFF) { bp++; out[bp] = 0xFF; }
    bp++; out[bp] = 0xFF; bp++; out[bp] = 0xFF;              /* fin de flux : FF FF */
    nout = bp + 1;
}

/* ---------------------------------------------------------------- decodeur (comme pdf.js) */
static const unsigned char *in; static long ip; static unsigned chigh, clow, da; static int dct;
static void bytein(void) {
    if (in[ip] == 0xFF) {
        if (in[ip + 1] > 0x8F) { clow += 0xFF00; dct = 8; }
        else { ip++; clow += in[ip] << 9; dct = 7; }
    } else { ip++; clow += in[ip] << 8; dct = 8; }
    if (clow > 0xFFFF) { chigh += clow >> 16; clow &= 0xFFFF; }
}
static void initdec(const unsigned char *data) {
    in = data; ip = 0; chigh = in[0]; clow = 0; bytein();
    chigh = ((chigh << 7) & 0xFFFF) | ((clow >> 9) & 0x7F); clow = (clow << 7) & 0xFFFF; dct -= 7; da = 0x8000;
}
static long ndec;
static int decode(unsigned char *cx) {
    int I = *cx >> 1, mps = *cx & 1, d; unsigned q = QE[I]; unsigned a = da - q;
    ndec++;
    if (chigh < q) {
        if (a < q) { a = q; d = mps; I = NMPS[I]; }
        else { a = q; d = mps ^ 1; if (SWTCH[I]) mps = d; I = NLPS[I]; }
    } else {
        chigh -= q;
        if (a & 0x8000) { da = a; return mps; }
        if (a < q) { d = mps ^ 1; if (SWTCH[I]) mps = d; I = NLPS[I]; }
        else { d = mps; I = NMPS[I]; }
    }
    do {
        if (dct == 0) bytein();
        a <<= 1; chigh = ((chigh << 1) & 0xFFFF) | ((clow >> 15) & 1); clow = (clow << 1) & 0xFFFF; dct--;
    } while (!(a & 0x8000));
    da = a; *cx = I << 1 | mps;
    return d;
}

/* ---------------------------------------------------------------- modele commun */
static unsigned char buf[2][ROWS * STRIDE];
static unsigned char cxpix[512], cxblk[128], cxrow[64];
static unsigned char fold[FL * (NBY + 2)], fnew[FL * (NBY + 2)];
static int enc;                                   /* 1 : codage, 0 : decodage */
static long nblk, nrow, npix, nnew, nfold, nbyte;
#define ROW(b, y) ((b) + ((y) + 1) * STRIDE)
static int bitd(int dec, unsigned char *cx) { if (enc) { encode(cx, dec); return dec; } return decode(cx); }
static int px(const unsigned char *row, int x) { return (row[x >> 3] >> (7 - (x & 7))) & 1; }   /* x : point dans la ligne de l'ecran */

static void init_model(void) {
    for (int k = 0; k < 2; k++) {
        memset(buf[k], 0, sizeof buf[k]);
        for (int y = 0; y < 64; y++) for (int c = 0; c < STRIDE; c++) ROW(buf[k], y)[c] = 0xFF;   /* image de depart noire, bandes noires */
    }
    memset(cxpix, 0, sizeof cxpix); memset(cxblk, 0, sizeof cxblk); memset(cxrow, 0, sizeof cxrow);
    memset(fold, 0, sizeof fold); memset(fnew, 0, sizeof fnew);
}

/* ---------------------------------------------------------------- mode rapide : code de Huffman des octets changes
 * Symbole d'un octet change = (nouvel octet XOR ancien) XOR (difference de l'octet du dessus dans cette image,
 * nulle sur la ligne 0). Deux classes selon que cette difference du dessus est nulle ou non, chacune avec son arbre :
 * ses 63 symboles les plus frequents et un echappement (suivi des 8 bits du symbole).
 * Arbres pour le decodeur : TH[2n + b] = fils du noeud n pour le bit b (< 80h : noeud, sinon feuille 80h | k),
 * SYMT[80h | k] = symbole ; la feuille FFh est l'echappement. */
#define ESC 0xFF
static unsigned char TH[256], SYMT[256]; static int ROOT[2];
static unsigned int hcode[2][256]; static int hlen[2][256], esclen[2]; static unsigned int esccode[2];
static long hstat[2][256];                                  /* symboles rencontres en mode rapide (pour le second passage) */
typedef struct { long n; int g, d, sym; } Noeud;            /* sym >= 0 : feuille ; -2 : echappement ; -1 : noeud */
static int nint;                                            /* noeuds internes deja numerotes */
static void codes(Noeud *t, int i, int cls, unsigned int code, int len) {
    if (t[i].sym == -1) { codes(t, t[i].g, cls, code << 1, len + 1); codes(t, t[i].d, cls, code << 1 | 1, len + 1); return; }
    if (t[i].sym == -2) { esccode[cls] = code; esclen[cls] = len; } else { hcode[cls][t[i].sym] = code; hlen[cls][t[i].sym] = len; }
}
static int numerote(Noeud *t, int i, int *k) {             /* rend la valeur a ranger chez le pere */
    if (t[i].sym == -2) return ESC;
    if (t[i].sym >= 0) { int v = 0x80 | *k; SYMT[v] = t[i].sym; (*k)++; return v; }
    int n = nint++;
    int g = numerote(t, t[i].g, k), d = numerote(t, t[i].d, k);
    TH[2 * n] = g; TH[2 * n + 1] = d;
    return n;
}
static void arbres(long st[2][256]) {
    memset(TH, 0, sizeof TH); memset(SYMT, 0, sizeof SYMT); memset(hlen, 0, sizeof hlen); nint = 0;
    int k = 0;
    for (int cls = 0; cls < 2; cls++) {
        Noeud t[300]; int nt = 0, vivant[300], nv = 0; long esc = 1;
        int ord[256]; for (int i = 0; i < 256; i++) ord[i] = i;
        for (int i = 0; i < 256; i++) for (int j = i + 1; j < 256; j++) if (st[cls][ord[j]] > st[cls][ord[i]]) { int x = ord[i]; ord[i] = ord[j]; ord[j] = x; }
        for (int i = 0; i < 256; i++) {
            if (i < 63 && st[cls][ord[i]] > 0) { t[nt] = (Noeud) {st[cls][ord[i]], -1, -1, ord[i]}; vivant[nv++] = nt++; }
            else esc += st[cls][ord[i]];
        }
        t[nt] = (Noeud) {esc, -1, -1, -2}; vivant[nv++] = nt++;
        if (nv == 1) { t[nt] = (Noeud) {0, -1, -1, ord[0]}; vivant[nv++] = nt++; }
        while (nv > 1) {                                     /* fusion des deux plus petits */
            int a = 0, b = 1; if (t[vivant[b]].n < t[vivant[a]].n) { a = 1; b = 0; }
            for (int i = 2; i < nv; i++) {
                if (t[vivant[i]].n < t[vivant[a]].n) { b = a; a = i; } else if (t[vivant[i]].n < t[vivant[b]].n) b = i;
            }
            t[nt] = (Noeud) {t[vivant[a]].n + t[vivant[b]].n, vivant[a], vivant[b], -1};
            int hi = a > b ? a : b, lo = a > b ? b : a;
            vivant[hi] = vivant[--nv]; vivant[lo] = nt++;
        }
        ROOT[cls] = nint;
        numerote(t, vivant[0], &k);
        codes(t, vivant[0], cls, 0, 0);
    }
    if (nint > 128 || k > 127) { fprintf(stderr, "arbres trop grands\n"); exit(1); }
}
/* flux de bits du mode rapide, bit de poids fort d'abord */
static unsigned char *rawout; static long nraw; static unsigned int bitacc; static int bitcnt; static long nbits;
static const unsigned char *rawin; static long rpos; static int rbit;
static void putbits(unsigned int v, int n) {
    while (n--) { bitacc = bitacc << 1 | ((v >> n) & 1); nbits++; if (++bitcnt == 8) { rawout[nraw++] = bitacc; bitacc = 0; bitcnt = 0; } }
}
static int getbit(void) { int b = (rawin[rpos] >> (7 - rbit)) & 1; if (++rbit == 8) { rbit = 0; rpos++; } return b; }
static int rap;                                            /* image en cours en mode rapide */
static unsigned char *frame(int t, const unsigned char *tgt) {   /* t : numero de l'image codee */
    unsigned char *X = buf[t & 1], *Y = buf[(t + 1) & 1];
    /* 1. copie des blocs changes a l'image precedente : X devient l'image precedente, decodee ensuite sur place */
    for (int by = 0; by < NBY; by++) for (int bx = 0; bx < NBX; bx++) {
        int b = (by + 1) * FL + bx + 1;
        nfold += fold[b];
        if (fold[b]) for (int r = 0; r < BHT; r++) { int y = by * BHT + r; ROW(X, y)[X0 + bx] = ROW(Y, y)[X0 + bx]; }
    }
    /* 2. pour chaque bloc, dans l'ordre de l'image : son drapeau, puis s'il a change ses lignes et ses points */
    static unsigned char rowf[64][STRIDE];
    memset(rowf, 0, sizeof rowf);
    for (int by = 0; by < NBY; by++) for (int bx = 0; bx < NBX; bx++) {
        int b = (by + 1) * FL + bx + 1;
        {
            int cx = fold[b] | fnew[b - 1] << 1 | fnew[b - FL] << 2 | fnew[b - FL - 1] << 3 | fnew[b - FL + 1] << 4 | fold[b + 1] << 5 | fold[b + FL] << 6;
            int d = 0;
            if (enc) for (int r = 0; r < BHT; r++) { int y = by * BHT + r; if (tgt[y * NBX + bx] != ROW(Y, y)[X0 + bx]) d = 1; }
            fnew[b] = bitd(d, &cxblk[cx]); nblk++; nnew += fnew[b];
        }
        if (!fnew[b]) continue;
        int c = X0 + bx, any = 0;
        for (int r = 0; r < BHT; r++) {
            int y = by * BHT + r, d;
            unsigned char *xr = ROW(X, y);
            if (r == BHT - 1 && !any) d = 1;               /* un bloc change a au moins une ligne changee */
            else {
                int cx = (r & 3) | (r > 0 ? rowf[y - 1][c] : 0) << 2 | fold[b] << 4 | (r >= 4) << 5;
                d = bitd(enc ? tgt[y * NBX + bx] != xr[c] : 0, &cxrow[cx]); nrow++;
            }
            rowf[y][c] = d; any |= d;
            if (!d) continue;
            nbyte++;
            if (rap) {                                   /* mode rapide : symbole de Huffman dans le second flux */
                int au = y > 0 ? ROW(X, y - 1)[c] ^ ROW(Y, y - 1)[c] : 0, cls = au != 0;
                if (enc) {
                    int sym = tgt[y * NBX + bx] ^ xr[c] ^ au;
                    hstat[cls][sym]++;
                    if (hlen[cls][sym]) putbits(hcode[cls][sym], hlen[cls][sym]);
                    else { putbits(esccode[cls], esclen[cls]); putbits(sym, 8); }
                    xr[c] = tgt[y * NBX + bx];
                } else {
                    int v = ROOT[cls];
                    do v = TH[2 * v + getbit()]; while (v < 0x80);
                    int sym = 0;
                    if (v == ESC) for (int i = 0; i < 8; i++) sym = sym << 1 | getbit(); else sym = SYMT[v];
                    xr[c] ^= sym ^ au;
                }
                continue;
            }
            const unsigned char *na = ROW(X, y - 1);
            unsigned char cur[STRIDE];                        /* ligne y telle qu'avant le decodage de cet octet */
            memcpy(cur, xr, STRIDE);
            int diff = 0;
            for (int i = 0; i < 8; i++) {
                int x = c * 8 + i;
                int v;
                int p = px(cur, x);
                if (i == 7 && !diff) v = p ^ 1;              /* un octet change differe en au moins un point */
                else {
                    #define NA(xx) (((xx) >= c * 8 && (xx) < c * 8 + 8) ? px(na, xx) : 0)
                    int low = px(cur, x - 2) << 7 | NA(x - 2) << 6 | px(cur, x - 1) << 5 | NA(x - 1) << 4 | p << 3 | NA(x) << 2 | px(cur, x + 1) << 1 | NA(x + 1);
                    int w = px(xr, x - 1);
                    int want = enc ? (tgt[y * NBX + bx] >> (7 - i)) & 1 : 0;
                    v = bitd(want, &cxpix[w << 8 | low]); npix++;
                }
                diff |= v ^ p;
                if (v) xr[c] |= 0x80 >> i; else xr[c] &= ~(0x80 >> i);
            }
        }
    }
    memcpy(fold, fnew, sizeof fold);
    return X;
}

/* ---------------------------------------------------------------- etat complet du codeur, pour essayer une image */
typedef struct {
    long bp; unsigned char ob; unsigned A, C; int CT;
    unsigned char buf[2][ROWS * STRIDE], cxpix[512], cxblk[128], cxrow[64], fold[FL * (NBY + 2)], fnew[FL * (NBY + 2)];
    long nren, nshift, npix, nrow, nbyte, nfold, nnew, nblk, nraw, nbits; unsigned int bitacc; int bitcnt; long hstat[2][256];
} Etat;
static void sauve(Etat *e) {
    e->bp = bp; e->ob = out[bp]; e->A = A; e->C = C; e->CT = CT;
    memcpy(e->buf, buf, sizeof buf); memcpy(e->cxpix, cxpix, sizeof cxpix); memcpy(e->cxblk, cxblk, sizeof cxblk);
    memcpy(e->cxrow, cxrow, sizeof cxrow); memcpy(e->fold, fold, sizeof fold); memcpy(e->fnew, fnew, sizeof fnew);
    e->nren = nren; e->nshift = nshift; e->npix = npix; e->nrow = nrow; e->nbyte = nbyte; e->nfold = nfold; e->nnew = nnew; e->nblk = nblk; e->nraw = nraw;
    e->nbits = nbits; e->bitacc = bitacc; e->bitcnt = bitcnt; memcpy(e->hstat, hstat, sizeof hstat);
}
static void reprend(const Etat *e) {
    bp = e->bp; out[bp] = e->ob; A = e->A; C = e->C; CT = e->CT;
    memcpy(buf, e->buf, sizeof buf); memcpy(cxpix, e->cxpix, sizeof cxpix); memcpy(cxblk, e->cxblk, sizeof cxblk);
    memcpy(cxrow, e->cxrow, sizeof cxrow); memcpy(fold, e->fold, sizeof fold); memcpy(fnew, e->fnew, sizeof fnew);
    nren = e->nren; nshift = e->nshift; npix = e->npix; nrow = e->nrow; nbyte = e->nbyte; nfold = e->nfold; nnew = e->nnew; nblk = e->nblk; nraw = e->nraw;
    nbits = e->nbits; bitacc = e->bitacc; bitcnt = e->bitcnt; memcpy(hstat, e->hstat, sizeof hstat);
}

/* ---------------------------------------------------------------- cout de decodage d'une image (cycles du Z80, mesure)
 * Modele lineaire ajuste sur le decodeur de la calculatrice : constante, renormalisations, decalages, points,
 * lignes, octets changes (mode MQ), blocs recopies, blocs changes, octets du flux MQ, octets et bits du mode rapide.
 * COUT les remplace. */
static double K[11] = {13979.3, 271.6, 97.6, 89.5, 166.3, 685.2, 338.8, -189.7, -0.4, 292.0, 54.9};
static double ips, periode, t0, marge, surcout; static int sauter, force; static long rapmax, seuil;
static int *garde, *mode, ngarde, nsaut, nrap; static double retardmax;
static FILE *fstats;

/* codage de toute la video avec le calendrier ; rend le nombre d'images decodees */
static int code_tout(const unsigned char *img, int n) {
    Etat *e = malloc(sizeof(Etat));
    enc = 1; init_model(); initenc(); nraw = 0; bitacc = 0; bitcnt = 0; nbits = 0; memset(hstat, 0, sizeof hstat);
    nren = nshift = npix = nrow = nbyte = nfold = nnew = nblk = 0;
    double bascule = t0; int k = 0; nsaut = 0; nrap = 0; retardmax = 0;
    for (int t = 0; t < n; t++) {
        sauve(e);
        double echeance = t0 + t * periode, pret = 0;
        int ok = 0, impose = force && k % force == 1;
        for (rap = impose ? 1 : 0; rap <= 1 && !ok; rap++) {
            if (rap && !impose) {
                if (!sauter || nraw >= rapmax || (seuil == 0 && nraw >= (double) rapmax * (t + 1) / n + 3000)) break;
                reprend(e);
            }
            long r0 = nren, s0 = nshift, p0 = npix, w0 = nrow, b0 = nbyte, f0 = nfold, e0 = nnew, o0 = bp, q0 = nraw, z0 = nbits;
            frame(k, img + 640L * t);
            double c = K[0] + K[1] * (nren - r0) + K[2] * (nshift - s0) + K[3] * (npix - p0) + K[4] * (nrow - w0)
                     + K[5] * (rap ? 0 : nbyte - b0) + K[6] * (nfold - f0) + K[7] * (nnew - e0) + K[8] * (bp - o0)
                     + K[9] * (rap ? nbyte - b0 : 0) + K[10] * (nbits - z0);
            pret = bascule + c * surcout;
            if (rap && !impose && seuil && nraw - q0 > seuil) break;     /* image trop grosse pour ce qu'elle rapporte */
            if (!sauter || t == 0 || t == n - 1 || pret <= echeance + marge * periode || impose) {
                ok = 1;
                if (fstats) fprintf(fstats, "%d %ld %ld %ld %ld %ld %ld %ld %ld %ld %ld %d\n", t, nren - r0, nshift - s0, npix - p0, nrow - w0,
                                    rap ? 0 : nbyte - b0, nfold - f0, nnew - e0, bp - o0, rap ? nbyte - b0 : 0, nbits - z0, rap);
                mode[k] = rap;
            }
        }
        if (!ok) { reprend(e); nsaut++; continue; }
        rap = 0;
        nrap += mode[k];
        garde[k++] = t;
        if (pret - echeance > retardmax) retardmax = pret - echeance;
        bascule = pret > echeance ? pret : echeance;
    }
    flush();
    if (bitcnt) { rawout[nraw++] = bitacc << (8 - bitcnt); bitcnt = 0; }
    free(e);
    return ngarde = k;
}

int main(int argc, char **argv) {
    if (argc < 7) { fprintf(stderr, "usage : codec images.bin flux.bin rapide.bin huffman.bin calendrier.txt rapide_max [n]\n"); return 1; }
    FILE *f = fopen(argv[1], "rb"); fseek(f, 0, SEEK_END); long sz = ftell(f); fseek(f, 0, SEEK_SET);
    unsigned char *img = malloc(sz); if (fread(img, 1, sz, f) != (size_t) sz) return 1; fclose(f);
    int n = sz / 640; if (argc > 7 && atoi(argv[7]) < n) n = atoi(argv[7]);
    rapmax = atol(argv[6]);
    if (getenv("COUT")) sscanf(getenv("COUT"), "%lf %lf %lf %lf %lf %lf %lf %lf %lf %lf %lf", &K[0], &K[1], &K[2], &K[3], &K[4], &K[5], &K[6], &K[7], &K[8], &K[9], &K[10]);
    ips = getenv("IPS") ? atof(getenv("IPS")) : 24;       /* images par seconde de la video source */
    periode = 6000000.0 / ips;                            /* cycles du Z80 (6 MHz) par image source */
    t0 = 16 * 30000.0;                                    /* premiere image : 16 interruptions apres le depart */
    marge = (getenv("MARGE") ? atof(getenv("MARGE")) : 80) / 1000 * 6000000.0 / periode;   /* retard admis (ms) en images */
    surcout = getenv("SURCOUT") ? atof(getenv("SURCOUT")) : 1.03;
    sauter = getenv("SAUTER") ? atoi(getenv("SAUTER")) : 1;
    seuil = getenv("SEUIL") ? atol(getenv("SEUIL")) : 90;
    force = getenv("FORCERAPIDE") ? atoi(getenv("FORCERAPIDE")) : 0;
    out = calloc(sz + 1000000, 1); rawout = calloc(sz + 1000000, 1);
    garde = malloc(sizeof(int) * n); mode = malloc(sizeof(int) * n);
    /* premier passage : arbres tires des differences entre images source successives */
    long st[2][256]; memset(st, 0, sizeof st);
    for (int t = 1; t < n; t++) for (int y = 0; y < 64; y++) for (int c = 0; c < NBX; c++) {
        int d = img[640L * t + y * NBX + c] ^ img[640L * (t - 1) + y * NBX + c];
        if (!d) continue;
        int au = y > 0 ? img[640L * t + (y - 1) * NBX + c] ^ img[640L * (t - 1) + (y - 1) * NBX + c] : 0;
        st[au != 0][d ^ au]++;
    }
    arbres(st);
    code_tout(img, n);
    /* second passage : arbres tires des octets reellement codes en mode rapide */
    if (nrap > 0) {
        memcpy(st, hstat, sizeof st);
        arbres(st);
        code_tout(img, n);
    }
    fstats = getenv("STATS") ? fopen(getenv("STATS"), "w") : NULL;
    if (fstats) { arbres(st); code_tout(img, n); fclose(fstats); }
    int k = ngarde;
    printf("%d images source a %.0f par seconde, %d decodees dont %d en mode rapide, %d sautees : flux %ld octets, rapide %ld octets, total %ld ; retard prevu au plus %.0f ms\n",
           n, ips, k, nrap, nsaut, nout - 1, nraw, nout - 1 + nraw, retardmax / 6000.0);
    FILE *o = fopen(argv[2], "wb"); fwrite(out + 1, 1, nout - 1, o); fclose(o);
    o = fopen(argv[3], "wb"); fwrite(rawout, 1, nraw, o); fclose(o);
    o = fopen(argv[4], "wb"); fwrite(TH, 1, 256, o); fwrite(SYMT, 1, 256, o); fputc(ROOT[0], o); fputc(ROOT[1], o); fclose(o);
    FILE *g = fopen(argv[5], "w"); for (int i = 0; i < k; i++) fprintf(g, "%d %d\n", garde[i], mode[i]); fclose(g);
    /* decodage et verification */
    enc = 0; init_model(); initdec(out + 1); rawin = rawout; rpos = 0; rbit = 0;
    int bad = 0;
    for (int i = 0; i < k; i++) {
        rap = mode[i];
        unsigned char *X = frame(i, NULL);
        for (int y = 0; y < 64; y++) if (memcmp(ROW(X, y) + X0, img + 640L * garde[i] + y * NBX, NBX)) { bad++; break; }
    }
    printf("verification : %s\n", bad ? "ERREUR" : "identique");
    return bad != 0;
}
