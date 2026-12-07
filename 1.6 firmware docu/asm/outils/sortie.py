"""Génère les listings typés, la carte de la ROM, la carte de la RAM, les drapeaux, la table des appels et l'index des routines."""
import sys, os, re, json, collections, bisect
sys.path.insert(0, '.')
from modele import *
from tables import tab_lines
from roles import ROLES, ENTRYNOTE
W = 'sortie/'
PORTN = {0: "adresse de la mémoire d'écran", 1: 'clavier', 2: 'contraste', 3: 'interruptions, touche ON, écran', 4: 'alimentation et horloge', 5: 'page en 4000h', 6: 'page en 8000h', 7: 'port link'}
# notes sur les cases de RAM établies par l'analyse (les noms commençant par _ viennent des fichiers TI)
NOTE = {0xC005: 'code de la touche courante (aussi écrit par la commande link 87h)', 0xC007: 'second octet de touche (touche étendue)', 0xC008: 'contraste courant, 0 à 1Fh',
 0xC1A7: 'contexte courant, adresse 1 : traitement de la touche', 0xC1A9: 'contexte courant, adresse 2 : première étape de sortie', 0xC1AB: 'contexte courant, adresse 3 : seconde étape de sortie',
 0xC1AD: 'contexte courant, adresse 4', 0xC1AF: "contexte courant, adresse 5 : appelée à l'affichage d'une erreur", 0xC1B1: 'contexte courant, adresse 6 : appelée par la boucle principale sur demande',
 0xC1B3: 'page de ROM des six routines du contexte courant', 0xC1B4: 'numéro du contexte courant',
 0xC33B: "état du link (sauvé et restauré autour d'un échange)", 0xC33D: 'link : identifiant de machine du paquet', 0xC33E: 'link : commande du paquet', 0xC33F: 'link : longueur du paquet (2 octets)', 0xC341: 'link : somme de contrôle en cours (2 octets)',
 0xC345: 'link : octet de donnée pour un paquet court', 0xC346: 'link : en-tête de variable, taille (2 octets)', 0xC348: 'link : en-tête de variable, type puis nom', 0xC352: "link : copie de l'en-tête du paquet", 0xC35C: 'link : bloc de 32 octets échangé par les commandes 47h et 74h',
 0xC381: "numéro de l'erreur en cours", 0xC382: "pointeur de pile du filet d'erreur en place", 0xC390: "sauvegarde de BC pendant le retrait d'un filet d'erreur",
 0xD28B: "base de la première pile interne (profondeur sauvée par le filet d'erreur)", 0xD28D: 'sommet de la première pile interne', 0xD28F: 'base de la seconde pile interne', 0xD291: 'sommet de la seconde pile interne',
 0xD298: 'fin (adresse basse) de la table des variables, en page RAM 7', 0xD29B: 'début de recherche pour les variables temporaires (nom en $)',
 0xD2FD: "somme de contrôle de la routine utilisateur d'interruption", 0xD2FE: 'routine utilisateur appelée à chaque interruption', 0xD3C7: 'routine utilisateur du port link (voir chapitre 17)', 0xD490: 'routine utilisateur appelée au réveil (voir chapitre 17)', 0xD559: "routine utilisateur appelée à l'extinction (voir chapitre 17)",
 0xD623: "numéro de la fonction demandée à un module assembleur (_asap_ind dans l'exemple de TI)",
 0xFC00: "mémoire de l'écran, 1024 octets jusqu'à FFFFh"}
