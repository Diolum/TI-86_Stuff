package fr.diolum.ti86;

import java.util.*;
import java.util.function.IntUnaryOperator;

/** Graphe du flot d'une routine : blocs d'instructions et liens entre eux. */
public final class Flow {

    public static final class Block {
        public int start, end;                       // adresse de la premiere instruction, adresse apres la derniere
        public final List<Disasm.Insn> insns = new ArrayList<>();
        public final List<Edge> out = new ArrayList<>();
        public int layer, order;
        public double x, y, w, h;
        public boolean exit;                         // se termine par un retour ou un saut indirect
    }
    public static final class Edge {
        public final Block from, to; public final int type;   // 0 sans condition, 1 condition remplie, 2 condition non remplie
        public boolean back;
        Edge(Block f, Block t, int type) { from = f; to = t; this.type = type; }
    }

    public final List<Block> blocks = new ArrayList<>();
    public final Map<Integer, Block> byStart = new HashMap<>();
    public int entry;
    public boolean truncated;

    /** Construit le graphe depuis l'adresse donnee, en lisant la memoire telle que la voit le processeur. */
    public static Flow build(IntUnaryOperator m, int entry, int maxInsns) {
        Flow f = new Flow(); f.entry = entry & 0xFFFF;
        // 1. reperer les debuts de blocs
        TreeSet<Integer> starts = new TreeSet<>();
        Set<Integer> seen = new HashSet<>();
        Deque<Integer> work = new ArrayDeque<>();
        work.add(f.entry); starts.add(f.entry);
        int count = 0;
        while (!work.isEmpty()) {
            int a = work.poll();
            while (true) {
                if (seen.contains(a)) break;
                if (++count > maxInsns) { f.truncated = true; break; }
                seen.add(a);
                Disasm.Insn in = Disasm.decode(m, a);
                int next = (a + in.len) & 0xFFFF;
                if (in.kind == Disasm.JUMP) { add(starts, work, in.target); break; }
                if (in.kind == Disasm.CJUMP) { add(starts, work, in.target); add(starts, work, next); break; }
                if (in.kind == Disasm.CRET) { add(starts, work, next); break; }
                if (in.kind == Disasm.RET || in.kind == Disasm.JPIND || in.kind == Disasm.RST0) break;
                a = next;
            }
        }
        // 2. decouper en blocs
        for (int s : starts) {
            if (!seen.contains(s)) continue;
            Block b = new Block(); b.start = s;
            int a = s;
            while (true) {
                Disasm.Insn in = Disasm.decode(m, a);
                b.insns.add(in);
                int next = (a + in.len) & 0xFFFF;
                b.end = next;
                boolean term = in.kind == Disasm.JUMP || in.kind == Disasm.CJUMP || in.kind == Disasm.CRET
                    || in.kind == Disasm.RET || in.kind == Disasm.JPIND || in.kind == Disasm.RST0;
                if (term || starts.contains(next) || !seen.contains(next) || b.insns.size() > 400) break;
                a = next;
            }
            f.blocks.add(b); f.byStart.put(s, b);
        }
        // 3. liens
        for (Block b : f.blocks) {
            Disasm.Insn last = b.insns.get(b.insns.size() - 1);
            switch (last.kind) {
                case Disasm.JUMP: link(f, b, last.target, 0); break;
                case Disasm.CJUMP: link(f, b, last.target, 1); link(f, b, b.end, 2); break;
                case Disasm.CRET: link(f, b, b.end, 2); b.exit = true; break;
                case Disasm.RET: case Disasm.JPIND: case Disasm.RST0: b.exit = true; break;
                default: link(f, b, b.end, 0);
            }
        }
        f.layout();
        return f;
    }
    static void add(TreeSet<Integer> starts, Deque<Integer> work, int a) {
        a &= 0xFFFF;
        if (starts.add(a)) work.add(a);
    }
    static void link(Flow f, Block b, int target, int type) {
        Block t = f.byStart.get(target & 0xFFFF);
        if (t != null) b.out.add(new Edge(b, t, type));
    }

