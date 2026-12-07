package fr.diolum.ti86;

import javax.swing.*;
import java.awt.*;
import java.awt.event.*;
import java.awt.geom.*;
import java.util.ArrayList;
import java.util.List;
import java.util.function.IntUnaryOperator;

/** La routine en graphe : un cadre par bloc d'instructions, des fleches pour les sauts. */
public final class GraphPanel extends JPanel {
    final TI86 m; final Labels labels; final MainFrame f;
    final Canvas canvas = new Canvas();
    final JLabel title = new JLabel(" ");
    final JCheckBox follow = new JCheckBox("Suivre la routine en cours", true);
    Flow flow; int port5 = -1, entry = -1;
    double zoom = 1, panX = 0, panY = 0;
    final List<int[]> history = new ArrayList<>();
    static final Font MONO = new Font(Font.MONOSPACED, Font.PLAIN, 12);
    static final Font HEAD = new Font(Font.SANS_SERIF, Font.BOLD, 12);

    GraphPanel(TI86 m, Labels labels, MainFrame f) {
        super(new BorderLayout());
        this.m = m; this.labels = labels; this.f = f;
        JPanel top = new JPanel(new FlowLayout(FlowLayout.LEFT, 4, 2));
        JButton cur = new JButton("Routine en cours"), back = new JButton("Retour"), fit = new JButton("Tout voir");
        JTextField go = new JTextField(9);
        top.add(cur); top.add(back); top.add(fit); top.add(new JLabel("Aller à :")); top.add(go); top.add(follow);
        JPanel north = new JPanel(new BorderLayout()); north.add(top, BorderLayout.NORTH); north.add(title, BorderLayout.SOUTH);
        title.setBorder(BorderFactory.createEmptyBorder(0, 8, 4, 8)); title.setText(" ");
        add(north, BorderLayout.NORTH); add(canvas, BorderLayout.CENTER);
        cur.addActionListener(e -> showCurrent());
        back.addActionListener(e -> { if (history.size() >= 2) { history.remove(history.size() - 1); int[] h = history.remove(history.size() - 1); follow.setSelected(false); show(h[0], h[1]); } });
        fit.addActionListener(e -> fit(true));
        go.addActionListener(e -> { int[] a = CodePanel.parse(go.getText()); if (a != null) { follow.setSelected(false); show(a[0], a[1]); } });
    }

