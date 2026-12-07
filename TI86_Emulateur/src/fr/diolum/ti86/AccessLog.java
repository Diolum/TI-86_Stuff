package fr.diolum.ti86;

/** Journal circulaire des acces du processeur : lectures, ecritures, ports, interruptions. */
public final class AccessLog {
    public static final int FETCH = 0, READ = 1, WRITE = 2, IGNORED = 3, IN = 4, OUT = 5, IRQ = 6;
    public static final String[] NAMES = {"code", "lecture", "écriture", "écriture refusée", "entrée port", "sortie port", "interruption"};
    public final boolean[] on = {false, true, true, true, true, true, true};
    public volatile boolean enabled = true;
    final int size;
    final long[] cyc; final int[] pc, addr, phys; final byte[] kind, val;
    int head; long total;

    public AccessLog(int size) {
        this.size = size;
        cyc = new long[size]; pc = new int[size]; addr = new int[size]; phys = new int[size];
        kind = new byte[size]; val = new byte[size];
    }
    void add(long c, int p, int k, int a, int ph, int v) {
        if (!enabled) return;
        int i = head;
        cyc[i] = c; pc[i] = p; kind[i] = (byte) k; addr[i] = a; phys[i] = ph; val[i] = (byte) v;
        head = (i + 1) % size; total++;
    }
    public synchronized void clear() { head = 0; total = 0; }
    public long total() { return total; }
    /** Les n entrees les plus recentes, de la plus ancienne a la plus recente. */
    public Entry[] last(int n, int typeMask, int lo, int hi) {
        int count = (int) Math.min(total, size);
        java.util.ArrayList<Entry> out = new java.util.ArrayList<>();
        for (int j = 0; j < count && out.size() < n; j++) {
            int i = (head - 1 - j + size) % size;
            int k = kind[i];
            if ((typeMask & (1 << k)) == 0) continue;
            if (k != IN && k != OUT && k != IRQ && (addr[i] < lo || addr[i] > hi)) continue;
            out.add(new Entry(cyc[i], pc[i], k, addr[i], phys[i], val[i] & 255));
        }
        java.util.Collections.reverse(out);
        return out.toArray(new Entry[0]);
    }
    public static final class Entry {
        public final long cycle; public final int pc, kind, addr, phys, value;
        Entry(long c, int p, int k, int a, int ph, int v) { cycle = c; pc = p; kind = k; addr = a; phys = ph; value = v; }
    }
}
