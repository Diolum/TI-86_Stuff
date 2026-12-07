; TI-86, ROM prototype 1.6 avec chargeur flash : page 0A (fichier 28000 a 2BFFF)
; adresses CPU : 4000h à 7FFFh quand le port 5 vaut 0Ah
; code atteint par le parcours, code non atteint (marqué), et données typées : chaque octet de la page est classé

L0A_4000:      ; vient de 00:301A
  4000  cd9411         CALL 1194             ; _MOV10TOOP2
  4003  182e           JR 4033               

_INTGR:      ; vient de 00:3A0A, 0A:5377, 0A:6476
  4005  cd7c14         CALL 147C             
  4008  c8             RET Z                 
  4009  3a89c0         LD A,(C089)           ; _OP1
  400C  f5             PUSH AF               
  400D  cf             RST 08                
  400E  cd3f42         CALL 423F             ; _FRAC
  4011  cd5c17         CALL 175C             
  4014  f1             POP AF                
  4015  e680           AND 80                
  4017  2010           JR NZ,4029            
  4019  c9             RET                   

L0A_401A:      ; vient de 0A:53DE, 0A:5405, 0A:5517
  401A  cd2842         CALL 4228             
  401D  181d           JR 403C               

L0A_401F:      ; vient de 0A:4D3D, 0A:4EFB, 0A:4F0F
  401F  cd1742         CALL 4217             
  4022  1818           JR 403C               

L0A_4024:      ; vient de 00:3020
  4024  cd9411         CALL 1194             ; _MOV10TOOP2
  4027  1803           JR 402C               

_MINUS1:      ; 6 références
  4029  cdef11         CALL 11EF             ; _OP2SET1
_FPSUB:      ; 6 références
  402C  2194c0         LD HL,C094            ; adresse de _OP2
  402F  7e             LD A,(HL)             
  4030  ee80           XOR 80                
  4032  77             LD (HL),A             
_FPADD:      ; vient de 00:3FC2, 0A:4003
  4033  fdcb0eb6       RES 6,(IY+14)         
  4037  cd4050         CALL 5040             
  403A  1804           JR 4040               

L0A_403C:      ; 7 références
  403C  fdcb0ef6       SET 6,(IY+14)         
L0A_4040:      ; vient de 0A:403A
  4040  3a97c0         LD A,(C097)           ; _OP2M
  4043  b7             OR A                  
  4044  cae30f         JP Z,0FE3             
  4047  3a8cc0         LD A,(C08C)           ; _OP1M
  404A  b7             OR A                  
  404B  ca1e11         JP Z,111E             ; _OP2TOOP1
  404E  cd0017         CALL 1700             
  4051  3045           JR NC,4098            
  4053  19             ADD HL,DE             
  4054  ed538ac0       LD (C08A),DE          ; _OP1EXPM
  4058  eb             EX DE,HL              
  4059  b7             OR A                  
  405A  ed52           SBC HL,DE             
  405C  7c             LD A,H                
  405D  b7             OR A                  
  405E  c21e11         JP NZ,111E            ; _OP2TOOP1
  4061  7d             LD A,L                
  4062  fe10           CP 10                 
  4064  d21e11         JP NC,111E            ; _OP2TOOP1
  4067  47             LD B,A                
L0A_4068:      ; vient de 0A:406E
  4068  218cc0         LD HL,C08C            ; adresse de _OP1M
  406B  cd6c12         CALL 126C             
  406E  10f8           DJNZ 4068             
  4070  3a94c0         LD A,(C094)           ; _OP2
  4073  e680           AND 80                
  4075  4f             LD C,A                
  4076  3a89c0         LD A,(C089)           ; _OP1
  4079  e680           AND 80                
  407B  a9             XOR C                 
  407C  79             LD A,C                
  407D  3289c0         LD (C089),A           ; _OP1
  4080  2839           JR Z,40BB             
  4082  cdb113         CALL 13B1             
  4085  3054           JR NC,40DB            
  4087  cd3313         CALL 1333             
  408A  cdb913         CALL 13B9             
  408D  3a89c0         LD A,(C089)           ; _OP1
  4090  ee80           XOR 80                
  4092  3289c0         LD (C089),A           ; _OP1
  4095  c3de40         JP 40DE               

L0A_4098:      ; vient de 0A:4051
  4098  2810           JR Z,40AA             
  409A  7c             LD A,H                
  409B  b7             OR A                  
  409C  c0             RET NZ                
  409D  7d             LD A,L                
  409E  fe10           CP 10                 
  40A0  d0             RET NC                
  40A1  47             LD B,A                
L0A_40A2:      ; vient de 0A:40A8
  40A2  2197c0         LD HL,C097            ; adresse de _OP2M
  40A5  cd6c12         CALL 126C             
  40A8  10f8           DJNZ 40A2             
L0A_40AA:      ; vient de 0A:4098
  40AA  3a89c0         LD A,(C089)           ; _OP1
  40AD  e680           AND 80                
  40AF  3289c0         LD (C089),A           ; _OP1
  40B2  4f             LD C,A                
  40B3  3a94c0         LD A,(C094)           ; _OP2
  40B6  e680           AND 80                
  40B8  a9             XOR C                 
  40B9  2015           JR NZ,40D0            
L0A_40BB:      ; vient de 0A:4080
  40BB  cd3b13         CALL 133B             
  40BE  3006           JR NC,40C6            
  40C0  cd9112         CALL 1291             
  40C3  cd0716         CALL 1607             
L0A_40C6:      ; vient de 0A:40BE
  40C6  fdcb0e76       BIT 6,(IY+14)         
  40CA  ca3f19         JP Z,193F             
  40CD  c34c46         JP 464C               

L0A_40D0:      ; vient de 0A:40B9
  40D0  cdb913         CALL 13B9             
  40D3  3009           JR NC,40DE            
  40D5  cd3b13         CALL 133B             
  40D8  cdb113         CALL 13B1             
L0A_40DB:      ; vient de 0A:4085
  40DB  cd1e11         CALL 111E             ; _OP2TOOP1
L0A_40DE:      ; vient de 0A:4095, 0A:40D3
  40DE  fdcb0e76       BIT 6,(IY+14)         
  40E2  ca1619         JP Z,1916             
  40E5  c34c46         JP 464C               

L0A_40E8:      ; multiplie OP1 par π/180 (degrés vers radians) ; vient de 0A:40F9, 0A:4972
  40E8  3e05           LD A,05               
  40EA  1801           JR 40ED               

L0A_40EC:      ; multiplie OP1 par 180/π (radians vers degrés) ; vient de 0A:4102, 0A:4F23
  40EC  af             XOR A                 
L0A_40ED:      ; vient de 0A:40EA, 0A:4560, 0A:4643, 0A:46F1
  40ED  cdfd14         CALL 14FD             
L0A_40F0:      ; 7 références
  40F0  fdcb0ef6       SET 6,(IY+14)         
  40F4  1827           JR 411D               

L0A_40F6:      ; vient de 00:3830
  40F6  cd4050         CALL 5040             
  40F9  cde840         CALL 40E8             
L0A_40FC:
  40FC  c33f19         JP 193F               

L0A_40FF:      ; vient de 00:382A
  40FF  cd4050         CALL 5040             
  4102  cdec40         CALL 40EC             
  4105  c33f19         JP 193F               

  4108  cd1541         CALL 4115             ; _FPSQUARE
  410B  1809           JR 4116               

_TIMESPT5:      ; 6 références
  410D  21571b         LD HL,1B57            
  4110  cd9411         CALL 1194             ; _MOV10TOOP2
  4113  1801           JR 4116               

_FPSQUARE:      ; vient de 00:3998, 0A:4108, 0A:4FAA, 0A:51AF
  4115  cf             RST 08                
_FPMULT:      ; vient de 00:3FBC, 0A:410B, 0A:4113
  4116  fdcb0eb6       RES 6,(IY+14)         
  411A  cd4050         CALL 5040             
L0A_411D:      ; vient de 0A:40F4
  411D  3a8cc0         LD A,(C08C)           ; _OP1M
  4120  b7             OR A                  
  4121  c8             RET Z                 
  4122  3a97c0         LD A,(C097)           ; _OP2M
  4125  b7             OR A                  
  4126  ca1e11         JP Z,111E             ; _OP2TOOP1
  4129  cd7242         CALL 4272             
  412C  ed538ac0       LD (C08A),DE          ; _OP1EXPM
L0A_4130:      ; vient de 0A:4A2E
  4130  cd3612         CALL 1236             ; _ZEROOP3
  4133  0608           LD B,08               
  4135  219fc0         LD HL,C09F            ; adresse de _OP3
L0A_4138:      ; vient de 0A:413C
  4138  2b             DEC HL                
  4139  be             CP (HL)               
  413A  200c           JR NZ,4148            
  413C  10fa           DJNZ 4138             
L0A_413E:      ; vient de 0A:41E1
  413E  21a1c0         LD HL,C0A1            ; adresse de _OP3EXPL
  4141  cd6c12         CALL 126C             
  4144  ed67           RRD                   
  4146  e1             POP HL                
  4147  2b             DEC HL                
L0A_4148:      ; vient de 0A:413A
  4148  e5             PUSH HL               
  4149  c5             PUSH BC               
  414A  7e             LD A,(HL)             
  414B  4f             LD C,A                
  414C  e60f           AND 0F                
  414E  283f           JR Z,418F             
  4150  47             LD B,A                
L0A_4151:      ; vient de 0A:418D
  4151  11a9c0         LD DE,C0A9            ; adresse de _OP3EXT
  4154  2a92c0         LD HL,(C092)          ; _OP1+9
  4157  1a             LD A,(DE)             
  4158  84             ADD A,H               
  4159  27             DAA                   
  415A  12             LD (DE),A             
  415B  1b             DEC DE                
  415C  1a             LD A,(DE)             
  415D  8d             ADC A,L               
  415E  27             DAA                   
  415F  12             LD (DE),A             
  4160  1b             DEC DE                
  4161  2a90c0         LD HL,(C090)          ; _OP1+7
  4164  1a             LD A,(DE)             
  4165  8c             ADC A,H               
  4166  27             DAA                   
  4167  12             LD (DE),A             
  4168  1b             DEC DE                
  4169  1a             LD A,(DE)             
  416A  8d             ADC A,L               
  416B  27             DAA                   
  416C  12             LD (DE),A             
  416D  1b             DEC DE                
  416E  2a8ec0         LD HL,(C08E)          ; _OP1+5
  4171  1a             LD A,(DE)             
  4172  8c             ADC A,H               
  4173  27             DAA                   
  4174  12             LD (DE),A             
  4175  1b             DEC DE                
  4176  1a             LD A,(DE)             
  4177  8d             ADC A,L               
  4178  27             DAA                   
  4179  12             LD (DE),A             
  417A  1b             DEC DE                
  417B  2a8cc0         LD HL,(C08C)          ; _OP1M
  417E  1a             LD A,(DE)             
  417F  8c             ADC A,H               
  4180  27             DAA                   
  4181  12             LD (DE),A             
  4182  1b             DEC DE                
  4183  1a             LD A,(DE)             
  4184  8d             ADC A,L               
  4185  27             DAA                   
  4186  12             LD (DE),A             
  4187  d28d41         JP NC,418D            
  418A  1b             DEC DE                
  418B  eb             EX DE,HL              
  418C  34             INC (HL)              
L0A_418D:      ; vient de 0A:4187
  418D  10c2           DJNZ 4151             
L0A_418F:      ; vient de 0A:414E
  418F  21a1c0         LD HL,C0A1            ; adresse de _OP3EXPL
  4192  cd6c12         CALL 126C             
  4195  ed67           RRD                   
  4197  79             LD A,C                
  4198  1f             RRA                   
  4199  1f             RRA                   
  419A  1f             RRA                   
  419B  1f             RRA                   
  419C  e60f           AND 0F                
  419E  283f           JR Z,41DF             
  41A0  47             LD B,A                
L0A_41A1:      ; vient de 0A:41DD
  41A1  11a9c0         LD DE,C0A9            ; adresse de _OP3EXT
  41A4  2a92c0         LD HL,(C092)          ; _OP1+9
  41A7  1a             LD A,(DE)             
  41A8  84             ADD A,H               
  41A9  27             DAA                   
  41AA  12             LD (DE),A             
  41AB  1b             DEC DE                
  41AC  1a             LD A,(DE)             
  41AD  8d             ADC A,L               
  41AE  27             DAA                   
  41AF  12             LD (DE),A             
  41B0  1b             DEC DE                
  41B1  2a90c0         LD HL,(C090)          ; _OP1+7
  41B4  1a             LD A,(DE)             
  41B5  8c             ADC A,H               
  41B6  27             DAA                   
  41B7  12             LD (DE),A             
  41B8  1b             DEC DE                
  41B9  1a             LD A,(DE)             
  41BA  8d             ADC A,L               
  41BB  27             DAA                   
  41BC  12             LD (DE),A             
  41BD  1b             DEC DE                
  41BE  2a8ec0         LD HL,(C08E)          ; _OP1+5
  41C1  1a             LD A,(DE)             
  41C2  8c             ADC A,H               
  41C3  27             DAA                   
  41C4  12             LD (DE),A             
  41C5  1b             DEC DE                
  41C6  1a             LD A,(DE)             
  41C7  8d             ADC A,L               
  41C8  27             DAA                   
  41C9  12             LD (DE),A             
  41CA  1b             DEC DE                
  41CB  2a8cc0         LD HL,(C08C)          ; _OP1M
  41CE  1a             LD A,(DE)             
  41CF  8c             ADC A,H               
  41D0  27             DAA                   
  41D1  12             LD (DE),A             
  41D2  1b             DEC DE                
  41D3  1a             LD A,(DE)             
  41D4  8d             ADC A,L               
  41D5  27             DAA                   
  41D6  12             LD (DE),A             
  41D7  d2dd41         JP NC,41DD            
  41DA  1b             DEC DE                
  41DB  eb             EX DE,HL              
  41DC  34             INC (HL)              
L0A_41DD:      ; vient de 0A:41D7
  41DD  10c2           DJNZ 41A1             
L0A_41DF:      ; vient de 0A:419E
  41DF  c1             POP BC                
  41E0  05             DEC B                 
  41E1  c23e41         JP NZ,413E            
  41E4  e1             POP HL                
  41E5  3aa1c0         LD A,(C0A1)           ; _OP3EXPL
  41E8  a7             AND A                 
  41E9  280b           JR Z,41F6             
  41EB  21a1c0         LD HL,C0A1            ; adresse de _OP3EXPL
  41EE  cd6c12         CALL 126C             
  41F1  ed67           RRD                   
  41F3  cd0716         CALL 1607             
L0A_41F6:      ; vient de 0A:41E9
  41F6  cd7011         CALL 1170             
  41F9  fdcb0e76       BIT 6,(IY+14)         
  41FD  c0             RET NZ                
  41FE  c33f19         JP 193F               

L0A_4201:      ; vient de 0A:4822
  4201  e1             POP HL                
L0A_4202:      ; vient de 0A:4828, 0A:4831
  4202  e1             POP HL                
  4203  c31619         JP 1916               

L0A_4206:      ; vient de 0A:4AD9
  4206  3ab5c0         LD A,(C0B5)           ; _OP5
  4209  b7             OR A                  
  420A  fc0716         CALL M,1607           
L0A_420D:      ; vient de 0A:443A, 0A:4AED
  420D  af             XOR A                 
  420E  3289c0         LD (C089),A           ; _OP1
  4211  c31619         JP 1916               

L0A_4214:      ; vient de 00:3986
  4214  cd2842         CALL 4228             
L0A_4217:      ; 8 références
  4217  3a8cc0         LD A,(C08C)           ; _OP1M
  421A  b7             OR A                  
  421B  3a89c0         LD A,(C089)           ; _OP1
  421E  2002           JR NZ,4222            
  4220  f680           OR 80                 
L0A_4222:      ; vient de 0A:421E
  4222  ee80           XOR 80                
  4224  3289c0         LD (C089),A           ; _OP1
  4227  c9             RET                   

L0A_4228:      ; vient de 00:39D4, 0A:401A, 0A:4214
  4228  3a97c0         LD A,(C097)           ; _OP2M
  422B  b7             OR A                  
  422C  3a94c0         LD A,(C094)           ; _OP2
  422F  2002           JR NZ,4233            
  4231  f680           OR 80                 
L0A_4233:      ; vient de 0A:422F
  4233  ee80           XOR 80                
  4235  3294c0         LD (C094),A           ; _OP2
  4238  c9             RET                   

L0A_4239:      ; vient de 0A:4C4D, 0A:4C68, 0A:4F58, 0A:4FE5
  4239  e680           AND 80                
  423B  3289c0         LD (C089),A           ; _OP1
  423E  c9             RET                   

_FRAC:      ; vient de 00:3A04, 0A:400E, 0A:6BEF, 0A:6ECC, 0A:6F04
  423F  cd6014         CALL 1460             
  4242  c8             RET Z                 
  4243  af             XOR A                 
  4244  3293c0         LD (C093),A           ; _OP1EXT
L0A_4247:
  4247  cd6516         CALL 1665             
  424A  d8             RET C                 
  424B  2045           JR NZ,4292            
  424D  7d             LD A,L                
  424E  fe0f           CP 0F                 
  4250  380a           JR C,425C             
  4252  183e           JR 4292               

L0A_4254:      ; vient de 0A:4262
  4254  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  4257  fefc           CP FC                 
  4259  da1619         JP C,1916             
L0A_425C:      ; vient de 0A:4250
  425C  cd8b12         CALL 128B             
  425F  cdff15         CALL 15FF             
  4262  18f0           JR 4254               

L0A_4264:      ; vient de 00:35CC, 0A:42B2
  4264  3a96c0         LD A,(C096)           ; _OP2EXPL
  4267  ee07           XOR 07                
  4269  57             LD D,A                
  426A  3a95c0         LD A,(C095)           ; _OP2EXPM
  426D  2f             CPL                   
  426E  5f             LD E,A                
  426F  13             INC DE                
  4270  1804           JR 4276               

L0A_4272:      ; vient de 0A:4129
  4272  ed5b95c0       LD DE,(C095)          ; _OP2EXPM
L0A_4276:      ; vient de 0A:4270
  4276  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  4279  7c             LD A,H                
  427A  e60f           AND 0F                
  427C  67             LD H,A                
  427D  19             ADD HL,DE             
  427E  3011           JR NC,4291            
  4280  1100f4         LD DE,F400            
  4283  19             ADD HL,DE             
  4284  da900e         JP C,0E90             
  4287  eb             EX DE,HL              
  4288  3a94c0         LD A,(C094)           ; _OP2
  428B  2189c0         LD HL,C089            ; adresse de _OP1
  428E  ae             XOR (HL)              
  428F  77             LD (HL),A             
  4290  c9             RET                   

L0A_4291:      ; vient de 0A:427E
  4291  c1             POP BC                
L0A_4292:      ; vient de 0A:424B, 0A:4252
  4292  c32112         JP 1221               ; _OP1SET0

L0A_4295:      ; vient de 0A:4E62, 0A:53AC, 0A:5424, 0A:5531
  4295  fdcb0ef6       SET 6,(IY+14)         
  4299  180b           JR 42A6               

_FPRECIP:      ; vient de 00:39F8, 0A:4C84, 0A:5050, 0A:50A2, 0A:50F1
  429B  cf             RST 08                
  429C  cdc711         CALL 11C7             ; _op1set1
_FPDIV:      ; 11 références
  429F  fdcb0eb6       RES 6,(IY+14)         
  42A3  cd4050         CALL 5040             
L0A_42A6:      ; vient de 0A:4299
  42A6  3a97c0         LD A,(C097)           ; _OP2M
  42A9  b7             OR A                  
  42AA  ca940e         JP Z,0E94             
  42AD  3a8cc0         LD A,(C08C)           ; _OP1M
  42B0  a7             AND A                 
  42B1  c8             RET Z                 
  42B2  cd6442         CALL 4264             
  42B5  329fc0         LD (C09F),A           ; _OP3
  42B8  ed53a0c0       LD (C0A0),DE          ; _OP3EXPM
  42BC  af             XOR A                 
  42BD  328bc0         LD (C08B),A           ; _OP1EXPL
  42C0  060f           LD B,0F               
  42C2  fdcb0e76       BIT 6,(IY+14)         
  42C6  2802           JR Z,42CA             
  42C8  0610           LD B,10               
L0A_42CA:      ; vient de 0A:42C6
  42CA  21a2c0         LD HL,C0A2            ; adresse de _OP3M
  42CD  e5             PUSH HL               
  42CE  4f             LD C,A                
  42CF  219ec0         LD HL,C09E            ; adresse de _OP2EXT
  42D2  1193c0         LD DE,C093            ; adresse de _OP1EXT
  42D5  cdcc13         CALL 13CC             
  42D8  3018           JR NC,42F2            
  42DA  2aa0c0         LD HL,(C0A0)          ; _OP3EXPM
  42DD  2b             DEC HL                
  42DE  22a0c0         LD (C0A0),HL          ; _OP3EXPM
  42E1  0e00           LD C,00               
L0A_42E3:      ; vient de 0A:434B, 0A:4356
  42E3  219ec0         LD HL,C09E            ; adresse de _OP2EXT
  42E6  1193c0         LD DE,C093            ; adresse de _OP1EXT
  42E9  cd5713         CALL 1357             
  42EC  cd9d12         CALL 129D             
  42EF  77             LD (HL),A             
  42F0  1801           JR 42F3               

L0A_42F2:      ; vient de 0A:42D8, 0A:4329, 0A:432F
  42F2  0c             INC C                 
L0A_42F3:      ; vient de 0A:42F0
  42F3  1193c0         LD DE,C093            ; adresse de _OP1EXT
  42F6  2a9dc0         LD HL,(C09D)          ; _OP2+9
  42F9  1a             LD A,(DE)             
  42FA  94             SUB H                 
  42FB  27             DAA                   
  42FC  12             LD (DE),A             
  42FD  1b             DEC DE                
  42FE  1a             LD A,(DE)             
  42FF  9d             SBC A,L               
  4300  27             DAA                   
  4301  12             LD (DE),A             
  4302  1b             DEC DE                
  4303  2a9bc0         LD HL,(C09B)          ; _OP2+7
  4306  1a             LD A,(DE)             
  4307  9c             SBC A,H               
  4308  27             DAA                   
  4309  12             LD (DE),A             
  430A  1b             DEC DE                
  430B  1a             LD A,(DE)             
  430C  9d             SBC A,L               
  430D  27             DAA                   
  430E  12             LD (DE),A             
  430F  1b             DEC DE                
  4310  2a99c0         LD HL,(C099)          ; _OP2+5
  4313  1a             LD A,(DE)             
  4314  9c             SBC A,H               
  4315  27             DAA                   
  4316  12             LD (DE),A             
  4317  1b             DEC DE                
  4318  1a             LD A,(DE)             
  4319  9d             SBC A,L               
  431A  27             DAA                   
  431B  12             LD (DE),A             
  431C  1b             DEC DE                
  431D  2a97c0         LD HL,(C097)          ; _OP2M
  4320  1a             LD A,(DE)             
  4321  9c             SBC A,H               
  4322  27             DAA                   
  4323  12             LD (DE),A             
  4324  1b             DEC DE                
  4325  1a             LD A,(DE)             
  4326  9d             SBC A,L               
  4327  27             DAA                   
  4328  12             LD (DE),A             
  4329  d2f242         JP NC,42F2            
  432C  1b             DEC DE                
  432D  eb             EX DE,HL              
  432E  35             DEC (HL)              
  432F  f2f242         JP P,42F2             
  4332  fdcb0e76       BIT 6,(IY+14)         
  4336  2806           JR Z,433E             
  4338  cb40           BIT 0,B               
  433A  2806           JR Z,4342             
  433C  180f           JR 434D               

L0A_433E:      ; vient de 0A:4336
  433E  cb40           BIT 0,B               
  4340  280b           JR Z,434D             
L0A_4342:      ; vient de 0A:433A
  4342  79             LD A,C                
  4343  87             ADD A,A               
  4344  87             ADD A,A               
  4345  87             ADD A,A               
  4346  87             ADD A,A               
  4347  4f             LD C,A                
  4348  05             DEC B                 
  4349  280d           JR Z,4358             
  434B  1896           JR 42E3               

L0A_434D:      ; vient de 0A:433C, 0A:4340
  434D  e1             POP HL                
  434E  71             LD (HL),C             
  434F  05             DEC B                 
  4350  2808           JR Z,435A             
  4352  23             INC HL                
  4353  e5             PUSH HL               
  4354  0e00           LD C,00               
  4356  188b           JR 42E3               

L0A_4358:      ; vient de 0A:4349
  4358  e1             POP HL                
  4359  71             LD (HL),C             
L0A_435A:      ; vient de 0A:4350
  435A  cde910         CALL 10E9             ; _OP3TOOP1
  435D  fdcb0e76       BIT 6,(IY+14)         
  4361  ca1619         JP Z,1916             
  4364  c34c46         JP 464C               

L0A_4367:      ; vient de 0A:4D46
  4367  fdcb0ef6       SET 6,(IY+14)         
  436B  cddf15         CALL 15DF             
L0A_436E:      ; vient de 0A:4376
  436E  c29c0e         JP NZ,0E9C            
  4371  180c           JR 437F               

_SQROOT:      ; vient de 00:3992, 0A:4FCB, 0A:51F8
  4373  cddf15         CALL 15DF             
  4376  20f6           JR NZ,436E            
_SQROOTP:      ; vient de 00:37A6
  4378  fdcb0eb6       RES 6,(IY+14)         
  437C  cd4050         CALL 5040             
L0A_437F:      ; vient de 0A:4371
  437F  cd6014         CALL 1460             
  4382  c8             RET Z                 
  4383  cd3612         CALL 1236             ; _ZEROOP3
  4386  ed4b8ac0       LD BC,(C08A)          ; _OP1EXPM
  438A  af             XOR A                 
  438B  218bc0         LD HL,C08B            ; adresse de _OP1EXPL
  438E  cb38           SRL B                 
  4390  cb19           RR C                  
  4392  ed43a0c0       LD (C0A0),BC          ; _OP3EXPM
  4396  dc9d12         CALL C,129D           
  4399  77             LD (HL),A             
  439A  cd3112         CALL 1231             ; _ZEROOP2
  439D  11a2c0         LD DE,C0A2            ; adresse de _OP3M
  43A0  3e10           LD A,10               
  43A2  3294c0         LD (C094),A           ; _OP2
  43A5  0e00           LD C,00               
  43A7  2197c0         LD HL,C097            ; adresse de _OP2M
  43AA  d5             PUSH DE               
L0A_43AB:      ; vient de 0A:4405
  43AB  e5             PUSH HL               
  43AC  0601           LD B,01               
  43AE  cd1e13         CALL 131E             
L0A_43B1:      ; vient de 0A:43C4
  43B1  219dc0         LD HL,C09D            ; adresse de _OP2+9
  43B4  1192c0         LD DE,C092            ; adresse de _OP1+9
  43B7  cdcc13         CALL 13CC             
  43BA  380b           JR C,43C7             
  43BC  0c             INC C                 
  43BD  e1             POP HL                
  43BE  e5             PUSH HL               
  43BF  0602           LD B,02               
  43C1  cd1e13         CALL 131E             
  43C4  c3b143         JP 43B1               

L0A_43C7:      ; vient de 0A:43BA
  43C7  2194c0         LD HL,C094            ; adresse de _OP2
  43CA  35             DEC (HL)              
  43CB  283a           JR Z,4407             
  43CD  79             LD A,C                
  43CE  cb46           BIT 0,(HL)            
  43D0  c45012         CALL NZ,1250          
  43D3  c1             POP BC                
  43D4  d1             POP DE                
  43D5  12             LD (DE),A             
  43D6  cb46           BIT 0,(HL)            
  43D8  2003           JR NZ,43DD            
  43DA  03             INC BC                
  43DB  13             INC DE                
  43DC  af             XOR A                 
L0A_43DD:      ; vient de 0A:43D8
  43DD  d5             PUSH DE               
  43DE  c5             PUSH BC               
  43DF  4f             LD C,A                
  43E0  219dc0         LD HL,C09D            ; adresse de _OP2+9
  43E3  1192c0         LD DE,C092            ; adresse de _OP1+9
  43E6  b7             OR A                  
  43E7  cd5713         CALL 1357             
  43EA  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  43ED  cd8b12         CALL 128B             
  43F0  ed6f           RLD                   
  43F2  c5             PUSH BC               
  43F3  cd5811         CALL 1158             
  43F6  c1             POP BC                
  43F7  219dc0         LD HL,C09D            ; adresse de _OP2+9
  43FA  54             LD D,H                
  43FB  5d             LD E,L                
  43FC  cd5d13         CALL 135D             
  43FF  3600           LD (HL),00            
  4401  3001           JR NC,4404            
  4403  34             INC (HL)              
L0A_4404:      ; vient de 0A:4401
  4404  e1             POP HL                
  4405  18a4           JR 43AB               

L0A_4407:      ; vient de 0A:43CB
  4407  f1             POP AF                
  4408  e1             POP HL                
  4409  71             LD (HL),C             
  440A  3a89c0         LD A,(C089)           ; _OP1
  440D  cde910         CALL 10E9             ; _OP3TOOP1
  4410  3289c0         LD (C089),A           ; _OP1
  4413  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  4416  c67e           ADD A,7E              
  4418  328bc0         LD (C08B),A           ; _OP1EXPL
  441B  cddf15         CALL 15DF             
  441E  2815           JR Z,4435             
  4420  fdcb0e76       BIT 6,(IY+14)         
  4424  2003           JR NZ,4429            
  4426  cd1619         CALL 1916             
L0A_4429:      ; vient de 0A:4424
  4429  cf             RST 08                
  442A  cd2112         CALL 1221             ; _OP1SET0
  442D  3e01           LD A,01               
  442F  3294c0         LD (C094),A           ; _OP2
  4432  c3f10f         JP 0FF1               

L0A_4435:      ; vient de 0A:441E
  4435  fdcb0e76       BIT 6,(IY+14)         
  4439  c0             RET NZ                
  443A  c30d42         JP 420D               

L0A_443D:      ; vient de 00:3806
  443D  cd5944         CALL 4459             ; _RNDGUARD
  4440  cd4914         CALL 1449             
  4443  cd5944         CALL 4459             ; _RNDGUARD
L0A_4446:      ; vient de 0A:4457
  4446  cd4914         CALL 1449             
  4449  c3f10f         JP 0FF1               

L0A_444C:      ; vient de 00:3710
  444C  d5             PUSH DE               
  444D  cd7544         CALL 4475             
  4450  cd4914         CALL 1449             
  4453  d1             POP DE                
  4454  cd7544         CALL 4475             
  4457  18ed           JR 4446               

_RNDGUARD:      ; 7 références
  4459  160b           LD D,0B               
L0A_445B:      ; vient de 0A:50BD
  445B  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  445E  e5             PUSH HL               
  445F  2100fc         LD HL,FC00            
  4462  228ac0         LD (C08A),HL          ; _OP1EXPM
  4465  cd7544         CALL 4475             
  4468  c1             POP BC                
  4469  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  446C  7e             LD A,(HL)             
  446D  71             LD (HL),C             
  446E  23             INC HL                
  446F  70             LD (HL),B             
  4470  b7             OR A                  
  4471  c8             RET Z                 
  4472  c30716         JP 1607               

L0A_4475:      ; arrondit OP1 à D décimales ; vient de 00:370A, 0A:444D, 0A:4454, 0A:4465
  4475  cd6516         CALL 1665             
  4478  3011           JR NC,448B            
  447A  fefb           CP FB                 
  447C  c22112         JP NZ,1221            ; _OP1SET0
  447F  7a             LD A,D                
  4480  3c             INC A                 
  4481  85             ADD A,L               
  4482  d22112         JP NC,1221            ; _OP1SET0
  4485  2f             CPL                   
  4486  e60f           AND 0F                
  4488  3d             DEC A                 
  4489  1806           JR 4491               

L0A_448B:      ; vient de 0A:4478
  448B  c0             RET NZ                
  448C  3e0d           LD A,0D               
  448E  92             SUB D                 
  448F  95             SUB L                 
  4490  d8             RET C                 
L0A_4491:      ; vient de 0A:4489
  4491  cb3f           SRL A                 
  4493  2192c0         LD HL,C092            ; adresse de _OP1+9
  4496  2807           JR Z,449F             
  4498  47             LD B,A                
L0A_4499:      ; vient de 0A:449D
  4499  7e             LD A,(HL)             
  449A  3600           LD (HL),00            
  449C  2b             DEC HL                
  449D  10fa           DJNZ 4499             
L0A_449F:      ; vient de 0A:4496
  449F  300e           JR NC,44AF            
  44A1  7e             LD A,(HL)             
  44A2  47             LD B,A                
  44A3  e6f0           AND F0                
  44A5  77             LD (HL),A             
  44A6  78             LD A,B                
  44A7  e60f           AND 0F                
  44A9  fe05           CP 05                 
  44AB  0610           LD B,10               
  44AD  1804           JR 44B3               

L0A_44AF:      ; vient de 0A:449F
  44AF  fe50           CP 50                 
  44B1  0601           LD B,01               
L0A_44B3:      ; vient de 0A:44AD
  44B3  3827           JR C,44DC             
  44B5  3a89c0         LD A,(C089)           ; _OP1
  44B8  f5             PUSH AF               
  44B9  af             XOR A                 
  44BA  3289c0         LD (C089),A           ; _OP1
  44BD  ed5b8ac0       LD DE,(C08A)          ; _OP1EXPM
  44C1  78             LD A,B                
  44C2  cd2713         CALL 1327             
  44C5  f1             POP AF                
  44C6  e680           AND 80                
  44C8  3289c0         LD (C089),A           ; _OP1
  44CB  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  44CE  ed538ac0       LD (C08A),DE          ; _OP1EXPM
  44D2  ba             CP D                  
  44D3  c8             RET Z                 
  44D4  218cc0         LD HL,C08C            ; adresse de _OP1M
  44D7  3610           LD (HL),10            
  44D9  c30716         JP 1607               

L0A_44DC:      ; vient de 0A:44B3
  44DC  cd6014         CALL 1460             
  44DF  c2e30f         JP NZ,0FE3            
  44E2  c32112         JP 1221               ; _OP1SET0

_LNX:      ; vient de 00:39DA, 0A:4F61, 0A:4FE1, 0A:51F2
  44E5  cddf15         CALL 15DF             
  44E8  280e           JR Z,44F8             
L0A_44EA:      ; vient de 0A:4505
  44EA  c39c0e         JP 0E9C               

_LNXP:      ; vient de 00:375E
  44ED  cddf15         CALL 15DF             
  44F0  2806           JR Z,44F8             
  44F2  cd1c12         CALL 121C             ; _OP2SET0
  44F5  c3523a         JP 3A52               

L0A_44F8:      ; vient de 0A:44E8, 0A:44F0
  44F8  0e02           LD C,02               
  44FA  180b           JR 4507               

_LOGXP:      ; vient de 00:3752
  44FC  0e00           LD C,00               
  44FE  1807           JR 4507               

_LOGX:      ; vient de 00:39E0, 0A:53A3
  4500  0e00           LD C,00               
L0A_4502:      ; vient de 0A:53C9
  4502  cddf15         CALL 15DF             
  4505  20e3           JR NZ,44EA            
L0A_4507:      ; vient de 0A:44FA, 0A:44FE, 0A:5128
  4507  cd4050         CALL 5040             
  450A  cd6014         CALL 1460             
  450D  ca9c0e         JP Z,0E9C             
  4510  cddf15         CALL 15DF             
  4513  2806           JR Z,451B             
  4515  cd1c12         CALL 121C             ; _OP2SET0
  4518  c3583a         JP 3A58               

L0A_451B:      ; logarithme : branche 2 atanh((x-1)/(x+1)) quand 0,9 < x < 2 ; vient de 0A:4513
  451B  c5             PUSH BC               
  451C  cd0617         CALL 1706             
  451F  304c           JR NC,456D            
  4521  cd7e10         CALL 107E             ; _OP1TOOP4
  4524  cd2940         CALL 4029             ; _MINUS1
  4527  cd1017         CALL 1710             
  452A  3807           JR C,4533             
  452C  203c           JR NZ,456A            
  452E  cddf15         CALL 15DF             
  4531  2037           JR NZ,456A            
