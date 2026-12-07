package fr.diolum.ti86;

import javax.swing.*;
import java.awt.*;

/**
 * Les broches du schema, en direct : bus du T6A43, selection des puces, clavier, ecran, link.
 * Chaque voyant montre l'activite de sa broche depuis l'image precedente : eteint si la broche est restee au repos,
 * allume si elle est restee active, a demi allume si elle a change, plus ou moins fort selon le temps passe a l'etat actif.
 */
public final class HardwarePanel extends JPanel {
    final TI86 m;
    final Board board = new Board();
    final JCheckBox lowBat = new JCheckBox("Piles faibles (BAT_THR)");
    final JCheckBox red = new JCheckBox("Fil rouge tiré par l'extérieur"), white = new JCheckBox("Fil blanc tiré par l'extérieur");
    final JComboBox<String> chip = new JComboBox<>(new String[]{"U2 : flash AT29C020 (prototype)", "U2 : ROM masquée (lecture seule)"});
    /** Activite relevee pour l'image en cours d'affichage. */
    TI86.Activity a = new TI86.Activity();

    HardwarePanel(TI86 m) {
        super(new BorderLayout());
        this.m = m;
        JPanel t = new JPanel(new FlowLayout(FlowLayout.LEFT, 6, 2));
        t.add(chip); t.add(lowBat); t.add(red); t.add(white);
        t.setMinimumSize(new Dimension(100, 30));
        add(t, BorderLayout.NORTH);
        add(board, BorderLayout.CENTER);
        setMinimumSize(new Dimension(200, 100));
        chip.addActionListener(e -> m.flashChip = chip.getSelectedIndex() == 0);
        lowBat.addActionListener(e -> m.lowBattery = lowBat.isSelected());
        red.addActionListener(e -> m.linkExtRed = red.isSelected());
        white.addActionListener(e -> m.linkExtWhite = white.isSelected());
    }
    void refresh() {
        int want = m.flashChip ? 0 : 1;
        if (chip.getSelectedIndex() != want) chip.setSelectedIndex(want);
        TI86.Activity c = m.act.copy(); m.act.reset();
        if (c.mem > 0 || c.outs > 0 || c.ins > 0) a = c;          // emulation a l'arret : on garde la derniere image
        board.repaint();
    }

    final class Board extends JComponent {
        final Font f = new Font(Font.SANS_SERIF, Font.PLAIN, 12), fb = new Font(Font.SANS_SERIF, Font.BOLD, 13),
                   mono = new Font(Font.MONOSPACED, Font.PLAIN, 12), small = new Font(Font.SANS_SERIF, Font.PLAIN, 10);
        final Color off = new Color(222, 222, 222);
        Board() { setPreferredSize(new Dimension(1040, 760)); setMinimumSize(new Dimension(200, 150)); }

        /** Voyant : niveau 0 eteint, 1 allume, entre les deux a demi. */
        void led(Graphics2D g, int x, int y, double level, Color c) {
            Color col = level <= 0 ? off : mix(off, c, 0.25 + 0.75 * Math.min(1, level));
            g.setColor(col); g.fillOval(x, y, 11, 11);
            g.setColor(level > 0 && level < 1 ? c.darker() : Color.GRAY); g.drawOval(x, y, 11, 11);
        }
        Color mix(Color a, Color b, double t) {
            return new Color((int) (a.getRed() + (b.getRed() - a.getRed()) * t), (int) (a.getGreen() + (b.getGreen() - a.getGreen()) * t), (int) (a.getBlue() + (b.getBlue() - a.getBlue()) * t));
        }
        /** Niveau d'un bit d'apres ce qui a ete vu : toujours 1, toujours 0, ou les deux. */
        double bit(int or, int and, int i) {
            boolean one = ((or >> i) & 1) != 0, zero = ((and >> i) & 1) == 0;
            return one && zero ? 0.5 : one ? 1 : 0;
        }
        /** Meme chose pour une broche active a 0 (groupes du clavier, lignes lues). */
        double low(int or, int and, int i) { return 1 - bit(or, and, i); }
        double ratio(long n, long total) { return total <= 0 || n <= 0 ? 0 : n >= total ? 1 : Math.max(0.15, n / (double) total); }

