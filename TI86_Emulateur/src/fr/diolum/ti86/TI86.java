package fr.diolum.ti86;

import java.io.*;
import java.util.ArrayList;
import java.util.List;
import java.util.zip.CRC32;

/**
 * Le materiel de la TI-86, tel que le schema le montre :
 * U1 T6A43 (coeur Z80, pagination par les ports 5 et 6, horloge, clavier, ecran, link),
 * U2 ROM de 256 Ko (ROM masquee ou flash AT29C020 sur le prototype),
 * U3 RAM statique TC551001 de 128 Ko.
 * Rien ici ne depend du contenu de la ROM : n'importe quelle image de 256 Ko peut etre chargee.
 */
public final class TI86 implements Z80.Bus {

    public static final int CLOCK = 6000000;          // R12 et C13 : environ 6 MHz
    public static final int ROM_SIZE = 0x40000, RAM_SIZE = 0x20000;
    /** Adresse physique : 0 a 3FFFFh dans U2, 40000h a 5FFFFh dans U3. */
    public static final int PHYS_RAM = 0x40000, PHYS_SIZE = 0x60000;

    public final byte[] rom = new byte[ROM_SIZE];
    public final byte[] ram = new byte[RAM_SIZE];
    public final Z80 cpu = new Z80(this);
    public String romName = "";
    public long romCrc;

    // ports du T6A43
    public int p0 = 0x3C, p1 = 0xFF, p2 = 0, p3 = 0, p4 = 0, p5 = 0, p6 = 0, p7 = 0xC0;
    public boolean onKey, onPending, timerPending;
    public final boolean[][] keys = new boolean[7][8];   // groupe (bits 0 a 6 ecrits), ligne (bits 0 a 7 lus)
    public boolean lowBattery;
    public int timerPeriod = CLOCK / 200;                // interruption d'horloge, environ 200 par seconde
    private long nextTimer;

    // ------------------------------------------------------------------ persistance de l'ecran
    /*
     * L'afficheur a cristaux liquides reagit lentement : un point allume une partie du temps parait gris. Les programmes
     * en niveaux de gris alternent plusieurs images a chaque interruption d'horloge. Pour les montrer, chaque point cumule
     * son temps d'allumage par tranches d'une periode d'horloge (5 ms) ; l'ecran affiche la moyenne des 6 dernieres
     * tranches (30 ms), qui couvre exactement un nombre entier de cycles a 2 et a 3 images.
     */
    public static final int SLICES = 6;
    private final int[][] slice = new int[SLICES][8192];
    private final int[] sliceLen = new int[SLICES];
    private int[] expoCur = new int[8192];
    /** Somme des temps d'allumage de chaque point sur les dernieres tranches, en cycles. */
    public final int[] expoSum = new int[8192];
    /** Duree couverte par expoSum, en cycles. */
    public volatile int expoWindow;
    /** Augmente chaque fois que l'image moyenne change. */
    public volatile int lcdVersion;
    private long expoLast, sliceStart, nextSlice;
    private int sliceIdx;
    public boolean linkExtRed, linkExtWhite;             // fils tires a la main depuis le panneau du materiel
    /** Le cable du port link, partage avec les autres appareils branches. */
    public LinkCable cable = new LinkCable();
    /** La calculatrice vue du cable : ses deux sorties COM1_OUT et COM2_OUT. */
    public final LinkCable.End linkEnd = new LinkCable.End() {
        @Override public boolean pullsRed() { return redPulledHere() || linkExtRed; }
        @Override public boolean pullsWhite() { return whitePulledHere() || linkExtWhite; }
    };
    /** Appareil virtuel dont le temps suit celui de cette calculatrice. */
    public LinkPeer peer;
    { cable.attach(linkEnd); }
    /** Branche la calculatrice sur un autre cable. */
    public void setCable(LinkCable c) { cable.detach(linkEnd); cable = c; c.attach(linkEnd); }

    // U2 : flash AT29C020 (secteurs de 256 octets) ou ROM masquee
    public boolean flashChip = true;
    public boolean flashProtected = false;               // protection logicielle des donnees
    public int flashMode;                                // 0 lecture, 1 identifiant
    private int flashSeq;                                // avancement d'une sequence de commande
    private int openSector = -1;
    private final byte[] sectorBuf = new byte[256];
    private long sectorLastWrite;
    private boolean sdpArmed;                            // AA 55 A0 : ecriture protegee autorisee
    public int flashSectorsWritten;
    public int lastFlashSector = -1;