L0A_4533:      ; vient de 0A:452A
  4533  cdaa10         CALL 10AA             ; _OP1TOOP3
  4536  cde411         CALL 11E4             ; _OP2SET2
  4539  f7             RST 30                
  453A  cf             RST 08                
  453B  cde910         CALL 10E9             ; _OP3TOOP1
  453E  cd9f42         CALL 429F             ; _FPDIV
  4541  cdef11         CALL 11EF             ; _OP2SET1
  4544  3a89c0         LD A,(C089)           ; _OP1
  4547  f5             PUSH AF               
  4548  cdff15         CALL 15FF             
  454B  3e80           LD A,80               
  454D  cdc24d         CALL 4DC2             
  4550  cd6117         CALL 1761             
  4553  f1             POP AF                
  4554  c1             POP BC                
  4555  e680           AND 80                
  4557  3289c0         LD (C089),A           ; _OP1
  455A  cb49           BIT 1,C               
  455C  c0             RET NZ                
  455D  c5             PUSH BC               
  455E  3e03           LD A,03               
  4560  cded40         CALL 40ED             
  4563  c1             POP BC                
  4564  cb41           BIT 0,C               
  4566  c0             RET NZ                
  4567  c33f19         JP 193F               

L0A_456A:      ; vient de 0A:452C, 0A:4531
  456A  cddf10         CALL 10DF             ; _OP4TOOP1
L0A_456D:      ; vient de 0A:451F
  456D  cd3112         CALL 1231             ; _ZEROOP2
  4570  329fc0         LD (C09F),A           ; _OP3
  4573  cdba14         CALL 14BA             
  4576  cae045         JP Z,45E0             
L0A_4579:      ; vient de 0A:459C
  4579  cd4751         CALL 5147             
  457C  1803           JR 4581               

L0A_457E:      ; vient de 0A:458A
  457E  cd2b13         CALL 132B             
L0A_4581:      ; vient de 0A:457C
  4581  3a9fc0         LD A,(C09F)           ; _OP3
  4584  cdc412         CALL 12C4             
  4587  cd5113         CALL 1351             
  458A  d27e45         JP NC,457E            
  458D  cdbe14         CALL 14BE             
  4590  2849           JR Z,45DB             
  4592  cdc613         CALL 13C6             
  4595  219fc0         LD HL,C09F            ; adresse de _OP3
  4598  7e             LD A,(HL)             
  4599  34             INC (HL)              
  459A  e608           AND 08                
  459C  28db           JR Z,4579             
  459E  11a5c0         LD DE,C0A5            ; adresse de _OP3+6
  45A1  af             XOR A                 
  45A2  12             LD (DE),A             
  45A3  2193c0         LD HL,C093            ; adresse de _OP1EXT
  45A6  cde413         CALL 13E4             
L0A_45A9:      ; vient de 0A:45D9
  45A9  13             INC DE                
  45AA  1a             LD A,(DE)             
  45AB  cd4812         CALL 1248             
  45AE  280c           JR Z,45BC             
  45B0  d5             PUSH DE               
  45B1  cd4651         CALL 5146             
L0A_45B4:      ; vient de 0A:45B8
  45B4  cd2b13         CALL 132B             
  45B7  0d             DEC C                 
  45B8  c2b445         JP NZ,45B4            
  45BB  d1             POP DE                
L0A_45BC:      ; vient de 0A:45AE
  45BC  219fc0         LD HL,C09F            ; adresse de _OP3
  45BF  34             INC (HL)              
  45C0  cb66           BIT 4,(HL)            
  45C2  2025           JR NZ,45E9            
  45C4  1a             LD A,(DE)             
  45C5  e60f           AND 0F                
  45C7  280c           JR Z,45D5             
  45C9  d5             PUSH DE               
  45CA  cd4651         CALL 5146             
L0A_45CD:      ; vient de 0A:45D1
  45CD  cd2b13         CALL 132B             
  45D0  0d             DEC C                 
  45D1  c2cd45         JP NZ,45CD            
  45D4  d1             POP DE                
L0A_45D5:      ; vient de 0A:45C7
  45D5  219fc0         LD HL,C09F            ; adresse de _OP3
  45D8  34             INC (HL)              
  45D9  18ce           JR 45A9               

L0A_45DB:      ; vient de 0A:4590
  45DB  cd2b13         CALL 132B             
  45DE  1809           JR 45E9               

L0A_45E0:      ; vient de 0A:4576
  45E0  cd6516         CALL 1665             
  45E3  3004           JR NC,45E9            
  45E5  2b             DEC HL                
  45E6  228ac0         LD (C08A),HL          ; _OP1EXPM
L0A_45E9:      ; vient de 0A:45C2, 0A:45DE, 0A:45E3
  45E9  cd6516         CALL 1665             
  45EC  300d           JR NC,45FB            
  45EE  3e80           LD A,80               
  45F0  3289c0         LD (C089),A           ; _OP1
  45F3  cd0716         CALL 1607             
  45F6  cd5011         CALL 1150             
  45F9  180a           JR 4605               

L0A_45FB:      ; vient de 0A:45EC
  45FB  af             XOR A                 
  45FC  3289c0         LD (C089),A           ; _OP1
  45FF  cd2712         CALL 1227             ; _ZEROOP1M
  4602  cdb913         CALL 13B9             
L0A_4605:      ; vient de 0A:45F9
  4605  cd7215         CALL 1572             
  4608  1102fc         LD DE,FC02            
  460B  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  460E  b7             OR A                  
  460F  2013           JR NZ,4624            
  4611  1b             DEC DE                
  4612  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  4615  e6f0           AND F0                
  4617  2011           JR NZ,462A            
  4619  1b             DEC DE                
  461A  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  461D  e60f           AND 0F                
  461F  200c           JR NZ,462D            
  4621  1b             DEC DE                
  4622  180c           JR 4630               

L0A_4624:      ; vient de 0A:460F
  4624  218bc0         LD HL,C08B            ; adresse de _OP1EXPL
  4627  cd6412         CALL 1264             
L0A_462A:      ; vient de 0A:4617
  462A  cd6012         CALL 1260             
L0A_462D:      ; vient de 0A:461F
  462D  cd6012         CALL 1260             
L0A_4630:      ; vient de 0A:4622
  4630  ed538ac0       LD (C08A),DE          ; _OP1EXPM
  4634  c1             POP BC                
  4635  cb41           BIT 0,C               
  4637  2013           JR NZ,464C            
  4639  c5             PUSH BC               
  463A  cd1619         CALL 1916             
  463D  c1             POP BC                
  463E  cb49           BIT 1,C               
  4640  c8             RET Z                 
  4641  3e06           LD A,06               
  4643  cded40         CALL 40ED             
  4646  c33f19         JP 193F               

L0A_4649:      ; vient de 0A:4E5B, 0A:4EE6
  4649  cdea15         CALL 15EA             
L0A_464C:      ; 9 références
  464C  0e11           LD C,11               
L0A_464E:      ; vient de 0A:465D
  464E  3a8cc0         LD A,(C08C)           ; _OP1M
  4651  e6f0           AND F0                
  4653  c0             RET NZ                
  4654  0d             DEC C                 
  4655  2809           JR Z,4660             
  4657  cd9d12         CALL 129D             
  465A  cdff15         CALL 15FF             
  465D  30ef           JR NC,464E            
  465F  c9             RET                   

L0A_4660:      ; vient de 0A:4655
  4660  c32112         JP 1221               ; _OP1SET0

; Logarithmes décimaux : log(2), puis log(1 + 10^-k) pour k de 1 à 15 ; 16 chiffres BCD, sans exposant
  4663  db 30h,10h,29h,99h,56h,63h,98h,12h   ; log(2) : 3010299956639812
  466B  db 04h,13h,92h,68h,51h,58h,22h,50h   ; log(1 + 10^-1) : 0413926851582250
  4673  db 00h,43h,21h,37h,37h,82h,64h,26h   ; log(1 + 10^-2) : 0043213737826426
  467B  db 00h,04h,34h,07h,74h,79h,31h,86h   ; log(1 + 10^-3) : 0004340774793186
  4683  db 00h,00h,43h,42h,72h,76h,86h,27h   ; log(1 + 10^-4) : 0000434272768627
  468B  db 00h,00h,04h,34h,29h,23h,10h,45h   ; log(1 + 10^-5) : 0000043429231045
  4693  db 00h,00h,00h,43h,42h,94h,26h,48h   ; log(1 + 10^-6) : 0000004342942648
  469B  db 00h,00h,00h,04h,34h,29h,44h,60h   ; log(1 + 10^-7) : 0000000434294460
  46A3  db 00h,00h,00h,00h,43h,42h,94h,48h   ; log(1 + 10^-8) : 0000000043429448
  46AB  db 00h,00h,00h,00h,04h,34h,29h,45h   ; log(1 + 10^-9) : 0000000004342945
  46B3  db 00h,00h,00h,00h,00h,43h,42h,94h   ; log(1 + 10^-10) : 0000000000434294
  46BB  db 00h,00h,00h,00h,00h,04h,34h,29h   ; log(1 + 10^-11) : 0000000000043429
  46C3  db 00h,00h,00h,00h,00h,00h,43h,43h   ; log(1 + 10^-12) : 0000000000004343
  46CB  db 00h,00h,00h,00h,00h,00h,04h,34h   ; log(1 + 10^-13) : 0000000000000434
  46D3  db 00h,00h,00h,00h,00h,00h,00h,43h   ; log(1 + 10^-14) : 0000000000000043
  46DB  db 00h,00h,00h,00h,00h,00h,00h,04h   ; log(1 + 10^-15) : 0000000000000004

L0A_46E3:      ; vient de 0A:46FE, 0A:470A
  46E3  cddf15         CALL 15DF             
  46E6  c22112         JP NZ,1221            ; _OP1SET0
  46E9  c3900e         JP 0E90               

_ETOX:      ; vient de 00:39F2, 0A:4C6B, 0A:4C81
  46EC  cd4050         CALL 5040             
  46EF  3e03           LD A,03               
  46F1  cded40         CALL 40ED             
  46F4  1803           JR 46F9               

_TENX:      ; vient de 00:3758
  46F6  cd4050         CALL 5040             
L0A_46F9:      ; vient de 0A:46F4, 0A:513E, 0A:553C
  46F9  cd6516         CALL 1665             
  46FC  3854           JR C,4752             
  46FE  20e3           JR NZ,46E3            
  4700  110000         LD DE,0000            
  4703  ed538ac0       LD (C08A),DE          ; _OP1EXPM
  4707  7d             LD A,L                
  4708  fe03           CP 03                 
  470A  30d7           JR NC,46E3            
  470C  47             LD B,A                
  470D  cd9d12         CALL 129D             
  4710  ed6f           RLD                   
  4712  78             LD A,B                
  4713  b7             OR A                  
  4714  2814           JR Z,472A             
  4716  7e             LD A,(HL)             
  4717  cd9d12         CALL 129D             
  471A  ed6f           RLD                   
  471C  cb40           BIT 0,B               
  471E  200a           JR NZ,472A            
  4720  7e             LD A,(HL)             
  4721  cd9d12         CALL 129D             
  4724  ed6f           RLD                   
  4726  2b             DEC HL                
  4727  ed6f           RLD                   
  4729  23             INC HL                
L0A_472A:      ; vient de 0A:4714, 0A:471E
  472A  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  472D  0e00           LD C,00               
  472F  cd4812         CALL 1248             
  4732  2807           JR Z,473B             
  4734  47             LD B,A                
  4735  af             XOR A                 
L0A_4736:      ; vient de 0A:4739
  4736  c60a           ADD A,0A              
  4738  05             DEC B                 
  4739  20fb           JR NZ,4736            
L0A_473B:      ; vient de 0A:4732
  473B  47             LD B,A                
  473C  7e             LD A,(HL)             
  473D  e60f           AND 0F                
  473F  80             ADD A,B               
  4740  1600           LD D,00               
  4742  2b             DEC HL                
  4743  46             LD B,(HL)             
L0A_4744:      ; vient de 0A:474A, 0A:474D
  4744  05             DEC B                 
  4745  fa4f47         JP M,474F             
  4748  c664           ADD A,64              
  474A  30f8           JR NC,4744            
  474C  14             INC D                 
  474D  18f5           JR 4744               

L0A_474F:      ; vient de 0A:4745
  474F  5f             LD E,A                
  4750  1818           JR 476A               

L0A_4752:      ; vient de 0A:46FC
  4752  fefb           CP FB                 
  4754  c2c711         JP NZ,11C7            ; _op1set1
  4757  7d             LD A,L                
  4758  2f             CPL                   
  4759  5f             LD E,A                
  475A  fe0f           CP 0F                 
  475C  d2c711         JP NC,11C7            ; _op1set1
  475F  d5             PUSH DE               
  4760  cdc412         CALL 12C4             
  4763  cd7011         CALL 1170             
  4766  c1             POP BC                
  4767  110000         LD DE,0000            
L0A_476A:      ; vient de 0A:4750
  476A  3efc           LD A,FC               
  476C  82             ADD A,D               
  476D  57             LD D,A                
  476E  ed538ac0       LD (C08A),DE          ; _OP1EXPM
  4772  cdea15         CALL 15EA             
  4775  e680           AND 80                
  4777  281d           JR Z,4796             
  4779  7a             LD A,D                
  477A  ee07           XOR 07                
  477C  57             LD D,A                
  477D  7b             LD A,E                
  477E  2f             CPL                   
  477F  5f             LD E,A                
  4780  ed538ac0       LD (C08A),DE          ; _OP1EXPM
  4784  cdbe14         CALL 14BE             
  4787  2005           JR NZ,478E            
  4789  cd0716         CALL 1607             
  478C  1808           JR 4796               

L0A_478E:      ; vient de 0A:4787
  478E  cf             RST 08                
  478F  cd2712         CALL 1227             ; _ZEROOP1M
  4792  4f             LD C,A                
  4793  cdb913         CALL 13B9             
L0A_4796:      ; vient de 0A:4777, 0A:478C
  4796  79             LD A,C                
  4797  329fc0         LD (C09F),A           ; _OP3
  479A  21adc0         LD HL,C0AD            ; adresse de _OP4M
  479D  cd0112         CALL 1201             
  47A0  47             LD B,A                
  47A1  21adc0         LD HL,C0AD            ; adresse de _OP4M
  47A4  cb39           SRL C                 
  47A6  09             ADD HL,BC             
L0A_47A7:      ; vient de 0A:47D3
  47A7  e5             PUSH HL               
  47A8  af             XOR A                 
L0A_47A9:      ; vient de 0A:47D8
  47A9  4f             LD C,A                
  47AA  1197c0         LD DE,C097            ; adresse de _OP2M
  47AD  cd4a51         CALL 514A             
  47B0  1808           JR 47BA               

L0A_47B2:      ; vient de 0A:47BD
  47B2  0c             INC C                 
  47B3  79             LD A,C                
  47B4  e60f           AND 0F                
  47B6  fe09           CP 09                 
  47B8  2809           JR Z,47C3             
L0A_47BA:      ; vient de 0A:47B0
  47BA  cdb913         CALL 13B9             
  47BD  d2b247         JP NC,47B2            
  47C0  cd3b13         CALL 133B             
L0A_47C3:      ; vient de 0A:47B8
  47C3  219fc0         LD HL,C09F            ; adresse de _OP3
  47C6  7e             LD A,(HL)             
  47C7  fe0f           CP 0F                 
  47C9  2832           JR Z,47FD             
  47CB  34             INC (HL)              
  47CC  e601           AND 01                
  47CE  2805           JR Z,47D5             
  47D0  e1             POP HL                
  47D1  71             LD (HL),C             
  47D2  23             INC HL                
  47D3  18d2           JR 47A7               

L0A_47D5:      ; vient de 0A:47CE
  47D5  cd4f12         CALL 124F             
  47D8  18cf           JR 47A9               

L0A_47DA:      ; vient de 0A:47EA, 0A:481F, 0A:482E
  47DA  c8             RET Z                 
  47DB  f5             PUSH AF               
  47DC  c5             PUSH BC               
  47DD  79             LD A,C                
  47DE  cdc412         CALL 12C4             
  47E1  cd5113         CALL 1351             
  47E4  3807           JR C,47ED             
  47E6  c1             POP BC                
  47E7  f1             POP AF                
  47E8  b7             OR A                  
  47E9  3d             DEC A                 
  47EA  c3da47         JP 47DA               

L0A_47ED:      ; vient de 0A:47E4
  47ED  e1             POP HL                
  47EE  e1             POP HL                
  47EF  cd0716         CALL 1607             
  47F2  218cc0         LD HL,C08C            ; adresse de _OP1M
  47F5  cdeb11         CALL 11EB             
  47F8  23             INC HL                
  47F9  3600           LD (HL),00            
  47FB  37             SCF                   
  47FC  c9             RET                   

L0A_47FD:      ; vient de 0A:47C9
  47FD  e1             POP HL                
  47FE  71             LD (HL),C             
  47FF  218cc0         LD HL,C08C            ; adresse de _OP1M
  4802  cdeb11         CALL 11EB             
  4805  1193c0         LD DE,C093            ; adresse de _OP1EXT
  4808  21b4c0         LD HL,C0B4            ; adresse de _OP4EXT
  480B  010300         LD BC,0003            
  480E  edb8           LDDR                  
  4810  7e             LD A,(HL)             
  4811  e60f           AND 0F                
  4813  12             LD (DE),A             
  4814  0e00           LD C,00               
  4816  21adc0         LD HL,C0AD            ; adresse de _OP4M
L0A_4819:      ; vient de 0A:4837
  4819  e5             PUSH HL               
  481A  7e             LD A,(HL)             
  481B  f5             PUSH AF               
  481C  cd4812         CALL 1248             
  481F  cdda47         CALL 47DA             
  4822  da0142         JP C,4201             
  4825  f1             POP AF                
  4826  cb59           BIT 3,C               
  4828  c20242         JP NZ,4202            
  482B  0c             INC C                 
  482C  e60f           AND 0F                
  482E  cdda47         CALL 47DA             
  4831  da0242         JP C,4202             
  4834  e1             POP HL                
  4835  0c             INC C                 
  4836  23             INC HL                
  4837  18e0           JR 4819               

L0A_4839:      ; sinus et cosinus en radians quel que soit le mode (code 81h), pour SinR ; vient de 00:39AA
  4839  3e81           LD A,81               
  483B  1812           JR 484F               

_SIN:      ; vient de 00:376A, 0A:4FEE
  483D  3e01           LD A,01               
  483F  1806           JR 4847               

_COS:      ; vient de 00:3776
  4841  3e02           LD A,02               
  4843  1802           JR 4847               

_TAN:      ; vient de 00:3782
  4845  3e04           LD A,04               
L0A_4847:      ; vient de 0A:483F, 0A:4843
  4847  fdcb0056       BIT 2,(IY+0)          ; trigdeg (trigflags)
  484B  2002           JR NZ,484F            
  484D  f680           OR 80                 
L0A_484F:      ; vient de 0A:483B, 0A:484B
  484F  32aac0         LD (C0AA),A           ; _OP4
  4852  cd4050         CALL 5040             
  4855  cd3612         CALL 1236             ; _ZEROOP3
  4858  cd6516         CALL 1665             
  485B  dad248         JP C,48D2             
  485E  c29c0e         JP NZ,0E9C            
  4861  7d             LD A,L                
  4862  fe0c           CP 0C                 
  4864  d29c0e         JP NC,0E9C            
  4867  3aaac0         LD A,(C0AA)           ; _OP4
  486A  e680           AND 80                
  486C  280a           JR Z,4878             
  486E  215615         LD HL,1556            
  4871  cd7811         CALL 1178             
  4874  0600           LD B,00               
  4876  180c           JR 4884               

L0A_4878:      ; vient de 0A:486C
  4878  7d             LD A,L                
  4879  fe02           CP 02                 
  487B  3855           JR C,48D2             
  487D  3e36           LD A,36               
  487F  32a2c0         LD (C0A2),A           ; _OP3M
  4882  0602           LD B,02               
L0A_4884:      ; vient de 0A:4876
  4884  0e00           LD C,00               
L0A_4886:      ; vient de 0A:4889, 0A:488C, 0A:48A0
  4886  cd1214         CALL 1412             
  4889  30fb           JR NC,4886            
  488B  0d             DEC C                 
  488C  f28648         JP P,4886             
  488F  cda813         CALL 13A8             
  4892  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  4895  b8             CP B                  
  4896  280a           JR Z,48A2             
  4898  3d             DEC A                 
  4899  328ac0         LD (C08A),A           ; _OP1EXPM
  489C  cd8b12         CALL 128B             
  489F  4f             LD C,A                
  48A0  18e4           JR 4886               

L0A_48A2:      ; vient de 0A:4896
  48A2  3aaac0         LD A,(C0AA)           ; _OP4
  48A5  e680           AND 80                
  48A7  280d           JR Z,48B6             
  48A9  cd4311         CALL 1143             
  48AC  216315         LD HL,1563            
  48AF  cdfd13         CALL 13FD             
  48B2  381e           JR C,48D2             
  48B4  180e           JR 48C4               

L0A_48B6:      ; vient de 0A:48A7
  48B6  3a8cc0         LD A,(C08C)           ; _OP1M
  48B9  fe18           CP 18                 
  48BB  3815           JR C,48D2             
  48BD  2005           JR NZ,48C4            
  48BF  cdbf14         CALL 14BF             
  48C2  280e           JR Z,48D2             
L0A_48C4:      ; vient de 0A:48B4, 0A:48BD
  48C4  cd0914         CALL 1409             
  48C7  cd6811         CALL 1168             
  48CA  3a89c0         LD A,(C089)           ; _OP1
  48CD  ee80           XOR 80                
  48CF  3289c0         LD (C089),A           ; _OP1
L0A_48D2:      ; vient de 0A:485B, 0A:487B, 0A:48B2, 0A:48BB, 0A:48C2
  48D2  cd4c46         CALL 464C             
  48D5  cdea15         CALL 15EA             
  48D8  e680           AND 80                
  48DA  2802           JR Z,48DE             
  48DC  3e03           LD A,03               
L0A_48DE:      ; vient de 0A:48DA
  48DE  f5             PUSH AF               
  48DF  cd6014         CALL 1460             
  48E2  ca7549         JP Z,4975             
  48E5  cd3612         CALL 1236             ; _ZEROOP3
  48E8  3aaac0         LD A,(C0AA)           ; _OP4
  48EB  e680           AND 80                
  48ED  2810           JR Z,48FF             
  48EF  216b15         LD HL,156B            
  48F2  cd7811         CALL 1178             
  48F5  cd6516         CALL 1665             
  48F8  da2f49         JP C,492F             
  48FB  0e00           LD C,00               
  48FD  1815           JR 4914               

L0A_48FF:      ; vient de 0A:48ED
  48FF  cd0617         CALL 1706             
  4902  3e90           LD A,90               
  4904  32a2c0         LD (C0A2),A           ; _OP3M
  4907  385c           JR C,4965             
  4909  0e00           LD C,00               
  490B  2807           JR Z,4914             
  490D  cdff15         CALL 15FF             
  4910  cd8b12         CALL 128B             
  4913  4f             LD C,A                
L0A_4914:      ; vient de 0A:48FD, 0A:490B
  4914  cd1214         CALL 1412             
  4917  3009           JR NC,4922            
  4919  0d             DEC C                 
  491A  f22249         JP P,4922             
  491D  cda813         CALL 13A8             
  4920  1806           JR 4928               

L0A_4922:      ; vient de 0A:4917, 0A:491A
  4922  f1             POP AF                
  4923  ee01           XOR 01                
  4925  f608           OR 08                 
  4927  f5             PUSH AF               
L0A_4928:      ; vient de 0A:4920
  4928  3aaac0         LD A,(C0AA)           ; _OP4
  492B  e680           AND 80                
  492D  2823           JR Z,4952             
L0A_492F:      ; vient de 0A:48F8
  492F  cd4c46         CALL 464C             
  4932  3a8cc0         LD A,(C08C)           ; _OP1M
  4935  b7             OR A                  
  4936  283d           JR Z,4975             
  4938  cd1017         CALL 1710             
  493B  3838           JR C,4975             
  493D  201a           JR NZ,4959            
  493F  cd4311         CALL 1143             
  4942  216a15         LD HL,156A            
  4945  cdfd13         CALL 13FD             
  4948  381b           JR C,4965             
  494A  cd6912         CALL 1269             
  494D  cd0716         CALL 1607             
  4950  1807           JR 4959               

L0A_4952:      ; vient de 0A:492D
  4952  3a8cc0         LD A,(C08C)           ; _OP1M
  4955  fe45           CP 45                 
  4957  380c           JR C,4965             
L0A_4959:      ; vient de 0A:493D, 0A:4950
  4959  cdbe13         CALL 13BE             
  495C  cd6811         CALL 1168             
  495F  eda0           LDI                   
  4961  f1             POP AF                
  4962  ee08           XOR 08                
  4964  f5             PUSH AF               
L0A_4965:      ; vient de 0A:4907, 0A:4948, 0A:4957
  4965  cd4c46         CALL 464C             
  4968  cd4050         CALL 5040             
  496B  3aaac0         LD A,(C0AA)           ; _OP4
  496E  e680           AND 80                
  4970  2003           JR NZ,4975            
  4972  cde840         CALL 40E8             
L0A_4975:      ; vient de 0A:48E2, 0A:4936, 0A:493B, 0A:4970
  4975  21a2c0         LD HL,C0A2            ; adresse de _OP3M
  4978  cdeb11         CALL 11EB             
  497B  3e02           LD A,02               
  497D  32a3c0         LD (C0A3),A           ; _OP3+4
  4980  cdbe13         CALL 13BE             
  4983  c1             POP BC                
  4984  3802           JR C,4988             
  4986  cbf0           SET 6,B               
L0A_4988:      ; vient de 0A:4984
  4988  78             LD A,B                
L0A_4989:      ; cœur commun des fonctions trigonométriques et hyperboliques : rotations décimales sur la table 4B26h ; vient de 0A:4C43
  4989  32b5c0         LD (C0B5),A           ; _OP5
  498C  cd6014         CALL 1460             
  498F  200c           JR NZ,499D            
L0A_4991:      ; vient de 0A:49A0
  4991  cdef11         CALL 11EF             ; _OP2SET1
  4994  cd3f19         CALL 193F             
  4997  cd4914         CALL 1449             
  499A  c3f04a         JP 4AF0               

L0A_499D:      ; vient de 0A:498F
  499D  cdae4c         CALL 4CAE             
  49A0  38ef           JR C,4991             
  49A2  47             LD B,A                
  49A3  af             XOR A                 
L0A_49A4:      ; vient de 0A:49E0
  49A4  23             INC HL                
  49A5  c5             PUSH BC               
  49A6  e5             PUSH HL               
  49A7  f5             PUSH AF               
  49A8  1197c0         LD DE,C097            ; adresse de _OP2M
  49AB  cd5f51         CALL 515F             
  49AE  cdc912         CALL 12C9             
  49B1  f1             POP AF                
  49B2  0601           LD B,01               
  49B4  e6f0           AND F0                
L0A_49B6:      ; vient de 0A:49D3
  49B6  4f             LD C,A                
  49B7  b7             OR A                  
  49B8  fac749         JP M,49C7             
L0A_49BB:      ; vient de 0A:49C2
  49BB  cdc613         CALL 13C6             
  49BE  380d           JR C,49CD             
  49C0  0c             INC C                 
  49C1  04             INC B                 
  49C2  c3bb49         JP 49BB               

L0A_49C5:      ; vient de 0A:49CA
  49C5  0c             INC C                 
  49C6  04             INC B                 
L0A_49C7:      ; vient de 0A:49B8
  49C7  cd5113         CALL 1351             
  49CA  d2c549         JP NC,49C5            
L0A_49CD:      ; vient de 0A:49BE
  49CD  04             INC B                 
  49CE  79             LD A,C                
  49CF  ee80           XOR 80                
  49D1  cb40           BIT 0,B               
  49D3  28e1           JR Z,49B6             
  49D5  4f             LD C,A                
  49D6  3c             INC A                 
  49D7  e60f           AND 0F                
  49D9  e1             POP HL                
  49DA  77             LD (HL),A             
  49DB  79             LD A,C                
  49DC  c1             POP BC                
  49DD  04             INC B                 
  49DE  cb58           BIT 3,B               
  49E0  28c2           JR Z,49A4             
  49E2  b7             OR A                  
  49E3  fc5113         CALL M,1351           
  49E6  3ab6c0         LD A,(C0B6)           ; _OP5EXPM
  49E9  47             LD B,A                
  49EA  cd5351         CALL 5153             
  49ED  21b6c0         LD HL,C0B6            ; adresse de _OP5EXPM
  49F0  1802           JR 49F4               

L0A_49F2:      ; vient de 0A:4A01, 0A:4A10, 0A:4A28
  49F2  c1             POP BC                
  49F3  e1             POP HL                
L0A_49F4:      ; vient de 0A:49F0
  49F4  cb58           BIT 3,B               
  49F6  2032           JR NZ,4A2A            
  49F8  04             INC B                 
  49F9  23             INC HL                
  49FA  e5             PUSH HL               
  49FB  c5             PUSH BC               
  49FC  3e0b           LD A,0B               
  49FE  96             SUB (HL)              
  49FF  cb3f           SRL A                 
  4A01  28ef           JR Z,49F2             
  4A03  57             LD D,A                
  4A04  78             LD A,B                
  4A05  80             ADD A,B               
  4A06  5f             LD E,A                
  4A07  d5             PUSH DE               
L0A_4A08:      ; vient de 0A:4A16
  4A08  cdce12         CALL 12CE             
  4A0B  cd8813         CALL 1388             
  4A0E  d1             POP DE                
  4A0F  15             DEC D                 
  4A10  28e0           JR Z,49F2             
  4A12  7b             LD A,E                
  4A13  d5             PUSH DE               
  4A14  fe09           CP 09                 
  4A16  38f0           JR C,4A08             
  4A18  4a             LD C,D                
L0A_4A19:      ; vient de 0A:4A25
  4A19  cd9813         CALL 1398             
  4A1C  3006           JR NC,4A24            
  4A1E  eb             EX DE,HL              
  4A1F  3e01           LD A,01               
  4A21  cd1113         CALL 1311             
L0A_4A24:      ; vient de 0A:4A1C
  4A24  0d             DEC C                 
  4A25  20f2           JR NZ,4A19            
  4A27  d1             POP DE                
  4A28  18c8           JR 49F2               

L0A_4A2A:      ; vient de 0A:49F6
  4A2A  fdcb0ef6       SET 6,(IY+14)         
  4A2E  cd3041         CALL 4130             
  4A31  21b5c0         LD HL,C0B5            ; adresse de _OP5
  4A34  7e             LD A,(HL)             
  4A35  cb7f           BIT 7,A               
  4A37  2002           JR NZ,4A3B            
  4A39  f610           OR 10                 
L0A_4A3B:      ; vient de 0A:4A37
  4A3B  77             LD (HL),A             
  4A3C  23             INC HL                
  4A3D  4e             LD C,(HL)             
  4A3E  34             INC (HL)              
  4A3F  e640           AND 40                
  4A41  2805           JR Z,4A48             
  4A43  cdff15         CALL 15FF             
  4A46  1806           JR 4A4E               

L0A_4A48:      ; vient de 0A:4A41
  4A48  35             DEC (HL)              
  4A49  eb             EX DE,HL              
  4A4A  cd6912         CALL 1269             
  4A4D  eb             EX DE,HL              
L0A_4A4E:      ; vient de 0A:4A46
  4A4E  cdbf4c         CALL 4CBF             
  4A51  21b6c0         LD HL,C0B6            ; adresse de _OP5EXPM
L0A_4A54:      ; vient de 0A:4ACC, 0A:4AD6
  4A54  0c             INC C                 
  4A55  23             INC HL                
  4A56  46             LD B,(HL)             
  4A57  e5             PUSH HL               
  4A58  2194c0         LD HL,C094            ; adresse de _OP2
  4A5B  34             INC (HL)              
  4A5C  219fc0         LD HL,C09F            ; adresse de _OP3
  4A5F  34             INC (HL)              
  4A60  cb59           BIT 3,C               
  4A62  280f           JR Z,4A73             
  4A64  3ab5c0         LD A,(C0B5)           ; _OP5
  4A67  e620           AND 20                
  4A69  200a           JR NZ,4A75            
  4A6B  05             DEC B                 
  4A6C  f2754a         JP P,4A75             
  4A6F  e1             POP HL                
  4A70  c3d94a         JP 4AD9               

L0A_4A73:      ; rotations : compte arrondi au nombre pair inférieur, nombre de rotations du niveau ; vient de 0A:4A62
  4A73  cb80           RES 0,B               
L0A_4A75:      ; vient de 0A:4A69, 0A:4A6C
  4A75  c5             PUSH BC               
  4A76  78             LD A,B                
  4A77  b7             OR A                  
  4A78  284a           JR Z,4AC4             
  4A7A  3a9fc0         LD A,(C09F)           ; _OP3
  4A7D  4f             LD C,A                
L0A_4A7E:      ; vient de 0A:4AC2
  4A7E  c5             PUSH BC               
  4A7F  79             LD A,C                
  4A80  cd4311         CALL 1143             
  4A83  cdce12         CALL 12CE             
  4A86  3ab5c0         LD A,(C0B5)           ; _OP5
  4A89  e620           AND 20                
  4A8B  2026           JR NZ,4AB3            
  4A8D  cd5113         CALL 1351             
  4A90  d2b64a         JP NC,4AB6            
  4A93  cd6912         CALL 1269             
  4A96  cd0716         CALL 1607             
  4A99  218cc0         LD HL,C08C            ; adresse de _OP1M
  4A9C  3e10           LD A,10               
  4A9E  86             ADD A,(HL)            
  4A9F  77             LD (HL),A             
  4AA0  21b6c0         LD HL,C0B6            ; adresse de _OP5EXPM
  4AA3  35             DEC (HL)              
  4AA4  cdba12         CALL 12BA             
  4AA7  2194c0         LD HL,C094            ; adresse de _OP2
  4AAA  35             DEC (HL)              
  4AAB  219fc0         LD HL,C09F            ; adresse de _OP3
  4AAE  34             INC (HL)              
  4AAF  c1             POP BC                
  4AB0  4e             LD C,(HL)             
  4AB1  1807           JR 4ABA               

L0A_4AB3:      ; vient de 0A:4A8B
  4AB3  cdc613         CALL 13C6             
L0A_4AB6:      ; vient de 0A:4A90
  4AB6  cdba12         CALL 12BA             
  4AB9  c1             POP BC                
L0A_4ABA:      ; vient de 0A:4AB1
  4ABA  3ab5c0         LD A,(C0B5)           ; _OP5
  4ABD  e610           AND 10                
  4ABF  cd8d13         CALL 138D             
  4AC2  10ba           DJNZ 4A7E             
L0A_4AC4:      ; vient de 0A:4A78
  4AC4  c1             POP BC                
  4AC5  e1             POP HL                
  4AC6  cb59           BIT 3,C               
  4AC8  200f           JR NZ,4AD9            
  4ACA  7e             LD A,(HL)             
  4ACB  b8             CP B                  
  4ACC  c2544a         JP NZ,4A54            
  4ACF  11b5c0         LD DE,C0B5            ; adresse de _OP5
  4AD2  1a             LD A,(DE)             
  4AD3  ee30           XOR 30                
  4AD5  12             LD (DE),A             
  4AD6  c3544a         JP 4A54               

L0A_4AD9:      ; vient de 0A:4A70, 0A:4AC8
  4AD9  cd0642         CALL 4206             
  4ADC  21fffb         LD HL,FBFF            
  4ADF  3ab5c0         LD A,(C0B5)           ; _OP5
  4AE2  e680           AND 80                
  4AE4  2801           JR Z,4AE7             
  4AE6  23             INC HL                
L0A_4AE7:      ; vient de 0A:4AE4
  4AE7  2295c0         LD (C095),HL          ; _OP2EXPM
  4AEA  cd4914         CALL 1449             
  4AED  cd0d42         CALL 420D             
L0A_4AF0:      ; vient de 0A:499A
  4AF0  3ab5c0         LD A,(C0B5)           ; _OP5
  4AF3  e608           AND 08                
  4AF5  cc4914         CALL Z,1449           
  4AF8  0e00           LD C,00               
  4AFA  3ab5c0         LD A,(C0B5)           ; _OP5
  4AFD  e603           AND 03                
  4AFF  280d           JR Z,4B0E             
  4B01  fe02           CP 02                 
  4B03  3804           JR C,4B09             
  4B05  0e80           LD C,80               
  4B07  2005           JR NZ,4B0E            
L0A_4B09:      ; vient de 0A:4B03
  4B09  3e80           LD A,80               
  4B0B  3294c0         LD (C094),A           ; _OP2
L0A_4B0E:      ; vient de 0A:4AFF, 0A:4B07
  4B0E  79             LD A,C                
  4B0F  3289c0         LD (C089),A           ; _OP1
  4B12  3aaac0         LD A,(C0AA)           ; _OP4
  4B15  e607           AND 07                
  4B17  fe02           CP 02                 
  4B19  d8             RET C                 
  4B1A  ca1e11         JP Z,111E             ; _OP2TOOP1
  4B1D  cd6514         CALL 1465             
  4B20  ca9c0e         JP Z,0E9C             
  4B23  c39f42         JP 429F               ; _FPDIV

