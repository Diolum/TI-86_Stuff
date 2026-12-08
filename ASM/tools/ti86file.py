#!/usr/bin/env python3
"""ti86file : lire et ecrire les fichiers de la TI-86 (.86p programme, .86s chaine, .86g groupe).

En bibliotheque (c'est ce que fait asm86.py) :
    import ti86file
    ti86file.write('JEU.86p', [ti86file.program('JEU', code)])

En ligne de commande :
    python3 ti86file.py info fichier.86p               liste les variables du fichier et controle sa somme
    python3 ti86file.py paquet code.bin -n JEU         octets bruts -> JEU.86p (programme assembleur)
    python3 ti86file.py paquet table.bin -n TABLE --chaine     octets bruts -> TABLE.86s (chaine)
    python3 ti86file.py groupe -o tout.86g a.86p b.86s        plusieurs fichiers -> un seul
    python3 ti86file.py extraire fichier.86p           ecrit le contenu de chaque variable dans NOM.bin

Le format est decrit dans docs/reference-fichiers.md.
"""
import struct
import sys

SIGNATURE = b'**TI86**\x1a\x0a\x00'
TYPES = {0x00: 'reel', 0x01: 'complexe', 0x02: 'vecteur reel', 0x03: 'vecteur complexe', 0x04: 'liste reelle',
         0x05: 'liste complexe', 0x06: 'matrice reelle', 0x07: 'matrice complexe', 0x08: 'constante reelle',
         0x09: 'constante complexe', 0x0A: 'equation', 0x0C: 'chaine', 0x0D: 'base graphique', 0x0E: 'base graphique',
         0x0F: 'base graphique', 0x10: 'base graphique', 0x11: 'image', 0x12: 'programme'}
T_CHAINE, T_PROGRAMME = 0x0C, 0x12


def var(type_, name, content):
    """Variable a longueur variable (chaine, programme...) : son contenu, precede de sa taille sur 2 octets."""
    nm = name.encode('latin-1')
    if not 1 <= len(nm) <= 8: raise ValueError('nom de 1 a 8 caracteres : %r' % name)
    if len(content) > 0xFFFF - 2: raise ValueError('contenu trop long')
    return (type_, nm, struct.pack('<H', len(content)) + bytes(content))


def program(name, code):
    """Programme assembleur sous forme compilee : 8Eh 28h puis le code machine (lance en D748h par Asm()."""
    return var(T_PROGRAMME, name, b'\x8e\x28' + bytes(code))


def string(name, content):
    """Variable chaine : des octets quelconques, par exemple les donnees d'un programme."""
    return var(T_CHAINE, name, content)


def write(path, variables, comment='Fichier cree par ti86file'):
    """Ecrit un fichier : une variable (.86p, .86s) ou plusieurs (.86g). variables : liste de (type, nom, donnees)."""
    d = bytearray()
    for t, nm, data in variables:
        d += struct.pack('<HHBB', 12, len(data), t, len(nm)) + nm.ljust(8, b' ') + struct.pack('<H', len(data)) + data
    c = comment.encode('latin-1')[:42].ljust(42, b'\0')
    with open(path, 'wb') as f:
        f.write(SIGNATURE + c + struct.pack('<H', len(d)) + bytes(d) + struct.pack('<H', sum(d) & 0xFFFF))


def read(path):
    """Lit un fichier : rend (commentaire, [(type, nom, donnees)], somme_correcte)."""
    with open(path, 'rb') as f: b = f.read()
    if b[:11] != SIGNATURE: raise ValueError('%s : ce n\'est pas un fichier de TI-86 (signature **TI86** absente)' % path)
    comment = b[11:53].rstrip(b'\0').decode('latin-1')
    n = struct.unpack_from('<H', b, 53)[0]
    d = b[55:55 + n]
    if len(d) != n or len(b) < 57 + n: raise ValueError('%s : fichier tronque' % path)
    ok = struct.unpack_from('<H', b, 55 + n)[0] == sum(d) & 0xFFFF
    out, p = [], 0
    while p < n:
        entete, taille, t, ln = struct.unpack_from('<HHBB', d, p)
        nm = d[p + 6:p + 6 + ln]
        p += 2 + entete                 # l'en-tete d'une variable fait 12 octets (nom sur 8) ; certains outils en ecrivent moins
        taille2 = struct.unpack_from('<H', d, p)[0]
        out.append((t, nm, d[p + 2:p + 2 + taille2])); p += 2 + taille2
    return comment, out, ok


def _nom_sur(nom):
    import re
    if not re.fullmatch(r'[A-Za-z][A-Za-z0-9]{0,7}', nom):
        raise ValueError('nom refuse : %r (une lettre, puis lettres ou chiffres, 8 caracteres au plus)' % nom)
    return nom


def main(argv):
    import argparse, os
    p = argparse.ArgumentParser(description='Fichiers de la TI-86 : info, paquet, groupe, extraire')
    s = p.add_subparsers(dest='cmd', required=True)
    a = s.add_parser('info', help='liste les variables d\'un fichier'); a.add_argument('fichier', nargs='+')
    a = s.add_parser('paquet', help='octets bruts -> programme (.86p) ou chaine (.86s)')
    a.add_argument('binaire'); a.add_argument('-n', '--nom', required=True); a.add_argument('-o', '--sortie')
    a.add_argument('--chaine', action='store_true')
    a = s.add_parser('groupe', help='plusieurs fichiers -> un seul (.86g)')
    a.add_argument('fichier', nargs='+'); a.add_argument('-o', '--sortie', required=True)
    a = s.add_parser('extraire', help='ecrit le contenu de chaque variable dans NOM.bin')
    a.add_argument('fichier'); a.add_argument('-d', '--dossier', default='.')
    o = p.parse_args(argv)
    try:
        if o.cmd == 'info':
            for f in o.fichier:
                c, vs, ok = read(f)
                print('%s : %d variable(s), somme de controle %s, commentaire « %s »' % (f, len(vs), 'juste' if ok else 'FAUSSE', c))
                for t, nm, data in vs:
                    genre = TYPES.get(t, 'type %02Xh' % t)
                    if t == T_PROGRAMME and data[2:4] == b'\x8e\x28': genre = 'programme assembleur'
                    print('    %-8s  %-22s %6d octets' % (nm.decode('latin-1'), genre, len(data)))
        elif o.cmd == 'paquet':
            with open(o.binaire, 'rb') as f: code = f.read()
            nom = _nom_sur(o.nom)
            sortie = o.sortie or nom + ('.86s' if o.chaine else '.86p')
            write(sortie, [string(nom, code) if o.chaine else program(nom, code)])
            print('%s : variable %s, %d octets' % (sortie, nom, len(code)))
        elif o.cmd == 'groupe':
            vs = []
            for f in o.fichier: vs += read(f)[1]
            write(o.sortie, vs)
            print('%s : %d variables' % (o.sortie, len(vs)))
        elif o.cmd == 'extraire':
            for t, nm, data in read(o.fichier)[1]:
                chemin = os.path.join(o.dossier, nm.decode('latin-1') + '.bin')
                with open(chemin, 'wb') as f: f.write(data[2:] if t in (T_CHAINE, T_PROGRAMME, 0x0A) else data)
                print(chemin)
    except (ValueError, OSError) as ex:
        print('Erreur : %s' % ex, file=sys.stderr)
        return 1
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