    // suivi des acces
    public int frame;
    public final int[] stampR = new int[PHYS_SIZE], stampW = new int[PHYS_SIZE];
    public final byte[] watch = new byte[PHYS_SIZE];     // bit 0 lecture, bit 1 ecriture
    public final boolean[] breakpoint = new boolean[PHYS_SIZE];
    public final AccessLog log = new AccessLog(1 << 17);
    public boolean watchHit;
    /** Point d'arret a ne pas reprendre au redemarrage depuis cette adresse physique. */
    public int skipBreak = -1;
    public String stopReason = "";
    public int curPC, curPhys;
    // dernier etat du bus, pour la vue du schema
    public int busAddr, busPhys, busData, busKind;
    public int lastInPort = -1, lastInVal, lastOutPort = -1, lastOutVal;
    /** Activité des broches depuis la dernière lecture par le panneau du matériel : bits vus à 1 (or) et à 0 (and inversé). */
    public final Activity act = new Activity();
    public static final class Activity {
        public int orA, andA = -1, orD, andD = -1, orZ, andZ = -1, orP1, andP1 = -1, orL, andL = -1, orP7, andP7 = -1;
        public long mem, romSel, romOe, ramSel, we, ins, outs, irqs;
        public void reset() {
            orA = orD = orZ = orP1 = orL = orP7 = 0; andA = andD = andZ = andP1 = andL = andP7 = -1;
            mem = romSel = romOe = ramSel = we = ins = outs = irqs = 0;
        }
        public Activity copy() {
            Activity c = new Activity();
            c.orA = orA; c.andA = andA; c.orD = orD; c.andD = andD; c.orZ = orZ; c.andZ = andZ; c.orP1 = orP1; c.andP1 = andP1;
            c.orL = orL; c.andL = andL; c.orP7 = orP7; c.andP7 = andP7;
            c.mem = mem; c.romSel = romSel; c.romOe = romOe; c.ramSel = ramSel; c.we = we; c.ins = ins; c.outs = outs; c.irqs = irqs;
            return c;
        }
    }
    private void memAct(int a, int k, int v, boolean write) {
        Activity t = act;
        int pa = k < 0 ? 0 : k < PHYS_RAM ? k : k - PHYS_RAM;
        t.orA |= pa; t.andA &= pa; t.orD |= v; t.andD &= v; t.orZ |= a; t.andZ &= a; t.mem++;
        if (k >= 0 && k < PHYS_RAM) { t.romSel++; if (!write) t.romOe++; }
        else if (k >= PHYS_RAM) t.ramSel++;
        if (write) t.we++;
    }

    /** Pile des appels suivie a l'execution : adresse physique cible, adresse d'appel, SP. */
    public final List<int[]> calls = new ArrayList<>();
    /** Dernier appel encore actif, lisible sans verrou par l'interface (la liste calls ne l'est pas : l'emulation la modifie sans arret). */
    public volatile int[] topCall;
    private void topChanged() { topCall = calls.isEmpty() ? null : calls.get(calls.size() - 1); }

    public TI86() { }

    // ------------------------------------------------------------------ ROM
    public void loadRom(File f) throws IOException {
        byte[] b = readAll(f);
        java.util.Arrays.fill(rom, (byte) 0xFF);
        System.arraycopy(b, 0, rom, 0, Math.min(b.length, ROM_SIZE));
        romName = f.getName();
        CRC32 c = new CRC32(); c.update(b, 0, Math.min(b.length, ROM_SIZE)); romCrc = c.getValue();
    }
    public static byte[] readAll(File f) throws IOException {
        try (InputStream in = new FileInputStream(f)) {
            ByteArrayOutputStream o = new ByteArrayOutputStream();
            byte[] buf = new byte[65536]; int n;
            while ((n = in.read(buf)) > 0) o.write(buf, 0, n);
            return o.toByteArray();
        }
    }
    /** Remise a zero par la broche RESET : la RAM garde son contenu. */
    public void reset() {
        cpu.reset();
        p0 = 0x3C; p1 = 0xFF; p2 = 0; p3 = 0; p4 = 0; p5 = 0; p6 = 0; p7 = 0xC0;
        onPending = timerPending = false; nextTimer = cpu.cycles + timerPeriod;
        resetExposure();
        commitSector(); flashMode = 0; flashSeq = 0;
        calls.clear(); topCall = null;
    }
    /** RAM perdue : piles et pile bouton retirees. */
    public void clearRam() { java.util.Arrays.fill(ram, (byte) 0); }

