package fr.diolum.ti86;

import java.io.File;
import java.util.*;
import java.util.concurrent.Semaphore;

/**
 * Appareil virtuel branché sur le câble link : il parle aux fils comme une autre calculatrice ou un ordinateur,
 * bit par bit, avec l'échange en quatre temps de la TI-86 (tirer un fil, accusé sur l'autre, relâcher, relâcher).
 *
 * Le code du protocole tourne dans son propre fil d'exécution, mais jamais en même temps que l'émulation :
 * il s'arrête à chaque attente (un niveau des fils, un délai) et l'émulation lui rend la main, après
 * l'instruction du processeur qui a rempli la condition. Le temps qu'il voit est donc celui de la calculatrice,
 * en cycles, et l'échange se déroule exactement comme sur un vrai câble, quelle que soit la vitesse de l'émulation.
 */
public final class LinkPeer implements LinkCable.End {
    /** Ce que l'appareil raconte à l'interface. */
    public interface Listener {
        void log(String line);
        void progress(int done, int total, String what);
        void received(TIFile.Var v);
        void screen(byte[] lcd);
        void finished(String message);
        /** Liste des variables rendue par la calculatrice, avec sa mémoire libre. */
        default void directory(java.util.List<TIFile.Var> vars, int free) { }
    }

    public static final int CLOCK = TI86.CLOCK;
    /** Délai de réaction à un changement des fils : 5 µs, l'ordre de grandeur d'un câble d'ordinateur. */
    public static final int REACT = 30;
    /** Pause avant chaque paquet émis : 1 ms, le temps que l'autre côté finisse son dernier bit et se mette à l'écoute. */
    public static final int PACKET_GAP = CLOCK / 1000;
    static final long BIT_TIMEOUT = CLOCK / 2;          // 0,5 s pour un bit commencé
    static final long ACK_TIMEOUT = CLOCK * 3L;          // 3 s pour une réponse attendue
    static final long USER_TIMEOUT = CLOCK * 120L;       // 2 min quand la calculatrice attend un choix de l'utilisateur

    final TI86 m;
    public volatile Listener ui;
    private volatile boolean pr, pw;
    @Override public boolean pullsRed() { return pr; }
    @Override public boolean pullsWhite() { return pw; }

    /** Octet d'appareil des réponses : 86h comme une TI-86, 06h comme un ordinateur. */
    public volatile int myId = 0x86;
    /** Écouter les fils : ce que la calculatrice envoie est reçu automatiquement. */
    public volatile boolean listen;
    /** Nombre de bits échangés, pour l'affichage. */
    public volatile long bits;

    // --- passage de main entre l'émulation et le protocole
    private final Semaphore toPeer = new Semaphore(0), toEmu = new Semaphore(0);
    private volatile Job pending;
    private Job job;
    private volatile boolean active, abort;
    private long now, wakeAt = Long.MAX_VALUE, deadline = Long.MAX_VALUE;
    private int mask, val;
    private boolean anyLow;

    abstract static class Job { String done = "terminé"; abstract void run(); }
    static final class Abort extends RuntimeException { Abort(String s) { super(s); } }

    public LinkPeer(TI86 m) {
        this.m = m;
        m.cable.attach(this);
        Thread t = new Thread(this::loop, "câble link");
        t.setDaemon(true); t.start();
    }

    public boolean busy() { return active || pending != null; }
    public void stop() { if (pending != null) pending = null; if (active) abort = true; }

    // ================================================================== côté émulation
    /** Appelé après chaque instruction de la calculatrice qui porte l'appareil. */
    public void tick() {
        long c = m.cpu.cycles;
        if (!active) {
            Job j = pending;
            if (j == null) {
                if (!listen || m.cable.levels() == 3) return;
                j = new Receive();
            }
            pending = null; job = j; active = true; abort = false; now = c;
            handoff();
            return;
        }
        if (abort || c >= wakeAt || c >= deadline || (anyLow ? m.cable.levels() != 3 : mask != 0 && (m.cable.levels() & mask) == val)) {
            now = c; handoff();
        }
    }
    private void handoff() { toPeer.release(); toEmu.acquireUninterruptibly(); }

