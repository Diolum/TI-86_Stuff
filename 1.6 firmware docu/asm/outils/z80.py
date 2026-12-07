"""Désassembleur Z80 compact (jeu documenté + ED/CB/DD/FD usuels)."""
R=['B','C','D','E','H','L','(HL)','A']; RP=['BC','DE','HL','SP']; RP2=['BC','DE','HL','AF']; CC=['NZ','Z','NC','C','PO','PE','P','M']
ALU=['ADD A,','ADC A,','SUB ','SBC A,','AND ','XOR ','OR ','CP ']; ROT=['RLC','RRC','RL','RR','SLA','SRA','SLL','SRL']
def dis(m, pc, base=0):
    """m : octets ; pc : indice ; base : adresse de m[0]. Rend (longueur, texte, cibles, fin_de_flux)"""
    o=pc; ix=None
    def b():
        nonlocal pc; v=m[pc]; pc+=1; return v
    def w():
        nonlocal pc; v=m[pc]|(m[pc+1]<<8); pc+=2; return v
    def d8():
        v=b(); return v-256 if v>127 else v
    op=b()
    while op in (0xDD,0xFD):
        ix='IX' if op==0xDD else 'IY'; op=b()
    tg=[]; end=False
    def hl(): return ix or 'HL'
    def r(i, disp=None):
        if i==6:
            if ix:
                d=d8() if disp is None else disp; return '(%s%+d)'%(ix,d)
            return '(HL)'
        return R[i]
    def r8(i):   # registre sans (HL) quand préfixé et opérande mémoire
        return R[i]
    if op==0xCB:
        if ix: d=d8(); op2=b(); x,y,z=op2>>6,(op2>>3)&7,op2&7; a='(%s%+d)'%(ix,d)
        else: op2=b(); x,y,z=op2>>6,(op2>>3)&7,op2&7; a=R[z]
        t=('%s %s'%(ROT[y],a)) if x==0 else '%s %d,%s'%(['','BIT','RES','SET'][x],y,a)
    elif op==0xED:
        op2=b(); x,y,z=op2>>6,(op2>>3)&7,op2&7; p,q=y>>1,y&1
        if x==1:
            if z==0: t='IN %s,(C)'%(R[y] if y!=6 else 'F')
            elif z==1: t='OUT (C),%s'%(R[y] if y!=6 else '0')
            elif z==2: t='%s HL,%s'%('SBC' if q==0 else 'ADC',RP[p])
            elif z==3: n=w(); t='LD (%04X),%s'%(n,RP[p]) if q==0 else 'LD %s,(%04X)'%(RP[p],n)
            elif z==4: t='NEG'
            elif z==5: t='RETN' if y!=1 else 'RETI'; end=True
            elif z==6: t='IM %s'%['0','0','1','2','0','0','1','2'][y]
            else: t=['LD I,A','LD R,A','LD A,I','LD A,R','RRD','RLD','NOP','NOP'][y]
        elif x==2 and z<4 and y>=4: t=[['LDI','CPI','INI','OUTI'],['LDD','CPD','IND','OUTD'],['LDIR','CPIR','INIR','OTIR'],['LDDR','CPDR','INDR','OTDR']][y-4][z]
        else: t='DB ED,%02X'%op2
    else:
        x,y,z=op>>6,(op>>3)&7,op&7; p,q=y>>1,y&1
        if x==0:
            if z==0:
                if y==0: t='NOP'
                elif y==1: t="EX AF,AF'"
                elif y==2: d=d8(); a=base+pc+d; t='DJNZ %04X'%a; tg.append(a)
                elif y==3: d=d8(); a=base+pc+d; t='JR %04X'%a; tg.append(a); end=True
                else: d=d8(); a=base+pc+d; t='JR %s,%04X'%(CC[y-4],a); tg.append(a)
            elif z==1: t=('LD %s,%04X'%(RP[p] if p!=2 else hl(),w())) if q==0 else 'ADD %s,%s'%(hl(),RP[p] if p!=2 else hl())
            elif z==2:
                if p<2: t=('LD (%s),A' if q==0 else 'LD A,(%s)')%RP[p]
                elif p==2: n=w(); t='LD (%04X),%s'%(n,hl()) if q==0 else 'LD %s,(%04X)'%(hl(),n)
                else: n=w(); t='LD (%04X),A'%n if q==0 else 'LD A,(%04X)'%n
            elif z==3: t='%s %s'%('INC' if q==0 else 'DEC',RP[p] if p!=2 else hl())
            elif z==4: t='INC %s'%r(y)
            elif z==5: t='DEC %s'%r(y)
            elif z==6: a=r(y); t='LD %s,%02X'%(a,b())
            else: t=['RLCA','RRCA','RLA','RRA','DAA','CPL','SCF','CCF'][y]
        elif x==1:
            if op==0x76: t='HALT'
            elif ix and (y==6 or z==6): a=r(6); t='LD %s,%s'%(a,R[z]) if y==6 else 'LD %s,%s'%(R[y],a)
            else: t='LD %s,%s'%(R[y],R[z])
        elif x==2: t=ALU[y]+r(z)
        else:
            if z==0: t='RET %s'%CC[y]
            elif z==1:
                if q==0: t='POP %s'%(RP2[p] if p!=2 else hl())
                else: t=['RET','EXX','JP (%s)'%hl(),'LD SP,%s'%hl()][p]; end=p in(0,2)
            elif z==2: n=w(); t='JP %s,%04X'%(CC[y],n); tg.append(n)
            elif z==3:
                if y==0: n=w(); t='JP %04X'%n; tg.append(n); end=True
                elif y==2: t='OUT (%02X),A'%b()
                elif y==3: t='IN A,(%02X)'%b()
                else: t=['','','','','EX (SP),%s'%hl(),'EX DE,HL','DI','EI'][y]
            elif z==4: n=w(); t='CALL %s,%04X'%(CC[y],n); tg.append(n)
            elif z==5:
                if q==0: t='PUSH %s'%(RP2[p] if p!=2 else hl())
                else: n=w(); t='CALL %04X'%n; tg.append(n)
            elif z==6: t=ALU[y]+'%02X'%b()
            else: t='RST %02X'%(y*8); tg.append(y*8)
    return pc-o, t, tg, end
def listing(m, start, n, base=0, stop_end=False):
    out=[]; pc=start
    for _ in range(n):
        if pc>=len(m)-4: break
        l,t,tg,end=dis(m,pc,base); out.append('%04X  %-10s %s'%(base+pc, m[pc:pc+l].hex(), t)); pc+=l
        if end and stop_end: break
    return out
