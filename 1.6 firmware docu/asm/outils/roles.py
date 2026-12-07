"""Rôles de routines établis par la lecture du code (ce ne sont pas des noms officiels)."""
import sys
sys.path.insert(0, '.')
from carte import ROM, foff
from jetons import TOK, TOK2, txt
ROLES = {}      # décalage dans le fichier -> rôle
ENTRYNOTE = {}  # décalage d'une entrée de table -> ce que cette entrée sert
def R(pg, a, t):
    o = foff(pg, a); ROLES[o] = (ROLES[o] + ' ; ' + t) if o in ROLES and t not in ROLES[o] else t
def w(pg, a): return ROM[foff(pg, a)] | ROM[foff(pg, a) + 1] << 8
def nm(c): return txt(TOK[c][1]).strip()
def nm2(c): return txt(TOK2[c][1]).strip()
def tgt(pg, a): v = w(pg, a); return (0 if v < 0x4000 else pg, v)
# --- commandes du BASIC, table 03:4000 (indice selon le jeton)
CMD = {}
for t in range(0xD8, 0xF0): CMD[t - 0xD8] = nm(t)
for t in range(0xF2, 0xFF): CMD[t - 0xDA] = nm(t)
for t in range(0x4D, 0x50): CMD[t - 0x28] = nm(t)
for x in range(0x00, 0x27): CMD[0x28 + x] = nm2(x)
for i, n in CMD.items():
    R(*tgt(3, 0x4000 + 2 * i), 'exécute la commande %s' % n); ENTRYNOTE[foff(3, 0x4000 + 2 * i)] = n
# --- commandes graphiques, table 03:4960 + 2 x jeton (82h à 9Fh)
GRAPH = {t: nm(t) for t in range(0x82, 0xA0) if t != 0x8E}
for t, n in GRAPH.items():
    R(*tgt(3, 0x4960 + 2 * t), 'exécute la commande %s' % n); ENTRYNOTE[foff(3, 0x4960 + 2 * t)] = n
ENTRYNOTE[foff(3, 0x4960 + 2 * 0x8E)] = 'case du préfixe 8Eh, jamais utilisée'
# --- réglages de mode, table 0A:5D97 + 2 x indice
MODE = {}
for t in list(range(0x56, 0x60)) + list(range(0x62, 0x6E)) + list(range(0x72, 0x80)):
    if t == 0x5C: continue
    MODE[t if t < 0x60 else (t - 2 if t < 0x6E else t - 6)] = nm(t)
for i, n in MODE.items():
    R(*tgt(0xA, 0x5D97 + 2 * i), 'exécute le réglage %s' % n); ENTRYNOTE[foff(0xA, 0x5D97 + 2 * i)] = n
# --- fonctions numérotées (numéro en D623h), une table par page
FUNC = {1: (0x6816, 0x681D, 5, 0x5724), 3: (0x7CCC, 0x7CA2, 21, 0x5714), 4: (0x6DC7, 0x6DCE, 24, 0x5718), 9: (0x5418, 0x541F, 36, 0x571C)}
KNOWNF = {(9, 0x1A): 'variable suivante dans l\'ordre de XMIT : par familles de types, puis par ordre alphabétique ; retenue à la fin',
          (9, 0x1B): 'variable précédente dans l\'ordre de XMIT ; retenue au début',
          (9, 0x19): 'écrit Done une ligne plus bas, à partir de la colonne 17 (07:4889h), puis remonte le curseur de deux lignes',
          (9, 0x06): 'envoie C33Fh octets lus à l\'adresse absolue A:HL, puis leur somme de contrôle (C341h), et attend l\'accusé',
          (9, 0x0E): 'reçoit la somme de contrôle et la compare à C341h : accusé si elle est juste, sinon refus 5Ah puis erreur',
          (9, 0x18): 'réception : place, puis création ; une équation xt ou yt absente fait d\'abord créer sa compagne vide',
          (9, 0x21): 'écrit à la colonne A le nom du type rangé en C1EEh (PRGM pour 12h), colonne de droite des listes d\'envoi',
          (4, 0x00): 'compare le nombre en HL aux bornes rangées en DE et DE+10 : bit 1 de A s\'il est sous la première, bit 0 s\'il dépasse la seconde',
          (4, 0x05): 'OP1 = (BC) + (DE) × k, k = compteur C56Fh, rangé aussi à l\'adresse HL',
          (4, 0x06): 'colonne de l\'abscisse OP1, arrondie à un multiple de xRes, moins C57Ch',
          (4, 0x0B): 'CIRCL : rayon et cercle dans une fenêtre provisoire de 0 à 57,96 sur 0 à 34,1, puis fenêtre remise',
          (4, 0x17): 't ou θ au pas k (C56Fh) : min + k × pas, depuis BC (min, max, pas) ; retenue au-delà de max',
          (3, 0x13): 'relève les variables de l\'équation nommée dans OP1 (écran « eqn: » du solveur), par la fonction 14h',
          (3, 0x14): 'parcourt l\'équation : crée les variables absentes, marque les autres (bit 7), suit les équations citées (bit 6)',
          (3, 0x00): 'avance jusqu\'à la fin de l\'instruction en sautant les données écrites en clair',
          (3, 0x01): 'argument délimité par 782Ch : lecture replacée sur le jeton d\'arrêt, puis fonction 02h',
          (3, 0x02): 'retenue : ARGUMENT (A = 0) ou SYNTAX ; argument vide : SYNTAX ; sinon fonction 03h',
          (3, 0x03): 'recopie HL octets du programme dans une équation temporaire, après le nom du programme (CE0Fh) ; nom dans OP1',
          (3, 0x04): 'mesure l\'expression qui suit jusqu\'à la fin de l\'instruction : longueur dans HL, Z si vide',
          (3, 0x07): 'lit un nom de variable en argument : nom en clair, xStat, yStat, fStat ou FldPic',
          (3, 0x08): 'met dans OP1 le nom de variable écrit en clair (jetons 32h à 3Dh), puis teste la fin d\'instruction',
          (3, 0x09): 'cherche la fin de l\'expression (fin d\'instruction ou parenthèse fermante de trop) sans bouger',
          (3, 0x12): 'cherche la fin de l\'argument (virgule, ∠, parenthèse fermante de trop, fin d\'instruction) sans bouger',
          (3, 0x05): 'lit le jeton à la position courante ; rend 0 après la fin du programme', (3, 0x06): 'lit le jeton qui suit sans déplacer la position (adresse dans B:DE)', (3, 0x0C): 'saisie d\'une chaîne (exemple de Texas Instruments)',
          (9, 0x03): 'envoie l\'écran par le link', (9, 0x0F): 'envoie un accusé de réception'}
for pg, (rt, tab, n, ent) in FUNC.items():
    R(pg, rt, 'appel d\'une fonction numérotée de la page %02Xh (entrée système %04Xh)' % (pg, ent))
    for i in range(n):
        s = 'fonction %02Xh de la page %02Xh' % (i, pg) + ((' : ' + KNOWNF[(pg, i)]) if (pg, i) in KNOWNF else '')
        R(*tgt(pg, tab + 2 * i), s); ENTRYNOTE[foff(pg, tab + 2 * i)] = 'fonction %02Xh' % i
# --- types de variables, table 03:6633 (indice = type)
TYPES = {0x00: 'réel', 0x01: 'complexe', 0x02: 'vecteur réel', 0x03: 'vecteur complexe', 0x04: 'liste réelle', 0x05: 'liste complexe', 0x06: 'matrice réelle', 0x07: 'matrice complexe',
         0x08: 'constante réelle', 0x09: 'constante complexe', 0x0A: 'équation', 0x0C: 'chaîne'}
for i, n in TYPES.items():
    R(*tgt(3, 0x6633 + 2 * i), 'appelle la création d\'une variable de type %02Xh (%s)' % (i, n)); ENTRYNOTE[foff(3, 0x6633 + 2 * i)] = 'type %02Xh, %s' % (i, n)
ENTRYNOTE[foff(3, 0x6633 + 2 * 0x0B)] = 'type 0Bh : erreur'
# --- routines lues une à une
for pg, a, t in [
 (0, 0x0033, 'charge dans HL le mot rangé à l\'adresse HL'),
 (0, 0x06BB, 'quitte le contexte d\'écran courant (deux étapes)'), (0, 0x06CA, 'appelle l\'adresse 2 du contexte courant'), (0, 0x06D8, 'appelle l\'adresse 3 du contexte courant'),
 (0, 0x06E6, 'appelle l\'adresse 4 du contexte courant'), (0, 0x06EB, 'appelle l\'adresse 6 du contexte courant'), (0, 0x06FC, 'appelle l\'adresse 5 du contexte courant'),
 (0, 0x06FF, 'appelle la routine HL dans la page du contexte courant'), (0, 0x070E, 'appelle l\'adresse 1 du contexte courant (traitement d\'une touche)'),
 (0, 0x07CB, 'installe un contexte d\'écran (variante)'), (0, 0x07D1, 'installe un contexte d\'écran : copie le descripteur HL en C1A7h'),
 (0, 0x0FD1, 'rend le type de la variable nommée dans OP1 : (C089h) masqué par 1Fh'), (0, 0x0F13, 'lève l\'erreur A'), (0, 0x0F16, 'lève de nouveau l\'erreur notée en C381h'), (0, 0x0F41, 'pose un filet d\'erreur, reprise en HL'), (0, 0x0F67, 'retire le dernier filet d\'erreur'),
 (0, 0x1BE5, 'saute à l\'entrée de la table HL choisie par le numéro de fonction (D623h)'),
 (0, 0x2216, 'charge le sommet de la seconde pile interne (D291h)'), (0, 0x2220, 'charge le sommet de la première pile interne (D28Dh)'),
 (3, 0x5860, 'entrée de l\'interpréteur'), (3, 0x5886, 'boucle de l\'interpréteur : lit un jeton et le trie par plage de codes'),
 (3, 0x6875, 'jeton deux-points : fin d\'instruction'), (3, 0x687B, 'fin d\'instruction ou de programme'), (3, 0x6907, 'met en attente un jeton de fonction'),
 (3, 0x695D, 'retour à la boucle après un jeton'), (3, 0x69B5, 'fonctions à un argument (A0h à D7h) : mise en attente'), (3, 0x6A00, 'empile un jeton en attente sur la seconde pile'),
 (3, 0x745D, 'jetons de deux octets 8Eh xx'), (3, 0x74DB, 'répartiteur : appel du programme d\'extension CMDTOK s\'il existe, puis saut par la table HL'),
 (3, 0x74A4, 'commandes graphiques (82h à 9Fh) : table 4960h'), (3, 0x7496, 'commandes (D8h à EFh) : table 4000h'), (3, 0x7494, 'commandes (F2h à FEh) : table 4000h'),
 (3, 0x74CA, 'réglages de mode : exécution en page 0Ah par le relais 319Ah'),
 (3, 0x76BB, 'saute à la routine HL avec A = (CE21h)'), (3, 0x76BF, 'avance d\'un octet dans le programme et lit le jeton'), (3, 0x76CA, 'lit le jeton à la position courante ; rend 0 après la fin du programme'),
 (3, 0x7789, 'teste la fin d\'instruction (00h ou 6Fh)'), (3, 0x7BB0, 'charge la position courante dans le programme (CE1Bh, CE1Ch)'),
 (7, 0x601F, 'analyseur du texte tapé : suit la table d\'états de 792Fh'), (7, 0x6178, 'cherche un nom par dichotomie dans un index alphabétique'), (7, 0x671C, 'rend l\'adresse du nom du jeton A'),
 (7, 0x6728, 'rend l\'adresse du nom du jeton 8Eh xx'), (7, 0x679B, 'rend l\'adresse du nom de la variable intégrée A'), (7, 0x6310, 'saute les octets qui suivent un jeton à valeur'),
 (9, 0x402B, 'envoie un accusé de réception puis les 1024 octets de l\'écran'), (9, 0x4038, 'envoie un paquet : A = commande, HL = données, DE = longueur'), (9, 0x41D6, 'envoie un accusé de réception'),
 (9, 0x48D2, 'liaison silencieuse : tri de la commande reçue'), (9, 0x52F0, 'choisit l\'identifiant de machine, 86h ou 85h'),
 (0xA, 0x5E34, 'exécute un réglage de mode par la table 5D97h'),
 (0xC, 0x42B5, 'calcule l\'adresse du dessin d\'un caractère de la grande police'), (0xC, 0x49A5, 'calcule l\'adresse du dessin d\'un caractère de la petite police'),
 (0xD, 0x5932, 'routine utilisateur du réveil : contrôle de D48Fh puis saut en D490h'), (0xD, 0x5951, 'routine utilisateur de l\'extinction : contrôle de D558h puis saut en D559h'),
 (0xD, 0x5970, 'cherche et lance le programme √EXPR'), (0xD, 0x598F, 'cherche et lance le programme √PARSE'), (0xD, 0x59BB, 'cherche et lance le programme √EXEC'),
 (0xD, 0x59FB, 'cherche et lance le programme √FORM'), (0xD, 0x5A1A, 'cherche et lance le programme √CMDTOK'), (0xD, 0x5A40, 'cherche et lance le programme √HOME'),
 (0xD, 0x5A70, 'cherche et lance le programme √KEY'), (0xD, 0x5A98, 'cherche et lance le programme √GRF'), (0xD, 0x5764, 'range les registres en _asm_reg_af et suivants avant de lancer un module'),
 (0xC, 0x4000, "convertit OP1 de l'unité H vers l'unité L"), (0xC, 0x407F, 'rend HL = adresse lue dans la table HL au rang du quartet haut de A, plus B fois le quartet bas de A'),
 (0xC, 0x4098, "met dans OP2 le facteur de conversion de l'unité A"), (0x1, 0x4D70, "lit un nom d'unité dans le programme et rend son code dans A"),
 (0x3, 0x68B5, "jeton ► (3Eh) : conversion d'unités d'un réel ou d'une liste"), (0x2, 0x587F, "conversion d'unités de chaque élément d'une liste"),
 (0x1, 0x4DD5, 'met une lettre minuscule en majuscule'),
]: R(pg, a, t)
for pg, a, t in [
 (3, 0x6A18, "opérateur : compare son niveau (quartet haut du code) au sommet de la pile des opérateurs, puis l'empile ou exécute le sommet"),
 (3, 0x6A12, "multiplication sous-entendue : fait passer l'opérateur 70h si une valeur est présente"), (3, 0x6A00, 'empile une fonction placée avant son argument'),
 (3, 0x6BDA, "exécute le jeton A retiré de la pile des opérateurs, avec le nombre d'arguments de CE21h"), (3, 0x68F0, 'exécute tout de suite un opérateur placé après son argument'),
 (3, 0x7692, "exécute une commande à arguments : indice repris sur la pile, saut par la table 5045h"), (3, 0x76EA, 'rend dans A le sommet de la pile des opérateurs, sans le retirer'),
 (3, 0x5238, 'Fix, arguments évalués : un entier de 0 à 11, rangé en D148h'),
 (0, 0x217A, 'empile A sur la pile des opérateurs'), (0, 0x2144, 'empile B puis C sur la pile des opérateurs'), (0, 0x218F, 'retire le sommet de la pile des opérateurs et le rend dans A'),
 (0, 0x2292, 'range OP1 sur la pile des valeurs'), (0, 0x000B, "teste le bit 0 de (IY+7) : une valeur est-elle présente dans OP1"),
 (2, 0x588F, 'calcule une fonction ou un opérateur à 1 argument'), (2, 0x4D21, 'calcule une fonction ou un opérateur à 2 arguments'), (2, 0x6141, 'calcule une fonction à 3 arguments'),
 (2, 0x62D2, 'calcule une fonction à 4 arguments'), (2, 0x64AA, 'calcule une fonction à 5 arguments'),
]: R(pg, a, t)
for _i, _n in {0x00: 'Fix', 0x01: 'Shade', 0x02: 'FnOn', 0x03: 'FnOff', 0x04: 'Solver', 0x05: 'PtOff', 0x06: 'PtOn', 0x07: 'PtChg', 0x08: 'Line', 0x09: 'Vert', 0x0A: 'Circl', 0x0B: 'Fill', 0x0C: 'Hist', 0x0D: 'xyline', 0x0E: 'Scatter', 0x0F: 'OneVar', 0x10: 'LinR', 0x11: 'ExpR', 0x12: 'LnR', 0x13: 'PwrR', 0x14: 'P2Reg', 0x15: 'P3Reg', 0x16: 'P4Reg', 0x17: 'Sortx', 0x18: 'Sorty', 0x19: 'For', 0x1A: 'Outpt', 0x1B: 'TanLn', 0x1C: 'PxOff', 0x1D: 'PxOn', 0x1E: 'PxChg', 0x1F: 'GrStl', 0x20: 'Horiz', 0x21: 'Text', 0x22: 'PlOn', 0x23: 'PlOff', 0x24: 'Box', 0x25: 'MBox', 0x26: 'Send'}.items():
    ENTRYNOTE[foff(3, 0x5045 + 2 * _i)] = 'indice %02Xh : %s, une fois les arguments évalués' % (_i, _n)
