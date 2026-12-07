package fr.diolum.ti86;

import javax.swing.*;
import java.awt.*;
import java.awt.event.*;
import java.io.*;
import java.util.prefs.Preferences;

/** Fenetre principale : la calculatrice a gauche, le code et le materiel au centre, les registres a droite. */
public final class MainFrame extends JFrame {
    public static final String VERSION = "1.0";
    final TI86 m = new TI86();
    final Labels labels = new Labels();
    final CalcPanel calc = new CalcPanel(m);
    final CodePanel code;
    final GraphPanel graph;
    final HexPanel hex;
    final LogPanel log;
    final RegsPanel regs;
    final HardwarePanel hw;
    final JTabbedPane tabs = new JTabbedPane();
    /** Barre d'etat dessinee directement : changer son texte ne relance pas la mise en page de la fenetre. */
    final StatusBar status = new StatusBar();
    static final class StatusBar extends JComponent {
        private String text = " ";
        StatusBar() { setPreferredSize(new Dimension(100, 22)); setMinimumSize(new Dimension(10, 22)); setFont(UIManager.getFont("Label.font")); }
        void setText(String t) { if (!t.equals(text)) { text = t; repaint(); } }
        @Override protected void paintComponent(Graphics g) {
            ((Graphics2D) g).setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON);
            g.setColor(getForeground() != null ? getForeground() : Color.BLACK); g.setFont(getFont());
            FontMetrics fm = g.getFontMetrics(); g.drawString(text, 8, (getHeight() + fm.getAscent() - fm.getDescent()) / 2);
        }
    }
    final JScrollPane calcScroll;
    final JButton runBtn = new JButton("Marche");
    final JComboBox<String> speed = new JComboBox<>(new String[]{"Vitesse réelle (6 MHz)", "x2", "x4", "x10", "Maximale"});
    final Preferences prefs = Preferences.userNodeForPackage(MainFrame.class);
    File romFile;
    /** Appareil virtuel du câble link et son onglet (calculatrice principale seulement). */
    final LinkPeer peer;
    final LinkPanel link;
    /** Seconde TI-86 branchée sur le même câble, exécutée par la boucle de celle-ci. */
    volatile MainFrame partner;
    /** Calculatrice principale quand cette fenêtre est la seconde. */
    final MainFrame master;
    long partnerOffset;

    volatile boolean running, alive = true;
    volatile int stopPhys = -1, stopSp = -1, outSp = -1;
    volatile String lastStop = "";
    long lastCycles, lastNanos; double mhz;
    int tick, uiErrors;

    public MainFrame() { this(null); }

    MainFrame(MainFrame master) {
        super("Émulateur TI-86 " + VERSION + (master != null ? " : seconde calculatrice" : ""));
        this.master = master;
        code = new CodePanel(m, labels, this);
        graph = new GraphPanel(m, labels, this);
        hex = new HexPanel(m, this);
        log = new LogPanel(m, labels);
        regs = new RegsPanel(m, labels, this);
        hw = new HardwarePanel(m);
        m.frame = 1;
        tabs.addTab("Graphe", graph);
        tabs.addTab("Code", code);
        tabs.addTab("Mémoire", hex);
        tabs.addTab("Valeurs lues et écrites", log);
        tabs.addTab("Matériel (schéma)", hw);
        if (master == null) {
            peer = new LinkPeer(m); m.peer = peer;
            link = new LinkPanel(this, m, peer);
            tabs.addTab("Câble link", link);
        } else { peer = null; link = null; }
        calc.setBackground(new Color(236, 236, 236));
        calc.setZoom(prefs.getDouble("taille", calc.zoom()));
        calc.setColor(prefs.getBoolean("couleur", true));
        calc.gray = prefs.getBoolean("gris", true);
        tabs.setMinimumSize(new Dimension(200, 100)); regs.setMinimumSize(new Dimension(120, 100));
        JSplitPane right = new JSplitPane(JSplitPane.HORIZONTAL_SPLIT, tabs, regs);
        right.setResizeWeight(1); right.setDividerLocation(900);
        // la calculatrice garde sa taille quelle que soit la fenetre : elle defile si la fenetre est trop basse
        JPanel holder = new JPanel(new FlowLayout(FlowLayout.CENTER, 0, 0));
        holder.setBackground(calc.getBackground()); holder.add(calc);
        calcScroll = new JScrollPane(holder, ScrollPaneConstants.VERTICAL_SCROLLBAR_AS_NEEDED, ScrollPaneConstants.HORIZONTAL_SCROLLBAR_NEVER);
        calcScroll.setBorder(BorderFactory.createEmptyBorder());
        calcScroll.getVerticalScrollBar().setUnitIncrement(20);
        fitCalcWidth();
        add(toolbar(), BorderLayout.NORTH);
        JPanel center = new JPanel(new BorderLayout());
        center.add(calcScroll, BorderLayout.WEST);
        center.add(right, BorderLayout.CENTER);
        add(center, BorderLayout.CENTER);
        add(status, BorderLayout.SOUTH);
        java.awt.dnd.DropTarget dt = new java.awt.dnd.DropTarget(calc, new FileDrop());
        calc.setDropTarget(dt);
        setJMenuBar(menus());
        setDefaultCloseOperation(master == null ? EXIT_ON_CLOSE : DISPOSE_ON_CLOSE);
        setSize(1600, 960);
        setLocationRelativeTo(null);
        if (master == null) { Thread t = new Thread(this::loop, "emulation"); t.setDaemon(true); t.start(); }
        else {
            setLocation(master.getX() + 60, master.getY() + 40);
            addWindowListener(new WindowAdapter() { @Override public void windowClosed(WindowEvent e) { master.closePartner(); } });
        }
        // une exception dans uiTick ne doit jamais arreter la minuterie : Swing ne la relancerait plus et l'ecran resterait fige
        new Timer(33, e -> { try { uiTick(); } catch (RuntimeException ex) { if (uiErrors++ < 3) ex.printStackTrace(); } }).start();
        addWindowListener(new WindowAdapter() { @Override public void windowOpened(WindowEvent e) { calc.requestFocusInWindow(); } });
    }

    JToolBar toolbar() {
        JToolBar tb = new JToolBar(); tb.setFloatable(false);
        JButton open = new JButton("Ouvrir une ROM"), step = new JButton("Pas"), over = new JButton("Pas par-dessus"),
                out = new JButton("Jusqu'au retour"), reset = new JButton("Remise à zéro"), on = new JButton("ON");
        open.addActionListener(e -> chooseRom());
        runBtn.addActionListener(e -> toggleRun());
        step.addActionListener(e -> step());
        over.addActionListener(e -> stepOver());
        out.addActionListener(e -> stepOut());
        reset.addActionListener(e -> { synchronized (m) { m.reset(); } refreshAll(); });
        on.addMouseListener(new MouseAdapter() {
            @Override public void mousePressed(MouseEvent e) { m.setOn(true); }
            @Override public void mouseReleased(MouseEvent e) { m.setOn(false); }
        });
        speed.setMaximumSize(new Dimension(190, 28));
        tb.add(open); tb.addSeparator(); tb.add(runBtn); tb.add(step); tb.add(over); tb.add(out); tb.addSeparator();
        tb.add(reset); tb.add(on); tb.addSeparator(); tb.add(new JLabel(" Vitesse : ")); tb.add(speed);
        return tb;
    }

    JMenuBar menus() {
        JMenuBar mb = new JMenuBar();
        JMenu f = new JMenu("Fichier");
        item(f, "Ouvrir une ROM...", KeyEvent.VK_O, e -> chooseRom());
        item(f, "Enregistrer le contenu de U2 (ROM ou flash)...", 0, e -> saveChip(true));
        item(f, "Enregistrer la RAM U3...", 0, e -> saveChip(false));
        item(f, "Charger la RAM U3...", 0, e -> loadRam());
        f.addSeparator();
        item(f, "Enregistrer l'état de la machine...", KeyEvent.VK_S, e -> saveState());
        item(f, "Charger un état de la machine...", KeyEvent.VK_L, e -> loadState());
        f.addSeparator();
        item(f, "Charger un fichier d'étiquettes...", 0, e -> loadLabels());
        f.addSeparator();
        item(f, "Quitter", KeyEvent.VK_Q, e -> System.exit(0));
        JMenu x = new JMenu("Exécution");
        JMenuItem r = item(x, "Marche ou pause", 0, e -> toggleRun()); r.setAccelerator(KeyStroke.getKeyStroke(KeyEvent.VK_F5, 0));
        JMenuItem s = item(x, "Pas à pas", 0, e -> step()); s.setAccelerator(KeyStroke.getKeyStroke(KeyEvent.VK_F7, 0));
        JMenuItem o = item(x, "Pas par-dessus les appels", 0, e -> stepOver()); o.setAccelerator(KeyStroke.getKeyStroke(KeyEvent.VK_F8, 0));
        JMenuItem u = item(x, "Jusqu'au retour de la routine", 0, e -> stepOut()); u.setAccelerator(KeyStroke.getKeyStroke(KeyEvent.VK_F8, InputEvent.SHIFT_DOWN_MASK));
        x.addSeparator();
        item(x, "Retirer tous les points d'arrêt", 0, e -> { java.util.Arrays.fill(m.breakpoint, false); java.util.Arrays.fill(m.watch, (byte) 0); refreshAll(); });
        JMenu mach = new JMenu("Machine");
        item(mach, "Remise à zéro (broche RESET)", 0, e -> { synchronized (m) { m.reset(); } refreshAll(); });
        item(mach, "Retirer toutes les piles (RAM effacée)", 0, e -> { synchronized (m) { m.clearRam(); m.reset(); } refreshAll(); });
        if (master == null) { mach.addSeparator(); item(mach, "Brancher une seconde TI-86 émulée sur le câble link", 0, e -> openPartner()); }
        JMenu v = new JMenu("Affichage");
        JCheckBoxMenuItem zones = new JCheckBoxMenuItem("Montrer les zones des touches");
        zones.addActionListener(e -> { calc.showZones = zones.isSelected(); calc.repaint(); });
        v.add(zones);
        JCheckBoxMenuItem col = new JCheckBoxMenuItem("Calculatrice en couleur", calc.isColor());
        col.addActionListener(e -> { calc.setColor(col.isSelected()); prefs.putBoolean("couleur", col.isSelected()); });
        JCheckBoxMenuItem gris = new JCheckBoxMenuItem("Niveaux de gris (persistance de l'écran)", calc.gray);
        gris.addActionListener(e -> { calc.gray = gris.isSelected(); prefs.putBoolean("gris", gris.isSelected()); calc.repaint(); });
        v.add(col);
        v.add(gris);
        JMenu size = new JMenu("Taille de la calculatrice");
        ButtonGroup bg = new ButtonGroup();
        for (int pc : new int[]{40, 45, 50, 55, 60, 70, 80, 100}) {
            JRadioButtonMenuItem it = new JRadioButtonMenuItem(pc + " %  (" + Math.round(700 * pc / 100.0) + " x " + Math.round(1530 * pc / 100.0) + " points)");
            it.setSelected(Math.abs(calc.zoom() * 100 - pc) < 0.5);
            it.addActionListener(e -> { calc.setZoom(pc / 100.0); prefs.putDouble("taille", pc / 100.0); fitCalcWidth(); });
            bg.add(it); size.add(it);
        }
        v.add(size);
        JMenu h = new JMenu("Aide");
        item(h, "Clavier du PC", 0, e -> JOptionPane.showMessageDialog(this,
            "Le clavier du PC agit sur la calculatrice quand elle a le focus (cliquer sur son image).\n\n" +
            "Chiffres, + - * / . , ( ) ^ : touches correspondantes (en AZERTY, avec ou sans Maj)\n" +
            "Entrée : ENTER        Retour arrière ou Suppr : DEL      Fin : CLEAR\n" +
            "Maj tapée seule : 2nd     Ctrl tapée seule : ALPHA\n" +
            "Échap : EXIT          Page suivante ou Inser : MORE\n" +
            "Flèches : flèches     F1 à F5 : F1 à F5\n" +
            "Début ou F12 : ON     Tab : (-)      ² ou Q : x²      R ou = : STO\n" +
            "G GRAPH, T TABLE, P PRGM, U CUSTOM, L LOG, S SIN, C COS, N LN, E EE, X x-VAR\n\n" +
            "À la souris : clic sur une touche ; clic droit pour la maintenir enfoncée (combinaisons)."));
        item(h, "À propos", 0, e -> JOptionPane.showMessageDialog(this,
            "Émulateur TI-86 " + VERSION + "\nDiolum, 2026\n\n" +
            "Matériel émulé d'apres le schéma de la carte :\n" +
            "U1 T6A43 (Z80, pagination, horloge, clavier, écran, link), U2 ROM ou flash AT29C020 de 256 Ko,\n" +
            "U3 RAM TC551001 de 128 Ko. Toute image de ROM de 256 Ko peut être chargée.\n\n" +
            "Étiquettes : " + labels.source));
        mb.add(f); mb.add(x); mb.add(mach); mb.add(v); mb.add(h);
        return mb;
    }
    JMenuItem item(JMenu menu, String text, int key, ActionListener a) {
        JMenuItem i = new JMenuItem(text);
        if (key != 0) i.setAccelerator(KeyStroke.getKeyStroke(key, Toolkit.getDefaultToolkit().getMenuShortcutKeyMask()));
        i.addActionListener(a); menu.add(i); return i;
    }

    /** Largeur de la colonne de la calculatrice : celle du dessin, plus la barre de defilement. */
    void fitCalcWidth() {
        Dimension d = calc.getPreferredSize();
        int w = d.width + calcScroll.getVerticalScrollBar().getPreferredSize().width + 4;
        calcScroll.setPreferredSize(new Dimension(w, d.height)); calcScroll.setMinimumSize(new Dimension(w, 100));
        calcScroll.revalidate();
    }
    /** Fichiers deposes sur la calculatrice : envoyes par le cable link, comme depuis l'onglet du cable. */
    final class FileDrop extends java.awt.dnd.DropTargetAdapter {
        @Override public void drop(java.awt.dnd.DropTargetDropEvent e) {
            try {
                e.acceptDrop(java.awt.dnd.DnDConstants.ACTION_COPY);
                @SuppressWarnings("unchecked")
                java.util.List<File> files = (java.util.List<File>) e.getTransferable().getTransferData(java.awt.datatransfer.DataFlavor.javaFileListFlavor);
                e.dropComplete(true);
                if (link != null && !files.isEmpty()) { tabs.setSelectedComponent(link); link.queueFiles(files); }
                else if (master != null && master.link != null) master.link.queueFiles(files);
            } catch (Exception ex) { e.dropComplete(false); }
        }
    }

    // ------------------------------------------------------------------ ROM et fichiers
    void chooseRom() {
        JFileChooser fc = new JFileChooser(prefs.get("dir", System.getProperty("user.home")));
        fc.setDialogTitle("Image de la ROM (256 Ko)");
        if (fc.showOpenDialog(this) != JFileChooser.APPROVE_OPTION) return;
        openRom(fc.getSelectedFile());
    }
    public void openRom(File f) {
        boolean was = running; running = false;
        synchronized (m) {
            try {
                m.loadRom(f);
                romFile = f;
                prefs.put("rom", f.getPath()); prefs.put("dir", f.getParent() == null ? "." : f.getParent());
                labels.loadFor(m.romCrc, f);
                m.clearRam(); m.reset();
                m.log.clear();
            } catch (IOException e) { JOptionPane.showMessageDialog(this, "Lecture impossible : " + e.getMessage()); return; }
        }
        setTitle("Émulateur TI-86 " + VERSION + " - " + f.getName());
        lastStop = "ROM chargée : appuyer sur ON pour allumer la calculatrice";
        graph.flow = null;
        refreshAll();
        running = true; runBtn.setText("Pause");
    }
    void saveChip(boolean rom) {
        JFileChooser fc = new JFileChooser(prefs.get("dir", "."));
        fc.setSelectedFile(new File(rom ? "u2_rom.bin" : "u3_ram.bin"));
        if (fc.showSaveDialog(this) != JFileChooser.APPROVE_OPTION) return;
        synchronized (m) {
            m.commitSector();
            try (OutputStream o = new FileOutputStream(fc.getSelectedFile())) { o.write(rom ? m.rom : m.ram); }
            catch (IOException e) { JOptionPane.showMessageDialog(this, e.getMessage()); }
        }
    }
    void loadRam() {
        JFileChooser fc = new JFileChooser(prefs.get("dir", "."));
        if (fc.showOpenDialog(this) != JFileChooser.APPROVE_OPTION) return;
        synchronized (m) {
            try { byte[] b = TI86.readAll(fc.getSelectedFile()); System.arraycopy(b, 0, m.ram, 0, Math.min(b.length, m.ram.length)); }
            catch (IOException e) { JOptionPane.showMessageDialog(this, e.getMessage()); }
        }
        refreshAll();
    }
    void saveState() {
        JFileChooser fc = new JFileChooser(prefs.get("dir", "."));
        fc.setSelectedFile(new File("ti86.etat"));
        if (fc.showSaveDialog(this) != JFileChooser.APPROVE_OPTION) return;
        synchronized (m) { try { m.saveState(fc.getSelectedFile(), true); } catch (IOException e) { JOptionPane.showMessageDialog(this, e.getMessage()); } }
    }
    void loadState() {
        JFileChooser fc = new JFileChooser(prefs.get("dir", "."));
        if (fc.showOpenDialog(this) != JFileChooser.APPROVE_OPTION) return;
        synchronized (m) { try { m.loadState(fc.getSelectedFile()); } catch (IOException e) { JOptionPane.showMessageDialog(this, e.getMessage()); } }
        refreshAll();
    }
    void loadLabels() {
        JFileChooser fc = new JFileChooser(prefs.get("dir", "."));
        if (fc.showOpenDialog(this) != JFileChooser.APPROVE_OPTION) return;
        try { labels.loadFile(fc.getSelectedFile()); } catch (IOException e) { JOptionPane.showMessageDialog(this, e.getMessage()); }
        refreshAll();
    }
    void editNote(int k) {
        if (k < 0) return;
        String old = labels.user.getOrDefault(k, labels.comment(k) == null ? "" : labels.comment(k));
        String s = JOptionPane.showInputDialog(this, "Note pour " + TI86.physName(k), old);
        if (s == null) return;
        if (s.trim().isEmpty()) labels.user.remove(k); else labels.user.put(k, s.trim());
        try { labels.saveUser(); } catch (IOException e) { JOptionPane.showMessageDialog(this, e.getMessage()); }
        refreshAll();
    }
    void showCodeAtPhys(int k) {
        int p5, a;
        if (k < 0x4000) { p5 = -1; a = k; }
        else if (k < TI86.PHYS_RAM) { p5 = k >> 14; a = 0x4000 | (k & 0x3FFF); }
        else { int r = (k - TI86.PHYS_RAM) >> 14, off = (k - TI86.PHYS_RAM) & 0x3FFF; if (r == 0) { p5 = -1; a = 0xC000 | off; } else { p5 = 0x40 | r; a = 0x4000 | off; } }
        code.follow.setSelected(false); code.show(p5, a); tabs.setSelectedComponent(code);
    }

    // ------------------------------------------------------------------ execution
    boolean isRunning() { return master != null ? master.running : running; }
    void toggleRun() {
        if (master != null) { master.toggleRun(); return; }
        running = !running;
        if (running) { lastStop = ""; m.watchHit = false; m.skipBreak = m.phys(m.cpu.PC); } else lastStop = "pause";
        runBtn.setText(running ? "Pause" : "Marche");
        refreshAll();
    }
    void pause(String why) { running = false; lastStop = why; SwingUtilities.invokeLater(() -> { runBtn.setText("Marche"); refreshAll(); }); }
    void step() { if (master != null) master.running = false; running = false; synchronized (m) { m.step(); } lastStop = "pas à pas"; runBtn.setText("Marche"); refreshAll(); }
    void stepOver() {
        Disasm.Insn in = Disasm.decode(m.view(-1), m.cpu.PC);
        if (in.kind == Disasm.CALL || in.kind == Disasm.CCALL) {
            stopPhys = m.phys((m.cpu.PC + in.len) & 0xFFFF); stopSp = m.cpu.SP; running = true; runBtn.setText("Pause");
        } else step();
    }
    void stepOut() { outSp = m.cpu.SP; running = true; runBtn.setText("Pause"); }
    void runTo(int k) { if (k < 0) return; stopPhys = k; stopSp = -1; running = true; runBtn.setText("Pause"); }

    void loop() {
        lastNanos = System.nanoTime();
        while (alive) {
            if (!running) { sleep(10); lastNanos = System.nanoTime(); lastCycles = m.cpu.cycles; continue; }
            int sp = speed.getSelectedIndex();
            double mul = sp == 0 ? 1 : sp == 1 ? 2 : sp == 2 ? 4 : sp == 3 ? 10 : 0;
            long frameStart = System.nanoTime();
            long budget = mul == 0 ? TI86.CLOCK / 20 : (long) (TI86.CLOCK / 60 * mul);
            synchronized (m) {
                long target = m.cpu.cycles + budget;
                if (stopPhys >= 0 || outSp >= 0) {
                    while (m.cpu.cycles < target && running) {
                        m.step();
                        MainFrame pf = partner;
                        if (pf != null) synchronized (pf.m) { pf.m.run(m.cpu.cycles + partnerOffset); }
                        int k = m.phys(m.cpu.PC);
                        if (stopPhys >= 0 && k == stopPhys && (stopSp < 0 || m.cpu.SP >= stopSp)) { stopPhys = -1; pause("arrivé à " + m.where(m.cpu.PC)); break; }
                        if (outSp >= 0 && m.cpu.lastWasRet && m.cpu.SP > outSp) { outSp = -1; pause("retour en " + m.where(m.cpu.PC)); break; }
                        if (k >= 0 && m.breakpoint[k]) { stopPhys = -1; outSp = -1; pause("point d'arrêt en " + m.where(m.cpu.PC)); break; }
                        if (m.watchHit) { stopPhys = -1; outSp = -1; pause(m.stopReason + " en " + m.where(m.curPC)); break; }
                    }
                } else if (partner == null) {
                    if (!m.run(target)) pause(m.stopReason + (m.watchHit ? " par l'instruction en " + m.where(m.curPC) : ""));
                } else {
                    // deux calculatrices sur le même câble : exécution en alternance, par tranches de 8 µs
                    MainFrame pf = partner;
                    synchronized (pf.m) {
                        while (m.cpu.cycles < target && running) {
                            long t = Math.min(target, m.cpu.cycles + 48);
                            if (!m.run(t)) { pause(m.stopReason + (m.watchHit ? " par l'instruction en " + m.where(m.curPC) : "")); break; }
                            if (!pf.m.run(m.cpu.cycles + partnerOffset)) { pause("seconde calculatrice : " + pf.m.stopReason); pf.lastStop = pf.m.stopReason; break; }
                        }
                        pf.m.frame++;
                    }
                }
                m.frame++;
            }
            long now = System.nanoTime();
            if (now - lastNanos > 500_000_000L) { mhz = (m.cpu.cycles - lastCycles) / ((now - lastNanos) / 1e3); lastCycles = m.cpu.cycles; lastNanos = now; }
            if (mul != 0) {
                long wait = 16_666_667L - (System.nanoTime() - frameStart);
                if (wait > 0) sleep(wait / 1_000_000L);
            }
        }
    }
    /** Ouvre une seconde TI-86 émulée, branchée sur le même câble, avec la même ROM et une RAM vide. */
    void openPartner() {
        if (partner != null) { partner.toFront(); return; }
        if (romFile == null) { JOptionPane.showMessageDialog(this, "Ouvrir d'abord une ROM."); return; }
        MainFrame p = new MainFrame(this);
        synchronized (p.m) {
            try { p.m.loadRom(romFile); } catch (IOException e) { JOptionPane.showMessageDialog(this, e.getMessage()); p.dispose(); return; }
            p.m.clearRam(); p.m.reset();
            p.labels.loadFor(p.m.romCrc, null);
            p.romFile = romFile;
        }
        synchronized (m) {
            p.m.setCable(m.cable);
            partnerOffset = p.m.cpu.cycles - m.cpu.cycles;
            partner = p;
            if (link != null) { link.listen.setSelected(false); link.listen.setEnabled(false); peer.listen = false; link.partner.setText("Afficher la seconde TI-86"); }
        }
        p.lastStop = "appuyer sur ON pour allumer la seconde calculatrice";
        p.setVisible(true);
    }
    void closePartner() {
        MainFrame p = partner;
        if (p == null) return;
        synchronized (m) { partner = null; }
        synchronized (p.m) { p.m.setCable(new LinkCable()); }
        if (link != null) { link.listen.setEnabled(true); link.partner.setText("Brancher une seconde TI-86 émulée"); }
    }
    static void sleep(long ms) { try { Thread.sleep(Math.max(1, ms)); } catch (InterruptedException ignored) { } }

    void uiTick() {
        calc.tickLcd();
        tick++;
        boolean run = isRunning();
        if (master != null) runBtn.setText(run ? "Pause" : "Marche");
        if (run && tabs.getSelectedComponent() == hw && tick % 2 == 0) hw.refresh();
        if (!run || tick % 6 == 0) refreshPanels(!run || tick % 30 == 0);
        status.setText(String.format("%s   PC %s   SP %04X   %s   %.2f MHz   ROM %s   étiquettes : %s",
            isRunning() ? "En marche" : "Arrêt" + (lastStop.isEmpty() ? "" : " : " + lastStop),
            m.where(m.cpu.PC), m.cpu.SP, m.lcdOn() ? "écran allumé" : "écran éteint", run ? (master != null ? master.mhz : mhz) : 0.0,
            m.romName.isEmpty() ? "aucune" : m.romName, labels.source));
        // macOS et Linux gardent les dessins en attente tant qu'aucun evenement n'arrive : on les envoie a l'ecran a chaque image
        Toolkit.getDefaultToolkit().sync();
    }
    void refreshPanels(boolean heavy) {
        regs.refresh();
        Component c = tabs.getSelectedComponent();
        if (c == code) code.refresh();
        else if (c == graph && heavy) graph.refresh();
        else if (c == hex) hex.refresh();
        else if (c == log) log.refresh();
        else if (c == hw && !isRunning()) hw.refresh();
    }
    void refreshAll() { refreshPanels(true); calc.repaint(); }
}