    /** Entree de la routine en cours : dernier appel encore actif, sinon PC. */
    void showCurrent() {
        int[] t = m.topCall;
        show(-1, t != null ? t[3] : m.cpu.PC);
    }
    void show(int p5, int addr) {
        port5 = p5; entry = addr & 0xFFFF;
        IntUnaryOperator mem = m.view(p5);
        flow = Flow.build(mem, entry, 1500);
        measure();
        history.add(new int[]{p5, entry}); if (history.size() > 64) history.remove(0);
        int k = m.physWith(entry, p5);
        String c = k >= 0 ? labels.comment(k) : null;
        title.setText(String.format("%s  %d blocs%s%s", f.code.where(entry, k), flow.blocks.size(), flow.truncated ? " (tronqué)" : "", c != null ? "  " + c : ""));
        fit();
    }
    void refresh() {
        if (follow.isSelected()) {
            int[] t = m.topCall;
            int e = t != null ? t[3] : m.cpu.PC;
            if (flow == null || port5 != -1 || e != entry || !contains(m.phys(m.cpu.PC))) {
                if (flow == null || e != entry || port5 != -1) show(-1, e);
            }
        }
        canvas.repaint();
    }
    boolean contains(int phys) {
        if (flow == null) return false;
        for (Flow.Block b : flow.blocks) for (Disasm.Insn in : b.insns) if (m.physWith(in.addr, port5) == phys) return true;
        return false;
    }
    void measure() {
        FontMetrics fm = canvas.getFontMetrics(MONO);
        for (Flow.Block b : flow.blocks) {
            int w = 160;
            for (Disasm.Insn in : b.insns) w = Math.max(w, fm.stringWidth(line(in)) + 44);
            String c = headComment(b); if (c != null) w = Math.max(w, Math.min(560, canvas.getFontMetrics(HEAD).stringWidth("FFFF  " + c) + 20));
            b.w = w; b.h = 22 + fm.getHeight() * b.insns.size() + 6;
        }
        // positions : couches empilees
        java.util.Map<Integer, List<Flow.Block>> layers = new java.util.TreeMap<>();
        for (Flow.Block b : flow.blocks) layers.computeIfAbsent(b.layer, k -> new ArrayList<>()).add(b);
        double y = 20;
        for (List<Flow.Block> L : layers.values()) {
            L.sort((a, c) -> Integer.compare(a.order, c.order));
            double tot = 0, hm = 0; for (Flow.Block b : L) { tot += b.w + 50; hm = Math.max(hm, b.h); }
            double x = -tot / 2;
            for (Flow.Block b : L) { b.x = x; b.y = y; x += b.w + 50; }
            y += hm + 70;
        }
    }
    String line(Disasm.Insn in) { return String.format("%04X  %s", in.addr, in.text); }
    String headComment(Flow.Block b) {
        int k = m.physWith(b.start, port5);
        return k >= 0 ? labels.comment(k) : null;
    }
    /** Tout le graphe s'il reste lisible, sinon zoom de lecture centre sur le bloc de PC (ou sur l'entree). */
    void fit() { fit(false); }
    void fit(boolean all) {
        if (flow == null || flow.blocks.isEmpty()) return;
        double x0 = 1e9, x1 = -1e9, y0 = 1e9, y1 = -1e9;
        for (Flow.Block b : flow.blocks) { x0 = Math.min(x0, b.x); x1 = Math.max(x1, b.x + b.w); y0 = Math.min(y0, b.y); y1 = Math.max(y1, b.y + b.h); }
        double W = canvas.getWidth() > 50 ? canvas.getWidth() : 860, H = canvas.getHeight() > 50 ? canvas.getHeight() : 780;
        double z = Math.min(1.2, Math.min(W / (x1 - x0 + 80), H / (y1 - y0 + 80)));
        if (all || z >= 0.7) {
            zoom = Math.max(z, 0.1);
            panX = W / 2 - (x0 + x1) / 2 * zoom; panY = 20 - y0 * zoom;
        } else {
            zoom = 0.9;
            Flow.Block t = null;
            int pc = m.phys(m.cpu.PC);
            for (Flow.Block b : flow.blocks) for (Disasm.Insn in : b.insns) if (m.physWith(in.addr, port5) == pc) t = b;
            if (t == null) for (Flow.Block b : flow.blocks) if (b.start == flow.entry) t = b;
            if (t == null) t = flow.blocks.get(0);
            panX = W / 2 - (t.x + t.w / 2) * zoom;
            panY = t.start == flow.entry ? 20 - t.y * zoom : H / 3 - (t.y + t.h / 2) * zoom;
        }
        canvas.repaint();
    }