# adresses de code confiées au filet d'erreur ou aux cases de routines de contexte, routines nommées par les menus
import pickle as _pk
_F = _pk.load(open('travail/flow3.pkl', 'rb'))[0]
_SLOT = {0xC1A7: 'première', 0xC1A9: 'deuxième', 0xC1AB: 'troisième', 0xC1AD: 'quatrième', 0xC1AF: 'cinquième', 0xC1B1: 'sixième'}
for _o, _v in list(_F.code.items()):
    if ROM[_o] != 0x21: continue
    _x = ROM[_o + 1] | ROM[_o + 2] << 8; _pg = _o >> 14
    if _x < 0x100 or _x >= 0x8000 or (_x >= 0x4000 and not _pg): continue
    _tp = 0 if _x < 0x4000 else _pg; _src = '%02X:%04X' % (_pg, (_o & 0x3FFF) + (0x4000 if _pg else 0))
    if ROM[_o + 3:_o + 6] == bytes([0xCD, 0x41, 0x0F]): R(_tp, _x, 'reprise après une erreur, filet posé en ' + _src)
    elif ROM[_o + 3] == 0x22 and ROM[_o + 5] == 0xC1 and (0xC100 | ROM[_o + 4]) in _SLOT:
        R(_tp, _x, 'routine de contexte, rangée comme %s routine en %s' % (_SLOT[0xC100 | ROM[_o + 4]], _src))
for _n in range(140):
    _d = w(1, 0x4E68 + 2 * _n)
    if 0x4000 <= _d < 0x8000 and ROM[foff(1, _d)] & 0x10:
        _r = w(1, _d + 1)
        if 0x4000 <= _r < 0x8000: R(1, _r, 'routine du menu %02Xh' % _n)
import calc as _calc
for _k in (1, 2, 3, 4, 5):
    for _t, _a in _calc.chain(_calc.START[_k])[0]:
        _FN2 = {0x82: 'PxTest', 0x83: 'randInt', 0x84: 'randBin', 0x85: 'randNorm', 0x86: 'median', 0x87: 'cSum'}
        R(2, _a, 'calcul de %s, %d argument%s' % (_FN2[_t] if (_k >= 2 and _t in _FN2) else (nm(_t) if _t in TOK and not (_k >= 2 and 0x82 <= _t <= 0x8A) else 'code %02Xh' % _t), _k, 's' if _k > 1 else ''))
# entrées d'erreur de la page 0 : LD A,numéro ; JR 0F13h, avec le message lu dans la table 09:6564h
def _errmsg(n):
    p_ = w(9, 0x6564 + 2 * (n - 1)); o_ = foff(9, p_); return txt(ROM[o_:ROM.index(0, o_)])
_a = 0x0E60
while _a < 0x0F13:
    if ROM[_a] == 0x3E and ((ROM[_a + 2] == 0x18 and (_a + 4 + ROM[_a + 3] == 0x0F13 or (_a < 0x0E90 and _a + 4 + ROM[_a + 3] in (0x0E9E, 0x0EA2, 0x0EA6)))) or _a + 2 == 0x0F13):
        _n = ROM[_a + 1] & 0x7F; R(0, _a, "lève l'erreur %d « %s »" % (_n, _errmsg(_n))); _a += 2
    else: _a += 1
R(9, 0x6510, "affiche le numéro de l'erreur en décimal")
for pg, a, t in [(0, 0x14FD, 'met dans OP2 la constante numéro A de la table 1510h (0 : 180/π, 1 : π/2, 2 : π/4, 3 : log(e), 4 : π, 5 : π/180, 6 : ln(10))'),
 (0xA, 0x40E8, 'multiplie OP1 par π/180 (degrés vers radians)'), (0xA, 0x40EC, 'multiplie OP1 par 180/π (radians vers degrés)'),
 (0xA, 0x515F, "copie dans la mantisse d'OP4 atan(10^-k) ou, si le bit 7 de OP5 est mis, atanh(10^-k), avec k donné par B"),
 (0xA, 0x5153, 'copie dans la mantisse de OP2 la correction de gain des rotations restantes, circulaires ou hyperboliques selon le bit 7 de OP5'),
 (0xA, 0x5146, 'copie dans la mantisse de OP4 log(1 + 10^-k), ou log(2) pour le rang 0'), (0xA, 0x514A, 'copie dans la mantisse de OP2 log(1 + 10^-k), ou log(2) pour le rang 0'),
 (0xA, 0x4989, 'cœur commun des fonctions trigonométriques et hyperboliques : rotations décimales sur la table 4B26h'),
 (0, 0x1DE5, 'fabrique en OP1 un nom de variable temporaire : $ suivi du compteur D293h, augmenté de 1'),
 (0, 0x0FBD, 'multiplie HL par 10 ; retenue si le résultat dépasse 16 bits'),
]: R(pg, a, t)
for pg, a, t in [
 (9, 0x4002, "envoie l'en-tête d'une variable : DE = taille, nom copié depuis OP1 en C348h, commande dans A"),
 (9, 0x4036, 'envoie un paquet de données (commande 15h) : DE = longueur, HL = adresse'),
 (9, 0x40C4, 'attend que les deux fils du link soient au repos, 250 essais au plus'),
 (9, 0x40F3, "envoie sur le link l'octet A, bit par bit"), (9, 0x40F4, "envoie sur le link l'octet C, bit par bit"),
 (9, 0x41F5, "reçoit l'en-tête d'un paquet : octet d'appareil en C33Dh, commande en C33Eh, longueur en C33Fh"),
 (9, 0x4255, "reçoit un octet sur le link ; l'erreur 37 « LINK » est levée si rien n'arrive"),
 (9, 0x64BE, "affiche l'écran d'erreur : efface l'écran, écrit le titre, puis le numéro et le message"),
 (4, 0x6B64, 'efface le tampon graphique _plotSScreen (1024 octets)'),
 (4, 0x4814, 'place le crayon graphique : colonne 0, ligne 8 × (D13Eh) - 7'),
 (4, 0x7005, "position du point (B, C) dans l'écran : HL = 16 × (63 - C) + B / 8, A = masque du bit (table 7027h)"),
 (4, 0x43BE, "copie 10 octets d'une adresse absolue de la RAM à une autre"), (4, 0x43D2, "copie 10 octets d'une adresse absolue de la RAM à une autre"),
]: R(pg, a, t)
for pg, a, t in [(4, 0x6FA4, "écrit le point (B, C) selon le mode D : 0 éteint, 1 allume, 2 inverse, 3 teste, 4 recopie de l'autre zone"),
 (4, 0x702F, "rend la retenue si le point (B, C) est hors de l'écran : B doit être inférieur à 127, C compris entre 1 et 63"),
 (4, 0x6B72, 'recopie le tampon graphique dans la mémoire de l\'écran : 768, 896 ou 1024 octets selon D13Eh')]: R(pg, a, t)
for pg, a, t in [(1, 0x76F4, "remplit d'espaces la fin de la ligne de texte"), (1, 0x72D6, 'écrit HL en décimal sur cinq caractères, zéros de tête remplacés par des espaces'),
 (1, 0x7741, "rend dans HL l'adresse, dans _textShadow, de la case du curseur"), (1, 0x7223, "prépare une ligne de points d'un caractère, inversée si textInverse est mis"),
 (0, 0x012A, "fait tourner le motif de l'indicateur d'activité, une fois tous les 28 appels"), (1, 0x7544, 'recule le curseur à la fin de la ligne précédente')]: R(pg, a, t)
for pg, a, t in [(8, 0x7D41, 'rend dans HL l\'adresse du résultat statistique de rang A : C415h + 10 × A'), (8, 0x7D29, 'range OP1 dans le résultat statistique de rang A'),
 (8, 0x7D35, 'copie dans OP1 le résultat statistique de rang A'), (8, 0x7D3A, "adresse du résultat statistique de rang A ; erreur UNDEFINED si les résultats ne sont pas à jour"),
 (3, 0x60B2, 'cherche le nom de OP1 dans la table des 32 résultats statistiques (60E4h) et lit la case correspondante'),
 (0, 0x199F, 'rend les résultats statistiques périmés : 0Bh dans les 32 cases, suppression de PRegC'), (0, 0x1996, 'rend les résultats statistiques périmés si OP1 désigne xStat, yStat ou fStat'),
 (8, 0x621D, 'calcul statistique : entrée commune des régressions et de TwoVar, numéro de modèle dans B'), (8, 0x626B, 'calcul statistique : entrée de OneVar'),
 (4, 0x7054, 'fabrique le nom de la variable intégrée de numéro A (3Dh, A)')]: R(pg, a, t)
