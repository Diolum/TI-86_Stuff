; TI-86, ROM prototype 1.6 avec chargeur flash : page 04 (fichier 10000 a 13FFF)
; adresses CPU : 4000h à 7FFFh quand le port 5 vaut 04h
; code atteint par le parcours, code non atteint (marqué), et données typées : chaque octet de la page est classé

L04_4000:      ; vient de 00:3026, 04:407A, 04:7CF2
  4000  cd2022         CALL 2220             
  4003  19             ADD HL,DE             
  4004  e5             PUSH HL               
  4005  cd0e40         CALL 400E             
  4008  e1             POP HL                
  4009  c0             RET NZ                
  400A  11f6ff         LD DE,FFF6            
  400D  19             ADD HL,DE             
L04_400E:      ; vient de 00:302C, 04:4005, 04:44DF, 04:6442, 04:6492
  400E  cb6e           BIT 5,(HL)            
  4010  c0             RET NZ                
  4011  e5             PUSH HL               
  4012  e7             RST 20                
  4013  cd0038         CALL 3800             ; _RNDGUARD
  4016  ed5b8ac0       LD DE,(C08A)          ; _OP1EXPM
  401A  211800         LD HL,0018            
  401D  19             ADD HL,DE             
  401E  3806           JR C,4026             
  4020  d1             POP DE                
  4021  cd9a11         CALL 119A             ; _MOVFROP1
  4024  af             XOR A                 
  4025  c9             RET                   

L04_4026:      ; vient de 04:401E
  4026  e1             POP HL                
  4027  cbee           SET 5,(HL)            
  4029  24             INC H                 
  402A  c9             RET                   

L04_402B:      ; vient de 00:3032, 04:407F, 04:7CF7
  402B  cd2d24         CALL 242D             
  402E  eb             EX DE,HL              
  402F  19             ADD HL,DE             
  4030  eb             EX DE,HL              
L04_4031:      ; vient de 00:3038
  4031  d5             PUSH DE               
  4032  e5             PUSH HL               
  4033  eb             EX DE,HL              
  4034  af             XOR A                 
  4035  ed5b5dc5       LD DE,(C55D)          
  4039  cd4a40         CALL 404A             
  403C  cb27           SLA A                 
  403E  cb27           SLA A                 
  4040  ed5b63c5       LD DE,(C563)          
  4044  e1             POP HL                
  4045  cd4a40         CALL 404A             
  4048  d1             POP DE                
  4049  c9             RET                   

L04_404A:      ; fonction 00h de la page 04h : compare le nombre en HL aux bornes rangées en DE et DE+10 : bit 1 de A s'il est sous la première, bit 0 s'il dépasse la seconde ; 7 références
  404A  e5             PUSH HL               
  404B  f5             PUSH AF               
  404C  d5             PUSH DE               
  404D  e7             RST 20                
  404E  e1             POP HL                
  404F  13             INC DE                
  4050  cd2611         CALL 1126             ; _MOV10B
  4053  e5             PUSH HL               
  4054  cd1910         CALL 1019             
  4057  3006           JR NC,405F            
  4059  e1             POP HL                
  405A  f1             POP AF                
  405B  f602           OR 02                 
  405D  180e           JR 406D               

L04_405F:      ; vient de 04:4057
  405F  cf             RST 08                
  4060  e1             POP HL                
  4061  e7             RST 20                
  4062  cd1910         CALL 1019             
  4065  3005           JR NC,406C            
  4067  f1             POP AF                
  4068  f601           OR 01                 
  406A  1801           JR 406D               

L04_406C:      ; vient de 04:4065
  406C  f1             POP AF                
L04_406D:      ; vient de 04:405D, 04:406A
  406D  e1             POP HL                
  406E  c9             RET                   

L04_406F:      ; vient de 00:303E, 04:7C8D, 04:7CE1
  406F  3e01           LD A,01               
L04_4071:      ; vient de 04:455B
  4071  f5             PUSH AF               
  4072  cd9c22         CALL 229C             
  4075  f1             POP AF                
L04_4076:      ; vient de 00:3044, 04:4200
  4076  f5             PUSH AF               
  4077  11f6ff         LD DE,FFF6            
  407A  cd0040         CALL 4000             
  407D  2015           JR NZ,4094            
  407F  cd2b40         CALL 402B             
  4082  e60f           AND 0F                
  4084  200e           JR NZ,4094            
  4086  cd9840         CALL 4098             
  4089  d1             POP DE                
  408A  ed43cbce       LD (CECB),BC          
  408E  cd2c6f         CALL 6F2C             ; _IPoint
  4091  c3f021         JP 21F0               

L04_4094:      ; vient de 04:407D, 04:4084
  4094  e1             POP HL                
  4095  c3f021         JP 21F0               

L04_4098:      ; vient de 00:304A, 04:4086, 04:7CFE
  4098  e5             PUSH HL               
  4099  cd1041         CALL 4110             
  409C  d1             POP DE                
  409D  f5             PUSH AF               
  409E  cd0341         CALL 4103             
  40A1  c1             POP BC                
  40A2  4f             LD C,A                
  40A3  c9             RET                   

L04_40A4:      ; fonction 01h de la page 04h ; coordonnées du point (B, C) de l'écran : x = C572h + Δx × (B + C57Ch) dans OP1, y = yMin + Δy × (C - 1) dans OP4 ; vient de 04:4728, 04:4733, 04:5753
  40A4  21aac0         LD HL,C0AA            ; adresse de _OP4
L04_40A7:      ; fonction 02h de la page 04h ; coordonnées du point (B, C) : x dans OP1, y à l'adresse HL ; vient de 04:501F
  40A7  1189c0         LD DE,C089            ; adresse de _OP1
L04_40AA:      ; fonction 03h de la page 04h ; coordonnées du point (B, C) : x à l'adresse DE, y à l'adresse HL ; vient de 04:574C
  40AA  d5             PUSH DE               
  40AB  c5             PUSH BC               
  40AC  79             LD A,C                
  40AD  cdc640         CALL 40C6             
  40B0  f1             POP AF                
  40B1  e1             POP HL                
L04_40B2:      ; 7 références
  40B2  fdcb1a7e       BIT 7,(IY+26)         
  40B6  2802           JR Z,40BA             
  40B8  ed44           NEG                   
L04_40BA:      ; vient de 04:40B6
  40BA  0172c5         LD BC,C572            
  40BD  113dc6         LD DE,C63D            
  40C0  e5             PUSH HL               
  40C1  6f             LD L,A                
  40C2  3eff           LD A,FF               
  40C4  180a           JR 40D0               

L04_40C6:      ; fonction 04h de la page 04h ; ordonnée de la ligne A, yMin + Δy × (A - 1), rangée à l'adresse HL ; vient de 04:40AD, 04:4602
  40C6  ed4b63c5       LD BC,(C563)          
  40CA  1147c6         LD DE,C647            
  40CD  3d             DEC A                 
  40CE  e5             PUSH HL               
  40CF  6f             LD L,A                
L04_40D0:      ; vient de 04:40C4
  40D0  2600           LD H,00               
L04_40D2:      ; vient de 04:4101
  40D2  c5             PUSH BC               
  40D3  f5             PUSH AF               
  40D4  d5             PUSH DE               
  40D5  cdd417         CALL 17D4             
  40D8  fdcb1a7e       BIT 7,(IY+26)         
  40DC  c4d439         CALL NZ,39D4          
  40DF  e1             POP HL                
  40E0  f1             POP AF                
  40E1  3c             INC A                 
  40E2  2008           JR NZ,40EC            
  40E4  e5             PUSH HL               
  40E5  217cc5         LD HL,C57C            
  40E8  e7             RST 20                
  40E9  f7             RST 30                
  40EA  cf             RST 08                
  40EB  e1             POP HL                
L04_40EC:      ; vient de 04:40E2
  40EC  e7             RST 20                
  40ED  ef             RST 28                
  40EE  cd0038         CALL 3800             ; _RNDGUARD
  40F1  e1             POP HL                
  40F2  cd1a30         CALL 301A             
  40F5  cd1216         CALL 1612             
  40F8  d1             POP DE                
  40F9  c39a11         JP 119A               ; _MOVFROP1

L04_40FC:      ; fonction 05h de la page 04h : OP1 = (BC) + (DE) × k, k = compteur C56Fh, rangé aussi à l'adresse HL ; vient de 04:4EA4, 04:7D40
  40FC  e5             PUSH HL               
  40FD  2a6fc5         LD HL,(C56F)          
  4100  af             XOR A                 
  4101  18cf           JR 40D2               

L04_4103:      ; ligne du point de l'ordonnée y : (y - yMin) × (1/Δy) + 1, entier dans A ; vient de 00:3056, 04:409E, 04:451F, 04:6468
  4103  ed4b63c5       LD BC,(C563)          
  4107  215bc6         LD HL,C65B            
  410A  b7             OR A                  
  410B  cd1741         CALL 4117             
  410E  3c             INC A                 
  410F  c9             RET                   

L04_4110:      ; colonne du point de l'abscisse x : (x - C572h) × (1/Δx) - C57Ch, entier dans A ; vient de 00:305C, 04:4099, 04:4EC4, 04:6417, 04:64B7
  4110  0172c5         LD BC,C572            
  4113  2151c6         LD HL,C651            
  4116  37             SCF                   
L04_4117:      ; utilisée seulement par `_PDspGrph` ; vient de 04:410B
  4117  f5             PUSH AF               
  4118  e5             PUSH HL               
  4119  c5             PUSH BC               
  411A  eb             EX DE,HL              
  411B  e7             RST 20                
  411C  e1             POP HL                
  411D  cd9411         CALL 1194             ; _MOV10TOOP2
  4120  cd8c39         CALL 398C             ; _FPSUB
  4123  e1             POP HL                
  4124  cd9411         CALL 1194             ; _MOV10TOOP2
  4127  ef             RST 28                
  4128  f1             POP AF                
  4129  3009           JR NC,4134            
L04_412B:      ; vient de 04:4157
  412B  217cc5         LD HL,C57C            
  412E  cd9411         CALL 1194             ; _MOV10TOOP2
  4131  cd8c39         CALL 398C             ; _FPSUB
L04_4134:      ; vient de 04:4129
  4134  cd5941         CALL 4159             
  4137  cdda3c         CALL 3CDA             ; _CONVOP1
  413A  c9             RET                   

L04_413B:      ; fonction 06h de la page 04h : colonne de l'abscisse OP1, arrondie à un multiple de xRes, moins C57Ch ; vient de 04:4EB5
  413B  2172c5         LD HL,C572            
  413E  cd2030         CALL 3020             
  4141  2151c6         LD HL,C651            
  4144  cd9411         CALL 1194             ; _MOV10TOOP2
  4147  ef             RST 28                
  4148  21b8c6         LD HL,C6B8            
  414B  cd9411         CALL 1194             ; _MOV10TOOP2
  414E  cda439         CALL 39A4             ; _FPDIV
  4151  1600           LD D,00               
  4153  cd0a37         CALL 370A             
  4156  ef             RST 28                
  4157  18d2           JR 412B               

L04_4159:      ; utilisée seulement par `_PDspGrph` ; vient de 04:4134
  4159  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  415C  11fffb         LD DE,FBFF            
  415F  b7             OR A                  
  4160  ed52           SBC HL,DE             
  4162  382a           JR C,418E             
  4164  2821           JR Z,4187             
  4166  7d             LD A,L                
  4167  0602           LD B,02               
  4169  218dc0         LD HL,C08D            ; adresse de _OP1+4
  416C  fe02           CP 02                 
  416E  3e50           LD A,50               
  4170  2806           JR Z,4178             
  4172  3e05           LD A,05               
  4174  3002           JR NC,4178            
  4176  05             DEC B                 
  4177  2b             DEC HL                
L04_4178:      ; vient de 04:4170, 04:4174, 04:67E2
  4178  cd1313         CALL 1313             
  417B  d0             RET NC                
L04_417C:      ; vient de 04:418C
  417C  218cc0         LD HL,C08C            ; adresse de _OP1M
  417F  3610           LD (HL),10            
  4181  23             INC HL                
  4182  3600           LD (HL),00            
  4184  c30716         JP 1607               

L04_4187:      ; vient de 04:4164
  4187  3a8cc0         LD A,(C08C)           ; _OP1M
  418A  fe50           CP 50                 
  418C  30ee           JR NC,417C            
L04_418E:      ; vient de 04:4162
  418E  c32112         JP 1221               ; _OP1SET0

_PDspGrph:      ; 8 références
  4191  fdcb028e       RES 1,(IY+2)          ; plotloc (plotflags/grfmodeflags)
  4195  fdcb0346       BIT 0,(IY+3)          ; graphdraw (graphflags)
  4199  c41671         CALL NZ,7116          
  419C  fdcb0c76       BIT 6,(IY+12)         ; curflags
  41A0  2809           JR Z,41AB             
  41A2  fdcb0256       BIT 2,(IY+2)          ; plotdisp (plotflags/grfmodeflags)
  41A6  2006           JR NZ,41AE            
  41A8  cd963e         CALL 3E96             
L04_41AB:      ; vient de 04:41A0
  41AB  cd726b         CALL 6B72             ; _GRBUFCPY
L04_41AE:      ; vient de 04:41A6
  41AE  cd0164         CALL 6401             
  41B1  c9             RET                   

L04_41B2:      ; vient de 04:41BD, 04:41D4
  41B2  212800         LD HL,0028            
  41B5  cd2d22         CALL 222D             
  41B8  b7             OR A                  
  41B9  ed52           SBC HL,DE             
  41BB  eb             EX DE,HL              
  41BC  c9             RET                   

L04_41BD:      ; vient de 00:345E
  41BD  cdb241         CALL 41B2             
  41C0  2a5dc5         LD HL,(C55D)          
  41C3  cd2611         CALL 1126             ; _MOV10B
  41C6  cd9a11         CALL 119A             ; _MOVFROP1
  41C9  2a5fc5         LD HL,(C55F)          
  41CC  cd2611         CALL 1126             ; _MOV10B
  41CF  cd9a11         CALL 119A             ; _MOVFROP1
  41D2  1815           JR 41E9               

L04_41D4:      ; vient de 00:3458, 04:430F
  41D4  cdb241         CALL 41B2             
  41D7  cd9a11         CALL 119A             ; _MOVFROP1
  41DA  2a65c5         LD HL,(C565)          
  41DD  cd2611         CALL 1126             ; _MOV10B
  41E0  cd9a11         CALL 119A             ; _MOVFROP1
  41E3  2a63c5         LD HL,(C563)          
  41E6  cd2611         CALL 1126             ; _MOV10B
L04_41E9:      ; vient de 00:344C, 04:41D2
  41E9  cd9141         CALL 4191             ; _PDspGrph
  41EC  cdee00         CALL 00EE             
  41EF  2004           JR NZ,41F5            
  41F1  cdd22f         CALL 2FD2             
  41F4  c9             RET                   

L04_41F5:      ; vient de 04:41EF
  41F5  112800         LD DE,0028            
  41F8  c30222         JP 2202               

L04_41FB:      ; vient de 00:3446
  41FB  f5             PUSH AF               
  41FC  cd9141         CALL 4191             ; _PDspGrph
  41FF  f1             POP AF                
  4200  c37640         JP 4076               

L04_4203:      ; PxTest : teste le point (ligne, colonne) par _IPoint, 0 ou 1 ; vient de 00:3698
  4203  3e03           LD A,03               
  4205  f5             PUSH AF               
  4206  1804           JR 420C               

L04_4208:      ; vient de 00:33FE
  4208  f5             PUSH AF               
  4209  cd9141         CALL 4191             ; _PDspGrph
L04_420C:      ; vient de 04:4206
  420C  3e7f           LD A,7F               
  420E  cd2542         CALL 4225             
  4211  47             LD B,A                
  4212  c5             PUSH BC               
  4213  3e3f           LD A,3F               
  4215  cd2542         CALL 4225             
  4218  c1             POP BC                
  4219  4f             LD C,A                
  421A  3e3f           LD A,3F               
  421C  91             SUB C                 
  421D  281f           JR Z,423E             
  421F  4f             LD C,A                
  4220  d1             POP DE                
  4221  cd2c6f         CALL 6F2C             ; _IPoint
  4224  c9             RET                   

L04_4225:      ; vient de 04:420E, 04:4215
  4225  f5             PUSH AF               
  4226  cddb21         CALL 21DB             
  4229  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  422C  fe83           CP 83                 
  422E  300e           JR NC,423E            
  4230  cd3e17         CALL 173E             
  4233  cdda3c         CALL 3CDA             ; _CONVOP1
  4236  7a             LD A,D                
  4237  b7             OR A                  
  4238  2004           JR NZ,423E            
  423A  7b             LD A,E                
  423B  d1             POP DE                
  423C  ba             CP D                  
  423D  d8             RET C                 
L04_423E:      ; vient de 04:421D, 04:422E, 04:4238
  423E  c39c0e         JP 0E9C               

L04_4241:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:53CD
  4241  cdbb70         CALL 70BB             
  4244  cdf300         CALL 00F3             
  4247  cada42         JP Z,42DA             
  424A  cd4f22         CALL 224F             
  424D  cde033         CALL 33E0             ; _RCLY
L04_4250:      ; vient de 00:3404
  4250  cf             RST 08                
  4251  cd5423         CALL 2354             
  4254  cd9623         CALL 2396             
  4257  cdae35         CALL 35AE             
  425A  cdd10f         CALL 0FD1             
  425D  c29c0e         JP NZ,0E9C            
L04_4260:      ; vient de 04:4303
  4260  cf             RST 08                
  4261  cdda33         CALL 33DA             ; _RCLX
  4264  ef             RST 28                
  4265  cd4a23         CALL 234A             
  4268  cd9623         CALL 2396             
  426B  cda210         CALL 10A2             ; _OP3TOOP2
  426E  cd5c17         CALL 175C             
L04_4271:      ; vient de 04:4351
  4271  df             RST 18                
  4272  3e16           LD A,16               
  4274  cdde2f         CALL 2FDE             
  4277  c5             PUSH BC               
  4278  cd7823         CALL 2378             
  427B  3e16           LD A,16               
  427D  cdde2f         CALL 2FDE             
  4280  e1             POP HL                
  4281  09             ADD HL,BC             
  4282  010900         LD BC,0009            
  4285  09             ADD HL,BC             
  4286  cdb666         CALL 66B6             
  4289  cdfc35         CALL 35FC             
  428C  f5             PUSH AF               
  428D  e5             PUSH HL               
  428E  cd4022         CALL 2240             
  4291  cd8723         CALL 2387             
  4294  3e16           LD A,16               
  4296  cdde2f         CALL 2FDE             
  4299  e1             POP HL                
  429A  f1             POP AF                
  429B  cde42f         CALL 2FE4             
  429E  cdea2f         CALL 2FEA             
  42A1  f5             PUSH AF               
  42A2  e5             PUSH HL               
  42A3  cd8018         CALL 1880             ; _load_ram_ahl
  42A6  3660           LD (HL),60            
  42A8  e1             POP HL                
  42A9  f1             POP AF                
  42AA  cdce18         CALL 18CE             ; _inc_ptr_ahl
  42AD  f5             PUSH AF               
  42AE  e5             PUSH HL               
  42AF  cd7823         CALL 2378             
  42B2  3e16           LD A,16               
  42B4  cdde2f         CALL 2FDE             
  42B7  e1             POP HL                
  42B8  f1             POP AF                
  42B9  cde42f         CALL 2FE4             
  42BC  cdd621         CALL 21D6             
  42BF  cdf321         CALL 21F3             
  42C2  cddb21         CALL 21DB             
  42C5  cd964c         CALL 4C96             
  42C8  cd9c22         CALL 229C             
  42CB  cd5443         CALL 4354             
  42CE  cddb21         CALL 21DB             
  42D1  cdd716         CALL 16D7             
  42D4  cddb21         CALL 21DB             
  42D7  c3d747         JP 47D7               

L04_42DA:      ; vient de 04:4247
  42DA  cdfd00         CALL 00FD             
  42DD  283b           JR Z,431A             
  42DF  cdba35         CALL 35BA             
  42E2  df             RST 18                
  42E3  cdbb70         CALL 70BB             
  42E6  3e79           LD A,79               
  42E8  328bc0         LD (C08B),A           ; _OP1EXPL
  42EB  cdba35         CALL 35BA             
  42EE  cdd621         CALL 21D6             
  42F1  cd6514         CALL 1465             
  42F4  2810           JR Z,4306             
  42F6  cda439         CALL 39A4             ; _FPDIV
  42F9  cd0e11         CALL 110E             ; _OP1TOOP6
  42FC  cde033         CALL 33E0             ; _RCLY
  42FF  df             RST 18                
  4300  cdda10         CALL 10DA             ; _OP6TOOP1
  4303  c36042         JP 4260               

L04_4306:      ; vient de 04:42F4, 04:4320
  4306  cd6014         CALL 1460             
  4309  ca9c0e         JP Z,0E9C             
  430C  cdda33         CALL 33DA             ; _RCLX
  430F  cdd441         CALL 41D4             
  4312  3eff           LD A,FF               
  4314  3289c0         LD (C089),A           ; _OP1
  4317  c3d747         JP 47D7               

L04_431A:      ; vient de 04:42DD
  431A  cdc035         CALL 35C0             
  431D  cd6514         CALL 1465             
  4320  28e4           JR Z,4306             
  4322  cda439         CALL 39A4             ; _FPDIV
  4325  df             RST 18                
  4326  cdb416         CALL 16B4             
  4329  cd2639         CALL 3926             
  432C  cd6a37         CALL 376A             ; _SIN
  432F  cd1611         CALL 1116             ; _OP1TOOP5
  4332  cd2411         CALL 1124             
  4335  cdba16         CALL 16BA             
  4338  cd2639         CALL 3926             
  433B  cf             RST 08                
  433C  cde410         CALL 10E4             ; _OP5TOOP1
  433F  ef             RST 28                
  4340  cd1611         CALL 1116             ; _OP1TOOP5
  4343  cdda10         CALL 10DA             ; _OP6TOOP1
  4346  ef             RST 28                
  4347  cd4f23         CALL 234F             
  434A  ef             RST 28                
  434B  cdb210         CALL 10B2             ; _OP5TOOP2
  434E  cd5c17         CALL 175C             
  4351  c37142         JP 4271               

L04_4354:      ; vient de 00:33B6, 04:42CB, 04:47D1
  4354  cd9141         CALL 4191             ; _PDspGrph
  4357  cdde47         CALL 47DE             
  435A  fdcb03de       SET 3,(IY+3)          ; graphflags
  435E  2a93d2         LD HL,(D293)          
  4361  e5             PUSH HL               
  4362  cd117e         CALL 7E11             
  4365  af             XOR A                 
  4366  326fc5         LD (C56F),A           
  4369  2a5dc5         LD HL,(C55D)          
  436C  e7             RST 20                
  436D  cddf43         CALL 43DF             
L04_4370:      ; vient de 04:43A6
  4370  cd8723         CALL 2387             
  4373  cdc431         CALL 31C4             
  4376  fdcb036e       BIT 5,(IY+3)          ; graphflags
  437A  2807           JR Z,4383             
  437C  cda023         CALL 23A0             
  437F  fdcb03ae       RES 5,(IY+3)          ; graphflags
L04_4383:      ; vient de 04:437A
  4383  cd387c         CALL 7C38             
  4386  cd647c         CALL 7C64             
  4389  cda843         CALL 43A8             
  438C  cdbd7b         CALL 7BBD             
  438F  3a6fc5         LD A,(C56F)           
  4392  3c             INC A                 
  4393  fe7f           CP 7F                 
  4395  3016           JR NC,43AD            
  4397  326fc5         LD (C56F),A           
  439A  cdbb43         CALL 43BB             
  439D  3a6fc5         LD A,(C56F)           
  43A0  cdb240         CALL 40B2             
  43A3  cdcf43         CALL 43CF             
  43A6  18c8           JR 4370               

L04_43A8:      ; vient de 04:4389, 04:45EA
  43A8  cdee00         CALL 00EE             
  43AB  c8             RET Z                 
  43AC  e1             POP HL                
L04_43AD:      ; vient de 04:4395, 04:4580, 04:45F6
  43AD  fdcb039e       RES 3,(IY+3)          ; graphflags
  43B1  cdf021         CALL 21F0             
  43B4  e1             POP HL                
  43B5  2293d2         LD (D293),HL          
  43B8  c3964c         JP 4C96               

L04_43BB:      ; fonction 07h de la page 04h ; garde en C8E3h la valeur du paramètre du tracé (adresse en C820h) ; vient de 04:439A, 04:456B, 04:45FC, 04:7398, 04:74E9
  43BB  cd0248         CALL 4802             
L04_43BE:      ; fonction 08h de la page 04h ; copie 10 octets d'une adresse absolue de la RAM à une autre ; vient de 04:624D
  43BE  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  43C1  cdca43         CALL 43CA             
  43C4  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  43C7  cd0e36         CALL 360E             ; _ABS_MOV10B
L04_43CA:      ; utilisée seulement par `_PDspGrph` ; vient de 04:43C1, 04:43D5
  43CA  21e3c8         LD HL,C8E3            
  43CD  af             XOR A                 
  43CE  c9             RET                   

L04_43CF:      ; fonction 09h de la page 04h ; rend au paramètre du tracé la valeur gardée en C8E3h ; vient de 04:43A3, 04:4574, 04:4605, 04:73A1, 04:74F2
  43CF  cd0248         CALL 4802             
L04_43D2:      ; fonction 0Ah de la page 04h ; copie 10 octets d'une adresse absolue de la RAM à une autre ; vient de 04:6257
  43D2  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  43D5  cdca43         CALL 43CA             
  43D8  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  43DB  cd0e36         CALL 360E             ; _ABS_MOV10B
  43DE  c9             RET                   

L04_43DF:      ; vient de 04:436D, 04:45BB
  43DF  cd9c22         CALL 229C             
L04_43E2:      ; vient de 04:444A
  43E2  cd5a32         CALL 325A             
  43E5  cd5e3d         CALL 3D5E             
  43E8  cdce7d         CALL 7DCE             
  43EB  fdcb03ee       SET 5,(IY+3)          ; graphflags
  43EF  c9             RET                   

L04_43F0:      ; vient de 04:440B, 04:4415
  43F0  cddb21         CALL 21DB             
  43F3  cd6a14         CALL 146A             
  43F6  c29c0e         JP NZ,0E9C            
  43F9  cd6516         CALL 1665             
  43FC  c29c0e         JP NZ,0E9C            
  43FF  7d             LD A,L                
  4400  fe01           CP 01                 
L04_4402:      ; vient de 04:4410, 04:441A
  4402  d29c0e         JP NC,0E9C            
  4405  3a8cc0         LD A,(C08C)           ; _OP1M
  4408  c34812         JP 1248               

L04_440B:      ; Shade( : résolution (1 à 8) en CECDh, motif (1 à 4) moins 1 en CEC0h ; vient de 00:340A
  440B  cdf043         CALL 43F0             
  440E  fe09           CP 09                 
  4410  30f0           JR NC,4402            
  4412  32cdce         LD (CECD),A           
  4415  cdf043         CALL 43F0             
  4418  fe05           CP 05                 
  441A  30e6           JR NC,4402            
  441C  3d             DEC A                 
  441D  f5             PUSH AF               
  441E  cd9141         CALL 4191             ; _PDspGrph
  4421  f1             POP AF                
  4422  32c0ce         LD (CEC0),A           
  4425  3e02           LD A,02               
  4427  32c6ce         LD (CEC6),A           
  442A  cdde47         CALL 47DE             
  442D  3acdce         LD A,(CECD)           
  4430  f5             PUSH AF               
  4431  fdcb03de       SET 3,(IY+3)          ; graphflags
  4435  2a93d2         LD HL,(D293)          
  4438  e5             PUSH HL               
  4439  cd117e         CALL 7E11             
  443C  af             XOR A                 
  443D  326fc5         LD (C56F),A           
  4440  2a5dc5         LD HL,(C55D)          
  4443  e7             RST 20                
  4444  cd9c22         CALL 229C             
  4447  cd4f22         CALL 224F             
  444A  cde243         CALL 43E2             
L04_444D:      ; vient de 04:4577
  444D  cd0948         CALL 4809             
  4450  cdc431         CALL 31C4             
  4453  fdcb036e       BIT 5,(IY+3)          ; graphflags
  4457  c4bd23         CALL NZ,23BD          
  445A  119fc0         LD DE,C09F            ; adresse de _OP3
  445D  cd8a23         CALL 238A             
  4460  13             INC DE                
  4461  cd2611         CALL 1126             ; _MOV10B
  4464  cf             RST 08                
  4465  cdbd23         CALL 23BD             
  4468  cd0248         CALL 4802             
  446B  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
  446E  cd787c         CALL 7C78             
  4471  cdf522         CALL 22F5             
  4474  cdc431         CALL 31C4             
  4477  fdcb036e       BIT 5,(IY+3)          ; graphflags
  447B  c4a023         CALL NZ,23A0          
  447E  fdcb03ae       RES 5,(IY+3)          ; graphflags
  4482  cd387c         CALL 7C38             
  4485  119fc0         LD DE,C09F            ; adresse de _OP3
  4488  cd8a23         CALL 238A             
  448B  11aac0         LD DE,C0AA            ; adresse de _OP4
  448E  cd5723         CALL 2357             
  4491  cf             RST 08                
  4492  cda023         CALL 23A0             
  4495  cd0248         CALL 4802             
  4498  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
  449B  cdd623         CALL 23D6             
  449E  cd787c         CALL 7C78             
  44A1  cdee00         CALL 00EE             
  44A4  c27a45         JP NZ,457A            
  44A7  cdbd7b         CALL 7BBD             
  44AA  cd4f23         CALL 234F             
  44AD  cd7823         CALL 2378             
  44B0  cd1910         CALL 1019             
  44B3  d26645         JP NC,4566            
  44B6  cd4f23         CALL 234F             
  44B9  cd7823         CALL 2378             
  44BC  3a89c0         LD A,(C089)           ; _OP1
  44BF  cb6f           BIT 5,A               
  44C1  c26645         JP NZ,4566            
  44C4  3a94c0         LD A,(C094)           ; _OP2
  44C7  cb6f           BIT 5,A               
  44C9  c26645         JP NZ,4566            
  44CC  cd0248         CALL 4802             
  44CF  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  44D2  219fc0         LD HL,C09F            ; adresse de _OP3
  44D5  af             XOR A                 
  44D6  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  44D9  cd0e36         CALL 360E             ; _ABS_MOV10B
  44DC  219fc0         LD HL,C09F            ; adresse de _OP3
  44DF  cd0e40         CALL 400E             
  44E2  cd2022         CALL 2220             
  44E5  11ceff         LD DE,FFCE            
  44E8  19             ADD HL,DE             
  44E9  eb             EX DE,HL              
  44EA  219fc0         LD HL,C09F            ; adresse de _OP3
  44ED  af             XOR A                 
  44EE  cd4a40         CALL 404A             
  44F1  b7             OR A                  
  44F2  2072           JR NZ,4566            
  44F4  cd5423         CALL 2354             
  44F7  cd0038         CALL 3800             ; _RNDGUARD
  44FA  cd4522         CALL 2245             
  44FD  cd4f22         CALL 224F             
  4500  ed5b63c5       LD DE,(C563)          
  4504  2189c0         LD HL,C089            ; adresse de _OP1
  4507  af             XOR A                 
  4508  cd4a40         CALL 404A             
  450B  cddb21         CALL 21DB             
  450E  cb4f           BIT 1,A               
  4510  2805           JR Z,4517             
  4512  cdf321         CALL 21F3             
  4515  184f           JR 4566               

L04_4517:      ; vient de 04:4510
  4517  b7             OR A                  
  4518  3e40           LD A,40               
  451A  2006           JR NZ,4522            
  451C  1189c0         LD DE,C089            ; adresse de _OP1
  451F  cd0341         CALL 4103             
L04_4522:      ; vient de 04:451A
  4522  32c5ce         LD (CEC5),A           
  4525  cd8723         CALL 2387             
  4528  cd0038         CALL 3800             ; _RNDGUARD
  452B  ed5b63c5       LD DE,(C563)          
  452F  2189c0         LD HL,C089            ; adresse de _OP1
  4532  af             XOR A                 
  4533  cd4a40         CALL 404A             
  4536  f5             PUSH AF               
  4537  cddb21         CALL 21DB             
  453A  cd7023         CALL 2370             
  453D  2a63c5         LD HL,(C563)          
  4540  f1             POP AF                
  4541  cb47           BIT 0,A               
  4543  2021           JR NZ,4566            
  4545  cb4f           BIT 1,A               
  4547  c49411         CALL NZ,1194          ; _MOV10TOOP2
  454A  fdcb14de       SET 3,(IY+20)         
  454E  e1             POP HL                
  454F  f1             POP AF                
  4550  32c4ce         LD (CEC4),A           
  4553  f5             PUSH AF               
  4554  e5             PUSH HL               
  4555  fdcb14f6       SET 6,(IY+20)         
  4559  3e03           LD A,03               
  455B  cd7140         CALL 4071             
  455E  fdcb14b6       RES 6,(IY+20)         
  4562  fdcb149e       RES 3,(IY+20)         
L04_4566:      ; 6 références
  4566  cd8345         CALL 4583             
  4569  300f           JR NC,457A            
  456B  cdbb43         CALL 43BB             
  456E  3a6fc5         LD A,(C56F)           
  4571  cdb240         CALL 40B2             
  4574  cdcf43         CALL 43CF             
  4577  c34d44         JP 444D               

L04_457A:      ; vient de 04:44A4, 04:4569
  457A  e1             POP HL                
  457B  d1             POP DE                
  457C  e5             PUSH HL               
  457D  cdf321         CALL 21F3             
  4580  c3ad43         JP 43AD               

L04_4583:      ; vient de 04:4566
  4583  3a6fc5         LD A,(C56F)           
  4586  3c             INC A                 
  4587  fe7f           CP 7F                 
  4589  d0             RET NC                
  458A  326fc5         LD (C56F),A           
  458D  c9             RET                   

L04_458E:      ; vient de 00:33BC
  458E  cdf300         CALL 00F3             
  4591  caac0e         JP Z,0EAC             
  4594  cd9b67         CALL 679B             
  4597  2a63c5         LD HL,(C563)          
  459A  ed5b48c6       LD DE,(C648)          
  459E  cd0e68         CALL 680E             
  45A1  cd9141         CALL 4191             ; _PDspGrph
  45A4  cdde47         CALL 47DE             
  45A7  fdcb03de       SET 3,(IY+3)          ; graphflags
  45AB  2a93d2         LD HL,(D293)          
  45AE  e5             PUSH HL               
  45AF  cd117e         CALL 7E11             
  45B2  af             XOR A                 
  45B3  326fc5         LD (C56F),A           
  45B6  2a63c5         LD HL,(C563)          
  45B9  e7             RST 20                
  45BA  cf             RST 08                
  45BB  cddf43         CALL 43DF             
L04_45BE:      ; vient de 04:4608
  45BE  cd8723         CALL 2387             
  45C1  cdc431         CALL 31C4             
  45C4  fdcb036e       BIT 5,(IY+3)          ; graphflags
  45C8  2807           JR Z,45D1             
  45CA  cdbd23         CALL 23BD             
  45CD  fdcb03ae       RES 5,(IY+3)          ; graphflags
L04_45D1:      ; vient de 04:45C8
  45D1  cd387c         CALL 7C38             
  45D4  119fc0         LD DE,C09F            ; adresse de _OP3
  45D7  cd7b23         CALL 237B             
  45DA  13             INC DE                
  45DB  cd2611         CALL 1126             ; _MOV10B
  45DE  cdbd23         CALL 23BD             
  45E1  cdda7b         CALL 7BDA             
  45E4  cd9623         CALL 2396             
  45E7  cd787c         CALL 7C78             
  45EA  cda843         CALL 43A8             
  45ED  cdbd7b         CALL 7BBD             
  45F0  3a6fc5         LD A,(C56F)           
  45F3  3c             INC A                 
  45F4  fe40           CP 40                 
  45F6  d2ad43         JP NC,43AD            
  45F9  326fc5         LD (C56F),A           
  45FC  cdbb43         CALL 43BB             
  45FF  3a6fc5         LD A,(C56F)           
  4602  cdc640         CALL 40C6             
  4605  cdcf43         CALL 43CF             
  4608  18b4           JR 45BE               

L04_460A:      ; commande Circl : cercle dans la fenêtre de l'utilisateur ; vient de 00:3452
  460A  cd9141         CALL 4191             ; _PDspGrph
  460D  cdde47         CALL 47DE             
  4610  cd1646         CALL 4616             
  4613  c3964c         JP 4C96               

L04_4616:      ; trace un cercle : 61 points tous les 6 degrés reliés par _CLine (CIRCL et Circl) ; vient de 04:4610, 04:4756
  4616  2a8dd2         LD HL,(D28D)          
  4619  3e01           LD A,01               
  461B  2221c8         LD (C821),HL          
  461E  3220c8         LD (C820),A           
  4621  cd2112         CALL 1221             ; _OP1SET0
  4624  df             RST 18                
  4625  3e60           LD A,60               
  4627  328cc0         LD (C08C),A           ; _OP1M
  462A  fdcb0056       BIT 2,(IY+0)          ; trigdeg (trigflags)
  462E  cc3038         CALL Z,3830           
  4631  df             RST 18                
  4632  fdcb03ee       SET 5,(IY+3)          ; graphflags
  4636  063d           LD B,3D               
L04_4638:      ; vient de 04:46B3
  4638  c5             PUSH BC               
  4639  2a21c8         LD HL,(C821)          
  463C  cd0d22         CALL 220D             
  463F  11f6ff         LD DE,FFF6            
  4642  19             ADD HL,DE             
  4643  e7             RST 20                
  4644  13             INC DE                
  4645  cd2611         CALL 1126             ; _MOV10B
  4648  21bb46         LD HL,46BB            
  464B  cd410f         CALL 0F41             
  464E  cd2435         CALL 3524             
  4651  cd7e10         CALL 107E             ; _OP1TOOP4
  4654  2a21c8         LD HL,(C821)          
  4657  11ecff         LD DE,FFEC            
  465A  19             ADD HL,DE             
  465B  cd0d22         CALL 220D             
  465E  e7             RST 20                
  465F  f7             RST 30                
  4660  cd9010         CALL 1090             ; _OP4TOOP2
  4663  cd7e10         CALL 107E             ; _OP1TOOP4
  4666  2a21c8         LD HL,(C821)          
  4669  11e2ff         LD DE,FFE2            
  466C  19             ADD HL,DE             
  466D  cd0d22         CALL 220D             
  4670  e7             RST 20                
  4671  f7             RST 30                
  4672  cd9010         CALL 1090             ; _OP4TOOP2
  4675  cd670f         CALL 0F67             
L04_4678:      ; vient de 04:46C3
  4678  fdcb036e       BIT 5,(IY+3)          ; graphflags
  467C  2809           JR Z,4687             
  467E  cd9c22         CALL 229C             
  4681  fdcb03ae       RES 5,(IY+3)          ; graphflags
  4685  1816           JR 469D               

L04_4687:      ; vient de 04:467C
  4687  119fc0         LD DE,C09F            ; adresse de _OP3
  468A  cd7b23         CALL 237B             
  468D  13             INC DE                
  468E  cd2611         CALL 1126             ; _MOV10B
  4691  cdbd23         CALL 23BD             
  4694  1194c0         LD DE,C094            ; adresse de _OP2
  4697  cda323         CALL 23A3             
  469A  cd0230         CALL 3002             ; _CLine
L04_469D:      ; vient de 04:4685
  469D  cd0248         CALL 4802             
  46A0  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
  46A3  cd8a38         CALL 388A             
  46A6  f7             RST 30                
  46A7  cd0248         CALL 4802             
  46AA  cd1835         CALL 3518             ; _ABS_MOVFROP1_SET_D
  46AD  c1             POP BC                
  46AE  cdee00         CALL 00EE             
  46B1  2002           JR NZ,46B5            
  46B3  1083           DJNZ 4638             
L04_46B5:      ; vient de 04:46B1
  46B5  114600         LD DE,0046            
  46B8  c30222         JP 2202               

L04_46BB:      ; reprise après une erreur, filet posé en 04:4648
  46BB  3e20           LD A,20               
  46BD  3289c0         LD (C089),A           ; _OP1
  46C0  3294c0         LD (C094),A           ; _OP2
  46C3  18b3           JR 4678               

L04_46C5:      ; fonction 0Bh de la page 04h : CIRCL : rayon et cercle dans une fenêtre provisoire de 0 à 57,96 sur 0 à 34,1, puis fenêtre remise ; vient de 04:5659
  46C5  2a8dd2         LD HL,(D28D)          
  46C8  22a8d1         LD (D1A8),HL          
  46CB  216400         LD HL,0064            
  46CE  cd2d22         CALL 222D             
  46D1  ed5ba8d1       LD DE,(D1A8)          
  46D5  cbfa           SET 7,D               
  46D7  cd0f22         CALL 220F             ; _RAM_PAGE_1
  46DA  2172c5         LD HL,C572            
  46DD  cd7f47         CALL 477F             
  46E0  2a5dc5         LD HL,(C55D)          
  46E3  cd7f47         CALL 477F             
  46E6  2a63c5         LD HL,(C563)          
  46E9  cd7f47         CALL 477F             
  46EC  213dc6         LD HL,C63D            
  46EF  cd7c47         CALL 477C             
  46F2  218547         LD HL,4785            
  46F5  cd410f         CALL 0F41             
  46F8  cd2112         CALL 1221             ; _OP1SET0
  46FB  1172c5         LD DE,C572            
  46FE  cd9a11         CALL 119A             ; _MOVFROP1
  4701  cd9a11         CALL 119A             ; _MOVFROP1
  4704  ed5b5dc5       LD DE,(C55D)          
  4708  cd9a11         CALL 119A             ; _MOVFROP1
  470B  218b47         LD HL,478B            
  470E  cd2611         CALL 1126             ; _MOV10B
  4711  ed5b63c5       LD DE,(C563)          
  4715  cd9a11         CALL 119A             ; _MOVFROP1
  4718  219547         LD HL,4795            
  471B  cd2611         CALL 1126             ; _MOV10B
  471E  113dc6         LD DE,C63D            
  4721  cd7c47         CALL 477C             
  4724  ed4b58c5       LD BC,(C558)          
  4728  cda440         CALL 40A4             
  472B  df             RST 18                
  472C  cd4022         CALL 2240             
  472F  ed4b56c5       LD BC,(C556)          
  4733  cda440         CALL 40A4             
  4736  cd7023         CALL 2370             
  4739  cd8c39         CALL 398C             ; _FPSUB
  473C  cd9839         CALL 3998             ; _FPSQUARE
  473F  cd1611         CALL 1116             ; _OP1TOOP5
  4742  cddf10         CALL 10DF             ; _OP4TOOP1
  4745  cd4f23         CALL 234F             
  4748  cd8c39         CALL 398C             ; _FPSUB
  474B  cd9839         CALL 3998             ; _FPSQUARE
  474E  cdb210         CALL 10B2             ; _OP5TOOP2
  4751  f7             RST 30                
  4752  cd9239         CALL 3992             ; _SQROOT
  4755  df             RST 18                
  4756  cd1646         CALL 4616             
  4759  cd670f         CALL 0F67             
L04_475C:      ; vient de 04:4785
  475C  2aa8d1         LD HL,(D1A8)          
  475F  228dd2         LD (D28D),HL          
  4762  cd0d22         CALL 220D             
  4765  1172c5         LD DE,C572            
  4768  cd7f47         CALL 477F             
  476B  ed5b5dc5       LD DE,(C55D)          
  476F  cd7f47         CALL 477F             
  4772  ed5b63c5       LD DE,(C563)          
  4776  cd7f47         CALL 477F             
  4779  113dc6         LD DE,C63D            
L04_477C:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:46EF, 04:4721
  477C  cd7f47         CALL 477F             
L04_477F:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; 10 références
  477F  cd2611         CALL 1126             ; _MOV10B
  4782  c32611         JP 1126               ; _MOV10B

L04_4785:      ; reprise après une erreur, filet posé en 04:46F2
  4785  cd5c47         CALL 475C             
  4788  c3160f         JP 0F16               

  478B  db 00h,01h,FCh,57h,96h,00h,00h,00h,00h,00h   ; nombre 5.796e1

  4795  db 00h,01h,FCh,34h,10h,00h,00h,00h,00h,00h   ; nombre 3.41e1

  479F  db 00h,FFh,FBh,46h,00h,00h,00h,00h,00h,00h   ; nombre 4.6e-1

  47A9  db 00h,FFh,FBh,55h,00h,00h,00h,00h,00h,00h   ; nombre 5.5e-1

  47B3  db 00h,00h,FCh,21h,73h,90h,00h,00h,00h,00h   ; nombre 2.1739e0

  47BD  db 00h,00h,FCh,18h,18h,20h,00h,00h,00h,00h   ; nombre 1.8182e0

L04_47C7:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:58DB
  47C7  cdf970         CALL 70F9             
  47CA  d7             RST 10                
  47CB  dac00e         JP C,0EC0             
  47CE  cd4f22         CALL 224F             
  47D1  cd5443         CALL 4354             
  47D4  cdf321         CALL 21F3             
L04_47D7:      ; vient de 04:42D7, 04:4317
  47D7  fdcb0786       RES 0,(IY+7)          
  47DB  c3964c         JP 4C96               

L04_47DE:      ; vient de 04:4357, 04:442A, 04:45A4, 04:460D
  47DE  cdee00         CALL 00EE             
  47E1  c8             RET Z                 
  47E2  e1             POP HL                
  47E3  c3964c         JP 4C96               

L04_47E6:      ; rend dans A et HL les trois octets rangés en C814h ; 6 références
  47E6  3a14c8         LD A,(C814)           
  47E9  2a15c8         LD HL,(C815)          
  47EC  c9             RET                   

L04_47ED:      ; rend dans A et HL les trois octets rangés en C81Ah ; vient de 00:3008, 04:7C38
  47ED  3a1ac8         LD A,(C81A)           
  47F0  2a1bc8         LD HL,(C81B)          
  47F3  c9             RET                   

L04_47F4:      ; range A et HL, trois octets, en C814h ; vient de 04:61F3, 04:7E0E
  47F4  3214c8         LD (C814),A           
  47F7  2215c8         LD (C815),HL          
  47FA  c9             RET                   

L04_47FB:      ; vient de 04:7E25
  47FB  321ac8         LD (C81A),A           
  47FE  221bc8         LD (C81B),HL          
  4801  c9             RET                   

L04_4802:      ; rend dans A et HL les trois octets rangés en C820h ; 21 références
  4802  3a20c8         LD A,(C820)           
  4805  2a21c8         LD HL,(C821)          
  4808  c9             RET                   

L04_4809:      ; copie dans OP1 la valeur placée en 7e position depuis le sommet de la pile des valeurs ; vient de 04:444D
  4809  0e46           LD C,46               
  480B  1189c0         LD DE,C089            ; adresse de _OP1
  480E  2a8dd2         LD HL,(D28D)          
  4811  c35c23         JP 235C               

L04_4814:      ; fonction 0Ch de la page 04h ; place le crayon graphique : colonne 0, ligne 8 × (D13Eh) - 7 ; crayon en colonne 0 sur la dernière ligne de texte, ligne 8 × (D13Eh) - 7 ; 11 références
  4814  97             SUB A                 
L04_4815:      ; vient de 04:4826, 04:4A8F
  4815  327cc3         LD (C37C),A           ; _penCol
  4818  3a3ed1         LD A,(D13E)           
  481B  87             ADD A,A               
  481C  87             ADD A,A               
  481D  87             ADD A,A               
  481E  d607           SUB 07                
  4820  327dc3         LD (C37D),A           ; _penRow
  4823  c9             RET                   

L04_4824:      ; crayon en colonne 64 sur la dernière ligne de texte ; vient de 04:484D, 04:4871, 04:4ABC, 04:4B4E
  4824  3e40           LD A,40               
  4826  18ed           JR 4815               

L04_4828:      ; crayon en colonne 0 sur l'avant-dernière ligne de texte, ligne 8 × (D13Eh) - 13 ; 7 références
  4828  97             SUB A                 
L04_4829:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:4931
  4829  327cc3         LD (C37C),A           ; _penCol
  482C  3a3ed1         LD A,(D13E)           
  482F  87             ADD A,A               
  4830  87             ADD A,A               
  4831  87             ADD A,A               
  4832  d60d           SUB 0D                
  4834  327dc3         LD (C37D),A           ; _penRow
  4837  c9             RET                   

L04_4838:      ; affiche r= et sa valeur, sauf si le bit 6 de (IY+3) est mis ; vient de 04:4888
  4838  cd1448         CALL 4814             
  483B  210172         LD HL,7201            
  483E  fdcb0376       BIT 6,(IY+3)          ; graphflags
  4842  1876           JR 48BA               

L04_4844:      ; affiche θ= et sa valeur sur l'avant-dernière ligne ; vient de 04:4883, 04:4A4E
  4844  cd2848         CALL 4828             
  4847  2101c1         LD HL,C101            
  484A  97             SUB A                 
  484B  186d           JR 48BA               

L04_484D:      ; affiche θ= et sa valeur en colonne 64 ; vient de 04:488B
  484D  cd2448         CALL 4824             
  4850  2101c1         LD HL,C101            
  4853  97             SUB A                 
  4854  1864           JR 48BA               

L04_4856:      ; affiche t= et sa valeur sur l'avant-dernière ligne ; vient de 04:486B, 04:4885, 04:4A35, 04:4B35
  4856  cd2848         CALL 4828             
  4859  210174         LD HL,7401            
  485C  97             SUB A                 
  485D  185b           JR 48BA               

L04_485F:      ; affiche x= et sa valeur, sauf si le bit 6 de (IY+3) est mis ; vient de 04:486E, 04:487D, 04:4AF3
  485F  cd1448         CALL 4814             
  4862  210178         LD HL,7801            
  4865  fdcb0376       BIT 6,(IY+3)          ; graphflags
  4869  184f           JR 48BA               

L04_486B:      ; coordonnées du mode paramétrique : t, puis x et y ; vient de 04:51A4
  486B  cd5648         CALL 4856             
L04_486E:      ; coordonnées x et y ; vient de 00:2FB4, 04:49CA, 04:51A7
  486E  cd5f48         CALL 485F             
L04_4871:      ; affiche y= et sa valeur en colonne 64, sauf si le bit 7 de (IY+3) est mis ; vient de 04:4880
  4871  cd2448         CALL 4824             
  4874  210179         LD HL,7901            
  4877  fdcb037e       BIT 7,(IY+3)          ; graphflags
  487B  183d           JR 48BA               

L04_487D:      ; coordonnées du mode polaire en RectGC : x, y, puis θ au-dessus ; vient de 04:5128
  487D  cd5f48         CALL 485F             
  4880  cd7148         CALL 4871             
  4883  18bf           JR 4844               

L04_4885:      ; coordonnées polaires avec t au-dessus ; vient de 04:518F
  4885  cd5648         CALL 4856             
L04_4888:      ; coordonnées polaires en PolarGC : r et θ ; vient de 04:5125, 04:5192
  4888  cd3848         CALL 4838             
  488B  18c0           JR 484D               

L04_488D:      ; coordonnées du graphe du solveur : inconnue (nom en C9EEh) au-dessus, left-rt en bas ; vient de 04:5104
  488D  fdcb05ce       SET 1,(IY+5)          ; textEraseBelow (textflags)
  4891  cd2848         CALL 4828             
  4894  cdde49         CALL 49DE             
  4897  21eec9         LD HL,C9EE            
  489A  46             LD B,(HL)             
  489B  23             INC HL                
  489C  cda83b         CALL 3BA8             ; _vputsn
  489F  3e3d           LD A,3D               
  48A1  cde23a         CALL 3AE2             ; _vputmap
  48A4  cd0248         CALL 4802             
  48A7  fdcb0376       BIT 6,(IY+3)          ; graphflags
  48AB  cccd49         CALL Z,49CD           
  48AE  cd1448         CALL 4814             
  48B1  21012a         LD HL,2A01            
  48B4  fdcb037e       BIT 7,(IY+3)          ; graphflags
  48B8  1800           JR 48BA               

L04_48BA:      ; affiche nom= puis la valeur de la variable de ce nom (OP1+1 = HL) ; avec H = 2Ah, le texte left-rt= ; 7 références
  48BA  f5             PUSH AF               
  48BB  fdcb05ce       SET 1,(IY+5)          ; textEraseBelow (textflags)
  48BF  cdde49         CALL 49DE             
  48C2  228ac0         LD (C08A),HL          ; _OP1EXPM
  48C5  7c             LD A,H                
  48C6  fe2a           CP 2A                 
  48C8  200a           JR NZ,48D4            
  48CA  21ec25         LD HL,25EC            
  48CD  cde83a         CALL 3AE8             ; _vputs
  48D0  180a           JR 48DC               

L04_48D2:      ; vient de 04:4AD5
  48D2  bf             CP A                  
  48D3  f5             PUSH AF               
L04_48D4:      ; vient de 04:48C8
  48D4  cde23a         CALL 3AE2             ; _vputmap
  48D7  3e3d           LD A,3D               
  48D9  cde23a         CALL 3AE2             ; _vputmap
L04_48DC:      ; vient de 04:48D0
  48DC  f1             POP AF                
  48DD  2006           JR NZ,48E5            
L04_48DF:      ; vient de 04:4AA0
  48DF  d7             RST 10                
  48E0  eb             EX DE,HL              
  48E1  78             LD A,B                
  48E2  cdcd49         CALL 49CD             
L04_48E5:      ; vient de 04:48DD
  48E5  fdcb058e       RES 1,(IY+5)          ; textEraseBelow (textflags)
  48E9  c9             RET                   

L04_48EA:      ; utilisée seulement par `_PDspGrph` ; vient de 04:6411
  48EA  cd1300         CALL 0013             
  48ED  c0             RET NZ                
  48EE  110078         LD DE,7800            
  48F1  cde819         CALL 19E8             
  48F4  cdfd48         CALL 48FD             
  48F7  110179         LD DE,7901            
  48FA  cd001a         CALL 1A00             
L04_48FD:      ; utilisée seulement par `_PDspGrph` ; vient de 04:48F4
  48FD  0601           LD B,01               
  48FF  2679           LD H,79               
  4901  cd0201         CALL 0102             
  4904  2824           JR Z,492A             
  4906  1674           LD D,74               
  4908  b7             OR A                  
  4909  281f           JR Z,492A             
  490B  fe10           CP 10                 
  490D  2819           JR Z,4928             
  490F  04             INC B                 
  4910  2675           LD H,75               
  4912  fe20           CP 20                 
  4914  280f           JR Z,4925             
  4916  cb67           BIT 4,A               
  4918  f5             PUSH AF               
  4919  e60f           AND 0F                
  491B  c630           ADD A,30              
  491D  57             LD D,A                
  491E  f1             POP AF                
  491F  2006           JR NZ,4927            
  4921  04             INC B                 
  4922  2671           LD H,71               
  4924  d5             PUSH DE               
L04_4925:      ; vient de 04:4914
  4925  1627           LD D,27               
L04_4927:      ; vient de 04:491F
  4927  d5             PUSH DE               
L04_4928:      ; vient de 04:490D
  4928  1651           LD D,51               
L04_492A:      ; vient de 04:4904, 04:4909
  492A  d5             PUSH DE               
  492B  c5             PUSH BC               
  492C  7c             LD A,H                
  492D  cb0b           RRC E                 
  492F  2017           JR NZ,4948            
  4931  cd2948         CALL 4829             
  4934  217dc3         LD HL,C37D            ; adresse de _penRow
  4937  35             DEC (HL)              
L04_4938:      ; vient de 04:494E
  4938  fdcb05ce       SET 1,(IY+5)          ; textEraseBelow (textflags)
  493C  cdde49         CALL 49DE             
  493F  c1             POP BC                
L04_4940:      ; vient de 04:4944
  4940  f1             POP AF                
  4941  cde23a         CALL 3AE2             ; _vputmap
  4944  10fa           DJNZ 4940             
  4946  183c           JR 4984               

L04_4948:      ; vient de 04:492F
  4948  210005         LD HL,0500            
  494B  227cc3         LD (C37C),HL          ; _penCol
  494E  18e8           JR 4938               

L04_4950:      ; affiche en haut à droite le numéro A de la courbe suivie ; le programme EXPR peut le remplacer ; vient de 00:2FBA, 04:4D12, 04:4D63, 04:5087, 04:599F
  4950  cd1300         CALL 0013             
  4953  c0             RET NZ                
  4954  f5             PUSH AF               
  4955  fdcb2376       BIT 6,(IY+35)         
  4959  c4a22f         CALL NZ,2FA2          
  495C  2802           JR Z,4960             
  495E  f1             POP AF                
  495F  c9             RET                   

L04_4960:      ; vient de 04:495C
  4960  217600         LD HL,0076            
  4963  fe0a           CP 0A                 
  4965  3002           JR NC,4969            
  4967  2e7a           LD L,7A               
L04_4969:      ; vient de 04:4965
  4969  227cc3         LD (C37C),HL          ; _penCol
  496C  fdcb05ce       SET 1,(IY+5)          ; textEraseBelow (textflags)
  4970  cdde49         CALL 49DE             
  4973  f1             POP AF                
  4974  cde449         CALL 49E4             
  4977  2805           JR Z,497E             
  4979  c630           ADD A,30              
  497B  cde23a         CALL 3AE2             ; _vputmap
L04_497E:      ; vient de 04:4977
  497E  78             LD A,B                
  497F  c630           ADD A,30              
  4981  cde23a         CALL 3AE2             ; _vputmap
L04_4984:      ; vient de 04:4946, 04:499F
  4984  fdcb058e       RES 1,(IY+5)          ; textEraseBelow (textflags)
  4988  c9             RET                   

L04_4989:      ; affiche « dy/dx= », « ROOT » ; vient de 04:53DF
  4989  219d25         LD HL,259D            
L04_498C:      ; vient de 04:63E3
  498C  cd1448         CALL 4814             
  498F  fdcb05ce       SET 1,(IY+5)          ; textEraseBelow (textflags)
  4993  cdde49         CALL 49DE             
  4996  cde83a         CALL 3AE8             ; _vputs
  4999  cd8432         CALL 3284             
  499C  cdd049         CALL 49D0             
  499F  18e3           JR 4984               

L04_49A1:      ; vient de 04:5572
  49A1  21da25         LD HL,25DA            
  49A4  1817           JR 49BD               

L04_49A6:      ; vient de 04:5553
  49A6  21f827         LD HL,27F8            
  49A9  1812           JR 49BD               

L04_49AB:      ; vient de 04:52AF
  49AB  21b826         LD HL,26B8            
  49AE  180d           JR 49BD               

L04_49B0:      ; vient de 04:5527
  49B0  21b026         LD HL,26B0            
  49B3  1808           JR 49BD               

L04_49B5:      ; vient de 04:5514
  49B5  21a826         LD HL,26A8            
  49B8  1803           JR 49BD               

L04_49BA:      ; vient de 04:5591
  49BA  212e27         LD HL,272E            
L04_49BD:      ; 6 références
  49BD  cd2848         CALL 4828             
L04_49C0:      ; vient de 04:4A45
  49C0  fdcb05ce       SET 1,(IY+5)          ; textEraseBelow (textflags)
  49C4  cdde49         CALL 49DE             
  49C7  cde83a         CALL 3AE8             ; _vputs
  49CA  c36e48         JP 486E               

L04_49CD:      ; affiche le nombre de A:HL sur 12 caractères, suivi de deux espaces ; vient de 04:48AB, 04:48E2
  49CD  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
L04_49D0:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:499C
  49D0  3e0c           LD A,0C               
L04_49D2:      ; utilisée seulement par `_PDspGrph` ; vient de 04:4B19
  49D2  cdde2f         CALL 2FDE             
  49D5  219fc0         LD HL,C09F            ; adresse de _OP3
  49D8  cde83a         CALL 3AE8             ; _vputs
  49DB  cdde49         CALL 49DE             
L04_49DE:      ; `_vputmap` ; avec A = 20h ; 11 références
  49DE  3e20           LD A,20               
  49E0  cde23a         CALL 3AE2             ; _vputmap
  49E3  c9             RET                   

L04_49E4:      ; écrit A en deux chiffres décimaux : dizaines dans A (Z si nulles), unités dans B ; vient de 00:2FC0, 04:4974
  49E4  4f             LD C,A                
  49E5  0608           LD B,08               
  49E7  97             SUB A                 
L04_49E8:      ; vient de 04:49F2
  49E8  cb21           SLA C                 
  49EA  17             RLA                   
  49EB  fe0a           CP 0A                 
  49ED  3803           JR C,49F2             
  49EF  d60a           SUB 0A                
  49F1  0c             INC C                 
L04_49F2:      ; vient de 04:49ED
  49F2  10f4           DJNZ 49E8             
  49F4  47             LD B,A                
  49F5  79             LD A,C                
  49F6  b7             OR A                  
  49F7  c9             RET                   

L04_49F8:      ; vient de 04:50AF
  49F8  210e27         LD HL,270E            
  49FB  181c           JR 4A19               

L04_49FD:      ; vient de 04:509D
  49FD  21c526         LD HL,26C5            
  4A00  1817           JR 4A19               

L04_4A02:      ; vient de 04:50A2
  4A02  21d226         LD HL,26D2            
  4A05  1812           JR 4A19               

L04_4A07:      ; vient de 04:50C9
  4A07  211a27         LD HL,271A            
  4A0A  180d           JR 4A19               

L04_4A0C:      ; vient de 04:508F
  4A0C  21f426         LD HL,26F4            
  4A0F  1808           JR 4A19               

L04_4A11:      ; vient de 04:5094
  4A11  210127         LD HL,2701            
  4A14  1803           JR 4A19               

L04_4A16:      ; vient de 04:50C0
  4A16  212727         LD HL,2727            
L04_4A19:      ; affiche l'invite d'une opération du menu MATH (HL = texte) ; 6 références
  4A19  fdcb1856       BIT 2,(IY+24)         ; new_grf_flgs
  4A1D  280a           JR Z,4A29             
  4A1F  cd2848         CALL 4828             
  4A22  d602           SUB 02                
  4A24  327dc3         LD (C37D),A           ; _penRow
  4A27  1832           JR 4A5B               

L04_4A29:      ; vient de 04:4A1D
  4A29  fdcb0466       BIT 4,(IY+4)          ; grfnocoord (grfdbflags)
  4A2D  2024           JR NZ,4A53            
  4A2F  cdfd00         CALL 00FD             
  4A32  2814           JR Z,4A48             
  4A34  e5             PUSH HL               
  4A35  cd5648         CALL 4856             
L04_4A38:      ; vient de 04:4A51
  4A38  e1             POP HL                
  4A39  3a7dc3         LD A,(C37D)           ; _penRow
  4A3C  d607           SUB 07                
  4A3E  327dc3         LD (C37D),A           ; _penRow
  4A41  af             XOR A                 
  4A42  327cc3         LD (C37C),A           ; _penCol
  4A45  c3c049         JP 49C0               

L04_4A48:      ; vient de 04:4A32
  4A48  cdf800         CALL 00F8             
  4A4B  2825           JR Z,4A72             
  4A4D  e5             PUSH HL               
  4A4E  cd4448         CALL 4844             
  4A51  18e5           JR 4A38               

L04_4A53:      ; vient de 04:4A2D
  4A53  cd1448         CALL 4814             
  4A56  1803           JR 4A5B               

  4A58  db CDh,28h,48h

L04_4A5B:      ; vient de 04:4A27, 04:4A56
  4A5B  fdcb05ce       SET 1,(IY+5)          ; textEraseBelow (textflags)
  4A5F  cdde49         CALL 49DE             
  4A62  cde83a         CALL 3AE8             ; _vputs
  4A65  fdcb058e       RES 1,(IY+5)          ; textEraseBelow (textflags)
  4A69  c9             RET                   

  4A6A  21a826         LD HL,26A8            
  4A6D  1803           JR 4A72               

  4A6F  db 21h,B0h,26h

L04_4A72:      ; vient de 04:4A4B, 04:4A6D
  4A72  c3bd49         JP 49BD               

L04_4A75:      ; coordonnées de la trace d'un histogramme : Min, Max et n ; vient de 00:2FC6
  4A75  cd1448         CALL 4814             
  4A78  cd7823         CALL 2378             
  4A7B  217227         LD HL,2772            
  4A7E  fdcb05ce       SET 1,(IY+5)          ; textEraseBelow (textflags)
  4A82  cde83a         CALL 3AE8             ; _vputs
  4A85  3e3c           LD A,3C               
  4A87  cd144b         CALL 4B14             
  4A8A  cdc616         CALL 16C6             
  4A8D  3e4a           LD A,4A               
  4A8F  cd1548         CALL 4815             
  4A92  fdcb05ce       SET 1,(IY+5)          ; textEraseBelow (textflags)
  4A96  3e6e           LD A,6E               
  4A98  cde23a         CALL 3AE2             ; _vputmap
  4A9B  3e3d           LD A,3D               
  4A9D  cde23a         CALL 3AE2             ; _vputmap
  4AA0  cddf48         CALL 48DF             
  4AA3  cd8723         CALL 2387             
  4AA6  cd2848         CALL 4828             
  4AA9  217727         LD HL,2777            
  4AAC  cd0b4b         CALL 4B0B             
  4AAF  c9             RET                   

L04_4AB0:      ; vient de 04:5109
  4AB0  cd1448         CALL 4814             
  4AB3  cdbf16         CALL 16BF             
  4AB6  3acece         LD A,(CECE)           
  4AB9  cdc54a         CALL 4AC5             
  4ABC  cd2448         CALL 4824             
  4ABF  cdc616         CALL 16C6             
  4AC2  3ad9ce         LD A,(CED9)           
L04_4AC5:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:4AB9
  4AC5  e60f           AND 0F                
  4AC7  47             LD B,A                
  4AC8  b7             OR A                  
  4AC9  3e74           LD A,74               
  4ACB  2808           JR Z,4AD5             
  4ACD  3e51           LD A,51               
  4ACF  cde23a         CALL 3AE2             ; _vputmap
  4AD2  78             LD A,B                
  4AD3  c630           ADD A,30              
L04_4AD5:      ; vient de 04:4ACB
  4AD5  c3d248         JP 48D2               

L04_4AD8:      ; coordonnées de la trace d'une boîte : minX, Q1, Med, Q3 ou maxX selon la position ; vient de 00:2FCC
  4AD8  cd1448         CALL 4814             
  4ADB  cdda33         CALL 33DA             ; _RCLX
  4ADE  2a6dc5         LD HL,(C56D)          
  4AE1  7c             LD A,H                
  4AE2  b4             OR H                  
  4AE3  2811           JR Z,4AF6             
L04_4AE5:      ; vient de 04:4AF9, 04:4AFD
  4AE5  cda82f         CALL 2FA8             
  4AE8  3e05           LD A,05               
  4AEA  2813           JR Z,4AFF             
  4AEC  cdae2f         CALL 2FAE             
  4AEF  3e01           LD A,01               
  4AF1  280c           JR Z,4AFF             
  4AF3  c35f48         JP 485F               

L04_4AF6:      ; vient de 04:4AE3
  4AF6  7d             LD A,L                
  4AF7  fe02           CP 02                 
  4AF9  38ea           JR C,4AE5             
  4AFB  fe05           CP 05                 
  4AFD  30e6           JR NC,4AE5            
L04_4AFF:      ; vient de 04:4AEA, 04:4AF1
  4AFF  3d             DEC A                 
  4B00  87             ADD A,A               
  4B01  5f             LD E,A                
  4B02  1600           LD D,00               
  4B04  21214b         LD HL,4B21            
  4B07  19             ADD HL,DE             
  4B08  cd3300         CALL 0033             
L04_4B0B:      ; vient de 04:4AAC
  4B0B  fdcb05ce       SET 1,(IY+5)          ; textEraseBelow (textflags)
  4B0F  cde83a         CALL 3AE8             ; _vputs
  4B12  3e3d           LD A,3D               
L04_4B14:      ; vient de 04:4A87
  4B14  cde23a         CALL 3AE2             ; _vputmap
L04_4B17:      ; utilisée seulement par `_PDspGrph` ; vient de 04:4B94
  4B17  3e0c           LD A,0C               
  4B19  cdd249         CALL 49D2             
  4B1C  fdcb058e       RES 1,(IY+5)          ; textEraseBelow (textflags)
  4B20  c9             RET                   

  4B21  db E6h,26h,E0h,26h,F0h,26h,E3h,26h,EBh,26h

L04_4B2B:      ; fonction 0Dh de la page 04h ; coordonnées de la trace en mode des équations différentielles : t au-dessus quand aucun axe n'est t, puis les deux axes (D1AEh, D1AFh) ; vient de 04:519E
  4B2B  cde819         CALL 19E8             
  4B2E  b7             OR A                  
  4B2F  2807           JR Z,4B38             
  4B31  cd001a         CALL 1A00             
  4B34  b7             OR A                  
  4B35  c45648         CALL NZ,4856          
L04_4B38:      ; vient de 04:4B2F
  4B38  cdda33         CALL 33DA             ; _RCLX
  4B3B  cd1448         CALL 4814             
  4B3E  cde819         CALL 19E8             
  4B41  21aed1         LD HL,D1AE            
  4B44  fdcb0376       BIT 6,(IY+3)          ; graphflags
  4B48  cd5b4b         CALL 4B5B             
  4B4B  cde033         CALL 33E0             ; _RCLY
  4B4E  cd2448         CALL 4824             
  4B51  cd001a         CALL 1A00             
  4B54  21afd1         LD HL,D1AF            
  4B57  fdcb037e       BIT 7,(IY+3)          ; graphflags
L04_4B5B:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:4B48
  4B5B  f5             PUSH AF               
  4B5C  fdcb05ce       SET 1,(IY+5)          ; textEraseBelow (textflags)
  4B60  b7             OR A                  
  4B61  2823           JR Z,4B86             
  4B63  e5             PUSH HL               
  4B64  f5             PUSH AF               
  4B65  cdde49         CALL 49DE             
  4B68  3e51           LD A,51               
  4B6A  cde23a         CALL 3AE2             ; _vputmap
  4B6D  f1             POP AF                
  4B6E  fe20           CP 20                 
  4B70  f5             PUSH AF               
  4B71  3805           JR C,4B78             
  4B73  3e27           LD A,27               
  4B75  cde23a         CALL 3AE2             ; _vputmap
L04_4B78:      ; vient de 04:4B71
  4B78  f1             POP AF                
  4B79  e1             POP HL                
  4B7A  e60f           AND 0F                
  4B7C  2001           JR NZ,4B7F            
  4B7E  7e             LD A,(HL)             
L04_4B7F:      ; vient de 04:4B7C
  4B7F  c630           ADD A,30              
  4B81  cde23a         CALL 3AE2             ; _vputmap
  4B84  1808           JR 4B8E               

L04_4B86:      ; vient de 04:4B61
  4B86  cdde49         CALL 49DE             
  4B89  3e74           LD A,74               
  4B8B  cde23a         CALL 3AE2             ; _vputmap
L04_4B8E:      ; vient de 04:4B84
  4B8E  3e3d           LD A,3D               
  4B90  cde23a         CALL 3AE2             ; _vputmap
  4B93  f1             POP AF                
  4B94  cc174b         CALL Z,4B17           
  4B97  fdcb058e       RES 1,(IY+5)          ; textEraseBelow (textflags)
  4B9B  c9             RET                   

L04_4B9C:      ; affiche « Again? » ; vient de 00:33EC
  4B9C  fdcb05ce       SET 1,(IY+5)          ; textEraseBelow (textflags)
  4BA0  cd2848         CALL 4828             
  4BA3  21e328         LD HL,28E3            
  4BA6  cde83a         CALL 3AE8             ; _vputs
  4BA9  cd1448         CALL 4814             
  4BAC  21ea28         LD HL,28EA            
  4BAF  cde83a         CALL 3AE8             ; _vputs
  4BB2  fdcb058e       RES 1,(IY+5)          ; textEraseBelow (textflags)
  4BB6  c9             RET                   

L04_4BB7:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:5A4B
  4BB7  226fc5         LD (C56F),HL          
  4BBA  22b3ce         LD (CEB3),HL          
  4BBD  c9             RET                   

L04_4BBE:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; 10 références
  4BBE  fdcb1856       BIT 2,(IY+24)         ; new_grf_flgs
  4BC2  c8             RET Z                 
  4BC3  e1             POP HL                
  4BC4  d1             POP DE                
  4BC5  e5             PUSH HL               
L04_4BC6:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:4C96, 04:5A96
  4BC6  fdcb18ae       RES 5,(IY+24)         ; new_grf_flgs
  4BCA  fdcb18a6       RES 4,(IY+24)         ; new_grf_flgs
  4BCE  fdcb188e       RES 1,(IY+24)         ; new_grf_flgs
  4BD2  fdcb1896       RES 2,(IY+24)         ; new_grf_flgs
  4BD6  c9             RET                   

L04_4BD7:      ; installe le contexte 04:4CB6h : graphe et dessin ; vient de 00:3F02
  4BD7  cdc03e         CALL 3EC0             
  4BDA  cd5902         CALL 0259             
  4BDD  cd1300         CALL 0013             
  4BE0  c4cc00         CALL NZ,00CC          
  4BE3  fdcb088e       RES 1,(IY+8)          
  4BE7  21b64c         LD HL,4CB6            
  4BEA  cddc07         CALL 07DC             
  4BED  fdcb028e       RES 1,(IY+2)          ; plotloc (plotflags/grfmodeflags)
  4BF1  fdcb0346       BIT 0,(IY+3)          ; graphdraw (graphflags)
  4BF5  cc726b         CALL Z,6B72           ; _GRBUFCPY
  4BF8  3e34           LD A,34               
  4BFA  cd023c         CALL 3C02             
  4BFD  3e3a           LD A,3A               
  4BFF  cd083c         CALL 3C08             
  4C02  3e4c           LD A,4C               
  4C04  32b4c1         LD (C1B4),A           
  4C07  fdcb1e96       RES 2,(IY+30)         
  4C0B  fdcb1e9e       RES 3,(IY+30)         
  4C0F  c3964c         JP 4C96               

L04_4C12:      ; installe le contexte 04:4CB6h : graphe et dessin ; vient de 00:3EFC
  4C12  cd5902         CALL 0259             
  4C15  fdcb1a9e       RES 3,(IY+26)         
  4C19  fdcb1aa6       RES 4,(IY+26)         
  4C1D  cdc03e         CALL 3EC0             
  4C20  fefe           CP FE                 
  4C22  2003           JR NZ,4C27            
  4C24  3a07c0         LD A,(C007)           
L04_4C27:      ; vient de 04:4C22
  4C27  fdcb1ed6       SET 2,(IY+30)         
  4C2B  f5             PUSH AF               
  4C2C  21b64c         LD HL,4CB6            
  4C2F  cddc07         CALL 07DC             
  4C32  fdcb028e       RES 1,(IY+2)          ; plotloc (plotflags/grfmodeflags)
  4C36  cd1300         CALL 0013             
  4C39  2824           JR Z,4C5F             
  4C3B  3aeec9         LD A,(C9EE)           
  4C3E  b7             OR A                  
  4C3F  caf50e         JP Z,0EF5             
  4C42  21edc9         LD HL,C9ED            
  4C45  e7             RST 20                
  4C46  d7             RST 10                
  4C47  f5             PUSH AF               
  4C48  dcc01e         CALL C,1EC0           ; _CREATEREAL
  4C4B  221ec8         LD (C81E),HL          
  4C4E  eb             EX DE,HL              
  4C4F  78             LD A,B                
  4C50  cdce7d         CALL 7DCE             
  4C53  eb             EX DE,HL              
  4C54  f1             POP AF                
  4C55  dcb831         CALL C,31B8           
  4C58  3e66           LD A,66               
  4C5A  cd083c         CALL 3C08             
  4C5D  1803           JR 4C62               

L04_4C5F:      ; vient de 04:4C39
  4C5F  cdfc3b         CALL 3BFC             
L04_4C62:      ; vient de 04:4C5D
  4C62  f1             POP AF                
  4C63  21c34c         LD HL,4CC3            
  4C66  010900         LD BC,0009            
  4C69  edb1           CPIR                  
  4C6B  2829           JR Z,4C96             
  4C6D  fdcb0346       BIT 0,(IY+3)          ; graphdraw (graphflags)
  4C71  2820           JR Z,4C93             
  4C73  fdcb1ea6       RES 4,(IY+30)         
  4C77  febc           CP BC                 
  4C79  2006           JR NZ,4C81            
  4C7B  fdcb1ee6       SET 4,(IY+30)         
  4C7F  1812           JR 4C93               

L04_4C81:      ; vient de 04:4C79
  4C81  b7             OR A                  
  4C82  2812           JR Z,4C96             
  4C84  fe07           CP 07                 
  4C86  3808           JR C,4C90             
  4C88  feee           CP EE                 
  4C8A  2804           JR Z,4C90             
  4C8C  fee7           CP E7                 
  4C8E  2006           JR NZ,4C96            
L04_4C90:      ; vient de 04:4C86, 04:4C8A
  4C90  cd1671         CALL 7116             
L04_4C93:      ; vient de 04:4C71, 04:4C7F
  4C93  cd903e         CALL 3E90             
L04_4C96:      ; 14 références
  4C96  cdc64b         CALL 4BC6             
  4C99  cda565         CALL 65A5             
  4C9C  fdcb1ea6       RES 4,(IY+30)         
  4CA0  c9             RET                   

L04_4CA1:      ; curseur libre au centre de l'écran (colonne 63, ligne 32) ; vient de 04:719C, 04:7423
  4CA1  fdcb0246       BIT 0,(IY+2)          ; plotflags/grfmodeflags
  4CA5  c0             RET NZ                
  4CA6  e5             PUSH HL               
  4CA7  263f           LD H,3F               
  4CA9  2e20           LD L,20               
  4CAB  2256c5         LD (C556),HL          
  4CAE  22aece         LD (CEAE),HL          
  4CB1  2258c5         LD (C558),HL          
  4CB4  e1             POP HL                
  4CB5  c9             RET                   

; descripteur de contexte : 6 routines puis 1 octet
  4CB6  dw 4D8Fh        ; L04_4D8F
  4CB8  dw 657Dh        ; L04_657D
  4CBA  dw 655Dh        ; L04_655D
  4CBC  dw 4D27h        ; L04_4D27
  4CBE  dw 0F40h        ; L00_0F40
  4CC0  dw 4CE1h        ; L04_4CE1
  4CC2  db AAh

; Codes pour lesquels l'ouverture du graphe ne retrace rien d'abord
  4CC3  db EDh,F4h,ECh,D0h,CFh,F2h,FCh,BEh,D8h

L04_4CCC:      ; vient de 04:4CEF
  4CCC  f5             PUSH AF               
  4CCD  fdcb1e46       BIT 0,(IY+30)         
  4CD1  2825           JR Z,4CF8             
  4CD3  fe08           CP 08                 
  4CD5  2002           JR NZ,4CD9            
  4CD7  f1             POP AF                
  4CD8  c9             RET                   

L04_4CD9:      ; vient de 04:4CD5
  4CD9  cd2e2e         CALL 2E2E             
  4CDC  f1             POP AF                
  4CDD  f5             PUSH AF               
  4CDE  3d             DEC A                 
  4CDF  1814           JR 4CF5               

L04_4CE1:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h)
  4CE1  fdcb0256       BIT 2,(IY+2)          ; plotdisp (plotflags/grfmodeflags)
  4CE5  2005           JR NZ,4CEC            
  4CE7  fdcb0176       BIT 6,(IY+1)          
  4CEB  c0             RET NZ                
L04_4CEC:      ; vient de 04:4CE5
  4CEC  3a3ed1         LD A,(D13E)           
  4CEF  38db           JR C,4CCC             
  4CF1  f5             PUSH AF               
  4CF2  3e08           LD A,08               
  4CF4  90             SUB B                 
L04_4CF5:      ; vient de 04:4CDF
  4CF5  323ed1         LD (D13E),A           
L04_4CF8:      ; vient de 04:4CD1
  4CF8  3ab4c1         LD A,(C1B4)           
  4CFB  fdcb1e66       BIT 4,(IY+30)         
  4CFF  2014           JR NZ,4D15            
  4D01  fe4d           CP 4D                 
  4D03  c4726b         CALL NZ,6B72          ; _GRBUFCPY
  4D06  cd4750         CALL 5047             
  4D09  fdcb1856       BIT 2,(IY+24)         ; new_grf_flgs
  4D0D  2806           JR Z,4D15             
  4D0F  3a59c5         LD A,(C559)           
  4D12  cd5049         CALL 4950             
L04_4D15:      ; vient de 04:4CFF, 04:4D0D
  4D15  f1             POP AF                
  4D16  323ed1         LD (D13E),A           
  4D19  f5             PUSH AF               
  4D1A  fdcb1e46       BIT 0,(IY+30)         
  4D1E  2805           JR Z,4D25             
  4D20  f1             POP AF                
  4D21  d4342e         CALL NC,2E34          
  4D24  c9             RET                   

L04_4D25:      ; vient de 04:4D1E
  4D25  f1             POP AF                
  4D26  c9             RET                   

L04_4D27:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h)
  4D27  fdcb1e46       BIT 0,(IY+30)         
  4D2B  200b           JR NZ,4D38            
  4D2D  cdf04e         CALL 4EF0             
  4D30  2006           JR NZ,4D38            
  4D32  2ac4c1         LD HL,(C1C4)          
  4D35  7c             LD A,H                
  4D36  bd             CP L                  
  4D37  c0             RET NZ                
L04_4D38:      ; vient de 04:4D2B, 04:4D30
  4D38  cd726b         CALL 6B72             ; _GRBUFCPY
  4D3B  cd4750         CALL 5047             
  4D3E  fdcb1e46       BIT 0,(IY+30)         
  4D42  c4a23b         CALL NZ,3BA2          
  4D45  c9             RET                   

L04_4D46:      ; routine de contexte, rangée comme cinquième routine en 04:59BD
  4D46  3a5ac5         LD A,(C55A)           
  4D49  3255c5         LD (C555),A           
  4D4C  cd726b         CALL 6B72             ; _GRBUFCPY
  4D4F  cd4750         CALL 5047             
  4D52  fdcb1856       BIT 2,(IY+24)         ; new_grf_flgs
  4D56  280e           JR Z,4D66             
  4D58  3a0fc2         LD A,(C20F)           
  4D5B  fe03           CP 03                 
  4D5D  cc2f07         CALL Z,072F           
  4D60  3a59c5         LD A,(C559)           
  4D63  cd5049         CALL 4950             
L04_4D66:      ; vient de 04:4D56
  4D66  cd8a50         CALL 508A             
  4D69  cdc459         CALL 59C4             
  4D6C  fdcb1856       BIT 2,(IY+24)         ; new_grf_flgs
  4D70  ca3a2e         JP Z,2E3A             
  4D73  fdcb1196       RES 2,(IY+17)         
  4D77  c33a2e         JP 2E3A               

L04_4D7A:      ; vient de 04:4DC0, 04:655D, 04:656D
  4D7A  cd402e         CALL 2E40             
L04_4D7D:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:4DF0
  4D7D  cdc106         CALL 06C1             
  4D80  fdcb1ed6       SET 2,(IY+30)         
  4D84  fdcb0dee       SET 5,(IY+13)         ; appflags
  4D88  21400f         LD HL,0F40            
  4D8B  22afc1         LD (C1AF),HL          
  4D8E  c9             RET                   

L04_4D8F:      ; fonction 0Eh de la page 04h ; traitement d'une touche sur l'écran du graphe (descripteur 4CB6h) ; vient de 04:4E4F
  4D8F  fdcb149e       RES 3,(IY+20)         
  4D93  fdcb1e46       BIT 0,(IY+30)         
  4D97  ca174f         JP Z,4F17             
L04_4D9A:      ; vient de 04:4F5D
  4D9A  fe07           CP 07                 
  4D9C  ca935d         JP Z,5D93             
  4D9F  fe17           CP 17                 
  4DA1  c8             RET Z                 
  4DA2  fe16           CP 16                 
  4DA4  c8             RET Z                 
  4DA5  fe06           CP 06                 
  4DA7  cabb4d         JP Z,4DBB             
  4DAA  fe08           CP 08                 
  4DAC  c2462e         JP NZ,2E46            
  4DAF  cd6e30         CALL 306E             
  4DB2  280c           JR Z,4DC0             
  4DB4  cd5902         CALL 0259             
  4DB7  cd4c2e         CALL 2E4C             
  4DBA  c9             RET                   

L04_4DBB:      ; vient de 04:4DA7
  4DBB  cd6e30         CALL 306E             
  4DBE  2009           JR NZ,4DC9            
L04_4DC0:      ; vient de 04:4DB2
  4DC0  cd7a4d         CALL 4D7A             
  4DC3  cd726b         CALL 6B72             ; _GRBUFCPY
  4DC6  c3a660         JP 60A6               

L04_4DC9:      ; vient de 04:4DBE
  4DC9  cd8a3e         CALL 3E8A             
  4DCC  cd2b00         CALL 002B             
  4DCF  cd522e         CALL 2E52             
  4DD2  cd9916         CALL 1699             
  4DD5  cd4f22         CALL 224F             
  4DD8  37             SCF                   
  4DD9  cd4863         CALL 6348             
L04_4DDC:      ; vient de 04:4ED7
  4DDC  cd582e         CALL 2E58             
  4DDF  cddb21         CALL 21DB             
  4DE2  3e4f           LD A,4F               
  4DE4  fdcb1856       BIT 2,(IY+24)         ; new_grf_flgs
  4DE8  2803           JR Z,4DED             
  4DEA  3a5ac5         LD A,(C55A)           
L04_4DED:      ; vient de 04:4DE8
  4DED  3255c5         LD (C555),A           
  4DF0  cd7d4d         CALL 4D7D             
  4DF3  3a55c5         LD A,(C555)           
  4DF6  fdcb188e       RES 1,(IY+24)         ; new_grf_flgs
  4DFA  fe4f           CP 4F                 
  4DFC  2004           JR NZ,4E02            
  4DFE  fdcb18ce       SET 1,(IY+24)         ; new_grf_flgs
L04_4E02:      ; vient de 04:4DFC
  4E02  fe52           CP 52                 
  4E04  3009           JR NC,4E0F            
  4E06  cddc64         CALL 64DC             
  4E09  fdcb1196       RES 2,(IY+17)         
  4E0D  1843           JR 4E52               

L04_4E0F:      ; vient de 04:4E04
  4E0F  fdcb185e       BIT 3,(IY+24)         ; new_grf_flgs
  4E13  203d           JR NZ,4E52            
  4E15  cd4f22         CALL 224F             
  4E18  fdcb18ee       SET 5,(IY+24)         ; new_grf_flgs
  4E1C  cd524e         CALL 4E52             
  4E1F  fdcb18ae       RES 5,(IY+24)         ; new_grf_flgs
  4E23  2aa8d1         LD HL,(D1A8)          
  4E26  228dd2         LD (D28D),HL          
  4E29  cddb21         CALL 21DB             
  4E2C  3a55c5         LD A,(C555)           
  4E2F  fe81           CP 81                 
  4E31  3809           JR C,4E3C             
  4E33  fe86           CP 86                 
  4E35  3005           JR NC,4E3C            
  4E37  cd4e65         CALL 654E             
  4E3A  2016           JR NZ,4E52            
L04_4E3C:      ; vient de 04:4E31, 04:4E35
  4E3C  fdcb02c6       SET 0,(IY+2)          ; plotflags/grfmodeflags
  4E40  cddc64         CALL 64DC             
  4E43  fdcb1196       RES 2,(IY+17)         
  4E47  cd726b         CALL 6B72             ; _GRBUFCPY
  4E4A  cd0164         CALL 6401             
  4E4D  3e06           LD A,06               
  4E4F  cd8f4d         CALL 4D8F             
L04_4E52:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:4E0D, 04:4E13, 04:4E1C, 04:4E3A
  4E52  fdcb1ed6       SET 2,(IY+30)         
  4E56  210000         LD HL,0000            
  4E59  cd1300         CALL 0013             
  4E5C  ccf300         CALL Z,00F3           
  4E5F  2051           JR NZ,4EB2            
  4E61  2193c7         LD HL,C793            
  4E64  cd0201         CALL 0102             
  4E67  200b           JR NZ,4E74            
  4E69  21c5c6         LD HL,C6C5            
  4E6C  cdf800         CALL 00F8             
  4E6F  2003           JR NZ,4E74            
  4E71  2122c7         LD HL,C722            
L04_4E74:      ; vient de 04:4E67, 04:4E6F
  4E74  cd9411         CALL 1194             ; _MOV10TOOP2
  4E77  e5             PUSH HL               
  4E78  cd8c39         CALL 398C             ; _FPSUB
  4E7B  e1             POP HL                
  4E7C  110a00         LD DE,000A            
  4E7F  19             ADD HL,DE             
  4E80  cd9411         CALL 1194             ; _MOV10TOOP2
  4E83  cda439         CALL 39A4             ; _FPDIV
  4E86  cdea15         CALL 15EA             
  4E89  cd0a3a         CALL 3A0A             ; _INTGR
  4E8C  cdda3c         CALL 3CDA             ; _CONVOP1
  4E8F  eb             EX DE,HL              
  4E90  22b3ce         LD (CEB3),HL          
  4E93  cd0201         CALL 0102             
  4E96  2832           JR Z,4ECA             
  4E98  226fc5         LD (C56F),HL          
  4E9B  0193c7         LD BC,C793            
  4E9E  11a7c7         LD DE,C7A7            
  4EA1  21aac0         LD HL,C0AA            ; adresse de _OP4
  4EA4  cdfc40         CALL 40FC             
  4EA7  11b5ce         LD DE,CEB5            
  4EAA  cd9a11         CALL 119A             ; _MOVFROP1
  4EAD  2a6fc5         LD HL,(C56F)          
  4EB0  1818           JR 4ECA               

L04_4EB2:      ; vient de 04:4E5F
  4EB2  cd4f22         CALL 224F             
  4EB5  cd3b41         CALL 413B             
  4EB8  6f             LD L,A                
  4EB9  2600           LD H,00               
  4EBB  22b3ce         LD (CEB3),HL          
  4EBE  cddb21         CALL 21DB             
  4EC1  1189c0         LD DE,C089            ; adresse de _OP1
  4EC4  cd1041         CALL 4110             
  4EC7  6f             LD L,A                
  4EC8  2600           LD H,00               
L04_4ECA:      ; vient de 04:4E96, 04:4EB0
  4ECA  c3995a         JP 5A99               

  4ECD  cdda4e         CALL 4EDA             
  4ED0  cd4f22         CALL 224F             
  4ED3  fdcb18de       SET 3,(IY+24)         ; new_grf_flgs
  4ED7  c3dc4d         JP 4DDC               

L04_4EDA:      ; vient de 04:4ECD ; non atteint par le parcours
  4EDA  cdf300         CALL 00F3             
  4EDD  c4bf16         CALL NZ,16BF          
  4EE0  cdfd00         CALL 00FD             
  4EE3  c4cb16         CALL NZ,16CB          
  4EE6  cdf800         CALL 00F8             
  4EE9  c4b416         CALL NZ,16B4          
  4EEC  cd2639         CALL 3926             
  4EEF  c9             RET                   

L04_4EF0:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:4D2D, 04:4F2F, 04:5D93
  4EF0  fdcb0246       BIT 0,(IY+2)          ; plotflags/grfmodeflags
  4EF4  2818           JR Z,4F0E             
  4EF6  3a6bc5         LD A,(C56B)           
  4EF9  b7             OR A                  
  4EFA  2012           JR NZ,4F0E            
  4EFC  3a55c5         LD A,(C555)           
  4EFF  fe73           CP 73                 
  4F01  280b           JR Z,4F0E             
  4F03  fe77           CP 77                 
  4F05  2807           JR Z,4F0E             
  4F07  fe79           CP 79                 
  4F09  2803           JR Z,4F0E             
L04_4F0B:      ; vient de 04:4F13
  4F0B  f601           OR 01                 
  4F0D  c9             RET                   

L04_4F0E:      ; vient de 04:4EF4, 04:4EFA, 04:4F01, 04:4F05, 04:4F09
  4F0E  3a55c5         LD A,(C555)           
  4F11  fe2f           CP 2F                 
  4F13  28f6           JR Z,4F0B             
  4F15  af             XOR A                 
  4F16  c9             RET                   

L04_4F17:      ; vient de 04:4D97
  4F17  fdcb0246       BIT 0,(IY+2)          ; plotflags/grfmodeflags
  4F1B  2006           JR NZ,4F23            
  4F1D  2aaece         LD HL,(CEAE)          
  4F20  2256c5         LD (C556),HL          
L04_4F23:      ; vient de 04:4F1B
  4F23  fe06           CP 06                 
  4F25  caab4f         JP Z,4FAB             
  4F28  51             LD D,C                
  4F29  cb0a           RRC D                 
  4F2B  caab4f         JP Z,4FAB             
  4F2E  57             LD D,A                
  4F2F  cdf04e         CALL 4EF0             
  4F32  7a             LD A,D                
  4F33  ca7705         JP Z,0577             
  4F36  3a55c5         LD A,(C555)           
  4F39  fe2f           CP 2F                 
  4F3B  2823           JR Z,4F60             
  4F3D  2aa8d1         LD HL,(D1A8)          
  4F40  228dd2         LD (D28D),HL          
  4F43  fdcb0286       RES 0,(IY+2)          ; plotflags/grfmodeflags
  4F47  fdcb18d6       SET 2,(IY+24)         ; new_grf_flgs
  4F4B  d5             PUSH DE               
  4F4C  c5             PUSH BC               
  4F4D  f5             PUSH AF               
  4F4E  cd6959         CALL 5969             
  4F51  f1             POP AF                
  4F52  3255c5         LD (C555),A           
  4F55  325ac5         LD (C55A),A           
  4F58  cd8a50         CALL 508A             
  4F5B  c1             POP BC                
  4F5C  f1             POP AF                
  4F5D  c39a4d         JP 4D9A               

L04_4F60:      ; fonction 10h de la page 04h ; TEXT : écrit sur le graphe le caractère de la touche (4F66h), puis reprend l'affichage du curseur (501Ch) ; vient de 04:4F3B
  4F60  cd664f         CALL 4F66             
  4F63  c31c50         JP 501C               

L04_4F66:      ; TEXT : écrit le caractère A sur le graphe à la position du curseur, en petite police ; vient de 00:2F4E, 04:4F60
  4F66  79             LD A,C                
  4F67  ed4b56c5       LD BC,(C556)          
  4F6B  c5             PUSH BC               
  4F6C  f5             PUSH AF               
  4F6D  3e3f           LD A,3F               
  4F6F  91             SUB C                 
  4F70  48             LD C,B                
  4F71  47             LD B,A                
  4F72  ed437cc3       LD (C37C),BC          ; _penCol
  4F76  f1             POP AF                
  4F77  f5             PUSH AF               
  4F78  c5             PUSH BC               
  4F79  dde5           PUSH IX               
  4F7B  cddc3a         CALL 3ADC             
  4F7E  fdcb1d86       RES 0,(IY+29)         
  4F82  dde1           POP IX                
  4F84  fdcb18f6       SET 6,(IY+24)         ; textwrite (new_grf_flgs)
  4F88  c1             POP BC                
  4F89  f1             POP AF                
  4F8A  ed437cc3       LD (C37C),BC          ; _penCol
  4F8E  dde5           PUSH IX               
  4F90  cde23a         CALL 3AE2             ; _vputmap
  4F93  dde1           POP IX                
  4F95  fdcb18b6       RES 6,(IY+24)         ; textwrite (new_grf_flgs)
  4F99  3a7cc3         LD A,(C37C)           ; _penCol
  4F9C  c1             POP BC                
  4F9D  47             LD B,A                
  4F9E  3804           JR C,4FA4             
  4FA0  fe7f           CP 7F                 
  4FA2  3802           JR C,4FA6             
L04_4FA4:      ; vient de 04:4F9E
  4FA4  067e           LD B,7E               
L04_4FA6:      ; vient de 04:4FA2
  4FA6  ed4356c5       LD (C556),BC          
  4FAA  c9             RET                   

L04_4FAB:      ; vient de 00:3314, 04:4F25, 04:4F2B
  4FAB  fefe           CP FE                 
  4FAD  2003           JR NZ,4FB2            
  4FAF  3a07c0         LD A,(C007)           
L04_4FB2:      ; vient de 04:4FAD
  4FB2  fdcb149e       RES 3,(IY+20)         
  4FB6  fe05           CP 05                 
  4FB8  d2aa51         JP NC,51AA            
  4FBB  57             LD D,A                
  4FBC  3a55c5         LD A,(C555)           
  4FBF  fe4d           CP 4D                 
  4FC1  2815           JR Z,4FD8             
  4FC3  fdcb0246       BIT 0,(IY+2)          ; plotflags/grfmodeflags
  4FC7  2812           JR Z,4FDB             
  4FC9  fe05           CP 05                 
  4FCB  280b           JR Z,4FD8             
  4FCD  fe4f           CP 4F                 
  4FCF  7a             LD A,D                
  4FD0  c28a5b         JP NZ,5B8A            
  4FD3  fe03           CP 03                 
  4FD5  d28a5b         JP NC,5B8A            
L04_4FD8:      ; vient de 04:4FC1, 04:4FCB
  4FD8  cda565         CALL 65A5             
L04_4FDB:      ; vient de 04:4FC7
  4FDB  3a55c5         LD A,(C555)           
  4FDE  b7             OR A                  
  4FDF  2005           JR NZ,4FE6            
  4FE1  3e07           LD A,07               
  4FE3  3255c5         LD (C555),A           
L04_4FE6:      ; vient de 04:4FDF
  4FE6  7a             LD A,D                
  4FE7  ed4b56c5       LD BC,(C556)          
  4FEB  fe02           CP 02                 
  4FED  2805           JR Z,4FF4             
  4FEF  3009           JR NC,4FFA            
  4FF1  04             INC B                 
  4FF2  180b           JR 4FFF               

L04_4FF4:      ; vient de 04:4FED
  4FF4  05             DEC B                 
  4FF5  1808           JR 4FFF               

L04_4FF7:      ; vient de 04:4FFC
  4FF7  0d             DEC C                 
  4FF8  1805           JR 4FFF               

L04_4FFA:      ; vient de 04:4FEF
  4FFA  fe04           CP 04                 
  4FFC  28f9           JR Z,4FF7             
  4FFE  0c             INC C                 
L04_4FFF:      ; vient de 04:4FF2, 04:4FF5, 04:4FF8
  4FFF  cd2f70         CALL 702F             
  5002  383a           JR C,503E             
  5004  3a55c5         LD A,(C555)           
  5007  fe2f           CP 2F                 
  5009  2005           JR NZ,5010            
  500B  cdcb1a         CALL 1ACB             
  500E  302e           JR NC,503E            
L04_5010:      ; vient de 04:5009
  5010  ed4356c5       LD (C556),BC          
  5014  3a55c5         LD A,(C555)           
  5017  fe2d           CP 2D                 
  5019  cc2a6f         CALL Z,6F2A           
L04_501C:      ; vient de 04:4F63, 04:561C, 04:60A0
  501C  21c0c0         LD HL,C0C0            ; adresse de _OP6
  501F  cda740         CALL 40A7             
  5022  cd1300         CALL 0013             
  5025  280e           JR Z,5035             
  5027  cd0248         CALL 4802             
  502A  cd1835         CALL 3518             ; _ABS_MOVFROP1_SET_D
  502D  cdda10         CALL 10DA             ; _OP6TOOP1
  5030  cd3c32         CALL 323C             
  5033  1809           JR 503E               

L04_5035:      ; vient de 04:5025
  5035  cd5a32         CALL 325A             
  5038  cdda10         CALL 10DA             ; _OP6TOOP1
  503B  cd4e32         CALL 324E             
L04_503E:      ; vient de 04:5002, 04:500E, 04:5033, 04:56FC, 04:5777
  503E  cd0865         CALL 6508             
L04_5041:      ; vient de 04:5BFC, 04:5D37, 04:5EAC
  5041  2a56c5         LD HL,(C556)          
  5044  22aece         LD (CEAE),HL          
L04_5047:      ; 13 références
  5047  cd0164         CALL 6401             
  504A  fdcb1156       BIT 2,(IY+17)         
  504E  c0             RET NZ                
L04_504F:      ; affichage sous le graphe selon l'opération en cours (C555h) ; vient de 00:3E30, 04:6C0F
  504F  3a55c5         LD A,(C555)           
  5052  b7             OR A                  
  5053  c8             RET Z                 
  5054  fe4d           CP 4D                 
  5056  c8             RET Z                 
  5057  fe2f           CP 2F                 
  5059  2005           JR NZ,5060            
  505B  fdcb1ed6       SET 2,(IY+30)         
  505F  c9             RET                   

L04_5060:      ; vient de 04:5059
  5060  fe05           CP 05                 
  5062  caa751         JP Z,51A7             
  5065  fdcb0246       BIT 0,(IY+2)          ; plotflags/grfmodeflags
  5069  caf050         JP Z,50F0             
  506C  3a6bc5         LD A,(C56B)           
  506F  b7             OR A                  
  5070  2811           JR Z,5083             
  5072  cd642e         CALL 2E64             
  5075  fdcb0466       BIT 4,(IY+4)          ; grfnocoord (grfdbflags)
  5079  200f           JR NZ,508A            
  507B  3a55c5         LD A,(C555)           
  507E  fe89           CP 89                 
  5080  3008           JR NC,508A            
  5082  c9             RET                   

L04_5083:      ; vient de 04:5070
  5083  3a59c5         LD A,(C559)           
  5086  b7             OR A                  
  5087  c45049         CALL NZ,4950          
L04_508A:      ; vient de 04:4D66, 04:4F58, 04:5079, 04:5080
  508A  3a55c5         LD A,(C555)           
  508D  fe6f           CP 6F                 
  508F  ca0c4a         JP Z,4A0C             
  5092  fe71           CP 71                 
  5094  ca114a         JP Z,4A11             
  5097  fe53           CP 53                 
  5099  2814           JR Z,50AF             
  509B  fe77           CP 77                 
  509D  cafd49         JP Z,49FD             
  50A0  fe79           CP 79                 
  50A2  ca024a         JP Z,4A02             
  50A5  fe7b           CP 7B                 
  50A7  2817           JR Z,50C0             
  50A9  fe55           CP 55                 
  50AB  281c           JR Z,50C9             
  50AD  fe5f           CP 5F                 
L04_50AF:      ; 6 références
  50AF  caf849         JP Z,49F8             
  50B2  fe89           CP 89                 
  50B4  28f9           JR Z,50AF             
  50B6  fe8b           CP 8B                 
  50B8  280f           JR Z,50C9             
  50BA  fe61           CP 61                 
  50BC  280b           JR Z,50C9             
  50BE  fe63           CP 63                 
L04_50C0:      ; vient de 04:50A7, 04:50CE, 04:50DA, 04:50EE
  50C0  ca164a         JP Z,4A16             
  50C3  fe59           CP 59                 
  50C5  28e8           JR Z,50AF             
  50C7  fe5b           CP 5B                 
L04_50C9:      ; 6 références
  50C9  ca074a         JP Z,4A07             
  50CC  fe5d           CP 5D                 
  50CE  28f0           JR Z,50C0             
  50D0  fe65           CP 65                 
  50D2  28db           JR Z,50AF             
  50D4  fe67           CP 67                 
  50D6  28f1           JR Z,50C9             
  50D8  fe69           CP 69                 
  50DA  28e4           JR Z,50C0             
  50DC  fe6b           CP 6B                 
  50DE  28cf           JR Z,50AF             
  50E0  fe6d           CP 6D                 
  50E2  28e5           JR Z,50C9             
  50E4  fe7d           CP 7D                 
  50E6  28c7           JR Z,50AF             
  50E8  fe7f           CP 7F                 
  50EA  28dd           JR Z,50C9             
  50EC  fe57           CP 57                 
  50EE  28d0           JR Z,50C0             
L04_50F0:      ; choisit les coordonnées à afficher selon le mode et le format RectGC ou PolarGC ; vient de 04:5069
  50F0  fdcb1e96       RES 2,(IY+30)         
  50F4  fdcb1e9e       RES 3,(IY+30)         
  50F8  fdcb1e46       BIT 0,(IY+30)         
  50FC  c0             RET NZ                
  50FD  fdcb1ed6       SET 2,(IY+30)         
  5101  cd1300         CALL 0013             
  5104  c28d48         JP NZ,488D            
  5107  fe33           CP 33                 
  5109  cab04a         JP Z,4AB0             
  510C  fe4f           CP 4F                 
  510E  ca1651         JP Z,5116             
  5111  fdcb0466       BIT 4,(IY+4)          ; grfnocoord (grfdbflags)
  5115  c0             RET NZ                
L04_5116:      ; vient de 04:510E
  5116  cdf800         CALL 00F8             
  5119  2810           JR Z,512B             
  511B  fdcb0246       BIT 0,(IY+2)          ; plotflags/grfmodeflags
  511F  280a           JR Z,512B             
  5121  fdcb045e       BIT 3,(IY+4)          ; grfpolar (grfdbflags)
  5125  c28848         JP NZ,4888            
  5128  c37d48         JP 487D               

L04_512B:      ; vient de 04:5119, 04:511F
  512B  fdcb045e       BIT 3,(IY+4)          ; grfpolar (grfdbflags)
  512F  ca9551         JP Z,5195             
  5132  fdcb0376       BIT 6,(IY+3)          ; graphflags
  5136  c29551         JP NZ,5195            
  5139  fdcb037e       BIT 7,(IY+3)          ; graphflags
  513D  c29551         JP NZ,5195            
  5140  219551         LD HL,5195            
  5143  cd410f         CALL 0F41             
  5146  cdba16         CALL 16BA             
  5149  d7             RST 10                
  514A  3808           JR C,5154             
  514C  cb76           BIT 6,(HL)            
  514E  c2900e         JP NZ,0E90            
  5151  cd6c38         CALL 386C             
L04_5154:      ; vient de 04:514A
  5154  cdb416         CALL 16B4             
  5157  d7             RST 10                
  5158  3808           JR C,5162             
  515A  cb76           BIT 6,(HL)            
  515C  c2900e         JP NZ,0E90            
  515F  cd6c38         CALL 386C             
L04_5162:      ; vient de 04:5158
  5162  cde033         CALL 33E0             ; _RCLY
  5165  cf             RST 08                
  5166  cdda33         CALL 33DA             ; _RCLX
  5169  cde837         CALL 37E8             
  516C  cd1216         CALL 1612             
  516F  cd670f         CALL 0F67             
  5172  2189c0         LD HL,C089            ; adresse de _OP1
  5175  cb86           RES 0,(HL)            
  5177  2194c0         LD HL,C094            ; adresse de _OP2
  517A  cb86           RES 0,(HL)            
  517C  cd4a22         CALL 224A             
  517F  cd4832         CALL 3248             
  5182  cddb21         CALL 21DB             
  5185  cd4232         CALL 3242             
  5188  fdcb0246       BIT 0,(IY+2)          ; plotflags/grfmodeflags
  518C  c4fd00         CALL NZ,00FD          
  518F  c28548         JP NZ,4885            
  5192  c38848         JP 4888               

L04_5195:      ; reprise après une erreur, filet posé en 04:5140 ; vient de 04:512F, 04:5136, 04:513D
  5195  fdcb0246       BIT 0,(IY+2)          ; plotflags/grfmodeflags
  5199  280c           JR Z,51A7             
  519B  cd0201         CALL 0102             
  519E  c22b4b         JP NZ,4B2B            
  51A1  cdfd00         CALL 00FD             
  51A4  c26b48         JP NZ,486B            
L04_51A7:      ; vient de 04:5062, 04:5199
  51A7  c36e48         JP 486E               

L04_51AA:      ; vient de 04:4FB8
  51AA  fe06           CP 06                 
  51AC  c27a57         JP NZ,577A            
  51AF  fdcb0246       BIT 0,(IY+2)          ; plotflags/grfmodeflags
  51B3  cae455         JP Z,55E4             
  51B6  3a55c5         LD A,(C555)           
  51B9  fe51           CP 51                 
  51BB  cab455         JP Z,55B4             
  51BE  fe77           CP 77                 
  51C0  201f           JR NZ,51E1            
  51C2  cd4e65         CALL 654E             
  51C5  3a59c5         LD A,(C559)           
  51C8  3290c0         LD (C090),A           ; _OP1+7
  51CB  2aaad1         LD HL,(D1AA)          
  51CE  228ec0         LD (C08E),HL          ; _OP1+5
  51D1  2aacd1         LD HL,(D1AC)          
  51D4  228cc0         LD (C08C),HL          ; _OP1M
  51D7  3e79           LD A,79               
  51D9  cd2863         CALL 6328             
  51DC  3e04           LD A,04               
  51DE  c38a5b         JP 5B8A               

L04_51E1:      ; vient de 04:51C0
  51E1  fe79           CP 79                 
  51E3  c22052         JP NZ,5220            
  51E6  cd4e65         CALL 654E             
  51E9  c24750         JP NZ,5047            
  51EC  21a4c6         LD HL,C6A4            
  51EF  e7             RST 20                
  51F0  2159c5         LD HL,C559            
  51F3  3a90c0         LD A,(C090)           ; _OP1+7
  51F6  be             CP (HL)               
  51F7  200b           JR NZ,5204            
  51F9  2aaad1         LD HL,(D1AA)          
  51FC  ed5b8ec0       LD DE,(C08E)          ; _OP1+5
  5200  ed52           SBC HL,DE             
  5202  2819           JR Z,521D             
L04_5204:      ; vient de 04:51F7
  5204  2a56c5         LD HL,(C556)          
  5207  fdcb0356       BIT 2,(IY+3)          ; graphcursor (graphflags)
  520B  2002           JR NZ,520F            
  520D  cbfd           SET 7,L               
L04_520F:      ; vient de 04:520B
  520F  2289c0         LD (C089),HL          ; _OP1
  5212  11a4c6         LD DE,C6A4            
  5215  cd9a11         CALL 119A             ; _MOVFROP1
  5218  3e7b           LD A,7B               
  521A  3255c5         LD (C555),A           
L04_521D:      ; vient de 04:5202
  521D  c34750         JP 5047               

L04_5220:      ; vient de 04:51E3
  5220  fe7b           CP 7B                 
  5222  c2b252         JP NZ,52B2            
  5225  cdbe4b         CALL 4BBE             
  5228  cd4e65         CALL 654E             
  522B  21a4c6         LD HL,C6A4            
  522E  e7             RST 20                
  522F  2e16           LD L,16               
  5231  3a59c5         LD A,(C559)           
  5234  fe0a           CP 0A                 
  5236  3801           JR C,5239             
  5238  2c             INC L                 
L04_5239:      ; vient de 04:5236
  5239  3a90c0         LD A,(C090)           ; _OP1+7
  523C  cdaf66         CALL 66AF             
  523F  21a4c6         LD HL,C6A4            
  5242  e7             RST 20                
  5243  26fe           LD H,FE               
  5245  2e3d           LD L,3D               
  5247  228ac0         LD (C08A),HL          ; _OP1EXPM
  524A  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  524D  af             XOR A                 
  524E  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  5251  210600         LD HL,0006            
  5254  cd3638         CALL 3836             
  5257  3a90c0         LD A,(C090)           ; _OP1+7
  525A  cdd066         CALL 66D0             
  525D  2aaad1         LD HL,(D1AA)          
  5260  228ec0         LD (C08E),HL          ; _OP1+5
  5263  2aacd1         LD HL,(D1AC)          
  5266  228cc0         LD (C08C),HL          ; _OP1M
  5269  26fe           LD H,FE               
  526B  2e3d           LD L,3D               
  526D  228ac0         LD (C08A),HL          ; _OP1EXPM
  5270  3e61           LD A,61               
  5272  2189c0         LD HL,C089            ; adresse de _OP1
  5275  77             LD (HL),A             
  5276  af             XOR A                 
  5277  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  527A  210700         LD HL,0007            
  527D  cd3638         CALL 3836             
  5280  cdcd66         CALL 66CD             
  5283  cddf10         CALL 10DF             ; _OP4TOOP1
  5286  cd4f22         CALL 224F             
  5289  cd4f22         CALL 224F             
  528C  2a93d2         LD HL,(D293)          
  528F  e5             PUSH HL               
  5290  3e05           LD A,05               
  5292  3255c5         LD (C555),A           
  5295  cd0865         CALL 6508             
  5298  cdbf16         CALL 16BF             
  529B  cd4f22         CALL 224F             
  529E  cd6a2e         CALL 2E6A             
  52A1  cddb21         CALL 21DB             
  52A4  d7             RST 10                
  52A5  3802           JR C,52A9             
  52A7  cbfe           SET 7,(HL)            
L04_52A9:      ; vient de 04:52A5
  52A9  cdda33         CALL 33DA             ; _RCLX
  52AC  cde663         CALL 63E6             
  52AF  c3ab49         JP 49AB               

L04_52B2:      ; ARC : premier point gardé en C6AEh ; vient de 04:5222
  52B2  fe7d           CP 7D                 
  52B4  2014           JR NZ,52CA            
  52B6  cd4e65         CALL 654E             
  52B9  cd702e         CALL 2E70             
  52BC  cd2639         CALL 3926             
  52BF  11aec6         LD DE,C6AE            
  52C2  cd9a11         CALL 119A             ; _MOVFROP1
  52C5  3e7f           LD A,7F               
  52C7  c35153         JP 5351               

L04_52CA:      ; vient de 04:52B4
  52CA  fe7f           CP 7F                 
  52CC  2068           JR NZ,5336            
  52CE  cdbe4b         CALL 4BBE             
  52D1  cd4e65         CALL 654E             
  52D4  2aacc6         LD HL,(C6AC)          
  52D7  e5             PUSH HL               
  52D8  2a93d2         LD HL,(D293)          
  52DB  e5             PUSH HL               
  52DC  cdf300         CALL 00F3             
  52DF  2835           JR Z,5316             
  52E1  cdaa66         CALL 66AA             
  52E4  cdcd66         CALL 66CD             
  52E7  21aec6         LD HL,C6AE            
  52EA  119fc0         LD DE,C09F            ; adresse de _OP3
  52ED  cd2611         CALL 1126             ; _MOV10B
  52F0  cd4022         CALL 2240             
  52F3  cdbf16         CALL 16BF             
  52F6  cd4f22         CALL 224F             
  52F9  cd4522         CALL 2245             
  52FC  cdda33         CALL 33DA             ; _RCLX
  52FF  cd6038         CALL 3860             
L04_5302:      ; vient de 04:5334
  5302  fdcb0356       BIT 2,(IY+3)          ; graphcursor (graphflags)
  5306  2005           JR NZ,530D            
  5308  2156c5         LD HL,C556            
  530B  cbfe           SET 7,(HL)            
L04_530D:      ; vient de 04:5306
  530D  212725         LD HL,2527            
  5310  cdce63         CALL 63CE             
  5313  c3a453         JP 53A4               

L04_5316:      ; vient de 04:52DF
  5316  21aec6         LD HL,C6AE            
  5319  cd9411         CALL 1194             ; _MOV10TOOP2
  531C  cd4a22         CALL 224A             
  531F  cd702e         CALL 2E70             
  5322  cd2639         CALL 3926             
  5325  df             RST 18                
  5326  cdbb70         CALL 70BB             
  5329  cdf800         CALL 00F8             
  532C  f5             PUSH AF               
  532D  c40836         CALL NZ,3608          
  5330  f1             POP AF                
  5331  cc0236         CALL Z,3602           
  5334  18cc           JR 5302               

L04_5336:      ; DIST : premier point gardé (x en C6AEh, y en C8D6h) ; vient de 04:52CC
  5336  fe6b           CP 6B                 
  5338  2028           JR NZ,5362            
  533A  cd4865         CALL 6548             
  533D  cde033         CALL 33E0             ; _RCLY
  5340  11d6c8         LD DE,C8D6            
  5343  cd9a11         CALL 119A             ; _MOVFROP1
  5346  cdda33         CALL 33DA             ; _RCLX
  5349  11aec6         LD DE,C6AE            
  534C  cd9a11         CALL 119A             ; _MOVFROP1
  534F  3e6d           LD A,6D               
L04_5351:      ; vient de 04:52C7
  5351  cd4f22         CALL 224F             
  5354  cd2863         CALL 6328             
  5357  cddb21         CALL 21DB             
  535A  fdcb1856       BIT 2,(IY+24)         ; new_grf_flgs
  535E  c0             RET NZ                
  535F  c34750         JP 5047               

L04_5362:      ; vient de 04:5338
  5362  fe6d           CP 6D                 
  5364  2054           JR NZ,53BA            
  5366  cdbe4b         CALL 4BBE             
  5369  cd4865         CALL 6548             
  536C  21a4c6         LD HL,C6A4            
  536F  e7             RST 20                
  5370  2a91c0         LD HL,(C091)          ; _OP1+8
  5373  e5             PUSH HL               
  5374  2a93d2         LD HL,(D293)          
  5377  e5             PUSH HL               
  5378  cde033         CALL 33E0             ; _RCLY
  537B  21d6c8         LD HL,C8D6            
  537E  cd9411         CALL 1194             ; _MOV10TOOP2
  5381  cd8c39         CALL 398C             ; _FPSUB
  5384  cd7e10         CALL 107E             ; _OP1TOOP4
  5387  cdda33         CALL 33DA             ; _RCLX
  538A  21aec6         LD HL,C6AE            
  538D  cd9411         CALL 1194             ; _MOV10TOOP2
  5390  cd8c39         CALL 398C             ; _FPSUB
  5393  cd9010         CALL 1090             ; _OP4TOOP2
  5396  cd2e3a         CALL 3A2E             
  5399  217d25         LD HL,257D            
  539C  cdce63         CALL 63CE             
  539F  d1             POP DE                
  53A0  d5             PUSH DE               
  53A1  cdb36b         CALL 6BB3             
L04_53A4:      ; vient de 04:5313
  53A4  2a56c5         LD HL,(C556)          
  53A7  e3             EX (SP),HL            
  53A8  cdac53         CALL 53AC             
  53AB  e1             POP HL                
L04_53AC:      ; affiche « dy/dx= » ; vient de 04:53A8
  53AC  2256c5         LD (C556),HL          
  53AF  3e06           LD A,06               
  53B1  cdcb6c         CALL 6CCB             
  53B4  2156c5         LD HL,C556            
  53B7  cbbe           RES 7,(HL)            
  53B9  c9             RET                   

L04_53BA:      ; TANLN : tangente au point courant ; vient de 04:5364
  53BA  fe87           CP 87                 
  53BC  203f           JR NZ,53FD            
  53BE  cdbe4b         CALL 4BBE             
  53C1  cd4e65         CALL 654E             
  53C4  fdcb0356       BIT 2,(IY+3)          ; graphcursor (graphflags)
  53C8  f5             PUSH AF               
  53C9  2a56c5         LD HL,(C556)          
  53CC  e5             PUSH HL               
  53CD  cd4142         CALL 4241             
  53D0  e1             POP HL                
  53D1  2256c5         LD (C556),HL          
  53D4  cdd10f         CALL 0FD1             
  53D7  200e           JR NZ,53E7            
  53D9  cd1216         CALL 1612             
  53DC  cd1e3e         CALL 3E1E             
  53DF  cd8949         CALL 4989             
L04_53E2:      ; vient de 04:53FB
  53E2  cd0164         CALL 6401             
  53E5  1866           JR 544D               

L04_53E7:      ; vient de 04:53D7
  53E7  219d25         LD HL,259D            
  53EA  cd1448         CALL 4814             
  53ED  fdcb05ce       SET 1,(IY+5)          ; textEraseBelow (textflags)
  53F1  cdde49         CALL 49DE             
  53F4  cde83a         CALL 3AE8             ; _vputs
  53F7  fdcb058e       RES 1,(IY+5)          ; textEraseBelow (textflags)
  53FB  18e5           JR 53E2               

L04_53FD:      ; vient de 04:53BC
  53FD  fe81           CP 81                 
  53FF  280d           JR Z,540E             
  5401  fe85           CP 85                 
  5403  2809           JR Z,540E             
  5405  fe83           CP 83                 
  5407  2805           JR Z,540E             
  5409  fe75           CP 75                 
  540B  c29354         JP NZ,5493            
L04_540E:      ; vient de 04:53FF, 04:5403, 04:5407
  540E  cdbe4b         CALL 4BBE             
  5411  cd4e65         CALL 654E             
  5414  fdcb0356       BIT 2,(IY+3)          ; graphcursor (graphflags)
  5418  f5             PUSH AF               
  5419  2a93d2         LD HL,(D293)          
  541C  e5             PUSH HL               
  541D  cdbb70         CALL 70BB             
  5420  3a55c5         LD A,(C555)           
  5423  cdf300         CALL 00F3             
  5426  2031           JR NZ,5459            
  5428  cdf800         CALL 00F8             
  542B  2031           JR NZ,545E            
  542D  fe75           CP 75                 
  542F  2041           JR NZ,5472            
  5431  3e79           LD A,79               
  5433  328bc0         LD (C08B),A           ; _OP1EXPL
  5436  cd4f22         CALL 224F             
  5439  3e78           LD A,78               
  543B  328bc0         LD (C08B),A           ; _OP1EXPL
  543E  cdc635         CALL 35C6             
L04_5441:      ; vient de 04:545C, 04:5468
  5441  219d25         LD HL,259D            
L04_5444:      ; vient de 04:5470, 04:5481, 04:5489
  5444  cdd10f         CALL 0FD1             
  5447  c29c0e         JP NZ,0E9C            
  544A  cdce63         CALL 63CE             
L04_544D:      ; vient de 04:53E5
  544D  f1             POP AF                
  544E  c8             RET Z                 
  544F  fdcb03d6       SET 2,(IY+3)          ; graphcursor (graphflags)
  5453  3e4d           LD A,4D               
  5455  3255c5         LD (C555),A           
  5458  c9             RET                   

L04_5459:      ; vient de 04:5426
  5459  cdae35         CALL 35AE             
  545C  18e3           JR 5441               

L04_545E:      ; vient de 04:542B
  545E  fe81           CP 81                 
  5460  2808           JR Z,546A             
  5462  cdc035         CALL 35C0             
  5465  cda439         CALL 39A4             ; _FPDIV
  5468  18d7           JR 5441               

L04_546A:      ; vient de 04:5460
  546A  cdb435         CALL 35B4             
  546D  218825         LD HL,2588            
  5470  18d2           JR 5444               

L04_5472:      ; vient de 04:542F
  5472  fe85           CP 85                 
  5474  280d           JR Z,5483             
  5476  3e79           LD A,79               
  5478  328bc0         LD (C08B),A           ; _OP1EXPL
  547B  cdba35         CALL 35BA             
  547E  219625         LD HL,2596            
  5481  18c1           JR 5444               

L04_5483:      ; vient de 04:5474
  5483  cdba35         CALL 35BA             
  5486  218f25         LD HL,258F            
  5489  18b9           JR 5444               

L04_548B:      ; MATH : abscisse du curseur rangée dans upper (C6AEh), opération suivante (+2) ; vient de 04:54C0, 04:54C4, 04:54D0, 04:54D8
  548B  cdda33         CALL 33DA             ; _RCLX
  548E  11aec6         LD DE,C6AE            
  5491  1811           JR 54A4               

L04_5493:      ; vient de 04:540B
  5493  fe89           CP 89                 
  5495  2807           JR Z,549E             
  5497  fe8b           CP 8B                 
  5499  c8             RET Z                 
  549A  fe53           CP 53                 
  549C  201c           JR NZ,54BA            
L04_549E:      ; MATH : abscisse du curseur rangée dans lower (C6A4h), opération suivante (+2) ; 6 références
  549E  cdda33         CALL 33DA             ; _RCLX
  54A1  11a4c6         LD DE,C6A4            
L04_54A4:      ; vient de 04:5491
  54A4  cd9a11         CALL 119A             ; _MOVFROP1
  54A7  3a55c5         LD A,(C555)           
  54AA  c602           ADD A,02              
  54AC  3255c5         LD (C555),A           
  54AF  fdcb1856       BIT 2,(IY+24)         ; new_grf_flgs
  54B3  c0             RET NZ                
  54B4  cd726b         CALL 6B72             ; _GRBUFCPY
  54B7  c34750         JP 5047               

L04_54BA:      ; vient de 04:549C
  54BA  fe65           CP 65                 
  54BC  28e0           JR Z,549E             
  54BE  fe67           CP 67                 
  54C0  28c9           JR Z,548B             
  54C2  fe55           CP 55                 
  54C4  28c5           JR Z,548B             
  54C6  fe6f           CP 6F                 
  54C8  28d4           JR Z,549E             
  54CA  fe5f           CP 5F                 
  54CC  28d0           JR Z,549E             
  54CE  fe61           CP 61                 
  54D0  28b9           JR Z,548B             
  54D2  fe59           CP 59                 
  54D4  28c8           JR Z,549E             
  54D6  fe5b           CP 5B                 
  54D8  28b1           JR Z,548B             
  54DA  fe6f           CP 6F                 
  54DC  28c0           JR Z,549E             
  54DE  57             LD D,A                
  54DF  3e05           LD A,05               
  54E1  3255c5         LD (C555),A           
  54E4  cd0865         CALL 6508             
  54E7  7a             LD A,D                
  54E8  fe69           CP 69                 
  54EA  286a           JR Z,5556             
  54EC  fe63           CP 63                 
  54EE  2814           JR Z,5504             
  54F0  fe5d           CP 5D                 
  54F2  2823           JR Z,5517             
  54F4  fe73           CP 73                 
  54F6  2832           JR Z,552A             
  54F8  fe57           CP 57                 
  54FA  2879           JR Z,5575             
  54FC  fe71           CP 71                 
  54FE  ca9455         JP Z,5594             
  5501  c3a565         JP 65A5               

L04_5504:      ; vient de 04:54EE
  5504  cdbe4b         CALL 4BBE             
  5507  2a93d2         LD HL,(D293)          
  550A  e5             PUSH HL               
  550B  cdbb70         CALL 70BB             
  550E  cd762e         CALL 2E76             
  5511  cde663         CALL 63E6             
  5514  c3b549         JP 49B5               

L04_5517:      ; vient de 04:54F2
  5517  cdbe4b         CALL 4BBE             
  551A  2a93d2         LD HL,(D293)          
  551D  e5             PUSH HL               
  551E  cdbb70         CALL 70BB             
  5521  cd7c2e         CALL 2E7C             
  5524  cde663         CALL 63E6             
  5527  c3b049         JP 49B0               

L04_552A:      ; YICPT : équation évaluée en x = 0, erreur DOMAIN sans valeur ; vient de 04:54F6
  552A  2a93d2         LD HL,(D293)          
  552D  e5             PUSH HL               
  552E  cd2112         CALL 1221             ; _OP1SET0
  5531  cd8064         CALL 6480             
  5534  326fc5         LD (C56F),A           
  5537  cdbe31         CALL 31BE             
  553A  cd8a5d         CALL 5D8A             
  553D  cd0b00         CALL 000B             
  5540  ca9c0e         JP Z,0E9C             
  5543  cd2364         CALL 6423             
  5546  cde033         CALL 33E0             ; _RCLY
  5549  cd1e3e         CALL 3E1E             
  554C  e1             POP HL                
  554D  2293d2         LD (D293),HL          
  5550  cd0164         CALL 6401             
  5553  c3a649         JP 49A6               

L04_5556:      ; vient de 04:54EA
  5556  cdbe4b         CALL 4BBE             
  5559  2a93d2         LD HL,(D293)          
  555C  e5             PUSH HL               
  555D  cd9b66         CALL 669B             
  5560  cdaa66         CALL 66AA             
  5563  cdcd66         CALL 66CD             
  5566  cddf10         CALL 10DF             ; _OP4TOOP1
  5569  cda835         CALL 35A8             
  556C  cdda33         CALL 33DA             ; _RCLX
  556F  cde663         CALL 63E6             
  5572  c3a149         JP 49A1               

L04_5575:      ; ROOT : solveur entre lower et upper, estimation au curseur ; vient de 04:54FA
  5575  cdbe4b         CALL 4BBE             
  5578  2a93d2         LD HL,(D293)          
  557B  e5             PUSH HL               
  557C  cdbb70         CALL 70BB             
L04_557F:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h)
  557F  cd4f22         CALL 224F             
  5582  cdbf16         CALL 16BF             
  5585  cd4f22         CALL 224F             
  5588  cda235         CALL 35A2             
  558B  cdda33         CALL 33DA             ; _RCLX
  558E  cde663         CALL 63E6             
  5591  c3ba49         JP 49BA               

L04_5594:      ; ∫f(x) : upper au curseur, intégrale (05:705Eh), résultat après ∫f(x)= ; vient de 04:54FE
  5594  cdbe4b         CALL 4BBE             
  5597  2a93d2         LD HL,(D293)          
  559A  e5             PUSH HL               
  559B  cdda33         CALL 33DA             ; _RCLX
  559E  11aec6         LD DE,C6AE            
  55A1  cd9a11         CALL 119A             ; _MOVFROP1
  55A4  cd726b         CALL 6B72             ; _GRBUFCPY
  55A7  cd0164         CALL 6401             
  55AA  cd822e         CALL 2E82             
  55AD  213d28         LD HL,283D            
  55B0  cdce63         CALL 63CE             
  55B3  c9             RET                   

L04_55B4:      ; ENTER pendant la trace : recentre la fenêtre sur le point (zoom de facteur 1) ; vient de 04:51BB
  55B4  fdcb0376       BIT 6,(IY+3)          ; graphflags
  55B8  c2935d         JP NZ,5D93            
  55BB  fdcb037e       BIT 7,(IY+3)          ; graphflags
  55BF  c2935d         JP NZ,5D93            
  55C2  21c0c0         LD HL,C0C0            ; adresse de _OP6
  55C5  cdf211         CALL 11F2             
  55C8  212a6a         LD HL,6A2A            
  55CB  cd410f         CALL 0F41             
  55CE  af             XOR A                 
  55CF  21c0c0         LD HL,C0C0            ; adresse de _OP6
  55D2  11c0c0         LD DE,C0C0            ; adresse de _OP6
  55D5  cd0d67         CALL 670D             
  55D8  cd670f         CALL 0F67             
  55DB  cd964c         CALL 4C96             
L04_55DE:      ; vient de 04:5712, 04:575C
  55DE  cd1663         CALL 6316             
  55E1  c3a658         JP 58A6               

L04_55E4:      ; ENTER pendant une opération au curseur : action ou étape suivante selon C555h (dessins, BOX, ZINT, zooms par facteur) ; vient de 04:51B3
  55E4  3a55c5         LD A,(C555)           
  55E7  fe33           CP 33                 
  55E9  2057           JR NZ,5642            
  55EB  3a10c8         LD A,(C810)           
  55EE  f5             PUSH AF               
  55EF  213456         LD HL,5634            
  55F2  cd410f         CALL 0F41             
  55F5  cddc64         CALL 64DC             
  55F8  fdcb1196       RES 2,(IY+17)         
  55FC  cd726b         CALL 6B72             ; _GRBUFCPY
  55FF  cd0164         CALL 6401             
  5602  fdcb1cc6       SET 0,(IY+28)         
  5606  fdcb028e       RES 1,(IY+2)          ; plotloc (plotflags/grfmodeflags)
  560A  cdc434         CALL 34C4             
  560D  cd670f         CALL 0F67             
  5610  f1             POP AF                
  5611  3210c8         LD (C810),A           
L04_5614:      ; vient de 04:563D
  5614  fdcb1c86       RES 0,(IY+28)         
  5618  ed4b56c5       LD BC,(C556)          
  561C  c31c50         JP 501C               

  561F  3a3ed1         LD A,(D13E)           
  5622  f5             PUSH AF               
  5623  fe06           CP 06                 
  5625  cc2f07         CALL Z,072F           
  5628  cda565         CALL 65A5             
  562B  f1             POP AF                
  562C  fe08           CP 08                 
  562E  cc2f07         CALL Z,072F           
  5631  c3964c         JP 4C96               

L04_5634:      ; reprise après une erreur, filet posé en 04:55EF
  5634  e67f           AND 7F                
  5636  fe06           CP 06                 
  5638  c1             POP BC                
  5639  78             LD A,B                
  563A  3210c8         LD (C810),A           
  563D  28d5           JR Z,5614             
  563F  c3160f         JP 0F16               

L04_5642:      ; vient de 04:55E9
  5642  fe1d           CP 1D                 
  5644  200f           JR NZ,5655            
  5646  ed4b56c5       LD BC,(C556)          
  564A  ed5b58c5       LD DE,(C558)          
  564E  cd126e         CALL 6E12             
  5651  3e1b           LD A,1B               
  5653  1809           JR 565E               

L04_5655:      ; vient de 04:5644
  5655  fe27           CP 27                 
  5657  2008           JR NZ,5661            
  5659  cdc546         CALL 46C5             
  565C  3e25           LD A,25               
L04_565E:      ; vient de 04:5653, 04:56B6
  565E  c37960         JP 6079               

L04_5661:      ; vient de 04:5657
  5661  fe0f           CP 0F                 
  5663  2804           JR Z,5669             
  5665  fe11           CP 11                 
  5667  201c           JR NZ,5685            
L04_5669:      ; vient de 04:5663
  5669  212a6a         LD HL,6A2A            
  566C  cd410f         CALL 0F41             
  566F  f5             PUSH AF               
  5670  21c0c0         LD HL,C0C0            ; adresse de _OP6
  5673  cdf211         CALL 11F2             
  5676  f1             POP AF                
  5677  2133c6         LD HL,C633            
  567A  11c0c0         LD DE,C0C0            ; adresse de _OP6
  567D  fe11           CP 11                 
  567F  2822           JR Z,56A3             
  5681  eb             EX DE,HL              
  5682  b7             OR A                  
  5683  181b           JR 56A0               

L04_5685:      ; vient de 04:5667
  5685  fe0b           CP 0B                 
  5687  2009           JR NZ,5692            
  5689  212a6a         LD HL,6A2A            
  568C  cd410f         CALL 0F41             
  568F  37             SCF                   
  5690  180b           JR 569D               

L04_5692:      ; vient de 04:5687
  5692  fe0d           CP 0D                 
  5694  2025           JR NZ,56BB            
  5696  212a6a         LD HL,6A2A            
  5699  cd410f         CALL 0F41             
  569C  b7             OR A                  
L04_569D:      ; vient de 04:5690
  569D  2133c6         LD HL,C633            
L04_56A0:      ; vient de 04:5683
  56A0  1129c6         LD DE,C629            
L04_56A3:      ; vient de 04:567F
  56A3  cd0d67         CALL 670D             
  56A6  cd670f         CALL 0F67             
  56A9  3a55c5         LD A,(C555)           
  56AC  cdcc00         CALL 00CC             
  56AF  cd1671         CALL 7116             
  56B2  fdcb0346       BIT 0,(IY+3)          ; graphdraw (graphflags)
  56B6  28a6           JR Z,565E             
  56B8  c3935d         JP 5D93               

L04_56BB:      ; vient de 04:5694
  56BB  fe29           CP 29                 
  56BD  2005           JR NZ,56C4            
  56BF  cd096e         CALL 6E09             
  56C2  1838           JR 56FC               

L04_56C4:      ; vient de 04:56BD
  56C4  fe31           CP 31                 
  56C6  2005           JR NZ,56CD            
  56C8  cdfe6d         CALL 6DFE             
  56CB  182f           JR 56FC               

L04_56CD:      ; vient de 04:56C6
  56CD  fe2b           CP 2B                 
  56CF  2009           JR NZ,56DA            
  56D1  3e2d           LD A,2D               
  56D3  3255c5         LD (C555),A           
  56D6  1601           LD D,01               
  56D8  181b           JR 56F5               

L04_56DA:      ; vient de 04:56CF
  56DA  fe2d           CP 2D                 
  56DC  2007           JR NZ,56E5            
  56DE  3e2b           LD A,2B               
  56E0  3255c5         LD (C555),A           
  56E3  1817           JR 56FC               

L04_56E5:      ; vient de 04:56DC
  56E5  1600           LD D,00               
  56E7  fe21           CP 21                 
  56E9  280a           JR Z,56F5             
  56EB  14             INC D                 
  56EC  fe1f           CP 1F                 
  56EE  2805           JR Z,56F5             
  56F0  14             INC D                 
  56F1  fe23           CP 23                 
  56F3  200a           JR NZ,56FF            
L04_56F5:      ; vient de 04:56D8, 04:56E9, 04:56EE
  56F5  ed4b56c5       LD BC,(C556)          
  56F9  cd2c6f         CALL 6F2C             ; _IPoint
L04_56FC:      ; vient de 04:56C2, 04:56CB, 04:56E3
  56FC  c33e50         JP 503E               

L04_56FF:      ; vient de 04:56F3
  56FF  fe15           CP 15                 
  5701  2012           JR NZ,5715            
  5703  cda565         CALL 65A5             
  5706  cdda33         CALL 33DA             ; _RCLX
  5709  cd1611         CALL 1116             ; _OP1TOOP5
  570C  cde033         CALL 33E0             ; _RCLY
  570F  cd6833         CALL 3368             
  5712  c3de55         JP 55DE               

L04_5715:      ; vient de 04:5701
  5715  fe13           CP 13                 
  5717  2005           JR NZ,571E            
  5719  3e09           LD A,09               
  571B  c36e57         JP 576E               

L04_571E:      ; vient de 04:5717
  571E  fe09           CP 09                 
  5720  203d           JR NZ,575F            
  5722  cda565         CALL 65A5             
  5725  2a58c5         LD HL,(C558)          
  5728  ed5b56c5       LD DE,(C556)          
  572C  7c             LD A,H                
  572D  ba             CP D                  
  572E  cae50e         JP Z,0EE5             
  5731  3801           JR C,5734             
  5733  eb             EX DE,HL              
L04_5734:      ; vient de 04:5731
  5734  7d             LD A,L                
  5735  bb             CP E                  
  5736  cae50e         JP Z,0EE5             
  5739  3802           JR C,573D             
  573B  6b             LD L,E                
  573C  5f             LD E,A                
L04_573D:      ; vient de 04:5739
  573D  2258c5         LD (C558),HL          
  5740  ed5356c5       LD (C556),DE          
  5744  4d             LD C,L                
  5745  44             LD B,H                
  5746  11b5c0         LD DE,C0B5            ; adresse de _OP5
  5749  21c0c0         LD HL,C0C0            ; adresse de _OP6
  574C  cdaa40         CALL 40AA             
  574F  ed4b56c5       LD BC,(C556)          
  5753  cda440         CALL 40A4             
  5756  cde864         CALL 64E8             
  5759  cd942e         CALL 2E94             
  575C  c3de55         JP 55DE               

L04_575F:      ; vient de 04:5720
  575F  fe25           CP 25                 
  5761  2004           JR NZ,5767            
  5763  3e27           LD A,27               
  5765  1807           JR 576E               

L04_5767:      ; vient de 04:5761
  5767  fe1b           CP 1B                 
  5769  c2a565         JP NZ,65A5            
  576C  3e1d           LD A,1D               
L04_576E:      ; vient de 04:571B, 04:5765
  576E  3255c5         LD (C555),A           
  5771  2a56c5         LD HL,(C556)          
  5774  2258c5         LD (C558),HL          
  5777  c33e50         JP 503E               

L04_577A:      ; aiguillage des codes de l'écran du graphe : zooms, bases de graphe, images, dessins de statistiques ; vient de 04:51AC
  577A  fe07           CP 07                 
  577C  ca935d         JP Z,5D93             
  577F  feee           CP EE                 
  5781  206e           JR NZ,57F1            
  5783  0608           LD B,08               
L04_5785:      ; vient de 04:57F7
  5785  3e6a           LD A,6A               
L04_5787:      ; vient de 04:5929
  5787  ed4321ce       LD (CE21),BC          
  578B  cda565         CALL 65A5             
  578E  fdcb1e96       RES 2,(IY+30)         
  5792  fdcb1e9e       RES 3,(IY+30)         
  5796  cd7a3c         CALL 3C7A             
  5799  c39a2e         JP 2E9A               

L04_579C:      ; reprise après une erreur, filet posé en 04:57A7
  579C  f5             PUSH AF               
  579D  cdb621         CALL 21B6             
  57A0  f1             POP AF                
  57A1  c3a02e         JP 2EA0               

L04_57A4:      ; vient de 00:2F5A
  57A4  303f           JR NC,57E5            
  57A6  df             RST 18                
  57A7  219c57         LD HL,579C            
  57AA  cd410f         CALL 0F41             
  57AD  3e11           LD A,11               
  57AF  ed4b21ce       LD BC,(CE21)          
  57B3  cb38           SRL B                 
  57B5  da2c59         JP C,592C             
  57B8  cda62e         CALL 2EA6             
  57BB  cdac2e         CALL 2EAC             
  57BE  ed4b21ce       LD BC,(CE21)          
  57C2  cb38           SRL B                 
  57C4  cb38           SRL B                 
  57C6  da4459         JP C,5944             
  57C9  cb38           SRL B                 
  57CB  382c           JR C,57F9             
  57CD  fe1f           CP 1F                 
  57CF  280b           JR Z,57DC             
  57D1  2a83d2         LD HL,(D283)          
  57D4  cd2522         CALL 2225             ; _RAM_PAGE_7
  57D7  cb76           BIT 6,(HL)            
  57D9  c2d50e         JP NZ,0ED5            
L04_57DC:      ; vient de 04:57CF
  57DC  cdb22e         CALL 2EB2             
L04_57DF:      ; vient de 04:5939, 04:595B
  57DF  cd670f         CALL 0F67             
  57E2  cdb621         CALL 21B6             
L04_57E5:      ; vient de 04:57A4
  57E5  cdc106         CALL 06C1             
  57E8  cdb82e         CALL 2EB8             
  57EB  cd0763         CALL 6307             
  57EE  c3a660         JP 60A6               

L04_57F1:      ; vient de 04:5781
  57F1  fee7           CP E7                 
  57F3  2039           JR NZ,582E            
  57F5  0604           LD B,04               
  57F7  188c           JR 5785               

L04_57F9:      ; vient de 04:57CB
  57F9  fe1f           CP 1F                 
  57FB  cac00e         JP Z,0EC0             
  57FE  060d           LD B,0D               
  5800  cdf300         CALL 00F3             
  5803  2010           JR NZ,5815            
  5805  060e           LD B,0E               
  5807  cdf800         CALL 00F8             
  580A  2009           JR NZ,5815            
  580C  060f           LD B,0F               
  580E  cdfd00         CALL 00FD             
  5811  2002           JR NZ,5815            
  5813  0610           LD B,10               
L04_5815:      ; vient de 04:5803, 04:580A, 04:5811
  5815  b8             CP B                  
  5816  c2b00e         JP NZ,0EB0            
  5819  cdbe2e         CALL 2EBE             
  581C  cd670f         CALL 0F67             
  581F  cdb621         CALL 21B6             
  5822  cdc106         CALL 06C1             
  5825  cdb82e         CALL 2EB8             
  5828  cd0763         CALL 6307             
  582B  c3a658         JP 58A6               

L04_582E:      ; vient de 04:57F3
  582E  feed           CP ED                 
  5830  2008           JR NZ,583A            
  5832  cde864         CALL 64E8             
  5835  cdd16a         CALL 6AD1             
  5838  186c           JR 58A6               

L04_583A:      ; vient de 04:5830
  583A  fef4           CP F4                 
  583C  2005           JR NZ,5843            
  583E  cd5169         CALL 6951             
  5841  1863           JR 58A6               

L04_5843:      ; vient de 04:583C
  5843  fefc           CP FC                 
  5845  2005           JR NZ,584C            
  5847  cd2369         CALL 6923             
  584A  185a           JR 58A6               

L04_584C:      ; vient de 04:5845
  584C  fed8           CP D8                 
  584E  2005           JR NZ,5855            
  5850  cd8c33         CALL 338C             
  5853  1851           JR 58A6               

L04_5855:      ; vient de 04:584E
  5855  feec           CP EC                 
  5857  2005           JR NZ,585E            
  5859  cdc069         CALL 69C0             
  585C  1848           JR 58A6               

L04_585E:      ; vient de 04:5857
  585E  fed0           CP D0                 
  5860  2005           JR NZ,5867            
  5862  cdff68         CALL 68FF             
  5865  183f           JR 58A6               

L04_5867:      ; vient de 04:5860
  5867  febe           CP BE                 
  5869  2005           JR NZ,5870            
  586B  cd6e33         CALL 336E             
  586E  1836           JR 58A6               

L04_5870:      ; vient de 04:5869
  5870  feeb           CP EB                 
  5872  2005           JR NZ,5879            
  5874  cdbd69         CALL 69BD             
  5877  1830           JR 58A9               

L04_5879:      ; vient de 04:5872
  5879  feff           CP FF                 
  587B  282c           JR Z,58A9             
  587D  fe81           CP 81                 
  587F  2828           JR Z,58A9             
  5881  fecf           CP CF                 
  5883  2821           JR Z,58A6             
  5885  fe08           CP 08                 
  5887  2016           JR NZ,589F            
  5889  3a3ed1         LD A,(D13E)           
  588C  fe08           CP 08                 
  588E  2805           JR Z,5895             
  5890  cd143c         CALL 3C14             
  5893  1807           JR 589C               

L04_5895:      ; vient de 04:588E
  5895  3a55c5         LD A,(C555)           
  5898  b7             OR A                  
  5899  ca7705         JP Z,0577             
L04_589C:      ; vient de 04:5893, 04:58D2, 04:5907
  589C  c3a660         JP 60A6               

L04_589F:      ; vient de 04:5887
  589F  fef2           CP F2                 
  58A1  2007           JR NZ,58AA            
  58A3  cd3e6a         CALL 6A3E             
L04_58A6:      ; 10 références
  58A6  cdcc00         CALL 00CC             
L04_58A9:      ; vient de 04:5877, 04:587B, 04:587F
  58A9  af             XOR A                 
L04_58AA:      ; vient de 04:58A1
  58AA  fdcb0346       BIT 0,(IY+3)          ; graphdraw (graphflags)
  58AE  2824           JR Z,58D4             
  58B0  f5             PUSH AF               
  58B1  cddc64         CALL 64DC             
  58B4  fdcb1196       RES 2,(IY+17)         
  58B8  f1             POP AF                
  58B9  febc           CP BC                 
  58BB  2005           JR NZ,58C2            
  58BD  cd0f71         CALL 710F             
  58C0  1812           JR 58D4               

L04_58C2:      ; vient de 04:58BB
  58C2  cd1671         CALL 7116             
  58C5  f5             PUSH AF               
  58C6  fdcb114e       BIT 1,(IY+17)         
  58CA  c42f07         CALL NZ,072F          
  58CD  f1             POP AF                
  58CE  fdcb0346       BIT 0,(IY+3)          ; graphdraw (graphflags)
  58D2  20c8           JR NZ,589C            
L04_58D4:      ; vient de 04:58AE, 04:58C0
  58D4  fed3           CP D3                 
  58D6  2008           JR NZ,58E0            
  58D8  cddc64         CALL 64DC             
  58DB  cdc747         CALL 47C7             
  58DE  1824           JR 5904               

L04_58E0:      ; vient de 04:58D6
  58E0  fedc           CP DC                 
  58E2  200a           JR NZ,58EE            
  58E4  cdca64         CALL 64CA             
  58E7  3e02           LD A,02               
  58E9  cdca34         CALL 34CA             
  58EC  1816           JR 5904               

L04_58EE:      ; vient de 04:58E2
  58EE  feea           CP EA                 
  58F0  2008           JR NZ,58FA            
  58F2  cdcf64         CALL 64CF             
  58F5  cdd634         CALL 34D6             
  58F8  180a           JR 5904               

L04_58FA:      ; vient de 04:58F0
  58FA  fef6           CP F6                 
  58FC  200b           JR NZ,5909            
  58FE  cdcf64         CALL 64CF             
  5901  cdd034         CALL 34D0             
L04_5904:      ; vient de 04:58DE, 04:58EC, 04:58F8, 04:5913, 04:591F
  5904  cd2f07         CALL 072F             
  5907  1893           JR 589C               

L04_5909:      ; vient de 04:58FC
  5909  fec0           CP C0                 
  590B  2008           JR NZ,5915            
  590D  cdca64         CALL 64CA             
  5910  cddc34         CALL 34DC             
  5913  18ef           JR 5904               

L04_5915:      ; vient de 04:590B
  5915  febd           CP BD                 
  5917  2008           JR NZ,5921            
  5919  cdca64         CALL 64CA             
  591C  cde234         CALL 34E2             
  591F  18e3           JR 5904               

L04_5921:      ; vient de 04:5917
  5921  fee8           CP E8                 
  5923  2017           JR NZ,593C            
  5925  0601           LD B,01               
L04_5927:      ; vient de 04:5942
  5927  3e69           LD A,69               
  5929  c38757         JP 5787               

L04_592C:      ; vient de 04:57B5
  592C  fdcb1cf6       SET 6,(IY+28)         
  5930  cdc42e         CALL 2EC4             
  5933  cdac2e         CALL 2EAC             
  5936  cdca2e         CALL 2ECA             
  5939  c3df57         JP 57DF               

L04_593C:      ; vient de 04:5923
  593C  feef           CP EF                 
  593E  201e           JR NZ,595E            
  5940  0602           LD B,02               
  5942  18e3           JR 5927               

L04_5944:      ; vient de 04:57C6
  5944  fe11           CP 11                 
  5946  c46c38         CALL NZ,386C          
  5949  fe1f           CP 1F                 
  594B  280b           JR Z,5958             
  594D  2a83d2         LD HL,(D283)          
  5950  cd2522         CALL 2225             ; _RAM_PAGE_7
  5953  cb76           BIT 6,(HL)            
  5955  c2d50e         JP NZ,0ED5            
L04_5958:      ; vient de 04:594B
  5958  cdd02e         CALL 2ED0             
  595B  c3df57         JP 57DF               

L04_595E:      ; code EVAL (FED7h) : C55Ah à 0 et retour au curseur (5978h) ; autre code : recherche en 5A6Fh ; vient de 04:593E
  595E  fed7           CP D7                 
  5960  c26f5a         JP NZ,5A6F            
  5963  af             XOR A                 
  5964  325ac5         LD (C55A),A           
  5967  180f           JR 5978               

L04_5969:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:4F4E
  5969  fdcb0c9e       RES 3,(IY+12)         ; curOn (curflags)
  596D  cd726b         CALL 6B72             ; _GRBUFCPY
  5970  3a3ed1         LD A,(D13E)           
  5973  fe08           CP 08                 
  5975  cd0164         CALL 6401             
L04_5978:      ; vient de 04:5967
  5978  cd1300         CALL 0013             
  597B  cc3f63         CALL Z,633F           
  597E  2aa8d1         LD HL,(D1A8)          
  5981  228dd2         LD (D28D),HL          
  5984  200c           JR NZ,5992            
  5986  cd0201         CALL 0102             
  5989  caa660         JP Z,60A6             
  598C  cdeb7b         CALL 7BEB             
  598F  daa660         JP C,60A6             
L04_5992:      ; vient de 04:5984
  5992  cda660         CALL 60A6             
  5995  cdc459         CALL 59C4             
  5998  3a59c5         LD A,(C559)           
  599B  fdcb1856       BIT 2,(IY+24)         ; new_grf_flgs
  599F  c45049         CALL NZ,4950          
  59A2  cdbe3a         CALL 3ABE             
  59A5  cdd62e         CALL 2ED6             
  59A8  2276d0         LD (D076),HL          
  59AB  cd6230         CALL 3062             
  59AE  cd5902         CALL 0259             
  59B1  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  59B5  fdcb1ec6       SET 0,(IY+30)         
  59B9  fdcb0dae       RES 5,(IY+13)         ; appflags
  59BD  21464d         LD HL,4D46            
  59C0  22afc1         LD (C1AF),HL          
  59C3  c9             RET                   

L04_59C4:      ; affiche « Eval » ; vient de 04:4D69, 04:5995
  59C4  fdcb1e96       RES 2,(IY+30)         
  59C8  fdcb1e9e       RES 3,(IY+30)         
  59CC  cd075a         CALL 5A07             
  59CF  fdcb1856       BIT 2,(IY+24)         ; new_grf_flgs
  59D3  2006           JR NZ,59DB            
  59D5  21ba25         LD HL,25BA            
  59D8  cdd03d         CALL 3DD0             ; _puts
L04_59DB:      ; vient de 04:59D3
  59DB  cd1300         CALL 0013             
  59DE  201a           JR NZ,59FA            
  59E0  21d227         LD HL,27D2            
  59E3  cdf300         CALL 00F3             
  59E6  200b           JR NZ,59F3            
  59E8  212028         LD HL,2820            
  59EB  cdf800         CALL 00F8             
  59EE  2003           JR NZ,59F3            
  59F0  216e27         LD HL,276E            
L04_59F3:      ; vient de 04:59E6, 04:59EE
  59F3  cdd03d         CALL 3DD0             ; _puts
L04_59F6:      ; vient de 04:5A05
  59F6  cdb63c         CALL 3CB6             
  59F9  c9             RET                   

L04_59FA:      ; vient de 04:59DE
  59FA  21eec9         LD HL,C9EE            
  59FD  cd943a         CALL 3A94             ; _putps
  5A00  3e3d           LD A,3D               
  5A02  cdb63f         CALL 3FB6             ; _putc
  5A05  18ef           JR 59F6               

L04_5A07:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:59CC
  5A07  2a3ed1         LD HL,(D13E)          
  5A0A  2d             DEC L                 
  5A0B  2600           LD H,00               
  5A0D  220fc0         LD (C00F),HL          ; _curRow
  5A10  c9             RET                   

; Codes de TRACE et des articles du menu MATH (second octet après FEh)
  5A11  db F1h,E9h,D6h,D2h,D5h,D4h,DEh,DBh,DAh,DDh,F7h,F0h,E0h,D1h,D9h,FDh

; Numéros d'opération, lus en sens inverse de la table 5A11h
  5A21  db 89h,7Dh,6Bh,77h,87h,73h,65h,59h,5Fh,6Fh,85h,83h,81h,75h,53h,51h

; Colonne de départ de TRACE selon xRes = 1 à 8
  5A31  db 3Fh,40h,3Fh,40h,41h,42h,3Fh,40h

L04_5A39:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:5B33, 04:5B61, 04:5B8B
  5A39  2a6fc5         LD HL,(C56F)          
  5A3C  fdcb1556       BIT 2,(IY+21)         
  5A40  2809           JR Z,5A4B             
  5A42  cd0201         CALL 0102             
  5A45  c4615a         CALL NZ,5A61          
  5A48  2ab3ce         LD HL,(CEB3)          
L04_5A4B:      ; vient de 04:5A40
  5A4B  cdb74b         CALL 4BB7             
  5A4E  01c5c6         LD BC,C6C5            
  5A51  cdf800         CALL 00F8             
  5A54  2007           JR NZ,5A5D            
  5A56  0122c7         LD BC,C722            
  5A59  cdfd00         CALL 00FD             
  5A5C  c8             RET Z                 
L04_5A5D:      ; vient de 04:5A54
  5A5D  cd317d         CALL 7D31             
  5A60  c9             RET                   

L04_5A61:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:5A45
  5A61  3a55c5         LD A,(C555)           
  5A64  fe4f           CP 4F                 
  5A66  c8             RET Z                 
  5A67  21b5ce         LD HL,CEB5            
  5A6A  e7             RST 20                
  5A6B  cd5432         CALL 3254             
  5A6E  c9             RET                   

L04_5A6F:      ; TRACE ou article du menu MATH : numéro d'opération en C555h (tables 5A11h et 5A21h), colonne de départ en C56Fh (table 5A31h) ; vient de 04:5960
  5A6F  21115a         LD HL,5A11            
  5A72  011000         LD BC,0010            
  5A75  edb1           CPIR                  
  5A77  c26560         JP NZ,6065            
  5A7A  21215a         LD HL,5A21            
  5A7D  09             ADD HL,BC             
  5A7E  7e             LD A,(HL)             
  5A7F  3255c5         LD (C555),A           
  5A82  3a3ed1         LD A,(D13E)           
  5A85  fe06           CP 06                 
  5A87  cc2f07         CALL Z,072F           
  5A8A  21305a         LD HL,5A30            
  5A8D  3a14c6         LD A,(C614)           
  5A90  5f             LD E,A                
  5A91  1600           LD D,00               
  5A93  19             ADD HL,DE             
  5A94  6e             LD L,(HL)             
  5A95  62             LD H,D                
  5A96  cdc64b         CALL 4BC6             
L04_5A99:      ; vient de 04:4ECA
  5A99  fdcb1866       BIT 4,(IY+24)         ; new_grf_flgs
  5A9D  2008           JR NZ,5AA7            
  5A9F  e5             PUSH HL               
  5AA0  cd726b         CALL 6B72             ; _GRBUFCPY
  5AA3  cd0164         CALL 6401             
  5AA6  e1             POP HL                
L04_5AA7:      ; vient de 04:5A9D
  5AA7  226fc5         LD (C56F),HL          
  5AAA  fdcb1856       BIT 2,(IY+24)         ; new_grf_flgs
  5AAE  2012           JR NZ,5AC2            
  5AB0  210000         LD HL,0000            
  5AB3  226dc5         LD (C56D),HL          
  5AB6  2258c5         LD (C558),HL          
  5AB9  22acd1         LD (D1AC),HL          
  5ABC  22aad1         LD (D1AA),HL          
  5ABF  22aed1         LD (D1AE),HL          
L04_5AC2:      ; vient de 04:5AAE
  5AC2  cd1300         CALL 0013             
  5AC5  ccdc2e         CALL Z,2EDC           
  5AC8  af             XOR A                 
  5AC9  326bc5         LD (C56B),A           
  5ACC  fdcb02c6       SET 0,(IY+2)          ; plotflags/grfmodeflags
  5AD0  cde22e         CALL 2EE2             
  5AD3  fdcb1856       BIT 2,(IY+24)         ; new_grf_flgs
  5AD7  2829           JR Z,5B02             
  5AD9  fdcb18d6       SET 2,(IY+24)         ; new_grf_flgs
  5ADD  cd1300         CALL 0013             
  5AE0  c26d5b         JP NZ,5B6D            
  5AE3  cd0201         CALL 0102             
  5AE6  2817           JR Z,5AFF             
  5AE8  fdcb1856       BIT 2,(IY+24)         ; new_grf_flgs
  5AEC  f5             PUSH AF               
  5AED  cc647a         CALL Z,7A64           
  5AF0  f1             POP AF                
  5AF1  c4597a         CALL NZ,7A59          
  5AF4  0601           LD B,01               
  5AF6  cdee00         CALL 00EE             
  5AF9  c2935d         JP NZ,5D93            
  5AFC  c3835f         JP 5F83               

L04_5AFF:      ; vient de 04:5AE6
  5AFF  c3a95c         JP 5CA9               

L04_5B02:      ; vient de 04:5AD7
  5B02  cd1300         CALL 0013             
  5B05  2066           JR NZ,5B6D            
  5B07  cd0201         CALL 0102             
  5B0A  2835           JR Z,5B41             
  5B0C  fdcb1b56       BIT 2,(IY+27)         
  5B10  2809           JR Z,5B1B             
  5B12  cd2c12         CALL 122C             ; _ZEROOP1
  5B15  cdbd23         CALL 23BD             
  5B18  cda023         CALL 23A0             
L04_5B1B:      ; vient de 04:5B10
  5B1B  3a55c5         LD A,(C555)           
  5B1E  fe4f           CP 4F                 
  5B20  2814           JR Z,5B36             
  5B22  cdeb7b         CALL 7BEB             
  5B25  3009           JR NC,5B30            
  5B27  af             XOR A                 
  5B28  cde82e         CALL 2EE8             
  5B2B  caa660         JP Z,60A6             
  5B2E  1834           JR 5B64               

L04_5B30:      ; vient de 04:5B25
  5B30  cd877d         CALL 7D87             
  5B33  cd395a         CALL 5A39             
L04_5B36:      ; vient de 04:5B20
  5B36  cd647a         CALL 7A64             
  5B39  2aacd1         LD HL,(D1AC)          
  5B3C  22aad1         LD (D1AA),HL          
  5B3F  1823           JR 5B64               

L04_5B41:      ; vient de 04:5B0A
  5B41  cd4263         CALL 6342             
  5B44  2008           JR NZ,5B4E            
  5B46  cde82e         CALL 2EE8             
  5B49  caa660         JP Z,60A6             
  5B4C  1816           JR 5B64               

L04_5B4E:      ; vient de 04:5B44
  5B4E  3a55c5         LD A,(C555)           
  5B51  fe4f           CP 4F                 
  5B53  280f           JR Z,5B64             
  5B55  cdfd00         CALL 00FD             
  5B58  c4a17d         CALL NZ,7DA1          
  5B5B  cdf800         CALL 00F8             
  5B5E  c4927d         CALL NZ,7D92          
  5B61  cd395a         CALL 5A39             
L04_5B64:      ; vient de 04:5B2E, 04:5B3F, 04:5B4C, 04:5B53
  5B64  fdcb15d6       SET 2,(IY+21)         
  5B68  3e64           LD A,64               
  5B6A  3259c5         LD (C559),A           
L04_5B6D:      ; vient de 04:5AE0, 04:5B05
  5B6D  fdcb0c76       BIT 6,(IY+12)         ; curflags
  5B71  200d           JR NZ,5B80            
  5B73  cddc64         CALL 64DC             
  5B76  fdcb1196       RES 2,(IY+17)         
  5B7A  cd726b         CALL 6B72             ; _GRBUFCPY
  5B7D  cd0164         CALL 6401             
L04_5B80:      ; vient de 04:5B71
  5B80  cdee00         CALL 00EE             
  5B83  c2935d         JP NZ,5D93            
  5B86  3e04           LD A,04               
  5B88  1805           JR 5B8F               

L04_5B8A:      ; fonction 0Fh de la page 04h ; flèches pendant la trace (A = 1 droite, 2 gauche, 3 haut, 4 bas) ; vient de 04:4FD0, 04:4FD5, 04:51DE
  5B8A  f5             PUSH AF               
  5B8B  cd395a         CALL 5A39             
  5B8E  f1             POP AF                
L04_5B8F:      ; vient de 04:5B88
  5B8F  fdcb18be       RES 7,(IY+24)         ; new_grf_flgs
  5B93  fe02           CP 02                 
  5B95  ca3a5d         JP Z,5D3A             
  5B98  daa95d         JP C,5DA9             
  5B9B  cd1300         CALL 0013             
  5B9E  c2a95c         JP NZ,5CA9            
  5BA1  57             LD D,A                
  5BA2  3a55c5         LD A,(C555)           
  5BA5  fe8b           CP 8B                 
  5BA7  200b           JR NZ,5BB4            
  5BA9  2a6dc5         LD HL,(C56D)          
  5BAC  2b             DEC HL                
  5BAD  226dc5         LD (C56D),HL          
  5BB0  cdee2e         CALL 2EEE             
  5BB3  c9             RET                   

L04_5BB4:      ; vient de 04:5BA7
  5BB4  213d65         LD HL,653D            
  5BB7  010b00         LD BC,000B            
  5BBA  edb1           CPIR                  
  5BBC  caa95c         JP Z,5CA9             
  5BBF  7a             LD A,D                
  5BC0  fe04           CP 04                 
  5BC2  c2725e         JP NZ,5E72            
  5BC5  fdcb03ae       RES 5,(IY+3)          ; graphflags
  5BC9  3a6bc5         LD A,(C56B)           
  5BCC  b7             OR A                  
  5BCD  2830           JR Z,5BFF             
  5BCF  cde82e         CALL 2EE8             
  5BD2  2017           JR NZ,5BEB            
  5BD4  cd062f         CALL 2F06             
  5BD7  2012           JR NZ,5BEB            
  5BD9  cde82e         CALL 2EE8             
  5BDC  47             LD B,A                
  5BDD  3a6bc5         LD A,(C56B)           
  5BE0  b8             CP B                  
  5BE1  ca4750         JP Z,5047             
  5BE4  c5             PUSH BC               
  5BE5  cdf42e         CALL 2EF4             
  5BE8  f1             POP AF                
  5BE9  180e           JR 5BF9               

L04_5BEB:      ; vient de 04:5BD2, 04:5BD7
  5BEB  3a6bc5         LD A,(C56B)           
  5BEE  cdf42e         CALL 2EF4             
L04_5BF1:      ; vient de 04:5C6E, 04:5C98
  5BF1  3a6bc5         LD A,(C56B)           
  5BF4  cde82e         CALL 2EE8             
  5BF7  2829           JR Z,5C22             
L04_5BF9:      ; vient de 04:5BE9
  5BF9  cdfa2e         CALL 2EFA             
  5BFC  c34150         JP 5041               

L04_5BFF:      ; vient de 04:5BCD
  5BFF  2aacd1         LD HL,(D1AC)          
  5C02  7d             LD A,L                
  5C03  b4             OR H                  
  5C04  281f           JR Z,5C25             
  5C06  ed5baad1       LD DE,(D1AA)          
  5C0A  b7             OR A                  
  5C0B  ed52           SBC HL,DE             
  5C0D  2816           JR Z,5C25             
  5C0F  13             INC DE                
  5C10  ed53aad1       LD (D1AA),DE          
  5C14  cd0201         CALL 0102             
  5C17  caa95c         JP Z,5CA9             
  5C1A  cd002f         CALL 2F00             
  5C1D  0601           LD B,01               
  5C1F  c3835f         JP 5F83               

L04_5C22:      ; vient de 04:5BF7
  5C22  326bc5         LD (C56B),A           
L04_5C25:      ; vient de 04:5C04, 04:5C0D
  5C25  3a59c5         LD A,(C559)           
  5C28  cd062f         CALL 2F06             
  5C2B  201d           JR NZ,5C4A            
  5C2D  cde82e         CALL 2EE8             
  5C30  2018           JR NZ,5C4A            
  5C32  cd062f         CALL 2F06             
  5C35  47             LD B,A                
  5C36  3a59c5         LD A,(C559)           
  5C39  b8             CP B                  
  5C3A  200e           JR NZ,5C4A            
  5C3C  2aacd1         LD HL,(D1AC)          
  5C3F  7d             LD A,L                
  5C40  b4             OR H                  
  5C41  2007           JR NZ,5C4A            
  5C43  fdcb18fe       SET 7,(IY+24)         ; new_grf_flgs
  5C47  c3545f         JP 5F54               

L04_5C4A:      ; vient de 04:5C2B, 04:5C30, 04:5C3A, 04:5C41
  5C4A  210000         LD HL,0000            
  5C4D  3a59c5         LD A,(C559)           
  5C50  cd0201         CALL 0102             
  5C53  2834           JR Z,5C89             
  5C55  23             INC HL                
  5C56  22aad1         LD (D1AA),HL          
  5C59  b7             OR A                  
  5C5A  2821           JR Z,5C7D             
  5C5C  cd062f         CALL 2F06             
  5C5F  200f           JR NZ,5C70            
  5C61  3259c5         LD (C559),A           
  5C64  cde82e         CALL 2EE8             
  5C67  2002           JR NZ,5C6B            
  5C69  1805           JR 5C70               

L04_5C6B:      ; vient de 04:5C67
  5C6B  cd9b5c         CALL 5C9B             
  5C6E  1881           JR 5BF1               

L04_5C70:      ; vient de 04:5C5F, 04:5C69
  5C70  2aacd1         LD HL,(D1AC)          
  5C73  7c             LD A,H                
  5C74  b5             OR L                  
  5C75  ca6a5f         JP Z,5F6A             
  5C78  cd002f         CALL 2F00             
  5C7B  1803           JR 5C80               

L04_5C7D:      ; vient de 04:5C5A
  5C7D  cd647a         CALL 7A64             
L04_5C80:      ; vient de 04:5C7B
  5C80  cdee00         CALL 00EE             
  5C83  c2935d         JP NZ,5D93            
  5C86  c36a5f         JP 5F6A               

L04_5C89:      ; vient de 04:5C53
  5C89  22acd1         LD (D1AC),HL          
  5C8C  23             INC HL                
  5C8D  22aad1         LD (D1AA),HL          
  5C90  cd4363         CALL 6343             
  5C93  2011           JR NZ,5CA6            
  5C95  3259c5         LD (C559),A           
  5C98  c3f15b         JP 5BF1               

L04_5C9B:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:5C6B, 04:5F03
  5C9B  2aa8d1         LD HL,(D1A8)          
  5C9E  111400         LD DE,0014            
  5CA1  19             ADD HL,DE             
  5CA2  228dd2         LD (D28D),HL          
  5CA5  c9             RET                   

L04_5CA6:      ; vient de 04:5C93, 04:5F33
  5CA6  3259c5         LD (C559),A           
L04_5CA9:      ; 9 références
  5CA9  fdcb1856       BIT 2,(IY+24)         ; new_grf_flgs
  5CAD  2808           JR Z,5CB7             
  5CAF  cd1300         CALL 0013             
  5CB2  ccf300         CALL Z,00F3           
  5CB5  2006           JR NZ,5CBD            
L04_5CB7:      ; vient de 04:5CAD
  5CB7  2a6fc5         LD HL,(C56F)          
  5CBA  22b3ce         LD (CEB3),HL          
L04_5CBD:      ; vient de 04:5CB5
  5CBD  2a93d2         LD HL,(D293)          
  5CC0  e5             PUSH HL               
  5CC1  cd1300         CALL 0013             
  5CC4  ccf300         CALL Z,00F3           
  5CC7  cae95f         JP Z,5FE9             
  5CCA  fdcb187e       BIT 7,(IY+24)         ; new_grf_flgs
  5CCE  2033           JR NZ,5D03            
  5CD0  cd0865         CALL 6508             
  5CD3  2194c0         LD HL,C094            ; adresse de _OP2
  5CD6  3a6fc5         LD A,(C56F)           
  5CD9  3257c5         LD (C557),A           
  5CDC  fdcb1856       BIT 2,(IY+24)         ; new_grf_flgs
  5CE0  2018           JR NZ,5CFA            
  5CE2  cdb240         CALL 40B2             
  5CE5  cd1300         CALL 0013             
  5CE8  2808           JR Z,5CF2             
  5CEA  cd0248         CALL 4802             
  5CED  cd1835         CALL 3518             ; _ABS_MOVFROP1_SET_D
  5CF0  1808           JR 5CFA               

L04_5CF2:      ; vient de 04:5CE8
  5CF2  3a55c5         LD A,(C555)           
  5CF5  fe4f           CP 4F                 
  5CF7  c45a32         CALL NZ,325A          
L04_5CFA:      ; vient de 04:5CE0, 04:5CF0
  5CFA  cdbe31         CALL 31BE             
L04_5CFD:      ; vient de 04:5FD2, 04:6005, 04:602E
  5CFD  cd8a5d         CALL 5D8A             
  5D00  cd2364         CALL 6423             
L04_5D03:      ; vient de 04:5CCE, 04:6041
  5D03  fdcb18be       RES 7,(IY+24)         ; new_grf_flgs
  5D07  fdcb1856       BIT 2,(IY+24)         ; new_grf_flgs
  5D0B  2822           JR Z,5D2F             
  5D0D  fdcb186e       BIT 5,(IY+24)         ; new_grf_flgs
  5D11  2013           JR NZ,5D26            
  5D13  fdcb1896       RES 2,(IY+24)         ; new_grf_flgs
  5D17  fdcb1866       BIT 4,(IY+24)         ; new_grf_flgs
  5D1B  2812           JR Z,5D2F             
  5D1D  fdcb18a6       RES 4,(IY+24)         ; new_grf_flgs
  5D21  3e4f           LD A,4F               
  5D23  3255c5         LD (C555),A           
L04_5D26:      ; vient de 04:5D11
  5D26  fdcb18ae       RES 5,(IY+24)         ; new_grf_flgs
  5D2A  e1             POP HL                
  5D2B  2293d2         LD (D293),HL          
  5D2E  c9             RET                   

L04_5D2F:      ; vient de 04:5D0B, 04:5D1B
  5D2F  fdcb18a6       RES 4,(IY+24)         ; new_grf_flgs
  5D33  e1             POP HL                
  5D34  2293d2         LD (D293),HL          
  5D37  c34150         JP 5041               

L04_5D3A:      ; trace : flèche gauche, colonne - xRes ; vient de 04:5B95
  5D3A  3a6bc5         LD A,(C56B)           
  5D3D  b7             OR A                  
  5D3E  2804           JR Z,5D44             
  5D40  cd0c2f         CALL 2F0C             
  5D43  c9             RET                   

L04_5D44:      ; vient de 04:5D3E
  5D44  fdcb03e6       SET 4,(IY+3)          ; graphflags
  5D48  cd1300         CALL 0013             
  5D4B  2006           JR NZ,5D53            
  5D4D  cdf300         CALL 00F3             
  5D50  caed5d         JP Z,5DED             
L04_5D53:      ; vient de 04:5D4B
  5D53  3a14c6         LD A,(C614)           
  5D56  4f             LD C,A                
  5D57  3a6fc5         LD A,(C56F)           
  5D5A  91             SUB C                 
  5D5B  326fc5         LD (C56F),A           
  5D5E  d2a95c         JP NC,5CA9            
  5D61  c5             PUSH BC               
  5D62  cd1565         CALL 6515             
  5D65  3a6fc5         LD A,(C56F)           
  5D68  c1             POP BC                
  5D69  2007           JR NZ,5D72            
  5D6B  81             ADD A,C               
  5D6C  326fc5         LD (C56F),A           
  5D6F  c3f65d         JP 5DF6               

L04_5D72:      ; vient de 04:5D69
  5D72  f5             PUSH AF               
  5D73  cdb660         CALL 60B6             
  5D76  d1             POP DE                
  5D77  f5             PUSH AF               
  5D78  7a             LD A,D                
  5D79  c608           ADD A,08              
  5D7B  6f             LD L,A                
  5D7C  2600           LD H,00               
L04_5D7E:      ; vient de 04:5DEB
  5D7E  f1             POP AF                
  5D7F  226fc5         LD (C56F),HL          
  5D82  caa95c         JP Z,5CA9             
  5D85  cdc500         CALL 00C5             
  5D88  1809           JR 5D93               

L04_5D8A:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; 6 références
  5D8A  cdee00         CALL 00EE             
  5D8D  c8             RET Z                 
  5D8E  e1             POP HL                
  5D8F  e1             POP HL                
  5D90  2293d2         LD (D293),HL          
L04_5D93:      ; 11 références
  5D93  cdf04e         CALL 4EF0             
  5D96  2003           JR NZ,5D9B            
  5D98  cda565         CALL 65A5             
L04_5D9B:      ; vient de 04:5D96
  5D9B  cdee00         CALL 00EE             
  5D9E  c4a565         CALL NZ,65A5          
  5DA1  fdcb0c76       BIT 6,(IY+12)         ; curflags
  5DA5  cc2f07         CALL Z,072F           
  5DA8  c9             RET                   

L04_5DA9:      ; trace : flèche droite, colonne + xRes ; vient de 04:5B98
  5DA9  3a6bc5         LD A,(C56B)           
  5DAC  b7             OR A                  
  5DAD  2804           JR Z,5DB3             
  5DAF  cdee2e         CALL 2EEE             
  5DB2  c9             RET                   

L04_5DB3:      ; vient de 04:5DAD
  5DB3  fdcb03a6       RES 4,(IY+3)          ; graphflags
  5DB7  cd1300         CALL 0013             
  5DBA  ccf300         CALL Z,00F3           
  5DBD  2840           JR Z,5DFF             
  5DBF  3a14c6         LD A,(C614)           
  5DC2  4f             LD C,A                
  5DC3  3a6fc5         LD A,(C56F)           
  5DC6  81             ADD A,C               
  5DC7  326fc5         LD (C56F),A           
  5DCA  fe7f           CP 7F                 
  5DCC  daa95c         JP C,5CA9             
  5DCF  c5             PUSH BC               
  5DD0  cd1565         CALL 6515             
  5DD3  c1             POP BC                
  5DD4  3a6fc5         LD A,(C56F)           
  5DD7  2006           JR NZ,5DDF            
  5DD9  91             SUB C                 
  5DDA  326fc5         LD (C56F),A           
  5DDD  1817           JR 5DF6               

L04_5DDF:      ; vient de 04:5DD7
  5DDF  f5             PUSH AF               
  5DE0  cdb660         CALL 60B6             
  5DE3  d1             POP DE                
  5DE4  f5             PUSH AF               
  5DE5  7a             LD A,D                
  5DE6  d608           SUB 08                
  5DE8  6f             LD L,A                
  5DE9  2600           LD H,00               
  5DEB  1891           JR 5D7E               

L04_5DED:      ; vient de 04:5D50
  5DED  11ffff         LD DE,FFFF            
  5DF0  2a6fc5         LD HL,(C56F)          
  5DF3  19             ADD HL,DE             
  5DF4  383c           JR C,5E32             
L04_5DF6:      ; vient de 04:5D6F, 04:5DDD, 04:5E3E
  5DF6  23             INC HL                
  5DF7  cd0201         CALL 0102             
  5DFA  2044           JR NZ,5E40            
L04_5DFC:      ; vient de 04:5E06, 04:5E70
  5DFC  c34750         JP 5047               

L04_5DFF:      ; vient de 04:5DBD
  5DFF  110100         LD DE,0001            
  5E02  2a6fc5         LD HL,(C56F)          
  5E05  19             ADD HL,DE             
  5E06  38f4           JR C,5DFC             
  5E08  cd0201         CALL 0102             
  5E0B  2825           JR Z,5E32             
  5E0D  cd197d         CALL 7D19             
  5E10  3857           JR C,5E69             
  5E12  cd6f7a         CALL 7A6F             
  5E15  cdee00         CALL 00EE             
  5E18  c2935d         JP NZ,5D93            
  5E1B  3aaed1         LD A,(D1AE)           
  5E1E  3d             DEC A                 
  5E1F  fa255e         JP M,5E25             
  5E22  32aed1         LD (D1AE),A           
L04_5E25:      ; vient de 04:5E1F
  5E25  3aafd1         LD A,(D1AF)           
  5E28  3d             DEC A                 
  5E29  fa815f         JP M,5F81             
  5E2C  32afd1         LD (D1AF),A           
  5E2F  c3815f         JP 5F81               

L04_5E32:      ; vient de 04:5DF4, 04:5E0B
  5E32  cd0201         CALL 0102             
  5E35  2809           JR Z,5E40             
  5E37  ed5b69c5       LD DE,(C569)          
  5E3B  cd0701         CALL 0107             
  5E3E  38b6           JR C,5DF6             
L04_5E40:      ; vient de 04:5DFA, 04:5E35
  5E40  226fc5         LD (C56F),HL          
  5E43  0122c7         LD BC,C722            
  5E46  cdfd00         CALL 00FD             
  5E49  200b           JR NZ,5E56            
  5E4B  0193c7         LD BC,C793            
  5E4E  cd0201         CALL 0102             
  5E51  2003           JR NZ,5E56            
  5E53  01c5c6         LD BC,C6C5            
L04_5E56:      ; vient de 04:5E49, 04:5E51
  5E56  cd317d         CALL 7D31             
  5E59  380e           JR C,5E69             
  5E5B  cd0201         CALL 0102             
  5E5E  caa95c         JP Z,5CA9             
  5E61  cd002f         CALL 2F00             
  5E64  0601           LD B,01               
  5E66  c3835f         JP 5F83               

L04_5E69:      ; vient de 04:5E10, 04:5E59
  5E69  2a6fc5         LD HL,(C56F)          
  5E6C  2b             DEC HL                
  5E6D  226fc5         LD (C56F),HL          
  5E70  188a           JR 5DFC               

L04_5E72:      ; vient de 04:5BC2
  5E72  fdcb03ee       SET 5,(IY+3)          ; graphflags
  5E76  3a6bc5         LD A,(C56B)           
  5E79  b7             OR A                  
  5E7A  ca3e5f         JP Z,5F3E             
  5E7D  cd182f         CALL 2F18             
  5E80  2019           JR NZ,5E9B            
  5E82  cd1e2f         CALL 2F1E             
  5E85  2014           JR NZ,5E9B            
  5E87  3e04           LD A,04               
  5E89  cd182f         CALL 2F18             
  5E8C  47             LD B,A                
  5E8D  3a6bc5         LD A,(C56B)           
  5E90  b8             CP B                  
  5E91  ca4750         JP Z,5047             
  5E94  c5             PUSH BC               
  5E95  cdf42e         CALL 2EF4             
  5E98  f1             POP AF                
  5E99  180e           JR 5EA9               

L04_5E9B:      ; vient de 04:5E80, 04:5E85
  5E9B  3a6bc5         LD A,(C56B)           
  5E9E  cdf42e         CALL 2EF4             
  5EA1  3a6bc5         LD A,(C56B)           
L04_5EA4:      ; vient de 04:5F08, 04:5F3B
  5EA4  cd182f         CALL 2F18             
  5EA7  2806           JR Z,5EAF             
L04_5EA9:      ; vient de 04:5E99
  5EA9  cdfa2e         CALL 2EFA             
  5EAC  c34150         JP 5041               

L04_5EAF:      ; vient de 04:5EA7
  5EAF  af             XOR A                 
  5EB0  326bc5         LD (C56B),A           
L04_5EB3:      ; vient de 04:5F43, 04:5F4D
  5EB3  3a59c5         LD A,(C559)           
  5EB6  cd1e2f         CALL 2F1E             
  5EB9  b7             OR A                  
  5EBA  201e           JR NZ,5EDA            
  5EBC  3e04           LD A,04               
  5EBE  cd182f         CALL 2F18             
  5EC1  2017           JR NZ,5EDA            
  5EC3  cd1e2f         CALL 2F1E             
  5EC6  47             LD B,A                
  5EC7  3a59c5         LD A,(C559)           
  5ECA  b8             CP B                  
  5ECB  200d           JR NZ,5EDA            
  5ECD  2aacd1         LD HL,(D1AC)          
  5ED0  7d             LD A,L                
  5ED1  b4             OR H                  
  5ED2  2006           JR NZ,5EDA            
  5ED4  fdcb18fe       SET 7,(IY+24)         ; new_grf_flgs
  5ED8  187a           JR 5F54               

L04_5EDA:      ; vient de 04:5EBA, 04:5EC1, 04:5ECB, 04:5ED2
  5EDA  af             XOR A                 
  5EDB  67             LD H,A                
  5EDC  6f             LD L,A                
  5EDD  326bc5         LD (C56B),A           
  5EE0  cd0201         CALL 0102             
  5EE3  2844           JR Z,5F29             
  5EE5  2aacd1         LD HL,(D1AC)          
  5EE8  22aad1         LD (D1AA),HL          
  5EEB  3a59c5         LD A,(C559)           
  5EEE  b7             OR A                  
  5EEF  2826           JR Z,5F17             
  5EF1  cd1e2f         CALL 2F1E             
  5EF4  b7             OR A                  
  5EF5  2014           JR NZ,5F0B            
  5EF7  3259c5         LD (C559),A           
  5EFA  3e04           LD A,04               
  5EFC  cd182f         CALL 2F18             
  5EFF  2002           JR NZ,5F03            
  5F01  1808           JR 5F0B               

L04_5F03:      ; vient de 04:5EFF
  5F03  cd9b5c         CALL 5C9B             
  5F06  3e04           LD A,04               
  5F08  c3a45e         JP 5EA4               

L04_5F0B:      ; vient de 04:5EF5, 04:5F01
  5F0B  2aacd1         LD HL,(D1AC)          
  5F0E  7c             LD A,H                
  5F0F  b5             OR L                  
  5F10  280e           JR Z,5F20             
  5F12  cd002f         CALL 2F00             
  5F15  1809           JR 5F20               

L04_5F17:      ; vient de 04:5EEF
  5F17  210000         LD HL,0000            
  5F1A  22aed1         LD (D1AE),HL          
  5F1D  cd242f         CALL 2F24             
L04_5F20:      ; vient de 04:5F10, 04:5F15
  5F20  cdee00         CALL 00EE             
  5F23  c2935d         JP NZ,5D93            
  5F26  c3665f         JP 5F66               

L04_5F29:      ; vient de 04:5EE3
  5F29  22acd1         LD (D1AC),HL          
  5F2C  3a59c5         LD A,(C559)           
  5F2F  cd1e2f         CALL 2F1E             
  5F32  b7             OR A                  
  5F33  c2a65c         JP NZ,5CA6            
  5F36  3259c5         LD (C559),A           
  5F39  3e04           LD A,04               
  5F3B  c3a45e         JP 5EA4               

L04_5F3E:      ; vient de 04:5E7A
  5F3E  2aacd1         LD HL,(D1AC)          
  5F41  7d             LD A,L                
  5F42  b4             OR H                  
  5F43  cab35e         JP Z,5EB3             
  5F46  ed5baad1       LD DE,(D1AA)          
  5F4A  1b             DEC DE                
  5F4B  7b             LD A,E                
  5F4C  b2             OR D                  
  5F4D  cab35e         JP Z,5EB3             
  5F50  ed53aad1       LD (D1AA),DE          
L04_5F54:      ; vient de 04:5C47, 04:5ED8
  5F54  cd0201         CALL 0102             
  5F57  caa95c         JP Z,5CA9             
  5F5A  fdcb18be       RES 7,(IY+24)         ; new_grf_flgs
  5F5E  cd002f         CALL 2F00             
  5F61  0601           LD B,01               
  5F63  c3835f         JP 5F83               

L04_5F66:      ; vient de 04:5F26
  5F66  0602           LD B,02               
  5F68  1819           JR 5F83               

L04_5F6A:      ; vient de 04:5C75, 04:5C86
  5F6A  3aaed1         LD A,(D1AE)           
  5F6D  b7             OR A                  
  5F6E  2006           JR NZ,5F76            
  5F70  3aafd1         LD A,(D1AF)           
  5F73  b7             OR A                  
  5F74  280b           JR Z,5F81             
L04_5F76:      ; vient de 04:5F6E
  5F76  cd4363         CALL 6343             
  5F79  2006           JR NZ,5F81            
  5F7B  32aed1         LD (D1AE),A           
  5F7E  32afd1         LD (D1AF),A           
L04_5F81:      ; vient de 04:5E29, 04:5E2F, 04:5F74, 04:5F79
  5F81  0600           LD B,00               
L04_5F83:      ; vient de 04:5AFC, 04:5C1F, 04:5E66, 04:5F63, 04:5F68
  5F83  2a93d2         LD HL,(D293)          
  5F86  e5             PUSH HL               
  5F87  c5             PUSH BC               
  5F88  cd0865         CALL 6508             
  5F8B  3a55c5         LD A,(C555)           
  5F8E  fe4f           CP 4F                 
  5F90  2814           JR Z,5FA6             
  5F92  fdcb1856       BIT 2,(IY+24)         ; new_grf_flgs
  5F96  ccd55f         CALL Z,5FD5           
  5F99  fdcb1a6e       BIT 5,(IY+26)         
  5F9D  2807           JR Z,5FA6             
  5F9F  fdcb1856       BIT 2,(IY+24)         ; new_grf_flgs
  5FA3  cc2a2f         CALL Z,2F2A           
L04_5FA6:      ; vient de 04:5F90, 04:5F9D
  5FA6  cde819         CALL 19E8             
  5FA9  21aed1         LD HL,D1AE            
  5FAC  c1             POP BC                
  5FAD  c5             PUSH BC               
  5FAE  cd7436         CALL 3674             
  5FB1  cd7a36         CALL 367A             
  5FB4  cd8a5d         CALL 5D8A             
  5FB7  cd7b64         CALL 647B             
  5FBA  cd001a         CALL 1A00             
  5FBD  21afd1         LD HL,D1AF            
  5FC0  c1             POP BC                
  5FC1  cd7436         CALL 3674             
  5FC4  cd7a36         CALL 367A             
  5FC7  2aaed1         LD HL,(D1AE)          
  5FCA  7c             LD A,H                
  5FCB  b7             OR A                  
  5FCC  2001           JR NZ,5FCF            
  5FCE  7d             LD A,L                
L04_5FCF:      ; vient de 04:5FCC
  5FCF  3259c5         LD (C559),A           
  5FD2  c3fd5c         JP 5CFD               

L04_5FD5:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:5F96
  5FD5  2a6fc5         LD HL,(C56F)          
  5FD8  22b3ce         LD (CEB3),HL          
L04_5FDB:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:78A4
  5FDB  cd0248         CALL 4802             
  5FDE  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  5FE1  21b5ce         LD HL,CEB5            
  5FE4  af             XOR A                 
  5FE5  cd302f         CALL 2F30             ; _ABS_MOV10B_SET_D
  5FE8  c9             RET                   

L04_5FE9:      ; vient de 04:5CC7
  5FE9  cd0865         CALL 6508             
  5FEC  cdfd00         CALL 00FD             
  5FEF  2817           JR Z,6008             
  5FF1  cdbe31         CALL 31BE             
  5FF4  cd8a5d         CALL 5D8A             
  5FF7  cd7b64         CALL 647B             
  5FFA  cdbb70         CALL 70BB             
  5FFD  3e79           LD A,79               
  5FFF  328bc0         LD (C08B),A           ; _OP1EXPL
  6002  cdc431         CALL 31C4             
  6005  c3fd5c         JP 5CFD               

L04_6008:      ; vient de 04:5FEF
  6008  cdbe31         CALL 31BE             
  600B  cd8a5d         CALL 5D8A             
  600E  cd0b00         CALL 000B             
  6011  2812           JR Z,6025             
  6013  cd4832         CALL 3248             
  6016  cdda7b         CALL 7BDA             
  6019  213160         LD HL,6031            
  601C  cd410f         CALL 0F41             
  601F  cd2435         CALL 3524             
  6022  cd670f         CALL 0F67             
L04_6025:      ; vient de 04:6011
  6025  cd4a22         CALL 224A             
  6028  cd7b64         CALL 647B             
  602B  cddb21         CALL 21DB             
  602E  c3fd5c         JP 5CFD               

L04_6031:      ; reprise après une erreur, filet posé en 04:6019
  6031  cdbe64         CALL 64BE             
  6034  cd6f64         CALL 646F             
  6037  fdcb045e       BIT 3,(IY+4)          ; grfpolar (grfdbflags)
  603B  2804           JR Z,6041             
  603D  fdcb03b6       RES 6,(IY+3)          ; graphflags
L04_6041:      ; vient de 04:603B
  6041  c3035d         JP 5D03               

; Codes des zooms et des dessins pilotés au curseur (second octet après FEh) : BOX, ZIN, ZOUT, PTON, PTOFF, PTCHG, VERT, CIRCL, PEN, ZOOMX, ZOOMY, ZINT, LINE, TEXT, HORIZ, EXPLR
  6044  db CDh,F8h,FBh,E6h,E5h,E4h,F5h,CEh,E3h,F9h,FAh,DFh,E1h,CCh,BFh,BCh

; Octet nul, puis le numéro d'opération de chaque code (C555h), lu en sens inverse après la recherche CPIR de 6065h
  6054  db 00h,33h,31h,2Fh,1Bh,15h,11h,0Fh,2Bh,25h,29h,23h,21h,1Fh,0Dh,0Bh
  6064  db 13h

L04_6065:      ; zoom ou dessin piloté au curseur : numéro d'opération en C555h d'après les tables 6044h et 6055h ; vient de 04:5A77
  6065  214460         LD HL,6044            
  6068  011000         LD BC,0010            
  606B  edb1           CPIR                  
  606D  2034           JR NZ,60A3            
  606F  215560         LD HL,6055            
  6072  09             ADD HL,BC             
  6073  7e             LD A,(HL)             
  6074  f5             PUSH AF               
  6075  cddc64         CALL 64DC             
  6078  f1             POP AF                
L04_6079:      ; vient de 04:565E
  6079  3255c5         LD (C555),A           
  607C  fe33           CP 33                 
  607E  2003           JR NZ,6083            
  6080  cd362f         CALL 2F36             
L04_6083:      ; vient de 04:607E
  6083  ed4b56c5       LD BC,(C556)          
  6087  3a55c5         LD A,(C555)           
  608A  fe2f           CP 2F                 
  608C  2012           JR NZ,60A0            
  608E  78             LD A,B                
  608F  fe7a           CP 7A                 
  6091  3802           JR C,6095             
  6093  0679           LD B,79               
L04_6095:      ; vient de 04:6091
  6095  79             LD A,C                
  6096  fe06           CP 06                 
  6098  3002           JR NC,609C            
  609A  0e06           LD C,06               
L04_609C:      ; vient de 04:6098
  609C  ed4356c5       LD (C556),BC          
L04_60A0:      ; vient de 04:608C
  60A0  c31c50         JP 501C               

L04_60A3:      ; vient de 04:606D
  60A3  b7             OR A                  
  60A4  2003           JR NZ,60A9            
L04_60A6:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; 8 références
  60A6  cda565         CALL 65A5             
L04_60A9:      ; vient de 04:60A4
  60A9  fdcb0c76       BIT 6,(IY+12)         ; curflags
  60AD  cc903e         CALL Z,3E90           
  60B0  c34750         JP 5047               

L04_60B3:      ; reprise après une erreur, filet posé en 04:60B6 ; vient de 04:60D5
  60B3  c3e10e         JP 0EE1               

L04_60B6:      ; trace : décale la fenêtre de 8 colonnes (C57Ch), recalcule xMin et xMax ; vient de 04:5D73, 04:5DE0
  60B6  21b360         LD HL,60B3            
  60B9  cd410f         CALL 0F41             
  60BC  cddc64         CALL 64DC             
  60BF  217cc5         LD HL,C57C            
  60C2  e7             RST 20                
  60C3  3e08           LD A,08               
  60C5  cdb817         CALL 17B8             
  60C8  fdcb0366       BIT 4,(IY+3)          ; graphflags
  60CC  c4d439         CALL NZ,39D4          
  60CF  f7             RST 30                
  60D0  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  60D3  fe0d           CP 0D                 
  60D5  28dc           JR Z,60B3             
  60D7  cdc500         CALL 00C5             
  60DA  117cc5         LD DE,C57C            
  60DD  cd9a11         CALL 119A             ; _MOVFROP1
  60E0  213dc6         LD HL,C63D            
  60E3  cd9411         CALL 1194             ; _MOV10TOOP2
  60E6  ef             RST 28                
  60E7  cd7e10         CALL 107E             ; _OP1TOOP4
  60EA  cd1e11         CALL 111E             ; _OP2TOOP1
  60ED  217e00         LD HL,007E            
  60F0  cdd417         CALL 17D4             
  60F3  ef             RST 28                
  60F4  cd9010         CALL 1090             ; _OP4TOOP2
  60F7  cd7e10         CALL 107E             ; _OP1TOOP4
  60FA  2172c5         LD HL,C572            
  60FD  e7             RST 20                
  60FE  f7             RST 30                
  60FF  cd0038         CALL 3800             ; _RNDGUARD
  6102  cd1216         CALL 1612             
  6105  cd1611         CALL 1116             ; _OP1TOOP5
  6108  cd9010         CALL 1090             ; _OP4TOOP2
  610B  f7             RST 30                
  610C  cd1216         CALL 1612             
  610F  2a5fc5         LD HL,(C55F)          
  6112  cdc26d         CALL 6DC2             
  6115  cd6032         CALL 3260             
  6118  21b5c0         LD HL,C0B5            ; adresse de _OP5
  611B  cbf6           SET 6,(HL)            
  611D  ed5b5dc5       LD DE,(C55D)          
  6121  cd2611         CALL 1126             ; _MOV10B
  6124  213dc6         LD HL,C63D            
  6127  cd9411         CALL 1194             ; _MOV10TOOP2
  612A  2195c0         LD HL,C095            ; adresse de _OP2EXPM
  612D  cd0a16         CALL 160A             
  6130  cdd439         CALL 39D4             
  6133  fdcb0366       BIT 4,(IY+3)          ; graphflags
  6137  2806           JR Z,613F             
  6139  cdd439         CALL 39D4             
  613C  cde410         CALL 10E4             ; _OP5TOOP1
L04_613F:      ; vient de 04:6137
  613F  f7             RST 30                
  6140  df             RST 18                
  6141  cd0768         CALL 6807             
  6144  cdc221         CALL 21C2             
  6147  cd670f         CALL 0F67             
  614A  0e3f           LD C,3F               
  614C  060f           LD B,0F               
  614E  fdcb0366       BIT 4,(IY+3)          ; graphflags
  6152  2802           JR Z,6156             
  6154  0677           LD B,77               
L04_6156:      ; vient de 04:6152, 04:6173
  6156  c5             PUSH BC               
  6157  cd0570         CALL 7005             
  615A  11fac9         LD DE,C9FA            ; adresse de _plotSScreen
  615D  19             ADD HL,DE             
  615E  010f00         LD BC,000F            
  6161  5d             LD E,L                
  6162  54             LD D,H                
  6163  fdcb0366       BIT 4,(IY+3)          ; graphflags
  6167  2805           JR Z,616E             
  6169  13             INC DE                
  616A  edb8           LDDR                  
  616C  1803           JR 6171               

L04_616E:      ; vient de 04:6167
  616E  1b             DEC DE                
  616F  edb0           LDIR                  
L04_6171:      ; vient de 04:616C
  6171  c1             POP BC                
  6172  0d             DEC C                 
  6173  20e1           JR NZ,6156            
  6175  0e3f           LD C,3F               
  6177  067f           LD B,7F               
  6179  fdcb0366       BIT 4,(IY+3)          ; graphflags
  617D  2802           JR Z,6181             
  617F  0607           LD B,07               
L04_6181:      ; vient de 04:617D
  6181  cd0570         CALL 7005             
  6184  11fac9         LD DE,C9FA            ; adresse de _plotSScreen
  6187  063f           LD B,3F               
L04_6189:      ; vient de 04:61A1
  6189  19             ADD HL,DE             
  618A  3600           LD (HL),00            
  618C  e5             PUSH HL               
  618D  fdcb0366       BIT 4,(IY+3)          ; graphflags
  6191  2005           JR NZ,6198            
  6193  2b             DEC HL                
  6194  3ef8           LD A,F8               
  6196  1803           JR 619B               

L04_6198:      ; vient de 04:6191
  6198  23             INC HL                
  6199  3e3f           LD A,3F               
L04_619B:      ; vient de 04:6196
  619B  a6             AND (HL)              
  619C  77             LD (HL),A             
  619D  e1             POP HL                
  619E  111000         LD DE,0010            
  61A1  10e6           DJNZ 6189             
  61A3  2109ca         LD HL,CA09            
  61A6  111000         LD DE,0010            
  61A9  063f           LD B,3F               
L04_61AB:      ; vient de 04:61AE
  61AB  cb86           RES 0,(HL)            
  61AD  19             ADD HL,DE             
  61AE  10fb           DJNZ 61AB             
  61B0  cd726b         CALL 6B72             ; _GRBUFCPY
  61B3  fdcb036e       BIT 5,(IY+3)          ; graphflags
  61B7  f5             PUSH AF               
  61B8  fdcb03ee       SET 5,(IY+3)          ; graphflags
  61BC  2a58c5         LD HL,(C558)          
  61BF  e5             PUSH HL               
  61C0  2aacd1         LD HL,(D1AC)          
  61C3  e5             PUSH HL               
  61C4  2aaad1         LD HL,(D1AA)          
  61C7  e5             PUSH HL               
  61C8  3a6fc5         LD A,(C56F)           
  61CB  f5             PUSH AF               
  61CC  cd3c2f         CALL 2F3C             
  61CF  f1             POP AF                
  61D0  f5             PUSH AF               
  61D1  326fc5         LD (C56F),A           
  61D4  fdcb03ae       RES 5,(IY+3)          ; graphflags
  61D8  210000         LD HL,0000            
  61DB  2258c5         LD (C558),HL          
  61DE  cdc019         CALL 19C0             
  61E1  2a93d2         LD HL,(D293)          
  61E4  e5             PUSH HL               
  61E5  cd1300         CALL 0013             
  61E8  2814           JR Z,61FE             
  61EA  2a1ec8         LD HL,(C81E)          
  61ED  2212c8         LD (C812),HL          
  61F0  cd0248         CALL 4802             
  61F3  cdf447         CALL 47F4             
  61F6  cdf27d         CALL 7DF2             
  61F9  cd9c22         CALL 229C             
  61FC  1813           JR 6211               

L04_61FE:      ; vient de 04:61E8
  61FE  cdfa7d         CALL 7DFA             
  6201  cd9c22         CALL 229C             
L04_6204:      ; vient de 04:62C8
  6204  cd0e7d         CALL 7D0E             
  6207  cace62         JP Z,62CE             
  620A  e1             POP HL                
  620B  f1             POP AF                
  620C  f5             PUSH AF               
  620D  e5             PUSH HL               
  620E  326fc5         LD (C56F),A           
L04_6211:      ; vient de 04:61FC
  6211  210000         LD HL,0000            
  6214  22acd1         LD (D1AC),HL          
  6217  23             INC HL                
  6218  22aad1         LD (D1AA),HL          
  621B  3a6fc5         LD A,(C56F)           
  621E  c608           ADD A,08              
  6220  2114c6         LD HL,C614            
  6223  fdcb0366       BIT 4,(IY+3)          ; graphflags
  6227  200a           JR NZ,6233            
  6229  d610           SUB 10                
  622B  1675           LD D,75               
L04_622D:      ; vient de 04:622F
  622D  96             SUB (HL)              
  622E  ba             CP D                  
  622F  30fc           JR NC,622D            
  6231  1805           JR 6238               

L04_6233:      ; vient de 04:6227, 04:6236
  6233  86             ADD A,(HL)            
  6234  fe0a           CP 0A                 
  6236  38fb           JR C,6233             
L04_6238:      ; vient de 04:6231
  6238  3270c5         LD (C570),A           
L04_623B:      ; vient de 04:62CB
  623B  3a70c5         LD A,(C570)           
  623E  fdcb14fe       SET 7,(IY+20)         
  6242  fdcb1abe       RES 7,(IY+26)         
L04_6246:      ; vient de 04:62BA
  6246  326fc5         LD (C56F),A           
  6249  f5             PUSH AF               
  624A  cde647         CALL 47E6             
  624D  cdbe43         CALL 43BE             
  6250  f1             POP AF                
  6251  cdb240         CALL 40B2             
  6254  cde647         CALL 47E6             
  6257  cdd243         CALL 43D2             
  625A  cdbe31         CALL 31BE             
  625D  cd387c         CALL 7C38             
  6260  119fc0         LD DE,C09F            ; adresse de _OP3
  6263  cd7b23         CALL 237B             
  6266  13             INC DE                
  6267  cd2611         CALL 1126             ; _MOV10B
  626A  cf             RST 08                
  626B  cda023         CALL 23A0             
  626E  cde647         CALL 47E6             
  6271  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
  6274  cdbd23         CALL 23BD             
  6277  cd847a         CALL 7A84             
  627A  fdcb14de       SET 3,(IY+20)         
  627E  fdcb147e       BIT 7,(IY+20)         
  6282  cc787c         CALL Z,7C78           
  6285  fdcb14be       RES 7,(IY+20)         
  6289  fdcb149e       RES 3,(IY+20)         
  628D  cdee00         CALL 00EE             
  6290  203c           JR NZ,62CE            
  6292  cdbd7b         CALL 7BBD             
  6295  fdcb037e       BIT 7,(IY+3)          ; graphflags
  6299  2021           JR NZ,62BC            
  629B  3a6fc5         LD A,(C56F)           
  629E  b7             OR A                  
  629F  281b           JR Z,62BC             
  62A1  fe7e           CP 7E                 
  62A3  3017           JR NC,62BC            
  62A5  2114c6         LD HL,C614            
  62A8  86             ADD A,(HL)            
  62A9  fdcb0366       BIT 4,(IY+3)          ; graphflags
  62AD  2808           JR Z,62B7             
  62AF  96             SUB (HL)              
  62B0  96             SUB (HL)              
  62B1  3004           JR NC,62B7            
  62B3  fdcb1afe       SET 7,(IY+26)         
L04_62B7:      ; vient de 04:62AD, 04:62B1
  62B7  326fc5         LD (C56F),A           
  62BA  188a           JR 6246               

L04_62BC:      ; vient de 04:6299, 04:629F, 04:62A3
  62BC  fdcb1abe       RES 7,(IY+26)         
  62C0  cd1300         CALL 0013             
  62C3  2009           JR NZ,62CE            
  62C5  cd0a7c         CALL 7C0A             
  62C8  d20462         JP NC,6204            
  62CB  c33b62         JP 623B               

L04_62CE:      ; vient de 04:6207, 04:6290, 04:62C3
  62CE  fdcb1466       BIT 4,(IY+20)         
  62D2  c4726b         CALL NZ,6B72          ; _GRBUFCPY
  62D5  fdcb14a6       RES 4,(IY+20)         
  62D9  fdcb0386       RES 0,(IY+3)          ; graphdraw (graphflags)
  62DD  fdcb038e       RES 1,(IY+3)          ; graphflags
  62E1  e1             POP HL                
  62E2  f1             POP AF                
  62E3  2293d2         LD (D293),HL          
  62E6  e1             POP HL                
  62E7  22aad1         LD (D1AA),HL          
  62EA  e1             POP HL                
  62EB  22acd1         LD (D1AC),HL          
  62EE  e1             POP HL                
  62EF  2258c5         LD (C558),HL          
  62F2  f1             POP AF                
  62F3  2804           JR Z,62F9             
  62F5  fdcb03ee       SET 5,(IY+3)          ; graphflags
L04_62F9:      ; vient de 04:62F3
  62F9  cdf021         CALL 21F0             
  62FC  2a12c8         LD HL,(C812)          
  62FF  cd2522         CALL 2225             ; _RAM_PAGE_7
  6302  cbb6           RES 6,(HL)            
  6304  c3ee00         JP 00EE               

L04_6307:      ; vient de 04:57EB, 04:5828, 04:6310
  6307  3a1ec2         LD A,(C21E)           
  630A  b7             OR A                  
  630B  2805           JR Z,6312             
  630D  cd1663         CALL 6316             
  6310  18f5           JR 6307               

L04_6312:      ; vient de 04:630B
  6312  cd1a3c         CALL 3C1A             
  6315  c8             RET Z                 
L04_6316:      ; vient de 04:55DE, 04:630D
  6316  fdcb118e       RES 1,(IY+17)         
  631A  3a1ec2         LD A,(C21E)           
  631D  b7             OR A                  
  631E  2804           JR Z,6324             
  6320  cda23e         CALL 3EA2             
  6323  c9             RET                   

L04_6324:      ; vient de 04:631E
  6324  cda83e         CALL 3EA8             
  6327  c9             RET                   

L04_6328:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:51D9, 04:5354
  6328  3255c5         LD (C555),A           
  632B  2a56c5         LD HL,(C556)          
  632E  fdcb0356       BIT 2,(IY+3)          ; graphcursor (graphflags)
  6332  2002           JR NZ,6336            
  6334  cbfd           SET 7,L               
L04_6336:      ; vient de 04:6332
  6336  2291c0         LD (C091),HL          ; _OP1+8
  6339  11a4c6         LD DE,C6A4            
  633C  c39a11         JP 119A               ; _MOVFROP1

L04_633F:      ; vient de 00:2F60, 04:597B
  633F  cde22e         CALL 2EE2             
L04_6342:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:5B41
  6342  af             XOR A                 
L04_6343:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:5C90, 04:5F76
  6343  cd062f         CALL 2F06             
  6346  b7             OR A                  
  6347  c9             RET                   

L04_6348:      ; vient de 00:2F66, 04:4DD9
  6348  f5             PUSH AF               
  6349  cd9916         CALL 1699             
  634C  cd1300         CALL 0013             
  634F  200b           JR NZ,635C            
  6351  cd0201         CALL 0102             
  6354  2806           JR Z,635C             
  6356  f1             POP AF                
  6357  cda263         CALL 63A2             
  635A  181f           JR 637B               

L04_635C:      ; vient de 04:634F, 04:6354
  635C  f1             POP AF                
  635D  301c           JR NC,637B            
  635F  2a5dc5         LD HL,(C55D)          
  6362  cd1300         CALL 0013             
  6365  ccf300         CALL Z,00F3           
  6368  200b           JR NZ,6375            
  636A  21c5c6         LD HL,C6C5            
  636D  cdf800         CALL 00F8             
  6370  2003           JR NZ,6375            
  6372  2122c7         LD HL,C722            
L04_6375:      ; vient de 04:6368, 04:6370
  6375  cd9411         CALL 1194             ; _MOV10TOOP2
  6378  cdad63         CALL 63AD             
L04_637B:      ; vient de 04:635A, 04:635D
  637B  cd1300         CALL 0013             
  637E  2807           JR Z,6387             
  6380  cd0248         CALL 4802             
  6383  cd1835         CALL 3518             ; _ABS_MOVFROP1_SET_D
  6386  c9             RET                   

L04_6387:      ; vient de 04:637E
  6387  cdf300         CALL 00F3             
  638A  c45a32         CALL NZ,325A          
  638D  cdfd00         CALL 00FD             
  6390  c45432         CALL NZ,3254          
  6393  cdf800         CALL 00F8             
  6396  c44232         CALL NZ,3242          
  6399  cd0201         CALL 0102             
  639C  c45432         CALL NZ,3254          
  639F  c3cb7d         JP 7DCB               

L04_63A2:      ; vient de 00:365C, 04:6357
  63A2  df             RST 18                
  63A3  cd422f         CALL 2F42             
  63A6  cf             RST 08                
  63A7  cddb21         CALL 21DB             
  63AA  219dc7         LD HL,C79D            
L04_63AD:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:6378
  63AD  e5             PUSH HL               
  63AE  cd7e10         CALL 107E             ; _OP1TOOP4
  63B1  cd1910         CALL 1019             
  63B4  e1             POP HL                
  63B5  2814           JR Z,63CB             
  63B7  f5             PUSH AF               
  63B8  cd0e10         CALL 100E             
  63BB  280d           JR Z,63CA             
  63BD  3806           JR C,63C5             
  63BF  f1             POP AF                
  63C0  3809           JR C,63CB             
L04_63C2:      ; vient de 04:63C6
  63C2  c39c0e         JP 0E9C               

L04_63C5:      ; vient de 04:63BD
  63C5  f1             POP AF                
  63C6  38fa           JR C,63C2             
  63C8  1801           JR 63CB               

L04_63CA:      ; vient de 04:63BB
  63CA  e1             POP HL                
L04_63CB:      ; vient de 04:63B5, 04:63C0, 04:63C8
  63CB  c3df10         JP 10DF               ; _OP4TOOP1

L04_63CE:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:5310, 04:539C, 04:544A, 04:55B0
  63CE  e5             PUSH HL               
  63CF  cda565         CALL 65A5             
  63D2  cd1216         CALL 1612             
  63D5  cd1e3e         CALL 3E1E             
  63D8  cd0164         CALL 6401             
  63DB  e1             POP HL                
  63DC  d1             POP DE                
  63DD  c1             POP BC                
  63DE  ed4393d2       LD (D293),BC          
  63E2  d5             PUSH DE               
  63E3  c38c49         JP 498C               

L04_63E6:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:52AC, 04:5511, 04:5524, 04:556F, 04:558E
  63E6  cd7b64         CALL 647B             
  63E9  326fc5         LD (C56F),A           
  63EC  cdda33         CALL 33DA             ; _RCLX
  63EF  cd1e3e         CALL 3E1E             
  63F2  cdbe31         CALL 31BE             
  63F5  c1             POP BC                
  63F6  cd8a5d         CALL 5D8A             
  63F9  e1             POP HL                
  63FA  2293d2         LD (D293),HL          
  63FD  c5             PUSH BC               
  63FE  cd2364         CALL 6423             
L04_6401:      ; 12 références
  6401  fdcb0346       BIT 0,(IY+3)          ; graphdraw (graphflags)
  6405  c0             RET NZ                
  6406  f5             PUSH AF               
  6407  fdcb046e       BIT 5,(IY+4)          ; grfnoaxis (grfdbflags)
  640B  2007           JR NZ,6414            
  640D  fdcb0476       BIT 6,(IY+4)          ; grflabel (grfdbflags)
  6411  c4ea48         CALL NZ,48EA          
L04_6414:      ; vient de 04:640B
  6414  f1             POP AF                
  6415  c9             RET                   

L04_6416:      ; vient de 04:6C1F, 04:6C4A
  6416  e5             PUSH HL               
  6417  cd1041         CALL 4110             
  641A  0e3d           LD C,3D               
  641C  47             LD B,A                
  641D  e1             POP HL                
  641E  1601           LD D,01               
  6420  c3f66c         JP 6CF6               

L04_6423:      ; ligne du curseur d'après y, rangée en C556h ; y incalculable : bit 7 de (IY+3) ; vient de 04:5543, 04:5D00, 04:63FE
  6423  cd0b00         CALL 000B             
  6426  2847           JR Z,646F             
L04_6428:      ; vient de 00:2F6C
  6428  216f64         LD HL,646F            
  642B  cd410f         CALL 0F41             
  642E  cd1216         CALL 1612             
  6431  cd670f         CALL 0F67             
  6434  cd1300         CALL 0013             
  6437  f5             PUSH AF               
  6438  c43c32         CALL NZ,323C          
  643B  f1             POP AF                
  643C  cc4e32         CALL Z,324E           
  643F  2189c0         LD HL,C089            ; adresse de _OP1
  6442  cd0e40         CALL 400E             
  6445  2028           JR NZ,646F            
  6447  cdaa10         CALL 10AA             ; _OP1TOOP3
  644A  af             XOR A                 
  644B  ed5b63c5       LD DE,(C563)          
  644F  2189c0         LD HL,C089            ; adresse de _OP1
  6452  cd4a40         CALL 404A             
  6455  cde910         CALL 10E9             ; _OP3TOOP1
  6458  47             LD B,A                
  6459  3e01           LD A,01               
  645B  cb48           BIT 1,B               
  645D  2016           JR NZ,6475            
  645F  3e3f           LD A,3F               
  6461  cb40           BIT 0,B               
  6463  2010           JR NZ,6475            
  6465  1189c0         LD DE,C089            ; adresse de _OP1
  6468  cd0341         CALL 4103             
L04_646B:      ; vient de 04:6479
  646B  3256c5         LD (C556),A           
  646E  c9             RET                   

L04_646F:      ; reprise après une erreur, filet posé en 04:6428 ; vient de 04:6034, 04:6426, 04:6445
  646F  3e20           LD A,20               
  6471  fdcb03fe       SET 7,(IY+3)          ; graphflags
L04_6475:      ; vient de 04:645D, 04:6463
  6475  fdcb0396       RES 2,(IY+3)          ; graphcursor (graphflags)
  6479  18f0           JR 646B               

L04_647B:      ; colonne du curseur d'après x, rangée en C557h ; x incalculable : bit 6 de (IY+3) ; vient de 04:5FB7, 04:5FF7, 04:6028, 04:63E6
  647B  cd0b00         CALL 000B             
  647E  283e           JR Z,64BE             
L04_6480:      ; vient de 00:2F72, 04:5531
  6480  21be64         LD HL,64BE            
  6483  cd410f         CALL 0F41             
  6486  cd1216         CALL 1612             
  6489  cd670f         CALL 0F67             
  648C  cd5a32         CALL 325A             
  648F  2189c0         LD HL,C089            ; adresse de _OP1
  6492  cd0e40         CALL 400E             
  6495  2027           JR NZ,64BE            
  6497  cdaa10         CALL 10AA             ; _OP1TOOP3
  649A  af             XOR A                 
  649B  ed5b5dc5       LD DE,(C55D)          
  649F  2189c0         LD HL,C089            ; adresse de _OP1
  64A2  cd4a40         CALL 404A             
  64A5  cde910         CALL 10E9             ; _OP3TOOP1
  64A8  47             LD B,A                
  64A9  af             XOR A                 
  64AA  cb48           BIT 1,B               
  64AC  2016           JR NZ,64C4            
  64AE  3e7e           LD A,7E               
  64B0  cb40           BIT 0,B               
  64B2  2010           JR NZ,64C4            
  64B4  1189c0         LD DE,C089            ; adresse de _OP1
  64B7  cd1041         CALL 4110             
L04_64BA:      ; vient de 04:64C8
  64BA  3257c5         LD (C557),A           
  64BD  c9             RET                   

L04_64BE:      ; reprise après une erreur, filet posé en 04:6480 ; vient de 04:6031, 04:647E, 04:6495
  64BE  3e3f           LD A,3F               
  64C0  fdcb03f6       SET 6,(IY+3)          ; graphflags
L04_64C4:      ; vient de 04:64AC, 04:64B2
  64C4  fdcb0396       RES 2,(IY+3)          ; graphcursor (graphflags)
  64C8  18f0           JR 64BA               

L04_64CA:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:58E4, 04:590D, 04:5919
  64CA  cd4a70         CALL 704A             
  64CD  1803           JR 64D2               

L04_64CF:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:58F2, 04:58FE
  64CF  cd4e70         CALL 704E             
L04_64D2:      ; vient de 04:64CD
  64D2  cf             RST 08                
  64D3  cd5270         CALL 7052             
  64D6  cd4f22         CALL 224F             
  64D9  cd1e11         CALL 111E             ; _OP2TOOP1
L04_64DC:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; 8 références
  64DC  fdcb114e       BIT 1,(IY+17)         
  64E0  c0             RET NZ                
  64E1  cd143c         CALL 3C14             
  64E4  cd903e         CALL 3E90             
  64E7  c9             RET                   

L04_64E8:      ; garde la fenêtre courante (et xRes en mode fonction) en C826h pour ZPREV ; met le bit 7 de (IY+4) ; 9 références
  64E8  2a5dc5         LD HL,(C55D)          
  64EB  1126c8         LD DE,C826            
  64EE  fdcb04fe       SET 7,(IY+4)          ; grfdbflags
  64F2  cd0265         CALL 6502             
  64F5  cdf300         CALL 00F3             
  64F8  c8             RET Z                 
  64F9  21b8c6         LD HL,C6B8            
  64FC  c32611         JP 1126               ; _MOV10B

L04_64FF:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:692F, 04:6934
  64FF  1189c0         LD DE,C089            ; adresse de _OP1
L04_6502:      ; vient de 04:64F2, 04:65EA, 04:65F3, 04:65FC
  6502  013c00         LD BC,003C            
  6505  edb0           LDIR                  
  6507  c9             RET                   

L04_6508:      ; remet à 0 les bits 6 et 7 de (IY+3), coordonnées calculables ; 7 références
  6508  fdcb03d6       SET 2,(IY+3)          ; graphcursor (graphflags)
  650C  fdcb03b6       RES 6,(IY+3)          ; graphflags
  6510  fdcb03be       RES 7,(IY+3)          ; graphflags
  6514  c9             RET                   

L04_6515:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:5D62, 04:5DD0
  6515  af             XOR A                 
  6516  cd1300         CALL 0013             
  6519  c0             RET NZ                
  651A  cdc833         CALL 33C8             
  651D  2011           JR NZ,6530            
  651F  3a55c5         LD A,(C555)           
  6522  fe71           CP 71                 
  6524  c8             RET Z                 
  6525  cdf300         CALL 00F3             
  6528  2808           JR Z,6532             
  652A  fdcb146e       BIT 5,(IY+20)         
  652E  2802           JR Z,6532             
L04_6530:      ; vient de 04:651D
  6530  af             XOR A                 
  6531  c9             RET                   

L04_6532:      ; vient de 04:6528, 04:652E, 04:6C59
  6532  213b65         LD HL,653B            
  6535  010d00         LD BC,000D            
  6538  edb1           CPIR                  
  653A  c9             RET                   

; table de pointeurs vers du code
  653B  dw 6D79h        ; L04_6D79
  653D  dw 557Fh        ; L04_557F

  653F  db "W[]acgiq{"

L04_6548:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:533A, 04:5369
  6548  fdcb0356       BIT 2,(IY+3)          ; graphcursor (graphflags)
  654C  280b           JR Z,6559             
L04_654E:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; 8 références
  654E  fdcb0376       BIT 6,(IY+3)          ; graphflags
L04_6552:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h)
  6552  2005           JR NZ,6559            
  6554  fdcb037e       BIT 7,(IY+3)          ; graphflags
  6558  c8             RET Z                 
L04_6559:      ; vient de 04:654C, 04:6552
  6559  e1             POP HL                
  655A  c34750         JP 5047               

L04_655D:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h)
  655D  cd7a4d         CALL 4D7A             
  6560  cd5a3e         CALL 3E5A             
  6563  fdcb01a6       RES 4,(IY+1)          
  6567  fdcb1896       RES 2,(IY+24)         ; new_grf_flgs
  656B  1817           JR 6584               

L04_656D:      ; vient de 00:3E84
  656D  cd7a4d         CALL 4D7A             
  6570  cd5a3e         CALL 3E5A             
  6573  fdcb01a6       RES 4,(IY+1)          
  6577  fdcb1896       RES 2,(IY+24)         ; new_grf_flgs
  657B  1814           JR 6591               

L04_657D:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h)
  657D  fdcb1e46       BIT 0,(IY+30)         
  6581  c4fa3a         CALL NZ,3AFA          
L04_6584:      ; vient de 04:656B
  6584  210ffc         LD HL,FC0F            
  6587  111000         LD DE,0010            
  658A  0640           LD B,40               
L04_658C:      ; vient de 04:658F
  658C  cb8e           RES 1,(HL)            
  658E  19             ADD HL,DE             
  658F  10fb           DJNZ 658C             
L04_6591:      ; vient de 04:657B
  6591  fdcb1e96       RES 2,(IY+30)         
  6595  fdcb1e9e       RES 3,(IY+30)         
L04_6599:      ; vient de 00:2F7E
  6599  fdcb029e       RES 3,(IY+2)          ; plotflags/grfmodeflags
  659D  fdcb038e       RES 1,(IY+3)          ; graphflags
  65A1  fdcb039e       RES 3,(IY+3)          ; graphflags
L04_65A5:      ; 12 références
  65A5  f5             PUSH AF               
  65A6  fdcb0246       BIT 0,(IY+2)          ; plotflags/grfmodeflags
  65AA  2813           JR Z,65BF             
  65AC  e5             PUSH HL               
  65AD  d5             PUSH DE               
  65AE  2aa8d1         LD HL,(D1A8)          
  65B1  ed5b8dd2       LD DE,(D28D)          
  65B5  cd0701         CALL 0107             
  65B8  3003           JR NC,65BD            
  65BA  228dd2         LD (D28D),HL          
L04_65BD:      ; vient de 04:65B8
  65BD  d1             POP DE                
  65BE  e1             POP HL                
L04_65BF:      ; vient de 04:65AA
  65BF  fdcb0286       RES 0,(IY+2)          ; plotflags/grfmodeflags
  65C3  af             XOR A                 
  65C4  3255c5         LD (C555),A           
  65C7  fdcb0396       RES 2,(IY+3)          ; graphcursor (graphflags)
  65CB  f1             POP AF                
  65CC  c9             RET                   

L04_65CD:      ; remet tous les réglages du graphe à leurs valeurs de départ ; vient de 00:2F84, 04:7EDB
  65CD  f5             PUSH AF               
  65CE  c5             PUSH BC               
  65CF  d5             PUSH DE               
  65D0  e5             PUSH HL               
  65D1  af             XOR A                 
  65D2  3267c6         LD (C667),A           
  65D5  32c4c6         LD (C6C4),A           
  65D8  3221c7         LD (C721),A           
  65DB  327ec7         LD (C77E),A           
  65DE  cd7868         CALL 6878             
  65E1  cdd16a         CALL 6AD1             
  65E4  11e3c6         LD DE,C6E3            
  65E7  2168c6         LD HL,C668            
  65EA  cd0265         CALL 6502             
  65ED  1140c7         LD DE,C740            
  65F0  2168c6         LD HL,C668            
  65F3  cd0265         CALL 6502             
  65F6  11b1c7         LD DE,C7B1            
  65F9  2168c6         LD HL,C668            
  65FC  cd0265         CALL 6502             
  65FF  cd026b         CALL 6B02             
  6602  cd396b         CALL 6B39             
  6605  cd0c6b         CALL 6B0C             
  6608  11a6c5         LD DE,C5A6            
  660B  2189c7         LD HL,C789            
  660E  016400         LD BC,0064            
  6611  edb0           LDIR                  
  6613  21b8c6         LD HL,C6B8            
  6616  cd2611         CALL 1126             ; _MOV10B
  6619  1188c5         LD DE,C588            
  661C  21c5c6         LD HL,C6C5            
  661F  011e00         LD BC,001E            
  6622  edb0           LDIR                  
  6624  fd7e1a         LD A,(IY+26)          
  6627  e6e0           AND E0                
  6629  c601           ADD A,01              
  662B  fd771a         LD (IY+26),A          
  662E  3e0f           LD A,0F               
  6630  cdb317         CALL 17B3             
  6633  11fcc7         LD DE,C7FC            
  6636  cd9a11         CALL 119A             ; _MOVFROP1
  6639  3e11           LD A,11               
  663B  32efc7         LD (C7EF),A           
  663E  32f0c7         LD (C7F0),A           
  6641  3c             INC A                 
  6642  32f1c7         LD (C7F1),A           
  6645  cdc711         CALL 11C7             ; _op1set1
  6648  1106c8         LD DE,C806            
  664B  cd9a11         CALL 119A             ; _MOVFROP1
  664E  21fdfb         LD HL,FBFD            
  6651  228ac0         LD (C08A),HL          ; _OP1EXPM
  6654  1115c6         LD DE,C615            
  6657  cd9a11         CALL 119A             ; _MOVFROP1
  665A  21fbfb         LD HL,FBFB            
  665D  228ac0         LD (C08A),HL          ; _OP1EXPM
  6660  cd9a11         CALL 119A             ; _MOVFROP1
  6663  cd2112         CALL 1221             ; _OP1SET0
  6666  11f2c7         LD DE,C7F2            
  6669  cd9a11         CALL 119A             ; _MOVFROP1
  666C  3e40           LD A,40               
  666E  328cc0         LD (C08C),A           ; _OP1M
  6671  1129c6         LD DE,C629            
  6674  cd9a11         CALL 119A             ; _MOVFROP1
  6677  cd9a11         CALL 119A             ; _MOVFROP1
  667A  218c00         LD HL,008C            
  667D  2286c5         LD (C586),HL          
  6680  215b00         LD HL,005B            
  6683  2265c6         LD (C665),HL          
  6686  215b00         LD HL,005B            
  6689  22c2c6         LD (C6C2),HL          
  668C  215b00         LD HL,005B            
  668F  221fc7         LD (C71F),HL          
  6692  219200         LD HL,0092            
  6695  227cc7         LD (C77C),HL          
  6698  c3856e         JP 6E85               

L04_669B:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:555D
  669B  21a4c6         LD HL,C6A4            
  669E  e7             RST 20                
  669F  13             INC DE                
  66A0  cd2611         CALL 1126             ; _MOV10B
  66A3  cd1910         CALL 1019             
  66A6  d8             RET C                 
  66A7  c3dd0e         JP 0EDD               

L04_66AA:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:52E1, 04:5560
  66AA  2e05           LD L,05               
  66AC  3a59c5         LD A,(C559)           
L04_66AF:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:523C
  66AF  fe0a           CP 0A                 
  66B1  3801           JR C,66B4             
  66B3  2c             INC L                 
L04_66B4:      ; vient de 04:66B1
  66B4  2600           LD H,00               
L04_66B6:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:4286
  66B6  cd741f         CALL 1F74             
  66B9  eb             EX DE,HL              
  66BA  78             LD A,B                
  66BB  cd943d         CALL 3D94             
  66BE  cdce18         CALL 18CE             ; _inc_ptr_ahl
  66C1  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  66C4  cdd718         CALL 18D7             ; _dec_ptr_ahl
  66C7  cd8018         CALL 1880             ; _load_ram_ahl
  66CA  3600           LD (HL),00            
  66CC  c9             RET                   

L04_66CD:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:5280, 04:52E4, 04:5563
  66CD  3a59c5         LD A,(C559)           
L04_66D0:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:525A
  66D0  cdab70         CALL 70AB             
  66D3  2189c0         LD HL,C089            ; adresse de _OP1
  66D6  af             XOR A                 
  66D7  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  66DA  3e3b           LD A,3B               
  66DC  77             LD (HL),A             
  66DD  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  66E0  c602           ADD A,02              
  66E2  6f             LD L,A                
  66E3  2600           LD H,00               
  66E5  7c             LD A,H                
  66E6  cd3638         CALL 3836             
  66E9  c9             RET                   

L04_66EA:      ; vient de 00:3362, 04:6705
  66EA  2a5dc5         LD HL,(C55D)          
  66ED  e7             RST 20                
  66EE  cd1a30         CALL 301A             
  66F1  cd9e39         CALL 399E             ; _TIMESPT5
  66F4  cd1611         CALL 1116             ; _OP1TOOP5
  66F7  2a63c5         LD HL,(C563)          
  66FA  e7             RST 20                
  66FB  cd1a30         CALL 301A             
  66FE  cd9e39         CALL 399E             ; _TIMESPT5
  6701  c9             RET                   

L04_6702:      ; vient de 00:335C
  6702  d5             PUSH DE               
  6703  f5             PUSH AF               
  6704  e5             PUSH HL               
  6705  cdea66         CALL 66EA             
  6708  cd3b22         CALL 223B             
  670B  181b           JR 6728               

L04_670D:      ; ZIN, ZOUT, ZOOMX, ZOOMY : nouvelles bornes autour du point choisi, facteurs (HL) pour y et (DE) pour x, inverses si retenue ; fenêtre précédente gardée ; vient de 04:55D5, 04:56A3
  670D  d5             PUSH DE               
  670E  f5             PUSH AF               
  670F  e5             PUSH HL               
  6710  cd1300         CALL 0013             
  6713  280c           JR Z,6721             
  6715  cd0248         CALL 4802             
  6718  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
  671B  df             RST 18                
  671C  cd7e32         CALL 327E             
  671F  1807           JR 6728               

L04_6721:      ; vient de 04:6713
  6721  cdda33         CALL 33DA             ; _RCLX
  6724  df             RST 18                
  6725  cde033         CALL 33E0             ; _RCLY
L04_6728:      ; vient de 04:670B, 04:671F
  6728  cd1611         CALL 1116             ; _OP1TOOP5
  672B  2a63c5         LD HL,(C563)          
  672E  d1             POP DE                
  672F  f1             POP AF                
  6730  f5             PUSH AF               
  6731  cd6367         CALL 6763             
  6734  cd9010         CALL 1090             ; _OP4TOOP2
  6737  cdc721         CALL 21C7             
  673A  cd9c22         CALL 229C             
  673D  2a5dc5         LD HL,(C55D)          
  6740  f1             POP AF                
  6741  d1             POP DE                
  6742  cd6367         CALL 6763             
L04_6745:      ; vient de 00:2F8A
  6745  cde864         CALL 64E8             
  6748  ed5b5dc5       LD DE,(C55D)          
  674C  cd9a11         CALL 119A             ; _MOVFROP1
  674F  21aac0         LD HL,C0AA            ; adresse de _OP4
  6752  cd2611         CALL 1126             ; _MOV10B
  6755  cde321         CALL 21E3             
  6758  ed5b63c5       LD DE,(C563)          
  675C  cd9a11         CALL 119A             ; _MOVFROP1
  675F  23             INC HL                
  6760  c32611         JP 1126               ; _MOV10B

L04_6763:      ; un axe d'un zoom par facteur : demi-largeur × facteur (ou son inverse si retenue) de part et d'autre du centre ; vient de 04:6731, 04:6742
  6763  f5             PUSH AF               
  6764  d5             PUSH DE               
  6765  cd9411         CALL 1194             ; _MOV10TOOP2
  6768  e7             RST 20                
  6769  cd8c39         CALL 398C             ; _FPSUB
  676C  cd9e39         CALL 399E             ; _TIMESPT5
  676F  cd7e10         CALL 107E             ; _OP1TOOP4
  6772  e1             POP HL                
  6773  e7             RST 20                
  6774  f1             POP AF                
  6775  dcf839         CALL C,39F8           ; _FPRECIP
  6778  cd9010         CALL 1090             ; _OP4TOOP2
  677B  ef             RST 28                
  677C  cd7e10         CALL 107E             ; _OP1TOOP4
  677F  cdb210         CALL 10B2             ; _OP5TOOP2
L04_6782:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:6A15
  6782  f7             RST 30                
  6783  cd0038         CALL 3800             ; _RNDGUARD
  6786  cd1216         CALL 1612             
  6789  cd9010         CALL 1090             ; _OP4TOOP2
  678C  cd7e10         CALL 107E             ; _OP1TOOP4
  678F  cde410         CALL 10E4             ; _OP5TOOP1
  6792  cd8c39         CALL 398C             ; _FPSUB
  6795  cd0038         CALL 3800             ; _RNDGUARD
  6798  c31216         JP 1612               

L04_679B:      ; Δy = (yMax - yMin) / 62 en C647h, inverse arrondi en C65Bh ; vient de 04:4594, 04:69C6, 04:6AF3, 04:71BA
  679B  2a63c5         LD HL,(C563)          
  679E  013e00         LD BC,003E            
  67A1  1147c6         LD DE,C647            
L04_67A4:      ; vient de 04:6804
  67A4  d5             PUSH DE               
  67A5  c5             PUSH BC               
  67A6  1194c0         LD DE,C094            ; adresse de _OP2
  67A9  cd2611         CALL 1126             ; _MOV10B
  67AC  cd2111         CALL 1121             
  67AF  cd8c39         CALL 398C             ; _FPSUB
  67B2  cddf15         CALL 15DF             
  67B5  c2e10e         JP NZ,0EE1            
  67B8  e1             POP HL                
  67B9  cdd417         CALL 17D4             
  67BC  cda439         CALL 39A4             ; _FPDIV
  67BF  ed5b8ac0       LD DE,(C08A)          ; _OP1EXPM
  67C3  211900         LD HL,0019            
  67C6  19             ADD HL,DE             
  67C7  dae10e         JP C,0EE1             
  67CA  cd1216         CALL 1612             
  67CD  cd6014         CALL 1460             
  67D0  cae10e         JP Z,0EE1             
  67D3  d1             POP DE                
  67D4  d5             PUSH DE               
  67D5  cd9a11         CALL 119A             ; _MOVFROP1
  67D8  cdf839         CALL 39F8             ; _FPRECIP
  67DB  218ec0         LD HL,C08E            ; adresse de _OP1+5
  67DE  0603           LD B,03               
  67E0  3e05           LD A,05               
  67E2  cd7841         CALL 4178             
  67E5  218ec0         LD HL,C08E            ; adresse de _OP1+5
  67E8  7e             LD A,(HL)             
  67E9  e6f0           AND F0                
  67EB  77             LD (HL),A             
  67EC  23             INC HL                
  67ED  0604           LD B,04               
  67EF  cd4112         CALL 1241             
  67F2  211400         LD HL,0014            
  67F5  d1             POP DE                
  67F6  19             ADD HL,DE             
  67F7  eb             EX DE,HL              
  67F8  c39a11         JP 119A               ; _MOVFROP1

L04_67FB:      ; Δx = (xMax - xMin) / 126 en C63Dh, inverse arrondi en C651h ; erreur GRAPH WINDOW si la fenêtre est vide ou renversée ; vient de 04:69C3, 04:6AF0, 04:71BD
  67FB  2a5dc5         LD HL,(C55D)          
  67FE  017e00         LD BC,007E            
  6801  113dc6         LD DE,C63D            
  6804  cda467         CALL 67A4             
L04_6807:      ; vient de 04:6141
  6807  2a5dc5         LD HL,(C55D)          
  680A  ed5b3ec6       LD DE,(C63E)          
L04_680E:      ; vient de 00:2FF6, 04:459E
  680E  d5             PUSH DE               
  680F  e7             RST 20                
  6810  cd9411         CALL 1194             ; _MOV10TOOP2
  6813  3a8cc0         LD A,(C08C)           ; _OP1M
  6816  b7             OR A                  
  6817  281f           JR Z,6838             
  6819  3a97c0         LD A,(C097)           ; _OP2M
  681C  b7             OR A                  
  681D  2819           JR Z,6838             
  681F  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  6822  ed5b95c0       LD DE,(C095)          ; _OP2EXPM
  6826  cd0701         CALL 0107             
  6829  3001           JR NC,682C            
  682B  eb             EX DE,HL              
L04_682C:      ; vient de 04:6829
  682C  11f4ff         LD DE,FFF4            
  682F  19             ADD HL,DE             
  6830  d1             POP DE                
  6831  b7             OR A                  
  6832  ed52           SBC HL,DE             
  6834  d2e10e         JP NC,0EE1            
  6837  c9             RET                   

L04_6838:      ; vient de 04:6817, 04:681D
  6838  d1             POP DE                
  6839  c9             RET                   

L04_683A:      ; range le format courant (IY+4) dans la case du mode quitté et efface les bits de mode ; vient de 04:6875, 04:689A, 04:68AD, 04:68C0
  683A  fd7e04         LD A,(IY+4)           
  683D  cbbf           RES 7,A               
  683F  cdf300         CALL 00F3             
  6842  2814           JR Z,6858             
  6844  3267c6         LD (C667),A           
L04_6847:      ; partie de l'écran confirmation d'une remise à zéro (contexte 04:7E84h) ; vient de 04:6860, 04:686A, 04:686F, 04:6878
  6847  fdcb02ae       RES 5,(IY+2)          ; grfpolarm (plotflags/grfmodeflags)
  684B  fdcb02b6       RES 6,(IY+2)          ; grfparamm (plotflags/grfmodeflags)
  684F  fdcb02be       RES 7,(IY+2)          ; grfrecurm (plotflags/grfmodeflags)
  6853  fdcb02a6       RES 4,(IY+2)          ; grffuncm (plotflags/grfmodeflags)
  6857  c9             RET                   

L04_6858:      ; vient de 04:6842
  6858  cdf800         CALL 00F8             
  685B  2805           JR Z,6862             
  685D  32c4c6         LD (C6C4),A           
  6860  18e5           JR 6847               

L04_6862:      ; vient de 04:685B
  6862  cdfd00         CALL 00FD             
  6865  2805           JR Z,686C             
  6867  3221c7         LD (C721),A           
  686A  18db           JR 6847               

L04_686C:      ; vient de 04:6865
  686C  327ec7         LD (C77E),A           
  686F  18d6           JR 6847               

L04_6871:      ; passe en mode fonction : format et fenêtre de ce mode ; vient de 00:3B3C
  6871  cdf300         CALL 00F3             
  6874  c0             RET NZ                
  6875  cd3a68         CALL 683A             
L04_6878:      ; partie de l'écran confirmation d'une remise à zéro (contexte 04:7E84h) ; vient de 04:65DE
  6878  cd4768         CALL 6847             
  687B  fdcb02e6       SET 4,(IY+2)          ; grffuncm (plotflags/grfmodeflags)
  687F  21cf68         LD HL,68CF            
  6882  3a67c6         LD A,(C667)           
L04_6885:      ; vient de 04:68A7, 04:68BA, 04:68CD
  6885  fd7704         LD (IY+4),A           
  6888  010c00         LD BC,000C            
  688B  115dc5         LD DE,C55D            
  688E  edb0           LDIR                  
  6890  cdea3b         CALL 3BEA             
  6893  c3cc00         JP 00CC               

L04_6896:      ; passe en mode polaire : format et fenêtre de ce mode ; vient de 00:3B42
  6896  cdf800         CALL 00F8             
  6899  c0             RET NZ                
  689A  cd3a68         CALL 683A             
  689D  fdcb02ee       SET 5,(IY+2)          ; grfpolarm (plotflags/grfmodeflags)
  68A1  21db68         LD HL,68DB            
  68A4  3ac4c6         LD A,(C6C4)           
  68A7  18dc           JR 6885               

L04_68A9:      ; passe en mode paramétrique : format et fenêtre de ce mode ; vient de 00:3B48
  68A9  cdfd00         CALL 00FD             
  68AC  c0             RET NZ                
  68AD  cd3a68         CALL 683A             
  68B0  fdcb02f6       SET 6,(IY+2)          ; grfparamm (plotflags/grfmodeflags)
  68B4  21e768         LD HL,68E7            
  68B7  3a21c7         LD A,(C721)           
  68BA  18c9           JR 6885               

L04_68BC:      ; passe en mode équations différentielles : format et fenêtre de ce mode ; vient de 00:3B4E
  68BC  cd0201         CALL 0102             
  68BF  c0             RET NZ                
  68C0  cd3a68         CALL 683A             
  68C3  fdcb02fe       SET 7,(IY+2)          ; grfrecurm (plotflags/grfmodeflags)
  68C7  21f368         LD HL,68F3            
  68CA  3a7ec7         LD A,(C77E)           
  68CD  18b6           JR 6885               

; Adresses des six nombres de la fenêtre de chaque mode : fonction (68CFh), polaire (68DBh), paramétrique (68E7h), équations différentielles (68F3h)
  68CF  dw C668h,C672h,C67Ch,C686h,C690h,C69Ah,C6E3h,C6EDh
  68DF  dw C6F7h,C701h,C70Bh,C715h,C740h,C74Ah,C754h,C75Eh
  68EF  dw C768h,C772h,C7B1h,C7BBh,C7C5h,C7CFh,C7D9h,C7E3h

L04_68FF:      ; ZDECM : x de -6,3 à 6,3, y de -3,1 à 3,1 ; vient de 00:339E, 04:5862
  68FF  cde864         CALL 64E8             
  6902  cdc711         CALL 11C7             ; _op1set1
  6905  ed5b61c5       LD DE,(C561)          
  6909  cd9a11         CALL 119A             ; _MOVFROP1
  690C  ed5b67c5       LD DE,(C567)          
  6910  cd9a11         CALL 119A             ; _MOVFROP1
  6913  3e63           LD A,63               
  6915  328cc0         LD (C08C),A           ; _OP1M
  6918  cd806a         CALL 6A80             
  691B  3e31           LD A,31               
  691D  328cc0         LD (C08C),A           ; _OP1M
  6920  c37c6a         JP 6A7C               

L04_6923:      ; ZPREV : échange la fenêtre et la copie de C826h ; vient de 00:3398, 04:5847
  6923  2a5dc5         LD HL,(C55D)          
  6926  fdcb047e       BIT 7,(IY+4)          ; grfdbflags
  692A  2808           JR Z,6934             
  692C  2126c8         LD HL,C826            
  692F  cdff64         CALL 64FF             
  6932  1806           JR 693A               

L04_6934:      ; vient de 04:692A
  6934  cdff64         CALL 64FF             
  6937  21b8c6         LD HL,C6B8            
L04_693A:      ; vient de 04:6932
  693A  cd2611         CALL 1126             ; _MOV10B
  693D  cde864         CALL 64E8             
  6940  1189c0         LD DE,C089            ; adresse de _OP1
  6943  37             SCF                   
  6944  cd9b69         CALL 699B             
  6947  cdf300         CALL 00F3             
  694A  c8             RET Z                 
  694B  04             INC B                 
  694C  21b8c6         LD HL,C6B8            
  694F  1851           JR 69A2               

L04_6951:      ; ZRCL : fenêtre reprise de la mémoire de zoom ; vient de 00:33A4, 04:583E
  6951  cde864         CALL 64E8             
  6954  37             SCF                   
L04_6955:      ; vient de 04:69BE
  6955  f5             PUSH AF               
  6956  cdf800         CALL 00F8             
  6959  2812           JR Z,696D             
  695B  21c5c6         LD HL,C6C5            
  695E  1188c5         LD DE,C588            
  6961  0603           LD B,03               
  6963  f1             POP AF                
  6964  f5             PUSH AF               
  6965  3801           JR C,6968             
  6967  eb             EX DE,HL              
L04_6968:      ; vient de 04:6965
  6968  cdab69         CALL 69AB             
  696B  181a           JR 6987               

L04_696D:      ; vient de 04:6959
  696D  2122c7         LD HL,C722            
  6970  11b0c5         LD DE,C5B0            
  6973  0609           LD B,09               
  6975  cdfd00         CALL 00FD             
  6978  2027           JR NZ,69A1            
  697A  2189c7         LD HL,C789            
  697D  11a6c5         LD DE,C5A6            
  6980  060a           LD B,0A               
  6982  cd0201         CALL 0102             
  6985  201a           JR NZ,69A1            
L04_6987:      ; vient de 04:696B
  6987  11cec5         LD DE,C5CE            
  698A  f1             POP AF                
  698B  cd9b69         CALL 699B             
  698E  cdf300         CALL 00F3             
  6991  c8             RET Z                 
  6992  04             INC B                 
  6993  21b8c6         LD HL,C6B8            
  6996  110ac6         LD DE,C60A            
  6999  1807           JR 69A2               

L04_699B:      ; copie les six nombres de la fenêtre du mode courant depuis DE (retenue mise) ou vers DE ; vient de 04:6944, 04:698B
  699B  f5             PUSH AF               
  699C  2a5dc5         LD HL,(C55D)          
  699F  0606           LD B,06               
L04_69A1:      ; vient de 04:6978, 04:6985
  69A1  f1             POP AF                
L04_69A2:      ; vient de 04:694F, 04:6999
  69A2  f5             PUSH AF               
  69A3  3801           JR C,69A6             
  69A5  eb             EX DE,HL              
L04_69A6:      ; vient de 04:69A3
  69A6  cdab69         CALL 69AB             
  69A9  f1             POP AF                
  69AA  c9             RET                   

L04_69AB:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:6968, 04:69A6, 04:69BA
  69AB  cdf016         CALL 16F0             
  69AE  eb             EX DE,HL              
  69AF  c5             PUSH BC               
  69B0  d5             PUSH DE               
  69B1  cd2611         CALL 1126             ; _MOV10B
  69B4  eb             EX DE,HL              
  69B5  e3             EX (SP),HL            
  69B6  cbb6           RES 6,(HL)            
  69B8  e1             POP HL                
  69B9  c1             POP BC                
  69BA  10ef           DJNZ 69AB             
  69BC  c9             RET                   

L04_69BD:      ; ZSTO : fenêtre copiée dans la mémoire de zoom ; vient de 04:5874
  69BD  b7             OR A                  
  69BE  1895           JR 6955               

L04_69C0:      ; ZSQR : Δx = 0,8363636 × Δy autour du centre de la fenêtre ; vient de 00:3392, 04:5859
  69C0  cdcc00         CALL 00CC             
  69C3  cdfb67         CALL 67FB             
  69C6  cd9b67         CALL 679B             
  69C9  212a6a         LD HL,6A2A            
  69CC  cd410f         CALL 0F41             
  69CF  21346a         LD HL,6A34            
  69D2  cd9411         CALL 1194             ; _MOV10TOOP2
  69D5  2147c6         LD HL,C647            
  69D8  e7             RST 20                
  69D9  ef             RST 28                
  69DA  213dc6         LD HL,C63D            
  69DD  cd0e10         CALL 100E             
  69E0  3809           JR C,69EB             
  69E2  2842           JR Z,6A26             
  69E4  2a5dc5         LD HL,(C55D)          
  69E7  3e3f           LD A,3F               
  69E9  1812           JR 69FD               

L04_69EB:      ; vient de 04:69E0
  69EB  cd1e11         CALL 111E             ; _OP2TOOP1
  69EE  21346a         LD HL,6A34            
  69F1  cd9411         CALL 1194             ; _MOV10TOOP2
  69F4  cda439         CALL 39A4             ; _FPDIV
  69F7  2a63c5         LD HL,(C563)          
  69FA  3e1f           LD A,1F               
  69FC  37             SCF                   
L04_69FD:      ; vient de 04:69E9
  69FD  f5             PUSH AF               
  69FE  e5             PUSH HL               
  69FF  cdb817         CALL 17B8             
  6A02  ef             RST 28                
  6A03  cd7e10         CALL 107E             ; _OP1TOOP4
  6A06  e1             POP HL                
  6A07  e5             PUSH HL               
  6A08  cd9311         CALL 1193             
  6A0B  f7             RST 30                
  6A0C  cd9e39         CALL 399E             ; _TIMESPT5
  6A0F  cd1611         CALL 1116             ; _OP1TOOP5
  6A12  cd9010         CALL 1090             ; _OP4TOOP2
  6A15  cd8267         CALL 6782             
  6A18  cde864         CALL 64E8             
  6A1B  d1             POP DE                
  6A1C  cd9a11         CALL 119A             ; _MOVFROP1
  6A1F  21aac0         LD HL,C0AA            ; adresse de _OP4
  6A22  cd2611         CALL 1126             ; _MOV10B
  6A25  f1             POP AF                
L04_6A26:      ; vient de 04:69E2
  6A26  cd670f         CALL 0F67             
  6A29  c9             RET                   

L04_6A2A:      ; filet d'erreur de ZSQR : une erreur de numéro 1 à 5 devient l'erreur 21 ZOOM ; reprise après une erreur, filets posés en 04:55C8, 04:5669, 04:5689, 04:5696, 04:69C9
  6A2A  e67f           AND 7F                
  6A2C  fe06           CP 06                 
  6A2E  d2160f         JP NC,0F16            
  6A31  c3e50e         JP 0EE5               

  6A34  db 00h,FFh,FBh,83h,63h,63h,63h,63h,63h,64h   ; nombre 8.3636363636364e-1

L04_6A3E:      ; ZTRIG : x de -472,5 à 472,5 degrés, y de -4 à 4 ; vient de 00:3386, 04:58A3
  6A3E  cde864         CALL 64E8             
  6A41  3e5a           LD A,5A               
  6A43  cdb317         CALL 17B3             
  6A46  fdcb0056       BIT 2,(IY+0)          ; trigdeg (trigflags)
  6A4A  cc3038         CALL Z,3830           
  6A4D  ed5b61c5       LD DE,(C561)          
  6A51  cd9a11         CALL 119A             ; _MOVFROP1
  6A54  3e2f           LD A,2F               
  6A56  cdb317         CALL 17B3             
  6A59  3e02           LD A,02               
  6A5B  328ac0         LD (C08A),A           ; _OP1EXPM
  6A5E  3e25           LD A,25               
  6A60  328dc0         LD (C08D),A           ; _OP1+4
  6A63  fdcb0056       BIT 2,(IY+0)          ; trigdeg (trigflags)
  6A67  cc3038         CALL Z,3830           
  6A6A  cd806a         CALL 6A80             
  6A6D  cdc711         CALL 11C7             ; _op1set1
  6A70  ed5b67c5       LD DE,(C567)          
  6A74  cd9a11         CALL 119A             ; _MOVFROP1
  6A77  3e40           LD A,40               
  6A79  328cc0         LD (C08C),A           ; _OP1M
L04_6A7C:      ; yMin = -OP1 et yMax = OP1 ; vient de 04:6920, 04:6AEA
  6A7C  3e06           LD A,06               
  6A7E  1802           JR 6A82               

L04_6A80:      ; xMin = -OP1 et xMax = OP1 ; vient de 04:6918, 04:6A6A, 04:6AED
  6A80  3e04           LD A,04               
L04_6A82:      ; vient de 04:6A7E
  6A82  f5             PUSH AF               
  6A83  cd1611         CALL 1116             ; _OP1TOOP5
  6A86  cd8e3d         CALL 3D8E             
  6A89  f1             POP AF                
  6A8A  f5             PUSH AF               
  6A8B  cd2a32         CALL 322A             
  6A8E  cde410         CALL 10E4             ; _OP5TOOP1
  6A91  f1             POP AF                
  6A92  3c             INC A                 
  6A93  cd2a32         CALL 322A             
  6A96  c3e410         JP 10E4               ; _OP5TOOP1

L04_6A99:      ; vient de 00:2F90
  6A99  cdc711         CALL 11C7             ; _op1set1
  6A9C  11e2c5         LD DE,C5E2            
  6A9F  cd9a11         CALL 119A             ; _MOVFROP1
  6AA2  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  6AA5  34             INC (HL)              
  6AA6  11d8c5         LD DE,C5D8            
  6AA9  cd9a11         CALL 119A             ; _MOVFROP1
  6AAC  cd8e3d         CALL 3D8E             
  6AAF  11cec5         LD DE,C5CE            
  6AB2  cd9a11         CALL 119A             ; _MOVFROP1
  6AB5  21cec5         LD HL,C5CE            
  6AB8  11ecc5         LD DE,C5EC            
  6ABB  011e00         LD BC,001E            
  6ABE  edb0           LDIR                  
  6AC0  21b0c5         LD HL,C5B0            
  6AC3  cd3c6b         CALL 6B3C             
  6AC6  11a6c5         LD DE,C5A6            
  6AC9  cdb10f         CALL 0FB1             
  6ACC  2188c5         LD HL,C588            
  6ACF  186b           JR 6B3C               

L04_6AD1:      ; ZSTD : fenêtre de -10 à 10, graduations à 1, bornes standard du mode ; vient de 00:337A, 04:5835, 04:65E1
  6AD1  cdc711         CALL 11C7             ; _op1set1
  6AD4  3e02           LD A,02               
  6AD6  cd2a32         CALL 322A             
  6AD9  3e03           LD A,03               
  6ADB  cd2a32         CALL 322A             
  6ADE  3e3b           LD A,3B               
  6AE0  cdf300         CALL 00F3             
  6AE3  c42a32         CALL NZ,322A          
  6AE6  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  6AE9  34             INC (HL)              
  6AEA  cd7c6a         CALL 6A7C             
  6AED  cd806a         CALL 6A80             
  6AF0  cdfb67         CALL 67FB             
  6AF3  cd9b67         CALL 679B             
  6AF6  cd1300         CALL 0013             
  6AF9  ccf300         CALL Z,00F3           
  6AFC  c0             RET NZ                
  6AFD  cdf800         CALL 00F8             
  6B00  2805           JR Z,6B07             
L04_6B02:      ; bornes standard de θ ou de t : 0, 2π et π/24 (360 et 7,5 en degrés) ; avec HL = C6C5h ; vient de 04:65FF
  6B02  21c5c6         LD HL,C6C5            
  6B05  1835           JR 6B3C               

L04_6B07:      ; vient de 04:6B00
  6B07  cdfd00         CALL 00FD             
  6B0A  202d           JR NZ,6B39            
L04_6B0C:      ; vient de 04:6605
  6B0C  210010         LD HL,1000            
  6B0F  22edc7         LD (C7ED),HL          
  6B12  3e11           LD A,11               
  6B14  32efc7         LD (C7EF),A           
  6B17  32f0c7         LD (C7F0),A           
  6B1A  3c             INC A                 
  6B1B  32f1c7         LD (C7F1),A           
  6B1E  2193c7         LD HL,C793            
  6B21  cd3c6b         CALL 6B3C             
  6B24  1189c7         LD DE,C789            
  6B27  cdb10f         CALL 0FB1             
  6B2A  cdc711         CALL 11C7             ; _op1set1
  6B2D  21fdfb         LD HL,FBFD            
  6B30  228ac0         LD (C08A),HL          ; _OP1EXPM
  6B33  117fc7         LD DE,C77F            
  6B36  c39a11         JP 119A               ; _MOVFROP1

L04_6B39:      ; vient de 04:6602, 04:6B0A
  6B39  2122c7         LD HL,C722            
L04_6B3C:      ; bornes standard de θ ou de t : 0, 2π et π/24 (360 et 7,5 en degrés) ; vient de 04:6AC3, 04:6ACF, 04:6B05, 04:6B21
  6B3C  cd2412         CALL 1224             
  6B3F  cdc26d         CALL 6DC2             
  6B42  110a00         LD DE,000A            
  6B45  19             ADD HL,DE             
  6B46  e5             PUSH HL               
  6B47  cd2112         CALL 1221             ; _OP1SET0
  6B4A  3e75           LD A,75               
  6B4C  328cc0         LD (C08C),A           ; _OP1M
  6B4F  fdcb0056       BIT 2,(IY+0)          ; trigdeg (trigflags)
  6B53  cc3038         CALL Z,3830           
  6B56  d1             POP DE                
  6B57  cd9a11         CALL 119A             ; _MOVFROP1
  6B5A  3e30           LD A,30               
  6B5C  cdb817         CALL 17B8             
  6B5F  ef             RST 28                
  6B60  cd6032         CALL 3260             
  6B63  c9             RET                   

L04_6B64:      ; fonction 11h de la page 04h ; efface le tampon graphique _plotSScreen (1024 octets) ; vient de 04:71EF
  6B64  11fbc9         LD DE,C9FB            
  6B67  01ff03         LD BC,03FF            
  6B6A  21fac9         LD HL,C9FA            ; adresse de _plotSScreen
  6B6D  3600           LD (HL),00            
  6B6F  edb0           LDIR                  
  6B71  c9             RET                   

_GRBUFCPY:      ; recopie le tampon graphique dans la mémoire de l'écran : 768, 896 ou 1024 octets selon D13Eh ; 25 références
  6B72  fdcb02d6       SET 2,(IY+2)          ; plotdisp (plotflags/grfmodeflags)
  6B76  1100fc         LD DE,FC00            
  6B79  018003         LD BC,0380            
  6B7C  21fac9         LD HL,C9FA            ; adresse de _plotSScreen
  6B7F  3a3ed1         LD A,(D13E)           
  6B82  fe07           CP 07                 
  6B84  2808           JR Z,6B8E             
  6B86  010004         LD BC,0400            
  6B89  3003           JR NC,6B8E            
  6B8B  010003         LD BC,0300            
L04_6B8E:      ; vient de 04:6B84, 04:6B89
  6B8E  edb0           LDIR                  
  6B90  c9             RET                   

L04_6B91:      ; vient de 04:6C9F
  6B91  fdcb02ce       SET 1,(IY+2)          ; plotloc (plotflags/grfmodeflags)
  6B95  3a56c5         LD A,(C556)           
  6B98  3258c5         LD (C558),A           
  6B9B  cdfe6d         CALL 6DFE             
  6B9E  184f           JR 6BEF               

L04_6BA0:      ; vient de 04:6C96
  6BA0  fdcb02ce       SET 1,(IY+2)          ; plotloc (plotflags/grfmodeflags)
  6BA4  3a57c5         LD A,(C557)           
  6BA7  3259c5         LD (C559),A           
  6BAA  cd096e         CALL 6E09             
  6BAD  1840           JR 6BEF               

L04_6BAF:      ; vient de 04:6C8D
  6BAF  ed5b58c5       LD DE,(C558)          
L04_6BB3:      ; vient de 04:53A1, 04:6C84
  6BB3  fdcb02ce       SET 1,(IY+2)          ; plotloc (plotflags/grfmodeflags)
  6BB7  2601           LD H,01               
  6BB9  ed4b56c5       LD BC,(C556)          
  6BBD  182d           JR 6BEC               

L04_6BBF:      ; vient de 04:6CB0
  6BBF  fdcb02ce       SET 1,(IY+2)          ; plotloc (plotflags/grfmodeflags)
  6BC3  2601           LD H,01               
  6BC5  ed5b56c5       LD DE,(C556)          
  6BC9  ed4b58c5       LD BC,(C558)          
  6BCD  7a             LD A,D                
  6BCE  6b             LD L,E                
  6BCF  59             LD E,C                
  6BD0  b8             CP B                  
  6BD1  2817           JR Z,6BEA             
  6BD3  cd146e         CALL 6E14             ; _ILine
  6BD6  7d             LD A,L                
  6BD7  b9             CP C                  
  6BD8  2815           JR Z,6BEF             
  6BDA  4d             LD C,L                
  6BDB  6b             LD L,E                
  6BDC  59             LD E,C                
  6BDD  cd146e         CALL 6E14             ; _ILine
  6BE0  5d             LD E,L                
  6BE1  6a             LD L,D                
  6BE2  50             LD D,B                
  6BE3  cd146e         CALL 6E14             ; _ILine
  6BE6  45             LD B,L                
  6BE7  55             LD D,L                
  6BE8  1802           JR 6BEC               

L04_6BEA:      ; vient de 04:6BD1
  6BEA  42             LD B,D                
  6BEB  4d             LD C,L                
L04_6BEC:      ; vient de 04:6BBD, 04:6BE8
  6BEC  cd146e         CALL 6E14             ; _ILine
L04_6BEF:      ; vient de 04:6B9E, 04:6BAD, 04:6BD8
  6BEF  fdcb028e       RES 1,(IY+2)          ; plotloc (plotflags/grfmodeflags)
  6BF3  c9             RET                   

L04_6BF4:      ; vient de 04:6C67, 04:6C6D
  6BF4  2b             DEC HL                
  6BF5  56             LD D,(HL)             
  6BF6  2b             DEC HL                
  6BF7  5e             LD E,(HL)             
  6BF8  ed5356c5       LD (C556),DE          
  6BFC  3e06           LD A,06               
  6BFE  cdcb6c         CALL 6CCB             
  6C01  c9             RET                   

L04_6C02:      ; vient de 00:3C44
  6C02  fdcb0356       BIT 2,(IY+3)          ; graphcursor (graphflags)
  6C06  c8             RET Z                 
  6C07  3a55c5         LD A,(C555)           
  6C0A  1602           LD D,02               
  6C0C  c3cb6c         JP 6CCB               

L04_6C0F:      ; vient de 00:3C4A
  6C0F  cd4f50         CALL 504F             
  6C12  3a55c5         LD A,(C555)           
  6C15  fe55           CP 55                 
  6C17  200b           JR NZ,6C24            
L04_6C19:      ; 6 références
  6C19  11a4c6         LD DE,C6A4            
  6C1C  21b36d         LD HL,6DB3            
  6C1F  cd1664         CALL 6416             
  6C22  1835           JR 6C59               

L04_6C24:      ; vient de 04:6C17
  6C24  fe61           CP 61                 
  6C26  28f1           JR Z,6C19             
  6C28  fe5b           CP 5B                 
  6C2A  28ed           JR Z,6C19             
  6C2C  fe71           CP 71                 
  6C2E  28e9           JR Z,6C19             
  6C30  fe67           CP 67                 
  6C32  28e5           JR Z,6C19             
  6C34  fe63           CP 63                 
  6C36  280c           JR Z,6C44             
  6C38  fe5d           CP 5D                 
  6C3A  2808           JR Z,6C44             
  6C3C  fe69           CP 69                 
  6C3E  2804           JR Z,6C44             
  6C40  fe57           CP 57                 
  6C42  200b           JR NZ,6C4F            
L04_6C44:      ; vient de 04:6C36, 04:6C3A, 04:6C3E
  6C44  11aec6         LD DE,C6AE            
  6C47  21b86d         LD HL,6DB8            
  6C4A  cd1664         CALL 6416             
  6C4D  18ca           JR 6C19               

L04_6C4F:      ; vient de 04:6C42
  6C4F  fdcb0356       BIT 2,(IY+3)          ; graphcursor (graphflags)
  6C53  2804           JR Z,6C59             
  6C55  fe8b           CP 8B                 
  6C57  28c0           JR Z,6C19             
L04_6C59:      ; vient de 04:6C22, 04:6C53
  6C59  cd3265         CALL 6532             
  6C5C  201a           JR NZ,6C78            
  6C5E  2a56c5         LD HL,(C556)          
  6C61  e5             PUSH HL               
  6C62  21a6c6         LD HL,C6A6            
  6C65  fe7b           CP 7B                 
  6C67  ccf46b         CALL Z,6BF4           
  6C6A  21aec6         LD HL,C6AE            
  6C6D  cdf46b         CALL 6BF4             
  6C70  ed5b56c5       LD DE,(C556)          
  6C74  e1             POP HL                
  6C75  2256c5         LD (C556),HL          
L04_6C78:      ; vient de 04:6C5C
  6C78  fdcb0356       BIT 2,(IY+3)          ; graphcursor (graphflags)
  6C7C  c8             RET Z                 
  6C7D  3a55c5         LD A,(C555)           
  6C80  fe6d           CP 6D                 
  6C82  2005           JR NZ,6C89            
  6C84  cdb36b         CALL 6BB3             
  6C87  183d           JR 6CC6               

L04_6C89:      ; vient de 04:6C82
  6C89  fe1d           CP 1D                 
  6C8B  2005           JR NZ,6C92            
  6C8D  cdaf6b         CALL 6BAF             
  6C90  1821           JR 6CB3               

L04_6C92:      ; vient de 04:6C8B
  6C92  fe29           CP 29                 
  6C94  2005           JR NZ,6C9B            
  6C96  cda06b         CALL 6BA0             
  6C99  182b           JR 6CC6               

L04_6C9B:      ; vient de 04:6C94
  6C9B  fe31           CP 31                 
  6C9D  2005           JR NZ,6CA4            
  6C9F  cd916b         CALL 6B91             
  6CA2  1822           JR 6CC6               

L04_6CA4:      ; vient de 04:6C9D
  6CA4  fe27           CP 27                 
  6CA6  2004           JR NZ,6CAC            
  6CA8  e6fe           AND FE                
  6CAA  1809           JR 6CB5               

L04_6CAC:      ; vient de 04:6CA6
  6CAC  fe09           CP 09                 
  6CAE  2016           JR NZ,6CC6            
  6CB0  cdbf6b         CALL 6BBF             
L04_6CB3:      ; vient de 04:6C90
  6CB3  3e02           LD A,02               
L04_6CB5:      ; vient de 04:6CAA
  6CB5  2a56c5         LD HL,(C556)          
  6CB8  e5             PUSH HL               
  6CB9  2a58c5         LD HL,(C558)          
  6CBC  2256c5         LD (C556),HL          
  6CBF  cdcb6c         CALL 6CCB             
  6CC2  e1             POP HL                
  6CC3  2256c5         LD (C556),HL          
L04_6CC6:      ; vient de 04:6C87, 04:6C99, 04:6CA2, 04:6CAE
  6CC6  3a55c5         LD A,(C555)           
  6CC9  e6fe           AND FE                
L04_6CCB:      ; dessine le curseur du graphe : motif de 04:6D8Bh choisi d'après l'opération (A) ; croix en X pour le curseur libre, carré aux coins prolongés pour TRACE et MATH ; vient de 04:53B1, 04:6BFE, 04:6C0C, 04:6CBF
  6CCB  cb3f           SRL A                 
  6CCD  386f           JR C,6D3E             
  6CCF  1601           LD D,01               
  6CD1  3d             DEC A                 
  6CD2  3861           JR C,6D35             
  6CD4  fe04           CP 04                 
  6CD6  380f           JR C,6CE7             
  6CD8  fe25           CP 25                 
  6CDA  2802           JR Z,6CDE             
  6CDC  fe26           CP 26                 
L04_6CDE:      ; vient de 04:6CDA
  6CDE  3e01           LD A,01               
  6CE0  2805           JR Z,6CE7             
  6CE2  3e04           LD A,04               
  6CE4  3801           JR C,6CE7             
  6CE6  3c             INC A                 
L04_6CE7:      ; vient de 04:6CD6, 04:6CE0, 04:6CE4, 04:6D42, 04:6D45
  6CE7  67             LD H,A                
  6CE8  87             ADD A,A               
  6CE9  87             ADD A,A               
  6CEA  84             ADD A,H               
  6CEB  218b6d         LD HL,6D8B            
  6CEE  4f             LD C,A                
  6CEF  0600           LD B,00               
  6CF1  09             ADD HL,BC             
  6CF2  ed4b56c5       LD BC,(C556)          
L04_6CF6:      ; vient de 04:6420
  6CF6  fdcb02ce       SET 1,(IY+2)          ; plotloc (plotflags/grfmodeflags)
  6CFA  fdcb1ba6       RES 4,(IY+27)         
L04_6CFE:      ; fonction 12h de la page 04h ; dessine point par point un motif de 5 lignes (HL) centré en (B, C), mode D ; vient de 04:6D64, 04:6D72
  6CFE  04             INC B                 
  6CFF  04             INC B                 
  6D00  0c             INC C                 
  6D01  0c             INC C                 
  6D02  1e05           LD E,05               
L04_6D04:      ; vient de 04:6D33
  6D04  fdcb1bae       RES 5,(IY+27)         
  6D08  e5             PUSH HL               
  6D09  21826d         LD HL,6D82            
  6D0C  3a3ed1         LD A,(D13E)           
  6D0F  85             ADD A,L               
  6D10  6f             LD L,A                
  6D11  3001           JR NC,6D14            
  6D13  24             INC H                 
L04_6D14:      ; vient de 04:6D11
  6D14  7e             LD A,(HL)             
  6D15  b9             CP C                  
  6D16  e1             POP HL                
  6D17  380a           JR C,6D23             
  6D19  fdcb1b66       BIT 4,(IY+27)         
  6D1D  2816           JR Z,6D35             
  6D1F  fdcb1bee       SET 5,(IY+27)         
L04_6D23:      ; vient de 04:6D17
  6D23  c5             PUSH BC               
  6D24  7e             LD A,(HL)             
L04_6D25:      ; vient de 04:6D2D
  6D25  cb3f           SRL A                 
  6D27  dc2c6f         CALL C,6F2C           ; _IPoint
  6D2A  2803           JR Z,6D2F             
  6D2C  05             DEC B                 
  6D2D  18f6           JR 6D25               

L04_6D2F:      ; vient de 04:6D2A
  6D2F  c1             POP BC                
  6D30  0d             DEC C                 
  6D31  23             INC HL                
  6D32  1d             DEC E                 
  6D33  20cf           JR NZ,6D04            
L04_6D35:      ; vient de 04:6CD2, 04:6D1D
  6D35  fdcb1bae       RES 5,(IY+27)         
  6D39  fdcb028e       RES 1,(IY+2)          ; plotloc (plotflags/grfmodeflags)
  6D3D  c9             RET                   

L04_6D3E:      ; vient de 04:6CCD
  6D3E  fe28           CP 28                 
  6D40  3e06           LD A,06               
  6D42  38a3           JR C,6CE7             
  6D44  3c             INC A                 
  6D45  18a0           JR 6CE7               

L04_6D47:      ; marque d'un tracé statistique : 0 petit carré creux, 1 petite croix ; 2 sans dessin, retenue nulle ; vient de 00:2F96
  6D47  fdcb1bae       RES 5,(IY+27)         
  6D4B  fdcb1be6       SET 4,(IY+27)         
  6D4F  fe01           CP 01                 
  6D51  219f6d         LD HL,6D9F            
  6D54  2804           JR Z,6D5A             
  6D56  d0             RET NC                
  6D57  219a6d         LD HL,6D9A            
L04_6D5A:      ; vient de 04:6D54
  6D5A  ed4b56c5       LD BC,(C556)          
  6D5E  fdcb028e       RES 1,(IY+2)          ; plotloc (plotflags/grfmodeflags)
  6D62  1601           LD D,01               
  6D64  cdfe6c         CALL 6CFE             
  6D67  37             SCF                   
  6D68  c9             RET                   

L04_6D69:      ; efface le cercle à l'écran en y recopiant le tampon (mode 4) ; vient de 04:7C9F
  6D69  1604           LD D,04               
L04_6D6B:      ; vient de 04:6D80
  6D6B  21bd6d         LD HL,6DBD            
  6D6E  fdcb02ce       SET 1,(IY+2)          ; plotloc (plotflags/grfmodeflags)
  6D72  cdfe6c         CALL 6CFE             
  6D75  fdcb028e       RES 1,(IY+2)          ; plotloc (plotflags/grfmodeflags)
L04_6D79:      ; utilisée seulement par `_PDspGrph`
  6D79  c9             RET                   

L04_6D7A:      ; dessine le cercle de la trajectoire à l'écran (mode 1) ; met le bit 4 de (IY+20) ; vient de 04:7CD5
  6D7A  fdcb14e6       SET 4,(IY+20)         
  6D7E  1601           LD D,01               
  6D80  18e9           JR 6D6B               

  6D82  db "?7/'"

  6D86  db 1Fh,17h,0Fh,07h,00h

; table de pointeurs vers du code
  6D8B  dw 0E00h        ; L00_0E00
  6D8D  dw 0E0Eh        ; L00_0E0E

  6D8F  db 00h,11h,0Ah,00h,0Ah,11h,04h,04h,1Bh,04h,04h,00h,0Eh,0Ah,0Eh,00h
  6D9F  db 00h,04h,0Eh,04h,00h,11h,0Eh,0Ah,0Eh,11h,00h,00h,04h,00h,00h,11h
  6DAF  db 00h,04h,00h,11h

; table de pointeurs vers du code
  6DB3  dw 1810h        ; L00_1810
  6DB5  dw 181Ch        ; L00_181C

  6DB7  db 10h,01h,03h,07h,03h,01h

; table de pointeurs vers du code
  6DBD  dw 110Eh        ; _OP1TOOP6
  6DBF  dw 1111h        ; L00_1111

  6DC1  db 0Eh

L04_6DC2:      ; vient de 04:6112, 04:6B3F
  6DC2  af             XOR A                 
  6DC3  cd1c37         CALL 371C             
  6DC6  c9             RET                   

L04_6DC7:      ; appel d'une fonction numérotée de la page 04h (entrée système 5718h) ; vient de 00:2F9C
  6DC7  e5             PUSH HL               
  6DC8  21ce6d         LD HL,6DCE            
  6DCB  c3e51b         JP 1BE5               

; table de pointeurs vers du code
  6DCE  dw 404Ah        ; fonction 00h : L04_404A
  6DD0  dw 40A4h        ; fonction 01h : L04_40A4
  6DD2  dw 40A7h        ; fonction 02h : L04_40A7
  6DD4  dw 40AAh        ; fonction 03h : L04_40AA
  6DD6  dw 40C6h        ; fonction 04h : L04_40C6
  6DD8  dw 40FCh        ; fonction 05h : L04_40FC
  6DDA  dw 413Bh        ; fonction 06h : L04_413B
  6DDC  dw 43BBh        ; fonction 07h : L04_43BB
  6DDE  dw 43BEh        ; fonction 08h : L04_43BE
  6DE0  dw 43CFh        ; fonction 09h : L04_43CF
  6DE2  dw 43D2h        ; fonction 0Ah : L04_43D2
  6DE4  dw 46C5h        ; fonction 0Bh : L04_46C5
  6DE6  dw 4814h        ; fonction 0Ch : L04_4814
  6DE8  dw 4B2Bh        ; fonction 0Dh : L04_4B2B
  6DEA  dw 4D8Fh        ; fonction 0Eh : L04_4D8F
  6DEC  dw 5B8Ah        ; fonction 0Fh : L04_5B8A
  6DEE  dw 4F60h        ; fonction 10h : L04_4F60
  6DF0  dw 6B64h        ; fonction 11h : L04_6B64
  6DF2  dw 6CFEh        ; fonction 12h : L04_6CFE
  6DF4  dw 6E92h        ; fonction 13h : L04_6E92
  6DF6  dw 7005h        ; fonction 14h : L04_7005
  6DF8  dw 702Fh        ; fonction 15h : L04_702F
  6DFA  dw 7C78h        ; fonction 16h : L04_7C78
  6DFC  dw 7D31h        ; fonction 17h : L04_7D31

L04_6DFE:      ; droite horizontale à la ligne du point C558h ; vient de 04:56C8, 04:6B9B
  6DFE  ed4b58c5       LD BC,(C558)          
  6E02  59             LD E,C                
  6E03  0600           LD B,00               
  6E05  167e           LD D,7E               
  6E07  1809           JR 6E12               

L04_6E09:      ; droite verticale à la colonne du point C558h ; vient de 00:2E8E, 04:56BF, 04:6BAA
  6E09  ed4b58c5       LD BC,(C558)          
  6E0D  1e3f           LD E,3F               
  6E0F  50             LD D,B                
  6E10  0e01           LD C,01               
L04_6E12:      ; trait du point (B, C) au point (D, E) ; vient de 00:2E88, 04:564E, 04:6E07
  6E12  2601           LD H,01               
_ILine:      ; vient de 00:2F48, 04:6BD3, 04:6BDD, 04:6BE3, 04:6BEC
  6E14  f5             PUSH AF               
  6E15  c5             PUSH BC               
  6E16  ed43cbce       LD (CECB),BC          
  6E1A  dde1           POP IX                
  6E1C  c5             PUSH BC               
  6E1D  d5             PUSH DE               
  6E1E  e5             PUSH HL               
  6E1F  7b             LD A,E                
  6E20  91             SUB C                 
  6E21  3004           JR NC,6E27            
  6E23  ed44           NEG                   
  6E25  cbe4           SET 4,H               
L04_6E27:      ; vient de 04:6E21
  6E27  6f             LD L,A                
  6E28  7a             LD A,D                
  6E29  90             SUB B                 
  6E2A  3004           JR NC,6E30            
  6E2C  ed44           NEG                   
  6E2E  cbec           SET 5,H               
L04_6E30:      ; vient de 04:6E2A
  6E30  5f             LD E,A                
  6E31  44             LD B,H                
  6E32  7d             LD A,L                
  6E33  bb             CP E                  
  6E34  3804           JR C,6E3A             
  6E36  cbf0           SET 6,B               
  6E38  6b             LD L,E                
  6E39  5f             LD E,A                
L04_6E3A:      ; vient de 04:6E34
  6E3A  af             XOR A                 
  6E3B  57             LD D,A                
  6E3C  67             LD H,A                
  6E3D  e5             PUSH HL               
  6E3E  ed52           SBC HL,DE             
  6E40  29             ADD HL,HL             
  6E41  e3             EX (SP),HL            
  6E42  29             ADD HL,HL             
  6E43  e5             PUSH HL               
  6E44  ed52           SBC HL,DE             
  6E46  dde5           PUSH IX               
  6E48  1c             INC E                 
  6E49  78             LD A,B                
  6E4A  e60f           AND 0F                
  6E4C  57             LD D,A                
  6E4D  78             LD A,B                
  6E4E  c1             POP BC                
  6E4F  dd210000       LD IX,0000            
  6E53  dd39           ADD IX,SP             
L04_6E55:      ; vient de 04:6E81
  6E55  cd2c6f         CALL 6F2C             ; _IPoint
  6E58  c5             PUSH BC               
  6E59  cb7c           BIT 7,H               
  6E5B  2811           JR Z,6E6E             
  6E5D  dd4e00         LD C,(IX+0)           
  6E60  dd4601         LD B,(IX+1)           
  6E63  09             ADD HL,BC             
  6E64  c1             POP BC                
  6E65  cb77           BIT 6,A               
  6E67  2010           JR NZ,6E79            
  6E69  cd4370         CALL 7043             
  6E6C  1812           JR 6E80               

L04_6E6E:      ; vient de 04:6E5B
  6E6E  dd4e02         LD C,(IX+2)           
  6E71  dd4603         LD B,(IX+3)           
  6E74  09             ADD HL,BC             
  6E75  c1             POP BC                
  6E76  cd4370         CALL 7043             
L04_6E79:      ; vient de 04:6E67
  6E79  0c             INC C                 
  6E7A  cb67           BIT 4,A               
  6E7C  2802           JR Z,6E80             
  6E7E  0d             DEC C                 
  6E7F  0d             DEC C                 
L04_6E80:      ; vient de 04:6E6C, 04:6E7C
  6E80  1d             DEC E                 
  6E81  20d2           JR NZ,6E55            
  6E83  e1             POP HL                
  6E84  e1             POP HL                
L04_6E85:      ; vient de 04:6698, 04:6FAB, 04:7002
  6E85  e1             POP HL                
  6E86  d1             POP DE                
  6E87  c1             POP BC                
  6E88  f1             POP AF                
  6E89  c9             RET                   

L04_6E8A:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:6EA5, 04:6EE0, 04:6EF8, 04:6EFD
  6E8A  2600           LD H,00               
  6E8C  3ac4ce         LD A,(CEC4)           
  6E8F  c31501         JP 0115               

L04_6E92:      ; fonction 13h de la page 04h ; hachure : colonne de points espacés de CEC4h, vers le haut (style 2) ou le bas (style 3), motif selon CEC0h ; vient de 04:6F47
  6E92  21c0ce         LD HL,CEC0            
  6E95  7e             LD A,(HL)             
  6E96  b7             OR A                  
  6E97  2037           JR NZ,6ED0            
  6E99  fdcb1476       BIT 6,(IY+20)         
  6E9D  2005           JR NZ,6EA4            
  6E9F  3e02           LD A,02               
  6EA1  32c4ce         LD (CEC4),A           
L04_6EA4:      ; vient de 04:6E9D
  6EA4  68             LD L,B                
  6EA5  cd8a6e         CALL 6E8A             
  6EA8  5f             LD E,A                
  6EA9  3ac4ce         LD A,(CEC4)           
  6EAC  3d             DEC A                 
  6EAD  bb             CP E                  
  6EAE  c0             RET NZ                
  6EAF  3e01           LD A,01               
  6EB1  32c4ce         LD (CEC4),A           
  6EB4  af             XOR A                 
L04_6EB5:      ; vient de 04:6ECE, 04:6EE9, 04:6F1E, 04:6F21, 04:6F28
  6EB5  21c6ce         LD HL,CEC6            
  6EB8  cb46           BIT 0,(HL)            
  6EBA  2802           JR Z,6EBE             
  6EBC  ed44           NEG                   
L04_6EBE:      ; vient de 04:6EBA
  6EBE  81             ADD A,C               
  6EBF  c8             RET Z                 
  6EC0  4f             LD C,A                
  6EC1  21c5ce         LD HL,CEC5            
  6EC4  be             CP (HL)               
  6EC5  d0             RET NC                
  6EC6  1601           LD D,01               
  6EC8  cda46f         CALL 6FA4             
  6ECB  3ac4ce         LD A,(CEC4)           
  6ECE  18e5           JR 6EB5               

L04_6ED0:      ; vient de 04:6E97
  6ED0  fe02           CP 02                 
  6ED2  3017           JR NC,6EEB            
  6ED4  fdcb1476       BIT 6,(IY+20)         
  6ED8  2005           JR NZ,6EDF            
  6EDA  3e02           LD A,02               
  6EDC  32c4ce         LD (CEC4),A           
L04_6EDF:      ; vient de 04:6ED8
  6EDF  69             LD L,C                
  6EE0  cd8a6e         CALL 6E8A             
  6EE3  5f             LD E,A                
  6EE4  3ac4ce         LD A,(CEC4)           
  6EE7  3d             DEC A                 
  6EE8  93             SUB E                 
  6EE9  18ca           JR 6EB5               

L04_6EEB:      ; vient de 04:6ED2
  6EEB  f5             PUSH AF               
  6EEC  fdcb1476       BIT 6,(IY+20)         
  6EF0  2005           JR NZ,6EF7            
  6EF2  3e03           LD A,03               
  6EF4  32c4ce         LD (CEC4),A           
L04_6EF7:      ; vient de 04:6EF0
  6EF7  69             LD L,C                
  6EF8  cd8a6e         CALL 6E8A             
  6EFB  f5             PUSH AF               
  6EFC  68             LD L,B                
  6EFD  cd8a6e         CALL 6E8A             
  6F00  d1             POP DE                
  6F01  5f             LD E,A                
  6F02  f1             POP AF                
  6F03  2806           JR Z,6F0B             
  6F05  7b             LD A,E                
  6F06  92             SUB D                 
  6F07  3010           JR NC,6F19            
  6F09  1809           JR 6F14               

L04_6F0B:      ; vient de 04:6F03
  6F0B  7b             LD A,E                
  6F0C  3ac4ce         LD A,(CEC4)           
  6F0F  3d             DEC A                 
  6F10  93             SUB E                 
  6F11  92             SUB D                 
  6F12  3005           JR NC,6F19            
L04_6F14:      ; vient de 04:6F09
  6F14  5f             LD E,A                
  6F15  3ac4ce         LD A,(CEC4)           
  6F18  83             ADD A,E               
L04_6F19:      ; vient de 04:6F07, 04:6F12
  6F19  21c6ce         LD HL,CEC6            
  6F1C  cb46           BIT 0,(HL)            
  6F1E  2895           JR Z,6EB5             
  6F20  b7             OR A                  
  6F21  2892           JR Z,6EB5             
  6F23  5f             LD E,A                
  6F24  3ac4ce         LD A,(CEC4)           
  6F27  93             SUB E                 
  6F28  188b           JR 6EB5               

L04_6F2A:      ; vient de 00:2E5E, 04:5019
  6F2A  1601           LD D,01               
_IPoint:      ; point au curseur : allumé (D = 1), éteint (D = 0) ou inversé (D = 2) ; 6 références
  6F2C  f5             PUSH AF               
  6F2D  c5             PUSH BC               
  6F2E  fdcb145e       BIT 3,(IY+20)         
  6F32  2872           JR Z,6FA6             
  6F34  3ac6ce         LD A,(CEC6)           
  6F37  fe01           CP 01                 
  6F39  2814           JR Z,6F4F             
  6F3B  3869           JR C,6FA6             
  6F3D  fe04           CP 04                 
  6F3F  3065           JR NC,6FA6            
  6F41  fdcb14ee       SET 5,(IY+20)         
  6F45  e5             PUSH HL               
  6F46  d5             PUSH DE               
  6F47  cd926e         CALL 6E92             
  6F4A  d1             POP DE                
  6F4B  e1             POP HL                
  6F4C  c1             POP BC                
  6F4D  1856           JR 6FA5               

L04_6F4F:      ; trait épais : ajoute au point un voisin choisi d'après le point précédent (CECBh) ; vient de 04:6F39
  6F4F  cda46f         CALL 6FA4             
  6F52  e5             PUSH HL               
  6F53  c5             PUSH BC               
  6F54  79             LD A,C                
  6F55  ed4bcbce       LD BC,(CECB)          
  6F59  b9             CP C                  
  6F5A  2829           JR Z,6F85             
  6F5C  3810           JR C,6F6E             
  6F5E  04             INC B                 
  6F5F  cda46f         CALL 6FA4             
  6F62  05             DEC B                 
  6F63  0c             INC C                 
  6F64  0d             DEC C                 
  6F65  f1             POP AF                
  6F66  b8             CP B                  
  6F67  282e           JR Z,6F97             
  6F69  382d           JR C,6F98             
  6F6B  0d             DEC C                 
  6F6C  182b           JR 6F99               

L04_6F6E:      ; vient de 04:6F5C
  6F6E  04             INC B                 
  6F6F  cda46f         CALL 6FA4             
  6F72  05             DEC B                 
  6F73  0d             DEC C                 
  6F74  cda46f         CALL 6FA4             
  6F77  f1             POP AF                
  6F78  b8             CP B                  
  6F79  2021           JR NZ,6F9C            
L04_6F7B:      ; vient de 04:6F83
  6F7B  04             INC B                 
  6F7C  181b           JR 6F99               

  6F7E  05             DEC B                 
  6F7F  cda46f         CALL 6FA4             
  6F82  04             INC B                 
  6F83  18f6           JR 6F7B               

L04_6F85:      ; vient de 04:6F5A
  6F85  f1             POP AF                
  6F86  0d             DEC C                 
  6F87  b8             CP B                  
  6F88  2812           JR Z,6F9C             
  6F8A  f5             PUSH AF               
  6F8B  cda46f         CALL 6FA4             
  6F8E  f1             POP AF                
  6F8F  3803           JR C,6F94             
  6F91  04             INC B                 
  6F92  1805           JR 6F99               

L04_6F94:      ; vient de 04:6F8F
  6F94  05             DEC B                 
  6F95  1802           JR 6F99               

L04_6F97:      ; vient de 04:6F67
  6F97  04             INC B                 
L04_6F98:      ; vient de 04:6F69
  6F98  0c             INC C                 
L04_6F99:      ; vient de 04:6F6C, 04:6F7C, 04:6F92, 04:6F95
  6F99  cda46f         CALL 6FA4             
L04_6F9C:      ; vient de 04:6F79, 04:6F88
  6F9C  e1             POP HL                
  6F9D  c1             POP BC                
  6F9E  ed43cbce       LD (CECB),BC          
  6FA2  f1             POP AF                
  6FA3  c9             RET                   

L04_6FA4:      ; écrit le point (B, C) selon le mode D : 0 éteint, 1 allume, 2 inverse, 3 teste, 4 recopie de l'autre zone ; 8 références
  6FA4  f5             PUSH AF               
L04_6FA5:      ; vient de 04:6F4D
  6FA5  c5             PUSH BC               
L04_6FA6:      ; vient de 04:6F32, 04:6F3B, 04:6F3F
  6FA6  d5             PUSH DE               
  6FA7  e5             PUSH HL               
  6FA8  cd2f70         CALL 702F             
  6FAB  da856e         JP C,6E85             
  6FAE  cd0570         CALL 7005             
  6FB1  42             LD B,D                
  6FB2  4f             LD C,A                
  6FB3  eb             EX DE,HL              
  6FB4  21fac9         LD HL,C9FA            ; adresse de _plotSScreen
  6FB7  19             ADD HL,DE             
  6FB8  e5             PUSH HL               
  6FB9  fdcb1b6e       BIT 5,(IY+27)         
  6FBD  200b           JR NZ,6FCA            
  6FBF  2100fc         LD HL,FC00            
  6FC2  19             ADD HL,DE             
  6FC3  fdcb024e       BIT 1,(IY+2)          ; plotloc (plotflags/grfmodeflags)
  6FC7  2001           JR NZ,6FCA            
  6FC9  e3             EX (SP),HL            
L04_6FCA:      ; vient de 04:6FBD, 04:6FC7
  6FCA  7e             LD A,(HL)             
  6FCB  04             INC B                 
  6FCC  1003           DJNZ 6FD1             
L04_6FCE:      ; vient de 04:6FFD
  6FCE  b1             OR C                  
  6FCF  1807           JR 6FD8               

L04_6FD1:      ; vient de 04:6FCC
  6FD1  1003           DJNZ 6FD6             
L04_6FD3:      ; vient de 04:6FFF
  6FD3  b1             OR C                  
  6FD4  1803           JR 6FD9               

L04_6FD6:      ; vient de 04:6FD1
  6FD6  1011           DJNZ 6FE9             
L04_6FD8:      ; vient de 04:6FCF
  6FD8  a9             XOR C                 
L04_6FD9:      ; vient de 04:6FD4
  6FD9  77             LD (HL),A             
  6FDA  e1             POP HL                
  6FDB  fdcb1b6e       BIT 5,(IY+27)         
  6FDF  2021           JR NZ,7002            
  6FE1  fdcb024e       BIT 1,(IY+2)          ; plotloc (plotflags/grfmodeflags)
  6FE5  201b           JR NZ,7002            
  6FE7  1818           JR 7001               

L04_6FE9:      ; vient de 04:6FD6
  6FE9  05             DEC B                 
  6FEA  2008           JR NZ,6FF4            
  6FEC  7e             LD A,(HL)             
  6FED  a1             AND C                 
  6FEE  e1             POP HL                
  6FEF  e1             POP HL                
  6FF0  e1             POP HL                
  6FF1  e1             POP HL                
  6FF2  e1             POP HL                
  6FF3  c9             RET                   

L04_6FF4:      ; vient de 04:6FEA
  6FF4  05             DEC B                 
  6FF5  200b           JR NZ,7002            
  6FF7  e3             EX (SP),HL            
  6FF8  47             LD B,A                
  6FF9  7e             LD A,(HL)             
  6FFA  e3             EX (SP),HL            
  6FFB  a1             AND C                 
  6FFC  78             LD A,B                
  6FFD  28cf           JR Z,6FCE             
  6FFF  18d2           JR 6FD3               

L04_7001:      ; vient de 04:6FE7
  7001  77             LD (HL),A             
L04_7002:      ; vient de 04:6FDF, 04:6FE5, 04:6FF5
  7002  c3856e         JP 6E85               

L04_7005:      ; fonction 14h de la page 04h ; position du point (B, C) dans l'écran : HL = 16 × (63 - C) + B / 8, A = masque du bit (table 7027h) ; vient de 04:6157, 04:6181, 04:6FAE
  7005  d5             PUSH DE               
  7006  c5             PUSH BC               
  7007  212770         LD HL,7027            
  700A  1600           LD D,00               
  700C  78             LD A,B                
  700D  e607           AND 07                
  700F  5f             LD E,A                
  7010  19             ADD HL,DE             
  7011  5e             LD E,(HL)             
  7012  62             LD H,D                
  7013  cb38           SRL B                 
  7015  cb38           SRL B                 
  7017  cb38           SRL B                 
  7019  3e3f           LD A,3F               
  701B  91             SUB C                 
  701C  87             ADD A,A               
  701D  87             ADD A,A               
  701E  6f             LD L,A                
  701F  29             ADD HL,HL             
  7020  29             ADD HL,HL             
  7021  7b             LD A,E                
  7022  58             LD E,B                
  7023  19             ADD HL,DE             
  7024  c1             POP BC                
  7025  d1             POP DE                
  7026  c9             RET                   

  7027  db 80h,40h,20h,10h,08h,04h,02h,01h

L04_702F:      ; fonction 15h de la page 04h ; rend la retenue si le point (B, C) est hors de l'écran : B doit être inférieur à 127, C compris entre 1 et 63 ; vient de 04:4FFF, 04:6FA8
  702F  f5             PUSH AF               
  7030  78             LD A,B                
  7031  fe7f           CP 7F                 
  7033  300b           JR NC,7040            
  7035  79             LD A,C                
  7036  fe40           CP 40                 
  7038  3006           JR NC,7040            
  703A  b7             OR A                  
  703B  2803           JR Z,7040             
  703D  f1             POP AF                
  703E  b7             OR A                  
  703F  c9             RET                   

L04_7040:      ; vient de 04:7033, 04:7038, 04:703B
  7040  f1             POP AF                
  7041  37             SCF                   
  7042  c9             RET                   

L04_7043:      ; utilisée seulement par `_ILine` ; vient de 04:6E69, 04:6E76
  7043  04             INC B                 
  7044  cb6f           BIT 5,A               
  7046  c8             RET Z                 
  7047  05             DEC B                 
  7048  05             DEC B                 
  7049  c9             RET                   

L04_704A:      ; fabrique le nom de la variable intégrée de numéro A (3Dh, A) ; avec A = 35h ; vient de 00:3BB4, 04:64CA
  704A  3e35           LD A,35               
  704C  1806           JR 7054               

L04_704E:      ; fabrique le nom de la variable intégrée de numéro A (3Dh, A) ; avec A = 34h ; vient de 00:3BAE, 04:64CF
  704E  3e34           LD A,34               
  7050  1802           JR 7054               

L04_7052:      ; vient de 00:3BC0, 04:64D3
  7052  3e33           LD A,33               
L04_7054:      ; fabrique le nom de la variable intégrée de numéro A (3Dh, A) ; vient de 00:33CE, 04:704C, 04:7050
  7054  fe35           CP 35                 
  7056  2004           JR NZ,705C            
  7058  3e66           LD A,66               
  705A  1802           JR 705E               

L04_705C:      ; vient de 04:7056
  705C  c645           ADD A,45              
L04_705E:      ; vient de 04:705A
  705E  2e05           LD L,05               
  7060  67             LD H,A                
  7061  228ac0         LD (C08A),HL          ; _OP1EXPM
  7064  215374         LD HL,7453            
  7067  228cc0         LD (C08C),HL          ; _OP1M
  706A  2e61           LD L,61               
  706C  228ec0         LD (C08E),HL          ; _OP1+5
  706F  3e04           LD A,04               
  7071  3289c0         LD (C089),A           ; _OP1
  7074  c9             RET                   

L04_7075:      ; vient de 00:2E28, 04:70C8
  7075  210365         LD HL,6503            
  7078  228ac0         LD (C08A),HL          ; _OP1EXPM
  707B  21716e         LD HL,6E71            
  707E  228cc0         LD (C08C),HL          ; _OP1M
  7081  c9             RET                   

L04_7082:      ; vient de 04:70D2
  7082  210378         LD HL,7803            
  7085  228ac0         LD (C08A),HL          ; _OP1EXPM
  7088  2e74           LD L,74               
  708A  228cc0         LD (C08C),HL          ; _OP1M
  708D  218dc0         LD HL,C08D            ; adresse de _OP1+4
L04_7090:      ; vient de 04:70B4
  7090  cd3718         CALL 1837             
  7093  f5             PUSH AF               
  7094  cd4812         CALL 1248             
  7097  280b           JR Z,70A4             
  7099  c630           ADD A,30              
  709B  77             LD (HL),A             
  709C  23             INC HL                
  709D  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  70A0  3c             INC A                 
  70A1  328ac0         LD (C08A),A           ; _OP1EXPM
L04_70A4:      ; vient de 04:7097
  70A4  f1             POP AF                
  70A5  e60f           AND 0F                
  70A7  c630           ADD A,30              
  70A9  77             LD (HL),A             
  70AA  c9             RET                   

L04_70AB:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:66D0, 04:70CD
  70AB  210279         LD HL,7902            
L04_70AE:      ; vient de 04:70B9
  70AE  228ac0         LD (C08A),HL          ; _OP1EXPM
  70B1  218cc0         LD HL,C08C            ; adresse de _OP1M
  70B4  18da           JR 7090               

L04_70B6:      ; vient de 04:70D8
  70B6  210272         LD HL,7202            
  70B9  18f3           JR 70AE               

L04_70BB:      ; 11 références
  70BB  3a59c5         LD A,(C559)           
L04_70BE:      ; vient de 00:311C
  70BE  f5             PUSH AF               
  70BF  3e0a           LD A,0A               
  70C1  3289c0         LD (C089),A           ; _OP1
  70C4  f1             POP AF                
  70C5  cd1300         CALL 0013             
  70C8  20ab           JR NZ,7075            
  70CA  cdf300         CALL 00F3             
  70CD  20dc           JR NZ,70AB            
  70CF  cdfd00         CALL 00FD             
  70D2  20ae           JR NZ,7082            
  70D4  fdcb027e       BIT 7,(IY+2)          ; grfrecurm (plotflags/grfmodeflags)
  70D8  28dc           JR Z,70B6             
L04_70DA:      ; vient de 00:3122, 04:749C
  70DA  2e27           LD L,27               
  70DC  1802           JR 70E0               

L04_70DE:      ; vient de 00:3158, 04:7492
  70DE  2e49           LD L,49               
L04_70E0:      ; vient de 04:70DC
  70E0  c630           ADD A,30              
  70E2  67             LD H,A                
  70E3  228cc0         LD (C08C),HL          ; _OP1M
  70E6  210351         LD HL,5103            
  70E9  228ac0         LD (C08A),HL          ; _OP1EXPM
  70EC  c9             RET                   

L04_70ED:      ; vient de 00:3152, 04:7488
  70ED  210251         LD HL,5102            
  70F0  228ac0         LD (C08A),HL          ; _OP1EXPM
  70F3  c630           ADD A,30              
  70F5  328cc0         LD (C08C),A           ; _OP1M
  70F8  c9             RET                   

L04_70F9:      ; copie 10 octets de 70FFh vers OP1 ; vient de 00:3D9A, 04:47C7
  70F9  21ff70         LD HL,70FF            
  70FC  c38d11         JP 118D               ; _MOV10TOOP1

; table de pointeurs vers du code
  70FF  dw 050Ah        ; L00_050A
  7101  dw 6552h        ; L04_6552

  7103  db 67h,45h,71h

L04_7106:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:72E9, 04:72EC, 04:72EF
  7106  218bc0         LD HL,C08B            ; adresse de _OP1EXPL
  7109  34             INC (HL)              
  710A  d7             RST 10                
  710B  d40520         CALL NC,2005          ; _delvar
  710E  c9             RET                   

L04_710F:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:58BD
  710F  f5             PUSH AF               
  7110  fdcb1efe       SET 7,(IY+30)         
  7114  1814           JR 712A               

L04_7116:      ; retracé complet du graphe : programme GRF, xRes, Δx et Δy, effacement du tampon, dessin ; vient de 00:3380, 04:4199, 04:4C90, 04:56AF, 04:58C2
  7116  f5             PUSH AF               
  7117  fdcb1ab6       RES 6,(IY+26)         
  711B  fdcb1b96       RES 2,(IY+27)         
  711F  fdcb1c86       RES 0,(IY+28)         
  7123  1801           JR 7126               

L04_7125:      ; vient de 00:33E6
  7125  f5             PUSH AF               
L04_7126:      ; vient de 04:7123
  7126  fdcb1ebe       RES 7,(IY+30)         
L04_712A:      ; vient de 04:7114
  712A  fdcb247e       BIT 7,(IY+36)         
  712E  c4da2d         CALL NZ,2DDA          
  7131  2802           JR Z,7135             
  7133  f1             POP AF                
  7134  c9             RET                   

L04_7135:      ; vient de 04:7131
  7135  fdcb1bae       RES 5,(IY+27)         
  7139  fdcb1886       RES 0,(IY+24)         ; new_grf_flgs
  713D  cd0201         CALL 0102             
  7140  2804           JR Z,7146             
  7142  fdcb15ce       SET 1,(IY+21)         
L04_7146:      ; vient de 04:7140
  7146  fdcb1a9e       RES 3,(IY+26)         
  714A  fdcb1aa6       RES 4,(IY+26)         
  714E  fdcb14b6       RES 6,(IY+20)         
  7152  fdcb14a6       RES 4,(IY+20)         
  7156  fdcb1a76       BIT 6,(IY+26)         
  715A  2820           JR Z,717C             
  715C  fdcb03ee       SET 5,(IY+3)          ; graphflags
  7160  fdcb03de       SET 3,(IY+3)          ; graphflags
  7164  3e01           LD A,01               
  7166  32c6ce         LD (CEC6),A           
  7169  210000         LD HL,0000            
  716C  2258c5         LD (C558),HL          
  716F  22edce         LD (CEED),HL          
  7172  2a93d2         LD HL,(D293)          
  7175  e5             PUSH HL               
  7176  cde22e         CALL 2EE2             
  7179  c33978         JP 7839               

L04_717C:      ; vient de 04:715A
  717C  cd4637         CALL 3746             
  717F  3e40           LD A,40               
  7181  32c5ce         LD (CEC5),A           
  7184  fdcb1596       RES 2,(IY+21)         
  7188  fdcb0246       BIT 0,(IY+2)          ; plotflags/grfmodeflags
  718C  200b           JR NZ,7199            
  718E  21b0ce         LD HL,CEB0            
  7191  3600           LD (HL),00            
  7193  23             INC HL                
  7194  3601           LD (HL),01            
  7196  23             INC HL                
  7197  3600           LD (HL),00            
L04_7199:      ; vient de 04:718C
  7199  cd964c         CALL 4C96             
  719C  cda14c         CALL 4CA1             
  719F  3e3b           LD A,3B               
  71A1  cd2c39         CALL 392C             
  71A4  cdda3c         CALL 3CDA             ; _CONVOP1
  71A7  3214c6         LD (C614),A           
  71AA  fdcb025e       BIT 3,(IY+2)          ; plotflags/grfmodeflags
  71AE  2807           JR Z,71B7             
  71B0  cdf300         CALL 00F3             
  71B3  280b           JR Z,71C0             
  71B5  1806           JR 71BD               

L04_71B7:      ; vient de 04:71AE
  71B7  cddc2e         CALL 2EDC             
  71BA  cd9b67         CALL 679B             
L04_71BD:      ; vient de 04:71B5
  71BD  cdfb67         CALL 67FB             
L04_71C0:      ; vient de 04:71B3
  71C0  2a5dc5         LD HL,(C55D)          
  71C3  1172c5         LD DE,C572            
  71C6  cd2611         CALL 1126             ; _MOV10B
  71C9  cd2112         CALL 1221             ; _OP1SET0
  71CC  117cc5         LD DE,C57C            
  71CF  cd9a11         CALL 119A             ; _MOVFROP1
  71D2  fdcb03ae       RES 5,(IY+3)          ; graphflags
  71D6  fdcb025e       BIT 3,(IY+2)          ; plotflags/grfmodeflags
  71DA  2059           JR NZ,7235            
  71DC  fdcb02d6       SET 2,(IY+2)          ; plotdisp (plotflags/grfmodeflags)
  71E0  cd5417         CALL 1754             
  71E3  2005           JR NZ,71EA            
  71E5  cd726b         CALL 6B72             ; _GRBUFCPY
  71E8  184b           JR 7235               

L04_71EA:      ; vient de 04:71E3
  71EA  3eff           LD A,FF               
  71EC  32c0ce         LD (CEC0),A           
  71EF  cd646b         CALL 6B64             
  71F2  cdca3d         CALL 3DCA             ; _clrLCD
  71F5  cd3c2f         CALL 2F3C             
  71F8  cdee00         CALL 00EE             
  71FB  c20f74         JP NZ,740F            
  71FE  cdac31         CALL 31AC             
  7201  2188c5         LD HL,C588            
  7204  0613           LD B,13               
  7206  cd397e         CALL 7E39             
  7209  2168c6         LD HL,C668            
  720C  0609           LD B,09               
  720E  cd397e         CALL 7E39             
  7211  21c5c6         LD HL,C6C5            
  7214  cd377e         CALL 7E37             
  7217  2122c7         LD HL,C722            
  721A  cd377e         CALL 7E37             
  721D  217fc7         LD HL,C77F            
  7220  060b           LD B,0B               
  7222  cd397e         CALL 7E39             
  7225  2103c9         LD HL,C903            
  7228  0602           LD B,02               
  722A  cd397e         CALL 7E39             
  722D  21f2c7         LD HL,C7F2            
  7230  0603           LD B,03               
  7232  cd397e         CALL 7E39             
L04_7235:      ; début du calcul des équations pour le graphe : bit 1 de (IY+3) levé ; vient de 04:71DA, 04:71E8
  7235  fdcb03ce       SET 1,(IY+3)          ; graphflags
  7239  210000         LD HL,0000            
  723C  2258c5         LD (C558),HL          
  723F  2a93d2         LD HL,(D293)          
  7242  e5             PUSH HL               
  7243  cde22e         CALL 2EE2             
  7246  cd2c12         CALL 122C             ; _ZEROOP1
  7249  cd4f22         CALL 224F             
  724C  cd4f22         CALL 224F             
  724F  cd1300         CALL 0013             
  7252  280f           JR Z,7263             
  7254  cdd623         CALL 23D6             
  7257  cde823         CALL 23E8             
  725A  cdf27d         CALL 7DF2             
  725D  cd9c22         CALL 229C             
  7260  c34273         JP 7342               

L04_7263:      ; vient de 04:7252
  7263  cd5417         CALL 1754             
  7266  ca0873         JP Z,7308             
  7269  fdcb14ae       RES 5,(IY+20)         
  726D  fdcb025e       BIT 3,(IY+2)          ; plotflags/grfmodeflags
  7271  c21073         JP NZ,7310            
  7274  cd0201         CALL 0102             
  7277  2867           JR Z,72E0             
  7279  fdcb1a76       BIT 6,(IY+26)         
  727D  2061           JR NZ,72E0            
  727F  fdcb1a56       BIT 2,(IY+26)         
  7283  205b           JR NZ,72E0            
  7285  213978         LD HL,7839            
  7288  cd410f         CALL 0F41             
  728B  cd217a         CALL 7A21             
  728E  cd2112         CALL 1221             ; _OP1SET0
  7291  cd5432         CALL 3254             
  7294  cdcb7d         CALL 7DCB             
  7297  cd670f         CALL 0F67             
  729A  3a10c8         LD A,(C810)           
  729D  b7             OR A                  
  729E  2840           JR Z,72E0             
  72A0  fdcb1b7e       BIT 7,(IY+27)         
  72A4  280f           JR Z,72B5             
  72A6  cd191a         CALL 1A19             
  72A9  cdac2e         CALL 2EAC             
  72AC  fe1f           CP 1F                 
  72AE  2805           JR Z,72B5             
  72B0  cde02d         CALL 2DE0             
  72B3  1824           JR 72D9               

L04_72B5:      ; vient de 04:72A4, 04:72AE
  72B5  211e78         LD HL,781E            
  72B8  cd410f         CALL 0F41             
  72BB  fdcb1a46       BIT 0,(IY+26)         
  72BF  c4e62d         CALL NZ,2DE6          
  72C2  fdcb1a4e       BIT 1,(IY+26)         
  72C6  c4ec2d         CALL NZ,2DEC          
  72C9  cd191a         CALL 1A19             
  72CC  cdac2e         CALL 2EAC             
  72CF  cdd02e         CALL 2ED0             
  72D2  fdcb1bfe       SET 7,(IY+27)         
  72D6  cd670f         CALL 0F67             
L04_72D9:      ; vient de 04:72B3
  72D9  cd807b         CALL 7B80             
  72DC  fdcb18c6       SET 0,(IY+24)         ; new_grf_flgs
L04_72E0:      ; vient de 04:7277, 04:727D, 04:7283, 04:729E
  72E0  cd2c12         CALL 122C             ; _ZEROOP1
  72E3  210126         LD HL,2601            
  72E6  328ac0         LD (C08A),A           ; _OP1EXPM
  72E9  cd0671         CALL 7106             
  72EC  cd0671         CALL 7106             
  72EF  cd0671         CALL 7106             
  72F2  af             XOR A                 
  72F3  326bc5         LD (C56B),A           
  72F6  cdf22d         CALL 2DF2             
  72F9  cd807b         CALL 7B80             
  72FC  cdf22d         CALL 2DF2             
  72FF  cd807b         CALL 7B80             
  7302  cdf22d         CALL 2DF2             
  7305  cd807b         CALL 7B80             
L04_7308:      ; vient de 04:7266
  7308  fdcb15ce       SET 1,(IY+21)         
  730C  af             XOR A                 
  730D  326bc5         LD (C56B),A           
L04_7310:      ; vient de 04:7271
  7310  cdf300         CALL 00F3             
  7313  ca7075         JP Z,7570             
  7316  cd117e         CALL 7E11             
  7319  df             RST 18                
  731A  3eff           LD A,FF               
  731C  3289c0         LD (C089),A           ; _OP1
  731F  fdcb025e       BIT 3,(IY+2)          ; plotflags/grfmodeflags
  7323  280e           JR Z,7333             
  7325  cd4f22         CALL 224F             
  7328  2a5dc5         LD HL,(C55D)          
  732B  cd5222         CALL 2252             
  732E  cd5222         CALL 2252             
  7331  180a           JR 733D               

L04_7333:      ; vient de 04:7323
  7333  fdcb044e       BIT 1,(IY+4)          ; grfsimul (grfdbflags)
  7337  c2bf74         JP NZ,74BF            
  733A  cd4f22         CALL 224F             
L04_733D:      ; vient de 04:7331, 04:73A9
  733D  cd0e7d         CALL 7D0E             
  7340  287d           JR Z,73BF             
L04_7342:      ; vient de 04:7260
  7342  cdcf7b         CALL 7BCF             
L04_7345:      ; vient de 04:73AB
  7345  cdb07d         CALL 7DB0             
  7348  fdcb03ee       SET 5,(IY+3)          ; graphflags
  734C  fdcb1466       BIT 4,(IY+20)         
  7350  c4726b         CALL NZ,6B72          ; _GRBUFCPY
  7353  fdcb14a6       RES 4,(IY+20)         
  7357  cd847a         CALL 7A84             
L04_735A:      ; vient de 04:73A4
  735A  cdbe31         CALL 31BE             
  735D  cd387c         CALL 7C38             
  7360  fdcb025e       BIT 3,(IY+2)          ; plotflags/grfmodeflags
  7364  2805           JR Z,736B             
  7366  cd4f7b         CALL 7B4F             
  7369  1822           JR 738D               

L04_736B:      ; vient de 04:7364
  736B  fdcb036e       BIT 5,(IY+3)          ; graphflags
  736F  2807           JR Z,7378             
  7371  cda023         CALL 23A0             
  7374  fdcb03ae       RES 5,(IY+3)          ; graphflags
L04_7378:      ; vient de 04:736F
  7378  fdcb14de       SET 3,(IY+20)         
  737C  cd647c         CALL 7C64             
  737F  fdcb149e       RES 3,(IY+20)         
  7383  cdc77a         CALL 7AC7             
  7386  fdcb1466       BIT 4,(IY+20)         
  738A  c4b874         CALL NZ,74B8          
L04_738D:      ; vient de 04:7369
  738D  cd807b         CALL 7B80             
  7390  cdbd7b         CALL 7BBD             
  7393  cda974         CALL 74A9             
  7396  300e           JR NC,73A6            
  7398  cdbb43         CALL 43BB             
  739B  3a6fc5         LD A,(C56F)           
  739E  cdb240         CALL 40B2             
  73A1  cdcf43         CALL 43CF             
  73A4  18b4           JR 735A               

L04_73A6:      ; vient de 04:7396
  73A6  cd0a7c         CALL 7C0A             
  73A9  3092           JR NC,733D            
  73AB  1898           JR 7345               

L04_73AD:      ; reprise après une erreur, filet posé en 04:7833
  73AD  fdcb1bd6       SET 2,(IY+27)         
  73B1  af             XOR A                 
  73B2  3210c8         LD (C810),A           
  73B5  3a81c3         LD A,(C381)           
  73B8  f680           OR 80                 
  73BA  fe8c           CP 8C                 
  73BC  ca160f         JP Z,0F16             
L04_73BF:      ; vient de 04:7340, 04:7895, 04:789D, 04:79C0, 04:7BC7
  73BF  fdcb0386       RES 0,(IY+3)          ; graphdraw (graphflags)
  73C3  fdcb1a76       BIT 6,(IY+26)         
  73C7  280a           JR Z,73D3             
  73C9  fdcb1bfe       SET 7,(IY+27)         
  73CD  e1             POP HL                
  73CE  2293d2         LD (D293),HL          
  73D1  f1             POP AF                
  73D2  c9             RET                   

L04_73D3:      ; vient de 04:73C7
  73D3  cd0201         CALL 0102             
  73D6  280c           JR Z,73E4             
  73D8  fdcb1a56       BIT 2,(IY+26)         
  73DC  200a           JR NZ,73E8            
  73DE  fdcb1bfe       SET 7,(IY+27)         
  73E2  1804           JR 73E8               

L04_73E4:      ; vient de 04:73D6
  73E4  fdcb158e       RES 1,(IY+21)         
L04_73E8:      ; vient de 04:73DC, 04:73E2
  73E8  fdcb1586       RES 0,(IY+21)         
  73EC  fdcb025e       BIT 3,(IY+2)          ; plotflags/grfmodeflags
  73F0  2019           JR NZ,740B            
L04_73F2:      ; fin anticipée du tracé (touche ON) : tampon recopié si besoin, pile des valeurs remise, sans erreur ; vient de 04:7B8D
  73F2  fdcb1466       BIT 4,(IY+20)         
  73F6  c4726b         CALL NZ,6B72          ; _GRBUFCPY
  73F9  fdcb149e       RES 3,(IY+20)         
  73FD  2aa8d1         LD HL,(D1A8)          
  7400  228dd2         LD (D28D),HL          
  7403  3e01           LD A,01               
  7405  cdaa33         CALL 33AA             
  7408  cd2f74         CALL 742F             
L04_740B:      ; vient de 04:73F0
  740B  e1             POP HL                
  740C  2293d2         LD (D293),HL          
L04_740F:      ; vient de 04:71FB
  740F  fdcb1886       RES 0,(IY+24)         ; new_grf_flgs
  7413  fdcb038e       RES 1,(IY+3)          ; graphflags
  7417  fdcb1a9e       RES 3,(IY+26)         
  741B  fdcb1aa6       RES 4,(IY+26)         
  741F  f1             POP AF                
  7420  cd964c         CALL 4C96             
  7423  c3a14c         JP 4CA1               

L04_7426:      ; utilisée seulement par `_PDspGrph` ; vient de 04:7434, 04:7468
  7426  110a00         LD DE,000A            
L04_7429:      ; vient de 04:742C
  7429  cbf6           SET 6,(HL)            
  742B  19             ADD HL,DE             
  742C  10fb           DJNZ 7429             
  742E  c9             RET                   

L04_742F:      ; utilisée seulement par `_PDspGrph` ; vient de 04:7408
  742F  21f2c7         LD HL,C7F2            
  7432  0603           LD B,03               
  7434  cd2674         CALL 7426             
L04_7437:      ; vient de 00:2E1C
  7437  cdbf16         CALL 16BF             
  743A  2a5dc5         LD HL,(C55D)          
  743D  0607           LD B,07               
  743F  cdf300         CALL 00F3             
  7442  2024           JR NZ,7468            
  7444  0606           LD B,06               
  7446  cd1300         CALL 0013             
  7449  201d           JR NZ,7468            
  744B  cdb416         CALL 16B4             
  744E  21c5c6         LD HL,C6C5            
  7451  0609           LD B,09               
  7453  cdf800         CALL 00F8             
  7456  2010           JR NZ,7468            
  7458  cdcb16         CALL 16CB             
  745B  2122c7         LD HL,C722            
  745E  cdfd00         CALL 00FD             
  7461  2005           JR NZ,7468            
  7463  217fc7         LD HL,C77F            
  7466  060b           LD B,0B               
L04_7468:      ; vient de 04:7442, 04:7449, 04:7456, 04:7461
  7468  cd2674         CALL 7426             
  746B  cd1300         CALL 0013             
  746E  2809           JR Z,7479             
  7470  cd2522         CALL 2225             ; _RAM_PAGE_7
  7473  2a1ec8         LD HL,(C81E)          
  7476  cbb6           RES 6,(HL)            
  7478  c9             RET                   

L04_7479:      ; préparation des équations différentielles : bit 6 du type retiré de t et des Qn, posé sur les QIn et les Q'n ; vient de 04:746E
  7479  d7             RST 10                
  747A  3802           JR C,747E             
  747C  cbb6           RES 6,(HL)            
L04_747E:      ; vient de 04:747A
  747E  cd0201         CALL 0102             
  7481  c8             RET Z                 
  7482  3a10c8         LD A,(C810)           
  7485  b7             OR A                  
  7486  c8             RET Z                 
L04_7487:      ; vient de 04:74A6
  7487  f5             PUSH AF               
  7488  cded70         CALL 70ED             
  748B  d7             RST 10                
  748C  3802           JR C,7490             
  748E  cbb6           RES 6,(HL)            
L04_7490:      ; vient de 04:748C
  7490  f1             POP AF                
  7491  f5             PUSH AF               
  7492  cdde70         CALL 70DE             
  7495  d7             RST 10                
  7496  3802           JR C,749A             
  7498  cbf6           SET 6,(HL)            
L04_749A:      ; vient de 04:7496
  749A  f1             POP AF                
  749B  f5             PUSH AF               
  749C  cdda70         CALL 70DA             
  749F  d7             RST 10                
  74A0  3802           JR C,74A4             
  74A2  cbf6           SET 6,(HL)            
L04_74A4:      ; vient de 04:74A0
  74A4  f1             POP AF                
  74A5  3d             DEC A                 
  74A6  20df           JR NZ,7487            
  74A8  c9             RET                   

L04_74A9:      ; colonne suivante : C56Fh + xRes tant que la colonne est en deçà de 126 ; vient de 04:7393, 04:74D4
  74A9  3a6fc5         LD A,(C56F)           
  74AC  fe7e           CP 7E                 
  74AE  d0             RET NC                
  74AF  2114c6         LD HL,C614            
  74B2  86             ADD A,(HL)            
  74B3  326fc5         LD (C56F),A           
  74B6  37             SCF                   
  74B7  c9             RET                   

L04_74B8:      ; temporisation du cercle animé : calcule le sinus de 1 sans utiliser le résultat ; vient de 04:738A, 04:74F9
  74B8  cdc711         CALL 11C7             ; _op1set1
L04_74BB:      ; `_SIN` ; vient de 04:7625, 04:76E8, 04:7776, 04:77A6, 04:79ED
  74BB  cd6a37         CALL 376A             ; _SIN
  74BE  c9             RET                   

L04_74BF:      ; tracé simultané (SimulG) : toutes les équations colonne par colonne, un passage par élément de liste ; vient de 04:7337
  74BF  210100         LD HL,0001            
L04_74C2:      ; vient de 04:7524
  74C2  22aad1         LD (D1AA),HL          
  74C5  fdcb03ee       SET 5,(IY+3)          ; graphflags
  74C9  3ac0ce         LD A,(CEC0)           
  74CC  32bfce         LD (CEBF),A           
L04_74CF:      ; vient de 04:74FC, 04:756D
  74CF  cda47b         CALL 7BA4             
  74D2  2052           JR NZ,7526            
  74D4  cda974         CALL 74A9             
  74D7  3025           JR NC,74FE            
  74D9  326fc5         LD (C56F),A           
  74DC  cd0248         CALL 4802             
  74DF  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
  74E2  cd1e7c         CALL 7C1E             
  74E5  eb             EX DE,HL              
  74E6  cd9a11         CALL 119A             ; _MOVFROP1
  74E9  cdbb43         CALL 43BB             
  74EC  3a6fc5         LD A,(C56F)           
  74EF  cdb240         CALL 40B2             
  74F2  cdcf43         CALL 43CF             
  74F5  fdcb1466       BIT 4,(IY+20)         
  74F9  c4b874         CALL NZ,74B8          
  74FC  18d1           JR 74CF               

L04_74FE:      ; vient de 04:74D7
  74FE  2aa8d1         LD HL,(D1A8)          
  7501  cd0d22         CALL 220D             
  7504  eb             EX DE,HL              
  7505  211400         LD HL,0014            
  7508  19             ADD HL,DE             
  7509  cd7f47         CALL 477F             
  750C  110a00         LD DE,000A            
  750F  19             ADD HL,DE             
  7510  cbbc           RES 7,H               
  7512  228dd2         LD (D28D),HL          
  7515  fdcb1466       BIT 4,(IY+20)         
  7519  c4726b         CALL NZ,6B72          ; _GRBUFCPY
  751C  fdcb14a6       RES 4,(IY+20)         
  7520  2aaad1         LD HL,(D1AA)          
  7523  23             INC HL                
  7524  189c           JR 74C2               

L04_7526:      ; vient de 04:74D2
  7526  3a58c5         LD A,(C558)           
  7529  3d             DEC A                 
  752A  200d           JR NZ,7539            
  752C  3abfce         LD A,(CEBF)           
  752F  32c0ce         LD (CEC0),A           
  7532  fdcb036e       BIT 5,(IY+3)          ; graphflags
  7536  c4b07d         CALL NZ,7DB0          
L04_7539:      ; vient de 04:752A
  7539  cd847a         CALL 7A84             
  753C  cdbe31         CALL 31BE             
  753F  fdcb036e       BIT 5,(IY+3)          ; graphflags
  7543  c44f22         CALL NZ,224F          
  7546  cd387c         CALL 7C38             
  7549  cd487c         CALL 7C48             
  754C  cd9a11         CALL 119A             ; _MOVFROP1
  754F  cd1e7c         CALL 7C1E             
  7552  119fc0         LD DE,C09F            ; adresse de _OP3
  7555  cd2611         CALL 1126             ; _MOV10B
  7558  cf             RST 08                
  7559  cd0248         CALL 4802             
  755C  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
  755F  fdcb14de       SET 3,(IY+20)         
  7563  cd787c         CALL 7C78             
  7566  fdcb149e       RES 3,(IY+20)         
  756A  cd807b         CALL 7B80             
  756D  c3cf74         JP 74CF               

L04_7570:      ; tracé du mode paramétrique : t de tMin à tMax, xt puis yt à chaque pas ; vient de 04:7313
  7570  cdfd00         CALL 00FD             
  7573  caf176         JP Z,76F1             
  7576  2122c7         LD HL,C722            
  7579  cdf82d         CALL 2DF8             
  757C  cdfa7d         CALL 7DFA             
  757F  3eff           LD A,FF               
  7581  3294c0         LD (C094),A           ; _OP2
  7584  fdcb025e       BIT 3,(IY+2)          ; plotflags/grfmodeflags
  7588  2805           JR Z,758F             
  758A  cd9c22         CALL 229C             
  758D  1807           JR 7596               

L04_758F:      ; vient de 04:7588
  758F  fdcb044e       BIT 1,(IY+4)          ; grfsimul (grfdbflags)
  7593  c23c76         JP NZ,763C            
L04_7596:      ; vient de 04:758D
  7596  cd9c22         CALL 229C             
L04_7599:      ; vient de 04:7636
  7599  cdca7b         CALL 7BCA             
L04_759C:      ; vient de 04:7639
  759C  cda17d         CALL 7DA1             
  759F  fdcb025e       BIT 3,(IY+2)          ; plotflags/grfmodeflags
  75A3  2015           JR NZ,75BA            
  75A5  fdcb03ee       SET 5,(IY+3)          ; graphflags
  75A9  fdcb1466       BIT 4,(IY+20)         
  75AD  c4726b         CALL NZ,6B72          ; _GRBUFCPY
  75B0  fdcb14a6       RES 4,(IY+20)         
  75B4  2121cf         LD HL,CF21            
  75B7  cd877a         CALL 7A87             
L04_75BA:      ; vient de 04:75A3, 04:7631
  75BA  cdbe31         CALL 31BE             
  75BD  fdcb036e       BIT 5,(IY+3)          ; graphflags
  75C1  c4bd23         CALL NZ,23BD          
  75C4  cd437c         CALL 7C43             
  75C7  cd0b00         CALL 000B             
  75CA  f5             PUSH AF               
  75CB  cdbb70         CALL 70BB             
  75CE  3e79           LD A,79               
  75D0  328bc0         LD (C08B),A           ; _OP1EXPL
  75D3  cdc431         CALL 31C4             
  75D6  fdcb036e       BIT 5,(IY+3)          ; graphflags
  75DA  2807           JR Z,75E3             
  75DC  cda023         CALL 23A0             
  75DF  fdcb03ae       RES 5,(IY+3)          ; graphflags
L04_75E3:      ; vient de 04:75DA
  75E3  cd387c         CALL 7C38             
  75E6  fdcb025e       BIT 3,(IY+2)          ; plotflags/grfmodeflags
  75EA  280e           JR Z,75FA             
  75EC  f1             POP AF                
  75ED  2839           JR Z,7628             
  75EF  cd4f7b         CALL 7B4F             
  75F2  cd427e         CALL 7E42             
  75F5  cd1e7b         CALL 7B1E             
  75F8  182e           JR 7628               

L04_75FA:      ; vient de 04:75EA
  75FA  cd6b23         CALL 236B             
  75FD  13             INC DE                
  75FE  cd2611         CALL 1126             ; _MOV10B
  7601  cf             RST 08                
  7602  cda023         CALL 23A0             
  7605  cd427e         CALL 7E42             
  7608  f1             POP AF                
  7609  2005           JR NZ,7610            
  760B  2189c0         LD HL,C089            ; adresse de _OP1
  760E  cbee           SET 5,(HL)            
L04_7610:      ; vient de 04:7609
  7610  cdbd23         CALL 23BD             
  7613  fdcb14de       SET 3,(IY+20)         
  7617  cd787c         CALL 7C78             
  761A  fdcb149e       RES 3,(IY+20)         
  761E  cdc711         CALL 11C7             ; _op1set1
  7621  fdcb1466       BIT 4,(IY+20)         
  7625  c4bb74         CALL NZ,74BB          
L04_7628:      ; vient de 04:75ED, 04:75F8
  7628  cd807b         CALL 7B80             
  762B  cdbd7b         CALL 7BBD             
  762E  cd237d         CALL 7D23             
  7631  3087           JR NC,75BA            
  7633  cd0a7c         CALL 7C0A             
  7636  d29975         JP NC,7599            
  7639  c39c75         JP 759C               

L04_763C:      ; vient de 04:7593
  763C  210100         LD HL,0001            
L04_763F:      ; vient de 04:7672
  763F  22aad1         LD (D1AA),HL          
  7642  fdcb03ee       SET 5,(IY+3)          ; graphflags
L04_7646:      ; vient de 04:764E, 04:76EE
  7646  cda47b         CALL 7BA4             
  7649  2029           JR NZ,7674            
  764B  cd237d         CALL 7D23             
  764E  30f6           JR NC,7646            
  7650  2aa8d1         LD HL,(D1A8)          
  7653  cd0d22         CALL 220D             
  7656  eb             EX DE,HL              
  7657  211400         LD HL,0014            
  765A  19             ADD HL,DE             
  765B  cd7f47         CALL 477F             
  765E  cbbc           RES 7,H               
  7660  228dd2         LD (D28D),HL          
  7663  fdcb1466       BIT 4,(IY+20)         
  7667  c4726b         CALL NZ,6B72          ; _GRBUFCPY
  766A  fdcb14a6       RES 4,(IY+20)         
  766E  2aaad1         LD HL,(D1AA)          
  7671  23             INC HL                
  7672  18cb           JR 763F               

L04_7674:      ; vient de 04:7649
  7674  2121cf         LD HL,CF21            
  7677  cd877a         CALL 7A87             
  767A  3a58c5         LD A,(C558)           
  767D  3d             DEC A                 
  767E  2007           JR NZ,7687            
  7680  fdcb036e       BIT 5,(IY+3)          ; graphflags
  7684  c4a17d         CALL NZ,7DA1          
L04_7687:      ; vient de 04:767E
  7687  cdbe31         CALL 31BE             
  768A  fdcb036e       BIT 5,(IY+3)          ; graphflags
  768E  c44f22         CALL NZ,224F          
  7691  cd437c         CALL 7C43             
  7694  cd0b00         CALL 000B             
  7697  f5             PUSH AF               
  7698  cdbb70         CALL 70BB             
  769B  3e79           LD A,79               
  769D  328bc0         LD (C08B),A           ; _OP1EXPL
  76A0  cdc431         CALL 31C4             
  76A3  fdcb036e       BIT 5,(IY+3)          ; graphflags
  76A7  c44f22         CALL NZ,224F          
  76AA  cd387c         CALL 7C38             
  76AD  3a58c5         LD A,(C558)           
  76B0  3d             DEC A                 
  76B1  87             ADD A,A               
  76B2  119fc0         LD DE,C09F            ; adresse de _OP3
  76B5  cd4e7c         CALL 7C4E             
  76B8  d5             PUSH DE               
  76B9  11aac0         LD DE,C0AA            ; adresse de _OP4
  76BC  cd2611         CALL 1126             ; _MOV10B
  76BF  cf             RST 08                
  76C0  cd427e         CALL 7E42             
  76C3  d1             POP DE                
  76C4  f1             POP AF                
  76C5  2005           JR NZ,76CC            
  76C7  2189c0         LD HL,C089            ; adresse de _OP1
  76CA  cbee           SET 5,(HL)            
L04_76CC:      ; vient de 04:76C5
  76CC  cd0f22         CALL 220F             ; _RAM_PAGE_1
  76CF  cd9a11         CALL 119A             ; _MOVFROP1
  76D2  23             INC HL                
  76D3  cd2611         CALL 1126             ; _MOV10B
  76D6  fdcb14de       SET 3,(IY+20)         
  76DA  cd787c         CALL 7C78             
  76DD  fdcb149e       RES 3,(IY+20)         
  76E1  cdc711         CALL 11C7             ; _op1set1
  76E4  fdcb1466       BIT 4,(IY+20)         
  76E8  c4bb74         CALL NZ,74BB          
  76EB  cd807b         CALL 7B80             
  76EE  c34676         JP 7646               

L04_76F1:      ; tracé du mode polaire : θ de θMin à θMax, r(θ) à chaque pas ; vient de 04:7573
  76F1  cdf800         CALL 00F8             
  76F4  ca2478         JP Z,7824             
  76F7  21c5c6         LD HL,C6C5            
  76FA  cdf82d         CALL 2DF8             
  76FD  cdfa7d         CALL 7DFA             
  7700  cd287e         CALL 7E28             
  7703  3eff           LD A,FF               
  7705  3294c0         LD (C094),A           ; _OP2
  7708  fdcb025e       BIT 3,(IY+2)          ; plotflags/grfmodeflags
  770C  2805           JR Z,7713             
  770E  cd9c22         CALL 229C             
  7711  1806           JR 7719               

L04_7713:      ; vient de 04:770C
  7713  fdcb044e       BIT 1,(IY+4)          ; grfsimul (grfdbflags)
  7717  2072           JR NZ,778B            
L04_7719:      ; vient de 04:7711
  7719  cd9c22         CALL 229C             
L04_771C:      ; vient de 04:7787
  771C  cdca7b         CALL 7BCA             
L04_771F:      ; vient de 04:7789
  771F  cd927d         CALL 7D92             
  7722  fdcb03ee       SET 5,(IY+3)          ; graphflags
  7726  fdcb1466       BIT 4,(IY+20)         
  772A  c4726b         CALL NZ,6B72          ; _GRBUFCPY
  772D  fdcb14a6       RES 4,(IY+20)         
  7731  2153cf         LD HL,CF53            
  7734  cd877a         CALL 7A87             
L04_7737:      ; vient de 04:7782
  7737  cdbe31         CALL 31BE             
  773A  cd297c         CALL 7C29             
  773D  cdfe2d         CALL 2DFE             
  7740  fdcb025e       BIT 3,(IY+2)          ; plotflags/grfmodeflags
  7744  280e           JR Z,7754             
  7746  cd8710         CALL 1087             ; _OP2TOOP4
  7749  cd1e7b         CALL 7B1E             
  774C  cddf10         CALL 10DF             ; _OP4TOOP1
  774F  cd4f7b         CALL 7B4F             
  7752  1825           JR 7779               

L04_7754:      ; vient de 04:7744
  7754  fdcb036e       BIT 5,(IY+3)          ; graphflags
  7758  280a           JR Z,7764             
  775A  cdbd23         CALL 23BD             
  775D  cd9623         CALL 2396             
  7760  fdcb03ae       RES 5,(IY+3)          ; graphflags
L04_7764:      ; vient de 04:7758
  7764  fdcb14de       SET 3,(IY+20)         
  7768  cd6b7c         CALL 7C6B             
  776B  fdcb149e       RES 3,(IY+20)         
  776F  cdc711         CALL 11C7             ; _op1set1
  7772  fdcb1466       BIT 4,(IY+20)         
  7776  c4bb74         CALL NZ,74BB          
L04_7779:      ; vient de 04:7752
  7779  cd807b         CALL 7B80             
  777C  cdbd7b         CALL 7BBD             
  777F  cd1e7d         CALL 7D1E             
  7782  30b3           JR NC,7737            
  7784  cd0a7c         CALL 7C0A             
  7787  3093           JR NC,771C            
  7789  1894           JR 771F               

L04_778B:      ; vient de 04:7717
  778B  210100         LD HL,0001            
L04_778E:      ; vient de 04:77CD
  778E  22aad1         LD (D1AA),HL          
  7791  fdcb03ee       SET 5,(IY+3)          ; graphflags
L04_7795:      ; vient de 04:77A9, 04:781B
  7795  cda47b         CALL 7BA4             
  7798  2035           JR NZ,77CF            
  779A  cd1e7d         CALL 7D1E             
  779D  380c           JR C,77AB             
  779F  cdc711         CALL 11C7             ; _op1set1
  77A2  fdcb1466       BIT 4,(IY+20)         
  77A6  c4bb74         CALL NZ,74BB          
  77A9  18ea           JR 7795               

L04_77AB:      ; vient de 04:779D
  77AB  2aa8d1         LD HL,(D1A8)          
  77AE  cd0d22         CALL 220D             
  77B1  eb             EX DE,HL              
  77B2  211400         LD HL,0014            
  77B5  19             ADD HL,DE             
  77B6  cd7f47         CALL 477F             
  77B9  cbbc           RES 7,H               
  77BB  228dd2         LD (D28D),HL          
  77BE  fdcb1466       BIT 4,(IY+20)         
  77C2  c4726b         CALL NZ,6B72          ; _GRBUFCPY
  77C5  fdcb14a6       RES 4,(IY+20)         
  77C9  2aaad1         LD HL,(D1AA)          
  77CC  23             INC HL                
  77CD  18bf           JR 778E               

L04_77CF:      ; vient de 04:7798
  77CF  2153cf         LD HL,CF53            
  77D2  cd877a         CALL 7A87             
  77D5  3a58c5         LD A,(C558)           
  77D8  fe01           CP 01                 
  77DA  2007           JR NZ,77E3            
  77DC  fdcb036e       BIT 5,(IY+3)          ; graphflags
  77E0  c4927d         CALL NZ,7D92          
L04_77E3:      ; vient de 04:77DA
  77E3  cdbe31         CALL 31BE             
  77E6  cd297c         CALL 7C29             
  77E9  cdfe2d         CALL 2DFE             
  77EC  fdcb036e       BIT 5,(IY+3)          ; graphflags
  77F0  c49c22         CALL NZ,229C          
  77F3  3a58c5         LD A,(C558)           
  77F6  3d             DEC A                 
  77F7  87             ADD A,A               
  77F8  119fc0         LD DE,C09F            ; adresse de _OP3
  77FB  cd4e7c         CALL 7C4E             
  77FE  d5             PUSH DE               
  77FF  11aac0         LD DE,C0AA            ; adresse de _OP4
  7802  cd2611         CALL 1126             ; _MOV10B
  7805  d1             POP DE                
  7806  cd9a11         CALL 119A             ; _MOVFROP1
  7809  23             INC HL                
  780A  cd2611         CALL 1126             ; _MOV10B
  780D  fdcb14de       SET 3,(IY+20)         
  7811  cd787c         CALL 7C78             
  7814  fdcb149e       RES 3,(IY+20)         
  7818  cd807b         CALL 7B80             
  781B  c39577         JP 7795               

L04_781E:      ; reprise après une erreur, filet posé en 04:72B5
  781E  cd807b         CALL 7B80             
  7821  c3160f         JP 0F16               

L04_7824:      ; tracé du mode des équations différentielles ; vient de 04:76F4
  7824  cdf021         CALL 21F0             
  7827  fdcb1e7e       BIT 7,(IY+30)         
  782B  2006           JR NZ,7833            
  782D  fdcb1846       BIT 0,(IY+24)         ; new_grf_flgs
  7831  2806           JR Z,7839             
L04_7833:      ; vient de 04:782B
  7833  21ad73         LD HL,73AD            
  7836  cd410f         CALL 0F41             
L04_7839:      ; reprise après une erreur, filet posé en 04:7285 ; vient de 04:7179, 04:7831
  7839  cdcf7b         CALL 7BCF             
  783C  cd217a         CALL 7A21             
  783F  47             LD B,A                
  7840  b7             OR A                  
  7841  282b           JR Z,786E             
  7843  cde819         CALL 19E8             
  7846  e60f           AND 0F                
  7848  2805           JR Z,784F             
  784A  3d             DEC A                 
  784B  b8             CP B                  
  784C  d2c00e         JP NC,0EC0            
L04_784F:      ; vient de 04:7848
  784F  cd001a         CALL 1A00             
  7852  e60f           AND 0F                
  7854  2805           JR Z,785B             
  7856  3d             DEC A                 
  7857  b8             CP B                  
  7858  d2c00e         JP NC,0EC0            
L04_785B:      ; vient de 04:7854
  785B  2193c7         LD HL,C793            
  785E  cdf82d         CALL 2DF8             
  7861  cd877d         CALL 7D87             
  7864  cdfa7d         CALL 7DFA             
  7867  fdcb03ee       SET 5,(IY+3)          ; graphflags
  786B  cd647a         CALL 7A64             
L04_786E:      ; vient de 04:7841
  786E  fdcb1e7e       BIT 7,(IY+30)         
  7872  2006           JR NZ,787A            
  7874  fdcb1846       BIT 0,(IY+24)         ; new_grf_flgs
  7878  2803           JR Z,787D             
L04_787A:      ; vient de 04:7872
  787A  cd670f         CALL 0F67             
L04_787D:      ; vient de 04:7878
  787D  fdcb025e       BIT 3,(IY+2)          ; plotflags/grfmodeflags
  7881  2817           JR Z,789A             
  7883  fdcb03ae       RES 5,(IY+3)          ; graphflags
  7887  3eff           LD A,FF               
  7889  3294c0         LD (C094),A           ; _OP2
  788C  cd9c22         CALL 229C             
  788F  cd9c22         CALL 229C             
  7892  cdeb7b         CALL 7BEB             
  7895  dabf73         JP C,73BF             
  7898  1806           JR 78A0               

L04_789A:      ; vient de 04:7881
  789A  cdeb7b         CALL 7BEB             
  789D  dabf73         JP C,73BF             
L04_78A0:      ; vient de 04:7898
  78A0  fdcb1a76       BIT 6,(IY+26)         
  78A4  ccdb5f         CALL Z,5FDB           
L04_78A7:      ; vient de 04:79E0, 04:79F3
  78A7  210000         LD HL,0000            
  78AA  22aed1         LD (D1AE),HL          
  78AD  2258c5         LD (C558),HL          
L04_78B0:      ; vient de 04:7958, 04:79A6
  78B0  cd807b         CALL 7B80             
  78B3  21aed1         LD HL,D1AE            
  78B6  cde819         CALL 19E8             
  78B9  cd042e         CALL 2E04             
  78BC  f5             PUSH AF               
  78BD  2aedce         LD HL,(CEED)          
  78C0  23             INC HL                
  78C1  22edce         LD (CEED),HL          
  78C4  3ae4ce         LD A,(CEE4)           
  78C7  2ae5ce         LD HL,(CEE5)          
  78CA  cdf679         CALL 79F6             
  78CD  fdcb1a76       BIT 6,(IY+26)         
  78D1  2008           JR NZ,78DB            
  78D3  78             LD A,B                
  78D4  2185cf         LD HL,CF85            
  78D7  b7             OR A                  
  78D8  c48a7a         CALL NZ,7A8A          
L04_78DB:      ; vient de 04:78D1
  78DB  cd7a36         CALL 367A             
  78DE  3a89c0         LD A,(C089)           ; _OP1
  78E1  f5             PUSH AF               
  78E2  fdcb036e       BIT 5,(IY+3)          ; graphflags
  78E6  c44f22         CALL NZ,224F          
  78E9  cd437c         CALL 7C43             
  78EC  21afd1         LD HL,D1AF            
  78EF  cd001a         CALL 1A00             
  78F2  cd042e         CALL 2E04             
  78F5  f5             PUSH AF               
  78F6  3ae7ce         LD A,(CEE7)           
  78F9  2ae8ce         LD HL,(CEE8)          
  78FC  cdf679         CALL 79F6             
  78FF  fdcb1a76       BIT 6,(IY+26)         
  7903  2817           JR Z,791C             
  7905  c5             PUSH BC               
  7906  cd4f22         CALL 224F             
  7909  cdcb16         CALL 16CB             
  790C  cd2639         CALL 3926             
  790F  3aeace         LD A,(CEEA)           
  7912  2aebce         LD HL,(CEEB)          
  7915  cdf679         CALL 79F6             
  7918  cddb21         CALL 21DB             
  791B  c1             POP BC                
L04_791C:      ; vient de 04:7903
  791C  cde819         CALL 19E8             
  791F  b7             OR A                  
  7920  200e           JR NZ,7930            
  7922  fdcb1a76       BIT 6,(IY+26)         
  7926  2008           JR NZ,7930            
  7928  78             LD A,B                
  7929  2185cf         LD HL,CF85            
  792C  b7             OR A                  
  792D  c48a7a         CALL NZ,7A8A          
L04_7930:      ; vient de 04:7920, 04:7926
  7930  f1             POP AF                
  7931  c1             POP BC                
  7932  f5             PUSH AF               
  7933  c5             PUSH BC               
  7934  cd7a36         CALL 367A             
  7937  fdcb036e       BIT 5,(IY+3)          ; graphflags
  793B  c44f22         CALL NZ,224F          
  793E  cd387c         CALL 7C38             
  7941  fdcb025e       BIT 3,(IY+2)          ; plotflags/grfmodeflags
  7945  2814           JR Z,795B             
  7947  f1             POP AF                
  7948  cb6f           BIT 5,A               
  794A  2056           JR NZ,79A2            
  794C  cd4f7b         CALL 7B4F             
  794F  cd427e         CALL 7E42             
  7952  cd1e7b         CALL 7B1E             
  7955  184b           JR 79A2               

L04_7957:      ; vient de 04:79A3
  7957  f1             POP AF                
  7958  c3b078         JP 78B0               

L04_795B:      ; vient de 04:7945
  795B  2158c5         LD HL,C558            
  795E  7e             LD A,(HL)             
  795F  34             INC (HL)              
  7960  87             ADD A,A               
  7961  6f             LD L,A                
  7962  2600           LD H,00               
  7964  cdbd0f         CALL 0FBD             
  7967  eb             EX DE,HL              
  7968  2ae9c9         LD HL,(C9E9)          
  796B  cd0d22         CALL 220D             
  796E  19             ADD HL,DE             
  796F  e5             PUSH HL               
  7970  119fc0         LD DE,C09F            ; adresse de _OP3
  7973  cd2611         CALL 1126             ; _MOV10B
  7976  13             INC DE                
  7977  cd2611         CALL 1126             ; _MOV10B
  797A  cf             RST 08                
  797B  cd427e         CALL 7E42             
  797E  cd0f22         CALL 220F             ; _RAM_PAGE_1
  7981  d1             POP DE                
  7982  f1             POP AF                
  7983  3289c0         LD (C089),A           ; _OP1
  7986  cd9a11         CALL 119A             ; _MOVFROP1
  7989  23             INC HL                
  798A  cd2611         CALL 1126             ; _MOV10B
  798D  fdcb14de       SET 3,(IY+20)         
  7991  3ac6ce         LD A,(CEC6)           
  7994  fe04           CP 04                 
  7996  f5             PUSH AF               
  7997  dc0230         CALL C,3002           ; _CLine
  799A  f1             POP AF                
  799B  d4907c         CALL NC,7C90          
  799E  fdcb149e       RES 3,(IY+20)         
L04_79A2:      ; vient de 04:794A, 04:7955
  79A2  f1             POP AF                
  79A3  20b2           JR NZ,7957            
  79A5  f1             POP AF                
  79A6  c2b078         JP NZ,78B0            
  79A9  fdcb03ae       RES 5,(IY+3)          ; graphflags
  79AD  cd197d         CALL 7D19             
  79B0  3031           JR NC,79E3            
  79B2  fdcb1466       BIT 4,(IY+20)         
  79B6  c4726b         CALL NZ,6B72          ; _GRBUFCPY
  79B9  fdcb14a6       RES 4,(IY+20)         
  79BD  cd0a7c         CALL 7C0A             
  79C0  d2bf73         JP NC,73BF            
  79C3  cd877d         CALL 7D87             
  79C6  cdfa7d         CALL 7DFA             
  79C9  cd002f         CALL 2F00             
  79CC  fdcb025e       BIT 3,(IY+2)          ; plotflags/grfmodeflags
  79D0  200e           JR NZ,79E0            
  79D2  fdcb03ee       SET 5,(IY+3)          ; graphflags
  79D6  3a58c5         LD A,(C558)           
  79D9  87             ADD A,A               
  79DA  6f             LD L,A                
  79DB  2600           LD H,00               
  79DD  cdfe21         CALL 21FE             
L04_79E0:      ; vient de 04:79D0
  79E0  c3a778         JP 78A7               

L04_79E3:      ; vient de 04:79B0
  79E3  cdbd7b         CALL 7BBD             
  79E6  cdc711         CALL 11C7             ; _op1set1
  79E9  fdcb1466       BIT 4,(IY+20)         
  79ED  c4bb74         CALL NZ,74BB          
  79F0  cd6f7a         CALL 7A6F             
  79F3  c3a778         JP 78A7               

L04_79F6:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:78CA, 04:78FC, 04:7915
  79F6  fdcb1a76       BIT 6,(IY+26)         
  79FA  c8             RET Z                 
  79FB  b7             OR A                  
  79FC  c8             RET Z                 
  79FD  fdcb0f4e       BIT 1,(IY+15)         
  7A01  c0             RET NZ                
  7A02  c5             PUSH BC               
  7A03  f5             PUSH AF               
  7A04  e5             PUSH HL               
  7A05  cd943d         CALL 3D94             
  7A08  2aedce         LD HL,(CEED)          
  7A0B  13             INC DE                
  7A0C  cd0701         CALL 0107             
  7A0F  3004           JR NC,7A15            
  7A11  d1             POP DE                
  7A12  f1             POP AF                
  7A13  1807           JR 7A1C               

L04_7A15:      ; vient de 04:7A0F
  7A15  e1             POP HL                
  7A16  c1             POP BC                
  7A17  3e04           LD A,04               
  7A19  cd0035         CALL 3500             
L04_7A1C:      ; vient de 04:7A13
  7A1C  cd4238         CALL 3842             
  7A1F  c1             POP BC                
  7A20  c9             RET                   

L04_7A21:      ; vient de 00:2E22, 04:728B, 04:783C
  7A21  cd0a2e         CALL 2E0A             
L04_7A24:      ; vient de 00:3668
  7A24  2aa8d1         LD HL,(D1A8)          
  7A27  228dd2         LD (D28D),HL          
  7A2A  cd0d22         CALL 220D             
  7A2D  4e             LD C,(HL)             
  7A2E  23             INC HL                
  7A2F  46             LD B,(HL)             
  7A30  11ebff         LD DE,FFEB            
  7A33  19             ADD HL,DE             
  7A34  cbbc           RES 7,H               
  7A36  22a8d1         LD (D1A8),HL          
  7A39  cb38           SRL B                 
  7A3B  cb19           RR C                  
  7A3D  3e09           LD A,09               
  7A3F  cb40           BIT 0,B               
  7A41  2007           JR NZ,7A4A            
L04_7A43:      ; vient de 04:7A48
  7A43  3d             DEC A                 
  7A44  280f           JR Z,7A55             
  7A46  cb21           SLA C                 
  7A48  30f9           JR NC,7A43            
L04_7A4A:      ; vient de 04:7A41
  7A4A  47             LD B,A                
L04_7A4B:      ; vient de 04:7A50
  7A4B  05             DEC B                 
  7A4C  2807           JR Z,7A55             
  7A4E  cb21           SLA C                 
  7A50  38f9           JR C,7A4B             
  7A52  c3050f         JP 0F05               

L04_7A55:      ; vient de 04:7A44, 04:7A4C
  7A55  3210c8         LD (C810),A           
  7A58  c9             RET                   

L04_7A59:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:5AF1
  7A59  217c7a         LD HL,7A7C            
  7A5C  cd410f         CALL 0F41             
  7A5F  cd102e         CALL 2E10             
  7A62  1814           JR 7A78               

L04_7A64:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:5AED, 04:5B36, 04:5C7D, 04:786B
  7A64  217c7a         LD HL,7A7C            
  7A67  cd410f         CALL 0F41             
  7A6A  cd6e36         CALL 366E             
  7A6D  1809           JR 7A78               

L04_7A6F:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:5E12, 04:79F0
  7A6F  217c7a         LD HL,7A7C            
  7A72  cd410f         CALL 0F41             
  7A75  cd162e         CALL 2E16             
L04_7A78:      ; vient de 04:7A62, 04:7A6D
  7A78  cd670f         CALL 0F67             
  7A7B  c9             RET                   

L04_7A7C:      ; filet autour du calcul des équations différentielles : BREAK absorbé, autres erreurs relevées ; reprise après une erreur, filets posés en 04:7A6F, 04:7A64, 04:7A59
  7A7C  e67f           AND 7F                
  7A7E  fe06           CP 06                 
  7A80  c2160f         JP NZ,0F16            
  7A83  c9             RET                   

L04_7A84:      ; style de l'équation C559h dans CEC6h (demi-octets de CEEFh, ou 0 / 6 selon grfdot) ; motif de hachure suivant pour les styles 2 et 3 ; vient de 04:6277, 04:7357, 04:7539
  7A84  21efce         LD HL,CEEF            
L04_7A87:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:75B7, 04:7677, 04:7734, 04:77D2
  7A87  3a59c5         LD A,(C559)           
L04_7A8A:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:78D8, 04:792D
  7A8A  cd1300         CALL 0013             
  7A8D  280b           JR Z,7A9A             
  7A8F  af             XOR A                 
  7A90  fdcb0446       BIT 0,(IY+4)          ; grfdot (grfdbflags)
  7A94  2813           JR Z,7AA9             
  7A96  3e06           LD A,06               
  7A98  180f           JR 7AA9               

L04_7A9A:      ; vient de 04:7A8D
  7A9A  3d             DEC A                 
  7A9B  cb2f           SRA A                 
  7A9D  f5             PUSH AF               
  7A9E  5f             LD E,A                
  7A9F  1600           LD D,00               
  7AA1  19             ADD HL,DE             
  7AA2  f1             POP AF                
  7AA3  7e             LD A,(HL)             
  7AA4  d44812         CALL NC,1248          
  7AA7  e60f           AND 0F                
L04_7AA9:      ; vient de 04:7A94, 04:7A98
  7AA9  32c6ce         LD (CEC6),A           
  7AAC  fe02           CP 02                 
  7AAE  d8             RET C                 
  7AAF  fe04           CP 04                 
  7AB1  d0             RET NC                
  7AB2  21c0ce         LD HL,CEC0            
  7AB5  34             INC (HL)              
  7AB6  7e             LD A,(HL)             
  7AB7  fe04           CP 04                 
  7AB9  3802           JR C,7ABD             
  7ABB  3600           LD (HL),00            
L04_7ABD:      ; vient de 04:7AB9
  7ABD  23             INC HL                
  7ABE  3601           LD (HL),01            
  7AC0  23             INC HL                
  7AC1  3601           LD (HL),01            
  7AC3  23             INC HL                
  7AC4  3601           LD (HL),01            
  7AC6  c9             RET                   

L04_7AC7:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:7383
  7AC7  3ac6ce         LD A,(CEC6)           
  7ACA  fe02           CP 02                 
  7ACC  d8             RET C                 
  7ACD  fe04           CP 04                 
  7ACF  d0             RET NC                
  7AD0  47             LD B,A                
  7AD1  3ac1ce         LD A,(CEC1)           
  7AD4  b7             OR A                  
  7AD5  2803           JR Z,7ADA             
  7AD7  3d             DEC A                 
  7AD8  1802           JR 7ADC               

L04_7ADA:      ; vient de 04:7AD5
  7ADA  3e01           LD A,01               
L04_7ADC:      ; vient de 04:7AD8
  7ADC  32c1ce         LD (CEC1),A           
  7ADF  3ac0ce         LD A,(CEC0)           
  7AE2  fe02           CP 02                 
  7AE4  d8             RET C                 
  7AE5  2814           JR Z,7AFB             
  7AE7  78             LD A,B                
  7AE8  fe02           CP 02                 
  7AEA  3ac3ce         LD A,(CEC3)           
  7AED  2007           JR NZ,7AF6            
  7AEF  cd0c7b         CALL 7B0C             
L04_7AF2:      ; vient de 04:7AF9
  7AF2  32c3ce         LD (CEC3),A           
  7AF5  c9             RET                   

L04_7AF6:      ; vient de 04:7AED
  7AF6  cd137b         CALL 7B13             
  7AF9  18f7           JR 7AF2               

L04_7AFB:      ; vient de 04:7AE5
  7AFB  78             LD A,B                
  7AFC  fe02           CP 02                 
  7AFE  3ac2ce         LD A,(CEC2)           
  7B01  2004           JR NZ,7B07            
L04_7B03:      ; vient de 04:7B0A
  7B03  32c2ce         LD (CEC2),A           
  7B06  c9             RET                   

L04_7B07:      ; vient de 04:7B01
  7B07  cd0c7b         CALL 7B0C             
  7B0A  18f7           JR 7B03               

L04_7B0C:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:7AEF, 04:7B07
  7B0C  3c             INC A                 
  7B0D  fe04           CP 04                 
  7B0F  d8             RET C                 
  7B10  3e01           LD A,01               
  7B12  c9             RET                   

L04_7B13:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:7AF6
  7B13  fe02           CP 02                 
  7B15  3e01           LD A,01               
  7B17  c8             RET Z                 
  7B18  3e03           LD A,03               
  7B1A  d8             RET C                 
  7B1B  3e02           LD A,02               
  7B1D  c9             RET                   

L04_7B1E:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:75F5, 04:7749, 04:7952
  7B1E  cd0b00         CALL 000B             
  7B21  c8             RET Z                 
  7B22  cd2022         CALL 2220             
  7B25  11f6ff         LD DE,FFF6            
  7B28  19             ADD HL,DE             
  7B29  7e             LD A,(HL)             
  7B2A  3c             INC A                 
  7B2B  2006           JR NZ,7B33            
  7B2D  cdbd23         CALL 23BD             
  7B30  c3a023         JP 23A0               

L04_7B33:      ; vient de 04:7B2B
  7B33  cd1611         CALL 1116             ; _OP1TOOP5
  7B36  cd7023         CALL 2370             
  7B39  cd1910         CALL 1019             
  7B3C  dab523         JP C,23B5             
  7B3F  cdb210         CALL 10B2             ; _OP5TOOP2
  7B42  cd5423         CALL 2354             
  7B45  cd1910         CALL 1019             
  7B48  d0             RET NC                
  7B49  cde410         CALL 10E4             ; _OP5TOOP1
  7B4C  c3a023         JP 23A0               

L04_7B4F:      ; passage de ZFIT : compare la valeur aux deux extrêmes gardés sur la pile des nombres ; vient de 04:7366, 04:75EF, 04:774F, 04:794C
  7B4F  cd0b00         CALL 000B             
  7B52  c8             RET Z                 
  7B53  cd2022         CALL 2220             
  7B56  11e2ff         LD DE,FFE2            
  7B59  19             ADD HL,DE             
  7B5A  7e             LD A,(HL)             
  7B5B  3c             INC A                 
  7B5C  2006           JR NZ,7B64            
  7B5E  cde823         CALL 23E8             
  7B61  c3d623         JP 23D6               

L04_7B64:      ; vient de 04:7B5C
  7B64  cd1611         CALL 1116             ; _OP1TOOP5
  7B67  cd1d23         CALL 231D             
  7B6A  cd1910         CALL 1019             
  7B6D  dae023         JP C,23E0             
  7B70  cdb210         CALL 10B2             ; _OP5TOOP2
  7B73  cd8723         CALL 2387             
  7B76  cd1910         CALL 1019             
  7B79  d0             RET NC                
  7B7A  cde410         CALL 10E4             ; _OP5TOOP1
  7B7D  c3d623         JP 23D6               

L04_7B80:      ; après chaque point du tracé : ENTER met en pause (Pause), ON arrête le tracé ; pendant ZFIT, ON lève BREAK ; 12 références
  7B80  cdee00         CALL 00EE             
  7B83  280b           JR Z,7B90             
  7B85  fdcb025e       BIT 3,(IY+2)          ; plotflags/grfmodeflags
  7B89  c2e90e         JP NZ,0EE9            
L04_7B8C:      ; vient de 04:7BA1
  7B8C  e1             POP HL                
  7B8D  c3f273         JP 73F2               

L04_7B90:      ; vient de 04:7B83
  7B90  fdcb025e       BIT 3,(IY+2)          ; plotflags/grfmodeflags
  7B94  c0             RET NZ                
  7B95  cd4502         CALL 0245             
  7B98  fe09           CP 09                 
  7B9A  c0             RET NZ                
  7B9B  cd3833         CALL 3338             
  7B9E  cdee00         CALL 00EE             
  7BA1  20e9           JR NZ,7B8C            
  7BA3  c9             RET                   

L04_7BA4:      ; tracé simultané : équation suivante de la colonne, rang en C558h ; Z quand la colonne est finie ; vient de 04:74CF, 04:7646, 04:7795
  7BA4  210000         LD HL,0000            
  7BA7  22acd1         LD (D1AC),HL          
  7BAA  cd0a7d         CALL 7D0A             
  7BAD  c0             RET NZ                
  7BAE  3a58c5         LD A,(C558)           
  7BB1  fe01           CP 01                 
  7BB3  2811           JR Z,7BC6             
  7BB5  af             XOR A                 
  7BB6  3258c5         LD (C558),A           
  7BB9  fdcb03ae       RES 5,(IY+3)          ; graphflags
L04_7BBD:      ; 8 références
  7BBD  dde1           POP IX                
  7BBF  e1             POP HL                
  7BC0  e5             PUSH HL               
  7BC1  2293d2         LD (D293),HL          
  7BC4  dde9           JP (IX)               

L04_7BC6:      ; vient de 04:7BB3, 04:7BCD
  7BC6  e1             POP HL                
  7BC7  c3bf73         JP 73BF               

L04_7BCA:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:7599, 04:771C
  7BCA  cd0e7d         CALL 7D0E             
  7BCD  28f7           JR Z,7BC6             
L04_7BCF:      ; élément de liste 1, nombre d'éléments 0 ; vient de 04:7342, 04:7839
  7BCF  210000         LD HL,0000            
  7BD2  22acd1         LD (D1AC),HL          
  7BD5  23             INC HL                
  7BD6  22aad1         LD (D1AA),HL          
  7BD9  c9             RET                   

L04_7BDA:      ; vient de 00:2FFC, 04:45E1, 04:6016
  7BDA  cd0248         CALL 4802             
  7BDD  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  7BE0  2194c0         LD HL,C094            ; adresse de _OP2
  7BE3  af             XOR A                 
  7BE4  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  7BE7  cd0e36         CALL 360E             ; _ABS_MOV10B
  7BEA  c9             RET                   

L04_7BEB:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:598C, 04:5B22, 04:7892, 04:789A
  7BEB  3a10c8         LD A,(C810)           
  7BEE  b7             OR A                  
  7BEF  2817           JR Z,7C08             
  7BF1  cde819         CALL 19E8             
  7BF4  b7             OR A                  
  7BF5  2804           JR Z,7BFB             
  7BF7  e60f           AND 0F                
  7BF9  2808           JR Z,7C03             
L04_7BFB:      ; vient de 04:7BF5
  7BFB  cd001a         CALL 1A00             
  7BFE  b7             OR A                  
  7BFF  c8             RET Z                 
  7C00  e60f           AND 0F                
  7C02  c0             RET NZ                
L04_7C03:      ; vient de 04:7BF9
  7C03  cd062f         CALL 2F06             
  7C06  b7             OR A                  
  7C07  c0             RET NZ                
L04_7C08:      ; vient de 04:7BEF
  7C08  37             SCF                   
  7C09  c9             RET                   

L04_7C0A:      ; élément suivant d'une équation à liste (D1AAh jusqu'à D1ACh) ; vient de 04:62C5, 04:73A6, 04:7633, 04:7784, 04:79BD
  7C0A  2aacd1         LD HL,(D1AC)          
  7C0D  7c             LD A,H                
  7C0E  b5             OR L                  
  7C0F  c8             RET Z                 
  7C10  ed5baad1       LD DE,(D1AA)          
  7C14  ed52           SBC HL,DE             
  7C16  c8             RET Z                 
  7C17  13             INC DE                
  7C18  ed53aad1       LD (D1AA),DE          
  7C1C  37             SCF                   
  7C1D  c9             RET                   

L04_7C1E:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:74E2, 04:754F, 04:7DB8
  7C1E  2aa8d1         LD HL,(D1A8)          
  7C21  cd0d22         CALL 220D             
  7C24  112800         LD DE,0028            
  7C27  19             ADD HL,DE             
  7C28  c9             RET                   

L04_7C29:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:773A, 04:77E6
  7C29  2a1ec8         LD HL,(C81E)          
  7C2C  cd2522         CALL 2225             ; _RAM_PAGE_7
  7C2F  2b             DEC HL                
  7C30  5e             LD E,(HL)             
  7C31  2b             DEC HL                
  7C32  56             LD D,(HL)             
  7C33  2b             DEC HL                
  7C34  7e             LD A,(HL)             
  7C35  eb             EX DE,HL              
  7C36  1803           JR 7C3B               

L04_7C38:      ; 9 références
  7C38  cded47         CALL 47ED             
L04_7C3B:      ; vient de 04:7C36, 04:7C46
  7C3B  cd0b00         CALL 000B             
  7C3E  c8             RET Z                 
  7C3F  cd1835         CALL 3518             ; _ABS_MOVFROP1_SET_D
  7C42  c9             RET                   

L04_7C43:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:75C4, 04:7691, 04:78E9
  7C43  cde647         CALL 47E6             
  7C46  18f3           JR 7C3B               

L04_7C48:      ; relit dans OP4 la valeur précédente de l'équation de rang C558h (case de 10 octets) ; DE = adresse de la case ; vient de 04:7549
  7C48  3a58c5         LD A,(C558)           
  7C4B  11aac0         LD DE,C0AA            ; adresse de _OP4
L04_7C4E:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:76B5, 04:77FB
  7C4E  c604           ADD A,04              
  7C50  6f             LD L,A                
  7C51  2600           LD H,00               
  7C53  cdbd0f         CALL 0FBD             
  7C56  ed4ba8d1       LD BC,(D1A8)          
  7C5A  09             ADD HL,BC             
  7C5B  cd0d22         CALL 220D             
  7C5E  e5             PUSH HL               
  7C5F  cd2611         CALL 1126             ; _MOV10B
  7C62  d1             POP DE                
  7C63  c9             RET                   

L04_7C64:      ; dessine le point de l'équation selon son style (CEC6h) ; vient de 04:4386, 04:737C
  7C64  cf             RST 08                
  7C65  cd0248         CALL 4802             
  7C68  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
L04_7C6B:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:7768
  7C6B  cd6b23         CALL 236B             
  7C6E  13             INC DE                
  7C6F  cd2611         CALL 1126             ; _MOV10B
  7C72  cdbd23         CALL 23BD             
  7C75  cd9623         CALL 2396             
L04_7C78:      ; fonction 16h de la page 04h ; relie le point courant au précédent selon le style (CEC6h) ; 8 références
  7C78  fdcb145e       BIT 3,(IY+20)         
  7C7C  285b           JR Z,7CD9             
  7C7E  3ac6ce         LD A,(CEC6)           
  7C81  fe04           CP 04                 
  7C83  385f           JR C,7CE4             
  7C85  fe06           CP 06                 
  7C87  3807           JR C,7C90             
  7C89  cd0b00         CALL 000B             
  7C8C  c8             RET Z                 
  7C8D  c36f40         JP 406F               

L04_7C90:      ; styles 4 et 5 : cercle effacé au point précédent, dessiné au point courant ; trait seulement pour le style 4 ; vient de 04:799B, 04:7C87
  7C90  cd9c22         CALL 229C             
  7C93  cd8d22         CALL 228D             
  7C96  cde910         CALL 10E9             ; _OP3TOOP1
  7C99  cd9010         CALL 1090             ; _OP4TOOP2
  7C9C  cdec7c         CALL 7CEC             
  7C9F  cc696d         CALL Z,6D69           
  7CA2  cd0b00         CALL 000B             
  7CA5  200a           JR NZ,7CB1            
  7CA7  119fc0         LD DE,C09F            ; adresse de _OP3
  7CAA  cde621         CALL 21E6             
  7CAD  cde321         CALL 21E3             
  7CB0  c9             RET                   

L04_7CB1:      ; vient de 04:7CA5
  7CB1  cd2523         CALL 2325             
  7CB4  cd8223         CALL 2382             
  7CB7  cdd27c         CALL 7CD2             
  7CBA  cdcc21         CALL 21CC             
  7CBD  cdd121         CALL 21D1             
  7CC0  cde321         CALL 21E3             
  7CC3  3ac6ce         LD A,(CEC6)           
  7CC6  fe05           CP 05                 
  7CC8  c8             RET Z                 
  7CC9  cd9c22         CALL 229C             
  7CCC  cd0230         CALL 3002             ; _CLine
  7CCF  cde321         CALL 21E3             
L04_7CD2:      ; utilisée seulement par `_PDspGrph` ; vient de 04:7CB7
  7CD2  cdec7c         CALL 7CEC             
  7CD5  cc7a6d         CALL Z,6D7A           
  7CD8  c9             RET                   

L04_7CD9:      ; vient de 04:7C7C
  7CD9  cd0b00         CALL 000B             
  7CDC  c8             RET Z                 
  7CDD  fdcb0446       BIT 0,(IY+4)          ; grfdot (grfdbflags)
  7CE1  c26f40         JP NZ,406F            
L04_7CE4:      ; vient de 04:7C83
  7CE4  cd0b00         CALL 000B             
  7CE7  c8             RET Z                 
  7CE8  cd0230         CALL 3002             ; _CLine
  7CEB  c9             RET                   

L04_7CEC:      ; utilisée seulement par `_PDspGrph` ; vient de 04:7C9C, 04:7CD2
  7CEC  cd9c22         CALL 229C             
  7CEF  11f6ff         LD DE,FFF6            
  7CF2  cd0040         CALL 4000             
  7CF5  200b           JR NZ,7D02            
  7CF7  cd2b40         CALL 402B             
  7CFA  e60f           AND 0F                
  7CFC  2004           JR NZ,7D02            
  7CFE  cd9840         CALL 4098             
  7D01  af             XOR A                 
L04_7D02:      ; vient de 04:7CF5, 04:7CFC
  7D02  f5             PUSH AF               
  7D03  c5             PUSH BC               
  7D04  cdf021         CALL 21F0             
  7D07  c1             POP BC                
  7D08  f1             POP AF                
  7D09  c9             RET                   

L04_7D0A:      ; utilisée seulement par `_PDspGrph` ; vient de 04:7BAA
  7D0A  2158c5         LD HL,C558            
  7D0D  34             INC (HL)              
L04_7D0E:      ; équation suivante à tracer (2F06h), numéro en C559h ; Z s'il n'y en a plus ; vient de 04:6204, 04:733D, 04:7BCA
  7D0E  3a59c5         LD A,(C559)           
  7D11  cd062f         CALL 2F06             
  7D14  3259c5         LD (C559),A           
  7D17  b7             OR A                  
  7D18  c9             RET                   

L04_7D19:      ; pas suivant de t (équations différentielles, bloc C793h) ; vient de 00:2F12, 04:5E0D, 04:79AD
  7D19  0193c7         LD BC,C793            
  7D1C  1808           JR 7D26               

L04_7D1E:      ; pas suivant de θ (bloc C6C5h) ; vient de 04:777F, 04:779A
  7D1E  01c5c6         LD BC,C6C5            
  7D21  1803           JR 7D26               

L04_7D23:      ; pas suivant de t (mode paramétrique, bloc C722h) ; vient de 04:762E, 04:764B
  7D23  0122c7         LD BC,C722            
L04_7D26:      ; pas suivant du paramètre : k + 1 en C56Fh, valeur min + k × pas dans OP4 ; retenue quand elle dépasse le maximum ; vient de 04:7D1C, 04:7D21
  7D26  2a6fc5         LD HL,(C56F)          
  7D29  110100         LD DE,0001            
  7D2C  19             ADD HL,DE             
  7D2D  d8             RET C                 
  7D2E  226fc5         LD (C56F),HL          
L04_7D31:      ; fonction 17h de la page 04h : t ou θ au pas k (C56Fh) : min + k × pas, depuis BC (min, max, pas) ; retenue au-delà de max ; vient de 04:5A5D, 04:5E56
  7D31  210a00         LD HL,000A            
  7D34  09             ADD HL,BC             
  7D35  e5             PUSH HL               
  7D36  110a00         LD DE,000A            
  7D39  19             ADD HL,DE             
  7D3A  7e             LD A,(HL)             
  7D3B  f5             PUSH AF               
  7D3C  eb             EX DE,HL              
  7D3D  21aac0         LD HL,C0AA            ; adresse de _OP4
  7D40  cdfc40         CALL 40FC             
  7D43  cd0038         CALL 3800             ; _RNDGUARD
  7D46  f1             POP AF                
  7D47  e1             POP HL                
  7D48  cd9411         CALL 1194             ; _MOV10TOOP2
  7D4B  17             RLA                   
  7D4C  3028           JR NC,7D76            
  7D4E  cd1910         CALL 1019             
  7D51  2017           JR NZ,7D6A            
  7D53  cddf10         CALL 10DF             ; _OP4TOOP1
  7D56  cd1910         CALL 1019             
L04_7D59:      ; vient de 04:7D85
  7D59  300f           JR NC,7D6A            
  7D5B  cd6514         CALL 1465             
  7D5E  cc1c12         CALL Z,121C           ; _OP2SET0
  7D61  cd8710         CALL 1087             ; _OP2TOOP4
  7D64  21aac0         LD HL,C0AA            ; adresse de _OP4
  7D67  cbb6           RES 6,(HL)            
  7D69  af             XOR A                 
L04_7D6A:      ; vient de 04:7D51, 04:7D59, 04:7D7C
  7D6A  d8             RET C                 
  7D6B  cddf10         CALL 10DF             ; _OP4TOOP1
  7D6E  cd1216         CALL 1612             
  7D71  cdeb7d         CALL 7DEB             
  7D74  b7             OR A                  
  7D75  c9             RET                   

L04_7D76:      ; vient de 04:7D4C
  7D76  cd1910         CALL 1019             
  7D79  2803           JR Z,7D7E             
  7D7B  3f             CCF                   
  7D7C  18ec           JR 7D6A               

L04_7D7E:      ; vient de 04:7D79
  7D7E  cddf10         CALL 10DF             ; _OP4TOOP1
  7D81  cd1910         CALL 1019             
  7D84  3f             CCF                   
  7D85  18d2           JR 7D59               

L04_7D87:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:5B30, 04:7861, 04:79C3
  7D87  cd422f         CALL 2F42             
  7D8A  2a6fc5         LD HL,(C56F)          
  7D8D  2269c5         LD (C569),HL          
  7D90  1819           JR 7DAB               

L04_7D92:      ; mode polaire : paramètre θ, départ θMin ; vient de 04:5B5E, 04:771F, 04:77E0
  7D92  210000         LD HL,0000            
  7D95  226fc5         LD (C56F),HL          
  7D98  21c5c6         LD HL,C6C5            
  7D9B  e7             RST 20                
  7D9C  cd4232         CALL 3242             
  7D9F  182a           JR 7DCB               

L04_7DA1:      ; mode paramétrique : paramètre t, départ tMin ; vient de 04:5B58, 04:759C, 04:7684
  7DA1  2122c7         LD HL,C722            
  7DA4  e7             RST 20                
  7DA5  210000         LD HL,0000            
  7DA8  226fc5         LD (C56F),HL          
L04_7DAB:      ; vient de 04:7D90
  7DAB  cd5432         CALL 3254             
  7DAE  181b           JR 7DCB               

L04_7DB0:      ; mode fonction : paramètre x, départ xMin ; début du tracé d'une équation : colonne 0 ; vient de 04:7345, 04:7536
  7DB0  af             XOR A                 
  7DB1  326fc5         LD (C56F),A           
  7DB4  2a5dc5         LD HL,(C55D)          
  7DB7  e7             RST 20                
  7DB8  cd1e7c         CALL 7C1E             
  7DBB  eb             EX DE,HL              
  7DBC  fdcb025e       BIT 3,(IY+2)          ; plotflags/grfmodeflags
  7DC0  cc9a11         CALL Z,119A           ; _MOVFROP1
  7DC3  cd1300         CALL 0013             
  7DC6  200d           JR NZ,7DD5            
  7DC8  cd5a32         CALL 325A             
L04_7DCB:      ; vient de 00:3656, 04:639F, 04:7294, 04:7D9F, 04:7DAE
  7DCB  cd5e3d         CALL 3D5E             
L04_7DCE:      ; range A et HL, trois octets, en C820h ; vient de 00:2FF0, 04:43E8, 04:4C50
  7DCE  3220c8         LD (C820),A           
  7DD1  2221c8         LD (C821),HL          
  7DD4  c9             RET                   

L04_7DD5:      ; vient de 04:7DC6
  7DD5  2a1ec8         LD HL,(C81E)          
  7DD8  cd2522         CALL 2225             ; _RAM_PAGE_7
  7DDB  7e             LD A,(HL)             
  7DDC  32aac0         LD (C0AA),A           ; _OP4
  7DDF  2283d2         LD (D283),HL          
  7DE2  cd0248         CALL 4802             
  7DE5  cd1c37         CALL 371C             
  7DE8  cd981f         CALL 1F98             
L04_7DEB:      ; utilisée seulement par `_PDspGrph` ; vient de 04:7D71
  7DEB  cd0248         CALL 4802             
  7DEE  cd1835         CALL 3518             ; _ABS_MOVFROP1_SET_D
  7DF1  c9             RET                   

L04_7DF2:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:61F6, 04:725A
  7DF2  cd2112         CALL 1221             ; _OP1SET0
  7DF5  cd3c32         CALL 323C             
  7DF8  181d           JR 7E17               

L04_7DFA:      ; début du tracé : adresses des données des variables x et y gardées en C814h et C81Ah ; vient de 04:61FE, 04:757C, 04:76FD, 04:7864, 04:79C6
  7DFA  cd2112         CALL 1221             ; _OP1SET0
  7DFD  cd5a32         CALL 325A             
  7E00  2a83d2         LD HL,(D283)          
  7E03  2212c8         LD (C812),HL          
  7E06  cd2522         CALL 2225             ; _RAM_PAGE_7
  7E09  3600           LD (HL),00            
  7E0B  cd5e3d         CALL 3D5E             
  7E0E  cdf447         CALL 47F4             
L04_7E11:      ; vient de 04:4362, 04:4439, 04:45AF, 04:7316
  7E11  cd2112         CALL 1221             ; _OP1SET0
  7E14  cd4e32         CALL 324E             
L04_7E17:      ; vient de 04:7DF8
  7E17  2a83d2         LD HL,(D283)          
  7E1A  2218c8         LD (C818),HL          
  7E1D  cd2522         CALL 2225             ; _RAM_PAGE_7
  7E20  3600           LD (HL),00            
  7E22  cd5e3d         CALL 3D5E             
  7E25  c3fb47         JP 47FB               

L04_7E28:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:7700
  7E28  cd4832         CALL 3248             
  7E2B  cd2522         CALL 2225             ; _RAM_PAGE_7
  7E2E  2a83d2         LD HL,(D283)          
  7E31  221ec8         LD (C81E),HL          
  7E34  3600           LD (HL),00            
  7E36  c9             RET                   

L04_7E37:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:7214, 04:721A
  7E37  0609           LD B,09               
L04_7E39:      ; remet à zéro le bit 6 du premier octet de B nombres à partir de HL ; vient de 04:7206, 04:720E, 04:7222, 04:722A, 04:7232
  7E39  110a00         LD DE,000A            
L04_7E3C:      ; vient de 04:7E3F
  7E3C  cbb6           RES 6,(HL)            
  7E3E  19             ADD HL,DE             
  7E3F  10fb           DJNZ 7E3C             
  7E41  c9             RET                   

L04_7E42:      ; partie de l'écran graphe et dessin (contexte 04:4CB6h) ; vient de 04:75F2, 04:7605, 04:76C0, 04:794F, 04:797B
  7E42  cde647         CALL 47E6             
  7E45  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
  7E48  c9             RET                   

L04_7E49:      ; installe le contexte 04:7E77h : confirmation d'une remise à zéro (« Are you sure? ») ; vient de 00:3F7A
  7E49  21777e         LD HL,7E77            
  7E4C  1808           JR 7E56               

L04_7E4E:      ; installe le contexte 04:7E84h : confirmation d'une remise à zéro ; vient de 00:3F80
  7E4E  21847e         LD HL,7E84            
  7E51  1803           JR 7E56               

L04_7E53:      ; installe le contexte 04:7E91h : confirmation d'une remise à zéro ; vient de 00:3F86
  7E53  21917e         LD HL,7E91            
L04_7E56:      ; vient de 04:7E4C, 04:7E51
  7E56  cddc07         CALL 07DC             
  7E59  3e6d           LD A,6D               
  7E5B  cd7a3c         CALL 3C7A             
  7E5E  3e00           LD A,00               
  7E60  323dd1         LD (D13D),A           
  7E63  cd803c         CALL 3C80             
  7E66  210304         LD HL,0403            
  7E69  220fc0         LD (C00F),HL          ; _curRow
  7E6C  212c25         LD HL,252C            
  7E6F  cdd03d         CALL 3DD0             ; _puts
  7E72  fdcb0ce6       SET 4,(IY+12)         ; curLock (curflags)
  7E76  c9             RET                   

; descripteur de contexte : 6 routines puis 1 octet
  7E77  dw 7EA3h        ; L04_7EA3
  7E79  dw 2DC2h        ; L00_2DC2
  7E7B  dw 7E9Eh        ; L04_7E9E
  7E7D  dw 7EA2h        ; L04_7EA2
  7E7F  dw 7F2Bh        ; L04_7F2B
  7E81  dw 7EA2h        ; L04_7EA2
  7E83  db 0Ah

; descripteur de contexte : 6 routines puis 1 octet
  7E84  dw 7ED7h        ; L04_7ED7
  7E86  dw 2DC2h        ; L00_2DC2
  7E88  dw 7E9Eh        ; L04_7E9E
  7E8A  dw 7EA2h        ; L04_7EA2
  7E8C  dw 7F2Bh        ; L04_7F2B
  7E8E  dw 7EA2h        ; L04_7EA2
  7E90  db 0Ah

; descripteur de contexte : 6 routines puis 1 octet
  7E91  dw 7F19h        ; L04_7F19
  7E93  dw 2DC2h        ; L00_2DC2
  7E95  dw 7E9Eh        ; L04_7E9E
  7E97  dw 7EA2h        ; L04_7EA2
  7E99  dw 7F2Bh        ; L04_7F2B
  7E9B  dw 7EA2h        ; L04_7EA2
  7E9D  db 0Ah

L04_7E9E:      ; met à 0 le bit 4 de (IY+12h) : shiftAlpha
  7E9E  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
L04_7EA2:
  7EA2  c9             RET                   

L04_7EA3:      ; affiche « Mem cleared »
  7EA3  fec0           CP C0                 
  7EA5  c2287f         JP NZ,7F28            
  7EA8  cdaa0d         CALL 0DAA             
  7EAB  fb             EI                    
  7EAC  cdc82d         CALL 2DC8             
  7EAF  cdcc00         CALL 00CC             
  7EB2  e1             POP HL                
  7EB3  e1             POP HL                
  7EB4  e1             POP HL                
  7EB5  cdbd7e         CALL 7EBD             
  7EB8  212326         LD HL,2623            
  7EBB  1849           JR 7F06               

L04_7EBD:      ; vient de 04:7EB5, 04:7F00
  7EBD  cdee3d         CALL 3DEE             ; _clrScrn
  7EC0  cdee3a         CALL 3AEE             
  7EC3  214c09         LD HL,094C            
  7EC6  cdc105         CALL 05C1             
  7EC9  cdbc30         CALL 30BC             
  7ECC  fdcb0cee       SET 5,(IY+12)         ; curflags
  7ED0  210305         LD HL,0503            
  7ED3  220fc0         LD (C00F),HL          ; _curRow
  7ED6  c9             RET                   

L04_7ED7:      ; affiche « Defaults set »
  7ED7  fec0           CP C0                 
  7ED9  204d           JR NZ,7F28            
  7EDB  cdcd65         CALL 65CD             
  7EDE  cdfe3c         CALL 3CFE             
  7EE1  97             SUB A                 
  7EE2  fd770a         LD (IY+10),A          
  7EE5  3eff           LD A,FF               
  7EE7  3248d1         LD (D148),A           
  7EEA  fdcb0886       RES 0,(IY+8)          
  7EEE  fdcb0096       RES 2,(IY+0)          ; trigdeg (trigflags)
  7EF2  cdce2d         CALL 2DCE             
  7EF5  0600           LD B,00               
  7EF7  cdb234         CALL 34B2             
  7EFA  cdd42d         CALL 2DD4             
  7EFD  e1             POP HL                
  7EFE  e1             POP HL                
  7EFF  e1             POP HL                
  7F00  cdbd7e         CALL 7EBD             
  7F03  216225         LD HL,2562            
L04_7F06:      ; vient de 04:7EBB
  7F06  cdd03d         CALL 3DD0             ; _puts
  7F09  cd363e         CALL 3E36             ; _runindicoff
  7F0C  cdbc3c         CALL 3CBC             
  7F0F  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  7F13  cd3c3e         CALL 3E3C             
  7F16  c3630d         JP 0D63               

L04_7F19:      ; partie de l'écran confirmation d'une remise à zéro (contexte 04:7E91h)
  7F19  fec0           CP C0                 
  7F1B  200b           JR NZ,7F28            
  7F1D  0625           LD B,25               
  7F1F  21e5c3         LD HL,C3E5            
  7F22  cd4112         CALL 1241             
  7F25  c3330d         JP 0D33               

L04_7F28:      ; vient de 04:7EA5, 04:7ED9, 04:7F1B
  7F28  fe9c           CP 9C                 
  7F2A  c0             RET NZ                
L04_7F2B:      ; touche QUIT : pile du processeur remise à C1D6h, retour à l'écran de calcul ; reprise après une erreur, filets posés en 09:5315, 09:4A18
  7F2B  c36e05         JP 056E               

  7F2E  ds 210, FFh            ; remplissage

