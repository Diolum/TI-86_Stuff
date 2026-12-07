package fr.diolum.ti86;

import java.util.concurrent.CopyOnWriteArrayList;

/**
 * Le câble du port link : deux fils tenus au niveau haut par des résistances de rappel.
 * Chaque appareil branché peut tirer un fil à la masse, aucun ne peut le pousser vers le haut :
 * un fil est donc haut seulement si personne ne le tire.
 */
public final class LinkCable {
    /** Un appareil branché sur le câble. */
    public interface End {
        boolean pullsRed();
        boolean pullsWhite();
    }

    private final CopyOnWriteArrayList<End> ends = new CopyOnWriteArrayList<>();

    public void attach(End e) { if (!ends.contains(e)) ends.add(e); }
    public void detach(End e) { ends.remove(e); }
    public int count() { return ends.size(); }

    /** Niveau du fil rouge : vrai au repos. */
    public boolean red() { for (End e : ends) if (e.pullsRed()) return false; return true; }
    /** Niveau du fil blanc : vrai au repos. */
    public boolean white() { for (End e : ends) if (e.pullsWhite()) return false; return true; }
    /** Bit 0 : rouge au repos, bit 1 : blanc au repos. */
    public int levels() { return (red() ? 1 : 0) | (white() ? 2 : 0); }
}
