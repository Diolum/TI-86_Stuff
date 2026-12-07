package fr.diolum.ti86;

import javax.imageio.ImageIO;
import javax.swing.*;
import java.awt.*;
import java.awt.image.BufferedImage;
import java.io.File;
import java.io.IOException;
import java.util.*;
import java.util.List;
import java.util.prefs.Preferences;

/** Onglet du câble link : envoyer des fichiers, recevoir ce que la calculatrice envoie, brancher une seconde TI-86. */
public final class LinkPanel extends JPanel implements LinkPeer.Listener {
    final MainFrame f;
    final TI86 m;
    final LinkPeer peer;
    final Preferences prefs = Preferences.userNodeForPackage(LinkPanel.class);
    final JComboBox<String> mode = new JComboBox<>(new String[]{
        "automatique : comme une TI-86 si la calculatrice est dans LINK RECV, sinon sans rien lui demander",
        "comme une autre TI-86 (la calculatrice doit être dans LINK RECV)",
        "comme un ordinateur, sans rien demander (liaison silencieuse)",
        "au chargeur flash du prototype (écran Waiting : [2nd] [MODE], [ALPHA] [LN])"});
    /** Code d'envoi de chaque choix de la liste : 3 automatique, 0 comme une TI-86, 1 silencieux, 2 chargeur flash. */
    static final int[] HOW = {3, 0, 1, 2};
    /** Envois en attente : ils partent l'un après l'autre, à la fin de chaque échange. */
    final java.util.ArrayDeque<Runnable> queue = new java.util.ArrayDeque<>();
    final JLabel queueLabel = new JLabel(" ");
    final JComboBox<String> who = new JComboBox<>(new String[]{"TI-86 (86h)", "ordinateur (06h)"});
    final JCheckBox listen = new JCheckBox("Recevoir ce que la calculatrice envoie (LINK SEND)", true);
    final JCheckBox onlyChanged = new JCheckBox("Flash : seulement les blocs qui diffèrent de la ROM émulée", true);
    final JLabel dirLabel = new JLabel();
    final JLabel state = new JLabel(" ");
    final JProgressBar bar = new JProgressBar();
    final JTextArea log = new JTextArea();
    final DefaultListModel<String> recvModel = new DefaultListModel<>();
    final JList<String> recvList = new JList<>(recvModel);
    final List<File> recvFiles = new ArrayList<>();
    final JButton partner = new JButton("Brancher une seconde TI-86 émulée");
    File dir;