    // ================================================================== côté protocole
    private void loop() {
        while (true) {
            toPeer.acquireUninterruptibly();
            String msg;
            try { job.run(); msg = job.done; }
            catch (Abort e) { msg = e.getMessage(); }
            catch (RuntimeException e) { msg = "erreur : " + e; }
            pr = pw = false; mask = 0; anyLow = false; wakeAt = deadline = Long.MAX_VALUE;
            active = false;
            Listener l = ui; if (l != null) l.finished(msg);
            toEmu.release();
        }
    }
    private void yieldToEmu() {
        toEmu.release(); toPeer.acquireUninterruptibly();
        if (abort) { abort = false; throw new Abort("échange arrêté"); }
    }
    private int levels() { return m.cable.levels(); }
    private void delay(long cycles) {
        wakeAt = now + cycles; mask = 0; anyLow = false; deadline = Long.MAX_VALUE;
        yieldToEmu(); wakeAt = Long.MAX_VALUE;
    }
    private void waitLevels(int msk, int v, long timeout, String what) {
        if ((levels() & msk) == v) return;
        mask = msk; val = v; anyLow = false; deadline = now + timeout;
        yieldToEmu();
        boolean ok = (levels() & msk) == v;
        mask = 0; deadline = Long.MAX_VALUE;
        if (!ok) throw new Abort("pas de réponse de la calculatrice (" + what + ")");
    }
    private void waitAnyLow(long timeout, String what) {
        if (levels() != 3) return;
        anyLow = true; mask = 0; deadline = now + timeout;
        yieldToEmu();
        boolean ok = levels() != 3;
        anyLow = false; deadline = Long.MAX_VALUE;
        if (!ok) throw new Abort("pas de réponse de la calculatrice (" + what + ")");
    }

    // --- un bit : 0 sur le fil rouge, 1 sur le fil blanc
    private void sendBit(int b) {
        waitLevels(3, 3, BIT_TIMEOUT, "fils occupés");
        if (b == 0) pr = true; else pw = true;
        waitLevels(b == 0 ? 2 : 1, 0, BIT_TIMEOUT, "accusé d'un bit");
        delay(REACT);
        pr = pw = false;
        waitLevels(3, 3, BIT_TIMEOUT, "fin d'un bit");
        delay(REACT);
        bits++;
    }
    private int recvBit(long timeout, String what) {
        waitAnyLow(timeout, what);
        delay(REACT);
        int lv = levels();
        int b = (lv & 1) == 0 ? 0 : 1;
        if (b == 0) pw = true; else pr = true;
        waitLevels(b == 0 ? 1 : 2, b == 0 ? 1 : 2, BIT_TIMEOUT, "fin d'un bit reçu");
        delay(REACT);
        pr = pw = false;
        bits++;
        return b;
    }
    private void sendByte(int v) { for (int i = 0; i < 8; i++) sendBit((v >> i) & 1); }
    private int recvByte(long firstTimeout, String what) {
        int v = recvBit(firstTimeout, what);
        for (int i = 1; i < 8; i++) v |= recvBit(BIT_TIMEOUT, what) << i;
        return v;
    }

