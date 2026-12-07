package fr.diolum.ti86;

import java.io.*;
import java.nio.charset.StandardCharsets;
import java.util.*;

/**
 * Fichiers de la TI-86 : variables (.86p, .86s, .86l...), groupes, sauvegarde complète (.86b),
 * et blocs destinés au chargeur flash du prototype (.86u au format Intel HEX, ou image .rom / .bin).
 *
 * Fichier de variables : « **TI86** », 1Ah 0Ah 00h, 42 octets de commentaire, taille des données (2 octets),
 * puis chaque variable : 0Ch 00h, taille, type, longueur du nom, nom sur 8 octets, taille, données ;
 * enfin la somme des octets des données sur 16 bits. Une sauvegarde complète a un en-tête de 9 octets
 * (taille du bloc 1, type 1Dh, tailles des blocs 2 à 4), puis chaque bloc précédé de sa taille.
 */
public final class TIFile {
    public static final byte[] SIG = "**TI86**".getBytes(StandardCharsets.ISO_8859_1);

    /** Une variable telle qu'elle voyage sur le câble. */
    public static final class Var {
        public int type;
        public byte[] name = new byte[0];      // sans les espaces de remplissage
        public byte[] data = new byte[0];      // contenu, tel qu'il est rangé dans la calculatrice
        public byte[][] blocks;                // sauvegarde complète : quatre blocs
        public boolean backup() { return blocks != null; }
        public String nameText() {
            if (backup()) return "sauvegarde";
            StringBuilder b = new StringBuilder();
            for (byte x : name) { int c = x & 255; b.append(c >= 32 && c < 127 ? (char) c : c == 0xC1 ? 'θ' : '?'); }
            return b.toString();
        }
        public int size() { if (!backup()) return data.length; int n = 0; for (byte[] k : blocks) n += k.length; return n; }
        /** En-tête du paquet de variable : 12 octets, ou 9 pour une sauvegarde complète. */
        public byte[] header() {
            if (backup()) return new byte[]{lo(blocks[0].length), hi(blocks[0].length), 0x1D,
                lo(blocks[1].length), hi(blocks[1].length), lo(blocks[2].length), hi(blocks[2].length), lo(blocks[3].length), hi(blocks[3].length)};
            byte[] h = new byte[12];
            h[0] = lo(data.length); h[1] = hi(data.length); h[2] = (byte) type; h[3] = (byte) name.length;
            for (int i = 0; i < 8; i++) h[4 + i] = i < name.length ? name[i] : 0x20;
            return h;
        }
        /** Relit un en-tête reçu (12 octets ou 9). */
        public static Var fromHeader(byte[] h) {
            Var v = new Var();
            if (h.length >= 3 && (h[2] & 255) == 0x1D && h.length == 9) {
                v.type = 0x1D; v.blocks = new byte[][]{new byte[u16(h, 0)], new byte[u16(h, 3)], new byte[u16(h, 5)], new byte[u16(h, 7)]};
                return v;
            }
            v.type = h[2] & 255;
            int n = Math.min(h[3] & 255, Math.max(0, h.length - 4));
            v.name = Arrays.copyOfRange(h, 4, 4 + n);
            v.data = new byte[u16(h, 0)];
            return v;
        }
    }

    /** Un bloc de 256 octets pour le chargeur flash : page de la ROM et adresse dans la fenêtre 4000h à 7FFFh. */
    public static final class Block {
        public int page, addr;
        public byte[] data = new byte[256];
    }

    static byte lo(int v) { return (byte) v; }
    static byte hi(int v) { return (byte) (v >> 8); }
    static int u16(byte[] b, int o) { return (b[o] & 255) | (b[o + 1] & 255) << 8; }

