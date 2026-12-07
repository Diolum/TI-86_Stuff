package fr.diolum.ti86;

/**
 * Processeur Z80 complet : jeu d'instructions documente et non documente, drapeaux,
 * cycles d'horloge, modes d'interruption 0, 1 et 2. Le coeur ne connait que le bus.
 */
public final class Z80 {

    /** Ce que le processeur voit du reste de la machine. */
    public interface Bus {
        int fetch(int addr);           // lecture d'un code d'instruction (cycle M1)
        int read(int addr);
        void write(int addr, int v);
        int in(int port);
        void out(int port, int v);
    }

    static final int FC = 1, FN = 2, FP = 4, F3 = 8, FH = 16, F5 = 32, FZ = 64, FS = 128;
    static final int[] SZ = new int[256], SZP = new int[256];
    static {
        for (int i = 0; i < 256; i++) {
            SZ[i] = (i & (FS | F5 | F3)) | (i == 0 ? FZ : 0);
            SZP[i] = SZ[i] | ((Integer.bitCount(i) & 1) == 0 ? FP : 0);
        }
    }
    static final int[] T_MAIN = {
        4, 10, 7, 6, 4, 4, 7, 4, 4, 11, 7, 6, 4, 4, 7, 4,
        8, 10, 7, 6, 4, 4, 7, 4, 12, 11, 7, 6, 4, 4, 7, 4,
        7, 10, 16, 6, 4, 4, 7, 4, 7, 11, 16, 6, 4, 4, 7, 4,
        7, 10, 13, 6, 11, 11, 10, 4, 7, 11, 13, 6, 4, 4, 7, 4,
        4, 4, 4, 4, 4, 4, 7, 4, 4, 4, 4, 4, 4, 4, 7, 4,
        4, 4, 4, 4, 4, 4, 7, 4, 4, 4, 4, 4, 4, 4, 7, 4,
        4, 4, 4, 4, 4, 4, 7, 4, 4, 4, 4, 4, 4, 4, 7, 4,
        7, 7, 7, 7, 7, 7, 4, 7, 4, 4, 4, 4, 4, 4, 7, 4,
        4, 4, 4, 4, 4, 4, 7, 4, 4, 4, 4, 4, 4, 4, 7, 4,
        4, 4, 4, 4, 4, 4, 7, 4, 4, 4, 4, 4, 4, 4, 7, 4,
        4, 4, 4, 4, 4, 4, 7, 4, 4, 4, 4, 4, 4, 4, 7, 4,
        4, 4, 4, 4, 4, 4, 7, 4, 4, 4, 4, 4, 4, 4, 7, 4,
        5, 10, 10, 10, 10, 11, 7, 11, 5, 10, 10, 0, 10, 17, 7, 11,
        5, 10, 10, 11, 10, 11, 7, 11, 5, 4, 10, 11, 10, 0, 7, 11,
        5, 10, 10, 19, 10, 11, 7, 11, 5, 4, 10, 4, 10, 0, 7, 11,
        5, 10, 10, 4, 10, 11, 7, 11, 5, 6, 10, 4, 10, 0, 7, 11};

    public int A, F, B, C, D, E, H, L, A_, F_, B_, C_, D_, E_, H_, L_;
    public int IX, IY, SP, PC, I, R, IM = 1;
    public boolean IFF1, IFF2, halted;
    /** Ligne d'interruption tenue par le materiel. */
    public boolean irq;
    private boolean eiDelay;
    public long cycles;
    private final Bus bus;
    private int t;            // cycles de l'instruction en cours
    private int pf;           // prefixe : 0 HL, 1 IX, 2 IY
    /** Dernier saut de pile : pour suivre les appels. */
    public int lastCallTarget = -1, lastCallFrom = -1, lastRetSP = -1;
    public boolean lastWasCall, lastWasRet;

    public Z80(Bus bus) { this.bus = bus; }