for pg, a, t in [(0, 0x1BF8, 'rend dans AHL la mémoire libre : bas de la table des variables (D29Ah) moins fin des données (D29Dh), moins 2'),
 (0xA, 0x6829, 'additionne, type par type, la place prise par chaque variable et son entrée de table (compteurs dans OP4 à OP6)'),
 (0xA, 0x6777, "affiche l'écran de mémoire : MEM FREE, puis la place prise par chaque sorte de variable")]: R(pg, a, t)
for pg, a, t in [(5, 0x4013, 'fMin et fMax : recherche d\'un extremum par la section dorée (constante 437Fh)'), (5, 0x6BD8, 'fnInt : intégrale numérique'),
 (5, 0x6E24, 'applique la règle de Gauss-Kronrod à 7 points (nœuds et poids en 6F76h à 6FB2h)'), (5, 0x7101, 'Solver à quatre arguments'), (5, 0x7116, 'Solver à trois arguments'),
 (5, 0x6848, 'inter : interpolation'), (0xA, 0x549D, 'factorielle (!)'), (0xA, 0x6D5E, 'and, or, xor bit à bit'), (0xA, 0x6D8B, 'not bit à bit'),
 (0xA, 0x6DB8, 'rotR'), (0xA, 0x6E13, 'rotL'), (0xA, 0x6DBC, 'shftR'), (0xA, 0x6E17, 'shftL'), (0xA, 0x5002, '►Pol : passage en coordonnées polaires'), (0xA, 0x5048, 'racine x-ième (ˣ√)')]: R(pg, a, t)
for pg, a, t in [(0, 0x0170, "à chaque interruption d'horloge : compteur d'attente C00Bh et compteur d'extinction automatique C009h"),
 (0, 0x019B, "relance le compteur d'extinction automatique (A1h dans C00Ah)"), (0, 0x0194, "attend une interruption si le compteur C00Bh est à zéro"),
 (1, 0x4499, 'fait clignoter le curseur : compteur C00Eh, puis effacement ou dessin selon curOn')]: R(pg, a, t)
# --- écrans, menus et suppression des variables (chapitres 26, 27 et 37)
for pg, a, t in [(0, 0x05CF, "ouvre l'écran d'un enregistrement de genre 1 : sortie de l'écran courant, mise de côté s'il est couvert, installation du nouveau"),
 (0, 0x0508, "met de côté l'écran courant (routines, numéro, drapeaux, pile 1 des menus) avant d'ouvrir un écran par-dessus"),
 (0, 0x0527, "rétablit l'écran mis de côté par 0508h et recalcule la place des menus"),
 (0, 0x056E, "touche QUIT : pile du processeur remise à C1D6h, retour à l'écran de calcul"),
 (0, 0x05B4, "reprise après une erreur : pile remise à C1D6h, ouverture du message d'erreur (écran 98h)"),
 (0, 0x071F, "touche EXIT : passée à l'écran si le bit 7 de (IY+13) est mis, sinon retire un menu ou quitte l'écran"),
 (0, 0x072F, "retire un menu ; sans menu, quitte l'écran courant ou revient à l'écran qu'il couvrait"),
 (0, 0x04DB, "range un caractère dans la file de 16 touches (C1C6h)"), (0, 0x04B1, "reprend un caractère de la file de touches C1C6h (retenue s'il y en a un)"),
 (0, 0x03E0, "exécute un article de menu ou un enregistrement de touche selon son genre"),
 (0, 0x2005, "supprime une variable (entrée de table et données), puis l'équation qui lui est attachée"),
 (0, 0x2048, "retire l'entrée d'une variable de la table, puis ses données"),
 (0, 0x1FE3, "retire un bloc de données de la mémoire en faisant descendre ce qui suit"),
 (0, 0x20A9, "diminue de la taille retirée (D27Ah) l'adresse des variables placées au-dessus"),
 (0, 0x24ED, "adresse et masque du bit A du tableau CF8Bh (numéros d'équations attachées)"),
 (0, 0x1AB7, "adresse du cinquième octet de l'entrée d'une variable (numéro d'équation attachée) ; 0 pour une variable temporaire"),
 (1, 0x4655, "ouvre le menu de numéro A comme menu d'écran (pile 1)"), (1, 0x4694, "ouvre le menu de numéro A"),
 (1, 0x4679, "ouvre le menu désigné par un article de genre 2 ou 5"), (1, 0x46AE, "ouvre la définition de menu désignée par HL selon son octet d'options"),
 (1, 0x470F, "ajoute un menu à la pile 2"), (1, 0x4731, "ajoute un menu à la pile 1"), (1, 0x4779, "retire un menu de la pile 2"), (1, 0x478A, "retire un menu de la pile 1"),
 (1, 0x47C5, "vide la pile 2 des menus"), (1, 0x47D1, "vide la pile 1 des menus"), (1, 0x47A7, "vide les deux piles de menus et rend à l'écran ses 8 lignes"),
 (1, 0x481F, "recopie dans un tampon de rangée les adresses des cinq articles affichés, ou appelle la routine d'un menu de noms"),
 (1, 0x4872, "choisit et dessine les deux rangées de menu"), (1, 0x499B, "dessine une rangée de cinq cases"),
 (1, 0x4AA0, "D13Eh = 8 moins le nombre de rangées de menu"), (1, 0x4AAA, "touche MORE : avance de cinq articles dans le menu du bas"),
 (1, 0x4AF6, "IX = niveau de pile du menu de la rangée du haut"), (1, 0x4ADB, "IX = niveau de pile du menu de la rangée du bas"),
 (1, 0x4B63, "remplit une rangée de menu avec les noms des variables de type A (articles construits en C242h)"),
 (6, 0x7C40, "écrit en OP1 le nom d'une équation attachée : 3Fh, puis A"),
 (6, 0x4B0C, "écrit le titre d'un éditeur sur la première ligne"), (6, 0x5DD2, "commence la saisie d'un nom sur la deuxième ligne"),
 (6, 0x5DEA, "à la touche ENTER, recopie le nom tapé en OP1 (C08Ah)"),
 (6, 0x5AC3, "ligne de saisie d'un nom (écran 5BE6h)"), (6, 0x5AC9, "ligne de saisie d'un nom (écran 5BE6h)"), (6, 0x5ACE, "ligne de saisie d'un nom (écran 5BE6h)"),
 (6, 0x5FBD, "crée la matrice des coefficients d'un système SIMULT (n lignes, n + 1 colonnes) et ouvre leur saisie"),
 (3, 0x7C23, "cherche le premier numéro libre d'équation attachée (tableau CF8Bh)"), (3, 0x7BC4, "détache et supprime l'équation attachée à une variable"),
 (3, 0x7E80, "attend la réponse à Input (écran 15h)"), (3, 0x7E86, "attend la réponse à InpSt (écran 15h)"),
 (0xC, 0x656A, "ouvre le menu de l'éditeur d'équations selon le mode de graphe (54h à 57h)"),
 (0xD, 0x58E0, "écran d'application (numéro de 28h ou plus) : emplacement, programme de l'application chargé en D748h si besoin, puis routine d'installation"),
 (8, 0x45DA, "corrige les pointeurs vers la table des variables (D298h, D075h, D27Eh) après le retrait d'une entrée")]: R(pg, a, t)
for _a, _ty in [(0x4B20, 'constantes'), (0x4B24, 'vecteurs'), (0x4B28, 'matrices'), (0x4B2C, 'programmes'), (0x4B34, 'listes, avec xStat, yStat et fStat en tête'), (0x4B3E, 'listes'),
                (0x4B42, 'équations'), (0x4B46, 'images'), (0x4B4A, 'bases de données graphiques du mode courant')]: R(1, _a, 'menu des noms de ' + _ty)
# --- tampon d'édition, page 09h (chapitre 38)
for pg, a, t in [(9, 0x5E07, "insère le caractère A au curseur du tampon d'édition ; Z s'il n'y a plus de place"),
 (9, 0x5E72, "remplace par A le caractère qui suit le curseur"), (9, 0x5E88, "efface le caractère qui suit le curseur (D05Fh avance)"),
 (9, 0x5E9C, "lit le caractère qui suit le curseur ; Z en fin de texte"), (9, 0x5DD1, "recule le curseur d'un caractère dans le tampon"),
 (9, 0x5DF2, "avance le curseur d'un caractère dans le tampon"), (9, 0x5EE0, "ramène le curseur au début du tampon"), (9, 0x5EAF, "porte le curseur à la fin du tampon"),
 (9, 0x5F29, "Z si le tampon d'édition est vide"), (9, 0x5F2D, "Z si le curseur est au début du tampon"), (9, 0x5F32, "Z si le curseur est à la fin du tampon"),
 (9, 0x5F17, "Z si le trou du tampon est plein"), (9, 0x5F3E, "vide le tampon d'édition"), (9, 0x601D, "insère au curseur une chaîne terminée par 0, en l'affichant"),
 (9, 0x5F76, "touche gauche : recule d'un caractère dans le tampon et à l'écran"), (9, 0x5F92, "touche droite : avance d'un caractère dans le tampon et à l'écran"),
 (9, 0x5FA3, "touche haut : recule jusqu'à la même colonne de la ligne d'écran précédente"), (9, 0x5FDA, "touche bas : avance jusqu'à la même colonne de la ligne d'écran suivante"),
 (9, 0x5F4D, "touche début de ligne : recule jusqu'après le D6h précédent"), (9, 0x5F66, "touche fin de ligne : avance jusqu'au D6h suivant"),
 (9, 0x62F5, "touche INS : bascule le mode insertion (bit 4 de (IY+5))"), (9, 0x60A9, "insère un espace avant un mot qui suivrait un nom ou un nombre"),
 (9, 0x6032, "NZ si le caractère avant le curseur termine un nom ou un nombre et que le texte inséré demande un espace"),
 (9, 0x60D3, "frappe le caractère A : insertion (avec les caractères en attente) ou remplacement, puis affichage"),
 (9, 0x6160, "réécrit à l'écran le texte qui suit le curseur, puis efface la fin de la zone de texte"),
 (9, 0x61DA, "avance jusqu'à la fin du tampon en affichant le texte"), (9, 0x61D1, "recule jusqu'au début du tampon en reculant à l'écran"),
 (9, 0x6222, "prépare l'édition d'une variable : mémoire libre prêtée, début du tampon en D059h"),
 (9, 0x6276, "ouvre l'édition de la variable nommée dans OP1, ligne vide"), (9, 0x5ED6, "ouvre l'édition de la variable nommée dans OP1, curseur après son texte"),
 (9, 0x623A, "fixe la fin du trou et du texte d'une édition qui s'ouvre"), (9, 0x62CF, "ferme l'édition : la variable reprend la taille de son texte"),
 (9, 0x61E3, "ouvre la ligne de saisie ! de l'écran de calcul et remet le curseur à la position D057h"),
 (7, 0x43DC, "prête la mémoire libre à la variable éditée : les données suivantes montent contre la table"),
 (7, 0x4443, "rend la mémoire prêtée à la fin d'une édition : les données redescendent"),
 (1, 0x76A3, "efface la zone de texte de l'écran et sa copie en mémoire, curseur en haut"),
 (0xA, 0x5A0C, "écran de calcul : remet à zéro la ligne de saisie !")]: R(pg, a, t)
# --- enregistrements de la page 0 exécutés aussi comme du code (entrées système 40F1h, 40F5h, 40F9h)
for a, t in [(0x0B19, "enregistrement INITC (écran 53h), exécuté aussi comme code : LD B,C, NOP, LD D,E, puis JP 3F6Eh"),
             (0x0B25, "enregistrement EDIT (écran 53h), exécuté aussi comme code : LD B,C, NOP, LD D,E, puis JP 3F6Eh"),
             (0x0BD5, "enregistrement QUIT (genre 4), exécuté aussi comme code : INC B, puis JP 056Eh"),
             (0x0559, "remplace l'enregistrement HL par celui dont l'adresse le précède, si son bit 7 est mis et que le bit 0 de (IY+9) l'est aussi")]: R(0, a, t)
