"""mesure.py [dossier] : images par seconde de la demo (compteur TIC releve trois fois)."""
import sys, json, struct, subprocess
dos = sys.argv[1] if len(sys.argv) > 1 else '/home/claude/programme'
S = json.load(open('symboles.json'))
t = '%04X' % S['TIC']
subprocess.run([sys.executable, 'lance.py', '/tmp/d2/m_', 'wait 12; dump t1 %s 2; wait 30; dump t2 %s 2; wait 30; dump t3 %s 2' % (t, t, t), dos], capture_output=True)
v = [struct.unpack('<H', open('/tmp/d2/m_t%d' % i, 'rb').read())[0] for i in (1, 2, 3)]
print('images', v, 'par seconde', [round((v[i + 1] - v[i]) / 30, 2) for i in range(2)], 'moyenne', round((v[2] - v[0]) / 60, 2))