    // --- paquets
    /** Un paquet : octet d'appareil, commande, champ de longueur, données (null s'il n'y en a pas). */
    public static final class Packet {
        public int id, cmd, len; public byte[] data;
        Packet(int id, int cmd, int len, byte[] data) { this.id = id; this.cmd = cmd; this.len = len; this.data = data; }
    }
    static boolean hasData(int cmd) { return cmd == 0x06 || cmd == 0x15 || cmd == 0x36 || cmd == 0xA2 || cmd == 0xC9 || cmd == 0x47 || cmd == 0xB7; }
    static String cmdName(int c) {
        switch (c) {
            case 0x06: return "VAR"; case 0x09: return "CTS"; case 0x15: return "DATA"; case 0x36: return "SKIP";
            case 0x56: return "ACK"; case 0x5A: return "ERR"; case 0x68: return "RDY"; case 0x6D: return "SCR";
            case 0x87: return "KEY"; case 0x92: return "EOT"; case 0xA2: return "REQ"; case 0xC9: return "RTS";
            default: return String.format("%02Xh", c);
        }
    }
    private void log(boolean out, Packet p) {
        Listener l = ui; if (l == null) return;
        StringBuilder b = new StringBuilder(out ? "vers la TI   " : "de la TI     ");
        b.append(String.format("%02X %02X %02X %02X  %-4s", p.id, p.cmd, p.len & 255, p.len >> 8, cmdName(p.cmd)));
        if (p.data != null) {
            b.append("  ");
            for (int i = 0; i < Math.min(p.data.length, 16); i++) b.append(String.format("%02X ", p.data[i] & 255));
            if (p.data.length > 16) b.append("... (").append(p.data.length).append(" octets)");
        }
        l.log(b.toString());
    }
    private void send(int id, int cmd, byte[] data, int lenField, String what) {
        int len = data != null ? data.length : lenField;
        delay(PACKET_GAP);
        sendByte(id); sendByte(cmd); sendByte(len & 255); sendByte(len >> 8 & 255);
        if (data != null) {
            int s = 0;
            for (int i = 0; i < data.length; i++) {
                sendByte(data[i] & 255); s += data[i] & 255;
                if ((i & 255) == 255 && ui != null) ui.progress(i + 1, data.length, what);
            }
            sendByte(s & 255); sendByte(s >> 8 & 255);
        }
        log(true, new Packet(id, cmd, len, data));
    }
    private Packet recv(long firstTimeout, String what) {
        int id = recvByte(firstTimeout, what);
        int cmd = recvByte(BIT_TIMEOUT, what);
        int len = recvByte(BIT_TIMEOUT, what) | recvByte(BIT_TIMEOUT, what) << 8;
        byte[] d = null;
        if (hasData(cmd)) {
            d = new byte[len];
            int s = 0;
            for (int i = 0; i < len; i++) {
                d[i] = (byte) recvByte(BIT_TIMEOUT, what); s += d[i] & 255;
                if ((i & 255) == 255 && ui != null) ui.progress(i + 1, len, what);
            }
            int c = recvByte(BIT_TIMEOUT, what) | recvByte(BIT_TIMEOUT, what) << 8;
            Packet p = new Packet(id, cmd, len, d);
            log(false, p);
            if (c != (s & 0xFFFF)) { p.cmd = -1; ui.log("somme de contrôle fausse"); }
            return p;
        }
        Packet p = new Packet(id, cmd, len, null);
        log(false, p);
        return p;
    }
    private Packet expect(long timeout, String what, int... cmds) {
        Packet p = recv(timeout, what);
        for (int c : cmds) if (p.cmd == c) return p;
        if (p.cmd == 0x36) {
            int r = p.data != null && p.data.length > 0 ? p.data[0] & 255 : -1;
            throw new Abort("refus de la calculatrice (SKIP" + (r == 3 ? ", place insuffisante)" : r >= 0 ? String.format(", raison %02Xh)", r) : ")"));
        }
        throw new Abort(String.format("réponse inattendue %s au lieu de %s", cmdName(p.cmd), cmdName(cmds[0])));
    }
    private void ack(int id) { send(id, 0x56, null, 0, "accusé"); }
    /** Envoie un paquet de données et attend l'accusé ; le renvoie si la calculatrice répond ERR. */
    private void sendData(int id, byte[] d, String what) {
        for (int k = 0; k < 3; k++) {
            send(id, 0x15, d, 0, what);
            Packet p = recv(ACK_TIMEOUT, "accusé des données");
            if (p.cmd == 0x56) return;
            if (p.cmd != 0x5A) throw new Abort("réponse inattendue " + cmdName(p.cmd) + " après les données");
        }
        throw new Abort("données refusées trois fois (ERR)");
    }

