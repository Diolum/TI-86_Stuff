package fr.diolum.ti86;

import java.util.function.IntUnaryOperator;

/** Desassembleur Z80 : texte, longueur et destinations de chaque instruction. */
public final class Disasm {

    public static final int NORMAL = 0, JUMP = 1, CJUMP = 2, CALL = 3, CCALL = 4, RET = 5, CRET = 6, JPIND = 7, HALT = 8, RST0 = 9;

    public static final class Insn {
        public int addr, len, kind, target = -1;
        public String text;
        /** Appel inter-pages : page et adresse lues derriere l'appel du relais. */
        public int relayPage = -1, relayAddr = -1;
        public String bytes(IntUnaryOperator m) {
            StringBuilder b = new StringBuilder();
            for (int i = 0; i < len; i++) b.append(String.format("%02X", m.applyAsInt((addr + i) & 0xFFFF)));
            return b.toString();
        }
    }

    static final String[] R = {"B", "C", "D", "E", "H", "L", "(HL)", "A"};
    static final String[] RP = {"BC", "DE", "HL", "SP"};
    static final String[] RP2 = {"BC", "DE", "HL", "AF"};
    static final String[] CC = {"NZ", "Z", "NC", "C", "PO", "PE", "P", "M"};
    static final String[] ALU = {"ADD A,", "ADC A,", "SUB ", "SBC A,", "AND ", "XOR ", "OR ", "CP "};
    static final String[] ROT = {"RLC", "RRC", "RL", "RR", "SLA", "SRA", "SLL", "SRL"};

    public static int[] relays = new int[0];

    static String h2(int v) { return String.format("%02Xh", v & 255); }
    static String h4(int v) { return String.format("%04Xh", v & 0xFFFF); }