; Arcs tangentes circulaires et hyperboliques de 10^-k, pour k de 1 à 8, par paires ; 16 chiffres BCD, sans exposant
  4B26  db 09h,96h,68h,65h,24h,91h,16h,20h   ; atan(10^-1) : 0996686524911620
  4B2E  db 10h,03h,35h,34h,77h,31h,07h,56h   ; atanh(10^-1) : 1003353477310756
  4B36  db 09h,99h,96h,66h,68h,66h,65h,24h   ; atan(10^-2) : 0999966668666524
  4B3E  db 10h,00h,03h,33h,35h,33h,34h,76h   ; atanh(10^-2) : 1000033335333476
  4B46  db 09h,99h,99h,96h,66h,66h,68h,67h   ; atan(10^-3) : 0999999666666867
  4B4E  db 10h,00h,00h,03h,33h,33h,35h,33h   ; atanh(10^-3) : 1000000333333533
  4B56  db 09h,99h,99h,99h,96h,66h,66h,67h   ; atan(10^-4) : 0999999996666667
  4B5E  db 10h,00h,00h,00h,03h,33h,33h,33h   ; atanh(10^-4) : 1000000003333333
  4B66  db 09h,99h,99h,99h,99h,96h,66h,67h   ; atan(10^-5) : 0999999999966667
  4B6E  db 10h,00h,00h,00h,00h,03h,33h,33h   ; atanh(10^-5) : 1000000000033333
  4B76  db 09h,99h,99h,99h,99h,99h,96h,67h   ; atan(10^-6) : 0999999999999667
  4B7E  db 10h,00h,00h,00h,00h,00h,03h,33h   ; atanh(10^-6) : 1000000000000333
  4B86  db 09h,99h,99h,99h,99h,99h,99h,97h   ; atan(10^-7) : 0999999999999997
  4B8E  db 10h,00h,00h,00h,00h,00h,00h,03h   ; atanh(10^-7) : 1000000000000003
  4B96  db 10h,00h,00h,00h,00h,00h,00h,00h   ; atan(10^-8) : 1000000000000000
  4B9E  db 10h,00h,00h,00h,00h,00h,00h,00h   ; atanh(10^-8) : 1000000000000000

; Corrections de gain des rotations, circulaires et hyperboliques, pour k de 1 à 8, par paires ; 16 chiffres BCD
  4BA6  db 95h,09h,85h,29h,44h,83h,72h,02h   ; produit des (1 + 10^-2j)^-5 pour j >= 1 : 9509852944837202
  4BAE  db 10h,52h,06h,69h,51h,89h,55h,92h   ; produit des (1 - 10^-2j)^-5 pour j >= 1 : 1052066951895592
  4BB6  db 99h,94h,95h,10h,19h,99h,69h,80h   ; produit des (1 + 10^-2j)^-5 pour j >= 2 : 9994951019996980
  4BBE  db 10h,00h,50h,52h,03h,08h,13h,30h   ; produit des (1 - 10^-2j)^-5 pour j >= 2 : 1000505203081330
  4BC6  db 99h,99h,94h,94h,95h,10h,20h,35h   ; produit des (1 + 10^-2j)^-5 pour j >= 3 : 9999949495102035
  4BCE  db 10h,00h,00h,50h,50h,52h,03h,05h   ; produit des (1 - 10^-2j)^-5 pour j >= 3 : 1000005050520305
  4BD6  db 99h,99h,99h,94h,94h,94h,95h,10h   ; produit des (1 + 10^-2j)^-5 pour j >= 4 : 9999999494949510
  4BDE  db 10h,00h,00h,00h,50h,50h,50h,52h   ; produit des (1 - 10^-2j)^-5 pour j >= 4 : 1000000050505052
  4BE6  db 99h,99h,99h,99h,94h,94h,94h,95h   ; produit des (1 + 10^-2j)^-5 pour j >= 5 : 9999999994949495
  4BEE  db 10h,00h,00h,00h,00h,50h,50h,51h   ; produit des (1 - 10^-2j)^-5 pour j >= 5 : 1000000000505051
  4BF6  db 99h,99h,99h,99h,99h,94h,94h,95h   ; produit des (1 + 10^-2j)^-5 pour j >= 6 : 9999999999949495
  4BFE  db 10h,00h,00h,00h,00h,00h,50h,51h   ; produit des (1 - 10^-2j)^-5 pour j >= 6 : 1000000000005051
  4C06  db 99h,99h,99h,99h,99h,99h,94h,95h   ; produit des (1 + 10^-2j)^-5 pour j >= 7 : 9999999999999495
  4C0E  db 10h,00h,00h,00h,00h,00h,00h,51h   ; produit des (1 - 10^-2j)^-5 pour j >= 7 : 1000000000000051
  4C16  db 99h,99h,99h,99h,99h,99h,99h,95h   ; produit des (1 + 10^-2j)^-5 pour j >= 8 : 9999999999999995
  4C1E  db 10h,00h,00h,00h,00h,00h,00h,01h   ; produit des (1 - 10^-2j)^-5 pour j >= 8 : 1000000000000001

L0A_4C26:      ; vient de 00:39B0
  4C26  0e81           LD C,81               
  4C28  180a           JR 4C34               

_TANH:      ; vient de 00:37A0
  4C2A  0e04           LD C,04               
  4C2C  1806           JR 4C34               

_COSH:      ; vient de 00:3794
  4C2E  0e02           LD C,02               
  4C30  1802           JR 4C34               

_SINH:      ; vient de 00:378E
  4C32  0e01           LD C,01               
L0A_4C34:      ; vient de 0A:4C28, 0A:4C2C, 0A:4C30
  4C34  cdea15         CALL 15EA             
  4C37  f5             PUSH AF               
  4C38  79             LD A,C                
  4C39  32aac0         LD (C0AA),A           ; _OP4
  4C3C  cd6516         CALL 1665             
  4C3F  300f           JR NC,4C50            
  4C41  3e80           LD A,80               
  4C43  cd8949         CALL 4989             
  4C46  f1             POP AF                
  4C47  21aac0         LD HL,C0AA            ; adresse de _OP4
  4C4A  cb4e           BIT 1,(HL)            
  4C4C  c0             RET NZ                
  4C4D  c33942         JP 4239               

L0A_4C50:      ; vient de 0A:4C3F
  4C50  c5             PUSH BC               
L0A_4C51:
  4C51  cb51           BIT 2,C               
  4C53  282c           JR Z,4C81             
  4C55  cd6117         CALL 1761             
  4C58  1102fc         LD DE,FC02            
  4C5B  cd0917         CALL 1709             
  4C5E  380b           JR C,4C6B             
  4C60  cdc711         CALL 11C7             ; _op1set1
L0A_4C63:      ; vient de 0A:4C7F, 0A:4CAC
  4C63  c1             POP BC                
L0A_4C64:      ; vient de 0A:4C9B
  4C64  f1             POP AF                
  4C65  cb49           BIT 1,C               
  4C67  c0             RET NZ                
  4C68  c33942         JP 4239               

L0A_4C6B:      ; vient de 0A:4C5E
  4C6B  cdec46         CALL 46EC             ; _ETOX
  4C6E  cd6417         CALL 1764             
  4C71  cf             RST 08                
  4C72  cddf11         CALL 11DF             ; _OP1SET2
  4C75  cd9f42         CALL 429F             ; _FPDIV
  4C78  cf             RST 08                
  4C79  cdc711         CALL 11C7             ; _op1set1
  4C7C  cd2c40         CALL 402C             ; _FPSUB
  4C7F  18e2           JR 4C63               

L0A_4C81:      ; vient de 0A:4C53
  4C81  cdec46         CALL 46EC             ; _ETOX
  4C84  cd9b42         CALL 429B             ; _FPRECIP
  4C87  cd7e10         CALL 107E             ; _OP1TOOP4
  4C8A  cdfe10         CALL 10FE             ; _OP2TOOP5
  4C8D  c1             POP BC                
  4C8E  cb41           BIT 0,C               
  4C90  c5             PUSH BC               
  4C91  c41742         CALL NZ,4217          
  4C94  f7             RST 30                
  4C95  cd0d41         CALL 410D             ; _TIMESPT5
  4C98  c1             POP BC                
  4C99  cb79           BIT 7,C               
  4C9B  28c7           JR Z,4C64             
  4C9D  c5             PUSH BC               
  4C9E  cd4414         CALL 1444             
  4CA1  cdb210         CALL 10B2             ; _OP5TOOP2
  4CA4  f7             RST 30                
  4CA5  cd0d41         CALL 410D             ; _TIMESPT5
  4CA8  cf             RST 08                
  4CA9  cddf10         CALL 10DF             ; _OP4TOOP1
  4CAC  18b5           JR 4C63               

L0A_4CAE:      ; vient de 0A:499D, 0A:4DCE
  4CAE  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  4CB1  11f8fb         LD DE,FBF8            
  4CB4  7d             LD A,L                
  4CB5  b7             OR A                  
  4CB6  ed52           SBC HL,DE             
  4CB8  d8             RET C                 
  4CB9  2f             CPL                   
  4CBA  21b6c0         LD HL,C0B6            ; adresse de _OP5EXPM
  4CBD  77             LD (HL),A             
  4CBE  c9             RET                   

L0A_4CBF:      ; vient de 0A:4A4E, 0A:4E0A
  4CBF  3ab6c0         LD A,(C0B6)           ; _OP5EXPM
  4CC2  57             LD D,A                
  4CC3  81             ADD A,C               
  4CC4  3294c0         LD (C094),A           ; _OP2
  4CC7  92             SUB D                 
  4CC8  92             SUB D                 
  4CC9  329fc0         LD (C09F),A           ; _OP3
  4CCC  c9             RET                   

L0A_4CCD:      ; sin⁻¹ et cos⁻¹ réels : racine de (1+x)(1-x), puis arc tangente à deux arguments ; avec A = 01h, B = 20h ; vient de 00:39BC
  4CCD  3e01           LD A,01               
  4CCF  0620           LD B,20               
  4CD1  183a           JR 4D0D               

  4CD3  cdef11         CALL 11EF             ; _OP2SET1
  4CD6  1602           LD D,02               
L0A_4CD8:      ; vient de 00:39CE
  4CD8  3e20           LD A,20               
  4CDA  cd634d         CALL 4D63             
  4CDD  c9             RET                   

L0A_4CDE:      ; vient de 00:39C2
  4CDE  af             XOR A                 
  4CDF  0620           LD B,20               
  4CE1  182a           JR 4D0D               

_ACOS:      ; vient de 00:351E
  4CE3  cd2050         CALL 5020             
  4CE6  da9c0e         JP C,0E9C             
  4CE9  1809           JR 4CF4               

_ACOSP:      ; vient de 00:377C
  4CEB  cd2050         CALL 5020             
  4CEE  3004           JR NC,4CF4            
  4CF0  cd463a         CALL 3A46             
  4CF3  c9             RET                   

L0A_4CF4:      ; vient de 0A:4CE9, 0A:4CEE
  4CF4  3e01           LD A,01               
  4CF6  1813           JR 4D0B               

_ATAN:      ; vient de 00:3788
  4CF8  cdef11         CALL 11EF             ; _OP2SET1
  4CFB  1602           LD D,02               
  4CFD  c3624d         JP 4D62               

_ASIN:      ; vient de 00:3770
  4D00  cd2050         CALL 5020             
  4D03  c8             RET Z                 
  4D04  3004           JR NC,4D0A            
  4D06  cd4c3a         CALL 3A4C             
  4D09  c9             RET                   

L0A_4D0A:      ; vient de 0A:4D04
  4D0A  af             XOR A                 
L0A_4D0B:      ; vient de 0A:4CF6
  4D0B  0600           LD B,00               
L0A_4D0D:      ; sin⁻¹ et cos⁻¹ réels : racine de (1+x)(1-x), puis arc tangente à deux arguments ; vient de 0A:4CD1, 0A:4CE1
  4D0D  c5             PUSH BC               
  4D0E  b7             OR A                  
  4D0F  f5             PUSH AF               
  4D10  cd4050         CALL 5040             
  4D13  1100fc         LD DE,FC00            
  4D16  cd0917         CALL 1709             
  4D19  380d           JR C,4D28             
  4D1B  2008           JR NZ,4D25            
  4D1D  cd6014         CALL 1460             
  4D20  2806           JR Z,4D28             
  4D22  cdba14         CALL 14BA             
L0A_4D25:      ; vient de 0A:4D1B
  4D25  c29c0e         JP NZ,0E9C            
L0A_4D28:      ; vient de 0A:4D19, 0A:4D20
  4D28  cdaa10         CALL 10AA             ; _OP1TOOP3
  4D2B  cd7e10         CALL 107E             ; _OP1TOOP4
  4D2E  cdef11         CALL 11EF             ; _OP2SET1
  4D31  cd3c40         CALL 403C             
  4D34  cd1611         CALL 1116             ; _OP1TOOP5
  4D37  cde910         CALL 10E9             ; _OP3TOOP1
  4D3A  cdef11         CALL 11EF             ; _OP2SET1
  4D3D  cd1f40         CALL 401F             
  4D40  cdb210         CALL 10B2             ; _OP5TOOP2
  4D43  cdf040         CALL 40F0             
  4D46  cd6743         CALL 4367             
  4D49  cdc90f         CALL 0FC9             
  4D4C  ca9c0e         JP Z,0E9C             
  4D4F  af             XOR A                 
  4D50  32b4c0         LD (C0B4),A           ; _OP4EXT
  4D53  f1             POP AF                
  4D54  2805           JR Z,4D5B             
  4D56  cd9010         CALL 1090             ; _OP4TOOP2
  4D59  1804           JR 4D5F               

L0A_4D5B:      ; vient de 0A:4D54
  4D5B  cf             RST 08                
  4D5C  cddf10         CALL 10DF             ; _OP4TOOP1
L0A_4D5F:      ; vient de 0A:4D59
  4D5F  57             LD D,A                
  4D60  1805           JR 4D67               

L0A_4D62:      ; arc tangente de OP1 sur OP2 : signes et plus grand notés dans D, pseudo-division, quadrant ; vient de 00:3D76, 0A:4CFD, 0A:5016
  4D62  af             XOR A                 
L0A_4D63:      ; vient de 0A:4CDA
  4D63  f5             PUSH AF               
  4D64  cd4050         CALL 5040             
L0A_4D67:      ; vient de 0A:4D60
  4D67  cddf15         CALL 15DF             
  4D6A  2804           JR Z,4D70             
  4D6C  7a             LD A,D                
  4D6D  c60c           ADD A,0C              
  4D6F  57             LD D,A                
L0A_4D70:      ; vient de 0A:4D6A
  4D70  cdd915         CALL 15D9             
  4D73  2804           JR Z,4D79             
  4D75  7a             LD A,D                
  4D76  ee04           XOR 04                
  4D78  57             LD D,A                
L0A_4D79:      ; vient de 0A:4D73
  4D79  cd6514         CALL 1465             
  4D7C  2010           JR NZ,4D8E            
  4D7E  cd6014         CALL 1460             
  4D81  e1             POP HL                
  4D82  ca2112         JP Z,1221             ; _OP1SET0
  4D85  e5             PUSH HL               
L0A_4D86:      ; vient de 0A:4DA5
  4D86  cbe2           SET 4,D               
  4D88  d5             PUSH DE               
  4D89  cd4914         CALL 1449             
  4D8C  181a           JR 4DA8               

L0A_4D8E:      ; vient de 0A:4D7C
  4D8E  d5             PUSH DE               
  4D8F  cd6014         CALL 1460             
  4D92  2814           JR Z,4DA8             
  4D94  cdaa10         CALL 10AA             ; _OP1TOOP3
  4D97  cdb913         CALL 13B9             
  4D9A  ed5b95c0       LD DE,(C095)          ; _OP2EXPM
  4D9E  cd0a17         CALL 170A             
  4DA1  cde910         CALL 10E9             ; _OP3TOOP1
  4DA4  d1             POP DE                
  4DA5  30df           JR NC,4D86            
  4DA7  d5             PUSH DE               
L0A_4DA8:      ; vient de 0A:4D8C, 0A:4D92
  4DA8  cd0017         CALL 1700             
  4DAB  1100fc         LD DE,FC00            
  4DAE  19             ADD HL,DE             
  4DAF  380a           JR C,4DBB             
  4DB1  ed52           SBC HL,DE             
  4DB3  2003           JR NZ,4DB8            
  4DB5  eb             EX DE,HL              
  4DB6  1803           JR 4DBB               

L0A_4DB8:      ; vient de 0A:4DB3
  4DB8  210100         LD HL,0001            
L0A_4DBB:      ; vient de 0A:4DAF, 0A:4DB6
  4DBB  2b             DEC HL                
  4DBC  228ac0         LD (C08A),HL          ; _OP1EXPM
  4DBF  f1             POP AF                
  4DC0  c1             POP BC                
  4DC1  80             ADD A,B               
L0A_4DC2:      ; vient de 0A:454D, 0A:4F54
  4DC2  f5             PUSH AF               
  4DC3  21fffb         LD HL,FBFF            
  4DC6  2295c0         LD (C095),HL          ; _OP2EXPM
  4DC9  cd6014         CALL 1460             
  4DCC  280b           JR Z,4DD9             
  4DCE  cdae4c         CALL 4CAE             
  4DD1  300e           JR NC,4DE1            
  4DD3  cd9f42         CALL 429F             ; _FPDIV
  4DD6  cdea15         CALL 15EA             
L0A_4DD9:      ; vient de 0A:4DCC
  4DD9  f1             POP AF                
  4DDA  32b5c0         LD (C0B5),A           ; _OP5
  4DDD  47             LD B,A                
  4DDE  c3ed4e         JP 4EED               

L0A_4DE1:      ; vient de 0A:4DD1
  4DE1  cdaa10         CALL 10AA             ; _OP1TOOP3
  4DE4  219ec0         LD HL,C09E            ; adresse de _OP2EXT
  4DE7  11a9c0         LD DE,C0A9            ; adresse de _OP3EXT
  4DEA  cdcc13         CALL 13CC             
  4DED  d1             POP DE                
  4DEE  cbf2           SET 6,D               
  4DF0  21b6c0         LD HL,C0B6            ; adresse de _OP5EXPM
  4DF3  7e             LD A,(HL)             
  4DF4  380f           JR C,4E05             
  4DF6  b7             OR A                  
  4DF7  2009           JR NZ,4E02            
  4DF9  d5             PUSH DE               
  4DFA  3e02           LD A,02               
  4DFC  cdf814         CALL 14F8             
  4DFF  c3fe4e         JP 4EFE               

L0A_4E02:      ; vient de 0A:4DF7
  4E02  3d             DEC A                 
  4E03  cbb2           RES 6,D               
L0A_4E05:      ; vient de 0A:4DF4
  4E05  2b             DEC HL                
  4E06  72             LD (HL),D             
  4E07  3c             INC A                 
  4E08  4f             LD C,A                
  4E09  c5             PUSH BC               
  4E0A  cdbf4c         CALL 4CBF             
  4E0D  23             INC HL                
  4E0E  23             INC HL                
  4E0F  e5             PUSH HL               
  4E10  0600           LD B,00               
  4E12  1802           JR 4E16               

L0A_4E14:      ; vient de 0A:4E2B, 0A:4E37
  4E14  c1             POP BC                
  4E15  04             INC B                 
L0A_4E16:      ; vient de 0A:4E12, 0A:4E50
  4E16  c5             PUSH BC               
  4E17  cd4311         CALL 1143             
  4E1A  3a9fc0         LD A,(C09F)           ; _OP3
  4E1D  cdce12         CALL 12CE             
  4E20  cdc613         CALL 13C6             
  4E23  3814           JR C,4E39             
  4E25  cdba12         CALL 12BA             
  4E28  cd8813         CALL 1388             
  4E2B  d2144e         JP NC,4E14            
  4E2E  cd6912         CALL 1269             
  4E31  2197c0         LD HL,C097            ; adresse de _OP2M
  4E34  cd9412         CALL 1294             
  4E37  18db           JR 4E14               

L0A_4E39:      ; vient de 0A:4E23
  4E39  cd4b11         CALL 114B             
  4E3C  c1             POP BC                
  4E3D  e1             POP HL                
  4E3E  70             LD (HL),B             
  4E3F  cb59           BIT 3,C               
  4E41  200f           JR NZ,4E52            
  4E43  0c             INC C                 
  4E44  23             INC HL                
  4E45  e5             PUSH HL               
  4E46  2194c0         LD HL,C094            ; adresse de _OP2
  4E49  34             INC (HL)              
  4E4A  219fc0         LD HL,C09F            ; adresse de _OP3
  4E4D  34             INC (HL)              
  4E4E  0600           LD B,00               
  4E50  18c4           JR 4E16               

L0A_4E52:      ; vient de 0A:4E41
  4E52  cd4c46         CALL 464C             
  4E55  cdaa10         CALL 10AA             ; _OP1TOOP3
  4E58  cd1e11         CALL 111E             ; _OP2TOOP1
  4E5B  cd4946         CALL 4649             
  4E5E  cf             RST 08                
  4E5F  cde910         CALL 10E9             ; _OP3TOOP1
  4E62  cd9542         CALL 4295             
  4E65  cdea15         CALL 15EA             
  4E68  2197c0         LD HL,C097            ; adresse de _OP2M
  4E6B  cd0112         CALL 1201             
  4E6E  21b6c0         LD HL,C0B6            ; adresse de _OP5EXPM
  4E71  c1             POP BC                
  4E72  41             LD B,C                
  4E73  af             XOR A                 
  4E74  32a1c0         LD (C0A1),A           ; _OP3EXPL
L0A_4E77:      ; vient de 0A:4EB3
  4E77  23             INC HL                
  4E78  e5             PUSH HL               
  4E79  7e             LD A,(HL)             
  4E7A  b7             OR A                  
  4E7B  2830           JR Z,4EAD             
  4E7D  4f             LD C,A                
  4E7E  05             DEC B                 
  4E7F  cd5c51         CALL 515C             
  4E82  3ab5c0         LD A,(C0B5)           ; _OP5
  4E85  e640           AND 40                
  4E87  2001           JR NZ,4E8A            
  4E89  04             INC B                 
L0A_4E8A:      ; vient de 0A:4E87
  4E8A  c5             PUSH BC               
  4E8B  78             LD A,B                
  4E8C  21b6c0         LD HL,C0B6            ; adresse de _OP5EXPM
  4E8F  96             SUB (HL)              
  4E90  cdbd12         CALL 12BD             
  4E93  c1             POP BC                
  4E94  c5             PUSH BC               
L0A_4E95:      ; vient de 0A:4EA1
  4E95  21a9c0         LD HL,C0A9            ; adresse de _OP3EXT
  4E98  119ec0         LD DE,C09E            ; adresse de _OP2EXT
  4E9B  cd5713         CALL 1357             
  4E9E  3815           JR C,4EB5             
L0A_4EA0:      ; vient de 0A:4EB9
  4EA0  0d             DEC C                 
  4EA1  c2954e         JP NZ,4E95            
  4EA4  c1             POP BC                
  4EA5  3ab5c0         LD A,(C0B5)           ; _OP5
  4EA8  e640           AND 40                
  4EAA  2801           JR Z,4EAD             
  4EAC  04             INC B                 
L0A_4EAD:      ; vient de 0A:4E7B, 0A:4EAA
  4EAD  e1             POP HL                
  4EAE  cb58           BIT 3,B               
  4EB0  2009           JR NZ,4EBB            
  4EB2  04             INC B                 
  4EB3  18c2           JR 4E77               

L0A_4EB5:      ; vient de 0A:4E9E
  4EB5  21a1c0         LD HL,C0A1            ; adresse de _OP3EXPL
  4EB8  34             INC (HL)              
  4EB9  18e5           JR 4EA0               

L0A_4EBB:      ; vient de 0A:4EB0
  4EBB  2100fc         LD HL,FC00            
  4EBE  3ab6c0         LD A,(C0B6)           ; _OP5EXPM
  4EC1  5f             LD E,A                
  4EC2  1600           LD D,00               
  4EC4  b7             OR A                  
  4EC5  ed52           SBC HL,DE             
  4EC7  3ab5c0         LD A,(C0B5)           ; _OP5
  4ECA  f5             PUSH AF               
  4ECB  cb77           BIT 6,A               
  4ECD  2801           JR Z,4ED0             
  4ECF  2b             DEC HL                
L0A_4ED0:      ; vient de 0A:4ECD
  4ED0  2295c0         LD (C095),HL          ; _OP2EXPM
  4ED3  3aa1c0         LD A,(C0A1)           ; _OP3EXPL
  4ED6  b7             OR A                  
  4ED7  280a           JR Z,4EE3             
  4ED9  23             INC HL                
  4EDA  2295c0         LD (C095),HL          ; _OP2EXPM
  4EDD  2197c0         LD HL,C097            ; adresse de _OP2M
  4EE0  cd6d12         CALL 126D             
L0A_4EE3:      ; vient de 0A:4ED7
  4EE3  cd4914         CALL 1449             
  4EE6  cd4946         CALL 4649             
  4EE9  cd3c40         CALL 403C             
  4EEC  c1             POP BC                
L0A_4EED:      ; vient de 0A:4DDE
  4EED  cb78           BIT 7,B               
  4EEF  2035           JR NZ,4F26            
  4EF1  cb60           BIT 4,B               
  4EF3  280a           JR Z,4EFF             
  4EF5  c5             PUSH BC               
  4EF6  3e01           LD A,01               
  4EF8  cdfd14         CALL 14FD             
  4EFB  cd1f40         CALL 401F             
L0A_4EFE:      ; vient de 0A:4DFF
  4EFE  c1             POP BC                
L0A_4EFF:      ; vient de 0A:4EF3
  4EFF  c5             PUSH BC               
  4F00  78             LD A,B                
  4F01  e60c           AND 0C                
  4F03  280e           JR Z,4F13             
  4F05  fe0c           CP 0C                 
  4F07  280e           JR Z,4F17             
  4F09  c5             PUSH BC               
  4F0A  3e04           LD A,04               
  4F0C  cdfd14         CALL 14FD             
  4F0F  cd1f40         CALL 401F             
  4F12  c1             POP BC                
L0A_4F13:      ; vient de 0A:4F03
  4F13  cb58           BIT 3,B               
  4F15  2803           JR Z,4F1A             
L0A_4F17:      ; vient de 0A:4F07
  4F17  cd1742         CALL 4217             
L0A_4F1A:      ; vient de 0A:4F15
  4F1A  f1             POP AF                
  4F1B  e620           AND 20                
  4F1D  2007           JR NZ,4F26            
  4F1F  fdcb0056       BIT 2,(IY+0)          ; trigdeg (trigflags)
  4F23  c4ec40         CALL NZ,40EC          
L0A_4F26:      ; vient de 0A:4EEF, 0A:4F1D
  4F26  c31619         JP 1916               

_ATANH:      ; vient de 00:39EC
  4F29  cd2050         CALL 5020             
  4F2C  c8             RET Z                 
  4F2D  3004           JR NC,4F33            
  4F2F  cd5e3a         CALL 3A5E             
  4F32  c9             RET                   

L0A_4F33:      ; vient de 0A:4F2D
  4F33  cd1017         CALL 1710             
  4F36  3809           JR C,4F41             
  4F38  204a           JR NZ,4F84            
  4F3A  3a8cc0         LD A,(C08C)           ; _OP1M
  4F3D  fe70           CP 70                 
  4F3F  301a           JR NC,4F5B            
L0A_4F41:      ; vient de 0A:4F36
  4F41  cdef11         CALL 11EF             ; _OP2SET1
  4F44  cdea15         CALL 15EA             
  4F47  e680           AND 80                
  4F49  f5             PUSH AF               
L0A_4F4A:      ; vient de 0A:4FDD
  4F4A  f680           OR 80                 
  4F4C  47             LD B,A                
  4F4D  cdff15         CALL 15FF             
  4F50  cd4050         CALL 5040             
  4F53  78             LD A,B                
  4F54  cdc24d         CALL 4DC2             
  4F57  f1             POP AF                
  4F58  c33942         JP 4239               

L0A_4F5B:      ; tanh⁻¹ près de 1 : moitié du logarithme de (1+x)/(1-x) ; vient de 0A:4F3F
  4F5B  cd674f         CALL 4F67             
  4F5E  cd9f42         CALL 429F             ; _FPDIV
  4F61  cde544         CALL 44E5             ; _LNX
  4F64  c30d41         JP 410D               ; _TIMESPT5

L0A_4F67:      ; vient de 00:39E6, 0A:4F5B
  4F67  cd7e10         CALL 107E             ; _OP1TOOP4
  4F6A  cd1742         CALL 4217             
  4F6D  cd6417         CALL 1764             
  4F70  cd4414         CALL 1444             
  4F73  cd6417         CALL 1764             
  4F76  c39010         JP 1090               ; _OP4TOOP2

_ASINH:      ; vient de 00:39C8
  4F79  cdea15         CALL 15EA             
  4F7C  e680           AND 80                
  4F7E  f5             PUSH AF               
  4F7F  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  4F82  181c           JR 4FA0               

L0A_4F84:      ; vient de 0A:4F38
  4F84  c39c0e         JP 0E9C               

_ACOSH:      ; vient de 00:379A
  4F87  cd6014         CALL 1460             
  4F8A  280d           JR Z,4F99             
  4F8C  cddf15         CALL 15DF             
  4F8F  2008           JR NZ,4F99            
  4F91  3e01           LD A,01               
  4F93  f5             PUSH AF               
  4F94  cd6516         CALL 1665             
  4F97  3007           JR NC,4FA0            
L0A_4F99:      ; vient de 0A:4F8A, 0A:4F8F
  4F99  cd1c12         CALL 121C             ; _OP2SET0
  4F9C  cd403a         CALL 3A40             
  4F9F  c9             RET                   

L0A_4FA0:      ; sinh⁻¹ et cosh⁻¹ : logarithme de |x| + √(x² ± 1), ou de 2|x| à partir de 10^16 ; vient de 0A:4F82, 0A:4F97
  4FA0  1110fc         LD DE,FC10            
  4FA3  ed52           SBC HL,DE             
  4FA5  380b           JR C,4FB2             
  4FA7  cf             RST 08                
  4FA8  1836           JR 4FE0               

L0A_4FAA:      ; vient de 0A:4FB9
  4FAA  cd1541         CALL 4115             ; _FPSQUARE
  4FAD  cd6417         CALL 1764             
  4FB0  1819           JR 4FCB               

L0A_4FB2:      ; vient de 0A:4FA5
  4FB2  cd1611         CALL 1116             ; _OP1TOOP5
  4FB5  f1             POP AF                
  4FB6  f5             PUSH AF               
  4FB7  e601           AND 01                
  4FB9  28ef           JR Z,4FAA             
  4FBB  cd6417         CALL 1764             
  4FBE  cdaa10         CALL 10AA             ; _OP1TOOP3
  4FC1  cde410         CALL 10E4             ; _OP5TOOP1
  4FC4  cd2940         CALL 4029             ; _MINUS1
  4FC7  cda210         CALL 10A2             ; _OP3TOOP2
  4FCA  ef             RST 28                
L0A_4FCB:      ; vient de 0A:4FB0
  4FCB  cd7343         CALL 4373             ; _SQROOT
  4FCE  cdb210         CALL 10B2             ; _OP5TOOP2
  4FD1  f1             POP AF                
  4FD2  f5             PUSH AF               
  4FD3  cb47           BIT 0,A               
  4FD5  cc4914         CALL Z,1449           
  4FD8  cd6516         CALL 1665             
  4FDB  3003           JR NC,4FE0            
  4FDD  c34a4f         JP 4F4A               

L0A_4FE0:      ; vient de 0A:4FA8, 0A:4FDB
  4FE0  f7             RST 30                
  4FE1  cde544         CALL 44E5             ; _LNX
  4FE4  f1             POP AF                
  4FE5  c33942         JP 4239               

L0A_4FE8:      ; OP1 = r cos θ, OP2 = r sin θ, depuis r dans OP1 et θ dans OP2 ; vient de 00:3524
  4FE8  cd0e11         CALL 110E             ; _OP1TOOP6
  4FEB  cd1e11         CALL 111E             ; _OP2TOOP1
  4FEE  cd3d48         CALL 483D             ; _SIN
  4FF1  cd8710         CALL 1087             ; _OP2TOOP4
  4FF4  cdd210         CALL 10D2             ; _OP6TOOP2
  4FF7  ef             RST 28                
  4FF8  cd4414         CALL 1444             
  4FFB  cdd210         CALL 10D2             ; _OP6TOOP2
  4FFE  ef             RST 28                
  4FFF  c39010         JP 1090               ; _OP4TOOP2

L0A_5002:      ; ►Pol : passage en coordonnées polaires ; vient de 00:37E8
  5002  cdfe10         CALL 10FE             ; _OP2TOOP5
  5005  cd0e11         CALL 110E             ; _OP1TOOP6
  5008  cd2e3a         CALL 3A2E             
  500B  cdd210         CALL 10D2             ; _OP6TOOP2
  500E  cd0e11         CALL 110E             ; _OP1TOOP6
  5011  cde410         CALL 10E4             ; _OP5TOOP1
  5014  1600           LD D,00               
  5016  cd624d         CALL 4D62             
  5019  cf             RST 08                
  501A  cdda10         CALL 10DA             ; _OP6TOOP1
  501D  c3f10f         JP 0FF1               

L0A_5020:      ; Z si OP1 est nul ; retenue si |OP1| dépasse 1 ; vient de 0A:4CE3, 0A:4CEB, 0A:4D00, 0A:4F29
  5020  cd6014         CALL 1460             
  5023  c8             RET Z                 
  5024  cd6516         CALL 1665             
  5027  380b           JR C,5034             
  5029  200d           JR NZ,5038            
  502B  7d             LD A,L                
  502C  b7             OR A                  
  502D  2009           JR NZ,5038            
  502F  cdba14         CALL 14BA             
  5032  2004           JR NZ,5038            
L0A_5034:      ; vient de 0A:5027
  5034  3e01           LD A,01               
  5036  b7             OR A                  
  5037  c9             RET                   

L0A_5038:      ; vient de 0A:5029, 0A:502D, 0A:5032
  5038  cd1c12         CALL 121C             ; _OP2SET0
  503B  3e01           LD A,01               
  503D  fe02           CP 02                 
  503F  c9             RET                   

L0A_5040:      ; remet à zéro le onzième octet de OP1 et de OP2 ; 16 références
  5040  af             XOR A                 
  5041  3293c0         LD (C093),A           ; _OP1EXT
  5044  329ec0         LD (C09E),A           ; _OP2EXT
  5047  c9             RET                   

L0A_5048:      ; racine x-ième (ˣ√) ; vient de 00:3704
  5048  cd6014         CALL 1460             
  504B  2823           JR Z,5070             
  504D  cd8710         CALL 1087             ; _OP2TOOP4
  5050  cd9b42         CALL 429B             ; _FPRECIP
  5053  cf             RST 08                
  5054  cddf10         CALL 10DF             ; _OP4TOOP1
_YTOX:      ; vient de 00:39FE
  5057  fdcb1486       RES 0,(IY+20)         
  505B  fdcb148e       RES 1,(IY+20)         
  505F  cd4050         CALL 5040             
  5062  cd6014         CALL 1460             
  5065  200c           JR NZ,5073            
  5067  cd6514         CALL 1465             
  506A  2804           JR Z,5070             
  506C  cdd915         CALL 15D9             
  506F  c8             RET Z                 
L0A_5070:      ; vient de 0A:504B, 0A:506A
  5070  c39c0e         JP 0E9C               

L0A_5073:      ; vient de 0A:5065
  5073  cd6514         CALL 1465             
  5076  cac711         JP Z,11C7             ; _op1set1
  5079  af             XOR A                 
  507A  f5             PUSH AF               
  507B  cd0611         CALL 1106             ; _OP2TOOP6
  507E  cddf15         CALL 15DF             
  5081  2864           JR Z,50E7             
  5083  cd9c22         CALL 229C             
  5086  2a95c0         LD HL,(C095)          ; _OP2EXPM
  5089  11f5fb         LD DE,FBF5            
  508C  cd0701         CALL 0107             
  508F  da643a         JP C,3A64             
  5092  cd1e11         CALL 111E             ; _OP2TOOP1
  5095  cd6516         CALL 1665             
  5098  300b           JR NC,50A5            
  509A  fd7e14         LD A,(IY+20)          
  509D  ee02           XOR 02                
  509F  fd7714         LD (IY+20),A          
  50A2  cd9b42         CALL 429B             ; _FPRECIP
L0A_50A5:      ; vient de 0A:5098
  50A5  cdca37         CALL 37CA             
  50A8  3811           JR C,50BB             
  50AA  2195c0         LD HL,C095            ; adresse de _OP2EXPM
  50AD  cd8614         CALL 1486             
  50B0  2017           JR NZ,50C9            
  50B2  fdcb144e       BIT 1,(IY+20)         
  50B6  ca643a         JP Z,3A64             
  50B9  1823           JR 50DE               