    final class Canvas extends JComponent {
        Point drag; double px0, py0;
        Canvas() {
            setPreferredSize(new Dimension(800, 600));
            MouseAdapter ma = new MouseAdapter() {
                @Override public void mousePressed(MouseEvent e) {
                    drag = e.getPoint(); px0 = panX; py0 = panY;
                    Object[] hit = hit(e.getPoint());
                    if (hit == null) return;
                    Disasm.Insn in = (Disasm.Insn) hit[0];
                    int k = m.physWith(in.addr, port5);
                    if (SwingUtilities.isRightMouseButton(e)) {
                        JPopupMenu p = new JPopupMenu();
                        JMenuItem bp = new JMenuItem(k >= 0 && m.breakpoint[k] ? "Retirer le point d'arrêt" : "Point d'arrêt ici");
                        bp.addActionListener(a -> { if (k >= 0) m.breakpoint[k] = !m.breakpoint[k]; repaint(); });
                        JMenuItem run = new JMenuItem("Exécuter jusqu'ici"); run.addActionListener(a -> f.runTo(k));
                        JMenuItem code = new JMenuItem("Voir dans le listing"); code.addActionListener(a -> { f.code.follow.setSelected(false); f.code.show(port5, in.addr); f.tabs.setSelectedComponent(f.code); });
                        JMenuItem note = new JMenuItem("Ajouter ou changer une note..."); note.addActionListener(a -> f.editNote(k));
                        p.add(bp); p.add(run); p.add(code); p.add(note);
                        if (in.kind == Disasm.CALL || in.kind == Disasm.CCALL) {
                            JMenuItem c = new JMenuItem("Ouvrir la routine appelée");
                            c.addActionListener(a -> openCallee(in)); p.add(c);
                        }
                        p.show(Canvas.this, e.getX(), e.getY());
                    } else if (e.getClickCount() == 2) {
                        if (in.kind == Disasm.CALL || in.kind == Disasm.CCALL) openCallee(in);
                        else if (k >= 0) { m.breakpoint[k] = !m.breakpoint[k]; repaint(); }
                    }
                }
                @Override public void mouseDragged(MouseEvent e) {
                    if (drag == null) return;
                    panX = px0 + e.getX() - drag.x; panY = py0 + e.getY() - drag.y; repaint();
                }
                @Override public void mouseWheelMoved(MouseWheelEvent e) {
                    double z = zoom * Math.pow(1.12, -e.getWheelRotation());
                    z = Math.max(0.1, Math.min(3, z));
                    double wx = (e.getX() - panX) / zoom, wy = (e.getY() - panY) / zoom;
                    zoom = z; panX = e.getX() - wx * zoom; panY = e.getY() - wy * zoom; repaint();
                }
            };
            addMouseListener(ma); addMouseMotionListener(ma); addMouseWheelListener(ma);
        }
        void openCallee(Disasm.Insn in) {
            follow.setSelected(false);
            if (in.relayPage >= 0) GraphPanel.this.show(in.relayPage, in.relayAddr); else GraphPanel.this.show(port5, in.target);
        }
        Object[] hit(Point p) {
            if (flow == null) return null;
            double x = (p.x - panX) / zoom, y = (p.y - panY) / zoom;
            int lh = getFontMetrics(MONO).getHeight();
            for (Flow.Block b : flow.blocks) {
                if (x < b.x || x > b.x + b.w || y < b.y + 22 || y > b.y + b.h) continue;
                int i = (int) ((y - b.y - 22) / lh);
                if (i >= 0 && i < b.insns.size()) return new Object[]{b.insns.get(i), b};
            }
            return null;
        }
        @Override protected void paintComponent(Graphics g0) {
            Graphics2D g = (Graphics2D) g0;
            g.setColor(new Color(245, 246, 248)); g.fillRect(0, 0, getWidth(), getHeight());
            if (flow == null) { g.setColor(Color.GRAY); g.drawString("Aucune routine : lancer ou mettre en pause l'exécution.", 20, 30); return; }
            g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
            g.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON);
            AffineTransform save = g.getTransform();
            g.translate(panX, panY); g.scale(zoom, zoom);
            int lh = g.getFontMetrics(MONO).getHeight();
            int pc = m.phys(m.cpu.PC);
            // liens
            for (Flow.Block b : flow.blocks) {
                int n = b.out.size(), i = 0;
                for (Flow.Edge e : b.out) {
                    Color c = e.type == 1 ? new Color(20, 150, 40) : e.type == 2 ? new Color(200, 40, 40) : new Color(40, 80, 200);
                    g.setColor(c);
                    double sx = b.x + b.w * (i + 1) / (n + 1.0), sy = b.y + b.h;
                    double tx = e.to.x + e.to.w / 2, ty = e.to.y;
                    Path2D path = new Path2D.Double();
                    if (e.back) {
                        double side = Math.min(b.x, e.to.x) - 25 - 8 * i;
                        g.setStroke(new BasicStroke(1.6f, BasicStroke.CAP_ROUND, BasicStroke.JOIN_ROUND, 1, new float[]{6, 4}, 0));
                        path.moveTo(sx, sy); path.lineTo(sx, sy + 14); path.lineTo(side, sy + 14); path.lineTo(side, ty - 14); path.lineTo(tx, ty - 14); path.lineTo(tx, ty);
                    } else {
                        g.setStroke(new BasicStroke(1.6f));
                        double my = sy + 22;
                        path.moveTo(sx, sy); path.lineTo(sx, my); path.lineTo(tx, my); path.lineTo(tx, ty);
                        if (ty - my > 60) {
                            // lien qui saute des couches : contourner les blocs places sur son chemin
                            double lo = 1e9, hi = -1e9; boolean hit = false;
                            for (Flow.Block o : flow.blocks) {
                                if (o == b || o == e.to || o.y + o.h < sy + 14 || o.y > ty - 24) continue;
                                if (sx >= o.x - 6 && sx <= o.x + o.w + 6) hit = true;
                                lo = Math.min(lo, o.x); hi = Math.max(hi, o.x + o.w);
                            }
                            path = new Path2D.Double(); path.moveTo(sx, sy);
                            if (hit) {
                                double side = sx - lo < hi - sx ? lo - 18 - 8 * i : hi + 18 + 8 * i;
                                path.lineTo(sx, sy + 14); path.lineTo(side, sy + 14); path.lineTo(side, ty - 24);
                            } else path.lineTo(sx, ty - 24);
                            path.lineTo(tx, ty - 24); path.lineTo(tx, ty);
                        }
                    }
                    g.draw(path);
                    Path2D arrow = new Path2D.Double(); arrow.moveTo(tx, ty); arrow.lineTo(tx - 5, ty - 9); arrow.lineTo(tx + 5, ty - 9); arrow.closePath();
                    g.fill(arrow);
                    i++;
                }
            }
            g.setStroke(new BasicStroke(1.2f));
            for (Flow.Block b : flow.blocks) {
                boolean here = false;
                for (Disasm.Insn in : b.insns) if (m.physWith(in.addr, port5) == pc) here = true;
                g.setColor(Color.WHITE); g.fill(new Rectangle2D.Double(b.x, b.y, b.w, b.h));
                g.setColor(b.start == flow.entry ? new Color(210, 225, 250) : new Color(232, 232, 236));
                g.fill(new Rectangle2D.Double(b.x, b.y, b.w, 20));
                g.setColor(here ? new Color(230, 140, 0) : new Color(110, 110, 120));
                g.setStroke(new BasicStroke(here ? 2.6f : 1.2f));
                g.draw(new Rectangle2D.Double(b.x, b.y, b.w, b.h));
                g.setFont(HEAD); g.setColor(Color.DARK_GRAY);
                String c = headComment(b);
                int k0 = m.physWith(b.start, port5);
                String head = f.code.where(b.start, k0).trim() + (c != null ? "  " + c : "");
                FontMetrics hm = g.getFontMetrics();
                if (hm.stringWidth(head) > b.w - 12) {
                    while (head.length() > 4 && hm.stringWidth(head + "...") > b.w - 12) head = head.substring(0, head.length() - 1);
                    head = head.trim() + "...";
                }
                g.drawString(head, (float) b.x + 6, (float) b.y + 15);
                g.setFont(MONO);
                double y = b.y + 22;
                for (Disasm.Insn in : b.insns) {
                    int k = m.physWith(in.addr, port5);
                    if (k == pc) { g.setColor(new Color(255, 236, 140)); g.fill(new Rectangle2D.Double(b.x + 1, y, b.w - 2, lh)); }
                    if (k >= 0 && m.breakpoint[k]) { g.setColor(new Color(220, 30, 30)); g.fill(new Ellipse2D.Double(b.x + 4, y + 3, lh - 6, lh - 6)); }
                    g.setColor(in.kind == Disasm.CALL || in.kind == Disasm.CCALL ? new Color(0, 90, 170) :
                               in.kind == Disasm.RET || in.kind == Disasm.CRET ? new Color(160, 0, 120) : Color.BLACK);
                    g.drawString(line(in), (float) b.x + 18, (float) (y + lh - 3));
                    y += lh;
                }
            }
            g.setTransform(save);
            g.setColor(new Color(255, 255, 255, 225)); g.fillRect(0, getHeight() - 24, getWidth(), 24);
            g.setColor(Color.GRAY); g.setFont(HEAD);
            g.drawString("Molette : zoom   glisser : déplacer   double clic : ouvrir l'appel ou poser un point d'arrêt   clic droit : menu", 10, getHeight() - 8);
        }
    }
}