NOTE.update({0xCF21: 'styles des équations du mode paramétrique, deux par octet', 0xCF53: 'styles des équations du mode polaire, deux par octet'})
NOTE.update({0xCEC0: 'compteur des motifs de hachure (0 à 3), FFh au début de chaque retracé', 0xCEC6: 'style de l\'équation en cours de tracé (0 trait à 6 points)', 0xCEEF: 'styles des équations du mode fonction, deux par octet', 0xC559: 'numéro de l\'équation en cours de tracé', 0xC56F: 'colonne du point en cours de tracé ou de trace', 0xD1AA: 'élément de liste pris pour le tracé en cours', 0xD1AC: 'nombre d\'éléments des listes de l\'équation tracée'})
NOTE.update({0xC814: 'adresse des données de la variable x pendant le tracé (04:7DFAh)', 0xC81A: 'adresse des données de la variable y pendant le tracé (04:7DFAh)', 0xC820: 'adresse des données du paramètre du tracé : x, θ ou t (04:7DCEh)', 0xC8E3: 'valeur gardée du paramètre du tracé (04:43BBh)', 0xC806: 'EStep', 0xC7FC: 'fldRes', 0xC7F2: 'dTime', 0xC810: 'nombre d\'équations du mode des équations différentielles', 0xC9DF: 'base des tranches de 10 octets lues par les routines 05:67EEh à 05:697Eh (solveur, équations différentielles)'})
NOTE.update({0xC7ED: 'axe horizontal du tracé sans champ (FldOff) et de EXPLR : 0 pour t, 1n pour Qn (00:19E8h)', 0xC7EE: 'axe vertical du tracé sans champ et de EXPLR (00:1A00h)', 0xC7EF: 'solution de l\'axe vertical du champ de pentes, 1n pour Qn', 0xC7F0: 'solution de l\'axe horizontal du champ de directions', 0xC7F1: 'solution de l\'axe vertical du champ de directions', 0xC7CF: 'yMin du mode des équations différentielles (05:4EA8h)', 0xC7D9: 'yMax du mode des équations différentielles (05:4CD2h)', 0xCECE: 'EXPLR : axe horizontal du point choisi, sa coordonnée en CECFh (0A:6207h, 03:4E81h)', 0xCED9: 'EXPLR : axe vertical du point choisi, sa coordonnée en CEDAh (0A:6207h, 03:4E8Fh)'})
NOTE.update({0xD621: 'bas de la zone des applications installées, qui descend depuis FA70h', 0xD2EB: 'haut de la zone des applications installées (FA70h)', 0xD6D8: 'nom de l\'application de l\'emplacement 1', 0xD6E1: 'nom de l\'application de l\'emplacement 2', 0xD6EA: 'nom de l\'application de l\'emplacement 3', 0xD6FC: 'nom du programme présent dans la zone d\'exécution D748h', 0xD66C: 'case de l\'application 1 dans le menu MATH (12 octets)', 0xD678: 'case de l\'application 2 dans le menu MATH', 0xD684: 'case de l\'application 3 dans le menu MATH', 0xD076: 'entrée de la table des variables du programme en cours d\'édition'})
NOTE.update({0xC006: 'copie du dernier code de balayage, lue et remise à zéro par getKy (08:7F06h)'})
NOTE.update({0xD13E: 'nombre de lignes de texte libres : 8, ou 7 quand le menu occupe la dernière ligne ; les coordonnées du graphe s\'écrivent sur la ligne 8 × D13Eh - 7 (04:4814h)', 0xC557: 'colonne du curseur du graphe (04:647Bh)', 0xC56B: 'numéro du tracé statistique suivi par la trace, 0 pour une courbe (08:5EA9h)', 0xC9EE: 'nom de l\'inconnue du graphe du solveur, précédé de sa longueur (04:488Dh)', 0xC555: 'opération en cours sur le graphe : curseur libre, trace, article du menu MATH ou zoom (chapitre 30)'})
NOTE.update({0xC55D: "adresse de xMin du mode courant ; suivent celles de xMax, xScl, yMin, yMax et yScl jusqu'à C568h", 0xC556: 'curseur libre du graphe : ligne, puis colonne en C557h',
  0xC572: "copie de xMin, origine du passage d'une abscisse à une colonne", 0xC57C: 'décalage de la fenêtre en colonnes, 8 de plus ou de moins à chaque décalage de la trace (04:60B6h), 0 après un retracé', 0xC614: 'partie entière de xRes',
  0xC5CE: 'mémoire de zoom : zxMin à zyScl', 0xC588: 'mémoire de zoom : zθMin à zθStep', 0xC5A6: 'mémoire de zoom : ztPlot', 0xC5B0: 'mémoire de zoom : ztMin à ztStep', 0xC60A: 'mémoire de zoom : zxRes',
  0xC63D: 'Δx = (xMax - xMin) / 126', 0xC647: 'Δy = (yMax - yMin) / 62', 0xC651: '1 / Δx arrondi', 0xC65B: '1 / Δy arrondi',
  0xC667: 'format du mode fonction', 0xC6C4: 'format du mode polaire', 0xC721: 'format du mode paramétrique', 0xC77E: 'format du mode des équations différentielles',
  0xC668: 'fenêtre du mode fonction, six nombres', 0xC6E3: 'fenêtre du mode polaire, six nombres', 0xC740: 'fenêtre du mode paramétrique, six nombres', 0xC7B1: 'fenêtre du mode des équations différentielles, six nombres',
  0xC826: 'fenêtre gardée pour ZPREV (six nombres, puis xRes)', 0xC6B8: 'xRes', 0xC6C5: 'θMin', 0xC722: 'tMin (mode paramétrique)', 0xC793: 'tMin (mode des équations différentielles)', 0xC789: 'tPlot', 0xC77F: 'difTol'})
