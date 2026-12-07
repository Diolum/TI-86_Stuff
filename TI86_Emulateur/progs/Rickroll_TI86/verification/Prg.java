import fr.diolum.ti86.*;
import java.awt.image.BufferedImage;
import java.io.*;
import java.nio.file.*;
import java.util.*;
import javax.imageio.ImageIO;

/** Pilote une ROM de la TI-86 sans fenetre : touches, envoi de fichiers par le cable, captures d'ecran.
 *  Usage : Prg rom prefixe "commande; commande; ..."
 *  on S | wait S | key NOM [S] | tap NOM... | hold NOM | rel NOM | shot NOM | send FICHIER
 *  peek ADR N (memoire vue par le processeur) | peekr ADR N (RAM, adresse physique depuis son debut)
 *  dump FICHIER ADR TAILLE (en hexadecimal, memoire vue par le processeur) | find TEXTE (dans la RAM)
 *  regs | cyc (temps ecoule) | until ADR S (avance d'au moins une instruction, jusqu'a PC = ADR ou S secondes)
 *  video DOSSIER S IPS (captures a intervalles reguliers) */
public class Prg {
    static TI86 m; static String prefix; static LinkPeer peer;
    static final Object[][] KEYS = {
        {"F1",6,4},{"F2",6,3},{"F3",6,2},{"F4",6,1},{"F5",6,0},{"UP",0,3},{"DOWN",0,0},{"LEFT",0,1},{"RIGHT",0,2},
        {"2ND",6,5},{"EXIT",6,6},{"MORE",6,7},{"ALPHA",5,7},{"XVAR",4,7},{"DEL",3,7},{"GRAPH",5,6},{"TABLE",4,6},{"PRGM",3,6},
        {"CUSTOM",2,6},{"CLEAR",1,6},{"LOG",5,5},{"SIN",4,5},{"COS",3,5},{"TAN",2,5},{"POW",1,5},{"LN",5,4},{"EE",4,4},
        {"LPAR",3,4},{"RPAR",2,4},{"DIV",1,4},{"X2",5,3},{"7",4,3},{"8",3,3},{"9",2,3},{"MUL",1,3},{"COMMA",5,2},{"4",4,2},
        {"5",3,2},{"6",2,2},{"MINUS",1,2},{"STO",5,1},{"1",4,1},{"2",3,1},{"3",2,1},{"PLUS",1,1},{"0",4,0},{"DOT",3,0},
        {"NEG",2,0},{"ENTER",1,0}};
    static int[] key(String n) { for (Object[] k : KEYS) if (((String) k[0]).equalsIgnoreCase(n)) return new int[]{(Integer) k[1], (Integer) k[2]}; throw new RuntimeException("touche " + n); }
    static void run(double s) { long c = m.cpu.cycles + (long) (s * TI86.CLOCK); while (m.cpu.cycles < c) m.step(); }
    static int rgb(double f) {
        int bg = 0xA3AA97, ink = 0x1B201B;
        int r = (int) Math.round((bg >> 16) + (((ink >> 16) & 255) - (bg >> 16)) * f), g = (int) Math.round(((bg >> 8) & 255) + (((ink >> 8) & 255) - ((bg >> 8) & 255)) * f), b = (int) Math.round((bg & 255) + ((ink & 255) - (bg & 255)) * f);
        return r << 16 | g << 8 | b;
    }
    static BufferedImage image(int z) {
        BufferedImage img = new BufferedImage(128 * z, 64 * z, BufferedImage.TYPE_INT_RGB);
        for (int y = 0; y < 64; y++) for (int x = 0; x < 128; x++) {
            int c = m.lcdOn() ? rgb(m.lcdLevel(x, y)) : 0x979D8B;
            for (int j = 0; j < z; j++) for (int i = 0; i < z; i++) img.setRGB(x * z + i, y * z + j, c);
        }
        return img;
    }
    static void tap(String n, double s) {
        if (n.equalsIgnoreCase("ON")) { m.setOn(true); run(s); m.setOn(false); run(0.15); return; }
        int[] k = key(n); m.setKey(k[0], k[1], true); run(s); m.setKey(k[0], k[1], false); run(0.15);
    }
    public static void main(String[] a) throws Exception {
        m = new TI86(); m.loadRom(new File(a[0])); m.reset();
        prefix = a[1];
        Map<String, Integer> vids = new HashMap<>();
        for (String cmd : a[2].split(";")) {
            String[] p = cmd.trim().split("\\s+");
            if (p[0].isEmpty()) continue;
            switch (p[0]) {
                case "on": m.setOn(true); run(Double.parseDouble(p[1])); m.setOn(false); break;
                case "wait": run(Double.parseDouble(p[1])); break;
                case "key": tap(p[1], p.length > 2 ? Double.parseDouble(p[2]) : 0.08); break;
                case "tap": for (int i = 1; i < p.length; i++) tap(p[i], 0.08); break;
                case "hold": { int[] k = key(p[1]); m.setKey(k[0], k[1], true); break; }
                case "rel": { int[] k = key(p[1]); m.setKey(k[0], k[1], false); break; }
                case "shot": ImageIO.write(image(4), "png", new File(prefix + p[1] + ".png")); break;
                case "send": {
                    if (peer == null) { peer = new LinkPeer(m); m.peer = peer;
                        peer.ui = new LinkPeer.Listener() {
                            public void log(String l) { System.out.println("  cable : " + l); }
                            public void progress(int d, int t, String w) { }
                            public void received(TIFile.Var v) { }
                            public void screen(byte[] lcd) { }
                            public void finished(String msg) { System.out.println("  cable : " + msg); }
                        }; }
                    List<TIFile.Var> vs = TIFile.read(new File(p[1]));
                    peer.sendVars(vs, p.length > 2 ? Integer.parseInt(p[2]) : 2);
                    long lim = m.cpu.cycles + 120L * TI86.CLOCK;
                    run(0.05);
                    while (peer.busy() && m.cpu.cycles < lim) run(0.05);
                    System.out.println("envoi " + p[1] + (peer.busy() ? " : pas fini" : " : fini"));
                    break;
                }
                case "peek": {
                    int ad = Integer.parseInt(p[1], 16), n = Integer.parseInt(p[2]); StringBuilder sb = new StringBuilder();
                    for (int i = 0; i < n; i++) sb.append(String.format("%02X ", m.peek(ad + i)));
                    System.out.println(String.format("%04X: ", ad) + sb); break;
                }
                case "dump": {
                    int ad = Integer.parseInt(p[2], 16), n = Integer.parseInt(p[3], 16); byte[] o = new byte[n];
                    for (int i = 0; i < n; i++) o[i] = (byte) m.peek(ad + i);
                    java.nio.file.Files.write(new File(prefix + p[1]).toPath(), o); break;
                }
                case "cyc": System.out.printf("t = %.3f s%n", m.cpu.cycles / (double) TI86.CLOCK); break;
                case "peekr": {
                    int ad = Integer.parseInt(p[1], 16), n = Integer.parseInt(p[2]); StringBuilder sb = new StringBuilder();
                    for (int i = 0; i < n; i++) sb.append(String.format("%02X ", m.peekPhys(0x40000 + ad + i)));
                    System.out.println(String.format("RAM %05X: ", ad) + sb); break;
                }
                case "until": {
                    int ad = Integer.parseInt(p[1], 16); long lim = m.cpu.cycles + (long) (Double.parseDouble(p[2]) * TI86.CLOCK);
                    do m.step(); while (m.cpu.PC != ad && m.cpu.cycles < lim);
                    System.out.println(m.cpu.PC == ad ? String.format("arrive en %04X", ad) : String.format("pas arrive en %04X", ad)); break;
                }
                case "find": {
                    byte[] t = p[1].getBytes("ISO-8859-1"); int hits = 0;
                    for (int k = 0; k < 0x20000 - 16 && hits < 6; k++) {
                        boolean ok = true, okr = true;
                        for (int i = 0; i < t.length; i++) { int v = m.peekPhys(0x40000 + k + i); if (v != (t[i] & 255)) ok = false; if (v != (t[t.length - 1 - i] & 255)) okr = false; }
                        if (ok || okr) { System.out.printf("%s trouve en RAM %05X%s%n", p[1], k, ok ? "" : " (a l'envers)"); hits++; }
                    }
                    if (hits == 0) System.out.println(p[1] + " absent de la RAM"); break;
                }
                case "regs": System.out.printf("PC=%04X SP=%04X p5=%02X p6=%02X IY=%04X AF=%04X BC=%04X DE=%04X HL=%04X IX=%04X%n", m.cpu.PC, m.cpu.SP, m.in(5), m.in(6), m.cpu.IY, m.cpu.AF(), m.cpu.BC(), m.cpu.DE(), m.cpu.HL(), m.cpu.IX); break;
                case "video": {
                    double s = Double.parseDouble(p[2]); int ips = Integer.parseInt(p[3]); int n = (int) Math.round(s * ips);
                    new File(prefix + p[1]).mkdirs(); int d0 = vids.getOrDefault(p[1], 0);
                    for (int i = 0; i < n; i++) { run(1.0 / ips); ImageIO.write(image(3), "png", new File(String.format("%s%s/%05d.png", prefix, p[1], d0 + i))); }
                    vids.put(p[1], d0 + n); break;
                }
                default: throw new RuntimeException("commande " + p[0]);
            }
        }
    }
}
