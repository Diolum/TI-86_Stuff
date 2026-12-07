; TI-86, ROM prototype 1.6 avec chargeur flash : page 05 (fichier 14000 a 17FFF)
; adresses CPU : 4000h à 7FFFh quand le port 5 vaut 05h
; code atteint par le parcours, code non atteint (marqué), et données typées : chaque octet de la page est classé

L05_4000:      ; FMAX au graphe : retenue mise, puis code commun de fMin et fMax ; vient de 00:2E7C
  4000  37             SCF                   
  4001  1801           JR 4004               

L05_4003:      ; FMIN au graphe : retenue nulle, puis code commun de fMin et fMax ; vient de 00:2E76
  4003  af             XOR A                 
L05_4004:      ; vient de 05:4001
  4004  0600           LD B,00               
  4006  f5             PUSH AF               
  4007  c5             PUSH BC               
  4008  cd1611         CALL 1116             ; _OP1TOOP5
  400B  cdbf16         CALL 16BF             
  400E  cd7e10         CALL 107E             ; _OP1TOOP4
  4011  1805           JR 4018               

L05_4013:      ; fMin et fMax : recherche d'un extremum par la section dorée (constante 437Fh) ; vient de 00:387E
  4013  f5             PUSH AF               
  4014  c5             PUSH BC               
  4015  cd1611         CALL 1116             ; _OP1TOOP5
L05_4018:      ; vient de 05:4011
  4018  fdcb076e       BIT 5,(IY+7)          
  401C  c2d90e         JP NZ,0ED9            
  401F  cda03d         CALL 3DA0             
  4022  cd4022         CALL 2240             
  4025  219600         LD HL,0096            
  4028  cd2d22         CALL 222D             
  402B  cd3b22         CALL 223B             
  402E  cdd016         CALL 16D0             
  4031  cde910         CALL 10E9             ; _OP3TOOP1
  4034  f1             POP AF                
  4035  b7             OR A                  
  4036  202e           JR NZ,4066            
  4038  21aec6         LD HL,C6AE            
  403B  e7             RST 20                
  403C  21a4c6         LD HL,C6A4            
  403F  cd9411         CALL 1194             ; _MOV10TOOP2
  4042  cd0269         CALL 6902             
  4045  cd2069         CALL 6920             
  4048  cdda33         CALL 33DA             ; _RCLX
  404B  cd8a69         CALL 698A             
  404E  cd1910         CALL 1019             
  4051  3810           JR C,4063             
  4053  cdfb67         CALL 67FB             
  4056  cdb668         CALL 68B6             
  4059  cd1910         CALL 1019             
  405C  3805           JR C,4063             
  405E  cdbb68         CALL 68BB             
  4061  1826           JR 4089               

L05_4063:      ; vient de 05:4051, 05:405C
  4063  c3dd0e         JP 0EDD               

L05_4066:      ; vient de 05:4036
  4066  cd0269         CALL 6902             
  4069  cd2069         CALL 6920             
  406C  cd8c39         CALL 398C             ; _FPSUB
  406F  cddf15         CALL 15DF             
  4072  c2dd0e         JP NZ,0EDD            
  4075  cd6014         CALL 1460             
  4078  cadd0e         JP Z,0EDD             
  407B  217f43         LD HL,437F            
  407E  cd9411         CALL 1194             ; _MOV10TOOP2
  4081  ef             RST 28                
  4082  cd0968         CALL 6809             
  4085  f7             RST 30                
  4086  cd8a69         CALL 698A             
L05_4089:      ; vient de 05:4061
  4089  cd8e69         CALL 698E             
  408C  cd9269         CALL 6992             
  408F  cdc968         CALL 68C9             
  4092  cd1439         CALL 3914             
  4095  e1             POP HL                
  4096  229fc0         LD (C09F),HL          ; _OP3
  4099  fdcb07ee       SET 5,(IY+7)          
  409D  214c43         LD HL,434C            
  40A0  cd410f         CALL 0F41             
  40A3  cd1c12         CALL 121C             ; _OP2SET0
  40A6  cd4a22         CALL 224A             
  40A9  cdbe3d         CALL 3DBE             
  40AC  cdbb68         CALL 68BB             
  40AF  2a9fc0         LD HL,(C09F)          ; _OP3
  40B2  e5             PUSH HL               
  40B3  f1             POP AF                
  40B4  f5             PUSH AF               
  40B5  cd1d43         CALL 431D             
  40B8  cd7669         CALL 6976             
  40BB  cd7a69         CALL 697A             
  40BE  cd7e69         CALL 697E             
  40C1  cd2112         CALL 1221             ; _OP1SET0
  40C4  cd4169         CALL 6941             
L05_40C7:      ; fMin : tour de la méthode de Brent (seuils tol1 et t2, test d'arrêt) ; vient de 05:41D3, 05:41EE, 05:41FD, 05:421D
  40C7  cdbb68         CALL 68BB             
  40CA  cdea15         CALL 15EA             
  40CD  216877         LD HL,7768            
  40D0  cd9411         CALL 1194             ; _MOV10TOOP2
  40D3  ef             RST 28                
  40D4  cd7e10         CALL 107E             ; _OP1TOOP4
  40D7  3e21           LD A,21               
  40D9  cd2c39         CALL 392C             
  40DC  3e33           LD A,33               
  40DE  cdea4b         CALL 4BEA             
  40E1  cd9010         CALL 1090             ; _OP4TOOP2
  40E4  f7             RST 30                
  40E5  cd3969         CALL 6939             
  40E8  cd6117         CALL 1761             
  40EB  cd3069         CALL 6930             
  40EE  cdfb67         CALL 67FB             
  40F1  cd0968         CALL 6809             
  40F4  f7             RST 30                
  40F5  cd9e39         CALL 399E             ; _TIMESPT5
  40F8  cd2769         CALL 6927             
  40FB  cdb668         CALL 68B6             
  40FE  cd5c17         CALL 175C             
  4101  cdea15         CALL 15EA             
  4104  cd7e10         CALL 107E             ; _OP1TOOP4
  4107  cdfb67         CALL 67FB             
  410A  cd0968         CALL 6809             
  410D  cd8c39         CALL 398C             ; _FPSUB
  4110  cd9e39         CALL 399E             ; _TIMESPT5
  4113  cd3468         CALL 6834             
  4116  cd5c17         CALL 175C             
  4119  cd9010         CALL 1090             ; _OP4TOOP2
  411C  cd1910         CALL 1019             
  411F  d25c43         JP NC,435C            
  4122  cd4868         CALL 6848             
  4125  cd6968         CALL 6869             
  4128  cd1310         CALL 1013             
  412B  da2a42         JP C,422A             
L05_412E:      ; fMin : pas de la section dorée (0,381966 × distance à la borne la plus éloignée) ; 6 références
  412E  cdbb68         CALL 68BB             
  4131  cd1c68         CALL 681C             
  4134  cd1910         CALL 1019             
  4137  f5             PUSH AF               
  4138  dcfb67         CALL C,67FB           
  413B  f1             POP AF                
  413C  d40e68         CALL NC,680E          
  413F  cdb668         CALL 68B6             
  4142  cd8c39         CALL 398C             ; _FPSUB
  4145  cd4169         CALL 6941             
  4148  217f43         LD HL,437F            
  414B  cd9411         CALL 1194             ; _MOV10TOOP2
  414E  ef             RST 28                
  414F  cd3d69         CALL 693D             
L05_4152:      ; vient de 05:4314, 05:431A
  4152  3a89c0         LD A,(C089)           ; _OP1
  4155  f5             PUSH AF               
  4156  cd4068         CALL 6840             
  4159  cd1310         CALL 1013             
  415C  3806           JR C,4164             
  415E  f1             POP AF                
  415F  cd6268         CALL 6862             
  4162  1807           JR 416B               

L05_4164:      ; vient de 05:415C
  4164  cd4868         CALL 6848             
  4167  f1             POP AF                
  4168  3289c0         LD (C089),A           ; _OP1
L05_416B:      ; vient de 05:4162
  416B  cdb668         CALL 68B6             
  416E  f7             RST 30                
  416F  cd8269         CALL 6982             
  4172  cdb668         CALL 68B6             
  4175  cd1910         CALL 1019             
  4178  f5             PUSH AF               
  4179  cdaf68         CALL 68AF             
  417C  c1             POP BC                
  417D  f1             POP AF                
  417E  f5             PUSH AF               
  417F  c5             PUSH BC               
  4180  cd1d43         CALL 431D             
  4183  cd6d69         CALL 696D             
  4186  cd8668         CALL 6886             
  4189  cd1910         CALL 1019             
  418C  da0042         JP C,4200             
  418F  ca0042         JP Z,4200             
  4192  cdaf68         CALL 68AF             
  4195  f1             POP AF                
  4196  f5             PUSH AF               
  4197  dc1969         CALL C,6919           
  419A  f1             POP AF                
  419B  d40269         CALL NC,6902          
  419E  cd9768         CALL 6897             
  41A1  cd7568         CALL 6875             
  41A4  cd1910         CALL 1019             
  41A7  302d           JR NC,41D6            
  41A9  cdc268         CALL 68C2             
  41AC  cdb668         CALL 68B6             
  41AF  cd1910         CALL 1019             
  41B2  2822           JR Z,41D6             
  41B4  cda368         CALL 68A3             
  41B7  cd7568         CALL 6875             
  41BA  cd1910         CALL 1019             
  41BD  3032           JR NC,41F1            
  41BF  cde568         CALL 68E5             
  41C2  cdb668         CALL 68B6             
  41C5  cd1910         CALL 1019             
  41C8  2827           JR Z,41F1             
  41CA  cdc268         CALL 68C2             
  41CD  cdec68         CALL 68EC             
  41D0  cd1910         CALL 1019             
  41D3  c2c740         JP NZ,40C7            
L05_41D6:      ; vient de 05:41A7, 05:41B2
  41D6  cdc268         CALL 68C2             
  41D9  cd9269         CALL 6992             
  41DC  cd9768         CALL 6897             
  41DF  cd7e69         CALL 697E             
  41E2  cdaf68         CALL 68AF             
  41E5  cd8e69         CALL 698E             
  41E8  cd7a68         CALL 687A             
  41EB  cd7a69         CALL 697A             
  41EE  c3c740         JP 40C7               

L05_41F1:      ; vient de 05:41BD, 05:41C8
  41F1  cdaf68         CALL 68AF             
  41F4  cd9269         CALL 6992             
  41F7  cd7a68         CALL 687A             
  41FA  cd7e69         CALL 697E             
  41FD  c3c740         JP 40C7               

L05_4200:      ; vient de 05:418C, 05:418F
  4200  cdbb68         CALL 68BB             
  4203  f1             POP AF                
  4204  f5             PUSH AF               
  4205  dc0269         CALL C,6902           
  4208  f1             POP AF                
  4209  d41969         CALL NC,6919          
  420C  cd1b22         CALL 221B             
  420F  1160ff         LD DE,FF60            
  4212  19             ADD HL,DE             
  4213  eb             EX DE,HL              
  4214  210a00         LD HL,000A            
  4217  19             ADD HL,DE             
  4218  014600         LD BC,0046            
  421B  edb0           LDIR                  
  421D  c3c740         JP 40C7               

L05_4220:      ; reprise après une erreur, filet posé en 05:422A
  4220  f680           OR 80                 
  4222  fe81           CP 81                 
  4224  c2160f         JP NZ,0F16            
  4227  c32e41         JP 412E               

L05_422A:      ; fMin : pas parabolique, avec la borne b à la place de w ; vient de 05:412B
  422A  212042         LD HL,4220            
  422D  cd410f         CALL 0F41             
  4230  cde568         CALL 68E5             
  4233  cdb668         CALL 68B6             
  4236  cd5c17         CALL 175C             
  4239  cdaa10         CALL 10AA             ; _OP1TOOP3
  423C  cd8168         CALL 6881             
  423F  cd9268         CALL 6892             
  4242  cd8c39         CALL 398C             ; _FPSUB
  4245  cda210         CALL 10A2             ; _OP3TOOP2
  4248  ef             RST 28                
  4249  cd0e11         CALL 110E             ; _OP1TOOP6
  424C  ef             RST 28                
  424D  cd1611         CALL 1116             ; _OP1TOOP5
  4250  cdfb67         CALL 67FB             
  4253  cdb668         CALL 68B6             
  4256  cd5c17         CALL 175C             
  4259  cdaa10         CALL 10AA             ; _OP1TOOP3
  425C  cd8168         CALL 6881             
  425F  cd9e68         CALL 689E             
  4262  cd8c39         CALL 398C             ; _FPSUB
  4265  cda210         CALL 10A2             ; _OP3TOOP2
  4268  ef             RST 28                
  4269  cd7e10         CALL 107E             ; _OP1TOOP4
  426C  ef             RST 28                
  426D  cdb210         CALL 10B2             ; _OP5TOOP2
  4270  cd5c17         CALL 175C             
  4273  cd1611         CALL 1116             ; _OP1TOOP5
  4276  cdda10         CALL 10DA             ; _OP6TOOP1
  4279  cd9010         CALL 1090             ; _OP4TOOP2
  427C  cd8c39         CALL 398C             ; _FPSUB
  427F  cd6117         CALL 1761             
  4282  cd6014         CALL 1460             
  4285  280d           JR Z,4294             
  4287  cddf15         CALL 15DF             
  428A  2008           JR NZ,4294            
  428C  3ac0c0         LD A,(C0C0)           ; _OP6
  428F  ee80           XOR 80                
  4291  32c0c0         LD (C0C0),A           ; _OP6
L05_4294:      ; vient de 05:4285, 05:428A
  4294  cd670f         CALL 0F67             
  4297  cdea15         CALL 15EA             
  429A  cd0e11         CALL 110E             ; _OP1TOOP6
  429D  cd6e68         CALL 686E             
  42A0  cd5d68         CALL 685D             
  42A3  cd5969         CALL 6959             
  42A6  cdd210         CALL 10D2             ; _OP6TOOP2
  42A9  ef             RST 28                
  42AA  cd9e39         CALL 399E             ; _TIMESPT5
  42AD  cdb210         CALL 10B2             ; _OP5TOOP2
  42B0  cd1310         CALL 1013             
  42B3  da2e41         JP C,412E             
  42B6  ca2e41         JP Z,412E             
  42B9  cd0e68         CALL 680E             
  42BC  cd8943         CALL 4389             
  42BF  d22e41         JP NC,412E            
  42C2  cdfb67         CALL 67FB             
  42C5  cd8943         CALL 4389             
  42C8  ca2e41         JP Z,412E             
  42CB  da2e41         JP C,412E             
  42CE  cde410         CALL 10E4             ; _OP5TOOP1
  42D1  cdd210         CALL 10D2             ; _OP6TOOP2
  42D4  cda439         CALL 39A4             ; _FPDIV
  42D7  cd3d69         CALL 693D             
  42DA  cdb668         CALL 68B6             
  42DD  f7             RST 30                
  42DE  cd8269         CALL 6982             
  42E1  cd0968         CALL 6809             
  42E4  cd8c39         CALL 398C             ; _FPSUB
  42E7  cd3468         CALL 6834             
  42EA  cd1910         CALL 1019             
  42ED  3811           JR C,4300             
  42EF  cdfb67         CALL 67FB             
  42F2  cdaa68         CALL 68AA             
  42F5  cd8c39         CALL 398C             ; _FPSUB
  42F8  cd3468         CALL 6834             
  42FB  cd1910         CALL 1019             
  42FE  3017           JR NC,4317            
L05_4300:      ; vient de 05:42ED
  4300  cd2468         CALL 6824             
  4303  cdb668         CALL 68B6             
  4306  cd8c39         CALL 398C             ; _FPSUB
  4309  3a89c0         LD A,(C089)           ; _OP1
  430C  f5             PUSH AF               
  430D  cd4868         CALL 6848             
  4310  f1             POP AF                
  4311  3289c0         LD (C089),A           ; _OP1
  4314  c35241         JP 4152               

L05_4317:      ; vient de 05:42FE
  4317  cd6268         CALL 6862             
  431A  c35241         JP 4152               

L05_431D:      ; fMin : range x dans la variable, évalue l'expression, change le signe pour fMax ; vient de 05:40B5, 05:4180
  431D  f5             PUSH AF               
  431E  cf             RST 08                
  431F  cdc968         CALL 68C9             
  4322  d7             RST 10                
  4323  af             XOR A                 
  4324  2194c0         LD HL,C094            ; adresse de _OP2
  4327  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  432A  eb             EX DE,HL              
  432B  78             LD A,B                
  432C  cd302f         CALL 2F30             ; _ABS_MOV10B_SET_D
  432F  cd5468         CALL 6854             
  4332  2a93d2         LD HL,(D293)          
  4335  e5             PUSH HL               
  4336  cd3839         CALL 3938             
  4339  e1             POP HL                
  433A  2293d2         LD (D293),HL          
  433D  cd1a17         CALL 171A             
  4340  cdd016         CALL 16D0             
  4343  f1             POP AF                
  4344  3003           JR NC,4349            
  4346  cd8e3d         CALL 3D8E             
L05_4349:      ; vient de 05:4344
  4349  c39916         JP 1699               

L05_434C:      ; reprise après une erreur, filet posé en 05:409D
  434C  fdcb07ae       RES 5,(IY+7)          
  4350  cdd016         CALL 16D0             
  4353  cdc968         CALL 68C9             
  4356  cd4e38         CALL 384E             
  4359  c3160f         JP 0F16               

L05_435C:      ; vient de 05:411F
  435C  fdcb07ae       RES 5,(IY+7)          
  4360  f1             POP AF                
  4361  cd670f         CALL 0F67             
  4364  cdd068         CALL 68D0             
  4367  cdc43d         CALL 3DC4             
  436A  cdc968         CALL 68C9             
  436D  cd4e38         CALL 384E             
  4370  cd5468         CALL 6854             
  4373  cd5c39         CALL 395C             
  4376  cdbb68         CALL 68BB             
  4379  11b400         LD DE,00B4            
  437C  c30222         JP 2202               

  437F  db 00h,FFh,FBh,38h,19h,66h,01h,12h,50h,10h   ; nombre 3.819660112501e-1

L05_4389:      ; fMin : compare (borne - x) × q à p ; vient de 05:42BC, 05:42C5
  4389  cdb668         CALL 68B6             
  438C  cd8c39         CALL 398C             ; _FPSUB
  438F  cdd210         CALL 10D2             ; _OP6TOOP2
  4392  ef             RST 28                
  4393  cdb210         CALL 10B2             ; _OP5TOOP2
  4396  c31910         JP 1019               

L05_4399:      ; vient de 05:44D0, 05:44DB
  4399  cd7232         CALL 3272             
  439C  cdd10f         CALL 0FD1             
  439F  fe05           CP 05                 
  43A1  cab00e         JP Z,0EB0             
  43A4  110000         LD DE,0000            
  43A7  fe04           CP 04                 
  43A9  c0             RET NZ                
  43AA  d7             RST 10                
  43AB  c5             PUSH BC               
  43AC  d5             PUSH DE               
  43AD  78             LD A,B                
  43AE  eb             EX DE,HL              
  43AF  cd943d         CALL 3D94             
  43B2  7a             LD A,D                
  43B3  b3             OR E                  
  43B4  cabc0e         JP Z,0EBC             
  43B7  e1             POP HL                
  43B8  c1             POP BC                
  43B9  af             XOR A                 
  43BA  c9             RET                   

L05_43BB:      ; vient de 00:2F00
  43BB  fdcb0f86       RES 0,(IY+15)         
  43BF  fdcb0f8e       RES 1,(IY+15)         
  43C3  fdcb0f96       RES 2,(IY+15)         
  43C7  cd564b         CALL 4B56             
  43CA  cd014c         CALL 4C01             
  43CD  201f           JR NZ,43EE            
  43CF  cd3d69         CALL 693D             
  43D2  2193c7         LD HL,C793            
  43D5  e7             RST 20                
  43D6  cd604b         CALL 4B60             
  43D9  cd3969         CALL 6939             
  43DC  cd3968         CALL 6839             
  43DF  cdf115         CALL 15F1             
  43E2  cd0269         CALL 6902             
  43E5  cd2112         CALL 1221             ; _OP1SET0
  43E8  cdf668         CALL 68F6             
L05_43EB:      ; vient de 05:4407
  43EB  c3c844         JP 44C8               

L05_43EE:      ; vient de 05:43CD
  43EE  210000         LD HL,0000            
  43F1  226fc5         LD (C56F),HL          
  43F4  cd3069         CALL 6930             
  43F7  2193c7         LD HL,C793            
  43FA  e7             RST 20                
  43FB  cd604b         CALL 4B60             
  43FE  cd2769         CALL 6927             
  4401  cdc711         CALL 11C7             ; _op1set1
  4404  cdf668         CALL 68F6             
  4407  18e2           JR 43EB               

L05_4409:      ; vient de 00:2F24
  4409  211944         LD HL,4419            
  440C  cd410f         CALL 0F41             
  440F  2aacd1         LD HL,(D1AC)          
  4412  cd2444         CALL 4424             
  4415  cd670f         CALL 0F67             
  4418  c9             RET                   

L05_4419:      ; reprise après une erreur, filet posé en 05:4409
  4419  e67f           AND 7F                
  441B  fe06           CP 06                 
  441D  c2160f         JP NZ,0F16            
  4420  c9             RET                   

L05_4421:      ; équations différentielles : élément 1 des conditions initiales, puis préparation (4427h) ; vient de 00:366E, 05:6B09
  4421  210100         LD HL,0001            
L05_4424:      ; vient de 05:4412
  4424  22aad1         LD (D1AA),HL          
L05_4427:      ; équations différentielles : préparation, t = tMin, conditions initiales, pas ; vient de 00:2E10
  4427  fdcb0f86       RES 0,(IY+15)         
  442B  fdcb0f8e       RES 1,(IY+15)         
  442F  fdcb0f96       RES 2,(IY+15)         
  4433  0606           LD B,06               
  4435  cd014c         CALL 4C01             
  4438  2808           JR Z,4442             
  443A  210000         LD HL,0000            
  443D  226fc5         LD (C56F),HL          
  4440  0603           LD B,03               
L05_4442:      ; vient de 05:4438, 05:444F
  4442  c5             PUSH BC               
  4443  3a10c8         LD A,(C810)           
  4446  47             LD B,A                
L05_4447:      ; vient de 05:444C
  4447  c5             PUSH BC               
  4448  cd4f22         CALL 224F             
  444B  c1             POP BC                
  444C  10f9           DJNZ 4447             
  444E  c1             POP BC                
  444F  10f1           DJNZ 4442             
  4451  cd564b         CALL 4B56             
  4454  cd4f22         CALL 224F             
  4457  2193c7         LD HL,C793            
  445A  e7             RST 20                
  445B  cd4f22         CALL 224F             
  445E  cd604b         CALL 4B60             
  4461  219dc7         LD HL,C79D            
  4464  cd9411         CALL 1194             ; _MOV10TOOP2
  4467  cd5c17         CALL 175C             
  446A  cd6014         CALL 1460             
  446D  ca050f         JP Z,0F05             
  4470  cd014c         CALL 4C01             
  4473  2827           JR Z,449C             
  4475  21a7c7         LD HL,C7A7            
  4478  cd9411         CALL 1194             ; _MOV10TOOP2
  447B  cda439         CALL 39A4             ; _FPDIV
  447E  218e4a         LD HL,4A8E            
  4481  cd9411         CALL 1194             ; _MOV10TOOP2
  4484  f7             RST 30                
  4485  cd0a3a         CALL 3A0A             ; _INTGR
  4488  df             RST 18                
  4489  21a7c7         LD HL,C7A7            
  448C  e7             RST 20                
  448D  2106c8         LD HL,C806            
  4490  cd9411         CALL 1194             ; _MOV10TOOP2
  4493  cda439         CALL 39A4             ; _FPDIV
  4496  df             RST 18                
  4497  cdc711         CALL 11C7             ; _op1set1
  449A  1823           JR 44BF               

L05_449C:      ; vient de 05:4473
  449C  cd4f22         CALL 224F             
  449F  cdea15         CALL 15EA             
  44A2  cf             RST 08                
  44A3  21704a         LD HL,4A70            
  44A6  e7             RST 20                
  44A7  ef             RST 28                
  44A8  cd4f22         CALL 224F             
  44AB  21844a         LD HL,4A84            
  44AE  e7             RST 20                
  44AF  ef             RST 28                
  44B0  cd4f22         CALL 224F             
  44B3  cd8723         CALL 2387             
  44B6  cdf115         CALL 15F1             
  44B9  cd4f22         CALL 224F             
  44BC  cd2112         CALL 1221             ; _OP1SET0
L05_44BF:      ; vient de 05:449A
  44BF  cd4f22         CALL 224F             
  44C2  cdd016         CALL 16D0             
  44C5  22e9c9         LD (C9E9),HL          
L05_44C8:      ; vient de 05:43EB
  44C8  21874b         LD HL,4B87            
  44CB  cd410f         CALL 0F41             
  44CE  3e01           LD A,01               
  44D0  cd9943         CALL 4399             
  44D3  ed53acd1       LD (D1AC),DE          
  44D7  3a10c8         LD A,(C810)           
L05_44DA:      ; vient de 05:4504
  44DA  f5             PUSH AF               
  44DB  cd9943         CALL 4399             
  44DE  f5             PUSH AF               
  44DF  e5             PUSH HL               
  44E0  2aacd1         LD HL,(D1AC)          
  44E3  b7             OR A                  
  44E4  ed52           SBC HL,DE             
  44E6  c2b80e         JP NZ,0EB8            
  44E9  e1             POP HL                
  44EA  f1             POP AF                
  44EB  2008           JR NZ,44F5            
  44ED  eb             EX DE,HL              
  44EE  2aaad1         LD HL,(D1AA)          
  44F1  78             LD A,B                
  44F2  cd9c38         CALL 389C             
L05_44F5:      ; vient de 05:44EB
  44F5  c1             POP BC                
  44F6  cdd10f         CALL 0FD1             
  44F9  c2050f         JP NZ,0F05            
  44FC  78             LD A,B                
  44FD  cd3632         CALL 3236             
  4500  cd9649         CALL 4996             
  4503  3d             DEC A                 
  4504  20d4           JR NZ,44DA            
  4506  cd670f         CALL 0F67             
  4509  3a10c8         LD A,(C810)           
L05_450C:      ; vient de 05:452C
  450C  f5             PUSH AF               
  450D  fdcb1a9e       RES 3,(IY+26)         
  4511  fdcb1aa6       RES 4,(IY+26)         
  4515  cdca31         CALL 31CA             
  4518  cd9916         CALL 1699             
  451B  f1             POP AF                
  451C  2ae9c9         LD HL,(C9E9)          
  451F  22dfc9         LD (C9DF),HL          
  4522  cd9149         CALL 4991             
  4525  cd014c         CALL 4C01             
  4528  c49c49         CALL NZ,499C          
  452B  3d             DEC A                 
  452C  20de           JR NZ,450C            
  452E  cd5d68         CALL 685D             
  4531  cd4868         CALL 6848             
  4534  cd014c         CALL 4C01             
  4537  2806           JR Z,453F             
  4539  cd3468         CALL 6834             
  453C  cd2468         CALL 6824             
L05_453F:      ; vient de 05:4537
  453F  cd1910         CALL 1019             
  4542  ca1c46         JP Z,461C             
  4545  cd014c         CALL 4C01             
  4548  ca1347         JP Z,4713             
L05_454B:      ; vient de 05:45FA
  454B  cd122f         CALL 2F12             
  454E  cd0038         CALL 3800             ; _RNDGUARD
  4551  cd3468         CALL 6834             
  4554  cd4914         CALL 1449             
  4557  cd0038         CALL 3800             ; _RNDGUARD
  455A  cd4914         CALL 1449             
  455D  cd1910         CALL 1019             
  4560  ca0346         JP Z,4603             
  4563  3aa7c7         LD A,(C7A7)           
  4566  cb7f           BIT 7,A               
  4568  2801           JR Z,456B             
  456A  3f             CCF                   
L05_456B:      ; vient de 05:4568
  456B  daf445         JP C,45F4             
  456E  cd2468         CALL 6824             
  4571  cd5c17         CALL 175C             
  4574  cd6014         CALL 1460             
  4577  ca0346         JP Z,4603             
  457A  2a6fc5         LD HL,(C56F)          
  457D  2b             DEC HL                
  457E  226fc5         LD (C56F),HL          
  4581  df             RST 18                
  4582  3a10c8         LD A,(C810)           
  4585  47             LD B,A                
L05_4586:      ; vient de 05:458F
  4586  c5             PUSH BC               
  4587  78             LD A,B                
  4588  cd7832         CALL 3278             
  458B  cd9649         CALL 4996             
  458E  c1             POP BC                
  458F  10f5           DJNZ 4586             
  4591  cd5423         CALL 2354             
  4594  cdee67         CALL 67EE             
  4597  cda439         CALL 39A4             ; _FPDIV
  459A  cd0a3a         CALL 3A0A             ; _INTGR
  459D  cd0e11         CALL 110E             ; _OP1TOOP6
  45A0  cdee67         CALL 67EE             
  45A3  ef             RST 28                
  45A4  cd4f23         CALL 234F             
  45A7  cd5c17         CALL 175C             
  45AA  cda023         CALL 23A0             
  45AD  cd2468         CALL 6824             
  45B0  df             RST 18                
  45B1  21c0c0         LD HL,C0C0            ; adresse de _OP6
  45B4  cd4f46         CALL 464F             
  45B7  cddb21         CALL 21DB             
  45BA  cd2769         CALL 6927             
  45BD  cd3968         CALL 6839             
  45C0  cd5432         CALL 3254             
  45C3  3a10c8         LD A,(C810)           
  45C6  47             LD B,A                
L05_45C7:      ; vient de 05:45EE
  45C7  c5             PUSH BC               
  45C8  78             LD A,B                
  45C9  cdea49         CALL 49EA             
  45CC  cd4f23         CALL 234F             
  45CF  ef             RST 28                
  45D0  cf             RST 08                
  45D1  f1             POP AF                
  45D2  f5             PUSH AF               
  45D3  cd7832         CALL 3278             
  45D6  f7             RST 30                
  45D7  cf             RST 08                
  45D8  f1             POP AF                
  45D9  f5             PUSH AF               
  45DA  cdef49         CALL 49EF             
  45DD  cd4914         CALL 1449             
  45E0  f1             POP AF                
  45E1  f5             PUSH AF               
  45E2  cd9649         CALL 4996             
  45E5  cd4914         CALL 1449             
  45E8  f1             POP AF                
  45E9  f5             PUSH AF               
  45EA  cd3632         CALL 3236             
  45ED  c1             POP BC                
  45EE  10d7           DJNZ 45C7             
  45F0  cdf321         CALL 21F3             
  45F3  c9             RET                   

L05_45F4:      ; vient de 05:456B
  45F4  cd4c46         CALL 464C             
  45F7  cd0646         CALL 4606             
  45FA  c34b45         JP 454B               

L05_45FD:      ; vient de 05:46E0
  45FD  cd564b         CALL 4B56             
  4600  cd3069         CALL 6930             
L05_4603:      ; vient de 05:4560, 05:4577
  4603  cd4c46         CALL 464C             
L05_4606:      ; vient de 00:2F2A, 05:45F7
  4606  3a10c8         LD A,(C810)           
  4609  47             LD B,A                
L05_460A:      ; vient de 05:4619
  460A  c5             PUSH BC               
  460B  78             LD A,B                
  460C  cd7832         CALL 3278             
  460F  cd9649         CALL 4996             
  4612  cdea49         CALL 49EA             
  4615  cd9c49         CALL 499C             
  4618  c1             POP BC                
  4619  10ef           DJNZ 460A             
  461B  c9             RET                   

L05_461C:      ; vient de 05:4542
  461C  cd014c         CALL 4C01             
  461F  c0             RET NZ                
  4620  3a10c8         LD A,(C810)           
L05_4623:      ; vient de 05:4643
  4623  cd7832         CALL 3278             
  4626  cd9c49         CALL 499C             
  4629  cdea49         CALL 49EA             
  462C  f5             PUSH AF               
  462D  0e03           LD C,03               
  462F  cdd949         CALL 49D9             
  4632  cd2112         CALL 1221             ; _OP1SET0
  4635  f1             POP AF                
  4636  f5             PUSH AF               
  4637  cdd749         CALL 49D7             
  463A  f1             POP AF                
  463B  f5             PUSH AF               
  463C  0e02           LD C,02               
  463E  cdd949         CALL 49D9             
  4641  f1             POP AF                
  4642  3d             DEC A                 
  4643  20de           JR NZ,4623            
  4645  cdfb67         CALL 67FB             
  4648  cdf668         CALL 68F6             
  464B  c9             RET                   

L05_464C:      ; Euler : EStep pas de longueur tStep/EStep ; vient de 05:45F4, 05:4603
  464C  2106c8         LD HL,C806            
L05_464F:      ; vient de 05:45B4
  464F  e7             RST 20                
  4650  218f4b         LD HL,4B8F            
  4653  cd410f         CALL 0F41             
  4656  cdda3c         CALL 3CDA             ; _CONVOP1
  4659  eb             EX DE,HL              
  465A  e5             PUSH HL               
  465B  3a10c8         LD A,(C810)           
  465E  47             LD B,A                
L05_465F:      ; vient de 05:4668
  465F  c5             PUSH BC               
  4660  78             LD A,B                
  4661  cdf549         CALL 49F5             
  4664  cd9149         CALL 4991             
  4667  c1             POP BC                
  4668  10f5           DJNZ 465F             
  466A  e1             POP HL                
  466B  185d           JR 46CA               

L05_466D:      ; vient de 05:46CC
  466D  e5             PUSH HL               
  466E  cd2468         CALL 6824             
  4671  cdee67         CALL 67EE             
  4674  f7             RST 30                
  4675  cd2769         CALL 6927             
  4678  cd604b         CALL 4B60             
  467B  3a10c8         LD A,(C810)           
  467E  47             LD B,A                
L05_467F:      ; vient de 05:4695
  467F  c5             PUSH BC               
  4680  78             LD A,B                
  4681  cdea49         CALL 49EA             
  4684  cdee67         CALL 67EE             
  4687  ef             RST 28                
  4688  cf             RST 08                
  4689  f1             POP AF                
  468A  f5             PUSH AF               
  468B  cd7832         CALL 3278             
  468E  f7             RST 30                
  468F  f1             POP AF                
  4690  f5             PUSH AF               
  4691  cd3632         CALL 3236             
  4694  c1             POP BC                
  4695  10e8           DJNZ 467F             
  4697  3a10c8         LD A,(C810)           
  469A  47             LD B,A                
L05_469B:      ; vient de 05:46C6
  469B  c5             PUSH BC               
  469C  78             LD A,B                
  469D  ed5bdfc9       LD DE,(C9DF)          
  46A1  ed53e9c9       LD (C9E9),DE          
  46A5  f1             POP AF                
  46A6  f5             PUSH AF               
  46A7  fdcb1a9e       RES 3,(IY+26)         
  46AB  fdcb1aa6       RES 4,(IY+26)         
  46AF  cdca31         CALL 31CA             
  46B2  ed5be9c9       LD DE,(C9E9)          
  46B6  ed53dfc9       LD (C9DF),DE          
  46BA  cdd10f         CALL 0FD1             
  46BD  c2900e         JP NZ,0E90            
  46C0  f1             POP AF                
  46C1  f5             PUSH AF               
  46C2  cd9149         CALL 4991             
  46C5  c1             POP BC                
  46C6  10d3           DJNZ 469B             
  46C8  e1             POP HL                
  46C9  2b             DEC HL                
L05_46CA:      ; vient de 05:466B
  46CA  7c             LD A,H                
  46CB  b5             OR L                  
  46CC  209f           JR NZ,466D            
  46CE  cd670f         CALL 0F67             
  46D1  c9             RET                   

L05_46D2:      ; équations différentielles : calcul jusqu'à l'instant tracé suivant ; vient de 00:2E16
  46D2  fdcb0f4e       BIT 1,(IY+15)         
  46D6  c0             RET NZ                
  46D7  2ae9c9         LD HL,(C9E9)          
  46DA  22dfc9         LD (C9DF),HL          
  46DD  cd014c         CALL 4C01             
  46E0  c2fd45         JP NZ,45FD            
  46E3  cdfb67         CALL 67FB             
  46E6  cddf15         CALL 15DF             
  46E9  f5             PUSH AF               
  46EA  cd564b         CALL 4B56             
  46ED  cd4068         CALL 6840             
  46F0  f1             POP AF                
  46F1  c44914         CALL NZ,1449          
  46F4  cd1910         CALL 1019             
  46F7  d8             RET C                 
  46F8  c8             RET Z                 
  46F9  cd564b         CALL 4B56             
  46FC  cd3d69         CALL 693D             
  46FF  3a10c8         LD A,(C810)           
L05_4702:      ; vient de 05:4711
  4702  cdf549         CALL 49F5             
  4705  cd9649         CALL 4996             
  4708  f5             PUSH AF               
  4709  cd2b4a         CALL 4A2B             
  470C  f1             POP AF                
  470D  cd9149         CALL 4991             
  4710  3d             DEC A                 
  4711  20ef           JR NZ,4702            
L05_4713:      ; RK : un pas de Bogacki-Shampine, quatre pentes ; vient de 05:4548, 05:48FA, 05:4BCC
  4713  218f4b         LD HL,4B8F            
  4716  cd410f         CALL 0F41             
  4719  cd4868         CALL 6848             
  471C  cd604b         CALL 4B60             
L05_471F:      ; vient de 05:4928
  471F  cdfb67         CALL 67FB             
  4722  cd0968         CALL 6809             
  4725  cd1310         CALL 1013             
  4728  3007           JR NC,4731            
  472A  fdcb0fd6       SET 2,(IY+15)         
  472E  c39c0e         JP 0E9C               

L05_4731:      ; vient de 05:4728
  4731  cd4868         CALL 6848             
  4734  cdee67         CALL 67EE             
  4737  cdd915         CALL 15D9             
  473A  f5             PUSH AF               
  473B  f7             RST 30                
  473C  219dc7         LD HL,C79D            
  473F  cd9411         CALL 1194             ; _MOV10TOOP2
  4742  f1             POP AF                
  4743  c44914         CALL NZ,1449          
  4746  cd1910         CALL 1019             
  4749  380d           JR C,4758             
  474B  219dc7         LD HL,C79D            
  474E  e7             RST 20                
  474F  cd4068         CALL 6840             
  4752  cd8c39         CALL 398C             ; _FPSUB
  4755  cd0269         CALL 6902             
L05_4758:      ; vient de 05:4749
  4758  cdfb67         CALL 67FB             
  475B  cd9e39         CALL 399E             ; _TIMESPT5
  475E  cd4f22         CALL 224F             
  4761  cd4068         CALL 6840             
  4764  f7             RST 30                
  4765  cd604b         CALL 4B60             
  4768  3a10c8         LD A,(C810)           
L05_476B:      ; vient de 05:4772
  476B  cdea49         CALL 49EA             
  476E  cd8049         CALL 4980             
  4771  3d             DEC A                 
  4772  20f7           JR NZ,476B            
  4774  0e01           LD C,01               
  4776  cd174b         CALL 4B17             
  4779  cdfb67         CALL 67FB             
  477C  21fc64         LD HL,64FC            
  477F  cd9411         CALL 1194             ; _MOV10TOOP2
  4782  ef             RST 28                
  4783  cda023         CALL 23A0             
  4786  cd4068         CALL 6840             
  4789  f7             RST 30                
  478A  cd604b         CALL 4B60             
  478D  3a10c8         LD A,(C810)           
L05_4790:      ; vient de 05:4799
  4790  f5             PUSH AF               
  4791  cd334a         CALL 4A33             
  4794  f1             POP AF                
  4795  cd8049         CALL 4980             
  4798  3d             DEC A                 
  4799  20f5           JR NZ,4790            
  479B  0e02           LD C,02               
  479D  cd174b         CALL 4B17             
  47A0  cdf321         CALL 21F3             
  47A3  cdfb67         CALL 67FB             
  47A6  cd4068         CALL 6840             
  47A9  f7             RST 30                
  47AA  cd604b         CALL 4B60             
  47AD  3a10c8         LD A,(C810)           
L05_47B0:      ; vient de 05:47D9
  47B0  f5             PUSH AF               
  47B1  cdea49         CALL 49EA             
  47B4  3e22           LD A,22               
  47B6  cdea4b         CALL 4BEA             
  47B9  cd1611         CALL 1116             ; _OP1TOOP5
  47BC  f1             POP AF                
  47BD  f5             PUSH AF               
  47BE  0e01           LD C,01               
  47C0  2633           LD H,33               
  47C2  cddd4b         CALL 4BDD             
  47C5  cd1611         CALL 1116             ; _OP1TOOP5
  47C8  f1             POP AF                
  47C9  f5             PUSH AF               
  47CA  2644           LD H,44               
  47CC  cddb4b         CALL 4BDB             
  47CF  cdee67         CALL 67EE             
  47D2  ef             RST 28                
  47D3  cf             RST 08                
  47D4  f1             POP AF                
  47D5  cd8749         CALL 4987             
  47D8  3d             DEC A                 
  47D9  20d5           JR NZ,47B0            
  47DB  0e03           LD C,03               
  47DD  cd174b         CALL 4B17             
  47E0  cd670f         CALL 0F67             
  47E3  fdcb0f96       RES 2,(IY+15)         
  47E7  3a10c8         LD A,(C810)           
L05_47EA:      ; vient de 05:482D
  47EA  f5             PUSH AF               
  47EB  cdea49         CALL 49EA             
  47EE  21524a         LD HL,4A52            
  47F1  cd9411         CALL 1194             ; _MOV10TOOP2
  47F4  ef             RST 28                
  47F5  cd1611         CALL 1116             ; _OP1TOOP5
  47F8  f1             POP AF                
  47F9  f5             PUSH AF               
  47FA  0e01           LD C,01               
  47FC  215c4a         LD HL,4A5C            
  47FF  cd4a4b         CALL 4B4A             
  4802  cd8c39         CALL 398C             ; _FPSUB
  4805  cd1611         CALL 1116             ; _OP1TOOP5
  4808  f1             POP AF                
  4809  f5             PUSH AF               
  480A  2611           LD H,11               
  480C  cddb4b         CALL 4BDB             
  480F  cd1611         CALL 1116             ; _OP1TOOP5
  4812  f1             POP AF                
  4813  f5             PUSH AF               
  4814  0e03           LD C,03               
  4816  21664a         LD HL,4A66            
  4819  cd4a4b         CALL 4B4A             
  481C  cd5c17         CALL 175C             
  481F  cdee67         CALL 67EE             
  4822  ef             RST 28                
  4823  cdea15         CALL 15EA             
  4826  f1             POP AF                
  4827  f5             PUSH AF               
  4828  cdd749         CALL 49D7             
  482B  f1             POP AF                
  482C  3d             DEC A                 
  482D  20bb           JR NZ,47EA            
  482F  3a10c8         LD A,(C810)           
L05_4832:      ; vient de 05:4858
  4832  f5             PUSH AF               
  4833  cdef49         CALL 49EF             
  4836  cdea15         CALL 15EA             
  4839  cd7e10         CALL 107E             ; _OP1TOOP4
  483C  cdef11         CALL 11EF             ; _OP2SET1
  483F  cd1310         CALL 1013             
  4842  dca011         CALL C,11A0           ; _OP4SET1
  4845  cddf10         CALL 10DF             ; _OP4TOOP1
  4848  217fc7         LD HL,C77F            
  484B  cd9411         CALL 1194             ; _MOV10TOOP2
  484E  ef             RST 28                
  484F  f1             POP AF                
  4850  f5             PUSH AF               
  4851  0e02           LD C,02               
  4853  cdd949         CALL 49D9             
  4856  f1             POP AF                
  4857  3d             DEC A                 
  4858  20d8           JR NZ,4832            
  485A  fdcb0fc6       SET 0,(IY+15)         
  485E  3a10c8         LD A,(C810)           
L05_4861:      ; vient de 05:4874
  4861  f5             PUSH AF               
  4862  cd334a         CALL 4A33             
  4865  cf             RST 08                
  4866  f1             POP AF                
  4867  f5             PUSH AF               
  4868  0e02           LD C,02               
  486A  cd354a         CALL 4A35             
  486D  cd1910         CALL 1019             
  4870  3816           JR C,4888             
  4872  f1             POP AF                
  4873  3d             DEC A                 
  4874  20eb           JR NZ,4861            
  4876  fdcb0f86       RES 0,(IY+15)         
  487A  cd564b         CALL 4B56             
  487D  cd3969         CALL 6939             
  4880  cdfb67         CALL 67FB             
  4883  cdf668         CALL 68F6             
  4886  1801           JR 4889               

L05_4888:      ; vient de 05:4870
  4888  f1             POP AF                
L05_4889:      ; vient de 05:4886
  4889  cdfb67         CALL 67FB             
  488C  cdb111         CALL 11B1             ; _OP2SET5
  488F  ef             RST 28                
  4890  cdea15         CALL 15EA             
  4893  cd1c68         CALL 681C             
  4896  cdad78         CALL 78AD             
  4899  cd4f22         CALL 224F             
  489C  3a10c8         LD A,(C810)           
L05_489F:      ; vient de 05:48D2
  489F  f5             PUSH AF               
  48A0  cd334a         CALL 4A33             
  48A3  cd6014         CALL 1460             
  48A6  2828           JR Z,48D0             
  48A8  cf             RST 08                
  48A9  f1             POP AF                
  48AA  f5             PUSH AF               
  48AB  0e02           LD C,02               
  48AD  cd354a         CALL 4A35             
  48B0  cda439         CALL 39A4             ; _FPDIV
  48B3  cd9239         CALL 3992             ; _SQROOT
  48B6  cd9239         CALL 3992             ; _SQROOT
  48B9  cdee67         CALL 67EE             
  48BC  ef             RST 28                
  48BD  217a4a         LD HL,4A7A            
  48C0  cd9411         CALL 1194             ; _MOV10TOOP2
  48C3  ef             RST 28                
  48C4  cdea15         CALL 15EA             
  48C7  cd4f23         CALL 234F             
  48CA  cd9e78         CALL 789E             
  48CD  cda023         CALL 23A0             
L05_48D0:      ; vient de 05:48A6
  48D0  f1             POP AF                
  48D1  3d             DEC A                 
  48D2  20cb           JR NZ,489F            
  48D4  cdfb67         CALL 67FB             
  48D7  cdea15         CALL 15EA             
  48DA  f5             PUSH AF               
  48DB  cdf415         CALL 15F4             
  48DE  cdd621         CALL 21D6             
  48E1  cdad78         CALL 78AD             
  48E4  cd1c68         CALL 681C             
  48E7  cd9e78         CALL 789E             
  48EA  f1             POP AF                
  48EB  3289c0         LD (C089),A           ; _OP1
  48EE  f5             PUSH AF               
  48EF  cd0269         CALL 6902             
  48F2  fdcb0f46       BIT 0,(IY+15)         
  48F6  cafd48         JP Z,48FD             
  48F9  f1             POP AF                
  48FA  c31347         JP 4713               

L05_48FD:      ; vient de 05:48F6
  48FD  cd4868         CALL 6848             
  4900  cd5d68         CALL 685D             
  4903  f1             POP AF                
  4904  e680           AND 80                
  4906  c44914         CALL NZ,1449          
  4909  cd1910         CALL 1019             
  490C  301d           JR NC,492B            
  490E  3a10c8         LD A,(C810)           
L05_4911:      ; vient de 05:4920
  4911  f5             PUSH AF               
  4912  cd2b4a         CALL 4A2B             
  4915  f1             POP AF                
  4916  cd9149         CALL 4991             
  4919  cd7832         CALL 3278             
  491C  cd9649         CALL 4996             
  491F  3d             DEC A                 
  4920  20ef           JR NZ,4911            
  4922  218f4b         LD HL,4B8F            
  4925  cd410f         CALL 0F41             
  4928  c31f47         JP 471F               

L05_492B:      ; vient de 05:490C
  492B  3a10c8         LD A,(C810)           
L05_492E:      ; vient de 05:4978
  492E  cdef49         CALL 49EF             
  4931  cf             RST 08                
  4932  cd7832         CALL 3278             
  4935  cd9c49         CALL 499C             
  4938  f5             PUSH AF               
  4939  cd8c39         CALL 398C             ; _FPSUB
  493C  cd7e10         CALL 107E             ; _OP1TOOP4
  493F  f1             POP AF                
  4940  f5             PUSH AF               
  4941  cd2b4a         CALL 4A2B             
  4944  cd4f68         CALL 684F             
  4947  ef             RST 28                
  4948  cd9010         CALL 1090             ; _OP4TOOP2
  494B  cd8c39         CALL 398C             ; _FPSUB
  494E  cd1611         CALL 1116             ; _OP1TOOP5
  4951  f1             POP AF                
  4952  f5             PUSH AF               
  4953  cdea49         CALL 49EA             
  4956  cd4f68         CALL 684F             
  4959  ef             RST 28                
  495A  cd9010         CALL 1090             ; _OP4TOOP2
  495D  cd5c17         CALL 175C             
  4960  cdb210         CALL 10B2             ; _OP5TOOP2
  4963  cd5c17         CALL 175C             
  4966  f1             POP AF                
  4967  f5             PUSH AF               
  4968  0e02           LD C,02               
  496A  cdd949         CALL 49D9             
  496D  cdb210         CALL 10B2             ; _OP5TOOP2
  4970  f7             RST 30                
  4971  f1             POP AF                
  4972  f5             PUSH AF               
  4973  cdd749         CALL 49D7             
  4976  f1             POP AF                
  4977  3d             DEC A                 
  4978  20b4           JR NZ,492E            
  497A  cd6268         CALL 6862             
  497D  c3604b         JP 4B60               

L05_4980:      ; vient de 05:476E, 05:4795
  4980  f5             PUSH AF               
  4981  cd4f23         CALL 234F             
  4984  ef             RST 28                
  4985  cf             RST 08                
  4986  f1             POP AF                
L05_4987:      ; vient de 05:47D5
  4987  f5             PUSH AF               
  4988  cdef49         CALL 49EF             
  498B  f7             RST 30                
  498C  f1             POP AF                
  498D  cd3632         CALL 3236             
  4990  c9             RET                   

L05_4991:      ; vient de 05:4522, 05:4664, 05:46C2, 05:470D, 05:4916
  4991  210000         LD HL,0000            
  4994  1812           JR 49A8               

L05_4996:      ; 6 références
  4996  f5             PUSH AF               
  4997  3a10c8         LD A,(C810)           
  499A  1805           JR 49A1               

L05_499C:      ; vient de 05:4528, 05:4615, 05:4626, 05:4935
  499C  f5             PUSH AF               
  499D  3a10c8         LD A,(C810)           
  49A0  87             ADD A,A               
L05_49A1:      ; vient de 05:499A, 05:49E8
  49A1  6f             LD L,A                
  49A2  2600           LD H,00               
  49A4  cdbd0f         CALL 0FBD             
  49A7  f1             POP AF                
L05_49A8:      ; vient de 05:4994
  49A8  f5             PUSH AF               
  49A9  47             LD B,A                
  49AA  87             ADD A,A               
  49AB  87             ADD A,A               
  49AC  87             ADD A,A               
  49AD  80             ADD A,B               
  49AE  80             ADD A,B               
  49AF  3001           JR NC,49B2            
  49B1  24             INC H                 
L05_49B2:      ; vient de 05:49AF
  49B2  85             ADD A,L               
  49B3  3001           JR NC,49B6            
  49B5  24             INC H                 
L05_49B6:      ; vient de 05:49B3
  49B6  0646           LD B,46               
  49B8  cd014c         CALL 4C01             
  49BB  2802           JR Z,49BF             
  49BD  0632           LD B,32               
L05_49BF:      ; vient de 05:49BB
  49BF  80             ADD A,B               
  49C0  3001           JR NC,49C3            
  49C2  24             INC H                 
L05_49C3:      ; vient de 05:49C0
  49C3  6f             LD L,A                
  49C4  ed5bdfc9       LD DE,(C9DF)          
  49C8  eb             EX DE,HL              
  49C9  b7             OR A                  
  49CA  ed52           SBC HL,DE             
  49CC  cd0d22         CALL 220D             
  49CF  1189c0         LD DE,C089            ; adresse de _OP1
  49D2  eb             EX DE,HL              
  49D3  f1             POP AF                
  49D4  c32611         JP 1126               ; _MOV10B

L05_49D7:      ; vient de 05:4637, 05:4828, 05:4973
  49D7  0e01           LD C,01               
L05_49D9:      ; vient de 05:462F, 05:463E, 05:4853, 05:496A, 05:4B41
  49D9  f5             PUSH AF               
  49DA  0600           LD B,00               
  49DC  cd464a         CALL 4A46             
  49DF  c1             POP BC                
  49E0  80             ADD A,B               
  49E1  f5             PUSH AF               
  49E2  3a10c8         LD A,(C810)           
  49E5  47             LD B,A                
  49E6  87             ADD A,A               
  49E7  80             ADD A,B               
  49E8  18b7           JR 49A1               

L05_49EA:      ; 9 références
  49EA  210000         LD HL,0000            
  49ED  1812           JR 4A01               

L05_49EF:      ; vient de 05:45DA, 05:4833, 05:492E, 05:4988, 05:4AA2
  49EF  f5             PUSH AF               
  49F0  3a10c8         LD A,(C810)           
  49F3  1805           JR 49FA               

L05_49F5:      ; vient de 05:4661, 05:4702, 05:4ACA
  49F5  f5             PUSH AF               
  49F6  3a10c8         LD A,(C810)           
  49F9  87             ADD A,A               
L05_49FA:      ; vient de 05:49F3, 05:4A44
  49FA  6f             LD L,A                
  49FB  2600           LD H,00               
  49FD  cdbd0f         CALL 0FBD             
  4A00  f1             POP AF                
L05_4A01:      ; vient de 05:49ED
  4A01  f5             PUSH AF               
  4A02  47             LD B,A                
  4A03  87             ADD A,A               
  4A04  87             ADD A,A               
  4A05  87             ADD A,A               
  4A06  80             ADD A,B               
  4A07  80             ADD A,B               
  4A08  3001           JR NC,4A0B            
  4A0A  24             INC H                 
L05_4A0B:      ; vient de 05:4A08
  4A0B  85             ADD A,L               
  4A0C  3001           JR NC,4A0F            
  4A0E  24             INC H                 
L05_4A0F:      ; vient de 05:4A0C
  4A0F  0646           LD B,46               
  4A11  cd014c         CALL 4C01             
  4A14  2802           JR Z,4A18             
  4A16  0632           LD B,32               
L05_4A18:      ; vient de 05:4A14
  4A18  80             ADD A,B               
  4A19  3001           JR NC,4A1C            
  4A1B  24             INC H                 
L05_4A1C:      ; vient de 05:4A19
  4A1C  6f             LD L,A                
  4A1D  ed5bdfc9       LD DE,(C9DF)          
  4A21  eb             EX DE,HL              
  4A22  b7             OR A                  
  4A23  ed52           SBC HL,DE             
  4A25  cd0d22         CALL 220D             
  4A28  f1             POP AF                
  4A29  e7             RST 20                
  4A2A  c9             RET                   

L05_4A2B:      ; vient de 05:4709, 05:4912, 05:4941, 05:4AB9, 05:4B03
  4A2B  47             LD B,A                
  4A2C  3a10c8         LD A,(C810)           
  4A2F  87             ADD A,A               
  4A30  80             ADD A,B               
  4A31  180a           JR 4A3D               

L05_4A33:      ; vient de 05:4791, 05:4862, 05:48A0, 05:4AAC, 05:4AF1
  4A33  0e01           LD C,01               
L05_4A35:      ; vient de 05:486A, 05:48AD, 05:4B4B, 05:4B7F, 05:4BDE
  4A35  f5             PUSH AF               
  4A36  0600           LD B,00               
  4A38  cd464a         CALL 4A46             
  4A3B  c1             POP BC                
  4A3C  80             ADD A,B               
L05_4A3D:      ; vient de 05:4A31
  4A3D  f5             PUSH AF               
  4A3E  3a10c8         LD A,(C810)           
  4A41  47             LD B,A                
  4A42  87             ADD A,A               
  4A43  80             ADD A,B               
  4A44  18b4           JR 49FA               

L05_4A46:      ; vient de 05:49DC, 05:4A38
  4A46  3a10c8         LD A,(C810)           
  4A49  57             LD D,A                
  4A4A  78             LD A,B                
  4A4B  41             LD B,C                
  4A4C  1801           JR 4A4F               

L05_4A4E:      ; vient de 05:4A4F
  4A4E  82             ADD A,D               
L05_4A4F:      ; vient de 05:4A4C
  4A4F  10fd           DJNZ 4A4E             
  4A51  c9             RET                   

  4A52  db 00h,FEh,FBh,69h,44h,44h,44h,44h,44h,44h   ; nombre 6.9444444444444e-2

  4A5C  db 00h,FEh,FBh,83h,33h,33h,33h,33h,33h,33h   ; nombre 8.3333333333333e-2

  4A66  db 00h,FFh,FBh,12h,50h,00h,00h,00h,00h,00h   ; nombre 1.25e-1

  4A70  db 00h,FFh,FBh,20h,00h,00h,00h,00h,00h,00h   ; nombre 2.0e-1

  4A7A  db 00h,FFh,FBh,90h,00h,00h,00h,00h,00h,00h   ; nombre 9.0e-1

  4A84  db 00h,FBh,FBh,50h,00h,00h,00h,00h,00h,00h   ; nombre 5.0e-5

  4A8E  db 00h,F3h,FBh,10h,00h,00h,00h,00h,00h,00h   ; nombre 1.0e-13

L05_4A98:      ; vient de 00:2D62, 05:4F10, 05:4F1A
  4A98  fdcb0f4e       BIT 1,(IY+15)         
  4A9C  c2eb0f         JP NZ,0FEB            
  4A9F  cd014c         CALL 4C01             
  4AA2  c2ef49         JP NZ,49EF            
  4AA5  cd6a4b         CALL 4B6A             
  4AA8  f5             PUSH AF               
  4AA9  cf             RST 08                
  4AAA  f1             POP AF                
  4AAB  f5             PUSH AF               
  4AAC  cd334a         CALL 4A33             
  4AAF  f7             RST 30                
  4AB0  cd9010         CALL 1090             ; _OP4TOOP2
  4AB3  ef             RST 28                
  4AB4  cd1611         CALL 1116             ; _OP1TOOP5
  4AB7  f1             POP AF                
  4AB8  f5             PUSH AF               
  4AB9  cd2b4a         CALL 4A2B             
  4ABC  cd4f68         CALL 684F             
  4ABF  ef             RST 28                
  4AC0  cdb210         CALL 10B2             ; _OP5TOOP2
  4AC3  f7             RST 30                
  4AC4  cd9010         CALL 1090             ; _OP4TOOP2
  4AC7  ef             RST 28                
  4AC8  cf             RST 08                
  4AC9  f1             POP AF                
  4ACA  cdf549         CALL 49F5             
  4ACD  f7             RST 30                
  4ACE  1844           JR 4B14               

L05_4AD0:      ; vient de 05:4EE5, 05:4EEF
  4AD0  fdcb0f4e       BIT 1,(IY+15)         
  4AD4  c2eb0f         JP NZ,0FEB            
  4AD7  fdcb0f4e       BIT 1,(IY+15)         
  4ADB  c2eb0f         JP NZ,0FEB            
  4ADE  cd014c         CALL 4C01             
  4AE1  c2ea49         JP NZ,49EA            
  4AE4  cd6a4b         CALL 4B6A             
  4AE7  f5             PUSH AF               
  4AE8  cdbf11         CALL 11BF             ; _OP2SET3
  4AEB  ef             RST 28                
  4AEC  cd1611         CALL 1116             ; _OP1TOOP5
  4AEF  f1             POP AF                
  4AF0  f5             PUSH AF               
  4AF1  cd334a         CALL 4A33             
  4AF4  cd6117         CALL 1761             
  4AF7  cdb210         CALL 10B2             ; _OP5TOOP2
  4AFA  f7             RST 30                
  4AFB  cd9010         CALL 1090             ; _OP4TOOP2
  4AFE  ef             RST 28                
  4AFF  cd7e10         CALL 107E             ; _OP1TOOP4
  4B02  f1             POP AF                
  4B03  cd2b4a         CALL 4A2B             
  4B06  cd4f68         CALL 684F             
  4B09  ef             RST 28                
  4B0A  cd9010         CALL 1090             ; _OP4TOOP2
  4B0D  f7             RST 30                
  4B0E  cd4f68         CALL 684F             
  4B11  cda439         CALL 39A4             ; _FPDIV
L05_4B14:      ; vient de 05:4ACE
  4B14  c31216         JP 1612               

L05_4B17:      ; vient de 05:4776, 05:479D, 05:47DD
  4B17  c5             PUSH BC               
  4B18  3a10c8         LD A,(C810)           
L05_4B1B:      ; vient de 05:4B46
  4B1B  f5             PUSH AF               
  4B1C  ed5bdfc9       LD DE,(C9DF)          
  4B20  ed53e9c9       LD (C9E9),DE          
  4B24  fdcb1a9e       RES 3,(IY+26)         
  4B28  fdcb1aa6       RES 4,(IY+26)         
  4B2C  cdca31         CALL 31CA             
  4B2F  ed5be9c9       LD DE,(C9E9)          
  4B33  ed53dfc9       LD (C9DF),DE          
  4B37  cdd10f         CALL 0FD1             
  4B3A  c2900e         JP NZ,0E90            
  4B3D  f1             POP AF                
  4B3E  c1             POP BC                
  4B3F  c5             PUSH BC               
  4B40  f5             PUSH AF               
  4B41  cdd949         CALL 49D9             
  4B44  f1             POP AF                
  4B45  3d             DEC A                 
  4B46  20d3           JR NZ,4B1B            
  4B48  c1             POP BC                
  4B49  c9             RET                   

L05_4B4A:      ; vient de 05:47FF, 05:4819
  4B4A  e5             PUSH HL               
  4B4B  cd354a         CALL 4A35             
  4B4E  e1             POP HL                
  4B4F  cd9411         CALL 1194             ; _MOV10TOOP2
  4B52  ef             RST 28                
  4B53  c3b210         JP 10B2               ; _OP5TOOP2

L05_4B56:      ; OP1 = valeur de la variable t ; 9 références
  4B56  3a20c8         LD A,(C820)           
  4B59  2a21c8         LD HL,(C821)          
  4B5C  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
  4B5F  c9             RET                   

L05_4B60:      ; range OP1 dans la variable t ; 12 références
  4B60  2a21c8         LD HL,(C821)          
  4B63  3a20c8         LD A,(C820)           
  4B66  cd1835         CALL 3518             ; _ABS_MOVFROP1_SET_D
  4B69  c9             RET                   

L05_4B6A:      ; vient de 05:4AA5, 05:4AE4
  4B6A  f5             PUSH AF               
  4B6B  cd4068         CALL 6840             
  4B6E  cd564b         CALL 4B56             
  4B71  cd8c39         CALL 398C             ; _FPSUB
  4B74  cd4f68         CALL 684F             
  4B77  cda439         CALL 39A4             ; _FPDIV
  4B7A  cf             RST 08                
  4B7B  f1             POP AF                
  4B7C  f5             PUSH AF               
  4B7D  0e02           LD C,02               
  4B7F  cd354a         CALL 4A35             
  4B82  ef             RST 28                
  4B83  f1             POP AF                
  4B84  c38710         JP 1087               ; _OP2TOOP4

L05_4B87:      ; reprise après une erreur, filet posé en 05:44C8 ; équations différentielles : filet de la préparation, UNDEFINED devient DIF EQ SETUP
  4B87  fe8e           CP 8E                 
  4B89  ca050f         JP Z,0F05             
L05_4B8C:      ; vient de 05:4B91
  4B8C  c3160f         JP 0F16               

L05_4B8F:      ; équations différentielles : filet d'erreur d'un pas, reprise ou arrêt de la courbe ; reprise après une erreur, filets posés en 05:4650, 05:4713, 05:4922
  4B8F  fe86           CP 86                 
  4B91  30f9           JR NC,4B8C            
  4B93  cd3968         CALL 6839             
  4B96  cd014c         CALL 4C01             
  4B99  2038           JR NZ,4BD3            
  4B9B  fdcb0f56       BIT 2,(IY+15)         
  4B9F  202f           JR NZ,4BD0            
  4BA1  cdfb67         CALL 67FB             
  4BA4  cddf15         CALL 15DF             
  4BA7  f5             PUSH AF               
  4BA8  cd564b         CALL 4B56             
  4BAB  cd5d68         CALL 685D             
  4BAE  f1             POP AF                
  4BAF  f5             PUSH AF               
  4BB0  cc4914         CALL Z,1449           
  4BB3  cd1910         CALL 1019             
  4BB6  3017           JR NC,4BCF            
  4BB8  cd6268         CALL 6862             
  4BBB  cd4068         CALL 6840             
  4BBE  f1             POP AF                
  4BBF  c44914         CALL NZ,1449          
  4BC2  cd8c39         CALL 398C             ; _FPSUB
  4BC5  fdcb0fd6       SET 2,(IY+15)         
  4BC9  cd0269         CALL 6902             
  4BCC  c31347         JP 4713               

L05_4BCF:      ; vient de 05:4BB6
  4BCF  f1             POP AF                
L05_4BD0:      ; vient de 05:4B9F
  4BD0  cd6268         CALL 6862             
L05_4BD3:      ; vient de 05:4B99
  4BD3  cd604b         CALL 4B60             
  4BD6  fdcb0fce       SET 1,(IY+15)         
  4BDA  c9             RET                   

L05_4BDB:      ; vient de 05:47CC, 05:480C
  4BDB  0e02           LD C,02               
L05_4BDD:      ; vient de 05:47C2
  4BDD  e5             PUSH HL               
  4BDE  cd354a         CALL 4A35             
  4BE1  f1             POP AF                
  4BE2  cdea4b         CALL 4BEA             
  4BE5  cdb210         CALL 10B2             ; _OP5TOOP2
  4BE8  f7             RST 30                
  4BE9  c9             RET                   

L05_4BEA:      ; multiplie OP1 par 0,AAA... : mantisse de OP2 remplie du chiffre A (5/9, 8/9) ; OP2 = chiffre de A répété dans la mantisse (22h donne 2/9), puis OP1 × OP2 ; vient de 05:40DE, 05:47B6, 05:4BE2, 05:6E6E, 05:6E79
  4BEA  2197c0         LD HL,C097            ; adresse de _OP2M
  4BED  cd0412         CALL 1204             
  4BF0  fe55           CP 55                 
  4BF2  3801           JR C,4BF5             
  4BF4  34             INC (HL)              
L05_4BF5:      ; vient de 05:4BF2
  4BF5  21fffb         LD HL,FBFF            
  4BF8  2295c0         LD (C095),HL          ; _OP2EXPM
  4BFB  af             XOR A                 
  4BFC  3294c0         LD (C094),A           ; _OP2
  4BFF  ef             RST 28                
  4C00  c9             RET                   

L05_4C01:      ; Z si la méthode est RK, NZ si Euler (bit 5 de (IY+26)) ; 13 références
  4C01  fdcb1a6e       BIT 5,(IY+26)         
  4C05  c9             RET                   

L05_4C06:      ; dessine le champ de pentes (SlpFld) : un segment de pente Q'n par point de la grille ; vient de 00:2DE6
  4C06  cd4f4e         CALL 4E4F             
L05_4C09:      ; vient de 05:4CA4, 05:4CA7
  4C09  cdbd4c         CALL 4CBD             
  4C0C  cd604b         CALL 4B60             
  4C0F  cd2523         CALL 2325             
L05_4C12:      ; vient de 05:4C9B, 05:4C9E
  4C12  cdcb4c         CALL 4CCB             
  4C15  3aefc7         LD A,(C7EF)           
  4C18  e60f           AND 0F                
  4C1A  cd3632         CALL 3236             
  4C1D  3aefc7         LD A,(C7EF)           
  4C20  e60f           AND 0F                
  4C22  fdcb1ade       SET 3,(IY+26)         
  4C26  fdcb1aa6       RES 4,(IY+26)         
  4C2A  2a93d2         LD HL,(D293)          
  4C2D  e5             PUSH HL               
  4C2E  21b04c         LD HL,4CB0            
  4C31  cd410f         CALL 0F41             
  4C34  cdca31         CALL 31CA             
  4C37  cd670f         CALL 0F67             
  4C3A  e1             POP HL                
  4C3B  cdd10f         CALL 0FD1             
  4C3E  2055           JR NZ,4C95            
  4C40  cd0e11         CALL 110E             ; _OP1TOOP6
  4C43  cd8723         CALL 2387             
  4C46  cd7023         CALL 2370             
  4C49  cda439         CALL 39A4             ; _FPDIV
  4C4C  cdd210         CALL 10D2             ; _OP6TOOP2
  4C4F  ef             RST 28                
  4C50  cd0e11         CALL 110E             ; _OP1TOOP6
  4C53  cd9839         CALL 3998             ; _FPSQUARE
  4C56  cd6417         CALL 1764             
  4C59  cd9239         CALL 3992             ; _SQROOT
  4C5C  cf             RST 08                
  4C5D  cd5423         CALL 2354             
  4C60  cda439         CALL 39A4             ; _FPDIV
  4C63  cd7e10         CALL 107E             ; _OP1TOOP4
  4C66  cd0038         CALL 3800             ; _RNDGUARD
  4C69  cd4414         CALL 1444             
  4C6C  cdd210         CALL 10D2             ; _OP6TOOP2
  4C6F  ef             RST 28                
  4C70  cd0038         CALL 3800             ; _RNDGUARD
  4C73  cd7023         CALL 2370             
  4C76  ef             RST 28                
  4C77  cd1611         CALL 1116             ; _OP1TOOP5
  4C7A  3aefc7         LD A,(C7EF)           
  4C7D  e60f           AND 0F                
  4C7F  cd7832         CALL 3278             
  4C82  cdd74c         CALL 4CD7             
  4C85  cddf10         CALL 10DF             ; _OP4TOOP1
  4C88  cdff22         CALL 22FF             
  4C8B  ef             RST 28                
  4C8C  cd1611         CALL 1116             ; _OP1TOOP5
  4C8F  cd564b         CALL 4B56             
  4C92  cdea4c         CALL 4CEA             
L05_4C95:      ; vient de 05:4C3E, 05:4CBB
  4C95  cd2117         CALL 1721             
  4C98  cd004d         CALL 4D00             
  4C9B  da124c         JP C,4C12             
  4C9E  ca124c         JP Z,4C12             
  4CA1  cd104d         CALL 4D10             
  4CA4  da094c         JP C,4C09             
  4CA7  ca094c         JP Z,4C09             
  4CAA  115a00         LD DE,005A            
  4CAD  c30222         JP 2202               

L05_4CB0:      ; reprise après une erreur, filet posé en 05:4C2E
  4CB0  e67f           AND 7F                
  4CB2  fe07           CP 07                 
  4CB4  d2160f         JP NC,0F16            
  4CB7  d1             POP DE                
  4CB8  cd7c34         CALL 347C             
  4CBB  18d8           JR 4C95               

L05_4CBD:      ; vient de 05:4C09, 05:4D3E
  4CBD  cd2f23         CALL 232F             
  4CC0  cd8223         CALL 2382             
  4CC3  ef             RST 28                
  4CC4  21b1c7         LD HL,C7B1            
L05_4CC7:      ; vient de 05:4CD5
  4CC7  cd1a30         CALL 301A             
  4CCA  c9             RET                   

L05_4CCB:      ; vient de 05:4C12, 05:4D4F
  4CCB  cdfc23         CALL 23FC             
  4CCE  cd7023         CALL 2370             
  4CD1  ef             RST 28                
  4CD2  21d9c7         LD HL,C7D9            
  4CD5  18f0           JR 4CC7               

L05_4CD7:      ; vient de 05:4C82, 05:4CEA, 05:4E0F
  4CD7  cd0e11         CALL 110E             ; _OP1TOOP6
  4CDA  cdb210         CALL 10B2             ; _OP5TOOP2
  4CDD  cd8c39         CALL 398C             ; _FPSUB
  4CE0  df             RST 18                
  4CE1  cde410         CALL 10E4             ; _OP5TOOP1
  4CE4  cdd210         CALL 10D2             ; _OP6TOOP2
  4CE7  f7             RST 30                
  4CE8  df             RST 18                
  4CE9  c9             RET                   

L05_4CEA:      ; vient de 05:4C92, 05:4E24
  4CEA  cdd74c         CALL 4CD7             
  4CED  cd2523         CALL 2325             
  4CF0  cd4f23         CALL 234F             
  4CF3  cda023         CALL 23A0             
  4CF6  1194c0         LD DE,C094            ; adresse de _OP2
  4CF9  cdeb23         CALL 23EB             
  4CFC  cdd22f         CALL 2FD2             
  4CFF  c9             RET                   

L05_4D00:      ; vient de 05:4C98, 05:4E2A
  4D00  cdde22         CALL 22DE             
  4D03  cd0923         CALL 2309             
  4D06  f7             RST 30                
  4D07  215e00         LD HL,005E            
L05_4D0A:      ; vient de 05:4D1D
  4D0A  cdd417         CALL 17D4             
  4D0D  c31910         JP 1019               

L05_4D10:      ; vient de 05:4CA1, 05:4E33
  4D10  cd2f23         CALL 232F             
  4D13  cd0923         CALL 2309             
  4D16  f7             RST 30                
  4D17  cdf223         CALL 23F2             
  4D1A  217e00         LD HL,007E            
  4D1D  18eb           JR 4D0A               

L05_4D1F:      ; vient de 05:4E72, 05:4E8D
  4D1F  cdc711         CALL 11C7             ; _op1set1
  4D22  cd8c39         CALL 398C             ; _FPSUB
  4D25  cd4f23         CALL 234F             
  4D28  ef             RST 28                
  4D29  cd9010         CALL 1090             ; _OP4TOOP2
  4D2C  f7             RST 30                
  4D2D  cd9e39         CALL 399E             ; _TIMESPT5
  4D30  cd0038         CALL 3800             ; _RNDGUARD
  4D33  c9             RET                   

L05_4D34:      ; dessine le champ de directions (DirFld) à t = dTime : un segment dans la direction des deux équations ; vient de 00:2DEC
  4D34  cd4f4e         CALL 4E4F             
  4D37  21f2c7         LD HL,C7F2            
  4D3A  e7             RST 20                
  4D3B  cd604b         CALL 4B60             
L05_4D3E:      ; vient de 05:4E36, 05:4E39
  4D3E  cdbd4c         CALL 4CBD             
  4D41  cd0624         CALL 2406             
  4D44  3af0c7         LD A,(C7F0)           
  4D47  e60f           AND 0F                
  4D49  cd3632         CALL 3236             
  4D4C  cd2523         CALL 2325             
L05_4D4F:      ; vient de 05:4E2D, 05:4E30
  4D4F  cdcb4c         CALL 4CCB             
  4D52  cd1024         CALL 2410             
  4D55  3af1c7         LD A,(C7F1)           
  4D58  e60f           AND 0F                
  4D5A  cd3632         CALL 3236             
  4D5D  3af1c7         LD A,(C7F1)           
  4D60  e60f           AND 0F                
  4D62  fdcb1ae6       SET 4,(IY+26)         
  4D66  fdcb1a9e       RES 3,(IY+26)         
  4D6A  2a93d2         LD HL,(D293)          
  4D6D  e5             PUSH HL               
  4D6E  21424e         LD HL,4E42            
  4D71  cd410f         CALL 0F41             
  4D74  cdca31         CALL 31CA             
  4D77  cd670f         CALL 0F67             
  4D7A  e1             POP HL                
  4D7B  cdd10f         CALL 0FD1             
  4D7E  c2274e         JP NZ,4E27            
  4D81  df             RST 18                
  4D82  cde822         CALL 22E8             
  4D85  3af0c7         LD A,(C7F0)           
  4D88  e60f           AND 0F                
  4D8A  cd3632         CALL 3236             
  4D8D  cdb621         CALL 21B6             
  4D90  fdcb1a9e       RES 3,(IY+26)         
  4D94  fdcb1ae6       SET 4,(IY+26)         
  4D98  2a93d2         LD HL,(D293)          
  4D9B  e5             PUSH HL               
  4D9C  21424e         LD HL,4E42            
  4D9F  cd410f         CALL 0F41             
  4DA2  df             RST 18                
  4DA3  3af0c7         LD A,(C7F0)           
  4DA6  e60f           AND 0F                
  4DA8  cdca31         CALL 31CA             
  4DAB  cd670f         CALL 0F67             
  4DAE  e1             POP HL                
  4DAF  cdc221         CALL 21C2             
  4DB2  cdd10f         CALL 0FD1             
  4DB5  2070           JR NZ,4E27            
  4DB7  cd1611         CALL 1116             ; _OP1TOOP5
  4DBA  cd8723         CALL 2387             
  4DBD  cdf839         CALL 39F8             ; _FPRECIP
  4DC0  cdb210         CALL 10B2             ; _OP5TOOP2
  4DC3  ef             RST 28                
  4DC4  cd1611         CALL 1116             ; _OP1TOOP5
  4DC7  cd7823         CALL 2378             
  4DCA  cdf839         CALL 39F8             ; _FPRECIP
  4DCD  cdd210         CALL 10D2             ; _OP6TOOP2
  4DD0  ef             RST 28                
  4DD1  cd0e11         CALL 110E             ; _OP1TOOP6
  4DD4  cd9839         CALL 3998             ; _FPSQUARE
  4DD7  cd7e10         CALL 107E             ; _OP1TOOP4
  4DDA  cde410         CALL 10E4             ; _OP5TOOP1
  4DDD  cd9839         CALL 3998             ; _FPSQUARE
  4DE0  cd9010         CALL 1090             ; _OP4TOOP2
  4DE3  f7             RST 30                
  4DE4  cd9239         CALL 3992             ; _SQROOT
  4DE7  cd6014         CALL 1460             
  4DEA  283b           JR Z,4E27             
  4DEC  cf             RST 08                
  4DED  cd5423         CALL 2354             
  4DF0  cda439         CALL 39A4             ; _FPDIV
  4DF3  cf             RST 08                
  4DF4  cde410         CALL 10E4             ; _OP5TOOP1
  4DF7  ef             RST 28                
  4DF8  cd0038         CALL 3800             ; _RNDGUARD
  4DFB  cd7e10         CALL 107E             ; _OP1TOOP4
  4DFE  cdda10         CALL 10DA             ; _OP6TOOP1
  4E01  ef             RST 28                
  4E02  cd0038         CALL 3800             ; _RNDGUARD
  4E05  cd7023         CALL 2370             
  4E08  ef             RST 28                
  4E09  cd1611         CALL 1116             ; _OP1TOOP5
  4E0C  cde822         CALL 22E8             
  4E0F  cdd74c         CALL 4CD7             
  4E12  cddf10         CALL 10DF             ; _OP4TOOP1
  4E15  cdff22         CALL 22FF             
  4E18  ef             RST 28                
  4E19  cd1611         CALL 1116             ; _OP1TOOP5
  4E1C  3af0c7         LD A,(C7F0)           
  4E1F  e60f           AND 0F                
  4E21  cd7832         CALL 3278             
  4E24  cdea4c         CALL 4CEA             
L05_4E27:      ; vient de 05:4D7E, 05:4DB5, 05:4DEA, 05:4E4D
  4E27  cd2117         CALL 1721             
  4E2A  cd004d         CALL 4D00             
  4E2D  da4f4d         JP C,4D4F             
  4E30  ca4f4d         JP Z,4D4F             
  4E33  cd104d         CALL 4D10             
  4E36  da3e4d         JP C,4D3E             
  4E39  ca3e4d         JP Z,4D3E             
  4E3C  115a00         LD DE,005A            
  4E3F  c30222         JP 2202               

L05_4E42:      ; reprise après une erreur, filets posés en 05:4D6E, 05:4D9C
  4E42  e67f           AND 7F                
  4E44  fe07           CP 07                 
  4E46  d2160f         JP NC,0F16            
  4E49  d1             POP DE                
  4E4A  cd7c34         CALL 347C             
  4E4D  18d8           JR 4E27               

L05_4E4F:      ; grille des champs : écart = 126 / fldRes arrondi au-dessus, 126 unités en largeur, 94 en hauteur, neuf nombres sur la pile ; vient de 05:4C06, 05:4D34
  4E4F  cd9c22         CALL 229C             
  4E52  217e00         LD HL,007E            
  4E55  cdd417         CALL 17D4             
  4E58  cd1e11         CALL 111E             ; _OP2TOOP1
  4E5B  cd7e10         CALL 107E             ; _OP1TOOP4
  4E5E  21fcc7         LD HL,C7FC            
  4E61  cd9411         CALL 1194             ; _MOV10TOOP2
  4E64  cda439         CALL 39A4             ; _FPDIV
  4E67  cd5c2d         CALL 2D5C             
  4E6A  df             RST 18                
  4E6B  df             RST 18                
  4E6C  21fcc7         LD HL,C7FC            
  4E6F  cd9411         CALL 1194             ; _MOV10TOOP2
  4E72  cd1f4d         CALL 4D1F             
  4E75  cd1611         CALL 1116             ; _OP1TOOP5
  4E78  3e5e           LD A,5E               
  4E7A  cdb317         CALL 17B3             
  4E7D  cd7e10         CALL 107E             ; _OP1TOOP4
  4E80  cd4f23         CALL 234F             
  4E83  cda439         CALL 39A4             ; _FPDIV
  4E86  cd0a3a         CALL 3A0A             ; _INTGR
  4E89  cd6417         CALL 1764             
  4E8C  cf             RST 08                
  4E8D  cd1f4d         CALL 4D1F             
  4E90  cd3b22         CALL 223B             
  4E93  df             RST 18                
  4E94  21b1c7         LD HL,C7B1            
  4E97  cd9411         CALL 1194             ; _MOV10TOOP2
  4E9A  e7             RST 20                
  4E9B  cd8c39         CALL 398C             ; _FPSUB
  4E9E  217e00         LD HL,007E            
  4EA1  cdd417         CALL 17D4             
  4EA4  cda439         CALL 39A4             ; _FPDIV
  4EA7  df             RST 18                
  4EA8  21cfc7         LD HL,C7CF            
  4EAB  e7             RST 20                
  4EAC  cd9411         CALL 1194             ; _MOV10TOOP2
  4EAF  cd8c39         CALL 398C             ; _FPSUB
  4EB2  3e5e           LD A,5E               
  4EB4  cdb817         CALL 17B8             
  4EB7  cda439         CALL 39A4             ; _FPDIV
  4EBA  df             RST 18                
  4EBB  cd2f23         CALL 232F             
  4EBE  cdbf11         CALL 11BF             ; _OP2SET3
  4EC1  cda439         CALL 39A4             ; _FPDIV
  4EC4  cd0038         CALL 3800             ; _RNDGUARD
  4EC7  df             RST 18                
  4EC8  c9             RET                   

L05_4EC9:      ; vient de 00:2E04, 05:6B15
  4EC9  0600           LD B,00               
L05_4ECB:      ; vient de 00:3674
  4ECB  fdcb07c6       SET 0,(IY+7)          
  4ECF  b7             OR A                  
  4ED0  2009           JR NZ,4EDB            
  4ED2  cd0e30         CALL 300E             
  4ED5  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
  4ED8  97             SUB A                 
  4ED9  47             LD B,A                
  4EDA  c9             RET                   

L05_4EDB:      ; vient de 05:4ED0
  4EDB  fe20           CP 20                 
  4EDD  382b           JR C,4F0A             
  4EDF  280a           JR Z,4EEB             
  4EE1  e60f           AND 0F                
  4EE3  77             LD (HL),A             
  4EE4  f5             PUSH AF               
  4EE5  cdd04a         CALL 4AD0             
  4EE8  c1             POP BC                
  4EE9  97             SUB A                 
  4EEA  c9             RET                   

L05_4EEB:      ; vient de 05:4EDF
  4EEB  cd1f4f         CALL 4F1F             
  4EEE  f5             PUSH AF               
  4EEF  cdd04a         CALL 4AD0             
L05_4EF2:      ; vient de 05:4F1D
  4EF2  f1             POP AF                
  4EF3  f5             PUSH AF               
  4EF4  f5             PUSH AF               
L05_4EF5:      ; vient de 05:4F05
  4EF5  f1             POP AF                
  4EF6  fe09           CP 09                 
  4EF8  280e           JR Z,4F08             
  4EFA  3c             INC A                 
  4EFB  f5             PUSH AF               
  4EFC  2aa8d1         LD HL,(D1A8)          
  4EFF  cd0d22         CALL 220D             
  4F02  cdf024         CALL 24F0             
  4F05  28ee           JR Z,4EF5             
  4F07  e1             POP HL                
L05_4F08:      ; vient de 05:4EF8
  4F08  c1             POP BC                
  4F09  c9             RET                   

L05_4F0A:      ; vient de 05:4EDD
  4F0A  e60f           AND 0F                
  4F0C  2808           JR Z,4F16             
  4F0E  f5             PUSH AF               
  4F0F  77             LD (HL),A             
  4F10  cd984a         CALL 4A98             
  4F13  c1             POP BC                
  4F14  97             SUB A                 
  4F15  c9             RET                   

L05_4F16:      ; vient de 05:4F0C
  4F16  cd1f4f         CALL 4F1F             
  4F19  f5             PUSH AF               
  4F1A  cd984a         CALL 4A98             
  4F1D  18d3           JR 4EF2               

L05_4F1F:      ; vient de 05:4EEB, 05:4F16
  4F1F  78             LD A,B                
  4F20  fe01           CP 01                 
  4F22  7e             LD A,(HL)             
  4F23  c8             RET Z                 
  4F24  e5             PUSH HL               
  4F25  cb48           BIT 1,B               
  4F27  2809           JR Z,4F32             
  4F29  cd1e2f         CALL 2F1E             
  4F2C  b7             OR A                  
  4F2D  cc1e2f         CALL Z,2F1E           
  4F30  1807           JR 4F39               

L05_4F32:      ; vient de 05:4F27
  4F32  cd062f         CALL 2F06             
  4F35  b7             OR A                  
  4F36  cc062f         CALL Z,2F06           
L05_4F39:      ; vient de 05:4F30
  4F39  e1             POP HL                
  4F3A  77             LD (HL),A             
  4F3B  c9             RET                   

L05_4F3C:      ; valeurs propres : équilibrage, forme de Hessenberg, itérations QR (méthodes d'EISPACK) ; vient de 00:37F4
  4F3C  3ac0c0         LD A,(C0C0)           ; _OP6
  4F3F  cd4865         CALL 6548             
  4F42  2012           JR NZ,4F56            
  4F44  47             LD B,A                
  4F45  cdc711         CALL 11C7             ; _op1set1
L05_4F48:      ; vient de 05:4F4D
  4F48  c5             PUSH BC               
  4F49  cd4f22         CALL 224F             
  4F4C  c1             POP BC                
  4F4D  10f9           DJNZ 4F48             
  4F4F  2a8dd2         LD HL,(D28D)          
  4F52  af             XOR A                 
  4F53  cd4235         CALL 3542             
L05_4F56:      ; vient de 05:4F42
  4F56  21c5c0         LD HL,C0C5            ; adresse de _OP6+5
  4F59  3601           LD (HL),01            
  4F5B  3ac0c0         LD A,(C0C0)           ; _OP6
  4F5E  23             INC HL                
  4F5F  77             LD (HL),A             
L05_4F60:      ; vient de 05:4F88
  4F60  32c1c0         LD (C0C1),A           ; _OP6EXPM
L05_4F63:      ; vient de 05:4F8E
  4F63  21c2c0         LD HL,C0C2            ; adresse de _OP6EXPL
  4F66  3601           LD (HL),01            
L05_4F68:      ; vient de 05:4F79
  4F68  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  4F6B  be             CP (HL)               
  4F6C  2808           JR Z,4F76             
  4F6E  cd1d66         CALL 661D             
  4F71  cd3e39         CALL 393E             
  4F74  2014           JR NZ,4F8A            
L05_4F76:      ; vient de 05:4F6C
  4F76  cda456         CALL 56A4             
  4F79  30ed           JR NC,4F68            
  4F7B  cde250         CALL 50E2             
  4F7E  3ac6c0         LD A,(C0C6)           ; _OP6+6
  4F81  3d             DEC A                 
  4F82  ca5b51         JP Z,515B             
  4F85  32c6c0         LD (C0C6),A           ; _OP6+6
  4F88  18d6           JR 4F60               

L05_4F8A:      ; vient de 05:4F74
  4F8A  21c1c0         LD HL,C0C1            ; adresse de _OP6EXPM
  4F8D  35             DEC (HL)              
  4F8E  20d3           JR NZ,4F63            
L05_4F90:      ; vient de 05:4FC6
  4F90  3ac5c0         LD A,(C0C5)           ; _OP6+5
  4F93  77             LD (HL),A             
L05_4F94:      ; vient de 05:4FCC
  4F94  3ac6c0         LD A,(C0C6)           ; _OP6+6
  4F97  be             CP (HL)               
  4F98  3834           JR C,4FCE             
  4F9A  23             INC HL                
  4F9B  3ac5c0         LD A,(C0C5)           ; _OP6+5
  4F9E  77             LD (HL),A             
L05_4F9F:      ; vient de 05:4FB7
  4F9F  3ac6c0         LD A,(C0C6)           ; _OP6+6
  4FA2  be             CP (HL)               
  4FA3  3814           JR C,4FB9             
  4FA5  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  4FA8  be             CP (HL)               
  4FA9  2808           JR Z,4FB3             
  4FAB  cd4a66         CALL 664A             
  4FAE  cd3e39         CALL 393E             
  4FB1  2015           JR NZ,4FC8            
L05_4FB3:      ; vient de 05:4FA9
  4FB3  21c2c0         LD HL,C0C2            ; adresse de _OP6EXPL
  4FB6  34             INC (HL)              
  4FB7  18e6           JR 4F9F               

L05_4FB9:      ; vient de 05:4FA3
  4FB9  3ac5c0         LD A,(C0C5)           ; _OP6+5
  4FBC  cde250         CALL 50E2             
  4FBF  21c5c0         LD HL,C0C5            ; adresse de _OP6+5
  4FC2  34             INC (HL)              
  4FC3  21c1c0         LD HL,C0C1            ; adresse de _OP6EXPM
  4FC6  18c8           JR 4F90               

L05_4FC8:      ; vient de 05:4FB1
  4FC8  21c1c0         LD HL,C0C1            ; adresse de _OP6EXPM
  4FCB  34             INC (HL)              
  4FCC  18c6           JR 4F94               

L05_4FCE:      ; vient de 05:4F98, 05:5158
  4FCE  af             XOR A                 
  4FCF  f5             PUSH AF               
  4FD0  21c2c0         LD HL,C0C2            ; adresse de _OP6EXPL
  4FD3  3ac5c0         LD A,(C0C5)           ; _OP6+5
  4FD6  77             LD (HL),A             
L05_4FD7:      ; vient de 05:50CD
  4FD7  3ac6c0         LD A,(C0C6)           ; _OP6+6
  4FDA  be             CP (HL)               
  4FDB  da5651         JP C,5156             
  4FDE  cd1712         CALL 1217             ; _OP3SET0
  4FE1  cd7510         CALL 1075             ; _OP3TOOP4
  4FE4  3ac5c0         LD A,(C0C5)           ; _OP6+5
  4FE7  21c1c0         LD HL,C0C1            ; adresse de _OP6EXPM
  4FEA  77             LD (HL),A             
L05_4FEB:      ; vient de 05:5011
  4FEB  3ac6c0         LD A,(C0C6)           ; _OP6+6
  4FEE  be             CP (HL)               
  4FEF  3822           JR C,5013             
  4FF1  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  4FF4  be             CP (HL)               
  4FF5  2816           JR Z,500D             
  4FF7  cdd050         CALL 50D0             
  4FFA  cdeb56         CALL 56EB             
  4FFD  cd7e10         CALL 107E             ; _OP1TOOP4
  5000  cd4a66         CALL 664A             
  5003  cdd350         CALL 50D3             
  5006  cda210         CALL 10A2             ; _OP3TOOP2
  5009  f7             RST 30                
  500A  cdaa10         CALL 10AA             ; _OP1TOOP3
L05_500D:      ; vient de 05:4FF5
  500D  21c1c0         LD HL,C0C1            ; adresse de _OP6EXPM
  5010  34             INC (HL)              
  5011  18d8           JR 4FEB               

L05_5013:      ; vient de 05:4FEF
  5013  3aa2c0         LD A,(C0A2)           ; _OP3M
  5016  b7             OR A                  
  5017  cac950         JP Z,50C9             
  501A  3aadc0         LD A,(C0AD)           ; _OP4M
  501D  b7             OR A                  
  501E  cac950         JP Z,50C9             
  5021  cde910         CALL 10E9             ; _OP3TOOP1
  5024  cdeb56         CALL 56EB             
  5027  cd4f22         CALL 224F             
  502A  cd4522         CALL 2245             
  502D  210000         LD HL,0000            
  5030  22b5c0         LD (C0B5),HL          ; _OP5
  5033  2aa0c0         LD HL,(C0A0)          ; _OP3EXPM
  5036  2b             DEC HL                
  5037  22a0c0         LD (C0A0),HL          ; _OP3EXPM
L05_503A:      ; vient de 05:504E
  503A  cd0610         CALL 1006             
  503D  3011           JR NC,5050            
  503F  2ab5c0         LD HL,(C0B5)          ; _OP5
  5042  23             INC HL                
  5043  22b5c0         LD (C0B5),HL          ; _OP5
  5046  2aabc0         LD HL,(C0AB)          ; _OP4EXPM
  5049  23             INC HL                
  504A  23             INC HL                
  504B  22abc0         LD (C0AB),HL          ; _OP4EXPM
  504E  18ea           JR 503A               

L05_5050:      ; vient de 05:503D
  5050  cd4a23         CALL 234A             
  5053  2aa0c0         LD HL,(C0A0)          ; _OP3EXPM
  5056  23             INC HL                
  5057  22a0c0         LD (C0A0),HL          ; _OP3EXPM
L05_505A:      ; vient de 05:506E
  505A  cd0610         CALL 1006             
  505D  3811           JR C,5070             
  505F  2ab5c0         LD HL,(C0B5)          ; _OP5
  5062  2b             DEC HL                
  5063  22b5c0         LD (C0B5),HL          ; _OP5
  5066  2aabc0         LD HL,(C0AB)          ; _OP4EXPM
  5069  2b             DEC HL                
  506A  2b             DEC HL                
  506B  22abc0         LD (C0AB),HL          ; _OP4EXPM
  506E  18ea           JR 505A               

L05_5070:      ; vient de 05:505D
  5070  cddb21         CALL 21DB             
  5073  cdeb56         CALL 56EB             
  5076  cd416a         CALL 6A41             
  5079  cd7e10         CALL 107E             ; _OP1TOOP4
  507C  cddb21         CALL 21DB             
  507F  21f264         LD HL,64F2            
  5082  cd9411         CALL 1194             ; _MOV10TOOP2
  5085  ef             RST 28                
  5086  cd5557         CALL 5755             
  5089  383e           JR C,50C9             
  508B  cd4865         CALL 6548             
  508E  2009           JR NZ,5099            
  5090  cdb469         CALL 69B4             
  5093  cd616a         CALL 6A61             
  5096  cdcc69         CALL 69CC             
L05_5099:      ; vient de 05:508E
  5099  f1             POP AF                
  509A  3c             INC A                 
  509B  f5             PUSH AF               
  509C  cd2365         CALL 6523             
L05_509F:      ; vient de 05:50B1
  509F  cd4a66         CALL 664A             
  50A2  cd416a         CALL 6A41             
  50A5  cdf616         CALL 16F6             
  50A8  c4506a         CALL NZ,6A50          
  50AB  cd8a66         CALL 668A             
  50AE  cd9656         CALL 5696             
  50B1  30ec           JR NC,509F            
  50B3  3601           LD (HL),01            
L05_50B5:      ; vient de 05:50C7
  50B5  cd1d66         CALL 661D             
  50B8  cd616a         CALL 6A61             
  50BB  cdf616         CALL 16F6             
  50BE  c4716a         CALL NZ,6A71          
  50C1  cd7267         CALL 6772             
  50C4  cd9156         CALL 5691             
  50C7  30ec           JR NC,50B5            
L05_50C9:      ; vient de 05:5017, 05:501E, 05:5089
  50C9  21c2c0         LD HL,C0C2            ; adresse de _OP6EXPL
  50CC  34             INC (HL)              
  50CD  c3d74f         JP 4FD7               

L05_50D0:      ; vient de 05:4FF7
  50D0  cd1d66         CALL 661D             
L05_50D3:      ; vient de 05:5003
  50D3  cdea15         CALL 15EA             
  50D6  cdf616         CALL 16F6             
  50D9  c8             RET Z                 
L05_50DA:      ; 20 références
  50DA  cdea15         CALL 15EA             
  50DD  cde515         CALL 15E5             
  50E0  f7             RST 30                
  50E1  c9             RET                   

L05_50E2:      ; vient de 05:4F7B, 05:4FBC
  50E2  32b7c0         LD (C0B7),A           ; _OP5EXPL
  50E5  f5             PUSH AF               
  50E6  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  50E9  2600           LD H,00               
  50EB  6f             LD L,A                
  50EC  cdd417         CALL 17D4             
  50EF  cd1e11         CALL 111E             ; _OP2TOOP1
  50F2  f1             POP AF                
  50F3  f5             PUSH AF               
  50F4  6f             LD L,A                
  50F5  cd4865         CALL 6548             
  50F8  ccad69         CALL Z,69AD           
  50FB  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  50FE  d1             POP DE                
  50FF  ba             CP D                  
  5100  c8             RET Z                 
  5101  47             LD B,A                
  5102  3ac5c0         LD A,(C0C5)           ; _OP6+5
L05_5105:      ; vient de 05:51BC
  5105  2ac1c0         LD HL,(C0C1)          ; _OP6EXPM
  5108  e5             PUSH HL               
  5109  21c1c0         LD HL,C0C1            ; adresse de _OP6EXPM
  510C  77             LD (HL),A             
  510D  23             INC HL                
  510E  70             LD (HL),B             
  510F  cd4022         CALL 2240             
L05_5112:      ; vient de 05:512D
  5112  cda165         CALL 65A1             
  5115  cdaa10         CALL 10AA             ; _OP1TOOP3
  5118  cd8710         CALL 1087             ; _OP2TOOP4
  511B  cd4a66         CALL 664A             
  511E  cdf666         CALL 66F6             
  5121  cde910         CALL 10E9             ; _OP3TOOP1
  5124  cd9010         CALL 1090             ; _OP4TOOP2
  5127  cd8a66         CALL 668A             
  512A  cd9656         CALL 5696             
  512D  30e3           JR NC,5112            
  512F  cd2a65         CALL 652A             
L05_5132:      ; vient de 05:514D
  5132  cd2766         CALL 6627             
  5135  cdaa10         CALL 10AA             ; _OP1TOOP3
  5138  cd8710         CALL 1087             ; _OP2TOOP4
  513B  cd1d66         CALL 661D             
  513E  cd9967         CALL 6799             
  5141  cde910         CALL 10E9             ; _OP3TOOP1
  5144  cd9010         CALL 1090             ; _OP4TOOP2
  5147  cd7267         CALL 6772             
  514A  cd9156         CALL 5691             
  514D  30e3           JR NC,5132            
  514F  e1             POP HL                
  5150  22c1c0         LD (C0C1),HL          ; _OP6EXPM
  5153  c3cc21         JP 21CC               

L05_5156:      ; vient de 05:4FDB
  5156  f1             POP AF                
  5157  b7             OR A                  
  5158  c2ce4f         JP NZ,4FCE            
L05_515B:      ; vient de 05:4F82
  515B  cdf616         CALL 16F6             
  515E  280b           JR Z,516B             
  5160  213200         LD HL,0032            
  5163  cd2d22         CALL 222D             
  5166  cbbc           RES 7,H               
  5168  22dfc9         LD (C9DF),HL          
L05_516B:      ; vient de 05:515E
  516B  ed4bc5c0       LD BC,(C0C5)          ; _OP6+5
  516F  05             DEC B                 
  5170  21b7c0         LD HL,C0B7            ; adresse de _OP5EXPL
  5173  71             LD (HL),C             
  5174  78             LD A,B                
L05_5175:      ; valeurs propres : réduction à la forme de Hessenberg avec choix du pivot ; vient de 05:5220
  5175  21b7c0         LD HL,C0B7            ; adresse de _OP5EXPL
  5178  34             INC (HL)              
  5179  be             CP (HL)               
  517A  f5             PUSH AF               
  517B  7e             LD A,(HL)             
  517C  32c2c0         LD (C0C2),A           ; _OP6EXPL
  517F  3d             DEC A                 
  5180  23             INC HL                
  5181  77             LD (HL),A             
  5182  cdf616         CALL 16F6             
  5185  c24f5e         JP NZ,5E4F            
  5188  da2352         JP C,5223             
  518B  cd1212         CALL 1212             ; _OP4SET0
  518E  cd2e65         CALL 652E             
L05_5191:      ; vient de 05:51AB
  5191  cde467         CALL 67E4             
  5194  cd7d11         CALL 117D             ; _OP2TOOP3
  5197  cddf10         CALL 10DF             ; _OP4TOOP1
  519A  cd1310         CALL 1013             
  519D  3009           JR NC,51A8            
  519F  cd7510         CALL 1075             ; _OP3TOOP4
  51A2  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  51A5  32c2c0         LD (C0C2),A           ; _OP6EXPL
L05_51A8:      ; vient de 05:519D
  51A8  cd9156         CALL 5691             
  51AB  30e4           JR NC,5191            
  51AD  23             INC HL                
  51AE  7e             LD A,(HL)             
  51AF  cd816a         CALL 6A81             
  51B2  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
  51B5  be             CP (HL)               
  51B6  2807           JR Z,51BF             
  51B8  46             LD B,(HL)             
  51B9  3ab8c0         LD A,(C0B8)           ; _OP5M
  51BC  cd0551         CALL 5105             
L05_51BF:      ; vient de 05:51B6
  51BF  3aadc0         LD A,(C0AD)           ; _OP4M
  51C2  b7             OR A                  
  51C3  285a           JR Z,521F             
  51C5  cd4022         CALL 2240             
  51C8  cd4365         CALL 6543             
L05_51CB:      ; vient de 05:51D6, 05:5209
  51CB  cda456         CALL 56A4             
  51CE  384c           JR C,521C             
  51D0  cdce65         CALL 65CE             
  51D3  cd6014         CALL 1460             
  51D6  28f3           JR Z,51CB             
  51D8  cd4f23         CALL 234F             
  51DB  cda439         CALL 39A4             ; _FPDIV
  51DE  cd9366         CALL 6693             
  51E1  cd7e10         CALL 107E             ; _OP1TOOP4
  51E4  3ab8c0         LD A,(C0B8)           ; _OP5M
  51E7  32c1c0         LD (C0C1),A           ; _OP6EXPM
L05_51EA:      ; vient de 05:5200
  51EA  cd9656         CALL 5696             
  51ED  3813           JR C,5202             
  51EF  cda165         CALL 65A1             
  51F2  cd9010         CALL 1090             ; _OP4TOOP2
  51F5  ef             RST 28                
  51F6  cf             RST 08                
  51F7  cd4a66         CALL 664A             
  51FA  cd8c39         CALL 398C             ; _FPSUB
  51FD  cd8a66         CALL 668A             
  5200  18e8           JR 51EA               

L05_5202:      ; vient de 05:51ED
  5202  af             XOR A                 
  5203  32c1c0         LD (C0C1),A           ; _OP6EXPM
L05_5206:      ; vient de 05:521A
  5206  cd9156         CALL 5691             
  5209  38c0           JR C,51CB             
  520B  cd1d66         CALL 661D             
  520E  cd9010         CALL 1090             ; _OP4TOOP2
  5211  ef             RST 28                
  5212  cf             RST 08                
  5213  cd2766         CALL 6627             
  5216  f7             RST 30                
  5217  cd9967         CALL 6799             
  521A  18ea           JR 5206               

L05_521C:      ; vient de 05:51CE
  521C  cdcc21         CALL 21CC             
L05_521F:      ; vient de 05:51C3, 05:5E73, 05:5F7B
  521F  f1             POP AF                
  5220  c37551         JP 5175               

L05_5223:      ; eigVc : matrice de passage, accumule la réduction de Hessenberg (eltran) ; vient de 05:5188
  5223  f1             POP AF                
  5224  cd4865         CALL 6548             
  5227  2054           JR NZ,527D            
  5229  cd8354         CALL 5483             
  522C  21b7c0         LD HL,C0B7            ; adresse de _OP5EXPL
  522F  3ac6c0         LD A,(C0C6)           ; _OP6+6
  5232  77             LD (HL),A             
L05_5233:      ; vient de 05:5258, 05:527B
  5233  35             DEC (HL)              
  5234  3ac5c0         LD A,(C0C5)           ; _OP6+5
  5237  be             CP (HL)               
  5238  3043           JR NC,527D            
  523A  7e             LD A,(HL)             
  523B  23             INC HL                
  523C  77             LD (HL),A             
  523D  35             DEC (HL)              
  523E  32c2c0         LD (C0C2),A           ; _OP6EXPL
L05_5241:      ; vient de 05:524C
  5241  cda456         CALL 56A4             
  5244  3808           JR C,524E             
  5246  cdce65         CALL 65CE             
  5249  cd9866         CALL 6698             
  524C  18f3           JR 5241               

L05_524E:      ; vient de 05:5244
  524E  cd9e6a         CALL 6A9E             
  5251  32c2c0         LD (C0C2),A           ; _OP6EXPL
  5254  21b7c0         LD HL,C0B7            ; adresse de _OP5EXPL
  5257  be             CP (HL)               
  5258  28d9           JR Z,5233             
  525A  7e             LD A,(HL)             
  525B  32c1c0         LD (C0C1),A           ; _OP6EXPM
L05_525E:      ; vient de 05:526D
  525E  cd5166         CALL 6651             
  5261  cdfc66         CALL 66FC             
  5264  cdeb0f         CALL 0FEB             
  5267  cd8d66         CALL 668D             
  526A  cd9156         CALL 5691             
  526D  30ef           JR NC,525E            
  526F  cdc711         CALL 11C7             ; _op1set1
  5272  cd1c12         CALL 121C             ; _OP2SET0
  5275  cd9866         CALL 6698             
  5278  21b7c0         LD HL,C0B7            ; adresse de _OP5EXPL
  527B  18b6           JR 5233               

L05_527D:      ; vient de 05:5227, 05:5238
  527D  cd1212         CALL 1212             ; _OP4SET0
  5280  cd3f65         CALL 653F             
L05_5283:      ; vient de 05:52AF
  5283  32c1c0         LD (C0C1),A           ; _OP6EXPM
L05_5286:      ; vient de 05:5295
  5286  cd9010         CALL 1090             ; _OP4TOOP2
  5289  cd4a66         CALL 664A             
  528C  cdda50         CALL 50DA             
  528F  cd7e10         CALL 107E             ; _OP1TOOP4
  5292  cd9656         CALL 5696             
  5295  30ef           JR NC,5286            
  5297  cd4c56         CALL 564C             
  529A  3009           JR NC,52A5            
  529C  cd4d65         CALL 654D             
  529F  cd1c12         CALL 121C             ; _OP2SET0
  52A2  cd1c6a         CALL 6A1C             
L05_52A5:      ; vient de 05:529A
  52A5  cdae56         CALL 56AE             
  52A8  3807           JR C,52B1             
  52AA  7e             LD A,(HL)             
  52AB  3d             DEC A                 
  52AC  32b5c0         LD (C0B5),A           ; _OP5
  52AF  18d2           JR 5283               

L05_52B1:      ; vient de 05:52A8
  52B1  cdf155         CALL 55F1             
  52B4  e5             PUSH HL               
  52B5  cd4865         CALL 6548             
  52B8  2006           JR NZ,52C0            
  52BA  213200         LD HL,0032            
  52BD  cd2d22         CALL 222D             
L05_52C0:      ; vient de 05:52B8
  52C0  cd4022         CALL 2240             
  52C3  cd2112         CALL 1221             ; _OP1SET0
  52C6  cd4f22         CALL 224F             
  52C9  214600         LD HL,0046            
  52CC  cd2d22         CALL 222D             
  52CF  22dfc9         LD (C9DF),HL          
  52D2  3ac6c0         LD A,(C0C6)           ; _OP6+6
L05_52D5:      ; vient de 05:5334, 05:58A5
  52D5  21bcc0         LD HL,C0BC            ; adresse de _OP5+7
  52D8  77             LD (HL),A             
  52D9  21c5c0         LD HL,C0C5            ; adresse de _OP6+5
  52DC  be             CP (HL)               
  52DD  daa858         JP C,58A8             
  52E0  cd3b57         CALL 573B             
L05_52E3:      ; vient de 05:5471
  52E3  cd2117         CALL 1721             
  52E6  3abcc0         LD A,(C0BC)           ; _OP5+7
  52E9  3c             INC A                 
  52EA  32b6c0         LD (C0B6),A           ; _OP5EXPM
L05_52ED:      ; vient de 05:5314
  52ED  21b6c0         LD HL,C0B6            ; adresse de _OP5EXPM
  52F0  35             DEC (HL)              
  52F1  3ac5c0         LD A,(C0C5)           ; _OP6+5
  52F4  be             CP (HL)               
  52F5  281f           JR Z,5316             
  52F7  cd5265         CALL 6552             
  52FA  cf             RST 08                
  52FB  cd7365         CALL 6573             
  52FE  cdda50         CALL 50DA             
  5301  cd6014         CALL 1460             
  5304  cc7a68         CALL Z,687A           
  5307  cd7e10         CALL 107E             ; _OP1TOOP4
  530A  cf             RST 08                
  530B  cd7865         CALL 6578             
  530E  cdda50         CALL 50DA             
  5311  cd5557         CALL 5755             
  5314  20d7           JR NZ,52ED            
L05_5316:      ; vient de 05:52F5
  5316  cd5865         CALL 6558             
  5319  cd3969         CALL 6939             
  531C  3abcc0         LD A,(C0BC)           ; _OP5+7
  531F  21b6c0         LD HL,C0B6            ; adresse de _OP5EXPM
  5322  be             CP (HL)               
  5323  2011           JR NZ,5336            
  5325  cd8556         CALL 5685             
  5328  cdda66         CALL 66DA             
  532B  cd1c12         CALL 121C             ; _OP2SET0
  532E  cdf469         CALL 69F4             
  5331  3abbc0         LD A,(C0BB)           ; _OP5+6
  5334  189f           JR 52D5               

L05_5336:      ; vient de 05:5323
  5336  3d             DEC A                 
  5337  be             CP (HL)               
  5338  f5             PUSH AF               
  5339  cd5466         CALL 6654             
  533C  cdc167         CALL 67C1             
  533F  ef             RST 28                
  5340  cd3d69         CALL 693D             
  5343  cd5d65         CALL 655D             
  5346  f1             POP AF                
  5347  ca9b57         JP Z,579B             
  534A  e1             POP HL                
  534B  7c             LD A,H                
  534C  b5             OR L                  
  534D  cafd0e         JP Z,0EFD             
  5350  2b             DEC HL                
  5351  e5             PUSH HL               
  5352  cde655         CALL 55E6             
  5355  204a           JR NZ,53A1            
  5357  af             XOR A                 
  5358  32b9c0         LD (C0B9),A           ; _OP5+4
  535B  cd8556         CALL 5685             
  535E  cd4169         CALL 6941             
  5361  3ac5c0         LD A,(C0C5)           ; _OP6+5
  5364  3d             DEC A                 
  5365  32c2c0         LD (C0C2),A           ; _OP6EXPL
L05_5368:      ; vient de 05:5379
  5368  cda956         CALL 56A9             
  536B  380e           JR C,537B             
  536D  cd4d65         CALL 654D             
  5370  cd4068         CALL 6840             
  5373  cd8c39         CALL 398C             ; _FPSUB
  5376  cddf66         CALL 66DF             
  5379  18ed           JR 5368               

L05_537B:      ; vient de 05:536B
  537B  cd4066         CALL 6640             
  537E  cdce67         CALL 67CE             
  5381  cdda50         CALL 50DA             
  5384  cd7e10         CALL 107E             ; _OP1TOOP4
  5387  cd9839         CALL 3998             ; _FPSQUARE
  538A  210665         LD HL,6506            
  538D  cd9411         CALL 1194             ; _MOV10TOOP2
  5390  ef             RST 28                
  5391  cd3d69         CALL 693D             
  5394  cddf10         CALL 10DF             ; _OP4TOOP1
  5397  21fc64         LD HL,64FC            
  539A  cd9411         CALL 1194             ; _MOV10TOOP2
  539D  ef             RST 28                
  539E  cd3969         CALL 6939             
L05_53A1:      ; vient de 05:5355
  53A1  cd3069         CALL 6930             
  53A4  3abbc0         LD A,(C0BB)           ; _OP5+6
  53A7  32b7c0         LD (C0B7),A           ; _OP5EXPL
L05_53AA:      ; vient de 05:5440
  53AA  21b7c0         LD HL,C0B7            ; adresse de _OP5EXPL
  53AD  35             DEC (HL)              
  53AE  7e             LD A,(HL)             
  53AF  23             INC HL                
  53B0  3d             DEC A                 
  53B1  77             LD (HL),A             
  53B2  cd6265         CALL 6562             
  53B5  cd2769         CALL 6927             
  53B8  cd3468         CALL 6834             
  53BB  cd5c17         CALL 175C             
  53BE  cd7e10         CALL 107E             ; _OP1TOOP4
  53C1  cd4868         CALL 6848             
  53C4  cd1c68         CALL 681C             
  53C7  cd8c39         CALL 398C             ; _FPSUB
  53CA  cdf668         CALL 68F6             
  53CD  cd1c68         CALL 681C             
  53D0  cd6765         CALL 6567             
  53D3  cd8c39         CALL 398C             ; _FPSUB
  53D6  cd4f68         CALL 684F             
  53D9  cd8c39         CALL 398C             ; _FPSUB
  53DC  cd9010         CALL 1090             ; _OP4TOOP2
  53DF  cd8c39         CALL 398C             ; _FPSUB
  53E2  cd1969         CALL 6919             
  53E5  cddf10         CALL 10DF             ; _OP4TOOP1
  53E8  cd6956         CALL 5669             
  53EB  cd5d68         CALL 685D             
  53EE  cd8c39         CALL 398C             ; _FPSUB
  53F1  cddd67         CALL 67DD             
  53F4  cda439         CALL 39A4             ; _FPDIV
  53F7  cf             RST 08                
  53F8  cd7066         CALL 6670             
  53FB  cdf668         CALL 68F6             
  53FE  cd6966         CALL 6669             
  5401  f7             RST 30                
  5402  cd7454         CALL 5474             
  5405  cd9454         CALL 5494             
  5408  21b6c0         LD HL,C0B6            ; adresse de _OP5EXPM
  540B  7e             LD A,(HL)             
  540C  23             INC HL                
  540D  be             CP (HL)               
  540E  2833           JR Z,5443             
  5410  cd6765         CALL 6567             
  5413  cd1c68         CALL 681C             
  5416  cdda50         CALL 50DA             
  5419  cf             RST 08                
  541A  cd6d65         CALL 656D             
  541D  cdda50         CALL 50DA             
  5420  cd7156         CALL 5671             
  5423  cdea15         CALL 15EA             
  5426  cd7e10         CALL 107E             ; _OP1TOOP4
  5429  cd0e68         CALL 680E             
  542C  cd4f68         CALL 684F             
  542F  cdda50         CALL 50DA             
  5432  cf             RST 08                
  5433  cd8965         CALL 6589             
  5436  ef             RST 28                
  5437  cd9010         CALL 1090             ; _OP4TOOP2
  543A  cdda50         CALL 50DA             
  543D  cd5557         CALL 5755             
  5440  c2aa53         JP NZ,53AA            
L05_5443:      ; vient de 05:540E
  5443  cd2112         CALL 1221             ; _OP1SET0
  5446  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
  5449  3c             INC A                 
  544A  32c2c0         LD (C0C2),A           ; _OP6EXPL
L05_544D:      ; vient de 05:545E
  544D  cda956         CALL 56A9             
  5450  380e           JR C,5460             
  5452  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
  5455  c602           ADD A,02              
  5457  be             CP (HL)               
  5458  c4c266         CALL NZ,66C2          
  545B  cd9e66         CALL 669E             
  545E  18ed           JR 544D               

L05_5460:      ; vient de 05:5450
  5460  3ab8c0         LD A,(C0B8)           ; _OP5M
  5463  32b5c0         LD (C0B5),A           ; _OP5
L05_5466:      ; vient de 05:55E3
  5466  21b5c0         LD HL,C0B5            ; adresse de _OP5
  5469  34             INC (HL)              
  546A  3abbc0         LD A,(C0BB)           ; _OP5+6
  546D  96             SUB (HL)              
  546E  d2d854         JP NC,54D8            
  5471  c3e352         JP 52E3               

L05_5474:      ; vient de 05:5402, 05:54F6
  5474  cd0269         CALL 6902             
  5477  cd4f68         CALL 684F             
L05_547A:      ; vient de 05:59E1
  547A  cdda50         CALL 50DA             
L05_547D:      ; vient de 05:5A48
  547D  cd0968         CALL 6809             
  5480  c3da50         JP 50DA               

L05_5483:      ; eigVc : matrice de passage = identité n × n ; vient de 05:5229, 05:5F90
  5483  cd3622         CALL 2236             
  5486  3ac0c0         LD A,(C0C0)           ; _OP6
  5489  67             LD H,A                
  548A  6f             LD L,A                
  548B  22c8c0         LD (C0C8),HL          ; _OP6+8
  548E  cdb237         CALL 37B2             
  5491  c3c221         JP 21C2               

L05_5494:      ; vient de 05:5405, 05:5502, 05:584D
  5494  cf             RST 08                
  5495  cdfb67         CALL 67FB             
  5498  cda439         CALL 39A4             ; _FPDIV
  549B  cd0269         CALL 6902             
L05_549E:      ; vient de 05:5574
  549E  cd5468         CALL 6854             
  54A1  cda439         CALL 39A4             ; _FPDIV
  54A4  cdf668         CALL 68F6             
  54A7  cd0e68         CALL 680E             
  54AA  cda439         CALL 39A4             ; _FPDIV
  54AD  c31969         JP 6919               

L05_54B0:      ; vient de 05:5598
  54B0  cd7e10         CALL 107E             ; _OP1TOOP4
  54B3  cd6956         CALL 5669             
  54B6  cd7656         CALL 5676             
  54B9  cd0269         CALL 6902             
L05_54BC:      ; vient de 05:578C
  54BC  cd6e56         CALL 566E             
L05_54BF:      ; vient de 05:54D6, 05:5B7F
  54BF  cd9010         CALL 1090             ; _OP4TOOP2
  54C2  cd5c17         CALL 175C             
  54C5  c9             RET                   

L05_54C6:      ; vient de 05:562B
  54C6  cd7e10         CALL 107E             ; _OP1TOOP4
  54C9  cd1c68         CALL 681C             
  54CC  ef             RST 28                
  54CD  cd7656         CALL 5676             
  54D0  cd0269         CALL 6902             
  54D3  cd6956         CALL 5669             
  54D6  18e7           JR 54BF               

L05_54D8:      ; vient de 05:546E
  54D8  f5             PUSH AF               
  54D9  32bdc0         LD (C0BD),A           ; _OP5+8
  54DC  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
  54DF  be             CP (HL)               
  54E0  2823           JR Z,5505             
  54E2  cd5a66         CALL 665A             
  54E5  cd1969         CALL 6919             
  54E8  cd2112         CALL 1221             ; _OP1SET0
  54EB  f1             POP AF                
  54EC  f5             PUSH AF               
  54ED  c47a66         CALL NZ,667A          
  54F0  cdf668         CALL 68F6             
  54F3  cd8465         CALL 6584             
  54F6  cd7454         CALL 5474             
  54F9  cd3969         CALL 6939             
  54FC  cd6014         CALL 1460             
  54FF  cae255         JP Z,55E2             
  5502  cd9454         CALL 5494             
L05_5505:      ; vient de 05:54E0
  5505  cd5468         CALL 6854             
  5508  cd9839         CALL 3998             ; _FPSQUARE
  550B  cd7e10         CALL 107E             ; _OP1TOOP4
  550E  cdfb67         CALL 67FB             
  5511  3a89c0         LD A,(C089)           ; _OP1
  5514  f5             PUSH AF               
  5515  cd9839         CALL 3998             ; _FPSQUARE
  5518  cdeb56         CALL 56EB             
  551B  cd7e10         CALL 107E             ; _OP1TOOP4
  551E  cd0e68         CALL 680E             
  5521  cd9839         CALL 3998             ; _FPSQUARE
  5524  cdeb56         CALL 56EB             
  5527  cd9239         CALL 3992             ; _SQROOT
  552A  f1             POP AF                
  552B  3289c0         LD (C089),A           ; _OP1
  552E  cd7e10         CALL 107E             ; _OP1TOOP4
  5531  21b7c0         LD HL,C0B7            ; adresse de _OP5EXPL
  5534  3ab5c0         LD A,(C0B5)           ; _OP5
  5537  be             CP (HL)               
  5538  2009           JR NZ,5543            
  553A  2b             DEC HL                
  553B  be             CP (HL)               
  553C  280f           JR Z,554D             
  553E  cd8465         CALL 6584             
  5541  1804           JR 5547               

L05_5543:      ; vient de 05:5538
  5543  cd4068         CALL 6840             
  5546  ef             RST 28                
L05_5547:      ; vient de 05:5541
  5547  cd8e3d         CALL 3D8E             
  554A  cd2067         CALL 6720             
L05_554D:      ; vient de 05:553C
  554D  cddf10         CALL 10DF             ; _OP4TOOP1
  5550  cd7656         CALL 5676             
  5553  cd0269         CALL 6902             
  5556  cd9010         CALL 1090             ; _OP4TOOP2
  5559  cda439         CALL 39A4             ; _FPDIV
  555C  cd3969         CALL 6939             
  555F  cd0e68         CALL 680E             
  5562  cda439         CALL 39A4             ; _FPDIV
  5565  cd3069         CALL 6930             
  5568  cd5468         CALL 6854             
  556B  cda439         CALL 39A4             ; _FPDIV
  556E  cd2769         CALL 6927             
  5571  cdee67         CALL 67EE             
  5574  cd9e54         CALL 549E             
  5577  3ab5c0         LD A,(C0B5)           ; _OP5
  557A  3d             DEC A                 
  557B  32c1c0         LD (C0C1),A           ; _OP6EXPM
L05_557E:      ; vient de 05:55BB
  557E  cd9656         CALL 5696             
  5581  383a           JR C,55BD             
  5583  cdb165         CALL 65B1             
  5586  cd6456         CALL 5664             
  5589  cf             RST 08                
  558A  cda665         CALL 65A6             
  558D  f7             RST 30                
  558E  cd0269         CALL 6902             
  5591  cdb765         CALL 65B7             
  5594  f1             POP AF                
  5595  f5             PUSH AF               
  5596  2806           JR Z,559E             
  5598  cdb054         CALL 54B0             
  559B  cd1367         CALL 6713             
L05_559E:      ; vient de 05:5596
  559E  cd5c56         CALL 565C             
  55A1  cf             RST 08                
  55A2  cdb165         CALL 65B1             
  55A5  cd8c39         CALL 398C             ; _FPSUB
  55A8  cd0e67         CALL 670E             
  55AB  cd4868         CALL 6848             
  55AE  cd7156         CALL 5671             
  55B1  cf             RST 08                
  55B2  cda665         CALL 65A6             
  55B5  cd8c39         CALL 398C             ; _FPSUB
  55B8  cdf966         CALL 66F9             
  55BB  18c1           JR 557E               

L05_55BD:      ; vient de 05:5581
  55BD  3ab5c0         LD A,(C0B5)           ; _OP5
  55C0  c603           ADD A,03              
  55C2  21bcc0         LD HL,C0BC            ; adresse de _OP5+7
  55C5  be             CP (HL)               
  55C6  3801           JR C,55C9             
  55C8  7e             LD A,(HL)             
L05_55C9:      ; vient de 05:55C6
  55C9  47             LD B,A                
  55CA  0e00           LD C,00               
  55CC  cdfe55         CALL 55FE             
  55CF  cd4865         CALL 6548             
  55D2  200e           JR NZ,55E2            
  55D4  cd1065         CALL 6510             
  55D7  ed4bc5c0       LD BC,(C0C5)          ; _OP6+5
  55DB  0d             DEC C                 
  55DC  cdfe55         CALL 55FE             
  55DF  cd1065         CALL 6510             
L05_55E2:      ; vient de 05:54FF, 05:55D2
  55E2  f1             POP AF                
  55E3  c36654         JP 5466               

L05_55E6:      ; valeurs propres : compte les itérations, Z à la 10e (décalage exceptionnel) ; vient de 05:5352, 05:6162
  55E6  21b9c0         LD HL,C0B9            ; adresse de _OP5+4
  55E9  7e             LD A,(HL)             
  55EA  34             INC (HL)              
  55EB  fe14           CP 14                 
  55ED  c8             RET Z                 
  55EE  fe0a           CP 0A                 
  55F0  c9             RET                   

L05_55F1:      ; valeurs propres : budget de 30 itérations par ligne (HL = 30 × n) ; vient de 05:52B1, 05:60DF
  55F1  ed5bc0c0       LD DE,(C0C0)          ; _OP6
  55F5  1600           LD D,00               
  55F7  62             LD H,D                
  55F8  6b             LD L,E                
  55F9  19             ADD HL,DE             
  55FA  19             ADD HL,DE             
  55FB  c3bd0f         JP 0FBD               

L05_55FE:      ; vient de 05:55CC, 05:55DC
  55FE  21c2c0         LD HL,C0C2            ; adresse de _OP6EXPL
  5601  71             LD (HL),C             
  5602  2b             DEC HL                
  5603  70             LD (HL),B             
L05_5604:      ; vient de 05:564A
  5604  21c1c0         LD HL,C0C1            ; adresse de _OP6EXPM
  5607  7e             LD A,(HL)             
  5608  23             INC HL                
  5609  34             INC (HL)              
  560A  be             CP (HL)               
  560B  d8             RET C                 
  560C  cddc65         CALL 65DC             
  560F  cd5f56         CALL 565F             
  5612  cd7e10         CALL 107E             ; _OP1TOOP4
  5615  cd4868         CALL 6848             
  5618  cdb767         CALL 67B7             
  561B  ef             RST 28                
  561C  cdeb56         CALL 56EB             
  561F  cd0269         CALL 6902             
  5622  cde165         CALL 65E1             
  5625  3abdc0         LD A,(C0BD)           ; _OP5+8
  5628  b7             OR A                  
  5629  2806           JR Z,5631             
  562B  cdc654         CALL 54C6             
  562E  cdad66         CALL 66AD             
L05_5631:      ; vient de 05:5629
  5631  cdfb67         CALL 67FB             
  5634  cd6456         CALL 5664             
  5637  cf             RST 08                
  5638  cddc65         CALL 65DC             
  563B  cd8c39         CALL 398C             ; _FPSUB
  563E  cda866         CALL 66A8             
  5641  cdd365         CALL 65D3             
  5644  cd7e56         CALL 567E             
  5647  cd8566         CALL 6685             
  564A  18b8           JR 5604               

L05_564C:      ; vient de 05:5297, 05:587B, 05:5BE3, 05:60CF, 05:6492
  564C  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  564F  21c5c0         LD HL,C0C5            ; adresse de _OP6+5
  5652  be             CP (HL)               
  5653  d8             RET C                 
  5654  21c2c0         LD HL,C0C2            ; adresse de _OP6EXPL
  5657  3ac6c0         LD A,(C0C6)           ; _OP6+6
  565A  be             CP (HL)               
  565B  c9             RET                   

L05_565C:      ; vient de 05:559E
  565C  cdfb67         CALL 67FB             
L05_565F:      ; vient de 05:560F, 05:5A87, 05:5A93, 05:5B9E
  565F  cd3468         CALL 6834             
  5662  ef             RST 28                
  5663  c9             RET                   

L05_5664:      ; 7 références
  5664  cd0968         CALL 6809             
  5667  ef             RST 28                
  5668  c9             RET                   

L05_5669:      ; vient de 05:53E8, 05:54B3, 05:54D3, 05:5A10, 05:5B7C
  5669  cd4f68         CALL 684F             
  566C  ef             RST 28                
  566D  c9             RET                   

L05_566E:      ; vient de 05:54BC
  566E  cd2468         CALL 6824             
L05_5671:      ; vient de 05:5420, 05:55AE
  5671  cdee67         CALL 67EE             
  5674  ef             RST 28                
  5675  c9             RET                   

L05_5676:      ; vient de 05:54B6, 05:54CD, 05:5550, 05:5893
  5676  cdee67         CALL 67EE             
  5679  f7             RST 30                
  567A  c9             RET                   

L05_567B:      ; vient de 05:5943, 05:5AF8
  567B  cd4d65         CALL 654D             
L05_567E:      ; vient de 05:5644, 05:571D, 05:5738, 05:58FE, 05:591B
  567E  cdee67         CALL 67EE             
  5681  cd8c39         CALL 398C             ; _FPSUB
  5684  c9             RET                   

L05_5685:      ; vient de 05:5325, 05:535B, 05:57BE
  5685  cd4868         CALL 6848             
L05_5688:      ; vient de 05:57CF
  5688  cd6968         CALL 6869             
  568B  f7             RST 30                
L05_568C:      ; 8 références
  568C  3abcc0         LD A,(C0BC)           ; _OP5+7
  568F  1808           JR 5699               

L05_5691:      ; 8 références
  5691  3ac6c0         LD A,(C0C6)           ; _OP6+6
  5694  1803           JR 5699               

L05_5696:      ; 18 références
  5696  3ac0c0         LD A,(C0C0)           ; _OP6
L05_5699:      ; vient de 05:568F, 05:5694, 05:64D7
  5699  21c1c0         LD HL,C0C1            ; adresse de _OP6EXPM
  569C  34             INC (HL)              
  569D  be             CP (HL)               
  569E  c9             RET                   

L05_569F:      ; vient de 05:633B
  569F  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  56A2  180d           JR 56B1               

L05_56A4:      ; 15 références
  56A4  3ac6c0         LD A,(C0C6)           ; _OP6+6
  56A7  1808           JR 56B1               

L05_56A9:      ; vient de 05:5368, 05:544D, 05:6216, 05:6237, 05:6392
  56A9  3abcc0         LD A,(C0BC)           ; _OP5+7
  56AC  1803           JR 56B1               

L05_56AE:      ; 11 références
  56AE  3ac0c0         LD A,(C0C0)           ; _OP6
L05_56B1:      ; vient de 05:56A2, 05:56A7, 05:56AC
  56B1  21c2c0         LD HL,C0C2            ; adresse de _OP6EXPL
  56B4  34             INC (HL)              
  56B5  be             CP (HL)               
  56B6  c9             RET                   

L05_56B7:      ; vient de 05:5A23, 05:5A39
  56B7  cd6456         CALL 5664             
  56BA  cd4f23         CALL 234F             
  56BD  cd8c39         CALL 398C             ; _FPSUB
  56C0  cdeb56         CALL 56EB             
  56C3  c3a023         JP 23A0               

L05_56C6:      ; vient de 05:59B1, 05:5A42
  56C6  cd283a         CALL 3A28             
  56C9  cdb466         CALL 66B4             
  56CC  cd1e11         CALL 111E             ; _OP2TOOP1
  56CF  c3b966         JP 66B9               

L05_56D2:      ; vient de 05:5A63, 05:5A7C
  56D2  cdd439         CALL 39D4             
  56D5  cd8710         CALL 1087             ; _OP2TOOP4
  56D8  cd6456         CALL 5664             
  56DB  cdd621         CALL 21D6             
  56DE  cd8c39         CALL 398C             ; _FPSUB
  56E1  cdeb56         CALL 56EB             
  56E4  cd4068         CALL 6840             
  56E7  cda439         CALL 39A4             ; _FPDIV
  56EA  c9             RET                   

L05_56EB:      ; 14 références
  56EB  cd9010         CALL 1090             ; _OP4TOOP2
  56EE  f7             RST 30                
  56EF  c9             RET                   

L05_56F0:      ; vient de 05:5A8D, 05:5A99
  56F0  cd8e3d         CALL 3D8E             
  56F3  cd8c39         CALL 398C             ; _FPSUB
  56F6  c34f22         JP 224F               

L05_56F9:      ; vient de 05:596B, 05:5B07
  56F9  cd2c66         CALL 662C             
L05_56FC:      ; vient de 05:5961
  56FC  cda267         CALL 67A2             
  56FF  ef             RST 28                
  5700  c9             RET                   

L05_5701:      ; vient de 05:5A26, 05:5B76
  5701  cd4868         CALL 6848             
  5704  cdb668         CALL 68B6             
  5707  ef             RST 28                
  5708  c37e10         JP 107E               ; _OP1TOOP4

L05_570B:      ; vient de 05:59B7, 05:5B73
  570B  cd0466         CALL 6604             
  570E  cd3969         CALL 6939             
  5711  cdee65         CALL 65EE             
  5714  cd3069         CALL 6930             
  5717  cd286a         CALL 6A28             
  571A  cd8710         CALL 1087             ; _OP2TOOP4
  571D  cd7e56         CALL 567E             
  5720  cd9839         CALL 3998             ; _FPSQUARE
  5723  cd4f22         CALL 224F             
  5726  cddf10         CALL 10DF             ; _OP4TOOP1
  5729  cd9839         CALL 3998             ; _FPSQUARE
  572C  cd4f23         CALL 234F             
  572F  cdc23f         CALL 3FC2             ; _FPADD
  5732  cda023         CALL 23A0             
  5735  cd286a         CALL 6A28             
  5738  c37e56         JP 567E               

L05_573B:      ; vient de 05:52E0, 05:60F9
  573B  21bcc0         LD HL,C0BC            ; adresse de _OP5+7
  573E  3d             DEC A                 
  573F  2b             DEC HL                
  5740  77             LD (HL),A             
  5741  3d             DEC A                 
  5742  2b             DEC HL                
  5743  77             LD (HL),A             
  5744  af             XOR A                 
  5745  2b             DEC HL                
  5746  77             LD (HL),A             
  5747  c9             RET                   

L05_5748:      ; vient de 05:5AC6, 05:5BCD
  5748  cd3365         CALL 6533             
  574B  cdea15         CALL 15EA             
L05_574E:      ; vient de 05:645B
  574E  cd7e10         CALL 107E             ; _OP1TOOP4
  5751  cdf839         CALL 39F8             ; _FPRECIP
L05_5754:      ; vient de 05:5A06
  5754  f7             RST 30                
L05_5755:      ; vient de 05:5086, 05:5311, 05:543D, 05:612F, 05:63CF
  5755  cd9010         CALL 1090             ; _OP4TOOP2
  5758  c31910         JP 1019               

L05_575B:      ; vient de 05:5ACE, 05:5BD5
  575B  cd2c66         CALL 662C             
  575E  cda439         CALL 39A4             ; _FPDIV
  5761  c39067         JP 6790               

L05_5764:      ; vient de 05:5872, 05:5883
  5764  cd0966         CALL 6609             
  5767  cdb267         CALL 67B2             
  576A  af             XOR A                 
L05_576B:      ; vient de 05:585E
  576B  f5             PUSH AF               
  576C  cd2769         CALL 6927             
  576F  cdfb67         CALL 67FB             
  5772  ef             RST 28                
  5773  cd4f22         CALL 224F             
  5776  cd1e11         CALL 111E             ; _OP2TOOP1
  5779  cd6456         CALL 5664             
  577C  cd7e10         CALL 107E             ; _OP1TOOP4
  577F  cd2468         CALL 6824             
  5782  cd6456         CALL 5664             
  5785  cd4f23         CALL 234F             
  5788  f7             RST 30                
  5789  cda023         CALL 23A0             
  578C  cdbc54         CALL 54BC             
  578F  f1             POP AF                
  5790  b7             OR A                  
  5791  c0             RET NZ                
  5792  cdb966         CALL 66B9             
  5795  cddb21         CALL 21DB             
  5798  c3b466         JP 66B4               

L05_579B:      ; valeurs propres : paire de valeurs trouvée, racine carrée finale ; vient de 05:5347
  579B  cd3069         CALL 6930             
  579E  cd4068         CALL 6840             
  57A1  cd8c39         CALL 398C             ; _FPSUB
  57A4  cd9e39         CALL 399E             ; _TIMESPT5
  57A7  cd0269         CALL 6902             
  57AA  cd9839         CALL 3998             ; _FPSQUARE
  57AD  cd5d68         CALL 685D             
  57B0  f7             RST 30                
  57B1  2189c0         LD HL,C089            ; adresse de _OP1
  57B4  7e             LD A,(HL)             
  57B5  f5             PUSH AF               
  57B6  3600           LD (HL),00            
  57B8  cd9239         CALL 3992             ; _SQROOT
  57BB  cd2769         CALL 6927             
  57BE  cd8556         CALL 5685             
  57C1  cd3969         CALL 6939             
  57C4  cd4865         CALL 6548             
  57C7  200c           JR NZ,57D5            
  57C9  cdda66         CALL 66DA             
  57CC  cd3968         CALL 6839             
  57CF  cd8856         CALL 5688             
  57D2  cde466         CALL 66E4             
L05_57D5:      ; vient de 05:57C7
  57D5  f1             POP AF                
  57D6  b7             OR A                  
  57D7  fa9058         JP M,5890             
  57DA  cdfb67         CALL 67FB             
  57DD  cd1c68         CALL 681C             
  57E0  cddf15         CALL 15DF             
  57E3  c4d439         CALL NZ,39D4          
  57E6  f7             RST 30                
  57E7  cd2769         CALL 6927             
  57EA  cd6014         CALL 1460             
  57ED  f5             PUSH AF               
  57EE  cd4068         CALL 6840             
  57F1  f7             RST 30                
  57F2  cd1c12         CALL 121C             ; _OP2SET0
  57F5  cd166a         CALL 6A16             
  57F8  f1             POP AF                
  57F9  2812           JR Z,580D             
  57FB  cd6268         CALL 6862             
  57FE  cd1c68         CALL 681C             
  5801  cda439         CALL 39A4             ; _FPDIV
  5804  cd4068         CALL 6840             
  5807  cd5c17         CALL 175C             
  580A  cd1c12         CALL 121C             ; _OP2SET0
L05_580D:      ; vient de 05:57F9
  580D  cdf469         CALL 69F4             
  5810  cd4865         CALL 6548             
  5813  c2a258         JP NZ,58A2            
  5816  cd5466         CALL 6654             
  5819  cd3969         CALL 6939             
  581C  cd1c68         CALL 681C             
  581F  cdda50         CALL 50DA             
  5822  cf             RST 08                
  5823  cd4868         CALL 6848             
  5826  cda439         CALL 39A4             ; _FPDIV
  5829  cd0269         CALL 6902             
  582C  cd8710         CALL 1087             ; _OP2TOOP4
  582F  cd9839         CALL 3998             ; _FPSQUARE
  5832  cd9010         CALL 1090             ; _OP4TOOP2
  5835  cd7e10         CALL 107E             ; _OP1TOOP4
  5838  cd2468         CALL 6824             
  583B  cda439         CALL 39A4             ; _FPDIV
  583E  cd1969         CALL 6919             
  5841  cd9839         CALL 3998             ; _FPSQUARE
  5844  cdeb56         CALL 56EB             
  5847  cd9239         CALL 3992             ; _SQROOT
  584A  cdf668         CALL 68F6             
  584D  cd9454         CALL 5494             
  5850  3abbc0         LD A,(C0BB)           ; _OP5+6
  5853  32c2c0         LD (C0C2),A           ; _OP6EXPL
L05_5856:      ; vient de 05:586D
  5856  cd3666         CALL 6636             
  5859  cdd467         CALL 67D4             
  585C  3e01           LD A,01               
  585E  cd6b57         CALL 576B             
  5861  cd7767         CALL 6777             
  5864  cddb21         CALL 21DB             
  5867  cd7c67         CALL 677C             
  586A  cdae56         CALL 56AE             
  586D  30e7           JR NC,5856            
  586F  cd3f65         CALL 653F             
L05_5872:      ; vient de 05:588C
  5872  cd6457         CALL 5764             
  5875  cd4865         CALL 6548             
  5878  c28958         JP NZ,5889            
  587B  cd4c56         CALL 564C             
  587E  3809           JR C,5889             
  5880  cd1065         CALL 6510             
  5883  cd6457         CALL 5764             
  5886  cd1065         CALL 6510             
L05_5889:      ; vient de 05:5878, 05:587E
  5889  cdae56         CALL 56AE             
  588C  30e4           JR NC,5872            
  588E  1812           JR 58A2               

L05_5890:      ; vient de 05:57D7
  5890  cd4868         CALL 6848             
  5893  cd7656         CALL 5676             
  5896  cd1c68         CALL 681C             
  5899  cd166a         CALL 6A16             
  589C  cdd439         CALL 39D4             
  589F  cdf469         CALL 69F4             
L05_58A2:      ; vient de 05:5813, 05:588E
  58A2  3abac0         LD A,(C0BA)           ; _OP5+5
  58A5  c3d552         JP 52D5               

L05_58A8:      ; eigVc : substitution arrière des vecteurs, sautée si la norme est nulle ; vient de 05:52DD
  58A8  cd4865         CALL 6548             
  58AB  c2435c         JP NZ,5C43            
  58AE  cd7a68         CALL 687A             
  58B1  cd6014         CALL 1460             
  58B4  ca435c         JP Z,5C43             
  58B7  3ac0c0         LD A,(C0C0)           ; _OP6
  58BA  3c             INC A                 
  58BB  32bcc0         LD (C0BC),A           ; _OP5+7
L05_58BE:      ; vient de 05:58DC, 05:5940, 05:5999, 05:5AF2, 05:5B30
  58BE  21bcc0         LD HL,C0BC            ; adresse de _OP5+7
  58C1  35             DEC (HL)              
  58C2  cae05b         JP Z,5BE0             
  58C5  7e             LD A,(HL)             
  58C6  3d             DEC A                 
  58C7  32bbc0         LD (C0BB),A           ; _OP5+6
  58CA  cdd169         CALL 69D1             
  58CD  cd0269         CALL 6902             
  58D0  cd2069         CALL 6920             
  58D3  cd6514         CALL 1465             
  58D6  cae25a         JP Z,5AE2             
  58D9  cdd915         CALL 15D9             
  58DC  28e0           JR Z,58BE             
  58DE  3abbc0         LD A,(C0BB)           ; _OP5+6
  58E1  32b7c0         LD (C0B7),A           ; _OP5EXPL
  58E4  cd4566         CALL 6645             
  58E7  cdce67         CALL 67CE             
  58EA  cd1310         CALL 1013             
  58ED  301d           JR NC,590C            
  58EF  cd0e68         CALL 680E             
  58F2  cdce67         CALL 67CE             
  58F5  cda439         CALL 39A4             ; _FPDIV
  58F8  cde466         CALL 66E4             
  58FB  cd5865         CALL 6558             
  58FE  cd7e56         CALL 567E             
  5901  cdce67         CALL 67CE             
  5904  cda439         CALL 39A4             ; _FPDIV
  5907  cd8e3d         CALL 3D8E             
  590A  181e           JR 592A               

L05_590C:      ; vient de 05:58ED
  590C  cd2112         CALL 1221             ; _OP1SET0
  590F  cdc167         CALL 67C1             
  5912  cdd439         CALL 39D4             
  5915  cd9c22         CALL 229C             
  5918  cd5d65         CALL 655D             
  591B  cd7e56         CALL 567E             
  591E  cd0968         CALL 6809             
  5921  cd283a         CALL 3A28             
  5924  cde466         CALL 66E4             
  5927  cd1e11         CALL 111E             ; _OP2TOOP1
L05_592A:      ; vient de 05:590A
  592A  cd8567         CALL 6785             
  592D  cd2112         CALL 1221             ; _OP1SET0
  5930  cd5c67         CALL 675C             
  5933  cdc711         CALL 11C7             ; _op1set1
  5936  cdda66         CALL 66DA             
  5939  3abbc0         LD A,(C0BB)           ; _OP5+6
  593C  3d             DEC A                 
  593D  32c2c0         LD (C0C2),A           ; _OP6EXPL
  5940  cabe58         JP Z,58BE             
L05_5943:      ; vient de 05:5997
  5943  cd7b56         CALL 567B             
  5946  cd3d69         CALL 693D             
  5949  cd2112         CALL 1221             ; _OP1SET0
  594C  cd7e69         CALL 697E             
  594F  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
  5952  3d             DEC A                 
  5953  32c1c0         LD (C0C1),A           ; _OP6EXPM
L05_5956:      ; vient de 05:5972
  5956  cd8269         CALL 6982             
  5959  cd8c56         CALL 568C             
  595C  3816           JR C,5974             
  595E  cd3166         CALL 6631             
  5961  cdfc56         CALL 56FC             
  5964  cd9e68         CALL 689E             
  5967  f7             RST 30                
  5968  cd7e69         CALL 697E             
  596B  cdf956         CALL 56F9             
  596E  cdaa68         CALL 68AA             
  5971  f7             RST 30                
  5972  18e2           JR 5956               

L05_5974:      ; vient de 05:595C
  5974  cd286a         CALL 6A28             
  5977  cdd915         CALL 15D9             
  597A  3a97c0         LD A,(C097)           ; _OP2M
  597D  f5             PUSH AF               
  597E  cdaa68         CALL 68AA             
  5981  cda368         CALL 68A3             
  5984  f1             POP AF                
  5985  2815           JR Z,599C             
  5987  cdf668         CALL 68F6             
  598A  cd6268         CALL 6862             
  598D  cd2769         CALL 6927             
  5990  cd8669         CALL 6986             
L05_5993:      ; vient de 05:5ADF
  5993  21c2c0         LD HL,C0C2            ; adresse de _OP6EXPL
  5996  35             DEC (HL)              
  5997  20aa           JR NZ,5943            
  5999  c3be58         JP 58BE               

L05_599C:      ; vient de 05:5985
  599C  b7             OR A                  
  599D  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  59A0  32b7c0         LD (C0B7),A           ; _OP5EXPL
  59A3  2012           JR NZ,59B7            
  59A5  cd8639         CALL 3986             
  59A8  cd9c22         CALL 229C             
  59AB  cd6268         CALL 6862             
  59AE  cd0968         CALL 6809             
  59B1  cdc656         CALL 56C6             
  59B4  c3ae5a         JP 5AAE               

L05_59B7:      ; vient de 05:59A3
  59B7  cd0b57         CALL 570B             
  59BA  cd6117         CALL 1761             
  59BD  cd6456         CALL 5664             
  59C0  cd7669         CALL 6976             
  59C3  cd6014         CALL 1460             
  59C6  f5             PUSH AF               
  59C7  cd1e11         CALL 111E             ; _OP2TOOP1
  59CA  ef             RST 28                
  59CB  cdd621         CALL 21D6             
  59CE  cd5c17         CALL 175C             
  59D1  cd7a69         CALL 697A             
  59D4  3a8cc0         LD A,(C08C)           ; _OP1M
  59D7  c1             POP BC                
  59D8  b0             OR B                  
  59D9  2032           JR NZ,5A0D            
  59DB  cd6268         CALL 6862             
  59DE  cd3468         CALL 6834             
  59E1  cd7a54         CALL 547A             
  59E4  cd4068         CALL 6840             
  59E7  cdda50         CALL 50DA             
  59EA  cd1c68         CALL 681C             
  59ED  cdda50         CALL 50DA             
  59F0  cd7568         CALL 6875             
  59F3  ef             RST 28                
  59F4  cd7e10         CALL 107E             ; _OP1TOOP4
  59F7  cd7a69         CALL 697A             
L05_59FA:      ; vient de 05:5A0B
  59FA  cd9768         CALL 6897             
  59FD  cd3c6a         CALL 6A3C             
  5A00  cd7a69         CALL 697A             
  5A03  cd9010         CALL 1090             ; _OP4TOOP2
  5A06  cd5457         CALL 5754             
  5A09  3802           JR C,5A0D             
  5A0B  20ed           JR NZ,59FA            
L05_5A0D:      ; vient de 05:59D9, 05:5A09
  5A0D  cd4868         CALL 6848             
  5A10  cd6956         CALL 5669             
  5A13  cd7e10         CALL 107E             ; _OP1TOOP4
  5A16  cda368         CALL 68A3             
  5A19  cd1c68         CALL 681C             
  5A1C  ef             RST 28                
  5A1D  cd4f22         CALL 224F             
  5A20  cdaf68         CALL 68AF             
  5A23  cdb756         CALL 56B7             
  5A26  cd0157         CALL 5701             
  5A29  cdaf68         CALL 68AF             
  5A2C  cd1c68         CALL 681C             
  5A2F  ef             RST 28                
  5A30  cd4f22         CALL 224F             
  5A33  cda368         CALL 68A3             
  5A36  cd8e3d         CALL 3D8E             
  5A39  cdb756         CALL 56B7             
  5A3C  cd9768         CALL 6897             
  5A3F  cd8668         CALL 6886             
  5A42  cdc656         CALL 56C6             
  5A45  cd2468         CALL 6824             
  5A48  cd7d54         CALL 547D             
  5A4B  cd4068         CALL 6840             
  5A4E  cd1310         CALL 1013             
  5A51  3031           JR NC,5A84            
  5A53  cd0966         CALL 6609             
  5A56  cd5d68         CALL 685D             
  5A59  ef             RST 28                
  5A5A  cd4f22         CALL 224F             
  5A5D  cd9e68         CALL 689E             
  5A60  cd0e66         CALL 660E             
  5A63  cdd256         CALL 56D2             
  5A66  cd6167         CALL 6761             
  5A69  cd0e66         CALL 660E             
  5A6C  cd5d68         CALL 685D             
  5A6F  ef             RST 28                
  5A70  cd4f22         CALL 224F             
  5A73  cdaa68         CALL 68AA             
  5A76  cd0966         CALL 6609             
  5A79  cd8e3d         CALL 3D8E             
  5A7C  cdd256         CALL 56D2             
  5A7F  cd8a67         CALL 678A             
  5A82  182a           JR 5AAE               

L05_5A84:      ; vient de 05:5A51
  5A84  cd0966         CALL 6609             
  5A87  cd5f56         CALL 565F             
  5A8A  cd4f68         CALL 684F             
  5A8D  cdf056         CALL 56F0             
  5A90  cd0e66         CALL 660E             
  5A93  cd5f56         CALL 565F             
  5A96  cdb668         CALL 68B6             
  5A99  cdf056         CALL 56F0             
  5A9C  cd2468         CALL 6824             
  5A9F  cd0968         CALL 6809             
  5AA2  cd283a         CALL 3A28             
  5AA5  cd6167         CALL 6761             
  5AA8  cd1e11         CALL 111E             ; _OP2TOOP1
  5AAB  cd8a67         CALL 678A             
L05_5AAE:      ; vient de 05:59B4, 05:5A82
  5AAE  cd0e66         CALL 660E             
  5AB1  cdbc67         CALL 67BC             
  5AB4  cd1310         CALL 1013             
  5AB7  3805           JR C,5ABE             
  5AB9  cd0e66         CALL 660E             
  5ABC  1803           JR 5AC1               

L05_5ABE:      ; vient de 05:5AB7
  5ABE  cd0966         CALL 6609             
L05_5AC1:      ; vient de 05:5ABC
  5AC1  cd6014         CALL 1460             
  5AC4  2819           JR Z,5ADF             
  5AC6  cd4857         CALL 5748             
  5AC9  2014           JR NZ,5ADF            
  5ACB  cd9010         CALL 1090             ; _OP4TOOP2
L05_5ACE:      ; vient de 05:5ADD
  5ACE  cd5b57         CALL 575B             
  5AD1  cd3166         CALL 6631             
  5AD4  cda439         CALL 39A4             ; _FPDIV
  5AD7  cd6767         CALL 6767             
  5ADA  cd8c56         CALL 568C             
  5ADD  30ef           JR NC,5ACE            
L05_5ADF:      ; vient de 05:5AC4, 05:5AC9
  5ADF  c39359         JP 5993               

L05_5AE2:      ; eigVc : substitution arrière, vecteur réel ; vient de 05:58D6
  5AE2  3abcc0         LD A,(C0BC)           ; _OP5+7
  5AE5  32b7c0         LD (C0B7),A           ; _OP5EXPL
  5AE8  cdc711         CALL 11C7             ; _op1set1
  5AEB  cdda66         CALL 66DA             
  5AEE  3abbc0         LD A,(C0BB)           ; _OP5+6
  5AF1  b7             OR A                  
  5AF2  cabe58         JP Z,58BE             
  5AF5  32c2c0         LD (C0C2),A           ; _OP6EXPL
L05_5AF8:      ; vient de 05:5B2E
  5AF8  cd7b56         CALL 567B             
  5AFB  cd3d69         CALL 693D             
  5AFE  cd2112         CALL 1221             ; _OP1SET0
  5B01  cd2e65         CALL 652E             
  5B04  cdf668         CALL 68F6             
L05_5B07:      ; vient de 05:5B14
  5B07  cdf956         CALL 56F9             
  5B0A  cd4f68         CALL 684F             
  5B0D  f7             RST 30                
  5B0E  cdf668         CALL 68F6             
  5B11  cd8c56         CALL 568C             
  5B14  30f1           JR NC,5B07            
  5B16  cd286a         CALL 6A28             
  5B19  cd6268         CALL 6862             
  5B1C  cdd915         CALL 15D9             
  5B1F  2812           JR Z,5B33             
  5B21  cd2769         CALL 6927             
  5B24  cd5468         CALL 6854             
  5B27  cd8a69         CALL 698A             
L05_5B2A:      ; vient de 05:5BDD
  5B2A  21c2c0         LD HL,C0C2            ; adresse de _OP6EXPL
  5B2D  35             DEC (HL)              
  5B2E  20c8           JR NZ,5AF8            
  5B30  c3be58         JP 58BE               

L05_5B33:      ; vient de 05:5B1F
  5B33  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  5B36  32b7c0         LD (C0B7),A           ; _OP5EXPL
  5B39  cd6514         CALL 1465             
  5B3C  2035           JR NZ,5B73            
  5B3E  cd4169         CALL 6941             
  5B41  cd6014         CALL 1460             
  5B44  201c           JR NZ,5B62            
  5B46  cd7a68         CALL 687A             
  5B49  cd4169         CALL 6941             
L05_5B4C:      ; vient de 05:5B60
  5B4C  cd6e68         CALL 686E             
  5B4F  cd3c6a         CALL 6A3C             
  5B52  cd4169         CALL 6941             
  5B55  cd7568         CALL 6875             
  5B58  f7             RST 30                
  5B59  cf             RST 08                
  5B5A  cd7a68         CALL 687A             
  5B5D  cd1910         CALL 1019             
  5B60  38ea           JR C,5B4C             
L05_5B62:      ; vient de 05:5B44
  5B62  cd5468         CALL 6854             
  5B65  cd8e3d         CALL 3D8E             
  5B68  cd6968         CALL 6869             
  5B6B  cda439         CALL 39A4             ; _FPDIV
  5B6E  cdb966         CALL 66B9             
  5B71  1855           JR 5BC8               

L05_5B73:      ; vient de 05:5B3C
  5B73  cd0b57         CALL 570B             
  5B76  cd0157         CALL 5701             
  5B79  cd2468         CALL 6824             
  5B7C  cd6956         CALL 5669             
  5B7F  cdbf54         CALL 54BF             
  5B82  cdd621         CALL 21D6             
  5B85  cda439         CALL 39A4             ; _FPDIV
  5B88  cdb966         CALL 66B9             
  5B8B  cd4169         CALL 6941             
  5B8E  cd4068         CALL 6840             
  5B91  cd2468         CALL 6824             
  5B94  cd1310         CALL 1013             
  5B97  f5             PUSH AF               
  5B98  cd6e68         CALL 686E             
  5B9B  f1             POP AF                
  5B9C  3811           JR C,5BAF             
  5B9E  cd5f56         CALL 565F             
  5BA1  cd8e3d         CALL 3D8E             
  5BA4  cdb668         CALL 68B6             
  5BA7  cd8c39         CALL 398C             ; _FPSUB
  5BAA  cd1c68         CALL 681C             
  5BAD  1810           JR 5BBF               

L05_5BAF:      ; vient de 05:5B9C
  5BAF  cd5d68         CALL 685D             
  5BB2  ef             RST 28                
  5BB3  cd8e3d         CALL 3D8E             
  5BB6  cd4f68         CALL 684F             
  5BB9  cd8c39         CALL 398C             ; _FPSUB
  5BBC  cd4068         CALL 6840             
L05_5BBF:      ; vient de 05:5BAD
  5BBF  cda439         CALL 39A4             ; _FPDIV
  5BC2  cd8a67         CALL 678A             
  5BC5  cd0e66         CALL 660E             
L05_5BC8:      ; vient de 05:5B71
  5BC8  cd6014         CALL 1460             
  5BCB  2810           JR Z,5BDD             
  5BCD  cd4857         CALL 5748             
  5BD0  200b           JR NZ,5BDD            
  5BD2  cd9010         CALL 1090             ; _OP4TOOP2
L05_5BD5:      ; vient de 05:5BDB
  5BD5  cd5b57         CALL 575B             
  5BD8  cd8c56         CALL 568C             
  5BDB  30f8           JR NC,5BD5            
L05_5BDD:      ; vient de 05:5BCB, 05:5BD0
  5BDD  c32a5b         JP 5B2A               

L05_5BE0:      ; eigVc : vecteurs des lignes isolées, produit par la matrice de passage ; vient de 05:58C2
  5BE0  cd3f65         CALL 653F             
L05_5BE3:      ; vient de 05:5BF9
  5BE3  cd4c56         CALL 564C             
  5BE6  300e           JR NC,5BF6            
  5BE8  cd3365         CALL 6533             
L05_5BEB:      ; vient de 05:5BF4
  5BEB  cd4a66         CALL 664A             
  5BEE  cd8d66         CALL 668D             
  5BF1  cd9656         CALL 5696             
  5BF4  30f5           JR NC,5BEB            
L05_5BF6:      ; vient de 05:5BE6
  5BF6  cdae56         CALL 56AE             
  5BF9  30e8           JR NC,5BE3            
  5BFB  3c             INC A                 
  5BFC  32c1c0         LD (C0C1),A           ; _OP6EXPM
L05_5BFF:      ; vient de 05:5C3F
  5BFF  21c1c0         LD HL,C0C1            ; adresse de _OP6EXPM
  5C02  35             DEC (HL)              
  5C03  3ac5c0         LD A,(C0C5)           ; _OP6+5
  5C06  be             CP (HL)               
  5C07  3802           JR C,5C0B             
  5C09  2038           JR NZ,5C43            
L05_5C0B:      ; vient de 05:5C07
  5C0B  3ac6c0         LD A,(C0C6)           ; _OP6+6
  5C0E  be             CP (HL)               
  5C0F  3801           JR C,5C12             
  5C11  7e             LD A,(HL)             
L05_5C12:      ; vient de 05:5C0F
  5C12  32b7c0         LD (C0B7),A           ; _OP5EXPL
  5C15  cd3865         CALL 6538             
L05_5C18:      ; vient de 05:5C41
  5C18  3ac5c0         LD A,(C0C5)           ; _OP6+5
  5C1B  32b5c0         LD (C0B5),A           ; _OP5
  5C1E  cd2112         CALL 1221             ; _OP1SET0
L05_5C21:      ; vient de 05:5C37
  5C21  cd7e10         CALL 107E             ; _OP1TOOP4
  5C24  cdd665         CALL 65D6             
  5C27  cf             RST 08                
  5C28  cda665         CALL 65A6             
  5C2B  ef             RST 28                
  5C2C  cdeb56         CALL 56EB             
  5C2F  21b5c0         LD HL,C0B5            ; adresse de _OP5
  5C32  34             INC (HL)              
  5C33  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
  5C36  be             CP (HL)               
  5C37  30e8           JR NC,5C21            
  5C39  cd8d66         CALL 668D             
  5C3C  cda456         CALL 56A4             
  5C3F  38be           JR C,5BFF             
  5C41  18d5           JR 5C18               

L05_5C43:      ; vient de 05:58AB, 05:58B4, 05:5C09
  5C43  115a00         LD DE,005A            
  5C46  cd0222         CALL 2202             
  5C49  cd4865         CALL 6548             
  5C4C  2804           JR Z,5C52             
  5C4E  e1             POP HL                
  5C4F  c3955d         JP 5D95               

L05_5C52:      ; vient de 05:5C4C
  5C52  113200         LD DE,0032            
  5C55  cd0222         CALL 2202             
L05_5C58:      ; eigVc : défait la mise à l'échelle et les échanges de l'équilibrage (balbak) ; vient de 05:63E7, 05:64EB
  5C58  cd3865         CALL 6538             
  5C5B  21c6c0         LD HL,C0C6            ; adresse de _OP6+6
  5C5E  be             CP (HL)               
  5C5F  2825           JR Z,5C86             
L05_5C61:      ; vient de 05:5C84
  5C61  cdb469         CALL 69B4             
  5C64  cf             RST 08                
  5C65  cdaa10         CALL 10AA             ; _OP1TOOP3
  5C68  cd2a65         CALL 652A             
L05_5C6B:      ; vient de 05:5C7F
  5C6B  cd5166         CALL 6651             
  5C6E  cdf616         CALL 16F6             
  5C71  2805           JR Z,5C78             
  5C73  cd703a         CALL 3A70             
  5C76  1801           JR 5C79               

L05_5C78:      ; vient de 05:5C71
  5C78  ef             RST 28                
L05_5C79:      ; vient de 05:5C76
  5C79  cd8d66         CALL 668D             
  5C7C  cd9656         CALL 5696             
  5C7F  30ea           JR NC,5C6B            
  5C81  cda456         CALL 56A4             
  5C84  30db           JR NC,5C61            
L05_5C86:      ; vient de 05:5C5F
  5C86  cd3865         CALL 6538             
L05_5C89:      ; vient de 05:5CAC, 05:5CC9
  5C89  21c2c0         LD HL,C0C2            ; adresse de _OP6EXPL
  5C8C  3ac5c0         LD A,(C0C5)           ; _OP6+5
  5C8F  be             CP (HL)               
  5C90  3809           JR C,5C9B             
  5C92  35             DEC (HL)              
  5C93  200d           JR NZ,5CA2            
  5C95  3ac6c0         LD A,(C0C6)           ; _OP6+6
  5C98  32c2c0         LD (C0C2),A           ; _OP6EXPL
L05_5C9B:      ; vient de 05:5C90
  5C9B  3ac0c0         LD A,(C0C0)           ; _OP6
  5C9E  be             CP (HL)               
  5C9F  282a           JR Z,5CCB             
  5CA1  34             INC (HL)              
L05_5CA2:      ; vient de 05:5C93
  5CA2  cdb469         CALL 69B4             
  5CA5  cdda3c         CALL 3CDA             ; _CONVOP1
  5CA8  21c2c0         LD HL,C0C2            ; adresse de _OP6EXPL
  5CAB  be             CP (HL)               
  5CAC  28db           JR Z,5C89             
  5CAE  32b5c0         LD (C0B5),A           ; _OP5
  5CB1  cd2a65         CALL 652A             
L05_5CB4:      ; vient de 05:5CC7
  5CB4  cdab65         CALL 65AB             
  5CB7  df             RST 18                
  5CB8  cd5166         CALL 6651             
  5CBB  cd0267         CALL 6702             
  5CBE  cdb621         CALL 21B6             
  5CC1  cd8d66         CALL 668D             
  5CC4  cd9656         CALL 5696             
  5CC7  30eb           JR NC,5CB4            
  5CC9  18be           JR 5C89               

L05_5CCB:      ; vient de 05:5C9F
  5CCB  e1             POP HL                
  5CCC  3ac0c0         LD A,(C0C0)           ; _OP6
  5CCF  6f             LD L,A                
  5CD0  2600           LD H,00               
  5CD2  cdfe21         CALL 21FE             
  5CD5  cdf616         CALL 16F6             
  5CD8  ca955d         JP Z,5D95             
L05_5CDB:      ; eigVc : norme chaque colonne à 1, plus grande composante réelle positive ; vient de 05:5DA7
  5CDB  cd4865         CALL 6548             
  5CDE  c0             RET NZ                
L05_5CDF:      ; vient de 05:5E01
  5CDF  c5             PUSH BC               
  5CE0  cdd436         CALL 36D4             
  5CE3  cdfe36         CALL 36FE             
  5CE6  cd3f65         CALL 653F             
L05_5CE9:      ; vient de 05:5D90
  5CE9  cd2112         CALL 1221             ; _OP1SET0
  5CEC  cd1611         CALL 1116             ; _OP1TOOP5
  5CEF  cd4f22         CALL 224F             
  5CF2  cd2a65         CALL 652A             
  5CF5  f5             PUSH AF               
L05_5CF6:      ; vient de 05:5D1D
  5CF6  cd1d66         CALL 661D             
  5CF9  cdd10f         CALL 0FD1             
  5CFC  cc1c12         CALL Z,121C           ; _OP2SET0
  5CFF  cd343a         CALL 3A34             
  5D02  cf             RST 08                
  5D03  cde410         CALL 10E4             ; _OP5TOOP1
  5D06  cd1910         CALL 1019             
  5D09  3008           JR NC,5D13            
  5D0B  cdfe10         CALL 10FE             ; _OP2TOOP5
  5D0E  f1             POP AF                
  5D0F  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  5D12  f5             PUSH AF               
L05_5D13:      ; vient de 05:5D09
  5D13  cd5423         CALL 2354             
  5D16  f7             RST 30                
  5D17  cda023         CALL 23A0             
  5D1A  cd9656         CALL 5696             
  5D1D  30d7           JR NC,5CF6            
  5D1F  cde410         CALL 10E4             ; _OP5TOOP1
  5D22  cdd621         CALL 21D6             
  5D25  ef             RST 28                
  5D26  cd9239         CALL 3992             ; _SQROOT
  5D29  cdaa10         CALL 10AA             ; _OP1TOOP3
  5D2C  ed4bc2c0       LD BC,(C0C2)          ; _OP6EXPL
  5D30  f1             POP AF                
  5D31  47             LD B,A                
  5D32  c5             PUSH BC               
  5D33  cdff65         CALL 65FF             
  5D36  cdd10f         CALL 0FD1             
  5D39  f5             PUSH AF               
  5D3A  cc1c12         CALL Z,121C           ; _OP2SET0
  5D3D  cd6a3a         CALL 3A6A             
  5D40  cd763a         CALL 3A76             
  5D43  cd9c22         CALL 229C             
  5D46  cd2a65         CALL 652A             
L05_5D49:      ; vient de 05:5D74
  5D49  cde321         CALL 21E3             
  5D4C  cd9c22         CALL 229C             
  5D4F  f1             POP AF                
  5D50  f5             PUSH AF               
  5D51  2811           JR Z,5D64             
  5D53  cde321         CALL 21E3             
  5D56  cd9c22         CALL 229C             
  5D59  cd9c22         CALL 229C             
  5D5C  cd1d66         CALL 661D             
  5D5F  cd223a         CALL 3A22             
  5D62  180a           JR 5D6E               

L05_5D64:      ; vient de 05:5D51
  5D64  cd1d66         CALL 661D             
  5D67  cd7023         CALL 2370             
  5D6A  ef             RST 28                
  5D6B  cde30f         CALL 0FE3             
L05_5D6E:      ; vient de 05:5D62
  5D6E  cd7267         CALL 6772             
  5D71  cd9656         CALL 5696             
  5D74  30d3           JR NC,5D49            
  5D76  cdf021         CALL 21F0             
  5D79  f1             POP AF                
  5D7A  c1             POP BC                
  5D7B  c5             PUSH BC               
  5D7C  cdff65         CALL 65FF             
  5D7F  cdd10f         CALL 0FD1             
  5D82  2808           JR Z,5D8C             
  5D84  cdee0f         CALL 0FEE             
  5D87  c1             POP BC                
  5D88  cd3167         CALL 6731             
  5D8B  c5             PUSH BC               
L05_5D8C:      ; vient de 05:5D82
  5D8C  c1             POP BC                
  5D8D  cdae56         CALL 56AE             
  5D90  d2e95c         JP NC,5CE9            
  5D93  c1             POP BC                
  5D94  c9             RET                   

L05_5D95:      ; vient de 05:5C4F, 05:5CD8
  5D95  cd3f65         CALL 653F             
L05_5D98:      ; vient de 05:5DA3
  5D98  cd286a         CALL 6A28             
  5D9B  cd6514         CALL 1465             
  5D9E  200a           JR NZ,5DAA            
  5DA0  cdae56         CALL 56AE             
  5DA3  30f3           JR NC,5D98            
  5DA5  0600           LD B,00               
  5DA7  c3db5c         JP 5CDB               

L05_5DAA:      ; vient de 05:5D9E
  5DAA  cd4865         CALL 6548             
  5DAD  2803           JR Z,5DB2             
  5DAF  0601           LD B,01               
  5DB1  c9             RET                   

L05_5DB2:      ; vient de 05:5DAD
  5DB2  cdd436         CALL 36D4             
  5DB5  cdfe36         CALL 36FE             
  5DB8  3ac0c0         LD A,(C0C0)           ; _OP6
  5DBB  67             LD H,A                
  5DBC  6f             LD L,A                
  5DBD  cd521f         CALL 1F52             
  5DC0  eb             EX DE,HL              
  5DC1  78             LD A,B                
  5DC2  cd3a37         CALL 373A             
  5DC5  cddb21         CALL 21DB             
  5DC8  cdd621         CALL 21D6             
  5DCB  cd4022         CALL 2240             
  5DCE  cd4f22         CALL 224F             
  5DD1  cd4a22         CALL 224A             
  5DD4  cdfb16         CALL 16FB             
  5DD7  cd3f65         CALL 653F             
L05_5DDA:      ; vient de 05:5DF6
  5DDA  cd2a65         CALL 652A             
  5DDD  cd286a         CALL 6A28             
  5DE0  cd6514         CALL 1465             
  5DE3  201f           JR NZ,5E04            
L05_5DE5:      ; vient de 05:5DF1
  5DE5  cd1d66         CALL 661D             
  5DE8  cd1c12         CALL 121C             ; _OP2SET0
  5DEB  cd4c67         CALL 674C             
  5DEE  cd9656         CALL 5696             
  5DF1  30f2           JR NC,5DE5            
L05_5DF3:      ; vient de 05:5E1C
  5DF3  cdae56         CALL 56AE             
  5DF6  30e2           JR NC,5DDA            
  5DF8  cddb21         CALL 21DB             
  5DFB  d7             RST 10                
  5DFC  cbfe           SET 7,(HL)            
  5DFE  cdfb16         CALL 16FB             
  5E01  c3df5c         JP 5CDF               

L05_5E04:      ; vient de 05:5DE3, 05:5E17
  5E04  cd1766         CALL 6617             
  5E07  cf             RST 08                
  5E08  cd1d66         CALL 661D             
  5E0B  cd4c67         CALL 674C             
  5E0E  cdd439         CALL 39D4             
  5E11  cd5667         CALL 6756             
  5E14  cd9656         CALL 5696             
  5E17  30eb           JR NC,5E04            
  5E19  cdae56         CALL 56AE             
  5E1C  18d5           JR 5DF3               

L05_5E1E:      ; vient de 05:5EFA, 05:5FEC
  5E1E  cdff68         CALL 68FF             
  5E21  cde569         CALL 69E5             
  5E24  cdd439         CALL 39D4             
L05_5E27:      ; vient de 05:5F35
  5E27  cd9b60         CALL 609B             
  5E2A  cd9c22         CALL 229C             
  5E2D  cdf867         CALL 67F8             
L05_5E30:      ; vient de 05:60BD
  5E30  cd163a         CALL 3A16             
  5E33  c9             RET                   

L05_5E34:      ; vient de 05:5F53, 05:6003
  5E34  37             SCF                   
L05_5E35:      ; vient de 05:5F16
  5E35  f5             PUSH AF               
  5E36  cd9c22         CALL 229C             
  5E39  cdf867         CALL 67F8             
  5E3C  cd223a         CALL 3A22             
  5E3F  f1             POP AF                
  5E40  d48639         CALL NC,3986          
  5E43  cd9c22         CALL 229C             
  5E46  cd4a66         CALL 664A             
  5E49  cd163a         CALL 3A16             
  5E4C  c38a66         JP 668A               

L05_5E4F:      ; vient de 05:5185
  5E4F  da7e5f         JP C,5F7E             
  5E52  cdeb0f         CALL 0FEB             
  5E55  cd076a         CALL 6A07             
  5E58  cd2b69         CALL 692B             
L05_5E5B:      ; vient de 05:5E6B
  5E5B  cdce65         CALL 65CE             
  5E5E  cdda50         CALL 50DA             
  5E61  cd3468         CALL 6834             
  5E64  f7             RST 30                
  5E65  cd3069         CALL 6930             
  5E68  cda456         CALL 56A4             
  5E6B  30ee           JR NC,5E5B            
  5E6D  32c2c0         LD (C0C2),A           ; _OP6EXPL
  5E70  cd6014         CALL 1460             
  5E73  ca1f52         JP Z,521F             
L05_5E76:      ; vient de 05:5EA1
  5E76  cdce65         CALL 65CE             
  5E79  cd2f68         CALL 682F             
  5E7C  cd763a         CALL 3A76             
  5E7F  cd0d6a         CALL 6A0D             
  5E82  cd8710         CALL 1087             ; _OP2TOOP4
  5E85  cd9839         CALL 3998             ; _FPSQUARE
  5E88  cd4414         CALL 1444             
  5E8B  cd9839         CALL 3998             ; _FPSQUARE
  5E8E  cdeb56         CALL 56EB             
  5E91  cd1c68         CALL 681C             
  5E94  f7             RST 30                
  5E95  cd2769         CALL 6927             
  5E98  21c2c0         LD HL,C0C2            ; adresse de _OP6EXPL
  5E9B  7e             LD A,(HL)             
  5E9C  35             DEC (HL)              
  5E9D  21b7c0         LD HL,C0B7            ; adresse de _OP5EXPL
  5EA0  be             CP (HL)               
  5EA1  20d3           JR NZ,5E76            
  5EA3  cd9239         CALL 3992             ; _SQROOT
  5EA6  cd1969         CALL 6919             
  5EA9  cdeb69         CALL 69EB             
  5EAC  cd2e3a         CALL 3A2E             
  5EAF  cd6014         CALL 1460             
  5EB2  2828           JR Z,5EDC             
  5EB4  cd7e10         CALL 107E             ; _OP1TOOP4
  5EB7  cd0968         CALL 6809             
  5EBA  ef             RST 28                
  5EBB  cd1c68         CALL 681C             
  5EBE  f7             RST 30                
  5EBF  cd2769         CALL 6927             
  5EC2  cd0e68         CALL 680E             
  5EC5  cd9010         CALL 1090             ; _OP4TOOP2
  5EC8  cda439         CALL 39A4             ; _FPDIV
  5ECB  cd1969         CALL 6919             
  5ECE  cd6417         CALL 1764             
  5ED1  cdaa10         CALL 10AA             ; _OP1TOOP3
  5ED4  cdeb69         CALL 69EB             
  5ED7  cd703a         CALL 3A70             
  5EDA  180f           JR 5EEB               

L05_5EDC:      ; vient de 05:5EB2
  5EDC  cd8965         CALL 6589             
  5EDF  cd3968         CALL 6839             
  5EE2  cd2a67         CALL 672A             
  5EE5  cdeb69         CALL 69EB             
  5EE8  cd0e68         CALL 680E             
L05_5EEB:      ; vient de 05:5EDA
  5EEB  cd076a         CALL 6A07             
  5EEE  cd2e65         CALL 652E             
L05_5EF1:      ; vient de 05:5F21
  5EF1  cdeb0f         CALL 0FEB             
  5EF4  3ac6c0         LD A,(C0C6)           ; _OP6+6
  5EF7  32c2c0         LD (C0C2),A           ; _OP6EXPL
L05_5EFA:      ; vient de 05:5F06
  5EFA  cd1e5e         CALL 5E1E             
  5EFD  21c2c0         LD HL,C0C2            ; adresse de _OP6EXPL
  5F00  46             LD B,(HL)             
  5F01  35             DEC (HL)              
  5F02  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
  5F05  b8             CP B                  
  5F06  20f2           JR NZ,5EFA            
  5F08  77             LD (HL),A             
  5F09  cd1768         CALL 6817             
  5F0C  cd763a         CALL 3A76             
  5F0F  cdff68         CALL 68FF             
L05_5F12:      ; vient de 05:5F1C
  5F12  cde569         CALL 69E5             
  5F15  af             XOR A                 
  5F16  cd355e         CALL 5E35             
  5F19  cda456         CALL 56A4             
  5F1C  30f4           JR NC,5F12            
  5F1E  cd9656         CALL 5696             
  5F21  30ce           JR NC,5EF1            
  5F23  cd3f65         CALL 653F             
L05_5F26:      ; vient de 05:5F5E
  5F26  cdeb0f         CALL 0FEB             
  5F29  3ac6c0         LD A,(C0C6)           ; _OP6+6
  5F2C  32c1c0         LD (C0C1),A           ; _OP6EXPM
L05_5F2F:      ; vient de 05:5F41
  5F2F  cdff68         CALL 68FF             
  5F32  cddf69         CALL 69DF             
  5F35  cd275e         CALL 5E27             
  5F38  21c1c0         LD HL,C0C1            ; adresse de _OP6EXPM
  5F3B  46             LD B,(HL)             
  5F3C  35             DEC (HL)              
  5F3D  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
  5F40  b8             CP B                  
  5F41  20ec           JR NZ,5F2F            
  5F43  77             LD (HL),A             
  5F44  cd1768         CALL 6817             
  5F47  cd763a         CALL 3A76             
  5F4A  cdff68         CALL 68FF             
L05_5F4D:      ; vient de 05:5F59
  5F4D  cddf69         CALL 69DF             
  5F50  cd8e3d         CALL 3D8E             
  5F53  cd345e         CALL 5E34             
  5F56  cd9156         CALL 5691             
  5F59  30f2           JR NC,5F4D            
  5F5B  cda456         CALL 56A4             
  5F5E  30c6           JR NC,5F26            
  5F60  cdeb69         CALL 69EB             
  5F63  cd2f68         CALL 682F             
  5F66  cd703a         CALL 3A70             
  5F69  cd076a         CALL 6A07             
  5F6C  cd8965         CALL 6589             
  5F6F  cd8639         CALL 3986             
  5F72  cd0468         CALL 6804             
  5F75  cd703a         CALL 3A70             
  5F78  cd2a67         CALL 672A             
  5F7B  c31f52         JP 521F               

L05_5F7E:      ; vient de 05:5E4F
  5F7E  f1             POP AF                
  5F7F  213c00         LD HL,003C            
  5F82  cd2d22         CALL 222D             
  5F85  cbbc           RES 7,H               
  5F87  22dfc9         LD (C9DF),HL          
  5F8A  cd4865         CALL 6548             
  5F8D  c21660         JP NZ,6016            
  5F90  cd8354         CALL 5483             
  5F93  3ac6c0         LD A,(C0C6)           ; _OP6+6
  5F96  32b7c0         LD (C0B7),A           ; _OP5EXPL
L05_5F99:      ; vient de 05:5FB2, 05:6013
  5F99  21b7c0         LD HL,C0B7            ; adresse de _OP5EXPL
  5F9C  3ac5c0         LD A,(C0C5)           ; _OP6+5
  5F9F  3c             INC A                 
  5FA0  be             CP (HL)               
  5FA1  ca1660         JP Z,6016             
  5FA4  d2cc60         JP NC,60CC            
  5FA7  35             DEC (HL)              
  5FA8  7e             LD A,(HL)             
  5FA9  23             INC HL                
  5FAA  3d             DEC A                 
  5FAB  77             LD (HL),A             
  5FAC  cdeb69         CALL 69EB             
  5FAF  cd5b14         CALL 145B             
  5FB2  28e5           JR Z,5F99             
  5FB4  cd9c22         CALL 229C             
  5FB7  cd8965         CALL 6589             
  5FBA  cd7e10         CALL 107E             ; _OP1TOOP4
  5FBD  cddb21         CALL 21DB             
  5FC0  ef             RST 28                
  5FC1  cd4414         CALL 1444             
  5FC4  cdd621         CALL 21D6             
  5FC7  ef             RST 28                
  5FC8  cdeb56         CALL 56EB             
  5FCB  cd7a69         CALL 697A             
  5FCE  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
  5FD1  3c             INC A                 
  5FD2  32c2c0         LD (C0C2),A           ; _OP6EXPL
L05_5FD5:      ; vient de 05:5FDE
  5FD5  cdce65         CALL 65CE             
  5FD8  cd0d6a         CALL 6A0D             
  5FDB  cda456         CALL 56A4             
  5FDE  30f5           JR NC,5FD5            
  5FE0  cd1065         CALL 6510             
  5FE3  cd2e65         CALL 652E             
L05_5FE6:      ; vient de 05:600E
  5FE6  cdeb0f         CALL 0FEB             
  5FE9  cd4365         CALL 6543             
L05_5FEC:      ; vient de 05:5FF2
  5FEC  cd1e5e         CALL 5E1E             
  5FEF  cda456         CALL 56A4             
  5FF2  30f8           JR NC,5FEC            
  5FF4  cd8d68         CALL 688D             
  5FF7  cd763a         CALL 3A76             
  5FFA  cdff68         CALL 68FF             
  5FFD  cd4365         CALL 6543             
L05_6000:      ; vient de 05:6009
  6000  cde569         CALL 69E5             
  6003  cd345e         CALL 5E34             
  6006  cda456         CALL 56A4             
  6009  30f5           JR NC,6000            
  600B  cd9156         CALL 5691             
  600E  30d6           JR NC,5FE6            
  6010  cd1065         CALL 6510             
  6013  c3995f         JP 5F99               

L05_6016:      ; vient de 05:5F8D, 05:5FA1
  6016  cd3865         CALL 6538             
L05_6019:      ; vient de 05:6025, 05:607C, 05:6092
  6019  cda456         CALL 56A4             
  601C  dacc60         JP C,60CC             
  601F  cd8e65         CALL 658E             
  6022  cd6514         CALL 1465             
  6025  28f2           JR Z,6019             
  6027  cdff68         CALL 68FF             
  602A  cd2e3a         CALL 3A2E             
  602D  cd1c12         CALL 121C             ; _OP2SET0
  6030  cd2567         CALL 6725             
  6033  cdaa10         CALL 10AA             ; _OP1TOOP3
  6036  cdf867         CALL 67F8             
  6039  cd763a         CALL 3A76             
  603C  cdd439         CALL 39D4             
  603F  cd7169         CALL 6971             
  6042  cd3365         CALL 6533             
L05_6045:      ; vient de 05:6051
  6045  cd4a66         CALL 664A             
  6048  cdc360         CALL 60C3             
  604B  cd8a66         CALL 668A             
  604E  cd9656         CALL 5696             
  6051  30f2           JR NC,6045            
  6053  cd7a68         CALL 687A             
  6056  cd8e3d         CALL 3D8E             
  6059  cd6d69         CALL 696D             
  605C  cd2a65         CALL 652A             
  605F  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  6062  3c             INC A                 
  6063  21bcc0         LD HL,C0BC            ; adresse de _OP5+7
  6066  77             LD (HL),A             
  6067  3ac6c0         LD A,(C0C6)           ; _OP6+6
  606A  be             CP (HL)               
  606B  3001           JR NC,606E            
  606D  77             LD (HL),A             
L05_606E:      ; vient de 05:606B, 05:6077
  606E  cdc060         CALL 60C0             
  6071  cd7267         CALL 6772             
  6074  cd8c56         CALL 568C             
  6077  30f5           JR NC,606E            
  6079  cd4865         CALL 6548             
  607C  209b           JR NZ,6019            
  607E  cd1065         CALL 6510             
  6081  cd2365         CALL 6523             
L05_6084:      ; vient de 05:608D
  6084  cdc060         CALL 60C0             
  6087  cd7267         CALL 6772             
  608A  cd9156         CALL 5691             
  608D  30f5           JR NC,6084            
  608F  cd1065         CALL 6510             
  6092  c31960         JP 6019               

L05_6095:      ; vient de 05:632F, 05:6363
  6095  cda369         CALL 69A3             
  6098  cdd439         CALL 39D4             
L05_609B:      ; vient de 05:5E27, 05:6297, 05:6417
  609B  cd9c22         CALL 229C             
  609E  cd4a66         CALL 664A             
L05_60A1:      ; vient de 05:60C9
  60A1  cd223a         CALL 3A22             
  60A4  c9             RET                   

L05_60A5:      ; vient de 05:62A0, 05:6338, 05:636C
  60A5  cd7d11         CALL 117D             ; _OP2TOOP3
  60A8  cd9a69         CALL 699A             
  60AB  cd703a         CALL 3A70             
  60AE  cd103a         CALL 3A10             
  60B1  c38a66         JP 668A               

L05_60B4:      ; vient de 05:628E, 05:6322, 05:635D
  60B4  cd7d11         CALL 117D             ; _OP2TOOP3
  60B7  cd4a66         CALL 664A             
  60BA  cd703a         CALL 3A70             
  60BD  c3305e         JP 5E30               

L05_60C0:      ; vient de 05:606E, 05:6084
  60C0  cd1d66         CALL 661D             
L05_60C3:      ; 7 références
  60C3  cd9c22         CALL 229C             
  60C6  cd9a69         CALL 699A             
  60C9  c3a160         JP 60A1               

L05_60CC:      ; vient de 05:5FA4, 05:601C
  60CC  cd3f65         CALL 653F             
L05_60CF:      ; vient de 05:60DD
  60CF  cd4c56         CALL 564C             
  60D2  3006           JR NC,60DA            
  60D4  cd4d65         CALL 654D             
  60D7  cd1c6a         CALL 6A1C             
L05_60DA:      ; vient de 05:60D2
  60DA  cdae56         CALL 56AE             
  60DD  30f0           JR NC,60CF            
  60DF  cdf155         CALL 55F1             
  60E2  e5             PUSH HL               
  60E3  3ac6c0         LD A,(C0C6)           ; _OP6+6
  60E6  32bcc0         LD (C0BC),A           ; _OP5+7
  60E9  cdeb0f         CALL 0FEB             
  60EC  cd1d69         CALL 691D             
L05_60EF:      ; vient de 05:6158
  60EF  3abcc0         LD A,(C0BC)           ; _OP5+7
  60F2  21c5c0         LD HL,C0C5            ; adresse de _OP6+5
  60F5  be             CP (HL)               
  60F6  dab163         JP C,63B1             
  60F9  cd3b57         CALL 573B             
  60FC  cd2117         CALL 1721             
L05_60FF:      ; vient de 05:6380, 05:639A, 05:63AE
  60FF  3abcc0         LD A,(C0BC)           ; _OP5+7
  6102  3c             INC A                 
  6103  32b6c0         LD (C0B6),A           ; _OP5EXPM
L05_6106:      ; vient de 05:6132
  6106  21b6c0         LD HL,C0B6            ; adresse de _OP5EXPM
  6109  35             DEC (HL)              
  610A  3ac5c0         LD A,(C0C5)           ; _OP6+5
  610D  be             CP (HL)               
  610E  ca3461         JP Z,6134             
  6111  cd5265         CALL 6552             
  6114  cdda50         CALL 50DA             
  6117  cd7e10         CALL 107E             ; _OP1TOOP4
  611A  cd7365         CALL 6573             
  611D  cdda50         CALL 50DA             
  6120  cdeb56         CALL 56EB             
  6123  cd7e10         CALL 107E             ; _OP1TOOP4
  6126  cd7865         CALL 6578             
  6129  cd9010         CALL 1090             ; _OP4TOOP2
  612C  cdda50         CALL 50DA             
  612F  cd5557         CALL 5755             
  6132  20d2           JR NZ,6106            
L05_6134:      ; vient de 05:610E
  6134  21bcc0         LD HL,C0BC            ; adresse de _OP5+7
  6137  3ab6c0         LD A,(C0B6)           ; _OP5EXPM
  613A  be             CP (HL)               
  613B  201d           JR NZ,615A            
  613D  cd5865         CALL 6558             
  6140  cd9c22         CALL 229C             
  6143  cd2168         CALL 6821             
  6146  cd163a         CALL 3A16             
  6149  cdf469         CALL 69F4             
  614C  cd4865         CALL 6548             
  614F  ccda66         CALL Z,66DA           
  6152  3abbc0         LD A,(C0BB)           ; _OP5+6
  6155  32bcc0         LD (C0BC),A           ; _OP5+7
  6158  1895           JR 60EF               

L05_615A:      ; vient de 05:613B
  615A  e1             POP HL                
  615B  7c             LD A,H                
  615C  b5             OR L                  
  615D  cafd0e         JP Z,0EFD             
  6160  2b             DEC HL                
  6161  e5             PUSH HL               
  6162  cde655         CALL 55E6             
  6165  caef61         JP Z,61EF             
  6168  cd5865         CALL 6558             
  616B  cdff68         CALL 68FF             
  616E  cd4566         CALL 6645             
  6171  cd9c22         CALL 229C             
  6174  cd5466         CALL 6654             
  6177  cd1c12         CALL 121C             ; _OP2SET0
  617A  cd223a         CALL 3A22             
  617D  cd5b14         CALL 145B             
  6180  ca0462         JP Z,6204             
  6183  cd9c22         CALL 229C             
  6186  cd5d65         CALL 655D             
  6189  cd9c22         CALL 229C             
  618C  cdf867         CALL 67F8             
  618F  cd103a         CALL 3A10             
  6192  cdda11         CALL 11DA             ; _OP3SET2
  6195  cd763a         CALL 3A76             
  6198  cd7169         CALL 6971             
  619B  cd1c3a         CALL 3A1C             
  619E  cd9c22         CALL 229C             
  61A1  cd2223         CALL 2322             
  61A4  cd163a         CALL 3A16             
  61A7  cd3b22         CALL 223B             
  61AA  cd3622         CALL 2236             
  61AD  cd3a3a         CALL 3A3A             
  61B0  cdc221         CALL 21C2             
  61B3  cdc721         CALL 21C7             
  61B6  cd3469         CALL 6934             
  61B9  cd8668         CALL 6886             
  61BC  ef             RST 28                
  61BD  cd7e10         CALL 107E             ; _OP1TOOP4
  61C0  cd7a68         CALL 687A             
  61C3  cd3468         CALL 6834             
  61C6  ef             RST 28                
  61C7  cdeb56         CALL 56EB             
  61CA  cddf15         CALL 15DF             
  61CD  f5             PUSH AF               
  61CE  cd4568         CALL 6845             
  61D1  f1             POP AF                
  61D2  c48639         CALL NZ,3986          
  61D5  cd9c22         CALL 229C             
  61D8  cd9a69         CALL 699A             
  61DB  cd163a         CALL 3A16             
  61DE  cd283a         CALL 3A28             
  61E1  cd8639         CALL 3986             
  61E4  cd9c22         CALL 229C             
  61E7  cdf867         CALL 67F8             
  61EA  cd163a         CALL 3A16             
  61ED  1812           JR 6201               

L05_61EF:      ; vient de 05:6165
  61EF  cd5466         CALL 6654             
  61F2  cdaa10         CALL 10AA             ; _OP1TOOP3
  61F5  cd4066         CALL 6640             
  61F8  cda210         CALL 10A2             ; _OP3TOOP2
  61FB  cdda50         CALL 50DA             
  61FE  cd1c12         CALL 121C             ; _OP2SET0
L05_6201:      ; vient de 05:61ED
  6201  cdff68         CALL 68FF             
L05_6204:      ; vient de 05:6180
  6204  cd3865         CALL 6538             
L05_6207:      ; vient de 05:6219
  6207  cd4d65         CALL 654D             
  620A  cd9c22         CALL 229C             
  620D  cdf867         CALL 67F8             
  6210  cd103a         CALL 3A10             
  6213  cddf66         CALL 66DF             
  6216  cda956         CALL 56A9             
  6219  30ec           JR NC,6207            
  621B  cdf867         CALL 67F8             
  621E  cd9c22         CALL 229C             
  6221  cd2168         CALL 6821             
  6224  cd163a         CALL 3A16             
  6227  cd1d69         CALL 691D             
  622A  e1             POP HL                
  622B  2b             DEC HL                
  622C  e5             PUSH HL               
  622D  21b9c0         LD HL,C0B9            ; adresse de _OP5+4
  6230  34             INC (HL)              
  6231  3ab6c0         LD A,(C0B6)           ; _OP5EXPM
  6234  32c2c0         LD (C0C2),A           ; _OP6EXPL
L05_6237:      ; vient de 05:62A6
  6237  cda956         CALL 56A9             
  623A  386f           JR C,62AB             
  623C  cd7d65         CALL 657D             
  623F  cd2e3a         CALL 3A2E             
  6242  cdaa10         CALL 10AA             ; _OP1TOOP3
  6245  cd8e65         CALL 658E             
  6248  cda210         CALL 10A2             ; _OP3TOOP2
  624B  cd2e3a         CALL 3A2E             
  624E  cd7a69         CALL 697A             
  6251  cdaa10         CALL 10AA             ; _OP1TOOP3
  6254  cd7d65         CALL 657D             
  6257  cd763a         CALL 3A76             
  625A  cd356a         CALL 6A35             
  625D  cd9768         CALL 6897             
  6260  cd1c12         CALL 121C             ; _OP2SET0
  6263  cde966         CALL 66E9             
  6266  cd8e65         CALL 658E             
  6269  cd9268         CALL 6892             
  626C  cda439         CALL 39A4             ; _FPDIV
  626F  cf             RST 08                
  6270  cd2112         CALL 1221             ; _OP1SET0
  6273  cd2567         CALL 6725             
  6276  cd3365         CALL 6533             
L05_6279:      ; vient de 05:62A9
  6279  cdbe65         CALL 65BE             
  627C  cd7169         CALL 6971             
  627F  cd2e6a         CALL 6A2E             
  6282  cdd439         CALL 39D4             
  6285  cdc360         CALL 60C3             
  6288  cd9c22         CALL 229C             
  628B  cd8e65         CALL 658E             
  628E  cdb460         CALL 60B4             
  6291  cd0867         CALL 6708             
  6294  cd2e6a         CALL 6A2E             
  6297  cd9b60         CALL 609B             
  629A  cd9c22         CALL 229C             
  629D  cd8e65         CALL 658E             
  62A0  cda560         CALL 60A5             
  62A3  cd9656         CALL 5696             
  62A6  da3762         JP C,6237             
  62A9  18ce           JR 6279               

L05_62AB:      ; vient de 05:623A
  62AB  cd5865         CALL 6558             
  62AE  cdff68         CALL 68FF             
  62B1  cd6514         CALL 1465             
  62B4  283f           JR Z,62F5             
  62B6  cd2e3a         CALL 3A2E             
  62B9  cd1c12         CALL 121C             ; _OP2SET0
  62BC  cdda66         CALL 66DA             
  62BF  cdaa10         CALL 10AA             ; _OP1TOOP3
  62C2  cdf867         CALL 67F8             
  62C5  cd763a         CALL 3A76             
  62C8  cdff68         CALL 68FF             
  62CB  cd4865         CALL 6548             
  62CE  2025           JR NZ,62F5            
  62D0  3abcc0         LD A,(C0BC)           ; _OP5+7
  62D3  21c0c0         LD HL,C0C0            ; adresse de _OP6
  62D6  be             CP (HL)               
  62D7  281c           JR Z,62F5             
  62D9  cdd439         CALL 39D4             
  62DC  cd7169         CALL 6971             
  62DF  3abcc0         LD A,(C0BC)           ; _OP5+7
  62E2  32c1c0         LD (C0C1),A           ; _OP6EXPM
L05_62E5:      ; vient de 05:62F3
  62E5  cd9656         CALL 5696             
  62E8  380b           JR C,62F5             
  62EA  cdc465         CALL 65C4             
  62ED  cdc360         CALL 60C3             
  62F0  cdf166         CALL 66F1             
  62F3  18f0           JR 62E5               

L05_62F5:      ; vient de 05:62B4, 05:62CE, 05:62D7, 05:62E8
  62F5  3ab6c0         LD A,(C0B6)           ; _OP5EXPM
  62F8  32c1c0         LD (C0C1),A           ; _OP6EXPM
L05_62FB:      ; vient de 05:6343, 05:6377
  62FB  cd8c56         CALL 568C             
  62FE  da7a63         JP C,637A             
  6301  cd3f65         CALL 653F             
L05_6304:      ; vient de 05:633E
  6304  cd6266         CALL 6662             
  6307  cd4a22         CALL 224A             
  630A  2ac1c0         LD HL,(C0C1)          ; _OP6EXPM
  630D  7c             LD A,H                
  630E  bd             CP L                  
  630F  f5             PUSH AF               
  6310  cc1c12         CALL Z,121C           ; _OP2SET0
  6313  cd7169         CALL 6971             
  6316  cda369         CALL 69A3             
  6319  cdc360         CALL 60C3             
  631C  cd9c22         CALL 229C             
  631F  cd9365         CALL 6593             
  6322  cdb460         CALL 60B4             
  6325  cdd121         CALL 21D1             
  6328  f1             POP AF                
  6329  cca210         CALL Z,10A2           ; _OP3TOOP2
  632C  cda366         CALL 66A3             
  632F  cd9560         CALL 6095             
  6332  cd9c22         CALL 229C             
  6335  cd9365         CALL 6593             
  6338  cda560         CALL 60A5             
  633B  cd9f56         CALL 569F             
  633E  30c4           JR NC,6304            
  6340  cd4865         CALL 6548             
  6343  20b6           JR NZ,62FB            
  6345  cd3865         CALL 6538             
  6348  cd1065         CALL 6510             
L05_634B:      ; vient de 05:6372
  634B  cd6266         CALL 6662             
  634E  cd7169         CALL 6971             
  6351  cda369         CALL 69A3             
  6354  cdc360         CALL 60C3             
  6357  cd9c22         CALL 229C             
  635A  cd9b65         CALL 659B             
  635D  cdb460         CALL 60B4             
  6360  cda366         CALL 66A3             
  6363  cd9560         CALL 6095             
  6366  cd9c22         CALL 229C             
  6369  cd9b65         CALL 659B             
  636C  cda560         CALL 60A5             
  636F  cda456         CALL 56A4             
  6372  30d7           JR NC,634B            
  6374  cd1065         CALL 6510             
  6377  c3fb62         JP 62FB               

L05_637A:      ; vient de 05:62FE
  637A  cdf867         CALL 67F8             
  637D  cd6514         CALL 1465             
  6380  caff60         JP Z,60FF             
  6383  cd7169         CALL 6971             
  6386  cd3f65         CALL 653F             
L05_6389:      ; vient de 05:6395
  6389  cd0e66         CALL 660E             
  638C  cdc360         CALL 60C3             
  638F  cdb966         CALL 66B9             
  6392  cda956         CALL 56A9             
  6395  30f2           JR NC,6389            
  6397  cd4865         CALL 6548             
  639A  c2ff60         JP NZ,60FF            
  639D  cd3865         CALL 6538             
L05_63A0:      ; vient de 05:63AC
  63A0  cd1166         CALL 6611             
  63A3  cdc360         CALL 60C3             
  63A6  cdbc66         CALL 66BC             
  63A9  cda456         CALL 56A4             
  63AC  30f2           JR NC,63A0            
  63AE  c3ff60         JP 60FF               

L05_63B1:      ; vient de 05:60F6
  63B1  116e00         LD DE,006E            
  63B4  cd0222         CALL 2202             
  63B7  e1             POP HL                
  63B8  cd4865         CALL 6548             
  63BB  c0             RET NZ                
  63BC  e5             PUSH HL               
  63BD  cd1212         CALL 1212             ; _OP4SET0
  63C0  cd3f65         CALL 653F             
L05_63C3:      ; vient de 05:63DD
  63C3  cd2a65         CALL 652A             
L05_63C6:      ; vient de 05:63D8
  63C6  cd4a66         CALL 664A             
  63C9  cdda50         CALL 50DA             
  63CC  cdaa10         CALL 10AA             ; _OP1TOOP3
  63CF  cd5557         CALL 5755             
  63D2  d47510         CALL NC,1075          ; _OP3TOOP4
  63D5  cd9656         CALL 5696             
  63D8  30ec           JR NC,63C6            
  63DA  cdae56         CALL 56AE             
  63DD  30e4           JR NC,63C3            
  63DF  fe01           CP 01                 
  63E1  2804           JR Z,63E7             
  63E3  3aadc0         LD A,(C0AD)           ; _OP4M
  63E6  b7             OR A                  
L05_63E7:      ; vient de 05:63E1
  63E7  ca585c         JP Z,5C58             
  63EA  cd4022         CALL 2240             
  63ED  3ac0c0         LD A,(C0C0)           ; _OP6
L05_63F0:      ; vient de 05:6489
  63F0  32bcc0         LD (C0BC),A           ; _OP5+7
  63F3  3d             DEC A                 
  63F4  32bbc0         LD (C0BB),A           ; _OP5+6
  63F7  cdc711         CALL 11C7             ; _op1set1
  63FA  cd1c12         CALL 121C             ; _OP2SET0
  63FD  cdda66         CALL 66DA             
  6400  3abbc0         LD A,(C0BB)           ; _OP5+6
L05_6403:      ; vient de 05:6480
  6403  32c2c0         LD (C0C2),A           ; _OP6EXPL
  6406  32c1c0         LD (C0C1),A           ; _OP6EXPM
  6409  cdeb0f         CALL 0FEB             
L05_640C:      ; vient de 05:641D
  640C  cd9c22         CALL 229C             
  640F  cd8c56         CALL 568C             
  6412  380b           JR C,641F             
  6414  cd2c66         CALL 662C             
  6417  cd9b60         CALL 609B             
  641A  cd163a         CALL 3A16             
  641D  18ed           JR 640C               

L05_641F:      ; vient de 05:6412
  641F  cdd169         CALL 69D1             
  6422  cd9c22         CALL 229C             
  6425  cd286a         CALL 6A28             
  6428  cd103a         CALL 3A10             
  642B  cd5b14         CALL 145B             
  642E  201d           JR NZ,644D            
  6430  cd8723         CALL 2387             
L05_6433:      ; vient de 05:6448
  6433  cdf115         CALL 15F1             
  6436  cd7e10         CALL 107E             ; _OP1TOOP4
  6439  cd8223         CALL 2382             
  643C  f7             RST 30                
  643D  cd8223         CALL 2382             
  6440  cd1910         CALL 1019             
  6443  cddf10         CALL 10DF             ; _OP4TOOP1
  6446  3802           JR C,644A             
  6448  20e9           JR NZ,6433            
L05_644A:      ; vient de 05:6446
  644A  cd1c12         CALL 121C             ; _OP2SET0
L05_644D:      ; vient de 05:642E
  644D  cd283a         CALL 3A28             
  6450  cdb966         CALL 66B9             
  6453  cdda50         CALL 50DA             
  6456  cd6014         CALL 1460             
  6459  2828           JR Z,6483             
  645B  cd4e57         CALL 574E             
  645E  3802           JR C,6462             
  6460  201a           JR NZ,647C            
L05_6462:      ; vient de 05:645E
  6462  cd3365         CALL 6533             
  6465  cd4022         CALL 2240             
L05_6468:      ; vient de 05:6477
  6468  cd2c66         CALL 662C             
  646B  cd4a23         CALL 234A             
  646E  cd763a         CALL 3A76             
  6471  cd9067         CALL 6790             
  6474  cd8c56         CALL 568C             
  6477  30ef           JR NC,6468            
  6479  cdf321         CALL 21F3             
L05_647C:      ; vient de 05:6460
  647C  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  647F  3d             DEC A                 
  6480  c20364         JP NZ,6403            
L05_6483:      ; vient de 05:6459
  6483  3abcc0         LD A,(C0BC)           ; _OP5+7
  6486  3d             DEC A                 
  6487  fe01           CP 01                 
  6489  c2f063         JP NZ,63F0            
  648C  cdf321         CALL 21F3             
  648F  cd3f65         CALL 653F             
L05_6492:      ; vient de 05:64A8
  6492  cd4c56         CALL 564C             
  6495  300e           JR NC,64A5            
  6497  cd3365         CALL 6533             
L05_649A:      ; vient de 05:64A3
  649A  cd4a66         CALL 664A             
  649D  cd8d66         CALL 668D             
  64A0  cd9656         CALL 5696             
  64A3  30f5           JR NC,649A            
L05_64A5:      ; vient de 05:6495
  64A5  cdae56         CALL 56AE             
  64A8  30e8           JR NC,6492            
  64AA  32bcc0         LD (C0BC),A           ; _OP5+7
L05_64AD:      ; vient de 05:64F0
  64AD  21c6c0         LD HL,C0C6            ; adresse de _OP6+6
  64B0  be             CP (HL)               
  64B1  3801           JR C,64B4             
  64B3  7e             LD A,(HL)             
L05_64B4:      ; vient de 05:64B1
  64B4  32b7c0         LD (C0B7),A           ; _OP5EXPL
  64B7  2b             DEC HL                
  64B8  7e             LD A,(HL)             
  64B9  32c2c0         LD (C0C2),A           ; _OP6EXPL
L05_64BC:      ; vient de 05:64E2
  64BC  cdeb0f         CALL 0FEB             
  64BF  cd2365         CALL 6523             
L05_64C2:      ; vient de 05:64DA
  64C2  cd9c22         CALL 229C             
  64C5  cd5166         CALL 6651             
  64C8  cd9c22         CALL 229C             
  64CB  cd2c66         CALL 662C             
  64CE  cd223a         CALL 3A22             
  64D1  cd163a         CALL 3A16             
  64D4  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
  64D7  cd9956         CALL 5699             
  64DA  30e6           JR NC,64C2            
  64DC  cdbc66         CALL 66BC             
  64DF  cda456         CALL 56A4             
  64E2  30d8           JR NC,64BC            
  64E4  21bcc0         LD HL,C0BC            ; adresse de _OP5+7
  64E7  3ac5c0         LD A,(C0C5)           ; _OP6+5
  64EA  be             CP (HL)               
  64EB  ca585c         JP Z,5C58             
  64EE  35             DEC (HL)              
  64EF  7e             LD A,(HL)             
  64F0  18bb           JR 64AD               

  64F2  db 00h,FFh,FBh,95h,00h,00h,00h,00h,00h,00h   ; nombre 9.5e-1

  64FC  db 00h,FFh,FBh,75h,00h,00h,00h,00h,00h,00h   ; nombre 7.5e-1

  6506  db 80h,FFh,FBh,43h,75h,00h,00h,00h,00h,00h   ; nombre -4.375e-1

L05_6510:      ; 10 références
  6510  f5             PUSH AF               
  6511  cdd436         CALL 36D4             
  6514  f5             PUSH AF               
  6515  e5             PUSH HL               
  6516  cdf836         CALL 36F8             
  6519  cd3a37         CALL 373A             
  651C  e1             POP HL                
  651D  f1             POP AF                
  651E  cdfe36         CALL 36FE             
  6521  f1             POP AF                
  6522  c9             RET                   

L05_6523:      ; vient de 05:509C, 05:6081, 05:64BF
  6523  3ac5c0         LD A,(C0C5)           ; _OP6+5
L05_6526:      ; vient de 05:652C, 05:6531, 05:6536
  6526  32c1c0         LD (C0C1),A           ; _OP6EXPM
  6529  c9             RET                   

L05_652A:      ; 8 références
  652A  3e01           LD A,01               
  652C  18f8           JR 6526               

L05_652E:      ; vient de 05:518E, 05:5B01, 05:5EEE, 05:5FE3
  652E  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
  6531  18f3           JR 6526               

L05_6533:      ; 6 références
  6533  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  6536  18ee           JR 6526               

L05_6538:      ; 7 références
  6538  3ac5c0         LD A,(C0C5)           ; _OP6+5
L05_653B:      ; vient de 05:6541, 05:6546
  653B  32c2c0         LD (C0C2),A           ; _OP6EXPL
  653E  c9             RET                   

L05_653F:      ; 12 références
  653F  3e01           LD A,01               
  6541  18f8           JR 653B               

L05_6543:      ; vient de 05:51C8, 05:5FE9, 05:5FFD
  6543  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
  6546  18f3           JR 653B               

L05_6548:      ; Z si eigVc (vecteurs demandés) : bit 1 de (IY+0) à 0 ; 20 références
  6548  fdcb004e       BIT 1,(IY+0)          ; trigflags
  654C  c9             RET                   

L05_654D:      ; vient de 05:529C, 05:536D, 05:567B, 05:60D4, 05:6207
  654D  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  6550  182f           JR 6581               

L05_6552:      ; vient de 05:52F7, 05:6111
  6552  3ab6c0         LD A,(C0B6)           ; _OP5EXPM
  6555  3d             DEC A                 
  6556  1829           JR 6581               

L05_6558:      ; vient de 05:5316, 05:58FB, 05:613D, 05:6168, 05:62AB
  6558  3abcc0         LD A,(C0BC)           ; _OP5+7
  655B  1824           JR 6581               

L05_655D:      ; vient de 05:5343, 05:5918, 05:6186
  655D  3abbc0         LD A,(C0BB)           ; _OP5+6
  6560  181f           JR 6581               

L05_6562:      ; vient de 05:53B2
  6562  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
  6565  181a           JR 6581               

L05_6567:      ; vient de 05:53D0, 05:5410
  6567  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
  656A  3c             INC A                 
  656B  1814           JR 6581               

L05_656D:      ; vient de 05:541A
  656D  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
  6570  3d             DEC A                 
  6571  180e           JR 6581               

L05_6573:      ; vient de 05:52FB, 05:611A
  6573  3ab6c0         LD A,(C0B6)           ; _OP5EXPM
  6576  1809           JR 6581               

L05_6578:      ; vient de 05:530B, 05:6126
  6578  3ab6c0         LD A,(C0B6)           ; _OP5EXPM
  657B  1819           JR 6596               

L05_657D:      ; vient de 05:623C, 05:6254
  657D  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  6580  3d             DEC A                 
L05_6581:      ; 8 références
  6581  47             LD B,A                
  6582  186f           JR 65F3               

L05_6584:      ; vient de 05:54F3, 05:553E
  6584  3ab5c0         LD A,(C0B5)           ; _OP5
  6587  180d           JR 6596               

L05_6589:      ; vient de 05:5433, 05:5EDC, 05:5F6C, 05:5FB7
  6589  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
  658C  1808           JR 6596               

L05_658E:      ; vient de 05:601F, 05:6245, 05:6266, 05:628B, 05:629D
  658E  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  6591  1803           JR 6596               

L05_6593:      ; vient de 05:631F, 05:6335
  6593  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
L05_6596:      ; vient de 05:657B, 05:6587, 05:658C, 05:6591
  6596  b7             OR A                  
L05_6597:      ; vient de 05:659F
  6597  47             LD B,A                
  6598  3d             DEC A                 
  6599  1859           JR 65F4               

L05_659B:      ; vient de 05:635A, 05:6369
  659B  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  659E  37             SCF                   
  659F  18f6           JR 6597               

L05_65A1:      ; vient de 05:5112, 05:51EF
  65A1  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
  65A4  1821           JR 65C7               

L05_65A6:      ; vient de 05:558A, 05:55B2, 05:5C28
  65A6  3ab5c0         LD A,(C0B5)           ; _OP5
  65A9  181c           JR 65C7               

L05_65AB:      ; vient de 05:5CB4
  65AB  3ab5c0         LD A,(C0B5)           ; _OP5
  65AE  37             SCF                   
  65AF  1817           JR 65C8               

L05_65B1:      ; vient de 05:5583, 05:55A2
  65B1  3ab5c0         LD A,(C0B5)           ; _OP5
  65B4  3c             INC A                 
  65B5  1810           JR 65C7               

L05_65B7:      ; vient de 05:5591
  65B7  3ab5c0         LD A,(C0B5)           ; _OP5
  65BA  3c             INC A                 
  65BB  3c             INC A                 
  65BC  1809           JR 65C7               

L05_65BE:      ; vient de 05:6279
  65BE  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  65C1  3d             DEC A                 
  65C2  1803           JR 65C7               

L05_65C4:      ; vient de 05:62EA
  65C4  3abcc0         LD A,(C0BC)           ; _OP5+7
L05_65C7:      ; vient de 05:65A4, 05:65A9, 05:65B5, 05:65BC, 05:65C2
  65C7  b7             OR A                  
L05_65C8:      ; vient de 05:65AF
  65C8  47             LD B,A                
  65C9  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  65CC  1826           JR 65F4               

L05_65CE:      ; vient de 05:51D0, 05:5246, 05:5E5B, 05:5E76, 05:5FD5
  65CE  3ab8c0         LD A,(C0B8)           ; _OP5M
  65D1  1813           JR 65E6               

L05_65D3:      ; vient de 05:5641
  65D3  b7             OR A                  
  65D4  1801           JR 65D7               

L05_65D6:      ; vient de 05:5C24
  65D6  37             SCF                   
L05_65D7:      ; vient de 05:65D4
  65D7  3ab5c0         LD A,(C0B5)           ; _OP5
  65DA  180b           JR 65E7               

L05_65DC:      ; vient de 05:560C, 05:5638
  65DC  3ab5c0         LD A,(C0B5)           ; _OP5
  65DF  1804           JR 65E5               

L05_65E1:      ; vient de 05:5622
  65E1  3ab5c0         LD A,(C0B5)           ; _OP5
  65E4  3c             INC A                 
L05_65E5:      ; vient de 05:65DF, 05:6607
  65E5  3c             INC A                 
L05_65E6:      ; vient de 05:65D1, 05:660C
  65E6  b7             OR A                  
L05_65E7:      ; vient de 05:65DA, 05:6615
  65E7  4f             LD C,A                
  65E8  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  65EB  47             LD B,A                
  65EC  1807           JR 65F5               

L05_65EE:      ; vient de 05:5711
  65EE  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  65F1  47             LD B,A                
  65F2  04             INC B                 
L05_65F3:      ; vient de 05:6582, 05:6660, 05:666E, 05:6677, 05:6682
  65F3  b7             OR A                  
L05_65F4:      ; vient de 05:6599, 05:65CC
  65F4  4f             LD C,A                
L05_65F5:      ; vient de 05:65EC, 05:664F
  65F5  3808           JR C,65FF             
L05_65F7:      ; vient de 05:6625, 05:663E, 05:6658, 05:6667
  65F7  cdf836         CALL 36F8             
L05_65FA:      ; vient de 05:6602
  65FA  eb             EX DE,HL              
  65FB  cdf236         CALL 36F2             
  65FE  c9             RET                   

L05_65FF:      ; vient de 05:5D33, 05:5D7C, 05:65F5
  65FF  cdd436         CALL 36D4             
  6602  18f6           JR 65FA               

L05_6604:      ; vient de 05:570B
  6604  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  6607  18dc           JR 65E5               

L05_6609:      ; vient de 05:5764, 05:5A53, 05:5A76, 05:5A84, 05:5ABE
  6609  3abbc0         LD A,(C0BB)           ; _OP5+6
  660C  18d8           JR 65E6               

L05_660E:      ; 7 références
  660E  b7             OR A                  
  660F  1801           JR 6612               

L05_6611:      ; vient de 05:63A0
  6611  37             SCF                   
L05_6612:      ; vient de 05:660F
  6612  3abcc0         LD A,(C0BC)           ; _OP5+7
  6615  18d0           JR 65E7               

L05_6617:      ; vient de 05:5E04
  6617  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  661A  3c             INC A                 
  661B  1803           JR 6620               

L05_661D:      ; 11 références
  661D  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
L05_6620:      ; vient de 05:661B, 05:662A, 05:662F, 05:6634
  6620  4f             LD C,A                
  6621  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  6624  47             LD B,A                
  6625  18d0           JR 65F7               

L05_6627:      ; vient de 05:5132, 05:5213
  6627  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
  662A  18f4           JR 6620               

L05_662C:      ; vient de 05:56F9, 05:575B, 05:6414, 05:6468, 05:64CB
  662C  3abcc0         LD A,(C0BC)           ; _OP5+7
  662F  18ef           JR 6620               

L05_6631:      ; vient de 05:595E, 05:5AD1
  6631  3abbc0         LD A,(C0BB)           ; _OP5+6
  6634  18ea           JR 6620               

L05_6636:      ; vient de 05:5856
  6636  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
L05_6639:      ; vient de 05:6643, 05:6648
  6639  4f             LD C,A                
  663A  3abbc0         LD A,(C0BB)           ; _OP5+6
  663D  47             LD B,A                
  663E  18b7           JR 65F7               

L05_6640:      ; vient de 05:537B, 05:61F5
  6640  3abac0         LD A,(C0BA)           ; _OP5+5
  6643  18f4           JR 6639               

L05_6645:      ; vient de 05:58E4, 05:616E
  6645  3abcc0         LD A,(C0BC)           ; _OP5+7
  6648  18ef           JR 6639               

L05_664A:      ; 13 références
  664A  b7             OR A                  
L05_664B:      ; vient de 05:6652
  664B  ed4bc1c0       LD BC,(C0C1)          ; _OP6EXPM
  664F  18a4           JR 65F5               

L05_6651:      ; vient de 05:525E, 05:5C6B, 05:5CB8, 05:64C5
  6651  37             SCF                   
  6652  18f7           JR 664B               

L05_6654:      ; vient de 05:5339, 05:5816, 05:6174, 05:61EF
  6654  ed4bbbc0       LD BC,(C0BB)          ; _OP5+6
  6658  189d           JR 65F7               

L05_665A:      ; vient de 05:54E2
  665A  3ab5c0         LD A,(C0B5)           ; _OP5
  665D  47             LD B,A                
  665E  04             INC B                 
  665F  3d             DEC A                 
  6660  1891           JR 65F3               

L05_6662:      ; vient de 05:6304, 05:634B
  6662  ed4bc1c0       LD BC,(C0C1)          ; _OP6EXPM
  6666  0d             DEC C                 
  6667  188e           JR 65F7               

L05_6669:      ; vient de 05:53FE
  6669  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
  666C  47             LD B,A                
  666D  3c             INC A                 
  666E  1883           JR 65F3               

L05_6670:      ; vient de 05:53F8
  6670  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
  6673  c602           ADD A,02              
  6675  47             LD B,A                
  6676  3d             DEC A                 
  6677  c3f365         JP 65F3               

L05_667A:      ; vient de 05:54ED
  667A  3ab5c0         LD A,(C0B5)           ; _OP5
  667D  c602           ADD A,02              
  667F  47             LD B,A                
  6680  d603           SUB 03                
  6682  c3f365         JP 65F3               

L05_6685:      ; vient de 05:5647
  6685  3ab5c0         LD A,(C0B5)           ; _OP5
  6688  183e           JR 66C8               

L05_668A:      ; 7 références
  668A  b7             OR A                  
  668B  1801           JR 668E               

L05_668D:      ; 6 références
  668D  37             SCF                   
L05_668E:      ; vient de 05:668B
  668E  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  6691  1836           JR 66C9               

L05_6693:      ; vient de 05:51DE
  6693  3ab8c0         LD A,(C0B8)           ; _OP5M
  6696  1830           JR 66C8               

L05_6698:      ; vient de 05:5249, 05:5275
  6698  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
  669B  37             SCF                   
  669C  182b           JR 66C9               

L05_669E:      ; vient de 05:545B
  669E  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  66A1  1823           JR 66C6               

L05_66A3:      ; vient de 05:632C, 05:6360
  66A3  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  66A6  181f           JR 66C7               

L05_66A8:      ; vient de 05:563E
  66A8  3ab5c0         LD A,(C0B5)           ; _OP5
  66AB  1804           JR 66B1               

L05_66AD:      ; vient de 05:562E
  66AD  3ab5c0         LD A,(C0B5)           ; _OP5
  66B0  3c             INC A                 
L05_66B1:      ; vient de 05:66AB
  66B1  3c             INC A                 
  66B2  1814           JR 66C8               

L05_66B4:      ; vient de 05:56C9, 05:5798
  66B4  3abbc0         LD A,(C0BB)           ; _OP5+6
  66B7  180f           JR 66C8               

L05_66B9:      ; 6 références
  66B9  b7             OR A                  
  66BA  1801           JR 66BD               

L05_66BC:      ; vient de 05:63A6, 05:64DC
  66BC  37             SCF                   
L05_66BD:      ; vient de 05:66BA
  66BD  3abcc0         LD A,(C0BC)           ; _OP5+7
  66C0  1807           JR 66C9               

L05_66C2:      ; vient de 05:5458
  66C2  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  66C5  3d             DEC A                 
L05_66C6:      ; vient de 05:66A1
  66C6  3d             DEC A                 
L05_66C7:      ; vient de 05:66A6
  66C7  3d             DEC A                 
L05_66C8:      ; vient de 05:6688, 05:6696, 05:66B2, 05:66B7
  66C8  b7             OR A                  
L05_66C9:      ; vient de 05:6691, 05:669C, 05:66C0
  66C9  4f             LD C,A                
  66CA  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  66CD  1861           JR 6730               

  66CF  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  66D2  37             SCF                   
  66D3  1819           JR 66EE               

L05_66D5:      ; vient de 00:353C
  66D5  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  66D8  1813           JR 66ED               

L05_66DA:      ; 7 références
  66DA  3abcc0         LD A,(C0BC)           ; _OP5+7
  66DD  180e           JR 66ED               

L05_66DF:      ; vient de 05:5376, 05:6213
  66DF  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  66E2  1809           JR 66ED               

L05_66E4:      ; vient de 05:57D2, 05:58F8, 05:5924
  66E4  3abbc0         LD A,(C0BB)           ; _OP5+6
  66E7  1804           JR 66ED               

L05_66E9:      ; vient de 05:6263
  66E9  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  66EC  3d             DEC A                 
L05_66ED:      ; vient de 05:66D8, 05:66DD, 05:66E2, 05:66E7
  66ED  b7             OR A                  
L05_66EE:      ; vient de 05:66D3
  66EE  4f             LD C,A                
  66EF  183f           JR 6730               

L05_66F1:      ; vient de 05:62F0
  66F1  3abcc0         LD A,(C0BC)           ; _OP5+7
  66F4  1822           JR 6718               

L05_66F6:      ; vient de 05:511E
  66F6  b7             OR A                  
  66F7  1804           JR 66FD               

L05_66F9:      ; vient de 05:55B8
  66F9  b7             OR A                  
  66FA  1807           JR 6703               

L05_66FC:      ; vient de 05:5261
  66FC  37             SCF                   
L05_66FD:      ; vient de 05:66F7
  66FD  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
  6700  1817           JR 6719               

L05_6702:      ; vient de 05:5CBB
  6702  37             SCF                   
L05_6703:      ; vient de 05:66FA
  6703  3ab5c0         LD A,(C0B5)           ; _OP5
  6706  1811           JR 6719               

L05_6708:      ; vient de 05:6291
  6708  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  670B  3d             DEC A                 
  670C  180a           JR 6718               

L05_670E:      ; vient de 05:55A8
  670E  3ab5c0         LD A,(C0B5)           ; _OP5
  6711  1804           JR 6717               

L05_6713:      ; vient de 05:559B
  6713  3ab5c0         LD A,(C0B5)           ; _OP5
  6716  3c             INC A                 
L05_6717:      ; vient de 05:6711
  6717  3c             INC A                 
L05_6718:      ; vient de 05:66F4, 05:670C
  6718  b7             OR A                  
L05_6719:      ; vient de 05:6700, 05:6706
  6719  47             LD B,A                
  671A  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  671D  4f             LD C,A                
  671E  1811           JR 6731               

L05_6720:      ; vient de 05:554A
  6720  3ab5c0         LD A,(C0B5)           ; _OP5
  6723  1808           JR 672D               

L05_6725:      ; vient de 05:6030, 05:6273
  6725  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  6728  1803           JR 672D               

L05_672A:      ; vient de 05:5EE2, 05:5F78
  672A  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
L05_672D:      ; vient de 05:6723, 05:6728
  672D  4f             LD C,A                
  672E  0d             DEC C                 
  672F  b7             OR A                  
L05_6730:      ; vient de 05:66CD, 05:66EF, 05:6754
  6730  47             LD B,A                
L05_6731:      ; vient de 05:5D88, 05:671E, 05:6770
  6731  c5             PUSH BC               
  6732  cdf836         CALL 36F8             
  6735  dcd436         CALL C,36D4           
  6738  f5             PUSH AF               
  6739  e5             PUSH HL               
  673A  cdf616         CALL 16F6             
  673D  f5             PUSH AF               
  673E  c4f10f         CALL NZ,0FF1          
  6741  f1             POP AF                
  6742  cce30f         CALL Z,0FE3           
  6745  d1             POP DE                
  6746  f1             POP AF                
  6747  c1             POP BC                
  6748  cd7835         CALL 3578             
  674B  c9             RET                   

L05_674C:      ; vient de 05:5DEB, 05:5E0B
  674C  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
L05_674F:      ; vient de 05:675A
  674F  4f             LD C,A                
  6750  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  6753  37             SCF                   
  6754  18da           JR 6730               

L05_6756:      ; vient de 05:5E11
  6756  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  6759  3c             INC A                 
  675A  18f3           JR 674F               

L05_675C:      ; vient de 05:5930
  675C  3abcc0         LD A,(C0BC)           ; _OP5+7
  675F  1809           JR 676A               

L05_6761:      ; vient de 05:5A66, 05:5AA5
  6761  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  6764  3c             INC A                 
  6765  1803           JR 676A               

L05_6767:      ; vient de 05:5AD7
  6767  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
L05_676A:      ; vient de 05:675F, 05:6765
  676A  47             LD B,A                
  676B  3abbc0         LD A,(C0BB)           ; _OP5+6
L05_676E:      ; vient de 05:6783, 05:6797, 05:67A0
  676E  4f             LD C,A                
  676F  b7             OR A                  
  6770  18bf           JR 6731               

L05_6772:      ; vient de 05:50C1, 05:5147, 05:5D6E, 05:6071, 05:6087
  6772  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  6775  1808           JR 677F               

L05_6777:      ; vient de 05:5861
  6777  3abcc0         LD A,(C0BC)           ; _OP5+7
  677A  1803           JR 677F               

L05_677C:      ; vient de 05:5867
  677C  3abbc0         LD A,(C0BB)           ; _OP5+6
L05_677F:      ; vient de 05:6775, 05:677A
  677F  47             LD B,A                
  6780  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  6783  18e9           JR 676E               

L05_6785:      ; vient de 05:592A
  6785  3abbc0         LD A,(C0BB)           ; _OP5+6
  6788  1809           JR 6793               

L05_678A:      ; vient de 05:5A7F, 05:5AAB, 05:5BC2
  678A  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  678D  3c             INC A                 
  678E  1803           JR 6793               

L05_6790:      ; vient de 05:5761, 05:6471
  6790  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
L05_6793:      ; vient de 05:6788, 05:678E
  6793  47             LD B,A                
  6794  3abcc0         LD A,(C0BC)           ; _OP5+7
  6797  18d5           JR 676E               

L05_6799:      ; vient de 05:513E, 05:5217
  6799  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  679C  47             LD B,A                
  679D  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
  67A0  18cc           JR 676E               

L05_67A2:      ; vient de 05:56FC
  67A2  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
L05_67A5:      ; vient de 05:67B5, 05:67BA, 05:67BF
  67A5  4f             LD C,A                
  67A6  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
L05_67A9:      ; vient de 05:67DB, 05:67E2, 05:67EC
  67A9  47             LD B,A                
L05_67AA:      ; vient de 05:67C6, 05:67CC, 05:67D2
  67AA  cdf836         CALL 36F8             
  67AD  eb             EX DE,HL              
  67AE  cd6635         CALL 3566             
  67B1  c9             RET                   

L05_67B2:      ; vient de 05:5767
  67B2  3abcc0         LD A,(C0BC)           ; _OP5+7
  67B5  18ee           JR 67A5               

L05_67B7:      ; vient de 05:5618
  67B7  3ab5c0         LD A,(C0B5)           ; _OP5
  67BA  18e9           JR 67A5               

L05_67BC:      ; vient de 05:5AB1
  67BC  3abbc0         LD A,(C0BB)           ; _OP5+6
  67BF  18e4           JR 67A5               

L05_67C1:      ; vient de 05:533C, 05:590F
  67C1  2abbc0         LD HL,(C0BB)          ; _OP5+6
  67C4  45             LD B,L                
  67C5  4c             LD C,H                
  67C6  18e2           JR 67AA               

  67C8  ed4bbac0       LD BC,(C0BA)          ; _OP5+5
  67CC  18dc           JR 67AA               

L05_67CE:      ; vient de 05:537E, 05:58E7, 05:58F2, 05:5901
  67CE  ed4bbbc0       LD BC,(C0BB)          ; _OP5+6
  67D2  18d6           JR 67AA               

L05_67D4:      ; vient de 05:5859
  67D4  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  67D7  4f             LD C,A                
  67D8  3abcc0         LD A,(C0BC)           ; _OP5+7
  67DB  18cc           JR 67A9               

L05_67DD:      ; vient de 05:53F1
  67DD  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
  67E0  4f             LD C,A                
  67E1  3c             INC A                 
  67E2  18c5           JR 67A9               

L05_67E4:      ; vient de 05:5191
  67E4  3ab7c0         LD A,(C0B7)           ; _OP5EXPL
  67E7  3d             DEC A                 
  67E8  4f             LD C,A                
  67E9  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  67EC  18bb           JR 67A9               

L05_67EE:      ; 20 références
  67EE  1194c0         LD DE,C094            ; adresse de _OP2
  67F1  180b           JR 67FE               

L05_67F3:      ; vient de 05:6F23
  67F3  11c0c0         LD DE,C0C0            ; adresse de _OP6
  67F6  1806           JR 67FE               

L05_67F8:      ; 9 références
  67F8  cd4f68         CALL 684F             
L05_67FB:      ; 31 références
  67FB  1189c0         LD DE,C089            ; adresse de _OP1
L05_67FE:      ; vient de 00:2D44, 05:67F1, 05:67F6
  67FE  2adfc9         LD HL,(C9DF)          
  6801  c37e23         JP 237E               

L05_6804:      ; vient de 00:2D56, 05:5F72
  6804  119fc0         LD DE,C09F            ; adresse de _OP3
  6807  1808           JR 6811               

L05_6809:      ; 17 références
  6809  1194c0         LD DE,C094            ; adresse de _OP2
  680C  1803           JR 6811               

L05_680E:      ; 14 références
  680E  1189c0         LD DE,C089            ; adresse de _OP1
L05_6811:      ; vient de 05:6807, 05:680C
  6811  2adfc9         LD HL,(C9DF)          
  6814  c38d23         JP 238D               

L05_6817:      ; vient de 05:5F09, 05:5F44
  6817  119fc0         LD DE,C09F            ; adresse de _OP3
  681A  180b           JR 6827               

L05_681C:      ; 27 références
  681C  1194c0         LD DE,C094            ; adresse de _OP2
  681F  1806           JR 6827               

L05_6821:      ; vient de 05:6143, 05:6221
  6821  cd0968         CALL 6809             
L05_6824:      ; 20 références
  6824  1189c0         LD DE,C089            ; adresse de _OP1
L05_6827:      ; vient de 05:681A, 05:681F
  6827  0e28           LD C,28               
L05_6829:      ; 7 références
  6829  2adfc9         LD HL,(C9DF)          
  682C  c35c23         JP 235C               

L05_682F:      ; vient de 00:2D50, 05:5E79, 05:5F63
  682F  119fc0         LD DE,C09F            ; adresse de _OP3
  6832  1808           JR 683C               

L05_6834:      ; 24 références
  6834  1194c0         LD DE,C094            ; adresse de _OP2
  6837  1803           JR 683C               

L05_6839:      ; 17 références
  6839  1189c0         LD DE,C089            ; adresse de _OP1
L05_683C:      ; vient de 05:6832, 05:6837
  683C  0e32           LD C,32               
  683E  18e9           JR 6829               

L05_6840:      ; 29 références
  6840  1194c0         LD DE,C094            ; adresse de _OP2
  6843  1806           JR 684B               

L05_6845:      ; vient de 05:61CE
  6845  cd3468         CALL 6834             
L05_6848:      ; inter : interpolation ; 31 références
  6848  1189c0         LD DE,C089            ; adresse de _OP1
L05_684B:      ; vient de 05:6843
  684B  0e3c           LD C,3C               
  684D  18da           JR 6829               

L05_684F:      ; 16 références
  684F  1194c0         LD DE,C094            ; adresse de _OP2
  6852  1803           JR 6857               

L05_6854:      ; 15 références
  6854  1189c0         LD DE,C089            ; adresse de _OP1
L05_6857:      ; vient de 00:2D4A, 05:6852
  6857  2adfc9         LD HL,(C9DF)          
  685A  c35a23         JP 235A               

L05_685D:      ; 23 références
  685D  1194c0         LD DE,C094            ; adresse de _OP2
  6860  1803           JR 6865               

L05_6862:      ; 24 références
  6862  1189c0         LD DE,C089            ; adresse de _OP1
L05_6865:      ; vient de 05:6860
  6865  0e46           LD C,46               
  6867  18c0           JR 6829               

L05_6869:      ; 9 références
  6869  1194c0         LD DE,C094            ; adresse de _OP2
  686C  1803           JR 6871               

L05_686E:      ; 12 références
  686E  1189c0         LD DE,C089            ; adresse de _OP1
L05_6871:      ; vient de 05:686C
  6871  0e50           LD C,50               
  6873  18b4           JR 6829               

L05_6875:      ; 12 références
  6875  1194c0         LD DE,C094            ; adresse de _OP2
  6878  1803           JR 687D               

L05_687A:      ; 10 références
  687A  1189c0         LD DE,C089            ; adresse de _OP1
L05_687D:      ; vient de 05:6878
  687D  0e5a           LD C,5A               
  687F  18a8           JR 6829               

L05_6881:      ; 9 références
  6881  1189c0         LD DE,C089            ; adresse de _OP1
  6884  1803           JR 6889               

L05_6886:      ; 7 références
  6886  1194c0         LD DE,C094            ; adresse de _OP2
L05_6889:      ; vient de 05:6884, 05:69A0
  6889  0e64           LD C,64               
  688B  189c           JR 6829               

L05_688D:      ; vient de 05:5FF4
  688D  119fc0         LD DE,C09F            ; adresse de _OP3
  6890  1808           JR 689A               

L05_6892:      ; 6 références
  6892  1194c0         LD DE,C094            ; adresse de _OP2
  6895  1803           JR 689A               

L05_6897:      ; 10 références
  6897  1189c0         LD DE,C089            ; adresse de _OP1
L05_689A:      ; vient de 05:6890, 05:6895, 05:6DA0
  689A  0e6e           LD C,6E               
L05_689C:      ; 9 références
  689C  188b           JR 6829               

L05_689E:      ; vient de 05:425F, 05:5964, 05:5A5D, 05:6CEC, 05:7004
  689E  1194c0         LD DE,C094            ; adresse de _OP2
  68A1  1803           JR 68A6               

L05_68A3:      ; 7 références
  68A3  1189c0         LD DE,C089            ; adresse de _OP1
L05_68A6:      ; vient de 05:68A1
  68A6  0e78           LD C,78               
  68A8  18f2           JR 689C               

L05_68AA:      ; vient de 05:42F2, 05:596E, 05:597E, 05:5A73
  68AA  1194c0         LD DE,C094            ; adresse de _OP2
  68AD  1803           JR 68B2               

L05_68AF:      ; 10 références
  68AF  1189c0         LD DE,C089            ; adresse de _OP1
L05_68B2:      ; vient de 05:68AD
  68B2  0e82           LD C,82               
  68B4  18e6           JR 689C               

L05_68B6:      ; 15 références
  68B6  1194c0         LD DE,C094            ; adresse de _OP2
  68B9  1803           JR 68BE               

L05_68BB:      ; 8 références
  68BB  1189c0         LD DE,C089            ; adresse de _OP1
L05_68BE:      ; vient de 05:68B9
  68BE  0e8c           LD C,8C               
  68C0  18da           JR 689C               

L05_68C2:      ; vient de 05:41A9, 05:41CA, 05:41D6, 05:6E32
  68C2  1189c0         LD DE,C089            ; adresse de _OP1
  68C5  0e96           LD C,96               
  68C7  18d3           JR 689C               

L05_68C9:      ; 6 références
  68C9  1189c0         LD DE,C089            ; adresse de _OP1
  68CC  0eaa           LD C,AA               
  68CE  18cc           JR 689C               

L05_68D0:      ; vient de 05:4364
  68D0  1189c0         LD DE,C089            ; adresse de _OP1
  68D3  0eb4           LD C,B4               
  68D5  18c5           JR 689C               

  68D7  1189c0         LD DE,C089            ; adresse de _OP1
  68DA  0ebe           LD C,BE               
  68DC  18be           JR 689C               

  68DE  1189c0         LD DE,C089            ; adresse de _OP1
  68E1  0ec8           LD C,C8               
  68E3  18b7           JR 689C               

L05_68E5:      ; 6 références
  68E5  1189c0         LD DE,C089            ; adresse de _OP1
L05_68E8:      ; vient de 05:68EF
  68E8  0ea0           LD C,A0               
  68EA  18b0           JR 689C               

L05_68EC:      ; vient de 05:41CD
  68EC  1194c0         LD DE,C094            ; adresse de _OP2
  68EF  18f7           JR 68E8               

L05_68F1:      ; vient de 05:68FF
  68F1  1194c0         LD DE,C094            ; adresse de _OP2
  68F4  1803           JR 68F9               

L05_68F6:      ; 16 références
  68F6  1189c0         LD DE,C089            ; adresse de _OP1
L05_68F9:      ; vient de 05:68F4
  68F9  2adfc9         LD HL,(C9DF)          
  68FC  c3a623         JP 23A6               

L05_68FF:      ; 10 références
  68FF  cdf168         CALL 68F1             
L05_6902:      ; 26 références
  6902  0e14           LD C,14               
L05_6904:      ; 10 références
  6904  1189c0         LD DE,C089            ; adresse de _OP1
L05_6907:      ; vient de 05:6912, 05:6925
  6907  2adfc9         LD HL,(C9DF)          
  690A  c3a823         JP 23A8               

  690D  db 11h,9Fh,C0h

L05_6910:      ; vient de 05:6917
  6910  0e14           LD C,14               
  6912  18f3           JR 6907               

L05_6914:      ; vient de 05:6E24
  6914  11c0c0         LD DE,C0C0            ; adresse de _OP6
  6917  18f7           JR 6910               

L05_6919:      ; 13 références
  6919  0e1e           LD C,1E               
  691B  18e7           JR 6904               

L05_691D:      ; vient de 05:60EC, 05:6227
  691D  cd2769         CALL 6927             
L05_6920:      ; vient de 05:4045, 05:4069, 05:58D0
  6920  0e1e           LD C,1E               
L05_6922:      ; 14 références
  6922  1194c0         LD DE,C094            ; adresse de _OP2
  6925  18e0           JR 6907               

L05_6927:      ; 26 références
  6927  0e28           LD C,28               
  6929  18d9           JR 6904               

L05_692B:      ; vient de 05:5E58
  692B  0e28           LD C,28               
  692D  cd2269         CALL 6922             
L05_6930:      ; 21 références
  6930  0e32           LD C,32               
  6932  18d0           JR 6904               

L05_6934:      ; vient de 05:61B6
  6934  0e32           LD C,32               
  6936  cd2269         CALL 6922             
L05_6939:      ; 21 références
  6939  0e3c           LD C,3C               
  693B  18c7           JR 6904               

L05_693D:      ; 22 références
  693D  0e46           LD C,46               
  693F  18c3           JR 6904               

L05_6941:      ; 13 références
  6941  0e50           LD C,50               
  6943  18bf           JR 6904               

  6945  0e14           LD C,14               
  6947  18d9           JR 6922               

  6949  0e28           LD C,28               
  694B  18d5           JR 6922               

L05_694D:      ; vient de 05:73D9, 05:77CB
  694D  0e32           LD C,32               
  694F  18d1           JR 6922               

L05_6951:      ; vient de 05:717D, 05:7211, 05:726E, 05:731B, 05:733F
  6951  0e3c           LD C,3C               
  6953  18cd           JR 6922               

L05_6955:      ; vient de 05:715E, 05:71DF, 05:7381, 05:73A4, 05:73CD
  6955  0e46           LD C,46               
  6957  18c9           JR 6922               

L05_6959:      ; vient de 05:42A3
  6959  0e50           LD C,50               
  695B  18c5           JR 6922               

L05_695D:      ; vient de 05:77B4
  695D  0e5a           LD C,5A               
  695F  18c1           JR 6922               

L05_6961:      ; vient de 05:712D, 05:751B
  6961  0e64           LD C,64               
  6963  18bd           JR 6922               

  6965  0e6e           LD C,6E               
  6967  18b9           JR 6922               

  6969  db 0Eh,78h

L05_696B:      ; vient de 05:6988
  696B  18b5           JR 6922               

L05_696D:      ; 6 références
  696D  0e5a           LD C,5A               
  696F  1893           JR 6904               

L05_6971:      ; 7 références
  6971  0e5a           LD C,5A               
  6973  cd2269         CALL 6922             
L05_6976:      ; 8 références
  6976  0e64           LD C,64               
  6978  188a           JR 6904               

L05_697A:      ; 14 références
  697A  0e6e           LD C,6E               
  697C  1886           JR 6904               

L05_697E:      ; 6 références
  697E  0e78           LD C,78               
L05_6980:      ; vient de 05:6984, 05:698C, 05:6990, 05:6994
  6980  1882           JR 6904               

L05_6982:      ; vient de 05:416F, 05:42DE, 05:5956
  6982  0e82           LD C,82               
  6984  18fa           JR 6980               

L05_6986:      ; vient de 05:5990
  6986  0e8c           LD C,8C               
  6988  18e1           JR 696B               

L05_698A:      ; vient de 05:404B, 05:4086, 05:5B27
  698A  0e8c           LD C,8C               
  698C  18f2           JR 6980               

L05_698E:      ; vient de 05:4089, 05:41E5
  698E  0e96           LD C,96               
  6990  18ee           JR 6980               

L05_6992:      ; vient de 05:408C, 05:41D9, 05:41F4
  6992  0ea0           LD C,A0               
  6994  18ea           JR 6980               

  6996  0ea0           LD C,A0               
  6998  1888           JR 6922               

L05_699A:      ; vient de 05:60A8, 05:60C6, 05:61D8
  699A  cd7568         CALL 6875             
  699D  1189c0         LD DE,C089            ; adresse de _OP1
  69A0  c38968         JP 6889               

L05_69A3:      ; vient de 05:6095, 05:6316, 05:6351
  69A3  ed5bc1c0       LD DE,(C0C1)          ; _OP6EXPM
  69A7  1d             DEC E                 
  69A8  182b           JR 69D5               

  69AA  db 2Ah,C1h,C0h

L05_69AD:      ; vient de 05:50F8, 05:69CF
  69AD  cdbd69         CALL 69BD             
  69B0  eb             EX DE,HL              
  69B1  c39a11         JP 119A               ; _MOVFROP1

L05_69B4:      ; vient de 05:5090, 05:5C61, 05:5CA2
  69B4  2ac2c0         LD HL,(C0C2)          ; _OP6EXPL
  69B7  cdbd69         CALL 69BD             
  69BA  c38d11         JP 118D               ; _MOV10TOOP1

L05_69BD:      ; vient de 05:69AD, 05:69B7
  69BD  2600           LD H,00               
  69BF  cdbd0f         CALL 0FBD             
  69C2  eb             EX DE,HL              
  69C3  cd4835         CALL 3548             
  69C6  b7             OR A                  
  69C7  ed52           SBC HL,DE             
  69C9  c30d22         JP 220D               

L05_69CC:      ; vient de 05:5096
  69CC  2ac2c0         LD HL,(C0C2)          ; _OP6EXPL
  69CF  18dc           JR 69AD               

L05_69D1:      ; vient de 05:58CA, 05:641F
  69D1  ed5bbcc0       LD DE,(C0BC)          ; _OP5+7
L05_69D5:      ; vient de 05:69A8, 05:6A26, 05:6A2C, 05:6A33
  69D5  cdec36         CALL 36EC             
L05_69D8:      ; vient de 05:69F2
  69D8  eb             EX DE,HL              
  69D9  2600           LD H,00               
  69DB  cd9c38         CALL 389C             
  69DE  c9             RET                   

L05_69DF:      ; vient de 05:5F32, 05:5F4D
  69DF  ed5bc1c0       LD DE,(C0C1)          ; _OP6EXPM
  69E3  180a           JR 69EF               

L05_69E5:      ; vient de 05:5E21, 05:5F12, 05:6000
  69E5  ed5bc2c0       LD DE,(C0C2)          ; _OP6EXPL
  69E9  1804           JR 69EF               

L05_69EB:      ; vient de 05:5EA9, 05:5ED4, 05:5EE5, 05:5F60, 05:5FAC
  69EB  ed5bb7c0       LD DE,(C0B7)          ; _OP5EXPL
L05_69EF:      ; vient de 05:69E3, 05:69E9
  69EF  cd3e2d         CALL 2D3E             
  69F2  18e4           JR 69D8               

L05_69F4:      ; vient de 05:532E, 05:580D, 05:589F, 05:6149
  69F4  ed5bbcc0       LD DE,(C0BC)          ; _OP5+7
L05_69F8:      ; vient de 05:6A1A, 05:6A20, 05:6A3A
  69F8  cdec36         CALL 36EC             
L05_69FB:      ; vient de 05:6A14
  69FB  eb             EX DE,HL              
  69FC  f5             PUSH AF               
  69FD  cdf10f         CALL 0FF1             
  6A00  f1             POP AF                
  6A01  2600           LD H,00               
  6A03  cd4238         CALL 3842             
  6A06  c9             RET                   

L05_6A07:      ; vient de 05:5E55, 05:5EEB, 05:5F69
  6A07  ed5bb7c0       LD DE,(C0B7)          ; _OP5EXPL
  6A0B  1804           JR 6A11               

L05_6A0D:      ; vient de 05:5E7F, 05:5FD8
  6A0D  ed5bc2c0       LD DE,(C0C2)          ; _OP6EXPL
L05_6A11:      ; vient de 05:6A0B
  6A11  cd3e2d         CALL 2D3E             
  6A14  18e5           JR 69FB               

L05_6A16:      ; vient de 05:57F5, 05:5899
  6A16  ed5bbbc0       LD DE,(C0BB)          ; _OP5+6
  6A1A  18dc           JR 69F8               

L05_6A1C:      ; vient de 05:52A2, 05:60D7
  6A1C  ed5bc2c0       LD DE,(C0C2)          ; _OP6EXPL
  6A20  18d6           JR 69F8               

L05_6A22:      ; vient de 00:3536
  6A22  ed5bc1c0       LD DE,(C0C1)          ; _OP6EXPM
  6A26  18ad           JR 69D5               

L05_6A28:      ; 7 références
  6A28  ed5bc2c0       LD DE,(C0C2)          ; _OP6EXPL
  6A2C  18a7           JR 69D5               

L05_6A2E:      ; vient de 05:627F, 05:6294
  6A2E  ed5bc2c0       LD DE,(C0C2)          ; _OP6EXPL
  6A32  1d             DEC E                 
  6A33  18a0           JR 69D5               

L05_6A35:      ; vient de 05:625A
  6A35  ed5bc2c0       LD DE,(C0C2)          ; _OP6EXPL
  6A39  1d             DEC E                 
  6A3A  18bc           JR 69F8               

L05_6A3C:      ; vient de 05:59FD, 05:5B4F
  6A3C  110200         LD DE,0002            
  6A3F  1804           JR 6A45               

L05_6A41:      ; vient de 05:5076, 05:50A2
  6A41  ed5bb5c0       LD DE,(C0B5)          ; _OP5
L05_6A45:      ; vient de 05:6A3F
  6A45  cd6014         CALL 1460             
  6A48  c8             RET Z                 
  6A49  cd0917         CALL 1709             
  6A4C  228ac0         LD (C08A),HL          ; _OP1EXPM
  6A4F  c9             RET                   

L05_6A50:      ; équilibrage d'une matrice complexe : même puissance de 10 sur l'exposant de la partie imaginaire (OP2) ; vient de 05:50A8
  6A50  cd6514         CALL 1465             
  6A53  c8             RET Z                 
  6A54  2a95c0         LD HL,(C095)          ; _OP2EXPM
  6A57  ed5bb5c0       LD DE,(C0B5)          ; _OP5
  6A5B  ed52           SBC HL,DE             
  6A5D  2295c0         LD (C095),HL          ; _OP2EXPM
  6A60  c9             RET                   

L05_6A61:      ; vient de 05:5093, 05:50B8
  6A61  cd6014         CALL 1460             
  6A64  c8             RET Z                 
  6A65  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  6A68  ed5bb5c0       LD DE,(C0B5)          ; _OP5
  6A6C  19             ADD HL,DE             
  6A6D  228ac0         LD (C08A),HL          ; _OP1EXPM
  6A70  c9             RET                   

L05_6A71:      ; vient de 05:50BE
  6A71  cd6514         CALL 1465             
  6A74  c8             RET Z                 
  6A75  2a95c0         LD HL,(C095)          ; _OP2EXPM
  6A78  ed5bb5c0       LD DE,(C0B5)          ; _OP5
  6A7C  19             ADD HL,DE             
  6A7D  2295c0         LD (C095),HL          ; _OP2EXPM
  6A80  c9             RET                   

L05_6A81:      ; vient de 05:51AF
  6A81  cd866a         CALL 6A86             
  6A84  77             LD (HL),A             
  6A85  c9             RET                   

L05_6A86:      ; vient de 05:6A81, 05:6A9E
  6A86  f5             PUSH AF               
  6A87  cd3e2d         CALL 2D3E             
  6A8A  cdce18         CALL 18CE             ; _inc_ptr_ahl
  6A8D  cdce18         CALL 18CE             ; _inc_ptr_ahl
  6A90  ed4bb7c0       LD BC,(C0B7)          ; _OP5EXPL
  6A94  0600           LD B,00               
  6A96  09             ADD HL,BC             
  6A97  ce00           ADC A,00              
  6A99  cd8018         CALL 1880             ; _load_ram_ahl
  6A9C  f1             POP AF                
  6A9D  c9             RET                   

L05_6A9E:      ; vient de 05:524E
  6A9E  cd866a         CALL 6A86             
  6AA1  7e             LD A,(HL)             
  6AA2  c9             RET                   

L05_6AA3:      ; vient de 00:3824
  6AA3  cd4637         CALL 3746             
  6AA6  fdcb034e       BIT 1,(IY+3)          ; graphflags
  6AAA  2012           JR NZ,6ABE            
  6AAC  fdcb035e       BIT 3,(IY+3)          ; graphflags
  6AB0  200c           JR NZ,6ABE            
  6AB2  fdcb0246       BIT 0,(IY+2)          ; plotflags/grfmodeflags
  6AB6  2006           JR NZ,6ABE            
  6AB8  fdcb075e       BIT 3,(IY+7)          
  6ABC  2803           JR Z,6AC1             
L05_6ABE:      ; vient de 05:6AAA, 05:6AB0, 05:6AB6, 05:6AF8
  6ABE  c3d50e         JP 0ED5               

L05_6AC1:      ; vient de 05:6ABC
  6AC1  cd0e11         CALL 110E             ; _OP1TOOP6
  6AC4  210000         LD HL,0000            
  6AC7  2258c5         LD (C558),HL          
  6ACA  22acd1         LD (D1AC),HL          
  6ACD  22aad1         LD (D1AA),HL          
  6AD0  22aed1         LD (D1AE),HL          
  6AD3  cd131f         CALL 1F13             
  6AD6  ed531bc8       LD (C81B),DE          
  6ADA  78             LD A,B                
  6ADB  321ac8         LD (C81A),A           
  6ADE  cd4022         CALL 2240             
  6AE1  cdc96b         CALL 6BC9             
  6AE4  cd1439         CALL 3914             
  6AE7  218e6b         LD HL,6B8E            
  6AEA  cd410f         CALL 0F41             
  6AED  fdcb02c6       SET 0,(IY+2)          ; plotflags/grfmodeflags
  6AF1  fdcb03ae       RES 5,(IY+3)          ; graphflags
  6AF5  cd602f         CALL 2F60             
  6AF8  28c4           JR Z,6ABE             
  6AFA  cdda10         CALL 10DA             ; _OP6TOOP1
  6AFD  b7             OR A                  
  6AFE  cd662f         CALL 2F66             
  6B01  cd0201         CALL 0102             
  6B04  2822           JR Z,6B28             
  6B06  cd222e         CALL 2E22             
  6B09  cd2144         CALL 4421             
L05_6B0C:      ; vient de 05:6B24
  6B0C  2a93d2         LD HL,(D293)          
  6B0F  e5             PUSH HL               
  6B10  3e10           LD A,10               
  6B12  21aed1         LD HL,D1AE            
  6B15  cdc94e         CALL 4EC9             
  6B18  e1             POP HL                
  6B19  2293d2         LD (D293),HL          
  6B1C  f5             PUSH AF               
  6B1D  cd7a36         CALL 367A             
  6B20  cd9a6b         CALL 6B9A             
  6B23  f1             POP AF                
  6B24  20e6           JR NZ,6B0C            
  6B26  1827           JR 6B4F               

L05_6B28:      ; vient de 05:6B04, 05:6B8C
  6B28  2aacd1         LD HL,(D1AC)          
  6B2B  7d             LD A,L                
  6B2C  b4             OR H                  
  6B2D  2810           JR Z,6B3F             
  6B2F  ed5baad1       LD DE,(D1AA)          
  6B33  b7             OR A                  
  6B34  ed52           SBC HL,DE             
  6B36  2807           JR Z,6B3F             
  6B38  13             INC DE                
  6B39  ed53aad1       LD (D1AA),DE          
  6B3D  1823           JR 6B62               

L05_6B3F:      ; vient de 05:6B2D, 05:6B36
  6B3F  22acd1         LD (D1AC),HL          
  6B42  23             INC HL                
  6B43  22aad1         LD (D1AA),HL          
  6B46  3a59c5         LD A,(C559)           
  6B49  cd062f         CALL 2F06             
  6B4C  b7             OR A                  
  6B4D  2010           JR NZ,6B5F            
L05_6B4F:      ; vient de 05:6B26
  6B4F  cdcc3b         CALL 3BCC             
  6B52  cd670f         CALL 0F67             
  6B55  cdc96b         CALL 6BC9             
  6B58  cd4e38         CALL 384E             
  6B5B  cddb21         CALL 21DB             
  6B5E  c9             RET                   

L05_6B5F:      ; vient de 05:6B4D
  6B5F  3259c5         LD (C559),A           
L05_6B62:      ; vient de 05:6B3D
  6B62  2a93d2         LD HL,(D293)          
  6B65  e5             PUSH HL               
  6B66  210000         LD HL,0000            
  6B69  2225ce         LD (CE25),HL          
  6B6C  cdd82f         CALL 2FD8             
  6B6F  cd3839         CALL 3938             
  6B72  cdfd00         CALL 00FD             
  6B75  280e           JR Z,6B85             
  6B77  cd9a6b         CALL 6B9A             
  6B7A  cdd82f         CALL 2FD8             
  6B7D  3e79           LD A,79               
  6B7F  328bc0         LD (C08B),A           ; _OP1EXPL
  6B82  cd3839         CALL 3938             
L05_6B85:      ; vient de 05:6B75
  6B85  e1             POP HL                
  6B86  2293d2         LD (D293),HL          
  6B89  cd9a6b         CALL 6B9A             
  6B8C  189a           JR 6B28               

L05_6B8E:      ; reprise après une erreur, filet posé en 05:6AE7
  6B8E  cdc96b         CALL 6BC9             
  6B91  cd4e38         CALL 384E             
  6B94  cdcc3b         CALL 3BCC             
  6B97  c3160f         JP 0F16               

L05_6B9A:      ; vient de 05:6B20, 05:6B77, 05:6B89
  6B9A  cd2117         CALL 1721             
  6B9D  cd1a17         CALL 171A             
  6BA0  cd9916         CALL 1699             
  6BA3  cd1216         CALL 1612             
  6BA6  cd4f22         CALL 224F             
  6BA9  2a1bc8         LD HL,(C81B)          
  6BAC  3a1ac8         LD A,(C81A)           
  6BAF  47             LD B,A                
  6BB0  af             XOR A                 
  6BB1  cd0035         CALL 3500             
  6BB4  cddb21         CALL 21DB             
  6BB7  2a1bc8         LD HL,(C81B)          
  6BBA  3a1ac8         LD A,(C81A)           
  6BBD  f5             PUSH AF               
  6BBE  e5             PUSH HL               
  6BBF  cd943d         CALL 3D94             
  6BC2  eb             EX DE,HL              
  6BC3  d1             POP DE                
  6BC4  f1             POP AF                
  6BC5  cd4238         CALL 3842             
  6BC8  c9             RET                   

L05_6BC9:      ; vient de 00:2E70, 05:6AE1, 05:6B55, 05:6B8E
  6BC9  cdf300         CALL 00F3             
  6BCC  c2bf16         JP NZ,16BF            
  6BCF  cdf800         CALL 00F8             
  6BD2  c2b416         JP NZ,16B4            
  6BD5  c3cb16         JP 16CB               

L05_6BD8:      ; fnInt : intégrale numérique ; vient de 00:3854, 05:706F
  6BD8  fdcb074e       BIT 1,(IY+7)          
  6BDC  c2d90e         JP NZ,0ED9            
  6BDF  cd4f23         CALL 234F             
  6BE2  3a94c0         LD A,(C094)           ; _OP2
  6BE5  e61f           AND 1F                
  6BE7  c2b00e         JP NZ,0EB0            
  6BEA  cd9916         CALL 1699             
  6BED  cd7e10         CALL 107E             ; _OP1TOOP4
  6BF0  cd1310         CALL 1013             
  6BF3  f5             PUSH AF               
  6BF4  cddf10         CALL 10DF             ; _OP4TOOP1
  6BF7  cd4f23         CALL 234F             
  6BFA  2a95c0         LD HL,(C095)          ; _OP2EXPM
  6BFD  f1             POP AF                
  6BFE  3803           JR C,6C03             
  6C00  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
L05_6C03:      ; vient de 05:6BFE
  6C03  e5             PUSH HL               
  6C04  cd8c39         CALL 398C             ; _FPSUB
  6C07  cda03d         CALL 3DA0             
  6C0A  cd4f22         CALL 224F             
  6C0D  cd2112         CALL 1221             ; _OP1SET0
  6C10  060c           LD B,0C               
L05_6C12:      ; vient de 05:6C17
  6C12  c5             PUSH BC               
  6C13  cd4f22         CALL 224F             
  6C16  c1             POP BC                
  6C17  10f9           DJNZ 6C12             
  6C19  3e01           LD A,01               
  6C1B  cbba           RES 7,D               
  6C1D  ed53dfc9       LD (C9DF),DE          
  6C21  32f7c9         LD (C9F7),A           
  6C24  ed53f8c9       LD (C9F8),DE          
  6C28  cdaf68         CALL 68AF             
  6C2B  cd9e39         CALL 399E             ; _TIMESPT5
  6C2E  cd4169         CALL 6941             
  6C31  cdc711         CALL 11C7             ; _op1set1
  6C34  cd7669         CALL 6976             
  6C37  cd2c12         CALL 122C             ; _ZEROOP1
  6C3A  e1             POP HL                
  6C3B  2291c0         LD (C091),HL          ; _OP1+8
  6C3E  210100         LD HL,0001            
  6C41  2289c0         LD (C089),HL          ; _OP1
  6C44  cd0269         CALL 6902             
  6C47  cd0e11         CALL 110E             ; _OP1TOOP6
  6C4A  cde568         CALL 68E5             
  6C4D  cd1439         CALL 3914             
  6C50  fdcb07ce       SET 1,(IY+7)          
  6C54  21636f         LD HL,6F63            
  6C57  cd410f         CALL 0F41             
  6C5A  cd1c12         CALL 121C             ; _OP2SET0
  6C5D  cd4a22         CALL 224A             
  6C60  cdbe3d         CALL 3DBE             
  6C63  cd2112         CALL 1221             ; _OP1SET0
  6C66  cd4f22         CALL 224F             
  6C69  cd4f22         CALL 224F             
  6C6C  cd4f22         CALL 224F             
  6C6F  cd2d70         CALL 702D             
  6C72  cde910         CALL 10E9             ; _OP3TOOP1
  6C75  cdbd23         CALL 23BD             
  6C78  cd0e68         CALL 680E             
  6C7B  cd0470         CALL 7004             
L05_6C7E:      ; vient de 05:6DEA
  6C7E  cd2468         CALL 6824             
  6C81  cdcc6f         CALL 6FCC             
  6C84  cdf668         CALL 68F6             
  6C87  cd0968         CALL 6809             
  6C8A  cd1310         CALL 1013             
  6C8D  d2ed6d         JP NC,6DED            
  6C90  3ac0c0         LD A,(C0C0)           ; _OP6
  6C93  b7             OR A                  
  6C94  c2a16c         JP NZ,6CA1            
  6C97  3ac7c0         LD A,(C0C7)           ; _OP6+7
  6C9A  b7             OR A                  
  6C9B  c2c40e         JP NZ,0EC4            
  6C9E  c30d0f         JP 0F0D               

L05_6CA1:      ; vient de 05:6C94
  6CA1  47             LD B,A                
  6CA2  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  6CA5  b7             OR A                  
  6CA6  2041           JR NZ,6CE9            
  6CA8  78             LD A,B                
  6CA9  32c2c0         LD (C0C2),A           ; _OP6EXPL
  6CAC  cd8168         CALL 6881             
  6CAF  cd6117         CALL 1761             
  6CB2  cd7669         CALL 6976             
  6CB5  3a8cc0         LD A,(C08C)           ; _OP1M
  6CB8  fe35           CP 35                 
  6CBA  ccc66f         CALL Z,6FC6           
  6CBD  cd6117         CALL 1761             
  6CC0  cf             RST 08                
  6CC1  cdaf68         CALL 68AF             
  6CC4  cda439         CALL 39A4             ; _FPDIV
  6CC7  cd4169         CALL 6941             
  6CCA  3ac4c0         LD A,(C0C4)           ; _OP6+4
  6CCD  b7             OR A                  
  6CCE  2019           JR NZ,6CE9            
  6CD0  cd6014         CALL 1460             
  6CD3  2811           JR Z,6CE6             
  6CD5  ed5b8ac0       LD DE,(C08A)          ; _OP1EXPM
  6CD9  2ac8c0         LD HL,(C0C8)          ; _OP6+8
  6CDC  b7             OR A                  
  6CDD  ed52           SBC HL,DE             
  6CDF  3808           JR C,6CE9             
  6CE1  110c00         LD DE,000C            
  6CE4  ed52           SBC HL,DE             
L05_6CE6:      ; vient de 05:6CD3
  6CE6  d4c66f         CALL NC,6FC6          
L05_6CE9:      ; vient de 05:6CA6, 05:6CCE, 05:6CDF
  6CE9  cd0e68         CALL 680E             
  6CEC  cd9e68         CALL 689E             
  6CEF  cd8c39         CALL 398C             ; _FPSUB
  6CF2  cdea15         CALL 15EA             
  6CF5  cf             RST 08                
  6CF6  cd5468         CALL 6854             
  6CF9  cd8c39         CALL 398C             ; _FPSUB
  6CFC  cdaa10         CALL 10AA             ; _OP1TOOP3
  6CFF  2ac2c0         LD HL,(C0C2)          ; _OP6EXPL
  6D02  cdd417         CALL 17D4             
  6D05  cd1e11         CALL 111E             ; _OP2TOOP1
  6D08  2ac0c0         LD HL,(C0C0)          ; _OP6
  6D0B  cdd417         CALL 17D4             
  6D0E  f7             RST 30                
  6D0F  cf             RST 08                
  6D10  cde910         CALL 10E9             ; _OP3TOOP1
  6D13  cda439         CALL 39A4             ; _FPDIV
  6D16  cd1611         CALL 1116             ; _OP1TOOP5
  6D19  cd5468         CALL 6854             
  6D1C  cd8668         CALL 6886             
  6D1F  cda439         CALL 39A4             ; _FPDIV
  6D22  cdb210         CALL 10B2             ; _OP5TOOP2
  6D25  cdad78         CALL 78AD             
  6D28  cdf668         CALL 68F6             
  6D2B  cd8723         CALL 2387             
  6D2E  cd8e3d         CALL 3D8E             
  6D31  cde16f         CALL 6FE1             
  6D34  cd7823         CALL 2378             
  6D37  cd8e3d         CALL 3D8E             
  6D3A  cdaa10         CALL 10AA             ; _OP1TOOP3
  6D3D  cd2d6f         CALL 6F2D             
  6D40  cde910         CALL 10E9             ; _OP3TOOP1
  6D43  cd0470         CALL 7004             
  6D46  3ac0c0         LD A,(C0C0)           ; _OP6
  6D49  3d             DEC A                 
  6D4A  32c0c0         LD (C0C0),A           ; _OP6
  6D4D  fe7f           CP 7F                 
  6D4F  ccc66f         CALL Z,6FC6           
  6D52  21c2c0         LD HL,C0C2            ; adresse de _OP6EXPL
  6D55  35             DEC (HL)              
  6D56  cd5423         CALL 2354             
  6D59  cd6117         CALL 1761             
  6D5C  cd7a69         CALL 697A             
  6D5F  cd2d70         CALL 702D             
  6D62  cd9768         CALL 6897             
  6D65  cd6417         CALL 1764             
  6D68  cd246e         CALL 6E24             
  6D6B  cdf610         CALL 10F6             ; _OP3TOOP5
  6D6E  3ac4c0         LD A,(C0C4)           ; _OP6+4
  6D71  b7             OR A                  
  6D72  c28f6d         JP NZ,6D8F            
  6D75  cdf610         CALL 10F6             ; _OP3TOOP5
  6D78  cd7023         CALL 2370             
  6D7B  cd5468         CALL 6854             
  6D7E  cd1310         CALL 1013             
  6D81  3814           JR C,6D97             
  6D83  cd5468         CALL 6854             
  6D86  cdb210         CALL 10B2             ; _OP5TOOP2
  6D89  cd1310         CALL 1013             
  6D8C  dac46d         JP C,6DC4             
L05_6D8F:      ; vient de 05:6D72
  6D8F  111e00         LD DE,001E            
  6D92  cd0222         CALL 2202             
  6D95  1841           JR 6DD8               

L05_6D97:      ; vient de 05:6D81
  6D97  cd8723         CALL 2387             
  6D9A  cd7023         CALL 2370             
  6D9D  cde96f         CALL 6FE9             
  6DA0  cd9a68         CALL 689A             
  6DA3  cd5468         CALL 6854             
  6DA6  cdb210         CALL 10B2             ; _OP5TOOP2
  6DA9  cd1310         CALL 1013             
  6DAC  302a           JR NC,6DD8            
  6DAE  211e00         LD HL,001E            
  6DB1  cda51d         CALL 1DA5             
  6DB4  300a           JR NC,6DC0            
  6DB6  cdc66f         CALL 6FC6             
  6DB9  3e01           LD A,01               
  6DBB  32c7c0         LD (C0C7),A           ; _OP6+7
  6DBE  1818           JR 6DD8               

L05_6DC0:      ; vient de 05:6DB4
  6DC0  eb             EX DE,HL              
  6DC1  cd2d22         CALL 222D             
L05_6DC4:      ; vient de 05:6D8C
  6DC4  cd3968         CALL 6839             
  6DC7  cdb210         CALL 10B2             ; _OP5TOOP2
  6DCA  cde96f         CALL 6FE9             
  6DCD  d5             PUSH DE               
  6DCE  cd9768         CALL 6897             
  6DD1  cd6417         CALL 1764             
  6DD4  d1             POP DE                
  6DD5  cd9a11         CALL 119A             ; _MOVFROP1
L05_6DD8:      ; vient de 05:6D95, 05:6DAC, 05:6DBE
  6DD8  2ac0c0         LD HL,(C0C0)          ; _OP6
  6DDB  29             ADD HL,HL             
  6DDC  ed4bc5c0       LD BC,(C0C5)          ; _OP6+5
  6DE0  09             ADD HL,BC             
  6DE1  11ff01         LD DE,01FF            
  6DE4  af             XOR A                 
  6DE5  ed52           SBC HL,DE             
  6DE7  d4c66f         CALL NC,6FC6          
  6DEA  c37e6c         JP 6C7E               

L05_6DED:      ; vient de 05:6C8D
  6DED  cd670f         CALL 0F67             
  6DF0  cde568         CALL 68E5             
  6DF3  cd4e38         CALL 384E             
  6DF6  cd0e68         CALL 680E             
  6DF9  cd4f22         CALL 224F             
  6DFC  213c70         LD HL,703C            
  6DFF  cd8d11         CALL 118D             ; _MOV10TOOP1
  6E02  cdbe3d         CALL 3DBE             
  6E05  2adfc9         LD HL,(C9DF)          
  6E08  228dd2         LD (D28D),HL          
  6E0B  cdbb68         CALL 68BB             
  6E0E  cdc43d         CALL 3DC4             
  6E11  cdc968         CALL 68C9             
  6E14  cdd716         CALL 16D7             
  6E17  cd2468         CALL 6824             
  6E1A  fdcb078e       RES 1,(IY+7)          
  6E1E  11aa00         LD DE,00AA            
  6E21  c30222         JP 2202               

L05_6E24:      ; applique la règle de Gauss-Kronrod à 7 points (nœuds et poids en 6F76h à 6FB2h) ; fnInt : règle de Gauss-Kronrod à 7 points sur le sous-intervalle i, ajoute K à la somme, rend G - K ; vient de 05:6D68, 05:702D
  6E24  cd1469         CALL 6914             
  6E27  cd6117         CALL 1761             
  6E2A  cd6417         CALL 1764             
  6E2D  cd6968         CALL 6869             
  6E30  ef             RST 28                
  6E31  cf             RST 08                
  6E32  cdc268         CALL 68C2             
  6E35  f7             RST 30                
  6E36  cd3969         CALL 6939             
  6E39  cd6e68         CALL 686E             
  6E3C  219e6f         LD HL,6F9E            
  6E3F  cd9411         CALL 1194             ; _MOV10TOOP2
  6E42  ef             RST 28                
  6E43  cd3069         CALL 6930             
  6E46  cd4068         CALL 6840             
  6E49  cd5c17         CALL 175C             
  6E4C  cd356f         CALL 6F35             
  6E4F  cd3d69         CALL 693D             
  6E52  cd3968         CALL 6839             
  6E55  cd4068         CALL 6840             
  6E58  f7             RST 30                
  6E59  cd356f         CALL 6F35             
  6E5C  cd5d68         CALL 685D             
  6E5F  f7             RST 30                
  6E60  cd3d69         CALL 693D             
  6E63  cd4868         CALL 6848             
  6E66  cd356f         CALL 6F35             
  6E69  cd0e11         CALL 110E             ; _OP1TOOP6
  6E6C  3e88           LD A,88               
  6E6E  cdea4b         CALL 4BEA             
  6E71  cd7e10         CALL 107E             ; _OP1TOOP4
  6E74  cd6268         CALL 6862             
  6E77  3e55           LD A,55               
  6E79  cdea4b         CALL 4BEA             
  6E7C  cd9010         CALL 1090             ; _OP4TOOP2
  6E7F  f7             RST 30                
  6E80  cd6968         CALL 6869             
  6E83  ef             RST 28                
  6E84  cd3069         CALL 6930             
  6E87  cd5d68         CALL 685D             
  6E8A  21766f         LD HL,6F76            
  6E8D  e7             RST 20                
  6E8E  ef             RST 28                
  6E8F  cd7e10         CALL 107E             ; _OP1TOOP4
  6E92  cdda10         CALL 10DA             ; _OP6TOOP1
  6E95  21946f         LD HL,6F94            
  6E98  cd9411         CALL 1194             ; _MOV10TOOP2
  6E9B  ef             RST 28                
  6E9C  cd9010         CALL 1090             ; _OP4TOOP2
  6E9F  f7             RST 30                
  6EA0  cd3d69         CALL 693D             
  6EA3  cd6e68         CALL 686E             
  6EA6  21a86f         LD HL,6FA8            
  6EA9  cd9411         CALL 1194             ; _MOV10TOOP2
  6EAC  ef             RST 28                
  6EAD  cd6d69         CALL 696D             
  6EB0  cd4068         CALL 6840             
  6EB3  cd5c17         CALL 175C             
  6EB6  cd356f         CALL 6F35             
  6EB9  cd7568         CALL 6875             
  6EBC  cd6d69         CALL 696D             
  6EBF  cd4868         CALL 6848             
  6EC2  f7             RST 30                
  6EC3  cd356f         CALL 6F35             
  6EC6  cd7568         CALL 6875             
  6EC9  f7             RST 30                
  6ECA  21806f         LD HL,6F80            
  6ECD  cd9411         CALL 1194             ; _MOV10TOOP2
  6ED0  ef             RST 28                
  6ED1  cd5d68         CALL 685D             
  6ED4  f7             RST 30                
  6ED5  cd3d69         CALL 693D             
  6ED8  cd6e68         CALL 686E             
  6EDB  21b26f         LD HL,6FB2            
  6EDE  cd9411         CALL 1194             ; _MOV10TOOP2
  6EE1  ef             RST 28                
  6EE2  cd6d69         CALL 696D             
  6EE5  cd4068         CALL 6840             
  6EE8  cd5c17         CALL 175C             
  6EEB  cd356f         CALL 6F35             
  6EEE  cd7568         CALL 6875             
  6EF1  cd6d69         CALL 696D             
  6EF4  cd4868         CALL 6848             
  6EF7  f7             RST 30                
  6EF8  cd356f         CALL 6F35             
  6EFB  cd7568         CALL 6875             
  6EFE  f7             RST 30                
  6EFF  218a6f         LD HL,6F8A            
  6F02  cd9411         CALL 1194             ; _MOV10TOOP2
  6F05  ef             RST 28                
  6F06  cd5d68         CALL 685D             
  6F09  f7             RST 30                
  6F0A  cd6968         CALL 6869             
  6F0D  ef             RST 28                
  6F0E  cd3468         CALL 6834             
  6F11  cd3069         CALL 6930             
  6F14  cd5c17         CALL 175C             
  6F17  cdaa10         CALL 10AA             ; _OP1TOOP3
  6F1A  cd3968         CALL 6839             
  6F1D  cde16f         CALL 6FE1             
  6F20  cde910         CALL 10E9             ; _OP3TOOP1
  6F23  cdf367         CALL 67F3             
  6F26  2ac5c0         LD HL,(C0C5)          ; _OP6+5
  6F29  23             INC HL                
  6F2A  22c5c0         LD (C0C5),HL          ; _OP6+5
L05_6F2D:      ; vient de 05:6D3D
  6F2D  cd0968         CALL 6809             
  6F30  f7             RST 30                
  6F31  cd1969         CALL 6919             
  6F34  c9             RET                   

L05_6F35:      ; fnInt : range la valeur dans la variable d'intégration et évalue l'expression ; 7 références
  6F35  cf             RST 08                
  6F36  cde568         CALL 68E5             
  6F39  d7             RST 10                
  6F3A  af             XOR A                 
  6F3B  2194c0         LD HL,C094            ; adresse de _OP2
  6F3E  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6F41  eb             EX DE,HL              
  6F42  78             LD A,B                
  6F43  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  6F46  cd0e36         CALL 360E             ; _ABS_MOV10B
  6F49  cdc968         CALL 68C9             
  6F4C  2a93d2         LD HL,(D293)          
  6F4F  e5             PUSH HL               
  6F50  cd3839         CALL 3938             
  6F53  e1             POP HL                
  6F54  2293d2         LD (D293),HL          
  6F57  cd1a17         CALL 171A             
  6F5A  2af8c9         LD HL,(C9F8)          
  6F5D  22dfc9         LD (C9DF),HL          
  6F60  c39916         JP 1699               

L05_6F63:      ; reprise après une erreur, filet posé en 05:6C54
  6F63  fdcb078e       RES 1,(IY+7)          
  6F67  2af8c9         LD HL,(C9F8)          
  6F6A  22dfc9         LD (C9DF),HL          
  6F6D  cde568         CALL 68E5             
  6F70  cd4e38         CALL 384E             
  6F73  c3160f         JP 0F16               

  6F76  db 00h,FFh,FBh,26h,84h,88h,08h,98h,68h,33h   ; nombre 2.6848808986833e-1

  6F80  db 00h,FFh,FBh,10h,46h,56h,22h,60h,26h,47h   ; nombre 1.0465622602647e-1

  6F8A  db 00h,FFh,FBh,40h,13h,97h,41h,47h,75h,96h   ; nombre 4.0139741477596e-1

  6F94  db 00h,FFh,FBh,45h,09h,16h,53h,86h,58h,47h   ; nombre 4.5091653865847e-1

  6F9E  db 00h,FFh,FBh,77h,45h,96h,66h,92h,41h,48h   ; nombre 7.7459666924148e-1

  6FA8  db 00h,FFh,FBh,96h,04h,91h,26h,87h,08h,02h   ; nombre 9.6049126870802e-1

  6FB2  db 00h,FFh,FBh,43h,42h,43h,74h,93h,46h,80h   ; nombre 4.342437493468e-1

  6FBC  db 00h,F4h,FBh,10h,00h,00h,00h,00h,00h,00h   ; nombre 1.0e-12

L05_6FC6:      ; fnInt : met le bit d'échec (OP6 + 4) ; vient de 05:6CBA, 05:6CE6, 05:6D4F, 05:6DB6, 05:6DE7
  6FC6  21c4c0         LD HL,C0C4            ; adresse de _OP6+4
  6FC9  cbc6           SET 0,(HL)            
  6FCB  c9             RET                   

L05_6FCC:      ; fnInt : tolérance globale, la plus grande de tol et 1E-12 × |somme| ; vient de 05:6C81
  6FCC  cdea15         CALL 15EA             
  6FCF  21bc6f         LD HL,6FBC            
  6FD2  cd9411         CALL 1194             ; _MOV10TOOP2
  6FD5  ef             RST 28                
  6FD6  cdca10         CALL 10CA             ; _OP1TOOP2
  6FD9  3e21           LD A,21               
  6FDB  cd2c39         CALL 392C             
  6FDE  c3ad78         JP 78AD               

L05_6FE1:      ; vient de 05:6D31, 05:6F1D
  6FE1  cd1c68         CALL 681C             
  6FE4  f7             RST 30                
  6FE5  cd2769         CALL 6927             
  6FE8  c9             RET                   

L05_6FE9:      ; fnInt : remet un sous-intervalle en attente (trois nombres) ; vient de 05:6D9D, 05:6DCA
  6FE9  21c0c0         LD HL,C0C0            ; adresse de _OP6
  6FEC  34             INC (HL)              
  6FED  cd0c70         CALL 700C             
  6FF0  cd1b22         CALL 221B             
  6FF3  eb             EX DE,HL              
  6FF4  cd9a11         CALL 119A             ; _MOVFROP1
  6FF7  23             INC HL                
  6FF8  cd2611         CALL 1126             ; _MOV10B
  6FFB  d5             PUSH DE               
  6FFC  cd1e11         CALL 111E             ; _OP2TOOP1
  6FFF  cd0470         CALL 7004             
  7002  d1             POP DE                
  7003  c9             RET                   

L05_7004:      ; vient de 05:6C7B, 05:6D43, 05:6FFF
  7004  cd9e68         CALL 689E             
  7007  f7             RST 30                
  7008  cd7e69         CALL 697E             
  700B  c9             RET                   

L05_700C:      ; vient de 05:6FED
  700C  cd2022         CALL 2220             
  700F  111e00         LD DE,001E            
  7012  b7             OR A                  
  7013  ed52           SBC HL,DE             
  7015  ed5bdfc9       LD DE,(C9DF)          
  7019  cbfa           SET 7,D               
  701B  b7             OR A                  
  701C  ed52           SBC HL,DE             
  701E  c8             RET Z                 
  701F  44             LD B,H                
  7020  4d             LD C,L                
  7021  19             ADD HL,DE             
  7022  2b             DEC HL                
  7023  ed5b8dd2       LD DE,(D28D)          
  7027  cbfa           SET 7,D               
  7029  1b             DEC DE                
  702A  edb8           LDDR                  
  702C  c9             RET                   

L05_702D:      ; vient de 05:6C6F, 05:6D5F
  702D  cd246e         CALL 6E24             
  7030  cde910         CALL 10E9             ; _OP3TOOP1
  7033  cdbd23         CALL 23BD             
  7036  cd3968         CALL 6839             
  7039  cdd623         CALL 23D6             
  703C  c9             RET                   

  703D  db 08h

  703E  db "fnIntErr",0

L05_7047:      ; vient de 05:705E, 05:706C
  7047  cdd82f         CALL 2FD8             
  704A  cd4f22         CALL 224F             
  704D  cdbf16         CALL 16BF             
  7050  cd4f22         CALL 224F             
  7053  21a4c6         LD HL,C6A4            
  7056  cd5222         CALL 2252             
  7059  21aec6         LD HL,C6AE            
  705C  e7             RST 20                
  705D  c9             RET                   

L05_705E:      ; ∫f(x) au graphe : intégrale entre lower et upper (6BD8h) ; vient de 00:2E82
  705E  cd4770         CALL 7047             
  7061  cdbd23         CALL 23BD             
  7064  cf             RST 08                
  7065  cd5423         CALL 2354             
  7068  cd1910         CALL 1019             
  706B  f5             PUSH AF               
  706C  cd4770         CALL 7047             
  706F  cdd86b         CALL 6BD8             
  7072  df             RST 18                
  7073  f1             POP AF                
  7074  380f           JR C,7085             
  7076  cd7023         CALL 2370             
  7079  cd8723         CALL 2387             
  707C  cdbd23         CALL 23BD             
  707F  cd1e11         CALL 111E             ; _OP2TOOP1
  7082  cdd623         CALL 23D6             
L05_7085:      ; vient de 05:7074
  7085  cd8723         CALL 2387             
  7088  cd722f         CALL 2F72             
  708B  f5             PUSH AF               
  708C  cd7823         CALL 2378             
  708F  cd722f         CALL 2F72             
  7092  f5             PUSH AF               
L05_7093:      ; vient de 05:70C7
  7093  2194c0         LD HL,C094            ; adresse de _OP2
  7096  f1             POP AF                
  7097  f5             PUSH AF               
  7098  cd5030         CALL 3050             
  709B  cdbd23         CALL 23BD             
  709E  cd5a32         CALL 325A             
  70A1  cd2523         CALL 2325             
  70A4  21d270         LD HL,70D2            
  70A7  cd410f         CALL 0F41             
  70AA  cd3839         CALL 3938             
  70AD  cd670f         CALL 0F67             
  70B0  cd7e10         CALL 107E             ; _OP1TOOP4
  70B3  cd7823         CALL 2378             
  70B6  cdaa10         CALL 10AA             ; _OP1TOOP3
  70B9  cd1c12         CALL 121C             ; _OP2SET0
  70BC  cd0230         CALL 3002             ; _CLine
L05_70BF:      ; vient de 05:70D9
  70BF  f1             POP AF                
  70C0  c1             POP BC                
  70C1  b8             CP B                  
  70C2  2805           JR Z,70C9             
  70C4  c5             PUSH BC               
  70C5  3c             INC A                 
  70C6  f5             PUSH AF               
  70C7  18ca           JR 7093               

L05_70C9:      ; vient de 05:70C2
  70C9  cddb21         CALL 21DB             
  70CC  111b00         LD DE,001B            
  70CF  c30222         JP 2202               

L05_70D2:      ; reprise après une erreur, filet posé en 05:70A4
  70D2  e67f           AND 7F                
  70D4  fe07           CP 07                 
  70D6  d2160f         JP NC,0F16            
  70D9  18e4           JR 70BF               

L05_70DB:      ; ISECT au graphe : solveur entre xMin et xMax ; vient de 00:2E6A
  70DB  cda03d         CALL 3DA0             
  70DE  cd7277         CALL 7772             
  70E1  e5             PUSH HL               
  70E2  2a5dc5         LD HL,(C55D)          
  70E5  e7             RST 20                
  70E6  2a5fc5         LD HL,(C55F)          
  70E9  cd9411         CALL 1194             ; _MOV10TOOP2
  70EC  183c           JR 712A               

L05_70EE:      ; ROOT au graphe : solveur entre lower (C6A4h) et upper (C6AEh) ; vient de 00:35A2
  70EE  cda03d         CALL 3DA0             
  70F1  cd7277         CALL 7772             
  70F4  e5             PUSH HL               
  70F5  21a4c6         LD HL,C6A4            
  70F8  e7             RST 20                
  70F9  21aec6         LD HL,C6AE            
  70FC  cd9411         CALL 1194             ; _MOV10TOOP2
  70FF  1829           JR 712A               

L05_7101:      ; Solver à quatre arguments ; Solver à 4 arguments : bornes lues dans une liste de deux éléments ; vient de 00:385A
  7101  cdd121         CALL 21D1             
  7104  cda03d         CALL 3DA0             
  7107  cd7277         CALL 7772             
  710A  e5             PUSH HL               
  710B  cde910         CALL 10E9             ; _OP3TOOP1
  710E  d7             RST 10                
  710F  78             LD A,B                
  7110  eb             EX DE,HL              
  7111  cd8177         CALL 7781             
  7114  1814           JR 712A               

L05_7116:      ; Solver à trois arguments ; Solver à 3 arguments : bornes -1E99 et 1E99 ; vient de 00:383C
  7116  cda03d         CALL 3DA0             
  7119  cd7277         CALL 7772             
  711C  e5             PUSH HL               
  711D  cdc711         CALL 11C7             ; _op1set1
  7120  2163fc         LD HL,FC63            
  7123  228ac0         LD (C08A),HL          ; _OP1EXPM
  7126  cf             RST 08                
  7127  cd8e3d         CALL 3D8E             
L05_712A:      ; solveur : code commun, borne basse < borne haute sinon BOUND ; vient de 05:70EC, 05:70FF, 05:7114
  712A  cd7a69         CALL 697A             
  712D  cd6169         CALL 6961             
  7130  cd1910         CALL 1019             
  7133  3e93           LD A,93               
  7135  d22276         JP NC,7622            
  7138  cdaf68         CALL 68AF             
  713B  d7             RST 10                
  713C  d4f016         CALL NC,16F0          
  713F  ed53ecc9       LD (C9EC),DE          
  7143  f5             PUSH AF               
  7144  78             LD A,B                
  7145  32ebc9         LD (C9EB),A           
  7148  f1             POP AF                
  7149  eb             EX DE,HL              
  714A  e61f           AND 1F                
  714C  2834           JR Z,7182             
  714E  f1             POP AF                
  714F  cbdf           SET 3,A               
  7151  f5             PUSH AF               
  7152  2aecc9         LD HL,(C9EC)          
  7155  3aebc9         LD A,(C9EB)           
  7158  cd8177         CALL 7781             
  715B  cd3969         CALL 6939             
  715E  cd5569         CALL 6955             
  7161  cd1910         CALL 1019             
  7164  f5             PUSH AF               
  7165  cd4f22         CALL 224F             
  7168  cdaf68         CALL 68AF             
  716B  cdbe3d         CALL 3DBE             
  716E  cd5d68         CALL 685D             
  7171  f1             POP AF                
  7172  ca3176         JP Z,7631             
  7175  3041           JR NC,71B8            
  7177  cd4868         CALL 6848             
  717A  cd3d69         CALL 693D             
  717D  cd5169         CALL 6951             
  7180  1836           JR 71B8               

L05_7182:      ; vient de 05:714C
  7182  2aecc9         LD HL,(C9EC)          
  7185  3aebc9         LD A,(C9EB)           
  7188  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
  718B  cd3d69         CALL 693D             
  718E  cd3969         CALL 6939             
  7191  cd8668         CALL 6886             
  7194  cd1910         CALL 1019             
  7197  2005           JR NZ,719E            
  7199  cd8178         CALL 7881             
  719C  181a           JR 71B8               

L05_719E:      ; vient de 05:7197
  719E  cd5d68         CALL 685D             
  71A1  216877         LD HL,7768            
  71A4  e7             RST 20                
  71A5  cd6514         CALL 1465             
  71A8  2805           JR Z,71AF             
  71AA  ef             RST 28                
  71AB  cdea15         CALL 15EA             
  71AE  f7             RST 30                
L05_71AF:      ; vient de 05:71A8
  71AF  cd8668         CALL 6886             
  71B2  cd9e78         CALL 789E             
  71B5  cd3969         CALL 6939             
L05_71B8:      ; vient de 05:7175, 05:7180, 05:719C
  71B8  cd6268         CALL 6862             
  71BB  cd1f78         CALL 781F             
  71BE  cd4868         CALL 6848             
  71C1  cd1f78         CALL 781F             
  71C4  cd6268         CALL 6862             
  71C7  cdff76         CALL 76FF             
  71CA  3016           JR NC,71E2            
  71CC  cd8178         CALL 7881             
  71CF  cdff76         CALL 76FF             
  71D2  300e           JR NC,71E2            
  71D4  cd9768         CALL 6897             
  71D7  cdff76         CALL 76FF             
  71DA  3813           JR C,71EF             
  71DC  cd9268         CALL 6892             
  71DF  cd5569         CALL 6955             
L05_71E2:      ; vient de 05:71CA, 05:71D2
  71E2  cd3069         CALL 6930             
  71E5  f1             POP AF                
  71E6  cbcf           SET 1,A               
  71E8  f5             PUSH AF               
  71E9  cd6014         CALL 1460             
  71EC  ca8b76         JP Z,768B             
L05_71EF:      ; vient de 05:71DA
  71EF  cd4868         CALL 6848             
  71F2  cdff76         CALL 76FF             
  71F5  301d           JR NC,7214            
  71F7  cd8168         CALL 6881             
  71FA  cdff76         CALL 76FF             
  71FD  300f           JR NC,720E            
  71FF  f1             POP AF                
  7200  cb4f           BIT 1,A               
  7202  ca3176         JP Z,7631             
  7205  f5             PUSH AF               
  7206  cd4868         CALL 6848             
  7209  cd7669         CALL 6976             
  720C  1820           JR 722E               

L05_720E:      ; vient de 05:71FD
  720E  cd8668         CALL 6886             
  7211  cd5169         CALL 6951             
L05_7214:      ; vient de 05:71F5
  7214  cd2769         CALL 6927             
  7217  f1             POP AF                
  7218  cbd7           SET 2,A               
  721A  f5             PUSH AF               
  721B  cd6014         CALL 1460             
  721E  caac72         JP Z,72AC             
  7221  f1             POP AF                
  7222  f5             PUSH AF               
  7223  cb4f           BIT 1,A               
  7225  c29c72         JP NZ,729C            
  7228  cd6268         CALL 6862             
  722B  cd7a69         CALL 697A             
L05_722E:      ; vient de 05:720C, 05:723D
  722E  cdae76         CALL 76AE             
  7231  382c           JR C,725F             
  7233  cdff76         CALL 76FF             
  7236  3014           JR NC,724C            
  7238  f1             POP AF                
  7239  f5             PUSH AF               
  723A  cd3f72         CALL 723F             
  723D  18ef           JR 722E               

L05_723F:      ; vient de 05:723A, 05:725A
  723F  cb4f           BIT 1,A               
  7241  f5             PUSH AF               
  7242  cdfb67         CALL 67FB             
  7245  f1             POP AF                
  7246  ca3d69         JP Z,693D             
  7249  c33969         JP 6939               

L05_724C:      ; vient de 05:7236
  724C  f1             POP AF                
  724D  f5             PUSH AF               
  724E  cb4f           BIT 1,A               
  7250  f5             PUSH AF               
  7251  cc3069         CALL Z,6930           
  7254  f1             POP AF                
  7255  c42769         CALL NZ,6927          
  7258  f1             POP AF                
  7259  f5             PUSH AF               
  725A  cd3f72         CALL 723F             
  725D  183d           JR 729C               

L05_725F:      ; vient de 05:7231
  725F  f1             POP AF                
  7260  f5             PUSH AF               
  7261  cb4f           BIT 1,A               
  7263  281a           JR Z,727F             
  7265  cd3968         CALL 6839             
  7268  cd2769         CALL 6927             
  726B  cd5d68         CALL 685D             
  726E  cd5169         CALL 6951             
  7271  cd9977         CALL 7799             
  7274  cdfc76         CALL 76FC             
  7277  da3176         JP C,7631             
  727A  cd3069         CALL 6930             
  727D  1820           JR 729F               

L05_727F:      ; vient de 05:7263
  727F  cd2468         CALL 6824             
  7282  cd3069         CALL 6930             
  7285  cd4068         CALL 6840             
  7288  cd9977         CALL 7799             
  728B  cd3969         CALL 6939             
  728E  cdff76         CALL 76FF             
  7291  da3176         JP C,7631             
  7294  cd2769         CALL 6927             
  7297  cd3468         CALL 6834             
  729A  1806           JR 72A2               

L05_729C:      ; vient de 05:7225, 05:725D
  729C  cd3968         CALL 6839             
L05_729F:      ; vient de 05:727D
  729F  cd1c68         CALL 681C             
L05_72A2:      ; vient de 05:729A
  72A2  cd6014         CALL 1460             
  72A5  280b           JR Z,72B2             
  72A7  cd6514         CALL 1465             
  72AA  2009           JR NZ,72B5            
L05_72AC:      ; vient de 05:721E
  72AC  cd4868         CALL 6848             
  72AF  cd3d69         CALL 693D             
L05_72B2:      ; vient de 05:72A5
  72B2  c38b76         JP 768B               

L05_72B5:      ; vient de 05:72AA
  72B5  cd1910         CALL 1019             
  72B8  c2b573         JP NZ,73B5            
  72BB  cd6268         CALL 6862             
  72BE  cd4169         CALL 6941             
L05_72C1:      ; vient de 05:72C9, 05:72D4
  72C1  cdae76         CALL 76AE             
  72C4  3815           JR C,72DB             
  72C6  cdfc76         CALL 76FC             
  72C9  38f6           JR C,72C1             
  72CB  cd1c68         CALL 681C             
  72CE  cdaa10         CALL 10AA             ; _OP1TOOP3
  72D1  cd1910         CALL 1019             
  72D4  28eb           JR Z,72C1             
  72D6  cd1e11         CALL 111E             ; _OP2TOOP1
  72D9  1806           JR 72E1               

L05_72DB:      ; vient de 05:72C4
  72DB  cd6e68         CALL 686E             
  72DE  cdfc76         CALL 76FC             
L05_72E1:      ; vient de 05:72D9
  72E1  cd3069         CALL 6930             
  72E4  cd1c68         CALL 681C             
  72E7  cd1910         CALL 1019             
  72EA  c2b573         JP NZ,73B5            
L05_72ED:      ; vient de 05:7324
  72ED  cd4868         CALL 6848             
  72F0  cd6014         CALL 1460             
  72F3  ccc711         CALL Z,11C7           ; _op1set1
  72F6  cddf15         CALL 15DF             
  72F9  2806           JR Z,7301             
  72FB  cd6516         CALL 1665             
  72FE  d49e39         CALL NC,399E          ; _TIMESPT5
L05_7301:      ; vient de 05:72F9
  7301  cd4068         CALL 6840             
  7304  cdea15         CALL 15EA             
  7307  f7             RST 30                
  7308  cdcf77         CALL 77CF             
  730B  3843           JR C,7350             
  730D  cd0269         CALL 6902             
  7310  cdff76         CALL 76FF             
  7313  3814           JR C,7329             
  7315  cd2769         CALL 6927             
  7318  cdee67         CALL 67EE             
  731B  cd5169         CALL 6951             
  731E  cd3468         CALL 6834             
  7321  cd1910         CALL 1019             
  7324  28c7           JR Z,72ED             
  7326  c3b573         JP 73B5               

L05_7329:      ; vient de 05:7313, 05:7337
  7329  cd4868         CALL 6848             
  732C  cdee67         CALL 67EE             
  732F  cdb176         CALL 76B1             
  7332  3810           JR C,7344             
  7334  cdff76         CALL 76FF             
  7337  38f0           JR C,7329             
  7339  cd2769         CALL 6927             
  733C  cdee67         CALL 67EE             
  733F  cd5169         CALL 6951             
  7342  1803           JR 7347               

L05_7344:      ; vient de 05:7332
  7344  cd2468         CALL 6824             
L05_7347:      ; vient de 05:7342
  7347  cd3468         CALL 6834             
  734A  cd1910         CALL 1019             
  734D  c2b573         JP NZ,73B5            
L05_7350:      ; vient de 05:730B, 05:738A
  7350  cd6268         CALL 6862             
  7353  cd6014         CALL 1460             
  7356  ccdf11         CALL Z,11DF           ; _OP1SET2
  7359  cddf15         CALL 15DF             
  735C  2006           JR NZ,7364            
  735E  cd6516         CALL 1665             
  7361  d49e39         CALL NC,399E          ; _TIMESPT5
L05_7364:      ; vient de 05:735C
  7364  cd5d68         CALL 685D             
  7367  cdea15         CALL 15EA             
  736A  cd5c17         CALL 175C             
  736D  cdcf77         CALL 77CF             
  7370  daa973         JP C,73A9             
  7373  cd0269         CALL 6902             
  7376  cdff76         CALL 76FF             
  7379  3813           JR C,738E             
  737B  cd3069         CALL 6930             
  737E  cdee67         CALL 67EE             
  7381  cd5569         CALL 6955             
  7384  cd1c68         CALL 681C             
  7387  cd1910         CALL 1019             
  738A  28c4           JR Z,7350             
  738C  1827           JR 73B5               

L05_738E:      ; vient de 05:7379, 05:739C
  738E  cdfb67         CALL 67FB             
  7391  cd5d68         CALL 685D             
  7394  cdb176         CALL 76B1             
  7397  3810           JR C,73A9             
  7399  cdff76         CALL 76FF             
  739C  38f0           JR C,738E             
  739E  cd3069         CALL 6930             
  73A1  cdee67         CALL 67EE             
  73A4  cd5569         CALL 6955             
  73A7  1803           JR 73AC               

L05_73A9:      ; vient de 05:7370, 05:7397
  73A9  cd3968         CALL 6839             
L05_73AC:      ; vient de 05:73A7
  73AC  cd1c68         CALL 681C             
  73AF  cd1910         CALL 1019             
  73B2  ca2d76         JP Z,762D             
L05_73B5:      ; vient de 05:72B8, 05:72EA, 05:7326, 05:734D, 05:738C
  73B5  f1             POP AF                
  73B6  f5             PUSH AF               
  73B7  cb5f           BIT 3,A               
  73B9  c28b74         JP NZ,748B            
  73BC  cd9b76         CALL 769B             
  73BF  c28b74         JP NZ,748B            
  73C2  cd1310         CALL 1013             
  73C5  3015           JR NC,73DC            
  73C7  cdbb77         CALL 77BB             
  73CA  cd3969         CALL 6939             
  73CD  cd5569         CALL 6955             
  73D0  cd3968         CALL 6839             
  73D3  cd1c68         CALL 681C             
  73D6  cd2769         CALL 6927             
  73D9  cd4d69         CALL 694D             
L05_73DC:      ; vient de 05:73C5
  73DC  cdae77         CALL 77AE             
  73DF  21070a         LD HL,0A07            
  73E2  e5             PUSH HL               
L05_73E3:      ; vient de 05:7478
  73E3  cd4068         CALL 6840             
  73E6  cd8c39         CALL 398C             ; _FPSUB
  73E9  cd6117         CALL 1761             
  73EC  cd4068         CALL 6840             
L05_73EF:      ; vient de 05:745F
  73EF  f7             RST 30                
  73F0  cd0269         CALL 6902             
  73F3  cdcf77         CALL 77CF             
  73F6  3009           JR NC,7401            
L05_73F8:      ; vient de 05:741C
  73F8  e1             POP HL                
L05_73F9:      ; vient de 05:7456
  73F9  2d             DEC L                 
  73FA  ca8b74         JP Z,748B             
  73FD  260a           LD H,0A               
  73FF  183a           JR 743B               

L05_7401:      ; vient de 05:73F6
  7401  cdfb67         CALL 67FB             
  7404  cdff76         CALL 76FF             
  7407  3015           JR NC,741E            
  7409  cdbb77         CALL 77BB             
  740C  cd1910         CALL 1019             
  740F  f5             PUSH AF               
  7410  cdfb67         CALL 67FB             
  7413  f1             POP AF                
  7414  f5             PUSH AF               
  7415  dc7a69         CALL C,697A           
  7418  f1             POP AF                
  7419  d47669         CALL NC,6976          
  741C  18da           JR 73F8               

L05_741E:      ; vient de 05:7407
  741E  cd1969         CALL 6919             
  7421  cd3468         CALL 6834             
  7424  cddf15         CALL 15DF             
  7427  47             LD B,A                
  7428  cdd915         CALL 15D9             
  742B  a8             XOR B                 
  742C  204d           JR NZ,747B            
  742E  cd1310         CALL 1013             
  7431  382f           JR C,7462             
  7433  282d           JR Z,7462             
  7435  e1             POP HL                
  7436  7c             LD A,H                
  7437  fe0a           CP 0A                 
  7439  201a           JR NZ,7455            
L05_743B:      ; solveur : nouvelle série de balayage, intervalle du point qui précède le meilleur au dernier point, découpé en dix pas ; vient de 05:73FF
  743B  e5             PUSH HL               
  743C  cd5468         CALL 6854             
  743F  cd7568         CALL 6875             
  7442  cdc877         CALL 77C8             
  7445  cdee67         CALL 67EE             
  7448  cd0269         CALL 6902             
  744B  cd5c17         CALL 175C             
  744E  cdf415         CALL 15F4             
  7451  cd4169         CALL 6941             
  7454  e1             POP HL                
L05_7455:      ; vient de 05:7439, 05:7475
  7455  25             DEC H                 
  7456  28a1           JR Z,73F9             
  7458  e5             PUSH HL               
  7459  cd6e68         CALL 686E             
  745C  cdee67         CALL 67EE             
  745F  c3ef73         JP 73EF               

L05_7462:      ; vient de 05:7431, 05:7433
  7462  cdae77         CALL 77AE             
  7465  cd0e68         CALL 680E             
  7468  cd3069         CALL 6930             
  746B  cdfb67         CALL 67FB             
  746E  cd3d69         CALL 693D             
  7471  e1             POP HL                
  7472  7c             LD A,H                
  7473  fe0a           CP 0A                 
  7475  20de           JR NZ,7455            
  7477  e5             PUSH HL               
  7478  c3e373         JP 73E3               

L05_747B:      ; vient de 05:742C
  747B  c1             POP BC                
  747C  cd3968         CALL 6839             
  747F  cd2769         CALL 6927             
  7482  cd6268         CALL 6862             
  7485  cd3969         CALL 6939             
  7488  cdc277         CALL 77C2             
L05_748B:      ; solveur : fin des séries, essai de la borne haute puis de la borne basse ; vient de 05:73B9, 05:73BF, 05:73FA
  748B  f1             POP AF                
  748C  210000         LD HL,0000            
  748F  e5             PUSH HL               
  7490  e5             PUSH HL               
  7491  cbcf           SET 1,A               
  7493  f5             PUSH AF               
  7494  cd9b76         CALL 769B             
  7497  2017           JR NZ,74B0            
  7499  cd3578         CALL 7835             
  749C  cd8168         CALL 6881             
  749F  cd5878         CALL 7858             
  74A2  300c           JR NC,74B0            
  74A4  cd9768         CALL 6897             
  74A7  cd5878         CALL 7858             
  74AA  3004           JR NC,74B0            
  74AC  f1             POP AF                
  74AD  ee02           XOR 02                
  74AF  f5             PUSH AF               
L05_74B0:      ; vient de 05:7497, 05:74A2, 05:74AA
  74B0  cd1c68         CALL 681C             
  74B3  cd4868         CALL 6848             
  74B6  cdb477         CALL 77B4             
  74B9  cd5d68         CALL 685D             
  74BC  cd5c17         CALL 175C             
  74BF  cdea15         CALL 15EA             
  74C2  cd1969         CALL 6919             
  74C5  cd2468         CALL 6824             
  74C8  cd3468         CALL 6834             
  74CB  cdea15         CALL 15EA             
  74CE  cde515         CALL 15E5             
  74D1  cdad78         CALL 78AD             
  74D4  cd0269         CALL 6902             
L05_74D7:      ; solveur : tour du resserrement, sécante gardée par le milieu de b et c ; vient de 05:766A, 05:7670
  74D7  cd3578         CALL 7835             
  74DA  f1             POP AF                
  74DB  e1             POP HL                
  74DC  e5             PUSH HL               
  74DD  f5             PUSH AF               
  74DE  111500         LD DE,0015            
  74E1  b7             OR A                  
  74E2  ed52           SBC HL,DE             
  74E4  3813           JR C,74F9             
  74E6  cdbb77         CALL 77BB             
  74E9  cd1910         CALL 1019             
  74EC  f5             PUSH AF               
  74ED  cd4868         CALL 6848             
  74F0  f1             POP AF                
  74F1  f5             PUSH AF               
  74F2  dc7669         CALL C,6976           
  74F5  f1             POP AF                
  74F6  d47a69         CALL NC,697A          
L05_74F9:      ; vient de 05:74E4
  74F9  cd9b76         CALL 769B             
  74FC  f5             PUSH AF               
  74FD  cdbb77         CALL 77BB             
  7500  cd5c17         CALL 175C             
  7503  cd9e39         CALL 399E             ; _TIMESPT5
  7506  cd4169         CALL 6941             
  7509  f1             POP AF                
  750A  2815           JR Z,7521             
  750C  f1             POP AF                
  750D  cbcf           SET 1,A               
  750F  f5             PUSH AF               
  7510  cddf15         CALL 15DF             
  7513  f5             PUSH AF               
  7514  cdbb77         CALL 77BB             
  7517  f1             POP AF                
  7518  c44914         CALL NZ,1449          
  751B  cd6169         CALL 6961             
  751E  cd7a69         CALL 697A             
L05_7521:      ; vient de 05:750A
  7521  cd3968         CALL 6839             
  7524  cd6014         CALL 1460             
  7527  ca8976         JP Z,7689             
  752A  cde877         CALL 77E8             
  752D  cd7e10         CALL 107E             ; _OP1TOOP4
  7530  cd6968         CALL 6869             
  7533  cd1310         CALL 1013             
  7536  d27376         JP NC,7673            
  7539  f1             POP AF                
  753A  d1             POP DE                
  753B  d5             PUSH DE               
  753C  f5             PUSH AF               
  753D  21f301         LD HL,01F3            
  7540  b7             OR A                  
  7541  ed52           SBC HL,DE             
  7543  da2076         JP C,7620             
  7546  cd3968         CALL 6839             
  7549  cd7568         CALL 6875             
  754C  cd5c17         CALL 175C             
  754F  cd0e11         CALL 110E             ; _OP1TOOP6
  7552  cd6268         CALL 6862             
  7555  cd4f68         CALL 684F             
  7558  cd8c39         CALL 398C             ; _FPSUB
  755B  cd3468         CALL 6834             
  755E  ef             RST 28                
  755F  cddf15         CALL 15DF             
  7562  280b           JR Z,756F             
  7564  cd8e3d         CALL 3D8E             
  7567  3ac0c0         LD A,(C0C0)           ; _OP6
  756A  ee80           XOR 80                
  756C  32c0c0         LD (C0C0),A           ; _OP6
L05_756F:      ; vient de 05:7562
  756F  cd1611         CALL 1116             ; _OP1TOOP5
  7572  cdae77         CALL 77AE             
  7575  c1             POP BC                
  7576  d1             POP DE                
  7577  f1             POP AF                
  7578  3c             INC A                 
  7579  f5             PUSH AF               
  757A  d5             PUSH DE               
  757B  c5             PUSH BC               
  757C  fe04           CP 04                 
  757E  3823           JR C,75A3             
  7580  cb48           BIT 1,B               
  7582  280f           JR Z,7593             
  7584  cd6e68         CALL 686E             
  7587  cdaa11         CALL 11AA             ; _OP2SET8
  758A  ef             RST 28                
  758B  cd0968         CALL 6809             
  758E  cd1310         CALL 1013             
  7591  3059           JR NC,75EC            
L05_7593:      ; vient de 05:7582
  7593  c1             POP BC                
  7594  e1             POP HL                
  7595  f1             POP AF                
  7596  af             XOR A                 
  7597  f5             PUSH AF               
  7598  e5             PUSH HL               
  7599  c5             PUSH BC               
  759A  cd6e68         CALL 686E             
  759D  cdea15         CALL 15EA             
  75A0  cd1969         CALL 6919             
L05_75A3:      ; vient de 05:757E
  75A3  cdda10         CALL 10DA             ; _OP6TOOP1
  75A6  cd9010         CALL 1090             ; _OP4TOOP2
  75A9  ef             RST 28                
  75AA  cdb210         CALL 10B2             ; _OP5TOOP2
  75AD  cd1310         CALL 1013             
  75B0  380e           JR C,75C0             
  75B2  cddf10         CALL 10DF             ; _OP4TOOP1
  75B5  cd6968         CALL 6869             
  75B8  3a94c0         LD A,(C094)           ; _OP2
  75BB  3289c0         LD (C089),A           ; _OP1
  75BE  1841           JR 7601               

L05_75C0:      ; vient de 05:75B0
  75C0  f1             POP AF                
  75C1  f5             PUSH AF               
  75C2  cb4f           BIT 1,A               
  75C4  2805           JR Z,75CB             
  75C6  cd6e68         CALL 686E             
  75C9  1813           JR 75DE               

L05_75CB:      ; vient de 05:75C4
  75CB  cd5d68         CALL 685D             
  75CE  3ac0c0         LD A,(C0C0)           ; _OP6
  75D1  e680           AND 80                
  75D3  f5             PUSH AF               
  75D4  cc8168         CALL Z,6881           
  75D7  f1             POP AF                
  75D8  c49768         CALL NZ,6897          
  75DB  cd8c39         CALL 398C             ; _FPSUB
L05_75DE:      ; vient de 05:75C9
  75DE  cdd210         CALL 10D2             ; _OP6TOOP2
  75E1  ef             RST 28                
  75E2  cdb210         CALL 10B2             ; _OP5TOOP2
  75E5  cd1910         CALL 1019             
  75E8  3802           JR C,75EC             
  75EA  200c           JR NZ,75F8            
L05_75EC:      ; vient de 05:7591, 05:75E8, 05:765A
  75EC  cd6268         CALL 6862             
  75EF  cd4068         CALL 6840             
  75F2  f7             RST 30                
  75F3  cd9e39         CALL 399E             ; _TIMESPT5
  75F6  180d           JR 7605               

L05_75F8:      ; vient de 05:75EA
  75F8  cde410         CALL 10E4             ; _OP5TOOP1
  75FB  cdd210         CALL 10D2             ; _OP6TOOP2
  75FE  cda439         CALL 39A4             ; _FPDIV
L05_7601:      ; vient de 05:75BE
  7601  cd5d68         CALL 685D             
  7604  f7             RST 30                
L05_7605:      ; vient de 05:75F6
  7605  cd3d69         CALL 693D             
  7608  cdff76         CALL 76FF             
  760B  d1             POP DE                
  760C  e1             POP HL                
  760D  23             INC HL                
  760E  e5             PUSH HL               
  760F  d5             PUSH DE               
  7610  3052           JR NC,7664            
  7612  01f301         LD BC,01F3            
  7615  b7             OR A                  
  7616  ed42           SBC HL,BC             
  7618  381b           JR C,7635             
  761A  cd4868         CALL 6848             
  761D  cd1578         CALL 7815             
L05_7620:      ; vient de 05:7543
  7620  3e9c           LD A,9C               
L05_7622:      ; solveur : lève l'erreur de numéro A ; vient de 05:7135, 05:762F, 05:7633, 05:7686, 05:778A
  7622  f5             PUSH AF               
  7623  cda368         CALL 68A3             
  7626  cdc43d         CALL 3DC4             
  7629  f1             POP AF                
  762A  c3130f         JP 0F13               

L05_762D:      ; solveur : erreur NO SIGN CHNG ; vient de 05:73B2, 05:7662, 05:7679
  762D  3e9b           LD A,9B               
  762F  18f1           JR 7622               

L05_7631:      ; solveur : erreur BAD GUESS ; vient de 05:7172, 05:7202, 05:7277, 05:7291, 05:7831
  7631  3e9d           LD A,9D               
  7633  18ed           JR 7622               

L05_7635:      ; vient de 05:7618
  7635  cd4b78         CALL 784B             
  7638  cdbb77         CALL 77BB             
  763B  cd1910         CALL 1019             
  763E  f5             PUSH AF               
  763F  cdbb77         CALL 77BB             
  7642  f1             POP AF                
  7643  f5             PUSH AF               
  7644  dc7a69         CALL C,697A           
  7647  f1             POP AF                
  7648  d47669         CALL NC,6976          
  764B  cd8c39         CALL 398C             ; _FPSUB
  764E  cd7e10         CALL 107E             ; _OP1TOOP4
  7651  cde877         CALL 77E8             
  7654  cd9010         CALL 1090             ; _OP4TOOP2
  7657  cd1310         CALL 1013             
  765A  3890           JR C,75EC             
  765C  cd4868         CALL 6848             
  765F  cd1578         CALL 7815             
  7662  18c9           JR 762D               

L05_7664:      ; vient de 05:7610
  7664  cd3069         CALL 6930             
  7667  cd9b76         CALL 769B             
  766A  c2d774         JP NZ,74D7            
  766D  cd4b78         CALL 784B             
  7670  c3d774         JP 74D7               

L05_7673:      ; solveur : fin, range b ; NO SIGN CHNG ou SINGULARITY selon les valeurs gardées ; vient de 05:7536
  7673  cd0f78         CALL 780F             
  7676  cd9b76         CALL 769B             
  7679  28b2           JR Z,762D             
  767B  cdfb67         CALL 67FB             
  767E  cd3468         CALL 6834             
  7681  cd1310         CALL 1013             
  7684  3e9a           LD A,9A               
  7686  da2276         JP C,7622             
L05_7689:      ; vient de 05:7527
  7689  f1             POP AF                
  768A  f1             POP AF                
L05_768B:      ; vient de 05:71EC, 05:72B2
  768B  f1             POP AF                
  768C  cda368         CALL 68A3             
  768F  cdc43d         CALL 3DC4             
  7692  cd0f78         CALL 780F             
  7695  118c00         LD DE,008C            
  7698  c30222         JP 2202               

L05_769B:      ; solveur : NZ si OP1 et OP2 sont de signes opposés ; vient de 05:73BC, 05:7494, 05:74F9, 05:7667, 05:7676
  769B  cd2468         CALL 6824             
  769E  cd3468         CALL 6834             
L05_76A1:      ; vient de 05:7870
  76A1  3a89c0         LD A,(C089)           ; _OP1
  76A4  e680           AND 80                
  76A6  47             LD B,A                
  76A7  3a94c0         LD A,(C094)           ; _OP2
  76AA  e680           AND 80                
  76AC  a8             XOR B                 
  76AD  c9             RET                   

L05_76AE:      ; solveur : critère d'arrêt, demi-écart <= 1E-13 fois le point ; vient de 05:722E, 05:72C1
  76AE  cdbb77         CALL 77BB             
L05_76B1:      ; vient de 05:732F, 05:7394
  76B1  cd7e10         CALL 107E             ; _OP1TOOP4
  76B4  cd4a22         CALL 224A             
  76B7  cd5c17         CALL 175C             
  76BA  cd9e39         CALL 399E             ; _TIMESPT5
  76BD  cd1611         CALL 1116             ; _OP1TOOP5
  76C0  cdea15         CALL 15EA             
  76C3  3aaac0         LD A,(C0AA)           ; _OP4
  76C6  b7             OR A                  
  76C7  200f           JR NZ,76D8            
  76C9  214a77         LD HL,774A            
  76CC  cd0e10         CALL 100E             
  76CF  3802           JR C,76D3             
  76D1  2005           JR NZ,76D8            
L05_76D3:      ; vient de 05:76CF, 05:76E9, 05:76EB
  76D3  cdf321         CALL 21F3             
  76D6  37             SCF                   
  76D7  c9             RET                   

L05_76D8:      ; vient de 05:76C7, 05:76D1
  76D8  cddf10         CALL 10DF             ; _OP4TOOP1
  76DB  215e77         LD HL,775E            
  76DE  cd9411         CALL 1194             ; _MOV10TOOP2
  76E1  ef             RST 28                
  76E2  cf             RST 08                
  76E3  cde410         CALL 10E4             ; _OP5TOOP1
  76E6  cd1310         CALL 1013             
  76E9  38e8           JR C,76D3             
  76EB  28e6           JR Z,76D3             
  76ED  cddf10         CALL 10DF             ; _OP4TOOP1
  76F0  cdd621         CALL 21D6             
  76F3  f7             RST 30                
  76F4  cd9e39         CALL 399E             ; _TIMESPT5
  76F7  cd0269         CALL 6902             
  76FA  af             XOR A                 
  76FB  c9             RET                   

L05_76FC:      ; vient de 05:7274, 05:72C6, 05:72DE
  76FC  cd3d69         CALL 693D             
L05_76FF:      ; solveur : évalue la fonction au point de OP1, retenue mise si le point est sans valeur ; solveur : calcule la fonction ; retenue si erreur 1 à 5 ou résultat non réel ; 14 références
  76FF  cd6014         CALL 1460             
  7702  2808           JR Z,770C             
  7704  cd1216         CALL 1612             
  7707  cd6014         CALL 1460             
  770A  282c           JR Z,7738             
L05_770C:      ; vient de 05:7702
  770C  cd1578         CALL 7815             
  770F  cdbb68         CALL 68BB             
  7712  2a93d2         LD HL,(D293)          
  7715  e5             PUSH HL               
  7716  213d77         LD HL,773D            
  7719  cd410f         CALL 0F41             
  771C  cdd631         CALL 31D6             
  771F  cd1a17         CALL 171A             
  7722  cd670f         CALL 0F67             
  7725  e1             POP HL                
  7726  2293d2         LD (D293),HL          
  7729  cdd716         CALL 16D7             
  772C  3a89c0         LD A,(C089)           ; _OP1
L05_772F:      ; vient de 05:7748
  772F  cd2117         CALL 1721             
  7732  e61f           AND 1F                
  7734  cdd016         CALL 16D0             
  7737  c8             RET Z                 
L05_7738:      ; vient de 05:770A
  7738  cdd016         CALL 16D0             
  773B  37             SCF                   
  773C  c9             RET                   

L05_773D:      ; reprise après une erreur, filet posé en 05:7716 ; solveur : filet d'erreur du calcul de la fonction, erreurs 1 à 5 absorbées
  773D  d1             POP DE                
  773E  fe86           CP 86                 
  7740  d2160f         JP NC,0F16            
  7743  cd7c34         CALL 347C             
  7746  3e01           LD A,01               
  7748  18e5           JR 772F               

  774A  db 00h,9Dh,FBh,10h,00h,00h,00h,00h,00h,00h   ; nombre 1.0e-99

  7754  db 00h,F2h,FBh,50h,00h,00h,00h,00h,00h,00h   ; nombre 5.0e-14

  775E  db 00h,F3h,FBh,10h,00h,00h,00h,00h,00h,00h   ; nombre 1.0e-13

  7768  db 00h,F9h,FBh,10h,00h,00h,00h,00h,00h,00h   ; nombre 1.0e-7

L05_7772:      ; vient de 05:70DE, 05:70F1, 05:7107, 05:7119
  7772  216e00         LD HL,006E            
  7775  cd2d22         CALL 222D             
  7778  cbbc           RES 7,H               
  777A  22dfc9         LD (C9DF),HL          
  777D  210000         LD HL,0000            
  7780  c9             RET                   

L05_7781:      ; solveur : la liste doit avoir deux éléments, sinon DIMENSION ; vient de 05:7111, 05:7158
  7781  cd943d         CALL 3D94             
  7784  f5             PUSH AF               
  7785  7b             LD A,E                
  7786  fe02           CP 02                 
L05_7788:      ; vient de 05:778F
  7788  3e8d           LD A,8D               
  778A  c22276         JP NZ,7622            
  778D  7a             LD A,D                
  778E  b7             OR A                  
  778F  20f7           JR NZ,7788            
  7791  f1             POP AF                
  7792  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
  7795  cd8a38         CALL 388A             
  7798  c9             RET                   

L05_7799:      ; vient de 05:7271, 05:7288
  7799  215e77         LD HL,775E            
  779C  e7             RST 20                
  779D  cd6514         CALL 1465             
  77A0  2004           JR NZ,77A6            
  77A2  cd8e3d         CALL 3D8E             
  77A5  c9             RET                   

L05_77A6:      ; vient de 05:77A0
  77A6  ef             RST 28                
  77A7  cdea15         CALL 15EA             
  77AA  cd5c17         CALL 175C             
  77AD  c9             RET                   

L05_77AE:      ; vient de 05:73DC, 05:7462, 05:7572, 05:783F
  77AE  cd6268         CALL 6862             
  77B1  cd3468         CALL 6834             
L05_77B4:      ; vient de 05:74B6
  77B4  cd5d69         CALL 695D             
  77B7  cdf668         CALL 68F6             
  77BA  c9             RET                   

L05_77BB:      ; 8 références
  77BB  cd6268         CALL 6862             
  77BE  cd4068         CALL 6840             
  77C1  c9             RET                   

L05_77C2:      ; vient de 05:7488
  77C2  cd0968         CALL 6809             
  77C5  cdfb67         CALL 67FB             
L05_77C8:      ; vient de 05:7442, 05:7848
  77C8  cd3d69         CALL 693D             
  77CB  cd4d69         CALL 694D             
  77CE  c9             RET                   

L05_77CF:      ; solveur : retenue si OP1 sort des bornes ; vient de 05:7308, 05:736D, 05:73F3
  77CF  cdaa10         CALL 10AA             ; _OP1TOOP3
  77D2  cd9268         CALL 6892             
  77D5  cd1910         CALL 1019             
  77D8  d8             RET C                 
  77D9  cda210         CALL 10A2             ; _OP3TOOP2
  77DC  cd8168         CALL 6881             
  77DF  cd1910         CALL 1019             
  77E2  d8             RET C                 
  77E3  cde910         CALL 10E9             ; _OP3TOOP1
  77E6  af             XOR A                 
  77E7  c9             RET                   

L05_77E8:      ; solveur : tolérance 1E-13 × |b|, ou 1E-999 si b est nul ; vient de 05:752A, 05:7651
  77E8  cd6268         CALL 6862             
  77EB  cd6014         CALL 1460             
  77EE  2815           JR Z,7805             
  77F0  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  77F3  110d00         LD DE,000D            
  77F6  b7             OR A                  
  77F7  ed52           SBC HL,DE             
  77F9  eb             EX DE,HL              
  77FA  2119f8         LD HL,F819            
  77FD  b7             OR A                  
  77FE  ed52           SBC HL,DE             
  7800  3003           JR NC,7805            
  7802  eb             EX DE,HL              
  7803  1806           JR 780B               

L05_7805:      ; vient de 05:77EE, 05:7800
  7805  cdc711         CALL 11C7             ; _op1set1
  7808  2119f8         LD HL,F819            
L05_780B:      ; vient de 05:7803
  780B  228ac0         LD (C08A),HL          ; _OP1EXPM
  780E  c9             RET                   

L05_780F:      ; vient de 05:7673, 05:7692
  780F  cd6268         CALL 6862             
  7812  cd1216         CALL 1612             
L05_7815:      ; vient de 05:761D, 05:765F, 05:770C
  7815  2aecc9         LD HL,(C9EC)          
  7818  3aebc9         LD A,(C9EB)           
  781B  cd1835         CALL 3518             ; _ABS_MOVFROP1_SET_D
  781E  c9             RET                   

L05_781F:      ; solveur : point hors des bornes, erreur BAD GUESS ; vient de 05:71BB, 05:71C1
  781F  cdaa10         CALL 10AA             ; _OP1TOOP3
  7822  cd9268         CALL 6892             
  7825  cd2e78         CALL 782E             
  7828  cda210         CALL 10A2             ; _OP3TOOP2
  782B  cd8168         CALL 6881             
L05_782E:      ; vient de 05:7825
  782E  cd1910         CALL 1019             
  7831  da3176         JP C,7631             
  7834  c9             RET                   

L05_7835:      ; solveur : met en b le point où |f| est le plus petit ; vient de 05:7499, 05:74D7
  7835  cd2468         CALL 6824             
  7838  cd3468         CALL 6834             
  783B  cd1310         CALL 1013             
  783E  d0             RET NC                
  783F  cdae77         CALL 77AE             
  7842  cd4868         CALL 6848             
  7845  cd1c68         CALL 681C             
  7848  cdc877         CALL 77C8             
L05_784B:      ; vient de 05:7635, 05:766D
  784B  cd5468         CALL 6854             
  784E  cd3969         CALL 6939             
  7851  cd7a68         CALL 687A             
  7854  cd2769         CALL 6927             
  7857  c9             RET                   

L05_7858:      ; solveur : évalue une borne ; retenue si elle n'a pas de valeur ou pas de signe opposé au meilleur point ; vient de 05:749F, 05:74A7
  7858  cd4f22         CALL 224F             
  785B  cdff76         CALL 76FF             
  785E  f5             PUSH AF               
  785F  11f6ff         LD DE,FFF6            
  7862  19             ADD HL,DE             
  7863  22dfc9         LD (C9DF),HL          
  7866  f1             POP AF                
L05_7867:      ; vient de 05:7874
  7867  f5             PUSH AF               
  7868  dcf321         CALL C,21F3           
  786B  f1             POP AF                
  786C  d8             RET C                 
  786D  cd3468         CALL 6834             
  7870  cda176         CALL 76A1             
  7873  37             SCF                   
  7874  28f1           JR Z,7867             
  7876  cd2769         CALL 6927             
  7879  cddb21         CALL 21DB             
  787C  cd3969         CALL 6939             
  787F  af             XOR A                 
  7880  c9             RET                   

L05_7881:      ; solveur : second point sous l'estimation, au moins la borne basse ; vient de 05:7199, 05:71CC
  7881  cd5d68         CALL 685D             
  7884  216877         LD HL,7768            
  7887  e7             RST 20                
  7888  cd6514         CALL 1465             
  788B  2804           JR Z,7891             
  788D  ef             RST 28                
  788E  cdea15         CALL 15EA             
L05_7891:      ; vient de 05:788B
  7891  cd5c17         CALL 175C             
  7894  cd9268         CALL 6892             
  7897  cdad78         CALL 78AD             
  789A  cd3d69         CALL 693D             
  789D  c9             RET                   

L05_789E:      ; OP1 = min(OP1, OP2) ; vient de 05:48CA, 05:48E7, 05:71B2
  789E  cdaa10         CALL 10AA             ; _OP1TOOP3
  78A1  cd8710         CALL 1087             ; _OP2TOOP4
  78A4  cd1910         CALL 1019             
  78A7  dae910         JP C,10E9             ; _OP3TOOP1
  78AA  c3df10         JP 10DF               ; _OP4TOOP1

L05_78AD:      ; OP1 = max(OP1, OP2) ; 6 références
  78AD  cdaa10         CALL 10AA             ; _OP1TOOP3
  78B0  cd8710         CALL 1087             ; _OP2TOOP4
  78B3  cd1910         CALL 1019             
  78B6  dadf10         JP C,10DF             ; _OP4TOOP1
  78B9  c3e910         JP 10E9               ; _OP3TOOP1

  78BC  ds 1860, FFh            ; remplissage

