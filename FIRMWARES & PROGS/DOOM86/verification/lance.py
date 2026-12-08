"""lance.py PREFIXE "commandes apres lancement" [dossier] : envoie DOOM86D et DOOM86 a l'emulateur (ROM 1.6), lance Asm(DOOM86)."""
import sys, subprocess
pre = sys.argv[1]
apres = sys.argv[2] if len(sys.argv) > 2 else 'wait 2; shot a'
dos = sys.argv[3] if len(sys.argv) > 3 else '/home/claude/programme'
rom = sys.argv[4] if len(sys.argv) > 4 else '/home/claude/ti86_zip/x/ti86v16.bin'
cmd = ('wait 1; on 0.5; wait 3; send %s/DOOM86N.86s; wait 1; send %s/DOOM86D.86s; wait 1; send %s/DOOM86.86p; wait 1; key CLEAR; wait 0.3; key CLEAR; wait 0.3; key 2ND; key CUSTOM; wait 0.4; '
       'key F1; wait 0.4; tap DOWN DOWN DOWN DOWN DOWN; key ENTER; wait 0.2; key PRGM; key F1; wait 0.3; key F1; key EXIT; key EXIT; wait 0.2; key ENTER; ' % (dos, dos, dos) + apres)
r = subprocess.run(['java', '-cp', '/home/claude/ti86emu/TI86_Emulateur.jar:/tmp/prgc', 'Prg', rom, pre, cmd], capture_output=True, text=True)
print('\n'.join(l for l in r.stdout.split('\n') if 'cable' not in l))
print(r.stderr[-3000:] if 'Exception' in r.stderr else '')