    LinkPanel(MainFrame f, TI86 m, LinkPeer peer) {
        super(new BorderLayout(6, 6));
        this.f = f; this.m = m; this.peer = peer;
        peer.ui = this;
        dir = new File(prefs.get("dossier", new File(System.getProperty("user.home"), "TI86_recus").getPath()));
        peer.listen = listen.isSelected();
        listen.addActionListener(e -> peer.listen = listen.isSelected());
        who.addActionListener(e -> peer.myId = who.getSelectedIndex() == 0 ? 0x86 : 0x06);
        mode.setSelectedIndex(Math.max(0, Math.min(3, prefs.getInt("modeEnvoi", 0))));
        mode.addActionListener(e -> prefs.putInt("modeEnvoi", mode.getSelectedIndex()));

        JPanel top = new JPanel(new GridBagLayout());
        GridBagConstraints c = new GridBagConstraints();
        c.gridx = 0; c.gridy = 0; c.anchor = GridBagConstraints.WEST; c.insets = new Insets(2, 4, 2, 4); c.fill = GridBagConstraints.HORIZONTAL;
        JButton send = new JButton("Envoyer des fichiers...");
        JButton stop = new JButton("Arrêter l'échange");
        JButton scr = new JButton("Copie d'écran par le câble");
        JButton chdir = new JButton("Dossier de réception...");
        JButton dirb = new JButton("Récupérer des variables...");
        dirb.addActionListener(e -> { if (!busy()) peer.directory(); });
        send.addActionListener(e -> chooseAndSend());
        stop.addActionListener(e -> { int n = queue.size(); queue.clear(); updateQueue(); if (n > 0) log.append("--- " + n + " envoi(s) en attente annulé(s)\n"); peer.stop(); });
        scr.addActionListener(e -> { if (!busy()) peer.screenshot(); });
        chdir.addActionListener(e -> chooseDir());
        partner.addActionListener(e -> f.openPartner());
        top.add(new JLabel("Envoyer :"), c); c.gridx = 1; c.weightx = 1; top.add(mode, c); c.gridx = 2; c.weightx = 0; top.add(send, c);
        c.gridy++; c.gridx = 0; top.add(new JLabel("Se présenter comme :"), c); c.gridx = 1; top.add(who, c); c.gridx = 2; top.add(stop, c);
        c.gridy++; c.gridx = 0; c.gridwidth = 2; top.add(listen, c); c.gridx = 2; c.gridwidth = 1; top.add(scr, c);
        c.gridy++; c.gridx = 0; c.gridwidth = 2; top.add(dirLabel, c); c.gridx = 2; c.gridwidth = 1; top.add(chdir, c);
        c.gridy++; c.gridx = 0; c.gridwidth = 2; top.add(onlyChanged, c); c.gridx = 2; c.gridwidth = 1; top.add(partner, c);
        c.gridy++; c.gridx = 0; c.gridwidth = 2; top.add(new JLabel("Liste des variables de la calculatrice, puis choix de celles à récupérer (liaison silencieuse) :"), c); c.gridx = 2; c.gridwidth = 1; top.add(dirb, c);
        c.gridy++; c.gridx = 0; c.gridwidth = 3; top.add(bar, c);
        c.gridy++; top.add(state, c);
        c.gridy++; top.add(queueLabel, c);
        c.gridy++; top.add(new JLabel("Des fichiers déposés sur cet onglet ou sur la calculatrice partent par le câble, l'un après l'autre."), c);
        add(top, BorderLayout.NORTH);

        log.setFont(new Font(Font.MONOSPACED, Font.PLAIN, 12)); log.setEditable(false);
        JPanel right = new JPanel(new BorderLayout());
        right.add(new JLabel(" Fichiers reçus (double clic : ouvrir le dossier)"), BorderLayout.NORTH);
        right.add(new JScrollPane(recvList), BorderLayout.CENTER);
        recvList.addMouseListener(new java.awt.event.MouseAdapter() {
            @Override public void mouseClicked(java.awt.event.MouseEvent e) {
                if (e.getClickCount() == 2) try { Desktop.getDesktop().open(dir); } catch (Exception ignored) { }
            }
        });
        JSplitPane split = new JSplitPane(JSplitPane.HORIZONTAL_SPLIT, new JScrollPane(log), right);
        split.setResizeWeight(0.7);
        add(split, BorderLayout.CENTER);
        updateDir();
        java.awt.dnd.DropTargetAdapter drop = new java.awt.dnd.DropTargetAdapter() {
            @Override public void drop(java.awt.dnd.DropTargetDropEvent e) {
                try {
                    e.acceptDrop(java.awt.dnd.DnDConstants.ACTION_COPY);
                    @SuppressWarnings("unchecked")
                    List<File> files = (List<File>) e.getTransferable().getTransferData(java.awt.datatransfer.DataFlavor.javaFileListFlavor);
                    e.dropComplete(true);
                    queueFiles(files);
                } catch (Exception ex) { e.dropComplete(false); }
            }
        };
        new java.awt.dnd.DropTarget(this, drop); new java.awt.dnd.DropTarget(log, drop); new java.awt.dnd.DropTarget(recvList, drop);
    }

