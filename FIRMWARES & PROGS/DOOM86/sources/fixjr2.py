"""Remplace par des jp les jr trop longs signales par build.py, y compris dans le bloc des boucles en deux exemplaires
(la ligne fautive est retrouvee par son texte dans moteur.asm et page.asm)."""
import subprocess, sys, re
for essai in range(60):
    r = subprocess.run([sys.executable, 'build.py'] + sys.argv[1:], capture_output=True, text=True)
    m = re.search(r'AsmError: ligne \d+ : saut relatif trop loin \((-?\d+)\)\n\s*(.*)', r.stderr)
    if not m:
        print(r.stdout.strip() or r.stderr[-400:]); break
    txt = m.group(2).strip().replace('_B', '')
    fait = False
    for f in ('asm/moteur.asm', 'asm/page.asm', 'asm/noyau.asm', 'asm/jeu.asm', 'asm/choses.asm'):
        s = open(f).read()
        pat = re.compile(r'^(\w+:)?(\s+)' + re.escape(txt) + r'(\s*(;.*)?)$', re.M)
        if pat.search(s):
            if txt.startswith('djnz'):
                s = pat.sub(lambda g: (g.group(1) or '') + g.group(2) + 'dec b' + '\n        ' + txt.replace('djnz ', 'jp nz,') + (g.group(3) or ''), s)
            else:
                s = pat.sub(lambda g: (g.group(1) or '') + g.group(2) + txt.replace('jr ', 'jp ', 1) + (g.group(3) or ''), s)
            open(f, 'w').write(s); print(f, txt, '-> jp'); fait = True; break
    if not fait: print('ligne introuvable :', txt); break