# --- services de la page 0Dh pour les applications (chapitre 17)
for a, t in [(0x5ABF, "installe une application ; messages « Already Installed » et « No room to install »"),
 (0x590A, "rang (1, 2 ou 3) de l'application nommée dans OP1 parmi les applications installées"),
 (0x591D, "mot rangé en D718h pour l'application nommée dans OP1"),
 (0x5764, "lance le programme nommé dans OP1 avec AF, BC, DE et HL (D624h à D62Bh) et rend ses registres"),
 (0x5CCC, "adresse de la fonction A dans la table d'une application installée (D710h)"),
 (0x609C, "écran de saisie d'application : range la valeur tapée dans la variable de la ligne courante"),
 (0x5DF8, "écran de saisie d'application : affiche les lignes de la liste D069h"),
 (0x5E50, "écran de saisie d'application : affiche une ligne (repère, libellé, =, valeur)"),
 (0x5EA4, "écran de saisie d'application : affiche la valeur d'une ligne"),
 (0x5EFA, "écran de saisie d'application : ouvre l'édition de la ligne courante"),
 (0x5FCA, "écran de saisie d'application : traite une touche"),
 (0x610E, "écran de saisie d'application : réaffiche la valeur de la ligne courante"),
 (0x611B, "écran de saisie d'application : range la valeur, sous un filet d'erreur"),
 (0x5DB6, "écran de saisie d'application : crée les variables de la liste qui manquent"),
 (0x5E27, "écran de saisie d'application : passe à l'entrée suivante de la liste")]: R(0xD, a, t)
# --- conversions ►Rec à ►Frac : table 03:7510h, indice = code du jeton (01h à 0Ah)
for _i in range(10):
    _t = w(3, 0x7510 + 2 * _i); R(3, _t, 'conversion %s (jeton %02Xh), par la table 7510h' % (nm(_i + 1), _i + 1))
# --- écran WINDOW (chapitre 37)
for a, t in [(0x4B1F, "affiche les lignes de la liste D069h (écrans de réglage comme WINDOW)"),
 (0x4B51, "affiche une ligne de réglage : repère, libellé, =, valeur de la variable intégrée")]: R(6, a, t)
# --- fenêtre du graphe et passage aux points (chapitre 30)
for a, t in [(0x67FB, "Δx = (xMax - xMin) / 126 en C63Dh, inverse arrondi en C651h ; erreur GRAPH WINDOW si la fenêtre est vide ou renversée"),
 (0x679B, "Δy = (yMax - yMin) / 62 en C647h, inverse arrondi en C65Bh"),
 (0x4110, "colonne du point de l'abscisse x : (x - C572h) × (1/Δx) - C57Ch, entier dans A"),
 (0x4103, "ligne du point de l'ordonnée y : (y - yMin) × (1/Δy) + 1, entier dans A"),
 (0x40A4, "coordonnées du point (B, C) de l'écran : x = C572h + Δx × (B + C57Ch) dans OP1, y = yMin + Δy × (C - 1) dans OP4"),
 (0x40A7, "coordonnées du point (B, C) : x dans OP1, y à l'adresse HL"), (0x40AA, "coordonnées du point (B, C) : x à l'adresse DE, y à l'adresse HL"),
 (0x40C6, "ordonnée de la ligne A, yMin + Δy × (A - 1), rangée à l'adresse HL"), (0x4D8F, "traitement d'une touche sur l'écran du graphe (descripteur 4CB6h)"),
 (0x6871, "passe en mode fonction : format et fenêtre de ce mode"), (0x6896, "passe en mode polaire : format et fenêtre de ce mode"),
 (0x68A9, "passe en mode paramétrique : format et fenêtre de ce mode"), (0x68BC, "passe en mode équations différentielles : format et fenêtre de ce mode"),
 (0x683A, "range le format courant (IY+4) dans la case du mode quitté et efface les bits de mode"),
 (0x7116, "retracé complet du graphe : programme GRF, xRes, Δx et Δy, effacement du tampon, dessin")]: R(4, a, t)
R(3, 0x61CD, "adresse de la variable intégrée de numéro A, par la table 61FCh")
for a, t in [(0x577A, "aiguillage des codes de l'écran du graphe : zooms, bases de graphe, images, dessins de statistiques"),
 (0x64E8, "garde la fenêtre courante (et xRes en mode fonction) en C826h pour ZPREV ; met le bit 7 de (IY+4)"),
 (0x6AD1, "ZSTD : fenêtre de -10 à 10, graduations à 1, bornes standard du mode"), (0x68FF, "ZDECM : x de -6,3 à 6,3, y de -3,1 à 3,1"),
 (0x6A3E, "ZTRIG : x de -472,5 à 472,5 degrés, y de -4 à 4"), (0x69C0, "ZSQR : Δx = 0,8363636 × Δy autour du centre de la fenêtre"),
 (0x6923, "ZPREV : échange la fenêtre et la copie de C826h"), (0x6951, "ZRCL : fenêtre reprise de la mémoire de zoom"), (0x69BD, "ZSTO : fenêtre copiée dans la mémoire de zoom"),
 (0x699B, "copie les six nombres de la fenêtre du mode courant depuis DE (retenue mise) ou vers DE"),
 (0x6B3C, "bornes standard de θ ou de t : 0, 2π et π/24 (360 et 7,5 en degrés)"),
 (0x6A7C, "yMin = -OP1 et yMax = OP1"), (0x6A80, "xMin = -OP1 et xMax = OP1"),
 (0x4CA1, "curseur libre au centre de l'écran (colonne 63, ligne 32)"), (0x65CD, "remet tous les réglages du graphe à leurs valeurs de départ")]: R(4, a, t)
R(3, 0x6250, "range OP1 dans la variable intégrée de numéro A")
for pg, a, t in [(5, 0x74D7, "solveur : tour du resserrement, sécante gardée par le milieu de b et c"),
 (5, 0x7835, "solveur : met en b le point où |f| est le plus petit"),
 (5, 0x76FF, "solveur : évalue la fonction au point de OP1, retenue mise si le point est sans valeur"),
 (5, 0x77E8, "solveur : tolérance 1E-13 × |b|, ou 1E-999 si b est nul"),
 (5, 0x7673, "solveur : fin, range b ; NO SIGN CHNG ou SINGULARITY selon les valeurs gardées")]: R(pg, a, t)
for pg, a, t in [(5, 0x40C7, "fMin : tour de la méthode de Brent (seuils tol1 et t2, test d'arrêt)"),
 (5, 0x422A, "fMin : pas parabolique, avec la borne b à la place de w"),
 (5, 0x412E, "fMin : pas de la section dorée (0,381966 × distance à la borne la plus éloignée)"),
 (5, 0x431D, "fMin : range x dans la variable, évalue l'expression, change le signe pour fMax"),
 (5, 0x4389, "fMin : compare (borne - x) × q à p")]: R(pg, a, t)
for pg, a, t in [(5, 0x6E24, "fnInt : règle de Gauss-Kronrod à 7 points sur le sous-intervalle i, ajoute K à la somme, rend G - K"),
 (5, 0x6F35, "fnInt : range la valeur dans la variable d'intégration et évalue l'expression"),
 (5, 0x6FCC, "fnInt : tolérance globale, la plus grande de tol et 1E-12 × |somme|"),
 (5, 0x4BEA, "multiplie OP1 par 0,AAA... : mantisse de OP2 remplie du chiffre A (5/9, 8/9)"),
 (5, 0x6FC6, "fnInt : met le bit d'échec (OP6 + 4)"),
 (5, 0x6FE9, "fnInt : remet un sous-intervalle en attente (trois nombres)")]: R(pg, a, t)
for pg, a, t in [(5, 0x4C06, "dessine le champ de pentes (SlpFld) : un segment de pente Q'n par point de la grille"),
 (5, 0x4D34, "dessine le champ de directions (DirFld) à t = dTime : un segment dans la direction des deux équations"),
 (5, 0x4E4F, "grille des champs : écart = 126 / fldRes arrondi au-dessus, 126 unités en largeur, 94 en hauteur, neuf nombres sur la pile"),
 (8, 0x4070, "trace un segment entre deux points pris sur la pile des valeurs (quatre nombres)"),
 (8, 0x4A19, "superpose au tampon du graphe l'image nommée dans OP1 (OU sur 1008 octets)"),
 (8, 0x49B6, "range le tampon du graphe dans l'image nommée dans OP1, créée si besoin"),
 (3, 0x4E76, "EXPLR : trace une seule solution depuis le point du curseur"),
 (3, 0x4F0D, "fin de EXPLR : rend tMin et les valeurs des axes"),
 (3, 0x6728, "valeur de départ d'une solution ; pendant EXPLR, coordonnée du point choisi"),
 (3, 0x7AB0, "contrôle des noms dans une équation : QIn refusé (INVALID), solution hors des axes du champ (FLD-ORDER)"),
 (0x0A, 0x6207, "octets d'axes de EXPLR en CECEh et CED9h selon le format du champ, erreur AXES"),
 (0x0A, 0x6473, "arrondi à l'entier supérieur : -int(-OP1)"),
 (0, 0x19E8, "octet de l'axe horizontal selon le format du champ"),
 (0, 0x1A00, "octet de l'axe vertical selon le format du champ"),
 (0, 0x1A19, "met dans OP1 le nom de l'image FldPic")]: R(pg, a, t)
for pg, a, t in [(3, 0x73D6, "jeton de fonction d'application : nom recopié dans OP1, cherché dans les applications installées, UNDEFINED s'il manque"),
 (0xD, 0x5CFE, "appelle une fonction d'application : programme chargé en D748h si besoin, appel sous filet, programme précédent rechargé"),
 (9, 0x4605, "envoi d'une sauvegarde complète : en-tête de 9 octets (type 1Dh), quatre blocs de mémoire"),
 (9, 0x4337, "réception d'une sauvegarde complète : WARNING, menu 60h, quatre blocs écrits à leur place"),
 (7, 0x5E4F, "écrit le jeton d'une fonction d'application : 8Eh 32h, numéro, octet suivant de l'index, longueur du nom, nom")]: R(pg, a, t)
for pg, a, t in [(0, 0x1B62, "le programme peut-il s'ouvrir dans l'éditeur ? Z (refus) pour un assembleur compilé, 8Eh 28h ou 8Eh 29h"),
 (0, 0x1BA8, "C = 0 si les données commencent par 8Eh 27h, 28h ou 29h (programme assembleur) ; A = second octet"), (0, 0x1BC9, "saute un jeton d'application (8Eh 32h) dans le texte d'un programme"),
 (0, 0x0E00, "vide la zone et les emplacements des applications installées (D621h = haut de la zone)"),
 (6, 0x5830, "éditeur de programmes : titre PROGRAM et saisie du nom"), (6, 0x5A74, "sortie de l'éditeur de programmes : octet 00h en tête, tampon refermé, type remis à 12h"),
 (9, 0x6291, "ouvre un programme dans l'éditeur : texte gardé (00h retiré) ou jetons reconvertis en texte ; type 15h pendant l'édition"),
 (7, 0x6839, "convertit en jetons une variable rangée en texte (programme commençant par 00h, équation)"), (7, 0x5CA5, "convertit en jetons le texte du tampon d'édition"),
 (7, 0x67B5, "convertit des jetons en texte dans le tampon d'édition"), (7, 0x6225, "cherche un nom dans l'index des fonctions des applications installées (C = emplacement)"),
 (3, 0x59FF, "lance le programme nommé dans OP1 : UNDEFINED s'il manque, conversion en jetons si besoin"),
 (9, 0x4000, "envoie l'en-tête d'une variable : paquet 06h de 12 octets (taille, type, longueur du nom, nom)"),
 (9, 0x4425, "réception : nom déjà pris, DUPLICATE NAME et menu 61h (écrasé sans question en liaison silencieuse)"),
 (9, 0x4459, "réception : remplace une variable existante (l'ancienne est supprimée)"), (9, 0x44D3, "réception : MEMORY FULL et menu 63h ; refus 36h de raison 03h en liaison silencieuse"),
 (9, 0x44FB, "réception : crée la variable, envoie l'accord 09h, reçoit les données"), (9, 0x57FE, "le programme d'une application a disparu : zone vidée, applications restantes réinstallées"),
 (0xD, 0x58E0, "écran d'application (28h et plus) : programme de l'emplacement chargé en D748h si besoin"), (0xD, 0x57A5, "recharge en D748h le programme appelant après l'appel d'un module"),
 (0xD, 0x5C92, "cherche un emplacement d'application libre : C = 1 à 3, Z si libre"), (0xD, 0x5ABF, "installe une application : emplacement, blocs copiés sous D621h, menus corrigés, case du menu MATH"),
 (1, 0x45D5, "trois cases d'applications du menu MATH sans effet (genre 6), puis menus 04h et 0Ah reconstruits"),
 (1, 0x45E0, "reconstruit en RAM les deux copies du menu MATH (04h en D64Ch, 0Ah en D62Ch) depuis le modèle 45C1h")]: R(pg, a, t)
