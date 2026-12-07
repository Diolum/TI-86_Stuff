"""Page 02h : pour chaque nombre d'arguments, la chaîne de comparaisons qui mène du jeton à sa routine de calcul."""
import sys; sys.path.insert(0, '.')
from carte import ROM
base = 2 * 0x4000
def rd(a): return ROM[base + a - 0x4000]
def chain(pc, limit=400):
    """suit CP nn / JP Z,adr (ou JR Z, JR NZ, JP NZ) ; rend [(jeton, adresse)] et l'adresse où la chaîne s'arrête"""
    out = []; n = 0
    while n < limit:
        n += 1; op = rd(pc)
        if op == 0xFE:
            t = rd(pc + 1); o2 = rd(pc + 2)
            if o2 == 0xCA: out.append((t, rd(pc + 3) | rd(pc + 4) << 8)); pc += 5; continue
            if o2 == 0x28: out.append((t, pc + 4 + ((rd(pc + 3) ^ 0x80) - 0x80))); pc += 4; continue
            if o2 == 0x20: out.append((t, pc + 4)); pc = pc + 4 + ((rd(pc + 3) ^ 0x80) - 0x80); continue
            if o2 == 0xC2: out.append((t, pc + 5)); pc = rd(pc + 3) | rd(pc + 4) << 8; continue
            break
        if op in (0x78, 0x79, 0x7A): pc += 1; continue          # LD A,B / LD A,C / LD A,D entre deux comparaisons
        break
    return out, pc
START = {1: 0x58AF, 2: 0x4D4A, 3: 0x6149, 4: 0x62DA, 5: 0x64AA}
if __name__ == '__main__':
    import jetons
    for k, s in START.items():
        if not s: continue
        c, e = chain(s); print(k, 'argument(s) :', len(c), 'jetons, arrêt en %04X :' % e, ' '.join('%02X>%04X' % x for x in c))
