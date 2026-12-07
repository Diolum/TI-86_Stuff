"""Chapitres générés : carte de la ROM, carte de la RAM, drapeaux, table des appels système, index des routines."""
import sys, os, collections, bisect
sys.path.insert(0, '.')
from modele import *
from sortie import W, NOTE, ramname, PORTN, ti_float, SEGS
ROLE = {0: 'Noyau : démarrage, interruptions, clavier, relais entre pages, registres OP1 à OP6, recherche des variables, adressage absolu de la RAM, gestionnaire d\'erreur',
 1: 'Affichage du texte en grande et petite police, menus et leurs libellés, tables de touches',
 2: 'Calcul de chaque jeton selon le type de ses arguments : opérateurs et fonctions sur réels, complexes, listes, vecteurs et matrices, de 1 à 5 arguments',
 3: 'Exécution des commandes et des programmes : deux grandes tables de sauts, rappel des variables',
 4: 'Graphique : tracé de points et de lignes, copie du tampon graphique, affichage du graphe',
 5: 'Calcul numérique : fMin et fMax, solveur, fnInt, équations différentielles et leurs champs, valeurs propres, interpolation',
 6: 'Écrans de saisie et de résultats : axes, constantes, conditions initiales, SIMULT et POLY, INTERPOLATE, éditeur de programmes, saisie des noms, calculs statistiques',
 7: 'Jetons : table des noms de jetons, passage du texte aux jetons et retour',
 8: 'Régressions statistiques, images et bases graphiques, zooms ZINT et ZFIT, parcours des équations du graphe, blocs en RAM paginée, getKy',
 9: 'Port link (émission, réception, liaison silencieuse) et messages d\'erreur',
 10: 'Fonctions mathématiques flottantes (sinus, logarithme, puissance...) et mise en forme des nombres',
 11: 'Éditeurs à l\'écran : listes, statistiques, tables',
 12: 'Conversions d\'unités, dessins des caractères, éditeurs de matrices, de vecteurs et des équations du graphe, écran du solveur',
 13: 'Table des appels système, puis installateur des extensions',
 14: 'Vide', 15: 'Chargeur flash du prototype, avec sa propre copie des caractères'}
H = lambda x: '%04Xh' % x
def page_stats(p):
    lo, hi = p * 0x4000, (p + 1) * 0x4000; c = collections.Counter()
    for o, v in F.code.items():
        if lo <= o < hi: c['guess' if o in F.guess else 'code'] += v[0]
    for o, n, t, d in SEGS:
        if lo <= o < hi: c[t] += n
    return c