for a, t in [(0x5B8A, "flèches pendant la trace (A = 1 droite, 2 gauche, 3 haut, 4 bas)"), (0x5DA9, "trace : flèche droite, colonne + xRes"), (0x5D3A, "trace : flèche gauche, colonne - xRes"),
 (0x60B6, "trace : décale la fenêtre de 8 colonnes (C57Ch), recalcule xMin et xMax"), (0x43BB, "garde en C8E3h la valeur du paramètre du tracé (adresse en C820h)"), (0x43CF, "rend au paramètre du tracé la valeur gardée en C8E3h"),
 (0x7C78, "relie le point courant au précédent selon le style (CEC6h)"), (0x7D92, "mode polaire : paramètre θ, départ θMin"), (0x7DA1, "mode paramétrique : paramètre t, départ tMin"), (0x7DB0, "mode fonction : paramètre x, départ xMin")]: R(4, a, t)
R(0, 0x07AE, "quitte le graphe du solveur : bit 1 de (IY+8) remis, variable temporaire effacée, graphe à retracer"); R(0, 0x00CC, "marque le graphe à retracer (graphdraw)")
R(0xC, 0x5C6C, "efface la variable temporaire de la courbe du solveur (nom 2Ah)"); R(0xC, 0x5D31, "graphe du solveur : bit 1 de (IY+8) mis")
for a, t in [(0x6F8A, "LgstR : Levenberg-Marquardt sur a, b, c, d ; tolMet à 0"), (0x7276, "LgstR : somme des carrés des écarts, pondérée par les fréquences, sur la forme m + h·tanh(k(x - x0) + φ)"),
 (0x70C6, "LgstR : début d'un tour (λ divisé par 10, système 4 × 5, λ sur la diagonale)"), (0x725E, "LgstR : produit d'une correction par le terme du second membre gardé avant la résolution, cumulé dans OP4"),
 (0x7121, "LgstR : paramètres corrigés à l'essai"), (0x7179, "LgstR : correction gardée, nouvelle somme des carrés et paramètres recopiés")]: R(8, a, t)
R(0, 0x1607, "OP1 = OP1 × 10 (exposant + 1), OVERFLOW au dépassement")
for a, t in [(0x4F3C, "valeurs propres : équilibrage, forme de Hessenberg, itérations QR (méthodes d'EISPACK)"), (0x5175, "valeurs propres : réduction à la forme de Hessenberg avec choix du pivot"),
 (0x55E6, "valeurs propres : compte les itérations, Z à la 10e (décalage exceptionnel)"), (0x55F1, "valeurs propres : budget de 30 itérations par ligne (HL = 30 × n)"), (0x579B, "valeurs propres : paire de valeurs trouvée, racine carrée finale")]: R(5, a, t)
R(2, 0x5E94, "eigVc et e^, sin, cos d'une matrice réelle : valeurs propres par 05:4F3Ch"); R(2, 0x7D47, "fonction d'une matrice : appliquée aux valeurs propres, matrice reconstruite"); R(2, 0x7DD0, "applique e^, sin ou cos (jeton dans A) à OP1")
for a, t in [(0x6548, "Z si eigVc (vecteurs demandés) : bit 1 de (IY+0) à 0"), (0x5223, "eigVc : matrice de passage, accumule la réduction de Hessenberg (eltran)"), (0x5483, "eigVc : matrice de passage = identité n × n"),
 (0x58A8, "eigVc : substitution arrière des vecteurs, sautée si la norme est nulle"), (0x5AE2, "eigVc : substitution arrière, vecteur réel"), (0x58DE, "eigVc : substitution arrière, vecteur complexe"),
 (0x5BE0, "eigVc : vecteurs des lignes isolées, produit par la matrice de passage"), (0x5C58, "eigVc : défait la mise à l'échelle et les échanges de l'équilibrage (balbak)"),
 (0x5CDB, "eigVc : norme chaque colonne à 1, plus grande composante réelle positive")]: R(5, a, t)
R(2, 0x73E8, "remplit une matrice n × n avec l'identité (ident, eigVc)")
for a, t in [(0x5A6E, "range B:DE comme position courante (CE1Bh, CE1Ch)"), (0x7783, "lit le jeton suivant sans avancer ; Z sur :, fin de ligne ou fin du programme"),
 (0x75E6, "avance et lit le jeton ; ARGUMENT s'il termine l'instruction"), (0x75F3, "Z sur une virgule ; ARGUMENT en fin d'instruction, SYNTAX sur un autre jeton"),
 (0x7604, "met de côté l'argument suivant, qui ne doit pas être le dernier, dans une équation temporaire"), (0x75FE, "met de côté l'argument suivant, dernier ou non, dans une équation temporaire"),
 (0x4346, "attend la fin de l'instruction, éventuellement après une parenthèse fermante ; sinon SYNTAX")]: R(3, a, t)
for a, t in [(0x7A60, "solveur : crée comme réel une variable absente de l'équation"), (0x7B35, "solveur : descend au bas de la table des symboles l'entrée de la variable (HL)")]: R(3, a, t)
R(12, 0x5AFC, "écran « eqn: » : relève les variables de l'équation (03:59AFh)")
R(4, 0x4616, "trace un cercle : 61 points tous les 6 degrés reliés par _CLine (CIRCL et Circl)"); R(4, 0x460A, "commande Circl : cercle dans la fenêtre de l'utilisateur")
R(9, 0x51EE, "échange x et y dans la première lettre du nom (OP1) : xt et yt"); R(0, 0x1B0E, "reconnaît un nom d'équation des graphes dans OP1 (r, Q, x, y...)")
R(1, 0x7568, "curseur une ligne plus bas, sans dépasser la dernière ligne (D13Eh)"); R(1, 0x75DF, "curseur une ligne plus haut, sans dépasser la première (D13Dh)")
R(9, 0x5D3F, "famille qui suit A dans l'ordre de XMIT ; retenue après les chaînes"); R(9, 0x5D88, "famille qui précède A dans l'ordre de XMIT ; retenue avant les programmes")
R(9, 0x4737, "XMIT : passe en revue les variables (fonction 1Ah) et envoie celles que SELCT a marquées (bit 7)")
R(7, 0x456C, "nom suivant, par ordre alphabétique, dans la famille du type de OP1"); R(7, 0x456F, "nom précédent, par ordre alphabétique, dans la famille du type de OP1")
R(7, 0x4682, "famille d'un type : réel et complexe réunis, bases graphiques réunies en 0Dh, 14h compté avec les équations")
for pg, a, t in [(7, 0x4CC6, "met le réel de OP1 en texte dans OP3, dans la base des modes ; A = place permise, longueur dans BC"),
 (7, 0x4FA2, "texte décimal de OP1 dans OP3 : 12 chiffres, modes Normal, Sci, Eng et Fix ; A = place permise"),
 (7, 0x4CBA, "texte décimal de OP1 à 14 chiffres, sans le mode Fix (champs modifiables)"),
 (7, 0x51E0, "met le complexe de OP1 en texte : deux parties séparées par une virgule, en polaire si le mode le demande"),
 (7, 0x51C9, "base d'affichage tirée des bits 2 à 4 de B (table 51D8h)"),
 (7, 0x55B9, "espaces devant un texte de C caractères pour l'aligner à droite sur 21 colonnes"),
 (7, 0x5664, "passe en mode défilant (bit 3 de (IY+1)) : D140h et D142h à la position de départ"),
 (7, 0x4914, "réécrit le dernier résultat à la position D140h, D142h"),
 (7, 0x48D0, "résultat défilant : un caractère vers la gauche"), (7, 0x48FA, "résultat défilant : un caractère vers la droite"),
 (7, 0x48DE, "résultat défilant : une ligne vers le haut"), (7, 0x48EC, "résultat défilant : une ligne vers le bas"),
 (7, 0x48B4, "écran des statistiques : coefficients PRegC un caractère vers la gauche"), (7, 0x48C2, "écran des statistiques : coefficients PRegC un caractère vers la droite"),
 (7, 0x5576, "l'écran remonte d'une ligne : D142h suit pour un résultat de plusieurs lignes"),
 (6, 0x714E, "écran des statistiques : une ligne vers le haut"), (6, 0x7177, "écran des statistiques : une ligne vers le bas"),
 (6, 0x70D6, "écran des statistiques : flèche vers le bas (1Fh) en tête de la dernière ligne"), (6, 0x7122, "écran des statistiques : flèche vers le haut (1Eh) en tête de la ligne 1"),
 (10, 0x4475, "arrondit OP1 à D décimales"), (10, 0x5040, "remet à zéro le onzième octet de OP1 et de OP2"),
 (10, 0x5824, "touches de l'écran de calcul : flèches vers l'écran des statistiques ou le résultat défilant")]: R(pg, a, t)
for pg, a, t in [(10, 0x4D62, "arc tangente de OP1 sur OP2 : signes et plus grand notés dans D, pseudo-division, quadrant"),
 (10, 0x4D0D, "sin⁻¹ et cos⁻¹ réels : racine de (1+x)(1-x), puis arc tangente à deux arguments"),
 (10, 0x5020, "Z si OP1 est nul ; retenue si |OP1| dépasse 1"),
 (10, 0x4F5B, "tanh⁻¹ près de 1 : moitié du logarithme de (1+x)/(1-x)"),
 (10, 0x4FA0, "sinh⁻¹ et cosh⁻¹ : logarithme de |x| + √(x² ± 1), ou de 2|x| à partir de 10^16"),
 (0, 0x1710, "compare l'exposant de OP1 à -1 : retenue sous 0,1"), (0, 0x1706, "compare l'exposant de OP1 à 1"),
 (0, 0x1700, "compare l'exposant de OP1 à celui de OP2")]: R(pg, a, t)
for pg, a, t in [(3, 0x745D, "jeton 8Eh xx : 2Ah à 2Fh vers les codes 82h à 87h, 30h et plus vers D8h et plus, 27h et 29h refusés"),
 (4, 0x4203, "PxTest : teste le point (ligne, colonne) par _IPoint, 0 ou 1"), (10, 0x5350, "randInt : entier tiré entre deux bornes"),
 (10, 0x524B, "randBin : tirage selon la loi binomiale"), (10, 0x5165, "randNorm : tirage selon la loi normale"),
 (3, 0x49AE, "Goto : cherche Lbl et le nom d'étiquette depuis le début du programme"), (3, 0x49DE, "Goto : écrit la distance de l'étiquette dans les deux octets qui suivent le jeton")]: R(pg, a, t)
for a, t in [(0x4000, "chargeur flash : attente, en-tête, CTS, données, écriture, fin"), (0x40B7, "envoie le refus 36h avec la raison A"),
 (0x410D, "erreur : pile du départ, ERROR!, pause, puis RET sans retour propre"), (0x4124, "pause de 65 535 tours"),
 (0x4136, "envoie CTS (85 09) et attend l'accusé"), (0x4142, "envoie un octet de données en l'ajoutant à la somme"),
 (0x414F, "envoie l'en-tête C472h à C475h, après 250 tours et un test des fils au repos"), (0x417E, "envoie l'octet A, bit de poids faible d'abord"),
 (0x41C0, "reçoit les 10 octets de l'en-tête en C47Bh"), (0x41EB, "reçoit C474h octets et leur somme ; ERR (5Ah) si elle est fausse, sinon accusé"),
 (0x4237, "envoie l'accusé (85 56) avec la longueur du dernier paquet"), (0x4243, "remet l'en-tête gardé en C487h"), (0x424C, "garde l'en-tête C472h en C487h"),
 (0x4254, "reçoit un en-tête : identifiant 85h, 05h, 15h ou 09h, commande, longueur"), (0x427D, "attend le premier bit d'un paquet, environ une minute et demie"),
 (0x42A3, "reçoit un octet, bit de poids faible d'abord"), (0x4318, "attend et lit un en-tête ; commande dans A"), (0x4340, "écrit un message en tête de ligne 0"),
 (0x4350, "place d'un test de touche : XOR A, RET"), (0x4352, "copie un message de 11 octets en C087h"), (0x436C, "copie en C087h la routine d'écriture et l'exécute"),
 (0x43D8, "dessine un caractère de 6 points de large"), (0x448C, "fond une ligne du caractère avec l'écran, inverse si demandé"), (0x449F, "écrit un caractère ; D6h passe à la ligne"),
 (0x44C7, "écrit une chaîne terminée par un octet nul"), (0x44E0, "passe à la ligne, avec défilement en bas de la fenêtre"), (0x4532, "met à zéro l'écran FC00h à FFFFh"),
 (0x4540, "complète la ligne par des espaces"), (0x4583, "adresse du caractère A dans la police : DE + 7 × A"), (0x45A5, "vide l'écran et limite le texte aux lignes 1 à 5")]: R(15, a, t)
