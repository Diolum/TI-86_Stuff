"""parite.py N : version de controle (build.py test) dans l'emulateur, N images de la demo capturees apres la copie
vers l'ecran, comparees une a une au rendu de reference (ref.py) avec les portes et la cle de physique.py."""
import sys, os, json, subprocess, shutil
from PIL import Image
ICI = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, ICI); os.chdir(ICI)
import ref, physique, carte
N = int(sys.argv[1]) if len(sys.argv) > 1 else 50
rom = sys.argv[2] if len(sys.argv) > 2 else '/home/claude/ti86_zip/x/ti86v16.bin'
BAS = len(sys.argv) > 3 and sys.argv[3] == 'bas'
NIV = int(sys.argv[4]) if len(sys.argv) > 4 else 0
os.environ['DOOM_NIV'] = str(NIV)
subprocess.run([sys.executable, 'build.py', 'testb' if BAS else 'test'], check=True, capture_output=True)
S = json.load(open('symboles.json'))
d = '/tmp/parite'; shutil.rmtree(d, ignore_errors=True); os.makedirs(d)
cmds = ' '.join('until %04X 30; dump f%04d FC00 380;' % (S['APRESCOPIE'], i) for i in range(N))
subprocess.run([sys.executable, 'lance.py', d + '/', 'wait 0.2; ' + cmds, '/home/claude/programme_test', rom], capture_output=True, text=True)

def lire(f):
    b = open(f, 'rb').read()
    return [[(b[y * 16 + x // 8] >> (7 - x % 8)) & 1 for x in range(128)] for y in range(56)]

carte.charger(NIV); physique.recharger()
trajet = [tuple(t) for t in json.load(open('trajets.json'))[str(NIV)]] if NIV else None
m = ref.Monde(); e = physique.Etat(); K = physique.demo(trajet, not NIV)
mauvais = 0
for i in range(min(N, len(K))):
    e.pas(K[i])
    r = ref.rendre(m, e.x, e.y, e.a, haut=list(zip(e.sol, e.plaf)), bas=BAS)
    f = '%s/f%04d' % (d, i)
    if not os.path.exists(f): print('image', i, 'absente'); break
    c = lire(f)
    diff = sum(c[y][x] != r[y][x] for y in range(56) for x in range(128))
    if diff:
        mauvais += 1
        if mauvais <= 5: print('image', i, (e.x, e.y, e.a), 'points differents', diff)
print('images comparees', min(N, len(K)), 'differentes', mauvais)