def rom_map():
    L = ['# 21. Carte de la ROM', '', '[Sommaire](README.md) | [Précédent](20_carte_de_la_memoire.md) | [Suivant](22_carte_de_la_ram.md)', '',
         'Chaque octet des 262 144 octets de la ROM est classé. Le code est suivi depuis les points d\'entrée sûrs (vecteurs, relais entre pages, table des appels système, tables de sauts, adresses de reprise confiées au filet d\'erreur, routines de contexte rangées en C1A7h à C1B1h, routines nommées par les menus, sauts contenus dans les enregistrements de touches et d\'écrans de la page 0, adresses passées à un trampoline `JP (HL)`). Ce que ce parcours n\'atteint pas mais qui se désassemble de façon cohérente est rangé à part, comme code non atteint : le chemin qui y mène n\'est pas identifié.', '',
         '## Bilan par page', '', '| Page | Code atteint | Code non atteint | Textes | Tables de pointeurs | Nombres | Tables décrites | Autres données | Remplissage | Rôle |', '|---|---|---|---|---|---|---|---|---|---|']
    T = collections.Counter()
    for p in range(16):
        c = page_stats(p); T.update(c)
        L.append('| %02Xh | %d | %d | %d | %d | %d | %d | %d | %d | %s |' % (p, c['code'], c['guess'], c['text'], c['ptr'] + c['desc'] + c['farptr'], c['float'], c['tab'], c['data'], c['fill'], ROLE[p]))
    L.append('| Total | %d | %d | %d | %d | %d | %d | %d | %d | %d octets |' % (T['code'], T['guess'], T['text'], T['ptr'] + T['desc'] + T['farptr'], T['float'], T['tab'], T['data'], T['fill'], sum(T.values())))
    L += ['', 'Lecture : le code représente %.1f %% de la ROM, le remplissage (octets FFh jamais programmés) %.1f %%, les données %.1f %%.' % (100 * (T['code'] + T['guess']) / N, 100 * T['fill'] / N, 100 * (T['text'] + T['ptr'] + T['desc'] + T['farptr'] + T['float'] + T['tab'] + T['data']) / N), '',
          'Les « tables décrites » sont celles dont la structure est établie et vérifiée : les deux polices de caractères, toutes les tables de jetons de la page 07h, les articles de menu et une partie des définitions de menus de la page 01h, la table des actions de touches de la page 00h, les noms et les facteurs des conversions d\'unités des pages 01h et 0Ch. Les « autres données » sont des tables dont chaque octet est listé dans `asm/`, mais dont la structure n\'est pas décrite champ par champ : une partie des définitions de menus de la page 01h et les coefficients de calcul de la page 0Ah.', '']
    for p in range(16):
        lo, hi = p * 0x4000, (p + 1) * 0x4000
        L += ['## Page %02Xh' % p, '', ROLE[p] + '.', '']
        if p == 14: L += ['Les 16 384 octets valent FFh.', '']; continue
        L += ['| Début | Fin | Taille | Nature | Contenu |', '|---|---|---|---|---|']
        o = lo
        while o < hi:
            if o in F.code:
                s = o; nr = 0; names = []; g = 0; tot = 0
                while o < hi and (o in F.code or F.owner[o] == 2):
                    if o in F.code:
                        v = F.code[o]; ln = v[0]
                        if o in RSTART_SET: nr += 1
                        if o in RNAME and RNAME[o] not in names: names.append(RNAME[o])
                        if o in F.guess: g += ln
                        tot += ln; o += ln
                    else: o += 1
                nat = 'code' if g == 0 else ('code non atteint' if g == tot else 'code, dont %d octets non atteints' % g)
                L.append('| %s | %s | %d | %s | %d routines%s |' % (H(addr(s)), H(addr(o - 1)), o - s, nat, nr, (' : ' + ', '.join('`%s`' % n for n in names[:8]) + (' ...' if len(names) > 8 else '')) if names else ''))
                continue
            k = bisect.bisect_right(SEGSTART2, o) - 1; s0 = SEGS[k]
            if not (s0[0] <= o < s0[0] + s0[1]): o += 1; continue
            # regroupe les segments de données qui se suivent
            s = o; comp = collections.Counter(); sample = None; nt = 0
            while o < hi and o not in F.code:
                k = bisect.bisect_right(SEGSTART2, o) - 1; sg = SEGS[k]
                if not (sg[0] <= o < sg[0] + sg[1]): break
                if sg[2] == 'fill' and sg[1] >= 32 and comp: break
                if sg[2] == 'tab':
                    if comp: break
                    comp['tab'] = sg[1]; tablab = sg[3][1]; o = sg[0] + sg[1]; break
                comp[sg[2]] += sg[1]
                if sg[2] == 'text':
                    nt += 1
                    if sample is None and sg[1] >= 5: sample = ROM[sg[0]:sg[0] + sg[1]].rstrip(b'\\0').decode('ascii')[:24].replace('|', '/').replace('`', "'")
                o = sg[0] + sg[1]
                if sg[2] == 'fill' and sg[1] >= 32: break
            names = {'fill': 'remplissage', 'text': 'textes', 'ptr': 'pointeurs vers du code', 'desc': 'descripteurs de contexte', 'farptr': 'pointeurs lointains', 'float': 'nombres flottants', 'data': 'données'}
            if set(comp) == {'fill'}: nat = 'remplissage'; cont = 'octets %s' % ('FFh' if ROM[s] == 0xFF else '00h')
            elif set(comp) == {'tab'}: nat = 'table'; cont = tablab
            else:
                nat = 'données'; cont = ', '.join('%s %d' % (names[t], n) for t, n in comp.most_common())
                if sample: cont += ' ; premier texte : `%s`' % sample.strip()
            L.append('| %s | %s | %d | %s | %s |' % (H(addr(s)), H(addr(o - 1)), o - s, nat, cont))
        L.append('')
    return '\n'.join(L) + '\n'