L0A_50BB:      ; vient de 0A:50A8
  50BB  160c           LD D,0C               
  50BD  cd5b44         CALL 445B             
  50C0  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  50C3  cd7f14         CALL 147F             
  50C6  c2643a         JP NZ,3A64            
L0A_50C9:      ; vient de 0A:50B0
  50C9  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  50CC  cd8614         CALL 1486             
  50CF  2009           JR NZ,50DA            
  50D1  fdcb144e       BIT 1,(IY+20)         
  50D5  c2643a         JP NZ,3A64            
  50D8  1804           JR 50DE               

L0A_50DA:      ; vient de 0A:50CF
  50DA  f1             POP AF                
  50DB  f680           OR 80                 
  50DD  f5             PUSH AF               
L0A_50DE:      ; vient de 0A:50B9, 0A:50D8
  50DE  cdd621         CALL 21D6             
  50E1  cddb21         CALL 21DB             
  50E4  cdea15         CALL 15EA             
L0A_50E7:      ; vient de 0A:5081
  50E7  cd0e11         CALL 110E             ; _OP1TOOP6
  50EA  cd1e11         CALL 111E             ; _OP2TOOP1
  50ED  fdcb1446       BIT 0,(IY+20)         
  50F1  c49b42         CALL NZ,429B          ; _FPRECIP
  50F4  cf             RST 08                
  50F5  cd2d14         CALL 142D             
  50F8  2a95c0         LD HL,(C095)          ; _OP2EXPM
  50FB  1102fc         LD DE,FC02            
  50FE  cd0701         CALL 0107             
  5101  3023           JR NC,5126            
  5103  2194c0         LD HL,C094            ; adresse de _OP2
  5106  cb7e           BIT 7,(HL)            
  5108  201c           JR NZ,5126            
  510A  23             INC HL                
  510B  cd7f14         CALL 147F             
  510E  2016           JR NZ,5126            
  5110  3a95c0         LD A,(C095)           ; _OP2EXPM
  5113  b7             OR A                  
  5114  3a97c0         LD A,(C097)           ; _OP2M
  5117  cc4812         CALL Z,1248           
  511A  cf             RST 08                
  511B  1804           JR 5121               

L0A_511D:      ; vient de 0A:5122
  511D  27             DAA                   
  511E  f5             PUSH AF               
  511F  ef             RST 28                
  5120  f1             POP AF                
L0A_5121:      ; vient de 0A:511B
  5121  3d             DEC A                 
  5122  20f9           JR NZ,511D            
  5124  181b           JR 5141               

L0A_5126:      ; y^x : cas général, logarithme puis exponentielle ; vient de 0A:5101, 0A:5108, 0A:510E
  5126  0e01           LD C,01               
  5128  cd0745         CALL 4507             
  512B  cd6014         CALL 1460             
  512E  2005           JR NZ,5135            
  5130  cdc711         CALL 11C7             ; _op1set1
  5133  180c           JR 5141               

L0A_5135:      ; vient de 0A:512E
  5135  cdd210         CALL 10D2             ; _OP6TOOP2
  5138  cdf040         CALL 40F0             
  513B  cd4c46         CALL 464C             
  513E  cdf946         CALL 46F9             
L0A_5141:      ; vient de 0A:5124, 0A:5133
  5141  f1             POP AF                
  5142  3289c0         LD (C089),A           ; _OP1
  5145  c9             RET                   

L0A_5146:      ; copie dans la mantisse de OP4 log(1 + 10^-k), ou log(2) pour le rang 0 ; vient de 0A:45B1, 0A:45CA
  5146  4f             LD C,A                
L0A_5147:      ; vient de 0A:4579
  5147  11adc0         LD DE,C0AD            ; adresse de _OP4M
L0A_514A:      ; copie dans la mantisse de OP2 log(1 + 10^-k), ou log(2) pour le rang 0 ; vient de 0A:47AD
  514A  216346         LD HL,4663            
  514D  3a9fc0         LD A,(C09F)           ; _OP3
  5150  c3ec14         JP 14EC               

L0A_5153:      ; copie dans la mantisse de OP2 la correction de gain des rotations restantes, circulaires ou hyperboliques selon le bit 7 de OP5 ; vient de 0A:49EA
  5153  21a64b         LD HL,4BA6            
  5156  1197c0         LD DE,C097            ; adresse de _OP2M
  5159  c3ce14         JP 14CE               

L0A_515C:      ; vient de 0A:4E7F
  515C  11adc0         LD DE,C0AD            ; adresse de _OP4M
L0A_515F:      ; copie dans la mantisse d'OP4 atan(10^-k) ou, si le bit 7 de OP5 est mis, atanh(10^-k), avec k donné par B ; vient de 0A:49AB
  515F  21264b         LD HL,4B26            
  5162  c3ce14         JP 14CE               

L0A_5165:      ; randNorm : tirage selon la loi normale ; vient de 00:368C
  5165  cdd915         CALL 15D9             
  5168  c29c0e         JP NZ,0E9C            
  516B  cd9c22         CALL 229C             
  516E  cd706e         CALL 6E70             ; _RANDOM
  5171  cd7d51         CALL 517D             
  5174  cdd621         CALL 21D6             
  5177  ef             RST 28                
  5178  cdd621         CALL 21D6             
  517B  f7             RST 30                
  517C  c9             RET                   

L0A_517D:      ; vient de 0A:5171
  517D  cd6117         CALL 1761             
  5180  cd4452         CALL 5244             
  5183  cd0e11         CALL 110E             ; _OP1TOOP6
  5186  cdea15         CALL 15EA             
  5189  cd6014         CALL 1460             
  518C  c8             RET Z                 
  518D  cd6516         CALL 1665             
  5190  3806           JR C,5198             
  5192  21de19         LD HL,19DE            
  5195  e7             RST 20                
  5196  183d           JR 51D5               

L0A_5198:      ; vient de 0A:5190
  5198  cf             RST 08                
  5199  cd2112         CALL 1221             ; _OP1SET0
  519C  21fffb         LD HL,FBFF            
  519F  228ac0         LD (C08A),HL          ; _OP1EXPM
  51A2  3e70           LD A,70               
  51A4  328cc0         LD (C08C),A           ; _OP1M
  51A7  cd1910         CALL 1019             
  51AA  3834           JR C,51E0             
  51AC  cdda10         CALL 10DA             ; _OP6TOOP1
  51AF  cd1541         CALL 4115             ; _FPSQUARE
  51B2  219c52         LD HL,529C            
  51B5  3e03           LD A,03               
  51B7  cd1052         CALL 5210             
  51BA  3e03           LD A,03               
  51BC  cd2252         CALL 5222             
  51BF  cdd210         CALL 10D2             ; _OP6TOOP2
  51C2  ef             RST 28                
  51C3  cdb210         CALL 10B2             ; _OP5TOOP2
  51C6  cd9f42         CALL 429F             ; _FPDIV
  51C9  c3f321         JP 21F3               

L0A_51CC:      ; vient de 0A:520E
  51CC  cdb210         CALL 10B2             ; _OP5TOOP2
  51CF  cd9f42         CALL 429F             ; _FPDIV
  51D2  cdf321         CALL 21F3             
L0A_51D5:      ; vient de 0A:5196
  51D5  3ac0c0         LD A,(C0C0)           ; _OP6
  51D8  2189c0         LD HL,C089            ; adresse de _OP1
  51DB  ae             XOR (HL)              
  51DC  3289c0         LD (C089),A           ; _OP1
  51DF  c9             RET                   

L0A_51E0:      ; vient de 0A:51AA
  51E0  3e98           LD A,98               
  51E2  328cc0         LD (C08C),A           ; _OP1M
  51E5  cd1910         CALL 1019             
  51E8  f5             PUSH AF               
  51E9  cd1e11         CALL 111E             ; _OP2TOOP1
  51EC  cd4452         CALL 5244             
  51EF  cd0d41         CALL 410D             ; _TIMESPT5
  51F2  cde544         CALL 44E5             ; _LNX
  51F5  cd1742         CALL 4217             
  51F8  cd7343         CALL 4373             ; _SQROOT
  51FB  f1             POP AF                
  51FC  211453         LD HL,5314            
  51FF  3803           JR C,5204             
  5201  21d852         LD HL,52D8            
L0A_5204:      ; vient de 0A:51FF
  5204  3e02           LD A,02               
  5206  cd1052         CALL 5210             
  5209  3e04           LD A,04               
  520B  cd2252         CALL 5222             
  520E  18bc           JR 51CC               

L0A_5210:      ; vient de 0A:51B7, 0A:5206
  5210  e5             PUSH HL               
  5211  cd4f22         CALL 224F             
  5214  e1             POP HL                
  5215  cd2252         CALL 5222             
  5218  e5             PUSH HL               
  5219  ef             RST 28                
  521A  cd6417         CALL 1764             
  521D  cd1611         CALL 1116             ; _OP1TOOP5
  5220  e1             POP HL                
  5221  c9             RET                   

L0A_5222:      ; vient de 0A:51BC, 0A:520B, 0A:5215
  5222  f5             PUSH AF               
  5223  e5             PUSH HL               
  5224  cd1c12         CALL 121C             ; _OP2SET0
L0A_5227:      ; vient de 0A:5236
  5227  e1             POP HL                
  5228  e7             RST 20                
  5229  e5             PUSH HL               
  522A  f7             RST 30                
  522B  cd4f23         CALL 234F             
  522E  e1             POP HL                
  522F  f1             POP AF                
  5230  3d             DEC A                 
  5231  c8             RET Z                 
  5232  f5             PUSH AF               
  5233  e5             PUSH HL               
  5234  ef             RST 28                
  5235  cf             RST 08                
  5236  18ef           JR 5227               

  5238  cd4f22         CALL 224F             
  523B  cd7823         CALL 2378             
  523E  cd4452         CALL 5244             
  5241  c30d41         JP 410D               ; _TIMESPT5

L0A_5244:      ; vient de 0A:5180, 0A:51EC, 0A:523E
  5244  cf             RST 08                
  5245  cdc711         CALL 11C7             ; _op1set1
  5248  c32c40         JP 402C               ; _FPSUB

L0A_524B:      ; randBin : tirage selon la loi binomiale ; vient de 00:3686
  524B  cd0e11         CALL 110E             ; _OP1TOOP6
  524E  cd7014         CALL 1470             
  5251  2011           JR NZ,5264            
  5253  cd1e11         CALL 111E             ; _OP2TOOP1
  5256  cddf15         CALL 15DF             
  5259  2009           JR NZ,5264            
  525B  cdef11         CALL 11EF             ; _OP2SET1
  525E  cd1910         CALL 1019             
  5261  da6752         JP C,5267             
L0A_5264:      ; vient de 0A:5251, 0A:5259
  5264  c29c0e         JP NZ,0E9C            
L0A_5267:      ; vient de 0A:5261
  5267  cd9c22         CALL 229C             
  526A  cd8d52         CALL 528D             
L0A_526D:      ; vient de 0A:528B
  526D  cda023         CALL 23A0             
  5270  cdda10         CALL 10DA             ; _OP6TOOP1
  5273  cd2940         CALL 4029             ; _MINUS1
  5276  cd6014         CALL 1460             
  5279  2006           JR NZ,5281            
  527B  cddb21         CALL 21DB             
  527E  c3f321         JP 21F3               

L0A_5281:      ; vient de 0A:5279
  5281  cd0e11         CALL 110E             ; _OP1TOOP6
  5284  cd8d52         CALL 528D             
  5287  cd4f23         CALL 234F             
  528A  f7             RST 30                
  528B  18e0           JR 526D               

L0A_528D:      ; vient de 0A:526A, 0A:5284
  528D  cd706e         CALL 6E70             ; _RANDOM
  5290  cd7023         CALL 2370             
  5293  cd1910         CALL 1019             
  5296  dac711         JP C,11C7             ; _op1set1
  5299  c32112         JP 1221               ; _OP1SET0

  529C  db 80h,FEh,FBh,26h,83h,61h,36h,03h,91h,00h   ; nombre -2.68361360391e-2

  52A6  db 00h,FFh,FBh,52h,09h,89h,73h,66h,68h,10h   ; nombre 5.209897366681e-1

  52B0  db 80h,00h,FCh,14h,41h,37h,10h,82h,02h,22h   ; nombre -1.4413710820222e0

  52BA  db 00h,FFh,FBh,36h,03h,56h,55h,94h,12h,50h   ; nombre 3.603565594125e-1

  52C4  db 80h,00h,FCh,14h,78h,36h,86h,46h,22h,37h   ; nombre -1.4783686462237e0

  52CE  db 00h,00h,FCh,12h,53h,31h,39h,98h,28h,96h   ; nombre 1.2533139982896e0

  52D8  db 00h,00h,FCh,22h,20h,78h,59h,08h,78h,31h   ; nombre 2.2207859087831e0

  52E2  db 00h,00h,FCh,41h,44h,61h,31h,56h,28h,82h   ; nombre 4.1446131562882e0

  52EC  db 00h,00h,FCh,31h,51h,56h,37h,31h,26h,62h   ; nombre 3.1515637312662e0

  52F6  db 00h,00h,FCh,56h,08h,91h,56h,17h,56h,66h   ; nombre 5.6089156175666e0

  5300  db 80h,00h,FCh,33h,95h,87h,22h,99h,75h,92h   ; nombre -3.3958722997592e0

  530A  db 80h,00h,FCh,28h,78h,90h,07h,10h,09h,47h   ; nombre -2.8789007100947e0

  5314  db 00h,00h,FCh,15h,04h,40h,03h,55h,00h,05h   ; nombre 1.5044003550005e0

  531E  db 00h,00h,FCh,34h,24h,10h,59h,20h,30h,01h   ; nombre 3.4241059203001e0

  5328  db 00h,00h,FCh,21h,32h,37h,75h,14h,73h,77h   ; nombre 2.1323775147377e0

  5332  db 00h,00h,FCh,47h,03h,07h,20h,36h,04h,07h   ; nombre 4.7030720360407e0

  533C  db 80h,00h,FCh,20h,58h,97h,30h,92h,44h,36h   ; nombre -2.0589730924436e0

  5346  db 80h,00h,FCh,27h,75h,89h,35h,97h,64h,94h   ; nombre -2.7758935976494e0

L0A_5350:      ; randInt : entier tiré entre deux bornes ; vient de 00:3692
  5350  cd7c14         CALL 147C             
L0A_5353:      ; vient de 0A:535C
  5353  c29c0e         JP NZ,0E9C            
  5356  cd4914         CALL 1449             
  5359  cd7c14         CALL 147C             
  535C  20f5           JR NZ,5353            
  535E  cd1910         CALL 1019             
  5361  dc4914         CALL C,1449           
  5364  cd4a22         CALL 224A             
  5367  cd2c40         CALL 402C             ; _FPSUB
  536A  cd6417         CALL 1764             
  536D  cd4f22         CALL 224F             
  5370  cd706e         CALL 6E70             ; _RANDOM
  5373  cdd621         CALL 21D6             
  5376  ef             RST 28                
  5377  cd0540         CALL 4005             ; _INTGR
  537A  cdd621         CALL 21D6             
  537D  f7             RST 30                
  537E  c9             RET                   

L0A_537F:      ; vient de 00:29CC, 0A:5539
  537F  cd9916         CALL 1699             
  5382  cd4317         CALL 1743             
  5385  cdef11         CALL 11EF             ; _OP2SET1
  5388  3e06           LD A,06               
  538A  3295c0         LD (C095),A           ; _OP2EXPM
  538D  cd1910         CALL 1019             
  5390  3803           JR C,5395             
  5392  c29c0e         JP NZ,0E9C            
L0A_5395:      ; vient de 0A:5390
  5395  cdaa11         CALL 11AA             ; _OP2SET8
  5398  cd1910         CALL 1019             
  539B  2803           JR Z,53A0             
  539D  d2a753         JP NC,53A7            
L0A_53A0:      ; vient de 0A:539B
  53A0  cda054         CALL 54A0             
  53A3  cd0045         CALL 4500             ; _LOGX
  53A6  c9             RET                   

L0A_53A7:      ; vient de 0A:539D
  53A7  df             RST 18                
  53A8  cf             RST 08                
  53A9  cdc711         CALL 11C7             ; _op1set1
  53AC  cd9542         CALL 4295             
  53AF  cf             RST 08                
  53B0  cdf040         CALL 40F0             
  53B3  cd0e11         CALL 110E             ; _OP1TOOP6
  53B6  215b54         LD HL,545B            
  53B9  e7             RST 20                
  53BA  eda0           LDI                   
  53BC  cd3c54         CALL 543C             
  53BF  df             RST 18                
  53C0  3a93c0         LD A,(C093)           ; _OP1EXT
  53C3  f5             PUSH AF               
  53C4  cd7823         CALL 2378             
  53C7  0e01           LD C,01               
  53C9  cd0245         CALL 4502             
  53CC  cd7e10         CALL 107E             ; _OP1TOOP4
  53CF  cd7823         CALL 2378             
  53D2  af             XOR A                 
  53D3  3293c0         LD (C093),A           ; _OP1EXT
  53D6  21571b         LD HL,1B57            
  53D9  cd9411         CALL 1194             ; _MOV10TOOP2
  53DC  eda0           LDI                   
  53DE  cd1a40         CALL 401A             
  53E1  cd9010         CALL 1090             ; _OP4TOOP2
  53E4  cdf040         CALL 40F0             
  53E7  df             RST 18                
  53E8  3a93c0         LD A,(C093)           ; _OP1EXT
  53EB  f5             PUSH AF               
  53EC  3e03           LD A,03               
  53EE  cdf814         CALL 14F8             
  53F1  eda0           LDI                   
  53F3  cd8223         CALL 2382             
  53F6  af             XOR A                 
  53F7  329ec0         LD (C09E),A           ; _OP2EXT
  53FA  cdf040         CALL 40F0             
  53FD  cf             RST 08                
  53FE  cddb21         CALL 21DB             
  5401  f1             POP AF                
  5402  3293c0         LD (C093),A           ; _OP1EXT
  5405  cd1a40         CALL 401A             
  5408  212e54         LD HL,542E            
  540B  cd9411         CALL 1194             ; _MOV10TOOP2
  540E  eda0           LDI                   
  5410  cd3c40         CALL 403C             
  5413  cd7e10         CALL 107E             ; _OP1TOOP4
  5416  cddb21         CALL 21DB             
  5419  f1             POP AF                
  541A  3293c0         LD (C093),A           ; _OP1EXT
  541D  cdd621         CALL 21D6             
  5420  af             XOR A                 
  5421  329ec0         LD (C09E),A           ; _OP2EXT
  5424  cd9542         CALL 4295             
  5427  cd9010         CALL 1090             ; _OP4TOOP2
  542A  cd3c40         CALL 403C             
  542D  c9             RET                   

  542E  db 00h,FFh,FBh,39h,90h,89h,93h,41h,79h,05h   ; nombre 3.9908993417905e-1

  5438  db 75h

L0A_5439:      ; vient de 0A:5507, 0A:551B
  5439  cd4854         CALL 5448             
L0A_543C:      ; vient de 0A:53BC
  543C  cd4854         CALL 5448             
  543F  cd4854         CALL 5448             
  5442  cd4854         CALL 5448             
  5445  cd4854         CALL 5448             
L0A_5448:      ; vient de 0A:5439, 0A:543C, 0A:543F, 0A:5442, 0A:5445
  5448  e5             PUSH HL               
  5449  cdd210         CALL 10D2             ; _OP6TOOP2
  544C  cdf040         CALL 40F0             
  544F  e1             POP HL                
  5450  cd9411         CALL 1194             ; _MOV10TOOP2
  5453  eda0           LDI                   
  5455  e5             PUSH HL               
  5456  cd3c40         CALL 403C             
  5459  e1             POP HL                
  545A  c9             RET                   

  545B  db 80h,FCh,FBh,83h,27h,71h,35h,91h,82h,89h   ; nombre -8.3277135918289e-4

  5465  db 21h

  5466  db 00h,FCh,FBh,36h,55h,67h,74h,57h,09h,80h   ; nombre 3.655677457098e-4

  5470  db 79h

  5471  db 80h,FCh,FBh,25h,85h,08h,62h,01h,80h,50h   ; nombre -2.585086201805e-4

  547B  db 70h

  547C  db 00h,FCh,FBh,34h,46h,78h,16h,02h,40h,67h   ; nombre 3.4467816024067e-4

  5486  db 61h

  5487  db 80h,FDh,FBh,12h,06h,37h,35h,60h,84h,23h   ; nombre -1.2063735608423e-3

  5491  db 66h

  5492  db 00h,FEh,FBh,36h,19h,12h,06h,82h,52h,70h   ; nombre 3.619120682527e-2

  549C  db 99h

L0A_549D:      ; factorielle (!) ; vient de 00:37AC
  549D  cd6417         CALL 1764             
L0A_54A0:      ; vient de 0A:53A0
  54A0  cd4317         CALL 1743             
  54A3  df             RST 18                
  54A4  cdaa11         CALL 11AA             ; _OP2SET8
  54A7  cd1910         CALL 1019             
  54AA  2803           JR Z,54AF             
  54AC  d23955         JP NC,5539            
L0A_54AF:      ; vient de 0A:54AA
  54AF  cda011         CALL 11A0             ; _OP4SET1
L0A_54B2:      ; vient de 0A:54D1
  54B2  cd4f23         CALL 234F             
  54B5  cddf11         CALL 11DF             ; _OP1SET2
  54B8  cd1910         CALL 1019             
  54BB  3816           JR C,54D3             
  54BD  2814           JR Z,54D3             
  54BF  cddf10         CALL 10DF             ; _OP4TOOP1
  54C2  cd9f42         CALL 429F             ; _FPDIV
  54C5  cd7e10         CALL 107E             ; _OP1TOOP4
  54C8  cd5423         CALL 2354             
  54CB  cd6417         CALL 1764             
  54CE  cda023         CALL 23A0             
  54D1  18df           JR 54B2               

L0A_54D3:      ; vient de 0A:54BB, 0A:54BD, 0A:54ED
  54D3  cd5423         CALL 2354             
  54D6  cdbf11         CALL 11BF             ; _OP2SET3
  54D9  cd1910         CALL 1019             
  54DC  3811           JR C,54EF             
  54DE  280f           JR Z,54EF             
  54E0  cd2940         CALL 4029             ; _MINUS1
  54E3  cda023         CALL 23A0             
  54E6  cd9010         CALL 1090             ; _OP4TOOP2
  54E9  ef             RST 28                
  54EA  cd7e10         CALL 107E             ; _OP1TOOP4
  54ED  18e4           JR 54D3               

L0A_54EF:      ; vient de 0A:54DC, 0A:54DE
  54EF  cd5423         CALL 2354             
  54F2  cd4022         CALL 2240             
  54F5  cde411         CALL 11E4             ; _OP2SET2
  54F8  cd2c40         CALL 402C             ; _FPSUB
  54FB  cd4050         CALL 5040             
  54FE  cd0e11         CALL 110E             ; _OP1TOOP6
  5501  216855         LD HL,5568            
  5504  e7             RST 20                
  5505  eda0           LDI                   
  5507  cd3954         CALL 5439             
  550A  cd1611         CALL 1116             ; _OP1TOOP5
  550D  21b555         LD HL,55B5            
  5510  e7             RST 20                
  5511  eda0           LDI                   
  5513  e5             PUSH HL               
  5514  cdd210         CALL 10D2             ; _OP6TOOP2
  5517  cd1a40         CALL 401A             
  551A  e1             POP HL                
  551B  cd3954         CALL 5439             
  551E  cdb210         CALL 10B2             ; _OP5TOOP2
  5521  cd1611         CALL 1116             ; _OP1TOOP5
  5524  cd5423         CALL 2354             
  5527  af             XOR A                 
  5528  3293c0         LD (C093),A           ; _OP1EXT
  552B  cdf040         CALL 40F0             
  552E  cdb210         CALL 10B2             ; _OP5TOOP2
  5531  cd9542         CALL 4295             
  5534  cdf321         CALL 21F3             
  5537  1806           JR 553F               

L0A_5539:      ; vient de 0A:54AC
  5539  cd7f53         CALL 537F             
  553C  cdf946         CALL 46F9             
L0A_553F:      ; vient de 0A:5537
  553F  cdd121         CALL 21D1             
  5542  21a0c0         LD HL,C0A0            ; adresse de _OP3EXPM
  5545  cd7f14         CALL 147F             
  5548  c0             RET NZ                
  5549  cd3f14         CALL 143F             
  554C  215e55         LD HL,555E            
  554F  cd9411         CALL 1194             ; _MOV10TOOP2
  5552  cd1910         CALL 1019             
  5555  f5             PUSH AF               
  5556  cd3f14         CALL 143F             
  5559  f1             POP AF                
  555A  dc5944         CALL C,4459           ; _RNDGUARD
  555D  c9             RET                   

  555E  db 00h,01h,FCh,18h,00h,00h,00h,00h,00h,00h   ; nombre 1.8e1

  5568  db 00h,00h,FCh,67h,40h,68h,83h,93h,30h,11h   ; nombre 6.7406883933011e0

  5572  db 97h

  5573  db 00h,01h,FCh,50h,07h,56h,73h,95h,49h,36h   ; nombre 5.0075673954936e1

  557D  db 87h

  557E  db 00h,02h,FCh,43h,90h,67h,72h,49h,95h,94h   ; nombre 4.3906772499594e2

  5588  db 06h

  5589  db 00h,03h,FCh,20h,07h,34h,26h,47h,42h,70h   ; nombre 2.007342647427e3

  5593  db 34h

  5594  db 00h,03h,FCh,87h,57h,95h,92h,41h,46h,48h   ; nombre 8.7579592414648e3

  559E  db 83h

; table de pointeurs vers du code
  559F  dw 0400h        ; L00_0400
  55A1  dw 20FCh        ; L00_20FC
  55A3  dw 5887h        ; L0A_5887
  55A5  dw 6454h        ; L0A_6454

  55A7  db 83h,20h,41h

  55AA  db 00h,04h,FCh,42h,33h,36h,75h,37h,85h,12h   ; nombre 4.2333675378512e4

  55B4  db 35h

  55B5  db 00h,01h,FCh,23h,07h,63h,87h,67h,85h,24h   ; nombre 2.3076387678524e1

  55BF  db 94h

  55C0  db 80h,02h,FCh,18h,94h,28h,49h,95h,97h,00h   ; nombre -1.89428499597e2

  55CA  db 42h

  55CB  db 00h,02h,FCh,49h,87h,62h,17h,45h,28h,66h   ; nombre 4.9876217452866e2

  55D5  db 63h

  55D6  db 00h,03h,FCh,15h,28h,17h,23h,65h,34h,24h   ; nombre 1.5281723653424e3

  55E0  db 88h

  55E1  db 80h,03h,FCh,99h,35h,73h,96h,56h,07h,21h   ; nombre -9.9357396560721e3

  55EB  db 67h

  55EC  db 00h,03h,FCh,29h,77h,83h,98h,51h,14h,15h   ; nombre 2.9778398511415e3

  55F6  db 68h

  55F7  db 00h,04h,FCh,42h,33h,36h,75h,37h,85h,12h   ; nombre 4.2333675378512e4

  5601  db 35h

L0A_5602:      ; installe le contexte 0A:5705h : écran de calcul ; vient de 00:3EAE, 00:3EC6
  5602  0600           LD B,00               
  5604  fdcb2466       BIT 4,(IY+36)         
  5608  c4c629         CALL NZ,29C6          
  560B  c0             RET NZ                
  560C  fdcb1e96       RES 2,(IY+30)         
  5610  cd5218         CALL 1852             
  5613  210557         LD HL,5705            
  5616  cddc07         CALL 07DC             
  5619  fdcb0c7e       BIT 7,(IY+12)         ; curflags
  561D  2048           JR NZ,5667            
  561F  fdcb0c76       BIT 6,(IY+12)         ; curflags
  5623  c0             RET NZ                
  5624  cda005         CALL 05A0             
  5627  cd881d         CALL 1D88             
L0A_562A:      ; utilisée seulement par `_PDspGrph`
  562A  0605           LD B,05               
  562C  fdcb2466       BIT 4,(IY+36)         
  5630  c4c629         CALL NZ,29C6          
  5633  c0             RET NZ                
  5634  fdcb17b6       RES 6,(IY+23)         
  5638  fdcb16a6       RES 4,(IY+22)         
  563C  fdcb01a6       RES 4,(IY+1)          
  5640  cd2033         CALL 3320             
  5643  210008         LD HL,0800            
  5646  22a3c1         LD (C1A3),HL          
  5649  2a55d0         LD HL,(D055)          
  564C  22a4c1         LD (C1A4),HL          
  564F  21abcf         LD HL,CFAB            ; adresse de _cmdShadow
  5652  11f9c0         LD DE,C0F9            ; adresse de _textShadow
  5655  01a800         LD BC,00A8            
  5658  edb0           LDIR                  
  565A  2a53d0         LD HL,(D053)          
  565D  22a1c1         LD (C1A1),HL          
  5660  cd063b         CALL 3B06             
  5663  cdde29         CALL 29DE             
  5666  c9             RET                   

L0A_5667:      ; vient de 0A:561D
  5667  fdcb01a6       RES 4,(IY+1)          
  566B  fdcb0cbe       RES 7,(IY+12)         ; curflags
  566F  210008         LD HL,0800            
  5672  223dd1         LD (D13D),HL          
  5675  cd803c         CALL 3C80             
  5678  cd0c5a         CALL 5A0C             
  567B  fdcb0cae       RES 5,(IY+12)         ; curflags
  567F  210ece         LD HL,CE0E            
  5682  e7             RST 20                
  5683  cd6e2a         CALL 2A6E             
  5686  dacd0e         JP C,0ECD             
  5689  cddc2b         CALL 2BDC             
  568C  2110ce         LD HL,CE10            
  568F  7e             LD A,(HL)             
  5690  fe3f           CP 3F                 
  5692  2050           JR NZ,56E4            
  5694  23             INC HL                
  5695  7e             LD A,(HL)             
  5696  f5             PUSH AF               
  5697  210140         LD HL,4001            
  569A  228ac0         LD (C08A),HL          ; _OP1EXPM
  569D  3e04           LD A,04               
  569F  3289c0         LD (C089),A           ; _OP1
  56A2  d1             POP DE                
L0A_56A3:      ; vient de 0A:56B0
  56A3  d5             PUSH DE               
  56A4  af             XOR A                 
  56A5  cdc63b         CALL 3BC6             
  56A8  dad50e         JP C,0ED5             
  56AB  3a93c0         LD A,(C093)           ; _OP1EXT
  56AE  d1             POP DE                
  56AF  ba             CP D                  
  56B0  20f1           JR NZ,56A3            
  56B2  21d056         LD HL,56D0            
  56B5  0606           LD B,06               
  56B7  cdd856         CALL 56D8             
  56BA  cda02b         CALL 2BA0             
  56BD  3e22           LD A,22               
  56BF  cd002c         CALL 2C00             
  56C2  3e2c           LD A,2C               
  56C4  cd002c         CALL 2C00             
  56C7  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  56CA  cdd756         CALL 56D7             
  56CD  3e06           LD A,06               
  56CF  1825           JR 56F6               

  56D1  db "Form(''"

L0A_56D7:      ; partie de l'écran écran de calcul (contexte 0A:5705h) ; vient de 0A:56CA, 0A:56E7
  56D7  46             LD B,(HL)             
L0A_56D8:      ; partie de l'écran écran de calcul (contexte 0A:5705h) ; vient de 0A:56B7, 0A:56E1
  56D8  23             INC HL                
  56D9  7e             LD A,(HL)             
  56DA  e5             PUSH HL               
  56DB  cd002c         CALL 2C00             
  56DE  280f           JR Z,56EF             
  56E0  e1             POP HL                
  56E1  10f5           DJNZ 56D8             
  56E3  c9             RET                   

L0A_56E4:      ; vient de 0A:5692
  56E4  210fce         LD HL,CE0F            
  56E7  cdd756         CALL 56D7             
  56EA  3e3d           LD A,3D               
  56EC  cd002c         CALL 2C00             
L0A_56EF:      ; vient de 0A:56DE
  56EF  cacd0e         JP Z,0ECD             
  56F2  3a0fce         LD A,(CE0F)           
  56F5  3c             INC A                 
L0A_56F6:      ; vient de 0A:56CF
  56F6  5f             LD E,A                
  56F7  50             LD D,B                
  56F8  2a84c3         LD HL,(C384)          
  56FB  19             ADD HL,DE             
  56FC  2284c3         LD (C384),HL          
  56FF  cde030         CALL 30E0             
  5702  c32b00         JP 002B               

; descripteur de contexte : 6 routines puis 1 octet
  5705  dw 5712h        ; L0A_5712
  5707  dw 593Ah        ; L0A_593A
  5709  dw 5961h        ; L0A_5961
  570B  dw 562Ah        ; L0A_562A
  570D  dw 597Ch        ; L0A_597C
  570F  dw 59A0h        ; L0A_59A0
  5711  db 0Eh

L0A_5712:      ; partie de l'écran écran de calcul (contexte 0A:5705h)
  5712  0601           LD B,01               
  5714  fdcb2466       BIT 4,(IY+36)         
  5718  c4c629         CALL NZ,29C6          
  571B  c0             RET NZ                
  571C  fe06           CP 06                 
  571E  c22458         JP NZ,5824            
  5721  cd5218         CALL 1852             
  5724  210000         LD HL,0000            
  5727  2257d0         LD (D057),HL          
  572A  cd5902         CALL 0259             
  572D  cd6830         CALL 3068             
  5730  cd6e30         CALL 306E             
  5733  cad057         JP Z,57D0             
  5736  cd9e3c         CALL 3C9E             ; _newline
  5739  cd7430         CALL 3074             
  573C  cd7a30         CALL 307A             
  573F  cdf230         CALL 30F2             
  5742  cda516         CALL 16A5             
  5745  d7             RST 10                
  5746  eb             EX DE,HL              
  5747  78             LD A,B                
  5748  f5             PUSH AF               
  5749  e5             PUSH HL               
  574A  cd943d         CALL 3D94             
  574D  7a             LD A,D                
  574E  b7             OR A                  
  574F  205f           JR NZ,57B0            
  5751  7b             LD A,E                
  5752  b7             OR A                  
  5753  285b           JR Z,57B0             
  5755  fe7f           CP 7F                 
  5757  3057           JR NC,57B0            
  5759  4b             LD C,E                
  575A  0c             INC C                 
  575B  0c             INC C                 
  575C  0600           LD B,00               
  575E  ed5b2ace       LD DE,(CE2A)          
L0A_5762:      ; vient de 0A:577D
  5762  21acce         LD HL,CEAC            
  5765  b7             OR A                  
  5766  ed52           SBC HL,DE             
  5768  ed42           SBC HL,BC             
  576A  3013           JR NC,577F            
  576C  3aacce         LD A,(CEAC)           
  576F  3d             DEC A                 
  5770  32acce         LD (CEAC),A           
  5773  3c             INC A                 
  5774  c5             PUSH BC               
  5775  cd6f18         CALL 186F             
  5778  ed532ace       LD (CE2A),DE          
  577C  c1             POP BC                
  577D  18e3           JR 5762               

L0A_577F:      ; vient de 0A:576A
  577F  c5             PUSH BC               
  5780  09             ADD HL,BC             
  5781  3e80           LD A,80               
  5783  95             SUB L                 
  5784  f5             PUSH AF               
  5785  6f             LD L,A                
  5786  eb             EX DE,HL              
  5787  09             ADD HL,BC             
  5788  222ace         LD (CE2A),HL          
  578B  f1             POP AF                
  578C  2809           JR Z,5797             
  578E  2b             DEC HL                
  578F  d5             PUSH DE               
  5790  5d             LD E,L                
  5791  54             LD D,H                
  5792  ed42           SBC HL,BC             
  5794  c1             POP BC                
  5795  edb8           LDDR                  
L0A_5797:      ; vient de 0A:578C
  5797  212cce         LD HL,CE2C            
  579A  af             XOR A                 
  579B  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  579E  e1             POP HL                
  579F  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  57A2  e1             POP HL                
  57A3  f1             POP AF                
  57A4  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  57A7  cd643d         CALL 3D64             ; _mm_ldir
  57AA  21acce         LD HL,CEAC            
  57AD  34             INC (HL)              
  57AE  1802           JR 57B2               

L0A_57B0:      ; vient de 0A:574F, 0A:5753, 0A:5757
  57B0  e1             POP HL                
  57B1  f1             POP AF                
