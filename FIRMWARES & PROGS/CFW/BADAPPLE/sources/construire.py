"""Chaine complete : de la video MP4 a badapple.rom.

  python3 construire.py video.mp4 ["DEMO|DIOLUM.fr"]

Etapes : preparer_images.py (ffmpeg), compilation de codec.c (cc ou gcc), codage en cherchant le budget du flux
rapide qui remplit au mieux les pages 1 a 15 de la ROM, ecran_final.py, puis build.py. La cadence de la video est
lue par ffprobe. Tout est ecrit dans le dossier travail/ a cote de ce script, et la ROM dans badapple.rom.
"""
import os, shutil, subprocess, sys
from fractions import Fraction

ICI = os.path.dirname(os.path.abspath(__file__))
TRAVAIL = os.path.join(ICI, 'travail')
PLACE = 15 * 16384 - 256                       # pages 1 a 15, moins une petite marge


def run(cmd, **kw):
    print('>', ' '.join(cmd))
    return subprocess.run(cmd, check=True, **kw)


def main():
    video = sys.argv[1]
    texte = sys.argv[2] if len(sys.argv) > 2 else 'DEMO|DIOLUM.fr'
    os.makedirs(TRAVAIL, exist_ok=True)
    w = lambda n: os.path.join(TRAVAIL, n)
    py = sys.executable
    ips = Fraction(subprocess.run(['ffprobe', '-v', 'error', '-select_streams', 'v:0', '-show_entries', 'stream=r_frame_rate',
                                   '-of', 'csv=p=0', video], stdout=subprocess.PIPE, universal_newlines=True, check=True).stdout.strip())
    if ips.denominator != 1 or 200 % ips.numerator and Fraction(200, ips.numerator).denominator > 255:
        raise SystemExit('cadence non prise en charge : %s images par seconde' % ips)
    env = dict(os.environ, IPS=str(ips.numerator))
    print('video a %d images par seconde' % ips.numerator)
    if not os.path.exists(w('images.bin')):
        run([py, os.path.join(ICI, 'preparer_images.py'), video, w('images.bin')])
    cc = shutil.which('cc') or shutil.which('gcc')
    run([cc, '-O2', '-o', w('codec'), os.path.join(ICI, 'codec.c')])
    noms = ('flux.bin', 'rapide.bin', 'huffman.bin', 'calendrier.txt')
    budget, meilleur = 75000, None
    for essai in range(6):
        r = run([w('codec'), w('images.bin')] + [w(n) for n in noms] + [str(budget)], env=env,
                stdout=subprocess.PIPE, universal_newlines=True)
        print(r.stdout.strip())
        total = os.path.getsize(w('flux.bin')) + os.path.getsize(w('rapide.bin'))
        if total <= PLACE and (meilleur is None or total > meilleur[1]):
            meilleur = (budget, total)
            for n in noms:
                shutil.copy(w(n), w('retenu_' + n))
        if total > PLACE:
            budget -= total - PLACE + 300
        elif PLACE - total > 1500:
            budget += PLACE - total - 700
        else:
            break
    if meilleur is None:
        raise SystemExit('aucun budget ne tient dans la ROM')
    print('budget du flux rapide retenu : %d octets, flux en tout %d octets' % meilleur)
    run([py, os.path.join(ICI, 'ecran_final.py'), texte, w('ecran_final.png')])
    run([py, os.path.join(ICI, 'build.py')] + [w('retenu_' + n) for n in noms] + [w('ecran_final.png'), os.path.join(ICI, 'badapple.rom')],
        env=env)


if __name__ == '__main__':
    main()