    public static Insn decode(IntUnaryOperator m, int addr) {
        Insn in = new Insn(); in.addr = addr & 0xFFFF;
        int p = in.addr;
        int op = m.applyAsInt(p); p++;
        int pf = 0;
        if (op == 0xDD || op == 0xFD) {
            pf = op == 0xDD ? 1 : 2; op = m.applyAsInt(p & 0xFFFF); p++;
            if (op == 0xDD || op == 0xFD || op == 0xED) { in.len = 1; in.text = "NOP*"; return in; }
        }
        String ix = pf == 1 ? "IX" : "IY";
        if (op == 0xCB) {
            int d = 0;
            if (pf != 0) { d = (byte) m.applyAsInt(p & 0xFFFF); p++; }
            int o = m.applyAsInt(p & 0xFFFF); p++;
            int x = o >> 6, y = (o >> 3) & 7, z = o & 7;
            String r = pf != 0 ? "(" + ix + dsp(d) + ")" : R[z];
            if (x == 0) in.text = ROT[y] + " " + r;
            else in.text = (x == 1 ? "BIT " : x == 2 ? "RES " : "SET ") + y + "," + r;
            in.len = p - in.addr; return in;
        }
        if (op == 0xED) {
            int o = m.applyAsInt(p & 0xFFFF); p++;
            int x = o >> 6, y = (o >> 3) & 7, z = o & 7, pp = y >> 1, q = y & 1;
            String t = null;
            if (x == 1) {
                switch (z) {
                    case 0: t = y == 6 ? "IN (C)" : "IN " + R[y] + ",(C)"; break;
                    case 1: t = y == 6 ? "OUT (C),0" : "OUT (C)," + R[y]; break;
                    case 2: t = (q == 0 ? "SBC HL," : "ADC HL,") + RP[pp]; break;
                    case 3: { int nn = w(m, p); p += 2; t = q == 0 ? "LD (" + h4(nn) + ")," + RP[pp] : "LD " + RP[pp] + ",(" + h4(nn) + ")"; break; }
                    case 4: t = "NEG"; break;
                    case 5: t = y == 1 ? "RETI" : "RETN"; in.kind = RET; break;
                    case 6: t = "IM " + new int[]{0, 0, 1, 2, 0, 0, 1, 2}[y]; break;
                    default: t = new String[]{"LD I,A", "LD R,A", "LD A,I", "LD A,R", "RRD", "RLD", "NOP*", "NOP*"}[y];
                }
            } else if (x == 2 && z <= 3 && y >= 4) {
                t = new String[][]{{"LDI", "CPI", "INI", "OUTI"}, {"LDD", "CPD", "IND", "OUTD"}, {"LDIR", "CPIR", "INIR", "OTIR"}, {"LDDR", "CPDR", "INDR", "OTDR"}}[y - 4][z];
            }
            in.text = t == null ? "NOP*" : t; in.len = p - in.addr; return in;
        }
        int x = op >> 6, y = (op >> 3) & 7, z = op & 7, pp = y >> 1, q = y & 1;
        String hl = pf == 0 ? "HL" : ix;
        int d = 0;
        String t;
        if (x == 1) {
            if (op == 0x76) { t = "HALT"; in.kind = HALT; }
            else {
                String a = reg(y, pf), b = reg(z, pf);
                if (y == 6 || z == 6) {
                    if (pf != 0) { d = (byte) m.applyAsInt(p & 0xFFFF); p++; }
                    String mm = pf != 0 ? "(" + ix + dsp(d) + ")" : "(HL)";
                    t = y == 6 ? "LD " + mm + "," + R[z] : "LD " + R[y] + "," + mm;
                } else t = "LD " + a + "," + b;
            }
        } else if (x == 2) {
            String b;
            if (z == 6) { if (pf != 0) { d = (byte) m.applyAsInt(p & 0xFFFF); p++; b = "(" + ix + dsp(d) + ")"; } else b = "(HL)"; }
            else b = reg(z, pf);
            t = ALU[y] + b;
        } else if (x == 0) {
            switch (z) {
                case 0:
                    if (y == 0) t = "NOP";
                    else if (y == 1) t = "EX AF,AF'";
                    else {
                        int e = (byte) m.applyAsInt(p & 0xFFFF); p++;
                        int tg = (p + e) & 0xFFFF; in.target = tg;
                        if (y == 2) { t = "DJNZ " + h4(tg); in.kind = CJUMP; }
                        else if (y == 3) { t = "JR " + h4(tg); in.kind = JUMP; }
                        else { t = "JR " + CC[y - 4] + "," + h4(tg); in.kind = CJUMP; }
                    }
                    break;
                case 1:
                    if (q == 0) { int nn = w(m, p); p += 2; t = "LD " + rpn(pp, hl) + "," + h4(nn); }
                    else t = "ADD " + hl + "," + rpn(pp, hl);
                    break;
                case 2:
                    switch (pp) {
                        case 0: t = q == 0 ? "LD (BC),A" : "LD A,(BC)"; break;
                        case 1: t = q == 0 ? "LD (DE),A" : "LD A,(DE)"; break;
                        case 2: { int nn = w(m, p); p += 2; t = q == 0 ? "LD (" + h4(nn) + ")," + hl : "LD " + hl + ",(" + h4(nn) + ")"; break; }
                        default: { int nn = w(m, p); p += 2; t = q == 0 ? "LD (" + h4(nn) + "),A" : "LD A,(" + h4(nn) + ")"; }
                    }
                    break;
                case 3: t = (q == 0 ? "INC " : "DEC ") + rpn(pp, hl); break;
                case 4: case 5: case 6: {
                    String r;
                    if (y == 6) { if (pf != 0) { d = (byte) m.applyAsInt(p & 0xFFFF); p++; r = "(" + ix + dsp(d) + ")"; } else r = "(HL)"; }
                    else r = reg(y, pf);
                    if (z == 4) t = "INC " + r; else if (z == 5) t = "DEC " + r;
                    else { int n = m.applyAsInt(p & 0xFFFF); p++; t = "LD " + r + "," + h2(n); }
                    break;
                }
                default: t = new String[]{"RLCA", "RRCA", "RLA", "RRA", "DAA", "CPL", "SCF", "CCF"}[y];
            }
        } else {
            switch (z) {
                case 0: t = "RET " + CC[y]; in.kind = CRET; break;
                case 1:
                    if (q == 0) t = "POP " + (pp == 2 ? hl : RP2[pp]);
                    else if (pp == 0) { t = "RET"; in.kind = RET; }
                    else if (pp == 1) t = "EXX";
                    else if (pp == 2) { t = "JP (" + hl + ")"; in.kind = JPIND; }
                    else t = "LD SP," + hl;
                    break;
                case 2: { int nn = w(m, p); p += 2; t = "JP " + CC[y] + "," + h4(nn); in.kind = CJUMP; in.target = nn; break; }
                case 3:
                    switch (y) {
                        case 0: { int nn = w(m, p); p += 2; t = "JP " + h4(nn); in.kind = JUMP; in.target = nn; break; }
                        case 2: { int n = m.applyAsInt(p & 0xFFFF); p++; t = "OUT (" + h2(n) + "),A"; break; }
                        case 3: { int n = m.applyAsInt(p & 0xFFFF); p++; t = "IN A,(" + h2(n) + ")"; break; }
                        case 4: t = "EX (SP)," + hl; break;
                        case 5: t = "EX DE,HL"; break;
                        case 6: t = "DI"; break;
                        default: t = "EI";
                    }
                    break;
                case 4: { int nn = w(m, p); p += 2; t = "CALL " + CC[y] + "," + h4(nn); in.kind = CCALL; in.target = nn; break; }
                case 5:
                    if (q == 0) t = "PUSH " + (pp == 2 ? hl : RP2[pp]);
                    else { int nn = w(m, p); p += 2; t = "CALL " + h4(nn); in.kind = CALL; in.target = nn;
                           for (int r : relays) if (r == nn) {
                               int a = w(m, p), pg = m.applyAsInt((p + 2) & 0xFFFF); p += 3;
                               in.relayAddr = a; in.relayPage = pg;
                               t += String.format("  -> %02X:%04Xh", pg, a);
                           } }
                    break;
                case 6: { int n = m.applyAsInt(p & 0xFFFF); p++; t = ALU[y] + h2(n); break; }
                default: t = "RST " + h2(y * 8); in.target = y * 8; in.kind = y == 0 ? RST0 : CALL;
            }
        }
        in.text = t; in.len = p - in.addr; return in;
    }

    static int w(IntUnaryOperator m, int p) { return m.applyAsInt(p & 0xFFFF) | (m.applyAsInt((p + 1) & 0xFFFF) << 8); }
    static String dsp(int d) { return d < 0 ? "-" + h2(-d) : "+" + h2(d); }
    static String reg(int y, int pf) {
        if (pf != 0 && y == 4) return pf == 1 ? "IXH" : "IYH";
        if (pf != 0 && y == 5) return pf == 1 ? "IXL" : "IYL";
        return R[y];
    }
    static String rpn(int p, String hl) { return p == 2 ? hl : RP[p]; }

    /** Adresses absolues citees par l'instruction (pour les noms de cases de RAM). */
    public static int memOperand(String text) {
        int i = text.indexOf('(');
        if (i < 0) return -1;
        int j = text.indexOf("h)", i);
        if (j < 0 || j - i != 5) return -1;
        try { return Integer.parseInt(text.substring(i + 1, j), 16); } catch (NumberFormatException e) { return -1; }
    }
}