R(11, 0x5292, "éditeur de listes : nom de colonne en petite police, limité à 33 points (D082h), ou ________"); R(11, 0x5262, "éditeur de listes : noms des colonnes")
R(0, 0x0FBD, "HL = HL × 10")
for a, t in [(0x4421, "équations différentielles : élément 1 des conditions initiales, puis préparation (4427h)"), (0x4427, "équations différentielles : préparation, t = tMin, conditions initiales, pas"),
 (0x46D2, "équations différentielles : calcul jusqu'à l'instant tracé suivant"), (0x464C, "Euler : EStep pas de longueur tStep/EStep"), (0x4713, "RK : un pas de Bogacki-Shampine, quatre pentes"),
 (0x4BEA, "OP2 = chiffre de A répété dans la mantisse (22h donne 2/9), puis OP1 × OP2"), (0x4B8F, "équations différentielles : filet d'erreur d'un pas, reprise ou arrêt de la courbe"),
 (0x4B87, "équations différentielles : filet de la préparation, UNDEFINED devient DIF EQ SETUP"), (0x4C01, "Z si la méthode est RK, NZ si Euler (bit 5 de (IY+26))"),
 (0x4B56, "OP1 = valeur de la variable t"), (0x4B60, "range OP1 dans la variable t")]: R(5, a, t)
for a, t in [(0x40C1, "RK : méthode de Runge-Kutta pour les équations différentielles"), (0x40CF, "Euler : méthode d'Euler pour les équations différentielles"),
 (0x40DD, "FldOff : aucun champ"), (0x40FA, "DirFld : champ de directions"), (0x40FE, "SlpFld : champ de pentes")]: R(3, a, t)
R(4, 0x7824, "tracé du mode des équations différentielles"); R(4, 0x7A7C, "filet autour du calcul des équations différentielles : BREAK absorbé, autres erreurs relevées")
for a, t in [(0x7116, "Solver à 3 arguments : bornes -1E99 et 1E99"), (0x7101, "Solver à 4 arguments : bornes lues dans une liste de deux éléments"), (0x712A, "solveur : code commun, borne basse < borne haute sinon BOUND"),
 (0x76FF, "solveur : calcule la fonction ; retenue si erreur 1 à 5 ou résultat non réel"), (0x773D, "solveur : filet d'erreur du calcul de la fonction, erreurs 1 à 5 absorbées"),
 (0x769B, "solveur : NZ si OP1 et OP2 sont de signes opposés"), (0x76AE, "solveur : critère d'arrêt, demi-écart <= 1E-13 fois le point"), (0x7781, "solveur : la liste doit avoir deux éléments, sinon DIMENSION"),
 (0x781F, "solveur : point hors des bornes, erreur BAD GUESS"), (0x77CF, "solveur : retenue si OP1 sort des bornes"), (0x7881, "solveur : second point sous l'estimation, au moins la borne basse"),
 (0x789E, "OP1 = min(OP1, OP2)"), (0x78AD, "OP1 = max(OP1, OP2)"), (0x7622, "solveur : lève l'erreur de numéro A"), (0x762D, "solveur : erreur NO SIGN CHNG"), (0x7631, "solveur : erreur BAD GUESS")]: R(5, a, t)
for a, t in [(0x16B4, "met dans OP1 le nom de la variable θ"), (0x16BA, "met dans OP1 le nom de la variable r"), (0x16BF, "met dans OP1 le nom de la variable x"),
 (0x16C6, "met dans OP1 le nom de la variable y"), (0x16CB, "met dans OP1 le nom de la variable t")]: R(0, a, t)
for pg, a, t in [(8, 0x48DC, "mode polaire : r et θ convertis en x et y, rangés dans les variables x et y (adresses en C814h, C81Ah)"), (8, 0x4909, "point polaire sans valeur : OP1 et OP2 marqués du type 20h"),
 (0xA, 0x4FE8, "OP1 = r cos θ, OP2 = r sin θ, depuis r dans OP1 et θ dans OP2"), (4, 0x7DFA, "début du tracé : adresses des données des variables x et y gardées en C814h et C81Ah"),
 (3, 0x62CB, "retrouve la variable x et garde ses adresses"), (3, 0x62BF, "retrouve la variable y et garde ses adresses"), (3, 0x62B9, "retrouve la variable r et garde ses adresses"),
 (3, 0x62B3, "retrouve la variable θ et garde ses adresses"), (3, 0x62C5, "retrouve la variable t et garde ses adresses")]: R(pg, a, t)
for a, t in [(0x7068, "INFLC au graphe : solveur sur der2(expression,x,x), ou nDer(nDer(...)) en mode dxNDer"), (0x711B, "dy/dx au point courant : der1, ou nDer en mode dxNDer"),
 (0x7123, "dr/dθ au point courant : der1, ou nDer en mode dxNDer"), (0x712B, "dy/dt ou dx/dt au point courant : der1, ou nDer en mode dxNDer"),
 (0x7145, "dy/dx en mode polaire : à partir de dr/dθ, de r et de θ"), (0x7192, "dy/dx en mode paramétrique : quotient de dy/dt par dx/dt"),
 (0x6E94, "arc : intégrale de √(1+der1(...)²) par la routine de fnInt"), (0x7054, "remplace der1 par nDer dans l'expression construite, en mode dxNDer"),
 (0x40C2, "OP1 = OP1² + OP2²")]: R(2, a, t)
for a, t in [(0x5336, "DIST : premier point gardé (x en C6AEh, y en C8D6h)"), (0x52B2, "ARC : premier point gardé en C6AEh"), (0x53BA, "TANLN : tangente au point courant")]: R(4, a, t)
for a, t in [(0x549E, "MATH : abscisse du curseur rangée dans lower (C6A4h), opération suivante (+2)"), (0x548B, "MATH : abscisse du curseur rangée dans upper (C6AEh), opération suivante (+2)"),
 (0x552A, "YICPT : équation évaluée en x = 0, erreur DOMAIN sans valeur"), (0x5575, "ROOT : solveur entre lower et upper, estimation au curseur"),
 (0x5594, "∫f(x) : upper au curseur, intégrale (05:705Eh), résultat après ∫f(x)="), (0x55B4, "ENTER pendant la trace : recentre la fenêtre sur le point (zoom de facteur 1)")]: R(4, a, t)
for a, t in [(0x4000, "FMAX au graphe : retenue mise, puis code commun de fMin et fMax"), (0x4003, "FMIN au graphe : retenue nulle, puis code commun de fMin et fMax"),
 (0x70EE, "ROOT au graphe : solveur entre lower (C6A4h) et upper (C6AEh)"), (0x70DB, "ISECT au graphe : solveur entre xMin et xMax"), (0x705E, "∫f(x) au graphe : intégrale entre lower et upper (6BD8h)")]: R(5, a, t)
for a, t in [(0x55E4, "ENTER pendant une opération au curseur : action ou étape suivante selon C555h (dessins, BOX, ZINT, zooms par facteur)"),
 (0x6E12, "trait du point (B, C) au point (D, E)"), (0x6E09, "droite verticale à la colonne du point C558h"), (0x6DFE, "droite horizontale à la ligne du point C558h"),
 (0x6F2C, "point au curseur : allumé (D = 1), éteint (D = 0) ou inversé (D = 2)"), (0x4F66, "TEXT : écrit le caractère A sur le graphe à la position du curseur, en petite police")]: R(4, a, t)
R(8, 0x47AE, "ZINT : une unité par point autour du point choisi, arrondi ; x0 ± 63, y0 ± 31, graduations à 10")
R(8, 0x47FA, "range les nouvelles bornes de la fenêtre (xMax, yMax, xMin, yMin) après BOX")
for a, t in [(0x670D, "ZIN, ZOUT, ZOOMX, ZOOMY : nouvelles bornes autour du point choisi, facteurs (HL) pour y et (DE) pour x, inverses si retenue ; fenêtre précédente gardée"),
 (0x6763, "un axe d'un zoom par facteur : demi-largeur × facteur (ou son inverse si retenue) de part et d'autre du centre")]: R(4, a, t)
for a, t in [(0x7570, "tracé du mode paramétrique : t de tMin à tMax, xt puis yt à chaque pas"), (0x76F1, "tracé du mode polaire : θ de θMin à θMax, r(θ) à chaque pas"),
 (0x7D26, "pas suivant du paramètre : k + 1 en C56Fh, valeur min + k × pas dans OP4 ; retenue quand elle dépasse le maximum"),
 (0x7D23, "pas suivant de t (mode paramétrique, bloc C722h)"), (0x7D1E, "pas suivant de θ (bloc C6C5h)"), (0x7D19, "pas suivant de t (équations différentielles, bloc C793h)")]: R(4, a, t)
R(8, 0x488B, "contrôle de la plage du paramètre : (max - min) du signe du pas, (max - min) / pas sous 65 536, sinon erreur GRAPH WINDOW")
for a, t in [(0x6678, "touches de la ligne des tracés : ENTER ou A2h inverse le tracé, flèches vers les voisins, FFh sort de la ligne"),
 (0x673C, "IX = adresse de l'article courant de la ligne des tracés (liste + 10 × D13Ah), aussi en D13Bh"), (0x67EB, "octet de marche du tracé de l'article IX : C86Bh + (IX+8) / 2")]: R(0xB, a, t)
for a, t in [(0x4038, "envoie un paquet : appareil, commande A, longueur DE, données à partir de HL avec somme de contrôle en C341h, puis la somme"),
 (0x4016, "envoie un paquet dont les données sont rangées à partir de C346h"), (0x401E, "envoie un refus 36h d'un octet : la raison passée dans A"), (0x4021, "envoie un refus 36h, raison dans A, longueur fixée par l'appelant"),
 (0x402B, "accusé de réception, puis les 1 024 octets de l'écran (commande 15h)"), (0x4096, "lit l'en-tête de la réponse ; erreur de liaison si ce n'est pas un accusé de réception 56h"),
 (0x40AF, "envoie une fin de transmission 92h et attend l'accusé"), (0x40B3, "envoie un accord 09h et attend l'accusé"), (0x40B5, "envoie un paquet sans données (commande H) et attend l'accusé"),
 (0x41F8, "reçoit un en-tête de paquet : appareil en C33Dh, commande en C33Eh, longueur en C33Fh"), (0x4235, "attend une activité sur la liaison, puis reçoit un octet"),
 (0x5172, "attend une activité, reçoit l'en-tête d'un paquet et rend la commande dans A"), (0x516A, "comme 5172h, sans les préparatifs de 4235h"),
 (0x52F0, "octet d'appareil à envoyer : 86h, ou 85h si le bit 6 de (IY+21) est mis"), (0x52FA, "fin d'une session de liaison : écran effacé si besoin, sortie de l'écran courant")]: R(9, a, t)
for a, t in [(0x685E, "redessine l'écran de réglages : chaque article de la liste par 6AA4h"), (0x6965, "pose la liste de réglages HL de A articles, article 0, puis redessine"),
 (0x6982, "touches d'un écran de réglages : ENTER, flèches vers les voisins de l'article courant")]: R(1, a, t)
for a, t in [(0x7E57, "Prompt : copie le nom rangé dans OP1 en C324h et l'écrit suivi de « =? » (texte 7E69h), puis 24B8h"),
 (0x7E6C, "variante de 7E57h appelée par Prompt après 30E6h"), (0x7ED9, "Disp d'une valeur : OP1 écrit comme un résultat (07:47B7h)"),
 (0x7F04, "Pause avec une valeur : l'écrit, puis attend ENTER ; les flèches font défiler l'affichage"),
 (0x7EE7, "Pause sans argument : attend ENTER, puis efface C006h et rétablit le numéro d'écran"),
 (0x7F4C, "met de côté le numéro d'écran (C1B4h remis à 0, ancien numéro rendu sur la pile) et le motif AAh de l'indicateur d'activité"),
 (0x7F5A, "Outpt( : colonne 1 à 21 et ligne 1 à D13Eh, sinon erreur DOMAIN ; place le curseur et écrit la valeur")]: R(3, a, t)
for a, t in [(0x7A84, "style de l'équation C559h dans CEC6h (demi-octets de CEEFh, ou 0 / 6 selon grfdot) ; motif de hachure suivant pour les styles 2 et 3"),
 (0x7D0E, "équation suivante à tracer (2F06h), numéro en C559h ; Z s'il n'y en a plus"), (0x74A9, "colonne suivante : C56Fh + xRes tant que la colonne est en deçà de 126"),
 (0x7DB0, "début du tracé d'une équation : colonne 0"), (0x7C0A, "élément suivant d'une équation à liste (D1AAh jusqu'à D1ACh)"), (0x7BCF, "élément de liste 1, nombre d'éléments 0"),
 (0x7B4F, "passage de ZFIT : compare la valeur aux deux extrêmes gardés sur la pile des nombres"), (0x7E39, "remet à zéro le bit 6 du premier octet de B nombres à partir de HL"),
 (0x7C64, "dessine le point de l'équation selon son style (CEC6h)")]: R(4, a, t)
