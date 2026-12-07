package fr.diolum.ti86;

import javax.imageio.ImageIO;
import javax.swing.*;
import java.awt.*;
import java.awt.event.*;
import java.awt.image.BufferedImage;
import java.util.HashMap;
import java.util.Map;

/** La calculatrice dessinee : touches cliquables et ecran emule a la place de l'ecran. */
public final class CalcPanel extends JComponent {

    /** Nom, groupe (bit ecrit sur le port 1, -1 pour ON), ligne (bit lu), zone dans le dessin. */
    static final Object[][] KEYS = {
        {"F1", 6, 4, 77, 554, 87, 31}, {"F2", 6, 3, 193, 554, 87, 31}, {"F3", 6, 2, 307, 554, 87, 31},
        {"F4", 6, 1, 423, 554, 86, 31}, {"F5", 6, 0, 537, 554, 86, 31},
        {"UP", 0, 3, 475, 630, 108, 46}, {"DOWN", 0, 0, 475, 758, 108, 47}, {"LEFT", 0, 1, 420, 668, 52, 99}, {"RIGHT", 0, 2, 586, 668, 52, 99},
        {"2nd", 6, 5, 76, 677, 89, 46}, {"EXIT", 6, 6, 190, 677, 89, 46}, {"MORE", 6, 7, 305, 677, 89, 46},
        {"ALPHA", 5, 7, 76, 758, 89, 46}, {"x-VAR", 4, 7, 190, 758, 89, 46}, {"DEL", 3, 7, 305, 758, 89, 46},
        {"GRAPH", 5, 6, 76, 841, 89, 46}, {"TABLE", 4, 6, 190, 841, 89, 46}, {"PRGM", 3, 6, 305, 841, 89, 46}, {"CUSTOM", 2, 6, 420, 841, 89, 46}, {"CLEAR", 1, 6, 533, 841, 89, 46},
        {"LOG", 5, 5, 76, 922, 89, 46}, {"SIN", 4, 5, 190, 922, 89, 46}, {"COS", 3, 5, 305, 922, 89, 46}, {"TAN", 2, 5, 420, 922, 89, 46}, {"^", 1, 5, 533, 922, 89, 46},
        {"LN", 5, 4, 76, 1005, 89, 46}, {"EE", 4, 4, 190, 1005, 89, 46}, {"(", 3, 4, 305, 1005, 89, 46}, {")", 2, 4, 420, 1005, 89, 46}, {"/", 1, 4, 533, 1005, 89, 46},
        {"x2", 5, 3, 76, 1088, 89, 46}, {"7", 4, 3, 190, 1088, 89, 46}, {"8", 3, 3, 305, 1088, 89, 46}, {"9", 2, 3, 420, 1088, 89, 46}, {"*", 1, 3, 533, 1088, 89, 46},
        {",", 5, 2, 76, 1171, 89, 46}, {"4", 4, 2, 190, 1171, 89, 46}, {"5", 3, 2, 305, 1171, 89, 46}, {"6", 2, 2, 420, 1171, 89, 46}, {"-", 1, 2, 533, 1171, 89, 46},
        {"STO", 5, 1, 76, 1251, 89, 46}, {"1", 4, 1, 190, 1251, 89, 46}, {"2", 3, 1, 305, 1251, 89, 46}, {"3", 2, 1, 420, 1251, 89, 46}, {"+", 1, 1, 533, 1251, 89, 46},
        {"ON", -1, 0, 76, 1334, 89, 46}, {"0", 4, 0, 190, 1334, 89, 46}, {".", 3, 0, 305, 1334, 89, 46}, {"(-)", 2, 0, 420, 1334, 89, 46}, {"ENTER", 1, 0, 533, 1334, 89, 60},
    };
    static final Rectangle LCD = new Rectangle(101, 142, 497, 298);

