package fr.diolum.ti86;

import javax.swing.*;
import java.awt.*;
import java.awt.event.*;
import java.util.ArrayList;
import java.util.List;
import java.util.function.IntUnaryOperator;

/** Listing desassemble, avec le point d'execution, les points d'arret et les noms connus. */
public final class CodePanel extends JPanel {
    final TI86 m; final Labels labels; final MainFrame f;
    final View view = new View();
    final JTextField go = new JTextField(9);
    final JCheckBox follow = new JCheckBox("Suivre PC", true);
    int start = 0, port5 = -1;          // port 5 choisi pour lire 4000h a 7FFFh (-1 : valeur courante)
    final List<Integer> history = new ArrayList<>();

    CodePanel(TI86 m, Labels labels, MainFrame f) {
        super(new BorderLayout());
        this.m = m; this.labels = labels; this.f = f;
        JPanel top = new JPanel(new FlowLayout(FlowLayout.LEFT, 4, 2));
        top.add(new JLabel("Aller à (pp:aaaa ou aaaa) :")); top.add(go); top.add(follow);
        JButton back = new JButton("Retour"); top.add(back);
        JButton graph = new JButton("Graphe ici"); top.add(graph);
        add(top, BorderLayout.NORTH);
        JScrollPane sp = new JScrollPane(view); sp.getVerticalScrollBar().setUnitIncrement(16);
        add(sp, BorderLayout.CENTER);
        go.addActionListener(e -> { int[] a = parse(go.getText()); if (a != null) { follow.setSelected(false); show(a[0], a[1]); } });
        back.addActionListener(e -> { if (history.size() >= 2) { history.remove(history.size() - 1); int k = history.remove(history.size() - 1); follow.setSelected(false); show(k >> 16 == 0xFFFF ? -1 : k >> 16, k & 0xFFFF); } });
        graph.addActionListener(e -> f.graph.show(port5, start));
    }

    /** "0A:6957" ou "6957" ; rend {port5, adresse}. */
    static int[] parse(String s) {
        try {
            s = s.trim().toUpperCase().replace("H", "");
            if (s.contains(":")) { String[] p = s.split(":"); return new int[]{Integer.parseInt(p[0], 16), Integer.parseInt(p[1], 16)}; }
            return new int[]{-1, Integer.parseInt(s, 16)};
        } catch (RuntimeException e) { return null; }
    }
    void show(int p5, int addr) {
        port5 = p5; start = addr & 0xFFFF;
        history.add(((p5 < 0 ? 0xFFFF : p5) << 16) | start);
        if (history.size() > 64) history.remove(0);
        view.scrollRectToVisible(new Rectangle(0, 0, 1, 1));
        view.repaint();
    }
    /** Au rafraichissement : recadre sur PC quand il sort de la zone affichee. */
    void refresh() {
        if (follow.isSelected()) {
            int pc = m.cpu.PC;
            if (port5 != -1 || pc < start || pc > start + view.spanBytes - 4) {
                int s = pc;
                int[] c = m.topCall;
                if (c != null && c[3] <= pc && pc - c[3] < 0x180) s = c[3];
                port5 = -1; start = s;
            }
        }
        view.repaint();
    }