SEGSTART2 = [s[0] for s in SEGS]; RSTART_SET = set(RSTART)
def pages_of(S): return ', '.join('%02X' % p for p in sorted({pageof(o) for o in S}))
def ram_map():
    L = ['# 22. Carte de la RAM', '', '[Sommaire](README.md) | [Précédent](21_carte_de_la_rom.md) | [Suivant](23_drapeaux_systeme.md)', '',
         'Toutes les cases de RAM que le code de la ROM désigne par une adresse fixe : %d adresses. Pour chacune, le nombre d\'instructions qui la lisent, qui l\'écrivent, ou qui en prennent l\'adresse (pour parcourir une zone), et les pages de ROM concernées.' % len(RAM), '',
         'Les noms qui commencent par `_` viennent des fichiers d\'en-tête de Texas Instruments. Les notes en clair viennent de l\'analyse du code. Une case sans nom ni note est utilisée, mais son rôle n\'est pas établi.', '',
         'Les accès indirects (par HL, par IX, par la pile) ne sont pas comptés : une zone parcourue par un pointeur n\'apparaît que par son adresse de début.', '']
    zones = [(0x8000, 0xBFFF, 'Fenêtre 8000h à BFFFh : page de RAM choisie par le port 6'), (0xC000, 0xC0FF, 'C000h à C0FFh : clavier, curseur, registres OP1 à OP6'), (0xC100, 0xC3FF, 'C100h à C3FFh : écran texte, état du système, link, erreurs'),
             (0xC400, 0xCFFF, 'C400h à CFFFh : graphique, tampons, fenêtres'), (0xD000, 0xD2FF, 'D000h à D2FFh : éditeurs, pointeurs de mémoire, table des variables'), (0xD300, 0xD747, 'D300h à D747h : routines utilisateur et registres des programmes assembleur'),
             (0xD748, 0xFBFF, 'D748h à FBFFh : programme assembleur en cours, puis pile'), (0xFC00, 0xFFFF, 'FC00h à FFFFh : mémoire de l\'écran')]
    for lo, hi, title in zones:
        cells = sorted(x for x in RAM if lo <= x <= hi)
        if not cells: continue
        L += ['## ' + title, '', '| Adresse | Nom ou note | Lue | Écrite | Adresse prise | Pages |', '|---|---|---|---|---|---|']
        for x in cells:
            r = RAM[x]; nm = ramname(x); note = NOTE.get(x)
            lab = ('`%s`' % nm if nm else '') + ((' : ' if nm else '') + note if note else '')
            L.append('| %s | %s | %d | %d | %d | %s |' % (H(x), lab, len(r['r']), len(r['w']), len(r['a']), pages_of(r['r'] | r['w'] | r['a'])))
        L.append('')
    return '\n'.join(L) + '\n'