    private final TI86 m;
    private BufferedImage face, faceLine, faceColor;
    private final BufferedImage lcd = new BufferedImage(128, 64, BufferedImage.TYPE_INT_RGB);
    private int hover = -1, pressed = -1;
    private final boolean[] latched = new boolean[KEYS.length];
    private final Map<Integer, Integer> keymap = new HashMap<>();
    private final boolean[] pcDown = new boolean[KEYS.length];
    private final Map<Character, Integer> charmap = new HashMap<>();
    private final Map<Integer, Integer> held = new HashMap<>();
    private boolean shiftAlone, ctrlAlone;
    public boolean showZones;
    /** Taille fixe : fraction de la taille du dessin (700 x 1530 points). */
    private double zoom = 0.55;
    /** Dessin deja mis a l'echelle de l'ecran, refait quand la taille, la couleur ou la densite de l'ecran changent. */
    private BufferedImage cache; private double cacheScale; private BufferedImage cacheFace;
    /** Dernier contenu affiche de l'ecran, pour ne redessiner que s'il a change. */
    private final byte[] shown = new byte[1024]; private int shownState = -1, shownVersion = -1;
    /** Ecran en niveaux de gris : moyenne des 30 dernieres ms, comme la persistance de l'afficheur. */
    public volatile boolean gray = true;
    /** Couleurs de l'afficheur a cristaux liquides : fond vert gris, points presque noirs. */
    static final int LCD_BG = 0xA3AA97, LCD_OFF = 0x979D8B, LCD_INK = 0x1B201B;
    /** Largeur, en points de l'afficheur, de la bande vide entre les points et le bord de la vitre. */
    static final int MARGE = 2;

    public CalcPanel(TI86 m) {
        this.m = m;
        try { faceLine = ImageIO.read(CalcPanel.class.getResource("ti86_face.png")); } catch (Exception e) { faceLine = new BufferedImage(700, 1530, BufferedImage.TYPE_INT_RGB); }
        try { faceColor = ImageIO.read(CalcPanel.class.getResource("ti86_face_couleur.png")); } catch (Exception e) { faceColor = null; }
        face = faceColor != null ? faceColor : faceLine;
        setZoom(zoom);
        setFocusable(true); setFocusTraversalKeysEnabled(false);
        setToolTipText("");
        mapKeys();
        MouseAdapter ma = new MouseAdapter() {
            @Override public void mousePressed(MouseEvent e) {
                requestFocusInWindow();
                int k = at(e.getPoint()); if (k < 0) return;
                if (SwingUtilities.isRightMouseButton(e)) { latched[k] = !latched[k]; apply(k, latched[k]); }
                else { pressed = k; apply(k, true); }
                repaint();
            }
            @Override public void mouseReleased(MouseEvent e) {
                if (pressed >= 0) { if (!latched[pressed]) apply(pressed, false); pressed = -1; repaint(); }
            }
            @Override public void mouseMoved(MouseEvent e) { int k = at(e.getPoint()); if (k != hover) { hover = k; repaint(); } }
            @Override public void mouseExited(MouseEvent e) { hover = -1; repaint(); }
        };
        addMouseListener(ma); addMouseMotionListener(ma);
        addKeyListener(new KeyAdapter() {
            @Override public void keyPressed(KeyEvent e) { key(e, true); }
            @Override public void keyReleased(KeyEvent e) { key(e, false); }
        });
    }

    /** Touches du PC sans caractere : reconnues par leur code. */
    private void mapKeys() {
        Object[][] map = {
            {KeyEvent.VK_F1, "F1"}, {KeyEvent.VK_F2, "F2"}, {KeyEvent.VK_F3, "F3"}, {KeyEvent.VK_F4, "F4"}, {KeyEvent.VK_F5, "F5"},
            {KeyEvent.VK_UP, "UP"}, {KeyEvent.VK_DOWN, "DOWN"}, {KeyEvent.VK_LEFT, "LEFT"}, {KeyEvent.VK_RIGHT, "RIGHT"},
            {KeyEvent.VK_ESCAPE, "EXIT"}, {KeyEvent.VK_PAGE_DOWN, "MORE"}, {KeyEvent.VK_INSERT, "MORE"},
            {KeyEvent.VK_BACK_SPACE, "DEL"}, {KeyEvent.VK_DELETE, "DEL"}, {KeyEvent.VK_END, "CLEAR"},
            {KeyEvent.VK_ENTER, "ENTER"}, {KeyEvent.VK_F12, "ON"}, {KeyEvent.VK_HOME, "ON"}, {KeyEvent.VK_TAB, "(-)"},
            {KeyEvent.VK_DEAD_CIRCUMFLEX, "^"}, {KeyEvent.VK_CIRCUMFLEX, "^"}};
        for (Object[] o : map) { int i = index((String) o[1]); if (i >= 0) keymap.put((Integer) o[0], i); }
        String[][] chars = {
            {"0", "0"}, {"1", "1"}, {"2", "2"}, {"3", "3"}, {"4", "4"}, {"5", "5"}, {"6", "6"}, {"7", "7"}, {"8", "8"}, {"9", "9"},
            {"+", "+"}, {"-", "-"}, {"*", "*"}, {"/", "/"}, {".", "."}, {",", ","}, {"(", "("}, {")", ")"}, {"[", "("}, {"]", ")"},
            {"^", "^"}, {"\u00b2", "x2"}, {"x", "x-VAR"}, {"g", "GRAPH"}, {"t", "TABLE"}, {"p", "PRGM"}, {"u", "CUSTOM"}, {"l", "LOG"},
            {"s", "SIN"}, {"c", "COS"}, {"n", "LN"}, {"e", "EE"}, {"q", "x2"}, {"r", "STO"}, {"=", "STO"}};
        for (String[] c : chars) {
            int i = index(c[1]); if (i < 0) continue;
            char ch = c[0].length() == 1 ? c[0].charAt(0) : (char) Integer.parseInt(c[0].substring(2), 16);
            charmap.put(ch, i); charmap.put(Character.toUpperCase(ch), i);
        }
    }
    private int index(String name) { for (int i = 0; i < KEYS.length; i++) if (KEYS[i][0].equals(name)) return i; return -1; }