    // ------------------------------------------------------------------ carte memoire
    /** Adresse physique vue par le processeur a l'adresse donnee, selon les ports 5 et 6. */
    public int phys(int a) { return physFor(a, p5, p6); }
    public static int physFor(int a, int p5, int p6) {
        a &= 0xFFFF;
        if (a < 0x4000) return a;
        if (a >= 0xC000) return PHYS_RAM + a - 0xC000;
        int v = a < 0x8000 ? p5 : p6, off = a & 0x3FFF;
        switch (v >> 6) {
            case 1: return PHYS_RAM + ((v & 7) << 14) + off;  // 40h : page de RAM
            case 2: return -1;                                // 80h : aucune puce choisie
            default: return ((v & 0x0F) << 14) | off;         // 00h : page de ROM ; C0h : ROM, ecriture de la flash permise
        }
    }
    /** Adresse physique avec une valeur choisie pour le port 5 (negative : valeur courante). */
    public int physWith(int a, int port5) {
        return physFor(a, port5 < 0 ? p5 : port5, p6);
    }
    /** Lecture de la memoire telle que le processeur la verrait avec ce port 5 (negative : valeur courante). */
    public java.util.function.IntUnaryOperator view(final int port5) {
        return a -> peekPhys(physWith(a, port5));
    }
    public boolean flashWriteWindow(int a) {
        a &= 0xFFFF;
        if (a < 0x4000 || a >= 0xC000) return false;
        int v = a < 0x8000 ? p5 : p6;
        return (v & 0xC0) == 0xC0;
    }
    public int peekPhys(int k) { return k < 0 ? 0xFF : k < PHYS_RAM ? rom[k] & 255 : ram[k - PHYS_RAM] & 255; }
    public void pokePhys(int k, int v) { if (k < 0) return; if (k < PHYS_RAM) rom[k] = (byte) v; else ram[k - PHYS_RAM] = (byte) v; }
    /** Lecture sans effet de bord, pour l'affichage. */
    public int peek(int a) { return peekPhys(phys(a)); }

    private int readPhys(int k) {
        if (k < 0) return 0xFF;
        if (k < PHYS_RAM) {
            if (openSector >= 0) commitSector();
            if (flashMode == 1) {
                int o = k & 0x3FFFF;
                if ((o & 0x7FFF) == 0) return 0x1F;     // fabricant : Atmel
                if ((o & 0x7FFF) == 1) return 0xDA;     // AT29C020
            }
            return rom[k] & 255;
        }
        return ram[k - PHYS_RAM] & 255;
    }

    @Override public int fetch(int a) {
        int k = phys(a), v = readPhys(k);
        if (k >= 0) stampR[k] = frame;
        busAddr = a; busPhys = k; busData = v; busKind = AccessLog.FETCH; memAct(a, k, v, false);
        if (log.on[AccessLog.FETCH]) log.add(cpu.cycles, curPhys, AccessLog.FETCH, a, k, v);
        return v;
    }
    @Override public int read(int a) {
        int k = phys(a), v = readPhys(k);
        if (k >= 0) stampR[k] = frame;
        busAddr = a; busPhys = k; busData = v; busKind = AccessLog.READ; memAct(a, k, v, false);
        if (log.on[AccessLog.READ]) log.add(cpu.cycles, curPhys, AccessLog.READ, a, k, v);
        if (k >= 0 && (watch[k] & 1) != 0) { watchHit = true; stopReason = String.format("lecture de %s", physName(k)); }
        return v;
    }
    @Override public void write(int a, int v) {
        int k = phys(a);
        busAddr = a; busPhys = k; busData = v; busKind = AccessLog.WRITE; memAct(a, k, v, true);
        boolean done = true;
        if (k < 0) done = false;
        else if (k >= PHYS_RAM) ram[k - PHYS_RAM] = (byte) v;
        else done = flashWrite(a, k, v);
        if (k >= 0) stampW[k] = frame;
        int kind = done ? AccessLog.WRITE : AccessLog.IGNORED;
        if (log.on[kind]) log.add(cpu.cycles, curPhys, kind, a, k, v);
        if (k >= 0 && (watch[k] & 2) != 0) { watchHit = true; stopReason = String.format("écriture de %s", physName(k)); }
    }

