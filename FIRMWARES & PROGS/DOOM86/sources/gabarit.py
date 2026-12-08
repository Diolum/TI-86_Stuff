"""Le bloc des boucles de colonnes du moteur, fabrique en deux exemplaires (haut detail, bas detail)."""
import re


def boucles(src, page):
    """Le bloc des boucles de colonnes en deux exemplaires : toutes les colonnes (reste en place), puis une colonne
    sur deux (etiquettes suivies de _B, ajoute a la page)."""
    i = src.index(';@@BOUCLES'); j = src.index(';@@FIN')
    bloc = src[i:j].split('\n')
    haut = '\n'.join(l for l in bloc if not l.rstrip().endswith(';@L'))
    bas = '\n'.join(l for l in bloc if not l.rstrip().endswith(';@H'))
    for l in re.findall(r'^([A-Za-z_][A-Za-z0-9_]*):', src[i:j], re.M):
        bas = re.sub(r'\b%s\b' % l, l + '_B', bas)
    return src[:i] + haut + '\n' + src[j:], page + '\n' + bas + '\n'