def ramname(x):
    if x in RAMN: return RAMN[x]
    for b in (0xC089, 0xC094, 0xC09F, 0xC0AA, 0xC0B5, 0xC0C0):
        if b <= x < b + 11: return '%s+%d' % (RAMN[b], x - b)
    return None
def fl(d, n):
    nm = FLAGBIT.get((d, n)); by = '/'.join(FLAGBYTE.get(d, []))
    return ('%s (%s)' % (nm, by)) if nm else (by or None)
SEGS = sorted(SEG); SEGSTART = [s[0] for s in SEGS]
GUESS = F.guess
def tname(T):
    o = foff(*T); return label(o) if o in F.code else '%02X:%04X' % T
def ti_float(o):
    b = ROM[o:o + 10]; e = (b[1] | (b[2] << 8)) - 0xFC00; m = ''.join('%02X' % x for x in b[3:10])
    return '%s%s.%se%d' % ('-' if b[0] & 0x80 else '', m[0], m[1:].rstrip('0') or '0', e)
def listing(page):
    out = ['; TI-86, ROM prototype 1.6 avec chargeur flash : page %02X (fichier %05X a %05X)' % (page, page * 0x4000, page * 0x4000 + 0x3FFF),
           '; adresses CPU : %s' % ('0000h à 3FFFh, toujours visible' if page == 0 else '4000h à 7FFFh quand le port 5 vaut %02Xh' % page),
           '; code atteint par le parcours, code non atteint (marqué), et données typées : chaque octet de la page est classé', '']
    o = page * 0x4000; endp = o + 0x4000
    while o < endp:
        a = addr(o)
        if o in F.code:
            l, t, T, end, far = F.code[o]
            if o in F.xref or o in RNAME or o in ENTRY_OF or o in RSTART_SET:
                refs = sorted(F.xref.get(o, ())); ent = ENTRY_OF.get(o, [])
                c = [ROLES[o]] if o in ROLES else []
                if ent: c.append('entrée système ' + ', '.join('%04Xh' % e for e in ent))
                if refs and len(refs) <= 5: c.append('vient de ' + ', '.join('%02X:%04X' % (pageof(x), addr(x)) for x in refs))
                elif refs: c.append('%d références' % len(refs))
                if o in GUESS: c.append('non atteint par le parcours')
                out.append('%s:%s' % (label(o), ('      ; ' + ' ; '.join(c)) if c else ''))
            c = []
            if far: c.append(('appel' if 'EE' in ROM[o + 1:o + 2].hex().upper() else 'saut') + ' inter-pages -> %02X:%04X %s' % (far[0], far[1], RNAME.get(foff(*far), '')))
            m = RX_IO.match(t)
            if m: c.append(('écriture' if m.group(1) == 'OUT' else 'lecture') + ' port %d : %s' % (int(m.group(2), 16), PORTN[int(m.group(2), 16)]))
            m = RX_MEM.search(t)
            if m and not t.startswith(('JP', 'JR', 'DJNZ')):
                x = int(m.group(1), 16)
                if t.startswith('CALL'):
                    if x < 0x8000 and not (x >= 0x4000 and page == 0):
                        tt = foff(0 if x < 0x4000 else page, x)
                        if tt in RNAME: c.append(RNAME[tt])
                elif x >= 0xC000 and ramname(x): c.append(ramname(x))
            if t.startswith(('CALL', 'JP')) and not far and T:
                tt = foff(*T[-1])
                if tt in RNAME and RNAME[tt] not in c: c.append(RNAME[tt])
                elif tt in F.code and F.code[tt][4] and foff(*F.code[tt][4]) in RNAME: c.append('relais vers ' + RNAME[foff(*F.code[tt][4])])
            m = RX_IMM.match(t)
            if m and int(m.group(2), 16) >= 0xC000 and ramname(int(m.group(2), 16)): c.append('adresse de ' + ramname(int(m.group(2), 16)))
            m = RX_IY.match(t)
            if m and fl(int(m.group(3)), int(m.group(2))): c.append(fl(int(m.group(3)), int(m.group(2))))
            out.append('  %04X  %-14s %-22s%s' % (a, ROM[o:o + l].hex(), t, ('; ' + ' ; '.join(c)) if c else '')); o += l
            if end: out.append('')
            continue
        k = bisect.bisect_right(SEGSTART, o) - 1; s = SEGS[k]
        if not (s[0] <= o < s[0] + s[1]):   # opérande d'un relais déjà imprimé avec son CALL
            o += 1; continue
        so, n, ty, d = s
        if ty == 'fill': out.append('  %04X  ds %d, %02Xh            ; remplissage' % (a, n, d))
        elif ty == 'tab': out += tab_lines(so, n, d)
        elif ty == 'text': out.append('  %04X  db "%s"%s' % (a, ROM[so:so + n].rstrip(b'\0').decode('ascii').replace('"', "''"), ',0' if ROM[so + n - 1] == 0 else ''))
        elif ty == 'float': out.append('  %04X  db %s   ; nombre %s' % (a, ','.join('%02Xh' % x for x in ROM[so:so + 10]), ti_float(so)))
        elif ty in ('ptr', 'desc', 'farptr'):
            out.append('; %s' % {'ptr': 'table de pointeurs vers du code', 'desc': 'descripteur de contexte : 6 routines puis 1 octet', 'farptr': 'table de pointeurs lointains (adresse, page)'}[ty])
            step = 3 if ty == 'farptr' else 2
            for i, T in enumerate(d): out.append('  %04X  dw %04Xh%s        ; %s' % (addr(so + i * step), T[1], (', db %02Xh' % T[0]) if ty == 'farptr' else '', ((ENTRYNOTE[so + i * step] + ' : ') if (so + i * step) in ENTRYNOTE else '') + tname(T)))
            if ty == 'desc': out.append('  %04X  db %02Xh' % (addr(so + 12), ROM[so + 12]))
        else:
            for i in range(0, n, 16):
                ch = ROM[so + i:so + min(n, i + 16)]
                out.append('  %04X  db %s' % (addr(so + i), ','.join('%02Xh' % x for x in ch)))
        out.append(''); o = so + n
    return '\n'.join(out) + '\n'
RSTART_SET = set(RSTART)
if __name__ == '__main__':
    os.makedirs(W + 'asm', exist_ok=True); tot = 0
    for p in range(16):
        t = listing(p); open(W + 'asm/page_%02X.asm' % p, 'w').write(t); tot += len(t)
        assert '\u2014' not in t and '\u2013' not in t
    print('listings ecrits :', tot, 'caracteres')