    // ------------------------------------------------------------------ flash AT29C020
    private boolean flashWrite(int a, int k, int v) {
        if (!flashChip || !flashWriteWindow(a)) return false;
        int o = k & 0x7FFF;
        // sequences de commande : AA en 5555h, 55 en 2AAAh, puis la commande en 5555h
        if (flashSeq == 0 && o == 0x5555 && v == 0xAA) { flashSeq = 1; return true; }
        if (flashSeq == 1) { if (o == 0x2AAA && v == 0x55) { flashSeq = 2; return true; } flashSeq = 0; }
        else if (flashSeq == 2) {
            flashSeq = 0;
            if (o == 0x5555) {
                if (v == 0xA0) { flashProtected = true; sdpArmed = true; return true; }
                if (v == 0x80) { flashSeq = 3; return true; }
                if (v == 0x90) { flashMode = 1; return true; }
                if (v == 0xF0) { flashMode = 0; return true; }
            }
        } else if (flashSeq == 3) { if (o == 0x5555 && v == 0xAA) { flashSeq = 4; return true; } flashSeq = 0; }
        else if (flashSeq == 4) { if (o == 0x2AAA && v == 0x55) { flashSeq = 5; return true; } flashSeq = 0; }
        else if (flashSeq == 5) {
            flashSeq = 0;
            if (o == 0x5555 && v == 0x20) { flashProtected = false; return true; }
            if (o == 0x5555 && v == 0x60) { flashMode = 1; return true; }
        }
        if (flashProtected && !sdpArmed) return false;
        int sec = k >> 8;
        if (sec != openSector) { commitSector(); openSector = sec; java.util.Arrays.fill(sectorBuf, (byte) 0xFF); }
        sectorBuf[k & 255] = (byte) v;
        sectorLastWrite = cpu.cycles;
        return true;
    }
    /** Fin du chargement d'un secteur : les octets non charges reviennent a FFh. */
    public void commitSector() {
        if (openSector < 0) return;
        System.arraycopy(sectorBuf, 0, rom, openSector << 8, 256);
        lastFlashSector = openSector; flashSectorsWritten++;
        openSector = -1; sdpArmed = false;
    }

    // ------------------------------------------------------------------ ports
    @Override public int in(int port) {
        int p = port & 7, v;
        switch (p) {
            case 0: v = p0; break;
            case 1: v = keyLines(); break;
            case 2: v = p2; break;
            case 3: v = (onPending ? 1 : 0) | (timerPending ? 2 : 0) | (onKey ? 0 : 8); break;
            case 4: v = p4; break;
            case 5: v = p5; break;
            case 6: v = p6; break;
            default: v = (p7 & 0xFC) | (redLevel() ? 1 : 0) | (whiteLevel() ? 2 : 0);
        }
        busAddr = port & 0xFFFF; busData = v; busKind = AccessLog.IN; lastInPort = p; lastInVal = v;
        act.ins++; if (p == 1) { act.orL |= v; act.andL &= v; }
        if (log.on[AccessLog.IN]) log.add(cpu.cycles, curPhys, AccessLog.IN, p, -1, v);
        return v;
    }
    @Override public void out(int port, int v) {
        int p = port & 7;
        switch (p) {
            case 0: expose(); p0 = v; break;
            case 1: p1 = v; break;
            case 2: p2 = v; break;
            case 3:
                expose();
                p3 = v;
                if ((v & 1) == 0) onPending = false;
                if ((v & 2) == 0) timerPending = false;
                break;
            case 4: p4 = v; break;
            case 5: p5 = v; break;
            case 6: p6 = v; break;
            default: p7 = v;
        }
        busAddr = port & 0xFFFF; busData = v; busKind = AccessLog.OUT; lastOutPort = p; lastOutVal = v;
        act.outs++;
        if (p == 1) { act.orP1 |= v; act.andP1 &= v; } else if (p == 7) { act.orP7 |= v; act.andP7 &= v; }
        if (log.on[AccessLog.OUT]) log.add(cpu.cycles, curPhys, AccessLog.OUT, p, -1, v);
        updateIrq();
    }
    /** Port 1 lu : 0 sur une ligne quand une touche d'un groupe tire a la masse la relie. */
    public int keyLines() {
        int v = 0xFF;
        for (int g = 0; g < 7; g++) {
            if ((p1 & (1 << g)) != 0) continue;
            for (int l = 0; l < 8; l++) if (keys[g][l]) v &= ~(1 << l);
        }
        if ((p1 & 0x80) == 0 && lowBattery) v &= ~1;     // BAT_THR : detecteur de piles sur la ligne 1
        return v;
    }
    public boolean redPulledHere() { return (p7 & 0x14) != 0; }
    public boolean whitePulledHere() { return (p7 & 0x28) != 0; }
    public boolean redLevel() { return cable.red(); }
    public boolean whiteLevel() { return cable.white(); }
    public int lcdBase() { return 0xC000 + ((p0 & 0x3F) << 8); }
    public boolean lcdOn() { return (p3 & 8) != 0; }