    public void reset() {
        PC = 0; I = 0; R = 0; IM = 0; IFF1 = IFF2 = false; halted = false; SP = 0xFFFF;
        A = F = 0xFF; eiDelay = false;
    }

    // --- registres 16 bits
    public int BC() { return (B << 8) | C; }
    public int DE() { return (D << 8) | E; }
    public int HL() { return (H << 8) | L; }
    public int AF() { return (A << 8) | F; }
    public void BC(int v) { B = (v >> 8) & 255; C = v & 255; }
    public void DE(int v) { D = (v >> 8) & 255; E = v & 255; }
    public void HL(int v) { H = (v >> 8) & 255; L = v & 255; }
    public void AF(int v) { A = (v >> 8) & 255; F = v & 255; }

    private int rd(int a) { return bus.read(a & 0xFFFF); }
    private void wr(int a, int v) { bus.write(a & 0xFFFF, v & 255); }
    private int rw(int a) { return rd(a) | (rd(a + 1) << 8); }
    private void ww(int a, int v) { wr(a, v); wr(a + 1, v >> 8); }
    private int imm() { int v = rd(PC); PC = (PC + 1) & 0xFFFF; return v; }
    private int immw() { int v = rw(PC); PC = (PC + 2) & 0xFFFF; return v; }
    private int m1() { int v = bus.fetch(PC); PC = (PC + 1) & 0xFFFF; R = (R & 0x80) | ((R + 1) & 0x7F); return v; }
    public void push(int v) { SP = (SP - 2) & 0xFFFF; ww(SP, v); }
    public int pop() { int v = rw(SP); SP = (SP + 2) & 0xFFFF; return v; }

    // --- UAL
    private void add8(int b, int c) {
        int a = A, r = a + b + c;
        F = SZ[r & 255] | ((a ^ b ^ r) & FH) | ((((a ^ ~b) & (a ^ r)) & 0x80) >> 5) | (r > 255 ? FC : 0);
        A = r & 255;
    }
    private void sub8(int b, int c, boolean store) {
        int a = A, r = a - b - c;
        int f = (SZ[r & 255] & (FS | FZ)) | ((a ^ b ^ r) & FH) | ((((a ^ b) & (a ^ r)) & 0x80) >> 5) | FN | (r < 0 ? FC : 0);
        if (store) { A = r & 255; f |= r & (F5 | F3); } else f |= b & (F5 | F3);
        F = f;
    }
    private void alu(int op, int v) {
        switch (op) {
            case 0: add8(v, 0); break;
            case 1: add8(v, F & FC); break;
            case 2: sub8(v, 0, true); break;
            case 3: sub8(v, F & FC, true); break;
            case 4: A &= v; F = SZP[A] | FH; break;
            case 5: A ^= v; F = SZP[A]; break;
            case 6: A |= v; F = SZP[A]; break;
            default: sub8(v, 0, false);
        }
    }
    private int inc8(int v) {
        int r = (v + 1) & 255;
        F = (F & FC) | SZ[r] | ((v & 15) == 15 ? FH : 0) | (v == 0x7F ? FP : 0); return r;
    }
    private int dec8(int v) {
        int r = (v - 1) & 255;
        F = (F & FC) | SZ[r] | FN | ((v & 15) == 0 ? FH : 0) | (v == 0x80 ? FP : 0); return r;
    }
    private int rot(int op, int v) {
        int c = F & FC;
        switch (op) {
            case 0: c = v >> 7; v = ((v << 1) | c) & 255; break;
            case 1: c = v & 1; v = (v >> 1) | (c << 7); break;
            case 2: { int n = v >> 7; v = ((v << 1) | c) & 255; c = n; break; }
            case 3: { int n = v & 1; v = (v >> 1) | (c << 7); c = n; break; }
            case 4: c = v >> 7; v = (v << 1) & 255; break;
            case 5: c = v & 1; v = (v >> 1) | (v & 0x80); break;
            case 6: c = v >> 7; v = ((v << 1) | 1) & 255; break;
            default: c = v & 1; v = v >> 1;
        }
        F = SZP[v] | c; return v;
    }
    private void daa() {
        int a = A, f = F, d = 0, c = f & FC, h;
        if ((f & FH) != 0 || (a & 15) > 9) d |= 6;
        if (c != 0 || a > 0x99) { d |= 0x60; c = FC; }
        if ((f & FN) != 0) { h = ((f & FH) != 0 && (a & 15) < 6) ? FH : 0; a = (a - d) & 255; }
        else { h = (a & 15) > 9 ? FH : 0; a = (a + d) & 255; }
        A = a; F = SZP[a] | h | (f & FN) | c;
    }
    private int add16(int x, int y) {
        int r = x + y;
        F = (F & (FS | FZ | FP)) | (((x ^ y ^ r) >> 8) & FH) | ((r >> 8) & (F5 | F3)) | (r > 0xFFFF ? FC : 0);
        return r & 0xFFFF;
    }
    private int adc16(int x, int y) {
        int r = x + y + (F & FC);
        F = ((r >> 8) & (FS | F5 | F3)) | ((r & 0xFFFF) == 0 ? FZ : 0) | (((x ^ y ^ r) >> 8) & FH)
          | ((((x ^ ~y) & (x ^ r)) & 0x8000) >> 13) | (r > 0xFFFF ? FC : 0);
        return r & 0xFFFF;
    }
    private int sbc16(int x, int y) {
        int r = x - y - (F & FC);
        F = ((r >> 8) & (FS | F5 | F3)) | ((r & 0xFFFF) == 0 ? FZ : 0) | (((x ^ y ^ r) >> 8) & FH)
          | ((((x ^ y) & (x ^ r)) & 0x8000) >> 13) | FN | (r < 0 ? FC : 0);
        return r & 0xFFFF;
    }
    private boolean cond(int y) {
        switch (y) {
            case 0: return (F & FZ) == 0; case 1: return (F & FZ) != 0;
            case 2: return (F & FC) == 0; case 3: return (F & FC) != 0;
            case 4: return (F & FP) == 0; case 5: return (F & FP) != 0;
            case 6: return (F & FS) == 0; default: return (F & FS) != 0;
        }
    }