    boolean busy() {
        if (peer.busy()) { JOptionPane.showMessageDialog(this, "Un échange est déjà en cours."); return true; }
        if (!f.isRunning()) state.setText("L'émulation est à l'arrêt : l'échange commencera quand elle reprendra (Marche).");
        return false;
    }
    void updateDir() { dirLabel.setText("Réception dans : " + dir.getPath()); }
    void updateQueue() { queueLabel.setText(queue.isEmpty() ? " " : queue.size() + " envoi(s) en attente"); }
    void chooseDir() {
        JFileChooser fc = new JFileChooser(dir);
        fc.setFileSelectionMode(JFileChooser.DIRECTORIES_ONLY);
        if (fc.showOpenDialog(this) != JFileChooser.APPROVE_OPTION) return;
        dir = fc.getSelectedFile(); prefs.put("dossier", dir.getPath()); updateDir();
    }
    static boolean mac() { return System.getProperty("os.name", "").toLowerCase().contains("mac"); }
    void chooseAndSend() {
        String title = HOW[mode.getSelectedIndex()] == 2 ? "Fichier pour le chargeur flash (.86u, .hex, .rom, .bin)" : "Fichiers de la TI-86 (.86p, .86s, .86l, .86g, .86b...) : Cmd ou Maj pour en choisir plusieurs";
        File[] files;
        if (mac()) {
            // sélecteur de macOS : Cmd-clic et Maj-clic choisissent plusieurs fichiers
            FileDialog fd = new FileDialog(f, title, FileDialog.LOAD);
            fd.setMultipleMode(true);
            fd.setDirectory(prefs.get("envoi", System.getProperty("user.home")));
            fd.setVisible(true);
            files = fd.getFiles();
        } else {
            JFileChooser fc = new JFileChooser(prefs.get("envoi", System.getProperty("user.home")));
            fc.setMultiSelectionEnabled(true);
            fc.setDialogTitle(title);
            if (fc.showOpenDialog(this) != JFileChooser.APPROVE_OPTION) return;
            files = fc.getSelectedFiles();
        }
        if (files == null || files.length == 0) return;
        prefs.put("envoi", files[0].getParent());
        queueFiles(Arrays.asList(files));
    }
    /** Envoie les fichiers tout de suite, ou après l'échange en cours. */
    void queueFiles(List<File> files) {
        List<File> copy = new ArrayList<>(files);
        int how = HOW[mode.getSelectedIndex()];
        if (peer.busy() || !queue.isEmpty()) {
            queue.add(() -> sendFiles(copy, how)); updateQueue();
            log.append("--- en attente : " + names(copy) + "\n");
            return;
        }
        if (!f.isRunning()) state.setText("L'émulation est à l'arrêt : l'échange commencera quand elle reprendra (Marche).");
        sendFiles(copy, how);
    }
    static String names(List<File> files) {
        StringBuilder b = new StringBuilder();
        for (File x : files) b.append(b.length() > 0 ? ", " : "").append(x.getName());
        return b.toString();
    }
    /** Envoie des fichiers ; 0 comme une TI-86, 1 en liaison silencieuse, 2 au chargeur flash, 3 automatique. */
    void sendFiles(List<File> files, int how) {
        try {
            if (how == 2 || (files.size() == 1 && TIFile.isFlash(files.get(0)) && how != 2 && JOptionPane.showConfirmDialog(this,
                    files.get(0).getName() + " est destiné au chargeur flash. L'envoyer au chargeur (écran Waiting) ?", "Câble link", JOptionPane.YES_NO_OPTION) == JOptionPane.YES_OPTION)) {
                List<TIFile.Block> blocks = new ArrayList<>();
                synchronized (m) { for (File fl : files) blocks.addAll(TIFile.readFlash(fl, m.rom, onlyChanged.isSelected())); }
                if (blocks.isEmpty()) { state.setText("Rien à écrire : le contenu est déjà celui de la ROM émulée."); next(); return; }
                log.append(String.format("--- envoi au chargeur flash : %d bloc(s) de 256 octets%n", blocks.size()));
                peer.sendFlash(blocks);
            } else {
                List<TIFile.Var> vars = new ArrayList<>();
                for (File fl : files) vars.addAll(TIFile.read(fl));
                StringBuilder b = new StringBuilder();
                for (TIFile.Var v : vars) b.append(b.length() > 0 ? ", " : "").append(v.nameText()).append(" (").append(TIFile.typeName(v.type)).append(')');
                log.append("--- envoi " + (how == 1 ? "silencieux" : how == 3 ? "automatique" : "comme une TI-86") + " : " + b + "\n");
                peer.sendVars(vars, how == 3 ? 2 : how == 1 ? 1 : 0);
            }
            state.setText("Échange en cours...");
        } catch (IOException e) { JOptionPane.showMessageDialog(this, e.getMessage()); next(); }
    }
    /** Lance l'envoi suivant de la file. */
    void next() {
        Runnable r = queue.poll(); updateQueue();
        if (r != null) SwingUtilities.invokeLater(r);
    }