    /**
     * Maj et Ctrl tapees seules donnent 2nd et ALPHA ; tenues avec une autre touche, elles servent au clavier du PC
     * (chiffres d'un clavier AZERTY, par exemple) et ne touchent pas la calculatrice.
     */
    private void key(KeyEvent e, boolean down) {
        int code = e.getKeyCode();
        if (code == KeyEvent.VK_SHIFT || code == KeyEvent.VK_CONTROL) {
            if (down) { if (code == KeyEvent.VK_SHIFT) shiftAlone = true; else ctrlAlone = true; }
            else if (code == KeyEvent.VK_SHIFT ? shiftAlone : ctrlAlone) tap(index(code == KeyEvent.VK_SHIFT ? "2nd" : "ALPHA"));
            e.consume(); return;
        }
        if (code == KeyEvent.VK_ALT || code == KeyEvent.VK_META || code == KeyEvent.VK_ALT_GRAPH) return;
        if (down) {
            shiftAlone = false; ctrlAlone = false;
            if (held.containsKey(code)) { e.consume(); return; }
            Integer k = keymap.get(code);
            char ch = e.getKeyChar();
            if (k == null && ch != KeyEvent.CHAR_UNDEFINED) k = charmap.get(ch);
            if (k == null && code >= KeyEvent.VK_A && code <= KeyEvent.VK_Z && !e.isMetaDown()) k = charmap.get((char) ('a' + code - KeyEvent.VK_A));
            if (k == null) return;
            held.put(code, k);
            if (pcDown[k]) { e.consume(); return; }
            pcDown[k] = true; apply(k, true); repaint(); e.consume();
        } else {
            Integer k = held.remove(code);
            if (k == null) return;
            if (held.containsValue(k)) { e.consume(); return; }
            pcDown[k] = false; apply(k, latched[k]); repaint(); e.consume();
        }
    }
    /** Appui bref sur une touche de la calculatrice (environ 6 images). */
    private void tap(int k) {
        if (k < 0) return;
        apply(k, true); pcDown[k] = true; repaint();
        javax.swing.Timer t = new javax.swing.Timer(110, ev -> { pcDown[k] = false; apply(k, latched[k]); repaint(); });
        t.setRepeats(false); t.start();
    }
    private void apply(int k, boolean down) {
        int g = (Integer) KEYS[k][1], l = (Integer) KEYS[k][2];
        if (g < 0) m.setOn(down); else m.setKey(g, l, down);
    }
    private boolean isDown(int k) {
        int g = (Integer) KEYS[k][1], l = (Integer) KEYS[k][2];
        return g < 0 ? m.onKey : m.keys[g][l];
    }