L0A_57B2:      ; vient de 0A:57AE
  57B2  cda516         CALL 16A5             
  57B5  d7             RST 10                
  57B6  e5             PUSH HL               
  57B7  cda016         CALL 16A0             
  57BA  d7             RST 10                
  57BB  11faff         LD DE,FFFA            
  57BE  19             ADD HL,DE             
  57BF  3623           LD (HL),23            
  57C1  e1             POP HL                
  57C2  19             ADD HL,DE             
  57C3  3621           LD (HL),21            
  57C5  cde429         CALL 29E4             
  57C8  cd7a30         CALL 307A             
  57CB  cdc80e         CALL 0EC8             
  57CE  1806           JR 57D6               

L0A_57D0:      ; vient de 0A:5733
  57D0  cd7a30         CALL 307A             
  57D3  cdf230         CALL 30F2             
L0A_57D6:      ; vient de 0A:57CE
  57D6  97             SUB A                 
  57D7  3206c0         LD (C006),A           
  57DA  fdcb0cf6       SET 6,(IY+12)         ; curflags
  57DE  fdcb00ee       SET 5,(IY+0)          ; trigflags
  57E2  cd205a         CALL 5A20             
  57E5  cdd031         CALL 31D0             
  57E8  fdcb0cb6       RES 6,(IY+12)         ; curflags
  57EC  cd881d         CALL 1D88             
  57EF  fdcb0256       BIT 2,(IY+2)          ; plotdisp (plotflags/grfmodeflags)
  57F3  2810           JR Z,5805             
  57F5  cd0c5a         CALL 5A0C             
  57F8  21b309         LD HL,09B3            
  57FB  cdc105         CALL 05C1             
  57FE  3eff           LD A,FF               
  5800  0e00           LD C,00               
  5802  c30e07         JP 070E               

L0A_5805:      ; vient de 0A:57F3
  5805  cd0b00         CALL 000B             
  5808  2805           JR Z,580F             
  580A  cdec30         CALL 30EC             
  580D  1812           JR 5821               

L0A_580F:      ; vient de 0A:5808
  580F  fdcb1d66       BIT 4,(IY+29)         
  5813  2805           JR Z,581A             
  5815  cd0833         CALL 3308             
  5818  1807           JR 5821               

L0A_581A:      ; vient de 0A:5813
  581A  fdcb006e       BIT 5,(IY+0)          ; trigflags
  581E  c4322a         CALL NZ,2A32          
L0A_5821:      ; vient de 0A:580D, 0A:5818
  5821  c30c5a         JP 5A0C               

L0A_5824:      ; touches de l'écran de calcul : flèches vers l'écran des statistiques ou le résultat défilant ; vient de 0A:571E
  5824  fdcb1d66       BIT 4,(IY+29)         
  5828  2830           JR Z,585A             
  582A  fe03           CP 03                 
  582C  caf22a         JP Z,2AF2             
  582F  fe04           CP 04                 
  5831  caf82a         JP Z,2AF8             
  5834  fe02           CP 02                 
  5836  2814           JR Z,584C             
  5838  fe01           CP 01                 
  583A  2810           JR Z,584C             
  583C  fdcb1da6       RES 4,(IY+29)         
  5840  fdcb019e       RES 3,(IY+1)          
  5844  f5             PUSH AF               
  5845  af             XOR A                 
  5846  323dd1         LD (D13D),A           
  5849  f1             POP AF                
  584A  180e           JR 585A               

L0A_584C:      ; vient de 0A:5836, 0A:583A
  584C  fdcb015e       BIT 3,(IY+1)          
  5850  2824           JR Z,5876             
  5852  fe02           CP 02                 
  5854  ca3e2a         JP Z,2A3E             
  5857  c3442a         JP 2A44               

L0A_585A:      ; vient de 0A:5828, 0A:584A
  585A  fdcb015e       BIT 3,(IY+1)          
  585E  2816           JR Z,5876             
  5860  fe02           CP 02                 
  5862  ca4a2a         JP Z,2A4A             
  5865  fe01           CP 01                 
  5867  ca5c2a         JP Z,2A5C             
  586A  fe03           CP 03                 
  586C  ca502a         JP Z,2A50             
  586F  fe04           CP 04                 
  5871  ca562a         JP Z,2A56             
  5874  181e           JR 5894               

L0A_5876:      ; vient de 0A:5850, 0A:585E
  5876  fe02           CP 02                 
  5878  ca8030         JP Z,3080             
  587B  fe01           CP 01                 
  587D  ca8630         JP Z,3086             
  5880  fe03           CP 03                 
  5882  ca8c30         JP Z,308C             
  5885  fe04           CP 04                 
L0A_5887:      ; partie de l'écran écran de calcul (contexte 0A:5705h)
  5887  ca9230         JP Z,3092             
  588A  fe87           CP 87                 
  588C  ca9830         JP Z,3098             
  588F  fe88           CP 88                 
  5891  ca9e30         JP Z,309E             
L0A_5894:      ; vient de 0A:5874
  5894  fe0a           CP 0A                 
  5896  caa430         JP Z,30A4             
  5899  fe09           CP 09                 
  589B  200a           JR NZ,58A7            
  589D  fdcb05a6       RES 4,(IY+5)          ; textflags
  58A1  cdaa30         CALL 30AA             
  58A4  c3b030         JP 30B0               

L0A_58A7:      ; vient de 0A:589B
  58A7  fe08           CP 08                 
  58A9  201e           JR NZ,58C9            
  58AB  cd6e30         CALL 306E             
  58AE  2009           JR NZ,58B9            
  58B0  cd803c         CALL 3C80             
  58B3  fdcb019e       RES 3,(IY+1)          
  58B7  1806           JR 58BF               

L0A_58B9:      ; vient de 0A:58AE
  58B9  cdb630         CALL 30B6             
  58BC  cdc23c         CALL 3CC2             
L0A_58BF:      ; vient de 0A:58B7
  58BF  cdbc30         CALL 30BC             
  58C2  fdcb0cee       SET 5,(IY+12)         ; curflags
  58C6  c35902         JP 0259               

L0A_58C9:      ; vient de 0A:58A9
  58C9  fe17           CP 17                 
  58CB  cac230         JP Z,30C2             
  58CE  fe77           CP 77                 
  58D0  c2ff58         JP NZ,58FF            
  58D3  cdb630         CALL 30B6             
  58D6  fdcb019e       RES 3,(IY+1)          
  58DA  fdcb0cee       SET 5,(IY+12)         ; curflags
  58DE  cd5902         CALL 0259             
  58E1  cd5718         CALL 1857             
  58E4  cd682a         CALL 2A68             
  58E7  380d           JR C,58F6             
  58E9  fdcb0cae       RES 5,(IY+12)         ; curflags
  58ED  cddc2b         CALL 2BDC             
  58F0  cd6830         CALL 3068             
  58F3  c3d63a         JP 3AD6               

L0A_58F6:      ; vient de 0A:58E7
  58F6  cdbc30         CALL 30BC             
  58F9  cdc23c         CALL 3CC2             
  58FC  c3cd0e         JP 0ECD               

L0A_58FF:      ; vient de 0A:58D0
  58FF  79             LD A,C                
  5900  fe1c           CP 1C                 
  5902  cc7102         CALL Z,0271           
  5905  b7             OR A                  
  5906  c8             RET Z                 
  5907  fdcb019e       RES 3,(IY+1)          
  590B  fdcb0c6e       BIT 5,(IY+12)         ; curflags
  590F  2823           JR Z,5934             
  5911  fdcb0e7e       BIT 7,(IY+14)         
  5915  2019           JR NZ,5930            
  5917  fdcb107e       BIT 7,(IY+16)         
  591B  fdcb10be       RES 7,(IY+16)         
  591F  2009           JR NZ,592A            
  5921  21295a         LD HL,5A29            
  5924  cdf024         CALL 24F0             
  5927  79             LD A,C                
  5928  2806           JR Z,5930             
L0A_592A:      ; vient de 0A:591F
  592A  212325         LD HL,2523            
  592D  cdd829         CALL 29D8             
L0A_5930:      ; vient de 0A:5915, 0A:5928
  5930  fdcb0cae       RES 5,(IY+12)         ; curflags
L0A_5934:      ; vient de 0A:590F
  5934  cdc830         CALL 30C8             
  5937  c3ce30         JP 30CE               

L0A_593A:      ; partie de l'écran écran de calcul (contexte 0A:5705h)
  593A  0603           LD B,03               
  593C  fdcb2466       BIT 4,(IY+36)         
  5940  c4c629         CALL NZ,29C6          
  5943  c0             RET NZ                
  5944  cdee3a         CALL 3AEE             
  5947  fdcb0156       BIT 2,(IY+1)          
  594B  2810           JR Z,595D             
  594D  2a5dd0         LD HL,(D05D)          
  5950  ed5b5ad0       LD DE,(D05A)          
  5954  b7             OR A                  
  5955  ed52           SBC HL,DE             
  5957  2257d0         LD (D057),HL          
  595A  cd7a30         CALL 307A             
L0A_595D:      ; vient de 0A:594B
  595D  cdf230         CALL 30F2             
  5960  c9             RET                   

L0A_5961:      ; partie de l'écran écran de calcul (contexte 0A:5705h)
  5961  0604           LD B,04               
  5963  fdcb2466       BIT 4,(IY+36)         
  5967  c4c629         CALL NZ,29C6          
  596A  c0             RET NZ                
  596B  fdcb0c76       BIT 6,(IY+12)         ; curflags
  596F  cc881d         CALL Z,1D88           
  5972  cd5218         CALL 1852             
  5975  3aefc3         LD A,(C3EF)           
  5978  32f0c3         LD (C3F0),A           
  597B  c9             RET                   

L0A_597C:      ; partie de l'écran écran de calcul (contexte 0A:5705h)
  597C  0606           LD B,06               
  597E  fdcb2466       BIT 4,(IY+36)         
  5982  c4c629         CALL NZ,29C6          
  5985  c0             RET NZ                
  5986  cd2033         CALL 3320             
  5989  cd803c         CALL 3C80             
  598C  cd0c5a         CALL 5A0C             
  598F  fdcb0cae       RES 5,(IY+12)         ; curflags
  5993  cda516         CALL 16A5             
  5996  cd6e2a         CALL 2A6E             
  5999  dacd0e         JP C,0ECD             
  599C  cde030         CALL 30E0             
  599F  c9             RET                   

L0A_59A0:      ; partie de l'écran écran de calcul (contexte 0A:5705h)
  59A0  f5             PUSH AF               
  59A1  c5             PUSH BC               
  59A2  fdcb2466       BIT 4,(IY+36)         
  59A6  280c           JR Z,59B4             
  59A8  c1             POP BC                
  59A9  f1             POP AF                
  59AA  48             LD C,B                
  59AB  0607           LD B,07               
  59AD  cdc629         CALL 29C6             
  59B0  c0             RET NZ                
  59B1  41             LD B,C                
  59B2  1802           JR 59B6               

L0A_59B4:      ; vient de 0A:59A6
  59B4  c1             POP BC                
  59B5  f1             POP AF                
L0A_59B6:      ; vient de 0A:59B2
  59B6  3822           JR C,59DA             
  59B8  3a0fc0         LD A,(C00F)           ; _curRow
  59BB  80             ADD A,B               
  59BC  d607           SUB 07                
  59BE  fe01           CP 01                 
  59C0  f8             RET M                 
  59C1  47             LD B,A                
  59C2  210fc0         LD HL,C00F            ; adresse de _curRow
L0A_59C5:      ; vient de 0A:59D0
  59C5  cdc43a         CALL 3AC4             
  59C8  fdcb015e       BIT 3,(IY+1)          
  59CC  c4622a         CALL NZ,2A62          
  59CF  35             DEC (HL)              
  59D0  10f3           DJNZ 59C5             
  59D2  fdcb1d66       BIT 4,(IY+29)         
  59D6  c8             RET Z                 
  59D7  c3fe2a         JP 2AFE               

L0A_59DA:      ; vient de 0A:59B6
  59DA  cd382a         CALL 2A38             
  59DD  cd123b         CALL 3B12             
  59E0  fdcb1d66       BIT 4,(IY+29)         
  59E4  2803           JR Z,59E9             
  59E6  c3042b         JP 2B04               

L0A_59E9:      ; vient de 0A:59E4
  59E9  c3b030         JP 30B0               

L0A_59EC:      ; installe le contexte 0A:5705h : écran de calcul ; vient de 00:2DC8
  59EC  cda516         CALL 16A5             
  59EF  210000         LD HL,0000            
  59F2  cd941f         CALL 1F94             ; _CREATEPROG
  59F5  cda016         CALL 16A0             
  59F8  210000         LD HL,0000            
  59FB  2257d0         LD (D057),HL          
  59FE  cd941f         CALL 1F94             ; _CREATEPROG
  5A01  210557         LD HL,5705            
  5A04  cddc07         CALL 07DC             
  5A07  3e01           LD A,01               
  5A09  32b4c1         LD (C1B4),A           
L0A_5A0C:      ; écran de calcul : remet à zéro la ligne de saisie ! ; vient de 00:3DF4, 0A:5678, 0A:57F5, 0A:5821, 0A:598C
  5A0C  0602           LD B,02               
  5A0E  fdcb2466       BIT 4,(IY+36)         
  5A12  c4c629         CALL NZ,29C6          
  5A15  c0             RET NZ                
  5A16  cda016         CALL 16A0             
  5A19  cde429         CALL 29E4             
  5A1C  fdcb0cb6       RES 6,(IY+12)         ; curflags
L0A_5A20:      ; partie de l'écran écran de calcul (contexte 0A:5705h) ; vient de 0A:57E2
  5A20  fdcb0cee       SET 5,(IY+12)         ; curflags
  5A24  fdcb05a6       RES 4,(IY+5)          ; textflags
  5A28  c9             RET                   

  5A29  db 00h,00h,F6h,13h,22h,ACh,00h,50h,00h,00h,00h,40h

  5A35  ds 15, 00h            ; remplissage

L0A_5A44:      ; vient de 0A:5A6E, 0A:5AEA
  5A44  210000         LD HL,0000            
  5A47  116a5a         LD DE,5A6A            
L0A_5A4A:      ; vient de 0A:5A5F
  5A4A  f5             PUSH AF               
  5A4B  d5             PUSH DE               
  5A4C  e5             PUSH HL               
  5A4D  eb             EX DE,HL              
  5A4E  cd3300         CALL 0033             
  5A51  cd995c         CALL 5C99             
  5A54  e1             POP HL                
  5A55  09             ADD HL,BC             
  5A56  010a00         LD BC,000A            
  5A59  09             ADD HL,BC             
  5A5A  d1             POP DE                
  5A5B  1b             DEC DE                
  5A5C  1b             DEC DE                
  5A5D  f1             POP AF                
  5A5E  3d             DEC A                 
  5A5F  20e9           JR NZ,5A4A            
  5A61  c9             RET                   

; Adresses des coefficients e, d, c, b et a du bloc statistique (C505h à C4DDh), lues à rebours depuis 5A6Ah par 5A47h
  5A62  dw C505h,C4FBh,C4F1h,C4E7h,C4DDh

L0A_5A6C:      ; vient de 0A:5B67
  5A6C  3e04           LD A,04               
  5A6E  cd445a         CALL 5A44             
  5A71  01eeff         LD BC,FFEE            
  5A74  cdb85c         CALL 5CB8             
  5A77  f5             PUSH AF               
  5A78  e5             PUSH HL               
  5A79  21ddc4         LD HL,C4DD            
  5A7C  cd995c         CALL 5C99             
  5A7F  e1             POP HL                
  5A80  f1             POP AF                
  5A81  cdcb5c         CALL 5CCB             
  5A84  0e71           LD C,71               
  5A86  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
  5A89  0e10           LD C,10               
  5A8B  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
  5A8E  0e44           LD C,44               
  5A90  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
  5A93  0e31           LD C,31               
  5A95  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
  5A98  0e00           LD C,00               
  5A9A  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
  5A9D  0e60           LD C,60               
  5A9F  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
  5AA2  f5             PUSH AF               
  5AA3  e5             PUSH HL               
  5AA4  21e7c4         LD HL,C4E7            
  5AA7  cd995c         CALL 5C99             
  5AAA  e1             POP HL                
  5AAB  f1             POP AF                
  5AAC  cdcb5c         CALL 5CCB             
  5AAF  0ea7           LD C,A7               
  5AB1  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
  5AB4  0e10           LD C,10               
  5AB6  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
  5AB9  f5             PUSH AF               
  5ABA  e5             PUSH HL               
  5ABB  21f1c4         LD HL,C4F1            
  5ABE  cd995c         CALL 5C99             
  5AC1  e1             POP HL                
  5AC2  f1             POP AF                
  5AC3  cdcb5c         CALL 5CCB             
  5AC6  cda05c         CALL 5CA0             
  5AC9  0e11           LD C,11               
  5ACB  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
  5ACE  0e11           LD C,11               
  5AD0  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
  5AD3  0e60           LD C,60               
  5AD5  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
  5AD8  f5             PUSH AF               
  5AD9  e5             PUSH HL               
  5ADA  21fbc4         LD HL,C4FB            
  5ADD  cd995c         CALL 5C99             
  5AE0  e1             POP HL                
  5AE1  f1             POP AF                
  5AE2  cdcb5c         CALL 5CCB             
  5AE5  c3f55b         JP 5BF5               

L0A_5AE8:      ; vient de 0A:5B62
  5AE8  3e04           LD A,04               
  5AEA  cd445a         CALL 5A44             
  5AED  01e9ff         LD BC,FFE9            
  5AF0  cdb85c         CALL 5CB8             
  5AF3  f5             PUSH AF               
  5AF4  e5             PUSH HL               
  5AF5  21ddc4         LD HL,C4DD            
  5AF8  cd995c         CALL 5C99             
  5AFB  e1             POP HL                
  5AFC  f1             POP AF                
  5AFD  cdcb5c         CALL 5CCB             
  5B00  0e70           LD C,70               
  5B02  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
  5B05  0eaa           LD C,AA               
  5B07  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
  5B0A  0e10           LD C,10               
  5B0C  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
  5B0F  f5             PUSH AF               
  5B10  e5             PUSH HL               
  5B11  21e7c4         LD HL,C4E7            
  5B14  cd995c         CALL 5C99             
  5B17  e1             POP HL                
  5B18  f1             POP AF                
  5B19  cdcb5c         CALL 5CCB             
  5B1C  cda05c         CALL 5CA0             
  5B1F  0e60           LD C,60               
  5B21  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
  5B24  f5             PUSH AF               
  5B25  e5             PUSH HL               
  5B26  21f1c4         LD HL,C4F1            
  5B29  cd995c         CALL 5C99             
  5B2C  e1             POP HL                
  5B2D  f1             POP AF                
  5B2E  cdcb5c         CALL 5CCB             
  5B31  0e11           LD C,11               
  5B33  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
  5B36  0e60           LD C,60               
  5B38  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
  5B3B  f5             PUSH AF               
  5B3C  e5             PUSH HL               
  5B3D  21fbc4         LD HL,C4FB            
  5B40  cd995c         CALL 5C99             
  5B43  e1             POP HL                
  5B44  f1             POP AF                
  5B45  cdcb5c         CALL 5CCB             
  5B48  c3f55b         JP 5BF5               

  5B4B  cd670f         CALL 0F67             
  5B4E  c9             RET                   

L0A_5B4F:      ; vient de 00:2A08
  5B4F  fdcb1d6e       BIT 5,(IY+29)         
  5B53  c0             RET NZ                
  5B54  3a14c4         LD A,(C414)           
  5B57  fe09           CP 09                 
  5B59  c8             RET Z                 
  5B5A  21935c         LD HL,5C93            
  5B5D  cd410f         CALL 0F41             
  5B60  fe0c           CP 0C                 
  5B62  cae85a         JP Z,5AE8             
  5B65  fe0b           CP 0B                 
  5B67  ca6c5a         JP Z,5A6C             
  5B6A  fe04           CP 04                 
  5B6C  d2f95b         JP NC,5BF9            
  5B6F  21ddc4         LD HL,C4DD            
  5B72  cd995c         CALL 5C99             
  5B75  c5             PUSH BC               
  5B76  21e7c4         LD HL,C4E7            
  5B79  cd995c         CALL 5C99             
  5B7C  e1             POP HL                
  5B7D  09             ADD HL,BC             
  5B7E  010800         LD BC,0008            
  5B81  3a14c4         LD A,(C414)           
  5B84  b7             OR A                  
  5B85  2805           JR Z,5B8C             
  5B87  fe03           CP 03                 
  5B89  2801           JR Z,5B8C             
  5B8B  03             INC BC                
L0A_5B8C:      ; vient de 0A:5B85, 0A:5B89
  5B8C  09             ADD HL,BC             
  5B8D  e5             PUSH HL               
  5B8E  cd9a3d         CALL 3D9A             
  5B91  e1             POP HL                
  5B92  cd791f         CALL 1F79             ; _CREATEEQU
  5B95  cde218         CALL 18E2             ; _inc_ptr_bde
  5B98  cde218         CALL 18E2             ; _inc_ptr_bde
  5B9B  c5             PUSH BC               
  5B9C  d5             PUSH DE               
  5B9D  21ddc4         LD HL,C4DD            
  5BA0  cd995c         CALL 5C99             
  5BA3  e1             POP HL                
  5BA4  f1             POP AF                
  5BA5  cdcb5c         CALL 5CCB             
  5BA8  f5             PUSH AF               
  5BA9  e5             PUSH HL               
  5BAA  21e7c4         LD HL,C4E7            
  5BAD  cd995c         CALL 5C99             
  5BB0  e1             POP HL                
  5BB1  3a14c4         LD A,(C414)           
  5BB4  fe03           CP 03                 
  5BB6  2010           JR NZ,5BC8            
  5BB8  f1             POP AF                
  5BB9  c5             PUSH BC               
  5BBA  cda05c         CALL 5CA0             
  5BBD  0ef0           LD C,F0               
  5BBF  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
  5BC2  c1             POP BC                
  5BC3  cdcb5c         CALL 5CCB             
  5BC6  182d           JR 5BF5               

L0A_5BC8:      ; vient de 0A:5BB6
  5BC8  fe01           CP 01                 
  5BCA  1660           LD D,60               
  5BCC  2002           JR NZ,5BD0            
  5BCE  1670           LD D,70               
L0A_5BD0:      ; vient de 0A:5BCC
  5BD0  f1             POP AF                
  5BD1  c5             PUSH BC               
  5BD2  4a             LD C,D                
  5BD3  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
  5BD6  c1             POP BC                
  5BD7  cdcb5c         CALL 5CCB             
  5BDA  f5             PUSH AF               
  5BDB  e5             PUSH HL               
  5BDC  3a14c4         LD A,(C414)           
  5BDF  b7             OR A                  
  5BE0  2004           JR NZ,5BE6            
  5BE2  e1             POP HL                
  5BE3  f1             POP AF                
  5BE4  180c           JR 5BF2               

L0A_5BE6:      ; vient de 0A:5BE0
  5BE6  3d             DEC A                 
  5BE7  0ea6           LD C,A6               
  5BE9  2002           JR NZ,5BED            
  5BEB  0ef0           LD C,F0               
L0A_5BED:      ; vient de 0A:5BE9
  5BED  e1             POP HL                
  5BEE  f1             POP AF                
  5BEF  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
L0A_5BF2:      ; vient de 0A:5BE4
  5BF2  cda05c         CALL 5CA0             
L0A_5BF5:      ; vient de 0A:5AE5, 0A:5B48, 0A:5BC6, 0A:5C68
  5BF5  cd670f         CALL 0F67             
  5BF8  c9             RET                   

L0A_5BF9:      ; vient de 0A:5B6C
  5BF9  cd8916         CALL 1689             
  5BFC  d7             RST 10                
  5BFD  dac00e         JP C,0EC0             
  5C00  cd0632         CALL 3206             
  5C03  78             LD A,B                
  5C04  eb             EX DE,HL              
  5C05  cd943d         CALL 3D94             
  5C08  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  5C0B  7b             LD A,E                
  5C0C  210000         LD HL,0000            
L0A_5C0F:      ; vient de 0A:5C21
  5C0F  f5             PUSH AF               
  5C10  e5             PUSH HL               
  5C11  cd8438         CALL 3884             ; _ABS_MOV10TOOP1_noset
  5C14  3e16           LD A,16               
  5C16  cdde2f         CALL 2FDE             
  5C19  e1             POP HL                
  5C1A  09             ADD HL,BC             
  5C1B  010a00         LD BC,000A            
  5C1E  09             ADD HL,BC             
  5C1F  f1             POP AF                
  5C20  3d             DEC A                 
  5C21  20ec           JR NZ,5C0F            
  5C23  01f4ff         LD BC,FFF4            
  5C26  09             ADD HL,BC             
  5C27  e5             PUSH HL               
  5C28  cd9a3d         CALL 3D9A             
  5C2B  e1             POP HL                
  5C2C  cd791f         CALL 1F79             ; _CREATEEQU
  5C2F  78             LD A,B                
  5C30  eb             EX DE,HL              
  5C31  cd943d         CALL 3D94             
  5C34  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  5C37  cd5e3d         CALL 3D5E             
  5C3A  cd943d         CALL 3D94             
  5C3D  32f7c9         LD (C9F7),A           
  5C40  22f8c9         LD (C9F8),HL          
  5C43  7b             LD A,E                
  5C44  f5             PUSH AF               
  5C45  cdfc35         CALL 35FC             
L0A_5C48:      ; vient de 0A:5C91
  5C48  f5             PUSH AF               
  5C49  e5             PUSH HL               
  5C4A  3af7c9         LD A,(C9F7)           
  5C4D  2af8c9         LD HL,(C9F8)          
  5C50  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
  5C53  cd1235         CALL 3512             
  5C56  32f7c9         LD (C9F7),A           
  5C59  22f8c9         LD (C9F8),HL          
  5C5C  3e16           LD A,16               
  5C5E  cdde2f         CALL 2FDE             
  5C61  e1             POP HL                
  5C62  f1             POP AF                
  5C63  cdcb5c         CALL 5CCB             
  5C66  c1             POP BC                
  5C67  05             DEC B                 
  5C68  288b           JR Z,5BF5             
  5C6A  cda05c         CALL 5CA0             
  5C6D  4f             LD C,A                
  5C6E  78             LD A,B                
  5C6F  3d             DEC A                 
  5C70  79             LD A,C                
  5C71  2818           JR Z,5C8B             
  5C73  0ef0           LD C,F0               
  5C75  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
  5C78  0e44           LD C,44               
  5C7A  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
  5C7D  f5             PUSH AF               
  5C7E  78             LD A,B                
  5C7F  c630           ADD A,30              
  5C81  4f             LD C,A                
  5C82  f1             POP AF                
  5C83  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
L0A_5C86:
  5C86  0e00           LD C,00               
  5C88  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
L0A_5C8B:      ; vient de 0A:5C71
  5C8B  0e60           LD C,60               
  5C8D  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
  5C90  c5             PUSH BC               
  5C91  18b5           JR 5C48               

L0A_5C93:      ; reprise après une erreur, filet posé en 0A:5B5A
  5C93  cd9f19         CALL 199F             
  5C96  c3160f         JP 0F16               

L0A_5C99:      ; 13 références
  5C99  e7             RST 20                
  5C9A  3e16           LD A,16               
  5C9C  cdde2f         CALL 2FDE             
  5C9F  c9             RET                   

L0A_5CA0:      ; 6 références
  5CA0  0e32           LD C,32               
  5CA2  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
  5CA5  0e01           LD C,01               
  5CA7  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
  5CAA  0e78           LD C,78               
_writeb_inc_ahl:      ; 29 références
  5CAC  f5             PUSH AF               
  5CAD  e5             PUSH HL               
  5CAE  cd8018         CALL 1880             ; _load_ram_ahl
  5CB1  71             LD (HL),C             
  5CB2  e1             POP HL                
  5CB3  f1             POP AF                
  5CB4  cdce18         CALL 18CE             ; _inc_ptr_ahl
  5CB7  c9             RET                   

L0A_5CB8:      ; vient de 0A:5A74, 0A:5AF0
  5CB8  09             ADD HL,BC             
  5CB9  e5             PUSH HL               
  5CBA  cd9a3d         CALL 3D9A             
  5CBD  e1             POP HL                
  5CBE  cd791f         CALL 1F79             ; _CREATEEQU
  5CC1  eb             EX DE,HL              
  5CC2  78             LD A,B                
  5CC3  cd943d         CALL 3D94             
  5CC6  c9             RET                   

  5CC7  db D1h,E1h,F1h,D5h

L0A_5CCB:      ; 13 références
  5CCB  c5             PUSH BC               
  5CCC  f5             PUSH AF               
  5CCD  119fc0         LD DE,C09F            ; adresse de _OP3
  5CD0  1a             LD A,(DE)             
  5CD1  fe1a           CP 1A                 
  5CD3  3e44           LD A,44               
  5CD5  2003           JR NZ,5CDA            
  5CD7  12             LD (DE),A             
  5CD8  3ea1           LD A,A1               
L0A_5CDA:      ; vient de 0A:5CD5
  5CDA  4f             LD C,A                
  5CDB  eb             EX DE,HL              
  5CDC  af             XOR A                 
  5CDD  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  5CE0  eb             EX DE,HL              
  5CE1  f1             POP AF                
  5CE2  cdac5c         CALL 5CAC             ; _writeb_inc_ahl
  5CE5  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  5CE8  e1             POP HL                
  5CE9  23             INC HL                
  5CEA  af             XOR A                 
  5CEB  cd3638         CALL 3836             
  5CEE  cdfc35         CALL 35FC             
  5CF1  c9             RET                   

L0A_5CF2:      ; vient de 00:33B0
  5CF2  fdcb1c86       RES 0,(IY+28)         
  5CF6  cdfc61         CALL 61FC             
  5CF9  cdd23b         CALL 3BD2             
  5CFC  fe10           CP 10                 
  5CFE  c2d15d         JP NZ,5DD1            
  5D01  cdb35d         CALL 5DB3             
  5D04  f5             PUSH AF               
  5D05  cdd23b         CALL 3BD2             
  5D08  cdea32         CALL 32EA             
  5D0B  cdb35d         CALL 5DB3             
  5D0E  c1             POP BC                
  5D0F  b8             CP B                  
  5D10  cad15d         JP Z,5DD1             
  5D13  32d9ce         LD (CED9),A           
  5D16  78             LD A,B                
  5D17  32cece         LD (CECE),A           
  5D1A  af             XOR A                 
  5D1B  f5             PUSH AF               
  5D1C  cde03c         CALL 3CE0             
  5D1F  fe2f           CP 2F                 
  5D21  2030           JR NZ,5D53            
  5D23  cd585d         CALL 5D58             
  5D26  32e4ce         LD (CEE4),A           
  5D29  22e5ce         LD (CEE5),HL          
  5D2C  cd585d         CALL 5D58             
  5D2F  32e7ce         LD (CEE7),A           
  5D32  22e8ce         LD (CEE8),HL          
  5D35  cde03c         CALL 3CE0             
  5D38  fe2f           CP 2F                 
  5D3A  2017           JR NZ,5D53            
  5D3C  3acece         LD A,(CECE)           
  5D3F  b7             OR A                  
  5D40  cad15d         JP Z,5DD1             
  5D43  3ad9ce         LD A,(CED9)           
  5D46  b7             OR A                  
  5D47  cad15d         JP Z,5DD1             
  5D4A  cd585d         CALL 5D58             
  5D4D  32eace         LD (CEEA),A           
  5D50  22ebce         LD (CEEB),HL          
L0A_5D53:      ; vient de 0A:5D21, 0A:5D3A
  5D53  cda634         CALL 34A6             
  5D56  f1             POP AF                
  5D57  c9             RET                   

L0A_5D58:      ; vient de 0A:5D23, 0A:5D2C, 0A:5D4A
  5D58  cdd23b         CALL 3BD2             
  5D5B  cdea32         CALL 32EA             
  5D5E  cdf032         CALL 32F0             
  5D61  cd1a33         CALL 331A             
  5D64  cda232         CALL 32A2             
  5D67  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  5D6A  110174         LD DE,7401            
  5D6D  b7             OR A                  
  5D6E  ed52           SBC HL,DE             
  5D70  2803           JR Z,5D75             
  5D72  cdb432         CALL 32B4             
L0A_5D75:      ; vient de 0A:5D70, 0A:5D7B
  5D75  cad50e         JP Z,0ED5             
  5D78  cdae32         CALL 32AE             
  5D7B  28f8           JR Z,5D75             
  5D7D  d7             RST 10                
  5D7E  3822           JR C,5DA2             
  5D80  f5             PUSH AF               
  5D81  e5             PUSH HL               
  5D82  3ae4ce         LD A,(CEE4)           
  5D85  2ae5ce         LD HL,(CEE5)          
  5D88  cd261c         CALL 1C26             
  5D8B  cad50e         JP Z,0ED5             
  5D8E  3ae7ce         LD A,(CEE7)           
  5D91  2ae8ce         LD HL,(CEE8)          
  5D94  cd261c         CALL 1C26             
  5D97  cad50e         JP Z,0ED5             
  5D9A  e1             POP HL                
  5D9B  f1             POP AF                
  5D9C  cd6c38         CALL 386C             
  5D9F  cd0520         CALL 2005             ; _delvar
L0A_5DA2:      ; vient de 0A:5D7E
  5DA2  cd4f22         CALL 224F             
  5DA5  e1             POP HL                
  5DA6  f1             POP AF                
  5DA7  3c             INC A                 
  5DA8  f5             PUSH AF               
  5DA9  e5             PUSH HL               
  5DAA  210000         LD HL,0000            
  5DAD  cd181f         CALL 1F18             ; _CREATERLIST
  5DB0  78             LD A,B                
  5DB1  eb             EX DE,HL              
  5DB2  c9             RET                   

L0A_5DB3:      ; vient de 0A:5D01, 0A:5D0B
  5DB3  cdf032         CALL 32F0             
  5DB6  fe3b           CP 3B                 
  5DB8  3017           JR NC,5DD1            
  5DBA  fe32           CP 32                 
  5DBC  3813           JR C,5DD1             
  5DBE  cdf632         CALL 32F6             
  5DC1  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  5DC4  fe02           CP 02                 
  5DC6  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  5DC9  280b           JR Z,5DD6             
  5DCB  3004           JR NC,5DD1            
  5DCD  fe74           CP 74                 
  5DCF  2803           JR Z,5DD4             
L0A_5DD1:      ; 10 références
  5DD1  c3a40e         JP 0EA4               

L0A_5DD4:      ; vient de 0A:5DCF
  5DD4  af             XOR A                 
  5DD5  c9             RET                   

L0A_5DD6:      ; vient de 0A:5DC9
  5DD6  fe51           CP 51                 
  5DD8  20f7           JR NZ,5DD1            
  5DDA  3a8cc0         LD A,(C08C)           ; _OP1M
  5DDD  fe31           CP 31                 
  5DDF  38f0           JR C,5DD1             
  5DE1  fe3a           CP 3A                 
  5DE3  30ec           JR NC,5DD1            
  5DE5  e61f           AND 1F                
  5DE7  c9             RET                   

L0A_5DE8:      ; vient de 00:349A, 0A:6660, 0A:666A, 0A:66B9
  5DE8  3293c0         LD (C093),A           ; _OP1EXT
  5DEB  cd6a14         CALL 146A             
  5DEE  2006           JR NZ,5DF6            
  5DF0  cd0e5e         CALL 5E0E             ; _CONVOP1
  5DF3  cb0a           RRC D                 
  5DF5  c8             RET Z                 
L0A_5DF6:      ; vient de 0A:5DEE, 0A:5E1F
  5DF6  c3bc0e         JP 0EBC               

L0A_5DF9:      ; vient de 0A:6158, 0A:6164
  5DF9  cd9916         CALL 1699             
  5DFC  cd7614         CALL 1476             
  5DFF  c29c0e         JP NZ,0E9C            
  5E02  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  5E05  1103fc         LD DE,FC03            
  5E08  cd0701         CALL 0107             
  5E0B  d29c0e         JP NC,0E9C            
_CONVOP1:      ; vient de 00:3CDA, 0A:5DF0, 0A:6522
  5E0E  3a8cc0         LD A,(C08C)           ; _OP1M
  5E11  b7             OR A                  
  5E12  cc2112         CALL Z,1221           ; _OP1SET0
  5E15  ed5b8ac0       LD DE,(C08A)          ; _OP1EXPM
  5E19  2103fc         LD HL,FC03            
  5E1C  b7             OR A                  
  5E1D  ed52           SBC HL,DE             
  5E1F  38d5           JR C,5DF6             
  5E21  45             LD B,L                
  5E22  218dc0         LD HL,C08D            ; adresse de _OP1+4
  5E25  2809           JR Z,5E30             