    // ================================================================== échanges
    /** Envoi de variables : comme une TI-86 (la calculatrice doit être dans LINK RECV) ou comme un ordinateur, sans rien demander. */
    public void sendVars(List<TIFile.Var> vars, boolean silent) { sendVars(vars, silent ? 1 : 0); }
    /** Délai d'accusé de l'en-tête en mode automatique : 1 s, la calculatrice dans LINK RECV répond tout de suite. */
    static final long AUTO_TIMEOUT = CLOCK;
    /**
     * Envoi de variables. how : 0 comme une TI-86 (LINK RECV), 1 comme un ordinateur sans rien demander,
     * 2 automatique : d'abord comme une TI-86, puis sans rien demander si la calculatrice n'accuse pas l'en-tête
     * (elle n'est pas dans LINK RECV mais attend une touche).
     */
    public void sendVars(List<TIFile.Var> vars, int how) {
        pending = new Job() {
            void run() {
                boolean silent = how == 1;
                int id = silent ? 0x06 : myId, hdrCmd = silent ? 0xC9 : 0x06;
                int n = 0, refused = 0;
                boolean first = true;
                for (TIFile.Var v : vars) {
                    String what = v.nameText();
                    ui.progress(0, Math.max(1, v.size()), what);
                    if (silent && !first) {
                        // sans rien demander, la calculatrice prend une variable par échange, puis revient à son attente
                        // d'une touche : on lui laisse le temps d'y revenir, et l'en-tête est renvoyé s'il n'est pas accusé
                        delay(SILENT_GAP);
                        sendHeaderRetry(id, hdrCmd, v, what);
                    } else {
                        send(id, hdrCmd, v.header(), 0, what);
                        if (how == 2 && first) {
                            try { expect(AUTO_TIMEOUT, "accusé de l'en-tête", 0x56); }
                            catch (Abort e) {
                                if (!e.getMessage().startsWith("pas de réponse")) throw e;
                                ui.log("  pas d'accusé : la calculatrice n'est pas dans LINK RECV, nouvel essai sans rien lui demander");
                                silent = true; id = 0x06; hdrCmd = 0xC9;
                                delay(CLOCK / 10);
                                sendHeaderRetry(id, hdrCmd, v, what);
                            }
                        } else expect(ACK_TIMEOUT, "accusé de l'en-tête", 0x56);
                    }
                    first = false;
                    Packet p = recv(USER_TIMEOUT, "accord de la calculatrice");
                    if (p.cmd == 0x36) {
                        ack(id); refused++;
                        ui.log("  " + what + " : refusé" + (p.data != null && p.data.length > 0 && p.data[0] == 3 ? " (place insuffisante)" : ""));
                        continue;
                    }
                    if (p.cmd == 0x92) { ack(id); done = n + " variable(s) envoyée(s), la calculatrice a arrêté l'échange"; return; }
                    if (p.cmd != 0x09) throw new Abort("réponse inattendue " + cmdName(p.cmd) + " au lieu de CTS");
                    ack(id);
                    if (v.backup()) { for (byte[] b : v.blocks) if (b.length > 0) sendData(id, b, what); }
                    else sendData(id, v.data, what);
                    n++;
                }
                boolean backup = false; for (TIFile.Var v : vars) backup |= v.backup();
                if (!backup && !silent) {           // une sauvegarde complète se termine sans fin de transmission, l'envoi silencieux aussi
                    send(id, 0x92, null, 0, "fin");
                    try { expect(ACK_TIMEOUT, "accusé de la fin", 0x56); } catch (Abort e) { ui.log("  la calculatrice n'a pas accusé la fin de transmission"); }
                }
                done = n + " variable(s) envoyée(s)" + (refused > 0 ? ", " + refused + " refusée(s)" : "");
            }
        };
    }

