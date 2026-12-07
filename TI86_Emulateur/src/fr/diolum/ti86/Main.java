package fr.diolum.ti86;

import javax.imageio.ImageIO;
import javax.swing.*;
import java.awt.image.BufferedImage;
import java.io.File;

/** Point d'entree : fenetre de l'emulateur, ou essai sans fenetre avec --essai. */
public final class Main {
    public static void main(String[] args) throws Exception {
        String rom = null, test = null;
        for (int i = 0; i < args.length; i++) {
            if (args[i].equals("--rom") && i + 1 < args.length) rom = args[++i];
            else if (args[i].equals("--essai") && i + 1 < args.length) test = args[++i];
            else if (!args[i].startsWith("--")) rom = args[i];
        }
        if (test != null) { essai(rom, test); return; }
        try { UIManager.setLookAndFeel(UIManager.getSystemLookAndFeelClassName()); } catch (Exception ignored) { }
        final String r = rom;
        SwingUtilities.invokeLater(() -> {
            MainFrame f = new MainFrame();
            f.setVisible(true);
            String path = r != null ? r : f.prefs.get("rom", null);
            if (path != null && new File(path).isFile()) f.openRom(new File(path));
            else f.chooseRom();
        });
    }

    /** Demarre la ROM, appuie sur ON, tape 2 + 3 ENTER et enregistre l'ecran. */
    static void essai(String rom, String out) throws Exception {
        TI86 m = new TI86();
        m.loadRom(new File(rom)); m.reset(); m.frame = 1;
        frames(m, 30); m.setOn(true); frames(m, 10); m.setOn(false); frames(m, 240);
        int[][] keys = {{3, 1}, {1, 1}, {2, 1}, {1, 0}};
        for (int[] k : keys) { m.setKey(k[0], k[1], true); frames(m, 6); m.setKey(k[0], k[1], false); frames(m, 6); }
        frames(m, 60);
        BufferedImage im = new BufferedImage(256, 128, BufferedImage.TYPE_INT_RGB);
        int base = m.lcdBase();
        for (int y = 0; y < 128; y++) for (int x = 0; x < 256; x++) {
            int b = m.peek(base + (y / 2) * 16 + (x / 2) / 8);
            im.setRGB(x, y, ((b >> (7 - ((x / 2) & 7))) & 1) != 0 && m.lcdOn() ? 0 : 0xFFFFFF);
        }
        ImageIO.write(im, "png", new File(out));
        System.out.println("PC " + m.where(m.cpu.PC) + ", écran enregistré dans " + out);
    }
    static void frames(TI86 m, int n) { for (int i = 0; i < n; i++) { m.run(m.cpu.cycles + TI86.CLOCK / 60); m.frame++; } }
}