L0A_5E27:      ; vient de 0A:5E2E
  5E27  af             XOR A                 
  5E28  2b             DEC HL                
  5E29  ed67           RRD                   
  5E2B  23             INC HL                
  5E2C  ed67           RRD                   
  5E2E  10f7           DJNZ 5E27             
L0A_5E30:      ; vient de 0A:5E25
  5E30  cdae15         CALL 15AE             
  5E33  c9             RET                   

L0A_5E34:      ; exécute un réglage de mode par la table 5D97h ; vient de 00:319A
  5E34  21975d         LD HL,5D97            
  5E37  5f             LD E,A                
  5E38  1600           LD D,00               
  5E3A  19             ADD HL,DE             
  5E3B  19             ADD HL,DE             
  5E3C  cd3300         CALL 0033             
  5E3F  e9             JP (HL)               

L0A_5E40:      ; lève l'erreur A
  5E40  c3130f         JP 0F13               

; table de pointeurs vers du code
  5E43  dw 5EBFh        ; Radian : L0A_5EBF
  5E45  dw 5ECAh        ; Degree : L0A_5ECA
  5E47  dw 5E8Bh        ; Normal : L0A_5E8B
  5E49  dw 5E94h        ; Sci : L0A_5E94
  5E4B  dw 5E9Ah        ; Eng : L0A_5E9A
  5E4D  dw 5EA3h        ; Float : L0A_5EA3
  5E4F  dw 5E40h        ; L0A_5E40
  5E51  dw 5F03h        ; RectV : L0A_5F03
  5E53  dw 5F0Ch        ; CylV : L0A_5F0C
  5E55  dw 5F12h        ; SphereV : L0A_5F12
  5E57  dw 5F25h        ; Func : L0A_5F25
  5E59  dw 5F29h        ; Param : L0A_5F29
  5E5B  dw 5F2Dh        ; Pol : L0A_5F2D
  5E5D  dw 5F31h        ; DifEq : L0A_5F31
  5E5F  dw 5EFAh        ; Bin : L0A_5EFA
  5E61  dw 5EEFh        ; Oct : L0A_5EEF
  5E63  dw 5EE8h        ; Dec : L0A_5EE8
  5E65  dw 5ED5h        ; Hex : L0A_5ED5
  5E67  dw 5F20h        ; RectC : L0A_5F20
  5E69  dw 5F1Bh        ; PolarC : L0A_5F1B
  5E6B  dw 5EA9h        ; dxDer1 : L0A_5EA9
  5E6D  dw 5EB4h        ; dxNDer : L0A_5EB4
  5E6F  dw 5F4Dh        ; SeqG : L0A_5F4D
  5E71  dw 5F5Bh        ; SimulG : L0A_5F5B
  5E73  dw 5F35h        ; PolarGC : L0A_5F35
  5E75  dw 5F3Eh        ; RectGC : L0A_5F3E
  5E77  dw 5F43h        ; CoordOn : L0A_5F43
  5E79  dw 5F48h        ; CoordOff : L0A_5F48
  5E7B  dw 5F66h        ; DrawLine : L0A_5F66
  5E7D  dw 5F7Ah        ; DrawDot : L0A_5F7A
  5E7F  dw 5F85h        ; AxesOn : L0A_5F85
  5E81  dw 5F8Ch        ; AxesOff : L0A_5F8C
  5E83  dw 5F93h        ; GridOn : L0A_5F93
  5E85  dw 5F9Ah        ; GridOff : L0A_5F9A
  5E87  dw 5FA1h        ; LabelOn : L0A_5FA1
  5E89  dw 5FA6h        ; LabelOff : L0A_5FA6

L0A_5E8B:      ; exécute le réglage Normal
  5E8B  fdcb0a86       RES 0,(IY+10)         ; fmtExponent (fmtflags)
L0A_5E8F:      ; vient de 0A:5E98
  5E8F  fdcb0a8e       RES 1,(IY+10)         ; fmtEng (fmtflags)
  5E93  c9             RET                   

L0A_5E94:      ; exécute le réglage Sci
  5E94  fdcb0ac6       SET 0,(IY+10)         ; fmtExponent (fmtflags)
  5E98  18f5           JR 5E8F               

L0A_5E9A:      ; exécute le réglage Eng
  5E9A  fdcb0ac6       SET 0,(IY+10)         ; fmtExponent (fmtflags)
  5E9E  fdcb0ace       SET 1,(IY+10)         ; fmtEng (fmtflags)
  5EA2  c9             RET                   

L0A_5EA3:      ; exécute le réglage Float
  5EA3  3eff           LD A,FF               
  5EA5  3248d1         LD (D148),A           
  5EA8  c9             RET                   

L0A_5EA9:      ; exécute le réglage dxDer1
  5EA9  fdcb0846       BIT 0,(IY+8)          
  5EAD  c8             RET Z                 
  5EAE  fdcb0886       RES 0,(IY+8)          
  5EB2  1831           JR 5EE5               

L0A_5EB4:      ; exécute le réglage dxNDer
  5EB4  fdcb0846       BIT 0,(IY+8)          
  5EB8  c0             RET NZ                
  5EB9  fdcb08c6       SET 0,(IY+8)          
  5EBD  1826           JR 5EE5               

L0A_5EBF:      ; exécute le réglage Radian
  5EBF  fdcb0056       BIT 2,(IY+0)          ; trigdeg (trigflags)
  5EC3  c8             RET Z                 
  5EC4  fdcb0096       RES 2,(IY+0)          ; trigdeg (trigflags)
  5EC8  181b           JR 5EE5               

L0A_5ECA:      ; exécute le réglage Degree
  5ECA  fdcb0056       BIT 2,(IY+0)          ; trigdeg (trigflags)
  5ECE  c0             RET NZ                
  5ECF  fdcb00d6       SET 2,(IY+0)          ; trigdeg (trigflags)
  5ED3  1810           JR 5EE5               

L0A_5ED5:      ; exécute le réglage Hex
  5ED5  fd7e0a         LD A,(IY+10)          
  5ED8  cbd7           SET 2,A               
L0A_5EDA:      ; vient de 0A:5EED
  5EDA  cb9f           RES 3,A               
  5EDC  cba7           RES 4,A               
L0A_5EDE:      ; vient de 0A:5EF8
  5EDE  fdbe0a         CP (IY+10)            
  5EE1  c8             RET Z                 
  5EE2  fd770a         LD (IY+10),A          
L0A_5EE5:      ; vient de 0A:5EB2, 0A:5EBD, 0A:5EC8, 0A:5ED3, 0A:5F59
  5EE5  c3cc00         JP 00CC               

L0A_5EE8:      ; exécute le réglage Dec
  5EE8  fd7e0a         LD A,(IY+10)          
  5EEB  cb97           RES 2,A               
  5EED  18eb           JR 5EDA               

L0A_5EEF:      ; exécute le réglage Oct
  5EEF  fd7e0a         LD A,(IY+10)          
  5EF2  cbdf           SET 3,A               
  5EF4  cba7           RES 4,A               
L0A_5EF6:      ; vient de 0A:5F01
  5EF6  cb97           RES 2,A               
  5EF8  18e4           JR 5EDE               

L0A_5EFA:      ; exécute le réglage Bin
  5EFA  fd7e0a         LD A,(IY+10)          
  5EFD  cbe7           SET 4,A               
  5EFF  cb9f           RES 3,A               
  5F01  18f3           JR 5EF6               

L0A_5F03:      ; exécute le réglage RectV
  5F03  fdcb0ab6       RES 6,(IY+10)         ; fmtflags
L0A_5F07:      ; vient de 0A:5F10
  5F07  fdcb0abe       RES 7,(IY+10)         ; fmtflags
  5F0B  c9             RET                   

L0A_5F0C:      ; exécute le réglage CylV
  5F0C  fdcb0af6       SET 6,(IY+10)         ; fmtflags
  5F10  18f5           JR 5F07               

L0A_5F12:      ; exécute le réglage SphereV
  5F12  fdcb0af6       SET 6,(IY+10)         ; fmtflags
  5F16  fdcb0afe       SET 7,(IY+10)         ; fmtflags
  5F1A  c9             RET                   

L0A_5F1B:      ; exécute le réglage PolarC
  5F1B  fdcb0aee       SET 5,(IY+10)         ; fmtflags
  5F1F  c9             RET                   

L0A_5F20:      ; exécute le réglage RectC
  5F20  fdcb0aae       RES 5,(IY+10)         ; fmtflags
  5F24  c9             RET                   

L0A_5F25:      ; exécute le réglage Func
  5F25  cd3c3b         CALL 3B3C             
  5F28  c9             RET                   

L0A_5F29:      ; exécute le réglage Param
  5F29  cd483b         CALL 3B48             
  5F2C  c9             RET                   

L0A_5F2D:      ; exécute le réglage Pol
  5F2D  cd423b         CALL 3B42             
  5F30  c9             RET                   

L0A_5F31:      ; exécute le réglage DifEq
  5F31  cd4e3b         CALL 3B4E             
  5F34  c9             RET                   

L0A_5F35:      ; exécute le réglage PolarGC
  5F35  cd0201         CALL 0102             
  5F38  c0             RET NZ                
  5F39  fdcb04de       SET 3,(IY+4)          ; grfpolar (grfdbflags)
  5F3D  c9             RET                   

L0A_5F3E:      ; exécute le réglage RectGC
  5F3E  fdcb049e       RES 3,(IY+4)          ; grfpolar (grfdbflags)
  5F42  c9             RET                   

L0A_5F43:      ; exécute le réglage CoordOn
  5F43  fdcb04a6       RES 4,(IY+4)          ; grfnocoord (grfdbflags)
  5F47  c9             RET                   

L0A_5F48:      ; exécute le réglage CoordOff
  5F48  fdcb04e6       SET 4,(IY+4)          ; grfnocoord (grfdbflags)
  5F4C  c9             RET                   

L0A_5F4D:      ; exécute le réglage SeqG
  5F4D  fd7e04         LD A,(IY+4)           
  5F50  cb8f           RES 1,A               
L0A_5F52:      ; 7 références
  5F52  fdbe04         CP (IY+4)             
  5F55  c8             RET Z                 
  5F56  fd7704         LD (IY+4),A           
  5F59  188a           JR 5EE5               

L0A_5F5B:      ; exécute le réglage SimulG
  5F5B  cd0201         CALL 0102             
  5F5E  c0             RET NZ                
  5F5F  fd7e04         LD A,(IY+4)           
  5F62  cbcf           SET 1,A               
  5F64  18ec           JR 5F52               

L0A_5F66:      ; exécute le réglage DrawLine
  5F66  fd7e04         LD A,(IY+4)           
  5F69  cb87           RES 0,A               
L0A_5F6B:      ; vient de 0A:5F83
  5F6B  cd0201         CALL 0102             
  5F6E  20e2           JR NZ,5F52            
  5F70  f5             PUSH AF               
  5F71  e601           AND 01                
  5F73  4f             LD C,A                
  5F74  cd5a3b         CALL 3B5A             
  5F77  f1             POP AF                
  5F78  18d8           JR 5F52               

L0A_5F7A:      ; exécute le réglage DrawDot
  5F7A  cd0201         CALL 0102             
  5F7D  c0             RET NZ                
  5F7E  fd7e04         LD A,(IY+4)           
  5F81  cbc7           SET 0,A               
  5F83  18e6           JR 5F6B               

L0A_5F85:      ; exécute le réglage AxesOn
  5F85  fd7e04         LD A,(IY+4)           
  5F88  cbaf           RES 5,A               
  5F8A  18c6           JR 5F52               

L0A_5F8C:      ; exécute le réglage AxesOff
  5F8C  fd7e04         LD A,(IY+4)           
  5F8F  cbef           SET 5,A               
  5F91  18bf           JR 5F52               

L0A_5F93:      ; exécute le réglage GridOn
  5F93  fd7e04         LD A,(IY+4)           
  5F96  cbd7           SET 2,A               
  5F98  18b8           JR 5F52               

L0A_5F9A:      ; exécute le réglage GridOff
  5F9A  fd7e04         LD A,(IY+4)           
  5F9D  cb97           RES 2,A               
  5F9F  18b1           JR 5F52               

L0A_5FA1:      ; exécute le réglage LabelOn
  5FA1  fdcb04f6       SET 6,(IY+4)          ; grflabel (grfdbflags)
  5FA5  c9             RET                   

L0A_5FA6:      ; exécute le réglage LabelOff
  5FA6  fdcb04b6       RES 6,(IY+4)          ; grflabel (grfdbflags)
  5FAA  c9             RET                   

L0A_5FAB:      ; vient de 00:343A
  5FAB  fe02           CP 02                 
  5FAD  c2b40e         JP NZ,0EB4            
  5FB0  df             RST 18                
  5FB1  cd7823         CALL 2378             
  5FB4  cdee34         CALL 34EE             
  5FB7  fe64           CP 64                 
  5FB9  3041           JR NC,5FFC            
  5FBB  b7             OR A                  
  5FBC  283e           JR Z,5FFC             
  5FBE  f5             PUSH AF               
  5FBF  cddb21         CALL 21DB             
  5FC2  cdee34         CALL 34EE             
  5FC5  b7             OR A                  
  5FC6  2834           JR Z,5FFC             
  5FC8  fe08           CP 08                 
  5FCA  3030           JR NC,5FFC            
  5FCC  3d             DEC A                 
  5FCD  c1             POP BC                
  5FCE  f5             PUSH AF               
  5FCF  cdf300         CALL 00F3             
  5FD2  282b           JR Z,5FFF             
  5FD4  21efce         LD HL,CEEF            
L0A_5FD7:      ; vient de 0A:6019, 0A:6021, 0A:602B
  5FD7  78             LD A,B                
  5FD8  c1             POP BC                
  5FD9  3d             DEC A                 
  5FDA  cb2f           SRA A                 
  5FDC  f5             PUSH AF               
  5FDD  5f             LD E,A                
  5FDE  1600           LD D,00               
  5FE0  78             LD A,B                
  5FE1  d45012         CALL NC,1250          
  5FE4  47             LD B,A                
  5FE5  19             ADD HL,DE             
  5FE6  f1             POP AF                
  5FE7  7e             LD A,(HL)             
  5FE8  0ef0           LD C,F0               
  5FEA  3802           JR C,5FEE             
  5FEC  0e0f           LD C,0F               
L0A_5FEE:      ; vient de 0A:5FEA
  5FEE  a1             AND C                 
  5FEF  b0             OR B                  
  5FF0  77             LD (HL),A             
  5FF1  cdc500         CALL 00C5             
  5FF4  fdcb15ce       SET 1,(IY+21)         
  5FF8  cdf321         CALL 21F3             
  5FFB  c9             RET                   

L0A_5FFC:      ; vient de 0A:5FB9, 0A:5FBC, 0A:5FC6, 0A:5FCA, 0A:6026
  5FFC  c39c0e         JP 0E9C               

L0A_5FFF:      ; vient de 0A:5FD2
  5FFF  fe02           CP 02                 
  6001  3804           JR C,6007             
  6003  fe04           CP 04                 
  6005  3809           JR C,6010             
L0A_6007:      ; vient de 0A:6001
  6007  cd0201         CALL 0102             
  600A  2807           JR Z,6013             
  600C  fe06           CP 06                 
  600E  2003           JR NZ,6013            
L0A_6010:      ; vient de 0A:6005
  6010  c3d50e         JP 0ED5               

L0A_6013:      ; vient de 0A:600A, 0A:600E
  6013  2153cf         LD HL,CF53            
  6016  cdf800         CALL 00F8             
  6019  20bc           JR NZ,5FD7            
  601B  2121cf         LD HL,CF21            
  601E  cdfd00         CALL 00FD             
  6021  20b4           JR NZ,5FD7            
  6023  3e09           LD A,09               
  6025  b8             CP B                  
L0A_6026:
  6026  38d4           JR C,5FFC             
  6028  2185cf         LD HL,CF85            
  602B  18aa           JR 5FD7               

L0A_602D:      ; vient de 0A:60A7, 0A:60FC
  602D  eb             EX DE,HL              
  602E  70             LD (HL),B             
  602F  23             INC HL                
  6030  e5             PUSH HL               
  6031  eb             EX DE,HL              
  6032  cdc03b         CALL 3BC0             
  6035  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  6038  cd2811         CALL 1128             ; _MOV18
  603B  cdae3b         CALL 3BAE             
  603E  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  6041  cd2811         CALL 1128             ; _MOV18
  6044  eb             EX DE,HL              
  6045  3601           LD (HL),01            
  6047  23             INC HL                
  6048  3631           LD (HL),31            
  604A  110800         LD DE,0008            
  604D  19             ADD HL,DE             
  604E  3601           LD (HL),01            
  6050  d1             POP DE                
  6051  c3c500         JP 00C5               

L0A_6054:      ; vient de 0A:60BC, 0A:6108
  6054  d5             PUSH DE               
  6055  cde03c         CALL 3CE0             
  6058  280d           JR Z,6067             
  605A  cdec3c         CALL 3CEC             
  605D  d1             POP DE                
  605E  fe2f           CP 2F                 
  6060  c8             RET Z                 
  6061  cdf83c         CALL 3CF8             
L0A_6064:      ; vient de 0A:6068
  6064  f1             POP AF                
  6065  d1             POP DE                
  6066  c9             RET                   

L0A_6067:      ; vient de 0A:6058
  6067  d1             POP DE                
  6068  18fa           JR 6064               

L0A_606A:      ; vient de 0A:60AA, 0A:60B3, 0A:60FF
  606A  d5             PUSH DE               
  606B  cdc233         CALL 33C2             
  606E  cdb834         CALL 34B8             
  6071  d1             POP DE                
  6072  c9             RET                   

L0A_6073:      ; vient de 0A:609C, 0A:60C6
  6073  fe44           CP 44                 
  6075  c2a40e         JP NZ,0EA4            
  6078  e5             PUSH HL               
  6079  cdde32         CALL 32DE             
  607C  f5             PUSH AF               
  607D  cdde32         CALL 32DE             
  6080  b7             OR A                  
  6081  c29c0e         JP NZ,0E9C            
  6084  f1             POP AF                
  6085  e1             POP HL                
  6086  bc             CP H                  
  6087  d29c0e         JP NC,0E9C            
  608A  bd             CP L                  
  608B  da9c0e         JP C,0E9C             
  608E  d631           SUB 31                
  6090  c9             RET                   

L0A_6091:      ; vient de 00:33D4
  6091  d5             PUSH DE               
  6092  cda034         CALL 34A0             
  6095  cdde32         CALL 32DE             
  6098  e5             PUSH HL               
  6099  213136         LD HL,3631            
  609C  cd7360         CALL 6073             
  609F  e1             POP HL                
  60A0  0600           LD B,00               
  60A2  b8             CP B                  
  60A3  2040           JR NZ,60E5            
L0A_60A5:      ; vient de 0A:60E7
  60A5  d1             POP DE                
  60A6  d5             PUSH DE               
  60A7  cd2d60         CALL 602D             
  60AA  cd6a60         CALL 606A             
  60AD  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  60B0  cd2811         CALL 1128             ; _MOV18
  60B3  cd6a60         CALL 606A             
  60B6  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  60B9  cd2811         CALL 1128             ; _MOV18
L0A_60BC:      ; vient de 0A:613C
  60BC  cd5460         CALL 6054             
  60BF  cdde32         CALL 32DE             
  60C2  e5             PUSH HL               
  60C3  213134         LD HL,3431            
  60C6  cd7360         CALL 6073             
  60C9  e1             POP HL                
  60CA  0600           LD B,00               
  60CC  b8             CP B                  
  60CD  2804           JR Z,60D3             
  60CF  04             INC B                 
  60D0  b8             CP B                  
  60D1  200b           JR NZ,60DE            
L0A_60D3:      ; vient de 0A:60CD, 0A:60E0
  60D3  d1             POP DE                
  60D4  78             LD A,B                
  60D5  cd5012         CALL 1250             
  60D8  eb             EX DE,HL              
  60D9  b6             OR (HL)               
  60DA  77             LD (HL),A             
  60DB  c34361         JP 6143               

L0A_60DE:      ; vient de 0A:60D1
  60DE  04             INC B                 
  60DF  b8             CP B                  
  60E0  28f1           JR Z,60D3             
  60E2  c34761         JP 6147               

L0A_60E5:      ; vient de 0A:60A3
  60E5  04             INC B                 
  60E6  b8             CP B                  
  60E7  28bc           JR Z,60A5             
  60E9  04             INC B                 
  60EA  b8             CP B                  
  60EB  2809           JR Z,60F6             
  60ED  04             INC B                 
  60EE  b8             CP B                  
  60EF  2805           JR Z,60F6             
  60F1  04             INC B                 
  60F2  b8             CP B                  
  60F3  c29c0e         JP NZ,0E9C            
L0A_60F6:      ; vient de 0A:60EB, 0A:60EF
  60F6  d1             POP DE                
  60F7  d5             PUSH DE               
  60F8  78             LD A,B                
  60F9  3294c0         LD (C094),A           ; _OP2
  60FC  cd2d60         CALL 602D             
  60FF  cd6a60         CALL 606A             
  6102  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  6105  cd2811         CALL 1128             ; _MOV18
  6108  cd5460         CALL 6054             
  610B  d5             PUSH DE               
  610C  cdde32         CALL 32DE             
  610F  d1             POP DE                
  6110  210900         LD HL,0009            
  6113  19             ADD HL,DE             
  6114  fe44           CP 44                 
  6116  2014           JR NZ,612C            
  6118  1800           JR 611A               

L0A_611A:      ; vient de 0A:6118
  611A  cdde32         CALL 32DE             
  611D  fe31           CP 31                 
  611F  2026           JR NZ,6147            
  6121  cdde32         CALL 32DE             
  6124  b7             OR A                  
  6125  2020           JR NZ,6147            
  6127  cdec3c         CALL 3CEC             
  612A  180b           JR 6137               

L0A_612C:      ; vient de 0A:6116
  612C  e5             PUSH HL               
  612D  cdbe34         CALL 34BE             
  6130  d1             POP DE                
  6131  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  6134  cd2811         CALL 1128             ; _MOV18
L0A_6137:      ; vient de 0A:612A
  6137  3a94c0         LD A,(C094)           ; _OP2
  613A  fe02           CP 02                 
  613C  cabc60         JP Z,60BC             
  613F  d1             POP DE                
  6140  c34361         JP 6143               

L0A_6143:      ; vient de 0A:60DB, 0A:6140
  6143  cda634         CALL 34A6             
  6146  c9             RET                   

L0A_6147:      ; vient de 0A:60E2, 0A:611F, 0A:6125
  6147  c3a40e         JP 0EA4               

L0A_614A:      ; vient de 00:33F8
  614A  f5             PUSH AF               
  614B  df             RST 18                
  614C  f1             POP AF                
  614D  6f             LD L,A                
  614E  2600           LD H,00               
  6150  cdbd0f         CALL 0FBD             
  6153  e5             PUSH HL               
  6154  cded61         CALL 61ED             
  6157  e5             PUSH HL               
  6158  cdf95d         CALL 5DF9             
  615B  4f             LD C,A                
  615C  e1             POP HL                
  615D  c5             PUSH BC               
  615E  cded61         CALL 61ED             
  6161  c1             POP BC                
  6162  e5             PUSH HL               
  6163  c5             PUSH BC               
  6164  cdf95d         CALL 5DF9             
  6167  c1             POP BC                
  6168  47             LD B,A                
  6169  3e3f           LD A,3F               
  616B  91             SUB C                 
  616C  3003           JR NC,6171            
L0A_616E:      ; vient de 0A:617A
  616E  c39c0e         JP 0E9C               

L0A_6171:      ; vient de 0A:616C
  6171  4f             LD C,A                
  6172  c5             PUSH BC               
  6173  cd0e33         CALL 330E             ; _PDspGrph
  6176  c1             POP BC                
  6177  cdcb1a         CALL 1ACB             
  617A  30f2           JR NC,616E            
  617C  ed4356c5       LD (C556),BC          
L0A_6180:      ; vient de 0A:61B5
  6180  e1             POP HL                
  6181  7c             LD A,H                
  6182  b5             OR L                  
  6183  2845           JR Z,61CA             
  6185  cded61         CALL 61ED             
  6188  e5             PUSH HL               
  6189  cdd10f         CALL 0FD1             
  618C  2807           JR Z,6195             
  618E  fe0c           CP 0C                 
  6190  2811           JR Z,61A3             
  6192  c3b00e         JP 0EB0               

L0A_6195:      ; vient de 0A:618C
  6195  3e0c           LD A,0C               
  6197  cdde2f         CALL 2FDE             
  619A  af             XOR A                 
  619B  219fc0         LD HL,C09F            ; adresse de _OP3
  619E  110001         LD DE,0100            
  61A1  180f           JR 61B2               

L0A_61A3:      ; vient de 0A:6190
  61A3  d7             RST 10                
  61A4  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  61A7  fe24           CP 24                 
  61A9  2002           JR NZ,61AD            
  61AB  cbfe           SET 7,(HL)            
L0A_61AD:      ; vient de 0A:61A9
  61AD  eb             EX DE,HL              
  61AE  78             LD A,B                
  61AF  cd943d         CALL 3D94             
L0A_61B2:      ; vient de 0A:61A1
  61B2  cdce61         CALL 61CE             
  61B5  28c9           JR Z,6180             
L0A_61B7:      ; vient de 0A:61C3, 0A:61C8
  61B7  e1             POP HL                
  61B8  7c             LD A,H                
  61B9  b5             OR L                  
  61BA  280e           JR Z,61CA             
  61BC  cded61         CALL 61ED             
  61BF  e5             PUSH HL               
  61C0  cd6c16         CALL 166C             
  61C3  20f2           JR NZ,61B7            
  61C5  d7             RST 10                
  61C6  cbfe           SET 7,(HL)            
  61C8  18ed           JR 61B7               

L0A_61CA:      ; vient de 0A:6183, 0A:61BA
  61CA  d1             POP DE                
  61CB  c30222         JP 2202               

L0A_61CE:      ; vient de 0A:61B2, 0A:61E8
  61CE  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  61D1  cd211c         CALL 1C21             ; _GETB_AHL
  61D4  4f             LD C,A                
  61D5  b7             OR A                  
  61D6  c8             RET Z                 
  61D7  7a             LD A,D                
  61D8  b3             OR E                  
  61D9  c8             RET Z                 
  61DA  1b             DEC DE                
  61DB  d5             PUSH DE               
  61DC  cd4e2f         CALL 2F4E             
  61DF  d1             POP DE                
  61E0  cd1235         CALL 3512             
  61E3  f5             PUSH AF               
  61E4  cdce18         CALL 18CE             ; _inc_ptr_ahl
  61E7  f1             POP AF                
  61E8  38e4           JR C,61CE             
  61EA  f601           OR 01                 
  61EC  c9             RET                   

L0A_61ED:      ; vient de 0A:6154, 0A:615E, 0A:6185, 0A:61BC
  61ED  eb             EX DE,HL              
  61EE  cd2022         CALL 2220             
  61F1  b7             OR A                  
  61F2  ed52           SBC HL,DE             
  61F4  d5             PUSH DE               
  61F5  e7             RST 20                
  61F6  e1             POP HL                
  61F7  11f6ff         LD DE,FFF6            
  61FA  19             ADD HL,DE             
  61FB  c9             RET                   

L0A_61FC:      ; vient de 0A:5CF6, 0A:6207
  61FC  af             XOR A                 
  61FD  32e4ce         LD (CEE4),A           
  6200  32e7ce         LD (CEE7),A           
  6203  32eace         LD (CEEA),A           
  6206  c9             RET                   

L0A_6207:      ; octets d'axes de EXPLR en CECEh et CED9h selon le format du champ, erreur AXES ; vient de 00:2F36
  6207  cdfc61         CALL 61FC             
  620A  fdcb1a56       BIT 2,(IY+26)         
  620E  2842           JR Z,6252             
  6210  ed5bedc7       LD DE,(C7ED)          
  6214  7b             LD A,E                
  6215  fe20           CP 20                 
  6217  300f           JR NC,6228            
  6219  b7             OR A                  
  621A  201f           JR NZ,623B            
  621C  32cece         LD (CECE),A           
  621F  7a             LD A,D                
  6220  0611           LD B,11               
L0A_6222:      ; vient de 0A:624B
  6222  21d9ce         LD HL,CED9            
  6225  70             LD (HL),B             
  6226  fe20           CP 20                 
L0A_6228:      ; vient de 0A:6217
  6228  d2840e         JP NC,0E84            
  622B  fe10           CP 10                 
  622D  2801           JR Z,6230             
  622F  77             LD (HL),A             
L0A_6230:      ; vient de 0A:622D, 0A:6250
  6230  3acece         LD A,(CECE)           
  6233  21d9ce         LD HL,CED9            
  6236  be             CP (HL)               
  6237  ca840e         JP Z,0E84             
  623A  c9             RET                   

L0A_623B:      ; vient de 0A:621A
  623B  21cece         LD HL,CECE            
  623E  3611           LD (HL),11            
  6240  0612           LD B,12               
  6242  fe12           CP 12                 
  6244  3803           JR C,6249             
  6246  77             LD (HL),A             
  6247  0611           LD B,11               
L0A_6249:      ; vient de 0A:6244
  6249  7a             LD A,D                
  624A  b7             OR A                  
  624B  20d5           JR NZ,6222            
  624D  32d9ce         LD (CED9),A           
  6250  18de           JR 6230               

L0A_6252:      ; vient de 0A:620E
  6252  3aefc7         LD A,(C7EF)           
  6255  67             LD H,A                
  6256  2e00           LD L,00               
  6258  fdcb1a46       BIT 0,(IY+26)         
  625C  2003           JR NZ,6261            
  625E  2af0c7         LD HL,(C7F0)          
L0A_6261:      ; vient de 0A:625C
  6261  7d             LD A,L                
  6262  32cece         LD (CECE),A           
  6265  7c             LD A,H                
  6266  32d9ce         LD (CED9),A           
  6269  c9             RET                   

L0A_626A:      ; vient de 00:2F3C
  626A  113dc6         LD DE,C63D            
  626D  2a61c5         LD HL,(C561)          
  6270  cd7d64         CALL 647D             
  6273  32b5c0         LD (C0B5),A           ; _OP5
  6276  1147c6         LD DE,C647            
  6279  2a67c5         LD HL,(C567)          
  627C  cd7d64         CALL 647D             
  627F  32b6c0         LD (C0B6),A           ; _OP5EXPM
  6282  fdcb046e       BIT 5,(IY+4)          ; grfnoaxis (grfdbflags)
  6286  c22563         JP NZ,6325            
  6289  cd1212         CALL 1212             ; _OP4SET0
  628C  11aac0         LD DE,C0AA            ; adresse de _OP4
  628F  6b             LD L,E                
  6290  62             LD H,D                
  6291  cd3830         CALL 3038             
  6294  6f             LD L,A                
  6295  e5             PUSH HL               
  6296  3eff           LD A,FF               
  6298  fdcb036e       BIT 5,(IY+3)          ; graphflags
  629C  281d           JR Z,62BB             
  629E  3a71c5         LD A,(C571)           
  62A1  fe7f           CP 7F                 
  62A3  3016           JR NC,62BB            
  62A5  fdcb0366       BIT 4,(IY+3)          ; graphflags
  62A9  2008           JR NZ,62B3            
  62AB  d608           SUB 08                
  62AD  3020           JR NC,62CF            
  62AF  cbdd           SET 3,L               
  62B1  1808           JR 62BB               

L0A_62B3:      ; vient de 0A:62A9
  62B3  c608           ADD A,08              
  62B5  fe7f           CP 7F                 
  62B7  3816           JR C,62CF             
  62B9  cbd5           SET 2,L               
L0A_62BB:      ; vient de 0A:629C, 0A:62A3, 0A:62B1
  62BB  3271c5         LD (C571),A           
  62BE  af             XOR A                 
  62BF  cb5d           BIT 3,L               
  62C1  2026           JR NZ,62E9            
  62C3  3e7e           LD A,7E               
  62C5  cb55           BIT 2,L               
  62C7  2020           JR NZ,62E9            
  62C9  11aac0         LD DE,C0AA            ; adresse de _OP4
  62CC  cd5c30         CALL 305C             
L0A_62CF:      ; vient de 0A:62AD, 0A:62B7
  62CF  3259c5         LD (C559),A           
  62D2  3271c5         LD (C571),A           
  62D5  cdb963         CALL 63B9             
  62D8  dc8e2e         CALL C,2E8E           
  62DB  fe7e           CP 7E                 
  62DD  2009           JR NZ,62E8            
  62DF  3d             DEC A                 
  62E0  3259c5         LD (C559),A           
  62E3  cddb63         CALL 63DB             
  62E6  1804           JR 62EC               

L0A_62E8:      ; vient de 0A:62DD
  62E8  3c             INC A                 
L0A_62E9:      ; vient de 0A:62C1, 0A:62C7
  62E9  3259c5         LD (C559),A           
L0A_62EC:      ; vient de 0A:62E6
  62EC  e1             POP HL                
  62ED  3e01           LD A,01               
  62EF  cb4d           BIT 1,L               
  62F1  2026           JR NZ,6319            
  62F3  3e3f           LD A,3F               
  62F5  cb45           BIT 0,L               
  62F7  2020           JR NZ,6319            
  62F9  cd1212         CALL 1212             ; _OP4SET0
  62FC  11aac0         LD DE,C0AA            ; adresse de _OP4
  62FF  cd5630         CALL 3056             
  6302  3258c5         LD (C558),A           
  6305  fe3f           CP 3F                 
  6307  2003           JR NZ,630C            
  6309  3d             DEC A                 
  630A  1801           JR 630D               

L0A_630C:      ; vient de 0A:6307
  630C  3c             INC A                 
L0A_630D:      ; vient de 0A:630A
  630D  ed5b58c5       LD DE,(C558)          
  6311  017e00         LD BC,007E            
  6314  51             LD D,C                
  6315  4b             LD C,E                
  6316  cd882e         CALL 2E88             
L0A_6319:      ; vient de 0A:62F1, 0A:62F7
  6319  3258c5         LD (C558),A           
  631C  3a59c5         LD A,(C559)           
  631F  cdbf63         CALL 63BF             
  6322  dcdb63         CALL C,63DB           
L0A_6325:      ; vient de 0A:6286
  6325  3ab5c0         LD A,(C0B5)           ; _OP5
  6328  b7             OR A                  
  6329  f5             PUSH AF               
  632A  201a           JR NZ,6346            
  632C  017e00         LD BC,007E            
  632F  fdcb036e       BIT 5,(IY+3)          ; graphflags
  6333  280b           JR Z,6340             
  6335  0675           LD B,75               
  6337  fdcb0366       BIT 4,(IY+3)          ; graphflags
  633B  2803           JR Z,6340             
  633D  010900         LD BC,0009            
L0A_6340:      ; vient de 0A:6333, 0A:633B
  6340  f1             POP AF                
  6341  79             LD A,C                
  6342  f5             PUSH AF               
  6343  78             LD A,B                
  6344  183a           JR 6380               

L0A_6346:      ; vient de 0A:632A
  6346  ed4b5dc5       LD BC,(C55D)          
  634A  ed5b5fc5       LD DE,(C55F)          
  634E  2a61c5         LD HL,(C561)          
  6351  fdcb036e       BIT 5,(IY+3)          ; graphflags
  6355  280e           JR Z,6365             
  6357  fdcb0366       BIT 4,(IY+3)          ; graphflags
  635B  2005           JR NZ,6362            
  635D  01c0c0         LD BC,C0C0            ; adresse de _OP6
  6360  1803           JR 6365               

L0A_6362:      ; vient de 0A:635B
  6362  11c0c0         LD DE,C0C0            ; adresse de _OP6
L0A_6365:      ; vient de 0A:6355, 0A:6360
  6365  ed53b8c0       LD (C0B8),DE          ; _OP5M
  6369  cd1864         CALL 6418             
  636C  3844           JR C,63B2             
L0A_636E:      ; vient de 0A:63A7
  636E  ed5bb8c0       LD DE,(C0B8)          ; _OP5M
  6372  2a61c5         LD HL,(C561)          
  6375  cd5364         CALL 6453             
  6378  383a           JR C,63B4             
  637A  1189c0         LD DE,C089            ; adresse de _OP1
  637D  cd5c30         CALL 305C             
L0A_6380:      ; vient de 0A:6344, 0A:63B0
  6380  cdee00         CALL 00EE             
  6383  202f           JR NZ,63B4            
  6385  3259c5         LD (C559),A           
  6388  ed4b58c5       LD BC,(C558)          
  638C  fdcb046e       BIT 5,(IY+4)          ; grfnoaxis (grfdbflags)
  6390  cc5e2e         CALL Z,2E5E           
  6393  2a6fc5         LD HL,(C56F)          
  6396  fdcb0456       BIT 2,(IY+4)          ; grfgrid (grfdbflags)
  639A  2805           JR Z,63A1             
  639C  e5             PUSH HL               
  639D  cddb63         CALL 63DB             
  63A0  e1             POP HL                