FLAGNOTE = {(27, 3): 'petite police limitée à la colonne de `D082h` dans l\'éditeur de listes ([chapitre 32](32_affichage_du_texte.md))', (1, 3): 'dernier résultat affiché en mode défilant : les flèches le décalent ([chapitre 36](36_ecran_de_calcul.md))', (14, 2): 'résultat défilant : lignes cachées en haut', (14, 3): 'résultat défilant : lignes cachées en bas', (14, 4): 'résultat défilant : caractères cachés à gauche', (14, 5): 'résultat défilant : caractères cachés à droite', (29, 5): '`OneVar` : l\'écran des résultats prend le modèle `0Ah` (`06:6FC7h`)', (19, 1): 'une espace est due avant le jeton suivant, au retour des jetons en texte (`07:63A8h`, [chapitre 14](14_ti_basic.md))', (19, 4): 'flèche de conversion lue : ► à écrire après le nom d\'unité suivant (`07:66A9h`, [chapitre 28](28_conversions_d_unites.md))', (19, 6): 'SinR : premier tour, un pivot nul est admis (`08:6BE1h`, [chapitre 33](33_statistiques.md))', (20, 6): '`Shade(` : l\'écart des hachures vient de sa résolution (`04:4555h`, [chapitre 30](30_graphique.md))', (0, 0): 'éléments complexes dans la liste, le vecteur ou la matrice en cours (`16FBh`, `172Dh`, [chapitre 35](35_calcul_selon_les_types.md))', (0, 5): '`Done` à écrire après l\'exécution (`07:4889h`) ; remis par `Outpt(`', (12, 6): 'levé pendant l\'exécution d\'une ligne de l\'écran de calcul (`0A:57DAh`)', (29, 4): 'résultats statistiques à afficher après la commande (`06:6FB6h`)', (1, 2): "une édition est ouverte ([chapitre 38](38_tampon_d_edition.md))",
 (2, 3): 'passage de `ZFIT` : le retracé ne vide pas le tampon ([chapitre 30](30_graphique.md))', (2, 4): 'mode fonction ([chapitre 30](30_graphique.md))', (2, 5): 'mode polaire', (2, 6): 'mode paramétrique', (2, 7): 'mode des équations différentielles',
 (3, 0): 'graphe à retracer avant l\'affichage ([chapitre 30](30_graphique.md))', (4, 7): 'une fenêtre est gardée en `C826h` pour `ZPREV` ([chapitre 30](30_graphique.md))',
 (5, 4): 'mode insertion ([chapitre 38](38_tampon_d_edition.md))', (7, 0): 'une valeur est présente dans OP1', (8, 0): 'mode `dxNDer` : dérivées numériques par `nDer` au lieu de `der1` (`0A:5EB4h`, `02:7131h`)', (15, 0): 'équations différentielles : pas refusé, à recommencer avec un pas plus court (`05:485Ah`, test `05:48F2h`)', (15, 1): 'équations différentielles : courbe arrêtée, plus aucun pas (`05:4BD6h`, tests `05:46D2h`, `04:79FDh`)', (15, 2): 'équations différentielles : pas déjà repris après une erreur de calcul (`05:4BC5h`)', (26, 0): 'champ de pentes, `SlpFld` (`03:40FEh`)', (26, 1): 'champ de directions, `DirFld` (`03:40FAh`)', (26, 2): 'pas de champ, `FldOff` (`03:40DDh`)', (26, 5): 'méthode `Euler` pour les équations différentielles ; à 0, `RK` (`03:40CFh`, `03:40C1h`)', (0, 1): '`eigVl` : valeurs propres seules, sans les vecteurs (`02:5F2Ch`, test `05:6548h`)', (3, 4): 'trace : dernier déplacement vers la gauche (`04:5D44h`), remis pour la droite (`04:5DB3h`)', (7, 1): '`fnInt` en cours : un second `fnInt` ou un `arc` lève ILLEGAL NEST (`05:6BD8h`, `02:6E94h`)', (8, 4): 'la machine s\'est éteinte d\'elle-même, par l\'extinction automatique (`018Dh`)', (15, 4): 'réinstallation silencieuse : le programme d\'une application se réinstalle sans écran d\'accueil (`09:5881h`, [chapitre 40](40_programmes_et_applications.md))', (8, 1): 'graphe tracé depuis l\'écran du solveur : style unique (`04:7A8Ah`), mis en `0C:5D31h`, remis par `07AEh` à l\'ouverture d\'un autre écran', (8, 6): 'le menu `36h` ne propose pas `xStat`, `yStat`, `fStat` ([chapitre 26](26_menus.md))',
 (9, 0): 'les touches prennent leur enregistrement de remplacement : éditeur de programmes, `Input` ([chapitre 5](05_clavier.md))',
 (13, 3): 'un menu s\'ouvre sur place ([chapitre 26](26_menus.md))', (13, 4): 'l\'écran refuse les menus', (13, 7): 'l\'écran traite lui-même `EXIT`',
 (16, 3): 'ajouter ► après le texte de l\'article ([chapitre 26](26_menus.md))', (16, 4): 'espace avant le texte de l\'article ([chapitre 38](38_tampon_d_edition.md))', (16, 5): 'un caractère après le texte de l\'article : espace, ou parenthèse avec le bit 6 (`04C9h`)', (16, 6): 'parenthèse ouvrante au lieu de l\'espace finale',
 (17, 3): 'ouverture d\'un menu de noms : `46AEh` le range dans la pile 1 ([chapitre 26](26_menus.md))', (17, 7): 'seuls les articles au bit 6 sont acceptés : saisie de nom, tracés statistiques ([chapitre 26](26_menus.md))',
 (24, 6): 'les textes écrits sur le graphe vont aussi dans le tampon', (21, 6): 'liaison : se présenter comme une TI-85 (octet d\'appareil 85h, `09:52F0h`)', (25, 0): 'copié dans le bit 6 de `(IY+21)` au début d\'un échange par la liaison', (26, 7): 'colonne négative après un pas vers la gauche (`04:62B3h`) : la colonne de `C56Fh` est prise avec le signe opposé (`04:40B2h`)', (26, 3): 'équation évaluée pour un champ de pentes (`05:4C22h`) ; contrôle FLD-ORDER (`03:7ACEh`)', (26, 4): 'équation évaluée pour un champ de directions (`05:4D62h`)', (26, 6): 'tracé d\'une seule solution par `EXPLR` (`03:4EA0h`) : champ non redessiné, départ au point choisi', (27, 7): 'image du champ `FldPic` à jour (`04:72D2h`) ; remis à 0 quand le graphe est à retracer (`00:00DCh`)', (3, 6): 'x du curseur incalculable : sa valeur n\'est pas écrite sous le graphe (`04:64C0h`, [chapitre 30](30_graphique.md))', (3, 7): 'y du curseur incalculable : sa valeur n\'est pas écrite sous le graphe (`04:6471h`)', (2, 0): 'mis pendant une trace, à 0 pour le curseur libre ([chapitre 30](30_graphique.md))', (30, 0): 'empêche l\'écriture des coordonnées sous le graphe (`04:50F8h`)', (30, 2): 'mis quand les coordonnées ont été écrites (`04:50FDh`) et par l\'opération `TEXT` (`04:505Bh`)',
 (28, 7): 'bloc long du mode différentiel dans une base de graphe ([chapitre 27](27_variables.md))', (29, 6): 'le bloc statistique contient des résultats à jour ([chapitre 33](33_statistiques.md))',
 (35, 5): 'programme `KEY` avant l\'attente d\'une touche ([chapitre 17](17_extensions_et_programmes_officiels.md))', (35, 6): 'programme `EXPR`',
 (36, 0): 'programme `PARSE` ([chapitre 17](17_extensions_et_programmes_officiels.md))', (36, 1): 'programme `FORM`', (36, 2): 'programme `EXEC`', (36, 4): 'programme `HOME`', (36, 5): 'programme `CMDTOK`', (36, 6): 'programme `KEY` après la lecture d\'une touche', (36, 7): 'programme `GRF`'}