    private void resetExposure() {
        for (int[] s : slice) java.util.Arrays.fill(s, 0);
        java.util.Arrays.fill(expoCur, 0); java.util.Arrays.fill(expoSum, 0); java.util.Arrays.fill(sliceLen, 0);
        expoWindow = 0; sliceIdx = 0;
        expoLast = sliceStart = cpu.cycles; nextSlice = cpu.cycles + timerPeriod;
        lcdVersion++;
    }
    /** Ajoute le temps ecoule depuis le dernier appel aux points allumes de l'ecran affiche. */
    private void expose() {
        long now = cpu.cycles; int dt = (int) (now - expoLast); expoLast = now;
        if (dt <= 0 || (p3 & 8) == 0) return;
        int base = lcdBase() - 0xC000;
        for (int i = 0, o = 0; i < 1024; i++, o += 8) {
            int v = ram[base + i] & 255;
            if (v == 0) continue;
            for (int b = 0; b < 8; b++) if ((v << b & 0x80) != 0) expoCur[o + b] += dt;
        }
    }
    /** Fin d'une tranche de 5 ms : elle remplace la plus ancienne dans la moyenne. */
    private void endSlice() {
        nextSlice += timerPeriod;
        if (nextSlice < cpu.cycles) nextSlice = cpu.cycles + timerPeriod;
        expose();
        int len = (int) (cpu.cycles - sliceStart); sliceStart = cpu.cycles;
        int[] old = slice[sliceIdx]; boolean changed = false;
        for (int i = 0; i < 8192; i++) { int d = expoCur[i] - old[i]; if (d != 0) { expoSum[i] += d; changed = true; } }
        expoWindow += len - sliceLen[sliceIdx]; sliceLen[sliceIdx] = len;
        if (len != sliceLen[(sliceIdx + SLICES - 1) % SLICES]) changed = true;
        slice[sliceIdx] = expoCur; expoCur = old; java.util.Arrays.fill(expoCur, 0);
        sliceIdx = (sliceIdx + 1) % SLICES;
        if (changed) lcdVersion++;
    }
    /** Part du temps (0 a 1) pendant laquelle le point (x, y) a ete allume sur les 30 dernieres ms. */
    public double lcdLevel(int x, int y) {
        int w = expoWindow;
        return w <= 0 ? 0 : Math.min(1.0, expoSum[y * 128 + x] / (double) w);
    }
    public int contrast() { return p2 & 0x1F; }

    private void updateIrq() {
        cpu.irq = (onPending && (p3 & 1) != 0) || (timerPending && (p3 & 2) != 0);
    }
    public void setOn(boolean down) {
        if (down && !onKey && (p3 & 1) != 0) onPending = true;
        onKey = down; updateIrq();
    }
    public void setKey(int group, int line, boolean down) { keys[group][line] = down; }

    // ------------------------------------------------------------------ execution
    /** Execute une instruction ; rend les cycles. */
    public int step() {
        curPC = cpu.PC; curPhys = phys(cpu.PC);
        int sp0 = cpu.SP;
        int n = cpu.step();
        if (cpu.lastWasCall) {
            int from = cpu.lastCallFrom;
            if ((from & 0x10000) != 0) act.irqs++;
            if ((from & 0x10000) != 0 && log.on[AccessLog.IRQ]) log.add(cpu.cycles, curPhys, AccessLog.IRQ, cpu.lastCallTarget, phys(cpu.lastCallTarget), 0);
            calls.add(new int[]{phys(cpu.lastCallTarget), from, cpu.SP, cpu.lastCallTarget});
            if (calls.size() > 256) calls.remove(0);
            topChanged();
        } else if (cpu.SP > sp0 && !calls.isEmpty()) {
            while (!calls.isEmpty() && calls.get(calls.size() - 1)[2] < cpu.SP) calls.remove(calls.size() - 1);
            topChanged();
        }
        if (cpu.cycles >= nextTimer) {
            nextTimer += timerPeriod;
            if (nextTimer < cpu.cycles) nextTimer = cpu.cycles + timerPeriod;
            if ((p3 & 2) != 0) timerPending = true;
        }
        if (cpu.cycles >= nextSlice) endSlice();
        if (openSector >= 0 && cpu.cycles - sectorLastWrite > 900) commitSector();   // 150 us sans ecriture
        updateIrq();
        LinkPeer lp = peer;
        if (lp != null) lp.tick();
        return n;
    }
    /**
     * Execute jusqu'a la cible de cycles. Rend faux si un point d'arret ou une surveillance a arrete l'execution.
     */
    public boolean run(long target) {
        watchHit = false;
        while (cpu.cycles < target) {
            int pk = phys(cpu.PC);
            if (pk >= 0 && breakpoint[pk] && pk != skipBreak && !cpu.halted) {
                stopReason = String.format("point d'arrêt en %s", where(cpu.PC)); return false;
            }
            skipBreak = -1;
            step();
            if (watchHit) return false;
        }
        return true;
    }