R(3, 0x6814, "élément de liste pendant un tracé : D1ACh fixé par la première liste, erreur DIM MISMATCH si une autre liste diffère")
for a, t in [(0x684E, "pose une liste de réglages : adresse en D137h, nombre d'articles en D139h, article 0"), (0x6A4D, "IX = adresse de l'article de réglage courant (liste + 17 × D13Ah), aussi rangée en D13Bh"),
 (0x6AA4, "écrit le libellé de l'article de réglage IX, en vidéo inverse s'il est le réglage en cours"), (0x6AEF, "applique l'article de réglage IX : valeur à la place des bits du masque dans l'octet réglé, puis drapeaux selon l'octet d'options"),
 (0x69C4, "ENTER sur un écran de réglages : exécute les quatre octets de code de l'article (IX + 11), retour en 685Eh"), (0x6990, "ENTER dans l'éditeur de programmes : tape le libellé du réglage (Fix et son nombre pour les chiffres)"),
 (0x4D55, "accent 1 (article de genre 4) : numéro d'accent en C1A6h"), (0x6B48, "écrit la flèche 1Eh en haut à droite de l'écran (ligne 0, colonne 20)")]: R(1, a, t)
R(0, 0x1ADB, "routine sans appelant : écrit « Willy DO BE DO BE DO » ligne 0 colonne 3, attend, puis revient à l'écran de calcul")
R(3, 0x5936, "fin d'évaluation empilée sur la pile des opérateurs par l'entrée de l'interpréteur : reprend trois valeurs et les remet sur la pile du processeur")
R(4, 0x6065, "zoom ou dessin piloté au curseur : numéro d'opération en C555h d'après les tables 6044h et 6055h")
# --- coordonnées affichées sous le graphe (chapitre 30)
R(4, 0x4814, "crayon en colonne 0 sur la dernière ligne de texte, ligne 8 × (D13Eh) - 7")
R(4, 0x4824, "crayon en colonne 64 sur la dernière ligne de texte")
R(4, 0x4828, "crayon en colonne 0 sur l'avant-dernière ligne de texte, ligne 8 × (D13Eh) - 13")
R(4, 0x4838, "affiche r= et sa valeur, sauf si le bit 6 de (IY+3) est mis")
R(4, 0x4844, "affiche θ= et sa valeur sur l'avant-dernière ligne")
R(4, 0x484D, "affiche θ= et sa valeur en colonne 64")
R(4, 0x4856, "affiche t= et sa valeur sur l'avant-dernière ligne")
R(4, 0x485F, "affiche x= et sa valeur, sauf si le bit 6 de (IY+3) est mis")
R(4, 0x4871, "affiche y= et sa valeur en colonne 64, sauf si le bit 7 de (IY+3) est mis")
R(4, 0x486B, "coordonnées du mode paramétrique : t, puis x et y")
R(4, 0x486E, "coordonnées x et y")
R(4, 0x487D, "coordonnées du mode polaire en RectGC : x, y, puis θ au-dessus")
R(4, 0x4885, "coordonnées polaires avec t au-dessus")
R(4, 0x4888, "coordonnées polaires en PolarGC : r et θ")
R(4, 0x488D, "coordonnées du graphe du solveur : inconnue (nom en C9EEh) au-dessus, left-rt en bas")
R(4, 0x48BA, "affiche nom= puis la valeur de la variable de ce nom (OP1+1 = HL) ; avec H = 2Ah, le texte left-rt=")
R(4, 0x49CD, "affiche le nombre de A:HL sur 12 caractères, suivi de deux espaces")
R(4, 0x4950, "affiche en haut à droite le numéro A de la courbe suivie ; le programme EXPR peut le remplacer")
R(4, 0x49E4, "écrit A en deux chiffres décimaux : dizaines dans A (Z si nulles), unités dans B")
R(4, 0x4A19, "affiche l'invite d'une opération du menu MATH (HL = texte)")
R(4, 0x4A75, "coordonnées de la trace d'un histogramme : Min, Max et n")
R(4, 0x4AD8, "coordonnées de la trace d'une boîte : minX, Q1, Med, Q3 ou maxX selon la position")
R(4, 0x504F, "affichage sous le graphe selon l'opération en cours (C555h)")
R(4, 0x50F0, "choisit les coordonnées à afficher selon le mode et le format RectGC ou PolarGC")
R(4, 0x6423, "ligne du curseur d'après y, rangée en C556h ; y incalculable : bit 7 de (IY+3)")
R(4, 0x647B, "colonne du curseur d'après x, rangée en C557h ; x incalculable : bit 6 de (IY+3)")
R(4, 0x6508, "remet à 0 les bits 6 et 7 de (IY+3), coordonnées calculables")
R(8, 0x5EA9, "trace d'un tracé statistique : P et son numéro en haut à droite, puis les coordonnées selon le type")
# --- tracé simultané et styles (chapitre 30)
R(4, 0x74BF, "tracé simultané (SimulG) : toutes les équations colonne par colonne, un passage par élément de liste")
R(4, 0x7BA4, "tracé simultané : équation suivante de la colonne, rang en C558h ; Z quand la colonne est finie")
R(4, 0x7C48, "relit dans OP4 la valeur précédente de l'équation de rang C558h (case de 10 octets) ; DE = adresse de la case")
R(4, 0x74B8, "temporisation du cercle animé : calcule le sinus de 1 sans utiliser le résultat")
R(4, 0x7C90, "styles 4 et 5 : cercle effacé au point précédent, dessiné au point courant ; trait seulement pour le style 4")
R(4, 0x6CFE, "dessine point par point un motif de 5 lignes (HL) centré en (B, C), mode D")
R(4, 0x6D69, "efface le cercle à l'écran en y recopiant le tampon (mode 4)")
R(4, 0x6D7A, "dessine le cercle de la trajectoire à l'écran (mode 1) ; met le bit 4 de (IY+20)")
R(4, 0x6E92, "hachure : colonne de points espacés de CEC4h, vers le haut (style 2) ou le bas (style 3), motif selon CEC0h")
R(4, 0x6F4F, "trait épais : ajoute au point un voisin choisi d'après le point précédent (CECBh)")
R(4, 0x7B80, "après chaque point du tracé : ENTER met en pause (Pause), ON arrête le tracé ; pendant ZFIT, ON lève BREAK")
R(4, 0x73F2, "fin anticipée du tracé (touche ON) : tampon recopié si besoin, pile des valeurs remise, sans erreur")
R(9, 0x48DE, "liaison silencieuse 47h : range les 32 octets reçus en C35Ch")
R(9, 0x48FA, "liaison silencieuse 74h : renvoie les 32 octets de C35Ch dans un paquet 47h")
R(9, 0x497C, "liaison silencieuse B7h : envoie un élément d'une liste (numéro) ou d'une matrice (colonne, ligne)")
R(4, 0x4B2B, "coordonnées de la trace en mode des équations différentielles : t au-dessus quand aucun axe n'est t, puis les deux axes (D1AEh, D1AFh)")
R(4, 0x4F60, "TEXT : écrit sur le graphe le caractère de la touche (4F66h), puis reprend l'affichage du curseur (501Ch)")
R(9, 0x4135, "reçoit les données du paquet en cours dans le tampon C346h, avec la somme de contrôle")
R(9, 0x413E, "reçoit un paquet de données directement dans la variable (adresse absolue), après contrôle de la commande 15h et de la longueur")
R(9, 0x423C, "attend qu'un fil du link quitte le repos, en dormant (HALT) entre deux lectures du port 7")
R(9, 0x424D, "reçoit un octet en montrant l'indicateur d'activité")
R(9, 0x43E0, "trie l'en-tête reçu selon le type : variable (4425h), réglages de fenêtre 17h à 1Ah, mémoire de zoom 1Bh (43FDh), au-delà erreur de liaison")
R(9, 0x52A2, "cherche la variable nommée dans OP1 ; si elle manque, refus 36h de raison 01h")
R(9, 0x5312, "liste des variables (demande A2h de type 15h) : envoie d'abord la mémoire libre, 3 octets dans un paquet de données")
R(4, 0x6CCB, "dessine le curseur du graphe : motif de 04:6D8Bh choisi d'après l'opération (A) ; croix en X pour le curseur libre, carré aux coins prolongés pour TRACE et MATH")
R(4, 0x6C12, "triangles des bornes : à droite de la borne gauche (C6A4h), à gauche de la borne droite (C6AEh), selon l'étape en cours")
R(6, 0x6FB6, "écran des résultats statistiques : titre (6E34h), lignes (6E4Eh), équation (6EF8h), noms des rangs (6F76h) ; modèle 0Ah pour OneVar")
R(7, 0x4889, "écrit Done à partir de la colonne 17 (texte 2583h)")
R(8, 0x7F06, "getKy : lit et efface C006h, traduit le code de balayage par la table 7F21h, nombre dans OP1")
for a, t in [(0x4A4A, "STGDB : crée la base de données graphique du mode courant (types 0Dh à 10h)"), (0x4F7A, "bloc de RAM du mode courant pour une base de graphe : début en HL, longueur en C399h"),
 (0x4C20, "RCGDB : recopie une base de données graphique")]: R(8, a, t)
R(3, 0x664D, "erreur DATA TYPE pour les types 08h, 09h et 0Dh à 12h (AND 1Fh)")
for a, t in [(0x5A6F, "TRACE ou article du menu MATH : numéro d'opération en C555h (tables 5A11h et 5A21h), colonne de départ en C56Fh (table 5A31h)"),
 (0x595E, "code EVAL (FED7h) : C55Ah à 0 et retour au curseur (5978h) ; autre code : recherche en 5A6Fh")]: R(4, a, t)
for a, t in [(0x7AF5, "modèle 08h, droite médiane-médiane : points résumés X1 à Y3, puis a et b"), (0x7C43, "OP1 = somme des trois nombres qui se suivent à partir de HL"),
 (0x6F8A, "LgstR (modèle 0Bh) : tolMet à 0, puis calcul en boucle")]: R(8, a, t)
for a, t in [(0x68B4, "SinR (modèle 0Ch) : au moins quatre points (DIMENSION), nombre de tours inférieur à 17 (DOMAIN), puis période donnée (6B73h) ou estimation"),
 (0x6958, "SinR : sommes sur les triplets d'ordonnées successives, centrées sur leur moyenne"),
 (0x69E7, "SinR : système 3 × 4 de la relation y(k+1) = α·y(k) + β·y(k-1) + γ, résolu par élimination"),
 (0x6A7E, "SinR : cos(bh) = (α/4)(1 - 1/β), SINGULAR MAT s'il vaut 1 ou plus en valeur absolue"),
 (0x6AC2, "SinR : seuil d'arrêt, somme des carrés des écarts à la moyenne × 10^-10"),
 (0x6AE6, "SinR : pas moyen des abscisses (pente de x selon le rang), puis b = arccos / pas"),
 (0x6B73, "SinR avec période : seuil d'arrêt, puis b = 2π / période (constante 2π en 1556h)"),
 (0x6BE1, "SinR : début des tours de Gauss-Newton sur P, Q, d et b (système 4 × 5)"),
 (0x6C05, "SinR : début d'un tour"), (0x6C1B, "SinR : contribution d'un point au système"),
 (0x6DD1, "SinR : corrections ajoutées aux paramètres, baisse attendue comparée au seuil"),
 (0x6E6B, "SinR : a = racine de P² + Q², c = angle du point (P, Q), rangement de a à d"),
 (0x6EB9, "SinR : produit ajouté à une case du système"),
 (0x6FB4, "LgstR : bornes des abscisses et somme des fréquences (points de fréquence nulle ignorés)"),
 (0x7009, "LgstR : au moins quatre points (STAT), valeurs de départ m, h, k, φ et seuil n·h²·10^-20"),
 (0x71DC, "LgstR : passage de m + h·tanh(k(x - x0) + φ) à a, b, c, d")]: R(8, a, t)
for a, t in [(0x743B, "solveur : nouvelle série de balayage, intervalle du point qui précède le meilleur au dernier point, découpé en dix pas"),
 (0x748B, "solveur : fin des séries, essai de la borne haute puis de la borne basse"), (0x7858, "solveur : évalue une borne ; retenue si elle n'a pas de valeur ou pas de signe opposé au meilleur point")]: R(5, a, t)