    // ------------------------------------------------------------------ lecture
    public static List<Var> read(File f) throws IOException {
        byte[] b = TI86.readAll(f);
        if (b.length < 57 || !Arrays.equals(Arrays.copyOf(b, 8), SIG)) throw new IOException(f.getName() + " : ce n'est pas un fichier de TI-86 (signature **TI86** absente)");
        int len = u16(b, 53), p = 55, end = Math.min(b.length, 55 + len);
        List<Var> out = new ArrayList<>();
        while (p + 4 <= end) {
            int hl = u16(b, p);
            if (hl == 9 && (b[p + 4] & 255) == 0x1D) {               // sauvegarde complète
                Var v = new Var(); v.type = 0x1D; v.blocks = new byte[4][];
                int q = p + 11;
                for (int k = 0; k < 4; k++) {
                    int n = u16(b, q); q += 2;
                    v.blocks[k] = Arrays.copyOfRange(b, q, q + n); q += n;
                }
                out.add(v); p = q; continue;
            }
            if (hl < 4 || hl > 16) throw new IOException(f.getName() + " : en-tête de variable inattendu (" + hl + " octets)");
            int n = u16(b, p + 2);
            Var v = new Var();
            v.type = b[p + 4] & 255;
            int nl = Math.min(b[p + 5] & 255, 8);
            v.name = Arrays.copyOfRange(b, p + 6, p + 6 + nl);
            int q = p + 2 + hl;
            q += 2;                                                     // taille répétée
            v.data = Arrays.copyOfRange(b, q, q + n);
            out.add(v);
            p = q + n;
        }
        if (out.isEmpty()) throw new IOException(f.getName() + " : aucune variable dans le fichier");
        return out;
    }

    // ------------------------------------------------------------------ écriture
    public static void write(File f, List<Var> vars, String comment) throws IOException {
        ByteArrayOutputStream d = new ByteArrayOutputStream();
        for (Var v : vars) {
            if (v.backup()) {
                byte[] h = v.header();
                d.write(9); d.write(0); d.write(h, 0, 9);
                for (byte[] k : v.blocks) { d.write(lo(k.length)); d.write(hi(k.length)); d.write(k, 0, k.length); }
                continue;
            }
            byte[] h = v.header();
            d.write(0x0C); d.write(0);
            d.write(h, 0, 12);
            d.write(lo(v.data.length)); d.write(hi(v.data.length));
            d.write(v.data, 0, v.data.length);
        }
        byte[] data = d.toByteArray();
        try (OutputStream o = new BufferedOutputStream(new FileOutputStream(f))) {
            o.write(SIG); o.write(new byte[]{0x1A, 0x0A, 0x00});
            byte[] c = new byte[42];
            byte[] cc = comment.getBytes(StandardCharsets.ISO_8859_1);
            System.arraycopy(cc, 0, c, 0, Math.min(42, cc.length));
            o.write(c);
            o.write(lo(data.length)); o.write(hi(data.length));
            o.write(data);
            int s = 0; for (byte x : data) s += x & 255;
            o.write(lo(s)); o.write(hi(s));
        }
    }

    /** Extension usuelle d'après le type de la variable. */
    public static String ext(int type) {
        switch (type) {
            case 0x00: return "86n";
            case 0x01: return "86c";
            case 0x02: case 0x03: return "86v";
            case 0x04: case 0x05: return "86l";
            case 0x06: case 0x07: return "86m";
            case 0x08: case 0x09: return "86k";
            case 0x0A: return "86e";
            case 0x0C: return "86s";
            case 0x0D: return "86d";
            case 0x0E: return "86i";
            case 0x12: return "86p";
            case 0x17: case 0x18: case 0x19: case 0x1A: case 0x1B: return "86w";
            case 0x1D: return "86b";
            default: return "86g";
        }
    }
    public static String typeName(int type) {
        String[] t = {"réel", "complexe", "vecteur réel", "vecteur complexe", "liste réelle", "liste complexe", "matrice réelle",
            "matrice complexe", "constante réelle", "constante complexe", "équation", "type 0Bh", "chaîne", "base de données graphique",
            "image", "type 0Fh", "type 10h", "type 11h", "programme"};
        if (type < t.length) return t[type];
        if (type >= 0x17 && type <= 0x1A) return "réglages de fenêtre";
        if (type == 0x1B) return "mémoire de zoom";
        if (type == 0x1D) return "sauvegarde complète";
        return String.format("type %02Xh", type);
    }

