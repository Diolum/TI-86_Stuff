package fr.diolum.ti86;

import javax.swing.*;
import java.awt.*;
import java.awt.event.*;

/**
 * Contenu des puces, modifiable : U2 (ROM ou flash, 256 Ko), U3 (RAM, 128 Ko), ou l'espace vu par le processeur.
 * Fond bleu : octet lu recemment ; rouge : ecrit ; violet : les deux.
 */
public final class HexPanel extends JPanel {
    static final String[] REGIONS = {"ROM / flash U2 (256 Ko)", "RAM U3 (128 Ko)", "Espace du processeur (64 Ko)"};
    final TI86 m; final MainFrame f;
    final JComboBox<String> region = new JComboBox<>(REGIONS);
    final JTextField go = new JTextField(8);
    final JScrollBar bar = new JScrollBar(JScrollBar.VERTICAL);
    final Grid grid = new Grid();
    final JLabel info = new JLabel(" ");
    int top = 0, sel = -1, nib = 0;

    HexPanel(TI86 m, MainFrame f) {
        super(new BorderLayout());
        this.m = m; this.f = f;
        JPanel t = new JPanel(new FlowLayout(FlowLayout.LEFT, 4, 2));
        t.add(region); t.add(new JLabel("Adresse :")); t.add(go);
        JButton pc = new JButton("PC"), sp = new JButton("SP"), lcd = new JButton("Écran");
        t.add(pc); t.add(sp); t.add(lcd); t.add(info);
        add(t, BorderLayout.NORTH); add(grid, BorderLayout.CENTER); add(bar, BorderLayout.EAST);
        region.addActionListener(e -> { top = 0; sel = -1; updateBar(); grid.repaint(); });
        go.addActionListener(e -> { try { goTo(Integer.parseInt(go.getText().trim().replace("h", ""), 16)); } catch (NumberFormatException ignored) { } });
        pc.addActionListener(e -> { region.setSelectedIndex(2); goTo(m.cpu.PC); });
        sp.addActionListener(e -> { region.setSelectedIndex(2); goTo(m.cpu.SP); });
        lcd.addActionListener(e -> { region.setSelectedIndex(2); goTo(m.lcdBase()); });
        bar.addAdjustmentListener(e -> { top = bar.getValue() * 16; grid.repaint(); });
        updateBar();
    }
    int len() { return region.getSelectedIndex() == 0 ? TI86.ROM_SIZE : region.getSelectedIndex() == 1 ? TI86.RAM_SIZE : 0x10000; }
    int physOf(int a) {
        switch (region.getSelectedIndex()) {
            case 0: return a;
            case 1: return TI86.PHYS_RAM + a;
            default: return m.phys(a);
        }
    }
    void goTo(int a) { a = Math.max(0, Math.min(len() - 1, a)); sel = a; nib = 0; top = (a & ~15) - 16 * 4; if (top < 0) top = 0; updateBar(); grid.repaint(); grid.requestFocusInWindow(); }
    void updateBar() {
        int rows = len() / 16, vis = Math.max(1, grid.getHeight() / 17);
        bar.setValues(top / 16, vis, 0, rows); bar.setBlockIncrement(vis);
    }
    void refresh() { grid.repaint(); }