    // --- geometrie : taille fixe, choisie dans le menu Affichage
    public void setZoom(double z) {
        zoom = z;
        Dimension d = new Dimension((int) Math.round(face.getWidth() * z), (int) Math.round(face.getHeight() * z));
        setPreferredSize(d); setMinimumSize(d); setMaximumSize(d);
        cache = null; revalidate(); repaint();
    }
    public double zoom() { return zoom; }
    public void setColor(boolean c) { face = c && faceColor != null ? faceColor : faceLine; cache = null; repaint(); }
    static int mix(int a, int b, double f) {
        int r = (int) Math.round((a >> 16 & 255) + ((b >> 16 & 255) - (a >> 16 & 255)) * f);
        int g = (int) Math.round((a >> 8 & 255) + ((b >> 8 & 255) - (a >> 8 & 255)) * f);
        int c = (int) Math.round((a & 255) + ((b & 255) - (a & 255)) * f);
        return r << 16 | g << 8 | c;
    }
    public boolean isColor() { return face == faceColor && faceColor != null; }
    private double scale() { return zoom; }
    private double ox() { return Math.max(0, (getWidth() - face.getWidth() * scale()) / 2); }
    /** Zone de l'ecran emule, en coordonnees du composant. */
    public Rectangle lcdBounds() {
        double s = scale(), ox = ox();
        return new Rectangle((int) Math.floor(ox + LCD.x * s) - 1, (int) Math.floor(LCD.y * s) - 1, (int) Math.ceil(LCD.width * s) + 3, (int) Math.ceil(LCD.height * s) + 3);
    }
    /**
     * Appele a chaque image par la minuterie de la fenetre : redessine l'ecran s'il a change depuis le dernier affichage.
     * Rend vrai si un dessin a ete demande.
     */
    public boolean tickLcd() {
        int base = m.lcdBase() - 0xC000, state = (m.lcdOn() ? 1 : 0) | m.contrast() << 1 | base << 8;
        boolean changed = state != shownState || (gray && m.lcdVersion != shownVersion);
        for (int i = 0; i < 1024 && !changed; i++) if (m.ram[base + i] != shown[i]) changed = true;
        if (!changed) return false;
        if (isShowing()) paintImmediately(lcdBounds()); else repaint(lcdBounds());
        return true;
    }
    private int at(Point p) {
        double s = scale(), x = (p.x - ox()) / s, y = p.y / s;
        for (int i = 0; i < KEYS.length; i++) {
            int kx = (Integer) KEYS[i][3], ky = (Integer) KEYS[i][4], kw = (Integer) KEYS[i][5], kh = (Integer) KEYS[i][6];
            if (x >= kx && x <= kx + kw && y >= ky && y <= ky + kh) return i;
        }
        return -1;
    }
    @Override public String getToolTipText(MouseEvent e) {
        int k = at(e.getPoint());
        if (k < 0) return null;
        int g = (Integer) KEYS[k][1], l = (Integer) KEYS[k][2];
        return g < 0 ? "ON : broche 15 du T6A43, bit 3 du port 3" :
            String.format("%s : groupe KEY_%s (bit %d écrit sur le port 1), ligne KEY_L%d (bit %d lu) ; clic droit : maintenir", KEYS[k][0], g == 0 ? "L9" : "C" + g, g, l + 1, l);
    }

    /** Le dessin a la taille voulue, a la densite de l'ecran (deux points par point sur un ecran Retina). */
    private BufferedImage scaledFace(double dev) {
        int w = (int) Math.round(face.getWidth() * zoom * dev), h = (int) Math.round(face.getHeight() * zoom * dev);
        if (cache != null && cacheScale == dev && cacheFace == face && cache.getWidth() == w) return cache;
        BufferedImage src = face;
        // reduction par moities successives, puis au format exact : net et sans crenelage
        while (src.getWidth() / 2 >= w) {
            BufferedImage half = new BufferedImage(src.getWidth() / 2, src.getHeight() / 2, BufferedImage.TYPE_INT_ARGB);
            Graphics2D g = half.createGraphics();
            g.setRenderingHint(RenderingHints.KEY_INTERPOLATION, RenderingHints.VALUE_INTERPOLATION_BILINEAR);
            g.drawImage(src, 0, 0, half.getWidth(), half.getHeight(), null); g.dispose(); src = half;
        }
        BufferedImage out = new BufferedImage(Math.max(1, w), Math.max(1, h), BufferedImage.TYPE_INT_ARGB);
        Graphics2D g = out.createGraphics();
        g.setRenderingHint(RenderingHints.KEY_INTERPOLATION, RenderingHints.VALUE_INTERPOLATION_BICUBIC);
        g.setRenderingHint(RenderingHints.KEY_RENDERING, RenderingHints.VALUE_RENDER_QUALITY);
        g.drawImage(src, 0, 0, out.getWidth(), out.getHeight(), null); g.dispose();
        cache = out; cacheScale = dev; cacheFace = face;
        return out;
    }

