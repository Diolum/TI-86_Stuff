"""Assemble DOOM86 : le programme (DOOM86, en D748h), ses donnees (chaine DOOM86D, recopiee en 4000h) et les niveaux
(chaine DOOM86N).
python3 build.py        : ../programme/DOOM86.86p, DOOM86D.86s, DOOM86N.86s et DOOM86.86g (les trois ensemble)
python3 build.py test   : version de controle sans objets ni arme ni textes dans la vue (comparaison avec ref.py)"""
import sys, os, re, json
ICI = os.path.dirname(os.path.abspath(__file__)); os.chdir(ICI); sys.path.insert(0, ICI)
import z80asm, ti86file
import export, graphismes

TEST = len(sys.argv) > 1 and sys.argv[1] in ('test', 'testb')
BAS = len(sys.argv) > 1 and sys.argv[1] in ('testb', 'bas')   # bas detail des le depart (testb : version de controle)
SECRET = len(sys.argv) > 1 and sys.argv[1] == 'secret'   # essai sur un autre trajet (passage secret, porte rouge)
FUSIL = len(sys.argv) > 1 and sys.argv[1] == 'fusil'     # essai : le fusil du passage secret, puis un baril
BARIL = len(sys.argv) > 1 and sys.argv[1] == 'baril'     # essai : un baril tire de pres, blessures et obstacles comme en jeu
ESSAI = len(sys.argv) > 1 and sys.argv[1] in ('essai', 'secret', 'fusil', 'baril')
ARMES = len(sys.argv) > 1 and sys.argv[1] == 'armes'     # essai : une vraie partie avec toutes les armes, leurs munitions, 200 % de sante et d'armure    # en jeu (vulnerable), mais avec les touches de la demo
import physique
NIVESSAI = int(os.environ.get('DOOM_NIV', '0'))          # version de controle sur un autre niveau, avec son trajet (verif.py)
if NIVESSAI:
    open('donnees.asm', 'w').write(export.exporter([tuple(t) for t in json.load(open(os.environ.get('DOOM_TRAJ', 'trajets.json')))[str(NIVESSAI)]], NIVESSAI))
else:
    open('donnees.asm', 'w').write(export.exporter(physique.TRAJET_SECRET if SECRET else physique.TRAJET_FUSIL if FUSIL else physique.TRAJET_BARIL if BARIL else None))
open('graphismes.asm', 'w').write(graphismes.asm())
parties = ['asm/noyau.asm', 'asm/jeu.asm', 'asm/moteur.asm']
from gabarit import boucles
prog = '\n'.join(open(p).read() for p in parties)
prog, page = boucles(export.equates() + prog, open('donnees.asm').read() + open('asm/page.asm').read() + open('asm/choses.asm').read() + open('graphismes.asm').read())
src = prog + '\nFINPROG:\n        org 4000h\n' + page + '\nFINDON:\n'
if BAS:
    a6 = "        xor a                       ;@D\n"
    assert src.count(a6) == 1
    src = src.replace(a6, "        ld a,1\n")
if NIVESSAI:
    a7 = "        ld a,0\n        jr z,ti6\n"
    assert src.count(a7) == 1
    src = src.replace(a7, "        ld a,%d\n        jr z,ti6\n" % NIVESSAI)
    a8 = "        xor a\n        ld (NIVDEP),a\n"
    assert src.count(a8) == 1
    src = src.replace(a8, "        ld a,%d\n        ld (NIVDEP),a\n" % NIVESSAI)
if TEST:
    src = '\n'.join(('; ' + l if ';@T' in l else l) for l in src.split('\n'))
if ARMES:
    a5 = "        ret                         ;@RAZINV\n"
    assert src.count(a5) == 1
    src = src.replace(a5, "        ld a,0FFh\n        ld (ARMES),a\n        ld a,200\n        ld (SANTE),a\n        ld (ARMUR),a\n        ld (MUNI),a\n        ld (CELL),a\n        ld a,1\n        ld (ARMTY),a\n        ld a,50\n        ld (CART),a\n        ld (ROQ),a\n        ret\n")
if ESSAI:
    a1 = "        cp 50                       ; environ 7 secondes : la demo\n        jr c,ti1\n        ld a,1"
    a2 = "bo4:    call CHARME                 ; F1, F2 : changer d'arme\n        ld a,(KEYS)"
    assert src.count(a1) == 1 and src.count(a2) == 1
    src = src.replace(a1, a1[:-1] + "2").replace(a2, "bo4:    call JOUEDEMO\n        jp c,TITRE")
    a3 = "pa6b:   ld (BLOQ),a"; a4 = "BLESSE: ld c,a"
    assert src.count(a3) == 1 and src.count(a4) == 1
    if not BARIL: src = src.replace(a3, "pa6b:   xor a\n        ld (BLOQ),a").replace(a4, "BLESSE: ret")
a, out = z80asm.assemble(src, '.')
S = a.sym
code = bytes(out.get(k, 0) for k in range(0xD748, S['FINPROG']))
data = bytes(out.get(k, 0xFF) for k in range(0x4000, S['FINDON']))
assert all(0xD748 <= k < S['FINPROG'] or 0x4000 <= k < S['FINDON'] for k in out), 'octets hors des deux zones'
print('programme %d octets (D748h a %04Xh), donnees %d octets (4000h a %04Xh), variables jusqu\'a %04Xh'
      % (len(code), S['FINPROG'], len(data), S['FINDON'], S['VFINAL']))
assert S['FINPROG'] <= 0xFA00, 'programme trop long'
assert S['VFINAL'] <= 0xC000, 'variables hors de la page'
assert S['FINDON'] <= 0x8000, 'DOOM86D depasse une page'
json.dump({k: v for k, v in S.items()}, open('symboles.json', 'w'))
dest = '../programme_test' if TEST else '../programme_essai' if ESSAI or ARMES or (BAS and not TEST) else '../programme'
os.makedirs(dest, exist_ok=True)
prg = ti86file.program('DOOM86', code)
chn = ti86file.string('DOOM86D', data)
ti86file.write(dest + '/DOOM86.86p', [prg], comment='DOOM86 programme')
ti86file.write(dest + '/DOOM86D.86s', [chn], comment='DOOM86 donnees')
niv, tailles = export.variable_niveaux()
nvs = ti86file.string('DOOM86N', niv)
ti86file.write(dest + '/DOOM86N.86s', [nvs], comment='DOOM86 niveaux')
ti86file.write(dest + '/DOOM86.86g', [prg, chn, nvs], comment='DOOM86 programme, donnees, niveaux')
print('niveaux %d octets :' % len(niv), tailles)
