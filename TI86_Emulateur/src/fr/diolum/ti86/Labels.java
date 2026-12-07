package fr.diolum.ti86;

import java.io.*;
import java.nio.charset.StandardCharsets;
import java.util.*;

/**
 * Noms et commentaires du code : un fichier d'etiquettes par ROM, reconnu par la somme CRC32.
 * Lignes : "CRC xxxxxxxx", "RELAIS aaaa bbbb", "R ooooo texte" (adresse dans la ROM),
 * "M aaaa nom" (case de memoire vue par le processeur), "U ooooo texte" (note de l'utilisateur).
 */
public final class Labels {
    public final Map<Integer, String> rom = new HashMap<>();
    public final Map<Integer, String> mem = new HashMap<>();
    public final Map<Integer, String> user = new TreeMap<>();
    public int[] relays = new int[0];
    public String source = "aucune";
    public File userFile;

    /** Charge les etiquettes livrees si la ROM est la ROM prototype etudiee. */
    public void loadFor(long crc, File romFile) {
        rom.clear(); mem.clear(); user.clear(); relays = new int[0]; source = "aucune";
        try (InputStream in = Labels.class.getResourceAsStream("prototype_v16.labels")) {
            if (in != null) {
                List<String> lines = readLines(in);
                long c = -1;
                for (String l : lines) if (l.startsWith("CRC ")) c = Long.parseLong(l.substring(4).trim(), 16);
                if (c == crc) { parse(lines, false); source = "ROM prototype ti86v16 (wiki TI86_wiki)"; }
            }
        } catch (IOException ignored) { }
        userFile = romFile == null ? null : new File(romFile.getPath() + ".labels.txt");
        if (userFile != null && userFile.exists()) {
            try (InputStream in = new FileInputStream(userFile)) { parse(readLines(in), true); } catch (IOException ignored) { }
        }
        Disasm.relays = relays;
    }
    public void loadFile(File f) throws IOException {
        try (InputStream in = new FileInputStream(f)) { parse(readLines(in), false); }
        source = f.getName(); Disasm.relays = relays;
    }
    private void parse(List<String> lines, boolean asUser) {
        for (String l : lines) {
            l = l.trim();
            if (l.isEmpty() || l.startsWith("#")) continue;
            String[] p = l.split(" ", 3);
            try {
                switch (p[0]) {
                    case "RELAIS": {
                        int[] r = new int[p.length - 1];
                        String[] q = l.substring(7).trim().split("\\s+"); r = new int[q.length];
                        for (int i = 0; i < q.length; i++) r[i] = Integer.parseInt(q[i], 16);
                        relays = r; break;
                    }
                    case "R": rom.put(Integer.parseInt(p[1], 16), p.length > 2 ? p[2] : ""); break;
                    case "M": mem.put(Integer.parseInt(p[1], 16), p.length > 2 ? p[2] : ""); break;
                    case "U": user.put(Integer.parseInt(p[1], 16), p.length > 2 ? p[2] : ""); break;
                    default:
                }
            } catch (RuntimeException ignored) { }
        }
    }
    public void saveUser() throws IOException {
        if (userFile == null) return;
        try (Writer w = new OutputStreamWriter(new FileOutputStream(userFile), StandardCharsets.UTF_8)) {
            w.write("# Notes de l'utilisateur, par adresse physique (0 a 3FFFFh : ROM, 40000h a 5FFFFh : RAM)\n");
            for (Map.Entry<Integer, String> e : user.entrySet()) w.write(String.format("U %05X %s%n", e.getKey(), e.getValue()));
        }
    }
    /** Commentaire d'une adresse physique : note de l'utilisateur, sinon role connu. */
    public String comment(int phys) {
        String u = user.get(phys);
        if (u != null) return u;
        return rom.get(phys);
    }
    static List<String> readLines(InputStream in) throws IOException {
        BufferedReader r = new BufferedReader(new InputStreamReader(in, StandardCharsets.UTF_8));
        List<String> out = new ArrayList<>(); String l;
        while ((l = r.readLine()) != null) out.add(l);
        return out;
    }
}
