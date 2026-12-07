import sys, pickle, collections
sys.path.insert(0,'.')
from carte import ROM, N, addr, pageof, foff, Flow
def gaps_of(owner):
    g=[]; o=0
    while o<N:
        if not owner[o]:
            s=o
            while o<N and not owner[o] and (o>>14)==(s>>14): o+=1
            g.append((s,o-s))
        else: o+=1
    return g
def sig(o,n):
    b=ROM[o:o+n]; ff=b.count(0xFF); z=b.count(0); pr=sum(1 for x in b if 32<=x<127)
    return 'FF%3d%% 00%3d%% txt%3d%%'%(100*ff//n,100*z//n,100*pr//n)
if __name__=='__main__':
    F,fails=pickle.load(open('travail/flow0.pkl','rb'))
    print('suites ecartees :',' '.join('%02X:%04X(arret %04X)'%(pageof(s),addr(s),addr(a)) for s,a in fails))
    G=gaps_of(F.owner); print('zones hors code',len(G),'octets',sum(g[1] for g in G))
    for p in range(16):
        gp=[g for g in G if pageof(g[0])==p]; tot=sum(g[1] for g in gp); ff=sum(ROM[g[0]:g[0]+g[1]].count(0xFF) for g in gp)
        print('page %02X : %4d zones, %5d octets, dont FF %5d ; grandes : %s'%(p,len(gp),tot,ff,' '.join('%04X+%d'%(addr(g[0]),g[1]) for g in sorted(gp,key=lambda g:-g[1])[:6])))