FLAGNOTE.update({(3, 1): 'équations en cours de calcul pour le graphe (`04:7235h`) ou la table (`0B:57B1h`) : une variable lue par son nom reçoit le bit 6 de son type ([chapitre 27](27_variables.md))', (22, 1): 'valeurs de la table à recalculer (testé en `0B:5958h` et `0B:598Dh`, levé par `00E0h`)'})
FLAGNOTE.update({(21, 0): 'des équations ont seulement été ajoutées depuis le dernier tracé : le suivant garde l\'image et ne trace que celles de type 14h (`04:71E0h`, [chapitre 30](30_graphique.md))', (21, 1): 'retracé complet demandé (levé par `00CCh`), remis en fin de tracé (`04:73E4h`)'})
def flags_md():
    L = ['# 23. Drapeaux système', '', '[Sommaire](README.md) | [Précédent](22_carte_de_la_ram.md) | [Suivant](24_contextes_erreurs_et_nombres.md)', '',
         'Le registre IY pointe en permanence sur une table de drapeaux. Le code les teste et les modifie par des instructions `BIT`, `SET` et `RES` sur `(IY+n)`. Le tableau donne, pour chaque bit utilisé, le rôle relevé quand il est établi dans les autres chapitres, puis le nombre d\'instructions de chaque sorte dans toute la ROM.', '',
         'Les noms viennent du fichier `TI86ASM.INC` de Texas Instruments, qui n\'en nomme que %d. Les autres bits sont utilisés par le système sans nom public.' % len(FLAGBIT), '']
    by = collections.defaultdict(list)
    for (d, n), c in FLAGS.items(): by[d].append((n, c))
    for d in sorted(by):
        nm = ' : `%s`' % '`, `'.join(FLAGBYTE[d]) if d in FLAGBYTE else ''
        L += ['## IY%+d (octet %02Xh)%s' % (d, d & 0xFF, nm), '', '| Bit | Nom | Rôle relevé | Testé | Mis à 1 | Mis à 0 |', '|---|---|---|---|---|---|']
        for n, c in sorted(by[d]): L.append('| %d | %s | %s | %d | %d | %d |' % (n, '`%s`' % FLAGBIT[(d, n)] if (d, n) in FLAGBIT else '', FLAGNOTE.get((d, n), ''), c['BIT'], c['SET'], c['RES']))
        L.append('')
    return '\n'.join(L) + '\n'