    /** Pause entre deux variables envoyées sans rien demander : 0,4 s. */
    static final long SILENT_GAP = CLOCK * 6L / 5;
    /** En-tête d'une variable sans rien demander, renvoyé jusqu'à trois fois s'il n'est pas accusé. */
    private void sendHeaderRetry(int id, int hdrCmd, TIFile.Var v, String what) {
        for (int k = 0; ; k++) {
            send(id, hdrCmd, v.header(), 0, what);
            try { expect(AUTO_TIMEOUT, "accusé de l'en-tête", 0x56); return; }
            catch (Abort e) {
                if (k >= 2 || !e.getMessage().startsWith("pas de réponse")) throw e;
                ui.log("  " + what + " : en-tête non accusé, nouvel essai");
                delay(SILENT_GAP);
            }
        }
    }

    /** Écriture de la flash par le chargeur du prototype (écran « Waiting » de la page 0Fh). */
    public void sendFlash(List<TIFile.Block> blocks) {
        pending = new Job() {
            void run() {
                int id = 0x05, i = 0;
                for (TIFile.Block b : blocks) {
                    String what = String.format("page %02Xh, %04Xh", b.page, b.addr);
                    byte[] h = {0x00, 0x01, 0x00, 0x00, 0x16, 0x00, (byte) b.addr, (byte) (b.addr >> 8), (byte) b.page, 0x00};
                    send(id, 0x06, h, 0, what);
                    expect(ACK_TIMEOUT, "accusé de l'en-tête", 0x56);
                    expect(ACK_TIMEOUT, "accord du chargeur", 0x09);
                    ack(id);
                    sendData(id, b.data, what);
                    ui.progress(++i, blocks.size(), "blocs de 256 octets");
                }
                send(id, 0x92, null, 0, "fin");
                try { expect(ACK_TIMEOUT, "accusé de la fin", 0x56); } catch (Abort e) { ui.log("  la calculatrice n'a pas accusé la fin de transmission"); }
                done = blocks.size() + " bloc(s) de 256 octets écrits par le chargeur";
            }
        };
    }


    /** Liste des variables : demande A2h de type 15h, réponse mémoire libre puis un en-tête par variable. */
    public void directory() {
        pending = new Job() {
            void run() {
                send(0x06, 0xA2, new byte[]{0, 0, 0x15, 0}, 0, "liste");
                expect(USER_TIMEOUT, "accusé", 0x56);
                Packet f = expect(ACK_TIMEOUT, "mémoire libre", 0x15);
                ack(0x06);
                int free = f.data.length >= 3 ? (f.data[0] & 255) << 16 | (f.data[2] & 255) << 8 | (f.data[1] & 255) : -1;
                List<TIFile.Var> vars = new ArrayList<>();
                while (true) {
                    Packet p = recv(ACK_TIMEOUT, "liste");
                    ack(0x06);
                    if (p.cmd == 0x92) break;
                    if (p.cmd == 0x06 && p.data != null) vars.add(TIFile.Var.fromHeader(p.data));
                }
                ui.directory(vars, free);
                done = vars.size() + " variable(s) dans la calculatrice";
            }
        };
    }

    /** Demande des variables une à une (A2h), sans rien toucher sur la calculatrice. */
    public void request(List<TIFile.Var> wanted) {
        pending = new Job() {
            void run() {
                int n = 0;
                for (TIFile.Var w : wanted) {
                    byte[] h = w.header(); h[0] = 0; h[1] = 0;
                    send(0x06, 0xA2, h, 0, w.nameText());
                    expect(USER_TIMEOUT, "accusé", 0x56);
                    Packet p = recv(ACK_TIMEOUT, "en-tête");
                    if (p.cmd == 0x36) { ack(0x06); ui.log("  " + w.nameText() + " : refusé"); continue; }
                    if (p.cmd != 0x06) throw new Abort("réponse inattendue " + cmdName(p.cmd) + " au lieu de VAR");
                    TIFile.Var v = TIFile.Var.fromHeader(p.data);
                    ack(0x06);
                    send(0x06, 0x09, null, 0, "accord");
                    expect(ACK_TIMEOUT, "accusé de l'accord", 0x56);
                    Packet d = expect(ACK_TIMEOUT, "données", 0x15);
                    ack(0x06);
                    v.data = d.data;
                    ui.received(v);
                    n++;
                }
                done = n + " variable(s) récupérée(s)";
            }
        };
    }

