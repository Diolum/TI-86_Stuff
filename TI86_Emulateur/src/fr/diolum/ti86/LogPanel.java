package fr.diolum.ti86;

import javax.swing.*;
import javax.swing.table.AbstractTableModel;
import java.awt.*;
import java.io.*;
import java.nio.charset.StandardCharsets;

/** Les valeurs lues et ecrites par le processeur, les ports et les interruptions. */
public final class LogPanel extends JPanel {
    final TI86 m; final Labels labels;
    final JCheckBox[] kinds = new JCheckBox[7];
    final JCheckBox freeze = new JCheckBox("Figer");
    final JTextField lo = new JTextField("0000", 5), hi = new JTextField("FFFF", 5);
    final JLabel count = new JLabel();
    AccessLog.Entry[] rows = new AccessLog.Entry[0];
    final Model model = new Model();
    final JTable table = new JTable(model);

    LogPanel(TI86 m, Labels labels) {
        super(new BorderLayout());
        this.m = m; this.labels = labels;
        JPanel t = new JPanel(new FlowLayout(FlowLayout.LEFT, 4, 2));
        for (int i = 0; i < 7; i++) {
            final int k = i;
            kinds[i] = new JCheckBox(AccessLog.NAMES[i], m.log.on[i]);
            kinds[i].addActionListener(e -> m.log.on[k] = kinds[k].isSelected());
            t.add(kinds[i]);
        }
        JPanel t2 = new JPanel(new FlowLayout(FlowLayout.LEFT, 4, 2));
        t2.add(new JLabel("Adresses de")); t2.add(lo); t2.add(new JLabel("à")); t2.add(hi);
        t2.add(freeze);
        JButton clear = new JButton("Effacer"), save = new JButton("Enregistrer en CSV...");
        t2.add(clear); t2.add(save); t2.add(count);
        JPanel n = new JPanel(new GridLayout(2, 1)); n.add(t); n.add(t2);
        add(n, BorderLayout.NORTH);
        table.setFont(new Font(Font.MONOSPACED, Font.PLAIN, 12));
        table.setAutoResizeMode(JTable.AUTO_RESIZE_LAST_COLUMN);
        int[] w = {110, 80, 120, 70, 190, 60};
        for (int i = 0; i < w.length; i++) table.getColumnModel().getColumn(i).setPreferredWidth(w[i]);
        add(new JScrollPane(table), BorderLayout.CENTER);
        clear.addActionListener(e -> { m.log.clear(); refresh(); });
        save.addActionListener(e -> saveCsv());
    }
    void refresh() {
        if (freeze.isSelected()) return;
        int mask = 0; for (int i = 0; i < 7; i++) if (kinds[i].isSelected()) mask |= 1 << i;
        int a = 0, b = 0xFFFF;
        try { a = Integer.parseInt(lo.getText().trim(), 16); b = Integer.parseInt(hi.getText().trim(), 16); } catch (NumberFormatException ignored) { }
        rows = m.log.last(3000, mask, a, b);
        count.setText(String.format("  %d accès notés depuis le départ", m.log.total()));
        model.fireTableDataChanged();
        int last = table.getRowCount() - 1;
        if (last >= 0) table.scrollRectToVisible(table.getCellRect(last, 0, true));
    }
    String pcName(int k) {
        if (k < 0x4000) return String.format("%04X", k);
        if (k < TI86.PHYS_RAM) return String.format("%02X:%04X", k >> 14, 0x4000 | (k & 0x3FFF));
        return String.format("R%d:%04X", (k - TI86.PHYS_RAM) >> 14, k & 0x3FFF);
    }
    String detail(AccessLog.Entry e) {
        if (e.kind == AccessLog.IN || e.kind == AccessLog.OUT) return "port " + e.addr;
        if (e.kind == AccessLog.IRQ) return "vers " + String.format("%04X", e.addr);
        String n = labels.mem.get(e.addr);
        return TI86.physName(e.phys) + (n != null ? "  " + n : "");
    }
    void saveCsv() {
        JFileChooser fc = new JFileChooser(); fc.setSelectedFile(new File("acces_ti86.csv"));
        if (fc.showSaveDialog(this) != JFileChooser.APPROVE_OPTION) return;
        try (Writer w = new OutputStreamWriter(new FileOutputStream(fc.getSelectedFile()), StandardCharsets.UTF_8)) {
            w.write("cycle;instruction;type;adresse;puce;valeur\n");
            for (AccessLog.Entry e : rows)
                w.write(String.format("%d;%s;%s;%04X;%s;%02X%n", e.cycle, pcName(e.pc), AccessLog.NAMES[e.kind], e.addr, detail(e), e.value));
        } catch (IOException ex) { JOptionPane.showMessageDialog(this, ex.getMessage()); }
    }
    final class Model extends AbstractTableModel {
        final String[] cols = {"Cycle", "Instruction", "Type", "Adresse", "Puce", "Valeur"};
        public int getRowCount() { return rows.length; }
        public int getColumnCount() { return cols.length; }
        public String getColumnName(int c) { return cols[c]; }
        public Object getValueAt(int r, int c) {
            AccessLog.Entry e = rows[r];
            switch (c) {
                case 0: return e.cycle;
                case 1: return pcName(e.pc);
                case 2: return AccessLog.NAMES[e.kind];
                case 3: return e.kind == AccessLog.IN || e.kind == AccessLog.OUT ? String.format("port %d", e.addr) : String.format("%04Xh", e.addr);
                case 4: return detail(e);
                default: return String.format("%02Xh  %s", e.value, bits(e.value));
            }
        }
    }
    static String bits(int v) { StringBuilder b = new StringBuilder(); for (int i = 7; i >= 0; i--) b.append((v >> i) & 1); return b.toString(); }
}