    final class Grid extends JComponent {
        final Font mono = new Font(Font.MONOSPACED, Font.PLAIN, 13);
        int lh = 17, cw = 8;
        Grid() {
            setFocusable(true);
            addMouseWheelListener(e -> { top = Math.max(0, Math.min(len() - 16, top + e.getWheelRotation() * 48)); top &= ~15; updateBar(); repaint(); });
            addComponentListener(new ComponentAdapter() { @Override public void componentResized(ComponentEvent e) { updateBar(); } });
            addMouseListener(new MouseAdapter() {
                @Override public void mousePressed(MouseEvent e) {
                    requestFocusInWindow();
                    int row = e.getY() / lh, col = (e.getX() - 10 * cw) / (3 * cw);
                    if (col < 0 || col > 15) return;
                    int a = top + row * 16 + col;
                    if (a >= len()) return;
                    sel = a; nib = 0;
                    if (SwingUtilities.isRightMouseButton(e)) menu(a, e);
                    repaint();
                }
            });
            addKeyListener(new KeyAdapter() {
                @Override public void keyPressed(KeyEvent e) {
                    if (sel < 0) return;
                    int c = e.getKeyCode();
                    if (c == KeyEvent.VK_RIGHT) move(1); else if (c == KeyEvent.VK_LEFT) move(-1);
                    else if (c == KeyEvent.VK_DOWN) move(16); else if (c == KeyEvent.VK_UP) move(-16);
                    else {
                        int d = Character.digit(e.getKeyChar(), 16);
                        if (d < 0) return;
                        int k = physOf(sel); if (k < 0) return;
                        int v = m.peekPhys(k);
                        v = nib == 0 ? (d << 4) | (v & 15) : (v & 0xF0) | d;
                        m.pokePhys(k, v); m.stampW[k] = m.frame;
                        if (nib == 0) nib = 1; else { nib = 0; move(1); }
                    }
                    repaint();
                }
            });
        }
        void move(int d) {
            sel = Math.max(0, Math.min(len() - 1, sel + d)); nib = 0;
            int vis = getHeight() / lh;
            if (sel < top) top = sel & ~15;
            if (sel >= top + vis * 16) top = (sel & ~15) - (vis - 1) * 16;
            updateBar();
        }
        void menu(int a, MouseEvent e) {
            int k = physOf(a); if (k < 0) return;
            JPopupMenu p = new JPopupMenu();
            JMenuItem r = new JMenuItem(((m.watch[k] & 1) != 0 ? "Ne plus arrêter" : "Arrêter") + " à la lecture de cet octet");
            r.addActionListener(x -> m.watch[k] ^= 1);
            JMenuItem w = new JMenuItem(((m.watch[k] & 2) != 0 ? "Ne plus arrêter" : "Arrêter") + " à l'écriture de cet octet");
            w.addActionListener(x -> m.watch[k] ^= 2);
            JMenuItem c = new JMenuItem("Voir le code à cette adresse");
            c.addActionListener(x -> f.showCodeAtPhys(k));
            p.add(r); p.add(w); p.add(c);
            p.show(this, e.getX(), e.getY());
        }
        @Override protected void paintComponent(Graphics g0) {
            Graphics2D g = (Graphics2D) g0;
            g.setFont(mono); FontMetrics fm = g.getFontMetrics(); lh = fm.getHeight() + 1; cw = fm.charWidth('0');
            g.setColor(Color.WHITE); g.fillRect(0, 0, getWidth(), getHeight());
            int rows = getHeight() / lh + 1, pcK = m.phys(m.cpu.PC), fr = m.frame;
            for (int r = 0; r < rows; r++) {
                int a = top + r * 16; if (a >= len()) break;
                int y = r * lh;
                g.setColor(Color.GRAY); g.drawString(String.format("%05X", a), 4, y + lh - 4);
                StringBuilder asc = new StringBuilder();
                for (int i = 0; i < 16; i++) {
                    int k = physOf(a + i);
                    int v = m.peekPhys(k);
                    int x = 10 * cw + i * 3 * cw;
                    if (k >= 0) {
                        int ar = fr - m.stampR[k], aw = fr - m.stampW[k];
                        boolean rr = m.stampR[k] != 0 && ar < 30, ww = m.stampW[k] != 0 && aw < 30;
                        if (rr || ww) {
                            int alpha = 60 + 4 * (30 - Math.min(rr ? ar : 30, ww ? aw : 30));
                            g.setColor(rr && ww ? new Color(170, 60, 200, Math.min(200, alpha)) : ww ? new Color(230, 40, 40, Math.min(200, alpha)) : new Color(40, 110, 230, Math.min(200, alpha)));
                            g.fillRect(x - 2, y + 1, 2 * cw + 4, lh - 1);
                        }
                        if (k == pcK) { g.setColor(new Color(255, 200, 0)); g.drawRect(x - 2, y + 1, 2 * cw + 3, lh - 2); }
                        if (m.watch[k] != 0) { g.setColor(new Color(0, 150, 0)); g.drawLine(x - 2, y + lh - 1, x + 2 * cw + 2, y + lh - 1); }
                    }
                    if (a + i == sel) { g.setColor(new Color(0, 0, 0, 40)); g.fillRect(x - 2, y + 1, 2 * cw + 4, lh - 1); }
                    g.setColor(k < 0 ? Color.LIGHT_GRAY : Color.BLACK);
                    g.drawString(String.format("%02X", v), x, y + lh - 4);
                    asc.append(v >= 32 && v < 127 ? (char) v : '.');
                }
                g.setColor(new Color(90, 90, 90));
                g.drawString(asc.toString(), 10 * cw + 49 * cw, y + lh - 4);
            }
            if (sel >= 0) {
                int k = physOf(sel);
                info.setText(String.format("%05Xh : %s, valeur %02Xh", sel, TI86.physName(k), m.peekPhys(k)));
            }
        }
    }
}