    /** Copie d'écran par le câble : SCR, puis les 1 024 octets de la mémoire d'écran. */
    public void screenshot() {
        pending = new Job() {
            void run() {
                send(0x06, 0x6D, null, 0, "copie d'écran");
                expect(USER_TIMEOUT, "accusé", 0x56);
                Packet p = expect(ACK_TIMEOUT, "écran", 0x15);
                ack(0x06);
                ui.screen(p.data);
                done = "copie d'écran reçue (" + p.data.length + " octets)";
            }
        };
    }

    /** Touche à distance : 87h, le code de touche dans la longueur. */
    public void sendKey(int code) {
        pending = new Job() {
            void run() {
                send(0x06, 0x87, null, code & 0xFFFF, "touche");
                expect(USER_TIMEOUT, "accusé", 0x56);
                done = String.format("touche %02Xh envoyée", code & 255);
            }
        };
    }


    // ================================================================== échanges écrits à la main
    /**
     * Lance une suite d'échanges écrite par l'appelant, par exemple pour essayer un système qui utilise le port link.
     * Le corps tourne dans le fil du protocole et ne doit appeler que {@link #packetSend} et {@link #packetRecv}.
     */
    public void custom(String what, Runnable body) {
        pending = new Job() { void run() { body.run(); done = what + " : terminé"; } };
    }
    /** Envoie un paquet (dans un échange lancé par {@link #custom}) ; sans données, lenField part dans le champ de longueur. */
    public void packetSend(int id, int cmd, byte[] data, int lenField) { send(id, cmd, data, lenField, "paquet"); }
    /** Reçoit un paquet (dans un échange lancé par {@link #custom}) ; attend au plus le nombre de secondes donné. */
    public Packet packetRecv(double seconds) { return recv((long) (seconds * CLOCK), "paquet"); }

    /** Ce que la calculatrice envoie d'elle-même (LINK SEND) : variables, sauvegarde complète. */
    final class Receive extends Job {
        void run() {
            List<TIFile.Var> got = new ArrayList<>();
            Packet p = recv(BIT_TIMEOUT, "début d'un paquet");
            while (true) {
                if (p.cmd == 0x06 || p.cmd == 0xC9) {
                    TIFile.Var v = TIFile.Var.fromHeader(p.data);
                    String what = v.nameText();
                    ui.log("  " + what + " : " + TIFile.typeName(v.type) + ", " + v.size() + " octets");
                    ack(myId);
                    send(myId, 0x09, null, 0, "accord");
                    expect(ACK_TIMEOUT, "accusé de l'accord", 0x56);
                    if (v.backup()) {
                        for (int k = 0; k < 4; k++) {
                            if (v.blocks[k].length == 0) continue;
                            Packet d = expect(ACK_TIMEOUT, "bloc " + (k + 1), 0x15);
                            v.blocks[k] = d.data; ack(myId);
                        }
                    } else {
                        Packet d = recvData(what);
                        v.data = d.data;
                    }
                    got.add(v);
                    ui.received(v);
                    if (v.backup()) break;            // la sauvegarde complète se termine sans fin de transmission
                } else if (p.cmd == 0x92) { ack(myId); break; }
                else if (p.cmd == 0x15) { ack(myId); }
                else if (p.cmd == -1) { send(myId, 0x5A, null, 0, "erreur"); }
                else { ack(myId); if (p.cmd == 0x68) { done = "présence confirmée (RDY)"; return; } }
                p = recv(USER_TIMEOUT, "paquet suivant");
            }
            done = got.size() + " variable(s) reçue(s)";
        }
        private Packet recvData(String what) {
            for (int k = 0; k < 3; k++) {
                Packet d = recv(ACK_TIMEOUT, "données");
                if (d.cmd == 0x15) { ack(myId); return d; }
                if (d.cmd == -1) { send(myId, 0x5A, null, 0, "erreur"); continue; }
                throw new Abort("réponse inattendue " + cmdName(d.cmd) + " au lieu de DATA");
            }
            throw new Abort("données fausses trois fois");
        }
    }
}