        void box(Graphics2D g, int x, int y, int w, int h, String title) {
            g.setColor(new Color(250, 250, 252)); g.fillRoundRect(x, y, w, h, 10, 10);
            g.setColor(new Color(90, 90, 110)); g.drawRoundRect(x, y, w, h, 10, 10);
            g.setFont(fb); g.drawString(title, x + 10, y + 18); g.setFont(f);
        }
        void bus(Graphics2D g, int x, int y, String name, int or, int and, int bits, Color c) {
            g.setColor(Color.DARK_GRAY); g.setFont(f); g.drawString(name, x, y + 10);
            for (int i = bits - 1, j = 0; i >= 0; i--, j++) led(g, x + 90 + j * 15, y, bit(or, and, i), c);
        }
        void sig(Graphics2D g, int x, int y, String name, double level, String note) {
            led(g, x, y, level, new Color(230, 60, 40));
            g.setColor(Color.BLACK); g.setFont(f); g.drawString(name + (note != null ? "  " + note : ""), x + 18, y + 10);
        }
        @Override protected void paintComponent(Graphics g0) {
            Graphics2D g = (Graphics2D) g0.create();
            g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
            g.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON);
            g.setColor(Color.WHITE); g.fillRect(0, 0, getWidth(), getHeight());
            double sc = Math.min(1.0, Math.min(getWidth() / 1040.0, getHeight() / 760.0));
            g.scale(sc, sc);
            TI86.Activity t = a;
            // U1
            box(g, 10, 10, 560, 740, "U1  T6A43 : processeur Z80, pagination, horloge, clavier, écran, link");
            int y = 40;
            g.setFont(fb); g.setColor(Color.DARK_GRAY); g.drawString("Bus vers la ROM et la RAM", 24, y + 8);
            g.setFont(small); g.drawString("allumé : resté à 1   à demi : a changé   éteint : resté à 0", 300, y + 8); y += 18;
            bus(g, 24, y, "A17-A0", t.orA, t.andA, 18, new Color(40, 110, 230)); y += 20;
            bus(g, 24, y, "D7-D0", t.orD, t.andD, 8, new Color(40, 160, 60)); y += 20;
            bus(g, 24, y, "Adresse Z80", t.orZ, t.andZ, 16, new Color(120, 120, 200)); y += 24;
            sig(g, 24, y, "ROM_CE_CPU (58)", ratio(t.romSel, t.mem), "sélectionne U2"); y += 18;
            sig(g, 24, y, "ROM_OE (48)", ratio(t.romOe, t.mem), "lecture de U2"); y += 18;
            sig(g, 24, y, "RAM_CE1 (59)", ratio(t.ramSel, t.mem), "sélectionne U3"); y += 18;
            sig(g, 24, y, "WE (62)", ratio(t.we, t.mem), "écriture"); y += 18;
            g.setColor(Color.DARK_GRAY); g.setFont(f);
            g.drawString(String.format(java.util.Locale.FRANCE, "Image précédente : %,d accès mémoire, %,d entrées, %,d sorties, %,d interruptions",
                t.mem, t.ins, t.outs, t.irqs), 24, y + 10); y += 16;
            int kind = m.busKind, k = m.busPhys;
            g.drawString(String.format("Dernier accès : %s de %s, valeur %02Xh", AccessLog.NAMES[kind],
                kind == AccessLog.IN || kind == AccessLog.OUT ? "port " + (m.busAddr & 7) : TI86.physName(k), m.busData & 255), 24, y + 10); y += 26;

            g.setFont(fb); g.drawString("Clavier : groupes écrits (port 1) et lignes lues", 24, y + 8); y += 18;
            String[] grp = {"KEY_L9 (24)", "KEY_C1 (25)", "KEY_C2 (26)", "KEY_C3 (27)", "KEY_C4 (28)", "KEY_C5 (29)", "KEY_C6 (30)"};
            int orP1 = t.outs > 0 ? t.orP1 : m.p1, andP1 = t.outs > 0 ? t.andP1 : m.p1;
            for (int i = 0; i < 7; i++) sig(g, 24 + (i % 4) * 135, y + (i / 4) * 18, grp[i], low(orP1, andP1, i), null);
            sig(g, 24 + 3 * 135, y + 18, "BAT_THR (31)", low(orP1, andP1, 7), null);
            y += 42;
            int orL = t.ins > 0 ? t.orL : m.keyLines(), andL = t.ins > 0 ? t.andL : m.keyLines();
            for (int i = 0; i < 8; i++) sig(g, 24 + (i % 4) * 135, y + (i / 4) * 18, "KEY_L" + (i + 1) + " (" + (16 + i) + ")", low(orL, andL, i), null);
            y += 40;
            sig(g, 24, y, "ON (15)", m.onKey ? 1 : 0, "touche appuyée"); y += 28;

            g.setFont(fb); g.setColor(Color.DARK_GRAY); g.drawString("Interruptions (port 3)", 24, y + 8); y += 18;
            sig(g, 24, y, "ON autorisée", (m.p3 & 1) != 0 ? 1 : 0, null); sig(g, 200, y, "ON en attente", m.onPending ? 1 : 0, null); y += 18;
            sig(g, 24, y, "horloge autorisée", (m.p3 & 2) != 0 ? 1 : 0, null); sig(g, 200, y, "horloge en attente", m.timerPending ? 1 : 0, null);
            sig(g, 380, y, "INT vers le Z80", t.irqs > 0 ? 0.5 : m.cpu.irq ? 1 : 0, null); y += 18;
            g.setColor(Color.BLACK); g.setFont(f);
            g.drawString(String.format("Horloge OSC1/OSC2 (R12, C13) : %d Hz ; interruption d'horloge tous les %d cycles", TI86.CLOCK, m.timerPeriod), 24, y + 10); y += 28;