    // --- registres 8 bits avec prefixe
    private int getr(int y) {
        switch (y) {
            case 0: return B; case 1: return C; case 2: return D; case 3: return E;
            case 4: return pf == 0 ? H : pf == 1 ? IX >> 8 : IY >> 8;
            case 5: return pf == 0 ? L : pf == 1 ? IX & 255 : IY & 255;
            default: return A;
        }
    }
    private void setr(int y, int v) {
        v &= 255;
        switch (y) {
            case 0: B = v; break; case 1: C = v; break; case 2: D = v; break; case 3: E = v; break;
            case 4: if (pf == 0) H = v; else if (pf == 1) IX = (IX & 255) | (v << 8); else IY = (IY & 255) | (v << 8); break;
            case 5: if (pf == 0) L = v; else if (pf == 1) IX = (IX & 0xFF00) | v; else IY = (IY & 0xFF00) | v; break;
            default: A = v;
        }
    }
    private int hl() { return pf == 0 ? HL() : pf == 1 ? IX : IY; }
    private void hl(int v) { v &= 0xFFFF; if (pf == 0) HL(v); else if (pf == 1) IX = v; else IY = v; }
    private int rp(int p) { return p == 0 ? BC() : p == 1 ? DE() : p == 2 ? hl() : SP; }
    private void rp(int p, int v) { v &= 0xFFFF; if (p == 0) BC(v); else if (p == 1) DE(v); else if (p == 2) hl(v); else SP = v; }
    private int rp2(int p) { return p == 3 ? AF() : rp(p); }
    private void rp2(int p, int v) { if (p == 3) AF(v); else rp(p, v); }
    private int ea() {
        if (pf == 0) return HL();
        int d = (byte) imm();
        return ((pf == 1 ? IX : IY) + d) & 0xFFFF;
    }