def calls_md():
    exp = {e for e, t in exported}
    L = ['# 16. Table des appels système', '', '[Sommaire](README.md) | [Précédent](15_composants_et_pistes.md) | [Suivant](17_extensions_et_programmes_officiels.md)', '',
         'La page 0Dh de la ROM commence par une table de %d entrées. C\'est par elle que les programmes assembleur appellent le système : l\'adresse d\'une entrée ne change pas d\'une version de ROM à l\'autre, alors que la routine visée peut bouger.' % len(F.entries), '',
         'Une entrée est soit `CALL adresse` suivi de `RET`, soit `JP adresse`. Quand la routine est dans une autre page, l\'entrée vise un relais de la page 0 qui change de page, appelle la routine et revient.', '',
         '%d entrées portent un nom dans les fichiers de Texas Instruments. %d entrées ne visent pas du code mais une donnée (constante, table) : elles sont marquées « donnée ».' % (sum(1 for e in F.entries if e in OFF), len(exp)), '',
         'La dernière colonne reprend le rôle de la routine visée quand il est établi ; le même rôle figure dans les listings de `asm/`.', '',
         '| Entrée | Nom TI | Vise | Routine réelle | Nature | Rôle |', '|---|---|---|---|---|---|']
    from roles import ROLES as _R
    for e in sorted(F.entries):
        tg = F.entries[e]; o = foff(*tg); real = ''; nat = 'code'
        if e in exp: nat = 'donnée'
        elif o in F.code and F.code[o][4]: real = '%02X:%04X' % F.code[o][4]; nat = 'relais'
        elif tg[0] == 0x0D: nat = 'code en page 0D'
        cm = NAMES.get(e, [[None, None, '']])[0][2] if e in OFF else ''
        ro = o; ro = foff(*F.code[o][4]) if (o in F.code and F.code[o][4]) else o
        rl = (_R.get(ro) or '').replace('|', '/')
        if len(rl) > 140: rl = rl[:137].rsplit(' ', 1)[0] + '...'
        L.append('| %s | %s | %s | %s | %s | %s |' % (H(e), ('`%s`' % OFF[e]) if e in OFF else '', H(tg[1]), real, nat, rl))
    return '\n'.join(L) + '\n'
