"""Modèle tiré de la carte : noms, routines, références à la RAM, drapeaux, ports."""
import sys, re, json, pickle, collections, bisect
sys.path.insert(0, '.')
from carte import *
F, exported, accepted, TABLES, FARTABLES, DESC, SEG = pickle.load(open('travail/flow3.pkl', 'rb'))
NAMES = {int(k, 16): v for k, v in json.load(open('travail/names.json')).items()}
OFF = {k: v[0][0] for k, v in NAMES.items() if 0x4000 <= k < 0x8000 and v[0][0].startswith('_')}       # entrées de la table (page 0D)
RAMN = {k: v[0][0] for k, v in NAMES.items() if k >= 0xC000}
# drapeaux : décalage IY -> nom, et (décalage, bit) -> nom, lus dans le fichier TI
FLAGBYTE = {}; FLAGBIT = {}
cur = None
for line in open('ti86asm/TI86ASM.INC', 'rb').read().decode('cp1252', 'replace').splitlines():
    m = re.match(r'\s*(\w+)\s+(?:EQU|equ)\s+(\d+)\s*(;.*)?$', line)
    if not m: continue
    if 'IY OFFSET' in (m.group(3) or ''): cur = int(m.group(2)); FLAGBYTE.setdefault(cur, []).append(m.group(1))
    elif cur is not None and int(m.group(2)) < 8 and re.match(r'[a-z]', m.group(1)) and not m.group(1).startswith('k') and 150 < 0 + 1e9: FLAGBIT.setdefault((cur, int(m.group(2))), m.group(1))
# seules les lignes de la section des drapeaux comptent : on borne aux noms connus
KEEP = {'trigdeg', 'plotloc', 'plotdisp', 'grffuncm', 'grfpolarm', 'grfparamm', 'grfrecurm', 'graphdraw', 'graphcursor', 'grfdot', 'grfsimul', 'grfgrid', 'grfpolar', 'grfnocoord', 'grfnoaxis', 'grflabel', 'textEraseBelow', 'textScrolled', 'textInverse', 'onRunning', 'onInterrupt', 'fmtExponent', 'fmtEng', 'curAble', 'curOn', 'curLock', 'appTextSave', 'appAutoScroll', 'indicRun', 'indicOnly', 'shift2nd', 'shiftAlpha', 'shiftLwrAlph', 'shiftALock', 'textwrite'}
FLAGBIT = {k: v for k, v in FLAGBIT.items() if v in KEEP}
# noms des routines : l'entrée officielle donne son nom à sa cible
RNAME = {}
for ent, tgt in F.entries.items():
    if ent in OFF:
        o = foff(*tgt); RNAME.setdefault(o, OFF[ent])
        v = F.code.get(o)
        if v and v[4]: RNAME.setdefault(foff(*v[4]), OFF[ent])        # relais de la page 0 : la vraie routine est dans une autre page
ENTRY_OF = collections.defaultdict(list)
for ent, tgt in F.entries.items(): ENTRY_OF[foff(*tgt)].append(ent)
# débuts de routines : cibles de CALL, de relais, d'entrées, de tables, vecteurs
RSTART = set(foff(0, v) for v in (0, 8, 0x10, 0x18, 0x20, 0x28, 0x30, 0x38, 0x66)) | {foff(15, 0x4000)}
CALLERS = collections.defaultdict(set)
for o, v in F.code.items():
    k = v[1].split(' ')[0]
    if v[4]: RSTART.add(foff(*v[4])); CALLERS[foff(*v[4])].add(o)
    elif k in ('CALL', 'RST') or (k == 'JP' and pageof(o) == 0x0D and addr(o) < 0x5ABF):
        for T in v[2]:
            if T[1] < 0x8000 and not (T[1] >= 0x4000 and T[0] == 0):
                t = foff(*T)
                if t in F.code: RSTART.add(t); CALLERS[t].add(o)
for t, ent in list(TABLES.items()) + list(DESC.items()):
    for T in ent:
        if foff(*T) in F.code: RSTART.add(foff(*T))
for o, n, ty, d in SEG:
    if ty in ('ptr', 'farptr') and d:
        for T in d:
            if foff(*T) in F.code: RSTART.add(foff(*T))