    /** Nom de fichier sûr pour une variable reçue. */
    public static String fileName(Var v) {
        String n = v.backup() ? "sauvegarde" : v.nameText().replaceAll("[^A-Za-z0-9_]", "_");
        if (n.isEmpty()) n = "variable";
        return n + "." + ext(v.type);
    }

    // ------------------------------------------------------------------ chargeur flash
    /**
     * Blocs à écrire par le chargeur flash. Un fichier Intel HEX (.86u, .hex, avec ou sans en-tête binaire devant
     * la première ligne « : ») donne ses données page par page (enregistrement 02h = numéro de page, comme dans
     * les fichiers de mise à jour des calculatrices TI) ; une image binaire (.rom, .bin) est découpée en pages
     * de 16 Ko à partir de la page 0. Les octets absents d'un bloc sont repris de la ROM actuelle.
     */
    public static List<Block> readFlash(File f, byte[] currentRom, boolean onlyChanged) throws IOException {
        byte[] b = TI86.readAll(f);
        TreeMap<Integer, Integer> bytes = new TreeMap<>();      // adresse physique -> octet
        int colon = -1;
        for (int i = 0; i < Math.min(b.length, 4096); i++) if (b[i] == ':' && (i == 0 || b[i - 1] == '\n' || b[i - 1] == '\r' || i >= 70)) { colon = i; break; }
        boolean hex = colon >= 0 && (f.getName().toLowerCase().endsWith(".86u") || f.getName().toLowerCase().endsWith(".hex") || colon == 0 || startsWith(b, "**TIFL**"));
        if (hex) {
            String txt = new String(b, colon, b.length - colon, StandardCharsets.ISO_8859_1);
            int page = 0;
            for (String line : txt.split("[\\r\\n]+")) {
                line = line.trim();
                if (!line.startsWith(":") || line.length() < 11) continue;
                int n = Integer.parseInt(line.substring(1, 3), 16), a = Integer.parseInt(line.substring(3, 7), 16), t = Integer.parseInt(line.substring(7, 9), 16);
                if (t == 1) break;
                if (t == 2) { page = Integer.parseInt(line.substring(9, 13), 16) & 0x0F; continue; }
                if (t != 0) continue;
                for (int i = 0; i < n; i++) {
                    int v = Integer.parseInt(line.substring(9 + 2 * i, 11 + 2 * i), 16);
                    int off = (a + i) & 0x3FFF;
                    bytes.put(page * 0x4000 + off, v);
                }
            }
            if (bytes.isEmpty()) throw new IOException(f.getName() + " : aucune donnée Intel HEX");
        } else {
            if (b.length < 256) throw new IOException(f.getName() + " : fichier trop court pour une image de ROM");
            for (int i = 0; i < Math.min(b.length, TI86.ROM_SIZE); i++) bytes.put(i, b[i] & 255);
        }
        List<Block> out = new ArrayList<>();
        int last = -1;
        for (int k : bytes.keySet()) {
            int sec = k >> 8;
            if (sec == last) continue;
            last = sec;
            Block bl = new Block();
            bl.page = sec >> 6; bl.addr = 0x4000 | ((sec << 8) & 0x3FFF);
            boolean diff = false;
            for (int i = 0; i < 256; i++) {
                int phys = (sec << 8) + i;
                Integer v = bytes.get(phys);
                int cur = currentRom != null && phys < currentRom.length ? currentRom[phys] & 255 : 0xFF;
                int x = v != null ? v : cur;
                bl.data[i] = (byte) x;
                if (x != cur) diff = true;
            }
            if (!onlyChanged || diff) out.add(bl);
        }
        return out;
    }
    static boolean startsWith(byte[] b, String s) {
        if (b.length < s.length()) return false;
        for (int i = 0; i < s.length(); i++) if (b[i] != s.charAt(i)) return false;
        return true;
    }
    /** Le fichier est-il destiné au chargeur flash ? */
    public static boolean isFlash(File f) {
        String n = f.getName().toLowerCase();
        return n.endsWith(".86u") || n.endsWith(".hex") || n.endsWith(".rom") || n.endsWith(".bin");
    }
}