    @Override protected void paintComponent(Graphics g0) {
        Graphics2D g = (Graphics2D) g0;
        g.setColor(getBackground() == null ? Color.LIGHT_GRAY : getBackground());
        Rectangle clip = g.getClipBounds();
        if (clip == null) clip = new Rectangle(0, 0, getWidth(), getHeight());
        g.fillRect(clip.x, clip.y, clip.width, clip.height);
        double s = scale(), ox = ox();
        double dev = Math.max(1, g.getTransform().getScaleX());
        BufferedImage img = scaledFace(dev);
        int fw = (int) Math.round(face.getWidth() * s), fh = (int) Math.round(face.getHeight() * s);
        g.drawImage(img, (int) ox, 0, fw, fh, null);
        // ecran : afficheur a cristaux liquides, points sombres sur fond vert gris
        int base = m.lcdBase() - 0xC000; boolean on = m.lcdOn();
        int ink = LCD_INK;
        if (on) {   // le contraste (0 a 31) eclaircit ou fonce les points
            double c = 0.45 + 0.55 * Math.min(1, m.contrast() / 16.0);
            int r = (int) (0xA3 + (0x1B - 0xA3) * c), gg = (int) (0xAA + (0x20 - 0xAA) * c), b = (int) (0x97 + (0x1B - 0x97) * c);
            ink = r << 16 | gg << 8 | b;
        }
        int ver = m.lcdVersion, win = m.expoWindow;
        for (int y = 0; y < 64; y++) for (int xb = 0; xb < 16; xb++) {
            int v = on ? m.ram[base + y * 16 + xb] & 255 : 0;
            shown[y * 16 + xb] = (byte) v;
            if (gray && on && win > 0) {
                for (int i = 0; i < 8; i++) lcd.setRGB(xb * 8 + i, y, mix(LCD_BG, ink, Math.min(1.0, m.expoSum[y * 128 + xb * 8 + i] / (double) win)));
            } else for (int i = 0; i < 8; i++) lcd.setRGB(xb * 8 + i, y, !on ? LCD_OFF : ((v >> (7 - i)) & 1) != 0 ? ink : LCD_BG);
        }
        shownVersion = ver;
        shownState = (on ? 1 : 0) | m.contrast() << 1 | base << 8;
        if (!on) for (int i = 0; i < 1024; i++) shown[i] = m.ram[base + i];
        g.setRenderingHint(RenderingHints.KEY_INTERPOLATION, RenderingHints.VALUE_INTERPOLATION_NEAREST_NEIGHBOR);
        // comme sur la vraie calculatrice, les points ne vont pas jusqu'au bord de la vitre :
        // une marge vide de MARGE points entoure les 128 x 64 points de l'afficheur
        double ux = LCD.width / (128.0 + 2 * MARGE), uy = LCD.height / (64.0 + 2 * MARGE);
        g.setColor(new Color(on ? LCD_BG : LCD_OFF));
        g.fillRect((int) (ox + LCD.x * s), (int) (LCD.y * s), (int) (LCD.width * s), (int) (LCD.height * s));
        int ix = (int) Math.round(ox + (LCD.x + MARGE * ux) * s), iy = (int) Math.round((LCD.y + MARGE * uy) * s);
        int iw = (int) Math.round(ox + (LCD.x + (128 + MARGE) * ux) * s) - ix, ih = (int) Math.round((LCD.y + (64 + MARGE) * uy) * s) - iy;
        g.drawImage(lcd, ix, iy, iw, ih, null);
        g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
        boolean col = isColor();
        for (int i = 0; i < KEYS.length; i++) {
            boolean d = isDown(i);
            if (!d && i != hover && !showZones) continue;
            int kx = (Integer) KEYS[i][3], ky = (Integer) KEYS[i][4], kw = (Integer) KEYS[i][5], kh = (Integer) KEYS[i][6];
            Shape r = new java.awt.geom.RoundRectangle2D.Double(ox + kx * s, ky * s, kw * s, kh * s, 14 * s, 14 * s);
            if (d) { g.setColor(latched[i] ? new Color(255, 140, 0, 120) : col ? new Color(0, 0, 0, 110) : new Color(0, 90, 255, 90)); g.fill(r); }
            g.setColor(d ? (col ? new Color(255, 255, 255, 200) : new Color(0, 60, 200)) : col ? new Color(255, 255, 255, 150) : new Color(0, 120, 255, 160));
            g.setStroke(new BasicStroke(2f)); g.draw(r);
        }
    }
}