    /** Execute une instruction (ou une interruption) ; rend le nombre de cycles. */
    public int step() {
        lastWasCall = false; lastWasRet = false;
        if (irq && IFF1 && !eiDelay) return interrupt();
        eiDelay = false;
        if (halted) { cycles += 4; R = (R & 0x80) | ((R + 1) & 0x7F); return 4; }
        t = 0; pf = 0;
        int op = m1();
        while (op == 0xDD || op == 0xFD) { pf = op == 0xDD ? 1 : 2; t += 4; op = m1(); }
        if (op == 0xCB) cb();
        else if (op == 0xED) { pf = 0; ed(); }
        else main(op);
        cycles += t;
        return t;
    }

    private int interrupt() {
        halted = false; IFF1 = IFF2 = false; eiDelay = false;
        R = (R & 0x80) | ((R + 1) & 0x7F);
        int from = PC;
        push(PC);
        int n;
        if (IM == 2) { PC = rw((I << 8) | 0xFF); n = 19; }
        else { PC = 0x38; n = 13; }
        lastWasCall = true; lastCallTarget = PC; lastCallFrom = from | 0x10000;
        cycles += n; return n;
    }

    private void main(int op) {
        t += T_MAIN[op];
        int x = op >> 6, y = (op >> 3) & 7, z = op & 7, p = y >> 1, q = y & 1;
        if (x == 1) {
            if (op == 0x76) { halted = true; return; }
            if (y == 6) { int a = ea(); if (pf != 0) t += 8; int s = pf; pf = 0; wr(a, getr(z)); pf = s; }
            else if (z == 6) { int a = ea(); if (pf != 0) t += 8; int s = pf; pf = 0; setr(y, rd(a)); pf = s; }
            else setr(y, getr(z));
            return;
        }
        if (x == 2) {
            int v;
            if (z == 6) { v = rd(ea()); if (pf != 0) t += 8; } else v = getr(z);
            alu(y, v); return;
        }
        if (x == 0) {
            switch (z) {
                case 0:
                    if (y == 0) return;
                    if (y == 1) { int a = A, f = F; A = A_; F = F_; A_ = a; F_ = f; return; }
                    { int d = (byte) imm();
                      if (y == 2) { B = (B - 1) & 255; if (B != 0) { PC = (PC + d) & 0xFFFF; t += 5; } return; }
                      if (y == 3) { PC = (PC + d) & 0xFFFF; return; }
                      if (cond(y - 4)) { PC = (PC + d) & 0xFFFF; t += 5; } return; }
                case 1:
                    if (q == 0) rp(p, immw()); else hl(add16(hl(), rp(p)));
                    return;
                case 2:
                    switch (p) {
                        case 0: if (q == 0) wr(BC(), A); else A = rd(BC()); return;
                        case 1: if (q == 0) wr(DE(), A); else A = rd(DE()); return;
                        case 2: { int a = immw(); if (q == 0) ww(a, hl()); else hl(rw(a)); return; }
                        default: { int a = immw(); if (q == 0) wr(a, A); else A = rd(a); return; }
                    }
                case 3: rp(p, rp(p) + (q == 0 ? 1 : -1)); if (pf != 0) t += 0; return;
                case 4: case 5:
                    if (y == 6) { int a = ea(); if (pf != 0) t += 8; int v = rd(a); wr(a, z == 4 ? inc8(v) : dec8(v)); }
                    else { int v = getr(y); setr(y, z == 4 ? inc8(v) : dec8(v)); }
                    return;
                case 6:
                    if (y == 6) { int a = ea(); if (pf != 0) t += 5; wr(a, imm()); }
                    else setr(y, imm());
                    return;
                default:
                    if (y < 4) {
                        int f = F, a = A, c;
                        if (y == 0) { c = a >> 7; a = ((a << 1) | c) & 255; }
                        else if (y == 1) { c = a & 1; a = (a >> 1) | (c << 7); }
                        else if (y == 2) { c = a >> 7; a = ((a << 1) | (f & FC)) & 255; }
                        else { c = a & 1; a = (a >> 1) | ((f & FC) << 7); }
                        A = a; F = (f & (FS | FZ | FP)) | (a & (F5 | F3)) | c; return;
                    }
                    if (y == 4) { daa(); return; }
                    if (y == 5) { A ^= 255; F = (F & (FS | FZ | FP | FC)) | FH | FN | (A & (F5 | F3)); return; }
                    if (y == 6) { F = (F & (FS | FZ | FP)) | FC | (A & (F5 | F3)); return; }
                    { int c = F & FC; F = (F & (FS | FZ | FP)) | (c != 0 ? FH : 0) | (c != 0 ? 0 : FC) | (A & (F5 | F3)); return; }
            }
        }
        // x == 3
        switch (z) {
            case 0: if (cond(y)) { PC = pop(); t += 6; lastWasRet = true; } return;
            case 1:
                if (q == 0) { rp2(p, pop()); return; }
                switch (p) {
                    case 0: PC = pop(); lastWasRet = true; return;
                    case 1: { int b = B, c = C, d = D, e = E, h = H, l = L;
                              B = B_; C = C_; D = D_; E = E_; H = H_; L = L_;
                              B_ = b; C_ = c; D_ = d; E_ = e; H_ = h; L_ = l; return; }
                    case 2: PC = hl(); return;
                    default: SP = hl(); return;
                }
            case 2: { int a = immw(); if (cond(y)) PC = a; return; }
            case 3:
                switch (y) {
                    case 0: PC = immw(); return;
                    case 2: { int n = imm(); bus.out(n | (A << 8), A); return; }
                    case 3: { int n = imm(); A = bus.in(n | (A << 8)); return; }
                    case 4: { int v = rw(SP); ww(SP, hl()); hl(v); return; }
                    case 5: { int d = DE(); DE(HL()); HL(d); return; }
                    case 6: IFF1 = IFF2 = false; return;
                    default: IFF1 = IFF2 = true; eiDelay = true; return;
                }
            case 4: { int a = immw(); if (cond(y)) { int from = PC - 3; push(PC); PC = a; t += 7; call(a, from); } return; }
            case 5:
                if (q == 0) { push(rp2(p)); return; }
                { int a = immw(); int from = PC - 3; push(PC); PC = a; call(a, from); return; }
            case 6: alu(y, imm()); return;
            default: { int from = PC - 1; push(PC); PC = y * 8; call(PC, from); }
        }
    }