    // ------------------------------------------------------------------ appels de l'appareil (autre fil)
    @Override public void log(String line) { SwingUtilities.invokeLater(() -> { log.append(line + "\n"); log.setCaretPosition(log.getDocument().getLength()); }); }
    @Override public void progress(int done, int total, String what) {
        SwingUtilities.invokeLater(() -> { bar.setMaximum(Math.max(1, total)); bar.setValue(done); state.setText(what + " : " + done + " / " + total); });
    }
    @Override public void received(TIFile.Var v) {
        try {
            if (!dir.isDirectory() && !dir.mkdirs()) throw new IOException("dossier impossible à créer : " + dir);
            String n = TIFile.fileName(v);
            File out = new File(dir, n);
            for (int i = 2; out.exists(); i++) out = new File(dir, n.replaceFirst("\\.86", "_" + i + ".86"));
            TIFile.write(out, Collections.singletonList(v), "Recu par l'emulateur TI-86");
            File fo = out;
            SwingUtilities.invokeLater(() -> { recvFiles.add(fo); recvModel.addElement(fo.getName() + "   " + TIFile.typeName(v.type) + ", " + v.size() + " octets"); });
        } catch (IOException e) { log("enregistrement impossible : " + e.getMessage()); }
    }
    @Override public void screen(byte[] lcd) {
        BufferedImage im = new BufferedImage(128, 64, BufferedImage.TYPE_INT_RGB);
        for (int y = 0; y < 64; y++) for (int x = 0; x < 128; x++) {
            int i = y * 16 + x / 8;
            im.setRGB(x, y, i < lcd.length && ((lcd[i] >> (7 - (x & 7))) & 1) != 0 ? 0 : 0xFFFFFF);
        }
        try {
            if (!dir.isDirectory()) dir.mkdirs();
            File out = new File(dir, String.format("ecran_%tY%<tm%<td_%<tH%<tM%<tS.png", new Date()));
            ImageIO.write(im, "png", out);
            log("copie d'écran enregistrée : " + out.getName());
        } catch (IOException e) { log("enregistrement impossible : " + e.getMessage()); }
        SwingUtilities.invokeLater(() -> {
            BufferedImage big = new BufferedImage(512, 256, BufferedImage.TYPE_INT_RGB);
            Graphics2D g = big.createGraphics(); g.drawImage(im, 0, 0, 512, 256, null); g.dispose();
            JOptionPane.showMessageDialog(this, new JLabel(new ImageIcon(big)), "Copie d'écran reçue par le câble", JOptionPane.PLAIN_MESSAGE);
        });
    }

    @Override public void directory(List<TIFile.Var> vars, int free) {
        SwingUtilities.invokeLater(() -> {
            if (vars.isEmpty()) { JOptionPane.showMessageDialog(this, "La calculatrice n'a aucune variable à envoyer."); return; }
            DefaultListModel<String> mdl = new DefaultListModel<>();
            for (TIFile.Var v : vars) mdl.addElement(String.format("%-10s %s", v.nameText(), TIFile.typeName(v.type)));
            JList<String> l = new JList<>(mdl);
            l.setFont(new Font(Font.MONOSPACED, Font.PLAIN, 12));
            l.setSelectionInterval(0, mdl.size() - 1);
            JPanel p = new JPanel(new BorderLayout(4, 4));
            p.add(new JLabel("Mémoire libre : " + free + " octets. Variables à récupérer :"), BorderLayout.NORTH);
            JScrollPane sp = new JScrollPane(l); sp.setPreferredSize(new Dimension(360, 300));
            p.add(sp, BorderLayout.CENTER);
            if (JOptionPane.showConfirmDialog(this, p, "Variables de la calculatrice", JOptionPane.OK_CANCEL_OPTION, JOptionPane.PLAIN_MESSAGE) != JOptionPane.OK_OPTION) return;
            List<TIFile.Var> want = new ArrayList<>();
            for (int i : l.getSelectedIndices()) want.add(vars.get(i));
            if (!want.isEmpty()) peer.request(want);
        });
    }
    @Override public void finished(String message) {
        SwingUtilities.invokeLater(() -> {
            String help = message.startsWith("pas de réponse") && HOW[mode.getSelectedIndex()] == 0
                ? " : en mode « comme une autre TI-86 », la calculatrice doit attendre dans LINK, RECV ; le mode automatique s'en passe" : "";
            state.setText(message + help); bar.setValue(0); log.append("=== " + message + help + "\n");
            if (!queue.isEmpty()) next();
        });
    }
}
