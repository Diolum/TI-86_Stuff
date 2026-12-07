; TI-86, ROM prototype 1.6 avec chargeur flash : page 00 (fichier 00000 a 03FFF)
; adresses CPU : 0000h à 3FFFh, toujours visible
; code atteint par le parcours, code non atteint (marqué), et données typées : chaque octet de la page est classé

L00_0000:      ; vient de 0F:4048
  0000  3e57           LD A,57               
  0002  d304           OUT (04),A            ; écriture port 4 : alimentation et horloge
  0004  c34a0e         JP 0E4A               

  0007  db FFh

L00_0008:      ; copie OP1 dans OP2 ; 189 références
  0008  c3ca10         JP 10CA               ; _OP1TOOP2

L00_000B:      ; teste le bit 0 de (IY+7) : une valeur est-elle présente dans OP1 ; entrée système 4000h ; 30 références
  000B  fdcb0746       BIT 0,(IY+7)          
  000F  c9             RET                   

L00_0010:      ; `_FINDSYM` ; 310 références
  0010  c33b1c         JP 1C3B               ; _FINDSYM

L00_0013:      ; entrée système 4004h ; 45 références
  0013  fdcb084e       BIT 1,(IY+8)          
  0017  c9             RET                   

L00_0018:      ; range OP1 sur la pile des valeurs ; 253 références
  0018  c39222         JP 2292               

L00_001B:      ; vient de 00:00C9
  001B  fdcb03c6       SET 0,(IY+3)          ; graphdraw (graphflags)
  001F  c9             RET                   

L00_0020:      ; copie dans OP1 les 10 octets désignés par HL ; 155 références
  0020  c38d11         JP 118D               ; _MOV10TOOP1

L00_0023:      ; entrée système 4008h ; vient de 06:50B0, 09:634C, 09:63AA, 09:6429, 0D:4008
  0023  3a0fce         LD A,(CE0F)           
  0026  b7             OR A                  
  0027  c9             RET                   

L00_0028:      ; 238 références
  0028  c34c01         JP 014C               

L00_002B:      ; entrée système 400Ch ; 14 références
  002B  97             SUB A                 
  002C  320fce         LD (CE0F),A           
  002F  c9             RET                   

L00_0030:      ; 186 références
  0030  c35001         JP 0150               

L00_0033:      ; charge dans HL le mot rangé à l'adresse HL ; entrée système 4010h, 5928h ; 52 références
  0033  7e             LD A,(HL)             
  0034  23             INC HL                
  0035  66             LD H,(HL)             
  0036  6f             LD L,A                
  0037  c9             RET                   

L00_0038:
  0038  08             EX AF,AF'             
  0039  d9             EXX                   
  003A  fdcb2356       BIT 2,(IY+35)         
  003E  2826           JR Z,0066             
  0040  3afdd2         LD A,(D2FD)           
  0043  21fed2         LD HL,D2FE            
  0046  96             SUB (HL)              
  0047  2125d3         LD HL,D325            
  004A  96             SUB (HL)              
  004B  214dd3         LD HL,D34D            
  004E  96             SUB (HL)              
  004F  2175d3         LD HL,D375            
  0052  96             SUB (HL)              
  0053  219dd3         LD HL,D39D            
  0056  96             SUB (HL)              
  0057  21c5d3         LD HL,D3C5            
  005A  96             SUB (HL)              
  005B  2005           JR NZ,0062            
  005D  cdfed2         CALL D2FE             
  0060  1804           JR 0066               

L00_0062:      ; vient de 00:005B
  0062  fdcb2396       RES 2,(IY+35)         
L00_0066:      ; vient de 00:003E, 00:0060
  0066  db03           IN A,(03)             ; lecture port 3 : interruptions, touche ON, écran
  0068  1f             RRA                   
  0069  3824           JR C,008F             
  006B  1f             RRA                   
  006C  3828           JR C,0096             
  006E  1816           JR 0086               

L00_0070:      ; vient de 00:0094, 00:00C2
  0070  fdcb1e76       BIT 6,(IY+30)         
  0074  280e           JR Z,0084             
  0076  47             LD B,A                
  0077  db01           IN A,(01)             ; lecture port 1 : clavier
  0079  4f             LD C,A                
  007A  3eff           LD A,FF               
  007C  d301           OUT (01),A            ; écriture port 1 : clavier
  007E  cb41           BIT 0,C               
  0080  ca670c         JP Z,0C67             
  0083  78             LD A,B                
L00_0084:      ; vient de 00:0074
  0084  d303           OUT (03),A            ; écriture port 3 : interruptions, touche ON, écran
L00_0086:      ; vient de 00:006E
  0086  3e0b           LD A,0B               
L00_0088:      ; entrée système 4014h ; vient de 00:0C04, 0D:4014
  0088  d303           OUT (03),A            ; écriture port 3 : interruptions, touche ON, écran
  008A  08             EX AF,AF'             
  008B  d9             EXX                   
  008C  fb             EI                    
  008D  ed4d           RETI                  

L00_008F:      ; vient de 00:0069
  008F  cdde0b         CALL 0BDE             
  0092  3e0a           LD A,0A               
  0094  18da           JR 0070               

L00_0096:      ; vient de 00:006C
  0096  fdcb1e76       BIT 6,(IY+30)         
  009A  2800           JR Z,009C             
L00_009C:      ; vient de 00:009A
  009C  fdcb1246       BIT 0,(IY+18)         ; indicRun (indicflags/shiftflags)
  00A0  c42a01         CALL NZ,012A          
  00A3  fdcb1256       BIT 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
  00A7  2017           JR NZ,00C0            
  00A9  cda101         CALL 01A1             
  00AC  fdcb1e76       BIT 6,(IY+30)         
  00B0  2804           JR Z,00B6             
  00B2  3e7f           LD A,7F               
  00B4  d301           OUT (01),A            ; écriture port 1 : clavier
L00_00B6:      ; vient de 00:00B0
  00B6  fdcb0c56       BIT 2,(IY+12)         ; curAble (curflags)
  00BA  c4b03f         CALL NZ,3FB0          
  00BD  cd7001         CALL 0170             
L00_00C0:      ; vient de 00:00A7
  00C0  3e09           LD A,09               
  00C2  c37000         JP 0070               

L00_00C5:      ; remet le bit 2 de (IY+27) et marque le graphe à retracer (graphdraw, par 001Bh) ; entrée système 4018h ; 19 références
  00C5  fdcb1b96       RES 2,(IY+27)         
  00C9  c31b00         JP 001B               

L00_00CC:      ; marque le graphe à retracer (graphdraw) ; entrée système 401Ch ; 34 références
  00CC  fdcb034e       BIT 1,(IY+3)          ; graphflags
  00D0  20f3           JR NZ,00C5            
  00D2  fdcb15ce       SET 1,(IY+21)         
L00_00D6:      ; graphe à retracer : comme 00CCh, sans lever le bit 1 de (IY+21) ; entrée système 4020h ; vient de 03:66C1, 0C:62CB, 0D:4020
  00D6  fdcb034e       BIT 1,(IY+3)          ; graphflags
  00DA  20e9           JR NZ,00C5            
  00DC  fdcb1bbe       RES 7,(IY+27)         
L00_00E0:      ; vient de 00:00EC
  00E0  fdcb16ce       SET 1,(IY+22)         
  00E4  18df           JR 00C5               

L00_00E6:      ; graphe à retracer et, hors calcul du graphe ou de la table, table à recalculer (bit 1 de (IY+22)) ; appelée à la suppression d'une variable marquée par le bit 6 de son type ; entrée système 4024h ; 8 références
  00E6  fdcb034e       BIT 1,(IY+3)          ; graphflags
  00EA  20d9           JR NZ,00C5            
  00EC  18f2           JR 00E0               

L00_00EE:      ; entrée système 4028h ; 38 références
  00EE  fdcb0966       BIT 4,(IY+9)          ; onInterrupt (onflags)
  00F2  c9             RET                   

L00_00F3:      ; entrée système 402Ch ; 47 références
  00F3  fdcb0266       BIT 4,(IY+2)          ; grffuncm (plotflags/grfmodeflags)
  00F7  c9             RET                   

L00_00F8:      ; entrée système 4030h ; 35 références
  00F8  fdcb026e       BIT 5,(IY+2)          ; grfpolarm (plotflags/grfmodeflags)
  00FC  c9             RET                   

L00_00FD:      ; entrée système 4034h ; 57 références
  00FD  fdcb0276       BIT 6,(IY+2)          ; grfparamm (plotflags/grfmodeflags)
  0101  c9             RET                   

L00_0102:      ; entrée système 4038h ; 59 références
  0102  fdcb027e       BIT 7,(IY+2)          ; grfrecurm (plotflags/grfmodeflags)
  0106  c9             RET                   

L00_0107:      ; entrée système 403Ch ; 149 références
  0107  e5             PUSH HL               
  0108  b7             OR A                  
  0109  ed52           SBC HL,DE             
  010B  e1             POP HL                
  010C  c9             RET                   

L00_010D:      ; `_putc` ; avec A = 3Ah ; entrée système 4040h ; 6 références
  010D  3e3a           LD A,3A               
  010F  cdb63f         CALL 3FB6             ; _putc
  0112  c9             RET                   

L00_0113:      ; entrée système 4044h ; vient de 01:72E1, 07:506E, 0D:4044
  0113  3e0a           LD A,0A               
L00_0115:      ; entrée système 4048h ; vient de 01:72AC, 04:6E8F, 07:501F, 0D:4048
  0115  c5             PUSH BC               
L00_0116:
  0116  4f             LD C,A                
  0117  97             SUB A                 
L00_0118:      ; vient de 00:0128
  0118  0610           LD B,10               
L00_011A:      ; vient de 00:0121
  011A  29             ADD HL,HL             
  011B  17             RLA                   
  011C  b9             CP C                  
  011D  3802           JR C,0121             
  011F  91             SUB C                 
  0120  2c             INC L                 
L00_0121:      ; vient de 00:011D
  0121  10f7           DJNZ 011A             
  0123  c1             POP BC                
  0124  c9             RET                   

L00_0125:      ; entrée système 404Ch ; vient de 01:72DC, 0D:404C
  0125  c5             PUSH BC               
  0126  0e0a           LD C,0A               
  0128  18ee           JR 0118               

L00_012A:      ; fait tourner le motif de l'indicateur d'activité, une fois tous les 28 appels ; entrée système 4050h ; vient de 00:00A0, 01:78B0, 0D:4050
  012A  2187c0         LD HL,C087            
  012D  35             DEC (HL)              
  012E  c0             RET NZ                
  012F  361c           LD (HL),1C            
  0131  2188c0         LD HL,C088            
  0134  cb0e           RRC (HL)              
  0136  7e             LD A,(HL)             
  0137  210ffc         LD HL,FC0F            
  013A  0608           LD B,08               
  013C  111000         LD DE,0010            
L00_013F:      ; vient de 00:0149
  013F  1f             RRA                   
  0140  3804           JR C,0146             
  0142  cb86           RES 0,(HL)            
  0144  1802           JR 0148               

L00_0146:      ; vient de 00:0140
  0146  cbc6           SET 0,(HL)            
L00_0148:      ; vient de 00:0144
  0148  19             ADD HL,DE             
  0149  10f4           DJNZ 013F             
  014B  c9             RET                   

L00_014C:      ; vient de 00:0028
  014C  cdbc3f         CALL 3FBC             ; _FPMULT
  014F  c9             RET                   

L00_0150:      ; vient de 00:0030
  0150  cdc23f         CALL 3FC2             ; _FPADD
  0153  c9             RET                   

  0154  db 00h,FCh,04h,00h,80h,00h,FFh,03h,FEh,FFh,FFh,07h,FEh,FFh,FFh,07h
  0164  db 04h,FCh

  0166  ds 4, FFh            ; remplissage

; Octets sans référence, avant la routine d'horloge (0170h)
  016A  db 3Fh,F8h,EFh,1Fh,3Eh,00h

L00_0170:      ; à chaque interruption d'horloge : compteur d'attente C00Bh et compteur d'extinction automatique C009h ; entrée système 4058h ; vient de 00:00BD, 0D:4058
  0170  210bc0         LD HL,C00B            
  0173  7e             LD A,(HL)             
L00_0174:
  0174  b7             OR A                  
  0175  2801           JR Z,0178             
  0177  35             DEC (HL)              
L00_0178:      ; vient de 00:0175
  0178  3aedc3         LD A,(C3ED)           
  017B  cb57           BIT 2,A               
  017D  c8             RET Z                 
  017E  cb5f           BIT 3,A               
  0180  c8             RET Z                 
  0181  2109c0         LD HL,C009            
  0184  35             DEC (HL)              
  0185  c0             RET NZ                
  0186  23             INC HL                
  0187  35             DEC (HL)              
  0188  c0             RET NZ                
  0189  fdcb089e       RES 3,(IY+8)          
  018D  fdcb08e6       SET 4,(IY+8)          
  0191  c3340c         JP 0C34               

L00_0194:      ; attend une interruption si le compteur C00Bh est à zéro ; entrée système 405Ch ; vient de 09:4242, 0A:68F7, 0A:6A0E, 0D:405C
  0194  3a0bc0         LD A,(C00B)           
  0197  b7             OR A                  
  0198  c0             RET NZ                
  0199  76             HALT                  
  019A  c9             RET                   

L00_019B:      ; relance le compteur d'extinction automatique (A1h dans C00Ah) ; entrée système 4060h ; 8 références
  019B  210ac0         LD HL,C00A            
  019E  36a1           LD (HL),A1            
  01A0  c9             RET                   

L00_01A1:      ; entrée système 4064h ; vient de 00:00A9, 0D:4064
  01A1  cdee01         CALL 01EE             
  01A4  383d           JR C,01E3             
  01A6  2102c0         LD HL,C002            
  01A9  be             CP (HL)               
  01AA  2104c0         LD HL,C004            
  01AD  2805           JR Z,01B4             
  01AF  3202c0         LD (C002),A           
  01B2  3605           LD (HL),05            
L00_01B4:      ; vient de 00:01AD
  01B4  b7             OR A                  
  01B5  2003           JR NZ,01BA            
  01B7  35             DEC (HL)              
  01B8  c0             RET NZ                
  01B9  34             INC (HL)              
L00_01BA:      ; vient de 00:01B5
  01BA  2101c0         LD HL,C001            
  01BD  be             CP (HL)               
  01BE  2012           JR NZ,01D2            
  01C0  b7             OR A                  
  01C1  c8             RET Z                 
  01C2  fe20           CP 20                 
  01C4  2803           JR Z,01C9             
  01C6  fe05           CP 05                 
  01C8  d0             RET NC                
L00_01C9:      ; vient de 00:01C4
  01C9  2103c0         LD HL,C003            
  01CC  35             DEC (HL)              
  01CD  c0             RET NZ                
  01CE  360e           LD (HL),0E            
  01D0  1866           JR 0238               

L00_01D2:      ; vient de 00:01BE
  01D2  cd3802         CALL 0238             
  01D5  b7             OR A                  
  01D6  2804           JR Z,01DC             
  01D8  fdcb00e6       SET 4,(IY+0)          ; trigflags
L00_01DC:      ; vient de 00:01D6
  01DC  77             LD (HL),A             
  01DD  3e46           LD A,46               
  01DF  3203c0         LD (C003),A           
  01E2  c9             RET                   

L00_01E3:      ; vient de 00:01A4
  01E3  3eff           LD A,FF               
  01E5  3202c0         LD (C002),A           
  01E8  3e05           LD A,05               
  01EA  3204c0         LD (C004),A           
  01ED  c9             RET                   

L00_01EE:      ; vient de 00:01A1
  01EE  3e80           LD A,80               
  01F0  cd2902         CALL 0229             
  01F3  eeff           XOR FF                
  01F5  c8             RET Z                 
  01F6  210000         LD HL,0000            
  01F9  0efe           LD C,FE               
  01FB  1601           LD D,01               
L00_01FD:      ; vient de 00:021C
  01FD  79             LD A,C                
  01FE  cd2902         CALL 0229             
  0201  1e00           LD E,00               
  0203  0608           LD B,08               
L00_0205:      ; vient de 00:020A
  0205  17             RLA                   
  0206  3802           JR C,020A             
  0208  1c             INC E                 
  0209  68             LD L,B                
L00_020A:      ; vient de 00:0206
  020A  10f9           DJNZ 0205             
  020C  7b             LD A,E                
  020D  b7             OR A                  
  020E  2809           JR Z,0219             
  0210  fe02           CP 02                 
  0212  3013           JR NC,0227            
  0214  7c             LD A,H                
  0215  b7             OR A                  
  0216  200f           JR NZ,0227            
L00_0218:
  0218  62             LD H,D                
L00_0219:      ; vient de 00:020E
  0219  14             INC D                 
  021A  cb01           RLC C                 
  021C  38df           JR C,01FD             
  021E  7c             LD A,H                
  021F  b7             OR A                  
  0220  c8             RET Z                 
  0221  3d             DEC A                 
  0222  17             RLA                   
  0223  17             RLA                   
  0224  17             RLA                   
  0225  85             ADD A,L               
  0226  c9             RET                   

L00_0227:      ; vient de 00:0212, 00:0216
  0227  37             SCF                   
  0228  c9             RET                   

L00_0229:      ; vient de 00:01F0, 00:01FE
  0229  d301           OUT (01),A            ; écriture port 1 : clavier
  022B  00             NOP                   
  022C  00             NOP                   
  022D  00             NOP                   
  022E  00             NOP                   
  022F  db01           IN A,(01)             ; lecture port 1 : clavier
  0231  47             LD B,A                
  0232  3eff           LD A,FF               
  0234  d301           OUT (01),A            ; écriture port 1 : clavier
  0236  78             LD A,B                
  0237  c9             RET                   

L00_0238:      ; vient de 00:01D0, 00:01D2
  0238  3200c0         LD (C000),A           
  023B  fdcb00de       SET 3,(IY+0)          ; trigflags
  023F  b7             OR A                  
  0240  c8             RET Z                 
  0241  3206c0         LD (C006),A           
  0244  c9             RET                   

L00_0245:      ; entrée système 4068h ; 7 références
  0245  2100c0         LD HL,C000            
  0248  f3             DI                    
  0249  7e             LD A,(HL)             
  024A  3600           LD (HL),00            
  024C  fdcb009e       RES 3,(IY+0)          ; trigflags
  0250  fb             EI                    
  0251  c9             RET                   

L00_0252:      ; entrée système 406Ch ; vient de 0A:6A5E, 0D:406C
  0252  fdcb1276       BIT 6,(IY+18)         ; shiftALock (indicflags/shiftflags)
  0256  c0             RET NZ                
  0257  1808           JR 0261               

L00_0259:      ; entrée système 4070h ; 33 références
  0259  fdcb05a6       RES 4,(IY+5)          ; textflags
L00_025D:      ; entrée système 4074h ; 6 références
  025D  fdcb12b6       RES 6,(IY+18)         ; shiftALock (indicflags/shiftflags)
L00_0261:      ; vient de 00:0257
  0261  fdcb127e       BIT 7,(IY+18)         ; indicflags/shiftflags
  0265  c0             RET NZ                
  0266  fdcb12a6       RES 4,(IY+18)         ; shiftAlpha (indicflags/shiftflags)
  026A  c9             RET                   

L00_026B:      ; entrée système 4078h ; vient de 01:4339, 09:563C, 0D:4078
  026B  fdcb12fe       SET 7,(IY+18)         ; indicflags/shiftflags
  026F  1804           JR 0275               

L00_0271:      ; entrée système 407Ch ; 10 références
  0271  fdcb12f6       SET 6,(IY+18)         ; shiftALock (indicflags/shiftflags)
L00_0275:      ; entrée système 4080h ; vient de 00:026F, 09:571E, 0D:4080
  0275  fdcb12e6       SET 4,(IY+18)         ; shiftAlpha (indicflags/shiftflags)
  0279  fdcb12ae       RES 5,(IY+18)         ; shiftLwrAlph (indicflags/shiftflags)
  027D  c9             RET                   

L00_027E:      ; vient de 00:02F0, 00:0347, 00:034F, 00:0437
  027E  fdcb149e       RES 3,(IY+20)         
  0282  cd303e         CALL 3E30             
L00_0285:      ; entrée système 4084h ; 14 références
  0285  fdcb1156       BIT 2,(IY+17)         
  0289  2808           JR Z,0293             
  028B  fdcb1196       RES 2,(IY+17)         
  028F  37             SCF                   
  0290  cdeb06         CALL 06EB             
L00_0293:      ; vient de 00:0289
  0293  cd363e         CALL 3E36             ; _runindicoff
  0296  cd3c3e         CALL 3E3C             
  0299  fdcb157e       BIT 7,(IY+21)         
  029D  2820           JR Z,02BF             
  029F  f3             DI                    
  02A0  fdcb12d6       SET 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
  02A4  3ab4c1         LD A,(C1B4)           
  02A7  fe98           CP 98                 
  02A9  2008           JR NZ,02B3            
  02AB  3a81c3         LD A,(C381)           
  02AE  cd423e         CALL 3E42             
  02B1  1803           JR 02B6               

L00_02B3:      ; vient de 00:02A9
  02B3  cd483e         CALL 3E48             
L00_02B6:      ; vient de 00:02B1
  02B6  fdcb15be       RES 7,(IY+21)         
  02BA  fdcb1296       RES 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
  02BE  fb             EI                    
L00_02BF:      ; vient de 00:029D
  02BF  af             XOR A                 
  02C0  3205c0         LD (C005),A           
  02C3  3207c0         LD (C007),A           
  02C6  cd4e3e         CALL 3E4E             ; _getkey
  02C9  fdcb1e56       BIT 2,(IY+30)         
  02CD  2809           JR Z,02D8             
  02CF  f5             PUSH AF               
  02D0  fdcb1e5e       BIT 3,(IY+30)         
  02D4  c4543e         CALL NZ,3E54          
  02D7  f1             POP AF                
L00_02D8:      ; entrée système 4088h ; vient de 00:02CD, 00:059D, 00:0D71, 00:0DA7, 0D:4088
  02D8  3205c0         LD (C005),A           
  02DB  fe0b           CP 0B                 
  02DD  c45a3e         CALL NZ,3E5A          
  02E0  cd603e         CALL 3E60             ; _runindicon
  02E3  b7             OR A                  
  02E4  2011           JR NZ,02F7            
  02E6  fdcb0d46       BIT 0,(IY+13)         ; appflags
  02EA  2006           JR NZ,02F2            
  02EC  fdcb09a6       RES 4,(IY+9)          ; onInterrupt (onflags)
  02F0  188c           JR 027E               

L00_02F2:      ; vient de 00:02EA
  02F2  3e06           LD A,06               
  02F4  c3a103         JP 03A1               

L00_02F7:      ; vient de 00:02E4, 00:0355
  02F7  47             LD B,A                
  02F8  fd361000       LD (IY+16),00         
  02FC  fec2           CP C2                 
  02FE  382e           JR C,032E             
L00_0300:
  0300  fec7           CP C7                 
  0302  3007           JR NC,030B            
  0304  cd663e         CALL 3E66             
  0307  280f           JR Z,0318             
  0309  1805           JR 0310               

L00_030B:      ; vient de 00:0302
  030B  cd6c3e         CALL 3E6C             
  030E  2808           JR Z,0318             
L00_0310:      ; vient de 00:0309
  0310  dd7e02         LD A,(IX+2)           
  0313  e6c0           AND C0                
  0315  c2a003         JP NZ,03A0            
L00_0318:      ; vient de 00:0307, 00:030E
  0318  78             LD A,B                
  0319  d6c1           SUB C1                
  031B  fdcb1b4e       BIT 1,(IY+27)         
  031F  2804           JR Z,0325             
  0321  fe06           CP 06                 
  0323  3803           JR C,0328             
L00_0325:      ; vient de 00:031F
  0325  32fec1         LD (C1FE),A           
L00_0328:      ; vient de 00:0323
  0328  3d             DEC A                 
  0329  112ec2         LD DE,C22E            
  032C  1803           JR 0331               

L00_032E:      ; vient de 00:02FE
  032E  11ea07         LD DE,07EA            
L00_0331:      ; vient de 00:032C
  0331  6f             LD L,A                
  0332  2600           LD H,00               
  0334  29             ADD HL,HL             
  0335  19             ADD HL,DE             
  0336  cd3300         CALL 0033             
  0339  3e01           LD A,01               
  033B  d305           OUT (05),A            ; écriture port 5 : page en 4000h
  033D  cd5905         CALL 0559             
  0340  7d             LD A,L                
  0341  b4             OR H                  
  0342  2013           JR NZ,0357            
L00_0344:      ; vient de 00:0370
  0344  78             LD A,B                
  0345  fec7           CP C7                 
  0347  da7e02         JP C,027E             
  034A  3afdc1         LD A,(C1FD)           
  034D  fe02           CP 02                 
  034F  d27e02         JP NC,027E            
  0352  78             LD A,B                
  0353  d605           SUB 05                
  0355  18a0           JR 02F7               

L00_0357:      ; vient de 00:0342
  0357  78             LD A,B                
  0358  fec7           CP C7                 
  035A  3837           JR C,0393             
  035C  7c             LD A,H                
  035D  feff           CP FF                 
  035F  2837           JR Z,0398             
  0361  7e             LD A,(HL)             
  0362  e607           AND 07                
  0364  fe01           CP 01                 
  0366  281a           JR Z,0382             
  0368  fdcb117e       BIT 7,(IY+17)         
  036C  2072           JR NZ,03E0            
  036E  fe06           CP 06                 
  0370  28d2           JR Z,0344             
  0372  fe02           CP 02                 
  0374  280c           JR Z,0382             
  0376  fe05           CP 05                 
  0378  2808           JR Z,0382             
  037A  fe03           CP 03                 
  037C  2062           JR NZ,03E0            
  037E  cb76           BIT 6,(HL)            
  0380  285e           JR Z,03E0             
L00_0382:      ; vient de 00:0366, 00:0374, 00:0378
  0382  e5             PUSH HL               
  0383  c5             PUSH BC               
  0384  3afec1         LD A,(C1FE)           
  0387  f5             PUSH AF               
  0388  cd2f07         CALL 072F             
  038B  f1             POP AF                
  038C  32fec1         LD (C1FE),A           
  038F  c1             POP BC                
  0390  e1             POP HL                
  0391  184d           JR 03E0               

L00_0393:      ; vient de 00:035A
  0393  7c             LD A,H                
  0394  feff           CP FF                 
  0396  2048           JR NZ,03E0            
L00_0398:      ; vient de 00:035F
  0398  4d             LD C,L                
  0399  3aa6c1         LD A,(C1A6)           
  039C  b7             OR A                  
  039D  c4783e         CALL NZ,3E78          
L00_03A0:      ; vient de 00:0315
  03A0  78             LD A,B                
L00_03A1:      ; entrée système 408Ch ; 9 références
  03A1  cd0e07         CALL 070E             
  03A4  fdcb09a6       RES 4,(IY+9)          ; onInterrupt (onflags)
L00_03A8:      ; vient de 00:03FA
  03A8  cdb104         CALL 04B1             
  03AB  38f4           JR C,03A1             
  03AD  fdcb0e7e       BIT 7,(IY+14)         
  03B1  ca8502         JP Z,0285             
  03B4  ed5b7fc3       LD DE,(C37F)          
  03B8  3a7ec3         LD A,(C37E)           
  03BB  47             LD B,A                
  03BC  3a5cd0         LD A,(D05C)           
  03BF  2a5dd0         LD HL,(D05D)          
  03C2  cd261c         CALL 1C26             
  03C5  3008           JR NC,03CF            
  03C7  cd211c         CALL 1C21             ; _GETB_AHL
  03CA  4f             LD C,A                
  03CB  97             SUB A                 
  03CC  b9             CP C                  
  03CD  20d2           JR NZ,03A1            
L00_03CF:      ; vient de 00:03C5
  03CF  fdcb0ebe       RES 7,(IY+14)         
  03D3  21eac3         LD HL,C3EA            
  03D6  3adcc1         LD A,(C1DC)           
  03D9  cba6           RES 4,(HL)            
  03DB  b6             OR (HL)               
  03DC  77             LD (HL),A             
  03DD  c38502         JP 0285               

L00_03E0:      ; exécute un article de menu ou un enregistrement de touche selon son genre ; vient de 00:036C, 00:037C, 00:0380, 00:0391, 00:0396
  03E0  7e             LD A,(HL)             
  03E1  e607           AND 07                
  03E3  2017           JR NZ,03FC            
  03E5  7e             LD A,(HL)             
  03E6  fd7710         LD (IY+16),A          
L00_03E9:      ; vient de 00:03F1
  03E9  23             INC HL                
  03EA  7e             LD A,(HL)             
  03EB  b7             OR A                  
  03EC  2805           JR Z,03F3             
  03EE  cddb04         CALL 04DB             
  03F1  18f6           JR 03E9               

L00_03F3:      ; vient de 00:03EC
  03F3  fdcb105e       BIT 3,(IY+16)         
  03F7  c4f004         CALL NZ,04F0          
  03FA  18ac           JR 03A8               

L00_03FC:      ; vient de 00:03E3
  03FC  fe01           CP 01                 
  03FE  2035           JR NZ,0435            
L00_0400:
  0400  cd2904         CALL 0429             
  0403  3ab4c1         LD A,(C1B4)           
  0406  fe15           CP 15                 
  0408  2009           JR NZ,0413            
  040A  23             INC HL                
  040B  23             INC HL                
  040C  7e             LD A,(HL)             
  040D  fea1           CP A1                 
  040F  2821           JR Z,0432             
  0411  180b           JR 041E               

L00_0413:      ; vient de 00:0408
  0413  fe98           CP 98                 
  0415  2009           JR NZ,0420            
  0417  23             INC HL                
  0418  23             INC HL                
  0419  7e             LD A,(HL)             
  041A  fe01           CP 01                 
  041C  2014           JR NZ,0432            
L00_041E:      ; vient de 00:0411
  041E  2b             DEC HL                
  041F  2b             DEC HL                
L00_0420:      ; vient de 00:0415
  0420  cdcf05         CALL 05CF             
  0423  78             LD A,B                
  0424  0e00           LD C,00               
  0426  c3a103         JP 03A1               

L00_0429:      ; vient de 00:0400, 00:0442
  0429  cb76           BIT 6,(HL)            
  042B  c0             RET NZ                
  042C  fdcb117e       BIT 7,(IY+17)         
  0430  c8             RET Z                 
  0431  e1             POP HL                
L00_0432:      ; vient de 00:040F, 00:041C, 00:046B
  0432  c38502         JP 0285               

L00_0435:      ; vient de 00:03FE
  0435  fe06           CP 06                 
  0437  ca7e02         JP Z,027E             
  043A  fe05           CP 05                 
  043C  2804           JR Z,0442             
  043E  fe02           CP 02                 
  0440  202b           JR NZ,046D            
L00_0442:      ; vient de 00:043C
  0442  cd2904         CALL 0429             
  0445  cb76           BIT 6,(HL)            
  0447  fdcb0d5e       BIT 3,(IY+13)         ; appflags
  044B  200e           JR NZ,045B            
  044D  fdcb0d66       BIT 4,(IY+13)         ; appflags
  0451  2018           JR NZ,046B            
  0453  e5             PUSH HL               
  0454  214c09         LD HL,094C            
  0457  cdcf05         CALL 05CF             
  045A  e1             POP HL                
L00_045B:      ; vient de 00:044B
  045B  fdcb114e       BIT 1,(IY+17)         
  045F  2807           JR Z,0468             
  0461  3e07           LD A,07               
  0463  0e00           LD C,00               
  0465  cd0e07         CALL 070E             
L00_0468:      ; vient de 00:045F
  0468  cd723e         CALL 3E72             
L00_046B:      ; vient de 00:0451
  046B  18c5           JR 0432               

L00_046D:      ; vient de 00:0440
  046D  fe03           CP 03                 
  046F  203e           JR NZ,04AF            
  0471  23             INC HL                
  0472  7e             LD A,(HL)             
  0473  3205c0         LD (C005),A           
  0476  e5             PUSH HL               
  0477  23             INC HL                
  0478  7e             LD A,(HL)             
  0479  3207c0         LD (C007),A           
  047C  e1             POP HL                
  047D  7e             LD A,(HL)             
  047E  fefe           CP FE                 
  0480  3828           JR C,04AA             
  0482  f5             PUSH AF               
  0483  cd6c3e         CALL 3E6C             
  0486  280a           JR Z,0492             
  0488  dd6e00         LD L,(IX+0)           
  048B  dd6601         LD H,(IX+1)           
  048E  cb66           BIT 4,(HL)            
  0490  2803           JR Z,0495             
L00_0492:      ; vient de 00:0486
  0492  cd663e         CALL 3E66             
L00_0495:      ; vient de 00:0490
  0495  dd7e02         LD A,(IX+2)           
  0498  329cc2         LD (C29C),A           
  049B  fdcb11f6       SET 6,(IY+17)         
  049F  21b309         LD HL,09B3            
  04A2  cdcf05         CALL 05CF             
  04A5  fdcb11b6       RES 6,(IY+17)         
  04A9  f1             POP AF                
L00_04AA:      ; vient de 00:0480
  04AA  0e00           LD C,00               
  04AC  c3a103         JP 03A1               

L00_04AF:      ; vient de 00:046F
  04AF  23             INC HL                
  04B0  e9             JP (HL)               

L00_04B1:      ; reprend un caractère de la file de touches C1C6h (retenue s'il y en a un) ; entrée système 4090h ; vient de 00:03A8, 06:5849, 06:5857, 09:6107, 0D:4090
  04B1  2ac4c1         LD HL,(C1C4)          
  04B4  7c             LD A,H                
  04B5  bd             CP L                  
  04B6  2811           JR Z,04C9             
  04B8  6c             LD L,H                
  04B9  2600           LD H,00               
  04BB  11c6c1         LD DE,C1C6            
  04BE  19             ADD HL,DE             
  04BF  4e             LD C,(HL)             
  04C0  3c             INC A                 
  04C1  e60f           AND 0F                
  04C3  32c5c1         LD (C1C5),A           
L00_04C6:      ; vient de 00:04D5, 00:04D9
  04C6  97             SUB A                 
  04C7  37             SCF                   
  04C8  c9             RET                   

L00_04C9:      ; vient de 00:04B6
  04C9  21f5c3         LD HL,C3F5            
  04CC  cb6e           BIT 5,(HL)            
  04CE  c8             RET Z                 
  04CF  cbae           RES 5,(HL)            
  04D1  0e20           LD C,20               
  04D3  cb76           BIT 6,(HL)            
  04D5  28ef           JR Z,04C6             
  04D7  0e28           LD C,28               
  04D9  18eb           JR 04C6               

L00_04DB:      ; range un caractère dans la file de 16 touches (C1C6h) ; entrée système 4094h ; 7 références
  04DB  e5             PUSH HL               
L00_04DC:      ; vient de 00:04F8, 00:0504
  04DC  ed5bc4c1       LD DE,(C1C4)          
  04E0  1600           LD D,00               
  04E2  21c6c1         LD HL,C1C6            
  04E5  19             ADD HL,DE             
  04E6  77             LD (HL),A             
  04E7  7b             LD A,E                
  04E8  3c             INC A                 
  04E9  e60f           AND 0F                
  04EB  32c4c1         LD (C1C4),A           
  04EE  e1             POP HL                
  04EF  c9             RET                   

L00_04F0:      ; vient de 00:03F7
  04F0  e5             PUSH HL               
  04F1  cd7e3e         CALL 3E7E             
  04F4  2004           JR NZ,04FA            
  04F6  3e05           LD A,05               
  04F8  18e2           JR 04DC               

L00_04FA:      ; vient de 00:04F4
  04FA  cdd718         CALL 18D7             ; _dec_ptr_ahl
  04FD  cd211c         CALL 1C21             ; _GETB_AHL
  0500  57             LD D,A                
  0501  3e05           LD A,05               
  0503  ba             CP D                  
L00_0504:
  0504  20d6           JR NZ,04DC            
  0506  e1             POP HL                
  0507  c9             RET                   

L00_0508:      ; met de côté l'écran courant (routines, numéro, drapeaux, pile 1 des menus) avant d'ouvrir un écran par-dessus ; vient de 00:0653
  0508  f5             PUSH AF               
  0509  e5             PUSH HL               
L00_050A:
  050A  21a7c1         LD HL,C1A7            
  050D  11b5c1         LD DE,C1B5            
  0510  010e00         LD BC,000E            
  0513  edb0           LDIR                  
  0515  3af2c3         LD A,(C3F2)           
  0518  12             LD (DE),A             
  0519  2101c2         LD HL,C201            
  051C  111fc2         LD DE,C21F            
  051F  010f00         LD BC,000F            
  0522  edb0           LDIR                  
  0524  e1             POP HL                
  0525  f1             POP AF                
  0526  c9             RET                   

L00_0527:      ; rétablit l'écran mis de côté par 0508h et recalcule la place des menus ; entrée système 4098h ; vient de 00:0662, 00:076F, 09:63E7, 09:641D, 0D:4098
  0527  f5             PUSH AF               
  0528  e5             PUSH HL               
  0529  21b5c1         LD HL,C1B5            
  052C  11a7c1         LD DE,C1A7            
  052F  010e00         LD BC,000E            
  0532  edb0           LDIR                  
  0534  7e             LD A,(HL)             
  0535  32f2c3         LD (C3F2),A           
  0538  211fc2         LD HL,C21F            
  053B  1101c2         LD DE,C201            
  053E  010f00         LD BC,000F            
  0541  edb0           LDIR                  
  0543  3a0fc2         LD A,(C20F)           
  0546  fe03           CP 03                 
  0548  3802           JR C,054C             
  054A  3e02           LD A,02               
L00_054C:      ; vient de 00:0548
  054C  32fdc1         LD (C1FD),A           
  054F  d608           SUB 08                
  0551  ed44           NEG                   
  0553  323ed1         LD (D13E),A           
  0556  e1             POP HL                
  0557  f1             POP AF                
  0558  c9             RET                   

L00_0559:      ; remplace l'enregistrement HL par celui dont l'adresse le précède, si son bit 7 est mis et que le bit 0 de (IY+9) l'est aussi ; vient de 00:033D
  0559  fdcb0946       BIT 0,(IY+9)          ; onflags
  055D  c8             RET Z                 
  055E  7c             LD A,H                
  055F  feff           CP FF                 
  0561  c8             RET Z                 
  0562  7e             LD A,(HL)             
  0563  e607           AND 07                
  0565  c8             RET Z                 
  0566  cb7e           BIT 7,(HL)            
  0568  c8             RET Z                 
  0569  2b             DEC HL                
  056A  2b             DEC HL                
  056B  c33300         JP 0033               

L00_056E:      ; touche QUIT : pile du processeur remise à C1D6h, retour à l'écran de calcul ; reprise après une erreur, filets posés en 09:5315, 09:4A18 ; entrée système 409Ch, 5ABCh ; 10 références
  056E  ed7bd6c1       LD SP,(C1D6)          
  0572  0e00           LD C,00               
  0574  c5             PUSH BC               
  0575  1805           JR 057C               

L00_0577:      ; entrée système 409Fh ; 9 références
  0577  ed7bd6c1       LD SP,(C1D6)          
  057B  c5             PUSH BC               
L00_057C:      ; vient de 00:0575
  057C  fdcb0cb6       RES 6,(IY+12)         ; curflags
  0580  214c09         LD HL,094C            
  0583  cdcf05         CALL 05CF             
  0586  97             SUB A                 
  0587  c1             POP BC                
  0588  c3a103         JP 03A1               

L00_058B:      ; entrée système 40A2h ; vient de 01:4DF3, 0D:40A2
  058B  ed7bd6c1       LD SP,(C1D6)          
  058F  f5             PUSH AF               
  0590  fdcb0cb6       RES 6,(IY+12)         ; curflags
  0594  214c09         LD HL,094C            
  0597  cdcf05         CALL 05CF             
  059A  97             SUB A                 
  059B  4f             LD C,A                
  059C  f1             POP AF                
  059D  c3d802         JP 02D8               

L00_05A0:      ; entrée système 40A5h ; 7 références
  05A0  2a90d2         LD HL,(D290)          
  05A3  2292d2         LD (D292),HL          
  05A6  2a8bd2         LD HL,(D28B)          
  05A9  228dd2         LD (D28D),HL          
  05AC  af             XOR A                 
  05AD  2ad6c1         LD HL,(C1D6)          
  05B0  2282c3         LD (C382),HL          
  05B3  c9             RET                   

L00_05B4:      ; reprise après une erreur : pile remise à C1D6h, ouverture du message d'erreur (écran 98h) ; reprise après une erreur, filets posés en 0B:47DF, 0B:4E1D, 0B:5131, 0B:60E1, 06:7C05, 0B:75A9 et 33 autres ; entrée système 40A9h ; vient de 06:5FBA, 0D:40A9
  05B4  ed7bd6c1       LD SP,(C1D6)          
  05B8  21610a         LD HL,0A61            
  05BB  cdc105         CALL 05C1             
  05BE  c38502         JP 0285               

L00_05C1:      ; entrée système 40ADh ; 10 références
  05C1  97             SUB A                 
  05C2  3205c0         LD (C005),A           
  05C5  db05           IN A,(05)             ; lecture port 5 : page en 4000h
  05C7  f5             PUSH AF               
  05C8  cdcf05         CALL 05CF             
  05CB  f1             POP AF                
L00_05CC:      ; entrée système 59E8h ; vient de 0D:59E8
  05CC  d305           OUT (05),A            ; écriture port 5 : page en 4000h
  05CE  c9             RET                   

L00_05CF:      ; ouvre l'écran d'un enregistrement de genre 1 : sortie de l'écran courant, mise de côté s'il est couvert, installation du nouveau ; entrée système 40B1h ; 9 références
  05CF  fdcb1e96       RES 2,(IY+30)         
  05D3  fdcb1e9e       RES 3,(IY+30)         
  05D7  23             INC HL                
  05D8  5e             LD E,(HL)             
  05D9  23             INC HL                
  05DA  3ab4c1         LD A,(C1B4)           
  05DD  be             CP (HL)               
  05DE  201f           JR NZ,05FF            
  05E0  fe01           CP 01                 
  05E2  281b           JR Z,05FF             
  05E4  fe4c           CP 4C                 
  05E6  200c           JR NZ,05F4            
  05E8  fdcb117e       BIT 7,(IY+17)         
  05EC  2006           JR NZ,05F4            
  05EE  c5             PUSH BC               
  05EF  cd843e         CALL 3E84             
  05F2  c1             POP BC                
  05F3  c9             RET                   

L00_05F4:      ; vient de 00:05E6, 00:05EC
  05F4  fe0e           CP 0E                 
  05F6  2807           JR Z,05FF             
  05F8  fe11           CP 11                 
  05FA  2803           JR Z,05FF             
  05FC  06c1           LD B,C1               
  05FE  c9             RET                   

L00_05FF:      ; vient de 00:05DE, 00:05E2, 00:05F6, 00:05FA
  05FF  cb7e           BIT 7,(HL)            
  0601  2812           JR Z,0615             
  0603  e63f           AND 3F                
  0605  fe1b           CP 1B                 
  0607  380c           JR C,0615             
  0609  fe28           CP 28                 
  060B  3008           JR NC,0615            
  060D  7e             LD A,(HL)             
  060E  fe98           CP 98                 
  0610  2803           JR Z,0615             
  0612  0600           LD B,00               
  0614  c9             RET                   

L00_0615:      ; vient de 00:0601, 00:0607, 00:060B, 00:0610
  0615  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  0619  c5             PUSH BC               
  061A  d5             PUSH DE               
  061B  3a1ec2         LD A,(C21E)           
  061E  b7             OR A                  
  061F  2817           JR Z,0638             
  0621  e5             PUSH HL               
  0622  3afec1         LD A,(C1FE)           
  0625  f5             PUSH AF               
  0626  cd8a3e         CALL 3E8A             
  0629  cd903e         CALL 3E90             
  062C  cd6c3e         CALL 3E6C             
  062F  37             SCF                   
  0630  cceb06         CALL Z,06EB           
  0633  f1             POP AF                
  0634  32fec1         LD (C1FE),A           
  0637  e1             POP HL                
L00_0638:      ; vient de 00:061F
  0638  3ab4c1         LD A,(C1B4)           
  063B  17             RLA                   
  063C  381a           JR C,0658             
  063E  cb7e           BIT 7,(HL)            
  0640  2830           JR Z,0672             
  0642  f5             PUSH AF               
  0643  3a55c5         LD A,(C555)           
  0646  325bc5         LD (C55B),A           
  0649  fd7e02         LD A,(IY+2)           
  064C  325cc5         LD (C55C),A           
  064F  f1             POP AF                
  0650  cdca06         CALL 06CA             
  0653  cd0805         CALL 0508             
  0656  1820           JR 0678               

L00_0658:      ; vient de 00:063C
  0658  cdca06         CALL 06CA             
  065B  cdd806         CALL 06D8             
  065E  cb7e           BIT 7,(HL)            
  0660  2016           JR NZ,0678            
  0662  cd2705         CALL 0527             
  0665  3ab4c1         LD A,(C1B4)           
  0668  be             CP (HL)               
  0669  200a           JR NZ,0675            
  066B  cd903e         CALL 3E90             
  066E  d1             POP DE                
  066F  c1             POP BC                
  0670  1874           JR 06E6               

L00_0672:      ; vient de 00:0640
  0672  cdca06         CALL 06CA             
L00_0675:      ; vient de 00:0669
  0675  cdbe06         CALL 06BE             
L00_0678:      ; vient de 00:0656, 00:0660
  0678  cd963e         CALL 3E96             
  067B  fdcb1196       RES 2,(IY+17)         
  067F  7e             LD A,(HL)             
  0680  32b4c1         LD (C1B4),A           
  0683  fe04           CP 04                 
  0685  2810           JR Z,0697             
  0687  fe4c           CP 4C                 
  0689  280c           JR Z,0697             
  068B  fe4b           CP 4B                 
  068D  2808           JR Z,0697             
  068F  fe4a           CP 4A                 
  0691  2804           JR Z,0697             
  0693  17             RLA                   
  0694  d4ae07         CALL NC,07AE          
L00_0697:      ; vient de 00:0685, 00:0689, 00:068D, 00:0691
  0697  fdcb1e96       RES 2,(IY+30)         
  069B  fdcb1e9e       RES 3,(IY+30)         
  069F  d1             POP DE                
  06A0  23             INC HL                
  06A1  fdcb01ee       SET 5,(IY+1)          
  06A5  3ab4c1         LD A,(C1B4)           
  06A8  e63f           AND 3F                
  06AA  fe28           CP 28                 
  06AC  d29c3e         JP NC,3E9C            
  06AF  3a05c0         LD A,(C005)           
  06B2  cd1e07         CALL 071E             
  06B5  fdcb01ae       RES 5,(IY+1)          
  06B9  c1             POP BC                
  06BA  c9             RET                   

L00_06BB:      ; quitte le contexte d'écran courant (deux étapes) ; entrée système 40B5h ; vient de 00:079F, 09:530B, 0D:40B5
  06BB  cdca06         CALL 06CA             
L00_06BE:      ; vient de 00:0675
  06BE  cdd806         CALL 06D8             
L00_06C1:      ; entrée système 40B9h ; 14 références
  06C1  fdcb11be       RES 7,(IY+17)         
  06C5  fdcb1e86       RES 0,(IY+30)         
  06C9  c9             RET                   

L00_06CA:      ; appelle l'adresse 2 du contexte courant ; entrée système 40BDh ; 7 références
  06CA  e5             PUSH HL               
  06CB  21dfff         LD HL,FFDF            
  06CE  cb86           RES 0,(HL)            
  06D0  2aa9c1         LD HL,(C1A9)          
  06D3  cdff06         CALL 06FF             
  06D6  180a           JR 06E2               

L00_06D8:      ; appelle l'adresse 3 du contexte courant ; entrée système 40C1h ; vient de 00:065B, 00:06BE, 00:076C, 09:63EE, 0D:40C1
  06D8  e5             PUSH HL               
  06D9  2aabc1         LD HL,(C1AB)          
  06DC  cdff06         CALL 06FF             
  06DF  cd2b00         CALL 002B             
L00_06E2:      ; vient de 00:06D6
  06E2  e1             POP HL                
  06E3  c35d02         JP 025D               

L00_06E6:      ; appelle l'adresse 4 du contexte courant ; vient de 00:0670, 00:078C
  06E6  2aadc1         LD HL,(C1AD)          
  06E9  1814           JR 06FF               

L00_06EB:      ; appelle l'adresse 6 du contexte courant ; entrée système 40C5h ; 7 références
  06EB  fdcb016e       BIT 5,(IY+1)          
  06EF  f5             PUSH AF               
  06F0  3afdc1         LD A,(C1FD)           
  06F3  47             LD B,A                
  06F4  2ab1c1         LD HL,(C1B1)          
  06F7  cdff06         CALL 06FF             
  06FA  f1             POP AF                
  06FB  c9             RET                   

L00_06FC:      ; appelle l'adresse 5 du contexte courant ; entrée système 40C9h ; vient de 09:6423, 0D:40C9
  06FC  2aafc1         LD HL,(C1AF)          
L00_06FF:      ; appelle la routine HL dans la page du contexte courant ; vient de 00:06D3, 00:06DC, 00:06E9, 00:06F7
  06FF  db05           IN A,(05)             ; lecture port 5 : page en 4000h
  0701  f5             PUSH AF               
  0702  3ab3c1         LD A,(C1B3)           
  0705  d305           OUT (05),A            ; écriture port 5 : page en 4000h
  0707  cd1e07         CALL 071E             
  070A  f1             POP AF                
  070B  d305           OUT (05),A            ; écriture port 5 : page en 4000h
  070D  c9             RET                   

L00_070E:      ; appelle l'adresse 1 du contexte courant (traitement d'une touche) ; entrée système 40CDh ; vient de 00:03A1, 00:0465, 0A:5802, 0D:40CD
  070E  e5             PUSH HL               
  070F  2aa7c1         LD HL,(C1A7)          
  0712  f5             PUSH AF               
  0713  3ab3c1         LD A,(C1B3)           
  0716  d305           OUT (05),A            ; écriture port 5 : page en 4000h
  0718  f1             POP AF                
  0719  cd1e07         CALL 071E             
  071C  e1             POP HL                
L00_071D:      ; routine de contexte, rangée comme deuxième routine en 09:64AA ; entrée système 40D1h ; vient de 0D:40D1
  071D  c9             RET                   

L00_071E:      ; vient de 00:06B2, 00:0707, 00:0719
  071E  e9             JP (HL)               

  071F  78             LD A,B                
  0720  0e00           LD C,00               
  0722  fdcb0d7e       BIT 7,(IY+13)         ; appflags
  0726  c2a103         JP NZ,03A1            
  0729  cd2f07         CALL 072F             
  072C  c38502         JP 0285               

L00_072F:      ; retire un menu ; sans menu, quitte l'écran courant ou revient à l'écran qu'il couvrait ; entrée système 40D5h ; 19 références
  072F  3a1ec2         LD A,(C21E)           
  0732  b7             OR A                  
  0733  281e           JR Z,0753             
  0735  cda23e         CALL 3EA2             
  0738  3a0fc2         LD A,(C20F)           
  073B  b7             OR A                  
  073C  c48a3e         CALL NZ,3E8A          
  073F  3a1ec2         LD A,(C21E)           
  0742  210fc2         LD HL,C20F            
  0745  86             ADD A,(HL)            
  0746  2007           JR NZ,074F            
  0748  3ab4c1         LD A,(C1B4)           
  074B  fe01           CP 01                 
  074D  2016           JR NZ,0765            
L00_074F:      ; vient de 00:0746, 00:075F, 00:0763, 00:0793
  074F  cd903e         CALL 3E90             
  0752  c9             RET                   

L00_0753:      ; vient de 00:0733
  0753  3a0fc2         LD A,(C20F)           
  0756  b7             OR A                  
  0757  3ab4c1         LD A,(C1B4)           
  075A  2809           JR Z,0765             
  075C  cda83e         CALL 3EA8             
  075F  20ee           JR NZ,074F            
  0761  fe01           CP 01                 
  0763  28ea           JR Z,074F             
L00_0765:      ; vient de 00:074D, 00:075A
  0765  cb7f           BIT 7,A               
  0767  2826           JR Z,078F             
  0769  cdca06         CALL 06CA             
  076C  cdd806         CALL 06D8             
  076F  cd2705         CALL 0527             
  0772  3ab4c1         LD A,(C1B4)           
  0775  fe4c           CP 4C                 
  0777  2010           JR NZ,0789            
  0779  215bc5         LD HL,C55B            
  077C  7e             LD A,(HL)             
  077D  3255c5         LD (C555),A           
  0780  23             INC HL                
  0781  cb46           BIT 0,(HL)            
  0783  2804           JR Z,0789             
  0785  fdcb02c6       SET 0,(IY+2)          ; plotflags/grfmodeflags
L00_0789:      ; vient de 00:0777, 00:0783
  0789  cd903e         CALL 3E90             
  078C  c3e606         JP 06E6               

L00_078F:      ; vient de 00:0767
  078F  fdcb0c76       BIT 6,(IY+12)         ; curflags
  0793  20ba           JR NZ,074F            
  0795  fe01           CP 01                 
  0797  c8             RET Z                 
  0798  cd903e         CALL 3E90             
  079B  fdcb1196       RES 2,(IY+17)         
  079F  cdbb06         CALL 06BB             
  07A2  cdae07         CALL 07AE             
  07A5  3e01           LD A,01               
  07A7  32b4c1         LD (C1B4),A           
  07AA  cdae3e         CALL 3EAE             
  07AD  c9             RET                   

L00_07AE:      ; quitte le graphe du solveur : bit 1 de (IY+8) remis, variable temporaire effacée, graphe à retracer ; entrée système 40D9h ; vient de 00:0694, 00:07A2, 0C:5781, 0D:40D9
  07AE  cd1300         CALL 0013             
  07B1  c8             RET Z                 
  07B2  fdcb088e       RES 1,(IY+8)          
  07B6  cdb43e         CALL 3EB4             
  07B9  c3cc00         JP 00CC               

L00_07BC:      ; reprise après une erreur, filets posés en 00:0D47, 00:07BC ; entrée système 40DDh ; vient de 0D:40DD
  07BC  21bc07         LD HL,07BC            
  07BF  cd410f         CALL 0F41             
  07C2  21610a         LD HL,0A61            
  07C5  cdcf05         CALL 05CF             
  07C8  c38502         JP 0285               

L00_07CB:      ; installe un contexte d'écran (variante) ; entrée système 40E1h ; vient de 06:47D8, 06:52D9, 06:5F84, 0D:40E1
  07CB  e5             PUSH HL               
  07CC  216400         LD HL,0064            
  07CF  1804           JR 07D5               

L00_07D1:      ; installe un contexte d'écran : copie le descripteur HL en C1A7h ; entrée système 40E5h ; 12 références
  07D1  e5             PUSH HL               
  07D2  213200         LD HL,0032            
L00_07D5:      ; vient de 00:07CF
  07D5  cdba3e         CALL 3EBA             
  07D8  e1             POP HL                
L00_07D9:      ; entrée système 40E9h ; 6 références
  07D9  cdc03e         CALL 3EC0             
L00_07DC:      ; entrée système 40EDh ; 29 références
  07DC  11a7c1         LD DE,C1A7            
  07DF  010c00         LD BC,000C            
  07E2  edb0           LDIR                  
  07E4  7e             LD A,(HL)             
  07E5  32f2c3         LD (C3F2),A           
  07E8  db05           IN A,(05)             ; lecture port 5 : page en 4000h
  07EA  12             LD (DE),A             
  07EB  c9             RET                   

; Action de chaque touche, par code de touche (01h à 88h) : FFxxh tape le caractère xx, FF00h ne fait rien, sinon adresse d'un enregistrement de la page 0
  07EC  dw FF00h        ; 01h kRight : rien
  07EE  dw FF00h        ; 02h kLeft : rien
  07F0  dw FF00h        ; 03h kUp : rien
  07F2  dw FF00h        ; 04h kDown : rien
  07F4  dw FF3Ah        ; 05h kColon : tape le caractère :
  07F6  dw FFD6h        ; 06h kEnter : tape le caractère ↵
  07F8  dw 0BCBh        ; 07h kExit : enregistrement en 0BCBh
  07FA  dw FF00h        ; 08h kClear : rien
  07FC  dw FF00h        ; 09h kDel : rien
  07FE  dw FF00h        ; 0Ah kIns : rien
  0800  dw 0BC7h        ; 0Bh kNext : enregistrement en 0BC7h
  0802  dw FF2Bh        ; 0Ch kAdd : tape le caractère +
  0804  dw FF2Dh        ; 0Dh kSub : tape le caractère -
  0806  dw FF2Ah        ; 0Eh kMul : tape le caractère *
  0808  dw FF2Fh        ; 0Fh kDiv : tape le caractère /
  080A  dw FF5Eh        ; 10h kExpon : tape le caractère ^
  080C  dw FF28h        ; 11h kLParen : tape le caractère (
  080E  dw FF29h        ; 12h kRParen : tape le caractère )
  0810  dw FF5Bh        ; 13h kLBrack : tape le caractère [
  0812  dw FF5Dh        ; 14h kRBrack : tape le caractère ]
  0814  dw FF3Dh        ; 15h kEqual : tape le caractère =
  0816  dw FF1Ch        ; 16h kStore : tape le caractère →
  0818  dw FF00h        ; 17h kRecall : rien
  081A  dw FF2Ch        ; 18h kComma : tape le caractère ,
  081C  dw FF13h        ; 19h kAng : tape le caractère ∠
  081E  dw FF1Ah        ; 1Ah kChs : tape le caractère ⁻
  0820  dw FF2Eh        ; 1Bh kDecPnt : tape le caractère .
  0822  dw FF30h        ; 1Ch k0 : tape le caractère 0
  0824  dw FF31h        ; 1Dh k1 : tape le caractère 1
  0826  dw FF32h        ; 1Eh k2 : tape le caractère 2
  0828  dw FF33h        ; 1Fh k3 : tape le caractère 3
  082A  dw FF34h        ; 20h k4 : tape le caractère 4
  082C  dw FF35h        ; 21h k5 : tape le caractère 5
  082E  dw FF36h        ; 22h k6 : tape le caractère 6
  0830  dw FF37h        ; 23h k7 : tape le caractère 7
  0832  dw FF38h        ; 24h k8 : tape le caractère 8
  0834  dw FF39h        ; 25h k9 : tape le caractère 9
  0836  dw FF1Bh        ; 26h kEE : tape le caractère ᴇ
  0838  dw FF20h        ; 27h kSpace : tape le caractère espace
  083A  dw FF41h        ; 28h kCapA : tape le caractère A
  083C  dw FF42h        ; 29h kCapB : tape le caractère B
  083E  dw FF43h        ; 2Ah kCapC : tape le caractère C
  0840  dw FF44h        ; 2Bh kCapD : tape le caractère D
  0842  dw FF45h        ; 2Ch kCapE : tape le caractère E
  0844  dw FF46h        ; 2Dh kCapF : tape le caractère F
  0846  dw FF47h        ; 2Eh kCapG : tape le caractère G
  0848  dw FF48h        ; 2Fh kCapH : tape le caractère H
  084A  dw FF49h        ; 30h kCapI : tape le caractère I
  084C  dw FF4Ah        ; 31h kCapJ : tape le caractère J
  084E  dw FF4Bh        ; 32h kCapK : tape le caractère K
  0850  dw FF4Ch        ; 33h kCapL : tape le caractère L
  0852  dw FF4Dh        ; 34h kCapM : tape le caractère M
  0854  dw FF4Eh        ; 35h kCapN : tape le caractère N
  0856  dw FF4Fh        ; 36h kCapO : tape le caractère O
  0858  dw FF50h        ; 37h kCapP : tape le caractère P
  085A  dw FF51h        ; 38h kCapQ : tape le caractère Q
  085C  dw FF52h        ; 39h kCapR : tape le caractère R
  085E  dw FF53h        ; 3Ah kCapS : tape le caractère S
  0860  dw FF54h        ; 3Bh kCapT : tape le caractère T
  0862  dw FF55h        ; 3Ch kCapU : tape le caractère U
  0864  dw FF56h        ; 3Dh kCapV : tape le caractère V
  0866  dw FF57h        ; 3Eh kCapW : tape le caractère W
  0868  dw FF58h        ; 3Fh kCapX : tape le caractère X
  086A  dw FF59h        ; 40h kCapY : tape le caractère Y
  086C  dw FF5Ah        ; 41h kCapZ : tape le caractère Z
  086E  dw FF61h        ; 42h ka : tape le caractère a
  0870  dw FF62h        ; 43h kb : tape le caractère b
  0872  dw FF63h        ; 44h kc : tape le caractère c
  0874  dw FF64h        ; 45h kd : tape le caractère d
  0876  dw FF65h        ; 46h ke : tape le caractère e
  0878  dw FF66h        ; 47h kf : tape le caractère f
  087A  dw FF67h        ; 48h kg : tape le caractère g
  087C  dw FF68h        ; 49h kh : tape le caractère h
  087E  dw FF69h        ; 4Ah ki : tape le caractère i
  0880  dw FF6Ah        ; 4Bh kj : tape le caractère j
  0882  dw FF6Bh        ; 4Ch kk : tape le caractère k
  0884  dw FF6Ch        ; 4Dh kl : tape le caractère l
  0886  dw FF6Dh        ; 4Eh km : tape le caractère m
  0888  dw FF6Eh        ; 4Fh kn : tape le caractère n
  088A  dw FF6Fh        ; 50h ko : tape le caractère o
  088C  dw FF70h        ; 51h kp : tape le caractère p
  088E  dw FF71h        ; 52h kq : tape le caractère q
  0890  dw FF72h        ; 53h kr : tape le caractère r
  0892  dw FF73h        ; 54h ks : tape le caractère s
  0894  dw FF74h        ; 55h kt : tape le caractère t
  0896  dw FF75h        ; 56h ku : tape le caractère u
  0898  dw FF76h        ; 57h kv : tape le caractère v
  089A  dw FF77h        ; 58h kw : tape le caractère w
  089C  dw FF78h        ; 59h kx : tape le caractère x
  089E  dw FF79h        ; 5Ah ky : tape le caractère y
  08A0  dw FF7Ah        ; 5Bh kz : tape le caractère z
  08A2  dw 0949h        ; 5Ch kVarx : insère le texte « x »
  08A4  dw 08FCh        ; 5Dh kAns : insère le texte « Ans »
  08A6  dw FFC4h        ; 5Eh kPi : tape le caractère π
  08A8  dw FF11h        ; 5Fh kInv : tape le caractère ⁻¹
  08AA  dw 090Fh        ; 60h kSin : insère le texte « sin »
  08AC  dw 0914h        ; 61h kASin : insère le texte « sin⁻¹ »
  08AE  dw 0922h        ; 62h kCos : insère le texte « cos »
  08B0  dw 0927h        ; 63h kACos : insère le texte « cos⁻¹ »
  08B2  dw 092Dh        ; 64h kTan : insère le texte « tan »
  08B4  dw 0932h        ; 65h kATan : insère le texte « tan⁻¹ »
  08B6  dw FF12h        ; 66h kSquare : tape le caractère ²
  08B8  dw FF10h        ; 67h kSqrt : tape le caractère √
  08BA  dw 0938h        ; 68h kLn : insère le texte « ln »
  08BC  dw 093Ch        ; 69h kExp : insère le texte « e^ »
  08BE  dw 0940h        ; 6Ah kLog : insère le texte « log »
  08C0  dw 0945h        ; 6Bh kALog : insère le texte « ₁₀^ »
  08C2  dw 0BA2h        ; 6Ch kMath : enregistrement en 0BA2h
  08C4  dw 0B9Eh        ; 6Dh kCplx : enregistrement en 0B9Eh
  08C6  dw 0BACh        ; 6Eh kString : enregistrement en 0BACh
  08C8  dw 0BB6h        ; 6Fh kTest : enregistrement en 0BB6h
  08CA  dw 0BB8h        ; 70h kConv : enregistrement en 0BB8h
  08CC  dw 0BBCh        ; 71h kChar : enregistrement en 0BBCh
  08CE  dw 0BB4h        ; 72h kBase : enregistrement en 0BB4h
  08D0  dw 0BBEh        ; 73h kCustom : enregistrement en 0BBEh
  08D2  dw 0A56h        ; 74h kVars : enregistrement en 0A56h
  08D4  dw 0B80h        ; 75h kCatalog : enregistrement en 0B80h
  08D6  dw 0BD5h        ; 76h kQuit : enregistrement en 0BD5h
  08D8  dw FF00h        ; 77h kLastEnt : rien
  08DA  dw 0B5Dh        ; 78h kLinkIO : enregistrement en 0B5Dh
  08DC  dw 0BC2h        ; 79h kMem : enregistrement en 0BC2h
  08DE  dw 0BB0h        ; 7Ah kList : enregistrement en 0BB0h
  08E0  dw 0B9Ah        ; 7Bh kVector : enregistrement en 0B9Ah
  08E2  dw 0BA8h        ; 7Ch kConst : enregistrement en 0BA8h
  08E4  dw 0B94h        ; 7Dh kMatrix : enregistrement en 0B94h
  08E6  dw 0954h        ; 7Eh kPoly : enregistrement en 0954h
  08E8  dw 095Ch        ; 7Fh kSimult : enregistrement en 095Ch
  08EA  dw 0B88h        ; 80h kStat : enregistrement en 0B88h
  08EC  dw 0BD1h        ; 81h kGrMenu : enregistrement en 0BD1h
  08EE  dw 0A4Ah        ; 82h kMode : enregistrement en 0A4Ah
  08F0  dw 0B8Eh        ; 83h kPrgm : enregistrement en 0B8Eh
  08F2  dw 0B7Eh        ; 84h kCalcu : enregistrement en 0B7Eh
  08F4  dw 0964h        ; 85h kSolver : enregistrement en 0964h
  08F6  dw 0A8Ch        ; 86h kTable : enregistrement en 0A8Ch
  08F8  dw FF00h        ; 87h kBOL : rien
  08FA  dw FF00h        ; 88h kEOL : rien

; Textes insérés par les touches : un octet de genre, le texte, un octet nul
  08FC  db 10h,41h,6Eh,73h,00h   ; genre 10h, « Ans »
  0901  db 30h,70h,6Fh,6Ch,79h,00h   ; genre 30h, « poly »
  0907  db 70h,73h,69h,6Dh,75h,6Ch,74h,00h   ; genre 70h, « simult »
  090F  db 30h,73h,69h,6Eh,00h   ; genre 30h, « sin »
  0914  db 30h,73h,69h,6Eh,11h,00h   ; genre 30h, « sin⁻¹ »
  091A  db 60h,53h,6Fh,6Ch,76h,65h,72h,00h   ; genre 60h, « Solver »
  0922  db 30h,63h,6Fh,73h,00h   ; genre 30h, « cos »
  0927  db 30h,63h,6Fh,73h,11h,00h   ; genre 30h, « cos⁻¹ »
  092D  db 30h,74h,61h,6Eh,00h   ; genre 30h, « tan »
  0932  db 30h,74h,61h,6Eh,11h,00h   ; genre 30h, « tan⁻¹ »
  0938  db 30h,6Ch,6Eh,00h   ; genre 30h, « ln »
  093C  db 10h,65h,5Eh,00h   ; genre 10h, « e^ »
  0940  db 30h,6Ch,6Fh,67h,00h   ; genre 30h, « log »
  0945  db 00h,1Dh,5Eh,00h   ; genre 00h, « ₁₀^ »
  0949  db 10h,78h,00h   ; genre 10h, « x »

; Enregistrements des touches, des cases de menu et des écrans : premier octet (genre dans les bits 0 à 2), suite selon le genre, libellé facultatif ; devant un enregistrement dont le bit 7 est mis, l'adresse de celui qui le remplace pendant l'édition d'un programme ou un Input
  094C  db 41h,00h,01h,C3h,C6h,3Eh   ; genre 1 : ouvre l'écran 01h, paramètre 0, installation par 3EC6h
  0952  dw 0901h           ; remplaçant pendant l'édition d'un programme ou un Input : texte « poly »
  0954  db C1h,00h,02h,C3h,CCh,3Eh   ; genre 1, bit 7 : ouvre l'écran 02h, paramètre 0, installation par 3ECCh
  095A  dw 0907h           ; remplaçant pendant l'édition d'un programme ou un Input : texte « simult »
  095C  db C1h,00h,03h,C3h,D2h,3Eh   ; genre 1, bit 7 : ouvre l'écran 03h, paramètre 0, installation par 3ED2h
  0962  dw 091Ah           ; remplaçant pendant l'édition d'un programme ou un Input : texte « Solver »
  0964  db C1h,00h,04h,C3h,D8h,3Eh,45h,44h,49h,54h,00h   ; genre 1, bit 7 : ouvre l'écran 04h, paramètre 0, installation par 3ED8h, libellé « EDIT »
  096F  db 41h,80h,23h,C3h,DEh,3Eh,44h,45h,4Ch,45h,54h,00h   ; genre 1 : ouvre l'écran 23h, paramètre 128, installation par 3EDEh, libellé « DELET »
  097B  db 41h,01h,04h,C3h,D8h,3Eh,53h,4Fh,4Ch,56h,45h,00h   ; genre 1 : ouvre l'écran 04h, paramètre 1, installation par 3ED8h, libellé « SOLVE »
  0987  db 41h,00h,05h,C3h,E4h,3Eh,45h,44h,49h,54h,00h   ; genre 1 : ouvre l'écran 05h, paramètre 0, installation par 3EE4h, libellé « EDIT »
  0992  db 41h,00h,06h,C3h,EAh,3Eh,45h,44h,49h,54h,00h   ; genre 1 : ouvre l'écran 06h, paramètre 0, installation par 3EEAh, libellé « EDIT »
  099D  db 41h,00h,07h,C3h,F0h,3Eh,45h,44h,49h,54h,00h   ; genre 1 : ouvre l'écran 07h, paramètre 0, installation par 3EF0h, libellé « EDIT »
  09A8  db 41h,00h,08h,C3h,F6h,3Eh,45h,44h,49h,54h,00h   ; genre 1 : ouvre l'écran 08h, paramètre 0, installation par 3EF6h, libellé « EDIT »
  09B3  db 41h,00h,4Ch,C3h,FCh,3Eh   ; genre 1 : ouvre l'écran 4Ch, paramètre 0, installation par 3EFCh
  09B9  db 41h,00h,4Dh,C3h,02h,3Fh,44h,52h,41h,57h,00h   ; genre 1 : ouvre l'écran 4Dh, paramètre 0, installation par 3F02h, libellé « DRAW »
  09C4  db 41h,00h,49h,C3h,08h,3Fh,79h,28h,78h,29h,3Dh,00h   ; genre 1 : ouvre l'écran 49h, paramètre 0, installation par 3F08h, libellé « y(x)= »
  09D0  db 41h,01h,49h,C3h,08h,3Fh,45h,28h,74h,29h,3Dh,00h   ; genre 1 : ouvre l'écran 49h, paramètre 1, installation par 3F08h, libellé « E(t)= »
  09DC  db 41h,02h,49h,C3h,08h,3Fh,72h,28h,C1h,29h,3Dh,00h   ; genre 1 : ouvre l'écran 49h, paramètre 2, installation par 3F08h, libellé « r(θ)= »
  09E8  db 41h,03h,49h,C3h,08h,3Fh,51h,27h,28h,74h,29h,3Dh,00h   ; genre 1 : ouvre l'écran 49h, paramètre 3, installation par 3F08h, libellé « Q'(t)= »
  09F5  db 41h,00h,4Ah,C3h,0Eh,3Fh,57h,49h,4Eh,44h,00h   ; genre 1 : ouvre l'écran 4Ah, paramètre 0, installation par 3F0Eh, libellé « WIND »
  0A00  db 41h,00h,62h,C3h,14h,3Fh,46h,4Fh,52h,4Dh,54h,00h   ; genre 1 : ouvre l'écran 62h, paramètre 0, installation par 3F14h, libellé « FORMT »
  0A0C  db 41h,00h,E2h,C3h,14h,3Fh,46h,4Fh,52h,4Dh,54h,00h   ; genre 1 : ouvre l'écran E2h, paramètre 0, installation par 3F14h, libellé « FORMT »
  0A18  db 41h,00h,4Bh,C3h,1Ah,3Fh,5Ah,46h,41h,43h,54h,00h   ; genre 1 : ouvre l'écran 4Bh, paramètre 0, installation par 3F1Ah, libellé « ZFACT »
  0A24  db 41h,00h,0Eh,C3h,20h,3Fh,45h,44h,49h,54h,00h   ; genre 1 : ouvre l'écran 0Eh, paramètre 0, installation par 3F20h, libellé « EDIT »
  0A2F  db 41h,00h,25h,C3h,26h,3Fh,50h,4Ch,4Fh,54h,00h   ; genre 1 : ouvre l'écran 25h, paramètre 0, installation par 3F26h, libellé « PLOT »
  0A3A  db 01h,00h,97h,C3h,2Ch,3Fh,43h,41h,54h,41h,4Ch,4Fh,47h,00h   ; genre 1 : ouvre l'écran 97h, paramètre 0, installation par 3F2Ch, libellé « CATALOG »
  0A48  dw 0A50h           ; remplaçant pendant l'édition d'un programme ou un Input : enregistrement 0A50h
  0A4A  db C1h,00h,21h,C3h,32h,3Fh   ; genre 1, bit 7 : ouvre l'écran 21h, paramètre 0, installation par 3F32h
  0A50  db 41h,00h,A1h,C3h,32h,3Fh   ; genre 1 : ouvre l'écran A1h, paramètre 0, installation par 3F32h
  0A56  db 01h,00h,96h,C3h,DEh,3Eh,56h,41h,52h,53h,00h   ; genre 1 : ouvre l'écran 96h, paramètre 0, installation par 3EDEh, libellé « VARS »
  0A61  db 41h,00h,98h,C3h,38h,3Fh   ; genre 1 : ouvre l'écran 98h, paramètre 0, installation par 3F38h
  0A67  db 41h,00h,0Fh,C3h,3Eh,3Fh,49h,4Eh,54h,45h,52h,00h   ; genre 1 : ouvre l'écran 0Fh, paramètre 0, installation par 3F3Eh, libellé « INTER »
  0A73  db 41h,00h,10h,C3h,44h,3Fh,45h,44h,49h,54h,00h   ; genre 1 : ouvre l'écran 10h, paramètre 0, installation par 3F44h, libellé « EDIT »
  0A7E  db 41h,00h,19h,C3h,4Ah,3Fh,54h,41h,42h,4Ch,45h,00h   ; genre 1 : ouvre l'écran 19h, paramètre 0, installation par 3F4Ah, libellé « TABLE »
  0A8A  dw 0A8Eh           ; remplaçant pendant l'édition d'un programme ou un Input : enregistrement 0A8Eh
  0A8C  db 82h,7Eh   ; genre 2, bit 7 : ouvre le menu 7Eh
  0A8E  db 02h,7Fh   ; genre 2 : ouvre le menu 7Fh
  0A90  db 41h,00h,1Ah,C3h,50h,3Fh,54h,42h,4Ch,53h,54h,00h   ; genre 1 : ouvre l'écran 1Ah, paramètre 0, installation par 3F50h, libellé « TBLST »
  0A9C  db 41h,00h,1Ch,C3h,56h,3Fh,43h,41h,4Ch,43h,00h   ; genre 1 : ouvre l'écran 1Ch, paramètre 0, installation par 3F56h, libellé « CALC »
  0AA7  db 41h,01h,1Ch,C3h,5Ch,3Fh,31h,2Dh,56h,41h,52h,00h   ; genre 1 : ouvre l'écran 1Ch, paramètre 1, installation par 3F5Ch, libellé « 1-VAR »
  0AB3  db 41h,02h,1Ch,C3h,5Ch,3Fh,4Ch,49h,4Eh,52h,00h   ; genre 1 : ouvre l'écran 1Ch, paramètre 2, installation par 3F5Ch, libellé « LINR »
  0ABE  db 41h,04h,1Ch,C3h,5Ch,3Fh,4Ch,4Eh,52h,00h   ; genre 1 : ouvre l'écran 1Ch, paramètre 4, installation par 3F5Ch, libellé « LNR »
  0AC8  db 41h,03h,1Ch,C3h,5Ch,3Fh,45h,58h,50h,52h,00h   ; genre 1 : ouvre l'écran 1Ch, paramètre 3, installation par 3F5Ch, libellé « EXPR »
  0AD3  db 41h,05h,1Ch,C3h,5Ch,3Fh,50h,57h,52h,52h,00h   ; genre 1 : ouvre l'écran 1Ch, paramètre 5, installation par 3F5Ch, libellé « PWRR »
  0ADE  db 41h,06h,1Ch,C3h,5Ch,3Fh,50h,32h,52h,45h,47h,00h   ; genre 1 : ouvre l'écran 1Ch, paramètre 6, installation par 3F5Ch, libellé « P2REG »
  0AEA  db 41h,07h,1Ch,C3h,5Ch,3Fh,50h,33h,52h,45h,47h,00h   ; genre 1 : ouvre l'écran 1Ch, paramètre 7, installation par 3F5Ch, libellé « P3REG »
  0AF6  db 41h,08h,1Ch,C3h,5Ch,3Fh,50h,34h,52h,45h,47h,00h   ; genre 1 : ouvre l'écran 1Ch, paramètre 8, installation par 3F5Ch, libellé « P4REG »
  0B02  db 41h,00h,11h,C3h,62h,3Fh,46h,43h,53h,54h,00h   ; genre 1 : ouvre l'écran 11h, paramètre 0, installation par 3F62h, libellé « FCST »
  0B0D  dw 0BC4h           ; remplaçant pendant l'édition d'un programme ou un Input : enregistrement 0BC4h
  0B0F  db C1h,00h,12h,C3h,68h,3Fh,54h,4Fh,4Ch,00h   ; genre 1, bit 7 : ouvre l'écran 12h, paramètre 0, installation par 3F68h, libellé « TOL »

L00_0B19:      ; enregistrement INITC (écran 53h), exécuté aussi comme code : LD B,C, NOP, LD D,E, puis JP 3F6Eh ; entrée système 40F1h ; vient de 0D:40F1
  0B19  41             LD B,C                
  0B1A  00             NOP                   
  0B1B  53             LD D,E                
  0B1C  c36e3f         JP 3F6E               

; Enregistrements des touches, des cases de menu et des écrans : premier octet (genre dans les bits 0 à 2), suite selon le genre, libellé facultatif ; devant un enregistrement dont le bit 7 est mis, l'adresse de celui qui le remplace pendant l'édition d'un programme ou un Input
  0B1F  db 49h,4Eh,49h,54h,43h,00h   ; suite de l'enregistrement 0B19h, après l'instruction exécutée

L00_0B25:      ; enregistrement EDIT (écran 53h), exécuté aussi comme code : LD B,C, NOP, LD D,E, puis JP 3F6Eh ; entrée système 40F5h ; vient de 0D:40F5
  0B25  41             LD B,C                
  0B26  00             NOP                   
  0B27  53             LD D,E                
  0B28  c36e3f         JP 3F6E               

; Enregistrements des touches, des cases de menu et des écrans : premier octet (genre dans les bits 0 à 2), suite selon le genre, libellé facultatif ; devant un enregistrement dont le bit 7 est mis, l'adresse de celui qui le remplace pendant l'édition d'un programme ou un Input
  0B2B  db 45h,44h,49h,54h,00h   ; suite de l'enregistrement 0B25h, après l'instruction exécutée
  0B30  db 41h,00h,54h,C3h,74h,3Fh,41h,58h,45h,53h,00h   ; genre 1 : ouvre l'écran 54h, paramètre 0, installation par 3F74h, libellé « AXES »
  0B3B  db 41h,00h,1Dh,C3h,7Ah,3Fh,4Dh,45h,4Dh,00h   ; genre 1 : ouvre l'écran 1Dh, paramètre 0, installation par 3F7Ah, libellé « MEM »
  0B45  db 41h,00h,1Eh,C3h,80h,3Fh,44h,46h,4Ch,54h,53h,00h   ; genre 1 : ouvre l'écran 1Eh, paramètre 0, installation par 3F80h, libellé « DFLTS »
  0B51  db 41h,00h,1Fh,C3h,86h,3Fh,41h,4Ch,4Ch,00h   ; genre 1 : ouvre l'écran 1Fh, paramètre 0, installation par 3F86h, libellé « ALL »
  0B5B  dw 0000h           ; remplaçant pendant l'édition d'un programme ou un Input : aucun
  0B5D  db C1h,00h,1Bh,C3h,8Ch,3Fh   ; genre 1, bit 7 : ouvre l'écran 1Bh, paramètre 0, installation par 3F8Ch
  0B63  db 41h,00h,15h,C3h,92h,3Fh   ; genre 1 : ouvre l'écran 15h, paramètre 0, installation par 3F92h
  0B69  db 41h,00h,20h,C3h,98h,3Fh,52h,41h,4Dh,00h   ; genre 1 : ouvre l'écran 20h, paramètre 0, installation par 3F98h, libellé « RAM »
  0B73  db 41h,00h,27h,C3h,9Eh,3Fh,48h,45h,4Ch,50h,00h   ; genre 1 : ouvre l'écran 27h, paramètre 0, installation par 3F9Eh, libellé « HELP »
  0B7E  db 02h,0Bh   ; genre 2 : ouvre le menu 0Bh
  0B80  db 01h,00h,96h,C3h,DEh,3Eh   ; genre 1 : ouvre l'écran 96h, paramètre 0, installation par 3EDEh
  0B86  dw 0B8Ah           ; remplaçant pendant l'édition d'un programme ou un Input : enregistrement 0B8Ah
  0B88  db 82h,34h   ; genre 2, bit 7 : ouvre le menu 34h
  0B8A  db 02h,3Bh   ; genre 2 : ouvre le menu 3Bh
  0B8C  dw 0B90h           ; remplaçant pendant l'édition d'un programme ou un Input : enregistrement 0B90h
  0B8E  db 82h,28h   ; genre 2, bit 7 : ouvre le menu 28h
  0B90  db 02h,2Ah   ; genre 2 : ouvre le menu 2Ah
  0B92  dw 0B96h           ; remplaçant pendant l'édition d'un programme ou un Input : enregistrement 0B96h
  0B94  db 82h,21h   ; genre 2, bit 7 : ouvre le menu 21h
  0B96  db 02h,27h   ; genre 2 : ouvre le menu 27h
  0B98  dw 0B9Ch           ; remplaçant pendant l'édition d'un programme ou un Input : enregistrement 0B9Ch
  0B9A  db 82h,1Ch   ; genre 2, bit 7 : ouvre le menu 1Ch
  0B9C  db 02h,20h   ; genre 2 : ouvre le menu 20h
  0B9E  db 02h,16h   ; genre 2 : ouvre le menu 16h
  0BA0  dw 0BA4h           ; remplaçant pendant l'édition d'un programme ou un Input : enregistrement 0BA4h
  0BA2  db 82h,04h   ; genre 2, bit 7 : ouvre le menu 04h
  0BA4  db 02h,0Ah   ; genre 2 : ouvre le menu 0Ah
  0BA6  dw 0BAAh           ; remplaçant pendant l'édition d'un programme ou un Input : enregistrement 0BAAh
  0BA8  db 82h,18h   ; genre 2, bit 7 : ouvre le menu 18h
  0BAA  db 02h,1Bh   ; genre 2 : ouvre le menu 1Bh
  0BAC  db 02h,17h   ; genre 2 : ouvre le menu 17h
  0BAE  dw 0BB2h           ; remplaçant pendant l'édition d'un programme ou un Input : enregistrement 0BB2h
  0BB0  db 82h,12h   ; genre 2, bit 7 : ouvre le menu 12h
  0BB2  db 02h,14h   ; genre 2 : ouvre le menu 14h
  0BB4  db 42h,0Ch   ; genre 2 : ouvre le menu 0Ch
  0BB6  db 02h,15h   ; genre 2 : ouvre le menu 15h
  0BB8  db 02h,6Eh   ; genre 2 : ouvre le menu 6Eh
  0BBA  db 02h,2Eh   ; genre 2 : ouvre le menu 2Eh
  0BBC  db 42h,00h   ; genre 2 : ouvre le menu 00h
  0BBE  db 02h,7Bh   ; genre 2 : ouvre le menu 7Bh
  0BC0  dw 0000h           ; remplaçant pendant l'édition d'un programme ou un Input : aucun
  0BC2  db 82h,6Bh   ; genre 2, bit 7 : ouvre le menu 6Bh
  0BC4  db 02h,7Ch   ; genre 2 : ouvre le menu 7Ch
  0BC6  db 00h
  0BC7  db 04h,C3h,A4h,3Fh   ; genre 4 : saute en 3FA4h
  0BCB  db 04h,C3h,1Fh,07h   ; genre 4 : saute en 071Fh
  0BCF  dw 0BBAh           ; remplaçant pendant l'édition d'un programme ou un Input : enregistrement 0BBAh
  0BD1  db 84h,C3h,AAh,3Fh   ; genre 4, bit 7 : saute en 3FAAh

L00_0BD5:      ; enregistrement QUIT (genre 4), exécuté aussi comme code : INC B, puis JP 056Eh ; entrée système 40F9h ; vient de 0D:40F9
  0BD5  04             INC B                 
  0BD6  c36e05         JP 056E               

; libellé de l'article de genre 4, puis l'octet nul
  0BD9  db 51h,55h,49h,54h,00h

L00_0BDE:      ; entrée système 40FDh ; vient de 00:008F, 0D:40FD
  0BDE  0600           LD B,00               
L00_0BE0:      ; vient de 00:0BE9
  0BE0  217a09         LD HL,097A            
L00_0BE3:      ; vient de 00:0BEE
  0BE3  db03           IN A,(03)             ; lecture port 3 : interruptions, touche ON, écran
  0BE5  e608           AND 08                
  0BE7  b8             CP B                  
  0BE8  47             LD B,A                
  0BE9  20f5           JR NZ,0BE0            
  0BEB  2b             DEC HL                
  0BEC  7d             LD A,L                
  0BED  b4             OR H                  
  0BEE  20f3           JR NZ,0BE3            
  0BF0  b8             CP B                  
  0BF1  2814           JR Z,0C07             
  0BF3  db06           IN A,(06)             ; lecture port 6 : page en 8000h
  0BF5  b7             OR A                  
  0BF6  ca6c0e         JP Z,0E6C             
  0BF9  fdcb095e       BIT 3,(IY+9)          ; onRunning (onflags)
  0BFD  c0             RET NZ                
  0BFE  e1             POP HL                
  0BFF  97             SUB A                 
  0C00  d303           OUT (03),A            ; écriture port 3 : interruptions, touche ON, écran
  0C02  3e01           LD A,01               
  0C04  c38800         JP 0088               

L00_0C07:      ; vient de 00:0BF1
  0C07  db06           IN A,(06)             ; lecture port 6 : page en 8000h
  0C09  b7             OR A                  
  0C0A  cafd0c         JP Z,0CFD             
  0C0D  fdcb125e       BIT 3,(IY+18)         ; shift2nd (indicflags/shiftflags)
  0C11  285f           JR Z,0C72             
  0C13  3e02           LD A,02               
  0C15  d303           OUT (03),A            ; écriture port 3 : interruptions, touche ON, écran
  0C17  fdcb0f7e       BIT 7,(IY+15)         
  0C1B  2806           JR Z,0C23             
  0C1D  fdcb0856       BIT 2,(IY+8)          
  0C21  2832           JR Z,0C55             
L00_0C23:      ; vient de 00:0C1B
  0C23  cddc3d         CALL 3DDC             
  0C26  cde23d         CALL 3DE2             
  0C29  fdcb01e6       SET 4,(IY+1)          
  0C2D  cd3a0e         CALL 0E3A             
  0C30  fdcb01a6       RES 4,(IY+1)          
L00_0C34:      ; entrée système 4101h ; vient de 00:0191, 0D:4101
  0C34  fdcb237e       BIT 7,(IY+35)         
  0C38  c4e83d         CALL NZ,3DE8          
  0C3B  b7             OR A                  
  0C3C  f5             PUSH AF               
  0C3D  21eec3         LD HL,C3EE            
  0C40  cb56           BIT 2,(HL)            
  0C42  cb96           RES 2,(HL)            
  0C44  c4ee3d         CALL NZ,3DEE          ; _clrScrn
L00_0C47:      ; vient de 00:0C70
  0C47  f1             POP AF                
  0C48  3805           JR C,0C4F             
  0C4A  cd170e         CALL 0E17             
  0C4D  1803           JR 0C52               

L00_0C4F:      ; vient de 00:0C48
  0C4F  215aa5         LD HL,A55A            
L00_0C52:      ; vient de 00:0C4D
  0C52  22d8c1         LD (C1D8),HL          
L00_0C55:      ; vient de 00:0C21
  0C55  3e01           LD A,01               
  0C57  d303           OUT (03),A            ; écriture port 3 : interruptions, touche ON, écran
  0C59  fdcb129e       RES 3,(IY+18)         ; shift2nd (indicflags/shiftflags)
  0C5D  fdcb099e       RES 3,(IY+9)          ; onRunning (onflags)
  0C61  08             EX AF,AF'             
  0C62  d9             EXX                   
  0C63  fb             EI                    
L00_0C64:      ; vient de 00:0C65
  0C64  76             HALT                  
  0C65  18fd           JR 0C64               

L00_0C67:      ; entrée système 4105h ; vient de 00:0080, 0D:4105
  0C67  ed730cc0       LD (C00C),SP          
  0C6B  af             XOR A                 
  0C6C  d306           OUT (06),A            ; écriture port 6 : page en 8000h
  0C6E  37             SCF                   
  0C6F  f5             PUSH AF               
  0C70  18d5           JR 0C47               

L00_0C72:      ; vient de 00:0C11
  0C72  cd9b01         CALL 019B             
  0C75  fdcb095e       BIT 3,(IY+9)          ; onRunning (onflags)
  0C79  205c           JR NZ,0CD7            
L00_0C7B:      ; vient de 00:0D30
  0C7B  fdcb09de       SET 3,(IY+9)          ; onRunning (onflags)
  0C7F  3e03           LD A,03               
  0C81  320bc0         LD (C00B),A           
  0C84  21edc3         LD HL,C3ED            
  0C87  cb66           BIT 4,(HL)            
  0C89  202b           JR NZ,0CB6            
  0C8B  fdcb0f7e       BIT 7,(IY+15)         
  0C8F  2805           JR Z,0C96             
  0C91  cb56           BIT 2,(HL)            
  0C93  ca330d         JP Z,0D33             
L00_0C96:      ; vient de 00:0C8F
  0C96  ed7bd6c1       LD SP,(C1D6)          
  0C9A  cda005         CALL 05A0             
  0C9D  fdcb0c76       BIT 6,(IY+12)         ; curflags
  0CA1  c4f43d         CALL NZ,3DF4          
  0CA4  cddc0c         CALL 0CDC             
  0CA7  fdcb235e       BIT 3,(IY+35)         
  0CAB  c4fa3d         CALL NZ,3DFA          
  0CAE  3e0b           LD A,0B               
  0CB0  d303           OUT (03),A            ; écriture port 3 : interruptions, touche ON, écran
  0CB2  fb             EI                    
  0CB3  c38502         JP 0285               

L00_0CB6:      ; vient de 00:0C89
  0CB6  fdcb235e       BIT 3,(IY+35)         
  0CBA  c4fa3d         CALL NZ,3DFA          
  0CBD  21edc3         LD HL,C3ED            
  0CC0  cba6           RES 4,(HL)            
  0CC2  3e08           LD A,08               
  0CC4  d303           OUT (03),A            ; écriture port 3 : interruptions, touche ON, écran
  0CC6  d1             POP DE                
  0CC7  d1             POP DE                
  0CC8  d1             POP DE                
  0CC9  cbde           SET 3,(HL)            
L00_0CCB:
  0CCB  cddc0c         CALL 0CDC             
  0CCE  3e0b           LD A,0B               
  0CD0  d303           OUT (03),A            ; écriture port 3 : interruptions, touche ON, écran
  0CD2  08             EX AF,AF'             
  0CD3  d9             EXX                   
  0CD4  fb             EI                    
  0CD5  ed4d           RETI                  

L00_0CD7:      ; vient de 00:0C79
  0CD7  fdcb09e6       SET 4,(IY+9)          ; onInterrupt (onflags)
  0CDB  c9             RET                   

L00_0CDC:      ; vient de 00:0CA4, 00:0CCB
  0CDC  3ef8           LD A,F8               
  0CDE  d301           OUT (01),A            ; écriture port 1 : clavier
  0CE0  0664           LD B,64               
L00_0CE2:      ; vient de 00:0CE2
  0CE2  10fe           DJNZ 0CE2             
  0CE4  db01           IN A,(01)             ; lecture port 1 : clavier
  0CE6  cb47           BIT 0,A               
  0CE8  f5             PUSH AF               
  0CE9  3eff           LD A,FF               
  0CEB  d301           OUT (01),A            ; écriture port 1 : clavier
  0CED  f1             POP AF                
  0CEE  c0             RET NZ                
  0CEF  e1             POP HL                
  0CF0  cd003e         CALL 3E00             
  0CF3  cd3a0e         CALL 0E3A             
  0CF6  ed7bd6c1       LD SP,(C1D6)          
  0CFA  c3063e         JP 3E06               

L00_0CFD:      ; vient de 00:0C0A
  0CFD  3e56           LD A,56               
  0CFF  d304           OUT (04),A            ; écriture port 4 : alimentation et horloge
  0D01  3e41           LD A,41               
  0D03  d306           OUT (06),A            ; écriture port 6 : page en 8000h
  0D05  97             SUB A                 
  0D06  d303           OUT (03),A            ; écriture port 3 : interruptions, touche ON, écran
  0D08  fd21e5c3       LD IY,C3E5            
  0D0C  2ad8c1         LD HL,(C1D8)          
  0D0F  115aa5         LD DE,A55A            
  0D12  cd0701         CALL 0107             
  0D15  ca740d         JP Z,0D74             
  0D18  3e0a           LD A,0A               
  0D1A  3208c0         LD (C008),A           
  0D1D  cd170e         CALL 0E17             
  0D20  ed5bd8c1       LD DE,(C1D8)          
  0D24  cd0701         CALL 0107             
  0D27  200a           JR NZ,0D33            
  0D29  cd3a0e         CALL 0E3A             
  0D2C  fdcb08a6       RES 4,(IY+8)          
  0D30  c37b0c         JP 0C7B               

L00_0D33:      ; entrée système 4109h ; 8 références
  0D33  f3             DI                    
  0D34  3100fc         LD SP,FC00            
  0D37  2100c0         LD HL,C000            
  0D3A  1101c0         LD DE,C001            
  0D3D  01ff3f         LD BC,3FFF            
  0D40  3600           LD (HL),00            
  0D42  edb0           LDIR                  
  0D44  cd0c3e         CALL 3E0C             
  0D47  21bc07         LD HL,07BC            
  0D4A  cd410f         CALL 0F41             
  0D4D  ed73d6c1       LD (C1D6),SP          
L00_0D51:      ; entrée système 410Dh ; vient de 00:0D55, 09:53A9, 0D:410D
  0D51  db03           IN A,(03)             ; lecture port 3 : interruptions, touche ON, écran
  0D53  e608           AND 08                
  0D55  28fa           JR Z,0D51             
  0D57  fdcb09a6       RES 4,(IY+9)          ; onInterrupt (onflags)
  0D5B  3e0b           LD A,0B               
  0D5D  d303           OUT (03),A            ; écriture port 3 : interruptions, touche ON, écran
  0D5F  fb             EI                    
  0D60  cd4502         CALL 0245             
L00_0D63:      ; entrée système 4111h ; vient de 04:7F16, 0D:4111
  0D63  fdcb09d6       SET 2,(IY+9)          ; onflags
  0D67  cd4e3e         CALL 3E4E             ; _getkey
  0D6A  cdee3d         CALL 3DEE             ; _clrScrn
  0D6D  fdcb0996       RES 2,(IY+9)          ; onflags
  0D71  c3d802         JP 02D8               

L00_0D74:      ; vient de 00:0D15
  0D74  3a08c0         LD A,(C008)           
  0D77  d302           OUT (02),A            ; écriture port 2 : contraste
  0D79  210000         LD HL,0000            
  0D7C  22d8c1         LD (C1D8),HL          
  0D7F  ed7b0cc0       LD SP,(C00C)          
  0D83  fd21e5c3       LD IY,C3E5            
  0D87  cd963e         CALL 3E96             
  0D8A  cd3a0e         CALL 0E3A             
  0D8D  fdcb08a6       RES 4,(IY+8)          
  0D91  fdcb0c76       BIT 6,(IY+12)         ; curflags
  0D95  c4f43d         CALL NZ,3DF4          
  0D98  3e0b           LD A,0B               
  0D9A  d303           OUT (03),A            ; écriture port 3 : interruptions, touche ON, écran
  0D9C  fdcb09de       SET 3,(IY+9)          ; onRunning (onflags)
  0DA0  ed7bd6c1       LD SP,(C1D6)          
  0DA4  fb             EI                    
  0DA5  3e08           LD A,08               
  0DA7  c3d802         JP 02D8               

L00_0DAA:      ; entrée système 4115h ; vient de 04:7EA8, 07:46FD, 0D:4115
  0DAA  cd123e         CALL 3E12             
  0DAD  21ffbf         LD HL,BFFF            
  0DB0  3c             INC A                 
  0DB1  3297d2         LD (D297),A           
  0DB4  2298d2         LD (D298),HL          
  0DB7  329ad2         LD (D29A),A           
  0DBA  229bd2         LD (D29B),HL          
  0DBD  218bcf         LD HL,CF8B            
  0DC0  cbc6           SET 0,(HL)            
  0DC2  212cce         LD HL,CE2C            
  0DC5  222ace         LD (CE2A),HL          
  0DC8  af             XOR A                 
  0DC9  32acce         LD (CEAC),A           
  0DCC  cd183e         CALL 3E18             
  0DCF  cd2112         CALL 1221             ; _OP1SET0
  0DD2  cd1e3e         CALL 3E1E             
  0DD5  cd963e         CALL 3E96             
  0DD8  f3             DI                    
  0DD9  af             XOR A                 
  0DDA  fd7723         LD (IY+35),A          
  0DDD  fd7724         LD (IY+36),A          
  0DE0  21edd2         LD HL,D2ED            
  0DE3  77             LD (HL),A             
  0DE4  11eed2         LD DE,D2EE            
  0DE7  013303         LD BC,0333            
  0DEA  edb0           LDIR                  
  0DEC  3e5a           LD A,5A               
  0DEE  32fdd2         LD (D2FD),A           
  0DF1  32c6d3         LD (D3C6),A           
  0DF4  328fd4         LD (D48F),A           
  0DF7  3258d5         LD (D558),A           
  0DFA  2170fa         LD HL,FA70            
  0DFD  22ebd2         LD (D2EB),HL          
L00_0E00:      ; vide la zone et les emplacements des applications installées (D621h = haut de la zone) ; entrée système 4119h ; vient de 09:5845, 0D:4119
  0E00  2aebd2         LD HL,(D2EB)          
  0E03  2221d6         LD (D621),HL          
  0E06  21d8d6         LD HL,D6D8            
  0E09  3600           LD (HL),00            
  0E0B  11d9d6         LD DE,D6D9            
L00_0E0E:
  0E0E  016f00         LD BC,006F            
  0E11  edb0           LDIR                  
  0E13  cd243e         CALL 3E24             
  0E16  c9             RET                   

L00_0E17:      ; vient de 00:0C4A, 00:0D1D
  0E17  3e42           LD A,42               
  0E19  d306           OUT (06),A            ; écriture port 6 : page en 8000h
  0E1B  dde5           PUSH IX               
  0E1D  dd210080       LD IX,8000            
  0E21  01ff3f         LD BC,3FFF            
  0E24  210800         LD HL,0008            
  0E27  54             LD D,H                
L00_0E28:      ; vient de 00:0E31
  0E28  dd5e00         LD E,(IX+0)           
  0E2B  dd23           INC IX                
  0E2D  19             ADD HL,DE             
  0E2E  0b             DEC BC                
  0E2F  79             LD A,C                
  0E30  b0             OR B                  
  0E31  20f5           JR NZ,0E28            
  0E33  5a             LD E,D                
  0E34  eb             EX DE,HL              
  0E35  ed52           SBC HL,DE             
  0E37  dde1           POP IX                
  0E39  c9             RET                   

L00_0E3A:      ; vient de 00:0C2D, 00:0CF3, 00:0D29, 00:0D8A
  0E3A  cd5902         CALL 0259             
  0E3D  cd2a3e         CALL 3E2A             
  0E40  fdcb0cb6       RES 6,(IY+12)         ; curflags
  0E44  214c09         LD HL,094C            
  0E47  c3cf05         JP 05CF               

L00_0E4A:      ; entrée système 4129h ; vient de 00:0004, 0D:4129
  0E4A  0600           LD B,00               
  0E4C  319ffe         LD SP,FE9F            
L00_0E4F:      ; vient de 00:0E4F, 00:0E59
  0E4F  10fe           DJNZ 0E4F             
  0E51  dd210100       LD IX,0001            
  0E55  dd39           ADD IX,SP             
  0E57  ddf9           LD SP,IX              
  0E59  30f4           JR NC,0E4F            
  0E5B  31cefb         LD SP,FBCE            
  0E5E  3e57           LD A,57               
  0E60  d304           OUT (04),A            ; écriture port 4 : alimentation et horloge
  0E62  3e7c           LD A,7C               
  0E64  d300           OUT (00),A            ; écriture port 0 : adresse de la mémoire d'écran
  0E66  ed56           IM 1                  
  0E68  3e0a           LD A,0A               
  0E6A  d302           OUT (02),A            ; écriture port 2 : contraste
L00_0E6C:      ; vient de 00:0BF6
  0E6C  3ec0           LD A,C0               
  0E6E  d307           OUT (07),A            ; écriture port 7 : port link
  0E70  97             SUB A                 
  0E71  d303           OUT (03),A            ; écriture port 3 : interruptions, touche ON, écran
  0E73  3e01           LD A,01               
  0E75  d303           OUT (03),A            ; écriture port 3 : interruptions, touche ON, écran
  0E77  fb             EI                    
  0E78  76             HALT                  
L00_0E79:      ; vient de 00:0E81
  0E79  7e             LD A,(HL)             
  0E7A  b7             OR A                  
  0E7B  2806           JR Z,0E83             
  0E7D  cdb63f         CALL 3FB6             ; _putc
  0E80  23             INC HL                
  0E81  18f6           JR 0E79               

L00_0E83:      ; vient de 00:0E7B
  0E83  c9             RET                   

L00_0E84:      ; lève l'erreur 35 « AXES » ; entrée système 412Dh ; vient de 0A:6228, 0A:6237, 0D:412D
  0E84  3e23           LD A,23               
  0E86  181a           JR 0EA2               

L00_0E88:      ; lève l'erreur 36 « FLD-ORDER » ; entrée système 4130h ; vient de 03:7ADA, 0D:4130
  0E88  3ea4           LD A,A4               
  0E8A  1816           JR 0EA2               

L00_0E8C:      ; lève l'erreur 34 « STAT PLOT » ; entrée système 4133h ; vient de 08:5D78, 08:5D7F, 08:6166, 0D:4133
  0E8C  3e22           LD A,22               
  0E8E  1812           JR 0EA2               

L00_0E90:      ; lève l'erreur 1 « OVERFLOW » ; entrée système 4136h ; 16 références
  0E90  3e81           LD A,81               
  0E92  187f           JR 0F13               

L00_0E94:      ; lève l'erreur 2 « DIV BY ZERO » ; entrée système 4139h ; vient de 0A:42AA, 0D:4139
  0E94  3e82           LD A,82               
  0E96  187b           JR 0F13               

L00_0E98:      ; lève l'erreur 3 « SINGULAR MAT » ; entrée système 413Ch ; vient de 02:782A, 08:6AAD, 08:6AB9, 08:711E, 0D:413C
  0E98  3e83           LD A,83               
  0E9A  1877           JR 0F13               

L00_0E9C:      ; lève l'erreur 4 « DOMAIN » ; entrée système 413Fh ; 73 références
  0E9C  3e84           LD A,84               
  0E9E  1873           JR 0F13               

L00_0EA0:      ; lève l'erreur 5 « INCREMENT » ; entrée système 4142h ; vient de 02:7EF2, 02:7FD9, 03:56D3, 0D:4142
  0EA0  3e85           LD A,85               
L00_0EA2:      ; vient de 00:0E86, 00:0E8A, 00:0E8E
  0EA2  186f           JR 0F13               

L00_0EA4:      ; lève l'erreur 7 « SYNTAX » ; entrée système 4145h ; 82 références
  0EA4  3e87           LD A,87               
  0EA6  186b           JR 0F13               

L00_0EA8:      ; lève l'erreur 8 « NUMBER BASE » ; entrée système 4148h ; vient de 03:5C6B, 03:5C73, 03:75D2, 0A:6E6D, 0D:4148
  0EA8  3e88           LD A,88               
  0EAA  1867           JR 0F13               

L00_0EAC:      ; lève l'erreur 9 « MODE » ; entrée système 414Bh ; vient de 03:5E0B, 03:5F3A, 04:4591, 0D:414B
  0EAC  3e89           LD A,89               
  0EAE  1863           JR 0F13               

L00_0EB0:      ; lève l'erreur 10 « DATA TYPE » ; entrée système 414Eh, 60F7h ; 104 références
  0EB0  3e8a           LD A,8A               
  0EB2  185f           JR 0F13               

L00_0EB4:      ; lève l'erreur 11 « ARGUMENT » ; entrée système 4151h ; 37 références
  0EB4  3e8b           LD A,8B               
  0EB6  185b           JR 0F13               

L00_0EB8:      ; lève l'erreur 12 « DIM MISMATCH » ; entrée système 4154h ; 22 références
  0EB8  3e8c           LD A,8C               
  0EBA  1857           JR 0F13               

L00_0EBC:      ; lève l'erreur 13 « DIMENSION » ; entrée système 4157h ; 54 références
  0EBC  3e8d           LD A,8D               
  0EBE  1853           JR 0F13               

L00_0EC0:      ; lève l'erreur 14 « UNDEFINED » ; entrée système 415Ah ; 38 références
  0EC0  3e8e           LD A,8E               
  0EC2  184f           JR 0F13               

L00_0EC4:      ; lève l'erreur 15 « MEMORY » ; entrée système 415Dh, 4160h ; 36 références
  0EC4  3e8f           LD A,8F               
  0EC6  184b           JR 0F13               

L00_0EC8:      ; entrée système 4163h ; 6 références
  0EC8  fdcb1356       BIT 2,(IY+19)         
  0ECC  c8             RET Z                 
L00_0ECD:      ; lève l'erreur 15 « MEMORY » ; reprise après une erreur, filets posés en 06:4BE1, 06:75DE, 0C:65D5, 0C:57B9, 0C:5B31, 06:5892 ; entrée système 4166h ; 20 références
  0ECD  3e0f           LD A,0F               
  0ECF  1842           JR 0F13               

L00_0ED1:      ; lève l'erreur 16 « RESERVED » ; entrée système 4169h ; 6 références
  0ED1  3e90           LD A,90               
  0ED3  183e           JR 0F13               

L00_0ED5:      ; lève l'erreur 17 « INVALID » ; entrée système 416Ch ; 38 références
  0ED5  3e91           LD A,91               
  0ED7  183a           JR 0F13               

L00_0ED9:      ; lève l'erreur 18 « ILLEGAL NEST » ; entrée système 416Fh ; 12 références
  0ED9  3e92           LD A,92               
  0EDB  1836           JR 0F13               

L00_0EDD:      ; lève l'erreur 19 « BOUND » ; entrée système 4172h ; 7 références
  0EDD  3e93           LD A,93               
  0EDF  1832           JR 0F13               

L00_0EE1:      ; lève l'erreur 20 « GRAPH WINDOW » ; entrée système 4175h ; 8 références
  0EE1  3e14           LD A,14               
  0EE3  182e           JR 0F13               

L00_0EE5:      ; lève l'erreur 21 « ZOOM » ; entrée système 4178h ; 6 références
  0EE5  3e15           LD A,15               
  0EE7  182a           JR 0F13               

L00_0EE9:      ; lève l'erreur 6 « BREAK » ; entrée système 417Bh ; vient de 00:1724, 03:4F70, 03:538F, 04:7B89, 0D:417B
  0EE9  3e86           LD A,86               
  0EEB  1826           JR 0F13               

L00_0EED:      ; lève l'erreur 23 « STAT » ; entrée système 417Eh ; 13 références
  0EED  3e97           LD A,97               
  0EEF  1822           JR 0F13               

L00_0EF1:      ; lève l'erreur 24 « CONVERSION » ; entrée système 4181h ; vient de 0C:400A, 0D:4181
  0EF1  3e98           LD A,98               
  0EF3  181e           JR 0F13               

L00_0EF5:      ; lève l'erreur 25 « SOLVER » ; entrée système 4184h ; vient de 04:4C3F, 0D:4184
  0EF5  3e99           LD A,99               
  0EF7  181a           JR 0F13               

L00_0EF9:      ; lève l'erreur 27 « NO SIGN CHNG » ; entrée système 5732h ; vient de 0D:5732
  0EF9  3e9b           LD A,9B               
  0EFB  1816           JR 0F13               

L00_0EFD:      ; lève l'erreur 28 « ITERATIONS » ; entrée système 4187h ; vient de 05:534D, 05:615D, 0D:4187
  0EFD  3e9c           LD A,9C               
  0EFF  1812           JR 0F13               

L00_0F01:      ; lève l'erreur 29 « BAD GUESS » ; entrée système 418Ah ; vient de 0C:5AA3, 0C:5AAE, 0D:418A
  0F01  3e9d           LD A,9D               
  0F03  180e           JR 0F13               

L00_0F05:      ; lève l'erreur 30 « DIF EQ SETUP » ; entrée système 418Dh ; 13 références
  0F05  3e9e           LD A,9E               
  0F07  180a           JR 0F13               

L00_0F09:      ; lève l'erreur 32 « POLY » ; entrée système 4190h ; vient de 06:50F3, 0D:4190
  0F09  3ea0           LD A,A0               
  0F0B  1806           JR 0F13               

L00_0F0D:      ; lève l'erreur 33 « TOL NOT MET » ; entrée système 4193h ; vient de 05:6C9E, 0D:4193
  0F0D  3ea1           LD A,A1               
  0F0F  1802           JR 0F13               

L00_0F11:      ; lève l'erreur 37 « LINK » ; entrée système 4196h ; vient de 09:4278, 09:43EF, 0D:4196
  0F11  3e25           LD A,25               
L00_0F13:      ; lève l'erreur A ; entrée système 4199h ; 50 références
  0F13  3281c3         LD (C381),A           
L00_0F16:      ; lève de nouveau l'erreur notée en C381h ; entrée système 419Ch, 57D2h, 5D70h ; 44 références
  0F16  3ec0           LD A,C0               
  0F18  d307           OUT (07),A            ; écriture port 7 : port link
  0F1A  fdcb1296       RES 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
  0F1E  fdcb11b6       RES 6,(IY+17)         
  0F22  ed7b82c3       LD SP,(C382)          
  0F26  2a8fd2         LD HL,(D28F)          
  0F29  d1             POP DE                
  0F2A  19             ADD HL,DE             
  0F2B  2291d2         LD (D291),HL          
  0F2E  d1             POP DE                
  0F2F  2a8bd2         LD HL,(D28B)          
  0F32  19             ADD HL,DE             
  0F33  228dd2         LD (D28D),HL          
  0F36  e1             POP HL                
  0F37  2282c3         LD (C382),HL          
  0F3A  f1             POP AF                
  0F3B  d305           OUT (05),A            ; écriture port 5 : page en 4000h
  0F3D  3a81c3         LD A,(C381)           
L00_0F40:      ; routine de contexte, rangée comme cinquième routine en 04:4D88
  0F40  c9             RET                   

L00_0F41:      ; pose un filet d'erreur, reprise en HL ; entrée système 41A1h ; 192 références
  0F41  d1             POP DE                
  0F42  e5             PUSH HL               
  0F43  47             LD B,A                
  0F44  db05           IN A,(05)             ; lecture port 5 : page en 4000h
  0F46  f5             PUSH AF               
  0F47  78             LD A,B                
  0F48  2a82c3         LD HL,(C382)          
  0F4B  e5             PUSH HL               
  0F4C  ed4b8bd2       LD BC,(D28B)          
  0F50  2a8dd2         LD HL,(D28D)          
  0F53  b7             OR A                  
  0F54  ed42           SBC HL,BC             
  0F56  e5             PUSH HL               
  0F57  ed4b8fd2       LD BC,(D28F)          
  0F5B  2a91d2         LD HL,(D291)          
  0F5E  ed42           SBC HL,BC             
  0F60  e5             PUSH HL               
  0F61  ed7382c3       LD (C382),SP          
  0F65  eb             EX DE,HL              
  0F66  e9             JP (HL)               

L00_0F67:      ; retire le dernier filet d'erreur ; entrée système 41A4h, 57CBh, 6124h ; 161 références
  0F67  ed4390c3       LD (C390),BC          
  0F6B  c1             POP BC                
  0F6C  ed7b82c3       LD SP,(C382)          
  0F70  f1             POP AF                
  0F71  f1             POP AF                
  0F72  e3             EX (SP),HL            
  0F73  2282c3         LD (C382),HL          
  0F76  e1             POP HL                
  0F77  f1             POP AF                
  0F78  f1             POP AF                
  0F79  c5             PUSH BC               
  0F7A  ed4b90c3       LD BC,(C390)          
  0F7E  c9             RET                   

  0F7F  db 01h,00h,FCh,10h,00h,00h,00h,00h,00h,00h,01h,00h,FCh,00h,00h,00h
  0F8F  db 00h,00h,00h,00h,01h,00h,FCh

  0F96  ds 9, 00h            ; remplissage

  0F9F  db FCh

  0FA0  ds 9, 00h            ; remplissage

  0FA9  db FCh,10h,00h,00h,00h,00h,00h,00h

L00_0FB1:      ; copie 10 octets de 0F9Dh à l'adresse donnée par DE ; entrée système 41B7h ; vient de 04:6AC9, 04:6B27, 08:5904, 0B:6323, 0D:41B7
  0FB1  219d0f         LD HL,0F9D            
  0FB4  c32611         JP 1126               ; _MOV10B

L00_0FB7:      ; copie 10 octets de 0FA7h à l'adresse donnée par DE ; entrée système 41BBh ; vient de 0D:41BB
  0FB7  21a70f         LD HL,0FA7            
  0FBA  c32611         JP 1126               ; _MOV10B

L00_0FBD:      ; multiplie HL par 10 ; retenue si le résultat dépasse 16 bits ; HL = HL × 10 ; entrée système 41BFh ; 32 références
  0FBD  44             LD B,H                
  0FBE  4d             LD C,L                
  0FBF  29             ADD HL,HL             
  0FC0  d8             RET C                 
  0FC1  29             ADD HL,HL             
  0FC2  d8             RET C                 
  0FC3  29             ADD HL,HL             
  0FC4  d8             RET C                 
  0FC5  09             ADD HL,BC             
  0FC6  d8             RET C                 
  0FC7  09             ADD HL,BC             
  0FC8  c9             RET                   

L00_0FC9:      ; entrée système 41C3h ; 20 références
  0FC9  3a89c0         LD A,(C089)           ; _OP1
L00_0FCC:      ; entrée système 41C7h ; vient de 0B:5053, 0B:7A7F, 0D:41C7
  0FCC  e61f           AND 1F                
  0FCE  fe01           CP 01                 
  0FD0  c9             RET                   

L00_0FD1:      ; rend le type de la variable nommée dans OP1 : (C089h) masqué par 1Fh ; entrée système 41CBh ; 111 références
  0FD1  3a89c0         LD A,(C089)           ; _OP1
  0FD4  e61f           AND 1F                
  0FD6  c9             RET                   

L00_0FD7:      ; entrée système 41CFh ; vient de 02:5D0C, 02:7A0D, 0D:41CF
  0FD7  cd4914         CALL 1449             
  0FDA  1600           LD D,00               
  0FDC  cd763d         CALL 3D76             
  0FDF  c9             RET                   

L00_0FE0:      ; entrée système 41D3h ; vient de 02:5CD0, 02:7A03, 0D:41D3
  0FE0  cd1e11         CALL 111E             ; _OP2TOOP1
L00_0FE3:      ; entrée système 41D7h, 41DBh ; 11 références
  0FE3  2189c0         LD HL,C089            ; adresse de _OP1
L00_0FE6:      ; entrée système 41DFh ; vient de 0D:41DF
  0FE6  7e             LD A,(HL)             
  0FE7  e6e0           AND E0                
  0FE9  77             LD (HL),A             
  0FEA  c9             RET                   

L00_0FEB:      ; entrée système 41E3h ; 17 références
  0FEB  cd2112         CALL 1221             ; _OP1SET0
L00_0FEE:      ; entrée système 41E7h ; 12 références
  0FEE  cd1c12         CALL 121C             ; _OP2SET0
L00_0FF1:      ; entrée système 41EBh ; 21 références
  0FF1  3a89c0         LD A,(C089)           ; _OP1
  0FF4  e6e0           AND E0                
  0FF6  f601           OR 01                 
  0FF8  3289c0         LD (C089),A           ; _OP1
  0FFB  3a94c0         LD A,(C094)           ; _OP2
  0FFE  e6e0           AND E0                
L00_1000:
  1000  f601           OR 01                 
  1002  3294c0         LD (C094),A           ; _OP2
  1005  c9             RET                   

L00_1006:      ; entrée système 41EFh ; vient de 05:503A, 05:505A, 0D:41EF
  1006  cddf10         CALL 10DF             ; _OP4TOOP1
  1009  cda210         CALL 10A2             ; _OP3TOOP2
  100C  180b           JR 1019               

L00_100E:      ; entrée système 41F3h ; 8 références
  100E  cd9411         CALL 1194             ; _MOV10TOOP2
  1011  1806           JR 1019               

L00_1013:      ; entrée système 41F7h ; 30 références
  1013  cdea15         CALL 15EA             
  1016  cde515         CALL 15E5             
L00_1019:      ; entrée système 41FBh ; 147 références
  1019  3a8cc0         LD A,(C08C)           ; _OP1M
  101C  b7             OR A                  
  101D  cc2c12         CALL Z,122C           ; _ZEROOP1
  1020  3a97c0         LD A,(C097)           ; _OP2M
  1023  b7             OR A                  
  1024  cc3112         CALL Z,1231           ; _ZEROOP2
  1027  3a89c0         LD A,(C089)           ; _OP1
  102A  b7             OR A                  
  102B  3a94c0         LD A,(C094)           ; _OP2
  102E  fa4b10         JP M,104B             
  1031  e680           AND 80                
  1033  202d           JR NZ,1062            
  1035  cd0017         CALL 1700             
  1038  2197c0         LD HL,C097            ; adresse de _OP2M
  103B  118cc0         LD DE,C08C            ; adresse de _OP1M
L00_103E:      ; vient de 00:105E
  103E  2022           JR NZ,1062            
  1040  0607           LD B,07               
L00_1042:      ; vient de 00:1047
  1042  1a             LD A,(DE)             
  1043  be             CP (HL)               
  1044  c0             RET NZ                
  1045  23             INC HL                
  1046  13             INC DE                
  1047  10f9           DJNZ 1042             
  1049  1817           JR 1062               

L00_104B:      ; vient de 00:102E
  104B  e680           AND 80                
  104D  2811           JR Z,1060             
  104F  2a95c0         LD HL,(C095)          ; _OP2EXPM
  1052  ed5b8ac0       LD DE,(C08A)          ; _OP1EXPM
  1056  ed52           SBC HL,DE             
  1058  218cc0         LD HL,C08C            ; adresse de _OP1M
  105B  1197c0         LD DE,C097            ; adresse de _OP2M
  105E  18de           JR 103E               

L00_1060:      ; entrée système 41FFh ; vient de 00:104D, 0D:41FF
  1060  d601           SUB 01                
L00_1062:      ; vient de 00:1033, 00:103E, 00:1049
  1062  f5             PUSH AF               
  1063  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  1066  7c             LD A,H                
  1067  b7             OR A                  
  1068  cc2112         CALL Z,1221           ; _OP1SET0
  106B  2a95c0         LD HL,(C095)          ; _OP2EXPM
  106E  7c             LD A,H                
  106F  b7             OR A                  
  1070  cc1c12         CALL Z,121C           ; _OP2SET0
  1073  f1             POP AF                
  1074  c9             RET                   

_OP3TOOP4:      ; entrée système 4203h ; 7 références
  1075  219fc0         LD HL,C09F            ; adresse de _OP3
  1078  11aac0         LD DE,C0AA            ; adresse de _OP4
  107B  c32411         JP 1124               

_OP1TOOP4:      ; entrée système 4207h ; 136 références
  107E  2189c0         LD HL,C089            ; adresse de _OP1
  1081  11aac0         LD DE,C0AA            ; adresse de _OP4
  1084  c32411         JP 1124               

_OP2TOOP4:      ; entrée système 420Bh ; 31 références
  1087  2194c0         LD HL,C094            ; adresse de _OP2
L00_108A:      ; copie dans OP4 les 11 octets désignés par HL ; entrée système 420Fh ; vient de 0D:420F
  108A  11aac0         LD DE,C0AA            ; adresse de _OP4
  108D  c32411         JP 1124               

_OP4TOOP2:      ; entrée système 4213h ; 92 références
  1090  21aac0         LD HL,C0AA            ; adresse de _OP4
  1093  1194c0         LD DE,C094            ; adresse de _OP2
  1096  c32411         JP 1124               

_OP4TOOP3:      ; entrée système 4217h ; vient de 0D:4217
  1099  21aac0         LD HL,C0AA            ; adresse de _OP4
  109C  119fc0         LD DE,C09F            ; adresse de _OP3
  109F  c32411         JP 1124               

_OP3TOOP2:      ; entrée système 421Bh ; 24 références
  10A2  219fc0         LD HL,C09F            ; adresse de _OP3
  10A5  1194c0         LD DE,C094            ; adresse de _OP2
  10A8  187a           JR 1124               

_OP1TOOP3:      ; entrée système 421Fh ; 74 références
  10AA  119fc0         LD DE,C09F            ; adresse de _OP3
L00_10AD:      ; copie 11 octets de OP1 à l'adresse donnée par DE ; entrée système 4223h ; vient de 0D:4223
  10AD  2189c0         LD HL,C089            ; adresse de _OP1
  10B0  1872           JR 1124               

_OP5TOOP2:      ; entrée système 4227h ; 64 références
  10B2  21b5c0         LD HL,C0B5            ; adresse de _OP5
  10B5  1194c0         LD DE,C094            ; adresse de _OP2
  10B8  186a           JR 1124               

_OP5TOOP6:      ; entrée système 422Bh ; vient de 00:21A1, 0D:422B
  10BA  21b5c0         LD HL,C0B5            ; adresse de _OP5
  10BD  11c0c0         LD DE,C0C0            ; adresse de _OP6
  10C0  1862           JR 1124               

_OP5TOOP4:      ; entrée système 422Fh ; vient de 08:6966, 0A:6654, 0D:422F
  10C2  21b5c0         LD HL,C0B5            ; adresse de _OP5
  10C5  11aac0         LD DE,C0AA            ; adresse de _OP4
  10C8  185a           JR 1124               

_OP1TOOP2:      ; entrée système 4233h ; 8 références
  10CA  2189c0         LD HL,C089            ; adresse de _OP1
L00_10CD:      ; copie dans OP2 les 11 octets désignés par HL ; entrée système 4237h ; vient de 0D:4237
  10CD  1194c0         LD DE,C094            ; adresse de _OP2
  10D0  1852           JR 1124               

_OP6TOOP2:      ; entrée système 423Bh ; 38 références
  10D2  21c0c0         LD HL,C0C0            ; adresse de _OP6
  10D5  1194c0         LD DE,C094            ; adresse de _OP2
  10D8  184a           JR 1124               

_OP6TOOP1:      ; entrée système 423Fh ; 32 références
  10DA  21c0c0         LD HL,C0C0            ; adresse de _OP6
  10DD  1842           JR 1121               

_OP4TOOP1:      ; entrée système 4243h ; 100 références
  10DF  21aac0         LD HL,C0AA            ; adresse de _OP4
  10E2  183d           JR 1121               

_OP5TOOP1:      ; entrée système 4247h ; 55 références
  10E4  21b5c0         LD HL,C0B5            ; adresse de _OP5
  10E7  1838           JR 1121               

_OP3TOOP1:      ; entrée système 424Bh ; 90 références
  10E9  219fc0         LD HL,C09F            ; adresse de _OP3
  10EC  1833           JR 1121               

_OP4TOOP5:      ; entrée système 424Fh ; vient de 02:6B3C, 0A:6633, 0D:424F
  10EE  21aac0         LD HL,C0AA            ; adresse de _OP4
  10F1  11b5c0         LD DE,C0B5            ; adresse de _OP5
  10F4  182e           JR 1124               

_OP3TOOP5:      ; entrée système 4253h ; vient de 05:6D6B, 05:6D75, 08:6F67, 0D:4253
  10F6  219fc0         LD HL,C09F            ; adresse de _OP3
  10F9  11b5c0         LD DE,C0B5            ; adresse de _OP5
  10FC  1826           JR 1124               

_OP2TOOP5:      ; entrée système 4257h ; 6 références
  10FE  2194c0         LD HL,C094            ; adresse de _OP2
L00_1101:      ; copie dans OP5 les 11 octets désignés par HL ; entrée système 425Bh ; vient de 08:696C, 0D:425B
  1101  11b5c0         LD DE,C0B5            ; adresse de _OP5
  1104  181e           JR 1124               

_OP2TOOP6:      ; entrée système 425Fh ; 11 références
  1106  2194c0         LD HL,C094            ; adresse de _OP2
  1109  11c0c0         LD DE,C0C0            ; adresse de _OP6
  110C  1816           JR 1124               

_OP1TOOP6:      ; entrée système 4263h ; 50 références
  110E  2189c0         LD HL,C089            ; adresse de _OP1
L00_1111:      ; copie dans OP6 les 11 octets désignés par HL ; entrée système 4267h ; vient de 0D:4267
  1111  11c0c0         LD DE,C0C0            ; adresse de _OP6
  1114  180e           JR 1124               

_OP1TOOP5:      ; entrée système 426Bh ; 83 références
  1116  2189c0         LD HL,C089            ; adresse de _OP1
  1119  11b5c0         LD DE,C0B5            ; adresse de _OP5
  111C  1806           JR 1124               

_OP2TOOP1:      ; entrée système 426Fh ; 78 références
  111E  2194c0         LD HL,C094            ; adresse de _OP2
L00_1121:      ; entrée système 4273h ; 6 références
  1121  1189c0         LD DE,C089            ; adresse de _OP1
L00_1124:      ; entrée système 4277h ; 25 références
  1124  eda0           LDI                   
_MOV10B:      ; entrée système 427Bh ; 83 références
  1126  eda0           LDI                   
_MOV18:      ; entrée système 427Fh, 4283h, 5CBFh ; 33 références
  1128  eda0           LDI                   
_MOV8B:      ; entrée système 4287h ; 7 références
  112A  eda0           LDI                   
_MOV7B:      ; entrée système 428Bh, 428Fh ; 7 références
  112C  eda0           LDI                   
_MOV6B:      ; entrée système 4293h ; vient de 0D:4293
  112E  eda0           LDI                   
_MOV5B:      ; entrée système 4297h ; vient de 0D:4297
  1130  eda0           LDI                   
_MOV4B:      ; entrée système 429Bh ; vient de 0D:429B
  1132  eda0           LDI                   
_MOV3B:      ; entrée système 429Fh ; vient de 00:1D99, 00:1DA2, 06:73EC, 06:740E, 0D:429F
  1134  eda0           LDI                   
_MOV2B:      ; entrée système 42A3h ; vient de 0D:42A3
  1136  eda0           LDI                   
  1138  eda0           LDI                   
  113A  c9             RET                   

L00_113B:      ; copie 8 octets de OP2+3 vers OP4+3 ; entrée système 42A7h ; vient de 0D:42A7
  113B  11adc0         LD DE,C0AD            ; adresse de _OP4M
  113E  2197c0         LD HL,C097            ; adresse de _OP2M
  1141  18e7           JR 112A               

L00_1143:      ; copie 8 octets de OP1+3 vers OP4+3 ; entrée système 42ABh ; vient de 0A:48A9, 0A:493F, 0A:4A80, 0A:4E17, 0D:42AB
  1143  218cc0         LD HL,C08C            ; adresse de _OP1M
  1146  11adc0         LD DE,C0AD            ; adresse de _OP4M
  1149  18df           JR 112A               

L00_114B:      ; copie 8 octets de OP4+3 vers OP1+3 ; entrée système 42AFh ; vient de 0A:4E39, 0D:42AF
  114B  21adc0         LD HL,C0AD            ; adresse de _OP4M
  114E  1803           JR 1153               

L00_1150:      ; copie 8 octets de OP2+3 vers OP1+3 ; entrée système 42B3h ; vient de 0A:45F6, 0D:42B3
  1150  2197c0         LD HL,C097            ; adresse de _OP2M
L00_1153:      ; vient de 00:114E
  1153  118cc0         LD DE,C08C            ; adresse de _OP1M
  1156  18d2           JR 112A               

L00_1158:      ; copie 7 octets de OP3+3 vers OP2+3 ; entrée système 42B7h ; vient de 0A:43F3, 0D:42B7
  1158  1197c0         LD DE,C097            ; adresse de _OP2M
  115B  21a2c0         LD HL,C0A2            ; adresse de _OP3M
  115E  18cc           JR 112C               

L00_1160:      ; copie 7 octets de OP5+3 vers OP1+3 ; entrée système 42BBh ; vient de 07:510B, 0D:42BB
  1160  118cc0         LD DE,C08C            ; adresse de _OP1M
  1163  21b8c0         LD HL,C0B8            ; adresse de _OP5M
  1166  18c4           JR 112C               

L00_1168:      ; copie 7 octets de OP3+3 vers OP1+3 ; entrée système 42BFh ; vient de 0A:48C7, 0A:495C, 0D:42BF
  1168  118cc0         LD DE,C08C            ; adresse de _OP1M
  116B  21a2c0         LD HL,C0A2            ; adresse de _OP3M
  116E  18bc           JR 112C               

L00_1170:      ; copie 8 octets de OP3+3 vers OP1+3 ; entrée système 42C3h ; vient de 0A:41F6, 0A:4763, 0D:42C3
  1170  118cc0         LD DE,C08C            ; adresse de _OP1M
  1173  21a2c0         LD HL,C0A2            ; adresse de _OP3M
  1176  18b2           JR 112A               

L00_1178:      ; copie dans OP3+3 les 7 octets désignés par HL ; entrée système 42C7h ; vient de 0A:4871, 0A:48F2, 0D:42C7
  1178  11a2c0         LD DE,C0A2            ; adresse de _OP3M
  117B  18af           JR 112C               

_OP2TOOP3:      ; entrée système 42CBh ; 11 références
  117D  2194c0         LD HL,C094            ; adresse de _OP2
L00_1180:      ; copie dans OP3 les 11 octets désignés par HL ; entrée système 42CFh ; vient de 0D:42CF
  1180  119fc0         LD DE,C09F            ; adresse de _OP3
  1183  189f           JR 1124               

_OP4TOOP6:      ; entrée système 42D3h ; vient de 03:64EF, 03:7BE7, 0D:42D3
  1185  21aac0         LD HL,C0AA            ; adresse de _OP4
  1188  11c0c0         LD DE,C0C0            ; adresse de _OP6
  118B  1897           JR 1124               

_MOV10TOOP1:      ; entrée système 42D7h ; 7 références
  118D  1189c0         LD DE,C089            ; adresse de _OP1
  1190  c32611         JP 1126               ; _MOV10B

L00_1193:      ; entrée système 42DBh ; vient de 04:6A08, 06:60F9, 07:5251, 0D:42DB
  1193  e7             RST 20                
_MOV10TOOP2:      ; entrée système 42DFh ; 103 références
  1194  1194c0         LD DE,C094            ; adresse de _OP2
  1197  c32611         JP 1126               ; _MOV10B

_MOVFROP1:      ; entrée système 42E3h ; 99 références
  119A  2189c0         LD HL,C089            ; adresse de _OP1
  119D  c32611         JP 1126               ; _MOV10B

_OP4SET1:      ; entrée système 42E7h ; vient de 05:4842, 0A:54AF, 0D:42E7
  11A0  21aac0         LD HL,C0AA            ; adresse de _OP4
  11A3  184d           JR 11F2               

_OP3SET1:      ; entrée système 42EBh ; vient de 02:4040, 0D:42EB
  11A5  219fc0         LD HL,C09F            ; adresse de _OP3
  11A8  1848           JR 11F2               

_OP2SET8:      ; entrée système 42EFh ; vient de 05:7587, 0A:5395, 0A:54A4, 0D:42EF
  11AA  2194c0         LD HL,C094            ; adresse de _OP2
L00_11AD:      ; entrée système 42F3h ; vient de 08:628C, 0D:42F3
  11AD  3e80           LD A,80               
  11AF  1843           JR 11F4               

_OP2SET5:      ; entrée système 42F7h ; vient de 05:488C, 0D:42F7
  11B1  2194c0         LD HL,C094            ; adresse de _OP2
  11B4  3e50           LD A,50               
  11B6  183c           JR 11F4               

_OP2SET4:      ; entrée système 42FBh ; vient de 02:44B8, 0D:42FB
  11B8  2194c0         LD HL,C094            ; adresse de _OP2
L00_11BB:      ; entrée système 42FFh ; vient de 0D:42FF
  11BB  3e40           LD A,40               
  11BD  1835           JR 11F4               

_OP2SET3:      ; entrée système 4303h ; 10 références
  11BF  2194c0         LD HL,C094            ; adresse de _OP2
L00_11C2:      ; entrée système 4307h ; vient de 0D:4307
  11C2  3e30           LD A,30               
  11C4  182e           JR 11F4               

L00_11C6:      ; entrée système 430Bh ; vient de 08:4743, 0D:430B
  11C6  e1             POP HL                
_op1set1:      ; entrée système 430Fh ; 78 références
  11C7  2189c0         LD HL,C089            ; adresse de _OP1
  11CA  1826           JR 11F2               

_OP1SET4:      ; entrée système 4313h ; vient de 02:4907, 08:704C, 0D:4313
  11CC  2189c0         LD HL,C089            ; adresse de _OP1
  11CF  3e40           LD A,40               
  11D1  1821           JR 11F4               

_OP1SET3:      ; entrée système 4317h ; vient de 02:492A, 0D:4317
  11D3  2189c0         LD HL,C089            ; adresse de _OP1
  11D6  3e30           LD A,30               
  11D8  181a           JR 11F4               

_OP3SET2:      ; entrée système 431Bh ; vient de 02:4418, 05:6192, 0D:431B
  11DA  219fc0         LD HL,C09F            ; adresse de _OP3
  11DD  1808           JR 11E7               

_OP1SET2:      ; entrée système 431Fh ; 6 références
  11DF  2189c0         LD HL,C089            ; adresse de _OP1
  11E2  1803           JR 11E7               

_OP2SET2:      ; entrée système 4323h ; vient de 06:538E, 0A:4536, 0A:54F5, 0D:4323
  11E4  2194c0         LD HL,C094            ; adresse de _OP2
L00_11E7:      ; entrée système 4327h ; vient de 00:11DD, 00:11E2, 0D:4327
  11E7  3e20           LD A,20               
  11E9  1809           JR 11F4               

L00_11EB:      ; entrée système 432Bh ; vient de 07:5120, 0A:47F5, 0A:4802, 0A:4978, 0D:432B
  11EB  3e10           LD A,10               
  11ED  180e           JR 11FD               

_OP2SET1:      ; entrée système 432Fh ; 28 références
  11EF  2194c0         LD HL,C094            ; adresse de _OP2
L00_11F2:      ; entrée système 4333h ; 6 références
  11F2  3e10           LD A,10               
L00_11F4:      ; entrée système 4337h ; 9 références
  11F4  3600           LD (HL),00            
  11F6  23             INC HL                
  11F7  3600           LD (HL),00            
  11F9  23             INC HL                
  11FA  36fc           LD (HL),FC            
L00_11FC:      ; entrée système 433Bh ; vient de 00:123F, 0D:433B
  11FC  23             INC HL                
L00_11FD:      ; entrée système 433Fh ; vient de 00:11ED, 0D:433F
  11FD  77             LD (HL),A             
  11FE  af             XOR A                 
  11FF  1802           JR 1203               

L00_1201:      ; entrée système 4343h ; vient de 00:122A, 0A:479D, 0A:4E6B, 0D:4343
  1201  af             XOR A                 
L00_1202:      ; entrée système 4347h ; vient de 01:4428, 0D:4347
  1202  77             LD (HL),A             
L00_1203:      ; entrée système 434Bh ; vient de 00:11FF, 0D:434B
  1203  23             INC HL                
L00_1204:      ; entrée système 434Fh ; vient de 05:4BED, 0D:434F
  1204  77             LD (HL),A             
  1205  23             INC HL                
  1206  77             LD (HL),A             
  1207  23             INC HL                
  1208  77             LD (HL),A             
  1209  23             INC HL                
  120A  77             LD (HL),A             
  120B  23             INC HL                
  120C  77             LD (HL),A             
  120D  23             INC HL                
  120E  77             LD (HL),A             
  120F  23             INC HL                
  1210  77             LD (HL),A             
  1211  c9             RET                   

_OP4SET0:      ; entrée système 4353h ; 16 références
  1212  21aac0         LD HL,C0AA            ; adresse de _OP4
  1215  180d           JR 1224               

_OP3SET0:      ; entrée système 4357h ; vient de 05:4FDE, 08:7A5B, 0D:4357
  1217  219fc0         LD HL,C09F            ; adresse de _OP3
  121A  1808           JR 1224               

_OP2SET0:      ; entrée système 435Bh ; 50 références
  121C  2194c0         LD HL,C094            ; adresse de _OP2
  121F  1803           JR 1224               

_OP1SET0:      ; entrée système 435Fh ; 114 références
  1221  2189c0         LD HL,C089            ; adresse de _OP1
L00_1224:      ; entrée système 4363h ; 11 références
  1224  af             XOR A                 
  1225  18cd           JR 11F4               

_ZEROOP1M:      ; entrée système 4367h ; vient de 0A:45FF, 0A:478F, 0A:6C1A, 0A:6C99, 0D:4367
  1227  218cc0         LD HL,C08C            ; adresse de _OP1M
  122A  18d5           JR 1201               

_ZEROOP1:      ; entrée système 436Bh ; 15 références
  122C  2189c0         LD HL,C089            ; adresse de _OP1
  122F  1808           JR 1239               

_ZEROOP2:      ; entrée système 436Fh ; 6 références
  1231  2194c0         LD HL,C094            ; adresse de _OP2
  1234  1803           JR 1239               

_ZEROOP3:      ; entrée système 4373h ; vient de 0A:4130, 0A:4383, 0A:4855, 0A:48E5, 0D:4373
  1236  219fc0         LD HL,C09F            ; adresse de _OP3
L00_1239:      ; entrée système 4377h ; vient de 00:122F, 00:1234, 08:6FAA, 0D:4377
  1239  af             XOR A                 
  123A  77             LD (HL),A             
  123B  23             INC HL                
  123C  77             LD (HL),A             
  123D  23             INC HL                
  123E  77             LD (HL),A             
  123F  18bb           JR 11FC               

L00_1241:      ; entrée système 437Bh ; 8 références
  1241  3600           LD (HL),00            
  1243  23             INC HL                
  1244  10fb           DJNZ 1241             
  1246  c9             RET                   

L00_1247:      ; entrée système 437Fh ; vient de 0D:437F
  1247  79             LD A,C                
L00_1248:      ; entrée système 4383h ; 24 références
  1248  1f             RRA                   
  1249  1f             RRA                   
  124A  1f             RRA                   
  124B  1f             RRA                   
  124C  e60f           AND 0F                
  124E  c9             RET                   

L00_124F:      ; entrée système 4387h ; vient de 0A:47D5, 0D:4387
  124F  79             LD A,C                
L00_1250:      ; entrée système 438Bh ; 15 références
  1250  87             ADD A,A               
  1251  87             ADD A,A               
  1252  87             ADD A,A               
  1253  87             ADD A,A               
  1254  c9             RET                   

L00_1255:      ; entrée système 438Fh ; vient de 0A:6C11, 0D:438F
  1255  218cc0         LD HL,C08C            ; adresse de _OP1M
  1258  af             XOR A                 
  1259  1815           JR 1270               

L00_125B:      ; entrée système 4393h ; vient de 0D:4393
  125B  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  125E  1803           JR 1263               

L00_1260:      ; entrée système 4397h ; vient de 0A:462A, 0A:462D, 0D:4397
  1260  218bc0         LD HL,C08B            ; adresse de _OP1EXPL
L00_1263:      ; entrée système 439Bh ; vient de 00:125E, 0D:439B
  1263  af             XOR A                 
L00_1264:      ; entrée système 439Fh ; vient de 0A:4627, 0D:439F
  1264  ed67           RRD                   
  1266  23             INC HL                
  1267  1804           JR 126D               

L00_1269:      ; entrée système 43A3h ; 7 références
  1269  218cc0         LD HL,C08C            ; adresse de _OP1M
L00_126C:      ; entrée système 43A7h ; 8 références
  126C  af             XOR A                 
L00_126D:      ; entrée système 43ABh ; vient de 00:1267, 00:1296, 0A:4EE0, 0D:43AB
  126D  ed67           RRD                   
  126F  23             INC HL                
L00_1270:      ; entrée système 43AFh ; vient de 00:1259, 00:12E2, 0A:6C46, 0D:43AF
  1270  ed67           RRD                   
  1272  23             INC HL                
  1273  ed67           RRD                   
  1275  23             INC HL                
  1276  ed67           RRD                   
  1278  23             INC HL                
  1279  ed67           RRD                   
  127B  23             INC HL                
  127C  ed67           RRD                   
  127E  23             INC HL                
  127F  ed67           RRD                   
  1281  23             INC HL                
  1282  ed67           RRD                   
  1284  23             INC HL                
  1285  c9             RET                   

L00_1286:      ; entrée système 43B3h ; vient de 0D:43B3
  1286  21a8c0         LD HL,C0A8            ; adresse de _OP3+9
  1289  1803           JR 128E               

L00_128B:      ; entrée système 43B7h ; 6 références
  128B  2192c0         LD HL,C092            ; adresse de _OP1+9
L00_128E:      ; vient de 00:1289
  128E  af             XOR A                 
  128F  1813           JR 12A4               

L00_1291:      ; entrée système 43BBh ; vient de 0A:40C0, 0D:43BB
  1291  218cc0         LD HL,C08C            ; adresse de _OP1M
L00_1294:      ; entrée système 43BFh ; vient de 0A:4E34, 0D:43BF
  1294  3e01           LD A,01               
  1296  18d5           JR 126D               

L00_1298:      ; entrée système 43C3h ; vient de 0D:43C3
  1298  21a9c0         LD HL,C0A9            ; adresse de _OP3EXT
  129B  1803           JR 12A0               

L00_129D:      ; entrée système 43C7h ; 8 références
  129D  2193c0         LD HL,C093            ; adresse de _OP1EXT
L00_12A0:      ; entrée système 43CBh ; vient de 00:129B, 0A:6E2B, 0D:43CB
  12A0  af             XOR A                 
  12A1  ed6f           RLD                   
  12A3  2b             DEC HL                
L00_12A4:      ; entrée système 43CFh ; vient de 00:128F, 0D:43CF
  12A4  ed6f           RLD                   
  12A6  2b             DEC HL                
  12A7  ed6f           RLD                   
  12A9  2b             DEC HL                
  12AA  ed6f           RLD                   
  12AC  2b             DEC HL                
  12AD  ed6f           RLD                   
  12AF  2b             DEC HL                
  12B0  ed6f           RLD                   
  12B2  2b             DEC HL                
  12B3  ed6f           RLD                   
  12B5  2b             DEC HL                
  12B6  ed6f           RLD                   
  12B8  2b             DEC HL                
  12B9  c9             RET                   

L00_12BA:      ; entrée système 43D3h ; vient de 0A:4AA4, 0A:4AB6, 0A:4E25, 0D:43D3
  12BA  3a94c0         LD A,(C094)           ; _OP2
L00_12BD:      ; entrée système 43D7h ; vient de 0A:4E90, 0D:43D7
  12BD  11adc0         LD DE,C0AD            ; adresse de _OP4M
  12C0  180f           JR 12D1               

L00_12C2:      ; entrée système 43DBh ; vient de 0D:43DB
  12C2  3e01           LD A,01               
L00_12C4:      ; entrée système 43DFh ; vient de 0A:4584, 0A:4760, 0A:47DE, 0D:43DF
  12C4  118cc0         LD DE,C08C            ; adresse de _OP1M
  12C7  1808           JR 12D1               

L00_12C9:      ; entrée système 43E3h ; vient de 0A:49AE, 0D:43E3
  12C9  78             LD A,B                
  12CA  21b6c0         LD HL,C0B6            ; adresse de _OP5EXPM
  12CD  96             SUB (HL)              
L00_12CE:      ; entrée système 43E7h ; vient de 0A:4A08, 0A:4A83, 0A:4E1D, 0D:43E7
  12CE  1197c0         LD DE,C097            ; adresse de _OP2M
L00_12D1:      ; entrée système 43EBh ; vient de 00:12C0, 00:12C7, 0D:43EB
  12D1  cb3f           SRL A                 
  12D3  21a2c0         LD HL,C0A2            ; adresse de _OP3M
  12D6  c2ec12         JP NZ,12EC            
  12D9  eb             EX DE,HL              
  12DA  cd2a11         CALL 112A             ; _MOV8B
  12DD  d0             RET NC                
L00_12DE:      ; vient de 00:1300
  12DE  21a2c0         LD HL,C0A2            ; adresse de _OP3M
  12E1  af             XOR A                 
  12E2  cd7012         CALL 1270             
  12E5  ed67           RRD                   
  12E7  fe05           CP 05                 
  12E9  d8             RET C                 
  12EA  181d           JR 1309               

L00_12EC:      ; vient de 00:12D6
  12EC  f5             PUSH AF               
  12ED  47             LD B,A                
  12EE  cd4112         CALL 1241             
  12F1  4f             LD C,A                
  12F2  21a2c0         LD HL,C0A2            ; adresse de _OP3M
  12F5  09             ADD HL,BC             
  12F6  eb             EX DE,HL              
  12F7  2f             CPL                   
  12F8  c609           ADD A,09              
  12FA  2803           JR Z,12FF             
L00_12FC:
  12FC  4f             LD C,A                
  12FD  edb0           LDIR                  
L00_12FF:      ; vient de 00:12FA
  12FF  f1             POP AF                
  1300  38dc           JR C,12DE             
  1302  7e             LD A,(HL)             
  1303  fe50           CP 50                 
  1305  d8             RET C                 
  1306  21a9c0         LD HL,C0A9            ; adresse de _OP3EXT
L00_1309:      ; vient de 00:12EA
  1309  3e01           LD A,01               
  130B  0608           LD B,08               
  130D  1805           JR 1314               

L00_130F:      ; entrée système 43EFh ; vient de 00:1951, 0D:43EF
  130F  3e01           LD A,01               
L00_1311:      ; entrée système 43F3h ; vient de 0A:4A21, 0D:43F3
  1311  0607           LD B,07               
L00_1313:      ; entrée système 43F7h ; vient de 00:1329, 04:4178, 07:5106, 0D:43F7
  1313  b7             OR A                  
L00_1314:      ; entrée système 43FBh ; vient de 00:130D, 00:131B, 0D:43FB
  1314  8e             ADC A,(HL)            
  1315  27             DAA                   
  1316  77             LD (HL),A             
  1317  d0             RET NC                
  1318  2b             DEC HL                
  1319  3e00           LD A,00               
  131B  10f7           DJNZ 1314             
  131D  c9             RET                   

L00_131E:      ; entrée système 43FFh ; vient de 0A:43AE, 0A:43C1, 0D:43FF
  131E  3a94c0         LD A,(C094)           ; _OP2
  1321  e601           AND 01                
  1323  78             LD A,B                
  1324  cc5012         CALL Z,1250           
L00_1327:      ; entrée système 4403h ; vient de 0A:44C2, 0D:4403
  1327  0608           LD B,08               
  1329  18e8           JR 1313               

L00_132B:      ; entrée système 4407h ; vient de 0A:457E, 0A:45B4, 0A:45CD, 0A:45DB, 0D:4407
  132B  21b4c0         LD HL,C0B4            ; adresse de _OP4EXT
  132E  119ec0         LD DE,C09E            ; adresse de _OP2EXT
  1331  1824           JR 1357               

L00_1333:      ; entrée système 440Bh ; vient de 0A:4087, 0D:440B
  1333  2193c0         LD HL,C093            ; adresse de _OP1EXT
  1336  119ec0         LD DE,C09E            ; adresse de _OP2EXT
  1339  181c           JR 1357               

L00_133B:      ; entrée système 440Fh ; vient de 02:6C69, 0A:40BB, 0A:40D5, 0A:47C0, 0D:440F
  133B  219ec0         LD HL,C09E            ; adresse de _OP2EXT
  133E  1193c0         LD DE,C093            ; adresse de _OP1EXT
  1341  1814           JR 1357               

L00_1343:      ; entrée système 4413h ; vient de 0A:6CC0, 0D:4413
  1343  119dc0         LD DE,C09D            ; adresse de _OP2+9
  1346  1803           JR 134B               

L00_1348:      ; entrée système 4417h ; vient de 0A:6CE4, 0D:4417
  1348  1192c0         LD DE,C092            ; adresse de _OP1+9
L00_134B:      ; vient de 00:1346
  134B  219dc0         LD HL,C09D            ; adresse de _OP2+9
  134E  af             XOR A                 
  134F  180c           JR 135D               

L00_1351:      ; entrée système 441Bh ; 6 références
  1351  21a9c0         LD HL,C0A9            ; adresse de _OP3EXT
  1354  1193c0         LD DE,C093            ; adresse de _OP1EXT
L00_1357:      ; entrée système 441Fh ; 8 références
  1357  1a             LD A,(DE)             
  1358  86             ADD A,(HL)            
  1359  27             DAA                   
  135A  12             LD (DE),A             
  135B  1b             DEC DE                
  135C  2b             DEC HL                
L00_135D:      ; entrée système 4423h ; vient de 00:134F, 00:13AF, 0A:43FC, 0D:4423
  135D  1a             LD A,(DE)             
  135E  8e             ADC A,(HL)            
  135F  27             DAA                   
  1360  12             LD (DE),A             
  1361  1b             DEC DE                
  1362  2b             DEC HL                
  1363  1a             LD A,(DE)             
  1364  8e             ADC A,(HL)            
  1365  27             DAA                   
  1366  12             LD (DE),A             
  1367  1b             DEC DE                
  1368  2b             DEC HL                
  1369  1a             LD A,(DE)             
  136A  8e             ADC A,(HL)            
  136B  27             DAA                   
  136C  12             LD (DE),A             
  136D  1b             DEC DE                
  136E  2b             DEC HL                
L00_136F:      ; vient de 00:13A5
  136F  1a             LD A,(DE)             
  1370  8e             ADC A,(HL)            
  1371  27             DAA                   
  1372  12             LD (DE),A             
  1373  1b             DEC DE                
  1374  2b             DEC HL                
  1375  1a             LD A,(DE)             
  1376  8e             ADC A,(HL)            
  1377  27             DAA                   
  1378  12             LD (DE),A             
  1379  1b             DEC DE                
  137A  2b             DEC HL                
  137B  1a             LD A,(DE)             
  137C  8e             ADC A,(HL)            
  137D  27             DAA                   
  137E  12             LD (DE),A             
  137F  1b             DEC DE                
  1380  2b             DEC HL                
L00_1381:      ; entrée système 4427h ; vient de 0D:4427
  1381  1a             LD A,(DE)             
  1382  8e             ADC A,(HL)            
  1383  27             DAA                   
  1384  12             LD (DE),A             
  1385  1b             DEC DE                
  1386  2b             DEC HL                
  1387  c9             RET                   

L00_1388:      ; entrée système 442Bh ; vient de 0A:4A0B, 0A:4E28, 0D:442B
  1388  3ab5c0         LD A,(C0B5)           ; _OP5
  138B  e680           AND 80                
L00_138D:      ; entrée système 442Fh ; vient de 0A:4ABF, 0D:442F
  138D  21a9c0         LD HL,C0A9            ; adresse de _OP3EXT
  1390  119ec0         LD DE,C09E            ; adresse de _OP2EXT
  1393  2037           JR NZ,13CC            
  1395  c35713         JP 1357               

L00_1398:      ; entrée système 4433h ; vient de 0A:4A19, 0D:4433
  1398  3ab5c0         LD A,(C0B5)           ; _OP5
  139B  e680           AND 80                
  139D  21a9c0         LD HL,C0A9            ; adresse de _OP3EXT
  13A0  119ec0         LD DE,C09E            ; adresse de _OP2EXT
  13A3  2027           JR NZ,13CC            
  13A5  c36f13         JP 136F               

L00_13A8:      ; entrée système 4437h ; vient de 0A:488F, 0A:491D, 0D:4437
  13A8  21a8c0         LD HL,C0A8            ; adresse de _OP3+9
  13AB  1192c0         LD DE,C092            ; adresse de _OP1+9
  13AE  af             XOR A                 
  13AF  18ac           JR 135D               

L00_13B1:      ; entrée système 443Bh ; vient de 0A:4082, 0A:40D8, 0D:443B
  13B1  2193c0         LD HL,C093            ; adresse de _OP1EXT
  13B4  119ec0         LD DE,C09E            ; adresse de _OP2EXT
  13B7  1813           JR 13CC               

L00_13B9:      ; entrée système 443Fh ; 8 références
  13B9  219ec0         LD HL,C09E            ; adresse de _OP2EXT
  13BC  180b           JR 13C9               

L00_13BE:      ; entrée système 4443h ; vient de 0A:4959, 0A:4980, 0D:4443
  13BE  2193c0         LD HL,C093            ; adresse de _OP1EXT
  13C1  11a9c0         LD DE,C0A9            ; adresse de _OP3EXT
  13C4  1806           JR 13CC               

L00_13C6:      ; entrée système 4447h ; vient de 0A:4592, 0A:49BB, 0A:4AB3, 0A:4E20, 0D:4447
  13C6  21a9c0         LD HL,C0A9            ; adresse de _OP3EXT
L00_13C9:      ; vient de 00:13BC
  13C9  1193c0         LD DE,C093            ; adresse de _OP1EXT
L00_13CC:      ; entrée système 444Bh ; 9 références
  13CC  1a             LD A,(DE)             
  13CD  96             SUB (HL)              
  13CE  27             DAA                   
  13CF  12             LD (DE),A             
  13D0  1b             DEC DE                
  13D1  2b             DEC HL                
L00_13D2:      ; entrée système 444Fh ; vient de 00:1401, 00:1410, 00:1419, 0D:444F
  13D2  1a             LD A,(DE)             
  13D3  9e             SBC A,(HL)            
  13D4  27             DAA                   
  13D5  12             LD (DE),A             
  13D6  1b             DEC DE                
  13D7  2b             DEC HL                
  13D8  1a             LD A,(DE)             
  13D9  9e             SBC A,(HL)            
  13DA  27             DAA                   
  13DB  12             LD (DE),A             
  13DC  1b             DEC DE                
  13DD  2b             DEC HL                
L00_13DE:      ; entrée système 4453h ; vient de 0D:4453
  13DE  1a             LD A,(DE)             
  13DF  9e             SBC A,(HL)            
  13E0  27             DAA                   
  13E1  12             LD (DE),A             
  13E2  1b             DEC DE                
  13E3  2b             DEC HL                
L00_13E4:      ; entrée système 4457h ; vient de 0A:45A6, 0D:4457
  13E4  1a             LD A,(DE)             
  13E5  9e             SBC A,(HL)            
  13E6  27             DAA                   
  13E7  12             LD (DE),A             
  13E8  1b             DEC DE                
  13E9  2b             DEC HL                
L00_13EA:      ; entrée système 445Bh ; vient de 0D:445B
  13EA  1a             LD A,(DE)             
  13EB  9e             SBC A,(HL)            
  13EC  27             DAA                   
  13ED  12             LD (DE),A             
  13EE  1b             DEC DE                
  13EF  2b             DEC HL                
  13F0  1a             LD A,(DE)             
  13F1  9e             SBC A,(HL)            
  13F2  27             DAA                   
  13F3  12             LD (DE),A             
  13F4  1b             DEC DE                
  13F5  2b             DEC HL                
  13F6  1a             LD A,(DE)             
  13F7  9e             SBC A,(HL)            
  13F8  27             DAA                   
  13F9  12             LD (DE),A             
  13FA  1b             DEC DE                
  13FB  2b             DEC HL                
  13FC  c9             RET                   

L00_13FD:      ; entrée système 445Fh ; vient de 0A:48AF, 0A:4945, 0D:445F
  13FD  11b3c0         LD DE,C0B3            ; adresse de _OP4+9
  1400  af             XOR A                 
  1401  18cf           JR 13D2               

L00_1403:      ; entrée système 4463h ; vient de 0D:4463
  1403  11b4c0         LD DE,C0B4            ; adresse de _OP4EXT
  1406  af             XOR A                 
  1407  18c3           JR 13CC               

L00_1409:      ; entrée système 4467h ; vient de 0A:48C4, 0D:4467
  1409  2192c0         LD HL,C092            ; adresse de _OP1+9
  140C  11a8c0         LD DE,C0A8            ; adresse de _OP3+9
  140F  af             XOR A                 
  1410  18c0           JR 13D2               

L00_1412:      ; entrée système 446Bh ; vient de 0A:4886, 0A:4914, 0D:446B
  1412  21a8c0         LD HL,C0A8            ; adresse de _OP3+9
  1415  1192c0         LD DE,C092            ; adresse de _OP1+9
  1418  af             XOR A                 
  1419  18b7           JR 13D2               

L00_141B:      ; entrée système 446Fh ; vient de 02:4445, 0D:446F
  141B  21c0c0         LD HL,C0C0            ; adresse de _OP6
  141E  181a           JR 143A               

L00_1420:      ; entrée système 4473h ; vient de 02:4148, 0D:4473
  1420  21b5c0         LD HL,C0B5            ; adresse de _OP5
  1423  11c0c0         LD DE,C0C0            ; adresse de _OP6
  1426  1827           JR 144F               

L00_1428:      ; entrée système 4477h ; 6 références
  1428  21b5c0         LD HL,C0B5            ; adresse de _OP5
  142B  181f           JR 144C               

L00_142D:      ; entrée système 447Bh ; 8 références
  142D  21c0c0         LD HL,C0C0            ; adresse de _OP6
  1430  181a           JR 144C               

L00_1432:      ; entrée système 447Fh ; 6 références
  1432  21aac0         LD HL,C0AA            ; adresse de _OP4
  1435  1803           JR 143A               

L00_1437:      ; entrée système 4483h ; vient de 02:414E, 0D:4483
  1437  21b5c0         LD HL,C0B5            ; adresse de _OP5
L00_143A:      ; vient de 00:141E, 00:1435
  143A  1194c0         LD DE,C094            ; adresse de _OP2
  143D  1810           JR 144F               

L00_143F:      ; entrée système 4487h ; 15 références
  143F  219fc0         LD HL,C09F            ; adresse de _OP3
  1442  1808           JR 144C               

L00_1444:      ; entrée système 448Bh ; 15 références
  1444  21aac0         LD HL,C0AA            ; adresse de _OP4
  1447  1803           JR 144C               

L00_1449:      ; entrée système 448Fh ; 37 références
  1449  2194c0         LD HL,C094            ; adresse de _OP2
L00_144C:      ; vient de 00:142B, 00:1430, 00:1442, 00:1447
  144C  1189c0         LD DE,C089            ; adresse de _OP1
L00_144F:      ; vient de 00:1426, 00:143D
  144F  060b           LD B,0B               
L00_1451:      ; entrée système 4493h ; vient de 00:1458, 00:22BF, 00:22C5, 03:4F35, 0D:4493
  1451  1a             LD A,(DE)             
  1452  4e             LD C,(HL)             
  1453  77             LD (HL),A             
  1454  79             LD A,C                
  1455  12             LD (DE),A             
  1456  23             INC HL                
  1457  13             INC DE                
  1458  10f7           DJNZ 1451             
  145A  c9             RET                   

L00_145B:      ; entrée système 4497h ; 9 références
  145B  3a97c0         LD A,(C097)           ; _OP2M
  145E  b7             OR A                  
  145F  c0             RET NZ                
L00_1460:      ; entrée système 449Bh ; 98 références
  1460  3a8cc0         LD A,(C08C)           ; _OP1M
L00_1463:      ; entrée système 449Fh ; vient de 0D:449F
  1463  a7             AND A                 
  1464  c9             RET                   

L00_1465:      ; entrée système 44A3h ; 35 références
  1465  3a97c0         LD A,(C097)           ; _OP2M
  1468  a7             AND A                 
  1469  c9             RET                   

L00_146A:      ; entrée système 44A7h ; 14 références
  146A  3a89c0         LD A,(C089)           ; _OP1
  146D  e61f           AND 1F                
  146F  c0             RET NZ                
L00_1470:      ; entrée système 44ABh ; vient de 02:61BA, 08:6F95, 0A:524E, 0D:44AB
  1470  3a8cc0         LD A,(C08C)           ; _OP1M
  1473  d610           SUB 10                
  1475  d8             RET C                 
L00_1476:      ; entrée système 44AFh ; 10 références
  1476  3a89c0         LD A,(C089)           ; _OP1
  1479  e680           AND 80                
  147B  c0             RET NZ                
L00_147C:      ; entrée système 44B3h ; 8 références
  147C  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
L00_147F:      ; entrée système 44B7h ; 6 références
  147F  1601           LD D,01               
  1481  1805           JR 1488               

L00_1483:      ; entrée système 44BBh ; vient de 0D:44BB
  1483  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
L00_1486:      ; entrée système 44BFh ; vient de 0A:50AD, 0A:50CC, 0D:44BF
  1486  1600           LD D,00               
L00_1488:      ; vient de 00:1481
  1488  5e             LD E,(HL)             
  1489  23             INC HL                
  148A  7e             LD A,(HL)             
  148B  fefc           CP FC                 
  148D  d8             RET C                 
  148E  2802           JR Z,1492             
L00_1490:      ; vient de 00:1495
  1490  af             XOR A                 
  1491  c9             RET                   

L00_1492:      ; vient de 00:148E
  1492  7b             LD A,E                
  1493  fe10           CP 10                 
  1495  30f9           JR NC,1490            
  1497  cb3f           SRL A                 
  1499  0600           LD B,00               
  149B  4f             LD C,A                
  149C  23             INC HL                
  149D  09             ADD HL,BC             
  149E  7e             LD A,(HL)             
  149F  cb42           BIT 0,D               
  14A1  2008           JR NZ,14AB            
  14A3  cb43           BIT 0,E               
  14A5  cc4812         CALL Z,1248           
  14A8  e601           AND 01                
  14AA  c9             RET                   

L00_14AB:      ; vient de 00:14A1
  14AB  cb43           BIT 0,E               
  14AD  2003           JR NZ,14B2            
  14AF  e60f           AND 0F                
  14B1  c0             RET NZ                
L00_14B2:      ; vient de 00:14AD
  14B2  3e06           LD A,06               
  14B4  91             SUB C                 
  14B5  c8             RET Z                 
  14B6  23             INC HL                
  14B7  47             LD B,A                
  14B8  180d           JR 14C7               

L00_14BA:      ; entrée système 44C3h ; vient de 0A:4573, 0A:4D22, 0A:502F, 0D:44C3
  14BA  3e10           LD A,10               
  14BC  1801           JR 14BF               

L00_14BE:      ; entrée système 44C7h ; vient de 0A:458D, 0A:4784, 0D:44C7
  14BE  af             XOR A                 
L00_14BF:      ; entrée système 44CBh ; vient de 00:14BC, 0A:48BF, 0D:44CB
  14BF  218cc0         LD HL,C08C            ; adresse de _OP1M
  14C2  be             CP (HL)               
  14C3  c0             RET NZ                
  14C4  23             INC HL                
L00_14C5:      ; entrée système 44CFh ; vient de 0D:44CF
  14C5  0607           LD B,07               
L00_14C7:      ; entrée système 44D3h ; vient de 00:14B8, 0D:44D3
  14C7  af             XOR A                 
L00_14C8:      ; entrée système 44D7h ; vient de 00:14CB, 0D:44D7
  14C8  be             CP (HL)               
  14C9  c0             RET NZ                
  14CA  23             INC HL                
  14CB  10fb           DJNZ 14C8             
  14CD  c9             RET                   

L00_14CE:      ; entrée système 44DBh ; vient de 0A:5159, 0A:5162, 0D:44DB
  14CE  3ab5c0         LD A,(C0B5)           ; _OP5
  14D1  c5             PUSH BC               
  14D2  e680           AND 80                
  14D4  3e00           LD A,00               
  14D6  0e10           LD C,10               
  14D8  2805           JR Z,14DF             
  14DA  c608           ADD A,08              
  14DC  1801           JR 14DF               

L00_14DE:      ; vient de 00:14E0
  14DE  81             ADD A,C               
L00_14DF:      ; vient de 00:14D8, 00:14DC, 00:14F1
  14DF  05             DEC B                 
  14E0  f2de14         JP P,14DE             
  14E3  4f             LD C,A                
  14E4  0600           LD B,00               
  14E6  09             ADD HL,BC             
  14E7  cd2a11         CALL 112A             ; _MOV8B
  14EA  c1             POP BC                
  14EB  c9             RET                   

L00_14EC:      ; entrée système 44DFh ; vient de 0A:5150, 0D:44DF
  14EC  c5             PUSH BC               
  14ED  0e08           LD C,08               
L00_14EF:      ; vient de 00:14F6
  14EF  47             LD B,A                
  14F0  af             XOR A                 
  14F1  18ec           JR 14DF               

L00_14F3:      ; vient de 00:1508
  14F3  c5             PUSH BC               
  14F4  0e0a           LD C,0A               
  14F6  18f7           JR 14EF               

L00_14F8:      ; entrée système 44E3h ; 7 références
  14F8  1189c0         LD DE,C089            ; adresse de _OP1
  14FB  1803           JR 1500               

L00_14FD:      ; met dans OP2 la constante numéro A de la table 1510h (0 : 180/π, 1 : π/2, 2 : π/4, 3 : log(e), 4 : π, 5 : π/180, 6 : ln(10)) ; entrée système 44E7h ; 6 références
  14FD  1194c0         LD DE,C094            ; adresse de _OP2
L00_1500:      ; vient de 00:14FB
  1500  f5             PUSH AF               
  1501  af             XOR A                 
  1502  12             LD (DE),A             
  1503  13             INC DE                
  1504  f1             POP AF                
  1505  211015         LD HL,1510            
  1508  cdf314         CALL 14F3             
  150B  eda0           LDI                   
  150D  eda0           LDI                   
  150F  c9             RET                   

; Constantes numérotées de 0 à 6, copiées dans OP2 par 14FDh : exposant sur deux octets (FC00h pour 10^0), puis 16 chiffres BCD
  1510  db 01h,FCh,57h,29h,57h,79h,51h,30h,82h,32h   ; constante 0 : 180/π = 5,729577951308232 x 10^1
  151A  db 00h,FCh,15h,70h,79h,63h,26h,79h,48h,97h   ; constante 1 : π/2 = 1,570796326794897 x 10^0
  1524  db FFh,FBh,78h,53h,98h,16h,33h,97h,44h,83h   ; constante 2 : π/4 = 7,853981633974483 x 10^-1
  152E  db FFh,FBh,43h,42h,94h,48h,19h,03h,25h,18h   ; constante 3 : log(e) = 4,342944819032518 x 10^-1
  1538  db 00h,FCh,31h,41h,59h,26h,53h,58h,98h,00h   ; constante 4 : π = 3,141592653589800 x 10^0
  1542  db FEh,FBh,17h,45h,32h,92h,51h,99h,43h,30h   ; constante 5 : π/180 = 1,745329251994330 x 10^-2
  154C  db 00h,FCh,23h,02h,58h,50h,92h,99h,40h,46h   ; constante 6 : ln(10) = 2,302585092994046 x 10^0

; Mantisses de 14 chiffres : 2π, π, π/4, π/2
  1556  db 62h,83h,18h,53h,07h,17h,96h   ; 2π : 6,2831853071796
  155D  db 31h,41h,59h,26h,53h,58h,98h   ; π : 3,1415926535898
  1564  db 78h,53h,98h,16h,33h,97h,45h   ; π/4 : 7,8539816339745
  156B  db 15h,70h,79h,63h,26h,79h,49h   ; π/2 : 1,5707963267949

L00_1572:      ; entrée système 4503h ; vient de 0A:4605, 0D:4503
  1572  cd6516         CALL 1665             
  1575  1100fc         LD DE,FC00            
  1578  3001           JR NC,157B            
  157A  eb             EX DE,HL              
L00_157B:      ; vient de 00:1578
  157B  b7             OR A                  
  157C  ed52           SBC HL,DE             
  157E  7c             LD A,H                
  157F  4f             LD C,A                
  1580  81             ADD A,C               
  1581  57             LD D,A                
  1582  7d             LD A,L                
  1583  cd4812         CALL 1248             
  1586  47             LD B,A                
  1587  7d             LD A,L                
  1588  e60f           AND 0F                
  158A  c600           ADD A,00              
  158C  27             DAA                   
  158D  1e16           LD E,16               
  158F  cda515         CALL 15A5             
  1592  41             LD B,C                
  1593  1e56           LD E,56               
  1595  cda515         CALL 15A5             
  1598  328bc0         LD (C08B),A           ; _OP1EXPL
  159B  7a             LD A,D                
  159C  fe0a           CP 0A                 
  159E  d2900e         JP NC,0E90            
  15A1  328ac0         LD (C08A),A           ; _OP1EXPM
  15A4  c9             RET                   

L00_15A5:      ; vient de 00:158F, 00:1595, 00:15A9, 00:15AC
  15A5  05             DEC B                 
  15A6  f8             RET M                 
  15A7  83             ADD A,E               
  15A8  27             DAA                   
  15A9  30fa           JR NC,15A5            
  15AB  14             INC D                 
  15AC  18f7           JR 15A5               

L00_15AE:      ; entrée système 4507h ; vient de 03:5BFA, 0A:5E30, 0D:4507
  15AE  eb             EX DE,HL              
  15AF  1a             LD A,(DE)             
  15B0  e60f           AND 0F                
  15B2  6f             LD L,A                
  15B3  2600           LD H,00               
  15B5  0e0a           LD C,0A               
  15B7  44             LD B,H                
  15B8  cdd015         CALL 15D0             
  15BB  1b             DEC DE                
  15BC  1a             LD A,(DE)             
  15BD  0e64           LD C,64               
  15BF  e60f           AND 0F                
  15C1  cdd415         CALL 15D4             
  15C4  01e803         LD BC,03E8            
  15C7  cdd015         CALL 15D0             
  15CA  eb             EX DE,HL              
  15CB  72             LD (HL),D             
  15CC  23             INC HL                
  15CD  73             LD (HL),E             
  15CE  7b             LD A,E                
  15CF  c9             RET                   

L00_15D0:      ; vient de 00:15B8, 00:15C7
  15D0  1a             LD A,(DE)             
  15D1  cd4812         CALL 1248             
L00_15D4:      ; vient de 00:15C1, 00:15D7
  15D4  3d             DEC A                 
  15D5  f8             RET M                 
  15D6  09             ADD HL,BC             
  15D7  18fb           JR 15D4               

L00_15D9:      ; entrée système 450Bh ; 14 références
  15D9  3a94c0         LD A,(C094)           ; _OP2
  15DC  e680           AND 80                
  15DE  c9             RET                   

L00_15DF:      ; entrée système 450Fh ; 40 références
  15DF  3a89c0         LD A,(C089)           ; _OP1
  15E2  e680           AND 80                
  15E4  c9             RET                   

L00_15E5:      ; entrée système 4513h ; 11 références
  15E5  2194c0         LD HL,C094            ; adresse de _OP2
  15E8  1803           JR 15ED               

L00_15EA:      ; entrée système 4517h ; 52 références
  15EA  2189c0         LD HL,C089            ; adresse de _OP1
L00_15ED:      ; vient de 00:15E8
  15ED  7e             LD A,(HL)             
  15EE  cbbe           RES 7,(HL)            
  15F0  c9             RET                   

L00_15F1:      ; entrée système 451Bh ; vient de 02:5B97, 05:43DF, 05:44B6, 05:6433, 0D:451B
  15F1  cdf415         CALL 15F4             
L00_15F4:      ; entrée système 451Fh ; 6 références
  15F4  cd6014         CALL 1460             
  15F7  c8             RET Z                 
  15F8  cdff15         CALL 15FF             
  15FB  ca2112         JP Z,1221             ; _OP1SET0
  15FE  c9             RET                   

L00_15FF:      ; entrée système 4523h ; 10 références
  15FF  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  1602  2b             DEC HL                
  1603  228ac0         LD (C08A),HL          ; _OP1EXPM
  1606  c9             RET                   

L00_1607:      ; OP1 = OP1 × 10 (exposant + 1), OVERFLOW au dépassement ; entrée système 4527h ; 15 références
  1607  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
L00_160A:      ; entrée système 452Bh ; vient de 04:612D, 0D:452B
  160A  34             INC (HL)              
  160B  c0             RET NZ                
  160C  23             INC HL                
  160D  34             INC (HL)              
  160E  c0             RET NZ                
  160F  c3900e         JP 0E90               

L00_1612:      ; entrée système 452Fh ; 46 références
  1612  3a89c0         LD A,(C089)           ; _OP1
  1615  e61f           AND 1F                
  1617  fe01           CP 01                 
  1619  f5             PUSH AF               
  161A  3821           JR C,163D             
  161C  2038           JR NZ,1656            
  161E  3a97c0         LD A,(C097)           ; _OP2M
  1621  b7             OR A                  
  1622  2008           JR NZ,162C            
  1624  3a94c0         LD A,(C094)           ; _OP2
  1627  e67f           AND 7F                
  1629  3294c0         LD (C094),A           ; _OP2
L00_162C:      ; vient de 00:1622
  162C  ed5b95c0       LD DE,(C095)          ; _OP2EXPM
  1630  cd5816         CALL 1658             
  1633  3808           JR C,163D             
  1635  cd1c12         CALL 121C             ; _OP2SET0
  1638  3e01           LD A,01               
  163A  3294c0         LD (C094),A           ; _OP2
L00_163D:      ; vient de 00:161A, 00:1633
  163D  3a8cc0         LD A,(C08C)           ; _OP1M
  1640  b7             OR A                  
  1641  2005           JR NZ,1648            
L00_1643:      ; vient de 00:1654
  1643  f1             POP AF                
  1644  3289c0         LD (C089),A           ; _OP1
  1647  c9             RET                   

L00_1648:      ; vient de 00:1641
  1648  ed5b8ac0       LD DE,(C08A)          ; _OP1EXPM
  164C  cd5816         CALL 1658             
  164F  3805           JR C,1656             
  1651  cd2112         CALL 1221             ; _OP1SET0
  1654  18ed           JR 1643               

L00_1656:      ; vient de 00:161C, 00:164F
  1656  f1             POP AF                
  1657  c9             RET                   

L00_1658:      ; vient de 00:1630, 00:164C
  1658  211800         LD HL,0018            
  165B  19             ADD HL,DE             
  165C  da900e         JP C,0E90             
  165F  2118f8         LD HL,F818            
  1662  ed52           SBC HL,DE             
  1664  c9             RET                   

L00_1665:      ; entrée système 4533h ; 20 références
  1665  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
L00_1668:      ; entrée système 4537h ; vient de 02:4178, 02:45AF, 0D:4537
  1668  7c             LD A,H                
  1669  fefc           CP FC                 
  166B  c9             RET                   

L00_166C:      ; entrée système 453Bh, 453Fh ; 11 références
  166C  2a8bc0         LD HL,(C08B)          ; _OP1EXPL
L00_166F:      ; entrée système 4543h ; vient de 0D:4543
  166F  2630           LD H,30               
  1671  112430         LD DE,3024            
  1674  b7             OR A                  
  1675  ed52           SBC HL,DE             
  1677  c9             RET                   

L00_1678:      ; entrée système 4547h ; 15 références
  1678  44             LD B,H                
  1679  2600           LD H,00               
  167B  54             LD D,H                
  167C  5c             LD E,H                
  167D  eb             EX DE,HL              
  167E  b7             OR A                  
L00_167F:      ; vient de 00:1681
  167F  ed5a           ADC HL,DE             
  1681  10fc           DJNZ 167F             
  1683  c9             RET                   

L00_1684:      ; entrée système 454Bh ; vient de 08:75EA, 0D:454B
  1684  21012e         LD HL,2E01            
  1687  1839           JR 16C2               

L00_1689:      ; entrée système 454Fh ; 11 références
  1689  218e16         LD HL,168E            
  168C  e7             RST 20                
  168D  c9             RET                   

  168E  db 04h,05h

  1690  db "PRegC"

L00_1695:      ; entrée système 4553h ; vient de 0D:4553
  1695  cdc90f         CALL 0FC9             
  1698  c8             RET Z                 
L00_1699:      ; entrée système 4557h ; 36 références
  1699  cdd10f         CALL 0FD1             
  169C  c8             RET Z                 
  169D  c3b00e         JP 0EB0               

L00_16A0:      ; entrée système 455Bh ; vient de 09:61E3, 0A:57B7, 0A:59F5, 0A:5A16, 0D:455B
  16A0  210121         LD HL,2101            
  16A3  181d           JR 16C2               

L00_16A5:      ; entrée système 455Fh ; 7 références
  16A5  210123         LD HL,2301            
  16A8  1818           JR 16C2               

L00_16AA:      ; entrée système 4563h ; 18 références
  16AA  210140         LD HL,4001            
  16AD  1813           JR 16C2               

L00_16AF:      ; entrée système 4567h ; 7 références
  16AF  21012a         LD HL,2A01            
  16B2  180e           JR 16C2               

L00_16B4:      ; met dans OP1 le nom de la variable θ ; entrée système 456Bh ; 11 références
  16B4  26c1           LD H,C1               
  16B6  2e01           LD L,01               
  16B8  1808           JR 16C2               

L00_16BA:      ; met dans OP1 le nom de la variable r ; entrée système 456Fh ; vient de 02:716B, 03:62BA, 04:4335, 04:5146, 0D:456F
  16BA  210172         LD HL,7201            
  16BD  1803           JR 16C2               

L00_16BF:      ; met dans OP1 le nom de la variable x ; entrée système 4573h ; 15 références
  16BF  210178         LD HL,7801            
L00_16C2:      ; 9 références
  16C2  228ac0         LD (C08A),HL          ; _OP1EXPM
  16C5  c9             RET                   

L00_16C6:      ; met dans OP1 le nom de la variable y ; entrée système 4577h ; vient de 03:62C0, 03:6782, 04:4A8A, 04:4ABF, 0D:4577
  16C6  210179         LD HL,7901            
  16C9  18f7           JR 16C2               

L00_16CB:      ; met dans OP1 le nom de la variable t ; entrée système 457Bh ; 9 références
  16CB  210174         LD HL,7401            
  16CE  18f2           JR 16C2               

L00_16D0:      ; entrée système 457Fh ; 16 références
  16D0  2a8dd2         LD HL,(D28D)          
  16D3  22dfc9         LD (C9DF),HL          
  16D6  c9             RET                   

L00_16D7:      ; entrée système 4583h ; 14 références
  16D7  cd6c16         CALL 166C             
  16DA  c0             RET NZ                
  16DB  d7             RST 10                
  16DC  cbfe           SET 7,(HL)            
  16DE  c9             RET                   

L00_16DF:      ; entrée système 4587h ; 6 références
  16DF  cf             RST 08                
L00_16E0:      ; entrée système 458Bh ; vient de 00:199B, 06:57E0, 0D:458B
  16E0  cd7c3d         CALL 3D7C             
  16E3  c8             RET Z                 
  16E4  cd823d         CALL 3D82             
  16E7  c8             RET Z                 
  16E8  cd883d         CALL 3D88             
  16EB  c9             RET                   

L00_16EC:      ; entrée système 458Fh ; 17 références
  16EC  d7             RST 10                
  16ED  dac00e         JP C,0EC0             
L00_16F0:      ; entrée système 4593h ; 13 références
  16F0  cb76           BIT 6,(HL)            
  16F2  c8             RET Z                 
  16F3  c3cc00         JP 00CC               

L00_16F6:      ; teste le bit 0 de (IY+0) : éléments complexes ; entrée système 4597h ; 63 références
  16F6  fdcb0046       BIT 0,(IY+0)          ; trigflags
  16FA  c9             RET                   

L00_16FB:      ; lève le bit 0 de (IY+0) : éléments complexes ; entrée système 459Bh ; 41 références
  16FB  fdcb00c6       SET 0,(IY+0)          ; trigflags
  16FF  c9             RET                   

L00_1700:      ; compare l'exposant de OP1 à celui de OP2 ; entrée système 459Fh ; vient de 00:1035, 02:45A6, 0A:404E, 0A:4DA8, 0D:459F
  1700  ed5b95c0       LD DE,(C095)          ; _OP2EXPM
  1704  1803           JR 1709               

L00_1706:      ; compare l'exposant de OP1 à 1 ; entrée système 45A3h ; vient de 0A:451C, 0A:48FF, 0D:45A3
  1706  1101fc         LD DE,FC01            
L00_1709:      ; entrée système 45A7h ; 9 références
  1709  b7             OR A                  
L00_170A:      ; entrée système 45ABh ; vient de 0A:4D9E, 0D:45AB
  170A  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  170D  ed52           SBC HL,DE             
  170F  c9             RET                   

L00_1710:      ; compare l'exposant de OP1 à -1 : retenue sous 0,1 ; entrée système 45AFh ; vient de 0A:4527, 0A:4938, 0A:4F33, 0D:45AF
  1710  11fffb         LD DE,FBFF            
  1713  18f4           JR 1709               

L00_1715:      ; entrée système 45B3h ; vient de 02:6CB1, 0D:45B3
  1715  110cfc         LD DE,FC0C            
  1718  18ef           JR 1709               

L00_171A:      ; entrée système 45B7h ; 22 références
  171A  cd0b00         CALL 000B             
  171D  cad50e         JP Z,0ED5             
  1720  c9             RET                   

L00_1721:      ; entrée système 45BBh ; 23 références
  1721  cdee00         CALL 00EE             
  1724  c2e90e         JP NZ,0EE9            
  1727  c9             RET                   

L00_1728:      ; teste le bit 5 de (IY+29h) ; entrée système 45BFh ; 15 références
  1728  fdcb1d6e       BIT 5,(IY+29)         
  172C  c9             RET                   

L00_172D:      ; baisse le bit 0 de (IY+0) : éléments réels ; entrée système 45C3h ; 21 références
  172D  fdcb0086       RES 0,(IY+0)          ; trigflags
  1731  c9             RET                   

L00_1732:      ; entrée système 45C7h ; vient de 00:1743, 08:6EF6, 0D:45C7
  1732  cddf15         CALL 15DF             
L00_1735:      ; vient de 00:173C, 00:1741
  1735  c8             RET Z                 
L00_1736:      ; vient de 00:174A
  1736  c39c0e         JP 0E9C               

L00_1739:      ; entrée système 45CBh ; vient de 08:65A4, 0D:45CB
  1739  cdd10f         CALL 0FD1             
  173C  18f7           JR 1735               

L00_173E:      ; entrée système 45CFh ; vient de 04:4230, 08:68C5, 0D:45CF
  173E  cd7614         CALL 1476             
  1741  18f2           JR 1735               

L00_1743:      ; entrée système 45D3h ; vient de 08:68C2, 08:6B76, 0A:5382, 0A:54A0, 0D:45D3
  1743  cd3217         CALL 1732             
L00_1746:      ; entrée système 45D7h ; vient de 08:4371, 08:6731, 08:6767, 0D:45D7
  1746  cd6014         CALL 1460             
  1749  c0             RET NZ                
  174A  18ea           JR 1736               

L00_174C:      ; Z si le type est une équation : 0Ah ou 14h ; entrée système 45DBh ; 13 références
  174C  e61f           AND 1F                
  174E  fe0a           CP 0A                 
  1750  c8             RET Z                 
  1751  fe14           CP 14                 
  1753  c9             RET                   

L00_1754:      ; entrée système 45DFh ; vient de 04:71E0, 04:7263, 08:507B, 0D:45DF
  1754  fd7e15         LD A,(IY+21)          
  1757  e603           AND 03                
  1759  fe01           CP 01                 
  175B  c9             RET                   

L00_175C:      ; entrée système 45E3h ; 62 références
  175C  cd8e3d         CALL 3D8E             
  175F  f7             RST 30                
  1760  c9             RET                   

L00_1761:      ; entrée système 45E7h ; 24 références
  1761  cf             RST 08                
  1762  f7             RST 30                
  1763  c9             RET                   

L00_1764:      ; entrée système 45EBh ; 27 références
  1764  cdef11         CALL 11EF             ; _OP2SET1
  1767  f7             RST 30                
  1768  c9             RET                   

L00_1769:      ; entrée système 45EFh ; vient de 07:5616, 0D:45EF
  1769  eb             EX DE,HL              
  176A  c5             PUSH BC               
  176B  0600           LD B,00               
  176D  0e01           LD C,01               
  176F  b7             OR A                  
  1770  ed4a           ADC HL,BC             
  1772  c1             POP BC                
  1773  ce00           ADC A,00              
  1775  eb             EX DE,HL              
  1776  c9             RET                   

L00_1777:      ; entrée système 45F3h ; 6 références
  1777  e5             PUSH HL               
  1778  60             LD H,B                
  1779  47             LD B,A                
  177A  7c             LD A,H                
  177B  eb             EX DE,HL              
  177C  d1             POP DE                
  177D  c9             RET                   

L00_177E:      ; entrée système 45F7h ; vient de 07:4B76, 07:560A, 0D:45F7
  177E  7e             LD A,(HL)             
  177F  23             INC HL                
  1780  5e             LD E,(HL)             
  1781  23             INC HL                
  1782  56             LD D,(HL)             
  1783  c9             RET                   

L00_1784:      ; entrée système 45FBh ; 44 références
  1784  46             LD B,(HL)             
  1785  23             INC HL                
  1786  5e             LD E,(HL)             
  1787  23             INC HL                
  1788  56             LD D,(HL)             
  1789  c9             RET                   

L00_178A:      ; entrée système 45FFh ; 31 références
  178A  7e             LD A,(HL)             
  178B  c5             PUSH BC               
  178C  23             INC HL                
  178D  4e             LD C,(HL)             
  178E  23             INC HL                
  178F  66             LD H,(HL)             
  1790  69             LD L,C                
  1791  c1             POP BC                
  1792  c9             RET                   

L00_1793:      ; entrée système 4603h ; vient de 0D:4603
  1793  77             LD (HL),A             
  1794  23             INC HL                
  1795  73             LD (HL),E             
  1796  23             INC HL                
  1797  72             LD (HL),D             
  1798  c9             RET                   

L00_1799:      ; entrée système 4607h, 5EF1h ; 61 références
  1799  70             LD (HL),B             
  179A  23             INC HL                
  179B  73             LD (HL),E             
  179C  23             INC HL                
  179D  72             LD (HL),D             
  179E  c9             RET                   

L00_179F:      ; entrée système 460Bh ; vient de 08:5117, 08:518B, 0D:460B
  179F  cd2522         CALL 2225             ; _RAM_PAGE_7
  17A2  2b             DEC HL                
  17A3  5e             LD E,(HL)             
  17A4  2b             DEC HL                
  17A5  56             LD D,(HL)             
  17A6  2b             DEC HL                
  17A7  7e             LD A,(HL)             
  17A8  eb             EX DE,HL              
  17A9  cd943d         CALL 3D94             
  17AC  c9             RET                   

L00_17AD:      ; entrée système 460Fh ; 8 références
  17AD  2a76d0         LD HL,(D076)          
  17B0  c32522         JP 2225               ; _RAM_PAGE_7

L00_17B3:      ; entrée système 4613h ; 6 références
  17B3  2189c0         LD HL,C089            ; adresse de _OP1
  17B6  1803           JR 17BB               

L00_17B8:      ; entrée système 4617h ; 10 références
  17B8  2194c0         LD HL,C094            ; adresse de _OP2
L00_17BB:      ; vient de 00:17B6
  17BB  e5             PUSH HL               
  17BC  f5             PUSH AF               
  17BD  cd2412         CALL 1224             
  17C0  f1             POP AF                
  17C1  cd3718         CALL 1837             
  17C4  e1             POP HL                
  17C5  23             INC HL                
  17C6  fe10           CP 10                 
  17C8  3005           JR NC,17CF            
  17CA  cd5012         CALL 1250             
  17CD  1801           JR 17D0               

L00_17CF:      ; vient de 00:17C8
  17CF  34             INC (HL)              
L00_17D0:      ; vient de 00:17CD
  17D0  23             INC HL                
  17D1  23             INC HL                
  17D2  77             LD (HL),A             
  17D3  c9             RET                   

L00_17D4:      ; entrée système 461Bh ; 27 références
  17D4  e5             PUSH HL               
  17D5  cd1c12         CALL 121C             ; _OP2SET0
  17D8  e1             POP HL                
  17D9  7c             LD A,H                
  17DA  b5             OR L                  
  17DB  c8             RET Z                 
  17DC  7d             LD A,L                
  17DD  e60f           AND 0F                
  17DF  c600           ADD A,00              
  17E1  27             DAA                   
  17E2  3299c0         LD (C099),A           ; _OP2+5
  17E5  7c             LD A,H                
  17E6  cd4812         CALL 1248             
  17E9  119640         LD DE,4096            
  17EC  cd1e18         CALL 181E             
  17EF  7c             LD A,H                
  17F0  e60f           AND 0F                
  17F2  115602         LD DE,0256            
  17F5  cd1e18         CALL 181E             
  17F8  7d             LD A,L                
  17F9  cd4812         CALL 1248             
  17FC  111600         LD DE,0016            
  17FF  cd1e18         CALL 181E             
  1802  2195c0         LD HL,C095            ; adresse de _OP2EXPM
  1805  3605           LD (HL),05            
L00_1807:      ; vient de 00:181C
  1807  3a97c0         LD A,(C097)           ; _OP2M
  180A  fe10           CP 10                 
  180C  d0             RET NC                
  180D  2199c0         LD HL,C099            ; adresse de _OP2+5
L00_1810:
  1810  af             XOR A                 
  1811  ed6f           RLD                   
  1813  2b             DEC HL                
  1814  ed6f           RLD                   
  1816  2b             DEC HL                
  1817  ed6f           RLD                   
  1819  2b             DEC HL                
  181A  2b             DEC HL                
  181B  35             DEC (HL)              
L00_181C:
  181C  18e9           JR 1807               

L00_181E:      ; vient de 00:17EC, 00:17F5, 00:17FF
  181E  c8             RET Z                 
  181F  e5             PUSH HL               
  1820  47             LD B,A                
L00_1821:      ; vient de 00:1833
  1821  2199c0         LD HL,C099            ; adresse de _OP2+5
  1824  7e             LD A,(HL)             
  1825  83             ADD A,E               
  1826  27             DAA                   
  1827  77             LD (HL),A             
  1828  2b             DEC HL                
  1829  7e             LD A,(HL)             
  182A  8a             ADC A,D               
  182B  27             DAA                   
  182C  77             LD (HL),A             
  182D  2b             DEC HL                
  182E  7e             LD A,(HL)             
  182F  ce00           ADC A,00              
  1831  27             DAA                   
  1832  77             LD (HL),A             
  1833  10ec           DJNZ 1821             
  1835  e1             POP HL                
  1836  c9             RET                   

L00_1837:      ; entrée système 461Fh ; vient de 00:17C1, 04:7090, 0D:461F
  1837  f5             PUSH AF               
  1838  cd4812         CALL 1248             
  183B  47             LD B,A                
  183C  f1             POP AF                
  183D  e60f           AND 0F                
  183F  04             INC B                 
  1840  c600           ADD A,00              
  1842  27             DAA                   
  1843  1803           JR 1848               

L00_1845:      ; vient de 00:1848
  1845  c616           ADD A,16              
  1847  27             DAA                   
L00_1848:      ; vient de 00:1843
  1848  10fb           DJNZ 1845             
  184A  c9             RET                   

L00_184B:      ; vient de 01:7F0A
  184B  3e0f           LD A,0F               
  184D  d305           OUT (05),A            ; écriture port 5 : page en 4000h
  184F  c30040         JP 4000               

L00_1852:      ; entrée système 4623h ; vient de 0A:5610, 0A:5721, 0A:5972, 0D:4623
  1852  af             XOR A                 
  1853  32adce         LD (CEAD),A           
  1856  c9             RET                   

L00_1857:      ; entrée système 4627h ; vient de 0A:58E1, 0D:4627
  1857  21adce         LD HL,CEAD            
  185A  46             LD B,(HL)             
  185B  3aacce         LD A,(CEAC)           
  185E  b8             CP B                  
  185F  2803           JR Z,1864             
  1861  34             INC (HL)              
  1862  1802           JR 1866               

L00_1864:      ; vient de 00:185F
  1864  3600           LD (HL),00            
L00_1866:      ; vient de 00:1862
  1866  78             LD A,B                
  1867  b7             OR A                  
  1868  2005           JR NZ,186F            
  186A  cda516         CALL 16A5             
  186D  d7             RST 10                
  186E  c9             RET                   

L00_186F:      ; entrée système 462Bh ; vient de 00:1868, 0A:5775, 0D:462B
  186F  212cce         LD HL,CE2C            
L00_1872:      ; vient de 00:187E
  1872  3d             DEC A                 
  1873  2004           JR NZ,1879            
  1875  eb             EX DE,HL              
  1876  0600           LD B,00               
  1878  c9             RET                   

L00_1879:      ; vient de 00:1873
  1879  5e             LD E,(HL)             
  187A  23             INC HL                
  187B  56             LD D,(HL)             
  187C  19             ADD HL,DE             
  187D  23             INC HL                
  187E  18f2           JR 1872               

_load_ram_ahl:      ; entrée système 462Fh ; 47 références
  1880  cd8818         CALL 1888             
  1883  c640           ADD A,40              
  1885  d306           OUT (06),A            ; écriture port 6 : page en 8000h
  1887  c9             RET                   

L00_1888:      ; entrée système 4633h ; 6 références
  1888  b7             OR A                  
  1889  c8             RET Z                 
  188A  fe02           CP 02                 
  188C  daa918         JP C,18A9             
  188F  7c             LD A,H                
  1890  fe40           CP 40                 
  1892  daa318         JP C,18A3             
  1895  fe80           CP 80                 
  1897  da9d18         JP C,189D             
  189A  3e07           LD A,07               
  189C  c9             RET                   

L00_189D:      ; vient de 00:1897
  189D  c640           ADD A,40              
  189F  67             LD H,A                
  18A0  3e06           LD A,06               
  18A2  c9             RET                   

L00_18A3:      ; vient de 00:1892
  18A3  c680           ADD A,80              
  18A5  67             LD H,A                
  18A6  3e05           LD A,05               
  18A8  c9             RET                   

L00_18A9:      ; vient de 00:188C
  18A9  7c             LD A,H                
  18AA  fe80           CP 80                 
  18AC  dabd18         JP C,18BD             
  18AF  fec0           CP C0                 
  18B1  daba18         JP C,18BA             
  18B4  c6c0           ADD A,C0              
  18B6  67             LD H,A                
  18B7  3e04           LD A,04               
  18B9  c9             RET                   

L00_18BA:      ; vient de 00:18B1
  18BA  3e03           LD A,03               
  18BC  c9             RET                   

L00_18BD:      ; vient de 00:18AC
  18BD  fe40           CP 40                 
  18BF  dac818         JP C,18C8             
  18C2  c640           ADD A,40              
  18C4  67             LD H,A                
  18C5  3e02           LD A,02               
  18C7  c9             RET                   

L00_18C8:      ; vient de 00:18BF
  18C8  c680           ADD A,80              
  18CA  67             LD H,A                
  18CB  3e01           LD A,01               
  18CD  c9             RET                   

_inc_ptr_ahl:      ; entrée système 4637h ; 157 références
  18CE  d5             PUSH DE               
  18CF  110100         LD DE,0001            
  18D2  19             ADD HL,DE             
  18D3  d1             POP DE                
  18D4  ce00           ADC A,00              
  18D6  c9             RET                   

_dec_ptr_ahl:      ; entrée système 463Bh ; 56 références
  18D7  d5             PUSH DE               
  18D8  110100         LD DE,0001            
  18DB  b7             OR A                  
  18DC  ed52           SBC HL,DE             
  18DE  de00           SBC A,00              
  18E0  d1             POP DE                
  18E1  c9             RET                   

_inc_ptr_bde:      ; entrée système 463Fh ; 60 références
  18E2  f5             PUSH AF               
  18E3  e5             PUSH HL               
  18E4  210100         LD HL,0001            
  18E7  19             ADD HL,DE             
  18E8  eb             EX DE,HL              
  18E9  e1             POP HL                
  18EA  3001           JR NC,18ED            
  18EC  04             INC B                 
L00_18ED:      ; vient de 00:18EA
  18ED  f1             POP AF                
  18EE  c9             RET                   

_dec_ptr_dbe:      ; entrée système 4643h ; 8 références
  18EF  eb             EX DE,HL              
  18F0  f5             PUSH AF               
  18F1  c5             PUSH BC               
  18F2  0600           LD B,00               
  18F4  0e01           LD C,01               
  18F6  b7             OR A                  
  18F7  ed42           SBC HL,BC             
  18F9  c1             POP BC                
  18FA  78             LD A,B                
  18FB  de00           SBC A,00              
  18FD  47             LD B,A                
  18FE  eb             EX DE,HL              
  18FF  f1             POP AF                
  1900  c9             RET                   

_SET_ABS_SRC_ADDR:      ; entrée système 4647h ; 118 références
  1901  3292c3         LD (C392),A           ; _ABS_SRC_ADDR
  1904  2293c3         LD (C393),HL          
  1907  c9             RET                   

L00_1908:      ; rend dans A et HL les trois octets rangés en D29Dh ; entrée système 464Bh ; 12 références
  1908  3a9dd2         LD A,(D29D)           
  190B  2a9ed2         LD HL,(D29E)          
  190E  c9             RET                   

_SET_MM_NUM_BYTES:      ; entrée système 464Fh ; 35 références
  190F  3298c3         LD (C398),A           ; _MM_NUM_BYTES
  1912  2299c3         LD (C399),HL          
  1915  c9             RET                   

L00_1916:      ; entrée système 4653h ; 11 références
  1916  218cc0         LD HL,C08C            ; adresse de _OP1M
  1919  7e             LD A,(HL)             
  191A  e6f0           AND F0                
  191C  2021           JR NZ,193F            
  191E  0e10           LD C,10               
L00_1920:      ; vient de 00:192B
  1920  0d             DEC C                 
  1921  ca2112         JP Z,1221             ; _OP1SET0
  1924  cd9d12         CALL 129D             
  1927  23             INC HL                
  1928  7e             LD A,(HL)             
  1929  e6f0           AND F0                
  192B  ca2019         JP Z,1920             
  192E  3e10           LD A,10               
  1930  91             SUB C                 
  1931  4f             LD C,A                
  1932  0600           LD B,00               
  1934  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  1937  ed42           SBC HL,BC             
  1939  da2112         JP C,1221             ; _OP1SET0
  193C  228ac0         LD (C08A),HL          ; _OP1EXPM
L00_193F:      ; entrée système 4657h ; 9 références
  193F  3a89c0         LD A,(C089)           ; _OP1
  1942  e680           AND 80                
  1944  3289c0         LD (C089),A           ; _OP1
  1947  2193c0         LD HL,C093            ; adresse de _OP1EXT
  194A  7e             LD A,(HL)             
  194B  3600           LD (HL),00            
  194D  2b             DEC HL                
  194E  c6b0           ADD A,B0              
  1950  d0             RET NC                
  1951  cd0f13         CALL 130F             
  1954  d0             RET NC                
  1955  23             INC HL                
  1956  3610           LD (HL),10            
  1958  c30716         JP 1607               

  195B  db A0h,10h,44h,31h,00h,60h,2Ah,10h,A0h,10h,2Ah,10h,2Fh,33h,74h,11h
  196B  db 4Ah,60h,2Ah,10h,2Fh,33h,74h,11h,4Ah,2Fh,33h,C1h,11h,4Ah,60h,10h
  197B  db 71h,10h

  197D  db "D180",0

  1982  db 71h,42h,11h

L00_1985:      ; entrée système 465Bh ; vient de 0D:465B
  1985  c1             POP BC                
  1986  c32112         JP 1221               ; _OP1SET0

  1989  db "/3x/3x"

  198F  db 11h

  1990  db "/3x/3x"

L00_1996:      ; rend les résultats statistiques périmés si OP1 désigne xStat, yStat ou fStat ; entrée système 465Fh ; 8 références
  1996  fdcb1d76       BIT 6,(IY+29)         
  199A  c8             RET Z                 
  199B  cde016         CALL 16E0             
  199E  c0             RET NZ                
L00_199F:      ; rend les résultats statistiques périmés : 0Bh dans les 32 cases, suppression de PRegC ; entrée système 4663h ; 7 références
  199F  fdcb1db6       RES 6,(IY+29)         
  19A3  3e0b           LD A,0B               
  19A5  2115c4         LD HL,C415            
  19A8  0620           LD B,20               
  19AA  110a00         LD DE,000A            
L00_19AD:      ; vient de 00:19AF
  19AD  77             LD (HL),A             
  19AE  19             ADD HL,DE             
  19AF  10fc           DJNZ 19AD             
  19B1  cd8916         CALL 1689             
  19B4  d7             RST 10                
  19B5  d40520         CALL NC,2005          ; _delvar
  19B8  cd9a3d         CALL 3D9A             
  19BB  d7             RST 10                
  19BC  d40520         CALL NC,2005          ; _delvar
  19BF  c9             RET                   

L00_19C0:      ; entrée système 4667h ; 16 références
  19C0  fdcb034e       BIT 1,(IY+3)          ; graphflags
  19C4  c9             RET                   

  19C5  db 03h

  19C6  db "eqn2"

  19CA  db 03h

  19CB  db "exp?",0

  19D0  db 03h,65h,78h,70h

  19D4  db 80h,63h,FCh,10h,00h,00h,00h,00h,00h,00h   ; nombre -1.0e99

  19DE  db 00h,63h,FCh,10h,00h,00h,00h,00h,00h,00h   ; nombre 1.0e99

L00_19E8:      ; octet de l'axe horizontal selon le format du champ ; entrée système 467Fh ; 10 références
  19E8  3aedc7         LD A,(C7ED)           
  19EB  fdcb1a56       BIT 2,(IY+26)         
  19EF  c0             RET NZ                
  19F0  fdcb1a76       BIT 6,(IY+26)         
  19F4  c0             RET NZ                
  19F5  3af0c7         LD A,(C7F0)           
  19F8  fdcb1a4e       BIT 1,(IY+26)         
  19FC  c0             RET NZ                
  19FD  3e00           LD A,00               
  19FF  c9             RET                   

L00_1A00:      ; octet de l'axe vertical selon le format du champ ; entrée système 4683h ; 9 références
  1A00  3aeec7         LD A,(C7EE)           
  1A03  fdcb1a56       BIT 2,(IY+26)         
  1A07  c0             RET NZ                
  1A08  fdcb1a76       BIT 6,(IY+26)         
  1A0C  c0             RET NZ                
  1A0D  3af1c7         LD A,(C7F1)           
  1A10  fdcb1a4e       BIT 1,(IY+26)         
  1A14  c0             RET NZ                
  1A15  3aefc7         LD A,(C7EF)           
  1A18  c9             RET                   

L00_1A19:      ; met dans OP1 le nom de l'image FldPic ; entrée système 4687h ; 6 références
  1A19  211e1a         LD HL,1A1E            
  1A1C  e7             RST 20                
  1A1D  c9             RET                   

  1A1E  db 11h,06h

  1A20  db "FldPic"

L00_1A26:      ; entrée système 468Bh ; 7 références
  1A26  cdf920         CALL 20F9             
  1A29  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  1A2C  c606           ADD A,06              
  1A2E  6f             LD L,A                
  1A2F  2600           LD H,00               
  1A31  19             ADD HL,DE             
  1A32  dac40e         JP C,0EC4             
  1A35  119cff         LD DE,FF9C            
  1A38  cd0701         CALL 0107             
  1A3B  d2c40e         JP NC,0EC4            
  1A3E  c9             RET                   

L00_1A3F:      ; entrée système 468Fh ; vient de 03:518C, 0D:468F
  1A3F  d7             RST 10                
  1A40  dac00e         JP C,0EC0             
L00_1A43:      ; entrée système 4693h ; vient de 03:5F8F, 08:6169, 0B:4998, 0B:51AE, 0D:4693
  1A43  cdb71a         CALL 1AB7             
  1A46  b7             OR A                  
  1A47  c8             RET Z                 
  1A48  3294c0         LD (C094),A           ; _OP2
  1A4B  cda03d         CALL 3DA0             
  1A4E  3a94c0         LD A,(C094)           ; _OP2
  1A51  f5             PUSH AF               
  1A52  df             RST 18                
  1A53  f1             POP AF                
  1A54  cda63d         CALL 3DA6             
  1A57  c1             POP BC                
  1A58  cd4421         CALL 2144             
  1A5B  ed4b93d2       LD BC,(D293)          
  1A5F  cd4421         CALL 2144             
  1A62  cdac3d         CALL 3DAC             
  1A65  cdb23d         CALL 3DB2             
  1A68  2a25ce         LD HL,(CE25)          
  1A6B  2b             DEC HL                
  1A6C  2225ce         LD (CE25),HL          
  1A6F  cd1a17         CALL 171A             
  1A72  cdb83d         CALL 3DB8             
  1A75  cdd10f         CALL 0FD1             
  1A78  fe04           CP 04                 
  1A7A  2805           JR Z,1A81             
  1A7C  fe05           CP 05                 
  1A7E  c2b00e         JP NZ,0EB0            
L00_1A81:      ; vient de 00:1A7A
  1A81  fdcb17ee       SET 5,(IY+23)         
  1A85  cd4f23         CALL 234F             
  1A88  df             RST 18                
  1A89  df             RST 18                
  1A8A  cd1e11         CALL 111E             ; _OP2TOOP1
  1A8D  cdbe3d         CALL 3DBE             
  1A90  cf             RST 08                
  1A91  fdcb17ae       RES 5,(IY+23)         
  1A95  cddb21         CALL 21DB             
  1A98  cd6c16         CALL 166C             
  1A9B  2003           JR NZ,1AA0            
  1A9D  d7             RST 10                
  1A9E  cbfe           SET 7,(HL)            
L00_1AA0:      ; vient de 00:1A9B
  1AA0  cdf321         CALL 21F3             
  1AA3  cd7121         CALL 2171             
  1AA6  ed4393d2       LD (D293),BC          
  1AAA  cd7121         CALL 2171             
  1AAD  c5             PUSH BC               
  1AAE  cddb21         CALL 21DB             
  1AB1  cdc43d         CALL 3DC4             
  1AB4  c31e11         JP 111E               ; _OP2TOOP1

L00_1AB7:      ; adresse du cinquième octet de l'entrée d'une variable (numéro d'équation attachée) ; 0 pour une variable temporaire ; entrée système 4697h ; 13 références
  1AB7  cd2522         CALL 2225             ; _RAM_PAGE_7
  1ABA  2b             DEC HL                
  1ABB  2b             DEC HL                
  1ABC  2b             DEC HL                
  1ABD  2b             DEC HL                
  1ABE  2b             DEC HL                
  1ABF  2b             DEC HL                
  1AC0  7e             LD A,(HL)             
  1AC1  fe24           CP 24                 
  1AC3  2002           JR NZ,1AC7            
  1AC5  af             XOR A                 
  1AC6  c9             RET                   

L00_1AC7:      ; vient de 00:1AC3
  1AC7  23             INC HL                
  1AC8  23             INC HL                
  1AC9  7e             LD A,(HL)             
  1ACA  c9             RET                   

L00_1ACB:      ; entrée système 469Bh ; vient de 04:500B, 0A:6177, 0D:469B
  1ACB  79             LD A,C                
  1ACC  fe40           CP 40                 
  1ACE  d0             RET NC                
  1ACF  fe06           CP 06                 
  1AD1  3f             CCF                   
  1AD2  d0             RET NC                
  1AD3  78             LD A,B                
  1AD4  fe7f           CP 7F                 
  1AD6  d0             RET NC                
  1AD7  fe00           CP 00                 
  1AD9  3f             CCF                   
  1ADA  c9             RET                   

  1ADB  cdca3d         CALL 3DCA             ; _clrLCD
  1ADE  210300         LD HL,0003            
  1AE1  220fc0         LD (C00F),HL          ; _curRow
  1AE4  21f91a         LD HL,1AF9            
  1AE7  cdd03d         CALL 3DD0             ; _puts
  1AEA  0605           LD B,05               
L00_1AEC:      ; vient de 00:1AF4 ; non atteint par le parcours
  1AEC  21ffff         LD HL,FFFF            
L00_1AEF:      ; vient de 00:1AF2 ; non atteint par le parcours
  1AEF  2b             DEC HL                
  1AF0  7c             LD A,H                
  1AF1  b5             OR L                  
  1AF2  20fb           JR NZ,1AEF            
  1AF4  10f6           DJNZ 1AEC             
  1AF6  c36e05         JP 056E               

; Message de la routine 1ADBh, que rien n'appelle
  1AF9  db "Willy DO BE DO BE DO",00h

L00_1B0E:      ; reconnaît un nom d'équation des graphes dans OP1 (r, Q, x, y...) ; entrée système 469Fh ; 8 références
  1B0E  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
L00_1B11:      ; entrée système 46A3h ; vient de 00:1CF9, 0D:46A3
  1B11  46             LD B,(HL)             
  1B12  23             INC HL                
  1B13  7e             LD A,(HL)             
  1B14  23             INC HL                
  1B15  fe72           CP 72                 
  1B17  2811           JR Z,1B2A             
  1B19  fe51           CP 51                 
  1B1B  2827           JR Z,1B44             
  1B1D  fe78           CP 78                 
  1B1F  282f           JR Z,1B50             
  1B21  fe79           CP 79                 
  1B23  2029           JR NZ,1B4E            
  1B25  7e             LD A,(HL)             
  1B26  fe74           CP 74                 
  1B28  2826           JR Z,1B50             
L00_1B2A:      ; vient de 00:1B17
  1B2A  78             LD A,B                
L00_1B2B:      ; vient de 00:1B4C
  1B2B  3d             DEC A                 
  1B2C  2820           JR Z,1B4E             
  1B2E  fe03           CP 03                 
  1B30  d0             RET NC                
  1B31  47             LD B,A                
  1B32  7e             LD A,(HL)             
  1B33  fe30           CP 30                 
  1B35  2817           JR Z,1B4E             
L00_1B37:      ; vient de 00:1B40
  1B37  fe30           CP 30                 
  1B39  3813           JR C,1B4E             
  1B3B  fe3a           CP 3A                 
  1B3D  d0             RET NC                
  1B3E  23             INC HL                
  1B3F  7e             LD A,(HL)             
  1B40  10f5           DJNZ 1B37             
  1B42  37             SCF                   
  1B43  c9             RET                   

L00_1B44:      ; vient de 00:1B1B
  1B44  7e             LD A,(HL)             
  1B45  fe27           CP 27                 
  1B47  2005           JR NZ,1B4E            
L00_1B49:      ; vient de 00:1B55
  1B49  23             INC HL                
  1B4A  78             LD A,B                
  1B4B  3d             DEC A                 
  1B4C  20dd           JR NZ,1B2B            
L00_1B4E:      ; 6 références
  1B4E  b7             OR A                  
  1B4F  c9             RET                   

L00_1B50:      ; vient de 00:1B1F, 00:1B28
  1B50  7e             LD A,(HL)             
  1B51  fe74           CP 74                 
  1B53  20f9           JR NZ,1B4E            
  1B55  18f2           JR 1B49               

  1B57  db 00h,FFh,FBh,50h,00h,00h,00h,00h,00h,00h   ; nombre 5.0e-1

  1B61  db 00h

L00_1B62:      ; le programme peut-il s'ouvrir dans l'éditeur ? Z (refus) pour un assembleur compilé, 8Eh 28h ou 8Eh 29h ; entrée système 46ABh ; vient de 06:58A4, 06:5D64, 09:635E, 0D:46AB
  1B62  e5             PUSH HL               
  1B63  d5             PUSH DE               
  1B64  c5             PUSH BC               
  1B65  f5             PUSH AF               
  1B66  eb             EX DE,HL              
  1B67  78             LD A,B                
  1B68  cd943d         CALL 3D94             
  1B6B  7a             LD A,D                
  1B6C  b3             OR E                  
  1B6D  2830           JR Z,1B9F             
  1B6F  78             LD A,B                
  1B70  e5             PUSH HL               
  1B71  f5             PUSH AF               
  1B72  cd211c         CALL 1C21             ; _GETB_AHL
  1B75  b7             OR A                  
  1B76  201a           JR NZ,1B92            
  1B78  1b             DEC DE                
  1B79  0e01           LD C,01               
  1B7B  7a             LD A,D                
  1B7C  b3             OR E                  
  1B7D  280f           JR Z,1B8E             
  1B7F  f1             POP AF                
  1B80  e1             POP HL                
  1B81  cdce18         CALL 18CE             ; _inc_ptr_ahl
  1B84  e5             PUSH HL               
  1B85  f5             PUSH AF               
  1B86  cd211c         CALL 1C21             ; _GETB_AHL
  1B89  b7             OR A                  
  1B8A  0e00           LD C,00               
  1B8C  2004           JR NZ,1B92            
L00_1B8E:      ; vient de 00:1B7D
  1B8E  f1             POP AF                
  1B8F  e1             POP HL                
  1B90  180f           JR 1BA1               

L00_1B92:      ; vient de 00:1B76, 00:1B8C
  1B92  f1             POP AF                
  1B93  e1             POP HL                
  1B94  cda81b         CALL 1BA8             
  1B97  cb41           BIT 0,C               
  1B99  2006           JR NZ,1BA1            
  1B9B  fe27           CP 27                 
  1B9D  2002           JR NZ,1BA1            
L00_1B9F:      ; vient de 00:1B6D
  1B9F  0e01           LD C,01               
L00_1BA1:      ; vient de 00:1B90, 00:1B99, 00:1B9D
  1BA1  f1             POP AF                
  1BA2  cb41           BIT 0,C               
  1BA4  c1             POP BC                
  1BA5  d1             POP DE                
  1BA6  e1             POP HL                
  1BA7  c9             RET                   

L00_1BA8:      ; C = 0 si les données commencent par 8Eh 27h, 28h ou 29h (programme assembleur) ; A = second octet ; entrée système 46AFh ; vient de 00:1B94, 0D:46AF, 0D:5810
  1BA8  e5             PUSH HL               
  1BA9  210100         LD HL,0001            
  1BAC  cd0701         CALL 0107             
  1BAF  e1             POP HL                
  1BB0  3014           JR NC,1BC6            
  1BB2  cd943d         CALL 3D94             
  1BB5  0e00           LD C,00               
  1BB7  7b             LD A,E                
  1BB8  fe8e           CP 8E                 
  1BBA  200a           JR NZ,1BC6            
  1BBC  7a             LD A,D                
  1BBD  fe28           CP 28                 
  1BBF  c8             RET Z                 
  1BC0  fe29           CP 29                 
  1BC2  c8             RET Z                 
  1BC3  fe27           CP 27                 
  1BC5  c8             RET Z                 
L00_1BC6:      ; vient de 00:1BB0, 00:1BBA
  1BC6  0e01           LD C,01               
  1BC8  c9             RET                   

L00_1BC9:      ; saute un jeton d'application (8Eh 32h) dans le texte d'un programme ; entrée système 46B3h ; vient de 03:4261, 03:78AB, 03:7A34, 0D:46B3
  1BC9  78             LD A,B                
  1BCA  eb             EX DE,HL              
  1BCB  cdce18         CALL 18CE             ; _inc_ptr_ahl
  1BCE  cdce18         CALL 18CE             ; _inc_ptr_ahl
  1BD1  cdce18         CALL 18CE             ; _inc_ptr_ahl
  1BD4  f5             PUSH AF               
  1BD5  e5             PUSH HL               
  1BD6  cd211c         CALL 1C21             ; _GETB_AHL
  1BD9  5f             LD E,A                
  1BDA  1600           LD D,00               
  1BDC  e1             POP HL                
  1BDD  f1             POP AF                
  1BDE  19             ADD HL,DE             
  1BDF  ce00           ADC A,00              
  1BE1  cdd63d         CALL 3DD6             
  1BE4  c9             RET                   

L00_1BE5:      ; saute à l'entrée de la table HL choisie par le numéro de fonction (D623h) ; entrée système 46B7h ; vient de 01:681A, 03:7CD0, 04:6DCB, 09:541C, 0D:46B7
  1BE5  d5             PUSH DE               
  1BE6  c5             PUSH BC               
  1BE7  f5             PUSH AF               
  1BE8  3a23d6         LD A,(D623)           
  1BEB  87             ADD A,A               
  1BEC  1600           LD D,00               
  1BEE  5f             LD E,A                
  1BEF  19             ADD HL,DE             
  1BF0  cd3300         CALL 0033             
  1BF3  f1             POP AF                
  1BF4  c1             POP BC                
  1BF5  d1             POP DE                
  1BF6  e3             EX (SP),HL            
  1BF7  c9             RET                   

L00_1BF8:      ; rend dans AHL la mémoire libre : bas de la table des variables (D29Ah) moins fin des données (D29Dh), moins 2 ; entrée système 46BBh ; vient de 00:1DA7, 09:531F, 09:632B, 0A:6792, 0D:46BB
  1BF8  3a9ad2         LD A,(D29A)           
  1BFB  2a9bd2         LD HL,(D29B)          
  1BFE  cdd718         CALL 18D7             ; _dec_ptr_ahl
  1C01  cdd718         CALL 18D7             ; _dec_ptr_ahl
  1C04  ed5b9ed2       LD DE,(D29E)          
  1C08  ed52           SBC HL,DE             
  1C0A  eb             EX DE,HL              
  1C0B  219dd2         LD HL,D29D            
  1C0E  9e             SBC A,(HL)            
  1C0F  3005           JR NC,1C16            
  1C11  3e00           LD A,00               
  1C13  67             LD H,A                
  1C14  6f             LD L,A                
  1C15  c9             RET                   

L00_1C16:      ; vient de 00:1C0F
  1C16  eb             EX DE,HL              
  1C17  cdce18         CALL 18CE             ; _inc_ptr_ahl
  1C1A  c9             RET                   

_dec_ptr_ade:      ; entrée système 46BFh ; vient de 00:1D24, 00:1D4D, 0D:46BF
  1C1B  eb             EX DE,HL              
  1C1C  cdd718         CALL 18D7             ; _dec_ptr_ahl
  1C1F  eb             EX DE,HL              
  1C20  c9             RET                   

_GETB_AHL:      ; entrée système 46C3h ; 118 références
  1C21  cd8018         CALL 1880             ; _load_ram_ahl
  1C24  7e             LD A,(HL)             
  1C25  c9             RET                   

L00_1C26:      ; entrée système 46C7h ; 23 références
  1C26  e5             PUSH HL               
  1C27  b7             OR A                  
  1C28  ed52           SBC HL,DE             
  1C2A  f5             PUSH AF               
  1C2B  67             LD H,A                
  1C2C  98             SBC A,B               
  1C2D  2804           JR Z,1C33             
  1C2F  7c             LD A,H                
  1C30  e1             POP HL                
  1C31  e1             POP HL                
  1C32  c9             RET                   

L00_1C33:      ; vient de 00:1C2D
  1C33  f1             POP AF                
  1C34  2803           JR Z,1C39             
  1C36  f601           OR 01                 
  1C38  7c             LD A,H                
L00_1C39:      ; vient de 00:1C34
  1C39  e1             POP HL                
  1C3A  c9             RET                   

_FINDSYM:      ; entrée système 46CBh ; vient de 00:0010, 02:63AC, 09:4CC4, 09:514B, 0D:46CB
  1C3B  cd2522         CALL 2225             ; _RAM_PAGE_7
  1C3E  2a98d2         LD HL,(D298)          
  1C41  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  1C44  fe24           CP 24                 
  1C46  2006           JR NZ,1C4E            
  1C48  ed5b9bd2       LD DE,(D29B)          
  1C4C  1804           JR 1C52               

L00_1C4E:      ; vient de 00:1C46
  1C4E  eb             EX DE,HL              
  1C4F  21ffbf         LD HL,BFFF            
L00_1C52:      ; vient de 00:1C4C
  1C52  13             INC DE                
  1C53  af             XOR A                 
  1C54  47             LD B,A                
  1C55  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  1C58  0e05           LD C,05               
  1C5A  ed42           SBC HL,BC             
  1C5C  d8             RET C                 
L00_1C5D:      ; vient de 00:1C6E, 00:1CA0
  1C5D  ed52           SBC HL,DE             
  1C5F  d8             RET C                 
  1C60  19             ADD HL,DE             
  1C61  be             CP (HL)               
  1C62  280c           JR Z,1C70             
  1C64  f5             PUSH AF               
  1C65  7e             LD A,(HL)             
  1C66  c606           ADD A,06              
  1C68  4f             LD C,A                
  1C69  f1             POP AF                
  1C6A  b7             OR A                  
  1C6B  ed42           SBC HL,BC             
  1C6D  d8             RET C                 
  1C6E  18ed           JR 1C5D               

L00_1C70:      ; vient de 00:1C62
  1C70  4f             LD C,A                
  1C71  d5             PUSH DE               
  1C72  118ac0         LD DE,C08A            ; adresse de _OP1EXPM
  1C75  e5             PUSH HL               
L00_1C76:      ; vient de 00:1C7D
  1C76  2b             DEC HL                
  1C77  13             INC DE                
  1C78  1a             LD A,(DE)             
  1C79  be             CP (HL)               
  1C7A  2017           JR NZ,1C93            
  1C7C  0d             DEC C                 
  1C7D  c2761c         JP NZ,1C76            
  1C80  e1             POP HL                
  1C81  d1             POP DE                
  1C82  23             INC HL                
  1C83  7e             LD A,(HL)             
  1C84  3293c0         LD (C093),A           ; _OP1EXT
  1C87  23             INC HL                
  1C88  46             LD B,(HL)             
  1C89  23             INC HL                
  1C8A  56             LD D,(HL)             
  1C8B  23             INC HL                
  1C8C  5e             LD E,(HL)             
  1C8D  23             INC HL                
  1C8E  7e             LD A,(HL)             
  1C8F  3289c0         LD (C089),A           ; _OP1
  1C92  c9             RET                   

L00_1C93:      ; vient de 00:1C7A
  1C93  e1             POP HL                
  1C94  d1             POP DE                
  1C95  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  1C98  c606           ADD A,06              
  1C9A  4f             LD C,A                
  1C9B  d606           SUB 06                
  1C9D  ed42           SBC HL,BC             
  1C9F  d8             RET C                 
  1CA0  18bb           JR 1C5D               

L00_1CA2:      ; vient de 00:1EAD
  1CA2  cd2522         CALL 2225             ; _RAM_PAGE_7
  1CA5  3a8ec0         LD A,(C08E)           ; _OP1+5
  1CA8  c606           ADD A,06              
  1CAA  4f             LD C,A                
  1CAB  0600           LD B,00               
  1CAD  2a9bd2         LD HL,(D29B)          
  1CB0  3a8fc0         LD A,(C08F)           ; _OP1+6
  1CB3  fe24           CP 24                 
  1CB5  280a           JR Z,1CC1             
  1CB7  2a98d2         LD HL,(D298)          
  1CBA  b7             OR A                  
  1CBB  ed42           SBC HL,BC             
  1CBD  2298d2         LD (D298),HL          
  1CC0  09             ADD HL,BC             
L00_1CC1:      ; vient de 00:1CB5
  1CC1  ed5b9bd2       LD DE,(D29B)          
  1CC5  e5             PUSH HL               
  1CC6  ed52           SBC HL,DE             
  1CC8  f5             PUSH AF               
  1CC9  e5             PUSH HL               
  1CCA  eb             EX DE,HL              
  1CCB  ed42           SBC HL,BC             
  1CCD  229bd2         LD (D29B),HL          
  1CD0  23             INC HL                
  1CD1  54             LD D,H                
  1CD2  5d             LD E,L                
  1CD3  09             ADD HL,BC             
  1CD4  c1             POP BC                
  1CD5  f1             POP AF                
  1CD6  2802           JR Z,1CDA             
  1CD8  edb0           LDIR                  
L00_1CDA:      ; vient de 00:1CD6
  1CDA  d1             POP DE                
  1CDB  d5             PUSH DE               
  1CDC  3a8ec0         LD A,(C08E)           ; _OP1+5
  1CDF  c606           ADD A,06              
  1CE1  47             LD B,A                
  1CE2  f5             PUSH AF               
  1CE3  2189c0         LD HL,C089            ; adresse de _OP1
L00_1CE6:      ; vient de 00:1CEA
  1CE6  7e             LD A,(HL)             
  1CE7  12             LD (DE),A             
  1CE8  23             INC HL                
  1CE9  1b             DEC DE                
  1CEA  10fa           DJNZ 1CE6             
  1CEC  f1             POP AF                
  1CED  4f             LD C,A                
  1CEE  3a8fc0         LD A,(C08F)           ; _OP1+6
  1CF1  fe24           CP 24                 
  1CF3  282a           JR Z,1D1F             
  1CF5  c5             PUSH BC               
  1CF6  218ec0         LD HL,C08E            ; adresse de _OP1+5
  1CF9  cd111b         CALL 1B11             
  1CFC  c1             POP BC                
  1CFD  380b           JR C,1D0A             
  1CFF  3a8fc0         LD A,(C08F)           ; _OP1+6
  1D02  fe21           CP 21                 
  1D04  2804           JR Z,1D0A             
  1D06  fe23           CP 23                 
  1D08  200c           JR NZ,1D16            
L00_1D0A:      ; vient de 00:1CFD, 00:1D04
  1D0A  3a8cc0         LD A,(C08C)           ; _OP1M
  1D0D  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  1D10  32a0d2         LD (D2A0),A           
  1D13  22a1d2         LD (D2A1),HL          
L00_1D16:      ; vient de 00:1D08
  1D16  cd2124         CALL 2421             
  1D19  d1             POP DE                
  1D1A  d5             PUSH DE               
  1D1B  13             INC DE                
L00_1D1C:
  1D1C  cd223d         CALL 3D22             
L00_1D1F:      ; vient de 00:1CF3
  1D1F  e1             POP HL                
  1D20  c9             RET                   

L00_1D21:      ; vient de 00:1D3D
  1D21  f5             PUSH AF               
  1D22  e5             PUSH HL               
  1D23  eb             EX DE,HL              
  1D24  cd1b1c         CALL 1C1B             ; _dec_ptr_ade
  1D27  cd2124         CALL 2421             
  1D2A  cd3524         CALL 2435             
  1D2D  cd283d         CALL 3D28             
  1D30  cd2e3d         CALL 3D2E             
  1D33  78             LD A,B                
  1D34  cd343d         CALL 3D34             
  1D37  d1             POP DE                
  1D38  f1             POP AF                
  1D39  c9             RET                   

L00_1D3A:      ; vient de 00:1E8D
  1D3A  cd0819         CALL 1908             
  1D3D  28e2           JR Z,1D21             
  1D3F  c5             PUSH BC               
  1D40  e1             POP HL                
  1D41  3aa0d2         LD A,(D2A0)           
  1D44  ed5ba1d2       LD DE,(D2A1)          
L00_1D48:      ; entrée système 46CFh ; 12 références
  1D48  cd561d         CALL 1D56             
  1D4B  f5             PUSH AF               
  1D4C  d5             PUSH DE               
  1D4D  cd1b1c         CALL 1C1B             ; _dec_ptr_ade
  1D50  cdee20         CALL 20EE             
  1D53  d1             POP DE                
  1D54  f1             POP AF                
  1D55  c9             RET                   

L00_1D56:      ; entrée système 46D3h ; vient de 00:1D48, 07:412E, 0D:46D3
  1D56  d5             PUSH DE               
  1D57  f5             PUSH AF               
  1D58  e5             PUSH HL               
  1D59  c1             POP BC                
  1D5A  cd0819         CALL 1908             
  1D5D  cdd718         CALL 18D7             ; _dec_ptr_ahl
  1D60  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  1D63  b7             OR A                  
  1D64  09             ADD HL,BC             
  1D65  ce00           ADC A,00              
  1D67  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  1D6A  ed42           SBC HL,BC             
  1D6C  de00           SBC A,00              
  1D6E  cdce18         CALL 18CE             ; _inc_ptr_ahl
  1D71  b7             OR A                  
  1D72  ed52           SBC HL,DE             
  1D74  d1             POP DE                
  1D75  d5             PUSH DE               
  1D76  9a             SBC A,D               
  1D77  57             LD D,A                
  1D78  b4             OR H                  
  1D79  b5             OR L                  
  1D7A  7a             LD A,D                
  1D7B  2808           JR Z,1D85             
  1D7D  c5             PUSH BC               
  1D7E  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  1D81  cd403d         CALL 3D40             ; _mm_lddr
  1D84  c1             POP BC                
L00_1D85:      ; vient de 00:1D7B
  1D85  f1             POP AF                
  1D86  d1             POP DE                
  1D87  c9             RET                   

L00_1D88:      ; entrée système 46D7h ; 24 références
  1D88  af             XOR A                 
  1D89  2600           LD H,00               
  1D8B  2e00           LD L,00               
  1D8D  2293d2         LD (D293),HL          
  1D90  2295d2         LD (D295),HL          
  1D93  2188d2         LD HL,D288            
  1D96  119dd2         LD DE,D29D            
  1D99  cd3411         CALL 1134             ; _MOV3B
  1D9C  2197d2         LD HL,D297            
  1D9F  119ad2         LD DE,D29A            
  1DA2  c33411         JP 1134               ; _MOV3B

L00_1DA5:      ; entrée système 46DBh ; 6 références
  1DA5  eb             EX DE,HL              
L00_1DA6:      ; vient de 00:1DD6
  1DA6  d5             PUSH DE               
  1DA7  cdf81b         CALL 1BF8             
  1DAA  d1             POP DE                
  1DAB  b7             OR A                  
  1DAC  ed52           SBC HL,DE             
  1DAE  de00           SBC A,00              
  1DB0  d0             RET NC                
  1DB1  d5             PUSH DE               
  1DB2  2a98d2         LD HL,(D298)          
  1DB5  ed4b9bd2       LD BC,(D29B)          
  1DB9  03             INC BC                
  1DBA  1600           LD D,00               
L00_1DBC:      ; vient de 00:1DE1
  1DBC  cd2522         CALL 2225             ; _RAM_PAGE_7
  1DBF  af             XOR A                 
  1DC0  ed42           SBC HL,BC             
  1DC2  381f           JR C,1DE3             
  1DC4  09             ADD HL,BC             
  1DC5  cb7e           BIT 7,(HL)            
  1DC7  280f           JR Z,1DD8             
  1DC9  2b             DEC HL                
  1DCA  5e             LD E,(HL)             
  1DCB  2b             DEC HL                
  1DCC  56             LD D,(HL)             
  1DCD  2b             DEC HL                
  1DCE  46             LD B,(HL)             
  1DCF  23             INC HL                
  1DD0  23             INC HL                
  1DD1  23             INC HL                
  1DD2  cd0520         CALL 2005             ; _delvar
  1DD5  d1             POP DE                
  1DD6  18ce           JR 1DA6               

L00_1DD8:      ; vient de 00:1DC7
  1DD8  2b             DEC HL                
  1DD9  2b             DEC HL                
  1DDA  2b             DEC HL                
  1DDB  2b             DEC HL                
  1DDC  2b             DEC HL                
  1DDD  5e             LD E,(HL)             
  1DDE  1c             INC E                 
  1DDF  ed52           SBC HL,DE             
  1DE1  18d9           JR 1DBC               

L00_1DE3:      ; vient de 00:1DC2
  1DE3  d1             POP DE                
  1DE4  c9             RET                   

L00_1DE5:      ; fabrique en OP1 un nom de variable temporaire : $ suivi du compteur D293h, augmenté de 1 ; 8 références
  1DE5  e5             PUSH HL               
  1DE6  f5             PUSH AF               
  1DE7  2a93d2         LD HL,(D293)          
  1DEA  228cc0         LD (C08C),HL          ; _OP1M
  1DED  23             INC HL                
  1DEE  7c             LD A,H                
  1DEF  b5             OR L                  
  1DF0  cac40e         JP Z,0EC4             
  1DF3  2293d2         LD (D293),HL          
  1DF6  2624           LD H,24               
  1DF8  2e03           LD L,03               
  1DFA  228ac0         LD (C08A),HL          ; _OP1EXPM
  1DFD  d7             RST 10                
  1DFE  3004           JR NC,1E04            
  1E00  f1             POP AF                
  1E01  e1             POP HL                
  1E02  b7             OR A                  
  1E03  c9             RET                   

L00_1E04:      ; entrée système 46DFh ; vient de 00:1DFE, 0D:46DF
  1E04  cbbe           RES 7,(HL)            
  1E06  eb             EX DE,HL              
  1E07  cd0021         CALL 2100             
  1E0A  cd463d         CALL 3D46             
  1E0D  f1             POP AF                
  1E0E  c1             POP BC                
  1E0F  f5             PUSH AF               
  1E10  c5             PUSH BC               
  1E11  d5             PUSH DE               
  1E12  cdf920         CALL 20F9             
  1E15  e1             POP HL                
  1E16  ed52           SBC HL,DE             
  1E18  302f           JR NC,1E49            
  1E1A  19             ADD HL,DE             
  1E1B  eb             EX DE,HL              
  1E1C  b7             OR A                  
  1E1D  ed52           SBC HL,DE             
  1E1F  cd1a24         CALL 241A             
  1E22  cd4c3d         CALL 3D4C             
  1E25  cdce18         CALL 18CE             ; _inc_ptr_ahl
  1E28  eb             EX DE,HL              
  1E29  cd481d         CALL 1D48             
L00_1E2C:      ; vient de 00:1E49, 00:1E55
  1E2C  cd4c3d         CALL 3D4C             
  1E2F  d1             POP DE                
  1E30  cd523d         CALL 3D52             
  1E33  cd8018         CALL 1880             ; _load_ram_ahl
  1E36  f1             POP AF                
  1E37  f5             PUSH AF               
  1E38  e601           AND 01                
  1E3A  77             LD (HL),A             
  1E3B  cd7e10         CALL 107E             ; _OP1TOOP4
  1E3E  d7             RST 10                
  1E3F  f1             POP AF                
  1E40  77             LD (HL),A             
  1E41  32aac0         LD (C0AA),A           ; _OP4
  1E44  e3             EX (SP),HL            
  1E45  e1             POP HL                
  1E46  c32522         JP 2225               ; _RAM_PAGE_7

L00_1E49:      ; vient de 00:1E18
  1E49  28e1           JR Z,1E2C             
  1E4B  eb             EX DE,HL              
  1E4C  cd4c3d         CALL 3D4C             
  1E4F  cdce18         CALL 18CE             ; _inc_ptr_ahl
  1E52  cd7c20         CALL 207C             
  1E55  18d5           JR 1E2C               

L00_1E57:      ; entrée système 46E3h ; vient de 00:1E7E, 09:44B4, 09:44CE, 0D:46E3
  1E57  e5             PUSH HL               
  1E58  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  1E5B  c608           ADD A,08              
  1E5D  4f             LD C,A                
  1E5E  0600           LD B,00               
  1E60  09             ADD HL,BC             
  1E61  cda51d         CALL 1DA5             
  1E64  c1             POP BC                
  1E65  c9             RET                   

L00_1E66:      ; vient de 00:1EE3, 00:1F1B
  1E66  cdbd0f         CALL 0FBD             
L00_1E69:      ; vient de 00:1E70, 00:1E81
  1E69  dac40e         JP C,0EC4             
L00_1E6C:      ; vient de 00:1F68
  1E6C  110200         LD DE,0002            
  1E6F  19             ADD HL,DE             
  1E70  38f7           JR C,1E69             
L00_1E72:      ; vient de 00:1EC4, 00:1ED3
  1E72  119cff         LD DE,FF9C            
  1E75  cd0701         CALL 0107             
  1E78  d2c40e         JP NC,0EC4            
  1E7B  3289c0         LD (C089),A           ; _OP1
  1E7E  cd571e         CALL 1E57             
  1E81  38e6           JR C,1E69             
L00_1E83:      ; entrée système 46E7h ; vient de 09:450F, 0D:46E7
  1E83  ed5b95c0       LD DE,(C095)          ; _OP2EXPM
  1E87  d5             PUSH DE               
  1E88  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  1E8B  fe24           CP 24                 
  1E8D  cd3a1d         CALL 1D3A             
  1E90  f5             PUSH AF               
  1E91  d5             PUSH DE               
  1E92  cd7e10         CALL 107E             ; _OP1TOOP4
  1E95  1196c0         LD DE,C096            ; adresse de _OP2EXPL
  1E98  2192c0         LD HL,C092            ; adresse de _OP1+9
  1E9B  010900         LD BC,0009            
  1E9E  edb8           LDDR                  
  1EA0  d1             POP DE                
  1EA1  ed538ac0       LD (C08A),DE          ; _OP1EXPM
  1EA5  f1             POP AF                
  1EA6  328cc0         LD (C08C),A           ; _OP1M
  1EA9  af             XOR A                 
  1EAA  328dc0         LD (C08D),A           ; _OP1+4
  1EAD  cda21c         CALL 1CA2             
  1EB0  d1             POP DE                
  1EB1  ed5395c0       LD (C095),DE          ; _OP2EXPM
  1EB5  ed5b8ac0       LD DE,(C08A)          ; _OP1EXPM
  1EB9  3a8cc0         LD A,(C08C)           ; _OP1M
  1EBC  47             LD B,A                
  1EBD  c32522         JP 2225               ; _RAM_PAGE_7

_CREATEREAL:      ; entrée système 46EBh ; 6 références
  1EC0  af             XOR A                 
L00_1EC1:      ; vient de 00:1EC8
  1EC1  210a00         LD HL,000A            
  1EC4  18ac           JR 1E72               

_CREATERCONST:      ; entrée système 46EFh ; vient de 03:654D, 06:43A2, 0D:46EF
  1EC6  3e08           LD A,08               
  1EC8  18f7           JR 1EC1               

_CREATECCONST:      ; entrée système 46F3h ; vient de 03:6592, 0D:46F3
  1ECA  3e09           LD A,09               
  1ECC  1802           JR 1ED0               

_CREATECPLX:      ; entrée système 46F7h ; vient de 03:6597, 0D:46F7
  1ECE  3e01           LD A,01               
L00_1ED0:      ; vient de 00:1ECC
  1ED0  211400         LD HL,0014            
  1ED3  189d           JR 1E72               

L00_1ED5:      ; entrée système 46FBh ; vient de 02:5854, 02:5E58, 03:6DE1, 03:7158, 0D:46FB
  1ED5  3e02           LD A,02               
  1ED7  65             LD H,L                
  1ED8  2e01           LD L,01               
  1EDA  cde51d         CALL 1DE5             
  1EDD  6c             LD L,H                
_CREATERVECT:      ; entrée système 46FFh ; vient de 03:65AF, 06:658A, 0A:66C5, 0C:50D0, 0D:46FF
  1EDE  3e02           LD A,02               
  1EE0  2600           LD H,00               
  1EE2  e5             PUSH HL               
L00_1EE3:      ; vient de 00:1F11
  1EE3  cd661e         CALL 1E66             
  1EE6  c1             POP BC                
  1EE7  e5             PUSH HL               
  1EE8  60             LD H,B                
  1EE9  69             LD L,C                
  1EEA  eb             EX DE,HL              
  1EEB  53             LD D,E                
  1EEC  1e01           LD E,01               
L00_1EEE:      ; vient de 00:1F38
  1EEE  f5             PUSH AF               
  1EEF  e5             PUSH HL               
  1EF0  cd523d         CALL 3D52             
  1EF3  cd8018         CALL 1880             ; _load_ram_ahl
  1EF6  3aaac0         LD A,(C0AA)           ; _OP4
  1EF9  e601           AND 01                
  1EFB  77             LD (HL),A             
  1EFC  d1             POP DE                
  1EFD  c1             POP BC                
  1EFE  e1             POP HL                
  1EFF  c32522         JP 2225               ; _RAM_PAGE_7

L00_1F02:      ; entrée système 4703h ; vient de 02:5858, 03:6DDC, 03:715C, 0D:4703
  1F02  3e03           LD A,03               
  1F04  65             LD H,L                
  1F05  2e01           LD L,01               
  1F07  cde51d         CALL 1DE5             
  1F0A  6c             LD L,H                
_CREATECVECT:      ; entrée système 4707h ; vient de 03:6601, 06:657D, 0D:4707
  1F0B  3e03           LD A,03               
  1F0D  2600           LD H,00               
  1F0F  e5             PUSH HL               
  1F10  29             ADD HL,HL             
  1F11  18d0           JR 1EE3               

L00_1F13:      ; entrée système 470Bh ; 15 références
  1F13  3e04           LD A,04               
  1F15  cde51d         CALL 1DE5             
_CREATERLIST:      ; entrée système 470Fh ; 18 références
  1F18  3e04           LD A,04               
  1F1A  e5             PUSH HL               
L00_1F1B:      ; vient de 00:1F43, 00:1F50, 00:1F5E
  1F1B  cd661e         CALL 1E66             
  1F1E  c1             POP BC                
  1F1F  e5             PUSH HL               
  1F20  60             LD H,B                
  1F21  69             LD L,C                
  1F22  eb             EX DE,HL              
  1F23  e5             PUSH HL               
  1F24  f5             PUSH AF               
  1F25  78             LD A,B                
  1F26  b1             OR C                  
  1F27  200d           JR NZ,1F36            
  1F29  57             LD D,A                
  1F2A  5f             LD E,A                
  1F2B  f1             POP AF                
  1F2C  f5             PUSH AF               
L00_1F2D:      ; vient de 00:1F72
  1F2D  cd523d         CALL 3D52             
  1F30  c1             POP BC                
  1F31  d1             POP DE                
  1F32  e1             POP HL                
  1F33  c32522         JP 2225               ; _RAM_PAGE_7

L00_1F36:      ; vient de 00:1F27
  1F36  f1             POP AF                
  1F37  e1             POP HL                
  1F38  18b4           JR 1EEE               

L00_1F3A:      ; entrée système 4713h ; vient de 02:587A, 02:5EDD, 02:5EEE, 03:6E6A, 0D:4713
  1F3A  3e05           LD A,05               
  1F3C  cde51d         CALL 1DE5             
_CREATECLIST:      ; entrée système 4717h ; vient de 03:660B, 03:6F60, 0D:4717
  1F3F  3e05           LD A,05               
  1F41  e5             PUSH HL               
  1F42  29             ADD HL,HL             
  1F43  18d6           JR 1F1B               

L00_1F45:      ; entrée système 471Bh ; 14 références
  1F45  3e06           LD A,06               
  1F47  cde51d         CALL 1DE5             
_CREATERMAT:      ; entrée système 471Fh ; 7 références
  1F4A  e5             PUSH HL               
  1F4B  cd7816         CALL 1678             
  1F4E  3e06           LD A,06               
  1F50  18c9           JR 1F1B               

L00_1F52:      ; entrée système 4723h ; 8 références
  1F52  3e07           LD A,07               
  1F54  cde51d         CALL 1DE5             
_CREATECMAT:      ; entrée système 4727h ; vient de 02:63BD, 03:6615, 06:6578, 0D:4727
  1F57  e5             PUSH HL               
  1F58  cd7816         CALL 1678             
  1F5B  3e07           LD A,07               
  1F5D  29             ADD HL,HL             
  1F5E  18bb           JR 1F1B               

L00_1F60:      ; entrée système 472Bh ; 8 références
  1F60  3e0c           LD A,0C               
  1F62  cde51d         CALL 1DE5             
_CREATESTRNG:      ; entrée système 472Fh ; vient de 03:662E, 07:55EE, 07:654F, 08:7AC8, 0D:472F
  1F65  3e0c           LD A,0C               
L00_1F67:      ; 7 références
  1F67  e5             PUSH HL               
  1F68  cd6c1e         CALL 1E6C             
  1F6B  eb             EX DE,HL              
  1F6C  c1             POP BC                
  1F6D  d5             PUSH DE               
  1F6E  e5             PUSH HL               
  1F6F  f5             PUSH AF               
  1F70  50             LD D,B                
  1F71  59             LD E,C                
  1F72  18b9           JR 1F2D               

L00_1F74:      ; entrée système 4733h ; vient de 02:6FD9, 03:4416, 03:762A, 04:66B6, 0D:4733
  1F74  3e0a           LD A,0A               
  1F76  cde51d         CALL 1DE5             
_CREATEEQU:      ; entrée système 4737h ; 17 références
  1F79  3e0a           LD A,0A               
  1F7B  18ea           JR 1F67               

_CREATEPICT:      ; entrée système 473Bh ; vient de 08:49BA, 0D:473B
  1F7D  3e11           LD A,11               
  1F7F  21f003         LD HL,03F0            
  1F82  18e3           JR 1F67               

L00_1F84:      ; entrée système 473Fh ; vient de 08:4AD2, 0D:473F
  1F84  3e0d           LD A,0D               
  1F86  18df           JR 1F67               

L00_1F88:      ; entrée système 4743h ; vient de 08:4A7E, 0D:4743
  1F88  3e0e           LD A,0E               
  1F8A  18db           JR 1F67               

L00_1F8C:      ; entrée système 4747h ; vient de 08:4AA1, 0D:4747
  1F8C  3e0f           LD A,0F               
  1F8E  18d7           JR 1F67               

L00_1F90:      ; entrée système 474Bh ; vient de 08:4ABA, 0D:474B
  1F90  3e10           LD A,10               
  1F92  18d3           JR 1F67               

_CREATEPROG:      ; entrée système 474Fh ; vient de 06:589B, 0A:59F2, 0A:59FE, 0A:671C, 0D:474F
  1F94  3e12           LD A,12               
  1F96  18cf           JR 1F67               

L00_1F98:      ; entrée système 4753h ; vient de 02:52D2, 03:651E, 04:7DE8, 0D:4753
  1F98  cd583d         CALL 3D58             
  1F9B  47             LD B,A                
  1F9C  3a89c0         LD A,(C089)           ; _OP1
  1F9F  cd0021         CALL 2100             
L00_1FA2:      ; entrée système 4757h ; 8 références
  1FA2  d5             PUSH DE               
  1FA3  cd5e3d         CALL 3D5E             
  1FA6  47             LD B,A                
  1FA7  3aaac0         LD A,(C0AA)           ; _OP4
  1FAA  cd0021         CALL 2100             
  1FAD  eb             EX DE,HL              
  1FAE  d1             POP DE                
  1FAF  ed52           SBC HL,DE             
  1FB1  381c           JR C,1FCF             
  1FB3  280a           JR Z,1FBF             
  1FB5  eb             EX DE,HL              
  1FB6  cd5e3d         CALL 3D5E             
  1FB9  cdce18         CALL 18CE             ; _inc_ptr_ahl
  1FBC  cd7c20         CALL 207C             
L00_1FBF:      ; vient de 00:1FB3, 00:1FE1
  1FBF  cd2522         CALL 2225             ; _RAM_PAGE_7
  1FC2  2a83d2         LD HL,(D283)          
  1FC5  cdd10f         CALL 0FD1             
  1FC8  47             LD B,A                
  1FC9  7e             LD A,(HL)             
  1FCA  e6e0           AND E0                
  1FCC  b0             OR B                  
  1FCD  77             LD (HL),A             
  1FCE  c9             RET                   

L00_1FCF:      ; vient de 00:1FB1
  1FCF  19             ADD HL,DE             
  1FD0  eb             EX DE,HL              
  1FD1  b7             OR A                  
  1FD2  ed52           SBC HL,DE             
  1FD4  cd1a24         CALL 241A             
  1FD7  cd5e3d         CALL 3D5E             
  1FDA  cdce18         CALL 18CE             ; _inc_ptr_ahl
  1FDD  eb             EX DE,HL              
  1FDE  cd481d         CALL 1D48             
  1FE1  18dc           JR 1FBF               

L00_1FE3:      ; retire un bloc de données de la mémoire en faisant descendre ce qui suit ; entrée système 475Bh ; vient de 00:207C, 07:40C2, 0D:475B
  1FE3  d5             PUSH DE               
  1FE4  f5             PUSH AF               
  1FE5  e5             PUSH HL               
  1FE6  19             ADD HL,DE             
  1FE7  ce00           ADC A,00              
  1FE9  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  1FEC  47             LD B,A                
  1FED  eb             EX DE,HL              
  1FEE  cd0819         CALL 1908             
  1FF1  ed52           SBC HL,DE             
  1FF3  98             SBC A,B               
  1FF4  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  1FF7  e1             POP HL                
  1FF8  f1             POP AF                
  1FF9  f5             PUSH AF               
  1FFA  e5             PUSH HL               
  1FFB  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  1FFE  cd643d         CALL 3D64             ; _mm_ldir
  2001  d1             POP DE                
  2002  f1             POP AF                
  2003  c1             POP BC                
  2004  c9             RET                   

_delvar:      ; supprime une variable (entrée de table et données), puis l'équation qui lui est attachée ; entrée système 475Fh, 60B7h ; 52 références
  2005  cd2522         CALL 2225             ; _RAM_PAGE_7
  2008  7e             LD A,(HL)             
L00_2009:      ; entrée système 4763h ; vient de 09:4C73, 0D:4763
  2009  cd2522         CALL 2225             ; _RAM_PAGE_7
  200C  cb77           BIT 6,A               
  200E  c4e600         CALL NZ,00E6          
  2011  f5             PUSH AF               
  2012  e5             PUSH HL               
  2013  2b             DEC HL                
  2014  2b             DEC HL                
  2015  2b             DEC HL                
  2016  2b             DEC HL                
  2017  7e             LD A,(HL)             
  2018  e1             POP HL                
  2019  b7             OR A                  
  201A  282d           JR Z,2049             
  201C  32dfd2         LD (D2DF),A           
  201F  f1             POP AF                
  2020  cd4820         CALL 2048             
  2023  11e0d2         LD DE,D2E0            
  2026  2189c0         LD HL,C089            ; adresse de _OP1
  2029  cd2411         CALL 1124             
  202C  3adfd2         LD A,(D2DF)           
  202F  cda63d         CALL 3DA6             
  2032  d7             RST 10                
  2033  d40520         CALL NC,2005          ; _delvar
  2036  3a8cc0         LD A,(C08C)           ; _OP1M
  2039  cded24         CALL 24ED             
  203C  2f             CPL                   
  203D  a6             AND (HL)              
  203E  77             LD (HL),A             
  203F  21e0d2         LD HL,D2E0            
  2042  1189c0         LD DE,C089            ; adresse de _OP1
  2045  c32411         JP 1124               

L00_2048:      ; retire l'entrée d'une variable de la table, puis ses données ; vient de 00:2020
  2048  f5             PUSH AF               
L00_2049:      ; vient de 00:201A
  2049  c5             PUSH BC               
  204A  d5             PUSH DE               
  204B  e5             PUSH HL               
  204C  2b             DEC HL                
  204D  2b             DEC HL                
  204E  2b             DEC HL                
  204F  2b             DEC HL                
  2050  2b             DEC HL                
  2051  4e             LD C,(HL)             
  2052  0c             INC C                 
  2053  af             XOR A                 
  2054  47             LD B,A                
  2055  ed42           SBC HL,BC             
  2057  0c             INC C                 
  2058  0c             INC C                 
  2059  0c             INC C                 
  205A  0c             INC C                 
  205B  0c             INC C                 
  205C  d1             POP DE                
  205D  c5             PUSH BC               
  205E  ed4b9bd2       LD BC,(D29B)          
  2062  e5             PUSH HL               
  2063  ed42           SBC HL,BC             
  2065  44             LD B,H                
  2066  4d             LD C,L                
  2067  e1             POP HL                
  2068  d5             PUSH DE               
L00_2069:
  2069  2802           JR Z,206D             
  206B  edb8           LDDR                  
L00_206D:      ; vient de 00:2069
  206D  ed539bd2       LD (D29B),DE          
  2071  d1             POP DE                
  2072  c1             POP BC                
  2073  cd6a3d         CALL 3D6A             
  2076  e1             POP HL                
  2077  c1             POP BC                
L00_2078:
  2078  f1             POP AF                
  2079  cd0021         CALL 2100             
L00_207C:      ; entrée système 4767h ; 6 références
  207C  cde31f         CALL 1FE3             
  207F  2600           LD H,00               
L00_2081:      ; entrée système 476Bh ; vient de 00:20F1, 07:40E3, 0D:476B
  2081  cd3524         CALL 2435             
  2084  cd343d         CALL 3D34             
  2087  1803           JR 208C               

L00_2089:      ; entrée système 476Fh ; vient de 0D:476F
  2089  cd3524         CALL 2435             
L00_208C:      ; entrée système 4773h ; vient de 00:2087, 07:4440, 07:4474, 0D:4773
  208C  47             LD B,A                
  208D  3a88d2         LD A,(D288)           
  2090  2a89d2         LD HL,(D289)          
  2093  cd261c         CALL 1C26             
  2096  78             LD A,B                
  2097  f5             PUSH AF               
  2098  cd703d         CALL 3D70             
  209B  cd2e3d         CALL 3D2E             
  209E  f1             POP AF                
  209F  3852           JR C,20F3             
  20A1  2850           JR Z,20F3             
  20A3  78             LD A,B                
  20A4  1803           JR 20A9               

  20A6  db CDh,35h,24h

L00_20A9:      ; diminue de la taille retirée (D27Ah) l'adresse des variables placées au-dessus ; vient de 00:20A4
  20A9  21ffbf         LD HL,BFFF            
L00_20AC:      ; vient de 00:20F7
  20AC  cd2522         CALL 2225             ; _RAM_PAGE_7
  20AF  2b             DEC HL                
L00_20B0:      ; vient de 00:20EC
  20B0  f5             PUSH AF               
  20B1  d5             PUSH DE               
  20B2  4e             LD C,(HL)             
  20B3  2b             DEC HL                
  20B4  46             LD B,(HL)             
  20B5  2b             DEC HL                
  20B6  eb             EX DE,HL              
  20B7  b7             OR A                  
  20B8  ed42           SBC HL,BC             
  20BA  eb             EX DE,HL              
  20BB  9e             SBC A,(HL)            
  20BC  eb             EX DE,HL              
  20BD  3018           JR NC,20D7            
  20BF  1a             LD A,(DE)             
  20C0  60             LD H,B                
  20C1  69             LD L,C                
  20C2  ed4b7bd2       LD BC,(D27B)          
  20C6  b7             OR A                  
  20C7  ed42           SBC HL,BC             
  20C9  ed4b7ad2       LD BC,(D27A)          
  20CD  99             SBC A,C               
  20CE  eb             EX DE,HL              
  20CF  77             LD (HL),A             
  20D0  23             INC HL                
  20D1  72             LD (HL),D             
  20D2  23             INC HL                
  20D3  73             LD (HL),E             
  20D4  2b             DEC HL                
  20D5  2b             DEC HL                
  20D6  eb             EX DE,HL              
L00_20D7:      ; vient de 00:20BD
  20D7  eb             EX DE,HL              
  20D8  2b             DEC HL                
  20D9  2b             DEC HL                
  20DA  4e             LD C,(HL)             
  20DB  af             XOR A                 
  20DC  47             LD B,A                
  20DD  0c             INC C                 
  20DE  0c             INC C                 
  20DF  ed42           SBC HL,BC             
  20E1  d1             POP DE                
  20E2  f1             POP AF                
  20E3  ed4b9bd2       LD BC,(D29B)          
  20E7  b7             OR A                  
  20E8  ed42           SBC HL,BC             
  20EA  d8             RET C                 
  20EB  09             ADD HL,BC             
  20EC  18c2           JR 20B0               

L00_20EE:      ; entrée système 4777h ; vient de 00:1D50, 07:4155, 0D:4777
  20EE  cd2124         CALL 2421             
  20F1  188e           JR 2081               

L00_20F3:      ; vient de 00:209F, 00:20A1
  20F3  2a98d2         LD HL,(D298)          
  20F6  b7             OR A                  
  20F7  18b3           JR 20AC               

L00_20F9:      ; entrée système 477Bh ; vient de 00:1A26, 00:1E12, 0D:477B
  20F9  50             LD D,B                
  20FA  59             LD E,C                
  20FB  4f             LD C,A                
L00_20FC:
  20FC  f5             PUSH AF               
  20FD  e5             PUSH HL               
  20FE  1809           JR 2109               

L00_2100:      ; entrée système 477Fh ; 16 références
  2100  e61f           AND 1F                
  2102  4f             LD C,A                
  2103  78             LD A,B                
  2104  f5             PUSH AF               
  2105  e5             PUSH HL               
  2106  cd943d         CALL 3D94             
L00_2109:      ; vient de 00:20FE
  2109  79             LD A,C                
  210A  fe0a           CP 0A                 
  210C  3033           JR NC,2141            
  210E  f5             PUSH AF               
  210F  e61e           AND 1E                
  2111  281e           JR Z,2131             
  2113  fe08           CP 08                 
  2115  281a           JR Z,2131             
  2117  eb             EX DE,HL              
  2118  fe04           CP 04                 
  211A  c47816         CALL NZ,1678          
  211D  cdbd0f         CALL 0FBD             
L00_2120:      ; vient de 00:2129, 00:213A
  2120  dac40e         JP C,0EC4             
  2123  f1             POP AF                
  2124  e601           AND 01                
  2126  2803           JR Z,212B             
  2128  29             ADD HL,HL             
  2129  38f5           JR C,2120             
L00_212B:      ; vient de 00:2126, 00:2142
  212B  110200         LD DE,0002            
  212E  19             ADD HL,DE             
  212F  1809           JR 213A               

L00_2131:      ; vient de 00:2111, 00:2115
  2131  210a00         LD HL,000A            
  2134  f1             POP AF                
  2135  e601           AND 01                
  2137  2803           JR Z,213C             
  2139  29             ADD HL,HL             
L00_213A:      ; vient de 00:212F
  213A  38e4           JR C,2120             
L00_213C:      ; vient de 00:2137
  213C  eb             EX DE,HL              
  213D  e1             POP HL                
  213E  f1             POP AF                
  213F  b7             OR A                  
  2140  c9             RET                   

L00_2141:      ; vient de 00:210C
  2141  eb             EX DE,HL              
  2142  18e7           JR 212B               

L00_2144:      ; empile B puis C sur la pile des opérateurs ; entrée système 4783h, 5DABh ; 28 références
  2144  c5             PUSH BC               
  2145  210200         LD HL,0002            
  2148  cd5621         CALL 2156             
  214B  c1             POP BC                
  214C  2a91d2         LD HL,(D291)          
  214F  cbfc           SET 7,H               
  2151  70             LD (HL),B             
  2152  2b             DEC HL                
  2153  71             LD (HL),C             
  2154  1832           JR 2188               

L00_2156:      ; entrée système 4787h ; 6 références
  2156  e5             PUSH HL               
  2157  cd1622         CALL 2216             
  215A  2b             DEC HL                
  215B  2b             DEC HL                
  215C  ed4b8dd2       LD BC,(D28D)          
  2160  cbf8           SET 7,B               
  2162  b7             OR A                  
  2163  ed42           SBC HL,BC             
  2165  dac40e         JP C,0EC4             
  2168  23             INC HL                
  2169  d1             POP DE                
  216A  b7             OR A                  
  216B  ed52           SBC HL,DE             
  216D  dac40e         JP C,0EC4             
  2170  c9             RET                   

L00_2171:      ; entrée système 478Bh ; 24 références
  2171  cd1622         CALL 2216             
  2174  23             INC HL                
  2175  4e             LD C,(HL)             
  2176  23             INC HL                
  2177  46             LD B,(HL)             
  2178  180f           JR 2189               

L00_217A:      ; empile A sur la pile des opérateurs ; entrée système 478Fh ; 11 références
  217A  f5             PUSH AF               
  217B  210100         LD HL,0001            
  217E  cd5621         CALL 2156             
  2181  f1             POP AF                
  2182  2a91d2         LD HL,(D291)          
  2185  cbfc           SET 7,H               
  2187  77             LD (HL),A             
L00_2188:      ; vient de 00:2154
  2188  2b             DEC HL                
L00_2189:      ; vient de 00:2178, 00:2194
  2189  cbbc           RES 7,H               
  218B  2291d2         LD (D291),HL          
  218E  c9             RET                   

L00_218F:      ; retire le sommet de la pile des opérateurs et le rend dans A ; entrée système 4793h ; 18 références
  218F  cd1622         CALL 2216             
  2192  23             INC HL                
  2193  7e             LD A,(HL)             
  2194  18f3           JR 2189               

L00_2196:      ; entrée système 4797h ; vient de 03:6C2A, 0D:4797
  2196  cdc721         CALL 21C7             
  2199  3ab5c0         LD A,(C0B5)           ; _OP5
  219C  e61f           AND 1F                
  219E  fe01           CP 01                 
  21A0  c0             RET NZ                
  21A1  cdba10         CALL 10BA             ; _OP5TOOP6
  21A4  1821           JR 21C7               

L00_21A6:      ; entrée système 479Bh ; 13 références
  21A6  cdd121         CALL 21D1             
  21A9  3a9fc0         LD A,(C09F)           ; _OP3
  21AC  e61f           AND 1F                
  21AE  fe01           CP 01                 
  21B0  c0             RET NZ                
  21B1  cd7510         CALL 1075             ; _OP3TOOP4
  21B4  181b           JR 21D1               

L00_21B6:      ; reprise après une erreur, filet posé en 0D:57B0 ; entrée système 479Fh, 59B0h ; 67 références
  21B6  cddb21         CALL 21DB             
  21B9  cdd10f         CALL 0FD1             
  21BC  fe01           CP 01                 
  21BE  c0             RET NZ                
  21BF  cf             RST 08                
  21C0  1819           JR 21DB               

L00_21C2:      ; entrée système 47A3h ; 14 références
  21C2  11c0c0         LD DE,C0C0            ; adresse de _OP6
  21C5  1817           JR 21DE               

L00_21C7:      ; entrée système 47A7h ; 8 références
  21C7  11b5c0         LD DE,C0B5            ; adresse de _OP5
  21CA  1812           JR 21DE               

L00_21CC:      ; entrée système 47ABh ; 14 références
  21CC  11aac0         LD DE,C0AA            ; adresse de _OP4
  21CF  180d           JR 21DE               

L00_21D1:      ; entrée système 47AFh ; 28 références
  21D1  119fc0         LD DE,C09F            ; adresse de _OP3
  21D4  1808           JR 21DE               

L00_21D6:      ; entrée système 47B3h ; 53 références
  21D6  1194c0         LD DE,C094            ; adresse de _OP2
  21D9  1803           JR 21DE               

L00_21DB:      ; entrée système 47B7h ; 126 références
  21DB  1189c0         LD DE,C089            ; adresse de _OP1
L00_21DE:      ; entrée système 47BBh ; 7 références
  21DE  cdf321         CALL 21F3             
  21E1  180a           JR 21ED               

L00_21E3:      ; entrée système 47BFh ; 23 références
  21E3  1189c0         LD DE,C089            ; adresse de _OP1
L00_21E6:      ; entrée système 47C3h ; vient de 02:44A4, 04:7CAA, 0D:47C3
  21E6  cdf021         CALL 21F0             
L00_21E9:      ; entrée système 47C7h ; vient de 02:4C09, 0D:47C7
  21E9  cd2611         CALL 1126             ; _MOV10B
  21EC  13             INC DE                
L00_21ED:      ; vient de 00:21E1
  21ED  c32611         JP 1126               ; _MOV10B

L00_21F0:      ; entrée système 47CBh ; 29 références
  21F0  cdf321         CALL 21F3             
L00_21F3:      ; entrée système 47CFh ; 65 références
  21F3  010a00         LD BC,000A            
L00_21F6:      ; entrée système 47D3h ; vient de 03:503A, 08:66F4, 08:7713, 0D:47D3
  21F6  2a8dd2         LD HL,(D28D)          
  21F9  b7             OR A                  
  21FA  ed42           SBC HL,BC             
  21FC  180a           JR 2208               

L00_21FE:      ; entrée système 47D7h ; vient de 04:79DD, 05:5CD2, 08:6792, 0D:47D7
  21FE  cdbd0f         CALL 0FBD             
  2201  eb             EX DE,HL              
L00_2202:      ; entrée système 47DBh ; 32 références
  2202  2a8dd2         LD HL,(D28D)          
  2205  b7             OR A                  
  2206  ed52           SBC HL,DE             
L00_2208:      ; vient de 00:21FC, 00:2234
  2208  cbbc           RES 7,H               
  220A  228dd2         LD (D28D),HL          
L00_220D:      ; entrée système 47DFh ; 27 références
  220D  cbfc           SET 7,H               
_RAM_PAGE_1:      ; entrée système 47E3h ; 8 références
  220F  f5             PUSH AF               
  2210  3e41           LD A,41               
L00_2212:      ; vient de 00:2228
  2212  d306           OUT (06),A            ; écriture port 6 : page en 8000h
  2214  f1             POP AF                
  2215  c9             RET                   

L00_2216:      ; charge le sommet de la seconde pile interne (D291h) ; entrée système 47E7h ; 7 références
  2216  2a91d2         LD HL,(D291)          
  2219  18f2           JR 220D               

L00_221B:      ; entrée système 47EBh ; 8 références
  221B  2adfc9         LD HL,(C9DF)          
  221E  18ed           JR 220D               

L00_2220:      ; charge le sommet de la première pile interne (D28Dh) ; entrée système 47EFh ; 16 références
  2220  2a8dd2         LD HL,(D28D)          
  2223  18e8           JR 220D               

_RAM_PAGE_7:      ; entrée système 47F3h, 61DAh ; 71 références
  2225  f5             PUSH AF               
  2226  3e47           LD A,47               
  2228  18e8           JR 2212               

L00_222A:      ; entrée système 47F7h ; vient de 0D:47F7
  222A  cdbd0f         CALL 0FBD             
L00_222D:      ; entrée système 47FBh ; 14 références
  222D  cd5621         CALL 2156             
  2230  2a8dd2         LD HL,(D28D)          
  2233  19             ADD HL,DE             
  2234  18d2           JR 2208               

L00_2236:      ; entrée système 47FFh ; 15 références
  2236  21c0c0         LD HL,C0C0            ; adresse de _OP6
  2239  1817           JR 2252               

L00_223B:      ; entrée système 4803h ; 9 références
  223B  21b5c0         LD HL,C0B5            ; adresse de _OP5
  223E  1812           JR 2252               

L00_2240:      ; entrée système 4807h ; 58 références
  2240  21aac0         LD HL,C0AA            ; adresse de _OP4
  2243  180d           JR 2252               

L00_2245:      ; entrée système 480Bh ; 21 références
  2245  219fc0         LD HL,C09F            ; adresse de _OP3
  2248  1808           JR 2252               

L00_224A:      ; entrée système 480Fh ; 29 références
  224A  2194c0         LD HL,C094            ; adresse de _OP2
  224D  1803           JR 2252               

L00_224F:      ; entrée système 4813h ; 216 références
  224F  2189c0         LD HL,C089            ; adresse de _OP1
L00_2252:      ; entrée système 4817h ; 12 références
  2252  e5             PUSH HL               
  2253  210a00         LD HL,000A            
  2256  cd5621         CALL 2156             
  2259  e1             POP HL                
  225A  ed5b8dd2       LD DE,(D28D)          
  225E  cbfa           SET 7,D               
L00_2260:      ; vient de 00:22B1
  2260  cd2611         CALL 1126             ; _MOV10B
  2263  cbba           RES 7,D               
  2265  ed538dd2       LD (D28D),DE          
  2269  cbfa           SET 7,D               
  226B  c9             RET                   

L00_226C:      ; entrée système 481Bh ; vient de 03:6C42, 0D:481B
  226C  3ab5c0         LD A,(C0B5)           ; _OP5
  226F  e61f           AND 1F                
  2271  fe01           CP 01                 
  2273  20c6           JR NZ,223B            
  2275  21b5c0         LD HL,C0B5            ; adresse de _OP5
  2278  1825           JR 229F               

L00_227A:      ; entrée système 481Fh ; 7 références
  227A  3a9fc0         LD A,(C09F)           ; _OP3
  227D  e61f           AND 1F                
  227F  fe01           CP 01                 
  2281  20c2           JR NZ,2245            
  2283  3aaac0         LD A,(C0AA)           ; _OP4
  2286  e6e0           AND E0                
  2288  f601           OR 01                 
  228A  32aac0         LD (C0AA),A           ; _OP4
L00_228D:      ; entrée système 4823h ; 10 références
  228D  219fc0         LD HL,C09F            ; adresse de _OP3
  2290  180d           JR 229F               

L00_2292:      ; range OP1 sur la pile des valeurs ; entrée système 4827h ; 6 références
  2292  cdd10f         CALL 0FD1             
  2295  fe01           CP 01                 
  2297  20b6           JR NZ,224F            
  2299  cdf10f         CALL 0FF1             
L00_229C:      ; entrée système 482Bh ; 86 références
  229C  2189c0         LD HL,C089            ; adresse de _OP1
L00_229F:      ; entrée système 482Fh ; vient de 00:2278, 00:2290, 02:44F3, 0D:482F
  229F  e5             PUSH HL               
  22A0  211400         LD HL,0014            
  22A3  cd5621         CALL 2156             
  22A6  e1             POP HL                
  22A7  ed5b8dd2       LD DE,(D28D)          
  22AB  cbfa           SET 7,D               
  22AD  cd2611         CALL 1126             ; _MOV10B
  22B0  23             INC HL                
  22B1  18ad           JR 2260               

L00_22B3:      ; entrée système 4833h ; vient de 02:4466, 02:4504, 02:79BF, 0D:4833
  22B3  cd2022         CALL 2220             
  22B6  01ecff         LD BC,FFEC            
  22B9  09             ADD HL,BC             
  22BA  1189c0         LD DE,C089            ; adresse de _OP1
  22BD  060a           LD B,0A               
  22BF  cd5114         CALL 1451             
  22C2  13             INC DE                
L00_22C3:      ; vient de 00:22D2
  22C3  060a           LD B,0A               
  22C5  c35114         JP 1451               

L00_22C8:      ; entrée système 4837h ; vient de 02:401F, 0D:4837
  22C8  cd2022         CALL 2220             
  22CB  1189c0         LD DE,C089            ; adresse de _OP1
  22CE  01f6ff         LD BC,FFF6            
  22D1  09             ADD HL,BC             
  22D2  18ef           JR 22C3               

L00_22D4:      ; copie dans OP1 la valeur placée en 12e position depuis le sommet de la pile des valeurs ; entrée système 483Bh ; vient de 0D:483B
  22D4  1189c0         LD DE,C089            ; adresse de _OP1
  22D7  2a8dd2         LD HL,(D28D)          
  22DA  0e78           LD C,78               
  22DC  187e           JR 235C               

L00_22DE:      ; copie dans OP1 la valeur placée en 7e position depuis le sommet de la pile des valeurs ; entrée système 483Fh ; vient de 05:4D00, 0D:483F
  22DE  1189c0         LD DE,C089            ; adresse de _OP1
L00_22E1:      ; entrée système 4843h ; vient de 0D:4843
  22E1  2a8dd2         LD HL,(D28D)          
  22E4  0e46           LD C,46               
  22E6  1874           JR 235C               

L00_22E8:      ; copie dans OP1 la valeur placée en 9e position depuis le sommet de la pile des valeurs ; entrée système 4847h ; vient de 05:4D82, 05:4E0C, 0D:4847
  22E8  1189c0         LD DE,C089            ; adresse de _OP1
  22EB  2a8dd2         LD HL,(D28D)          
  22EE  0e5a           LD C,5A               
  22F0  186a           JR 235C               

L00_22F2:      ; entrée système 484Bh ; vient de 06:52A2, 06:52BA, 0D:484B
  22F2  cdff22         CALL 22FF             
L00_22F5:      ; copie dans OP1 la valeur placée en 6e position depuis le sommet de la pile des valeurs ; entrée système 484Fh ; 7 références
  22F5  1189c0         LD DE,C089            ; adresse de _OP1
L00_22F8:      ; entrée système 4853h ; vient de 08:5F52, 08:5F65, 0D:4853
  22F8  2a8dd2         LD HL,(D28D)          
  22FB  0e3c           LD C,3C               
  22FD  185d           JR 235C               

L00_22FF:      ; copie dans OP2 la valeur placée en 5e position depuis le sommet de la pile des valeurs ; entrée système 4857h ; 7 références
  22FF  1194c0         LD DE,C094            ; adresse de _OP2
L00_2302:      ; vient de 00:2332
  2302  2a8dd2         LD HL,(D28D)          
  2305  0e32           LD C,32               
  2307  1853           JR 235C               

L00_2309:      ; copie dans OP2 la valeur placée en 6e position depuis le sommet de la pile des valeurs ; entrée système 485Bh ; vient de 05:4D03, 05:4D13, 0D:485B
  2309  1194c0         LD DE,C094            ; adresse de _OP2
  230C  2a8dd2         LD HL,(D28D)          
  230F  0e3c           LD C,3C               
  2311  1849           JR 235C               

L00_2313:      ; copie dans OP6 la valeur placée en 4e position depuis le sommet de la pile des valeurs ; entrée système 485Fh ; vient de 0D:485F
  2313  11c0c0         LD DE,C0C0            ; adresse de _OP6
  2316  1810           JR 2328               

L00_2318:      ; copie dans OP6 la valeur placée en 3e position depuis le sommet de la pile des valeurs ; entrée système 4863h ; vient de 02:618E, 0D:4863
  2318  11c0c0         LD DE,C0C0            ; adresse de _OP6
  231B  186d           JR 238A               

L00_231D:      ; copie dans OP2 la valeur placée en 4e position depuis le sommet de la pile des valeurs ; entrée système 4867h ; 13 références
  231D  1194c0         LD DE,C094            ; adresse de _OP2
L00_2320:      ; utilisée seulement par `_PDspGrph`
  2320  1806           JR 2328               

L00_2322:      ; entrée système 486Bh ; vient de 02:6531, 05:61A1, 06:52C0, 0D:486B
  2322  cd8223         CALL 2382             
L00_2325:      ; copie dans OP1 la valeur placée en 4e position depuis le sommet de la pile des valeurs ; entrée système 486Fh ; 29 références
  2325  1189c0         LD DE,C089            ; adresse de _OP1
L00_2328:      ; entrée système 4873h ; vient de 00:2316, 00:2320, 0D:4873
  2328  2a8dd2         LD HL,(D28D)          
L00_232B:      ; entrée système 4877h ; vient de 0D:4877
  232B  0e28           LD C,28               
  232D  182d           JR 235C               

L00_232F:      ; copie dans OP1 la valeur placée en 5e position depuis le sommet de la pile des valeurs ; entrée système 487Bh ; 15 références
  232F  1189c0         LD DE,C089            ; adresse de _OP1
  2332  18ce           JR 2302               

L00_2334:      ; copie dans OP3 la valeur placée en 3e position depuis le sommet de la pile des valeurs ; entrée système 487Fh ; vient de 08:595E, 0D:487F
  2334  119fc0         LD DE,C09F            ; adresse de _OP3
  2337  0e1e           LD C,1E               
  2339  184f           JR 238A               

L00_233B:      ; entrée système 4883h ; vient de 0D:4883
  233B  11b5c0         LD DE,C0B5            ; adresse de _OP5
  233E  1817           JR 2357               

L00_2340:      ; entrée système 4887h ; 6 références
  2340  11c0c0         LD DE,C0C0            ; adresse de _OP6
  2343  1812           JR 2357               

L00_2345:      ; entrée système 488Bh ; 8 références
  2345  11aac0         LD DE,C0AA            ; adresse de _OP4
  2348  180d           JR 2357               

L00_234A:      ; entrée système 488Fh ; 13 références
  234A  119fc0         LD DE,C09F            ; adresse de _OP3
  234D  1808           JR 2357               

L00_234F:      ; entrée système 4893h ; 64 références
  234F  1194c0         LD DE,C094            ; adresse de _OP2
  2352  1803           JR 2357               

L00_2354:      ; entrée système 4897h ; 103 références
  2354  1189c0         LD DE,C089            ; adresse de _OP1
L00_2357:      ; entrée système 489Bh ; 7 références
  2357  2a8dd2         LD HL,(D28D)          
L00_235A:      ; entrée système 489Fh ; vient de 05:685A, 0D:489F
  235A  0e0a           LD C,0A               
L00_235C:      ; entrée système 48A3h ; 16 références
  235C  cd0f22         CALL 220F             ; _RAM_PAGE_1
  235F  af             XOR A                 
  2360  47             LD B,A                
  2361  ed42           SBC HL,BC             
  2363  cbfc           SET 7,H               
  2365  c32611         JP 1126               ; _MOV10B

L00_2368:      ; entrée système 48A7h ; vient de 02:7C9E, 0D:48A7
  2368  cd4523         CALL 2345             
L00_236B:      ; copie dans OP3 la valeur placée en 2e position depuis le sommet de la pile des valeurs ; entrée système 48ABh ; 7 références
  236B  119fc0         LD DE,C09F            ; adresse de _OP3
  236E  180b           JR 237B               

L00_2370:      ; copie dans OP2 la valeur placée en 2e position depuis le sommet de la pile des valeurs ; entrée système 48AFh ; 35 références
  2370  1194c0         LD DE,C094            ; adresse de _OP2
  2373  1806           JR 237B               

L00_2375:      ; entrée système 48B3h ; vient de 02:449E, 08:7015, 08:7032, 0D:48B3
  2375  cd4f23         CALL 234F             
L00_2378:      ; copie dans OP1 la valeur placée en 2e position depuis le sommet de la pile des valeurs ; entrée système 48B7h ; 73 références
  2378  1189c0         LD DE,C089            ; adresse de _OP1
L00_237B:      ; entrée système 48BBh ; 7 références
  237B  2a8dd2         LD HL,(D28D)          
L00_237E:      ; entrée système 48BFh ; vient de 05:6801, 0D:48BF
  237E  0e14           LD C,14               
  2380  18da           JR 235C               

L00_2382:      ; copie dans OP2 la valeur placée en 3e position depuis le sommet de la pile des valeurs ; entrée système 48C3h ; 27 références
  2382  1194c0         LD DE,C094            ; adresse de _OP2
  2385  1803           JR 238A               

L00_2387:      ; copie dans OP1 la valeur placée en 3e position depuis le sommet de la pile des valeurs ; entrée système 48C7h ; 52 références
  2387  1189c0         LD DE,C089            ; adresse de _OP1
L00_238A:      ; entrée système 48CBh ; 6 références
  238A  2a8dd2         LD HL,(D28D)          
L00_238D:      ; entrée système 48CFh ; vient de 05:6814, 0D:48CF
  238D  0e1e           LD C,1E               
  238F  18cb           JR 235C               

L00_2391:      ; entrée système 48D3h ; vient de 02:7336, 02:73CC, 0D:48D3
  2391  119fc0         LD DE,C09F            ; adresse de _OP3
  2394  180d           JR 23A3               

L00_2396:      ; entrée système 48D7h ; 10 références
  2396  1194c0         LD DE,C094            ; adresse de _OP2
  2399  1808           JR 23A3               

L00_239B:      ; entrée système 48DBh ; vient de 02:55E3, 0D:48DB
  239B  11c0c0         LD DE,C0C0            ; adresse de _OP6
  239E  1803           JR 23A3               

L00_23A0:      ; entrée système 48DFh ; 52 références
  23A0  1189c0         LD DE,C089            ; adresse de _OP1
L00_23A3:      ; entrée système 48E3h ; 7 références
  23A3  2a8dd2         LD HL,(D28D)          
L00_23A6:      ; entrée système 48E7h ; vient de 05:68FC, 0D:48E7
  23A6  0e0a           LD C,0A               
L00_23A8:      ; entrée système 48EBh ; 12 références
  23A8  cd0f22         CALL 220F             ; _RAM_PAGE_1
  23AB  af             XOR A                 
  23AC  47             LD B,A                
  23AD  ed42           SBC HL,BC             
  23AF  eb             EX DE,HL              
  23B0  cbfa           SET 7,D               
  23B2  c32611         JP 1126               ; _MOV10B

L00_23B5:      ; entrée système 48EFh ; vient de 04:7B3C, 0D:48EF
  23B5  11b5c0         LD DE,C0B5            ; adresse de _OP5
  23B8  1806           JR 23C0               

L00_23BA:      ; entrée système 48F3h ; vient de 06:52C6, 0D:48F3
  23BA  cd9623         CALL 2396             
L00_23BD:      ; entrée système 48F7h ; 34 références
  23BD  1189c0         LD DE,C089            ; adresse de _OP1
L00_23C0:      ; entrée système 48FBh ; vient de 00:23B8, 08:41C9, 08:7A17, 0D:48FB
  23C0  2a8dd2         LD HL,(D28D)          
L00_23C3:      ; entrée système 48FFh ; vient de 0D:48FF
  23C3  0e14           LD C,14               
  23C5  18e1           JR 23A8               

L00_23C7:      ; entrée système 4903h ; vient de 00:23E5, 0D:4903
  23C7  1194c0         LD DE,C094            ; adresse de _OP2
  23CA  180d           JR 23D9               

L00_23CC:      ; entrée système 4907h ; vient de 0D:4907
  23CC  119fc0         LD DE,C09F            ; adresse de _OP3
  23CF  1808           JR 23D9               

L00_23D1:      ; entrée système 490Bh ; vient de 02:61A9, 0D:490B
  23D1  11c0c0         LD DE,C0C0            ; adresse de _OP6
  23D4  1803           JR 23D9               

L00_23D6:      ; entrée système 490Fh ; 24 références
  23D6  1189c0         LD DE,C089            ; adresse de _OP1
L00_23D9:      ; entrée système 4913h ; vient de 00:23CA, 00:23CF, 00:23D4, 08:41BF, 0D:4913
  23D9  2a8dd2         LD HL,(D28D)          
L00_23DC:      ; entrée système 4917h ; vient de 0D:4917
  23DC  0e1e           LD C,1E               
  23DE  18c8           JR 23A8               

L00_23E0:      ; entrée système 491Bh ; vient de 04:7B6D, 0D:491B
  23E0  11b5c0         LD DE,C0B5            ; adresse de _OP5
  23E3  1806           JR 23EB               

L00_23E5:      ; entrée système 491Fh ; vient de 06:52B7, 0D:491F
  23E5  cdc723         CALL 23C7             
L00_23E8:      ; entrée système 4923h ; 18 références
  23E8  1189c0         LD DE,C089            ; adresse de _OP1
L00_23EB:      ; entrée système 4927h ; vient de 00:23E3, 05:4CF9, 08:41B6, 0D:4927
  23EB  2a8dd2         LD HL,(D28D)          
L00_23EE:      ; entrée système 492Bh ; vient de 0D:492B
  23EE  0e28           LD C,28               
  23F0  18b6           JR 23A8               

L00_23F2:      ; entrée système 492Fh ; vient de 05:4D17, 08:564C, 08:575C, 08:59A8, 0D:492F
  23F2  1189c0         LD DE,C089            ; adresse de _OP1
L00_23F5:      ; entrée système 4933h ; vient de 0D:4933
  23F5  2a8dd2         LD HL,(D28D)          
L00_23F8:      ; entrée système 4937h ; vient de 0D:4937
  23F8  0e32           LD C,32               
  23FA  18ac           JR 23A8               

L00_23FC:      ; entrée système 493Bh ; vient de 05:4CCB, 0D:493B
  23FC  1189c0         LD DE,C089            ; adresse de _OP1
  23FF  2a8dd2         LD HL,(D28D)          
  2402  0e46           LD C,46               
  2404  18a2           JR 23A8               

L00_2406:      ; entrée système 493Fh ; vient de 05:4D41, 0D:493F
  2406  1189c0         LD DE,C089            ; adresse de _OP1
  2409  2a8dd2         LD HL,(D28D)          
  240C  0e50           LD C,50               
  240E  1898           JR 23A8               

L00_2410:      ; entrée système 4943h ; vient de 05:4D52, 0D:4943
  2410  1189c0         LD DE,C089            ; adresse de _OP1
  2413  2a8dd2         LD HL,(D28D)          
  2416  0e5a           LD C,5A               
  2418  188e           JR 23A8               

L00_241A:      ; entrée système 4947h ; 17 références
  241A  cda51d         CALL 1DA5             
  241D  d0             RET NC                
  241E  c3c40e         JP 0EC4               

L00_2421:      ; vient de 00:1D16, 00:1D27, 00:20EE
  2421  f5             PUSH AF               
  2422  af             XOR A                 
  2423  67             LD H,A                
  2424  6f             LD L,A                
  2425  ed42           SBC HL,BC             
  2427  44             LD B,H                
  2428  4d             LD C,L                
  2429  26ff           LD H,FF               
  242B  f1             POP AF                
  242C  c9             RET                   

L00_242D:      ; entrée système 494Bh ; 6 références
  242D  cd2022         CALL 2220             
  2430  11f6ff         LD DE,FFF6            
  2433  19             ADD HL,DE             
  2434  c9             RET                   

L00_2435:      ; vient de 00:1D2A, 00:2081, 00:2089
  2435  f5             PUSH AF               
  2436  7c             LD A,H                
  2437  327ad2         LD (D27A),A           
  243A  ed437bd2       LD (D27B),BC          
  243E  f1             POP AF                
  243F  c9             RET                   

L00_2440:      ; affiche « Enter self test?     1.6 » ; entrée système 494Fh ; vient de 01:6AA0, 0D:494F
  2440  cdca3d         CALL 3DCA             ; _clrLCD
  2443  210300         LD HL,0003            
  2446  220fc0         LD (C00F),HL          ; _curRow
  2449  213327         LD HL,2733            
  244C  cdd03d         CALL 3DD0             ; _puts
  244F  cd363e         CALL 3E36             ; _runindicoff
  2452  cd4e3e         CALL 3E4E             ; _getkey
  2455  fe06           CP 06                 
  2457  c26e05         JP NZ,056E            
  245A  cdee3d         CALL 3DEE             ; _clrScrn
  245D  fdcb0896       RES 2,(IY+8)          
  2461  fdcb0ffe       SET 7,(IY+15)         
  2465  210000         LD HL,0000            
  2468  2255c5         LD (C555),HL          
  246B  318dc5         LD SP,C58D            
L00_246E:      ; entrée système 4953h ; vient de 08:7D6E, 0D:4953
  246E  210306         LD HL,0603            
  2471  220fc0         LD (C00F),HL          ; _curRow
  2474  2a55c5         LD HL,(C555)          
  2477  e5             PUSH HL               
  2478  af             XOR A                 
  2479  cd0a3d         CALL 3D0A             
  247C  e1             POP HL                
  247D  23             INC HL                
  247E  2255c5         LD (C555),HL          
  2481  97             SUB A                 
  2482  47             LD B,A                
  2483  0e05           LD C,05               
L00_2485:      ; vient de 00:2499
  2485  ed41           OUT (C),B             
  2487  210040         LD HL,4000            
L00_248A:      ; vient de 00:248E
  248A  86             ADD A,(HL)            
  248B  23             INC HL                
  248C  cb7c           BIT 7,H               
  248E  28fa           JR Z,248A             
  2490  cdee00         CALL 00EE             
  2493  c2103d         JP NZ,3D10            
  2496  04             INC B                 
  2497  cb60           BIT 4,B               
  2499  28ea           JR Z,2485             
  249B  21a426         LD HL,26A4            
  249E  b7             OR A                  
  249F  c2163d         JP NZ,3D16            
  24A2  c31c3d         JP 3D1C               

L00_24A5:      ; entrée système 4957h ; 6 références
  24A5  f5             PUSH AF               
  24A6  e5             PUSH HL               
  24A7  010000         LD BC,0000            
  24AA  c5             PUSH BC               
  24AB  97             SUB A                 
  24AC  edb1           CPIR                  
  24AE  e1             POP HL                
  24AF  b7             OR A                  
  24B0  ed42           SBC HL,BC             
  24B2  2b             DEC HL                
  24B3  4d             LD C,L                
  24B4  44             LD B,H                
  24B5  e1             POP HL                
  24B6  f1             POP AF                
  24B7  c9             RET                   

L00_24B8:      ; entrée système 495Bh ; 10 références
  24B8  7e             LD A,(HL)             
  24B9  12             LD (DE),A             
  24BA  b7             OR A                  
  24BB  c8             RET Z                 
  24BC  23             INC HL                
  24BD  13             INC DE                
  24BE  18f8           JR 24B8               

L00_24C0:      ; entrée système 495Fh ; 7 références
  24C0  1a             LD A,(DE)             
  24C1  b7             OR A                  
  24C2  28f4           JR Z,24B8             
  24C4  13             INC DE                
  24C5  18f9           JR 24C0               

L00_24C7:      ; entrée système 4963h, 592Eh, 5CC8h, 5DB2h ; 15 références
  24C7  d5             PUSH DE               
  24C8  e5             PUSH HL               
  24C9  dde5           PUSH IX               
  24CB  d5             PUSH DE               
  24CC  dde1           POP IX                
  24CE  56             LD D,(HL)             
  24CF  23             INC HL                
  24D0  dd5e00         LD E,(IX+0)           
  24D3  dd23           INC IX                
  24D5  7a             LD A,D                
  24D6  bb             CP E                  
  24D7  3801           JR C,24DA             
  24D9  7b             LD A,E                
L00_24DA:      ; vient de 00:24D7
  24DA  47             LD B,A                
L00_24DB:      ; vient de 00:24E4
  24DB  7e             LD A,(HL)             
  24DC  23             INC HL                
  24DD  ddbe00         CP (IX+0)             
  24E0  dd23           INC IX                
  24E2  2004           JR NZ,24E8            
  24E4  10f5           DJNZ 24DB             
  24E6  7a             LD A,D                
  24E7  bb             CP E                  
L00_24E8:      ; vient de 00:24E2
  24E8  dde1           POP IX                
  24EA  e1             POP HL                
  24EB  d1             POP DE                
  24EC  c9             RET                   

L00_24ED:      ; adresse et masque du bit A du tableau CF8Bh (numéros d'équations attachées) ; entrée système 4967h ; vient de 00:2039, 03:7BDE, 03:7BFC, 0D:4967
  24ED  218bcf         LD HL,CF8B            
L00_24F0:      ; entrée système 496Bh ; 10 références
  24F0  c5             PUSH BC               
  24F1  4f             LD C,A                
  24F2  e6f8           AND F8                
  24F4  0f             RRCA                  
  24F5  0f             RRCA                  
  24F6  0f             RRCA                  
  24F7  5f             LD E,A                
  24F8  1600           LD D,00               
  24FA  19             ADD HL,DE             
  24FB  e5             PUSH HL               
  24FC  79             LD A,C                
  24FD  e607           AND 07                
  24FF  5f             LD E,A                
  2500  7e             LD A,(HL)             
  2501  210b25         LD HL,250B            
  2504  19             ADD HL,DE             
  2505  4e             LD C,(HL)             
  2506  a1             AND C                 
  2507  79             LD A,C                
  2508  e1             POP HL                
  2509  c1             POP BC                
  250A  c9             RET                   

  250B  db 01h,02h,04h,08h,10h,20h,40h,80h,2Bh,61h,81h,78h,2Bh,61h,80h,3Dh
  251B  db 30h,00h,61h,00h,41h,4Ch,4Ch,00h,41h,6Eh,73h,00h

  2527  db "ARC=",0

  252C  db "Are you sure?",0

  253A  db 62h,00h

  253C  db "bound",0

  2542  db "CATALOG",0

  254A  db "coef",0

  254F  db "CONS",0

  2554  db "CONSTANT",0

  255D  db "CPLX",0

  2562  db "Defaults set",0

  256F  db "DELETE",0

  2576  db "difTol",0

  257D  db "DIST=",0

  2583  db "Done",0

  2588  db "dr/d"

  258C  db C1h,3Dh,00h

  258F  db "dx/dt=",0

  2596  db "dy/dt=",0

  259D  db "dy/dx=",0

  25A4  db "eqn:",0

  25A9  db "EQU ",0

  25AE  db "ERR ",0

  25B3  db "ERROR ",0

  25BA  db "Eval ",0

  25C0  db "ExpR",0

  25C5  db " FAIL",0

  25CB  db "FORECAST:",0

  25D5  db "GDB ",0

  25DA  db "INFLC",0

  25E0  db "INTERPOLATE",0

  25EC  db "left-rt=",0

  25F5  db "LinR",0

  25FA  db "LIST",0

  25FF  db "list length mismatch",0

  2614  db 4Ch,6Eh,52h,00h

  2618  db "MATR",0

  261D  db "MATRX",0

  2623  db "Mem cleared",0

  262F  db "MEM FREE ",0

  2639  db 6Eh,00h

  263B  db "Name",0

  2640  db "Name=",0

  2646  db "Number",0

  264D  db 4Fh,4Bh,00h

  2650  db "order",0

  2656  db "POLY",0

  265B  db "P2Reg",0

  2661  db "P3Reg",0

  2667  db "P4Reg",0

  266D  db "PIC ",0

  2672  db "PRegC",0

  2678  db "PRGM",0

  267D  db "PROGRAM",0

  2685  db "PwrR",0

  268A  db "corr",0

  268F  db 52h,41h,4Dh,00h

  2693  db "WINDOW",0

  269A  db "Rcl ",0

  269F  db "REAL",0

  26A4  db 52h,4Fh,4Dh,00h

  26A8  db "Minimum",0

  26B0  db "Maximum",0

  26B8  db "Intersection",0

  26C5  db "First curve?",0

  26D2  db "Second curve?",0

  26E0  db 51h,31h,00h,51h,33h,00h

  26E6  db "minX",0

  26EB  db "maxX",0

  26F0  db 4Dh,65h,64h,00h

  26F4  db "Lower Limit?",0

  2701  db "Upper Limit?",0

  270E  db "Left Bound?",0

  271A  db "Right Bound?",0

  2727  db "Guess?",0

  272E  db "ROOT",0

  2733  db "Enter self test?     1.6   ",0

  274F  db "SIMULT",0

  2756  db "STAT",0

  275B  db "Sto ",0

  2760  db "STRN",0

  2765  db "STRNG",0

  276B  db 53h,78h,00h,74h,3Dh,00h

  2771  db "tMax",0

  2776  db "tMin",0

  277B  db 74h,6Fh,6Ch,00h

  277F  db "TOLERANCE",0

  2789  db "tPlot",0

  278F  db "tStep",0

  2795  db "Value=",0

  279C  db "VARIABLES",0

  27A6  db "CATALOG/VARIABLES",0

  27B8  db "VECT",0

  27BD  db "VECTOR",0

  27C4  db "VECTR",0

  27CA  db "WARNING",0

  27D2  db 78h,3Dh,00h

  27D5  db "xFact",0

  27DB  db "xlist",0

  27E1  db "xMax",0

  27E6  db "xMin",0

  27EB  db "xScl",0

  27F0  db CBh,00h

  27F2  db "yFact",0

  27F8  db "YICPT",0

  27FE  db "ylist",0

  2804  db "yMax",0

  2809  db "yMin",0

  280E  db "yScl",0

  2813  db "ZOOM FACTORS",0

  2820  db C1h,3Dh,00h,C1h,4Dh,61h,78h,00h,C1h,4Dh,69h,6Eh,00h,C1h

  282E  db "Step",0

  2833  db C6h,78h,00h,C6h,78h,12h,00h,C7h,78h,00h,08h

  283E  db "f(x)=",0

  2844  db 2Ch,81h,78h,81h,00h,BFh,00h

  284B  db "Plot1",0

  2851  db "Plot2",0

  2857  db "Plot3",0

  285D  db "TABLE SETUP",0

  2869  db "TblStart",0

  2872  db BEh,54h,62h,6Ch,00h

  2877  db "Type"

  287B  db ECh,00h

  287D  db "Freq=",0

  2883  db "Xlist Name=",0

  288F  db "Ylist Name=",0

  289B  db "Mark=",0

  28A1  db "STAT PLOTS",0

  28AC  db 4Fh,6Eh,00h,4Fh,66h,66h,00h

  28B3  db "EStep",0

  28B9  db "xRes",0

  28BE  db E8h,00h,E9h,00h,EAh,00h,2Ah,00h,78h,00h,DAh,DBh,00h,DCh,DDh,00h
  28CE  db DEh,DFh,00h,E0h,E1h,00h,E2h,E3h,00h,5Fh,5Fh,00h

  28DA  db "________",0

  28E3  db "Again?",0

  28EA  db 59h,2Fh,4Eh,00h,E5h,E5h,F5h,D5h,E5h,21h,0Bh,00h

  28F6  db "9V+^"

  28FA  db DBh,05h

  28FC  db "w+6)+6"

  2902  db 13h,2Bh,2Bh,1Ah,13h,77h,23h,1Ah,13h,77h,1Ah,D3h,05h,E1h,D1h,F1h
  2912  db C9h

L00_2913:      ; entrée système 4973h ; vient de 0D:4973
  2913  e3             EX (SP),HL            
  2914  f5             PUSH AF               
  2915  7d             LD A,L                
  2916  d305           OUT (05),A            ; écriture port 5 : page en 4000h
  2918  f1             POP AF                
  2919  e1             POP HL                
  291A  c9             RET                   

L00_291B:      ; entrée système 4976h ; vient de 0D:4976
  291B  e3             EX (SP),HL            
  291C  f5             PUSH AF               
  291D  d5             PUSH DE               
  291E  5e             LD E,(HL)             
  291F  23             INC HL                
  2920  56             LD D,(HL)             
  2921  23             INC HL                
  2922  7e             LD A,(HL)             
  2923  d305           OUT (05),A            ; écriture port 5 : page en 4000h
  2925  eb             EX DE,HL              
  2926  d1             POP DE                
  2927  f1             POP AF                
  2928  e3             EX (SP),HL            
  2929  c9             RET                   

L00_292A:      ; entrée système 4979h, 56BBh ; vient de 0D:4979, 0D:56BB
  292A  cdee286b590c   CALL 28EE             ; appel inter-pages -> 0C:596B 

L00_2930:      ; entrée système 56B0h ; vient de 0D:56B0
  2930  cdee288f520c   CALL 28EE             ; appel inter-pages -> 0C:528F 

L00_2936:      ; entrée système 56B4h ; vient de 0D:56B4
  2936  cdee28aa530c   CALL 28EE             ; appel inter-pages -> 0C:53AA 

L00_293C:      ; routine de contexte, rangée comme cinquième routine en 0B:74C7 ; routine de contexte, rangée comme cinquième routine en 0B:76AF ; entrée système 56ACh ; vient de 0D:56AC
  293C  cdee280b520c   CALL 28EE             ; appel inter-pages -> 0C:520B 

L00_2942:      ; vient de 0B:74F3
  2942  cd1b29a6540c   CALL 291B             ; saut inter-pages -> 0C:54A6 

L00_2948:      ; 6 références
  2948  cdee28d4550c   CALL 28EE             ; appel inter-pages -> 0C:55D4 

L00_294E:      ; vient de 0B:7653
  294E  cd1b29d2540c   CALL 291B             ; saut inter-pages -> 0C:54D2 

L00_2954:      ; vient de 0B:787B, 0B:7942
  2954  cdee280e570c   CALL 28EE             ; appel inter-pages -> 0C:570E 

L00_295A:      ; vient de 0B:7939
  295A  cdee288d560c   CALL 28EE             ; appel inter-pages -> 0C:568D 

L00_2960:      ; vient de 0B:793C
  2960  cdee28e5560c   CALL 28EE             ; appel inter-pages -> 0C:56E5 

L00_2966:      ; entrée système 567Ah ; vient de 0C:53D2, 0C:54E3, 0D:567A
  2966  cd1b2935740b   CALL 291B             ; saut inter-pages -> 0B:7435 

L00_296C:      ; entrée système 567Dh ; vient de 0D:567D
  296C  cdee28a7740b   CALL 28EE             ; appel inter-pages -> 0B:74A7 

L00_2972:      ; entrée système 5681h ; vient de 0C:5224, 0D:5681
  2972  cdee2874750b   CALL 28EE             ; appel inter-pages -> 0B:7574 

L00_2978:      ; entrée système 5685h ; vient de 0C:5133, 0C:5726, 0D:5685
  2978  cdee285c780b   CALL 28EE             ; appel inter-pages -> 0B:785C 

L00_297E:      ; entrée système 5689h ; vient de 0C:5201, 0C:570B, 0D:5689
  297E  cdee285f780b   CALL 28EE             ; appel inter-pages -> 0B:785F 

L00_2984:      ; routine de contexte, rangée comme sixième routine en 0C:514D ; entrée système 568Dh ; vient de 0D:568D
  2984  cdee2846790b   CALL 28EE             ; appel inter-pages -> 0B:7946 

L00_298A:      ; entrée système 5691h ; vient de 0C:547A, 0D:5691
  298A  cdee28bd7a0b   CALL 28EE             ; appel inter-pages -> 0B:7ABD 

L00_2990:      ; entrée système 5695h ; vient de 0D:5695
  2990  cdee284b7b0b   CALL 28EE             ; appel inter-pages -> 0B:7B4B 

L00_2996:      ; entrée système 5657h ; vient de 0C:6170, 0D:5657
  2996  cd1b2956660b   CALL 291B             ; saut inter-pages -> 0B:6656 

L00_299C:      ; entrée système 56CDh ; vient de 0B:6170, 0D:56CD
  299C  cdee2896650c   CALL 28EE             ; appel inter-pages -> 0C:6596 

L00_29A2:      ; entrée système 56D5h ; vient de 0B:62B0, 0B:6306, 0D:56D5
  29A2  cdee2815660c   CALL 28EE             ; appel inter-pages -> 0C:6615 

L00_29A8:      ; entrée système 56D1h ; vient de 0B:62E5, 0D:56D1, 0D:60AA
  29A8  cdee28a0650c   CALL 28EE             ; appel inter-pages -> 0C:65A0 

L00_29AE:      ; entrée système 56C9h ; vient de 0B:639F, 0D:56C9
  29AE  cdee2808640c   CALL 28EE             ; appel inter-pages -> 0C:6408 

L00_29B4:      ; routine de contexte, rangée comme troisième routine en 0B:74C1 ; routine de contexte, rangée comme troisième routine en 0C:53E3 ; routine de contexte, rangée comme troisième routine en 0B:76A9 ; entrée système 561Ch ; vient de 0C:55B6, 0C:5FCF, 0D:561C
  29B4  cdee28374f0b   CALL 28EE             ; appel inter-pages -> 0B:4F37 

L00_29BA:      ; vient de 0A:68BF, 0A:68E8
  29BA  cdee28705a0d   CALL 28EE             ; appel inter-pages -> 0D:5A70 

L00_29C0:      ; vient de 0A:6707, 0A:674A
  29C0  cdee28f9570d   CALL 28EE             ; appel inter-pages -> 0D:57F9 

L00_29C6:      ; 8 références
  29C6  cdee28405a0d   CALL 28EE             ; appel inter-pages -> 0D:5A40 

L00_29CC:      ; entrée système 5548h ; vient de 0D:5548
  29CC  cdee287f530a   CALL 28EE             ; appel inter-pages -> 0A:537F 

L00_29D2:      ; entrée système 53CEh ; vient de 0C:5C9D, 0D:53CE
  29D2  cdee28d75e09   CALL 28EE             ; appel inter-pages -> 09:5ED7 

L00_29D8:      ; entrée système 5410h ; vient de 0A:592D, 0D:5410
  29D8  cdee281d6009   CALL 28EE             ; appel inter-pages -> 09:601D 

L00_29DE:      ; entrée système 5432h ; vient de 0A:5663, 0D:5432
  29DE  cdee28e36109   CALL 28EE             ; appel inter-pages -> 09:61E3 

L00_29E4:      ; entrée système 543Ah ; vient de 0A:57C5, 0A:5A19, 0C:5401, 0C:6075, 0D:543A
  29E4  cdee28766209   CALL 28EE             ; appel inter-pages -> 09:6276 

L00_29EA:      ; entrée système 55EDh ; vient de 09:57F6, 0D:55ED
  29EA  cdee2874420b   CALL 28EE             ; appel inter-pages -> 0B:4274 

L00_29F0:      ; vient de 09:586C
  29F0  cdee28ba580d   CALL 28EE             ; appel inter-pages -> 0D:58BA 

L00_29F6:      ; entrée système 537Dh ; vient de 0D:537D
  29F6  cdee28174809   CALL 28EE             ; appel inter-pages -> 09:4817 

L00_29FC:      ; entrée système 5381h ; vient de 0A:6906, 0D:5381
  29FC  cdee28554809   CALL 28EE             ; appel inter-pages -> 09:4855 

L00_2A02:      ; entrée système 571Ch ; vient de 0D:571C
  2A02  cdee28185409   CALL 28EE             ; appel inter-pages -> 09:5418 

L00_2A08:      ; entrée système 555Fh ; vient de 08:6431, 0D:555F
  2A08  cdee284f5b0a   CALL 28EE             ; appel inter-pages -> 0A:5B4F 

L00_2A0E:      ; entrée système 5643h ; vient de 08:5EB9, 0D:5643
  2A0E  cdee284a610b   CALL 28EE             ; appel inter-pages -> 0B:614A 

L00_2A14:      ; entrée système 56D9h ; vient de 08:4413, 08:441B, 0D:56D9
  2A14  cdee28e5660c   CALL 28EE             ; appel inter-pages -> 0C:66E5 

L00_2A1A:      ; entrée système 527Dh ; vient de 0A:659D, 0D:527D
  2A1A  cdee280e4708   CALL 28EE             ; appel inter-pages -> 08:470E 

L00_2A20:      ; entrée système 52D5h ; vient de 0B:5B9A, 0B:5BD9, 0B:5C15, 0D:52D5
  2A20  cdee28025008   CALL 28EE             ; appel inter-pages -> 08:5002 

L00_2A26:      ; entrée système 51C9h ; vient de 09:6545, 0D:51C9
  2A26  cdee28ad6307   CALL 28EE             ; appel inter-pages -> 07:63AD 

L00_2A2C:      ; vient de 07:47BB
  2A2C  cdee28fb590d   CALL 28EE             ; appel inter-pages -> 0D:59FB 

L00_2A32:      ; entrée système 515Fh ; vient de 09:46F5, 0A:581E, 0D:515F
  2A32  cdee28894807   CALL 28EE             ; appel inter-pages -> 07:4889 

L00_2A38:      ; entrée système 5163h ; vient de 0A:59DA, 0D:5163
  2A38  cdee28954807   CALL 28EE             ; appel inter-pages -> 07:4895 

L00_2A3E:      ; entrée système 5167h ; vient de 0A:5854, 0D:5167
  2A3E  cd1b29b44807   CALL 291B             ; saut inter-pages -> 07:48B4 

L00_2A44:      ; entrée système 516Ah ; vient de 0A:5857, 0D:516A
  2A44  cd1b29c24807   CALL 291B             ; saut inter-pages -> 07:48C2 

L00_2A4A:      ; entrée système 5171h ; vient de 0A:5862, 0D:5171
  2A4A  cd1b29d04807   CALL 291B             ; saut inter-pages -> 07:48D0 

L00_2A50:      ; entrée système 5178h ; vient de 0A:586C, 0D:5178
  2A50  cd1b29de4807   CALL 291B             ; saut inter-pages -> 07:48DE 

L00_2A56:      ; entrée système 517Fh ; vient de 0A:5871, 0D:517F
  2A56  cd1b29ec4807   CALL 291B             ; saut inter-pages -> 07:48EC 

L00_2A5C:      ; entrée système 5186h ; vient de 0A:5867, 0D:5186
  2A5C  cd1b29fa4807   CALL 291B             ; saut inter-pages -> 07:48FA 

L00_2A62:      ; entrée système 519Dh ; vient de 0A:59CC, 0D:519D
  2A62  cdee28765507   CALL 28EE             ; appel inter-pages -> 07:5576 

L00_2A68:      ; entrée système 51ADh ; vient de 0A:58E4, 0D:51AD
  2A68  cdee28935707   CALL 28EE             ; appel inter-pages -> 07:5793 

L00_2A6E:      ; entrée système 51B1h ; vient de 0A:5683, 0A:5996, 0D:51B1
  2A6E  cdee28975707   CALL 28EE             ; appel inter-pages -> 07:5797 

L00_2A74:      ; entrée système 51B5h ; 8 références
  2A74  cdee28985707   CALL 28EE             ; appel inter-pages -> 07:5798 

L00_2A7A:      ; entrée système 5201h ; vient de 07:443D, 07:4471, 0D:5201
  2A7A  cdee28764408   CALL 28EE             ; appel inter-pages -> 08:4476 

L00_2A80:      ; entrée système 5676h ; vient de 07:470F, 0D:5676
  2A80  cdee2888730b   CALL 28EE             ; appel inter-pages -> 0B:7388 

L00_2A86:      ; entrée système 5107h ; vient de 0A:66A4, 0C:5284, 0D:5107
  2A86  cdee28574007   CALL 28EE             ; appel inter-pages -> 07:4057 

L00_2A8C:      ; entrée système 510Bh ; vient de 0B:7604, 0B:7815, 0C:5598, 0D:510B
  2A8C  cdee28a94007   CALL 28EE             ; appel inter-pages -> 07:40A9 

L00_2A92:      ; entrée système 510Fh ; vient de 0B:7C09, 0C:5577, 0D:510F
  2A92  cdee280c4107   CALL 28EE             ; appel inter-pages -> 07:410C 

L00_2A98:      ; entrée système 5117h ; vient de 0B:766F, 0C:5541, 0D:5117
  2A98  cdee28984107   CALL 28EE             ; appel inter-pages -> 07:4198 

L00_2A9E:      ; entrée système 5133h ; vient de 09:6223, 0D:5133
  2A9E  cdee28dc4307   CALL 28EE             ; appel inter-pages -> 07:43DC 

L00_2AA4:      ; entrée système 5137h ; vient de 09:62ED, 0D:5137
  2AA4  cdee28434407   CALL 28EE             ; appel inter-pages -> 07:4443 

L00_2AAA:      ; entrée système 5153h ; vient de 09:533B, 0D:5153
  2AAA  cdee28204607   CALL 28EE             ; appel inter-pages -> 07:4620 

L00_2AB0:      ; entrée système 5157h ; 7 références
  2AB0  cdee28824607   CALL 28EE             ; appel inter-pages -> 07:4682 

L00_2AB6:      ; entrée système 4125h ; vient de 0D:4125
  2AB6  cdee28654707   CALL 28EE             ; appel inter-pages -> 07:4765 

L00_2ABC:      ; entrée système 53B6h ; vient de 06:7401, 07:5C4A, 0D:53B6
  2ABC  cdee28445e09   CALL 28EE             ; appel inter-pages -> 09:5E44 

L00_2AC2:      ; entrée système 5618h ; 6 références
  2AC2  cdee281e4f0b   CALL 28EE             ; appel inter-pages -> 0B:4F1E 

L00_2AC8:      ; entrée système 50C1h ; vient de 0B:71BB, 0D:50C1
  2AC8  cdee28e27306   CALL 28EE             ; appel inter-pages -> 06:73E2 

L00_2ACE:      ; entrée système 50D1h ; vient de 08:7D54, 0D:50D1
  2ACE  cdee28197b06   CALL 28EE             ; appel inter-pages -> 06:7B19 

L00_2AD4:      ; entrée système 50D5h ; vient de 08:7D5A, 0D:50D5
  2AD4  cdee281e7b06   CALL 28EE             ; appel inter-pages -> 06:7B1E 

L00_2ADA:      ; entrée système 5628h ; vient de 06:6B60, 0C:5746, 0C:605D, 0D:5628
  2ADA  cdee282d500b   CALL 28EE             ; appel inter-pages -> 0B:502D 

L00_2AE0:      ; entrée système 5351h ; vient de 06:6C05, 06:6C40, 0D:5351
  2AE0  cdee28716208   CALL 28EE             ; appel inter-pages -> 08:6271 

L00_2AE6:      ; entrée système 5369h ; vient de 06:6D77, 06:709B, 0D:5369
  2AE6  cdee28357d08   CALL 28EE             ; appel inter-pages -> 08:7D35 

L00_2AEC:      ; entrée système 51A1h ; vient de 06:703C, 0D:51A1
  2AEC  cdee286b5607   CALL 28EE             ; appel inter-pages -> 07:566B 

L00_2AF2:      ; entrée système 50B2h ; vient de 0A:582C, 0D:50B2
  2AF2  cd1b294e7106   CALL 291B             ; saut inter-pages -> 06:714E 

L00_2AF8:      ; entrée système 50B5h ; vient de 0A:5831, 0D:50B5
  2AF8  cd1b29777106   CALL 291B             ; saut inter-pages -> 06:7177 

L00_2AFE:      ; entrée système 50BBh ; vient de 0A:59D7, 0D:50BB
  2AFE  cd1b299b7106   CALL 291B             ; saut inter-pages -> 06:719B 

L00_2B04:      ; entrée système 50B8h ; vient de 0A:59E6, 0D:50B8
  2B04  cd1b299b7106   CALL 291B             ; saut inter-pages -> 06:719B 

L00_2B0A:      ; entrée système 56A8h ; vient de 06:6813, 0D:56A8
  2B0A  cdee287e500c   CALL 28EE             ; appel inter-pages -> 0C:507E 

L00_2B10:      ; entrée système 5620h ; vient de 06:69A1, 0D:5620
  2B10  cdee28e84f0b   CALL 28EE             ; appel inter-pages -> 0B:4FE8 

L00_2B16:      ; entrée système 5609h ; vient de 06:693B, 0D:5609
  2B16  cd1b29dc4c0b   CALL 291B             ; saut inter-pages -> 0B:4CDC 

L00_2B1C:      ; entrée système 512Fh ; 6 références
  2B1C  cdee28a64307   CALL 28EE             ; appel inter-pages -> 07:43A6 

L00_2B22:      ; entrée système 512Bh ; 7 références
  2B22  cdee286a4307   CALL 28EE             ; appel inter-pages -> 07:436A 

L00_2B28:      ; entrée système 562Ch ; vient de 06:654E, 0D:562C
  2B28  cdee2837500b   CALL 28EE             ; appel inter-pages -> 0B:5037 

L00_2B2E:      ; vient de 06:66DC
  2B2E  cdee2856560c   CALL 28EE             ; appel inter-pages -> 0C:5656 

L00_2B34:      ; entrée système 5095h ; vient de 0B:4F51, 0C:55FA, 0D:5095
  2B34  cdee28b86106   CALL 28EE             ; appel inter-pages -> 06:61B8 

L00_2B3A:      ; entrée système 5099h ; vient de 0B:7B89, 0C:546C, 0C:55FD, 0C:561F, 0D:5099
  2B3A  cdee28026206   CALL 28EE             ; appel inter-pages -> 06:6202 

L00_2B40:      ; entrée système 509Dh ; vient de 0C:6043, 0D:509D
  2B40  cdee28d56506   CALL 28EE             ; appel inter-pages -> 06:65D5 

L00_2B46:      ; vient de 06:5AD1
  2B46  cd1b29ba4c09   CALL 291B             ; saut inter-pages -> 09:4CBA 

L00_2B4C:      ; entrée système 5460h ; vient de 06:5B76, 0D:5460
  2B4C  cdee28106509   CALL 28EE             ; appel inter-pages -> 09:6510 

L00_2B52:      ; entrée système 51C1h ; vient de 06:5D2A, 0D:51C1
  2B52  cdee28136207   CALL 28EE             ; appel inter-pages -> 07:6213 

L00_2B58:      ; entrée système 55F1h ; vient de 0D:55F1
  2B58  cdee2810430b   CALL 28EE             ; appel inter-pages -> 0B:4310 

L00_2B5E:      ; entrée système 5426h ; vient de 06:5E66, 0D:5426
  2B5E  cdee289a6109   CALL 28EE             ; appel inter-pages -> 09:619A 

L00_2B64:      ; vient de 09:4CAE
  2B64  cd1b29ce5a06   CALL 291B             ; saut inter-pages -> 06:5ACE 

L00_2B6A:      ; entrée système 5067h ; vient de 0B:726F, 0D:5067
  2B6A  cdee284c5b06   CALL 28EE             ; appel inter-pages -> 06:5B4C 

L00_2B70:      ; entrée système 5083h ; vient de 0B:43DB, 0B:6D3D, 0B:6E33, 0D:5083
  2B70  cdee28d55d06   CALL 28EE             ; appel inter-pages -> 06:5DD5 

L00_2B76:      ; entrée système 507Bh ; vient de 0B:4354, 0B:733B, 0B:7369, 0D:507B
  2B76  cdee287e5d06   CALL 28EE             ; appel inter-pages -> 06:5D7E 

L00_2B7C:      ; entrée système 5446h ; vient de 06:58C7, 0C:57D7, 0C:6592, 0D:5446, 0D:5F68
  2B7C  cdee28916209   CALL 28EE             ; appel inter-pages -> 09:6291 

L00_2B82:      ; entrée système 53FEh ; vient de 06:5943, 06:5B65, 06:5E40, 0D:53FE
  2B82  cdee28a35f09   CALL 28EE             ; appel inter-pages -> 09:5FA3 

L00_2B88:      ; entrée système 5405h ; 6 références
  2B88  cdee28da5f09   CALL 28EE             ; appel inter-pages -> 09:5FDA 

L00_2B8E:      ; entrée système 53C2h ; 9 références
  2B8E  cdee289c5e09   CALL 28EE             ; appel inter-pages -> 09:5E9C 

L00_2B94:      ; entrée système 541Ch ; vient de 06:5A13, 06:5E7A, 0D:541C
  2B94  cdee28d36009   CALL 28EE             ; appel inter-pages -> 09:60D3 

L00_2B9A:      ; entrée système 51DDh ; 16 références
  2B9A  cdee28e26707   CALL 28EE             ; appel inter-pages -> 07:67E2 

L00_2BA0:      ; entrée système 53C6h ; 7 références
  2BA0  cdee28af5e09   CALL 28EE             ; appel inter-pages -> 09:5EAF 

L00_2BA6:      ; entrée système 5442h ; 9 références
  2BA6  cdee28896209   CALL 28EE             ; appel inter-pages -> 09:6289 

L00_2BAC:      ; routine de contexte, rangée comme troisième routine en 0B:7450 ; routine de contexte, rangée comme troisième routine en 06:5765 ; entrée système 5624h ; 6 références
  2BAC  cdee281d500b   CALL 28EE             ; appel inter-pages -> 0B:501D 

L00_2BB2:      ; entrée système 5091h ; vient de 0B:7AED, 0D:5091
  2BB2  cdee288f6106   CALL 28EE             ; appel inter-pages -> 06:618F 

L00_2BB8:      ; entrée système 5191h ; vient de 06:5574, 06:70A7, 0B:4DD4, 0B:7A85, 0D:5191
  2BB8  cdee28a24f07   CALL 28EE             ; appel inter-pages -> 07:4FA2 

L00_2BBE:      ; entrée système 5195h ; 6 références
  2BBE  cdee28e05107   CALL 28EE             ; appel inter-pages -> 07:51E0 

L00_2BC4:      ; entrée système 5605h ; vient de 06:55C8, 0C:56FA, 0D:5605
  2BC4  cdee28914c0b   CALL 28EE             ; appel inter-pages -> 0B:4C91 

L00_2BCA:      ; entrée système 50CDh ; vient de 0D:50CD
  2BCA  cdee28d37a06   CALL 28EE             ; appel inter-pages -> 06:7AD3 

L00_2BD0:      ; entrée système 5189h ; vient de 06:580C, 0D:5189
  2BD0  cdee281e4907   CALL 28EE             ; appel inter-pages -> 07:491E 

L00_2BD6:      ; entrée système 505Ch ; vient de 0C:5674, 0C:567F, 0D:505C
  2BD6  cdee28c65506   CALL 28EE             ; appel inter-pages -> 06:55C6 

L00_2BDC:      ; entrée système 53D2h ; 27 références
  2BDC  cdee28e05e09   CALL 28EE             ; appel inter-pages -> 09:5EE0 

L00_2BE2:      ; entrée système 53F0h ; 6 références
  2BE2  cdee28765f09   CALL 28EE             ; appel inter-pages -> 09:5F76 

L00_2BE8:      ; entrée système 53FAh ; vient de 06:4C82, 06:5A50, 06:5E33, 0C:6147, 0D:53FA
  2BE8  cdee28925f09   CALL 28EE             ; appel inter-pages -> 09:5F92 

L00_2BEE:      ; entrée système 544Eh ; vient de 06:4CA6, 06:5E56, 0C:5303, 0D:544E
  2BEE  cdee28f56209   CALL 28EE             ; appel inter-pages -> 09:62F5 

L00_2BF4:      ; entrée système 5414h ; vient de 06:4D29, 0D:5414
  2BF4  cdee28326009   CALL 28EE             ; appel inter-pages -> 09:6032 

L00_2BFA:      ; entrée système 53BAh ; vient de 06:4D48, 0D:53BA
  2BFA  cdee28725e09   CALL 28EE             ; appel inter-pages -> 09:5E72 

L00_2C00:      ; entrée système 53AEh ; 43 références
  2C00  cdee28075e09   CALL 28EE             ; appel inter-pages -> 09:5E07 

L00_2C06:      ; entrée système 53AAh ; 10 références
  2C06  cdee28f25d09   CALL 28EE             ; appel inter-pages -> 09:5DF2 

L00_2C0C:      ; entrée système 4FACh ; vient de 0B:682B, 0D:4FAC
  2C0C  cdee281f4b06   CALL 28EE             ; appel inter-pages -> 06:4B1F 

L00_2C12:      ; entrée système 4FB0h ; vient de 0B:6839, 0D:4FB0
  2C12  cdee28a14b06   CALL 28EE             ; appel inter-pages -> 06:4BA1 

L00_2C18:      ; entrée système 4FB4h ; vient de 0B:6824, 0D:4FB4
  2C18  cdee28a54b06   CALL 28EE             ; appel inter-pages -> 06:4BA5 

L00_2C1E:      ; entrée système 4FCCh ; vient de 0D:4FCC
  2C1E  cdee28f14b06   CALL 28EE             ; appel inter-pages -> 06:4BF1 

L00_2C24:      ; entrée système 4FD7h ; vient de 0C:52E9, 0D:4FD7
  2C24  cdee28b14c06   CALL 28EE             ; appel inter-pages -> 06:4CB1 

L00_2C2A:      ; entrée système 4FE7h ; vient de 0C:61B7, 0D:4FE7
  2C2A  cdee28164d06   CALL 28EE             ; appel inter-pages -> 06:4D16 

L00_2C30:      ; entrée système 4FEBh ; vient de 0C:62C0, 0D:4FEB
  2C30  cdee28284d06   CALL 28EE             ; appel inter-pages -> 06:4D28 

L00_2C36:      ; entrée système 4FEFh ; vient de 0C:5372, 0C:62C3, 0D:4FEF
  2C36  cdee28414d06   CALL 28EE             ; appel inter-pages -> 06:4D41 

L00_2C3C:      ; entrée système 4FF3h ; 6 références
  2C3C  cdee285e4d06   CALL 28EE             ; appel inter-pages -> 06:4D5E 

L00_2C42:      ; entrée système 4FF7h ; 11 références
  2C42  cdee28274e06   CALL 28EE             ; appel inter-pages -> 06:4E27 

L00_2C48:      ; entrée système 5007h ; vient de 0C:54C1, 0D:5007
  2C48  cdee28b74e06   CALL 28EE             ; appel inter-pages -> 06:4EB7 

L00_2C4E:      ; entrée système 500Bh ; vient de 0D:500B, 0D:6177, 0D:61AA
  2C4E  cdee28bf4e06   CALL 28EE             ; appel inter-pages -> 06:4EBF 

L00_2C54:      ; entrée système 500Fh, 6152h ; vient de 0D:500F, 0D:6152
  2C54  cd1b29c44e06   CALL 291B             ; saut inter-pages -> 06:4EC4 

L00_2C5A:      ; entrée système 5012h, 5EDDh, 61EDh ; 8 références
  2C5A  cdee28fd4e06   CALL 28EE             ; appel inter-pages -> 06:4EFD 

L00_2C60:      ; entrée système 501Eh ; vient de 0C:58D1, 0C:59ED, 0C:5A03, 0C:5A11, 0D:501E
  2C60  cdee28a24f06   CALL 28EE             ; appel inter-pages -> 06:4FA2 

L00_2C66:      ; entrée système 5022h ; vient de 0C:5B8B, 0D:5022
  2C66  cdee28a54f06   CALL 28EE             ; appel inter-pages -> 06:4FA5 

L00_2C6C:      ; entrée système 5026h ; vient de 0C:6179, 0D:5026
  2C6C  cd1b29b94f06   CALL 291B             ; saut inter-pages -> 06:4FB9 

L00_2C72:      ; entrée système 5029h ; vient de 0C:617E, 0D:5029
  2C72  cd1b29c74f06   CALL 291B             ; saut inter-pages -> 06:4FC7 

L00_2C78:      ; entrée système 5030h ; vient de 0D:5030
  2C78  cdee28d74f06   CALL 28EE             ; appel inter-pages -> 06:4FD7 

L00_2C7E:      ; entrée système 5034h ; vient de 0D:5034
  2C7E  cdee28e44f06   CALL 28EE             ; appel inter-pages -> 06:4FE4 

L00_2C84:      ; entrée système 503Ch ; vient de 0B:683D, 0C:5212, 0D:503C
  2C84  cdee28885006   CALL 28EE             ; appel inter-pages -> 06:5088 

L00_2C8A:      ; entrée système 5040h ; vient de 0C:57F1, 0D:5040
  2C8A  cd1b298c5006   CALL 291B             ; saut inter-pages -> 06:508C 

L00_2C90:      ; entrée système 504Ah ; vient de 0D:504A
  2C90  cdee28cc5006   CALL 28EE             ; appel inter-pages -> 06:50CC 

L00_2C96:      ; entrée système 4FD0h, 6098h ; vient de 0B:62A7, 0C:595A, 0D:4FD0, 0D:6098
  2C96  cdee285f4c06   CALL 28EE             ; appel inter-pages -> 06:4C5F 

L00_2C9C:      ; entrée système 4FC0h ; 6 références
  2C9C  cdee28bf4b06   CALL 28EE             ; appel inter-pages -> 06:4BBF 

L00_2CA2:      ; entrée système 5634h ; vient de 06:4513, 0D:5634
  2CA2  cdee2886500b   CALL 28EE             ; appel inter-pages -> 0B:5086 

L00_2CA8:      ; entrée système 4FB8h ; vient de 0B:4642, 0B:5E98, 0B:7AD2, 0D:4FB8
  2CA8  cdee28b44b06   CALL 28EE             ; appel inter-pages -> 06:4BB4 

L00_2CAE:      ; entrée système 560Ch ; vient de 06:45E4, 0D:560C
  2CAE  cdee283b4d0b   CALL 28EE             ; appel inter-pages -> 0B:4D3B 

L00_2CB4:      ; entrée système 50C9h ; vient de 0B:5AE1, 0B:5B11, 0B:7AAC, 0D:50C9
  2CB4  cdee28da7806   CALL 28EE             ; appel inter-pages -> 06:78DA 

L00_2CBA:      ; entrée système 4FDBh ; vient de 0C:5458, 0D:4FDB, 0D:6043
  2CBA  cdee28e84c06   CALL 28EE             ; appel inter-pages -> 06:4CE8 

L00_2CC0:      ; entrée système 5003h ; vient de 0C:5466, 0C:5648, 0D:5003
  2CC0  cdee28b34e06   CALL 28EE             ; appel inter-pages -> 06:4EB3 

L00_2CC6:      ; entrée système 4FDFh ; vient de 0C:54B0, 0D:4FDF, 0D:6085
  2CC6  cdee28fc4c06   CALL 28EE             ; appel inter-pages -> 06:4CFC 

L00_2CCC:      ; entrée système 4FFFh, 6128h ; vient de 0C:54C9, 0C:562E, 0D:4FFF, 0D:6128
  2CCC  cdee28ac4e06   CALL 28EE             ; appel inter-pages -> 06:4EAC 

L00_2CD2:      ; entrée système 507Fh ; vient de 0C:5089, 0D:507F
  2CD2  cdee28d25d06   CALL 28EE             ; appel inter-pages -> 06:5DD2 

L00_2CD8:      ; entrée système 50EDh ; vient de 0D:50ED
  2CD8  cdee281a7c06   CALL 28EE             ; appel inter-pages -> 06:7C1A 

L00_2CDE:      ; entrée système 5059h ; 6 références
  2CDE  cd1b297a5306   CALL 291B             ; saut inter-pages -> 06:537A 

L00_2CE4:      ; entrée système 5087h ; 6 références
  2CE4  cdee28ea5d06   CALL 28EE             ; appel inter-pages -> 06:5DEA 

L00_2CEA:      ; entrée système 50E9h ; vient de 0B:4367, 0C:50B1, 0D:50E9
  2CEA  cdee28057c06   CALL 28EE             ; appel inter-pages -> 06:7C05 

L00_2CF0:      ; entrée système 514Fh ; vient de 06:442E, 09:5023, 09:5A06, 09:5D20, 0D:514F
  2CF0  cdee286f4507   CALL 28EE             ; appel inter-pages -> 07:456F 

L00_2CF6:      ; entrée système 4FFBh ; 10 références
  2CF6  cdee28824e06   CALL 28EE             ; appel inter-pages -> 06:4E82 

L00_2CFC:      ; entrée système 50C5h ; vient de 0C:56A2, 0D:50C5
  2CFC  cdee28c87506   CALL 28EE             ; appel inter-pages -> 06:75C8 

L00_2D02:      ; entrée système 4FC4h ; 6 références
  2D02  cdee28ca4b06   CALL 28EE             ; appel inter-pages -> 06:4BCA 

L00_2D08:      ; entrée système 4FBCh ; vient de 0B:45CA, 0B:5098, 0D:4FBC
  2D08  cdee28b74b06   CALL 28EE             ; appel inter-pages -> 06:4BB7 

L00_2D0E:      ; routine de contexte, rangée comme quatrième routine en 06:576B ; entrée système 5038h ; vient de 0B:544D, 0B:63F3, 0B:7B5B, 0D:5038
  2D0E  cdee28845006   CALL 28EE             ; appel inter-pages -> 06:5084 

L00_2D14:      ; routine de contexte, rangée comme cinquième routine en 06:4A41 ; routine de contexte, rangée comme cinquième routine en 06:43AE ; routine de contexte, rangée comme cinquième routine en 06:736B ; routine de contexte, rangée comme cinquième routine en 06:4A60 ; routine de contexte, rangée comme cinquième routine en 06:5777 ; routine de contexte, rangée comme cinquième routine en 06:7579 ; entrée système 5043h ; vient de 0B:6375, 0D:5043
  2D14  cdee288c5006   CALL 28EE             ; appel inter-pages -> 06:508C 

L00_2D1A:      ; entrée système 5016h ; vient de 0B:5044, 0B:513E, 0D:5016, 0D:60BB
  2D1A  cdee285e4f06   CALL 28EE             ; appel inter-pages -> 06:4F5E 

L00_2D20:      ; entrée système 51A9h ; vient de 06:4113, 06:448F, 06:4BB4, 06:766D, 0D:51A9
  2D20  cdee284a5707   CALL 28EE             ; appel inter-pages -> 07:574A 

L00_2D26:      ; entrée système 53B2h ; 23 références
  2D26  cdee281a5e09   CALL 28EE             ; appel inter-pages -> 09:5E1A 

L00_2D2C:      ; entrée système 5610h ; 11 références
  2D2C  cdee28854d0b   CALL 28EE             ; appel inter-pages -> 0B:4D85 

L00_2D32:      ; entrée système 5436h ; vient de 06:41FF, 06:5B50, 06:768B, 0D:5436
  2D32  cdee28336209   CALL 28EE             ; appel inter-pages -> 09:6233 

L00_2D38:      ; entrée système 4F9Ah ; 13 références
  2D38  cdee284f4106   CALL 28EE             ; appel inter-pages -> 06:414F 

L00_2D3E:      ; entrée système 5265h ; 6 références
  2D3E  cdee28e54608   CALL 28EE             ; appel inter-pages -> 08:46E5 

L00_2D44:      ; entrée système 4EFEh ; vient de 08:5CB0, 0D:4EFE
  2D44  cdee28fe6705   CALL 28EE             ; appel inter-pages -> 05:67FE 

L00_2D4A:      ; entrée système 4F32h ; vient de 08:5CA6, 0D:4F32
  2D4A  cdee28576805   CALL 28EE             ; appel inter-pages -> 05:6857 

L00_2D50:      ; entrée système 4F16h ; vient de 08:5BD0, 0D:4F16
  2D50  cdee282f6805   CALL 28EE             ; appel inter-pages -> 05:682F 

L00_2D56:      ; entrée système 4F02h ; vient de 08:5BBE, 08:5CA0, 0D:4F02
  2D56  cdee28046805   CALL 28EE             ; appel inter-pages -> 05:6804 

L00_2D5C:      ; entrée système 5593h ; vient de 05:4E67, 08:58AD, 08:7796, 0D:5593
  2D5C  cdee2873640a   CALL 28EE             ; appel inter-pages -> 0A:6473 

L00_2D62:      ; entrée système 4ED6h ; vient de 0D:4ED6
  2D62  cdee28984a05   CALL 28EE             ; appel inter-pages -> 05:4A98 

L00_2D68:      ; entrée système 4F5Ah ; vient de 08:656D, 08:65BC, 08:6DFB, 08:713C, 0D:4F5A
  2D68  cdee28026905   CALL 28EE             ; appel inter-pages -> 05:6902 

L00_2D6E:      ; entrée système 4F72h ; vient de 08:655D, 08:65E9, 08:6E62, 0D:4F72
  2D6E  cdee28416905   CALL 28EE             ; appel inter-pages -> 05:6941 

L00_2D74:      ; entrée système 4F62h ; vient de 08:6DDD, 08:715A, 0D:4F62
  2D74  cdee28276905   CALL 28EE             ; appel inter-pages -> 05:6927 

L00_2D7A:      ; entrée système 4F3Eh ; vient de 08:65E5, 08:7338, 0D:4F3E
  2D7A  cdee28696805   CALL 28EE             ; appel inter-pages -> 05:6869 

L00_2D80:      ; entrée système 4F0Ah ; vient de 08:5BF2, 08:5BF8, 0D:4F0A
  2D80  cdee280e6805   CALL 28EE             ; appel inter-pages -> 05:680E 

L00_2D86:      ; entrée système 4F6Eh ; vient de 08:720B, 0D:4F6E
  2D86  cdee283d6905   CALL 28EE             ; appel inter-pages -> 05:693D 

L00_2D8C:      ; entrée système 4F22h ; vient de 08:657E, 08:6E4A, 08:7303, 0D:4F22
  2D8C  cdee28406805   CALL 28EE             ; appel inter-pages -> 05:6840 

L00_2D92:      ; entrée système 4F5Eh ; vient de 08:6DEC, 08:714B, 0D:4F5E
  2D92  cdee28196905   CALL 28EE             ; appel inter-pages -> 05:6919 

L00_2D98:      ; entrée système 4F46h ; vient de 08:7211, 08:7293, 08:72FC, 0D:4F46
  2D98  cdee28756805   CALL 28EE             ; appel inter-pages -> 05:6875 

L00_2D9E:      ; entrée système 4F52h ; vient de 08:70A5, 0D:4F52
  2D9E  cdee28a36805   CALL 28EE             ; appel inter-pages -> 05:68A3 

L00_2DA4:      ; entrée système 4F4Ah ; vient de 08:77DE, 0D:4F4A
  2DA4  cdee287a6805   CALL 28EE             ; appel inter-pages -> 05:687A 

L00_2DAA:      ; entrée système 4F4Eh ; vient de 08:71C0, 08:7781, 0D:4F4E
  2DAA  cdee28816805   CALL 28EE             ; appel inter-pages -> 05:6881 

L00_2DB0:      ; entrée système 4F42h ; vient de 08:6E5C, 08:7154, 08:7222, 0D:4F42
  2DB0  cdee286e6805   CALL 28EE             ; appel inter-pages -> 05:686E 

L00_2DB6:      ; entrée système 4F36h ; vient de 08:7307, 0D:4F36
  2DB6  cdee285d6805   CALL 28EE             ; appel inter-pages -> 05:685D 

L00_2DBC:      ; entrée système 4F12h ; vient de 08:5C10, 08:6C4E, 0D:4F12
  2DBC  cdee28246805   CALL 28EE             ; appel inter-pages -> 05:6824 

L00_2DC2:      ; entrée système 502Ch ; vient de 0D:502C
  2DC2  cdee28d34f06   CALL 28EE             ; appel inter-pages -> 06:4FD3 

L00_2DC8:      ; entrée système 5557h ; vient de 04:7EAC, 07:4706, 0D:5557
  2DC8  cdee28ec590a   CALL 28EE             ; appel inter-pages -> 0A:59EC 

L00_2DCE:      ; entrée système 55E2h ; vient de 04:7EF2, 07:4709, 0D:55E2
  2DCE  cdee283f6f0a   CALL 28EE             ; appel inter-pages -> 0A:6F3F 

L00_2DD4:      ; entrée système 411Dh ; vient de 04:7EFA, 0D:411D
  2DD4  cdee28124707   CALL 28EE             ; appel inter-pages -> 07:4712 

L00_2DDA:      ; vient de 04:712E
  2DDA  cdee28985a0d   CALL 28EE             ; appel inter-pages -> 0D:5A98 

L00_2DE0:      ; entrée système 52B9h ; vient de 04:72B0, 0D:52B9
  2DE0  cdee28194a08   CALL 28EE             ; appel inter-pages -> 08:4A19 

L00_2DE6:      ; entrée système 4EDAh ; vient de 04:72BF, 0D:4EDA
  2DE6  cdee28064c05   CALL 28EE             ; appel inter-pages -> 05:4C06 

L00_2DEC:      ; entrée système 4EDEh ; vient de 04:72C6, 0D:4EDE
  2DEC  cdee28344d05   CALL 28EE             ; appel inter-pages -> 05:4D34 

L00_2DF2:      ; entrée système 530Dh ; vient de 04:72F6, 04:72FC, 04:7302, 0D:530D
  2DF2  cdee286b5b08   CALL 28EE             ; appel inter-pages -> 08:5B6B 

L00_2DF8:      ; entrée système 529Dh ; vient de 04:7579, 04:76FA, 04:785E, 0D:529D
  2DF8  cdee288b4808   CALL 28EE             ; appel inter-pages -> 08:488B 

L00_2DFE:      ; entrée système 52A1h ; vient de 04:773D, 04:77E9, 0D:52A1
  2DFE  cdee28dc4808   CALL 28EE             ; appel inter-pages -> 08:48DC 

L00_2E04:      ; entrée système 4EE2h ; vient de 04:78B9, 04:78F2, 0D:4EE2
  2E04  cdee28c94e05   CALL 28EE             ; appel inter-pages -> 05:4EC9 

L00_2E0A:      ; entrée système 52D9h ; vient de 04:7A21, 0D:52D9
  2E0A  cdee28065008   CALL 28EE             ; appel inter-pages -> 08:5006 

L00_2E10:      ; entrée système 4ECAh ; vient de 04:7A5F, 0D:4ECA
  2E10  cdee28274405   CALL 28EE             ; appel inter-pages -> 05:4427 

L00_2E16:      ; entrée système 4ED2h ; vient de 04:7A75, 0D:4ED2
  2E16  cdee28d24605   CALL 28EE             ; appel inter-pages -> 05:46D2 

L00_2E1C:      ; entrée système 4E91h ; vient de 0B:57F9, 0B:5918, 0D:4E91
  2E1C  cdee28377404   CALL 28EE             ; appel inter-pages -> 04:7437 

L00_2E22:      ; entrée système 4E95h ; vient de 05:6B06, 0D:4E95
  2E22  cdee28217a04   CALL 28EE             ; appel inter-pages -> 04:7A21 

L00_2E28:      ; entrée système 4E6Dh ; 6 références
  2E28  cdee28757004   CALL 28EE             ; appel inter-pages -> 04:7075 

L00_2E2E:      ; entrée système 5073h ; vient de 04:4CD9, 0D:5073
  2E2E  cdee28cf5c06   CALL 28EE             ; appel inter-pages -> 06:5CCF 

L00_2E34:      ; entrée système 506Fh ; vient de 04:4D21, 0D:506F
  2E34  cdee28595c06   CALL 28EE             ; appel inter-pages -> 06:5C59 

L00_2E3A:      ; entrée système 5047h ; vient de 04:4D70, 04:4D77, 0B:4406, 0C:5227, 0D:5047
  2E3A  cd1b298f5006   CALL 291B             ; saut inter-pages -> 06:508F 

L00_2E40:      ; entrée système 5614h ; 26 références
  2E40  cdee280b4e0b   CALL 28EE             ; appel inter-pages -> 0B:4E0B 

L00_2E46:      ; entrée système 4FD4h ; 7 références
  2E46  cd1b29674c06   CALL 291B             ; saut inter-pages -> 06:4C67 

L00_2E4C:      ; entrée système 4FE3h ; vient de 04:4DB7, 0B:4CE0, 0C:52F3, 0D:4FE3
  2E4C  cdee28134d06   CALL 28EE             ; appel inter-pages -> 06:4D13 

L00_2E52:      ; entrée système 5630h ; 10 références
  2E52  cdee2844500b   CALL 28EE             ; appel inter-pages -> 0B:5044 

L00_2E58:      ; entrée système 501Ah, 610Ah ; 15 références
  2E58  cdee288d4f06   CALL 28EE             ; appel inter-pages -> 06:4F8D 

L00_2E5E:      ; entrée système 4E55h ; vient de 0A:6390, 0A:6413, 0D:4E55
  2E5E  cdee282a6f04   CALL 28EE             ; appel inter-pages -> 04:6F2A 

L00_2E64:      ; entrée système 5315h ; vient de 04:5072, 0D:5315
  2E64  cdee28a95e08   CALL 28EE             ; appel inter-pages -> 08:5EA9 

L00_2E6A:      ; entrée système 4F8Ah ; vient de 04:529E, 0D:4F8A
  2E6A  cdee28db7005   CALL 28EE             ; appel inter-pages -> 05:70DB 

L00_2E70:      ; entrée système 4F7Eh ; vient de 04:52B9, 04:531F, 0D:4F7E
  2E70  cdee28c96b05   CALL 28EE             ; appel inter-pages -> 05:6BC9 

L00_2E76:      ; entrée système 4EBAh ; vient de 04:550E, 0D:4EBA
  2E76  cdee28034005   CALL 28EE             ; appel inter-pages -> 05:4003 

L00_2E7C:      ; entrée système 4EB6h ; vient de 04:5521, 0D:4EB6
  2E7C  cdee28004005   CALL 28EE             ; appel inter-pages -> 05:4000 

L00_2E82:      ; entrée système 4F86h ; vient de 04:55AA, 0D:4F86
  2E82  cdee285e7005   CALL 28EE             ; appel inter-pages -> 05:705E 

L00_2E88:      ; entrée système 4E4Dh ; vient de 0A:6316, 0B:4B97, 0B:4BB6, 0D:4E4D
  2E88  cdee28126e04   CALL 28EE             ; appel inter-pages -> 04:6E12 

L00_2E8E:      ; entrée système 4E49h ; vient de 0A:62D8, 0A:63E1, 0D:4E49
  2E8E  cdee28096e04   CALL 28EE             ; appel inter-pages -> 04:6E09 

L00_2E94:      ; entrée système 5295h ; vient de 04:5759, 0D:5295
  2E94  cdee28fa4708   CALL 28EE             ; appel inter-pages -> 08:47FA 

L00_2E9A:      ; vient de 04:5799
  2E9A  cd1b29c35a06   CALL 291B             ; saut inter-pages -> 06:5AC3 

L00_2EA0:      ; vient de 04:57A1
  2EA0  cd1b29c95a06   CALL 291B             ; saut inter-pages -> 06:5AC9 

L00_2EA6:      ; entrée système 50F5h ; vient de 04:57B8, 09:4CDB, 0D:50F5
  2EA6  cdee284a7c06   CALL 28EE             ; appel inter-pages -> 06:7C4A 

L00_2EAC:      ; entrée système 52CDh ; vient de 04:57BB, 04:5933, 04:72A9, 04:72CC, 0D:52CD
  2EAC  cdee28434f08   CALL 28EE             ; appel inter-pages -> 08:4F43 

L00_2EB2:      ; entrée système 52C1h ; vient de 04:57DC, 0D:52C1
  2EB2  cdee284a4a08   CALL 28EE             ; appel inter-pages -> 08:4A4A 

L00_2EB8:      ; entrée système 506Bh ; 6 références
  2EB8  cdee287e5b06   CALL 28EE             ; appel inter-pages -> 06:5B7E 

L00_2EBE:      ; entrée système 52C9h ; vient de 04:5819, 0D:52C9
  2EBE  cdee28204c08   CALL 28EE             ; appel inter-pages -> 08:4C20 

L00_2EC4:      ; entrée système 50F9h ; vient de 04:5930, 0D:50F9
  2EC4  cdee284e7c06   CALL 28EE             ; appel inter-pages -> 06:7C4E 

L00_2ECA:      ; entrée système 52B5h ; vient de 04:5936, 0D:52B5
  2ECA  cdee28fb4908   CALL 28EE             ; appel inter-pages -> 08:49FB 

L00_2ED0:      ; entrée système 52ADh ; vient de 04:5958, 04:72CF, 0D:52AD
  2ED0  cdee28b64908   CALL 28EE             ; appel inter-pages -> 08:49B6 

L00_2ED6:      ; entrée système 4FC8h ; 6 références
  2ED6  cdee28de4b06   CALL 28EE             ; appel inter-pages -> 06:4BDE 

L00_2EDC:      ; entrée système 5329h ; vient de 04:5AC5, 04:71B7, 0D:5329
  2EDC  cdee287c5f08   CALL 28EE             ; appel inter-pages -> 08:5F7C 

L00_2EE2:      ; entrée système 52DDh ; vient de 04:5AD0, 04:633F, 04:7176, 04:7243, 0D:52DD
  2EE2  cdee280a5008   CALL 28EE             ; appel inter-pages -> 08:500A 

L00_2EE8:      ; entrée système 532Dh ; 8 références
  2EE8  cdee28ce5f08   CALL 28EE             ; appel inter-pages -> 08:5FCE 

L00_2EEE:      ; entrée système 5319h ; vient de 04:5BB0, 04:5DAF, 0D:5319
  2EEE  cdee28d75e08   CALL 28EE             ; appel inter-pages -> 08:5ED7 

L00_2EF4:      ; entrée système 5339h ; vient de 04:5BE5, 04:5BEE, 04:5E95, 04:5E9E, 0D:5339
  2EF4  cdee28ee5f08   CALL 28EE             ; appel inter-pages -> 08:5FEE 

L00_2EFA:      ; entrée système 5311h ; vient de 04:5BF9, 04:5EA9, 0D:5311
  2EFA  cdee28935d08   CALL 28EE             ; appel inter-pages -> 08:5D93 

L00_2F00:      ; entrée système 4EBEh ; 7 références
  2F00  cdee28bb4305   CALL 28EE             ; appel inter-pages -> 05:43BB 

L00_2F06:      ; entrée système 52E5h ; 16 références
  2F06  cdee28f95108   CALL 28EE             ; appel inter-pages -> 08:51F9 

L00_2F0C:      ; entrée système 531Dh ; vient de 04:5D40, 0D:531D
  2F0C  cdee281d5f08   CALL 28EE             ; appel inter-pages -> 08:5F1D 

L00_2F12:      ; entrée système 4EA1h ; vient de 05:454B, 08:4972, 0D:4EA1
  2F12  cdee28197d04   CALL 28EE             ; appel inter-pages -> 04:7D19 

L00_2F18:      ; entrée système 5335h ; 6 références
  2F18  cdee28df5f08   CALL 28EE             ; appel inter-pages -> 08:5FDF 

L00_2F1E:      ; entrée système 52E9h ; 9 références
  2F1E  cdee28fd5108   CALL 28EE             ; appel inter-pages -> 08:51FD 

L00_2F24:      ; entrée système 4EC2h ; vient de 04:5F1D, 0D:4EC2
  2F24  cdee28094405   CALL 28EE             ; appel inter-pages -> 05:4409 

L00_2F2A:      ; entrée système 4ECEh ; vient de 04:5FA3, 0D:4ECE
  2F2A  cdee28064605   CALL 28EE             ; appel inter-pages -> 05:4606 

_ABS_MOV10B_SET_D:      ; entrée système 523Dh ; vient de 04:5FE5, 05:432C, 07:5C76, 07:5C7D, 0D:523D
  2F30  cdee28a64608   CALL 28EE             ; appel inter-pages -> 08:46A6 _ABS_MOV10B_SET_D

L00_2F36:      ; entrée système 558Bh ; vient de 04:6080, 0D:558B
  2F36  cdee2807620a   CALL 28EE             ; appel inter-pages -> 0A:6207 

L00_2F3C:      ; entrée système 558Fh ; vient de 04:61CC, 04:71F5, 0D:558F
  2F3C  cdee286a620a   CALL 28EE             ; appel inter-pages -> 0A:626A 

L00_2F42:      ; entrée système 52A5h ; vient de 04:63A3, 04:7D87, 0D:52A5
  2F42  cdee28164908   CALL 28EE             ; appel inter-pages -> 08:4916 

_ILine:      ; entrée système 4E51h ; vient de 08:4208, 08:422B, 0B:7106, 0D:4E51
  2F48  cdee28146e04   CALL 28EE             ; appel inter-pages -> 04:6E14 _ILine

L00_2F4E:      ; entrée système 4DC1h ; vient de 0A:61DC, 0D:4DC1
  2F4E  cdee28664f04   CALL 28EE             ; appel inter-pages -> 04:4F66 

L00_2F54:      ; entrée système 4DC9h ; vient de 08:5E02, 0D:4DC9
  2F54  cdee28475004   CALL 28EE             ; appel inter-pages -> 04:5047 

L00_2F5A:      ; vient de 06:5AC6
  2F5A  cd1b29a45704   CALL 291B             ; saut inter-pages -> 04:57A4 

L00_2F60:      ; entrée système 4DD1h ; vient de 05:6AF5, 0B:55CA, 0D:4DD1
  2F60  cdee283f6304   CALL 28EE             ; appel inter-pages -> 04:633F 

L00_2F66:      ; entrée système 4DD5h ; vient de 05:6AFE, 0D:4DD5
  2F66  cdee28486304   CALL 28EE             ; appel inter-pages -> 04:6348 

L00_2F6C:      ; entrée système 4DE1h ; vient de 08:5DE6, 08:5E1C, 08:5E85, 0D:4DE1
  2F6C  cdee28286404   CALL 28EE             ; appel inter-pages -> 04:6428 

L00_2F72:      ; entrée système 4DE5h ; vient de 05:7088, 05:708F, 08:5DF9, 08:5E77, 0D:4DE5
  2F72  cdee28806404   CALL 28EE             ; appel inter-pages -> 04:6480 

L00_2F78:      ; entrée système 4DEDh ; vient de 08:5D97, 08:5EDA, 08:5F20, 0D:4DED
  2F78  cdee28086504   CALL 28EE             ; appel inter-pages -> 04:6508 

L00_2F7E:      ; entrée système 4DF5h ; vient de 09:636C, 0D:4DF5
  2F7E  cdee28996504   CALL 28EE             ; appel inter-pages -> 04:6599 

L00_2F84:      ; entrée système 4DF9h ; vient de 07:4703, 0D:4DF9
  2F84  cdee28cd6504   CALL 28EE             ; appel inter-pages -> 04:65CD 

L00_2F8A:      ; entrée système 4E05h ; vient de 08:4874, 0D:4E05
  2F8A  cdee28456704   CALL 28EE             ; appel inter-pages -> 04:6745 

L00_2F90:      ; entrée système 4E31h ; vient de 09:4C34, 0D:4E31
  2F90  cdee28996a04   CALL 28EE             ; appel inter-pages -> 04:6A99 

L00_2F96:      ; entrée système 4E45h ; vient de 08:5AB0, 08:5C89, 0D:4E45
  2F96  cdee28476d04   CALL 28EE             ; appel inter-pages -> 04:6D47 

L00_2F9C:      ; entrée système 5718h ; vient de 0D:5718
  2F9C  cdee28c76d04   CALL 28EE             ; appel inter-pages -> 04:6DC7 

L00_2FA2:      ; vient de 04:4959
  2FA2  cdee2870590d   CALL 28EE             ; appel inter-pages -> 0D:5970 

L00_2FA8:      ; entrée système 5325h ; vient de 04:4AE5, 0D:5325
  2FA8  cdee28615f08   CALL 28EE             ; appel inter-pages -> 08:5F61 

L00_2FAE:      ; entrée système 5321h ; vient de 04:4AEC, 0D:5321
  2FAE  cdee284d5f08   CALL 28EE             ; appel inter-pages -> 08:5F4D 

L00_2FB4:      ; vient de 08:5ECA
  2FB4  cd1b296e4804   CALL 291B             ; saut inter-pages -> 04:486E 

L00_2FBA:      ; entrée système 4DABh ; vient de 08:5EC2, 0D:4DAB
  2FBA  cdee28504904   CALL 28EE             ; appel inter-pages -> 04:4950 

L00_2FC0:      ; entrée système 4DAFh ; vient de 09:6512, 0C:64A8, 0D:4DAF
  2FC0  cdee28e44904   CALL 28EE             ; appel inter-pages -> 04:49E4 

L00_2FC6:      ; vient de 08:5ED1
  2FC6  cd1b29754a04   CALL 291B             ; saut inter-pages -> 04:4A75 

L00_2FCC:      ; vient de 08:5ED4
  2FCC  cd1b29d84a04   CALL 291B             ; saut inter-pages -> 04:4AD8 

L00_2FD2:      ; entrée système 51EDh ; vient de 04:41F1, 05:4CFC, 0D:51ED
  2FD2  cdee28704008   CALL 28EE             ; appel inter-pages -> 08:4070 

L00_2FD8:      ; entrée système 4E71h ; vient de 05:6B6C, 05:6B7A, 05:7047, 0D:4E71
  2FD8  cdee28bb7004   CALL 28EE             ; appel inter-pages -> 04:70BB 

L00_2FDE:      ; entrée système 518Dh ; 15 références
  2FDE  cdee28ba4c07   CALL 28EE             ; appel inter-pages -> 07:4CBA 

L00_2FE4:      ; entrée système 556Bh ; vient de 04:429B, 04:42B9, 0D:556B
  2FE4  cdee28cb5c0a   CALL 28EE             ; appel inter-pages -> 0A:5CCB 

L00_2FEA:      ; entrée système 5563h ; vient de 04:429E, 0D:5563
  2FEA  cdee28a05c0a   CALL 28EE             ; appel inter-pages -> 0A:5CA0 

L00_2FF0:      ; entrée système 4EA9h ; vient de 08:496F, 0D:4EA9
  2FF0  cdee28ce7d04   CALL 28EE             ; appel inter-pages -> 04:7DCE 

L00_2FF6:      ; entrée système 4E09h ; vient de 08:48C8, 0D:4E09
  2FF6  cdee280e6804   CALL 28EE             ; appel inter-pages -> 04:680E 

L00_2FFC:      ; entrée système 4E9Dh ; vient de 08:48DC, 0D:4E9D
  2FFC  cdee28da7b04   CALL 28EE             ; appel inter-pages -> 04:7BDA 

_CLine:      ; entrée système 51E9h ; 6 références
  3002  cdee28644008   CALL 28EE             ; appel inter-pages -> 08:4064 _CLine

L00_3008:      ; entrée système 4DA3h ; vient de 08:48FC, 0D:4DA3
  3008  cdee28ed4704   CALL 28EE             ; appel inter-pages -> 04:47ED 

L00_300E:      ; entrée système 4DA7h ; vient de 05:4ED2, 0D:4DA7
  300E  cdee28024804   CALL 28EE             ; appel inter-pages -> 04:4802 

_IPoint:      ; entrée système 4E59h ; vient de 08:402F, 0D:4E59
  3014  cdee282c6f04   CALL 28EE             ; appel inter-pages -> 04:6F2C _IPoint

L00_301A:      ; entrée système 5464h ; 10 références
  301A  cdee2800400a   CALL 28EE             ; appel inter-pages -> 0A:4000 

L00_3020:      ; entrée système 546Ch ; vient de 04:413E, 08:42C7, 08:7BF6, 08:7C03, 0D:546C
  3020  cdee2824400a   CALL 28EE             ; appel inter-pages -> 0A:4024 

L00_3026:      ; entrée système 4D47h ; vient de 08:4085, 08:408E, 08:5B09, 0D:4D47
  3026  cdee28004004   CALL 28EE             ; appel inter-pages -> 04:4000 

L00_302C:      ; entrée système 4D4Bh ; vient de 08:42DD, 0D:4D4B
  302C  cdee280e4004   CALL 28EE             ; appel inter-pages -> 04:400E 

L00_3032:      ; entrée système 4D4Fh ; vient de 08:405E, 08:5B0E, 0D:4D4F
  3032  cdee282b4004   CALL 28EE             ; appel inter-pages -> 04:402B 

L00_3038:      ; entrée système 4D53h ; vient de 08:405A, 0A:6291, 0D:4D53
  3038  cdee28314004   CALL 28EE             ; appel inter-pages -> 04:4031 

L00_303E:      ; entrée système 4D57h ; vient de 08:5ABF, 08:5C91, 0D:4D57
  303E  cdee286f4004   CALL 28EE             ; appel inter-pages -> 04:406F 

L00_3044:      ; entrée système 4D5Bh ; vient de 08:423B, 08:4248, 0D:4D5B
  3044  cdee28764004   CALL 28EE             ; appel inter-pages -> 04:4076 

L00_304A:      ; entrée système 4D5Fh ; vient de 08:4045, 0D:4D5F
  304A  cdee28984004   CALL 28EE             ; appel inter-pages -> 04:4098 

L00_3050:      ; entrée système 4D63h ; vient de 05:7098, 0D:4D63
  3050  cdee28b24004   CALL 28EE             ; appel inter-pages -> 04:40B2 

L00_3056:      ; entrée système 4D67h ; vient de 08:5B2C, 0A:62FF, 0A:640B, 0D:4D67
  3056  cdee28034104   CALL 28EE             ; appel inter-pages -> 04:4103 

L00_305C:      ; entrée système 4D6Bh ; 6 références
  305C  cdee28104104   CALL 28EE             ; appel inter-pages -> 04:4110 

L00_3062:      ; entrée système 543Eh ; 7 références
  3062  cdee28776209   CALL 28EE             ; appel inter-pages -> 09:6277 

L00_3068:      ; entrée système 542Eh ; vient de 03:7D10, 03:7DE4, 0A:572D, 0A:58F0, 0D:542E
  3068  cdee28da6109   CALL 28EE             ; appel inter-pages -> 09:61DA 

L00_306E:      ; entrée système 53DAh ; 76 références
  306E  cdee28295f09   CALL 28EE             ; appel inter-pages -> 09:5F29 

L00_3074:      ; entrée système 51BDh ; 8 références
  3074  cdee28a55c07   CALL 28EE             ; appel inter-pages -> 07:5CA5 

L00_307A:      ; entrée système 544Ah ; 24 références
  307A  cdee28cf6209   CALL 28EE             ; appel inter-pages -> 09:62CF 

L00_3080:      ; entrée système 53F4h ; vient de 03:7D61, 06:591D, 0A:5878, 0D:53F4
  3080  cd1b29765f09   CALL 291B             ; saut inter-pages -> 09:5F76 

L00_3086:      ; entrée système 53F7h ; vient de 03:7D66, 06:5922, 0A:587D, 0D:53F7
  3086  cd1b29925f09   CALL 291B             ; saut inter-pages -> 09:5F92 

L00_308C:      ; entrée système 5402h ; vient de 03:7D6B, 06:5927, 0A:5882, 0D:5402
  308C  cd1b29a35f09   CALL 291B             ; saut inter-pages -> 09:5FA3 

L00_3092:      ; entrée système 5409h ; vient de 03:7D70, 06:592C, 0A:5887, 0D:5409
  3092  cd1b29da5f09   CALL 291B             ; saut inter-pages -> 09:5FDA 

L00_3098:      ; entrée système 53EAh ; vient de 03:7D75, 06:5931, 0A:588C, 0D:53EA
  3098  cd1b294d5f09   CALL 291B             ; saut inter-pages -> 09:5F4D 

L00_309E:      ; entrée système 53EDh ; vient de 03:7D7A, 06:5936, 0A:5891, 0D:53ED
  309E  cd1b29665f09   CALL 291B             ; saut inter-pages -> 09:5F66 

L00_30A4:      ; entrée système 5452h ; vient de 03:7D7F, 06:595D, 0A:5896, 0C:6183, 0D:5452
  30A4  cd1b29f56209   CALL 291B             ; saut inter-pages -> 09:62F5 

L00_30AA:      ; entrée système 53BEh ; 15 références
  30AA  cdee28885e09   CALL 28EE             ; appel inter-pages -> 09:5E88 

L00_30B0:      ; entrée système 5423h ; 15 références
  30B0  cd1b29606109   CALL 291B             ; saut inter-pages -> 09:6160 

L00_30B6:      ; entrée système 542Ah ; 6 références
  30B6  cdee28d16109   CALL 28EE             ; appel inter-pages -> 09:61D1 

L00_30BC:      ; entrée système 53E6h ; 13 références
  30BC  cdee283e5f09   CALL 28EE             ; appel inter-pages -> 09:5F3E 

L00_30C2:      ; entrée système 5077h ; vient de 03:7DBC, 0A:58CB, 0B:6291, 0C:6290, 0D:5077
  30C2  cd1b29e05c06   CALL 291B             ; saut inter-pages -> 06:5CE0 

L00_30C8:      ; entrée système 5418h ; vient de 03:7DD4, 06:5A10, 0A:5934, 0D:5418
  30C8  cdee28a96009   CALL 28EE             ; appel inter-pages -> 09:60A9 

L00_30CE:      ; entrée système 5420h ; vient de 03:7DD7, 06:5918, 0A:5937, 0D:5420
  30CE  cd1b29d36009   CALL 291B             ; saut inter-pages -> 09:60D3 

L00_30D4:      ; entrée système 53CAh ; 7 références
  30D4  cdee28d65e09   CALL 28EE             ; appel inter-pages -> 09:5ED6 

L00_30DA:      ; entrée système 51D9h ; vient de 03:7E07, 06:50A1, 09:62B3, 0C:51D9, 0D:51D9
  30DA  cdee28b56707   CALL 28EE             ; appel inter-pages -> 07:67B5 

L00_30E0:      ; entrée système 540Ch ; vient de 03:7E13, 06:58F0, 0A:56FF, 0A:599C, 0D:540C
  30E0  cdee28046009   CALL 28EE             ; appel inter-pages -> 09:6004 

L00_30E6:      ; entrée système 51D5h ; vient de 03:7E6C, 0D:51D5
  30E6  cdee28906707   CALL 28EE             ; appel inter-pages -> 07:6790 

L00_30EC:      ; entrée système 515Bh ; 6 références
  30EC  cdee28b74707   CALL 28EE             ; appel inter-pages -> 07:47B7 

L00_30F2:      ; entrée système 51A5h ; 6 références
  30F2  cdee281c5707   CALL 28EE             ; appel inter-pages -> 07:571C 

L00_30F8:      ; entrée système 5182h ; vient de 03:7F23, 0D:5182
  30F8  cdee28fa4807   CALL 28EE             ; appel inter-pages -> 07:48FA 

L00_30FE:      ; entrée système 516Dh ; vient de 03:7F2C, 0D:516D
  30FE  cdee28d04807   CALL 28EE             ; appel inter-pages -> 07:48D0 

L00_3104:      ; entrée système 5174h ; vient de 03:7F35, 0D:5174
  3104  cdee28de4807   CALL 28EE             ; appel inter-pages -> 07:48DE 

L00_310A:      ; entrée système 517Bh ; vient de 03:7F3E, 0D:517B
  310A  cdee28ec4807   CALL 28EE             ; appel inter-pages -> 07:48EC 

L00_3110:      ; entrée système 51E1h ; 7 références
  3110  cdee28e96707   CALL 28EE             ; appel inter-pages -> 07:67E9 

L00_3116:      ; entrée système 51B9h ; vient de 03:7FAA, 06:5CFC, 0D:51B9, 0D:5EE4
  3116  cdee28c65707   CALL 28EE             ; appel inter-pages -> 07:57C6 

L00_311C:      ; entrée système 4E75h ; 9 références
  311C  cdee28be7004   CALL 28EE             ; appel inter-pages -> 04:70BE 

L00_3122:      ; entrée système 4E79h ; vient de 03:57B0, 06:4642, 06:47CD, 08:5025, 0D:4E79
  3122  cdee28da7004   CALL 28EE             ; appel inter-pages -> 04:70DA 

L00_3128:      ; vient de 03:5850
  3128  cdee288f590d   CALL 28EE             ; appel inter-pages -> 0D:598F 

L00_312E:      ; entrée système 5231h ; vient de 03:59E8, 0D:5231
  312E  cdee28854608   CALL 28EE             ; appel inter-pages -> 08:4685 

L00_3134:      ; entrée système 51E5h ; vient de 03:5A0F, 03:650D, 03:7C0F, 0D:51E5, 0D:5804
  3134  cdee28396807   CALL 28EE             ; appel inter-pages -> 07:6839 

_getky:      ; entrée système 5371h ; vient de 03:5AE1, 0D:5371
  313A  cdee28067f08   CALL 28EE             ; appel inter-pages -> 08:7F06 _getky

L00_3140:      ; entrée système 55DEh ; vient de 03:5B05, 0D:55DE
  3140  cdee28af6e0a   CALL 28EE             ; appel inter-pages -> 0A:6EAF 

L00_3146:      ; entrée système 55B2h ; vient de 03:5C95, 0D:55B2
  3146  cdee28776c0a   CALL 28EE             ; appel inter-pages -> 0A:6C77 

L00_314C:      ; entrée système 536Dh ; vient de 03:60C7, 0D:536D
  314C  cdee283a7d08   CALL 28EE             ; appel inter-pages -> 08:7D3A 

L00_3152:      ; entrée système 4E81h ; vient de 03:628E, 03:6770, 0D:4E81
  3152  cdee28ed7004   CALL 28EE             ; appel inter-pages -> 04:70ED 

L00_3158:      ; entrée système 4E7Dh ; 10 références
  3158  cdee28de7004   CALL 28EE             ; appel inter-pages -> 04:70DE 

L00_315E:      ; entrée système 559Bh ; vient de 03:69B7, 0D:559B
  315E  cdee28bd640a   CALL 28EE             ; appel inter-pages -> 0A:64BD 

L00_3164:      ; entrée système 559Fh ; vient de 03:69BC, 0D:559F
  3164  cdee28d4650a   CALL 28EE             ; appel inter-pages -> 0A:65D4 

L00_316A:      ; vient de 03:6BC1
  316A  cdee28735d0d   CALL 28EE             ; appel inter-pages -> 0D:5D73 

L00_3170:      ; vient de 03:6BD2
  3170  cdee28e75c0d   CALL 28EE             ; appel inter-pages -> 0D:5CE7 

L00_3176:      ; vient de 03:6C4C
  3176  cdee28bb590d   CALL 28EE             ; appel inter-pages -> 0D:59BB 

L00_317C:      ; entrée système 511Bh ; vient de 03:70A6, 0D:511B
  317C  cdee28724207   CALL 28EE             ; appel inter-pages -> 07:4272 

L00_3182:      ; entrée système 511Fh ; vient de 03:70AB, 0D:511F
  3182  cdee28764207   CALL 28EE             ; appel inter-pages -> 07:4276 

L00_3188:      ; entrée système 51C5h ; vient de 03:73F5, 0D:51C5
  3188  cdee28256207   CALL 28EE             ; appel inter-pages -> 07:6225 

L00_318E:      ; vient de 03:7402
  318E  cdee28cc5c0d   CALL 28EE             ; appel inter-pages -> 0D:5CCC 

L00_3194:      ; vient de 03:7457
  3194  cdee28fe5c0d   CALL 28EE             ; appel inter-pages -> 0D:5CFE 

L00_319A:      ; entrée système 557Bh ; vient de 03:74D6, 0D:557B
  319A  cdee28345e0a   CALL 28EE             ; appel inter-pages -> 0A:5E34 

L00_31A0:      ; vient de 03:74DF, 03:76AC
  31A0  cdee281a5a0d   CALL 28EE             ; appel inter-pages -> 0D:5A1A 

L00_31A6:      ; entrée système 5113h ; vient de 03:7565, 0B:7BE7, 0C:5516, 0D:5113
  31A6  cdee286a4107   CALL 28EE             ; appel inter-pages -> 07:416A 

L00_31AC:      ; entrée système 513Bh ; vient de 03:792D, 04:71FE, 0D:513B
  31AC  cdee28774407   CALL 28EE             ; appel inter-pages -> 07:4477 

L00_31B2:      ; entrée système 5385h ; vient de 03:7930, 0D:5385
  31B2  cdee28884a09   CALL 28EE             ; appel inter-pages -> 09:4A88 

L00_31B8:      ; entrée système 4FA1h ; 6 références
  31B8  cdee285d4406   CALL 28EE             ; appel inter-pages -> 06:445D 

L00_31BE:      ; entrée système 4C43h ; 13 références
  31BE  cdee28565703   CALL 28EE             ; appel inter-pages -> 03:5756 

L00_31C4:      ; entrée système 4C47h ; 8 références
  31C4  cdee285c5703   CALL 28EE             ; appel inter-pages -> 03:575C 

L00_31CA:      ; entrée système 4C4Fh ; 7 références
  31CA  cdee28a75703   CALL 28EE             ; appel inter-pages -> 03:57A7 

L00_31D0:      ; vient de 0A:57E5
  31D0  cdee28235803   CALL 28EE             ; appel inter-pages -> 03:5823 

L00_31D6:      ; entrée système 4C57h ; 9 références
  31D6  cdee28265803   CALL 28EE             ; appel inter-pages -> 03:5826 

L00_31DC:      ; entrée système 4C5Fh ; vient de 06:40D7, 0D:4C5F
  31DC  cdee288f5903   CALL 28EE             ; appel inter-pages -> 03:598F 

L00_31E2:      ; entrée système 4C63h ; vient de 0C:5AFF, 0D:4C63
  31E2  cdee28af5903   CALL 28EE             ; appel inter-pages -> 03:59AF 

L00_31E8:      ; entrée système 4C6Fh ; vient de 0B:4995, 0B:51AB, 0B:57BF, 0B:58EB, 0D:4C6F
  31E8  cdee285b5a03   CALL 28EE             ; appel inter-pages -> 03:5A5B 

L00_31EE:      ; vient de 0A:657C
  31EE  cd1b29c25a03   CALL 291B             ; saut inter-pages -> 03:5AC2 

L00_31F4:      ; entrée système 4C7Fh ; vient de 07:4DF5, 07:4E1A, 0D:4C7F
  31F4  cdee28275c03   CALL 28EE             ; appel inter-pages -> 03:5C27 

L00_31FA:      ; entrée système 4C83h ; vient de 08:4F48, 0D:4C83
  31FA  cdee28105e03   CALL 28EE             ; appel inter-pages -> 03:5E10 

L00_3200:      ; entrée système 4C87h ; 7 références
  3200  cdee28115e03   CALL 28EE             ; appel inter-pages -> 03:5E11 

L00_3206:      ; entrée système 4C8Bh ; vient de 0A:5C00, 0D:4C8B
  3206  cdee281b5e03   CALL 28EE             ; appel inter-pages -> 03:5E1B 

L00_320C:      ; entrée système 4C8Fh ; vient de 06:5D1D, 0D:4C8F
  320C  cdee28b26003   CALL 28EE             ; appel inter-pages -> 03:60B2 

L00_3212:      ; entrée système 4C93h ; vient de 06:5D36, 0D:4C93
  3212  cdee28746103   CALL 28EE             ; appel inter-pages -> 03:6174 

L00_3218:      ; vient de 0A:65A5, 0A:66AB
  3218  cdee28826103   CALL 28EE             ; appel inter-pages -> 03:6182 

L00_321E:      ; vient de 06:5D45
  321E  cdee28936103   CALL 28EE             ; appel inter-pages -> 03:6193 

L00_3224:      ; entrée système 4C97h ; vient de 06:5D56, 0D:4C97
  3224  cdee28c86103   CALL 28EE             ; appel inter-pages -> 03:61C8 

L00_322A:      ; entrée système 4C9Bh ; 16 références
  322A  cdee28506203   CALL 28EE             ; appel inter-pages -> 03:6250 

L00_3230:      ; vient de 06:44B9
  3230  cdee28656203   CALL 28EE             ; appel inter-pages -> 03:6265 

L00_3236:      ; entrée système 4CA3h ; 9 références
  3236  cdee288a6203   CALL 28EE             ; appel inter-pages -> 03:628A 

L00_323C:      ; vient de 04:5030, 04:6438, 04:7DF5
  323C  cdee28ad6203   CALL 28EE             ; appel inter-pages -> 03:62AD 

L00_3242:      ; entrée système 4CABh ; vient de 04:5185, 04:6396, 04:7D9C, 0D:4CAB
  3242  cdee28b36203   CALL 28EE             ; appel inter-pages -> 03:62B3 

L00_3248:      ; entrée système 4CAFh ; vient de 04:517F, 04:6013, 04:7E28, 0D:4CAF
  3248  cdee28b96203   CALL 28EE             ; appel inter-pages -> 03:62B9 

L00_324E:      ; entrée système 4CB3h ; vient de 04:503B, 04:643C, 04:7E14, 0D:4CB3
  324E  cdee28bf6203   CALL 28EE             ; appel inter-pages -> 03:62BF 

L00_3254:      ; entrée système 4CB7h ; 7 références
  3254  cdee28c56203   CALL 28EE             ; appel inter-pages -> 03:62C5 

L00_325A:      ; entrée système 4CBBh ; 9 références
  325A  cdee28cb6203   CALL 28EE             ; appel inter-pages -> 03:62CB 

L00_3260:      ; entrée système 4CC3h ; 6 références
  3260  cdee289c6303   CALL 28EE             ; appel inter-pages -> 03:639C 

L00_3266:      ; entrée système 4CCBh ; vient de 06:4396, 06:441C, 0D:4CCB
  3266  cdee28636603   CALL 28EE             ; appel inter-pages -> 03:6663 

L00_326C:      ; entrée système 4CCFh ; vient de 09:4546, 0D:4CCF
  326C  cdee28676603   CALL 28EE             ; appel inter-pages -> 03:6667 

L00_3272:      ; entrée système 4CD3h ; vient de 05:4399, 0D:4CD3
  3272  cdee28286703   CALL 28EE             ; appel inter-pages -> 03:6728 

L00_3278:      ; entrée système 4CD7h ; 10 références
  3278  cdee286f6703   CALL 28EE             ; appel inter-pages -> 03:676F 

L00_327E:      ; vient de 04:671C
  327E  cdee28786703   CALL 28EE             ; appel inter-pages -> 03:6778 

L00_3284:      ; entrée système 4CDBh ; vient de 04:4999, 07:491B, 07:5579, 0D:4CDB
  3284  cdee287d6703   CALL 28EE             ; appel inter-pages -> 03:677D 

L00_328A:      ; entrée système 5753h, 59A9h ; vient de 0D:5753, 0D:59A9
  328A  cd1b29936803   CALL 291B             ; saut inter-pages -> 03:6893 

L00_3290:      ; entrée système 5756h ; vient de 0D:5756
  3290  cd1b295d6903   CALL 291B             ; saut inter-pages -> 03:695D 

L00_3296:      ; vient de 0D:59D7
  3296  cd1b29626c03   CALL 291B             ; saut inter-pages -> 03:6C62 

L00_329C:      ; entrée système 4D17h ; vient de 0A:64BD, 0A:65D4, 0D:4D17
  329C  cdee28ea7603   CALL 28EE             ; appel inter-pages -> 03:76EA 

L00_32A2:      ; entrée système 4D2Bh ; vient de 0A:5D64, 0D:4D2B
  32A2  cdee28b87a03   CALL 28EE             ; appel inter-pages -> 03:7AB8 

L00_32A8:      ; entrée système 4D2Fh ; vient de 0B:4020, 0D:4D2F
  32A8  cdee28c47b03   CALL 28EE             ; appel inter-pages -> 03:7BC4 

L00_32AE:      ; entrée système 4D33h ; vient de 0A:5D78, 0D:4D33
  32AE  cdee28727c03   CALL 28EE             ; appel inter-pages -> 03:7C72 

L00_32B4:      ; entrée système 4D37h ; vient de 0A:5D72, 0D:4D37
  32B4  cdee28887c03   CALL 28EE             ; appel inter-pages -> 03:7C88 

L00_32BA:      ; entrée système 5714h ; vient de 0D:5714
  32BA  cdee28cc7c03   CALL 28EE             ; appel inter-pages -> 03:7CCC 

L00_32C0:      ; entrée système 55A3h ; vient de 03:409E, 0D:55A3
  32C0  cdee28e8660a   CALL 28EE             ; appel inter-pages -> 0A:66E8 

L00_32C6:      ; entrée système 4D1Bh ; vient de 0A:6498, 0A:66EB, 0A:66F7, 0D:4D1B
  32C6  cdee28387703   CALL 28EE             ; appel inter-pages -> 03:7738 

L00_32CC:      ; vient de 03:40B3, 09:5889
  32CC  cdee2864570d   CALL 28EE             ; appel inter-pages -> 0D:5764 

L00_32D2:      ; entrée système 5597h ; vient de 03:410E, 0D:5597
  32D2  cdee2898640a   CALL 28EE             ; appel inter-pages -> 0A:6498 

L00_32D8:      ; entrée système 4CA7h ; vient de 0B:5171, 0D:4CA7
  32D8  cdee28966203   CALL 28EE             ; appel inter-pages -> 03:6296 

L00_32DE:      ; entrée système 4D13h ; 10 références
  32DE  cdee28bf7603   CALL 28EE             ; appel inter-pages -> 03:76BF 

L00_32E4:      ; entrée système 53A2h ; vient de 03:41A6, 0D:53A2
  32E4  cdee289a5709   CALL 28EE             ; appel inter-pages -> 09:579A 

L00_32EA:      ; entrée système 4D03h ; vient de 0A:5D08, 0A:5D5B, 0A:66EE, 0D:4D03
  32EA  cdee28f37503   CALL 28EE             ; appel inter-pages -> 03:75F3 

L00_32F0:      ; entrée système 4CFBh ; vient de 0A:5D5E, 0A:5DB3, 0D:4CFB
  32F0  cdee28e67503   CALL 28EE             ; appel inter-pages -> 03:75E6 

L00_32F6:      ; entrée système 4D23h ; vient de 0A:5DBE, 0A:64DD, 0D:4D23
  32F6  cdee285f7703   CALL 28EE             ; appel inter-pages -> 03:775F 

L00_32FC:      ; entrée système 51CDh ; vient de 03:443B, 0D:51CD
  32FC  cdee28166507   CALL 28EE             ; appel inter-pages -> 07:6516 

L00_3302:      ; entrée système 51D1h ; vient de 03:44BD, 0D:51D1
  3302  cdee28866507   CALL 28EE             ; appel inter-pages -> 07:6586 

L00_3308:      ; entrée système 50AEh ; vient de 03:44D5, 0A:5815, 0D:50AE
  3308  cdee28b66f06   CALL 28EE             ; appel inter-pages -> 06:6FB6 

_PDspGrph:      ; entrée système 4D6Fh ; 12 références
  330E  cdee28914104   CALL 28EE             ; appel inter-pages -> 04:4191 _PDspGrph

L00_3314:      ; entrée système 4DC5h ; vient de 03:4715, 03:4DF4, 03:4E30, 03:4E4C, 0D:4DC5
  3314  cdee28ab4f04   CALL 28EE             ; appel inter-pages -> 04:4FAB 

L00_331A:      ; entrée système 4D1Fh ; vient de 08:4F35, 0A:5D61, 0A:64D8, 0A:65EB, 0D:4D1F
  331A  cdee283b7703   CALL 28EE             ; appel inter-pages -> 03:773B 

L00_3320:      ; entrée système 4D3Bh ; vient de 0A:5640, 0A:5986, 0D:4D3B
  3320  cdee28787e03   CALL 28EE             ; appel inter-pages -> 03:7E78 

L00_3326:      ; entrée système 563Bh ; vient de 03:48B1, 0D:563B
  3326  cdee28ce540b   CALL 28EE             ; appel inter-pages -> 0B:54CE 

L00_332C:      ; entrée système 563Fh ; vient de 03:48DB, 0D:563F
  332C  cdee28745e0b   CALL 28EE             ; appel inter-pages -> 0B:5E74 

L00_3332:      ; entrée système 5199h ; vient de 03:48E7, 03:4913, 0D:5199
  3332  cdee286d5507   CALL 28EE             ; appel inter-pages -> 07:556D 

L00_3338:      ; entrée système 4D43h ; vient de 04:7B9B, 0D:4D43
  3338  cdee28e77e03   CALL 28EE             ; appel inter-pages -> 03:7EE7 

L00_333E:      ; entrée système 5394h ; vient de 03:4A5A, 0D:5394
  333E  cdee287a5209   CALL 28EE             ; appel inter-pages -> 09:527A 

L00_3344:      ; entrée système 52A9h ; vient de 03:4AA0, 0D:52A9
  3344  cdee289b4908   CALL 28EE             ; appel inter-pages -> 08:499B 

L00_334A:      ; entrée système 52B1h ; vient de 03:4AA6, 0D:52B1
  334A  cdee28f04908   CALL 28EE             ; appel inter-pages -> 08:49F0 

L00_3350:      ; entrée système 52BDh ; vient de 03:4AAB, 0D:52BD
  3350  cdee28474a08   CALL 28EE             ; appel inter-pages -> 08:4A47 

L00_3356:      ; entrée système 52C5h ; vient de 03:4AB0, 0D:52C5
  3356  cdee281d4c08   CALL 28EE             ; appel inter-pages -> 08:4C1D 

L00_335C:      ; entrée système 4E01h ; vient de 03:4AE8, 0D:4E01
  335C  cdee28026704   CALL 28EE             ; appel inter-pages -> 04:6702 

L00_3362:      ; entrée système 4DFDh ; vient de 03:4AF0, 0D:4DFD
  3362  cdee28ea6604   CALL 28EE             ; appel inter-pages -> 04:66EA 

L00_3368:      ; entrée système 5291h ; vient de 03:4AF3, 04:570F, 0D:5291
  3368  cdee28ae4708   CALL 28EE             ; appel inter-pages -> 08:47AE 

L00_336E:      ; entrée système 52F5h ; vient de 03:4AFB, 04:586B, 0D:52F5
  336E  cdee28465708   CALL 28EE             ; appel inter-pages -> 08:5746 

L00_3374:      ; entrée système 4DE9h ; vient de 03:4B00, 08:47AE, 0D:4DE9
  3374  cdee28e86404   CALL 28EE             ; appel inter-pages -> 04:64E8 

L00_337A:      ; entrée système 4E35h ; vient de 03:4B03, 09:4C42, 0D:4E35
  337A  cdee28d16a04   CALL 28EE             ; appel inter-pages -> 04:6AD1 

L00_3380:      ; entrée système 4E89h ; vient de 03:4B09, 08:483A, 08:4A0C, 0D:4E89
  3380  cdee28167104   CALL 28EE             ; appel inter-pages -> 04:7116 

L00_3386:      ; entrée système 4E2Dh ; vient de 03:4B12, 0D:4E2D
  3386  cdee283e6a04   CALL 28EE             ; appel inter-pages -> 04:6A3E 

L00_338C:      ; entrée système 5299h ; vient de 03:4B17, 04:5850, 0D:5299
  338C  cdee28294808   CALL 28EE             ; appel inter-pages -> 08:4829 

L00_3392:      ; entrée système 4E29h ; vient de 03:4B1C, 0D:4E29
  3392  cdee28c06904   CALL 28EE             ; appel inter-pages -> 04:69C0 

L00_3398:      ; entrée système 4E21h ; vient de 03:4B21, 0D:4E21
  3398  cdee28236904   CALL 28EE             ; appel inter-pages -> 04:6923 

L00_339E:      ; entrée système 4E1Dh ; vient de 03:4B26, 0D:4E1D
  339E  cdee28ff6804   CALL 28EE             ; appel inter-pages -> 04:68FF 

L00_33A4:      ; entrée système 4E25h ; vient de 03:4B2B, 0D:4E25
  33A4  cdee28516904   CALL 28EE             ; appel inter-pages -> 04:6951 

L00_33AA:      ; entrée système 52D1h ; vient de 03:4B64, 04:7405, 0D:52D1
  33AA  cdee28fd4f08   CALL 28EE             ; appel inter-pages -> 08:4FFD 

L00_33B0:      ; entrée système 556Fh ; vient de 03:4BFD, 0D:556F
  33B0  cdee28f25c0a   CALL 28EE             ; appel inter-pages -> 0A:5CF2 

L00_33B6:      ; entrée système 4D8Fh ; vient de 03:4C35, 03:50C6, 0D:4D8F
  33B6  cdee28544304   CALL 28EE             ; appel inter-pages -> 04:4354 

L00_33BC:      ; entrée système 4D97h ; vient de 03:4C4E, 0D:4D97
  33BC  cdee288e4504   CALL 28EE             ; appel inter-pages -> 04:458E 

L00_33C2:      ; entrée système 4CFFh ; vient de 0A:606B, 0D:4CFF
  33C2  cdee28f07503   CALL 28EE             ; appel inter-pages -> 03:75F0 

L00_33C8:      ; entrée système 5331h ; vient de 03:4D4A, 04:651A, 0D:5331
  33C8  cdee28d75f08   CALL 28EE             ; appel inter-pages -> 08:5FD7 

L00_33CE:      ; entrée système 4E69h ; 6 références
  33CE  cdee28547004   CALL 28EE             ; appel inter-pages -> 04:7054 

L00_33D4:      ; entrée système 5583h ; vient de 03:4DE0, 0D:5583
  33D4  cdee2891600a   CALL 28EE             ; appel inter-pages -> 0A:6091 

_RCLX:      ; entrée système 4CE3h ; 19 références
  33DA  cdee28876703   CALL 28EE             ; appel inter-pages -> 03:6787 _RCLX

_RCLY:      ; entrée système 4CDFh ; 10 références
  33E0  cdee28826703   CALL 28EE             ; appel inter-pages -> 03:6782 _RCLY

L00_33E6:      ; entrée système 4E8Dh ; vient de 03:4EA4, 0D:4E8D
  33E6  cdee28257104   CALL 28EE             ; appel inter-pages -> 04:7125 

L00_33EC:      ; entrée système 4DB3h ; vient de 03:4EC8, 0D:4DB3
  33EC  cdee289c4b04   CALL 28EE             ; appel inter-pages -> 04:4B9C 

L00_33F2:      ; entrée système 4D9Fh ; vient de 03:4FAD, 08:48F0, 0D:4D9F
  33F2  cdee28e64704   CALL 28EE             ; appel inter-pages -> 04:47E6 

L00_33F8:      ; entrée système 5587h ; vient de 03:5098, 0D:5587
  33F8  cdee284a610a   CALL 28EE             ; appel inter-pages -> 0A:614A 

L00_33FE:      ; entrée système 4D87h ; vient de 03:50AC, 0D:4D87
  33FE  cdee28084204   CALL 28EE             ; appel inter-pages -> 04:4208 

L00_3404:      ; entrée système 4D8Bh ; vient de 03:50DB, 0D:4D8B
  3404  cdee28504204   CALL 28EE             ; appel inter-pages -> 04:4250 

L00_340A:      ; entrée système 4D93h ; vient de 03:5115, 0D:4D93
  340A  cdee280b4404   CALL 28EE             ; appel inter-pages -> 04:440B 

L00_3410:      ; entrée système 52F9h ; vient de 03:513C, 0D:52F9
  3410  cdee28575808   CALL 28EE             ; appel inter-pages -> 08:5857 

L00_3416:      ; entrée système 52FDh ; vient de 03:5148, 0D:52FD
  3416  cdee28475a08   CALL 28EE             ; appel inter-pages -> 08:5A47 

L00_341C:      ; entrée système 5301h ; vient de 03:5155, 0D:5301
  341C  cdee28535a08   CALL 28EE             ; appel inter-pages -> 08:5A53 

L00_3422:      ; entrée système 5305h ; vient de 03:5162, 0D:5305
  3422  cdee28575b08   CALL 28EE             ; appel inter-pages -> 08:5B57 

L00_3428:      ; entrée système 5309h ; vient de 03:516F, 0D:5309
  3428  cdee285f5b08   CALL 28EE             ; appel inter-pages -> 08:5B5F 

L00_342E:      ; entrée système 534Dh ; vient de 03:51B2, 0D:534D
  342E  cdee286b6208   CALL 28EE             ; appel inter-pages -> 08:626B 

L00_3434:      ; entrée système 5349h ; vient de 03:51D5, 0D:5349
  3434  cdee281d6208   CALL 28EE             ; appel inter-pages -> 08:621D 

L00_343A:      ; entrée système 557Fh ; vient de 03:51F7, 0D:557F
  343A  cdee28ab5f0a   CALL 28EE             ; appel inter-pages -> 0A:5FAB 

L00_3440:      ; entrée système 51F1h ; vient de 03:520B, 0D:51F1
  3440  cdee28524308   CALL 28EE             ; appel inter-pages -> 08:4352 

L00_3446:      ; entrée système 4D7Fh ; vient de 03:5233, 0D:4D7F
  3446  cdee28fb4104   CALL 28EE             ; appel inter-pages -> 04:41FB 

L00_344C:      ; entrée système 4D7Bh ; vient de 03:527E, 0D:4D7B
  344C  cdee28e94104   CALL 28EE             ; appel inter-pages -> 04:41E9 

L00_3452:      ; entrée système 4D9Bh ; vient de 03:528E, 0D:4D9B
  3452  cdee280a4604   CALL 28EE             ; appel inter-pages -> 04:460A 

L00_3458:      ; entrée système 4D77h ; vient de 03:529E, 0D:4D77
  3458  cdee28d44104   CALL 28EE             ; appel inter-pages -> 04:41D4 

L00_345E:      ; entrée système 4D73h ; vient de 03:52AD, 0D:4D73
  345E  cdee28bd4104   CALL 28EE             ; appel inter-pages -> 04:41BD 

L00_3464:      ; entrée système 5647h ; vient de 03:52D9, 0D:5647
  3464  cdee28ee640b   CALL 28EE             ; appel inter-pages -> 0B:64EE 

L00_346A:      ; entrée système 5279h ; vient de 03:52F0, 0D:5279
  346A  cdee28084708   CALL 28EE             ; appel inter-pages -> 08:4708 

L00_3470:      ; entrée système 564Bh ; vient de 03:5356, 0D:564B
  3470  cdee2829650b   CALL 28EE             ; appel inter-pages -> 0B:6529 

L00_3476:      ; entrée système 564Fh ; vient de 03:538B, 0D:564F
  3476  cdee286f650b   CALL 28EE             ; appel inter-pages -> 0B:656F 

L00_347C:      ; entrée système 513Fh ; 11 références
  347C  cdee28954407   CALL 28EE             ; appel inter-pages -> 07:4495 

L00_3482:      ; entrée système 538Ch ; vient de 03:544B, 0D:538C
  3482  cdee28f75109   CALL 28EE             ; appel inter-pages -> 09:51F7 

L00_3488:      ; entrée système 4CEFh ; vient de 06:61D2, 0B:7AF8, 0D:4CEF
  3488  cdee28dc6e03   CALL 28EE             ; appel inter-pages -> 03:6EDC 

L00_348E:      ; entrée système 4CF3h ; vient de 06:5521, 06:61D9, 06:7A89, 0B:4E52, 0D:4CF3
  348E  cdee28e56e03   CALL 28EE             ; appel inter-pages -> 03:6EE5 

L00_3494:      ; entrée système 5390h ; vient de 03:54EF, 0D:5390
  3494  cdee28fc5109   CALL 28EE             ; appel inter-pages -> 09:51FC 

L00_349A:      ; entrée système 5573h ; vient de 03:554D, 0D:5573
  349A  cdee28e85d0a   CALL 28EE             ; appel inter-pages -> 0A:5DE8 

L00_34A0:      ; entrée système 4C0Fh ; vient de 0A:6092, 0A:66E8, 0D:4C0F
  34A0  cdee28f64203   CALL 28EE             ; appel inter-pages -> 03:42F6 

L00_34A6:      ; entrée système 4C17h ; vient de 0A:5D53, 0A:6143, 0A:66FA, 0D:4C17
  34A6  cdee28464303   CALL 28EE             ; appel inter-pages -> 03:4346 

L00_34AC:      ; entrée système 4C23h ; vient de 0D:4C23
  34AC  cdee28424403   CALL 28EE             ; appel inter-pages -> 03:4442 

L00_34B2:      ; vient de 04:7EF7
  34B2  cdee28394b03   CALL 28EE             ; appel inter-pages -> 03:4B39 

L00_34B8:      ; entrée système 4C27h ; vient de 0A:606E, 0D:4C27
  34B8  cdee285c4d03   CALL 28EE             ; appel inter-pages -> 03:4D5C 

L00_34BE:      ; entrée système 4C2Bh ; vient de 0A:612D, 0D:4C2B
  34BE  cdee285f4d03   CALL 28EE             ; appel inter-pages -> 03:4D5F 

L00_34C4:      ; vient de 04:560A
  34C4  cdee28764e03   CALL 28EE             ; appel inter-pages -> 03:4E76 

L00_34CA:      ; vient de 04:58E9
  34CA  cdee28395103   CALL 28EE             ; appel inter-pages -> 03:5139 

L00_34D0:      ; vient de 04:5901
  34D0  cdee28455103   CALL 28EE             ; appel inter-pages -> 03:5145 

L00_34D6:      ; vient de 04:58F5
  34D6  cdee28525103   CALL 28EE             ; appel inter-pages -> 03:5152 

L00_34DC:      ; vient de 04:5910
  34DC  cdee285f5103   CALL 28EE             ; appel inter-pages -> 03:515F 

L00_34E2:      ; vient de 04:591C
  34E2  cdee286c5103   CALL 28EE             ; appel inter-pages -> 03:516C 

L00_34E8:      ; entrée système 5759h ; vient de 0D:5759
  34E8  cd1b29485203   CALL 291B             ; saut inter-pages -> 03:5248 

L00_34EE:      ; entrée système 4C2Fh ; vient de 0A:5FB4, 0A:5FC2, 0D:4C2F
  34EE  cdee284d5203   CALL 28EE             ; appel inter-pages -> 03:524D 

L00_34F4:      ; entrée système 4C3Fh ; vient de 08:4A1C, 08:4FC0, 0A:6590, 0A:665A, 0D:4C3F
  34F4  cdee285c5503   CALL 28EE             ; appel inter-pages -> 03:555C 

L00_34FA:      ; entrée système 4F3Ah ; 8 références
  34FA  cdee28626805   CALL 28EE             ; appel inter-pages -> 05:6862 

L00_3500:      ; entrée système 5127h ; 8 références
  3500  cdee285b4307   CALL 28EE             ; appel inter-pages -> 07:435B 

L00_3506:      ; entrée système 4F1Ah ; vient de 02:7F89, 08:65D0, 08:721F, 0D:4F1A
  3506  cdee28346805   CALL 28EE             ; appel inter-pages -> 05:6834 

L00_350C:      ; entrée système 4C0Bh ; vient de 03:5667, 0D:4C0B
  350C  cdee28d37f02   CALL 28EE             ; appel inter-pages -> 02:7FD3 

L00_3512:      ; entrée système 5209h ; 24 références
  3512  cdee288b4508   CALL 28EE             ; appel inter-pages -> 08:458B 

_ABS_MOVFROP1_SET_D:      ; entrée système 5241h ; 17 références
  3518  cdee28ab4608   CALL 28EE             ; appel inter-pages -> 08:46AB _ABS_MOVFROP1_SET_D

_ACOS:      ; entrée système 5508h ; vient de 02:7A8E, 0D:5508
  351E  cdee28e34c0a   CALL 28EE             ; appel inter-pages -> 0A:4CE3 _ACOS

L00_3524:      ; entrée système 552Ch ; 6 références
  3524  cdee28e84f0a   CALL 28EE             ; appel inter-pages -> 0A:4FE8 

_ABS_MOV10TOOP1:      ; entrée système 5235h ; 30 références
  352A  cdee289f4608   CALL 28EE             ; appel inter-pages -> 08:469F _ABS_MOV10TOOP1

L00_3530:      ; entrée système 4EEEh ; vient de 02:7D6D, 0D:4EEE
  3530  cdee288a6605   CALL 28EE             ; appel inter-pages -> 05:668A 

L00_3536:      ; entrée système 4F76h ; vient de 02:7D76, 0D:4F76
  3536  cdee28226a05   CALL 28EE             ; appel inter-pages -> 05:6A22 

L00_353C:      ; entrée système 4EF2h ; vient de 02:7D84, 0D:4EF2
  353C  cdee28d56605   CALL 28EE             ; appel inter-pages -> 05:66D5 

L00_3542:      ; entrée système 5271h ; vient de 02:7E70, 05:4F53, 07:43F4, 0D:5271
  3542  cdee28fa4608   CALL 28EE             ; appel inter-pages -> 08:46FA 

L00_3548:      ; entrée système 5261h ; vient de 02:7E9F, 05:69C3, 07:4443, 0D:5261
  3548  cdee28de4608   CALL 28EE             ; appel inter-pages -> 08:46DE 

L00_354E:      ; entrée système 4BB3h ; vient de 07:417B, 07:41A3, 08:73BA, 0D:4BB3
  354E  cdee28a87102   CALL 28EE             ; appel inter-pages -> 02:71A8 

L00_3554:      ; entrée système 4BB7h ; 9 références
  3554  cdee28aa7102   CALL 28EE             ; appel inter-pages -> 02:71AA 

L00_355A:      ; entrée système 4BBBh ; vient de 08:740F, 08:741B, 08:7427, 0D:4BBB
  355A  cdee28e97102   CALL 28EE             ; appel inter-pages -> 02:71E9 

L00_3560:      ; entrée système 4BCBh ; 6 références
  3560  cdee28237202   CALL 28EE             ; appel inter-pages -> 02:7223 

L00_3566:      ; entrée système 4BCFh ; vient de 05:67AE, 0D:4BCF
  3566  cdee28317202   CALL 28EE             ; appel inter-pages -> 02:7231 

L00_356C:      ; entrée système 4BD3h ; 7 références
  356C  cdee283d7202   CALL 28EE             ; appel inter-pages -> 02:723D 

L00_3572:      ; entrée système 4BD7h ; vient de 06:64CC, 0D:4BD7
  3572  cdee284d7202   CALL 28EE             ; appel inter-pages -> 02:724D 

L00_3578:      ; entrée système 4BDFh ; 9 références
  3578  cdee28557202   CALL 28EE             ; appel inter-pages -> 02:7255 

L00_357E:      ; entrée système 4BEFh ; vient de 06:5152, 0D:4BEF
  357E  cdee281d7a02   CALL 28EE             ; appel inter-pages -> 02:7A1D 

L00_3584:      ; entrée système 4BF3h ; vient de 03:6E32, 0D:4BF3
  3584  cdee28997a02   CALL 28EE             ; appel inter-pages -> 02:7A99 

L00_358A:      ; entrée système 4BF7h ; vient de 03:6E44, 0D:4BF7
  358A  cdee28a27a02   CALL 28EE             ; appel inter-pages -> 02:7AA2 

L00_3590:      ; entrée système 4BFBh ; vient de 03:6E39, 0D:4BFB
  3590  cdee28b77a02   CALL 28EE             ; appel inter-pages -> 02:7AB7 

L00_3596:      ; entrée système 4C07h ; vient de 08:675E, 08:6A6C, 08:6DBC, 08:7112, 0D:4C07
  3596  cdee280d7c02   CALL 28EE             ; appel inter-pages -> 02:7C0D 

_writeb_inc_ahl:      ; entrée système 5567h ; 9 références
  359C  cdee28ac5c0a   CALL 28EE             ; appel inter-pages -> 0A:5CAC _writeb_inc_ahl

L00_35A2:      ; entrée système 4F8Eh ; vient de 02:70F1, 04:5588, 0C:58E5, 0D:4F8E
  35A2  cdee28ee7005   CALL 28EE             ; appel inter-pages -> 05:70EE 

L00_35A8:      ; vient de 04:5569
  35A8  cdee28687002   CALL 28EE             ; appel inter-pages -> 02:7068 

L00_35AE:      ; entrée système 4B9Fh ; vient de 04:4257, 04:5459, 0D:4B9F
  35AE  cdee281b7102   CALL 28EE             ; appel inter-pages -> 02:711B 

L00_35B4:      ; entrée système 4BA3h ; vient de 04:546A, 0D:4BA3
  35B4  cdee28237102   CALL 28EE             ; appel inter-pages -> 02:7123 

L00_35BA:      ; entrée système 4BA7h ; vient de 04:42DF, 04:42EB, 04:547B, 04:5483, 0D:4BA7
  35BA  cdee282b7102   CALL 28EE             ; appel inter-pages -> 02:712B 

L00_35C0:      ; entrée système 4BABh ; vient de 04:431A, 04:5462, 0D:4BAB
  35C0  cdee28457102   CALL 28EE             ; appel inter-pages -> 02:7145 

L00_35C6:      ; entrée système 4BAFh ; vient de 04:543E, 0D:4BAF
  35C6  cdee28927102   CALL 28EE             ; appel inter-pages -> 02:7192 

L00_35CC:      ; entrée système 54A0h ; vient de 02:6C53, 0D:54A0
  35CC  cdee2864420a   CALL 28EE             ; appel inter-pages -> 0A:4264 

L00_35D2:      ; entrée système 4F06h ; 7 références
  35D2  cdee28096805   CALL 28EE             ; appel inter-pages -> 05:6809 

L00_35D8:      ; entrée système 4F0Eh ; 7 références
  35D8  cdee281c6805   CALL 28EE             ; appel inter-pages -> 05:681C 

L00_35DE:      ; entrée système 4F2Ah ; 11 références
  35DE  cdee284f6805   CALL 28EE             ; appel inter-pages -> 05:684F 

L00_35E4:      ; entrée système 4F66h ; vient de 02:6E4A, 02:7F8C, 08:71F9, 0D:4F66
  35E4  cdee28306905   CALL 28EE             ; appel inter-pages -> 05:6930 

L00_35EA:      ; entrée système 4EF6h ; 8 références
  35EA  cdee28ee6705   CALL 28EE             ; appel inter-pages -> 05:67EE 

L00_35F0:      ; entrée système 4F1Eh ; 13 références
  35F0  cdee28396805   CALL 28EE             ; appel inter-pages -> 05:6839 

L00_35F6:      ; entrée système 4F6Ah ; vient de 02:6E70, 08:7202, 0D:4F6A
  35F6  cdee28396905   CALL 28EE             ; appel inter-pages -> 05:6939 

L00_35FC:      ; entrée système 4C3Bh ; 29 références
  35FC  cdee28d95303   CALL 28EE             ; appel inter-pages -> 03:53D9 

L00_3602:      ; vient de 04:5331
  3602  cdee288b6f02   CALL 28EE             ; appel inter-pages -> 02:6F8B 

L00_3608:      ; vient de 04:532D
  3608  cdee28107002   CALL 28EE             ; appel inter-pages -> 02:7010 

_ABS_MOV10B:      ; entrée système 5249h ; 29 références
  360E  cdee28b54608   CALL 28EE             ; appel inter-pages -> 08:46B5 _ABS_MOV10B

_ABS_MOVFROP1:      ; entrée système 5245h ; 9 références
  3614  cdee28ae4608   CALL 28EE             ; appel inter-pages -> 08:46AE _ABS_MOVFROP1

L00_361A:      ; entrée système 5365h ; vient de 02:69C9, 0D:5365
  361A  cdee283f7a08   CALL 28EE             ; appel inter-pages -> 08:7A3F 

L00_3620:      ; entrée système 5345h ; vient de 02:69D0, 0D:5345
  3620  cdee28456008   CALL 28EE             ; appel inter-pages -> 08:6045 

L00_3626:      ; entrée système 5341h ; vient de 02:69E3, 02:6A30, 02:6A59, 02:6A77, 0D:5341
  3626  cdee28286008   CALL 28EE             ; appel inter-pages -> 08:6028 

L00_362C:      ; entrée système 533Dh ; vient de 02:6A3E, 02:6A85, 0D:533D
  362C  cdee28146008   CALL 28EE             ; appel inter-pages -> 08:6014 

L00_3632:      ; entrée système 4C7Bh ; vient de 02:6B8B, 0D:4C7B, 0D:5CEF
  3632  cdee280a5b03   CALL 28EE             ; appel inter-pages -> 03:5B0A 

L00_3638:      ; entrée système 4B53h ; vient de 03:5375, 03:72C2, 07:4383, 07:43B8, 0D:4B53
  3638  cdee28236902   CALL 28EE             ; appel inter-pages -> 02:6923 

L00_363E:      ; entrée système 4B63h ; vient de 06:5270, 08:762E, 0D:4B63
  363E  cdee28776902   CALL 28EE             ; appel inter-pages -> 02:6977 

L00_3644:      ; entrée système 4B67h ; vient de 06:515D, 06:51A5, 08:6C69, 0D:4B67
  3644  cdee287a6902   CALL 28EE             ; appel inter-pages -> 02:697A 

L00_364A:      ; entrée système 4B6Fh ; 8 références
  364A  cdee288a6902   CALL 28EE             ; appel inter-pages -> 02:698A 

L00_3650:      ; entrée système 4B8Fh ; vient de 03:4114, 0D:4B8F
  3650  cdee288b6b02   CALL 28EE             ; appel inter-pages -> 02:6B8B 

L00_3656:      ; entrée système 4EA5h ; vient de 02:6736, 02:68AA, 0D:4EA5
  3656  cdee28cb7d04   CALL 28EE             ; appel inter-pages -> 04:7DCB 

L00_365C:      ; entrée système 4DD9h ; vient de 02:673D, 02:68AD, 0D:4DD9
  365C  cdee28a26304   CALL 28EE             ; appel inter-pages -> 04:63A2 

L00_3662:      ; entrée système 52E1h ; vient de 02:674F, 02:688D, 0D:52E1
  3662  cdee280b5008   CALL 28EE             ; appel inter-pages -> 08:500B 

L00_3668:      ; entrée système 4E99h ; vient de 02:6752, 02:6890, 0D:4E99
  3668  cdee28247a04   CALL 28EE             ; appel inter-pages -> 04:7A24 

L00_366E:      ; entrée système 4EC6h ; vient de 02:675B, 02:68B9, 04:7A6A, 0D:4EC6
  366E  cdee28214405   CALL 28EE             ; appel inter-pages -> 05:4421 

L00_3674:      ; entrée système 4EE6h ; vient de 02:6766, 02:68C4, 04:5FAE, 04:5FC1, 0D:4EE6
  3674  cdee28cb4e05   CALL 28EE             ; appel inter-pages -> 05:4ECB 

L00_367A:      ; entrée système 4C4Bh ; 7 références
  367A  cdee287c5703   CALL 28EE             ; appel inter-pages -> 03:577C 

L00_3680:      ; entrée système 4B4Fh ; vient de 0B:57C8, 0B:58F4, 0D:4B4F
  3680  cdee28cd6602   CALL 28EE             ; appel inter-pages -> 02:66CD 

L00_3686:      ; entrée système 5540h ; vient de 02:4D53, 02:61F8, 0D:5540
  3686  cdee284b520a   CALL 28EE             ; appel inter-pages -> 0A:524B 

L00_368C:      ; entrée système 553Ch ; vient de 02:4D5F, 02:61F3, 0D:553C
  368C  cdee2865510a   CALL 28EE             ; appel inter-pages -> 0A:5165 

L00_3692:      ; entrée système 5544h ; vient de 02:4D6B, 02:61FD, 0D:5544
  3692  cdee2850530a   CALL 28EE             ; appel inter-pages -> 0A:5350 

L00_3698:      ; entrée système 4D83h ; vient de 02:4E23, 0D:4D83
  3698  cdee28034204   CALL 28EE             ; appel inter-pages -> 04:4203 

L00_369E:      ; entrée système 55BAh ; vient de 0D:55BA
  369E  cdee28646d0a   CALL 28EE             ; appel inter-pages -> 0A:6D64 

L00_36A4:      ; entrée système 55BEh ; vient de 0D:55BE
  36A4  cdee28716d0a   CALL 28EE             ; appel inter-pages -> 0A:6D71 

L00_36AA:      ; entrée système 55C2h ; vient de 0D:55C2
  36AA  cdee287e6d0a   CALL 28EE             ; appel inter-pages -> 0A:6D7E 

L00_36B0:      ; entrée système 55B6h ; vient de 02:4E46, 0D:55B6
  36B0  cdee285e6d0a   CALL 28EE             ; appel inter-pages -> 0A:6D5E 

L00_36B6:      ; vient de 03:43C7
  36B6  cdee287c6e02   CALL 28EE             ; appel inter-pages -> 02:6E7C 

L00_36BC:      ; vient de 03:43CB
  36BC  cdee288f6e02   CALL 28EE             ; appel inter-pages -> 02:6E8F 

L00_36C2:      ; entrée système 4B57h ; 6 références
  36C2  cdee284b6902   CALL 28EE             ; appel inter-pages -> 02:694B 

L00_36C8:      ; entrée système 4B6Bh ; vient de 06:523A, 0D:4B6B
  36C8  cdee28876902   CALL 28EE             ; appel inter-pages -> 02:6987 

L00_36CE:      ; entrée système 4B73h ; vient de 06:5138, 06:523D, 0D:4B73
  36CE  cdee289f6902   CALL 28EE             ; appel inter-pages -> 02:699F 

L00_36D4:      ; entrée système 525Dh ; 31 références
  36D4  cdee28d74608   CALL 28EE             ; appel inter-pages -> 08:46D7 

L00_36DA:      ; entrée système 5355h ; 12 références
  36DA  cdee28146f08   CALL 28EE             ; appel inter-pages -> 08:6F14 

L00_36E0:      ; entrée système 5123h ; vient de 02:4F65, 03:6F94, 0D:5123
  36E0  cdee283d4307   CALL 28EE             ; appel inter-pages -> 07:433D 

L00_36E6:      ; entrée système 4BBFh ; vient de 06:64AA, 06:64C9, 08:67BB, 08:685C, 0D:4BBF
  36E6  cdee28f77102   CALL 28EE             ; appel inter-pages -> 02:71F7 

L00_36EC:      ; entrée système 5259h ; 25 références
  36EC  cdee28d04608   CALL 28EE             ; appel inter-pages -> 08:46D0 

L00_36F2:      ; entrée système 4BC7h ; 12 références
  36F2  cdee28ff7102   CALL 28EE             ; appel inter-pages -> 02:71FF 

L00_36F8:      ; entrée système 5255h ; 48 références
  36F8  cdee28c94608   CALL 28EE             ; appel inter-pages -> 08:46C9 

L00_36FE:      ; entrée système 5269h ; 25 références
  36FE  cdee28ec4608   CALL 28EE             ; appel inter-pages -> 08:46EC 

L00_3704:      ; entrée système 5534h ; vient de 02:5144, 0D:5534
  3704  cdee2848500a   CALL 28EE             ; appel inter-pages -> 0A:5048 

L00_370A:      ; entrée système 54C0h ; 9 références
  370A  cdee2875440a   CALL 28EE             ; appel inter-pages -> 0A:4475 

L00_3710:      ; entrée système 54B8h ; vient de 02:5189, 02:7A44, 0D:54B8
  3710  cdee284c440a   CALL 28EE             ; appel inter-pages -> 0A:444C 

L00_3716:      ; entrée système 4BFFh ; vient de 06:5FD7, 0D:4BFF
  3716  cdee280b7b02   CALL 28EE             ; appel inter-pages -> 02:7B0B 

L00_371C:      ; entrée système 5281h ; 11 références
  371C  cdee28194708   CALL 28EE             ; appel inter-pages -> 08:4719 

L00_3722:      ; entrée système 5205h ; 6 références
  3722  cdee28844508   CALL 28EE             ; appel inter-pages -> 08:4584 

L00_3728:      ; entrée système 4B8Bh ; vient de 03:6CF1, 03:6D18, 0D:4B8B
  3728  cdee28756b02   CALL 28EE             ; appel inter-pages -> 02:6B75 

_RANDOM:      ; entrée système 55DAh ; vient de 02:55E6, 03:5AF7, 0D:55DA
  372E  cdee28706e0a   CALL 28EE             ; appel inter-pages -> 0A:6E70 _RANDOM

L00_3734:      ; entrée système 4BE3h ; vient de 06:64AD, 0D:4BE3
  3734  cdee28727202   CALL 28EE             ; appel inter-pages -> 02:7272 

L00_373A:      ; entrée système 526Dh ; 12 références
  373A  cdee28f34608   CALL 28EE             ; appel inter-pages -> 08:46F3 

L00_3740:      ; entrée système 5052h ; vient de 02:56A7, 08:759D, 0D:5052
  3740  cdee28585206   CALL 28EE             ; appel inter-pages -> 06:5258 

L00_3746:      ; entrée système 4CF7h ; 8 références
  3746  cdee28c17503   CALL 28EE             ; appel inter-pages -> 03:75C1 

L00_374C:      ; entrée système 5699h ; vient de 02:58AB, 03:68E5, 0D:5699
  374C  cdee2800400c   CALL 28EE             ; appel inter-pages -> 0C:4000 

_LOGXP:      ; entrée système 54CCh ; vient de 02:58B5, 0D:54CC
  3752  cdee28fc440a   CALL 28EE             ; appel inter-pages -> 0A:44FC _LOGXP

_TENX:      ; entrée système 54D8h ; vient de 02:58C5, 0D:54D8
  3758  cdee28f6460a   CALL 28EE             ; appel inter-pages -> 0A:46F6 _TENX

_LNXP:      ; entrée système 54C8h ; vient de 02:58D5, 0D:54C8
  375E  cdee28ed440a   CALL 28EE             ; appel inter-pages -> 0A:44ED _LNXP

L00_3764:      ; entrée système 55C6h ; vient de 02:58F7, 0D:55C6
  3764  cdee288b6d0a   CALL 28EE             ; appel inter-pages -> 0A:6D8B 

_SIN:      ; entrée système 54E0h ; 8 références
  376A  cdee283d480a   CALL 28EE             ; appel inter-pages -> 0A:483D _SIN

_ASIN:      ; entrée système 5514h ; vient de 02:5916, 08:7548, 0D:5514
  3770  cdee28004d0a   CALL 28EE             ; appel inter-pages -> 0A:4D00 _ASIN

_COS:      ; entrée système 54E4h ; vient de 02:5926, 0D:54E4
  3776  cdee2841480a   CALL 28EE             ; appel inter-pages -> 0A:4841 _COS

_ACOSP:      ; entrée système 550Ch ; vient de 02:5936, 0D:550C
  377C  cdee28eb4c0a   CALL 28EE             ; appel inter-pages -> 0A:4CEB _ACOSP

_TAN:      ; entrée système 54E8h ; vient de 02:5946, 0D:54E8
  3782  cdee2845480a   CALL 28EE             ; appel inter-pages -> 0A:4845 _TAN

_ATAN:      ; entrée système 5510h ; vient de 02:5956, 0D:5510
  3788  cdee28f84c0a   CALL 28EE             ; appel inter-pages -> 0A:4CF8 _ATAN

_SINH:      ; entrée système 54F8h ; vient de 02:5966, 0D:54F8
  378E  cdee28324c0a   CALL 28EE             ; appel inter-pages -> 0A:4C32 _SINH

_COSH:      ; entrée système 54F4h ; vient de 02:5987, 0D:54F4
  3794  cdee282e4c0a   CALL 28EE             ; appel inter-pages -> 0A:4C2E _COSH

_ACOSH:      ; entrée système 5528h ; vient de 02:5997, 0D:5528
  379A  cdee28874f0a   CALL 28EE             ; appel inter-pages -> 0A:4F87 _ACOSH

_TANH:      ; entrée système 54F0h ; vient de 02:59A7, 08:72A1, 0D:54F0
  37A0  cdee282a4c0a   CALL 28EE             ; appel inter-pages -> 0A:4C2A _TANH

_SQROOTP:      ; entrée système 54B0h ; vient de 02:5A4B, 0D:54B0
  37A6  cdee2878430a   CALL 28EE             ; appel inter-pages -> 0A:4378 _SQROOTP

L00_37AC:      ; entrée système 554Ch ; vient de 02:5B44, 0D:554C
  37AC  cdee289d540a   CALL 28EE             ; appel inter-pages -> 0A:549D 

L00_37B2:      ; entrée système 4BEBh ; vient de 05:548E, 0D:4BEB
  37B2  cdee28e87302   CALL 28EE             ; appel inter-pages -> 02:73E8 

L00_37B8:      ; entrée système 4B87h ; vient de 08:55E5, 0D:4B87
  37B8  cdee285f6b02   CALL 28EE             ; appel inter-pages -> 02:6B5F 

L00_37BE:      ; entrée système 4B7Fh ; vient de 08:5607, 08:56B0, 08:56C9, 0D:4B7F
  37BE  cdee28466b02   CALL 28EE             ; appel inter-pages -> 02:6B46 

L00_37C4:      ; entrée système 4B83h ; vient de 08:5627, 08:56A5, 08:56BE, 0D:4B83
  37C4  cdee28546b02   CALL 28EE             ; appel inter-pages -> 02:6B54 

L00_37CA:      ; entrée système 4B93h ; vient de 07:4D62, 0A:50A5, 0D:4B93
  37CA  cdee28066d02   CALL 28EE             ; appel inter-pages -> 02:6D06 

L00_37D0:      ; entrée système 55CAh ; vient de 02:5DBF, 0D:55CA
  37D0  cdee28b86d0a   CALL 28EE             ; appel inter-pages -> 0A:6DB8 

L00_37D6:      ; entrée système 55D2h ; vient de 02:5DCA, 0D:55D2
  37D6  cdee28136e0a   CALL 28EE             ; appel inter-pages -> 0A:6E13 

L00_37DC:      ; entrée système 55CEh ; vient de 02:5DD5, 0D:55CE
  37DC  cdee28bc6d0a   CALL 28EE             ; appel inter-pages -> 0A:6DBC 

L00_37E2:      ; entrée système 55D6h ; vient de 02:5DE0, 0D:55D6
  37E2  cdee28176e0a   CALL 28EE             ; appel inter-pages -> 0A:6E17 

L00_37E8:      ; entrée système 5530h ; vient de 02:5E17, 02:7AFD, 04:5169, 07:5C33, 0D:5530
  37E8  cdee2802500a   CALL 28EE             ; appel inter-pages -> 0A:5002 

L00_37EE:      ; entrée système 55AEh ; vient de 02:5E78, 07:4D3F, 0D:55AE
  37EE  cdee28ed6b0a   CALL 28EE             ; appel inter-pages -> 0A:6BED 

L00_37F4:      ; entrée système 4EEAh ; vient de 02:5F01, 0D:4EEA
  37F4  cdee283c4f05   CALL 28EE             ; appel inter-pages -> 05:4F3C 

L00_37FA:      ; entrée système 5103h ; 10 références
  37FA  cdee28004007   CALL 28EE             ; appel inter-pages -> 07:4000 

_RNDGUARD:      ; entrée système 54BCh ; 26 références
  3800  cdee2859440a   CALL 28EE             ; appel inter-pages -> 0A:4459 _RNDGUARD

L00_3806:      ; entrée système 54B4h ; vient de 02:5F40, 02:7A48, 0D:54B4
  3806  cdee283d440a   CALL 28EE             ; appel inter-pages -> 0A:443D 

L00_380C:      ; entrée système 504Eh ; vient de 02:5F6A, 0D:504E
  380C  cdee28e95006   CALL 28EE             ; appel inter-pages -> 06:50E9 

L00_3812:      ; entrée système 5359h ; vient de 02:6016, 06:7340, 0D:5359
  3812  cdee28817408   CALL 28EE             ; appel inter-pages -> 08:7481 

L00_3818:      ; entrée système 535Dh ; vient de 02:601F, 06:7360, 0D:535D
  3818  cdee285e7508   CALL 28EE             ; appel inter-pages -> 08:755E 

L00_381E:      ; entrée système 4B77h ; vient de 06:5174, 0D:4B77
  381E  cdee28a26902   CALL 28EE             ; appel inter-pages -> 02:69A2 

L00_3824:      ; entrée système 4F7Ah ; vient de 02:606D, 0D:4F7A
  3824  cdee28a36a05   CALL 28EE             ; appel inter-pages -> 05:6AA3 

L00_382A:      ; entrée système 5480h ; vient de 02:607E, 0D:5480
  382A  cdee28ff400a   CALL 28EE             ; appel inter-pages -> 0A:40FF 

L00_3830:      ; entrée système 547Ch ; 6 références
  3830  cdee28f6400a   CALL 28EE             ; appel inter-pages -> 0A:40F6 

L00_3836:      ; entrée système 524Dh ; 22 références
  3836  cdee28b94608   CALL 28EE             ; appel inter-pages -> 08:46B9 

L00_383C:      ; entrée système 4F96h ; vient de 02:613D, 0D:4F96
  383C  cdee28167105   CALL 28EE             ; appel inter-pages -> 05:7116 

L00_3842:      ; entrée système 4B7Bh ; 10 références
  3842  cdee28a76902   CALL 28EE             ; appel inter-pages -> 02:69A7 

L00_3848:      ; entrée système 4C1Fh ; vient de 02:61B7, 0D:4C1F
  3848  cdee283f4403   CALL 28EE             ; appel inter-pages -> 03:443F 

L00_384E:      ; entrée système 5147h ; 10 références
  384E  cdee28344507   CALL 28EE             ; appel inter-pages -> 07:4534 

L00_3854:      ; entrée système 4F82h ; vient de 02:62F8, 02:6F5E, 0D:4F82
  3854  cdee28d86b05   CALL 28EE             ; appel inter-pages -> 05:6BD8 

L00_385A:      ; entrée système 4F92h ; vient de 02:6313, 0D:4F92
  385A  cdee28017105   CALL 28EE             ; appel inter-pages -> 05:7101 

L00_3860:      ; entrée système 4B9Bh ; vient de 04:52FF, 0D:4B9B
  3860  cdee28946e02   CALL 28EE             ; appel inter-pages -> 02:6E94 

L00_3866:      ; entrée système 4BE7h ; vient de 03:6CEE, 06:51D6, 0D:4BE7
  3866  cdee28747302   CALL 28EE             ; appel inter-pages -> 02:7374 

L00_386C:      ; entrée système 4CC7h ; 17 références
  386C  cdee284d6603   CALL 28EE             ; appel inter-pages -> 03:664D 

L00_3872:      ; entrée système 4BDBh ; 7 références
  3872  cdee28517202   CALL 28EE             ; appel inter-pages -> 02:7251 

L00_3878:      ; entrée système 4BC3h ; 26 références
  3878  cdee28fb7102   CALL 28EE             ; appel inter-pages -> 02:71FB 

L00_387E:      ; vient de 02:6412
  387E  cd1b29134005   CALL 291B             ; saut inter-pages -> 05:4013 

_ABS_MOV10TOOP1_noset:      ; entrée système 5239h ; 6 références
  3884  cdee28a24608   CALL 28EE             ; appel inter-pages -> 08:46A2 _ABS_MOV10TOOP1_noset

L00_388A:      ; entrée système 5251h ; vient de 02:649B, 04:46A3, 05:7795, 0C:5DDB, 0D:5251
  388A  cdee28c34608   CALL 28EE             ; appel inter-pages -> 08:46C3 

L00_3890:      ; entrée système 4B97h ; vient de 06:4A3E, 0D:4B97
  3890  cdee28146e02   CALL 28EE             ; appel inter-pages -> 02:6E14 

L00_3896:      ; entrée système 4F26h ; 12 références
  3896  cdee28486805   CALL 28EE             ; appel inter-pages -> 05:6848 

L00_389C:      ; entrée système 4B5Fh ; 20 références
  389C  cdee28536902   CALL 28EE             ; appel inter-pages -> 02:6953 

L00_38A2:      ; entrée système 5275h ; 7 références
  38A2  cdee28014708   CALL 28EE             ; appel inter-pages -> 08:4701 

L00_38A8:      ; entrée système 5361h ; vient de 02:660D, 0D:5361
  38A8  cdee28e37608   CALL 28EE             ; appel inter-pages -> 08:76E3 

L00_38AE:      ; entrée système 5289h ; vient de 02:6622, 0D:5289
  38AE  cdee28514708   CALL 28EE             ; appel inter-pages -> 08:4751 

L00_38B4:      ; entrée système 528Dh ; vient de 02:6626, 0D:528D
  38B4  cdee28a44708   CALL 28EE             ; appel inter-pages -> 08:47A4 

L00_38BA:      ; entrée système 4B1Fh ; vient de 06:529C, 0D:4B1F
  38BA  cdee28294d02   CALL 28EE             ; appel inter-pages -> 02:4D29 

L00_38C0:      ; vient de 06:6308
  38C0  cdee28c45602   CALL 28EE             ; appel inter-pages -> 02:56C4 

L00_38C6:      ; entrée système 4B23h ; vient de 08:620A, 0D:4B23
  38C6  cdee28b25702   CALL 28EE             ; appel inter-pages -> 02:57B2 

L00_38CC:      ; entrée système 4B27h ; vient de 08:6323, 08:759A, 0D:4B27
  38CC  cdee28085802   CALL 28EE             ; appel inter-pages -> 02:5808 

L00_38D2:      ; entrée système 4B2Bh ; vient de 06:518A, 0D:4B2B
  38D2  cdee282c5802   CALL 28EE             ; appel inter-pages -> 02:582C 

L00_38D8:      ; entrée système 4B2Fh ; vient de 03:7BAA, 06:511C, 06:5223, 0D:4B2F
  38D8  cdee28725802   CALL 28EE             ; appel inter-pages -> 02:5872 

L00_38DE:      ; entrée système 4B33h ; vient de 03:68DA, 0D:4B33
  38DE  cdee287f5802   CALL 28EE             ; appel inter-pages -> 02:587F 

L00_38E4:      ; entrée système 5720h ; vient de 0D:5720
  38E4  cdee28975802   CALL 28EE             ; appel inter-pages -> 02:5897 

L00_38EA:      ; entrée système 4B3Bh ; vient de 06:510F, 06:5177, 06:51FE, 08:642E, 0D:4B3B
  38EA  cdee28fd5902   CALL 28EE             ; appel inter-pages -> 02:59FD 

L00_38F0:      ; entrée système 4B3Fh ; vient de 03:6C80, 0D:4B3F
  38F0  cdee28416102   CALL 28EE             ; appel inter-pages -> 02:6141 

L00_38F6:      ; entrée système 4B43h ; vient de 03:6C85, 0D:4B43
  38F6  cdee28d26202   CALL 28EE             ; appel inter-pages -> 02:62D2 

L00_38FC:      ; entrée système 4B47h ; vient de 03:6C5F, 0D:4B47
  38FC  cdee28aa6402   CALL 28EE             ; appel inter-pages -> 02:64AA 

L00_3902:      ; entrée système 4B4Bh ; vient de 08:64FD, 08:68F8, 08:760C, 0D:4B4B
  3902  cdee28616502   CALL 28EE             ; appel inter-pages -> 02:6561 

L00_3908:      ; entrée système 4B37h ; vient de 03:69FC, 03:6C76, 06:5183, 06:5206, 0D:4B37
  3908  cdee288f5802   CALL 28EE             ; appel inter-pages -> 02:588F 

L00_390E:      ; entrée système 4B1Bh ; vient de 03:6C7B, 0D:4B1B
  390E  cdee28214d02   CALL 28EE             ; appel inter-pages -> 02:4D21 

L00_3914:      ; entrée système 5143h ; 11 références
  3914  cdee28cd4407   CALL 28EE             ; appel inter-pages -> 07:44CD 

L00_391A:      ; entrée système 4F2Eh ; 8 références
  391A  cdee28546805   CALL 28EE             ; appel inter-pages -> 05:6854 

L00_3920:      ; entrée système 4F56h ; 7 références
  3920  cdee28f66805   CALL 28EE             ; appel inter-pages -> 05:68F6 

L00_3926:      ; entrée système 4CE7h ; 12 références
  3926  cdee288a6703   CALL 28EE             ; appel inter-pages -> 03:678A 

L00_392C:      ; entrée système 4CEBh ; 8 références
  392C  cdee28b36703   CALL 28EE             ; appel inter-pages -> 03:67B3 

L00_3932:      ; entrée système 4EFAh ; 8 références
  3932  cdee28fb6705   CALL 28EE             ; appel inter-pages -> 05:67FB 

L00_3938:      ; entrée système 4C5Bh ; 12 références
  3938  cdee28355803   CALL 28EE             ; appel inter-pages -> 03:5835 

L00_393E:      ; entrée système 4C03h ; vient de 05:4F71, 05:4FAE, 06:50F0, 06:50FE, 0D:4C03
  393E  cdee285b7b02   CALL 28EE             ; appel inter-pages -> 02:7B5B 

L00_3944:      ; vient de 06:50E6
  3944  cdee28055802   CALL 28EE             ; appel inter-pages -> 02:5805 

L00_394A:      ; entrée système 4B5Bh ; 16 références
  394A  cdee284e6902   CALL 28EE             ; appel inter-pages -> 02:694E 

L00_3950:      ; vient de 03:6C1E
  3950  cdee28d44502   CALL 28EE             ; appel inter-pages -> 02:45D4 

L00_3956:      ; vient de 03:6C27
  3956  cdee28cb4902   CALL 28EE             ; appel inter-pages -> 02:49CB 

L00_395C:      ; vient de 05:4373
  395C  cdee289c4a02   CALL 28EE             ; appel inter-pages -> 02:4A9C 

L00_3962:      ; vient de 03:5962
  3962  cdee28be4b02   CALL 28EE             ; appel inter-pages -> 02:4BBE 

L00_3968:      ; vient de 03:5950
  3968  cdee28c24b02   CALL 28EE             ; appel inter-pages -> 02:4BC2 

L00_396E:      ; vient de 03:595C
  396E  cdee28c64b02   CALL 28EE             ; appel inter-pages -> 02:4BC6 

L00_3974:      ; vient de 03:597C
  3974  cdee28e64b02   CALL 28EE             ; appel inter-pages -> 02:4BE6 

L00_397A:      ; vient de 03:598A
  397A  cdee28ea4b02   CALL 28EE             ; appel inter-pages -> 02:4BEA 

L00_3980:      ; vient de 03:5986
  3980  cdee28ee4b02   CALL 28EE             ; appel inter-pages -> 02:4BEE 

L00_3986:      ; entrée système 5490h ; 11 références
  3986  cdee2814420a   CALL 28EE             ; appel inter-pages -> 0A:4214 

_FPSUB:      ; entrée système 5474h ; 101 références
  398C  cdee282c400a   CALL 28EE             ; appel inter-pages -> 0A:402C _FPSUB

_SQROOT:      ; entrée système 54ACh ; 20 références
  3992  cdee2873430a   CALL 28EE             ; appel inter-pages -> 0A:4373 _SQROOT

_FPSQUARE:      ; entrée système 5488h ; 39 références
  3998  cdee2815410a   CALL 28EE             ; appel inter-pages -> 0A:4115 _FPSQUARE

_TIMESPT5:      ; entrée système 5484h ; 29 références
  399E  cdee280d410a   CALL 28EE             ; appel inter-pages -> 0A:410D _TIMESPT5

_FPDIV:      ; entrée système 54A8h ; 105 références
  39A4  cdee289f420a   CALL 28EE             ; appel inter-pages -> 0A:429F _FPDIV

L00_39AA:      ; entrée système 54DCh ; 6 références
  39AA  cdee2839480a   CALL 28EE             ; appel inter-pages -> 0A:4839 

L00_39B0:      ; entrée système 54ECh ; vient de 02:413B, 02:41AA, 08:730B, 0D:54EC
  39B0  cdee28264c0a   CALL 28EE             ; appel inter-pages -> 0A:4C26 

_MINUS1:      ; entrée système 5470h ; 10 références
  39B6  cdee2829400a   CALL 28EE             ; appel inter-pages -> 0A:4029 _MINUS1

L00_39BC:      ; entrée système 54FCh ; vient de 02:426B, 08:6B40, 0D:54FC
  39BC  cdee28cd4c0a   CALL 28EE             ; appel inter-pages -> 0A:4CCD 

L00_39C2:      ; entrée système 5504h ; vient de 02:4270, 0D:5504
  39C2  cdee28de4c0a   CALL 28EE             ; appel inter-pages -> 0A:4CDE 

_ASINH:      ; entrée système 5524h ; vient de 02:42A3, 02:5977, 0D:5524
  39C8  cdee28794f0a   CALL 28EE             ; appel inter-pages -> 0A:4F79 _ASINH

L00_39CE:      ; entrée système 5500h ; 6 références
  39CE  cdee28d84c0a   CALL 28EE             ; appel inter-pages -> 0A:4CD8 

L00_39D4:      ; entrée système 5498h ; 17 références
  39D4  cdee2828420a   CALL 28EE             ; appel inter-pages -> 0A:4228 

_LNX:      ; entrée système 54C4h ; 7 références
  39DA  cdee28e5440a   CALL 28EE             ; appel inter-pages -> 0A:44E5 _LNX

_LOGX:      ; entrée système 54D0h ; vient de 02:434D, 08:55EB, 0D:54D0
  39E0  cdee2800450a   CALL 28EE             ; appel inter-pages -> 0A:4500 _LOGX

L00_39E6:      ; entrée système 5520h ; vient de 02:4390, 02:43F6, 0D:5520
  39E6  cdee28674f0a   CALL 28EE             ; appel inter-pages -> 0A:4F67 

_ATANH:      ; entrée système 551Ch ; vient de 02:43EE, 02:59B7, 0D:551C
  39EC  cdee28294f0a   CALL 28EE             ; appel inter-pages -> 0A:4F29 _ATANH

_ETOX:      ; entrée système 54D4h ; 9 références
  39F2  cdee28ec460a   CALL 28EE             ; appel inter-pages -> 0A:46EC _ETOX

_FPRECIP:      ; entrée système 54A4h ; 12 références
  39F8  cdee289b420a   CALL 28EE             ; appel inter-pages -> 0A:429B _FPRECIP

_YTOX:      ; entrée système 5538h ; vient de 02:44DC, 02:5110, 08:65A1, 08:74F9, 0D:5538
  39FE  cdee2857500a   CALL 28EE             ; appel inter-pages -> 0A:5057 _YTOX

_FRAC:      ; entrée système 549Ch ; 12 références
  3A04  cdee283f420a   CALL 28EE             ; appel inter-pages -> 0A:423F _FRAC

_INTGR:      ; entrée système 5468h ; 11 références
  3A0A  cdee2805400a   CALL 28EE             ; appel inter-pages -> 0A:4005 _INTGR

L00_3A10:      ; entrée système 4ADFh ; vient de 05:60AE, 05:618F, 05:6210, 05:6428, 0D:4ADF
  3A10  cdee28004002   CALL 28EE             ; appel inter-pages -> 02:4000 

L00_3A16:      ; entrée système 4AE3h ; 11 références
  3A16  cdee28034002   CALL 28EE             ; appel inter-pages -> 02:4003 

L00_3A1C:      ; entrée système 4AE7h ; vient de 05:619B, 0D:4AE7
  3A1C  cdee28124002   CALL 28EE             ; appel inter-pages -> 02:4012 

L00_3A22:      ; entrée système 4AEBh ; 7 références
  3A22  cdee28154002   CALL 28EE             ; appel inter-pages -> 02:4015 

L00_3A28:      ; entrée système 4AEFh ; 8 références
  3A28  cdee284d4002   CALL 28EE             ; appel inter-pages -> 02:404D 

L00_3A2E:      ; entrée système 4AF3h ; 8 références
  3A2E  cdee28984002   CALL 28EE             ; appel inter-pages -> 02:4098 

L00_3A34:      ; entrée système 4AF7h ; vient de 05:5CFF, 08:60B6, 08:60CA, 08:60EF, 0D:4AF7
  3A34  cdee28c24002   CALL 28EE             ; appel inter-pages -> 02:40C2 

L00_3A3A:      ; entrée système 4AFBh ; vient de 05:61AD, 0D:4AFB
  3A3A  cdee28d34002   CALL 28EE             ; appel inter-pages -> 02:40D3 

L00_3A40:      ; entrée système 4AFFh ; vient de 0A:4F9C, 0D:4AFF
  3A40  cdee28d74102   CALL 28EE             ; appel inter-pages -> 02:41D7 

L00_3A46:      ; entrée système 4B03h ; vient de 0A:4CF0, 0D:4B03
  3A46  cdee28db4102   CALL 28EE             ; appel inter-pages -> 02:41DB 

L00_3A4C:      ; entrée système 4B07h ; vient de 0A:4D06, 0D:4B07
  3A4C  cdee28df4102   CALL 28EE             ; appel inter-pages -> 02:41DF 

L00_3A52:      ; vient de 0A:44F5
  3A52  cd1b29264302   CALL 291B             ; saut inter-pages -> 02:4326 

L00_3A58:      ; vient de 0A:4518
  3A58  cd1b29444302   CALL 291B             ; saut inter-pages -> 02:4344 

L00_3A5E:      ; entrée système 4B0Bh ; vient de 0A:4F2F, 0D:4B0B
  3A5E  cdee28634302   CALL 28EE             ; appel inter-pages -> 02:4363 

L00_3A64:      ; vient de 0A:508F, 0A:50B6, 0A:50C6, 0A:50D5
  3A64  cd1b29534402   CALL 291B             ; saut inter-pages -> 02:4453 

L00_3A6A:      ; entrée système 4B0Fh ; vient de 05:5D3D, 0D:4B0F
  3A6A  cdee28364502   CALL 28EE             ; appel inter-pages -> 02:4536 

L00_3A70:      ; entrée système 4B13h ; 7 références
  3A70  cdee283c4502   CALL 28EE             ; appel inter-pages -> 02:453C 

L00_3A76:      ; entrée système 4B17h ; 11 références
  3A76  cdee28504502   CALL 28EE             ; appel inter-pages -> 02:4550 

L00_3A7C:      ; entrée système 569Dh ; vient de 01:7181, 0D:569D
  3A7C  cdee28af420c   CALL 28EE             ; appel inter-pages -> 0C:42AF 

L00_3A82:      ; entrée système 53A6h ; vient de 01:7357, 06:5998, 06:59A2, 06:5A5B, 0D:53A6
  3A82  cdee28d15d09   CALL 28EE             ; appel inter-pages -> 09:5DD1 

L00_3A88:      ; entrée système 56A1h ; vient de 01:74C4, 01:7763, 0D:56A1
  3A88  cdee289f490c   CALL 28EE             ; appel inter-pages -> 0C:499F 

L00_3A8E:      ; entrée système 4A2Fh ; 9 références
  3A8E  cdee285e7201   CALL 28EE             ; appel inter-pages -> 01:725E 

_putps:      ; entrée système 4A3Bh ; 6 références
  3A94  cdee28187301   CALL 28EE             ; appel inter-pages -> 01:7318 _putps

L00_3A9A:      ; entrée système 4A3Fh ; vient de 06:4D4D, 06:4D58, 0D:4A3F
  3A9A  cdee28327301   CALL 28EE             ; appel inter-pages -> 01:7332 

L00_3AA0:      ; entrée système 4A43h ; 14 références
  3AA0  cdee28607301   CALL 28EE             ; appel inter-pages -> 01:7360 

L00_3AA6:      ; entrée système 4A47h ; 7 références
  3AA6  cdee28067401   CALL 28EE             ; appel inter-pages -> 01:7406 

L00_3AAC:      ; entrée système 4A4Bh ; vient de 06:4B9D, 06:78DE, 0B:4D03, 0D:4A4B
  3AAC  cdee281a7401   CALL 28EE             ; appel inter-pages -> 01:741A 

L00_3AB2:      ; entrée système 4A4Fh ; 8 références
  3AB2  cdee28357401   CALL 28EE             ; appel inter-pages -> 01:7435 

L00_3AB8:      ; entrée système 4A53h ; 10 références
  3AB8  cdee28917401   CALL 28EE             ; appel inter-pages -> 01:7491 

L00_3ABE:      ; entrée système 4A57h ; 33 références
  3ABE  cdee289b7401   CALL 28EE             ; appel inter-pages -> 01:749B 

L00_3AC4:      ; entrée système 4A6Bh ; 10 références
  3AC4  cdee28767501   CALL 28EE             ; appel inter-pages -> 01:7576 

L00_3ACA:      ; entrée système 4A6Fh ; vient de 03:7E1D, 06:5AB0, 09:5775, 0C:5E0B, 0D:4A6F
  3ACA  cd1b29cb7501   CALL 291B             ; saut inter-pages -> 01:75CB 

L00_3AD0:      ; entrée système 4A7Ah ; 8 références
  3AD0  cdee28ee7501   CALL 28EE             ; appel inter-pages -> 01:75EE 

L00_3AD6:      ; entrée système 4A8Eh ; vient de 0A:58F3, 0D:4A8E
  3AD6  cd1b29177701   CALL 291B             ; saut inter-pages -> 01:7717 

L00_3ADC:      ; entrée système 4A9Dh ; vient de 04:4F7B, 0D:4A9D
  3ADC  cdee28577701   CALL 28EE             ; appel inter-pages -> 01:7757 

_vputmap:      ; entrée système 4AA1h ; 37 références
  3AE2  cdee285d7701   CALL 28EE             ; appel inter-pages -> 01:775D _vputmap

_vputs:      ; entrée système 4AA5h ; 18 références
  3AE8  cdee28857801   CALL 28EE             ; appel inter-pages -> 01:7885 _vputs

L00_3AEE:      ; entrée système 4AB5h ; vient de 03:7DF1, 04:7EC0, 0A:5944, 0D:4AB5
  3AEE  cdee28d27801   CALL 28EE             ; appel inter-pages -> 01:78D2 

L00_3AF4:      ; entrée système 4ABDh ; vient de 06:5AAD, 0B:66FC, 0C:5801, 0C:62CE, 0D:4ABD
  3AF4  cd1b29e77801   CALL 291B             ; saut inter-pages -> 01:78E7 

L00_3AFA:      ; entrée système 4AB9h ; 6 références
  3AFA  cdee28e77801   CALL 28EE             ; appel inter-pages -> 01:78E7 

L00_3B00:      ; entrée système 4AC0h ; vient de 03:7DF5, 06:5AAA, 0D:4AC0
  3B00  cd1b29027901   CALL 291B             ; saut inter-pages -> 01:7902 

L00_3B06:      ; entrée système 4AC3h ; 16 références
  3B06  cdee28027901   CALL 28EE             ; appel inter-pages -> 01:7902 

L00_3B0C:      ; entrée système 4AC7h ; vient de 0B:63BC, 0D:4AC7
  3B0C  cdee28477901   CALL 28EE             ; appel inter-pages -> 01:7947 

L00_3B12:      ; entrée système 4ACFh ; vient de 03:7E20, 06:5AB3, 06:5C68, 0A:59DD, 0D:4ACF
  3B12  cdee28637901   CALL 28EE             ; appel inter-pages -> 01:7963 

L00_3B18:      ; entrée système 4AD3h ; vient de 0A:69CF, 0A:6AC5, 0D:4AD3
  3B18  cdee28927901   CALL 28EE             ; appel inter-pages -> 01:7992 

L00_3B1E:      ; entrée système 56DDh ; vient de 01:68B2, 0D:56DD
  3B1E  cdee2896680c   CALL 28EE             ; appel inter-pages -> 0C:6896 

L00_3B24:      ; entrée système 5664h ; vient de 01:697C, 0D:5664
  3B24  cdee28dc680b   CALL 28EE             ; appel inter-pages -> 0B:68DC 

L00_3B2A:      ; entrée système 5661h ; vient de 01:69F5, 0D:5661
  3B2A  cd1b2936680b   CALL 291B             ; saut inter-pages -> 0B:6836 

L00_3B30:      ; entrée système 5668h ; vient de 01:69FA, 0D:5668
  3B30  cd1b29a3690b   CALL 291B             ; saut inter-pages -> 0B:69A3 

L00_3B36:      ; vient de 01:6A81
  3B36  cd1b29266b0b   CALL 291B             ; saut inter-pages -> 0B:6B26 

L00_3B3C:      ; entrée système 4E0Dh ; vient de 01:6CB3, 08:4DF0, 09:5199, 0A:5F25, 0D:4E0D
  3B3C  cdee28716804   CALL 28EE             ; appel inter-pages -> 04:6871 

L00_3B42:      ; entrée système 4E11h ; vient de 01:6CC4, 08:4DF7, 09:519F, 0A:5F2D, 0D:4E11
  3B42  cdee28966804   CALL 28EE             ; appel inter-pages -> 04:6896 

L00_3B48:      ; entrée système 4E15h ; vient de 01:6CD5, 08:4DFE, 09:51A7, 0A:5F29, 0D:4E15
  3B48  cdee28a96804   CALL 28EE             ; appel inter-pages -> 04:68A9 

L00_3B4E:      ; entrée système 4E19h ; vient de 01:6CE6, 08:4E04, 09:51AB, 0A:5F31, 0D:4E19
  3B4E  cdee28bc6804   CALL 28EE             ; appel inter-pages -> 04:68BC 

L00_3B54:      ; entrée système 4A0Ah, 5724h, 5760h, 600Eh ; 6 références
  3B54  cdee28166801   CALL 28EE             ; appel inter-pages -> 01:6816 

L00_3B5A:      ; vient de 0A:5F74
  3B5A  cdee28a36801   CALL 28EE             ; appel inter-pages -> 01:68A3 

L00_3B60:      ; entrée système 4A14h ; vient de 0B:68AF, 0B:6FB5, 0D:4A14
  3B60  cdee283b6901   CALL 28EE             ; appel inter-pages -> 01:693B 

L00_3B66:      ; entrée système 4A18h ; vient de 0B:6BBF, 0B:6BD2, 0D:4A18
  3B66  cdee28466901   CALL 28EE             ; appel inter-pages -> 01:6946 

L00_3B6C:      ; entrée système 4A1Ch ; vient de 06:4C29, 0D:4A1C
  3B6C  cd1b295a6901   CALL 291B             ; saut inter-pages -> 01:695A 

L00_3B72:      ; entrée système 4A1Fh ; vient de 0B:6821, 0B:6844, 0B:6860, 0D:4A1F
  3B72  cdee28606901   CALL 28EE             ; appel inter-pages -> 01:6960 

L00_3B78:      ; entrée système 4A23h ; vient de 0B:681E, 0D:4A23
  3B78  cdee28406a01   CALL 28EE             ; appel inter-pages -> 01:6A40 

L00_3B7E:      ; entrée système 55F9h ; vient de 01:460C, 0D:55F9
  3B7E  cdee285e490b   CALL 28EE             ; appel inter-pages -> 0B:495E 

L00_3B84:      ; entrée système 55FDh ; vient de 01:460F, 0D:55FD
  3B84  cdee28da490b   CALL 28EE             ; appel inter-pages -> 0B:49DA 

L00_3B8A:      ; entrée système 5063h ; vient de 01:4612, 0D:5063
  3B8A  cdee28b95a06   CALL 28EE             ; appel inter-pages -> 06:5AB9 

L00_3B90:      ; entrée système 5601h ; vient de 01:4615, 0D:5601
  3B90  cdee28374c0b   CALL 28EE             ; appel inter-pages -> 0B:4C37 

L00_3B96:      ; entrée système 55E9h ; vient de 01:4618, 0D:55E9
  3B96  cdee2869410b   CALL 28EE             ; appel inter-pages -> 0B:4169 

L00_3B9C:      ; entrée système 55F5h ; vient de 01:461B, 0D:55F5
  3B9C  cdee28fb480b   CALL 28EE             ; appel inter-pages -> 0B:48FB 

L00_3BA2:      ; entrée système 4ACBh ; vient de 04:4D42, 0D:4ACB
  3BA2  cdee28547901   CALL 28EE             ; appel inter-pages -> 01:7954 

_vputsn:      ; entrée système 4AA9h ; vient de 04:489C, 0B:4C42, 0B:52B3, 0D:4AA9
  3BA8  cdee28967801   CALL 28EE             ; appel inter-pages -> 01:7896 _vputsn

L00_3BAE:      ; entrée système 4E61h ; 7 références
  3BAE  cdee284e7004   CALL 28EE             ; appel inter-pages -> 04:704E 

L00_3BB4:      ; entrée système 4E5Dh ; 7 références
  3BB4  cdee284a7004   CALL 28EE             ; appel inter-pages -> 04:704A 

L00_3BBA:      ; entrée système 50E5h ; vient de 01:4C54, 09:515A, 09:5161, 0D:50E5
  3BBA  cdee28387b06   CALL 28EE             ; appel inter-pages -> 06:7B38 

L00_3BC0:      ; entrée système 4E65h ; 9 références
  3BC0  cdee28527004   CALL 28EE             ; appel inter-pages -> 04:7052 

L00_3BC6:      ; entrée système 514Bh ; 8 références
  3BC6  cdee286c4507   CALL 28EE             ; appel inter-pages -> 07:456C 

L00_3BCC:      ; entrée système 4DBDh ; 9 références
  3BCC  cdee28964c04   CALL 28EE             ; appel inter-pages -> 04:4C96 

L00_3BD2:      ; entrée système 4D0Fh ; 9 références
  3BD2  cdee28bc7603   CALL 28EE             ; appel inter-pages -> 03:76BC 

L00_3BD8:      ; entrée système 5672h ; vient de 01:4DED, 0D:5672
  3BD8  cdee2883720b   CALL 28EE             ; appel inter-pages -> 0B:7283 

L00_3BDE:      ; entrée système 49A0h ; vient de 09:43BA, 0D:49A0
  3BDE  cdee28e04501   CALL 28EE             ; appel inter-pages -> 01:45E0 

L00_3BE4:      ; entrée système 49A4h ; vient de 0B:41F8, 0D:49A4
  3BE4  cdee28fc4501   CALL 28EE             ; appel inter-pages -> 01:45FC 

L00_3BEA:      ; entrée système 49ACh ; vient de 04:6890, 0D:49AC
  3BEA  cdee285b4601   CALL 28EE             ; appel inter-pages -> 01:465B 

L00_3BF0:      ; entrée système 49B0h ; 6 références
  3BF0  cdee28714601   CALL 28EE             ; appel inter-pages -> 01:4671 

L00_3BF6:      ; entrée système 49B8h ; 24 références
  3BF6  cdee28944601   CALL 28EE             ; appel inter-pages -> 01:4694 

L00_3BFC:      ; entrée système 49BCh ; vient de 04:4C5F, 0D:49BC
  3BFC  cdee289a4601   CALL 28EE             ; appel inter-pages -> 01:469A 

L00_3C02:      ; entrée système 49C0h ; vient de 04:4BFA, 0D:49C0
  3C02  cdee289f4601   CALL 28EE             ; appel inter-pages -> 01:469F 

L00_3C08:      ; entrée système 49C4h ; vient de 04:4BFF, 04:4C5A, 0D:49C4
  3C08  cdee28a34601   CALL 28EE             ; appel inter-pages -> 01:46A3 

L00_3C0E:      ; entrée système 49C8h ; vient de 0D:49C8
  3C0E  cdee28ae4601   CALL 28EE             ; appel inter-pages -> 01:46AE 

L00_3C14:      ; entrée système 49CCh ; vient de 04:5890, 04:64E1, 0D:49CC
  3C14  cdee28064701   CALL 28EE             ; appel inter-pages -> 01:4706 

L00_3C1A:      ; entrée système 49D8h ; vient de 04:6312, 0D:49D8
  3C1A  cdee289b4701   CALL 28EE             ; appel inter-pages -> 01:479B 

L00_3C20:      ; entrée système 49E4h ; vient de 06:5757, 0D:49E4
  3C20  cdee28d14701   CALL 28EE             ; appel inter-pages -> 01:47D1 

L00_3C26:      ; entrée système 49F0h ; vient de 06:719F, 0D:49F0
  3C26  cdee28a04a01   CALL 28EE             ; appel inter-pages -> 01:4AA0 

L00_3C2C:      ; entrée système 4A02h ; vient de 03:68C7, 03:68CB, 0D:4A02
  3C2C  cdee28704d01   CALL 28EE             ; appel inter-pages -> 01:4D70 

L00_3C32:      ; entrée système 4A06h ; vient de 0D:4A06
  3C32  cdee28325601   CALL 28EE             ; appel inter-pages -> 01:5632 

_GRBUFCPY:      ; entrée système 4E39h ; vient de 01:44D8, 03:4DEF, 08:4A3D, 0D:4E39
  3C38  cdee28726b04   CALL 28EE             ; appel inter-pages -> 04:6B72 _GRBUFCPY

L00_3C3E:      ; entrée système 4DDDh ; vient de 01:44DB, 03:4B0C, 08:4A40, 0D:4DDD
  3C3E  cdee28016404   CALL 28EE             ; appel inter-pages -> 04:6401 

L00_3C44:      ; entrée système 4E3Dh ; vient de 01:44F6, 01:4539, 0D:4E3D
  3C44  cdee28026c04   CALL 28EE             ; appel inter-pages -> 04:6C02 

L00_3C4A:      ; entrée système 4E41h ; vient de 01:451F, 0D:4E41
  3C4A  cdee280f6c04   CALL 28EE             ; appel inter-pages -> 04:6C0F 

L00_3C50:      ; entrée système 4A99h ; 13 références
  3C50  cdee28417701   CALL 28EE             ; appel inter-pages -> 01:7741 

L00_3C56:      ; entrée système 53D6h ; vient de 01:455B, 06:598C, 0D:53D6
  3C56  cdee28175f09   CALL 28EE             ; appel inter-pages -> 09:5F17 

L00_3C5C:      ; entrée système 53E2h ; vient de 01:4566, 0D:53E2
  3C5C  cdee28325f09   CALL 28EE             ; appel inter-pages -> 09:5F32 

L00_3C62:      ; entrée système 565Ah ; vient de 01:45B8, 0D:565A
  3C62  cdee2855670b   CALL 28EE             ; appel inter-pages -> 0B:6755 

L00_3C68:      ; entrée système 566Eh ; vient de 01:45BD, 0D:566E
  3C68  cdee2812710b   CALL 28EE             ; appel inter-pages -> 0B:7112 

L00_3C6E:      ; entrée système 4998h ; vient de 09:4235, 0A:68C6, 0D:4998
  3C6E  cdee28264501   CALL 28EE             ; appel inter-pages -> 01:4526 

L00_3C74:      ; entrée système 4FA8h ; 8 références
  3C74  cdee280c4b06   CALL 28EE             ; appel inter-pages -> 06:4B0C 

L00_3C7A:      ; entrée système 49A8h ; 27 références
  3C7A  cdee28554601   CALL 28EE             ; appel inter-pages -> 01:4655 

L00_3C80:      ; entrée système 4A86h ; 46 références
  3C80  cdee28a37601   CALL 28EE             ; appel inter-pages -> 01:76A3 

L00_3C86:      ; entrée système 50A4h ; vient de 01:408B, 0D:50A4
  3C86  cdee28a16806   CALL 28EE             ; appel inter-pages -> 06:68A1 

L00_3C8C:      ; entrée système 4A76h ; 6 références
  3C8C  cdee28df7501   CALL 28EE             ; appel inter-pages -> 01:75DF 

L00_3C92:      ; entrée système 4A67h ; 10 références
  3C92  cdee28687501   CALL 28EE             ; appel inter-pages -> 01:7568 

L00_3C98:      ; entrée système 4A63h ; vient de 09:56D2, 0C:67FB, 0D:4A63
  3C98  cdee28447501   CALL 28EE             ; appel inter-pages -> 01:7544 

_newline:      ; entrée système 4A5Fh ; 20 références
  3C9E  cdee28d57401   CALL 28EE             ; appel inter-pages -> 01:74D5 _newline

L00_3CA4:      ; entrée système 4A5Bh ; 10 références
  3CA4  cdee28cb7401   CALL 28EE             ; appel inter-pages -> 01:74CB 

L00_3CAA:      ; entrée système 49ECh ; 7 références
  3CAA  cdee28164901   CALL 28EE             ; appel inter-pages -> 01:4916 

L00_3CB0:      ; entrée système 4A72h ; vient de 06:4FE6, 06:65D7, 06:69FC, 0D:4A72, 0D:612E
  3CB0  cdee28cb7501   CALL 28EE             ; appel inter-pages -> 01:75CB 

L00_3CB6:      ; entrée système 4A8Ah, 5EBBh ; 27 références
  3CB6  cdee28f47601   CALL 28EE             ; appel inter-pages -> 01:76F4 

L00_3CBC:      ; entrée système 4A95h ; 16 références
  3CBC  cdee28367701   CALL 28EE             ; appel inter-pages -> 01:7736 

L00_3CC2:      ; entrée système 4A91h ; 16 références
  3CC2  cdee28177701   CALL 28EE             ; appel inter-pages -> 01:7717 

_putmap:      ; entrée système 4A27h ; 22 références
  3CC8  cdee28647101   CALL 28EE             ; appel inter-pages -> 01:7164 _putmap

L00_3CCE:      ; entrée système 4D0Bh ; vient de 01:43C1, 0D:4D0B
  3CCE  cdee28047603   CALL 28EE             ; appel inter-pages -> 03:7604 

L00_3CD4:      ; entrée système 4C33h ; vient de 01:43C4, 0D:4C33
  3CD4  cdee28c75303   CALL 28EE             ; appel inter-pages -> 03:53C7 

_CONVOP1:      ; entrée système 5577h ; 24 références
  3CDA  cdee280e5e0a   CALL 28EE             ; appel inter-pages -> 0A:5E0E _CONVOP1

L00_3CE0:      ; entrée système 4D27h ; 11 références
  3CE0  cdee28837703   CALL 28EE             ; appel inter-pages -> 03:7783 

L00_3CE6:      ; entrée système 4D07h ; vient de 01:43EA, 0D:4D07
  3CE6  cdee28fe7503   CALL 28EE             ; appel inter-pages -> 03:75FE 

L00_3CEC:      ; entrée système 4C77h ; 7 références
  3CEC  cdee286e5a03   CALL 28EE             ; appel inter-pages -> 03:5A6E 

L00_3CF2:      ; entrée système 4C37h ; vient de 01:4405, 0D:4C37
  3CF2  cdee28d05303   CALL 28EE             ; appel inter-pages -> 03:53D0 

L00_3CF8:      ; entrée système 4C1Bh ; vient de 01:4461, 0A:6061, 0D:4C1B
  3CF8  cdee284d4303   CALL 28EE             ; appel inter-pages -> 03:434D 

L00_3CFE:      ; entrée système 4980h ; vient de 04:7EDE, 07:4700, 0D:4980
  3CFE  cdee284e4301   CALL 28EE             ; appel inter-pages -> 01:434E 

L00_3D04:      ; entrée système 4984h ; vient de 03:4105, 0D:4984
  3D04  cdee28b04301   CALL 28EE             ; appel inter-pages -> 01:43B0 

L00_3D0A:      ; entrée système 4A33h ; 7 références
  3D0A  cdee28d67201   CALL 28EE             ; appel inter-pages -> 01:72D6 

L00_3D10:      ; vient de 00:2493
  3D10  cd1b29de7d08   CALL 291B             ; saut inter-pages -> 08:7DDE 

L00_3D16:      ; vient de 00:249F
  3D16  cd1b298a7e08   CALL 291B             ; saut inter-pages -> 08:7E8A 

L00_3D1C:      ; vient de 00:24A2
  3D1C  cd1b29627d08   CALL 291B             ; saut inter-pages -> 08:7D62 

L00_3D22:      ; entrée système 5229h ; vient de 00:1D1C, 0D:5229
  3D22  cdee28e74508   CALL 28EE             ; appel inter-pages -> 08:45E7 

L00_3D28:      ; entrée système 51F9h ; vient de 00:1D2D, 0D:51F9
  3D28  cdee28314408   CALL 28EE             ; appel inter-pages -> 08:4431 

L00_3D2E:      ; entrée système 522Dh ; vient de 00:1D30, 00:209B, 0D:522D
  3D2E  cdee285d4608   CALL 28EE             ; appel inter-pages -> 08:465D 

L00_3D34:      ; entrée système 51FDh ; vient de 00:1D34, 00:2084, 0D:51FD
  3D34  cdee28474408   CALL 28EE             ; appel inter-pages -> 08:4447 

_SET_ABS_DEST_ADDR:      ; entrée système 5285h ; 76 références
  3D3A  cdee28204708   CALL 28EE             ; appel inter-pages -> 08:4720 _SET_ABS_DEST_ADDR

_mm_lddr:      ; entrée système 52F1h ; 7 références
  3D40  cdee28a15408   CALL 28EE             ; appel inter-pages -> 08:54A1 _mm_lddr

L00_3D46:      ; entrée système 520Dh ; 6 références
  3D46  cdee28924508   CALL 28EE             ; appel inter-pages -> 08:4592 

L00_3D4C:      ; entrée système 5211h ; 9 références
  3D4C  cdee28994508   CALL 28EE             ; appel inter-pages -> 08:4599 

L00_3D52:      ; entrée système 5221h ; 21 références
  3D52  cdee28c44508   CALL 28EE             ; appel inter-pages -> 08:45C4 

L00_3D58:      ; entrée système 5215h ; 9 références
  3D58  cdee28a04508   CALL 28EE             ; appel inter-pages -> 08:45A0 

L00_3D5E:      ; entrée système 5219h ; 44 références
  3D5E  cdee28a74508   CALL 28EE             ; appel inter-pages -> 08:45A7 

_mm_ldir:      ; entrée système 52EDh, 5839h ; 25 références
  3D64  cdee280e5308   CALL 28EE             ; appel inter-pages -> 08:530E _mm_ldir

L00_3D6A:      ; entrée système 5225h ; vient de 00:2073, 0D:5225
  3D6A  cdee28da4508   CALL 28EE             ; appel inter-pages -> 08:45DA 

L00_3D70:      ; entrée système 51F5h ; vient de 00:2098, 0D:51F5
  3D70  cdee28234408   CALL 28EE             ; appel inter-pages -> 08:4423 

L00_3D76:      ; entrée système 5518h ; vient de 00:0FDC, 0D:5518
  3D76  cdee28624d0a   CALL 28EE             ; appel inter-pages -> 0A:4D62 

L00_3D7C:      ; entrée système 50DDh ; vient de 00:16E0, 01:4C45, 08:6402, 0D:50DD
  3D7C  cdee28307b06   CALL 28EE             ; appel inter-pages -> 06:7B30 

L00_3D82:      ; entrée système 50E1h ; vient de 00:16E4, 01:4C49, 08:63E8, 08:6475, 0D:50E1
  3D82  cdee28357b06   CALL 28EE             ; appel inter-pages -> 06:7B35 

L00_3D88:      ; entrée système 50D9h ; vient de 00:16E8, 01:4C4D, 08:641C, 0D:50D9
  3D88  cdee282b7b06   CALL 28EE             ; appel inter-pages -> 06:7B2B 

L00_3D8E:      ; entrée système 5494h ; 37 références
  3D8E  cdee2817420a   CALL 28EE             ; appel inter-pages -> 0A:4217 

L00_3D94:      ; entrée système 521Dh ; 86 références
  3D94  cdee28ae4508   CALL 28EE             ; appel inter-pages -> 08:45AE 

L00_3D9A:      ; entrée système 4E85h ; 12 références
  3D9A  cdee28f97004   CALL 28EE             ; appel inter-pages -> 04:70F9 

L00_3DA0:      ; entrée système 4C6Bh ; 9 références
  3DA0  cdee28f15903   CALL 28EE             ; appel inter-pages -> 03:59F1 

L00_3DA6:      ; entrée système 50F1h ; 8 références
  3DA6  cdee28407c06   CALL 28EE             ; appel inter-pages -> 06:7C40 

L00_3DAC:      ; vient de 00:1A62
  3DAC  cdee28cd6903   CALL 28EE             ; appel inter-pages -> 03:69CD 

L00_3DB2:      ; entrée système 4C53h ; vient de 00:1A65, 0D:4C53
  3DB2  cdee28175803   CALL 28EE             ; appel inter-pages -> 03:5817 

L00_3DB8:      ; entrée système 4C73h ; vient de 00:1A72, 0D:4C73
  3DB8  cdee28675a03   CALL 28EE             ; appel inter-pages -> 03:5A67 

L00_3DBE:      ; entrée système 4CBFh ; 35 références
  3DBE  cdee28cf6203   CALL 28EE             ; appel inter-pages -> 03:62CF 

L00_3DC4:      ; entrée système 4C67h ; 7 références
  3DC4  cdee28b85903   CALL 28EE             ; appel inter-pages -> 03:59B8 

_clrLCD:      ; entrée système 4A7Eh ; vient de 00:1ADB, 00:2440, 04:71F2, 09:64C2, 0D:4A7E
  3DCA  cdee28697601   CALL 28EE             ; appel inter-pages -> 01:7669 _clrLCD

_puts:      ; entrée système 4A37h ; 56 références
  3DD0  cdee28ff7201   CALL 28EE             ; appel inter-pages -> 01:72FF _puts

L00_3DD6:      ; entrée système 4C13h ; vient de 00:1BE1, 0D:4C13
  3DD6  cdee28274303   CALL 28EE             ; appel inter-pages -> 03:4327 

L00_3DDC:      ; entrée système 5653h ; vient de 00:0C23, 03:53C1, 0D:5653
  3DDC  cdee2833660b   CALL 28EE             ; appel inter-pages -> 0B:6633 

L00_3DE2:      ; entrée système 4990h ; vient de 00:0C26, 0D:4990
  3DE2  cdee28e34401   CALL 28EE             ; appel inter-pages -> 01:44E3 

L00_3DE8:      ; vient de 00:0C38
  3DE8  cdee2851590d   CALL 28EE             ; appel inter-pages -> 0D:5951 

_clrScrn:      ; entrée système 4A82h ; 39 références
  3DEE  cdee288d7601   CALL 28EE             ; appel inter-pages -> 01:768D _clrScrn

L00_3DF4:      ; entrée système 555Bh ; vient de 00:0CA1, 00:0D95, 0D:555B
  3DF4  cdee280c5a0a   CALL 28EE             ; appel inter-pages -> 0A:5A0C 

L00_3DFA:      ; vient de 00:0CAB, 00:0CBA
  3DFA  cdee2832590d   CALL 28EE             ; appel inter-pages -> 0D:5932 

L00_3E00:      ; entrée système 539Bh ; vient de 00:0CF0, 0D:539B
  3E00  cdee28c95309   CALL 28EE             ; appel inter-pages -> 09:53C9 

L00_3E06:      ; entrée système 5398h ; vient de 00:0CFA, 0D:5398
  3E06  cd1b29605309   CALL 291B             ; saut inter-pages -> 09:5360 

L00_3E0C:      ; vient de 00:0D44
  3E0C  cdee28b24607   CALL 28EE             ; appel inter-pages -> 07:46B2 

L00_3E12:      ; vient de 00:0DAA
  3E12  cdee283b4707   CALL 28EE             ; appel inter-pages -> 07:473B 

L00_3E18:      ; entrée système 4121h ; vient de 00:0DCC, 03:4CD9, 0D:4121
  3E18  cdee28764707   CALL 28EE             ; appel inter-pages -> 07:4776 

L00_3E1E:      ; entrée système 4C9Fh ; 6 références
  3E1E  cdee28846203   CALL 28EE             ; appel inter-pages -> 03:6284 

L00_3E24:      ; entrée système 499Ch ; vient de 00:0E13, 0D:499C
  3E24  cdee28d54501   CALL 28EE             ; appel inter-pages -> 01:45D5 

L00_3E2A:      ; entrée système 4D3Fh ; vient de 00:0E3D, 0D:4D3F, 0D:5B09
  3E2A  cdee28be7e03   CALL 28EE             ; appel inter-pages -> 03:7EBE 

L00_3E30:      ; entrée système 4DCDh ; vient de 00:0282, 01:4AD5, 03:4E33, 0D:4DCD
  3E30  cdee284f5004   CALL 28EE             ; appel inter-pages -> 04:504F 

_runindicoff:      ; entrée système 4AB1h ; vient de 00:0293, 00:244F, 04:7F09, 09:537B, 0D:4AB1
  3E36  cdee28ba7801   CALL 28EE             ; appel inter-pages -> 01:78BA _runindicoff

L00_3E3C:      ; entrée système 4994h ; 6 références
  3E3C  cdee28164501   CALL 28EE             ; appel inter-pages -> 01:4516 

L00_3E42:      ; entrée système 5375h ; vient de 00:02AE, 03:545C, 0D:5375
  3E42  cdee281e4009   CALL 28EE             ; appel inter-pages -> 09:401E 

L00_3E48:      ; entrée système 5379h ; vient de 00:02B3, 0D:5379
  3E48  cdee28d64109   CALL 28EE             ; appel inter-pages -> 09:41D6 

_getkey:      ; entrée système 55AAh ; 14 références
  3E4E  cdee28b7680a   CALL 28EE             ; appel inter-pages -> 0A:68B7 _getkey

L00_3E54:      ; entrée système 4AD7h ; 6 références
  3E54  cdee28b97901   CALL 28EE             ; appel inter-pages -> 01:79B9 

L00_3E5A:      ; entrée système 498Ch ; 9 références
  3E5A  cdee28cd4401   CALL 28EE             ; appel inter-pages -> 01:44CD 

_runindicon:      ; entrée système 4AADh ; vient de 00:02E0, 0D:4AAD
  3E60  cdee28a27801   CALL 28EE             ; appel inter-pages -> 01:78A2 _runindicon

L00_3E66:      ; entrée système 49F7h ; vient de 00:0304, 00:0492, 09:54DF, 09:551F, 0D:49F7
  3E66  cdee28db4a01   CALL 28EE             ; appel inter-pages -> 01:4ADB 

L00_3E6C:      ; entrée système 49FBh ; vient de 00:030B, 00:0483, 00:062C, 0D:49FB
  3E6C  cdee28f64a01   CALL 28EE             ; appel inter-pages -> 01:4AF6 

L00_3E72:      ; entrée système 49B4h ; vient de 00:0468, 0D:49B4
  3E72  cdee28794601   CALL 28EE             ; appel inter-pages -> 01:4679 

L00_3E78:      ; entrée système 4ADBh ; vient de 00:039D, 0D:4ADB
  3E78  cdee28ec7901   CALL 28EE             ; appel inter-pages -> 01:79EC 

L00_3E7E:      ; entrée système 53DEh ; vient de 00:04F1, 0C:530E, 0D:53DE
  3E7E  cdee282d5f09   CALL 28EE             ; appel inter-pages -> 09:5F2D 

L00_3E84:      ; entrée système 4DF1h ; vient de 00:05EF, 0D:4DF1
  3E84  cdee286d6504   CALL 28EE             ; appel inter-pages -> 04:656D 

L00_3E8A:      ; entrée système 49E0h ; 10 références
  3E8A  cdee28c54701   CALL 28EE             ; appel inter-pages -> 01:47C5 

L00_3E90:      ; entrée système 49E8h ; 11 références
  3E90  cdee28724801   CALL 28EE             ; appel inter-pages -> 01:4872 

L00_3E96:      ; entrée système 49DCh ; 35 références
  3E96  cdee28a74701   CALL 28EE             ; appel inter-pages -> 01:47A7 

L00_3E9C:      ; vient de 00:06AC
  3E9C  cd1b29e0580d   CALL 291B             ; saut inter-pages -> 0D:58E0 

L00_3EA2:      ; entrée système 49D0h ; vient de 00:0735, 04:6320, 0D:49D0
  3EA2  cdee28794701   CALL 28EE             ; appel inter-pages -> 01:4779 

L00_3EA8:      ; entrée système 49D4h ; vient de 00:075C, 04:6324, 0D:49D4
  3EA8  cdee288a4701   CALL 28EE             ; appel inter-pages -> 01:478A 

L00_3EAE:      ; entrée système 5550h ; vient de 00:07AA, 09:6410, 0D:5550
  3EAE  cdee2802560a   CALL 28EE             ; appel inter-pages -> 0A:5602 

L00_3EB4:      ; entrée système 56BFh ; vient de 00:07B6, 0D:56BF
  3EB4  cdee286c5c0c   CALL 28EE             ; appel inter-pages -> 0C:5C6C 

L00_3EBA:      ; entrée système 545Ch ; vient de 00:07D5, 06:5833, 0C:6088, 0D:545C
  3EBA  cdee28b66409   CALL 28EE             ; appel inter-pages -> 09:64B6 

L00_3EC0:      ; entrée système 5458h ; vient de 00:07D9, 01:68DD, 04:4BD7, 04:4C1D, 0D:5458
  3EC0  cdee28976409   CALL 28EE             ; appel inter-pages -> 09:6497 

L00_3EC6:      ; entrée système 5554h ; vient de 0D:5554
  3EC6  cd1b2902560a   CALL 291B             ; saut inter-pages -> 0A:5602 

L00_3ECC:      ; entrée système 5056h ; vient de 0D:5056
  3ECC  cd1b29d65206   CALL 291B             ; saut inter-pages -> 06:52D6 

L00_3ED2:      ; entrée système 508Eh ; vient de 0D:508E
  3ED2  cd1b297a5f06   CALL 291B             ; saut inter-pages -> 06:5F7A 

L00_3ED8:      ; entrée système 56B8h ; vient de 0D:56B8
  3ED8  cd1b2970570c   CALL 291B             ; saut inter-pages -> 0C:5770 

L00_3EDE:      ; entrée système 539Fh ; vient de 01:4028, 0D:539F
  3EDE  cd1b29675409   CALL 291B             ; saut inter-pages -> 09:5467 

L00_3EE4:      ; entrée système 4F9Eh ; vient de 0D:4F9E
  3EE4  cd1b29394306   CALL 291B             ; saut inter-pages -> 06:4339 

L00_3EEA:      ; entrée système 56C3h ; vient de 0D:56C3
  3EEA  cd1b290e5f0c   CALL 291B             ; saut inter-pages -> 0C:5F0E 

L00_3EF0:      ; entrée système 56A5h ; vient de 0B:7594, 0B:7839, 0D:56A5
  3EF0  cd1b296d500c   CALL 291B             ; saut inter-pages -> 0C:506D 

L00_3EF6:      ; entrée système 5060h ; vient de 0D:5060
  3EF6  cd1b29305806   CALL 291B             ; saut inter-pages -> 06:5830 

L00_3EFC:      ; entrée système 4DBAh ; vient de 0D:4DBA
  3EFC  cd1b29124c04   CALL 291B             ; saut inter-pages -> 04:4C12 

L00_3F02:      ; entrée système 4DB7h ; vient de 0D:4DB7
  3F02  cd1b29d74b04   CALL 291B             ; saut inter-pages -> 04:4BD7 

L00_3F08:      ; entrée système 56C6h ; vient de 0B:66CC, 0D:56C6
  3F08  cd1b2985600c   CALL 291B             ; saut inter-pages -> 0C:6085 

L00_3F0E:      ; entrée système 508Bh ; vient de 0D:508B
  3F0E  cd1b297f5e06   CALL 291B             ; saut inter-pages -> 06:5E7F 

L00_3F14:      ; entrée système 4A11h ; vient de 0D:4A11
  3F14  cd1b29dd6801   CALL 291B             ; saut inter-pages -> 01:68DD 

L00_3F1A:      ; entrée système 5100h ; vient de 0D:5100
  3F1A  cd1b29067d06   CALL 291B             ; saut inter-pages -> 06:7D06 

L00_3F20:      ; entrée système 55E6h ; vient de 0D:55E6
  3F20  cd1b2931400b   CALL 291B             ; saut inter-pages -> 0B:4031 

L00_3F26:      ; entrée système 566Bh ; vient de 01:697F, 0D:566B
  3F26  cd1b29c8690b   CALL 291B             ; saut inter-pages -> 0B:69C8 

L00_3F2C:      ; entrée système 497Dh ; vient de 09:55C9, 0D:497D
  3F2C  cd1b29004001   CALL 291B             ; saut inter-pages -> 01:4000 

L00_3F32:      ; entrée système 4A0Eh ; vient de 0D:4A0E
  3F32  cd1b29276801   CALL 291B             ; saut inter-pages -> 01:6827 

L00_3F38:      ; entrée système 5455h ; vient de 0D:5455
  3F38  cd1b291a6309   CALL 291B             ; saut inter-pages -> 09:631A 

L00_3F3E:      ; entrée système 4FA5h ; vient de 0D:4FA5
  3F3E  cd1b29d54706   CALL 291B             ; saut inter-pages -> 06:47D5 

L00_3F44:      ; entrée système 50A1h ; vient de 0D:50A1
  3F44  cd1b29ff6706   CALL 291B             ; saut inter-pages -> 06:67FF 

L00_3F4A:      ; entrée système 5638h ; vient de 0D:5638
  3F4A  cd1b2988540b   CALL 291B             ; saut inter-pages -> 0B:5488 

L00_3F50:      ; entrée système 565Eh ; vient de 0D:565E
  3F50  cd1b29fb670b   CALL 291B             ; saut inter-pages -> 0B:67FB 

L00_3F56:      ; entrée système 50A8h ; vient de 0D:50A8
  3F56  cd1b29c26a06   CALL 291B             ; saut inter-pages -> 06:6AC2 

L00_3F5C:      ; entrée système 50ABh ; vient de 0D:50AB
  3F5C  cd1b29666b06   CALL 291B             ; saut inter-pages -> 06:6B66 

L00_3F62:      ; entrée système 50BEh ; vient de 0D:50BE
  3F62  cd1b29677206   CALL 291B             ; saut inter-pages -> 06:7267 

L00_3F68:      ; entrée système 50FDh ; vient de 0D:50FD
  3F68  cd1b29da7c06   CALL 291B             ; saut inter-pages -> 06:7CDA 

L00_3F6E:      ; vient de 00:0B1C, 00:0B28
  3F6E  cd1b29d94406   CALL 291B             ; saut inter-pages -> 06:44D9 

  3F74  cd1b29004006   CALL 291B             ; saut inter-pages -> 06:4000 

L00_3F7A:      ; entrée système 4EADh ; vient de 0D:4EAD
  3F7A  cd1b29497e04   CALL 291B             ; saut inter-pages -> 04:7E49 

L00_3F80:      ; entrée système 4EB0h ; vient de 0D:4EB0
  3F80  cd1b294e7e04   CALL 291B             ; saut inter-pages -> 04:7E4E 

L00_3F86:      ; entrée système 4EB3h ; vient de 0D:4EB3
  3F86  cd1b29537e04   CALL 291B             ; saut inter-pages -> 04:7E53 

L00_3F8C:      ; entrée système 5389h ; vient de 0D:5389
  3F8C  cd1b29164b09   CALL 291B             ; saut inter-pages -> 09:4B16 

  3F92  cd1b29d37c03   CALL 291B             ; saut inter-pages -> 03:7CD3 

L00_3F98:      ; entrée système 55A7h ; vient de 0D:55A7
  3F98  cd1b2977670a   CALL 291B             ; saut inter-pages -> 0A:6777 

  3F9E  cd1b29bc5a0d   CALL 291B             ; saut inter-pages -> 0D:5ABC 

L00_3FA4:      ; entrée système 49F4h ; vient de 0D:49F4
  3FA4  cd1b29aa4a01   CALL 291B             ; saut inter-pages -> 01:4AAA 

L00_3FAA:      ; entrée système 49FFh ; vient de 0D:49FF
  3FAA  cd1b290e4d01   CALL 291B             ; saut inter-pages -> 01:4D0E 

L00_3FB0:      ; entrée système 4988h ; vient de 00:00BA, 0D:4988
  3FB0  cdee28994401   CALL 28EE             ; appel inter-pages -> 01:4499 

_putc:      ; entrée système 4A2Bh ; 128 références
  3FB6  cdee28367201   CALL 28EE             ; appel inter-pages -> 01:7236 _putc

_FPMULT:      ; entrée système 548Ch ; 6 références
  3FBC  cdee2816410a   CALL 28EE             ; appel inter-pages -> 0A:4116 _FPMULT

_FPADD:      ; entrée système 5478h ; vient de 00:0150, 02:6C98, 02:718C, 05:572F, 0D:5478
  3FC2  cdee2833400a   CALL 28EE             ; appel inter-pages -> 0A:4033 _FPADD

  3FC8  ds 56, FFh            ; remplissage

