#!/usr/bin/env python3
"""construire.py : assemble tous les exemples et le squelette, et range les fichiers .86p dans examples/bin.

    python3 construire.py
"""
import glob
import os
import subprocess
import sys

ici = os.path.dirname(os.path.abspath(__file__))
os.makedirs(os.path.join(ici, 'examples', 'bin'), exist_ok=True)
echecs = 0
for src in sorted(glob.glob(os.path.join(ici, 'examples', '*.asm'))) + [os.path.join(ici, 'modele', 'squelette.asm')]:
    nom = os.path.splitext(os.path.basename(src))[0].upper()[:8]
    sortie = os.path.join(ici, 'examples', 'bin', nom + '.86p')
    r = subprocess.run([sys.executable, os.path.join(ici, 'tools', 'asm86.py'), src, '-o', sortie])
    echecs += r.returncode != 0
sys.exit(1 if echecs else 0)