L0A_63A1:      ; vient de 0A:639A
  63A1  23             INC HL                
  63A2  226fc5         LD (C56F),HL          
  63A5  f1             POP AF                
  63A6  f5             PUSH AF               
  63A7  20c5           JR NZ,636E            
  63A9  ed4b58c5       LD BC,(C558)          
  63AD  04             INC B                 
  63AE  b8             CP B                  
  63AF  78             LD A,B                
  63B0  30ce           JR NC,6380            
L0A_63B2:      ; vient de 0A:636C
  63B2  f1             POP AF                
  63B3  c9             RET                   

L0A_63B4:      ; vient de 0A:6378, 0A:6383
  63B4  f1             POP AF                
  63B5  c2f321         JP NZ,21F3            
  63B8  c9             RET                   

L0A_63B9:      ; vient de 0A:62D5
  63B9  fdcb036e       BIT 5,(IY+3)          ; graphflags
  63BD  200f           JR NZ,63CE            
L0A_63BF:      ; vient de 0A:631F
  63BF  fdcb036e       BIT 5,(IY+3)          ; graphflags
  63C3  2002           JR NZ,63C7            
L0A_63C5:      ; vient de 0A:63C8, 0A:63CC
  63C5  37             SCF                   
  63C6  c9             RET                   

L0A_63C7:      ; vient de 0A:63C3
  63C7  b7             OR A                  
  63C8  28fb           JR Z,63C5             
  63CA  fe7e           CP 7E                 
  63CC  28f7           JR Z,63C5             
L0A_63CE:      ; vient de 0A:63BD
  63CE  fdcb0366       BIT 4,(IY+3)          ; graphflags
  63D2  2803           JR Z,63D7             
  63D4  fe0a           CP 0A                 
  63D6  c9             RET                   

L0A_63D7:      ; vient de 0A:63D2
  63D7  fe75           CP 75                 
  63D9  3f             CCF                   
  63DA  c9             RET                   

L0A_63DB:      ; vient de 0A:62E3, 0A:6322, 0A:639D
  63DB  3ab6c0         LD A,(C0B6)           ; _OP5EXPM
  63DE  b7             OR A                  
  63DF  2004           JR NZ,63E5            
  63E1  cd8e2e         CALL 2E8E             
  63E4  c9             RET                   

L0A_63E5:      ; vient de 0A:63DF
  63E5  ed4b63c5       LD BC,(C563)          
  63E9  ed5b65c5       LD DE,(C565)          
  63ED  2a67c5         LD HL,(C567)          
  63F0  cd1864         CALL 6418             
  63F3  d8             RET C                 
L0A_63F4:      ; vient de 0A:6416
  63F4  ed5b65c5       LD DE,(C565)          
  63F8  2a67c5         LD HL,(C567)          
  63FB  cd5364         CALL 6453             
  63FE  daf321         JP C,21F3             
  6401  2a6fc5         LD HL,(C56F)          
  6404  23             INC HL                
  6405  226fc5         LD (C56F),HL          
  6408  1189c0         LD DE,C089            ; adresse de _OP1
  640B  cd5630         CALL 3056             
  640E  ed4b58c5       LD BC,(C558)          
  6412  4f             LD C,A                
  6413  cd5e2e         CALL 2E5E             
  6416  18dc           JR 63F4               

L0A_6418:      ; vient de 0A:6369, 0A:63F0
  6418  d5             PUSH DE               
  6419  c5             PUSH BC               
  641A  cd9411         CALL 1194             ; _MOV10TOOP2
  641D  e1             POP HL                
  641E  e7             RST 20                
  641F  cd6514         CALL 1465             
  6422  282c           JR Z,6450             
  6424  cde515         CALL 15E5             
  6427  cd8710         CALL 1087             ; _OP2TOOP4
  642A  cd9f42         CALL 429F             ; _FPDIV
  642D  cd5944         CALL 4459             ; _RNDGUARD
  6430  cd7364         CALL 6473             
  6433  cd9010         CALL 1090             ; _OP4TOOP2
  6436  ef             RST 28                
  6437  cd7e10         CALL 107E             ; _OP1TOOP4
  643A  cd5944         CALL 4459             ; _RNDGUARD
  643D  cf             RST 08                
  643E  e1             POP HL                
  643F  e7             RST 20                
  6440  cd1910         CALL 1019             
  6443  d8             RET C                 
  6444  cddf10         CALL 10DF             ; _OP4TOOP1
  6447  df             RST 18                
  6448  210000         LD HL,0000            
  644B  226fc5         LD (C56F),HL          
  644E  af             XOR A                 
  644F  c9             RET                   

L0A_6450:      ; vient de 0A:6422
  6450  f1             POP AF                
  6451  37             SCF                   
  6452  c9             RET                   

L0A_6453:      ; vient de 0A:6375, 0A:63FB
  6453  d5             PUSH DE               
L0A_6454:
  6454  e7             RST 20                
  6455  cdea15         CALL 15EA             
  6458  2a6fc5         LD HL,(C56F)          
  645B  cdd417         CALL 17D4             
  645E  ef             RST 28                
  645F  cd4f23         CALL 234F             
  6462  f7             RST 30                
  6463  cd5944         CALL 4459             ; _RNDGUARD
  6466  cd7e10         CALL 107E             ; _OP1TOOP4
  6469  cf             RST 08                
  646A  e1             POP HL                
  646B  e7             RST 20                
  646C  cd1910         CALL 1019             
  646F  d8             RET C                 
  6470  c3df10         JP 10DF               ; _OP4TOOP1

L0A_6473:      ; arrondi à l'entier supérieur : -int(-OP1) ; vient de 00:2D5C, 0A:6430
  6473  cd1742         CALL 4217             
  6476  cd0540         CALL 4005             ; _INTGR
  6479  cd1742         CALL 4217             
  647C  c9             RET                   

L0A_647D:      ; vient de 0A:6270, 0A:627C
  647D  d5             PUSH DE               
  647E  e7             RST 20                
  647F  cdea15         CALL 15EA             
  6482  cd6014         CALL 1460             
  6485  e1             POP HL                
  6486  280d           JR Z,6495             
  6488  cd9411         CALL 1194             ; _MOV10TOOP2
  648B  cde515         CALL 15E5             
  648E  cd1910         CALL 1019             
  6491  3002           JR NC,6495            
  6493  af             XOR A                 
  6494  c9             RET                   

L0A_6495:      ; vient de 0A:6486, 0A:6491
  6495  3e01           LD A,01               
  6497  c9             RET                   

L0A_6498:      ; vient de 00:32D2
  6498  cdc632         CALL 32C6             
  649B  cf             RST 08                
  649C  fdcb1d76       BIT 6,(IY+29)         
  64A0  cad50e         JP Z,0ED5             
  64A3  cd2817         CALL 1728             
  64A6  c2d50e         JP NZ,0ED5            
  64A9  cd9a3d         CALL 3D9A             
  64AC  d7             RST 10                
  64AD  dac00e         JP C,0EC0             
  64B0  cd9a3d         CALL 3D9A             
  64B3  cd4f22         CALL 224F             
  64B6  cd1e11         CALL 111E             ; _OP2TOOP1
  64B9  cdbe3d         CALL 3DBE             
  64BC  c9             RET                   

L0A_64BD:      ; vient de 00:315E
  64BD  cd9c32         CALL 329C             
  64C0  fe0b           CP 0B                 
  64C2  3ec0           LD A,C0               
  64C4  c0             RET NZ                
  64C5  e1             POP HL                
  64C6  e1             POP HL                
  64C7  e1             POP HL                
  64C8  cd8f21         CALL 218F             
  64CB  cdd23b         CALL 3BD2             
  64CE  fe10           CP 10                 
  64D0  f5             PUSH AF               
  64D1  ccd23b         CALL Z,3BD2           
  64D4  fe3d           CP 3D                 
  64D6  2805           JR Z,64DD             
  64D8  cd1a33         CALL 331A             
  64DB  180e           JR 64EB               

L0A_64DD:      ; vient de 0A:64D6
  64DD  cdf632         CALL 32F6             
  64E0  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  64E3  fe33           CP 33                 
  64E5  dab00e         JP C,0EB0             
  64E8  cdce33         CALL 33CE             
L0A_64EB:      ; vient de 0A:64DB
  64EB  cde03c         CALL 3CE0             
  64EE  2812           JR Z,6502             
  64F0  cdec3c         CALL 3CEC             
  64F3  fe11           CP 11                 
  64F5  2008           JR NZ,64FF            
  64F7  f1             POP AF                
  64F8  2005           JR NZ,64FF            
  64FA  cde03c         CALL 3CE0             
  64FD  2804           JR Z,6503             
L0A_64FF:      ; vient de 0A:64F5, 0A:64F8
  64FF  c3a40e         JP 0EA4               

L0A_6502:      ; vient de 0A:64EE
  6502  f1             POP AF                
L0A_6503:      ; vient de 0A:64FD
  6503  cd7e10         CALL 107E             ; _OP1TOOP4
  6506  cd5423         CALL 2354             
  6509  cd9916         CALL 1699             
  650C  3293c0         LD (C093),A           ; _OP1EXT
  650F  cd7614         CALL 1476             
  6512  c2bc0e         JP NZ,0EBC            
  6515  ed5b8ac0       LD DE,(C08A)          ; _OP1EXPM
  6519  2103fc         LD HL,FC03            
  651C  b7             OR A                  
  651D  ed52           SBC HL,DE             
  651F  dac40e         JP C,0EC4             
  6522  cd0e5e         CALL 5E0E             ; _CONVOP1
  6525  d5             PUSH DE               
  6526  cddf10         CALL 10DF             ; _OP4TOOP1
  6529  d7             RST 10                
  652A  3853           JR C,657F             
  652C  cd0032         CALL 3200             
  652F  cd6c38         CALL 386C             
  6532  c1             POP BC                
  6533  c5             PUSH BC               
  6534  f5             PUSH AF               
  6535  e61f           AND 1F                
  6537  fe04           CP 04                 
  6539  2806           JR Z,6541             
  653B  fe05           CP 05                 
  653D  2802           JR Z,6541             
  653F  3e04           LD A,04               
L0A_6541:      ; vient de 0A:6539, 0A:653D
  6541  cd261a         CALL 1A26             
  6544  f1             POP AF                
  6545  e61e           AND 1E                
  6547  fe04           CP 04                 
  6549  2057           JR NZ,65A2            
  654B  cd5e3d         CALL 3D5E             
  654E  cd463d         CALL 3D46             
  6551  cd943d         CALL 3D94             
  6554  eb             EX DE,HL              
  6555  d1             POP DE                
  6556  cd0701         CALL 0107             
  6559  281e           JR Z,6579             
  655B  3868           JR C,65C5             
  655D  42             LD B,D                
  655E  4b             LD C,E                
  655F  03             INC BC                
  6560  ed52           SBC HL,DE             
  6562  3a89c0         LD A,(C089)           ; _OP1
  6565  cd1c2b         CALL 2B1C             
L0A_6568:      ; vient de 0A:65A0, 0A:65D2, 0A:66A7
  6568  2a83d2         LD HL,(D283)          
  656B  cd2522         CALL 2225             ; _RAM_PAGE_7
  656E  cb76           BIT 6,(HL)            
  6570  c4cc00         CALL NZ,00CC          
  6573  cd9010         CALL 1090             ; _OP4TOOP2
  6576  cd9619         CALL 1996             
L0A_6579:      ; vient de 0A:6559, 0A:669C
  6579  cddb21         CALL 21DB             
  657C  c3ee31         JP 31EE               

L0A_657F:      ; vient de 0A:652A
  657F  c1             POP BC                
  6580  c5             PUSH BC               
  6581  3e04           LD A,04               
  6583  cd261a         CALL 1A26             
  6586  e1             POP HL                
  6587  e5             PUSH HL               
  6588  cd181f         CALL 1F18             ; _CREATERLIST
L0A_658B:      ; vient de 0A:667F, 0A:66C8
  658B  cd0032         CALL 3200             
  658E  eb             EX DE,HL              
  658F  78             LD A,B                
  6590  cdf434         CALL 34F4             
L0A_6593:      ; vient de 0A:65C3
  6593  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  6596  cd2112         CALL 1221             ; _OP1SET0
  6599  e1             POP HL                
  659A  7d             LD A,L                
  659B  b4             OR H                  
  659C  eb             EX DE,HL              
  659D  c41a2a         CALL NZ,2A1A          
  65A0  18c6           JR 6568               

L0A_65A2:      ; vient de 0A:6549
  65A2  cd7e10         CALL 107E             ; _OP1TOOP4
  65A5  cd1832         CALL 3218             
  65A8  3e04           LD A,04               
  65AA  3289c0         LD (C089),A           ; _OP1
  65AD  e1             POP HL                
  65AE  e5             PUSH HL               
  65AF  e5             PUSH HL               
L0A_65B0:      ; vient de 0A:66B6
  65B0  cdbd0f         CALL 0FBD             
  65B3  dac40e         JP C,0EC4             
  65B6  23             INC HL                
  65B7  23             INC HL                
  65B8  eb             EX DE,HL              
  65B9  cda21f         CALL 1FA2             
  65BC  d1             POP DE                
  65BD  cd5e3d         CALL 3D5E             
  65C0  cd523d         CALL 3D52             
  65C3  18ce           JR 6593               

L0A_65C5:      ; vient de 0A:655B
  65C5  eb             EX DE,HL              
  65C6  b7             OR A                  
  65C7  ed52           SBC HL,DE             
  65C9  4b             LD C,E                
  65CA  42             LD B,D                
  65CB  3a89c0         LD A,(C089)           ; _OP1
  65CE  b7             OR A                  
  65CF  cd222b         CALL 2B22             
  65D2  1894           JR 6568               

L0A_65D4:      ; vient de 00:3164
  65D4  cd9c32         CALL 329C             
  65D7  fe0b           CP 0B                 
  65D9  3ebf           LD A,BF               
  65DB  c0             RET NZ                
  65DC  e1             POP HL                
  65DD  e1             POP HL                
  65DE  e1             POP HL                
  65DF  cd8f21         CALL 218F             
  65E2  cdd23b         CALL 3BD2             
  65E5  fe10           CP 10                 
  65E7  f5             PUSH AF               
  65E8  ccd23b         CALL Z,3BD2           
  65EB  cd1a33         CALL 331A             
  65EE  2812           JR Z,6602             
  65F0  cdec3c         CALL 3CEC             
  65F3  fe11           CP 11                 
  65F5  2008           JR NZ,65FF            
  65F7  f1             POP AF                
  65F8  2005           JR NZ,65FF            
  65FA  cde03c         CALL 3CE0             
  65FD  2804           JR Z,6603             
L0A_65FF:      ; vient de 0A:65F5, 0A:65F8
  65FF  c3a40e         JP 0EA4               

L0A_6602:      ; vient de 0A:65EE
  6602  f1             POP AF                
L0A_6603:      ; vient de 0A:65FD
  6603  d7             RST 10                
  6604  f5             PUSH AF               
  6605  cd0032         CALL 3200             
  6608  d46c38         CALL NC,386C          
  660B  cd7e10         CALL 107E             ; _OP1TOOP4
  660E  cd5423         CALL 2354             
  6611  cdd10f         CALL 0FD1             
  6614  cab966         JP Z,66B9             
  6617  fe04           CP 04                 
  6619  c2b00e         JP NZ,0EB0            
  661C  d7             RST 10                
  661D  dac00e         JP C,0EC0             
  6620  eb             EX DE,HL              
  6621  78             LD A,B                
  6622  cd2237         CALL 3722             
  6625  cd943d         CALL 3D94             
  6628  7b             LD A,E                
  6629  fe02           CP 02                 
  662B  c2bc0e         JP NZ,0EBC            
  662E  7a             LD A,D                
  662F  b7             OR A                  
  6630  c2bc0e         JP NZ,0EBC            
  6633  cdee10         CALL 10EE             ; _OP4TOOP5
  6636  210200         LD HL,0002            
  6639  cd131f         CALL 1F13             
  663C  eb             EX DE,HL              
  663D  78             LD A,B                
  663E  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  6641  cd583d         CALL 3D58             
  6644  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6647  211600         LD HL,0016            
  664A  af             XOR A                 
  664B  cd3638         CALL 3836             
  664E  11aac0         LD DE,C0AA            ; adresse de _OP4
  6651  cda323         CALL 23A3             
  6654  cdc210         CALL 10C2             ; _OP5TOOP4
  6657  cd583d         CALL 3D58             
  665A  cdf434         CALL 34F4             
  665D  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
  6660  cde85d         CALL 5DE8             
  6663  d5             PUSH DE               
  6664  cd1235         CALL 3512             
  6667  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
  666A  cde85d         CALL 5DE8             
  666D  e1             POP HL                
  666E  55             LD D,L                
  666F  f1             POP AF                
  6670  3010           JR NC,6682            
  6672  d5             PUSH DE               
  6673  cddf10         CALL 10DF             ; _OP4TOOP1
  6676  e1             POP HL                
  6677  e5             PUSH HL               
  6678  cd7816         CALL 1678             
  667B  e3             EX (SP),HL            
  667C  cd4a1f         CALL 1F4A             ; _CREATERMAT
  667F  c38b65         JP 658B               

L0A_6682:      ; vient de 0A:6670
  6682  3e06           LD A,06               
  6684  3289c0         LD (C089),A           ; _OP1
  6687  3aaac0         LD A,(C0AA)           ; _OP4
  668A  e61e           AND 1E                
  668C  fe06           CP 06                 
  668E  201a           JR NZ,66AA            
  6690  d5             PUSH DE               
  6691  cd5e3d         CALL 3D5E             
  6694  cd943d         CALL 3D94             
  6697  eb             EX DE,HL              
  6698  d1             POP DE                
  6699  cd0701         CALL 0107             
L0A_669C:      ; vient de 0A:66E6
  669C  ca7965         JP Z,6579             
  669F  d5             PUSH DE               
  66A0  cddf10         CALL 10DF             ; _OP4TOOP1
  66A3  e1             POP HL                
  66A4  cd862a         CALL 2A86             
  66A7  c36865         JP 6568               

L0A_66AA:      ; vient de 0A:668E, 0A:66DA
  66AA  d5             PUSH DE               
  66AB  cd1832         CALL 3218             
  66AE  e1             POP HL                
  66AF  e5             PUSH HL               
  66B0  cd7816         CALL 1678             
  66B3  d1             POP DE                
  66B4  e5             PUSH HL               
  66B5  d5             PUSH DE               
  66B6  c3b065         JP 65B0               

L0A_66B9:      ; vient de 0A:6614
  66B9  cde85d         CALL 5DE8             
  66BC  f1             POP AF                
  66BD  300c           JR NC,66CB            
  66BF  d5             PUSH DE               
  66C0  cddf10         CALL 10DF             ; _OP4TOOP1
  66C3  e1             POP HL                
  66C4  e5             PUSH HL               
  66C5  cdde1e         CALL 1EDE             ; _CREATERVECT
  66C8  c38b65         JP 658B               

L0A_66CB:      ; vient de 0A:66BD
  66CB  53             LD D,E                
  66CC  1e01           LD E,01               
  66CE  3e02           LD A,02               
  66D0  3289c0         LD (C089),A           ; _OP1
  66D3  3aaac0         LD A,(C0AA)           ; _OP4
  66D6  e61e           AND 1E                
  66D8  fe02           CP 02                 
  66DA  20ce           JR NZ,66AA            
  66DC  cd5e3d         CALL 3D5E             
  66DF  cdce18         CALL 18CE             ; _inc_ptr_ahl
  66E2  cd211c         CALL 1C21             ; _GETB_AHL
  66E5  ba             CP D                  
  66E6  18b4           JR 669C               

L0A_66E8:      ; vient de 00:32C0
  66E8  cda034         CALL 34A0             
  66EB  cdc632         CALL 32C6             
  66EE  cdea32         CALL 32EA             
  66F1  cd4f22         CALL 224F             
  66F4  cdde32         CALL 32DE             
  66F7  cdc632         CALL 32C6             
  66FA  cda634         CALL 34A6             
  66FD  d7             RST 10                
  66FE  d46c38         CALL NC,386C          
  6701  cd4f22         CALL 224F             
  6704  cd7823         CALL 2378             
  6707  cdc029         CALL 29C0             
  670A  217167         LD HL,6771            
  670D  cd410f         CALL 0F41             
  6710  cd5423         CALL 2354             
  6713  d7             RST 10                
  6714  3038           JR NC,674E            
  6716  2a96c0         LD HL,(C096)          ; _OP2EXPL
  6719  e5             PUSH HL               
  671A  23             INC HL                
  671B  23             INC HL                
  671C  cd941f         CALL 1F94             ; _CREATEPROG
  671F  eb             EX DE,HL              
  6720  78             LD A,B                
L0A_6721:      ; vient de 0A:676F
  6721  cdce18         CALL 18CE             ; _inc_ptr_ahl
  6724  cdce18         CALL 18CE             ; _inc_ptr_ahl
  6727  118e28         LD DE,288E            
  672A  cd523d         CALL 3D52             
  672D  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  6730  af             XOR A                 
  6731  2148d7         LD HL,D748            ; adresse de _asm_exec_ram
  6734  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6737  e1             POP HL                
  6738  cd3638         CALL 3836             
  673B  cd670f         CALL 0F67             
  673E  cdf021         CALL 21F0             
L0A_6741:      ; vient de 0A:6771
  6741  3afdd6         LD A,(D6FD)           
  6744  b7             OR A                  
  6745  c8             RET Z                 
  6746  21fcd6         LD HL,D6FC            
  6749  e7             RST 20                
  674A  cdc029         CALL 29C0             
  674D  c9             RET                   

L0A_674E:      ; vient de 0A:6714
  674E  e61f           AND 1F                
  6750  fe12           CP 12                 
  6752  cab00e         JP Z,0EB0             
  6755  cd0032         CALL 3200             
  6758  cd7e10         CALL 107E             ; _OP1TOOP4
  675B  3e12           LD A,12               
  675D  3289c0         LD (C089),A           ; _OP1
  6760  ed5b96c0       LD DE,(C096)          ; _OP2EXPL
  6764  d5             PUSH DE               
  6765  13             INC DE                
  6766  13             INC DE                
  6767  13             INC DE                
  6768  13             INC DE                
  6769  cda21f         CALL 1FA2             
  676C  cd5e3d         CALL 3D5E             
  676F  18b0           JR 6721               

L0A_6771:      ; reprise après une erreur, filet posé en 0A:670A
  6771  cd4167         CALL 6741             
  6774  c3160f         JP 0F16               

L0A_6777:      ; affiche l'écran de mémoire : MEM FREE, puis la place prise par chaque sorte de variable ; installe le contexte 0A:6800h : mémoire libre (MEM FREE) ; vient de 00:3F98
  6777  210068         LD HL,6800            
  677A  cddc07         CALL 07DC             
  677D  cd881d         CALL 1D88             
  6780  3e6b           LD A,6B               
  6782  cdf63b         CALL 3BF6             
L0A_6785:      ; vient de 0A:67DD
  6785  97             SUB A                 
  6786  323dd1         LD (D13D),A           
  6789  cd803c         CALL 3C80             
  678C  212f26         LD HL,262F            
  678F  cdd03d         CALL 3DD0             ; _puts
  6792  cdf81b         CALL 1BF8             
  6795  cd0a3d         CALL 3D0A             
  6798  cd9e3c         CALL 3C9E             ; _newline
  679B  cd2968         CALL 6829             
  679E  060b           LD B,0B               
  67A0  21df67         LD HL,67DF            
L0A_67A3:      ; vient de 0A:67CF
  67A3  cb40           BIT 0,B               
  67A5  2005           JR NZ,67AC            
  67A7  3e0b           LD A,0B               
  67A9  3210c0         LD (C010),A           ; _curCol
L0A_67AC:      ; vient de 0A:67A5
  67AC  e5             PUSH HL               
  67AD  cd3300         CALL 0033             
  67B0  cdd03d         CALL 3DD0             ; _puts
  67B3  3e20           LD A,20               
  67B5  cdb63f         CALL 3FB6             ; _putc
  67B8  e1             POP HL                
  67B9  23             INC HL                
  67BA  23             INC HL                
  67BB  5e             LD E,(HL)             
  67BC  23             INC HL                
  67BD  e5             PUSH HL               
  67BE  21aac0         LD HL,C0AA            ; adresse de _OP4
  67C1  1600           LD D,00               
  67C3  19             ADD HL,DE             
  67C4  7e             LD A,(HL)             
  67C5  f5             PUSH AF               
  67C6  23             INC HL                
  67C7  cd3300         CALL 0033             
  67CA  f1             POP AF                
  67CB  cd0a3d         CALL 3D0A             
  67CE  e1             POP HL                
  67CF  10d2           DJNZ 67A3             
  67D1  fdcb0ce6       SET 4,(IY+12)         ; curLock (curflags)
  67D5  c9             RET                   

L0A_67D6:      ; partie de l'écran mémoire libre (MEM FREE) (contexte 0A:6800h)
  67D6  d0             RET NC                
  67D7  3a3ed1         LD A,(D13E)           
  67DA  fe08           CP 08                 
  67DC  c8             RET Z                 
  67DD  18a6           JR 6785               

; Onze types de variables : adresse du nom dans la page 0 (REAL, CPLX, LIST, VECT, MATR, STRN, EQU, CONS, PRGM, GDB, PIC), puis un décalage multiple de 3
  67DF  db 9Fh,26h,00h,5Dh,25h,03h,FAh,25h,09h,B8h,27h,06h,18h,26h,0Ch,60h
  67EF  db 27h,15h,A9h,25h,12h,4Fh,25h,0Fh,78h,26h,1Eh,D5h,25h,18h,6Dh,26h
  67FF  db 1Bh

; descripteur de contexte : 6 routines puis 1 octet
  6800  dw 6815h        ; L0A_6815
  6802  dw 2DC2h        ; L00_2DC2
  6804  dw 680Dh        ; L0A_680D
  6806  dw 6811h        ; L0A_6811
  6808  dw 6812h        ; L0A_6812
  680A  dw 67D6h        ; L0A_67D6
  680C  db 0Ah

L0A_680D:      ; met à 0 le bit 4 de (IY+12h) : shiftAlpha
  680D  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
L0A_6811:      ; partie de l'écran mémoire libre (MEM FREE) (contexte 0A:6800h)
  6811  c9             RET                   

L0A_6812:      ; touche QUIT : pile du processeur remise à C1D6h, retour à l'écran de calcul ; reprise après une erreur, filets posés en 09:5315, 09:4A18
  6812  c36e05         JP 056E               

L0A_6815:      ; partie de l'écran mémoire libre (MEM FREE) (contexte 0A:6800h)
  6815  fe06           CP 06                 
  6817  ca6e05         JP Z,056E             
  681A  51             LD D,C                
  681B  cb0a           RRC D                 
  681D  c27705         JP NZ,0577            
  6820  fe08           CP 08                 
  6822  c0             RET NZ                
  6823  cd963e         CALL 3E96             
  6826  c32f07         JP 072F               

L0A_6829:      ; additionne, type par type, la place prise par chaque variable et son entrée de table (compteurs dans OP4 à OP6) ; vient de 0A:679B
  6829  cd2c12         CALL 122C             ; _ZEROOP1
  682C  cd7e10         CALL 107E             ; _OP1TOOP4
  682F  cd1611         CALL 1116             ; _OP1TOOP5
  6832  cd0e11         CALL 110E             ; _OP1TOOP6
  6835  21ffbf         LD HL,BFFF            
  6838  cd2522         CALL 2225             ; _RAM_PAGE_7
L0A_683B:      ; vient de 0A:6894
  683B  ed4b98d2       LD BC,(D298)          
  683F  b7             OR A                  
  6840  ed42           SBC HL,BC             
  6842  d8             RET C                 
  6843  c8             RET Z                 
  6844  09             ADD HL,BC             
  6845  7e             LD A,(HL)             
  6846  e61f           AND 1F                
  6848  2b             DEC HL                
  6849  5e             LD E,(HL)             
  684A  2b             DEC HL                
  684B  56             LD D,(HL)             
  684C  2b             DEC HL                
  684D  46             LD B,(HL)             
  684E  2b             DEC HL                
  684F  2b             DEC HL                
  6850  f5             PUSH AF               
  6851  e5             PUSH HL               
  6852  eb             EX DE,HL              
  6853  cd0021         CALL 2100             
  6856  cd2522         CALL 2225             ; _RAM_PAGE_7
  6859  c1             POP BC                
  685A  0a             LD A,(BC)             
  685B  c606           ADD A,06              
  685D  6f             LD L,A                
  685E  2600           LD H,00               
  6860  19             ADD HL,DE             
  6861  eb             EX DE,HL              
  6862  d605           SUB 05                
  6864  6f             LD L,A                
  6865  2600           LD H,00               
  6867  f1             POP AF                
  6868  e5             PUSH HL               
  6869  c5             PUSH BC               
  686A  e1             POP HL                
  686B  c1             POP BC                
  686C  b7             OR A                  
  686D  ed42           SBC HL,BC             
  686F  e5             PUSH HL               
  6870  cdb02a         CALL 2AB0             
  6873  87             ADD A,A               
  6874  fe22           CP 22                 
  6876  3802           JR C,687A             
  6878  d606           SUB 06                
L0A_687A:      ; vient de 0A:6876
  687A  219768         LD HL,6897            
  687D  4f             LD C,A                
  687E  0600           LD B,00               
  6880  09             ADD HL,BC             
  6881  cd3300         CALL 0033             
  6884  7e             LD A,(HL)             
  6885  23             INC HL                
  6886  4e             LD C,(HL)             
  6887  23             INC HL                
  6888  46             LD B,(HL)             
  6889  eb             EX DE,HL              
  688A  09             ADD HL,BC             
  688B  ce00           ADC A,00              
  688D  eb             EX DE,HL              
  688E  72             LD (HL),D             
  688F  2b             DEC HL                
  6890  73             LD (HL),E             
  6891  2b             DEC HL                
  6892  77             LD (HL),A             
  6893  e1             POP HL                
  6894  c33b68         JP 683B               

  6897  db AAh,C0h,ADh,C0h,B0h,C0h,00h,00h,B3h,C0h,00h,00h,B6h,C0h,00h,00h
  68A7  db B9h,C0h,00h,00h,BCh,C0h,00h,00h,BFh,C0h,C2h,C0h,C5h,C0h,C8h,C0h

_getkey:      ; 12 références
  68B7  fdcb1fde       SET 3,(IY+31)         
  68BB  fdcb236e       BIT 5,(IY+35)         
  68BF  c4ba29         CALL NZ,29BA          
  68C2  c0             RET NZ                
  68C3  cda56a         CALL 6AA5             
  68C6  cd6e3c         CALL 3C6E             
  68C9  fdcb08de       SET 3,(IY+8)          
L0A_68CD:      ; vient de 0A:6904
  68CD  cd4502         CALL 0245             
L0A_68D0:      ; vient de 0A:6A27
  68D0  fdcb1f9e       RES 3,(IY+31)         
  68D4  fdcb2476       BIT 6,(IY+36)         
  68D8  2812           JR Z,68EC             
  68DA  fdcb1f66       BIT 4,(IY+31)         
  68DE  2808           JR Z,68E8             
  68E0  b7             OR A                  
  68E1  2005           JR NZ,68E8            
  68E3  cdee00         CALL 00EE             
  68E6  2804           JR Z,68EC             
L0A_68E8:      ; vient de 0A:68DE, 0A:68E1
  68E8  cdba29         CALL 29BA             
  68EB  c0             RET NZ                
L0A_68EC:      ; vient de 0A:68D8, 0A:68E6
  68EC  b7             OR A                  
  68ED  2023           JR NZ,6912            
  68EF  cdee00         CALL 00EE             
  68F2  c0             RET NZ                
  68F3  fdcb1ef6       SET 6,(IY+30)         
  68F7  cd9401         CALL 0194             
  68FA  fdcb1eb6       RES 6,(IY+30)         
  68FE  db07           IN A,(07)             ; lecture port 7 : port link
  6900  e603           AND 03                
  6902  fe03           CP 03                 
  6904  28c7           JR Z,68CD             
  6906  cdfc29         CALL 29FC             
  6909  3a05c0         LD A,(C005)           
  690C  b7             OR A                  
  690D  28a8           JR Z,68B7             
  690F  c9             RET                   

  6910  db 18h,BBh

L0A_6912:      ; vient de 0A:68ED
  6912  fdcb0066       BIT 4,(IY+0)          ; trigflags
  6916  280b           JR Z,6923             
  6918  fdcb089e       RES 3,(IY+8)          
  691C  fdcb00a6       RES 4,(IY+0)          ; trigflags
  6920  cd9b01         CALL 019B             
L0A_6923:      ; vient de 0A:6916
  6923  fdcb125e       BIT 3,(IY+18)         ; shift2nd (indicflags/shiftflags)
  6927  203e           JR NZ,6967            
  6929  fdcb1266       BIT 4,(IY+18)         ; shiftAlpha (indicflags/shiftflags)
  692D  c22f6a         JP NZ,6A2F            
  6930  fe36           CP 36                 
  6932  2007           JR NZ,693B            
  6934  fdcb12de       SET 3,(IY+18)         ; shift2nd (indicflags/shiftflags)
  6938  c3b768         JP 68B7               ; _getkey

L0A_693B:      ; vient de 0A:6932
  693B  fe30           CP 30                 
  693D  200b           JR NZ,694A            
  693F  fdcb12e6       SET 4,(IY+18)         ; shiftAlpha (indicflags/shiftflags)
  6943  fdcb12ae       RES 5,(IY+18)         ; shiftLwrAlph (indicflags/shiftflags)
  6947  c3b768         JP 68B7               ; _getkey

L0A_694A:      ; vient de 0A:693D, 0A:6A2C, 0A:6A7D, 0A:6A82
  694A  6f             LD L,A                
  694B  2600           LD H,00               
  694D  110a6b         LD DE,6B0A            
  6950  19             ADD HL,DE             
  6951  7e             LD A,(HL)             
  6952  b7             OR A                  
  6953  cab768         JP Z,68B7             ; _getkey
  6956  57             LD D,A                
  6957  db06           IN A,(06)             ; lecture port 6 : page en 8000h
  6959  f5             PUSH AF               
  695A  3e80           LD A,80               
  695C  d306           OUT (06),A            ; écriture port 6 : page en 8000h
  695E  7a             LD A,D                
  695F  320080         LD (8000),A           
  6962  f1             POP AF                
  6963  d306           OUT (06),A            ; écriture port 6 : page en 8000h
  6965  7a             LD A,D                
  6966  c9             RET                   

L0A_6967:      ; vient de 0A:6927
  6967  fdcb129e       RES 3,(IY+18)         ; shift2nd (indicflags/shiftflags)
  696B  fdcb1e5e       BIT 3,(IY+30)         
  696F  2809           JR Z,697A             
  6971  f5             PUSH AF               
  6972  cd543e         CALL 3E54             
  6975  fdcb1e9e       RES 3,(IY+30)         
  6979  f1             POP AF                
L0A_697A:      ; vient de 0A:696F
  697A  fe36           CP 36                 
  697C  cab768         JP Z,68B7             ; _getkey
  697F  fe30           CP 30                 
  6981  2027           JR NZ,69AA            
  6983  fdcb1276       BIT 6,(IY+18)         ; shiftALock (indicflags/shiftflags)
  6987  280c           JR Z,6995             
  6989  fdcb126e       BIT 5,(IY+18)         ; shiftLwrAlph (indicflags/shiftflags)
  698D  2810           JR Z,699F             
  698F  cd5d02         CALL 025D             
  6992  c3b768         JP 68B7               ; _getkey

L0A_6995:      ; vient de 0A:6987
  6995  fdcb1266       BIT 4,(IY+18)         ; shiftAlpha (indicflags/shiftflags)
  6999  2804           JR Z,699F             
  699B  fdcb12f6       SET 6,(IY+18)         ; shiftALock (indicflags/shiftflags)
L0A_699F:      ; vient de 0A:698D, 0A:6999
  699F  fdcb12ee       SET 5,(IY+18)         ; shiftLwrAlph (indicflags/shiftflags)
  69A3  fdcb12e6       SET 4,(IY+18)         ; shiftAlpha (indicflags/shiftflags)
  69A7  c3b768         JP 68B7               ; _getkey

L0A_69AA:      ; vient de 0A:6981
  69AA  0646           LD B,46               
L0A_69AC:      ; vient de 0A:6A1E, 0A:6A22
  69AC  2108c0         LD HL,C008            
  69AF  fe04           CP 04                 
  69B1  2008           JR NZ,69BB            
  69B3  7e             LD A,(HL)             
  69B4  fe1f           CP 1F                 
  69B6  3013           JR NC,69CB            
  69B8  3c             INC A                 
  69B9  1809           JR 69C4               