R(1, 0x71BC, "_putmap, colonne multiple de 4 ; à la colonne 20, le point 126 est effacé (masque FDh) pour séparer le texte de l'indicateur d'activité, au point 127")
R(0, 0x16F6, "teste le bit 0 de (IY+0) : éléments complexes"); R(0, 0x16FB, "lève le bit 0 de (IY+0) : éléments complexes"); R(0, 0x172D, "baisse le bit 0 de (IY+0) : éléments réels")
R(2, 0x4F3F, "liste élément par élément : un résultat complexe fait convertir la liste déjà construite, puis lever le bit 0 de (IY+0)")
for a, t in [(0x6386, "modèles 00h à 03h : a reçoit le terme constant et b la pente (échange)"), (0x6ED0, "ln x si le bit 1 du modèle est mis (LnR, PwrR), ln y si le bit 0 l'est (ExpR, PwrR)"),
 (0x6561, "régressions : sommes pondérées de (x - x̄)^k et de (y - ȳ)·(x - x̄)^k"), (0x6726, "droite : pente = Σ(x - x̄)(y - ȳ) / Σ(x - x̄)²"), (0x675D, "polynôme : équations normales résolues par élimination"),
 (0x676A, "corr = Σ(x - x̄)(y - ȳ) / √(Σ(x - x̄)² × Σ(y - ȳ)²), droite seulement"), (0x67A5, "table des coefficients du binôme, retour aux puissances de x"),
 (0x685B, "coefficients rangés du plus haut degré au terme constant, exponentielle pour ExpR (les deux) et PwrR (terme constant)")]: R(8, a, t)
for a, t in [(0x440B, "Shade( : résolution (1 à 8) en CECDh, motif (1 à 4) moins 1 en CEC0h"), (0x4555, "Shade( : bit 6 de (IY+20) levé, l'écart des hachures vient de la résolution"),
 (0x6D47, "marque d'un tracé statistique : 0 petit carré creux, 1 petite croix ; 2 sans dessin, retenue nulle"), (0x4FE1, "Input sans argument : opération 07h, curseur en croix au centre vide")]: R(4, a, t)
for a, t in [(0x62E4, "octet de classe d'un jeton : longueur du nom dans A, bit 7 dans la retenue, bit 6 dans le signe"), (0x67A8, "écrit l'espace due (bit 1 de (IY+19)) avant un jeton dont la classe a le bit 7"),
 (0x6490, "compte l'espace due (bit 1 de (IY+19)) avant un jeton dont la classe a le bit 7"), (0x63A8, "une espace sera due avant le jeton suivant (bit 6 de la classe, ou nom de variable)")]: R(7, a, t)
R(3, 0x587A, "lancement : un premier jeton 8Eh 29h (BASIC fermé à l'éditeur) est sauté ; 8Eh 27h et 8Eh 28h donnent SYNTAX"); R(3, 0x7460, "jeton 8Eh 29h ou 8Eh 27h rencontré en cours de programme : SYNTAX")
R(9, 0x585B, "appelle pour un emplacement la routine désignée par le dernier mot du second descripteur (D722h + 2 × emplacement)"); R(0xD, 0x58BA, "entrée 56E4h : charge au besoin le programme principal de l'application en D748h et appelle la routine HL"); R(0xD, 0x5B64, "range le dernier mot du second descripteur en D722h + 2 × emplacement")
R(0xA, 0x50F8, "y^x : exposant entier de 1 à 99, multiplications successives (compteur en décimal codé binaire)"); R(0xA, 0x5126, "y^x : cas général, logarithme puis exponentielle")
R(0xA, 0x4839, "sinus et cosinus en radians quel que soit le mode (code 81h), pour SinR")
for a, t in [(0x6A2A, "filet d'erreur de ZSQR : une erreur de numéro 1 à 5 devient l'erreur 21 ZOOM")]: R(4, a, t)
from ctxinfo import INFO as _CI, ECRAN as _EC, rstart_of as _rs
R(0, 0x00C5, "remet le bit 2 de (IY+27) et marque le graphe à retracer (graphdraw, par 001Bh)"); R(0, 0x00D6, "graphe à retracer : comme 00CCh, sans lever le bit 1 de (IY+21)"); R(0, 0x00E6, "graphe à retracer et, hors calcul du graphe ou de la table, table à recalculer (bit 1 de (IY+22)) ; appelée à la suppression d'une variable marquée par le bit 6 de son type")
R(4, 0x7235, "début du calcul des équations pour le graphe : bit 1 de (IY+3) levé"); R(4, 0x7413, "fin du tracé : bit 1 de (IY+3) remis"); R(4, 0x7479, "préparation des équations différentielles : bit 6 du type retiré de t et des Qn, posé sur les QIn et les Q'n")
R(3, 0x5F0B, "lecture pendant le calcul du graphe ou de la table : bit 6 levé dans le type de la variable"); R(3, 0x5EFC, "lit la valeur d'une variable désignée par son nom dans une expression ; recalcule une liste à formule (5F8Fh)"); R(3, 0x6519, "rangement dans une variable qui existe déjà : ancien type gardé, formule détachée, graphe à retracer si le type portait le bit 6 (657Ch)"); R(0xB, 0x57B1, "table : bit 1 de (IY+3) levé pendant le calcul des valeurs"); R(0xB, 0x58DD, "table : bit 1 de (IY+3) levé pendant le calcul des valeurs")
R(0xB, 0x5958, "table : valeurs recalculées si le bit 1 de (IY+22) est levé, puis bit remis"); R(0xB, 0x598D, "table : valeurs recalculées si le bit 1 de (IY+22) est levé, puis bit remis")
R(7, 0x5CFD, "conversion en jetons : traduit le mot qui commence au curseur, selon la classe rendue par 601Fh"); R(7, 0x601F, "rend la classe (table 77D5h) et la longueur du plus long mot reconnu par l'automate de 792Fh, avec retour arrière")
R(7, 0x620D, "liste 1 de la conversion : 180 mots à jeton d'un octet (6B7Dh)"); R(7, 0x6213, "liste 2 : 62 variables intégrées (771Dh), comparaison exacte"); R(7, 0x6219, "liste 3 : 47 mots à jeton de deux octets (732Fh)"); R(7, 0x621F, "liste 4 : 8 résultats de nom 3Ch (77C4h), comparaison exacte")
R(7, 0x5E9F, "conversion en jetons : recopie en clair les C07Ah caractères du mot"); R(7, 0x5F35, "conversion en jetons : nombre après un nombre, reste de l'instruction gardé en clair après FFh et une espace"); R(7, 0x5F43, "conversion en jetons : échec, reste de l'instruction gardé en clair après FFh, jusqu'à : ou fin de ligne")
R(7, 0x5F64, "conversion en jetons : vérifie que le trou garde E octets, sinon arrêt et bit 2 de (IY+19)"); R(7, 0x5FCD, "copie le mot dans OP1 ; retenue s'il dépasse 8 caractères"); R(7, 0x5FF2, "conversion en jetons : retire le texte du mot (la fin du trou avance de C07Ah)")
R(7, 0x5EE1, "conversion en jetons : flèche ►, placée devant le dernier nom écrit (adresse en C077h) ; échec sinon"); R(7, 0x63AD, "nombre de caractères qu'un jeton donnera en texte"); R(7, 0x630A, "taille en octets d'un jeton et de ses données"); R(7, 0x6497, "avant la reconversion en texte : vérifie que le trou suffit pour tous les jetons, MEMORY sinon")
R(7, 0x6266, "compare OP1 à un nom rangé, sans tenir compte des majuscules ni des espaces du nom rangé ; rend le code qui suit"); R(7, 0x625C, "compare OP1 à un nom rangé, à l'octet près ; rend le code qui suit")
R(0xA, 0x49DA, "rotations : range le compte du niveau (C0B7h à C0BEh) après la décomposition de l'angle"); R(0xA, 0x49FC, "rotations : D = (11 - compte) / 2 multiplications par 1 ± 10^-2k pour le niveau"); R(0xA, 0x4A73, "rotations : compte arrondi au nombre pair inférieur, nombre de rotations du niveau")
R(7, 0x66B6, "reconversion de 8Eh 32h : espace avant et après le nom selon les bits 1 et 0 du quatrième octet")
R(0xC, 0x66E0, "retire une équation de la sélection (bit 5) ; graphe à retracer seulement si le bit 3 du type est nul"); R(0xC, 0x66F8, "sélectionne une équation : type 14h et bit 0 de (IY+21) si aucun retracé complet n'est demandé")
R(4, 0x71E0, "début du tracé : bits 1-0 de (IY+21) à 01, ancienne image recopiée (6B72h) au lieu d'effacer"); R(8, 0x4FFD, "parcours des équations du mode, action en A (C096h) : 1 type 14h vers 0Ah, 3 FnOn, 4 FnOff, 5 suppression")
R(8, 0x4FEC, "StGDB : compte les équations du mode (C0A1h) et leur taille (C09Fh)"); R(8, 0x504B, "action 1 : une équation de type 14h repasse au type 0Ah")
R(3, 0x5EDA, "équation définie par = : type 14h pour un nom de code 3Bh, 0Ah sinon"); R(3, 0x6704, "crée l'équation partenaire xt ou yt de même numéro"); R(3, 0x6696, "sélectionne une équation définie par = (un couple xt, yt seulement si les deux ont un contenu)")
R(8, 0x4AF7, "StGDB : écrit l'octet de format, (IY+26) en mode différentiel, le bloc du mode"); R(8, 0x4B7D, "StGDB, mode différentiel : condition initiale QIn après l'équation (00h et réel, 04h et liste, ou 00h et OP1)"); R(8, 0x4F54, "bloc des styles du mode : 50 octets, ou 5 en mode différentiel")
R(0, 0x174C, "Z si le type est une équation : 0Ah ou 14h"); R(8, 0x51E1, "FnOff sans argument : retire chaque équation de la sélection et appelle 00CCh")
R(0xB, 0x4661, "éditeur de listes, touche haut : élément précédent, ou nom de la colonne"); R(0xB, 0x46A2, "éditeur de listes, touche bas : élément suivant, jusqu'à 9999"); R(0xB, 0x46CF, "éditeur de listes, touches droite et fin de ligne : colonne suivante")
R(0xB, 0x4729, "éditeur de listes, touches gauche et début de ligne : colonne précédente"); R(0xB, 0x4786, "éditeur de listes, DEL : retire l'élément, ou la colonne sur la ligne du nom"); R(0xB, 0x47C8, "éditeur de listes, INS : insère 0, ou une colonne sur la ligne du nom")
R(0xA, 0x451B, "logarithme : branche 2 atanh((x-1)/(x+1)) quand 0,9 < x < 2"); R(5, 0x6A50, "équilibrage d'une matrice complexe : même puissance de 10 sur l'exposant de la partie imaginaire (OP2)"); R(8, 0x4829, "ZFIT : un passage du tracé sans dessin, puis yMin et yMax aux extrêmes trouvés")
R(0xC, 0x5105, "éditeur de matrices : routine des touches (première adresse du descripteur 0C:508Dh)")
for _d, _I in _CI.items():
    _k = (_d >> 14, (_d & 0x3FFF) + 0x4000)
    for _o in _I['inst']:
        _o = 0x18000 + 0x3394 if _k == (6, 0x7420) else _rs(_o)   # l'installation 06:7394h suit une étiquette du code non atteint, pas la routine 06:7384h
        if _k in _EC: R(_o >> 14, (_o & 0x3FFF) + (0x4000 if _o >> 14 else 0), 'installe le contexte %02X:%04Xh : %s' % (_k[0], _k[1], _EC[_k]))
from ctxinfo import members as _members
_MEMB = _members()
from autoroles import auto as _auto
for _o, _t in _auto(ROLES).items():
    if _o not in ROLES: ROLES[_o] = _t
from membres import members as _mb
for _o, _t in _mb(ROLES).items():
    if _o not in ROLES: ROLES[_o] = 'utilisée seulement par ' + _t
for _o, _k in _MEMB.items():
    if _o not in ROLES: ROLES[_o] = 'partie de l\'écran %s (contexte %02X:%04Xh)' % (_EC[_k], _k[0], _k[1])
# regroupement des mentions répétées (plusieurs filets d'erreur ou plusieurs installations pour la même adresse)
import re as _re
for _o, _t in list(ROLES.items()):
    _parts = _t.split(' ; '); _f = [x[len('reprise après une erreur, filet posé en '):] for x in _parts if x.startswith('reprise après une erreur, filet posé en ')]
    if len(_f) > 1:
        _rest = [x for x in _parts if not x.startswith('reprise après une erreur, filet posé en ')]
        _rest.append('reprise après une erreur, filets posés en ' + ', '.join(_f[:6]) + (' et %d autres' % (len(_f) - 6) if len(_f) > 6 else ''))
        ROLES[_o] = ' ; '.join(_rest)
if __name__ == '__main__': print(len(ROLES), 'rôles ;', len(ENTRYNOTE), 'entrées de table commentées')