    // ------------------------------------------------------------------ noms
    public String where(int a) {
        a &= 0xFFFF;
        int k = phys(a);
        if (a < 0x4000) return String.format("%04Xh", a);
        if (k < 0) return String.format("--:%04Xh", a);
        if (k < PHYS_RAM) return String.format("%02X:%04Xh", k >> 14, a);
        return String.format("R%d:%04Xh", (k - PHYS_RAM) >> 14, a);
    }
    public static String physName(int k) {
        if (k < 0) return "-";
        if (k < PHYS_RAM) return String.format("ROM %05Xh (page %02X)", k, k >> 14);
        return String.format("RAM %05Xh (page %d)", k - PHYS_RAM, (k - PHYS_RAM) >> 14);
    }

    // ------------------------------------------------------------------ etat
    public void saveState(File f, boolean withRom) throws IOException {
        commitSector();
        try (DataOutputStream o = new DataOutputStream(new BufferedOutputStream(new FileOutputStream(f)))) {
            o.writeUTF("TI86EMU1");
            o.writeBoolean(withRom); if (withRom) o.write(rom);
            o.write(ram);
            Z80 c = cpu;
            int[] r = {c.A, c.F, c.B, c.C, c.D, c.E, c.H, c.L, c.A_, c.F_, c.B_, c.C_, c.D_, c.E_, c.H_, c.L_, c.IX, c.IY, c.SP, c.PC, c.I, c.R, c.IM,
                       c.IFF1 ? 1 : 0, c.IFF2 ? 1 : 0, c.halted ? 1 : 0, p0, p1, p2, p3, p4, p5, p6, p7, onPending ? 1 : 0, timerPending ? 1 : 0,
                       flashProtected ? 1 : 0, flashChip ? 1 : 0};
            o.writeInt(r.length); for (int v : r) o.writeInt(v);
            o.writeLong(c.cycles);
        }
    }
    public void loadState(File f) throws IOException {
        try (DataInputStream in = new DataInputStream(new BufferedInputStream(new FileInputStream(f)))) {
            if (!"TI86EMU1".equals(in.readUTF())) throw new IOException("fichier d'état inconnu");
            if (in.readBoolean()) in.readFully(rom);
            in.readFully(ram);
            int n = in.readInt(); int[] r = new int[n]; for (int i = 0; i < n; i++) r[i] = in.readInt();
            Z80 c = cpu; int i = 0;
            c.A = r[i++]; c.F = r[i++]; c.B = r[i++]; c.C = r[i++]; c.D = r[i++]; c.E = r[i++]; c.H = r[i++]; c.L = r[i++];
            c.A_ = r[i++]; c.F_ = r[i++]; c.B_ = r[i++]; c.C_ = r[i++]; c.D_ = r[i++]; c.E_ = r[i++]; c.H_ = r[i++]; c.L_ = r[i++];
            c.IX = r[i++]; c.IY = r[i++]; c.SP = r[i++]; c.PC = r[i++]; c.I = r[i++]; c.R = r[i++]; c.IM = r[i++];
            c.IFF1 = r[i++] != 0; c.IFF2 = r[i++] != 0; c.halted = r[i++] != 0;
            p0 = r[i++]; p1 = r[i++]; p2 = r[i++]; p3 = r[i++]; p4 = r[i++]; p5 = r[i++]; p6 = r[i++]; p7 = r[i++];
            onPending = r[i++] != 0; timerPending = r[i++] != 0; flashProtected = r[i++] != 0; flashChip = r[i++] != 0;
            c.cycles = in.readLong(); nextTimer = c.cycles + timerPeriod;
            resetExposure();
            calls.clear(); topCall = null; updateIrq();
        }
    }
}