from roles import ROLES
def routines_md(p):
    lo, hi = p * 0x4000, (p + 1) * 0x4000; R = [o for o in RSTART if lo <= o < hi]
    L = ['# Routines de la page %02Xh' % p, '', '[Sommaire](../README.md) | [Index](../18_index_des_routines.md)', '', ROLE[p] + '.', '',
         '%d routines. Une routine commence à toute adresse visée par un appel, un relais, une entrée système ou une table. Colonnes : taille en octets, nombre d\'appelants, puis ce que la routine touche directement (ports, cases de RAM nommées, autres pages).' % len(R), '',
         '| Adresse | Nom | Taille | Appelants | Entrée système | Touche | Note |', '|---|---|---|---|---|---|---|']
    for o in R:
        n = 0; q = o; k = bisect.bisect_right(RSTART, o); nxt = RSTART[k] if k < len(RSTART) else N; touch = []; far = None
        while q in F.code and q < nxt:
            v = F.code[q]; t = v[1]
            m = RX_IO.match(t)
            if m:
                s = 'port %d' % int(m.group(2), 16)
                if s not in touch: touch.append(s)
            m = RX_MEM.search(t)
            if m and not t.startswith(('CALL', 'JP', 'JR', 'DJNZ')):
                x = int(m.group(1), 16); nm = ramname(x) if x >= 0xC000 else None
                if nm and '`%s`' % nm.split('+')[0] not in touch: touch.append('`%s`' % nm.split('+')[0])
            if v[4]: far = v[4]
            n += v[0]; q += v[0]
        note = [ROLES[o]] if o in ROLES else []
        if far and n <= 6: note.append('relais vers %02X:%04X%s' % (far[0], far[1], (' `%s`' % RNAME[foff(*far)]) if foff(*far) in RNAME else ''))
        if o in F.guess: note.append('non atteinte par le parcours')
        L.append('| %s | %s | %d | %d | %s | %s | %s |' % (H(addr(o)), ('`%s`' % RNAME[o]) if o in RNAME else '', n, len(CALLERS.get(o, ())), ', '.join(H(e) for e in ENTRY_OF.get(o, [])[:3]), ', '.join(touch[:6]), ' ; '.join(note)))
    return '\n'.join(L) + '\n'
if __name__ == '__main__':
    os.makedirs(W + 'routines', exist_ok=True); out = {'21_carte_de_la_rom.md': rom_map(), '22_carte_de_la_ram.md': ram_map(), '23_drapeaux_systeme.md': flags_md(), '16_table_des_appels_systeme.md': calls_md()}
    for p in range(16):
        if p != 14: out['routines/page_%02X.md' % p] = routines_md(p)
    for f, t in out.items():
        import re as _re; t = _re.sub(r'(\d)\.(\d) %', r'\1,\2 %', t)
        assert '\u2014' not in t and '\u2013' not in t, f
        open(W + f, 'w').write(t)
    print(' '.join('%s:%d' % (f.split('/')[-1], len(t)) for f, t in out.items()))
    T = collections.Counter()
    for p in range(16): T.update(page_stats(p))
    print(dict(T), sum(T.values()))
