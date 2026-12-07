package fr.diolum.ti86;

import javax.swing.*;
import javax.swing.table.AbstractTableModel;
import java.awt.*;

/** Registres (modifiables), drapeaux, ports, pile et appels en cours. */
public final class RegsPanel extends JPanel {
    final TI86 m; final Labels labels; final MainFrame f;
    static final String[] NAMES = {"AF", "BC", "DE", "HL", "IX", "IY", "SP", "PC", "AF'", "BC'", "DE'", "HL'", "I", "R", "IM"};
    final Model model = new Model();
    final JTable regs = new JTable(model);
    final JCheckBox[] flags = new JCheckBox[8];
    final JTextArea state = new JTextArea(12, 26);
    final DefaultListModel<String> callModel = new DefaultListModel<>();
    final JList<String> calls = new JList<>(callModel);
    /** Les appels affiches dans la liste, dans le meme ordre (pour le double clic). */
    java.util.List<int[]> shownCalls = new java.util.ArrayList<>();

    RegsPanel(TI86 m, Labels labels, MainFrame f) {
        super(new BorderLayout());
        this.m = m; this.labels = labels; this.f = f;
        Font mono = new Font(Font.MONOSPACED, Font.PLAIN, 12);
        regs.setFont(mono); regs.setRowHeight(18);
        JPanel fl = new JPanel(new GridLayout(1, 8));
        String[] fn = {"S", "Z", "5", "H", "3", "P/V", "N", "C"};
        for (int i = 0; i < 8; i++) {
            final int bit = 7 - i;
            flags[i] = new JCheckBox(fn[i]); flags[i].setFont(mono.deriveFont(11f));
            flags[i].addActionListener(e -> { m.cpu.F ^= 1 << bit; f.refreshAll(); });
            fl.add(flags[i]);
        }
        JPanel top = new JPanel(new BorderLayout());
        JScrollPane rs = new JScrollPane(regs); rs.setPreferredSize(new Dimension(260, 18 * 16 + 24));
        top.add(rs, BorderLayout.CENTER); top.add(fl, BorderLayout.SOUTH);
        state.setFont(mono); state.setEditable(false);
        calls.setFont(mono);
        calls.addMouseListener(new java.awt.event.MouseAdapter() {
            @Override public void mouseClicked(java.awt.event.MouseEvent e) {
                int i = calls.getSelectedIndex();
                if (e.getClickCount() == 2 && i >= 0 && i < shownCalls.size()) {
                    int[] c = shownCalls.get(i);
                    f.graph.follow.setSelected(false); f.graph.show(-1, c[3]); f.tabs.setSelectedComponent(f.graph);
                }
            }
        });
        JPanel mid = new JPanel(new BorderLayout());
        mid.add(new JScrollPane(state), BorderLayout.CENTER);
        JSplitPane sp = new JSplitPane(JSplitPane.VERTICAL_SPLIT, top, new JSplitPane(JSplitPane.VERTICAL_SPLIT, mid, new JScrollPane(calls)));
        sp.setResizeWeight(0.4);
        add(sp, BorderLayout.CENTER);
        calls.setToolTipText("Appels en cours, le plus récent en haut ; double clic : graphe de la routine");
    }
    int get(int i) {
        Z80 c = m.cpu;
        switch (i) {
            case 0: return c.AF(); case 1: return c.BC(); case 2: return c.DE(); case 3: return c.HL();
            case 4: return c.IX; case 5: return c.IY; case 6: return c.SP; case 7: return c.PC;
            case 8: return (c.A_ << 8) | c.F_; case 9: return (c.B_ << 8) | c.C_; case 10: return (c.D_ << 8) | c.E_; case 11: return (c.H_ << 8) | c.L_;
            case 12: return c.I; case 13: return c.R; default: return c.IM;
        }
    }
    void set(int i, int v) {
        Z80 c = m.cpu; v &= 0xFFFF;
        switch (i) {
            case 0: c.AF(v); break; case 1: c.BC(v); break; case 2: c.DE(v); break; case 3: c.HL(v); break;
            case 4: c.IX = v; break; case 5: c.IY = v; break; case 6: c.SP = v; break; case 7: c.PC = v; break;
            case 8: c.A_ = v >> 8; c.F_ = v & 255; break; case 9: c.B_ = v >> 8; c.C_ = v & 255; break;
            case 10: c.D_ = v >> 8; c.E_ = v & 255; break; case 11: c.H_ = v >> 8; c.L_ = v & 255; break;
            case 12: c.I = v & 255; break; case 13: c.R = v & 255; break; default: c.IM = v & 3;
        }
    }
    void refresh() {
        model.fireTableRowsUpdated(0, NAMES.length - 1);
        for (int i = 0; i < 8; i++) flags[i].setSelected(((m.cpu.F >> (7 - i)) & 1) != 0);
        Z80 c = m.cpu;
        StringBuilder s = new StringBuilder();
        s.append(String.format("Cycles   %d (%.3f s)%n", c.cycles, c.cycles / (double) TI86.CLOCK));
        s.append(String.format("IFF1 %d  IFF2 %d  IM %d  %s%n", c.IFF1 ? 1 : 0, c.IFF2 ? 1 : 0, c.IM, c.halted ? "HALT" : ""));
        s.append(String.format("Port 0   %02X  écran en %04Xh%n", m.p0, m.lcdBase()));
        s.append(String.format("Port 1   %02X  groupes écrits, lu %02X%n", m.p1, m.keyLines()));
        s.append(String.format("Port 2   %02X  contraste %d%n", m.p2, m.contrast()));
        s.append(String.format("Port 3   %02X  ON %s, horloge %s, écran %s%n", m.p3, (m.p3 & 1) != 0 ? "oui" : "non", (m.p3 & 2) != 0 ? "oui" : "non", m.lcdOn() ? "allumé" : "éteint"));
        s.append(String.format("Port 4   %02X%n", m.p4));
        s.append(String.format("Port 5   %02X  4000h : %s%n", m.p5, page(m.p5)));
        s.append(String.format("Port 6   %02X  8000h : %s%n", m.p6, page(m.p6)));
        s.append(String.format("Port 7   %02X  rouge %d, blanc %d%n", m.p7, m.redLevel() ? 1 : 0, m.whiteLevel() ? 1 : 0));
        s.append("Pile :");
        for (int i = 0; i < 6; i++) s.append(String.format(" %04X", m.peek(c.SP + 2 * i) | (m.peek(c.SP + 2 * i + 1) << 8)));
        s.append('\n');
        String st = s.toString();
        if (!st.equals(state.getText())) state.setText(st);
        java.util.List<String> calls = new java.util.ArrayList<>();
        java.util.List<int[]> raw = new java.util.ArrayList<>();
        try {
            for (int i = m.calls.size() - 1; i >= 0 && calls.size() < 40; i--) {
                int[] k = m.calls.get(i);
                if (k == null) return;
                raw.add(k);
                String l = labels.comment(k[0]);
                calls.add(String.format("%s <- %04X%s%s", f.code.where(k[3], k[0]).trim(), k[1] & 0xFFFF, (k[1] & 0x10000) != 0 ? " (interruption)" : "", l != null ? "  " + l : ""));
            }
        } catch (RuntimeException e) { return; }      // liste modifiee pendant la lecture par l'emulation : on garde l'affichage precedent
        boolean same = calls.size() == callModel.size();
        for (int i = 0; same && i < calls.size(); i++) same = calls.get(i).equals(callModel.get(i));
        if (!same) { callModel.clear(); for (String line : calls) callModel.addElement(line); }
        shownCalls = raw;
    }
    static String page(int v) {
        switch (v >> 6) {
            case 1: return "RAM page " + (v & 7);
            case 2: return "aucune puce";
            case 3: return "ROM page " + String.format("%02X", v & 15) + ", écriture flash";
            default: return "ROM page " + String.format("%02X", v & 15);
        }
    }
    final class Model extends AbstractTableModel {
        public int getRowCount() { return NAMES.length; }
        public int getColumnCount() { return 2; }
        public String getColumnName(int c) { return c == 0 ? "Registre" : "Valeur"; }
        public Object getValueAt(int r, int c) { return c == 0 ? NAMES[r] : String.format(r >= 12 ? "%02X" : "%04X", get(r)); }
        public boolean isCellEditable(int r, int c) { return c == 1; }
        public void setValueAt(Object v, int r, int c) {
            try { set(r, Integer.parseInt(v.toString().trim().replace("h", ""), 16)); f.refreshAll(); } catch (NumberFormatException ignored) { }
        }
    }
}