            g.setFont(fb); g.setColor(Color.DARK_GRAY); g.drawString("Écran (ports 0, 2, 3)", 24, y + 8); y += 18;
            for (int i = 0; i < 5; i++) sig(g, 24 + i * 105, y, "CONTRAST" + (i + 1), ((m.p2 >> i) & 1) != 0 ? 1 : 0, null);
            y += 20;
            g.setColor(Color.BLACK); g.setFont(f);
            g.drawString(String.format("Mémoire d'écran %04Xh à %04Xh, écran %s ; DI1-DI4, SCP, LP, DIO1, FR produits par le T6A43", m.lcdBase(), m.lcdBase() + 1023, m.lcdOn() ? "allumé" : "éteint"), 24, y + 10);
            y += 28;
            g.setFont(fb); g.setColor(Color.DARK_GRAY); g.drawString("Port link (port 7)", 24, y + 8); y += 18;
            int orP7 = t.outs > 0 ? t.orP7 | m.p7 : m.p7, andP7 = t.outs > 0 ? t.andP7 & m.p7 : m.p7;
            double redOut = Math.max(bit(orP7, andP7, 2), bit(orP7, andP7, 4)), whiteOut = Math.max(bit(orP7, andP7, 3), bit(orP7, andP7, 5));
            sig(g, 24, y, "COM1_OUT (56) tire le rouge", redOut, null); sig(g, 280, y, "COM1_IN (54) rouge au repos", m.redLevel() ? 1 : 0, null); y += 18;
            sig(g, 24, y, "COM2_OUT (57) tire le blanc", whiteOut, null); sig(g, 280, y, "COM2_IN (55) blanc au repos", m.whiteLevel() ? 1 : 0, null); y += 18;

            // U2
            box(g, 590, 10, 430, 170, "U2  ROM de 256 Ko");
            g.setColor(Color.BLACK); g.setFont(f);
            g.drawString(m.flashChip ? "Flash AT29C020, secteurs de 256 octets" : "ROM masquée, écriture sans effet", 604, 52);
            g.drawString("Fenêtre d'écriture : port 5 ou 6 à C0h + page", 604, 70);
            g.drawString(String.format("Protection logicielle : %s", m.flashProtected ? "active" : "inactive"), 604, 88);
            g.drawString(String.format("Mode : %s", m.flashMode == 1 ? "identifiant (1Fh, DAh)" : "lecture"), 604, 106);
            g.drawString(String.format("Secteurs écrits : %d, dernier : %s", m.flashSectorsWritten, m.lastFlashSector < 0 ? "-" : String.format("%05Xh", m.lastFlashSector << 8)), 604, 124);
            g.drawString(String.format("ROM chargée : %s", m.romName), 604, 142);
            g.drawString(String.format("CRC32 : %08X", m.romCrc), 604, 160);
            // U3
            box(g, 590, 195, 430, 90, "U3  RAM TC551001 de 128 Ko");
            g.setColor(Color.BLACK); g.setFont(f);
            g.drawString("Page 0 fixe en C000h ; pages 0 à 7 par les ports 5 et 6 (40h + n)", 604, 237);
            g.drawString("Gardée par la pile bouton BATT2 (masse RAM_GND, diodes D1)", 604, 255);
            g.drawString("Valeur 80h sur le port 5 ou 6 : aucune puce choisie", 604, 273);
            // matrice
            box(g, 590, 300, 430, 300, "Matrice du clavier");
            String[][] names = {
                {"BAS", "GAUCHE", "DROITE", "HAUT", "", "", "", ""},
                {"ENTER", "+", "-", "x", "/", "^", "CLEAR", ""},
                {"(-)", "3", "6", "9", ")", "TAN", "CUSTOM", ""},
                {".", "2", "5", "8", "(", "COS", "PRGM", "DEL"},
                {"0", "1", "4", "7", "EE", "SIN", "TABLE", "x-VAR"},
                {"", "STO", ",", "x2", "LN", "LOG", "GRAPH", "ALPHA"},
                {"F5", "F4", "F3", "F2", "F1", "2nd", "EXIT", "MORE"}};
            g.setFont(small);
            for (int gi = 0; gi < 7; gi++) {
                int yy = 340 + gi * 34;
                double act = low(orP1, andP1, gi);
                g.setColor(act > 0 ? new Color(230, 60, 40) : Color.GRAY);
                g.drawString(gi == 0 ? "L9" : "C" + gi, 600, yy + 14);
                for (int l = 0; l < 8; l++) {
                    int xx = 625 + l * 48;
                    boolean down = m.keys[gi][l];
                    g.setColor(down ? new Color(255, 170, 160) : names[gi][l].isEmpty() ? new Color(245, 245, 245) : new Color(235, 240, 250));
                    g.fillRect(xx, yy, 44, 26);
                    g.setColor(Color.GRAY); g.drawRect(xx, yy, 44, 26);
                    g.setColor(Color.BLACK); g.drawString(names[gi][l], xx + 3, yy + 17);
                }
            }
            for (int l = 0; l < 8; l++) { g.setColor(Color.GRAY); g.drawString("L" + (l + 1), 640 + l * 48, 334); }
            g.setColor(Color.DARK_GRAY); g.setFont(f);
            g.drawString("Touche enfoncée en rouge ; groupe interrogé allumé à gauche.", 600, 590);
            g.dispose();
        }
    }
}