    final class View extends JComponent {
        final Font mono = new Font(Font.MONOSPACED, Font.PLAIN, 13);
        int lineH = 17, spanBytes = 64;
        final List<Disasm.Insn> lines = new ArrayList<>();
        View() {
            setPreferredSize(new Dimension(900, 120 * 17));
            addMouseListener(new MouseAdapter() {
                @Override public void mousePressed(MouseEvent e) {
                    int i = e.getY() / lineH;
                    if (i < 0 || i >= lines.size()) return;
                    Disasm.Insn in = lines.get(i);
                    int k = m.physWith(in.addr, port5);
                    if (SwingUtilities.isRightMouseButton(e)) { menu(in, k, e); return; }
                    if (e.getX() < 18 && k >= 0) { m.breakpoint[k] = !m.breakpoint[k]; repaint(); return; }
                    if (e.getClickCount() == 2) {
                        if (in.relayPage >= 0) { follow.setSelected(false); CodePanel.this.show(in.relayPage, in.relayAddr); }
                        else if (in.target >= 0) { follow.setSelected(false); CodePanel.this.show(port5, in.target); }
                    }
                }
            });
        }
        void menu(Disasm.Insn in, int k, MouseEvent e) {
            JPopupMenu p = new JPopupMenu();
            JMenuItem bp = new JMenuItem(k >= 0 && m.breakpoint[k] ? "Retirer le point d'arrêt" : "Point d'arrêt ici");
            bp.addActionListener(a -> { if (k >= 0) m.breakpoint[k] = !m.breakpoint[k]; repaint(); });
            JMenuItem run = new JMenuItem("Exécuter jusqu'ici");
            run.addActionListener(a -> f.runTo(k));
            JMenuItem gr = new JMenuItem("Graphe depuis cette instruction");
            gr.addActionListener(a -> f.graph.show(port5, in.addr));
            JMenuItem note = new JMenuItem("Ajouter ou changer une note...");
            note.addActionListener(a -> f.editNote(k));
            JMenuItem pc = new JMenuItem("Placer PC ici");
            pc.addActionListener(a -> { m.cpu.PC = in.addr; f.refreshAll(); });
            p.add(bp); p.add(run); p.add(gr); p.add(note); p.add(pc);
            if (in.target >= 0 || in.relayPage >= 0) {
                JMenuItem t = new JMenuItem("Aller à la destination");
                t.addActionListener(a -> { follow.setSelected(false); if (in.relayPage >= 0) CodePanel.this.show(in.relayPage, in.relayAddr); else CodePanel.this.show(port5, in.target); });
                p.add(t);
            }
            p.show(this, e.getX(), e.getY());
        }
        @Override protected void paintComponent(Graphics g0) {
            Graphics2D g = (Graphics2D) g0;
            g.setFont(mono);
            FontMetrics fm = g.getFontMetrics(); lineH = fm.getHeight() + 2;
            Rectangle clip = g.getClipBounds();
            g.setColor(Color.WHITE); g.fillRect(clip.x, clip.y, clip.width, clip.height);
            IntUnaryOperator mem = m.view(port5);
            lines.clear();
            int a = start, n = Math.max(40, getParent().getHeight() / lineH + 2);
            int pcPhys = m.phys(m.cpu.PC);
            for (int i = 0; i < n; i++) { Disasm.Insn in = Disasm.decode(mem, a); lines.add(in); a = (a + in.len) & 0xFFFF; }
            spanBytes = (a - start) & 0xFFFF;
            int y = 0;
            for (Disasm.Insn in : lines) {
                int k = m.physWith(in.addr, port5);
                String lab = k >= 0 ? labels.comment(k) : null;
                if (lab != null && (lab.length() > 0)) {
                    // un nom connu precede l'instruction
                }
                if (k == pcPhys && k >= 0) { g.setColor(new Color(255, 240, 150)); g.fillRect(0, y, getWidth(), lineH); }
                if (k >= 0 && m.breakpoint[k]) { g.setColor(new Color(220, 30, 30)); g.fillOval(4, y + 3, lineH - 6, lineH - 6); }
                g.setColor(new Color(90, 90, 90));
                g.drawString(where(in.addr, k), 20, y + lineH - 5);
                g.setColor(new Color(150, 150, 150));
                g.drawString(in.bytes(mem), 120, y + lineH - 5);
                g.setColor(in.kind == Disasm.CALL || in.kind == Disasm.CCALL ? new Color(0, 90, 170) :
                           in.kind == Disasm.RET || in.kind == Disasm.CRET ? new Color(160, 0, 120) :
                           in.kind == Disasm.JUMP || in.kind == Disasm.CJUMP || in.kind == Disasm.JPIND ? new Color(0, 120, 0) : Color.BLACK);
                g.drawString(in.text, 240, y + lineH - 5);
                String c = comment(in, k);
                if (c != null) { g.setColor(new Color(120, 70, 0)); g.drawString("; " + c, 520, y + lineH - 5); }
                y += lineH;
            }
            setPreferredSize(new Dimension(Math.max(900, getWidth()), y + 4));
        }
    }
    String where(int a, int k) {
        if (a < 0x4000) return String.format("   %04X", a);
        if (k < 0) return String.format("--:%04X", a);
        if (k < TI86.PHYS_RAM) return String.format("%02X:%04X", k >> 14, a);
        return String.format("R%d:%04X", (k - TI86.PHYS_RAM) >> 14, a);
    }
    String comment(Disasm.Insn in, int k) {
        String c = k >= 0 ? labels.comment(k) : null;
        int mo = Disasm.memOperand(in.text);
        if (mo >= 0) { String n = labels.mem.get(mo); if (n != null) c = c == null ? n : c + " | " + n; }
        if (in.kind == Disasm.CALL || in.kind == Disasm.CCALL || in.kind == Disasm.JUMP) {
            int tk = in.relayPage >= 0 ? ((in.relayPage & 0x0F) << 14 | (in.relayAddr & 0x3FFF)) : m.physWith(in.target, port5);
            if (in.relayPage >= 0 && in.relayAddr < 0x4000) tk = in.relayAddr;
            String t = tk >= 0 ? labels.comment(tk) : null;
            if (t != null && c == null) c = "-> " + t;
        }
        return c;
    }
}