L0A_69BB:      ; vient de 0A:69B1
  69BB  fe01           CP 01                 
  69BD  206b           JR NZ,6A2A            
  69BF  7e             LD A,(HL)             
  69C0  b7             OR A                  
  69C1  2808           JR Z,69CB             
  69C3  3d             DEC A                 
L0A_69C4:      ; vient de 0A:69B9
  69C4  77             LD (HL),A             
  69C5  d302           OUT (02),A            ; écriture port 2 : contraste
  69C7  2103c0         LD HL,C003            
  69CA  70             LD (HL),B             
L0A_69CB:      ; vient de 0A:69B6, 0A:69C1
  69CB  fdcb08de       SET 3,(IY+8)          
  69CF  cd183b         CALL 3B18             
  69D2  2a0fc0         LD HL,(C00F)          ; _curRow
  69D5  e5             PUSH HL               
  69D6  210014         LD HL,1400            
  69D9  220fc0         LD (C00F),HL          ; _curRow
  69DC  fd6e05         LD L,(IY+5)           
  69DF  fd660d         LD H,(IY+13)          
  69E2  e5             PUSH HL               
  69E3  3ae7c3         LD A,(C3E7)           
  69E6  f5             PUSH AF               
  69E7  fdcb05de       SET 3,(IY+5)          ; textInverse (textflags)
  69EB  fdcb0d8e       RES 1,(IY+13)         ; appTextSave (appflags)
  69EF  3a08c0         LD A,(C008)           
  69F2  5f             LD E,A                
  69F3  1600           LD D,00               
  69F5  21856a         LD HL,6A85            
  69F8  19             ADD HL,DE             
  69F9  7e             LD A,(HL)             
  69FA  f3             DI                    
  69FB  cdc83c         CALL 3CC8             ; _putmap
  69FE  fb             EI                    
  69FF  f1             POP AF                
  6A00  32e7c3         LD (C3E7),A           
  6A03  e1             POP HL                
  6A04  fd740d         LD (IY+13),H          
  6A07  fd7505         LD (IY+5),L           
  6A0A  e1             POP HL                
  6A0B  220fc0         LD (C00F),HL          ; _curRow
L0A_6A0E:      ; vient de 0A:6A15
  6A0E  cd9401         CALL 0194             
  6A11  fdcb005e       BIT 3,(IY+0)          ; trigflags
  6A15  28f7           JR Z,6A0E             
  6A17  cd4502         CALL 0245             
  6A1A  060e           LD B,0E               
  6A1C  fe01           CP 01                 
  6A1E  288c           JR Z,69AC             
  6A20  fe04           CP 04                 
  6A22  2888           JR Z,69AC             
  6A24  cd543e         CALL 3E54             
  6A27  c3d068         JP 68D0               

L0A_6A2A:      ; vient de 0A:69BD
  6A2A  c638           ADD A,38              
  6A2C  c34a69         JP 694A               

L0A_6A2F:      ; vient de 0A:692D
  6A2F  fe30           CP 30                 
  6A31  2020           JR NZ,6A53            
  6A33  fdcb1276       BIT 6,(IY+18)         ; shiftALock (indicflags/shiftflags)
  6A37  2813           JR Z,6A4C             
  6A39  fdcb126e       BIT 5,(IY+18)         ; shiftLwrAlph (indicflags/shiftflags)
  6A3D  2807           JR Z,6A46             
  6A3F  fdcb12ae       RES 5,(IY+18)         ; shiftLwrAlph (indicflags/shiftflags)
  6A43  c3b768         JP 68B7               ; _getkey

L0A_6A46:      ; vient de 0A:6A3D
  6A46  cd5d02         CALL 025D             
  6A49  c3b768         JP 68B7               ; _getkey

L0A_6A4C:      ; vient de 0A:6A37
  6A4C  fdcb12f6       SET 6,(IY+18)         ; shiftALock (indicflags/shiftflags)
  6A50  c3b768         JP 68B7               ; _getkey

L0A_6A53:      ; vient de 0A:6A31
  6A53  fe36           CP 36                 
  6A55  2007           JR NZ,6A5E            
  6A57  fdcb12de       SET 3,(IY+18)         ; shift2nd (indicflags/shiftflags)
  6A5B  c3b768         JP 68B7               ; _getkey

L0A_6A5E:      ; vient de 0A:6A55
  6A5E  cd5202         CALL 0252             
  6A61  fdcb1266       BIT 4,(IY+18)         ; shiftAlpha (indicflags/shiftflags)
  6A65  c2776a         JP NZ,6A77            
  6A68  fdcb1e5e       BIT 3,(IY+30)         
  6A6C  2809           JR Z,6A77             
  6A6E  f5             PUSH AF               
  6A6F  cd543e         CALL 3E54             
  6A72  fdcb1e9e       RES 3,(IY+30)         
  6A76  f1             POP AF                
L0A_6A77:      ; vient de 0A:6A65, 0A:6A6C
  6A77  c670           ADD A,70              
  6A79  fdcb126e       BIT 5,(IY+18)         ; shiftLwrAlph (indicflags/shiftflags)
  6A7D  ca4a69         JP Z,694A             
  6A80  c638           ADD A,38              
  6A82  c34a69         JP 694A               

; Chiffre affiché pour chaque niveau de contraste 0 à 31 (C008h), lu en 69F5h
  6A85  db "00011122233344455556666777788899"

L0A_6AA5:      ; utilisée seulement par `_getkey` ; vient de 0A:68C3
  6AA5  fdcb1e56       BIT 2,(IY+30)         
  6AA9  c8             RET Z                 
  6AAA  fdcb1e5e       BIT 3,(IY+30)         
  6AAE  280d           JR Z,6ABD             
  6AB0  cdf96a         CALL 6AF9             
  6AB3  2013           JR NZ,6AC8            
  6AB5  cd543e         CALL 3E54             
  6AB8  fdcb1e9e       RES 3,(IY+30)         
  6ABC  c9             RET                   

L0A_6ABD:      ; vient de 0A:6AAE
  6ABD  cdf96a         CALL 6AF9             
  6AC0  c8             RET Z                 
  6AC1  fdcb1ede       SET 3,(IY+30)         
  6AC5  cd183b         CALL 3B18             
L0A_6AC8:      ; vient de 0A:6AB3
  6AC8  2a0fc0         LD HL,(C00F)          ; _curRow
  6ACB  e5             PUSH HL               
  6ACC  210014         LD HL,1400            
  6ACF  220fc0         LD (C00F),HL          ; _curRow
  6AD2  fd6e05         LD L,(IY+5)           
  6AD5  fd660d         LD H,(IY+13)          
  6AD8  e5             PUSH HL               
  6AD9  3ae7c3         LD A,(C3E7)           
  6ADC  f5             PUSH AF               
  6ADD  fdcb0d8e       RES 1,(IY+13)         ; appTextSave (appflags)
  6AE1  cdf96a         CALL 6AF9             
  6AE4  f3             DI                    
  6AE5  cdc83c         CALL 3CC8             ; _putmap
  6AE8  fb             EI                    
  6AE9  f1             POP AF                
  6AEA  32e7c3         LD (C3E7),A           
  6AED  e1             POP HL                
  6AEE  fd740d         LD (IY+13),H          
  6AF1  fd7505         LD (IY+5),L           
  6AF4  e1             POP HL                
  6AF5  220fc0         LD (C00F),HL          ; _curRow
  6AF8  c9             RET                   

L0A_6AF9:      ; utilisée seulement par `_getkey` ; vient de 0A:6AB0, 0A:6ABD, 0A:6AE1
  6AF9  3ee0           LD A,E0               
  6AFB  fd6612         LD H,(IY+18)          
  6AFE  cb5c           BIT 3,H               
  6B00  c0             RET NZ                
  6B01  cb64           BIT 4,H               
  6B03  c8             RET Z                 
  6B04  c602           ADD A,02              
  6B06  cb6c           BIT 5,H               
  6B08  c0             RET NZ                
  6B09  3d             DEC A                 
  6B0A  c9             RET                   

  6B0B  db 04h,02h,01h,03h,00h,00h,00h,00h,06h,0Ch,0Dh,0Eh,0Fh,10h,08h,00h
  6B1B  db 1Ah,1Fh,22h,25h,12h,64h,73h,00h,1Bh,1Eh,21h,24h,11h,62h,83h,09h

; table de pointeurs vers du code
  6B2B  dw 1D1Ch        ; L00_1D1C
  6B2D  dw 2320h        ; L00_2320
  6B2F  dw 6026h        ; L0A_6026
  6B31  dw 5C86h        ; L0A_5C86

  6B33  db 00h,16h,18h,66h,68h,6Ah,81h,00h,C6h,C5h,C4h,C3h,C2h,00h,07h,0Bh
  6B43  db 04h,87h,88h,03h,00h,00h,00h,00h,77h,80h,7Ah,6Ch,84h,5Eh,08h,00h

  6B53  db "]ynm"

  6B57  db 14h,65h,75h,00h,05h,6Fh,70h,7Bh,13h,63h,7Eh,0Ah

  6B63  db "qr|}_a"

  6B69  db 7Fh,78h,00h,17h,19h,67h,69h,6Bh,85h,00h,CBh,CAh,C9h,C8h,C7h,00h
  6B79  db 76h,82h,04h,02h,01h,03h,00h,00h,00h,00h,06h

  6B84  db "?;61,"

  6B89  db 08h,00h

  6B8B  db "'>:50+s",0

  6B93  db "A=94/*"

  6B99  db 83h,09h

  6B9B  db "@<83.)"

  6BA1  db 86h,5Ch,00h,15h

  6BA5  db "72-("

  6BA9  db 81h,00h,C6h,C5h,C4h,C3h,C2h,00h,07h,0Bh,04h,02h,01h,03h,00h,00h
  6BB9  db 00h,00h,06h

  6BBC  db "YUPKF"

  6BC1  db 08h,00h

  6BC3  db "'XTOJEs",0

  6BCB  db "[WSNID"

  6BD1  db 83h,09h

  6BD3  db "ZVRMHC"

; table de pointeurs vers du code
  6BD9  dw 5C86h        ; L0A_5C86
  6BDB  dw 1500h        ; L00_1500
  6BDD  dw 4C51h        ; L0A_4C51
  6BDF  dw 4247h        ; L0A_4247

  6BE1  db 81h,00h,C6h,C5h,C4h,C3h,C2h,00h,07h,0Bh

L0A_6BEB:      ; vient de 0A:6D8B, 0A:6DA3, 0A:6DA9
  6BEB  3e01           LD A,01               
L0A_6BED:      ; vient de 00:37EE, 0A:6DC1, 0A:6E1C
  6BED  f5             PUSH AF               
  6BEE  cf             RST 08                
  6BEF  cd3f42         CALL 423F             ; _FRAC
  6BF2  cd5c17         CALL 175C             
  6BF5  3a89c0         LD A,(C089)           ; _OP1
  6BF8  e680           AND 80                
  6BFA  c1             POP BC                
  6BFB  b0             OR B                  
  6BFC  3289c0         LD (C089),A           ; _OP1
  6BFF  110efc         LD DE,FC0E            
  6C02  cd0917         CALL 1709             
  6C05  306b           JR NC,6C72            
  6C07  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  6C0A  c6f2           ADD A,F2              
L0A_6C0C:      ; vient de 0A:6C15
  6C0C  c601           ADD A,01              
  6C0E  3807           JR C,6C17             
  6C10  f5             PUSH AF               
  6C11  cd5512         CALL 1255             
  6C14  f1             POP AF                
  6C15  18f5           JR 6C0C               

L0A_6C17:      ; vient de 0A:6C0E
  6C17  cdaa10         CALL 10AA             ; _OP1TOOP3
  6C1A  cd2712         CALL 1227             ; _ZEROOP1M
  6C1D  cf             RST 08                
  6C1E  3e01           LD A,01               
  6C20  329ec0         LD (C09E),A           ; _OP2EXT
  6C23  181e           JR 6C43               

L0A_6C25:      ; vient de 0A:6C5F
  6C25  32a0c0         LD (C0A0),A           ; _OP3EXPM
  6C28  cd7e10         CALL 107E             ; _OP1TOOP4
  6C2B  cd1e11         CALL 111E             ; _OP2TOOP1
  6C2E  0609           LD B,09               
L0A_6C30:      ; vient de 0A:6C3A
  6C30  c5             PUSH BC               
  6C31  cd446d         CALL 6D44             
  6C34  cdfb6c         CALL 6CFB             
  6C37  3839           JR C,6C72             
  6C39  c1             POP BC                
  6C3A  10f4           DJNZ 6C30             
  6C3C  cd1a6d         CALL 6D1A             
  6C3F  cf             RST 08                
  6C40  cddf10         CALL 10DF             ; _OP4TOOP1
L0A_6C43:      ; vient de 0A:6C23
  6C43  21a2c0         LD HL,C0A2            ; adresse de _OP3M
  6C46  cd7012         CALL 1270             
  6C49  e60f           AND 0F                
  6C4B  280d           JR Z,6C5A             
  6C4D  47             LD B,A                
L0A_6C4E:      ; vient de 0A:6C58
  6C4E  c5             PUSH BC               
  6C4F  cd446d         CALL 6D44             
  6C52  cdfb6c         CALL 6CFB             
  6C55  381b           JR C,6C72             
  6C57  c1             POP BC                
  6C58  10f4           DJNZ 6C4E             
L0A_6C5A:      ; vient de 0A:6C4B
  6C5A  3aa0c0         LD A,(C0A0)           ; _OP3EXPM
  6C5D  d601           SUB 01                
  6C5F  30c4           JR NC,6C25            
  6C61  cd1a6d         CALL 6D1A             
  6C64  cd486d         CALL 6D48             
  6C67  2009           JR NZ,6C72            
  6C69  3a89c0         LD A,(C089)           ; _OP1
  6C6C  e680           AND 80                
  6C6E  c8             RET Z                 
  6C6F  c30c6d         JP 6D0C               

L0A_6C72:      ; 7 références
  6C72  c3900e         JP 0E90               

L0A_6C75:      ; vient de 0A:6D6E, 0A:6D7B, 0A:6D88, 0A:6D91
  6C75  3e01           LD A,01               
L0A_6C77:      ; vient de 00:3146, 0A:6DE3
  6C77  e603           AND 03                
  6C79  f5             PUSH AF               
  6C7A  3289c0         LD (C089),A           ; _OP1
  6C7D  cd486d         CALL 6D48             
  6C80  280d           JR Z,6C8F             
  6C82  cd0c6d         CALL 6D0C             
  6C85  cd486d         CALL 6D48             
  6C88  20e8           JR NZ,6C72            
  6C8A  3e80           LD A,80               
  6C8C  3289c0         LD (C089),A           ; _OP1
L0A_6C8F:      ; vient de 0A:6C80
  6C8F  2189c0         LD HL,C089            ; adresse de _OP1
  6C92  7e             LD A,(HL)             
  6C93  e680           AND 80                
  6C95  77             LD (HL),A             
  6C96  cdaa10         CALL 10AA             ; _OP1TOOP3
  6C99  cd2712         CALL 1227             ; _ZEROOP1M
  6C9C  cf             RST 08                
  6C9D  3e01           LD A,01               
  6C9F  329dc0         LD (C09D),A           ; _OP2+9
  6CA2  3e10           LD A,10               
  6CA4  32a0c0         LD (C0A0),A           ; _OP3EXPM
  6CA7  f1             POP AF                
  6CA8  d602           SUB 02                
  6CAA  3e03           LD A,03               
  6CAC  3805           JR C,6CB3             
  6CAE  3e02           LD A,02               
  6CB0  2801           JR Z,6CB3             
  6CB2  af             XOR A                 
L0A_6CB3:      ; vient de 0A:6CAC, 0A:6CB0
  6CB3  329fc0         LD (C09F),A           ; _OP3
  6CB6  181a           JR 6CD2               

L0A_6CB8:      ; vient de 0A:6CEF
  6CB8  3a9fc0         LD A,(C09F)           ; _OP3
  6CBB  fe05           CP 05                 
  6CBD  2813           JR Z,6CD2             
L0A_6CBF:      ; vient de 0A:6CD0
  6CBF  f5             PUSH AF               
  6CC0  cd4313         CALL 1343             
  6CC3  3008           JR NC,6CCD            
  6CC5  f1             POP AF                
  6CC6  3e05           LD A,05               
  6CC8  329fc0         LD (C09F),A           ; _OP3
  6CCB  1805           JR 6CD2               

L0A_6CCD:      ; vient de 0A:6CC3
  6CCD  f1             POP AF                
  6CCE  d601           SUB 01                
  6CD0  30ed           JR NC,6CBF            
L0A_6CD2:      ; vient de 0A:6CB6, 0A:6CBD, 0A:6CCB
  6CD2  21a2c0         LD HL,C0A2            ; adresse de _OP3M
  6CD5  cd6c12         CALL 126C             
  6CD8  e60f           AND 0F                
  6CDA  280f           JR Z,6CEB             
  6CDC  47             LD B,A                
  6CDD  3a9fc0         LD A,(C09F)           ; _OP3
  6CE0  fe05           CP 05                 
  6CE2  288e           JR Z,6C72             
L0A_6CE4:      ; vient de 0A:6CE9
  6CE4  cd4813         CALL 1348             
  6CE7  3889           JR C,6C72             
  6CE9  10f9           DJNZ 6CE4             
L0A_6CEB:      ; vient de 0A:6CDA
  6CEB  21a0c0         LD HL,C0A0            ; adresse de _OP3EXPM
  6CEE  35             DEC (HL)              
  6CEF  20c7           JR NZ,6CB8            
  6CF1  210dfc         LD HL,FC0D            
  6CF4  228ac0         LD (C08A),HL          ; _OP1EXPM
  6CF7  cd1619         CALL 1916             
  6CFA  c9             RET                   

L0A_6CFB:      ; vient de 0A:6C34, 0A:6C52, 0A:6D17
  6CFB  219ec0         LD HL,C09E            ; adresse de _OP2EXT
  6CFE  1193c0         LD DE,C093            ; adresse de _OP1EXT
  6D01  0608           LD B,08               
  6D03  b7             OR A                  
L0A_6D04:      ; vient de 0A:6D09
  6D04  1a             LD A,(DE)             
  6D05  8e             ADC A,(HL)            
  6D06  12             LD (DE),A             
  6D07  1b             DEC DE                
  6D08  2b             DEC HL                
  6D09  10f9           DJNZ 6D04             
  6D0B  c9             RET                   

L0A_6D0C:      ; utilisée seulement par `_YTOX` ; vient de 0A:6C6F, 0A:6C82
  6D0C  cd946d         CALL 6D94             
  6D0F  cd3112         CALL 1231             ; _ZEROOP2
  6D12  3e01           LD A,01               
  6D14  329ec0         LD (C09E),A           ; _OP2EXT
  6D17  cdfb6c         CALL 6CFB             
L0A_6D1A:      ; vient de 0A:6C3C, 0A:6C61
  6D1A  0601           LD B,01               
L0A_6D1C:      ; vient de 0A:6D46
  6D1C  3a89c0         LD A,(C089)           ; _OP1
  6D1F  e61f           AND 1F                
  6D21  d602           SUB 02                
  6D23  d8             RET C                 
  6D24  3e77           LD A,77               
  6D26  2802           JR Z,6D2A             
  6D28  3e11           LD A,11               
L0A_6D2A:      ; vient de 0A:6D26
  6D2A  cb40           BIT 0,B               
  6D2C  218cc0         LD HL,C08C            ; adresse de _OP1M
  6D2F  0608           LD B,08               
  6D31  2009           JR NZ,6D3C            
  6D33  2f             CPL                   
  6D34  4f             LD C,A                
L0A_6D35:      ; vient de 0A:6D39
  6D35  7e             LD A,(HL)             
  6D36  b1             OR C                  
  6D37  77             LD (HL),A             
  6D38  23             INC HL                
  6D39  10fa           DJNZ 6D35             
  6D3B  c9             RET                   

L0A_6D3C:      ; vient de 0A:6D31
  6D3C  4f             LD C,A                
L0A_6D3D:      ; vient de 0A:6D41
  6D3D  7e             LD A,(HL)             
  6D3E  a1             AND C                 
  6D3F  77             LD (HL),A             
  6D40  23             INC HL                
  6D41  10fa           DJNZ 6D3D             
  6D43  c9             RET                   

L0A_6D44:      ; vient de 0A:6C31, 0A:6C4F
  6D44  0600           LD B,00               
  6D46  18d4           JR 6D1C               

L0A_6D48:      ; vient de 0A:6C64, 0A:6C7D, 0A:6C85
  6D48  3a89c0         LD A,(C089)           ; _OP1
  6D4B  e603           AND 03                
  6D4D  218cc0         LD HL,C08C            ; adresse de _OP1M
  6D50  d602           SUB 02                
  6D52  3e80           LD A,80               
  6D54  3806           JR C,6D5C             
  6D56  3e40           LD A,40               
  6D58  2802           JR Z,6D5C             
  6D5A  3e10           LD A,10               
L0A_6D5C:      ; vient de 0A:6D54, 0A:6D58
  6D5C  a6             AND (HL)              
  6D5D  c9             RET                   

L0A_6D5E:      ; and, or, xor bit à bit ; vient de 00:36B0
  6D5E  79             LD A,C                
  6D5F  b7             OR A                  
  6D60  c2b00e         JP NZ,0EB0            
  6D63  e9             JP (HL)               

L0A_6D64:      ; vient de 00:369E
  6D64  cda06d         CALL 6DA0             
L0A_6D67:      ; vient de 0A:6D6C
  6D67  1a             LD A,(DE)             
  6D68  a6             AND (HL)              
  6D69  12             LD (DE),A             
  6D6A  13             INC DE                
  6D6B  23             INC HL                
  6D6C  10f9           DJNZ 6D67             
  6D6E  c3756c         JP 6C75               

L0A_6D71:      ; vient de 00:36A4
  6D71  cda06d         CALL 6DA0             
L0A_6D74:      ; vient de 0A:6D79
  6D74  1a             LD A,(DE)             
  6D75  b6             OR (HL)               
  6D76  12             LD (DE),A             
  6D77  13             INC DE                
  6D78  23             INC HL                
  6D79  10f9           DJNZ 6D74             
  6D7B  c3756c         JP 6C75               

L0A_6D7E:      ; vient de 00:36AA
  6D7E  cda06d         CALL 6DA0             
L0A_6D81:      ; vient de 0A:6D86
  6D81  1a             LD A,(DE)             
  6D82  ae             XOR (HL)              
  6D83  12             LD (DE),A             
  6D84  13             INC DE                
  6D85  23             INC HL                
  6D86  10f9           DJNZ 6D81             
  6D88  c3756c         JP 6C75               

L0A_6D8B:      ; not bit à bit ; vient de 00:3764
  6D8B  cdeb6b         CALL 6BEB             
  6D8E  cd946d         CALL 6D94             
  6D91  c3756c         JP 6C75               

L0A_6D94:      ; vient de 0A:6D0C, 0A:6D8E
  6D94  218cc0         LD HL,C08C            ; adresse de _OP1M
  6D97  0608           LD B,08               
L0A_6D99:      ; vient de 0A:6D9D
  6D99  7e             LD A,(HL)             
  6D9A  2f             CPL                   
  6D9B  77             LD (HL),A             
  6D9C  23             INC HL                
  6D9D  10fa           DJNZ 6D99             
  6D9F  c9             RET                   

L0A_6DA0:      ; vient de 0A:6D64, 0A:6D71, 0A:6D7E
  6DA0  cdfe10         CALL 10FE             ; _OP2TOOP5
  6DA3  cdeb6b         CALL 6BEB             
  6DA6  cd2814         CALL 1428             
  6DA9  cdeb6b         CALL 6BEB             
  6DAC  cdb210         CALL 10B2             ; _OP5TOOP2
  6DAF  2197c0         LD HL,C097            ; adresse de _OP2M
  6DB2  118cc0         LD DE,C08C            ; adresse de _OP1M
  6DB5  0608           LD B,08               
  6DB7  c9             RET                   

L0A_6DB8:      ; rotR ; vient de 00:37D0
  6DB8  3e01           LD A,01               
  6DBA  1801           JR 6DBD               

L0A_6DBC:      ; shftR ; vient de 00:37DC
  6DBC  af             XOR A                 
L0A_6DBD:      ; vient de 0A:6DBA
  6DBD  f5             PUSH AF               
  6DBE  cd5a6e         CALL 6E5A             
  6DC1  cded6b         CALL 6BED             
  6DC4  218cc0         LD HL,C08C            ; adresse de _OP1M
  6DC7  3a89c0         LD A,(C089)           ; _OP1
  6DCA  e603           AND 03                
  6DCC  fe03           CP 03                 
  6DCE  2016           JR NZ,6DE6            
  6DD0  cd6c12         CALL 126C             
  6DD3  cd5012         CALL 1250             
L0A_6DD6:      ; vient de 0A:6E07, 0A:6E0D, 0A:6E11
  6DD6  218cc0         LD HL,C08C            ; adresse de _OP1M
L0A_6DD9:      ; vient de 0A:6E31
  6DD9  d1             POP DE                
  6DDA  cb42           BIT 0,D               
  6DDC  2802           JR Z,6DE0             
  6DDE  b6             OR (HL)               
  6DDF  77             LD (HL),A             
L0A_6DE0:      ; vient de 0A:6DDC
  6DE0  3a89c0         LD A,(C089)           ; _OP1
  6DE3  c3776c         JP 6C77               

L0A_6DE6:      ; vient de 0A:6DCE
  6DE6  4f             LD C,A                
  6DE7  af             XOR A                 
  6DE8  0608           LD B,08               
  6DEA  f5             PUSH AF               
L0A_6DEB:      ; vient de 0A:6E04
  6DEB  f1             POP AF                
  6DEC  cb1e           RR (HL)               
  6DEE  f5             PUSH AF               
  6DEF  cb41           BIT 0,C               
  6DF1  2010           JR NZ,6E03            
  6DF3  cb5e           BIT 3,(HL)            
  6DF5  2804           JR Z,6DFB             
  6DF7  cb9e           RES 3,(HL)            
  6DF9  cbd6           SET 2,(HL)            
L0A_6DFB:      ; vient de 0A:6DF5
  6DFB  cb7e           BIT 7,(HL)            
  6DFD  2804           JR Z,6E03             
  6DFF  cbbe           RES 7,(HL)            
  6E01  cbf6           SET 6,(HL)            
L0A_6E03:      ; vient de 0A:6DF1, 0A:6DFD
  6E03  23             INC HL                
  6E04  10e5           DJNZ 6DEB             
  6E06  f1             POP AF                
  6E07  30cd           JR NC,6DD6            
  6E09  3e80           LD A,80               
  6E0B  cb41           BIT 0,C               
  6E0D  20c7           JR NZ,6DD6            
  6E0F  3e40           LD A,40               
  6E11  18c3           JR 6DD6               

L0A_6E13:      ; rotL ; vient de 00:37D6
  6E13  3e01           LD A,01               
  6E15  1801           JR 6E18               

L0A_6E17:      ; shftL ; vient de 00:37E2
  6E17  af             XOR A                 
L0A_6E18:      ; vient de 0A:6E15
  6E18  f5             PUSH AF               
  6E19  cd5a6e         CALL 6E5A             
  6E1C  cded6b         CALL 6BED             
  6E1F  2193c0         LD HL,C093            ; adresse de _OP1EXT
  6E22  3a89c0         LD A,(C089)           ; _OP1
  6E25  e603           AND 03                
  6E27  fe03           CP 03                 
  6E29  2008           JR NZ,6E33            
  6E2B  cda012         CALL 12A0             
L0A_6E2E:      ; vient de 0A:6E58
  6E2E  2193c0         LD HL,C093            ; adresse de _OP1EXT
  6E31  18a6           JR 6DD9               

L0A_6E33:      ; vient de 0A:6E29
  6E33  4f             LD C,A                
  6E34  af             XOR A                 
  6E35  0608           LD B,08               
  6E37  f5             PUSH AF               
L0A_6E38:      ; vient de 0A:6E52
  6E38  f1             POP AF                
  6E39  cb16           RL (HL)               
  6E3B  f5             PUSH AF               
  6E3C  cb41           BIT 0,C               
  6E3E  2011           JR NZ,6E51            
  6E40  cb5e           BIT 3,(HL)            
  6E42  2804           JR Z,6E48             
  6E44  cb9e           RES 3,(HL)            
  6E46  cbe6           SET 4,(HL)            
L0A_6E48:      ; vient de 0A:6E42
  6E48  cb7e           BIT 7,(HL)            
  6E4A  2805           JR Z,6E51             
  6E4C  cbbe           RES 7,(HL)            
  6E4E  f1             POP AF                
  6E4F  37             SCF                   
  6E50  f5             PUSH AF               
L0A_6E51:      ; vient de 0A:6E3E, 0A:6E4A
  6E51  2b             DEC HL                
  6E52  10e4           DJNZ 6E38             
  6E54  af             XOR A                 
  6E55  f1             POP AF                
  6E56  ce00           ADC A,00              
  6E58  18d4           JR 6E2E               

L0A_6E5A:      ; vient de 0A:6DBE, 0A:6E19
  6E5A  3e01           LD A,01               
  6E5C  fdcb0a56       BIT 2,(IY+10)         ; fmtflags
  6E60  c0             RET NZ                
  6E61  3c             INC A                 
  6E62  fdcb0a5e       BIT 3,(IY+10)         ; fmtflags
  6E66  c0             RET NZ                
  6E67  3c             INC A                 
  6E68  fdcb0a66       BIT 4,(IY+10)         ; fmtflags
  6E6C  c0             RET NZ                
  6E6D  c3a80e         JP 0EA8               

_RANDOM:      ; vient de 00:372E, 0A:516E, 0A:528D, 0A:5370
  6E70  11facd         LD DE,CDFA            
  6E73  cdf26e         CALL 6EF2             
  6E76  11facd         LD DE,CDFA            
  6E79  cd9a11         CALL 119A             ; _MOVFROP1
  6E7C  21756f         LD HL,6F75            
  6E7F  1104ce         LD DE,CE04            
  6E82  cdf56e         CALL 6EF5             
  6E85  1104ce         LD DE,CE04            
  6E88  cd9a11         CALL 119A             ; _MOVFROP1
  6E8B  21facd         LD HL,CDFA            
  6E8E  cd9411         CALL 1194             ; _MOV10TOOP2
  6E91  cd5c17         CALL 175C             
  6E94  cdef11         CALL 11EF             ; _OP2SET1
  6E97  cd1910         CALL 1019             
  6E9A  300b           JR NC,6EA7            
  6E9C  216b6f         LD HL,6F6B            
  6E9F  cd9411         CALL 1194             ; _MOV10TOOP2
  6EA2  219bc0         LD HL,C09B            ; adresse de _OP2+7
  6EA5  35             DEC (HL)              
  6EA6  f7             RST 30                
L0A_6EA7:      ; vient de 0A:6E9A
  6EA7  21916f         LD HL,6F91            
  6EAA  cd9411         CALL 1194             ; _MOV10TOOP2
  6EAD  ef             RST 28                
  6EAE  c9             RET                   

L0A_6EAF:      ; vient de 00:3140
  6EAF  cdd10f         CALL 0FD1             
  6EB2  c2b00e         JP NZ,0EB0            
  6EB5  cd0e11         CALL 110E             ; _OP1TOOP6
  6EB8  ed5b8ac0       LD DE,(C08A)          ; _OP1EXPM
  6EBC  2108fc         LD HL,FC08            
  6EBF  b7             OR A                  
  6EC0  cd0701         CALL 0107             
  6EC3  3003           JR NC,6EC8            
  6EC5  228ac0         LD (C08A),HL          ; _OP1EXPM
L0A_6EC8:      ; vient de 0A:6EC3
  6EC8  cdea15         CALL 15EA             
  6ECB  cf             RST 08                
  6ECC  cd3f42         CALL 423F             ; _FRAC
  6ECF  cd5c17         CALL 175C             
  6ED2  cd6014         CALL 1460             
  6ED5  2814           JR Z,6EEB             
  6ED7  1104ce         LD DE,CE04            
  6EDA  cd9a11         CALL 119A             ; _MOVFROP1
  6EDD  1104ce         LD DE,CE04            
  6EE0  cdf26e         CALL 6EF2             
  6EE3  11facd         LD DE,CDFA            
  6EE6  cd9a11         CALL 119A             ; _MOVFROP1
  6EE9  1803           JR 6EEE               

L0A_6EEB:      ; vient de 0A:6ED5
  6EEB  cd3f6f         CALL 6F3F             
L0A_6EEE:      ; vient de 0A:6EE9
  6EEE  cdda10         CALL 10DA             ; _OP6TOOP1
  6EF1  c9             RET                   

L0A_6EF2:      ; vient de 0A:6E73, 0A:6EE0
  6EF2  21596f         LD HL,6F59            
L0A_6EF5:      ; utilisée seulement par `_RANDOM` ; vient de 0A:6E82
  6EF5  d5             PUSH DE               
  6EF6  cd4b6f         CALL 6F4B             
  6EF9  e1             POP HL                
  6EFA  d5             PUSH DE               
  6EFB  e5             PUSH HL               
  6EFC  e7             RST 20                
  6EFD  cd9f42         CALL 429F             ; _FPDIV
  6F00  cdfe10         CALL 10FE             ; _OP2TOOP5
  6F03  cf             RST 08                
  6F04  cd3f42         CALL 423F             ; _FRAC
  6F07  cd5c17         CALL 175C             
  6F0A  cd7e10         CALL 107E             ; _OP1TOOP4
  6F0D  cdb210         CALL 10B2             ; _OP5TOOP2
  6F10  ef             RST 28                
  6F11  e1             POP HL                
  6F12  cd9411         CALL 1194             ; _MOV10TOOP2
  6F15  cd5c17         CALL 175C             
  6F18  e1             POP HL                
  6F19  cd4b6f         CALL 6F4B             
  6F1C  d5             PUSH DE               
  6F1D  ef             RST 28                
  6F1E  cd1611         CALL 1116             ; _OP1TOOP5
  6F21  cddf10         CALL 10DF             ; _OP4TOOP1
  6F24  e1             POP HL                
  6F25  cd4b6f         CALL 6F4B             
  6F28  d5             PUSH DE               
  6F29  ef             RST 28                
  6F2A  cdb210         CALL 10B2             ; _OP5TOOP2
  6F2D  cd5c17         CALL 175C             
  6F30  e1             POP HL                
  6F31  cd6014         CALL 1460             
  6F34  2804           JR Z,6F3A             
  6F36  cddf15         CALL 15DF             
  6F39  c8             RET Z                 
L0A_6F3A:      ; vient de 0A:6F34
  6F3A  cd9411         CALL 1194             ; _MOV10TOOP2
  6F3D  f7             RST 30                
  6F3E  c9             RET                   

L0A_6F3F:      ; vient de 00:2DCE, 0A:6EEB
  6F3F  219b6f         LD HL,6F9B            
  6F42  11facd         LD DE,CDFA            
  6F45  011400         LD BC,0014            
  6F48  edb0           LDIR                  
  6F4A  c9             RET                   

L0A_6F4B:      ; utilisée seulement par `_RANDOM` ; vient de 0A:6EF6, 0A:6F19, 0A:6F25
  6F4B  1194c0         LD DE,C094            ; adresse de _OP2
  6F4E  010600         LD BC,0006            
  6F51  edb0           LDIR                  
  6F53  eb             EX DE,HL              
  6F54  0604           LD B,04               
  6F56  c34112         JP 1241               

  6F59  db 00h,04h,FCh,53h,66h,80h,00h,04h,FCh,40h,01h,40h,00h,04h,FCh,12h
  6F69  db 21h,10h

  6F6B  db 00h,09h,FCh,21h,47h,48h,35h,63h,00h,00h   ; nombre 2.147483563e9

  6F75  db 00h,04h,FCh,52h,77h,40h

; table de pointeurs vers du code
  6F7B  dw 0400h        ; L00_0400
  6F7D  dw 40FCh        ; L0A_40FC
  6F7F  dw 2069h        ; L00_2069
  6F81  dw 0300h        ; L00_0300

  6F83  db FCh,37h,91h,00h

  6F87  db 00h,09h,FCh,21h,47h,48h,33h,99h,00h,00h   ; nombre 2.147483399e9

  6F91  db 00h,F6h,FBh,46h,56h,61h,30h,59h,55h,50h   ; nombre 4.656613059555e-10

; table de pointeurs vers du code
  6F9B  dw 0400h        ; L00_0400
  6F9D  dw 12FCh        ; L00_12FC
  6F9F  dw 5034h        ; L0A_5034

  6FA1  db 00h,00h,00h,00h

  6FA5  db 00h,04h,FCh,67h,89h,00h,00h,00h,00h,00h   ; nombre 6.789e4

  6FAF  ds 4177, FFh            ; remplissage