    private void call(int target, int from) {
        lastWasCall = true; lastCallTarget = target; lastCallFrom = from & 0xFFFF;
    }

    private void cb() {
        int a, op;
        if (pf != 0) { int d = (byte) imm(); a = ((pf == 1 ? IX : IY) + d) & 0xFFFF; op = imm(); t += 4; }
        else { op = m1(); a = HL(); }
        int x = op >> 6, y = (op >> 3) & 7, z = op & 7;
        boolean mem = pf != 0 || z == 6;
        int save = pf; pf = 0;
        int v = mem ? rd(a) : getr(z);
        if (x == 1) {
            int b = v & (1 << y);
            F = (F & FC) | FH | (b == 0 ? FZ | FP : 0) | ((y == 7 && b != 0) ? FS : 0) | ((mem ? (a >> 8) : v) & (F5 | F3));
            t += mem ? 12 : 8;
            pf = save; return;
        }
        int r;
        if (x == 0) r = rot(y, v);
        else if (x == 2) r = v & ~(1 << y) & 255;
        else r = v | (1 << y);
        if (mem) { wr(a, r); t += 15; if (save != 0 && z != 6) setr(z, r); }
        else { setr(z, r); t += 8; }
        pf = save;
    }

    private void ed() {
        int op = m1();
        int x = op >> 6, y = (op >> 3) & 7, z = op & 7, p = y >> 1, q = y & 1;
        if (x == 1) {
            switch (z) {
                case 0: { int v = bus.in(BC()); if (y != 6) setr(y, v); F = (F & FC) | SZP[v]; t += 12; return; }
                case 1: bus.out(BC(), y == 6 ? 0 : getr(y)); t += 12; return;
                case 2: HL(q == 0 ? sbc16(HL(), rp(p)) : adc16(HL(), rp(p))); t += 15; return;
                case 3: { int a = immw(); if (q == 0) ww(a, rp(p)); else rp(p, rw(a)); t += 20; return; }
                case 4: { int a = A; A = 0; sub8(a, 0, true); t += 8; return; }
                case 5: PC = pop(); IFF1 = IFF2; t += 14; lastWasRet = true; return;
                case 6: IM = new int[]{0, 0, 1, 2, 0, 0, 1, 2}[y]; t += 8; return;
                default:
                    switch (y) {
                        case 0: I = A; t += 9; return;
                        case 1: R = A; t += 9; return;
                        case 2: A = I; F = (F & FC) | SZ[A] | (IFF2 ? FP : 0); t += 9; return;
                        case 3: A = R; F = (F & FC) | SZ[A] | (IFF2 ? FP : 0); t += 9; return;
                        case 4: { int h = HL(), m = rd(h); wr(h, ((A & 15) << 4) | (m >> 4)); A = (A & 0xF0) | (m & 15); F = (F & FC) | SZP[A]; t += 18; return; }
                        case 5: { int h = HL(), m = rd(h); wr(h, ((m << 4) | (A & 15)) & 255); A = (A & 0xF0) | (m >> 4); F = (F & FC) | SZP[A]; t += 18; return; }
                        default: t += 8; return;
                    }
            }
        }
        if (x == 2 && z <= 3 && y >= 4) {
            int inc = (y & 1) == 0 ? 1 : -1;
            boolean rep = y >= 6;
            switch (z) {
                case 0: { // LDI LDD LDIR LDDR
                    int v = rd(HL()); wr(DE(), v); HL(HL() + inc); DE(DE() + inc); BC(BC() - 1);
                    int n = (v + A) & 255;
                    F = (F & (FS | FZ | FC)) | (BC() != 0 ? FP : 0) | (n & F3) | ((n << 4) & F5);
                    t += 16;
                    if (rep && BC() != 0) { PC = (PC - 2) & 0xFFFF; t += 5; }
                    return;
                }
                case 1: { // CPI CPD CPIR CPDR
                    int v = rd(HL()), r = (A - v) & 255;
                    HL(HL() + inc); BC(BC() - 1);
                    int h = (A ^ v ^ r) & FH;
                    int n = (r - (h != 0 ? 1 : 0)) & 255;
                    F = (F & FC) | (SZ[r] & (FS | FZ)) | h | (BC() != 0 ? FP : 0) | FN | (n & F3) | ((n << 4) & F5);
                    t += 16;
                    if (rep && BC() != 0 && r != 0) { PC = (PC - 2) & 0xFFFF; t += 5; }
                    return;
                }
                case 2: { // INI IND INIR INDR
                    int v = bus.in(BC()); wr(HL(), v); HL(HL() + inc); B = (B - 1) & 255;
                    F = SZ[B] | FN | (F & FC);
                    t += 16;
                    if (rep && B != 0) { PC = (PC - 2) & 0xFFFF; t += 5; }
                    return;
                }
                default: { // OUTI OUTD OTIR OTDR
                    int v = rd(HL()); B = (B - 1) & 255; bus.out(BC(), v); HL(HL() + inc);
                    F = SZ[B] | FN | (F & FC);
                    t += 16;
                    if (rep && B != 0) { PC = (PC - 2) & 0xFFFF; t += 5; }
                    return;
                }
            }
        }
        t += 8; // code ED sans effet
    }
}