    /** Disposition en couches : chaque bloc sous ses predecesseurs, les retours en arriere a part. */
    void layout() {
        if (blocks.isEmpty()) return;
        Block root = byStart.get(entry);
        // retours en arriere par parcours en profondeur
        Set<Block> onStack = new HashSet<>(), done = new HashSet<>();
        Deque<Object[]> st = new ArrayDeque<>();
        st.push(new Object[]{root, 0}); onStack.add(root);
        while (!st.isEmpty()) {
            Object[] top = st.peek(); Block b = (Block) top[0]; int i = (Integer) top[1];
            if (i < b.out.size()) {
                top[1] = i + 1; Edge e = b.out.get(i);
                if (onStack.contains(e.to)) e.back = true;
                else if (!done.contains(e.to)) { onStack.add(e.to); st.push(new Object[]{e.to, 0}); }
            } else { st.pop(); onStack.remove(b); done.add(b); }
        }
        // couche = plus long chemin depuis l'entree sans les retours
        Map<Block, Integer> indeg = new HashMap<>();
        for (Block b : blocks) indeg.put(b, 0);
        for (Block b : blocks) for (Edge e : b.out) if (!e.back) indeg.put(e.to, indeg.get(e.to) + 1);
        Deque<Block> q = new ArrayDeque<>();
        for (Block b : blocks) { b.layer = 0; if (indeg.get(b) == 0) q.add(b); }
        while (!q.isEmpty()) {
            Block b = q.poll();
            for (Edge e : b.out) if (!e.back) {
                e.to.layer = Math.max(e.to.layer, b.layer + 1);
                indeg.put(e.to, indeg.get(e.to) - 1);
                if (indeg.get(e.to) == 0) q.add(e.to);
            }
        }
        // ordre dans la couche : par barycentre des predecesseurs
        int maxL = 0; for (Block b : blocks) maxL = Math.max(maxL, b.layer);
        List<List<Block>> layers = new ArrayList<>();
        for (int i = 0; i <= maxL; i++) layers.add(new ArrayList<>());
        for (Block b : blocks) layers.get(b.layer).add(b);
        for (int i = 0; i < layers.get(0).size(); i++) layers.get(0).get(i).order = i;
        Map<Block, List<Block>> preds = new HashMap<>();
        for (Block b : blocks) for (Edge e : b.out) if (!e.back) preds.computeIfAbsent(e.to, k -> new ArrayList<>()).add(b);
        for (int l = 1; l <= maxL; l++) {
            List<Block> L = layers.get(l);
            Map<Block, Double> bc = new HashMap<>();
            for (Block b : L) {
                List<Block> p = preds.getOrDefault(b, Collections.emptyList());
                double s = 0; for (Block x : p) s += x.order + (x.out.size() > 1 && x.out.get(0).to == b ? -0.3 : 0.3);
                bc.put(b, p.isEmpty() ? 0 : s / p.size());
            }
            L.sort(Comparator.comparingDouble(bc::get));
            for (int i = 0; i < L.size(); i++) L.get(i).order = i;
        }
        // tailles et positions
        double yy = 20;
        for (List<Block> L : layers) {
            double hmax = 0;
            for (Block b : L) { b.w = 60; b.h = 18 + 15 * b.insns.size(); }
            for (Block b : L) {
                int maxc = 0;
                for (Disasm.Insn in : b.insns) maxc = Math.max(maxc, 14 + in.text.length());
                b.w = Math.max(160, 7.2 * maxc + 16);
                hmax = Math.max(hmax, b.h);
            }
            double total = 0; for (Block b : L) total += b.w + 40;
            double xx = -total / 2;
            for (Block b : L) { b.x = xx; b.y = yy; xx += b.w + 40; }
            yy += hmax + 60;
        }
    }
}