# adresses de code confiées au filet d'erreur (LD HL,nn ; CALL 0F41h) ou aux cases de routines de contexte (LD (C1A7h à C1B1h),HL), routines des menus
for o, v in F.code.items():
    if ROM[o] != 0x21: continue
    x = ROM[o + 1] | ROM[o + 2] << 8; pg = pageof(o)
    if x < 0x100 or x >= 0x8000 or (x >= 0x4000 and not pg): continue
    if ROM[o + 3:o + 6] == bytes([0xCD, 0x41, 0x0F]) or (ROM[o + 3] == 0x22 and ROM[o + 5] == 0xC1 and 0xA7 <= ROM[o + 4] <= 0xB1 and ROM[o + 4] & 1):
        t = foff(0 if x < 0x4000 else pg, x)
        if t in F.code: RSTART.add(t)
for i in range(140):
    d = ROM[foff(1, 0x4E68 + 2 * i)] | ROM[foff(1, 0x4E68 + 2 * i) + 1] << 8
    if 0x4000 <= d < 0x8000 and ROM[foff(1, d)] & 0x10:
        t = foff(1, ROM[foff(1, d) + 1] | ROM[foff(1, d) + 2] << 8)
        if t in F.code: RSTART.add(t)
RSTART = sorted(x for x in RSTART if x in F.code)
CODESTARTS = sorted(F.code)
def routine_span(o):
    """octets de la routine : jusqu'au prochain début de routine ou à la fin du code contigu"""
    k = bisect.bisect_right(RSTART, o); nxt = RSTART[k] if k < len(RSTART) else N
    q = o; n = 0
    while q in F.code and q < nxt:
        n += F.code[q][0]; q += F.code[q][0]
    return n
RX_MEM = re.compile(r'\(([0-9A-F]{4})\)'); RX_IMM = re.compile(r'LD (HL|DE|BC|IX|IY|SP),([0-9A-F]{4})$'); RX_IY = re.compile(r'(BIT|SET|RES) (\d),\(IY([+-]\d+)\)'); RX_IO = re.compile(r'(OUT|IN) .*\((0[0-7])\)')
RAM = collections.defaultdict(lambda: {'r': set(), 'w': set(), 'a': set()})
FLAGS = collections.defaultdict(lambda: {'BIT': 0, 'SET': 0, 'RES': 0})
PORTS = collections.defaultdict(lambda: {'IN': set(), 'OUT': set()})
for o, v in F.code.items():
    t = v[1]
    m = RX_MEM.search(t)
    if m and not t.startswith(('CALL', 'JP', 'JR', 'DJNZ')):
        x = int(m.group(1), 16)
        if x >= 0x8000: RAM[x]['w' if t.startswith('LD (') else 'r'].add(o)
    m = RX_IMM.match(t)
    if m and int(m.group(2), 16) >= 0xC000: RAM[int(m.group(2), 16)]['a'].add(o)
    m = RX_IY.match(t)
    if m: FLAGS[(int(m.group(3)), int(m.group(2)))][m.group(1)] += 1
    m = RX_IO.match(t)
    if m: PORTS[int(m.group(2), 16)][m.group(1)].add(o)
def rstart_of(o):
    k = bisect.bisect_right(RSTART, o) - 1
    return RSTART[k] if k >= 0 else None
def label(o):
    return RNAME.get(o) or 'L%02X_%04X' % (pageof(o), addr(o))
if __name__ == '__main__':
    print('noms officiels :', len(OFF), 'entrees,', len(RAMN), 'cases RAM,', len(FLAGBYTE), 'octets de drapeaux,', len(FLAGBIT), 'bits')
    print('routines', len(RSTART), '; dont nommees', sum(1 for o in RSTART if o in RNAME), '; cases RAM referencees', len(RAM), '; drapeaux (octet, bit) utilises', len(FLAGS))
    by = collections.Counter(pageof(o) for o in RSTART); print('routines par page', dict(sorted(by.items())))
    hot = sorted(RAM, key=lambda x: -(len(RAM[x]['r']) + len(RAM[x]['w']) + len(RAM[x]['a'])))[:40]
    print('cases les plus utilisees :', ' '.join('%04X(%d)' % (x, len(RAM[x]['r']) + len(RAM[x]['w']) + len(RAM[x]['a'])) for x in hot))
    print('plage RAM :', '%04X-%04X' % (min(RAM), max(RAM)), '; par millier :', dict(sorted(collections.Counter('%X000' % (x >> 12) for x in RAM).items())))
