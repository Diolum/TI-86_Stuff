; TI-86, ROM prototype 1.6 avec chargeur flash : page 08 (fichier 20000 a 23FFF)
; adresses CPU : 4000h à 7FFFh quand le port 5 vaut 08h
; code atteint par le parcours, code non atteint (marqué), et données typées : chaque octet de la page est classé

L08_4000:      ; utilisée seulement par `_CLine` ; vient de 08:4094, 08:40C8, 08:41E0, 08:420C
  4000  fdcb145e       BIT 3,(IY+20)         
  4004  c8             RET Z                 
  4005  3ac6ce         LD A,(CEC6)           
  4008  fe02           CP 02                 
  400A  3807           JR C,4013             
  400C  fe04           CP 04                 
  400E  3003           JR NC,4013            
  4010  f601           OR 01                 
  4012  c9             RET                   

L08_4013:      ; vient de 08:400A, 08:400E
  4013  af             XOR A                 
  4014  c9             RET                   

L08_4015:      ; utilisée seulement par `_CLine` ; vient de 08:40DC, 08:41F4, 08:4222
  4015  c5             PUSH BC               
  4016  4b             LD C,E                
  4017  47             LD B,A                
  4018  3ac6ce         LD A,(CEC6)           
  401B  fe02           CP 02                 
  401D  7b             LD A,E                
  401E  2806           JR Z,4026             
  4020  fe01           CP 01                 
  4022  2006           JR NZ,402A            
L08_4024:      ; vient de 08:4028
  4024  f1             POP AF                
  4025  c9             RET                   

L08_4026:      ; vient de 08:401E
  4026  fe3f           CP 3F                 
  4028  28fa           JR Z,4024             
L08_402A:      ; vient de 08:4022
  402A  f1             POP AF                
L08_402B:      ; vient de 08:4036
  402B  f5             PUSH AF               
  402C  c5             PUSH BC               
  402D  1603           LD D,03               
  402F  cd1430         CALL 3014             ; _IPoint
  4032  c1             POP BC                
  4033  04             INC B                 
  4034  f1             POP AF                
  4035  b8             CP B                  
  4036  30f3           JR NC,402B            
  4038  c9             RET                   

L08_4039:      ; vient de 08:41D8, 08:41DC
  4039  cdc221         CALL 21C2             
  403C  cdc721         CALL 21C7             
  403F  11b5c0         LD DE,C0B5            ; adresse de _OP5
  4042  21c0c0         LD HL,C0C0            ; adresse de _OP6
  4045  cd4a30         CALL 304A             
  4048  c9             RET                   

  4049  f5             PUSH AF               
  404A  37             SCF                   
  404B  1825           JR 4072               

L08_404D:      ; vient de 08:40B1, 08:40BD
  404D  cd2022         CALL 2220             
  4050  11e2ff         LD DE,FFE2            
  4053  19             ADD HL,DE             
  4054  11f6ff         LD DE,FFF6            
  4057  eb             EX DE,HL              
  4058  19             ADD HL,DE             
  4059  eb             EX DE,HL              
  405A  cd3830         CALL 3038             
  405D  f5             PUSH AF               
  405E  cd3230         CALL 3032             
  4061  e1             POP HL                
  4062  6f             LD L,A                
  4063  c9             RET                   

_CLine:      ; 10 références
  4064  fdcb145e       BIT 3,(IY+20)         
  4068  2800           JR Z,406A             
L08_406A:      ; vient de 08:4068
  406A  cd8d22         CALL 228D             
  406D  cd9c22         CALL 229C             
L08_4070:      ; trace un segment entre deux points pris sur la pile des valeurs (quatre nombres) ; vient de 00:2FD2
  4070  f5             PUSH AF               
  4071  b7             OR A                  
L08_4072:      ; vient de 08:404B
  4072  c5             PUSH BC               
  4073  d5             PUSH DE               
  4074  e5             PUSH HL               
  4075  f5             PUSH AF               
  4076  0e01           LD C,01               
  4078  c5             PUSH BC               
  4079  dd210000       LD IX,0000            
  407D  dd39           ADD IX,SP             
  407F  3e0a           LD A,0A               
  4081  f5             PUSH AF               
  4082  11e2ff         LD DE,FFE2            
  4085  cd2630         CALL 3026             
  4088  c24042         JP NZ,4240            
  408B  11f6ff         LD DE,FFF6            
  408E  cd2630         CALL 3026             
  4091  c23042         JP NZ,4230            
  4094  cd0040         CALL 4000             
  4097  2818           JR Z,40B1             
  4099  cd2523         CALL 2325             
  409C  1189c0         LD DE,C089            ; adresse de _OP1
  409F  cd5c30         CALL 305C             
  40A2  32c7ce         LD (CEC7),A           
  40A5  cd7823         CALL 2378             
  40A8  1189c0         LD DE,C089            ; adresse de _OP1
  40AB  cd5c30         CALL 305C             
  40AE  32c8ce         LD (CEC8),A           
L08_40B1:      ; vient de 08:4097
  40B1  cd4d40         CALL 404D             
  40B4  22c9ce         LD (CEC9),HL          
L08_40B7:      ; vient de 08:41C6, 08:41D5
  40B7  f1             POP AF                
  40B8  3d             DEC A                 
  40B9  f5             PUSH AF               
  40BA  ca4943         JP Z,4349             
  40BD  cd4d40         CALL 404D             
  40C0  a4             AND H                 
  40C1  2823           JR Z,40E6             
  40C3  fe04           CP 04                 
  40C5  3018           JR NC,40DF            
  40C7  f5             PUSH AF               
  40C8  cd0040         CALL 4000             
  40CB  ca4843         JP Z,4348             
  40CE  3ac8ce         LD A,(CEC8)           
  40D1  47             LD B,A                
  40D2  3ac7ce         LD A,(CEC7)           
  40D5  e1             POP HL                
  40D6  cb44           BIT 0,H               
  40D8  2808           JR Z,40E2             
  40DA  1e3f           LD E,3F               
L08_40DC:      ; vient de 08:40E4
  40DC  cd1540         CALL 4015             
L08_40DF:      ; vient de 08:40C5
  40DF  c34943         JP 4349               

L08_40E2:      ; vient de 08:40D8
  40E2  1e01           LD E,01               
  40E4  18f6           JR 40DC               

L08_40E6:      ; vient de 08:40C1
  40E6  7c             LD A,H                
  40E7  b5             OR L                  
  40E8  cad841         JP Z,41D8             
  40EB  e5             PUSH HL               
  40EC  3e01           LD A,01               
  40EE  2a8dd2         LD HL,(D28D)          
  40F1  11e2ff         LD DE,FFE2            
  40F4  19             ADD HL,DE             
  40F5  cd8445         CALL 4584             
  40F8  11f6ff         LD DE,FFF6            
  40FB  19             ADD HL,DE             
  40FC  cd1947         CALL 4719             
  40FF  ddcb0046       BIT 0,(IX+0)          
  4103  283c           JR Z,4141             
  4105  ddcb0086       RES 0,(IX+0)          
  4109  cd7823         CALL 2378             
  410C  cd1d23         CALL 231D             
  410F  060c           LD B,0C               
  4111  cd1143         CALL 4311             
  4114  cd8c39         CALL 398C             ; _FPSUB
  4117  cd6014         CALL 1460             
  411A  2006           JR NZ,4122            
L08_411C:      ; vient de 08:4136
  411C  ddcb00d6       SET 2,(IX+0)          
  4120  181f           JR 4141               

L08_4122:      ; vient de 08:411A
  4122  cd1611         CALL 1116             ; _OP1TOOP5
  4125  cd5423         CALL 2354             
  4128  cd8223         CALL 2382             
  412B  0603           LD B,03               
  412D  cd1143         CALL 4311             
  4130  cd8c39         CALL 398C             ; _FPSUB
  4133  cd6014         CALL 1460             
  4136  28e4           JR Z,411C             
  4138  cdb210         CALL 10B2             ; _OP5TOOP2
  413B  cda439         CALL 39A4             ; _FPDIV
  413E  cd0e11         CALL 110E             ; _OP1TOOP6
L08_4141:      ; vient de 08:4103, 08:4120
  4141  e1             POP HL                
  4142  ddcb004e       BIT 1,(IX+0)          
  4146  2008           JR NZ,4150            
  4148  af             XOR A                 
  4149  b4             OR H                  
  414A  2013           JR NZ,415F            
  414C  ddcb00ce       SET 1,(IX+0)          
L08_4150:      ; vient de 08:4146
  4150  e5             PUSH HL               
  4151  cd2d24         CALL 242D             
  4154  cbbc           RES 7,H               
  4156  22ebc0         LD (C0EB),HL          
  4159  19             ADD HL,DE             
  415A  22e8c0         LD (C0E8),HL          
  415D  e1             POP HL                
  415E  65             LD H,L                
L08_415F:      ; vient de 08:414A
  415F  cb44           BIT 0,H               
  4161  2815           JR Z,4178             
  4163  2a65c5         LD HL,(C565)          
L08_4166:      ; vient de 08:417F
  4166  22ebc0         LD (C0EB),HL          
  4169  ddcb0056       BIT 2,(IX+0)          
  416D  2038           JR NZ,41A7            
  416F  37             SCF                   
  4170  cd5842         CALL 4258             
  4173  1189c0         LD DE,C089            ; adresse de _OP1
  4176  1838           JR 41B0               

L08_4178:      ; vient de 08:4161
  4178  cb4c           BIT 1,H               
  417A  2805           JR Z,4181             
  417C  2a63c5         LD HL,(C563)          
  417F  18e5           JR 4166               

L08_4181:      ; vient de 08:417A
  4181  cb54           BIT 2,H               
  4183  2806           JR Z,418B             
  4185  ed5b5fc5       LD DE,(C55F)          
  4189  1808           JR 4193               

L08_418B:      ; vient de 08:4183
  418B  cb5c           BIT 3,H               
  418D  2818           JR Z,41A7             
  418F  ed5b5dc5       LD DE,(C55D)          
L08_4193:      ; vient de 08:4189
  4193  ddcb0056       BIT 2,(IX+0)          
  4197  2017           JR NZ,41B0            
  4199  eb             EX DE,HL              
  419A  22e8c0         LD (C0E8),HL          
  419D  b7             OR A                  
  419E  cd5842         CALL 4258             
  41A1  2189c0         LD HL,C089            ; adresse de _OP1
  41A4  22ebc0         LD (C0EB),HL          
L08_41A7:      ; vient de 08:416D, 08:418D
  41A7  ed5be8c0       LD DE,(C0E8)          
  41AB  cbfa           SET 7,D               
  41AD  cd0f22         CALL 220F             ; _RAM_PAGE_1
L08_41B0:      ; vient de 08:4176, 08:4197
  41B0  ddcb004e       BIT 1,(IX+0)          
  41B4  2013           JR NZ,41C9            
  41B6  cdeb23         CALL 23EB             
  41B9  ed5bebc0       LD DE,(C0EB)          
  41BD  cbfa           SET 7,D               
  41BF  cdd923         CALL 23D9             
  41C2  ddcb00de       SET 3,(IX+0)          
  41C6  c3b740         JP 40B7               

L08_41C9:      ; vient de 08:41B4
  41C9  cdc023         CALL 23C0             
  41CC  ed5bebc0       LD DE,(C0EB)          
  41D0  cbfa           SET 7,D               
  41D2  cda323         CALL 23A3             
  41D5  c3b740         JP 40B7               

L08_41D8:      ; vient de 08:40E8
  41D8  cd3940         CALL 4039             
  41DB  c5             PUSH BC               
  41DC  cd3940         CALL 4039             
  41DF  c5             PUSH BC               
  41E0  cd0040         CALL 4000             
  41E3  2818           JR Z,41FD             
  41E5  3ac7ce         LD A,(CEC7)           
  41E8  b8             CP B                  
  41E9  2812           JR Z,41FD             
  41EB  2ac9ce         LD HL,(CEC9)          
  41EE  cb44           BIT 0,H               
  41F0  2807           JR Z,41F9             
  41F2  1e3f           LD E,3F               
L08_41F4:      ; vient de 08:41FB
  41F4  cd1540         CALL 4015             
  41F7  1804           JR 41FD               

L08_41F9:      ; vient de 08:41F0
  41F9  1e01           LD E,01               
  41FB  18f7           JR 41F4               

L08_41FD:      ; vient de 08:41E3, 08:41E9, 08:41F7
  41FD  c1             POP BC                
  41FE  d1             POP DE                
  41FF  e1             POP HL                
  4200  e1             POP HL                
  4201  f1             POP AF                
  4202  2601           LD H,01               
  4204  3001           JR NC,4207            
  4206  25             DEC H                 
L08_4207:      ; vient de 08:4204
  4207  d5             PUSH DE               
  4208  cd482f         CALL 2F48             ; _ILine
  420B  d1             POP DE                
  420C  cd0040         CALL 4000             
  420F  2842           JR Z,4253             
  4211  3ac8ce         LD A,(CEC8)           
  4214  ba             CP D                  
  4215  283c           JR Z,4253             
  4217  47             LD B,A                
  4218  7a             LD A,D                
  4219  2ac9ce         LD HL,(CEC9)          
  421C  cb45           BIT 0,L               
  421E  2807           JR Z,4227             
  4220  1e3f           LD E,3F               
L08_4222:      ; vient de 08:4229
  4222  cd1540         CALL 4015             
  4225  182c           JR 4253               

L08_4227:      ; vient de 08:421E
  4227  1e01           LD E,01               
  4229  18f7           JR 4222               

  422B  cd482f         CALL 2F48             ; _ILine
  422E  1823           JR 4253               

L08_4230:      ; vient de 08:4091, 08:42B3
  4230  cdf021         CALL 21F0             
  4233  e1             POP HL                
  4234  e1             POP HL                
  4235  f1             POP AF                
  4236  3e01           LD A,01               
  4238  3001           JR NC,423B            
  423A  3d             DEC A                 
L08_423B:      ; vient de 08:4238
  423B  cd4430         CALL 3044             
  423E  1813           JR 4253               

L08_4240:      ; vient de 08:4088, 08:42AD, 08:42B6
  4240  e1             POP HL                
  4241  e1             POP HL                
  4242  f1             POP AF                
  4243  3e01           LD A,01               
  4245  3001           JR NC,4248            
  4247  3d             DEC A                 
L08_4248:      ; vient de 08:4245
  4248  cd4430         CALL 3044             
  424B  cdf021         CALL 21F0             
  424E  1803           JR 4253               

L08_4250:      ; vient de 08:434F
  4250  e1             POP HL                
  4251  e1             POP HL                
  4252  f1             POP AF                
L08_4253:      ; 6 références
  4253  e1             POP HL                
  4254  d1             POP DE                
  4255  c1             POP BC                
  4256  f1             POP AF                
  4257  c9             RET                   

L08_4258:      ; vient de 08:4170, 08:419E
  4258  f5             PUSH AF               
  4259  e7             RST 20                
  425A  2a8dd2         LD HL,(D28D)          
  425D  11d8ff         LD DE,FFD8            
  4260  19             ADD HL,DE             
  4261  cd0d22         CALL 220D             
  4264  eb             EX DE,HL              
  4265  210a00         LD HL,000A            
  4268  19             ADD HL,DE             
  4269  cbfc           SET 7,H               
  426B  f1             POP AF                
  426C  f5             PUSH AF               
  426D  3801           JR C,4270             
  426F  eb             EX DE,HL              
L08_4270:      ; vient de 08:426D
  4270  e5             PUSH HL               
  4271  011400         LD BC,0014            
  4274  09             ADD HL,BC             
  4275  23             INC HL                
  4276  4e             LD C,(HL)             
  4277  23             INC HL                
  4278  46             LD B,(HL)             
  4279  23             INC HL                
  427A  7e             LD A,(HL)             
  427B  e1             POP HL                
  427C  b7             OR A                  
  427D  283e           JR Z,42BD             
  427F  cd6014         CALL 1460             
  4282  2840           JR Z,42C4             
  4284  d5             PUSH DE               
  4285  e5             PUSH HL               
  4286  c5             PUSH BC               
  4287  cd9411         CALL 1194             ; _MOV10TOOP2
  428A  cd6514         CALL 1465             
  428D  2829           JR Z,42B8             
  428F  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  4292  110d00         LD DE,000D            
  4295  19             ADD HL,DE             
  4296  ed5b95c0       LD DE,(C095)          ; _OP2EXPM
  429A  cd0701         CALL 0107             
  429D  c1             POP BC                
  429E  3041           JR NC,42E1            
  42A0  b7             OR A                  
  42A1  ed42           SBC HL,BC             
  42A3  e1             POP HL                
  42A4  d1             POP DE                
  42A5  3016           JR NC,42BD            
  42A7  f1             POP AF                
  42A8  e1             POP HL                
  42A9  ddcb005e       BIT 3,(IX+0)          
  42AD  2091           JR NZ,4240            
  42AF  ddcb004e       BIT 1,(IX+0)          
  42B3  c23042         JP NZ,4230            
  42B6  1888           JR 4240               

L08_42B8:      ; vient de 08:428D
  42B8  c1             POP BC                
L08_42B9:      ; vient de 08:42E3
  42B9  e1             POP HL                
  42BA  d1             POP DE                
  42BB  1807           JR 42C4               

L08_42BD:      ; vient de 08:427D, 08:42A5, 08:430F
  42BD  011400         LD BC,0014            
  42C0  09             ADD HL,BC             
  42C1  eb             EX DE,HL              
  42C2  09             ADD HL,BC             
  42C3  eb             EX DE,HL              
L08_42C4:      ; vient de 08:4282, 08:42BB, 08:430D
  42C4  f1             POP AF                
  42C5  d5             PUSH DE               
  42C6  f5             PUSH AF               
  42C7  cd2030         CALL 3020             
  42CA  cdd210         CALL 10D2             ; _OP6TOOP2
  42CD  f1             POP AF                
  42CE  f5             PUSH AF               
  42CF  dca439         CALL C,39A4           ; _FPDIV
  42D2  f1             POP AF                
  42D3  d4bc3f         CALL NC,3FBC          ; _FPMULT
  42D6  e1             POP HL                
  42D7  cd1a30         CALL 301A             
  42DA  2189c0         LD HL,C089            ; adresse de _OP1
  42DD  cd2c30         CALL 302C             
  42E0  c9             RET                   

L08_42E1:      ; vient de 08:429E
  42E1  ed42           SBC HL,BC             
  42E3  38d4           JR C,42B9             
  42E5  010d00         LD BC,000D            
  42E8  ed42           SBC HL,BC             
  42EA  3007           JR NC,42F3            
  42EC  eb             EX DE,HL              
  42ED  210000         LD HL,0000            
  42F0  b7             OR A                  
  42F1  ed52           SBC HL,DE             
L08_42F3:      ; vient de 08:42EA
  42F3  44             LD B,H                
  42F4  4d             LD C,L                
  42F5  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  42F8  ed5b95c0       LD DE,(C095)          ; _OP2EXPM
  42FC  b7             OR A                  
  42FD  ed52           SBC HL,DE             
  42FF  3007           JR NC,4308            
  4301  eb             EX DE,HL              
  4302  210000         LD HL,0000            
  4305  b7             OR A                  
  4306  ed52           SBC HL,DE             
L08_4308:      ; vient de 08:42FF
  4308  b7             OR A                  
  4309  ed42           SBC HL,BC             
  430B  e1             POP HL                
  430C  d1             POP DE                
  430D  38b5           JR C,42C4             
  430F  18ac           JR 42BD               

L08_4311:      ; vient de 08:4111, 08:412D
  4311  cd6014         CALL 1460             
  4314  c8             RET Z                 
  4315  cd6514         CALL 1465             
  4318  c8             RET Z                 
  4319  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  431C  ed5b95c0       LD DE,(C095)          ; _OP2EXPM
  4320  b7             OR A                  
  4321  ed52           SBC HL,DE             
  4323  381a           JR C,433F             
  4325  110c00         LD DE,000C            
  4328  ed52           SBC HL,DE             
  432A  d8             RET C                 
L08_432B:      ; vient de 08:4346
  432B  e1             POP HL                
  432C  d1             POP DE                
  432D  f5             PUSH AF               
  432E  7a             LD A,D                
  432F  a0             AND B                 
  4330  2804           JR Z,4336             
  4332  7b             LD A,E                
  4333  a0             AND B                 
  4334  2012           JR NZ,4348            
L08_4336:      ; vient de 08:4330
  4336  f1             POP AF                
  4337  d5             PUSH DE               
  4338  e5             PUSH HL               
  4339  d21c12         JP NC,121C            ; _OP2SET0
  433C  c32112         JP 1221               ; _OP1SET0

L08_433F:      ; vient de 08:4323
  433F  11f5ff         LD DE,FFF5            
  4342  b7             OR A                  
  4343  ed52           SBC HL,DE             
  4345  d0             RET NC                
  4346  18e3           JR 432B               

L08_4348:      ; vient de 08:40CB, 08:4334
  4348  f1             POP AF                
L08_4349:      ; vient de 08:40BA, 08:40DF
  4349  112800         LD DE,0028            
  434C  cd0222         CALL 2202             
  434F  c35042         JP 4250               

L08_4352:      ; vient de 00:3440
  4352  f5             PUSH AF               
  4353  c5             PUSH BC               
  4354  df             RST 18                
  4355  c1             POP BC                
  4356  2a8dd2         LD HL,(D28D)          
  4359  3a21ce         LD A,(CE21)           
  435C  48             LD C,B                
  435D  47             LD B,A                
L08_435E:      ; vient de 08:43A2
  435E  c5             PUSH BC               
  435F  cb41           BIT 0,C               
  4361  f5             PUSH AF               
  4362  11f6ff         LD DE,FFF6            
  4365  19             ADD HL,DE             
  4366  cd0d22         CALL 220D             
  4369  e5             PUSH HL               
  436A  e7             RST 20                
  436B  cd9916         CALL 1699             
  436E  3293c0         LD (C093),A           ; _OP1EXT
  4371  cd4617         CALL 1746             
  4374  e1             POP HL                
  4375  f1             POP AF                
  4376  e5             PUSH HL               
  4377  f5             PUSH AF               
  4378  ed5b8ac0       LD DE,(C08A)          ; _OP1EXPM
  437C  2101fc         LD HL,FC01            
  437F  2005           JR NZ,4386            
  4381  cd0201         CALL 0102             
  4384  2801           JR Z,4387             
L08_4386:      ; vient de 08:437F
  4386  2d             DEC L                 
L08_4387:      ; vient de 08:4384
  4387  b7             OR A                  
  4388  ed52           SBC HL,DE             
  438A  da9c0e         JP C,0E9C             
  438D  cd7614         CALL 1476             
  4390  c29c0e         JP NZ,0E9C            
  4393  cdda3c         CALL 3CDA             ; _CONVOP1
  4396  f1             POP AF                
  4397  e1             POP HL                
  4398  73             LD (HL),E             
  4399  c1             POP BC                
  439A  2806           JR Z,43A2             
  439C  7b             LD A,E                
  439D  fe04           CP 04                 
  439F  d29c0e         JP NC,0E9C            
L08_43A2:      ; vient de 08:439A
  43A2  10ba           DJNZ 435E             
  43A4  3a21ce         LD A,(CE21)           
  43A7  47             LD B,A                
L08_43A8:      ; vient de 08:441F
  43A8  c5             PUSH BC               
  43A9  cb41           BIT 0,C               
  43AB  282a           JR Z,43D7             
  43AD  cdf321         CALL 21F3             
  43B0  7e             LD A,(HL)             
  43B1  216bc8         LD HL,C86B            
  43B4  47             LD B,A                
  43B5  af             XOR A                 
L08_43B6:      ; vient de 08:43B8
  43B6  c61d           ADD A,1D              
  43B8  10fc           DJNZ 43B6             
  43BA  5f             LD E,A                
  43BB  1600           LD D,00               
  43BD  19             ADD HL,DE             
  43BE  c1             POP BC                
  43BF  f1             POP AF                
  43C0  f5             PUSH AF               
  43C1  c5             PUSH BC               
  43C2  3808           JR C,43CC             
  43C4  cb46           BIT 0,(HL)            
  43C6  2856           JR Z,441E             
  43C8  cb86           RES 0,(HL)            
  43CA  1806           JR 43D2               

L08_43CC:      ; vient de 08:43C2
  43CC  cb46           BIT 0,(HL)            
  43CE  204e           JR NZ,441E            
  43D0  cbc6           SET 0,(HL)            
L08_43D2:      ; vient de 08:43CA
  43D2  cdcc00         CALL 00CC             
  43D5  1847           JR 441E               

L08_43D7:      ; vient de 08:43AB
  43D7  cdf321         CALL 21F3             
  43DA  7e             LD A,(HL)             
  43DB  cd1c31         CALL 311C             
  43DE  d7             RST 10                
  43DF  383d           JR C,441E             
  43E1  e5             PUSH HL               
  43E2  eb             EX DE,HL              
  43E3  78             LD A,B                
  43E4  cdae45         CALL 45AE             
  43E7  7a             LD A,D                
  43E8  b3             OR E                  
  43E9  d1             POP DE                
  43EA  2832           JR Z,441E             
  43EC  cdfd00         CALL 00FD             
  43EF  2825           JR Z,4416             
  43F1  d5             PUSH DE               
  43F2  3e79           LD A,79               
  43F4  328bc0         LD (C08B),A           ; _OP1EXPL
  43F7  d7             RST 10                
  43F8  3009           JR NC,4403            
  43FA  210000         LD HL,0000            
  43FD  cd791f         CALL 1F79             ; _CREATEEQU
  4400  e1             POP HL                
  4401  181b           JR 441E               

L08_4403:      ; vient de 08:43F8
  4403  eb             EX DE,HL              
  4404  d5             PUSH DE               
  4405  78             LD A,B                
  4406  cdae45         CALL 45AE             
  4409  7a             LD A,D                
  440A  b3             OR E                  
  440B  d1             POP DE                
  440C  e1             POP HL                
  440D  280f           JR Z,441E             
  440F  c1             POP BC                
  4410  f1             POP AF                
  4411  f5             PUSH AF               
  4412  c5             PUSH BC               
  4413  cd142a         CALL 2A14             
L08_4416:      ; vient de 08:43EF
  4416  eb             EX DE,HL              
  4417  c1             POP BC                
  4418  f1             POP AF                
  4419  f5             PUSH AF               
  441A  c5             PUSH BC               
  441B  cd142a         CALL 2A14             
L08_441E:      ; 7 références
  441E  c1             POP BC                
  441F  1087           DJNZ 43A8             
  4421  f1             POP AF                
  4422  c9             RET                   

L08_4423:      ; vient de 00:3D70
  4423  47             LD B,A                
  4424  3a88d2         LD A,(D288)           
  4427  2a89d2         LD HL,(D289)          
  442A  cd8c46         CALL 468C             
  442D  cd4044         CALL 4440             
  4430  78             LD A,B                
L08_4431:      ; vient de 00:3D28
  4431  47             LD B,A                
  4432  cd0819         CALL 1908             
  4435  cd8c46         CALL 468C             
  4438  329dd2         LD (D29D),A           
  443B  229ed2         LD (D29E),HL          
  443E  78             LD A,B                
  443F  c9             RET                   

L08_4440:      ; range A et HL, trois octets, en D288h ; vient de 08:442D
  4440  3288d2         LD (D288),A           
  4443  2289d2         LD (D289),HL          
  4446  c9             RET                   

L08_4447:      ; vient de 00:3D34
  4447  47             LD B,A                
  4448  cdc946         CALL 46C9             
  444B  cd8c46         CALL 468C             
  444E  cdec46         CALL 46EC             
  4451  cdd046         CALL 46D0             
  4454  cd8c46         CALL 468C             
  4457  cd146f         CALL 6F14             
  445A  cdd746         CALL 46D7             
  445D  cd8c46         CALL 468C             
  4460  cdf346         CALL 46F3             
  4463  cdde46         CALL 46DE             
  4466  cd8c46         CALL 468C             
  4469  cdfa46         CALL 46FA             
  446C  cde546         CALL 46E5             
  446F  cd8c46         CALL 468C             
  4472  cd0147         CALL 4701             
  4475  78             LD A,B                
L08_4476:      ; vient de 00:2A7A
  4476  47             LD B,A                
  4477  3aa5d1         LD A,(D1A5)           
  447A  2aa6d1         LD HL,(D1A6)          
  447D  cd8c46         CALL 468C             
  4480  32a5d1         LD (D1A5),A           
  4483  22a6d1         LD (D1A6),HL          
  4486  cd9945         CALL 4599             
  4489  cd8c46         CALL 468C             
  448C  cd9245         CALL 4592             
  448F  3aebc9         LD A,(C9EB)           
  4492  2aecc9         LD HL,(C9EC)          
  4495  cd8c46         CALL 468C             
  4498  32ebc9         LD (C9EB),A           
  449B  22ecc9         LD (C9EC),HL          
  449E  3aa0d2         LD A,(D2A0)           
  44A1  2aa1d2         LD HL,(D2A1)          
  44A4  cd8c46         CALL 468C             
  44A7  32a0d2         LD (D2A0),A           
  44AA  22a1d2         LD (D2A1),HL          
  44AD  3af7c9         LD A,(C9F7)           
  44B0  2af8c9         LD HL,(C9F8)          
  44B3  cd8c46         CALL 468C             
  44B6  32f7c9         LD (C9F7),A           
  44B9  22f8c9         LD (C9F8),HL          
  44BC  3ae4ce         LD A,(CEE4)           
  44BF  2ae5ce         LD HL,(CEE5)          
  44C2  cd8c46         CALL 468C             
  44C5  32e4ce         LD (CEE4),A           
  44C8  22e5ce         LD (CEE5),HL          
  44CB  3ae7ce         LD A,(CEE7)           
  44CE  2ae8ce         LD HL,(CEE8)          
  44D1  cd8c46         CALL 468C             
  44D4  32e7ce         LD (CEE7),A           
  44D7  22e8ce         LD (CEE8),HL          
  44DA  3aeace         LD A,(CEEA)           
  44DD  2aebce         LD HL,(CEEB)          
  44E0  cd8c46         CALL 468C             
  44E3  32eace         LD (CEEA),A           
  44E6  22ebce         LD (CEEB),HL          
  44E9  3a78d0         LD A,(D078)           
  44EC  2a79d0         LD HL,(D079)          
  44EF  cd8c46         CALL 468C             
  44F2  3278d0         LD (D078),A           
  44F5  2279d0         LD (D079),HL          
  44F8  cda745         CALL 45A7             
  44FB  cd8c46         CALL 468C             
  44FE  cd1947         CALL 4719             
  4501  3a14c8         LD A,(C814)           
  4504  2a15c8         LD HL,(C815)          
  4507  cd8c46         CALL 468C             
  450A  3214c8         LD (C814),A           
  450D  2215c8         LD (C815),HL          
  4510  3a1ac8         LD A,(C81A)           
  4513  2a1bc8         LD HL,(C81B)          
  4516  cd8c46         CALL 468C             
  4519  321ac8         LD (C81A),A           
  451C  221bc8         LD (C81B),HL          
  451F  3aedd2         LD A,(D2ED)           
  4522  2aeed2         LD HL,(D2EE)          
  4525  cd8c46         CALL 468C             
  4528  32edd2         LD (D2ED),A           
  452B  22eed2         LD (D2EE),HL          
  452E  3af0d2         LD A,(D2F0)           
  4531  2af1d2         LD HL,(D2F1)          
  4534  cd8c46         CALL 468C             
  4537  32f0d2         LD (D2F0),A           
  453A  22f1d2         LD (D2F1),HL          
  453D  3af3d2         LD A,(D2F3)           
  4540  2af4d2         LD HL,(D2F4)          
  4543  cd8c46         CALL 468C             
  4546  32f3d2         LD (D2F3),A           
  4549  22f4d2         LD (D2F4),HL          
  454C  3af6d2         LD A,(D2F6)           
  454F  2af7d2         LD HL,(D2F7)          
  4552  cd8c46         CALL 468C             
  4555  32f6d2         LD (D2F6),A           
  4558  22f7d2         LD (D2F7),HL          
  455B  3a20c8         LD A,(C820)           
  455E  2a21c8         LD HL,(C821)          
  4561  cd8c46         CALL 468C             
  4564  3220c8         LD (C820),A           
  4567  2221c8         LD (C821),HL          
  456A  3a23c8         LD A,(C823)           
  456D  2a24c8         LD HL,(C824)          
  4570  cd8c46         CALL 468C             
  4573  3223c8         LD (C823),A           
  4576  2224c8         LD (C824),HL          
  4579  cda045         CALL 45A0             
  457C  cd8c46         CALL 468C             
  457F  cd8445         CALL 4584             
  4582  78             LD A,B                
  4583  c9             RET                   

L08_4584:      ; range A et HL, trois octets, en C0EAh ; vient de 00:3722, 08:40F5, 08:457F
  4584  32eac0         LD (C0EA),A           
  4587  22ebc0         LD (C0EB),HL          
  458A  c9             RET                   

L08_458B:      ; rend dans A et HL les trois octets rangés en _ABS_SRC_ADDR (C392h) ; 12 références
  458B  3a92c3         LD A,(C392)           ; _ABS_SRC_ADDR
  458E  2a93c3         LD HL,(C393)          
  4591  c9             RET                   

L08_4592:      ; range A et HL, trois octets, en C0EDh ; vient de 00:3D46, 08:448C
  4592  32edc0         LD (C0ED),A           
  4595  22eec0         LD (C0EE),HL          
  4598  c9             RET                   

L08_4599:      ; rend dans A et HL les trois octets rangés en C0EDh ; vient de 00:3D4C, 08:4486
  4599  3aedc0         LD A,(C0ED)           
  459C  2aeec0         LD HL,(C0EE)          
  459F  c9             RET                   

L08_45A0:      ; rend dans A et HL les trois octets rangés en C0EAh ; vient de 00:3D58, 08:4579
  45A0  3aeac0         LD A,(C0EA)           
  45A3  2aebc0         LD HL,(C0EB)          
  45A6  c9             RET                   

L08_45A7:      ; rend dans A et HL les trois octets rangés en C0E7h ; 19 références
  45A7  3ae7c0         LD A,(C0E7)           
  45AA  2ae8c0         LD HL,(C0E8)          
  45AD  c9             RET                   

L08_45AE:      ; 31 références
  45AE  f5             PUSH AF               
  45AF  e5             PUSH HL               
  45B0  cd211c         CALL 1C21             ; _GETB_AHL
  45B3  5f             LD E,A                
  45B4  e1             POP HL                
  45B5  f1             POP AF                
  45B6  cdce18         CALL 18CE             ; _inc_ptr_ahl
  45B9  f5             PUSH AF               
  45BA  e5             PUSH HL               
  45BB  cd211c         CALL 1C21             ; _GETB_AHL
  45BE  57             LD D,A                
  45BF  e1             POP HL                
  45C0  f1             POP AF                
  45C1  c3ce18         JP 18CE               ; _inc_ptr_ahl

L08_45C4:      ; vient de 00:3D52, 08:49DB, 08:4AF2, 08:601E
  45C4  f5             PUSH AF               
  45C5  e5             PUSH HL               
  45C6  cd8018         CALL 1880             ; _load_ram_ahl
  45C9  73             LD (HL),E             
  45CA  e1             POP HL                
  45CB  f1             POP AF                
  45CC  cdce18         CALL 18CE             ; _inc_ptr_ahl
  45CF  f5             PUSH AF               
  45D0  e5             PUSH HL               
  45D1  cd8018         CALL 1880             ; _load_ram_ahl
  45D4  72             LD (HL),D             
  45D5  e1             POP HL                
  45D6  f1             POP AF                
  45D7  c3ce18         JP 18CE               ; _inc_ptr_ahl

L08_45DA:      ; corrige les pointeurs vers la table des variables (D298h, D075h, D27Eh) après le retrait d'une entrée ; vient de 00:3D6A
  45DA  2a98d2         LD HL,(D298)          
  45DD  b7             OR A                  
  45DE  ed52           SBC HL,DE             
  45E0  3005           JR NC,45E7            
  45E2  19             ADD HL,DE             
  45E3  09             ADD HL,BC             
  45E4  2298d2         LD (D298),HL          
L08_45E7:      ; vient de 00:3D22, 08:45E0
  45E7  2a75d0         LD HL,(D075)          
  45EA  b7             OR A                  
  45EB  ed52           SBC HL,DE             
  45ED  3005           JR NC,45F4            
  45EF  19             ADD HL,DE             
  45F0  09             ADD HL,BC             
  45F1  2275d0         LD (D075),HL          
L08_45F4:      ; vient de 08:45ED
  45F4  2a7ed2         LD HL,(D27E)          
  45F7  b7             OR A                  
  45F8  ed52           SBC HL,DE             
  45FA  3005           JR NC,4601            
  45FC  19             ADD HL,DE             
  45FD  09             ADD HL,BC             
  45FE  227ed2         LD (D27E),HL          
L08_4601:      ; vient de 08:45FA
  4601  2a80d2         LD HL,(D280)          
  4604  b7             OR A                  
  4605  ed52           SBC HL,DE             
  4607  3005           JR NC,460E            
  4609  19             ADD HL,DE             
  460A  09             ADD HL,BC             
  460B  2280d2         LD (D280),HL          
L08_460E:      ; vient de 08:4607
  460E  2a83d2         LD HL,(D283)          
  4611  b7             OR A                  
  4612  ed52           SBC HL,DE             
  4614  3005           JR NC,461B            
  4616  19             ADD HL,DE             
  4617  09             ADD HL,BC             
  4618  2283d2         LD (D283),HL          
L08_461B:      ; vient de 08:4614
  461B  2a86d2         LD HL,(D286)          
  461E  b7             OR A                  
  461F  ed52           SBC HL,DE             
  4621  3005           JR NC,4628            
  4623  19             ADD HL,DE             
  4624  09             ADD HL,BC             
  4625  2286d2         LD (D286),HL          
L08_4628:      ; vient de 08:4621
  4628  2a12c8         LD HL,(C812)          
  462B  b7             OR A                  
  462C  ed52           SBC HL,DE             
  462E  3005           JR NC,4635            
  4630  19             ADD HL,DE             
  4631  09             ADD HL,BC             
  4632  2212c8         LD (C812),HL          
L08_4635:      ; vient de 08:462E
  4635  2a18c8         LD HL,(C818)          
  4638  b7             OR A                  
  4639  ed52           SBC HL,DE             
  463B  3005           JR NC,4642            
  463D  19             ADD HL,DE             
  463E  09             ADD HL,BC             
  463F  2218c8         LD (C818),HL          
L08_4642:      ; vient de 08:463B
  4642  2a1ec8         LD HL,(C81E)          
  4645  b7             OR A                  
  4646  ed52           SBC HL,DE             
  4648  3006           JR NC,4650            
  464A  19             ADD HL,DE             
  464B  09             ADD HL,BC             
  464C  221ec8         LD (C81E),HL          
  464F  c9             RET                   

L08_4650:      ; vient de 08:4648
  4650  2aa2d1         LD HL,(D1A2)          
  4653  b7             OR A                  
  4654  ed52           SBC HL,DE             
  4656  d0             RET NC                
  4657  19             ADD HL,DE             
  4658  09             ADD HL,BC             
  4659  22a2d1         LD (D1A2),HL          
  465C  c9             RET                   

L08_465D:      ; vient de 00:3D2E
  465D  47             LD B,A                
  465E  3a18ce         LD A,(CE18)           
  4661  2a19ce         LD HL,(CE19)          
  4664  cd8c46         CALL 468C             
  4667  3218ce         LD (CE18),A           
  466A  2219ce         LD (CE19),HL          
  466D  3a1bce         LD A,(CE1B)           
  4670  2a1cce         LD HL,(CE1C)          
  4673  cd8c46         CALL 468C             
  4676  321bce         LD (CE1B),A           
  4679  221cce         LD (CE1C),HL          
  467C  3a1ece         LD A,(CE1E)           
  467F  2a1fce         LD HL,(CE1F)          
  4682  cd8c46         CALL 468C             
L08_4685:      ; range A et HL, trois octets, en CE1Eh ; vient de 00:312E
  4685  321ece         LD (CE1E),A           
  4688  221fce         LD (CE1F),HL          
  468B  c9             RET                   

L08_468C:      ; utilisée seulement par `_CLine` ; 29 références
  468C  cd261c         CALL 1C26             
  468F  d8             RET C                 
  4690  c8             RET Z                 
  4691  d5             PUSH DE               
  4692  ed5b7bd2       LD DE,(D27B)          
  4696  ed52           SBC HL,DE             
  4698  ed5b7ad2       LD DE,(D27A)          
  469C  9b             SBC A,E               
  469D  d1             POP DE                
  469E  c9             RET                   

_ABS_MOV10TOOP1:      ; vient de 00:352A, 08:6ADD
  469F  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
_ABS_MOV10TOOP1_noset:      ; vient de 00:3884, 08:6AF8
  46A2  af             XOR A                 
  46A3  2189c0         LD HL,C089            ; adresse de _OP1
_ABS_MOV10B_SET_D:      ; vient de 00:2F30, 08:46C7
  46A6  cd2047         CALL 4720             ; _SET_ABS_DEST_ADDR
  46A9  180a           JR 46B5               

_ABS_MOVFROP1_SET_D:      ; vient de 00:3518, 08:48F3, 08:48FF
  46AB  cd2047         CALL 4720             ; _SET_ABS_DEST_ADDR
_ABS_MOVFROP1:      ; 7 références
  46AE  af             XOR A                 
  46AF  2189c0         LD HL,C089            ; adresse de _OP1
  46B2  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
_ABS_MOV10B:      ; 20 références
  46B5  af             XOR A                 
  46B6  210a00         LD HL,000A            
L08_46B9:      ; 10 références
  46B9  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  46BC  cd0e53         CALL 530E             ; _mm_ldir
  46BF  c9             RET                   

  46C0  db CDh,01h,19h

L08_46C3:      ; vient de 00:388A, 08:691E
  46C3  2194c0         LD HL,C094            ; adresse de _OP2
  46C6  af             XOR A                 
  46C7  18dd           JR 46A6               

L08_46C9:      ; rend dans A et HL les trois octets rangés en C0D8h ; 15 références
  46C9  3ad8c0         LD A,(C0D8)           
  46CC  2ad9c0         LD HL,(C0D9)          
  46CF  c9             RET                   

L08_46D0:      ; rend dans A et HL les trois octets rangés en C0DBh ; vient de 00:36EC, 08:4451, 08:64E0, 08:68E6, 08:6F0C
  46D0  3adbc0         LD A,(C0DB)           
  46D3  2adcc0         LD HL,(C0DC)          
  46D6  c9             RET                   

L08_46D7:      ; rend dans A et HL les trois octets rangés en C0DEh ; 13 références
  46D7  3adec0         LD A,(C0DE)           
  46DA  2adfc0         LD HL,(C0DF)          
  46DD  c9             RET                   

L08_46DE:      ; rend dans A et HL les trois octets rangés en C0E1h ; 22 références
  46DE  3ae1c0         LD A,(C0E1)           
  46E1  2ae2c0         LD HL,(C0E2)          
  46E4  c9             RET                   

L08_46E5:      ; rend dans A et HL les trois octets rangés en C0E4h ; 8 références
  46E5  3ae4c0         LD A,(C0E4)           
  46E8  2ae5c0         LD HL,(C0E5)          
  46EB  c9             RET                   

L08_46EC:      ; range A et HL, trois octets, en C0D8h ; 17 références
  46EC  32d8c0         LD (C0D8),A           
  46EF  22d9c0         LD (C0D9),HL          
  46F2  c9             RET                   

L08_46F3:      ; range A et HL, trois octets, en C0DEh ; vient de 00:373A, 08:4460, 08:64E3, 08:68E3, 08:70B4
  46F3  32dec0         LD (C0DE),A           
  46F6  22dfc0         LD (C0DF),HL          
  46F9  c9             RET                   

L08_46FA:      ; range A et HL, trois octets, en C0E1h ; 7 références
  46FA  32e1c0         LD (C0E1),A           
  46FD  22e2c0         LD (C0E2),HL          
  4700  c9             RET                   

L08_4701:      ; range A et HL, trois octets, en C0E4h ; 6 références
  4701  32e4c0         LD (C0E4),A           
  4704  22e5c0         LD (C0E5),HL          
  4707  c9             RET                   

L08_4708:      ; vient de 00:346A
  4708  cd2047         CALL 4720             ; _SET_ABS_DEST_ADDR
  470B  cd2112         CALL 1221             ; _OP1SET0
L08_470E:      ; vient de 00:2A1A, 08:4716, 08:646D
  470E  d5             PUSH DE               
  470F  cdae46         CALL 46AE             ; _ABS_MOVFROP1
  4712  d1             POP DE                
  4713  1b             DEC DE                
  4714  7a             LD A,D                
  4715  b3             OR E                  
  4716  20f6           JR NZ,470E            
  4718  c9             RET                   

L08_4719:      ; range A et HL, trois octets, en C0E7h ; 12 références
  4719  32e7c0         LD (C0E7),A           
  471C  22e8c0         LD (C0E8),HL          
  471F  c9             RET                   

_SET_ABS_DEST_ADDR:      ; 26 références
  4720  3295c3         LD (C395),A           ; _ABS_DEST_ADDR
  4723  2296c3         LD (C396),HL          
  4726  c9             RET                   

L08_4727:      ; vient de 08:4751, 08:47A4
  4727  cd7614         CALL 1476             
  472A  2011           JR NZ,473D            
  472C  cdd915         CALL 15D9             
  472F  200c           JR NZ,473D            
  4731  cd1611         CALL 1116             ; _OP1TOOP5
  4734  cd8710         CALL 1087             ; _OP2TOOP4
  4737  2195c0         LD HL,C095            ; adresse de _OP2EXPM
  473A  cd7f14         CALL 147F             
L08_473D:      ; vient de 08:472A, 08:472F
  473D  c29c0e         JP NZ,0E9C            
  4740  cd6514         CALL 1465             
  4743  cac611         JP Z,11C6             
  4746  cd8c39         CALL 398C             ; _FPSUB
  4749  cddf15         CALL 15DF             
  474C  c8             RET Z                 
  474D  c1             POP BC                
  474E  c32112         JP 1221               ; _OP1SET0

L08_4751:      ; vient de 00:38AE
  4751  cd2747         CALL 4727             
  4754  cd6014         CALL 1460             
  4757  cac711         JP Z,11C7             ; _op1set1
  475A  cdaa10         CALL 10AA             ; _OP1TOOP3
  475D  cd9010         CALL 1090             ; _OP4TOOP2
  4760  cd8c39         CALL 398C             ; _FPSUB
  4763  cddf15         CALL 15DF             
  4766  c47510         CALL NZ,1075          ; _OP3TOOP4
  4769  cde410         CALL 10E4             ; _OP5TOOP1
  476C  af             XOR A                 
  476D  f5             PUSH AF               
L08_476E:      ; vient de 08:47A0
  476E  cd9010         CALL 1090             ; _OP4TOOP2
  4771  cda439         CALL 39A4             ; _FPDIV
L08_4774:      ; vient de 08:47A2
  4774  cdaa10         CALL 10AA             ; _OP1TOOP3
  4777  cddf10         CALL 10DF             ; _OP4TOOP1
  477A  cdb639         CALL 39B6             ; _MINUS1
  477D  cd6014         CALL 1460             
  4780  c1             POP BC                
  4781  2009           JR NZ,478C            
  4783  cde910         CALL 10E9             ; _OP3TOOP1
  4786  1600           LD D,00               
  4788  cd0a37         CALL 370A             
  478B  c9             RET                   

L08_478C:      ; vient de 08:4781
  478C  c5             PUSH BC               
  478D  cd7e10         CALL 107E             ; _OP1TOOP4
  4790  cde410         CALL 10E4             ; _OP5TOOP1
  4793  cdb639         CALL 39B6             ; _MINUS1
  4796  cd1611         CALL 1116             ; _OP1TOOP5
  4799  cda210         CALL 10A2             ; _OP3TOOP2
  479C  ef             RST 28                
  479D  f1             POP AF                
L08_479E:      ; vient de 08:47AC
  479E  f5             PUSH AF               
  479F  b7             OR A                  
  47A0  28cc           JR Z,476E             
  47A2  18d0           JR 4774               

L08_47A4:      ; vient de 00:38B4
  47A4  cd2747         CALL 4727             
  47A7  cde410         CALL 10E4             ; _OP5TOOP1
  47AA  3e01           LD A,01               
  47AC  18f0           JR 479E               

L08_47AE:      ; ZINT : une unité par point autour du point choisi, arrondi ; x0 ± 63, y0 ± 31, graduations à 10 ; vient de 00:3368
  47AE  cd7433         CALL 3374             
  47B1  1600           LD D,00               
  47B3  cd0a37         CALL 370A             
  47B6  3e1f           LD A,1F               
  47B8  cdb817         CALL 17B8             
  47BB  cd8c39         CALL 398C             ; _FPSUB
  47BE  cd0e11         CALL 110E             ; _OP1TOOP6
  47C1  3e3e           LD A,3E               
  47C3  cdb817         CALL 17B8             
  47C6  f7             RST 30                
  47C7  cd7e10         CALL 107E             ; _OP1TOOP4
  47CA  cdc711         CALL 11C7             ; _op1set1
  47CD  3e01           LD A,01               
  47CF  328ac0         LD (C08A),A           ; _OP1EXPM
  47D2  ed5b61c5       LD DE,(C561)          
  47D6  cd9a11         CALL 119A             ; _MOVFROP1
  47D9  ed5b67c5       LD DE,(C567)          
  47DD  cd9a11         CALL 119A             ; _MOVFROP1
  47E0  cde410         CALL 10E4             ; _OP5TOOP1
  47E3  1600           LD D,00               
  47E5  cd0a37         CALL 370A             
  47E8  3e3f           LD A,3F               
  47EA  cdb817         CALL 17B8             
  47ED  cd8c39         CALL 398C             ; _FPSUB
  47F0  cd1611         CALL 1116             ; _OP1TOOP5
  47F3  217e00         LD HL,007E            
  47F6  cdd417         CALL 17D4             
  47F9  f7             RST 30                
L08_47FA:      ; range les nouvelles bornes de la fenêtre (xMax, yMax, xMin, yMin) après BOX ; vient de 00:2E94
  47FA  2a5fc5         LD HL,(C55F)          
  47FD  cd2448         CALL 4824             
  4800  cd6032         CALL 3260             
  4803  cddf10         CALL 10DF             ; _OP4TOOP1
  4806  2a65c5         LD HL,(C565)          
  4809  cd2448         CALL 4824             
  480C  cd6032         CALL 3260             
  480F  cde410         CALL 10E4             ; _OP5TOOP1
  4812  3e04           LD A,04               
  4814  cd2a32         CALL 322A             
  4817  cdda10         CALL 10DA             ; _OP6TOOP1
  481A  2a63c5         LD HL,(C563)          
  481D  cd2448         CALL 4824             
  4820  cd6032         CALL 3260             
  4823  c9             RET                   

L08_4824:      ; vient de 08:47FD, 08:4809, 08:481D
  4824  af             XOR A                 
  4825  cd1947         CALL 4719             
  4828  c9             RET                   

L08_4829:      ; ZFIT : un passage du tracé sans dessin, puis yMin et yMax aux extrêmes trouvés ; vient de 00:338C
  4829  218148         LD HL,4881            
  482C  cd410f         CALL 0F41             
  482F  cdc500         CALL 00C5             
  4832  fdcb15ce       SET 1,(IY+21)         
  4836  fdcb02de       SET 3,(IY+2)          ; plotflags/grfmodeflags
  483A  cd8033         CALL 3380             
  483D  fdcb029e       RES 3,(IY+2)          ; plotflags/grfmodeflags
  4841  cd8723         CALL 2387             
  4844  3a89c0         LD A,(C089)           ; _OP1
  4847  3c             INC A                 
  4848  282d           JR Z,4877             
  484A  cd0038         CALL 3800             ; _RNDGUARD
  484D  cd1216         CALL 1612             
  4850  cdd623         CALL 23D6             
  4853  cd2523         CALL 2325             
  4856  cd0038         CALL 3800             ; _RNDGUARD
  4859  cd1216         CALL 1612             
  485C  cde823         CALL 23E8             
  485F  cddb21         CALL 21DB             
  4862  cd0038         CALL 3800             ; _RNDGUARD
  4865  cd1216         CALL 1612             
  4868  cd7e10         CALL 107E             ; _OP1TOOP4
  486B  cddb21         CALL 21DB             
  486E  cd0038         CALL 3800             ; _RNDGUARD
  4871  cd1216         CALL 1612             
  4874  cd8a2f         CALL 2F8A             
L08_4877:      ; vient de 08:4848
  4877  2aa8d1         LD HL,(D1A8)          
  487A  228dd2         LD (D28D),HL          
  487D  cd670f         CALL 0F67             
  4880  c9             RET                   

L08_4881:      ; reprise après une erreur, filet posé en 08:4829
  4881  e67f           AND 7F                
  4883  fe06           CP 06                 
  4885  d2160f         JP NC,0F16            
  4888  c3e50e         JP 0EE5               

L08_488B:      ; contrôle de la plage du paramètre : (max - min) du signe du pas, (max - min) / pas sous 65 536, sinon erreur GRAPH WINDOW ; vient de 00:2DF8
  488B  2289c0         LD (C089),HL          ; _OP1
  488E  21cf48         LD HL,48CF            
  4891  cd410f         CALL 0F41             
  4894  2a89c0         LD HL,(C089)          ; _OP1
  4897  e5             PUSH HL               
  4898  cd9411         CALL 1194             ; _MOV10TOOP2
  489B  e7             RST 20                
  489C  e5             PUSH HL               
  489D  cd8c39         CALL 398C             ; _FPSUB
  48A0  e1             POP HL                
  48A1  cd9411         CALL 1194             ; _MOV10TOOP2
  48A4  2a95c0         LD HL,(C095)          ; _OP2EXPM
  48A7  e5             PUSH HL               
  48A8  3a89c0         LD A,(C089)           ; _OP1
  48AB  e680           AND 80                
  48AD  47             LD B,A                
  48AE  3a94c0         LD A,(C094)           ; _OP2
  48B1  e680           AND 80                
  48B3  a8             XOR B                 
  48B4  2019           JR NZ,48CF            
  48B6  cda439         CALL 39A4             ; _FPDIV
  48B9  1600           LD D,00               
  48BB  cd0a37         CALL 370A             
  48BE  21d248         LD HL,48D2            
  48C1  cd0e10         CALL 100E             
  48C4  3009           JR NC,48CF            
  48C6  d1             POP DE                
  48C7  e1             POP HL                
  48C8  cdf62f         CALL 2FF6             
  48CB  cd670f         CALL 0F67             
  48CE  c9             RET                   

L08_48CF:      ; reprise après une erreur, filet posé en 08:488E ; vient de 08:48B4, 08:48C4
  48CF  c3e10e         JP 0EE1               

  48D2  db 00h,04h,FCh,65h,53h,60h,00h,00h,00h,00h   ; nombre 6.5536e4

L08_48DC:      ; mode polaire : r et θ convertis en x et y, rangés dans les variables x et y (adresses en C814h, C81Ah) ; vient de 00:2DFE
  48DC  cdfc2f         CALL 2FFC             
  48DF  cd0b00         CALL 000B             
  48E2  2825           JR Z,4909             
  48E4  210949         LD HL,4909            
  48E7  cd410f         CALL 0F41             
  48EA  cd2435         CALL 3524             
  48ED  cd1216         CALL 1612             
  48F0  cdf233         CALL 33F2             
  48F3  cdab46         CALL 46AB             ; _ABS_MOVFROP1_SET_D
  48F6  cd4914         CALL 1449             
  48F9  cd1216         CALL 1612             
  48FC  cd0830         CALL 3008             
  48FF  cdab46         CALL 46AB             ; _ABS_MOVFROP1_SET_D
  4902  cd4914         CALL 1449             
  4905  cd670f         CALL 0F67             
  4908  c9             RET                   

L08_4909:      ; reprise après une erreur, filet posé en 08:48E4 ; point polaire sans valeur : OP1 et OP2 marqués du type 20h ; vient de 08:48E2
  4909  fdcb0786       RES 0,(IY+7)          
  490D  3e20           LD A,20               
  490F  3289c0         LD (C089),A           ; _OP1
  4912  3294c0         LD (C094),A           ; _OP2
  4915  c9             RET                   

L08_4916:      ; vient de 00:2F42
  4916  210000         LD HL,0000            
  4919  226fc5         LD (C56F),HL          
  491C  cde819         CALL 19E8             
  491F  6f             LD L,A                
  4920  cd001a         CALL 1A00             
  4923  67             LD H,A                
  4924  3ab4c1         LD A,(C1B4)           
  4927  fe19           CP 19                 
  4929  ca4649         JP Z,4946             
  492C  fdcb1666       BIT 4,(IY+22)         
  4930  c24649         JP NZ,4946            
  4933  cdc019         CALL 19C0             
  4936  2006           JR NZ,493E            
  4938  fdcb0246       BIT 0,(IY+2)          ; plotflags/grfmodeflags
  493C  2808           JR Z,4946             
L08_493E:      ; vient de 08:4936
  493E  cb0c           RRC H                 
  4940  2804           JR Z,4946             
  4942  cb0d           RRC L                 
  4944  2005           JR NZ,494B            
L08_4946:      ; vient de 08:4929, 08:4930, 08:493C, 08:4940, 08:4952
  4946  2193c7         LD HL,C793            
  4949  e7             RST 20                
  494A  c9             RET                   

L08_494B:      ; vient de 08:4944
  494B  2189c7         LD HL,C789            
  494E  e7             RST 20                
  494F  cd0e10         CALL 100E             
  4952  28f2           JR Z,4946             
  4954  f5             PUSH AF               
  4955  219dc7         LD HL,C79D            
  4958  cd0e10         CALL 100E             
  495B  280d           JR Z,496A             
  495D  3806           JR C,4965             
  495F  f1             POP AF                
  4960  3809           JR C,496B             
L08_4962:      ; vient de 08:4966, 08:4975
  4962  c3e10e         JP 0EE1               

L08_4965:      ; vient de 08:495D
  4965  f1             POP AF                
  4966  38fa           JR C,4962             
  4968  1801           JR 496B               

L08_496A:      ; vient de 08:495B
  496A  f1             POP AF                
L08_496B:      ; vient de 08:4960, 08:4968
  496B  21aac0         LD HL,C0AA            ; adresse de _OP4
  496E  af             XOR A                 
  496F  cdf02f         CALL 2FF0             
L08_4972:      ; vient de 08:498C, 08:4999
  4972  cd122f         CALL 2F12             
  4975  38eb           JR C,4962             
  4977  cd0038         CALL 3800             ; _RNDGUARD
  497A  2189c7         LD HL,C789            
  497D  cd9411         CALL 1194             ; _MOV10TOOP2
  4980  21a7c7         LD HL,C7A7            
  4983  cb7e           BIT 7,(HL)            
  4985  280d           JR Z,4994             
  4987  cd1910         CALL 1019             
  498A  2802           JR Z,498E             
  498C  30e4           JR NC,4972            
L08_498E:      ; vient de 08:498A, 08:4997
  498E  cddf10         CALL 10DF             ; _OP4TOOP1
  4991  c31216         JP 1612               

L08_4994:      ; vient de 08:4985
  4994  cd1910         CALL 1019             
  4997  30f5           JR NC,498E            
  4999  18d7           JR 4972               

L08_499B:      ; vient de 00:3344
  499B  cd2d4f         CALL 4F2D             
  499E  fe11           CP 11                 
  49A0  c46c38         CALL NZ,386C          
  49A3  cd4f22         CALL 224F             
  49A6  cd0e33         CALL 330E             ; _PDspGrph
  49A9  cdcc3b         CALL 3BCC             
  49AC  cddb21         CALL 21DB             
  49AF  cdee00         CALL 00EE             
  49B2  c0             RET NZ                
  49B3  cd434f         CALL 4F43             
L08_49B6:      ; range le tampon du graphe dans l'image nommée dans OP1, créée si besoin ; vient de 00:2ED0
  49B6  fe1f           CP 1F                 
  49B8  2008           JR NZ,49C2            
  49BA  cd7d1f         CALL 1F7D             ; _CREATEPICT
  49BD  cd0032         CALL 3200             
  49C0  1813           JR 49D5               

L08_49C2:      ; vient de 08:49B8
  49C2  3e11           LD A,11               
  49C4  3289c0         LD (C089),A           ; _OP1
  49C7  11f203         LD DE,03F2            
  49CA  2a83d2         LD HL,(D283)          
  49CD  cb76           BIT 6,(HL)            
  49CF  c4cc00         CALL NZ,00CC          
  49D2  cda21f         CALL 1FA2             
L08_49D5:      ; vient de 08:49C0
  49D5  cda745         CALL 45A7             
  49D8  11f003         LD DE,03F0            
  49DB  cdc445         CALL 45C4             
  49DE  cd2047         CALL 4720             ; _SET_ABS_DEST_ADDR
  49E1  eb             EX DE,HL              
  49E2  af             XOR A                 
  49E3  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  49E6  21fac9         LD HL,C9FA            ; adresse de _plotSScreen
  49E9  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  49EC  cd0e53         CALL 530E             ; _mm_ldir
  49EF  c9             RET                   

L08_49F0:      ; vient de 00:334A
  49F0  fdcb1cf6       SET 6,(IY+28)         
  49F4  cd2d4f         CALL 4F2D             
  49F7  fdcb1cb6       RES 6,(IY+28)         
L08_49FB:      ; vient de 00:2ECA
  49FB  fe1f           CP 1F                 
  49FD  cac00e         JP Z,0EC0             
  4A00  fe11           CP 11                 
  4A02  c2b00e         JP NZ,0EB0            
  4A05  cd4f22         CALL 224F             
  4A08  fdcb0346       BIT 0,(IY+3)          ; graphdraw (graphflags)
  4A0C  c48033         CALL NZ,3380          
  4A0F  cddb21         CALL 21DB             
  4A12  cdee00         CALL 00EE             
  4A15  c0             RET NZ                
  4A16  cd434f         CALL 4F43             
L08_4A19:      ; superpose au tampon du graphe l'image nommée dans OP1 (OU sur 1008 octets) ; vient de 00:2DE0
  4A19  cda745         CALL 45A7             
  4A1C  cdf434         CALL 34F4             
  4A1F  f5             PUSH AF               
  4A20  01f003         LD BC,03F0            
  4A23  11fac9         LD DE,C9FA            ; adresse de _plotSScreen
L08_4A26:      ; vient de 08:4A3A
  4A26  f1             POP AF                
  4A27  f5             PUSH AF               
  4A28  e5             PUSH HL               
  4A29  cd211c         CALL 1C21             ; _GETB_AHL
  4A2C  eb             EX DE,HL              
  4A2D  b6             OR (HL)               
  4A2E  77             LD (HL),A             
  4A2F  23             INC HL                
  4A30  eb             EX DE,HL              
  4A31  e1             POP HL                
  4A32  f1             POP AF                
  4A33  cdce18         CALL 18CE             ; _inc_ptr_ahl
  4A36  f5             PUSH AF               
  4A37  0b             DEC BC                
  4A38  78             LD A,B                
  4A39  b1             OR C                  
  4A3A  20ea           JR NZ,4A26            
  4A3C  f1             POP AF                
  4A3D  cd383c         CALL 3C38             ; _GRBUFCPY
  4A40  cd3e3c         CALL 3C3E             
  4A43  cdcc3b         CALL 3BCC             
  4A46  c9             RET                   

L08_4A47:      ; vient de 00:3350
  4A47  cd2d4f         CALL 4F2D             
L08_4A4A:      ; STGDB : crée la base de données graphique du mode courant (types 0Dh à 10h) ; vient de 00:2EB2
  4A4A  fe0d           CP 0D                 
  4A4C  3804           JR C,4A52             
  4A4E  fe11           CP 11                 
  4A50  3803           JR C,4A55             
L08_4A52:      ; vient de 08:4A4C
  4A52  cd6c38         CALL 386C             
L08_4A55:      ; vient de 08:4A50
  4A55  cdec4f         CALL 4FEC             
  4A58  cddf10         CALL 10DF             ; _OP4TOOP1
  4A5B  3aa1c0         LD A,(C0A1)           ; _OP3EXPL
  4A5E  6f             LD L,A                
  4A5F  2600           LD H,00               
  4A61  e5             PUSH HL               
  4A62  d1             POP DE                
  4A63  e5             PUSH HL               
  4A64  29             ADD HL,HL             
  4A65  19             ADD HL,DE             
  4A66  23             INC HL                
  4A67  23             INC HL                
  4A68  3a89c0         LD A,(C089)           ; _OP1
  4A6B  cdf800         CALL 00F8             
  4A6E  2813           JR Z,4A83             
  4A70  118c00         LD DE,008C            
  4A73  19             ADD HL,DE             
  4A74  cd114c         CALL 4C11             
  4A77  e5             PUSH HL               
  4A78  feff           CP FF                 
  4A7A  3e0e           LD A,0E               
  4A7C  205c           JR NZ,4ADA            
  4A7E  cd881f         CALL 1F88             
  4A81  1852           JR 4AD5               

L08_4A83:      ; vient de 08:4A6E
  4A83  cdfd00         CALL 00FD             
  4A86  2837           JR Z,4ABF             
  4A88  d1             POP DE                
  4A89  cb3a           SRL D                 
  4A8B  cb3b           SRL E                 
  4A8D  daa40e         JP C,0EA4             
  4A90  d5             PUSH DE               
  4A91  ed52           SBC HL,DE             
  4A93  118c00         LD DE,008C            
  4A96  19             ADD HL,DE             
  4A97  cd114c         CALL 4C11             
  4A9A  e5             PUSH HL               
  4A9B  feff           CP FF                 
  4A9D  3e0f           LD A,0F               
  4A9F  2039           JR NZ,4ADA            
  4AA1  cd8c1f         CALL 1F8C             
  4AA4  182f           JR 4AD5               

L08_4AA6:      ; vient de 08:4AC2
  4AA6  d1             POP DE                
  4AA7  d5             PUSH DE               
  4AA8  1600           LD D,00               
  4AAA  19             ADD HL,DE             
  4AAB  1c             INC E                 
  4AAC  119700         LD DE,0097            
  4AAF  19             ADD HL,DE             
  4AB0  cd114c         CALL 4C11             
  4AB3  e5             PUSH HL               
  4AB4  feff           CP FF                 
  4AB6  3e10           LD A,10               
  4AB8  2020           JR NZ,4ADA            
  4ABA  cd901f         CALL 1F90             
  4ABD  1816           JR 4AD5               

L08_4ABF:      ; vient de 08:4A86
  4ABF  cdf300         CALL 00F3             
  4AC2  28e2           JR Z,4AA6             
  4AC4  117800         LD DE,0078            
  4AC7  19             ADD HL,DE             
  4AC8  cd114c         CALL 4C11             
  4ACB  e5             PUSH HL               
  4ACC  feff           CP FF                 
  4ACE  3e0d           LD A,0D               
  4AD0  2008           JR NZ,4ADA            
  4AD2  cd841f         CALL 1F84             
L08_4AD5:      ; vient de 08:4A81, 08:4AA4, 08:4ABD
  4AD5  cd0032         CALL 3200             
  4AD8  1814           JR 4AEE               

L08_4ADA:      ; vient de 08:4A7C, 08:4A9F, 08:4AB8, 08:4AD0
  4ADA  3289c0         LD (C089),A           ; _OP1
  4ADD  23             INC HL                
  4ADE  23             INC HL                
  4ADF  eb             EX DE,HL              
  4AE0  2a83d2         LD HL,(D283)          
  4AE3  cd2522         CALL 2225             ; _RAM_PAGE_7
  4AE6  cb76           BIT 6,(HL)            
  4AE8  c4cc00         CALL NZ,00CC          
  4AEB  cda21f         CALL 1FA2             
L08_4AEE:      ; vient de 08:4AD8
  4AEE  cda745         CALL 45A7             
  4AF1  d1             POP DE                
  4AF2  cdc445         CALL 45C4             
  4AF5  f5             PUSH AF               
  4AF6  e5             PUSH HL               
  4AF7  cd8018         CALL 1880             ; _load_ram_ahl
  4AFA  fd7e04         LD A,(IY+4)           
  4AFD  cbff           SET 7,A               
  4AFF  77             LD (HL),A             
  4B00  e1             POP HL                
  4B01  f1             POP AF                
  4B02  cdce18         CALL 18CE             ; _inc_ptr_ahl
  4B05  cd0201         CALL 0102             
  4B08  2809           JR Z,4B13             
  4B0A  f5             PUSH AF               
  4B0B  fd7e1a         LD A,(IY+26)          
  4B0E  4f             LD C,A                
  4B0F  f1             POP AF                
  4B10  cd9c35         CALL 359C             ; _writeb_inc_ahl
L08_4B13:      ; vient de 08:4B08
  4B13  fdcb1cfe       SET 7,(IY+28)         
  4B17  cd7a4f         CALL 4F7A             
  4B1A  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  4B1D  eb             EX DE,HL              
  4B1E  78             LD A,B                
  4B1F  cd2047         CALL 4720             ; _SET_ABS_DEST_ADDR
  4B22  cd0e53         CALL 530E             ; _mm_ldir
  4B25  21b8c6         LD HL,C6B8            
  4B28  af             XOR A                 
  4B29  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  4B2C  cdf300         CALL 00F3             
  4B2F  c4b546         CALL NZ,46B5          ; _ABS_MOV10B
  4B32  c1             POP BC                
  4B33  cdfc35         CALL 35FC             
  4B36  cd9c35         CALL 359C             ; _writeb_inc_ahl
  4B39  cd1947         CALL 4719             
  4B3C  af             XOR A                 
L08_4B3D:      ; vient de 08:4BCE
  4B3D  cdf951         CALL 51F9             
  4B40  b7             OR A                  
  4B41  caea4b         JP Z,4BEA             
  4B44  f5             PUSH AF               
  4B45  d7             RST 10                
  4B46  dafc4b         JP C,4BFC             
  4B49  f1             POP AF                
  4B4A  f5             PUSH AF               
  4B4B  cb6e           BIT 5,(HL)            
  4B4D  2802           JR Z,4B51             
  4B4F  cbff           SET 7,A               
L08_4B51:      ; vient de 08:4B4D
  4B51  4f             LD C,A                
  4B52  cda745         CALL 45A7             
  4B55  cd9c35         CALL 359C             ; _writeb_inc_ahl
L08_4B58:      ; vient de 08:4BE7
  4B58  cd2047         CALL 4720             ; _SET_ABS_DEST_ADDR
  4B5B  eb             EX DE,HL              
  4B5C  78             LD A,B                
  4B5D  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  4B60  cdae45         CALL 45AE             
  4B63  13             INC DE                
  4B64  13             INC DE                
  4B65  eb             EX DE,HL              
  4B66  af             XOR A                 
  4B67  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  4B6A  cd0e53         CALL 530E             ; _mm_ldir
  4B6D  cdfc35         CALL 35FC             
  4B70  cd1947         CALL 4719             
  4B73  cd0201         CALL 0102             
  4B76  2859           JR Z,4BD1             
  4B78  f1             POP AF                
  4B79  f5             PUSH AF               
  4B7A  cd5831         CALL 3158             
  4B7D  d7             RST 10                
  4B7E  382a           JR C,4BAA             
  4B80  e61f           AND 1F                
  4B82  2830           JR Z,4BB4             
  4B84  fe04           CP 04                 
  4B86  2022           JR NZ,4BAA            
  4B88  eb             EX DE,HL              
  4B89  78             LD A,B                
  4B8A  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  4B8D  cdae45         CALL 45AE             
  4B90  eb             EX DE,HL              
  4B91  cdbd0f         CALL 0FBD             
  4B94  23             INC HL                
  4B95  23             INC HL                
  4B96  af             XOR A                 
  4B97  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  4B9A  cda745         CALL 45A7             
  4B9D  0e04           LD C,04               
  4B9F  cd9c35         CALL 359C             ; _writeb_inc_ahl
  4BA2  cd2047         CALL 4720             ; _SET_ABS_DEST_ADDR
  4BA5  cd0e53         CALL 530E             ; _mm_ldir
  4BA8  181d           JR 4BC7               

L08_4BAA:      ; vient de 08:4B7E, 08:4B86
  4BAA  3eff           LD A,FF               
  4BAC  3289c0         LD (C089),A           ; _OP1
  4BAF  1189c0         LD DE,C089            ; adresse de _OP1
  4BB2  0600           LD B,00               
L08_4BB4:      ; vient de 08:4B82
  4BB4  cda745         CALL 45A7             
  4BB7  0e00           LD C,00               
  4BB9  cd9c35         CALL 359C             ; _writeb_inc_ahl
  4BBC  cd2047         CALL 4720             ; _SET_ABS_DEST_ADDR
  4BBF  eb             EX DE,HL              
  4BC0  78             LD A,B                
  4BC1  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  4BC4  cdb546         CALL 46B5             ; _ABS_MOV10B
L08_4BC7:      ; vient de 08:4BA8
  4BC7  cdfc35         CALL 35FC             
  4BCA  cd1947         CALL 4719             
L08_4BCD:      ; vient de 08:4BD4, 08:4BDB
  4BCD  f1             POP AF                
  4BCE  c33d4b         JP 4B3D               

L08_4BD1:      ; vient de 08:4B76
  4BD1  cdfd00         CALL 00FD             
  4BD4  28f7           JR Z,4BCD             
  4BD6  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  4BD9  fe79           CP 79                 
  4BDB  28f0           JR Z,4BCD             
  4BDD  3c             INC A                 
  4BDE  328bc0         LD (C08B),A           ; _OP1EXPL
  4BE1  d7             RST 10                
  4BE2  3818           JR C,4BFC             
  4BE4  cda745         CALL 45A7             
  4BE7  c3584b         JP 4B58               

L08_4BEA:      ; vient de 08:4B41
  4BEA  cd544f         CALL 4F54             
  4BED  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  4BF0  cda745         CALL 45A7             
  4BF3  cd2047         CALL 4720             ; _SET_ABS_DEST_ADDR
  4BF6  cd0e53         CALL 530E             ; _mm_ldir
  4BF9  c3f021         JP 21F0               

L08_4BFC:      ; vient de 08:4B46, 08:4BE2
  4BFC  2a83d2         LD HL,(D283)          
  4BFF  cd2522         CALL 2225             ; _RAM_PAGE_7
  4C02  23             INC HL                
  4C03  46             LD B,(HL)             
  4C04  23             INC HL                
  4C05  5e             LD E,(HL)             
  4C06  23             INC HL                
  4C07  56             LD D,(HL)             
  4C08  2b             DEC HL                
  4C09  2b             DEC HL                
  4C0A  2b             DEC HL                
  4C0B  cd0520         CALL 2005             ; _delvar
  4C0E  c3a40e         JP 0EA4               

L08_4C11:      ; vient de 08:4A74, 08:4A97, 08:4AB0, 08:4AC8
  4C11  ed5b9fc0       LD DE,(C09F)          ; _OP3
  4C15  19             ADD HL,DE             
  4C16  c9             RET                   

  4C17  db ">\qH\"

  4C1C  db 93h

L08_4C1D:      ; vient de 00:3356
  4C1D  cd2d4f         CALL 4F2D             
L08_4C20:      ; RCGDB : recopie une base de données graphique ; vient de 00:2EBE
  4C20  fe1f           CP 1F                 
  4C22  cac00e         JP Z,0EC0             
  4C25  4f             LD C,A                
  4C26  cda745         CALL 45A7             
  4C29  cdae45         CALL 45AE             
  4C2C  f5             PUSH AF               
  4C2D  e5             PUSH HL               
  4C2E  cd211c         CALL 1C21             ; _GETB_AHL
  4C31  fdcb1cbe       RES 7,(IY+28)         
  4C35  21174c         LD HL,4C17            
  4C38  cb7f           BIT 7,A               
  4C3A  2807           JR Z,4C43             
  4C3C  fdcb1cfe       SET 7,(IY+28)         
  4C40  211a4c         LD HL,4C1A            
L08_4C43:      ; vient de 08:4C3A
  4C43  79             LD A,C                
  4C44  0610           LD B,10               
  4C46  fe0d           CP 0D                 
  4C48  dab00e         JP C,0EB0             
  4C4B  2807           JR Z,4C54             
  4C4D  0620           LD B,20               
  4C4F  23             INC HL                
  4C50  fe0e           CP 0E                 
  4C52  207f           JR NZ,4CD3            
L08_4C54:      ; vient de 08:4C4B, 08:4CD7
  4C54  4e             LD C,(HL)             
  4C55  e1             POP HL                
  4C56  f1             POP AF                
  4C57  cdd718         CALL 18D7             ; _dec_ptr_ahl
  4C5A  ed43cece       LD (CECE),BC          
  4C5E  0600           LD B,00               
  4C60  09             ADD HL,BC             
  4C61  ce00           ADC A,00              
  4C63  f5             PUSH AF               
  4C64  e5             PUSH HL               
  4C65  cd211c         CALL 1C21             ; _GETB_AHL
  4C68  f5             PUSH AF               
  4C69  eb             EX DE,HL              
  4C6A  b7             OR A                  
  4C6B  ed42           SBC HL,BC             
  4C6D  fdcb1c7e       BIT 7,(IY+28)         
  4C71  2805           JR Z,4C78             
  4C73  113200         LD DE,0032            
  4C76  ed52           SBC HL,DE             
L08_4C78:      ; vient de 08:4C71
  4C78  3c             INC A                 
  4C79  ed5bcece       LD DE,(CECE)          
  4C7D  cb72           BIT 6,D               
  4C7F  110800         LD DE,0008            
  4C82  2803           JR Z,4C87             
  4C84  111300         LD DE,0013            
L08_4C87:      ; vient de 08:4C82, 08:4C8B
  4C87  3d             DEC A                 
  4C88  2803           JR Z,4C8D             
  4C8A  19             ADD HL,DE             
  4C8B  18fa           JR 4C87               

L08_4C8D:      ; vient de 08:4C88
  4C8D  eb             EX DE,HL              
  4C8E  c1             POP BC                
  4C8F  04             INC B                 
  4C90  e1             POP HL                
  4C91  f1             POP AF                
  4C92  1832           JR 4CC6               

L08_4C94:      ; vient de 08:4CC6
  4C94  cdce18         CALL 18CE             ; _inc_ptr_ahl
  4C97  f5             PUSH AF               
  4C98  e5             PUSH HL               
  4C99  cd211c         CALL 1C21             ; _GETB_AHL
  4C9C  e67f           AND 7F                
  4C9E  fe0a           CP 0A                 
  4CA0  302d           JR NC,4CCF            
  4CA2  e1             POP HL                
  4CA3  f1             POP AF                
  4CA4  cdce18         CALL 18CE             ; _inc_ptr_ahl
  4CA7  1b             DEC DE                
  4CA8  d5             PUSH DE               
  4CA9  cdae45         CALL 45AE             
  4CAC  1b             DEC DE                
  4CAD  19             ADD HL,DE             
  4CAE  ce00           ADC A,00              
  4CB0  ed5bcece       LD DE,(CECE)          
  4CB4  cb72           BIT 6,D               
  4CB6  d1             POP DE                
  4CB7  280d           JR Z,4CC6             
  4CB9  1b             DEC DE                
  4CBA  d5             PUSH DE               
  4CBB  cdce18         CALL 18CE             ; _inc_ptr_ahl
  4CBE  cdae45         CALL 45AE             
  4CC1  1b             DEC DE                
  4CC2  19             ADD HL,DE             
  4CC3  ce00           ADC A,00              
  4CC5  d1             POP DE                
L08_4CC6:      ; vient de 08:4C92, 08:4CB7
  4CC6  10cc           DJNZ 4C94             
L08_4CC8:      ; vient de 08:4CD1
  4CC8  ed4bcece       LD BC,(CECE)          
  4CCC  c3594d         JP 4D59               

L08_4CCF:      ; vient de 08:4CA0
  4CCF  e1             POP HL                
  4CD0  f1             POP AF                
  4CD1  18f5           JR 4CC8               

L08_4CD3:      ; vient de 08:4C52
  4CD3  0640           LD B,40               
  4CD5  fe0f           CP 0F                 
  4CD7  ca544c         JP Z,4C54             
  4CDA  fe10           CP 10                 
  4CDC  c2b00e         JP NZ,0EB0            
  4CDF  23             INC HL                
  4CE0  0600           LD B,00               
  4CE2  4e             LD C,(HL)             
  4CE3  e1             POP HL                
  4CE4  f1             POP AF                
  4CE5  09             ADD HL,BC             
  4CE6  ce00           ADC A,00              
  4CE8  eb             EX DE,HL              
  4CE9  ed42           SBC HL,BC             
  4CEB  fdcb1c7e       BIT 7,(IY+28)         
  4CEF  2805           JR Z,4CF6             
  4CF1  010600         LD BC,0006            
  4CF4  ed42           SBC HL,BC             
L08_4CF6:      ; vient de 08:4CEF
  4CF6  eb             EX DE,HL              
  4CF7  f5             PUSH AF               
  4CF8  e5             PUSH HL               
  4CF9  cd211c         CALL 1C21             ; _GETB_AHL
  4CFC  47             LD B,A                
  4CFD  04             INC B                 
  4CFE  e1             POP HL                
  4CFF  f1             POP AF                
  4D00  cdce18         CALL 18CE             ; _inc_ptr_ahl
  4D03  1850           JR 4D55               

L08_4D05:      ; vient de 08:4D55
  4D05  c5             PUSH BC               
  4D06  d5             PUSH DE               
  4D07  cdce18         CALL 18CE             ; _inc_ptr_ahl
  4D0A  cdae45         CALL 45AE             
  4D0D  19             ADD HL,DE             
  4D0E  ce00           ADC A,00              
  4D10  fdcb1c7e       BIT 7,(IY+28)         
  4D14  2824           JR Z,4D3A             
  4D16  f5             PUSH AF               
  4D17  e5             PUSH HL               
  4D18  cd211c         CALL 1C21             ; _GETB_AHL
  4D1B  e1             POP HL                
  4D1C  c1             POP BC                
  4D1D  4f             LD C,A                
  4D1E  78             LD A,B                
  4D1F  cdce18         CALL 18CE             ; _inc_ptr_ahl
  4D22  cb51           BIT 2,C               
  4D24  2814           JR Z,4D3A             
  4D26  cdae45         CALL 45AE             
  4D29  c1             POP BC                
  4D2A  f5             PUSH AF               
  4D2B  e5             PUSH HL               
  4D2C  c5             PUSH BC               
  4D2D  eb             EX DE,HL              
  4D2E  cdbd0f         CALL 0FBD             
  4D31  c1             POP BC                
  4D32  e5             PUSH HL               
  4D33  211000         LD HL,0010            
  4D36  09             ADD HL,BC             
  4D37  c1             POP BC                
  4D38  1814           JR 4D4E               

L08_4D3A:      ; vient de 08:4D14, 08:4D24
  4D3A  d1             POP DE                
  4D3B  f5             PUSH AF               
  4D3C  e5             PUSH HL               
  4D3D  cd211c         CALL 1C21             ; _GETB_AHL
  4D40  011000         LD BC,0010            
  4D43  3c             INC A                 
  4D44  2003           JR NZ,4D49            
  4D46  01fdff         LD BC,FFFD            
L08_4D49:      ; vient de 08:4D44
  4D49  010a00         LD BC,000A            
  4D4C  eb             EX DE,HL              
  4D4D  09             ADD HL,BC             
L08_4D4E:      ; vient de 08:4D38
  4D4E  eb             EX DE,HL              
  4D4F  e1             POP HL                
  4D50  f1             POP AF                
  4D51  09             ADD HL,BC             
  4D52  ce00           ADC A,00              
  4D54  c1             POP BC                
L08_4D55:      ; vient de 08:4D03
  4D55  10ae           DJNZ 4D05             
  4D57  0680           LD B,80               
L08_4D59:      ; vient de 08:4CCC
  4D59  d5             PUSH DE               
  4D5A  fd7e02         LD A,(IY+2)           
  4D5D  4f             LD C,A                
  4D5E  ed43cece       LD (CECE),BC          
  4D62  e60f           AND 0F                
  4D64  b0             OR B                  
  4D65  fd7702         LD (IY+2),A           
  4D68  21264f         LD HL,4F26            
  4D6B  cd410f         CALL 0F41             
  4D6E  fdcb1eae       RES 5,(IY+30)         
  4D72  cdf04f         CALL 4FF0             
  4D75  3aa1c0         LD A,(C0A1)           ; _OP3EXPL
  4D78  47             LD B,A                
  4D79  2a9fc0         LD HL,(C09F)          ; _OP3
  4D7C  110b00         LD DE,000B            
  4D7F  cdfd00         CALL 00FD             
  4D82  2805           JR Z,4D89             
  4D84  111800         LD DE,0018            
  4D87  cb38           SRL B                 
L08_4D89:      ; vient de 08:4D82
  4D89  04             INC B                 
  4D8A  af             XOR A                 
  4D8B  181a           JR 4DA7               

L08_4D8D:      ; vient de 08:4DA7
  4D8D  19             ADD HL,DE             
  4D8E  cd0201         CALL 0102             
  4D91  2014           JR NZ,4DA7            
  4D93  c5             PUSH BC               
  4D94  d5             PUSH DE               
  4D95  e5             PUSH HL               
  4D96  cdf951         CALL 51F9             
  4D99  e1             POP HL                
  4D9A  d1             POP DE                
  4D9B  c1             POP BC                
  4D9C  fe0a           CP 0A                 
  4D9E  3007           JR NC,4DA7            
  4DA0  2b             DEC HL                
  4DA1  cdfd00         CALL 00FD             
  4DA4  2801           JR Z,4DA7             
  4DA6  2b             DEC HL                
L08_4DA7:      ; vient de 08:4D8B, 08:4D91, 08:4D9E, 08:4DA4
  4DA7  10e4           DJNZ 4D8D             
  4DA9  eb             EX DE,HL              
  4DAA  cd670f         CALL 0F67             
  4DAD  ed4bcece       LD BC,(CECE)          
  4DB1  fd7102         LD (IY+2),C           
  4DB4  d5             PUSH DE               
  4DB5  cb78           BIT 7,B               
  4DB7  281e           JR Z,4DD7             
  4DB9  3e09           LD A,09               
L08_4DBB:      ; vient de 08:4DD5
  4DBB  f5             PUSH AF               
  4DBC  cd5831         CALL 3158             
  4DBF  d7             RST 10                
  4DC0  3811           JR C,4DD3             
  4DC2  cd6c38         CALL 386C             
  4DC5  eb             EX DE,HL              
  4DC6  cd0021         CALL 2100             
  4DC9  f1             POP AF                
  4DCA  e1             POP HL                
  4DCB  19             ADD HL,DE             
  4DCC  110900         LD DE,0009            
  4DCF  19             ADD HL,DE             
  4DD0  e5             PUSH HL               
  4DD1  1801           JR 4DD4               

L08_4DD3:      ; vient de 08:4DC0
  4DD3  f1             POP AF                
L08_4DD4:      ; vient de 08:4DD1
  4DD4  3d             DEC A                 
  4DD5  20e4           JR NZ,4DBB            
L08_4DD7:      ; vient de 08:4DB7
  4DD7  cdf021         CALL 21F0             
  4DDA  d1             POP DE                
  4DDB  e1             POP HL                
  4DDC  b7             OR A                  
  4DDD  ed52           SBC HL,DE             
  4DDF  3805           JR C,4DE6             
  4DE1  2803           JR Z,4DE6             
  4DE3  cd1a24         CALL 241A             
L08_4DE6:      ; vient de 08:4DDF, 08:4DE1
  4DE6  ed4bcece       LD BC,(CECE)          
  4DEA  cdcc00         CALL 00CC             
  4DED  cb60           BIT 4,B               
  4DEF  c5             PUSH BC               
  4DF0  c43c3b         CALL NZ,3B3C          
  4DF3  c1             POP BC                
  4DF4  cb68           BIT 5,B               
  4DF6  c5             PUSH BC               
  4DF7  c4423b         CALL NZ,3B42          
  4DFA  c1             POP BC                
  4DFB  cb70           BIT 6,B               
  4DFD  c5             PUSH BC               
  4DFE  c4483b         CALL NZ,3B48          
  4E01  c1             POP BC                
  4E02  cb78           BIT 7,B               
  4E04  c44e3b         CALL NZ,3B4E          
  4E07  3e05           LD A,05               
  4E09  cdfd4f         CALL 4FFD             
  4E0C  cd0201         CALL 0102             
  4E0F  280e           JR Z,4E1F             
  4E11  3e09           LD A,09               
L08_4E13:      ; vient de 08:4E1D
  4E13  f5             PUSH AF               
  4E14  cd5831         CALL 3158             
  4E17  d7             RST 10                
  4E18  d40520         CALL NC,2005          ; _delvar
  4E1B  f1             POP AF                
  4E1C  3d             DEC A                 
  4E1D  20f4           JR NZ,4E13            
L08_4E1F:      ; vient de 08:4E0F
  4E1F  cda745         CALL 45A7             
  4E22  cdce18         CALL 18CE             ; _inc_ptr_ahl
  4E25  cdce18         CALL 18CE             ; _inc_ptr_ahl
  4E28  f5             PUSH AF               
  4E29  e5             PUSH HL               
  4E2A  cd211c         CALL 1C21             ; _GETB_AHL
  4E2D  cbbf           RES 7,A               
  4E2F  fd7704         LD (IY+4),A           
  4E32  e1             POP HL                
  4E33  f1             POP AF                
  4E34  cdce18         CALL 18CE             ; _inc_ptr_ahl
  4E37  cd0201         CALL 0102             
  4E3A  2813           JR Z,4E4F             
  4E3C  fdcb1c7e       BIT 7,(IY+28)         
  4E40  280d           JR Z,4E4F             
  4E42  f5             PUSH AF               
  4E43  e5             PUSH HL               
  4E44  cd211c         CALL 1C21             ; _GETB_AHL
  4E47  fd771a         LD (IY+26),A          
  4E4A  e1             POP HL                
  4E4B  f1             POP AF                
  4E4C  cdce18         CALL 18CE             ; _inc_ptr_ahl
L08_4E4F:      ; vient de 08:4E3A, 08:4E40
  4E4F  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  4E52  cd7a4f         CALL 4F7A             
  4E55  cd2047         CALL 4720             ; _SET_ABS_DEST_ADDR
  4E58  cd0e53         CALL 530E             ; _mm_ldir
  4E5B  fdcb1c7e       BIT 7,(IY+28)         
  4E5F  280f           JR Z,4E70             
  4E61  cdf300         CALL 00F3             
  4E64  280a           JR Z,4E70             
  4E66  af             XOR A                 
  4E67  21b8c6         LD HL,C6B8            
  4E6A  cd2047         CALL 4720             ; _SET_ABS_DEST_ADDR
  4E6D  cdb546         CALL 46B5             ; _ABS_MOV10B
L08_4E70:      ; vient de 08:4E5F, 08:4E64
  4E70  cd8b45         CALL 458B             
  4E73  cdce18         CALL 18CE             ; _inc_ptr_ahl
  4E76  cd1947         CALL 4719             
  4E79  cdd718         CALL 18D7             ; _dec_ptr_ahl
  4E7C  cd211c         CALL 1C21             ; _GETB_AHL
  4E7F  47             LD B,A                
  4E80  04             INC B                 
  4E81  1865           JR 4EE8               

L08_4E83:      ; vient de 08:4EE8
  4E83  c5             PUSH BC               
  4E84  cda745         CALL 45A7             
  4E87  cd211c         CALL 1C21             ; _GETB_AHL
  4E8A  f5             PUSH AF               
  4E8B  e67f           AND 7F                
  4E8D  cd1c31         CALL 311C             
  4E90  cda745         CALL 45A7             
  4E93  cdce18         CALL 18CE             ; _inc_ptr_ahl
  4E96  cdb34f         CALL 4FB3             
  4E99  cd0201         CALL 0102             
  4E9C  2833           JR Z,4ED1             
  4E9E  e67f           AND 7F                
  4EA0  cd5831         CALL 3158             
  4EA3  cda745         CALL 45A7             
  4EA6  fdcb1c7e       BIT 7,(IY+28)         
  4EAA  2853           JR Z,4EFF             
  4EAC  f5             PUSH AF               
  4EAD  e5             PUSH HL               
  4EAE  cd211c         CALL 1C21             ; _GETB_AHL
  4EB1  e1             POP HL                
  4EB2  c1             POP BC                
  4EB3  4f             LD C,A                
  4EB4  78             LD A,B                
  4EB5  cdce18         CALL 18CE             ; _inc_ptr_ahl
  4EB8  cd1947         CALL 4719             
  4EBB  cb51           BIT 2,C               
  4EBD  2840           JR Z,4EFF             
  4EBF  cdae45         CALL 45AE             
  4EC2  eb             EX DE,HL              
  4EC3  cdbd0f         CALL 0FBD             
  4EC6  23             INC HL                
  4EC7  23             INC HL                
  4EC8  e5             PUSH HL               
  4EC9  60             LD H,B                
  4ECA  69             LD L,C                
  4ECB  cd181f         CALL 1F18             ; _CREATERLIST
  4ECE  e1             POP HL                
  4ECF  183d           JR 4F0E               

L08_4ED1:      ; vient de 08:4E9C
  4ED1  cdfd00         CALL 00FD             
  4ED4  2811           JR Z,4EE7             
  4ED6  f5             PUSH AF               
  4ED7  e67f           AND 7F                
  4ED9  cd1c31         CALL 311C             
  4EDC  3e79           LD A,79               
  4EDE  328bc0         LD (C08B),A           ; _OP1EXPL
  4EE1  cda745         CALL 45A7             
  4EE4  cdb34f         CALL 4FB3             
L08_4EE7:      ; vient de 08:4ED4, 08:4F24
  4EE7  c1             POP BC                
L08_4EE8:      ; vient de 08:4E81
  4EE8  1099           DJNZ 4E83             
  4EEA  fdcb1c7e       BIT 7,(IY+28)         
  4EEE  c8             RET Z                 
  4EEF  cd544f         CALL 4F54             
  4EF2  cd2047         CALL 4720             ; _SET_ABS_DEST_ADDR
  4EF5  cda745         CALL 45A7             
  4EF8  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  4EFB  cd0e53         CALL 530E             ; _mm_ldir
  4EFE  c9             RET                   

L08_4EFF:      ; vient de 08:4EAA, 08:4EBD
  4EFF  cd211c         CALL 1C21             ; _GETB_AHL
  4F02  3c             INC A                 
  4F03  1189c0         LD DE,C089            ; adresse de _OP1
  4F06  0600           LD B,00               
  4F08  c4c01e         CALL NZ,1EC0          ; _CREATEREAL
  4F0B  210a00         LD HL,000A            
L08_4F0E:      ; vient de 08:4ECF
  4F0E  eb             EX DE,HL              
  4F0F  78             LD A,B                
  4F10  cd2047         CALL 4720             ; _SET_ABS_DEST_ADDR
  4F13  cda745         CALL 45A7             
  4F16  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  4F19  eb             EX DE,HL              
  4F1A  af             XOR A                 
  4F1B  cdb946         CALL 46B9             
  4F1E  cd8b45         CALL 458B             
  4F21  cd1947         CALL 4719             
  4F24  18c1           JR 4EE7               

L08_4F26:      ; reprise après une erreur, filet posé en 08:4D68
  4F26  c1             POP BC                
  4F27  fd7102         LD (IY+2),C           
  4F2A  c3160f         JP 0F16               

L08_4F2D:      ; vient de 08:499B, 08:49F4, 08:4A47, 08:4C1D
  4F2D  cdde32         CALL 32DE             
  4F30  fe32           CP 32                 
  4F32  caa40e         JP Z,0EA4             
  4F35  cd1a33         CALL 331A             
  4F38  c2a40e         JP NZ,0EA4            
  4F3B  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  4F3E  fe3d           CP 3D                 
  4F40  cc191a         CALL Z,1A19           
L08_4F43:      ; vient de 00:2EAC, 08:49B3, 08:4A16
  4F43  3eff           LD A,FF               
  4F45  3289c0         LD (C089),A           ; _OP1
  4F48  cdfa31         CALL 31FA             
  4F4B  cd7e10         CALL 107E             ; _OP1TOOP4
  4F4E  3a89c0         LD A,(C089)           ; _OP1
  4F51  e61f           AND 1F                
  4F53  c9             RET                   

L08_4F54:      ; bloc des styles du mode : 50 octets, ou 5 en mode différentiel ; vient de 08:4BEA, 08:4EEF
  4F54  213200         LD HL,0032            
  4F57  af             XOR A                 
  4F58  11efce         LD DE,CEEF            
  4F5B  cdf300         CALL 00F3             
  4F5E  2015           JR NZ,4F75            
  4F60  1121cf         LD DE,CF21            
  4F63  cdfd00         CALL 00FD             
  4F66  200d           JR NZ,4F75            
  4F68  1153cf         LD DE,CF53            
  4F6B  cdf800         CALL 00F8             
  4F6E  2005           JR NZ,4F75            
  4F70  1185cf         LD DE,CF85            
  4F73  2e05           LD L,05               
L08_4F75:      ; vient de 08:4F5E, 08:4F66, 08:4F6E
  4F75  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  4F78  eb             EX DE,HL              
  4F79  c9             RET                   

L08_4F7A:      ; bloc de RAM du mode courant pour une base de graphe : début en HL, longueur en C399h ; vient de 08:4B17, 08:4E52
  4F7A  eb             EX DE,HL              
  4F7B  f5             PUSH AF               
  4F7C  af             XOR A                 
  4F7D  2168c6         LD HL,C668            
  4F80  013c00         LD BC,003C            
  4F83  cdf300         CALL 00F3             
  4F86  2022           JR NZ,4FAA            
  4F88  21c5c6         LD HL,C6C5            
  4F8B  015a00         LD BC,005A            
  4F8E  cdf800         CALL 00F8             
  4F91  2017           JR NZ,4FAA            
  4F93  2122c7         LD HL,C722            
  4F96  cdfd00         CALL 00FD             
  4F99  200f           JR NZ,4FAA            
  4F9B  217fc7         LD HL,C77F            
  4F9E  019100         LD BC,0091            
  4FA1  fdcb1c7e       BIT 7,(IY+28)         
  4FA5  2003           JR NZ,4FAA            
  4FA7  017000         LD BC,0070            
L08_4FAA:      ; vient de 08:4F86, 08:4F91, 08:4F99, 08:4FA5
  4FAA  ed4399c3       LD (C399),BC          
  4FAE  3298c3         LD (C398),A           ; _MM_NUM_BYTES
  4FB1  c1             POP BC                
  4FB2  c9             RET                   

L08_4FB3:      ; vient de 08:4E96, 08:4EE4
  4FB3  cdae45         CALL 45AE             
  4FB6  cd1947         CALL 4719             
  4FB9  eb             EX DE,HL              
  4FBA  e5             PUSH HL               
  4FBB  cd791f         CALL 1F79             ; _CREATEEQU
  4FBE  eb             EX DE,HL              
  4FBF  78             LD A,B                
  4FC0  cdf434         CALL 34F4             
  4FC3  cd2047         CALL 4720             ; _SET_ABS_DEST_ADDR
  4FC6  e1             POP HL                
  4FC7  af             XOR A                 
  4FC8  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  4FCB  d5             PUSH DE               
  4FCC  7c             LD A,H                
  4FCD  b5             OR L                  
  4FCE  280f           JR Z,4FDF             
  4FD0  cda745         CALL 45A7             
  4FD3  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  4FD6  cd0e53         CALL 530E             ; _mm_ldir
  4FD9  cd8b45         CALL 458B             
  4FDC  cd1947         CALL 4719             
L08_4FDF:      ; vient de 08:4FCE
  4FDF  e1             POP HL                
  4FE0  d1             POP DE                
  4FE1  f1             POP AF                
  4FE2  d5             PUSH DE               
  4FE3  cb7f           BIT 7,A               
  4FE5  c8             RET Z                 
  4FE6  cd2522         CALL 2225             ; _RAM_PAGE_7
  4FE9  cbee           SET 5,(HL)            
  4FEB  c9             RET                   

L08_4FEC:      ; StGDB : compte les équations du mode (C0A1h) et leur taille (C09Fh) ; vient de 08:4A55
  4FEC  fdcb1eee       SET 5,(IY+30)         
L08_4FF0:      ; vient de 08:4D72
  4FF0  210000         LD HL,0000            
  4FF3  229fc0         LD (C09F),HL          ; _OP3
  4FF6  22a1c0         LD (C0A1),HL          ; _OP3EXPL
  4FF9  3e02           LD A,02               
  4FFB  180e           JR 500B               

L08_4FFD:      ; parcours des équations du mode, action en A (C096h) : 1 type 14h vers 0Ah, 3 FnOn, 4 FnOff, 5 suppression ; vient de 00:33AA, 08:4E09
  4FFD  3296c0         LD (C096),A           ; _OP2EXPL
  5000  181b           JR 501D               

L08_5002:      ; vient de 00:2A20
  5002  3e06           LD A,06               
  5004  1805           JR 500B               

L08_5006:      ; vient de 00:2E0A
  5006  3e07           LD A,07               
  5008  1801           JR 500B               

L08_500A:      ; vient de 00:2EE2
  500A  af             XOR A                 
L08_500B:      ; vient de 00:3662, 08:4FFB, 08:5004, 08:5008
  500B  3296c0         LD (C096),A           ; _OP2EXPL
  500E  2a8dd2         LD HL,(D28D)          
  5011  22a8d1         LD (D1A8),HL          
  5014  cd2c12         CALL 122C             ; _ZEROOP1
  5017  cd4f22         CALL 224F             
  501A  cd4f22         CALL 224F             
L08_501D:      ; vient de 08:5000
  501D  3a96c0         LD A,(C096)           ; _OP2EXPL
  5020  fe08           CP 08                 
  5022  3e01           LD A,01               
  5024  f5             PUSH AF               
  5025  cc2231         CALL Z,3122           
  5028  f1             POP AF                
  5029  c41c31         CALL NZ,311C          
  502C  21ffbf         LD HL,BFFF            
  502F  cd2522         CALL 2225             ; _RAM_PAGE_7
L08_5032:      ; vient de 08:5179, 08:51F6
  5032  eb             EX DE,HL              
  5033  2a98d2         LD HL,(D298)          
  5036  b7             OR A                  
  5037  ed52           SBC HL,DE             
  5039  c8             RET Z                 
  503A  eb             EX DE,HL              
  503B  e5             PUSH HL               
  503C  7e             LD A,(HL)             
  503D  e61f           AND 1F                
  503F  cd4c17         CALL 174C             
  5042  207e           JR NZ,50C2            
  5044  3a96c0         LD A,(C096)           ; _OP2EXPL
  5047  fe01           CP 01                 
  5049  200d           JR NZ,5058            
  504B  7e             LD A,(HL)             
  504C  cb67           BIT 4,A               
  504E  2805           JR Z,5055             
  5050  e6e0           AND E0                
  5052  f60a           OR 0A                 
  5054  77             LD (HL),A             
L08_5055:      ; vient de 08:504E, 08:5061, 08:5085
  5055  c36a51         JP 516A               

L08_5058:      ; vient de 08:5049
  5058  fe06           CP 06                 
  505A  2803           JR Z,505F             
  505C  b7             OR A                  
  505D  2028           JR NZ,5087            
L08_505F:      ; vient de 08:505A
  505F  cb6e           BIT 5,(HL)            
  5061  28f2           JR Z,5055             
  5063  3a96c0         LD A,(C096)           ; _OP2EXPL
  5066  fdcb0246       BIT 0,(IY+2)          ; plotflags/grfmodeflags
  506A  201b           JR NZ,5087            
  506C  fe06           CP 06                 
  506E  2817           JR Z,5087             
  5070  fe08           CP 08                 
  5072  2813           JR Z,5087             
  5074  3ab4c1         LD A,(C1B4)           
  5077  fe19           CP 19                 
  5079  280c           JR Z,5087             
  507B  cd5417         CALL 1754             
  507E  2007           JR NZ,5087            
  5080  7e             LD A,(HL)             
  5081  e61f           AND 1F                
  5083  fe14           CP 14                 
  5085  20ce           JR NZ,5055            
L08_5087:      ; 6 références
  5087  2b             DEC HL                
  5088  2b             DEC HL                
  5089  2b             DEC HL                
  508A  2b             DEC HL                
  508B  2b             DEC HL                
  508C  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  508F  47             LD B,A                
  5090  be             CP (HL)               
  5091  2815           JR Z,50A8             
  5093  fdcb027e       BIT 7,(IY+2)          ; grfrecurm (plotflags/grfmodeflags)
  5097  c26a51         JP NZ,516A            
  509A  3a96c0         LD A,(C096)           ; _OP2EXPL
  509D  fe08           CP 08                 
  509F  78             LD A,B                
  50A0  ca6a51         JP Z,516A             
  50A3  3c             INC A                 
  50A4  96             SUB (HL)              
  50A5  c26a51         JP NZ,516A            
L08_50A8:      ; vient de 08:5091
  50A8  118bc0         LD DE,C08B            ; adresse de _OP1EXPL
  50AB  4f             LD C,A                
  50AC  05             DEC B                 
  50AD  2b             DEC HL                
  50AE  3a96c0         LD A,(C096)           ; _OP2EXPL
  50B1  fe08           CP 08                 
  50B3  280b           JR Z,50C0             
  50B5  fdcb0276       BIT 6,(IY+2)          ; grfparamm (plotflags/grfmodeflags)
  50B9  2805           JR Z,50C0             
  50BB  3e79           LD A,79               
  50BD  be             CP (HL)               
  50BE  2805           JR Z,50C5             
L08_50C0:      ; vient de 08:50B3, 08:50B9, 08:50C7
  50C0  1a             LD A,(DE)             
  50C1  be             CP (HL)               
L08_50C2:      ; vient de 08:5042
  50C2  c26a51         JP NZ,516A            
L08_50C5:      ; vient de 08:50BE
  50C5  2b             DEC HL                
  50C6  13             INC DE                
  50C7  10f7           DJNZ 50C0             
  50C9  7e             LD A,(HL)             
  50CA  fe30           CP 30                 
  50CC  da6a51         JP C,516A             
  50CF  fe3a           CP 3A                 
  50D1  d26a51         JP NC,516A            
  50D4  e60f           AND 0F                
  50D6  ca6a51         JP Z,516A             
  50D9  cb01           RLC C                 
  50DB  2012           JR NZ,50EF            
  50DD  cd5012         CALL 1250             
  50E0  57             LD D,A                
  50E1  2b             DEC HL                
  50E2  7e             LD A,(HL)             
  50E3  fe30           CP 30                 
  50E5  da6a51         JP C,516A             
  50E8  fe3a           CP 3A                 
  50EA  307e           JR NC,516A            
  50EC  e60f           AND 0F                
  50EE  82             ADD A,D               
L08_50EF:      ; vient de 08:50DB
  50EF  47             LD B,A                
  50F0  3a96c0         LD A,(C096)           ; _OP2EXPL
  50F3  fe07           CP 07                 
  50F5  3005           JR NC,50FC            
  50F7  fe03           CP 03                 
  50F9  d27c51         JP NC,517C            
L08_50FC:      ; vient de 08:50F5, 08:517E
  50FC  78             LD A,B                
  50FD  32a2c0         LD (C0A2),A           ; _OP3M
  5100  cd2252         CALL 5222             
  5103  2aa8d1         LD HL,(D1A8)          
  5106  cd0d22         CALL 220D             
  5109  cdf024         CALL 24F0             
  510C  b6             OR (HL)               
  510D  77             LD (HL),A             
  510E  3a96c0         LD A,(C096)           ; _OP2EXPL
  5111  fe02           CP 02                 
  5113  2055           JR NZ,516A            
  5115  e1             POP HL                
  5116  e5             PUSH HL               
  5117  cd9f17         CALL 179F             
  511A  2a9fc0         LD HL,(C09F)          ; _OP3
  511D  19             ADD HL,DE             
  511E  dac40e         JP C,0EC4             
  5121  229fc0         LD (C09F),HL          ; _OP3
  5124  cd0201         CALL 0102             
  5127  283d           JR Z,5166             
  5129  fdcb1e6e       BIT 5,(IY+30)         
  512D  2837           JR Z,5166             
  512F  cd4f22         CALL 224F             
  5132  3aa2c0         LD A,(C0A2)           ; _OP3M
  5135  cd5831         CALL 3158             
  5138  d7             RST 10                
  5139  381b           JR C,5156             
  513B  cdd10f         CALL 0FD1             
  513E  2816           JR Z,5156             
  5140  fe04           CP 04                 
  5142  2012           JR NZ,5156            
  5144  eb             EX DE,HL              
  5145  78             LD A,B                
  5146  cdae45         CALL 45AE             
  5149  7a             LD A,D                
  514A  b3             OR E                  
  514B  2809           JR Z,5156             
  514D  eb             EX DE,HL              
  514E  cdbd0f         CALL 0FBD             
  5151  23             INC HL                
  5152  23             INC HL                
  5153  eb             EX DE,HL              
  5154  1803           JR 5159               

L08_5156:      ; vient de 08:5139, 08:513E, 08:5142, 08:514B
  5156  110a00         LD DE,000A            
L08_5159:      ; vient de 08:5154
  5159  2a9fc0         LD HL,(C09F)          ; _OP3
  515C  19             ADD HL,DE             
  515D  dac40e         JP C,0EC4             
  5160  229fc0         LD (C09F),HL          ; _OP3
  5163  cddb21         CALL 21DB             
L08_5166:      ; vient de 08:5127, 08:512D
  5166  21a1c0         LD HL,C0A1            ; adresse de _OP3EXPL
  5169  34             INC (HL)              
L08_516A:      ; 12 références
  516A  e1             POP HL                
L08_516B:      ; vient de 08:5188, 08:51D3, 08:51DB, 08:51E3
  516B  cd2522         CALL 2225             ; _RAM_PAGE_7
  516E  2b             DEC HL                
  516F  2b             DEC HL                
  5170  2b             DEC HL                
  5171  2b             DEC HL                
  5172  2b             DEC HL                
  5173  5e             LD E,(HL)             
  5174  1600           LD D,00               
  5176  37             SCF                   
  5177  ed52           SBC HL,DE             
  5179  c33250         JP 5032               

L08_517C:      ; vient de 08:50F9
  517C  fe06           CP 06                 
  517E  cafc50         JP Z,50FC             
  5181  e1             POP HL                
  5182  fe03           CP 03                 
  5184  2057           JR NZ,51DD            
  5186  cb6e           BIT 5,(HL)            
  5188  20e1           JR NZ,516B            
  518A  e5             PUSH HL               
  518B  cd9f17         CALL 179F             
  518E  7a             LD A,D                
  518F  b3             OR E                  
  5190  28d8           JR Z,516A             
  5192  cd2522         CALL 2225             ; _RAM_PAGE_7
  5195  cdfd00         CALL 00FD             
  5198  2833           JR Z,51CD             
  519A  e1             POP HL                
  519B  e5             PUSH HL               
  519C  2b             DEC HL                
  519D  2b             DEC HL                
  519E  2b             DEC HL                
  519F  2b             DEC HL                
  51A0  2b             DEC HL                
  51A1  7e             LD A,(HL)             
  51A2  118ac0         LD DE,C08A            ; adresse de _OP1EXPM
  51A5  47             LD B,A                
  51A6  04             INC B                 
L08_51A7:      ; vient de 08:51AB
  51A7  12             LD (DE),A             
  51A8  13             INC DE                
  51A9  2b             DEC HL                
  51AA  7e             LD A,(HL)             
  51AB  10fa           DJNZ 51A7             
  51AD  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  51B0  ee01           XOR 01                
  51B2  328bc0         LD (C08B),A           ; _OP1EXPL
  51B5  d7             RST 10                
  51B6  381d           JR C,51D5             
  51B8  e5             PUSH HL               
  51B9  eb             EX DE,HL              
  51BA  78             LD A,B                
  51BB  cdae45         CALL 45AE             
  51BE  e1             POP HL                
  51BF  7a             LD A,D                
  51C0  b3             OR E                  
  51C1  2812           JR Z,51D5             
  51C3  cd2522         CALL 2225             ; _RAM_PAGE_7
  51C6  cbee           SET 5,(HL)            
  51C8  3e01           LD A,01               
  51CA  cd1c31         CALL 311C             
L08_51CD:      ; vient de 08:5198
  51CD  e1             POP HL                
  51CE  cbee           SET 5,(HL)            
L08_51D0:      ; vient de 08:51E7
  51D0  cdcc00         CALL 00CC             
  51D3  1896           JR 516B               

L08_51D5:      ; vient de 08:51B6, 08:51C1
  51D5  3e01           LD A,01               
  51D7  cd1c31         CALL 311C             
  51DA  e1             POP HL                
  51DB  188e           JR 516B               

L08_51DD:      ; vient de 08:5184
  51DD  fe05           CP 05                 
  51DF  2808           JR Z,51E9             
  51E1  cb6e           BIT 5,(HL)            
  51E3  2886           JR Z,516B             
  51E5  cbae           RES 5,(HL)            
  51E7  18e7           JR 51D0               

L08_51E9:      ; vient de 08:51DF
  51E9  e5             PUSH HL               
  51EA  2b             DEC HL                
  51EB  5e             LD E,(HL)             
  51EC  2b             DEC HL                
  51ED  56             LD D,(HL)             
  51EE  2b             DEC HL                
  51EF  46             LD B,(HL)             
  51F0  e1             POP HL                
  51F1  e5             PUSH HL               
  51F2  cd0520         CALL 2005             ; _delvar
  51F5  e1             POP HL                
  51F6  c33250         JP 5032               

L08_51F9:      ; vient de 00:2F06, 08:4B3D, 08:4D96
  51F9  0601           LD B,01               
  51FB  1807           JR 5204               

L08_51FD:      ; vient de 00:2F1E
  51FD  b7             OR A                  
  51FE  2002           JR NZ,5202            
  5200  3e64           LD A,64               
L08_5202:      ; vient de 08:51FE
  5202  06ff           LD B,FF               
L08_5204:      ; vient de 08:51FB, 08:5219
  5204  80             ADD A,B               
  5205  c8             RET Z                 
  5206  fe64           CP 64                 
  5208  3802           JR C,520C             
  520A  af             XOR A                 
  520B  c9             RET                   

L08_520C:      ; vient de 08:5208
  520C  f5             PUSH AF               
  520D  2aa8d1         LD HL,(D1A8)          
  5210  cd0d22         CALL 220D             
  5213  cdf024         CALL 24F0             
  5216  2003           JR NZ,521B            
  5218  f1             POP AF                
  5219  18e9           JR 5204               

L08_521B:      ; vient de 08:5216
  521B  f1             POP AF                
  521C  f5             PUSH AF               
  521D  cd1c31         CALL 311C             
  5220  f1             POP AF                
  5221  c9             RET                   

L08_5222:      ; vient de 08:5100
  5222  67             LD H,A                
  5223  cd4812         CALL 1248             
  5226  47             LD B,A                
  5227  7c             LD A,H                
  5228  e60f           AND 0F                
  522A  04             INC B                 
  522B  1802           JR 522F               

L08_522D:      ; vient de 08:522F
  522D  c60a           ADD A,0A              
L08_522F:      ; vient de 08:522B
  522F  10fc           DJNZ 522D             
  5231  c9             RET                   

  5232  db 00h,00h,C0h,01h,00h,00h,01h,00h,40h,01h,00h,80h,01h,00h,C0h,02h
  5242  db 00h,00h,02h,00h,40h,02h,00h,80h,00h,FFh,FFh,01h,FFh,3Fh,01h,FFh
  5252  db 7Fh,01h,FFh,BFh,01h,FFh,FFh,02h,FFh,3Fh,02h,FFh,7Fh,02h,FFh,BFh

L08_5262:      ; vient de 08:5340, 08:538C, 08:54D5, 08:5520
  5262  c5             PUSH BC               
  5263  da6c52         JP C,526C             
  5266  214a52         LD HL,524A            
  5269  c37252         JP 5272               

L08_526C:      ; vient de 08:5263
  526C  213252         LD HL,5232            
  526F  c37252         JP 5272               

L08_5272:      ; vient de 08:5269, 08:526F
  5272  47             LD B,A                
  5273  cb27           SLA A                 
  5275  80             ADD A,B               
  5276  0600           LD B,00               
  5278  4f             LD C,A                
  5279  09             ADD HL,BC             
  527A  cd8a17         CALL 178A             
  527D  c1             POP BC                
  527E  c9             RET                   

L08_527F:      ; 6 références
  527F  c640           ADD A,40              
  5281  d306           OUT (06),A            ; écriture port 6 : page en 8000h
  5283  c9             RET                   

L08_5284:      ; vient de 08:53CC
  5284  3aa0c3         LD A,(C3A0)           
  5287  67             LD H,A                
  5288  3a9fc3         LD A,(C39F)           
  528B  ac             XOR H                 
  528C  2813           JR Z,52A1             
  528E  7c             LD A,H                
  528F  b7             OR A                  
  5290  c29852         JP NZ,5298            
  5293  3a9fc3         LD A,(C39F)           
  5296  180d           JR 52A5               

L08_5298:      ; vient de 08:5290
  5298  3a9fc3         LD A,(C39F)           
  529B  b7             OR A                  
  529C  2023           JR NZ,52C1            
  529E  7c             LD A,H                
  529F  1804           JR 52A5               

L08_52A1:      ; vient de 08:528C
  52A1  7c             LD A,H                
  52A2  b7             OR A                  
  52A3  2803           JR Z,52A8             
L08_52A5:      ; vient de 08:5296, 08:529F
  52A5  cd7f52         CALL 527F             
L08_52A8:      ; vient de 08:52A3
  52A8  ed4ba1c3       LD BC,(C3A1)          
  52AC  2a9bc3         LD HL,(C39B)          
  52AF  ed5b9dc3       LD DE,(C39D)          
  52B3  edb0           LDIR                  
  52B5  229bc3         LD (C39B),HL          
  52B8  ed539dc3       LD (C39D),DE          
  52BC  ed43a1c3       LD (C3A1),BC          
  52C0  c9             RET                   

L08_52C1:      ; vient de 08:529C
  52C1  2aa1c3         LD HL,(C3A1)          
L08_52C4:      ; vient de 08:530B
  52C4  7c             LD A,H                
  52C5  b5             OR L                  
  52C6  c8             RET Z                 
  52C7  e5             PUSH HL               
  52C8  114000         LD DE,0040            
  52CB  b7             OR A                  
  52CC  ed52           SBC HL,DE             
  52CE  e1             POP HL                
  52CF  dad852         JP C,52D8             
  52D2  014000         LD BC,0040            
  52D5  c3da52         JP 52DA               

L08_52D8:      ; vient de 08:52CF
  52D8  44             LD B,H                
  52D9  4d             LD C,L                
L08_52DA:      ; vient de 08:52D5
  52DA  c5             PUSH BC               
  52DB  c5             PUSH BC               
  52DC  3a9fc3         LD A,(C39F)           
  52DF  cd7f52         CALL 527F             
  52E2  11a5c3         LD DE,C3A5            
  52E5  2a9bc3         LD HL,(C39B)          
  52E8  edb0           LDIR                  
  52EA  229bc3         LD (C39B),HL          
  52ED  3aa0c3         LD A,(C3A0)           
  52F0  cd7f52         CALL 527F             
  52F3  21a5c3         LD HL,C3A5            
  52F6  ed5b9dc3       LD DE,(C39D)          
  52FA  c1             POP BC                
  52FB  edb0           LDIR                  
  52FD  ed539dc3       LD (C39D),DE          
  5301  2aa1c3         LD HL,(C3A1)          
  5304  c1             POP BC                
  5305  b7             OR A                  
  5306  ed42           SBC HL,BC             
  5308  22a1c3         LD (C3A1),HL          
  530B  c3c452         JP 52C4               

_mm_ldir:      ; 10 références
  530E  f5             PUSH AF               
  530F  c5             PUSH BC               
  5310  d5             PUSH DE               
  5311  e5             PUSH HL               
L08_5312:      ; vient de 08:540F
  5312  2198c3         LD HL,C398            ; adresse de _MM_NUM_BYTES
  5315  cd8417         CALL 1784             
  5318  3e00           LD A,00               
  531A  2600           LD H,00               
  531C  2e00           LD L,00               
  531E  cd261c         CALL 1C26             
  5321  ca1254         JP Z,5412             
  5324  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  5327  cd8a17         CALL 178A             
  532A  f5             PUSH AF               
  532B  e5             PUSH HL               
  532C  cd8818         CALL 1888             
  532F  229bc3         LD (C39B),HL          
  5332  329fc3         LD (C39F),A           
  5335  e1             POP HL                
  5336  f1             POP AF                
  5337  19             ADD HL,DE             
  5338  88             ADC A,B               
  5339  cd7717         CALL 1777             
  533C  b7             OR A                  
  533D  3a9fc3         LD A,(C39F)           
  5340  cd6252         CALL 5262             
  5343  cd261c         CALL 1C26             
  5346  da5653         JP C,5356             
  5349  2198c3         LD HL,C398            ; adresse de _MM_NUM_BYTES
  534C  cd8417         CALL 1784             
  534F  ed53a1c3       LD (C3A1),DE          
  5353  c36a53         JP 536A               

L08_5356:      ; vient de 08:5346
  5356  cd7717         CALL 1777             
  5359  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  535C  cd8a17         CALL 178A             
  535F  cd7717         CALL 1777             
  5362  b7             OR A                  
  5363  ed52           SBC HL,DE             
  5365  98             SBC A,B               
  5366  23             INC HL                
  5367  22a1c3         LD (C3A1),HL          
L08_536A:      ; vient de 08:5353
  536A  2195c3         LD HL,C395            ; adresse de _ABS_DEST_ADDR
  536D  cd8a17         CALL 178A             
  5370  f5             PUSH AF               
  5371  e5             PUSH HL               
  5372  cd8818         CALL 1888             
  5375  229dc3         LD (C39D),HL          
  5378  32a0c3         LD (C3A0),A           
  537B  2198c3         LD HL,C398            ; adresse de _MM_NUM_BYTES
  537E  cd8417         CALL 1784             
  5381  e1             POP HL                
  5382  f1             POP AF                
  5383  19             ADD HL,DE             
  5384  88             ADC A,B               
  5385  47             LD B,A                
  5386  54             LD D,H                
  5387  5d             LD E,L                
  5388  b7             OR A                  
  5389  3aa0c3         LD A,(C3A0)           
  538C  cd6252         CALL 5262             
  538F  cd261c         CALL 1C26             
  5392  daa253         JP C,53A2             
  5395  2198c3         LD HL,C398            ; adresse de _MM_NUM_BYTES
  5398  cd8417         CALL 1784             
  539B  ed53a3c3       LD (C3A3),DE          
  539F  c3b653         JP 53B6               

L08_53A2:      ; vient de 08:5392
  53A2  47             LD B,A                
  53A3  54             LD D,H                
  53A4  5d             LD E,L                
  53A5  2195c3         LD HL,C395            ; adresse de _ABS_DEST_ADDR
  53A8  cd8a17         CALL 178A             
  53AB  cd7717         CALL 1777             
  53AE  b7             OR A                  
  53AF  ed52           SBC HL,DE             
  53B1  98             SBC A,B               
  53B2  23             INC HL                
  53B3  22a3c3         LD (C3A3),HL          
L08_53B6:      ; vient de 08:539F
  53B6  2aa1c3         LD HL,(C3A1)          
  53B9  ed5ba3c3       LD DE,(C3A3)          
  53BD  b7             OR A                  
  53BE  ed52           SBC HL,DE             
  53C0  dac753         JP C,53C7             
  53C3  ed53a1c3       LD (C3A1),DE          
L08_53C7:      ; vient de 08:53C0
  53C7  ed5ba1c3       LD DE,(C3A1)          
  53CB  d5             PUSH DE               
  53CC  cd8452         CALL 5284             
  53CF  0600           LD B,00               
  53D1  d1             POP DE                
  53D2  c5             PUSH BC               
  53D3  d5             PUSH DE               
  53D4  c5             PUSH BC               
  53D5  d5             PUSH DE               
  53D6  2198c3         LD HL,C398            ; adresse de _MM_NUM_BYTES
  53D9  cd8a17         CALL 178A             
  53DC  b7             OR A                  
  53DD  ed52           SBC HL,DE             
  53DF  98             SBC A,B               
  53E0  47             LD B,A                
  53E1  54             LD D,H                
  53E2  5d             LD E,L                
  53E3  2198c3         LD HL,C398            ; adresse de _MM_NUM_BYTES
  53E6  cd9917         CALL 1799             
  53E9  d1             POP DE                
  53EA  c1             POP BC                
  53EB  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  53EE  cd8a17         CALL 178A             
  53F1  19             ADD HL,DE             
  53F2  88             ADC A,B               
  53F3  47             LD B,A                
  53F4  54             LD D,H                
  53F5  5d             LD E,L                
  53F6  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  53F9  cd9917         CALL 1799             
  53FC  d1             POP DE                
  53FD  c1             POP BC                
  53FE  2195c3         LD HL,C395            ; adresse de _ABS_DEST_ADDR
  5401  cd8a17         CALL 178A             
  5404  19             ADD HL,DE             
  5405  88             ADC A,B               
  5406  47             LD B,A                
  5407  54             LD D,H                
  5408  5d             LD E,L                
  5409  2195c3         LD HL,C395            ; adresse de _ABS_DEST_ADDR
  540C  cd9917         CALL 1799             
  540F  c31253         JP 5312               

L08_5412:      ; vient de 08:5321
  5412  e1             POP HL                
  5413  d1             POP DE                
  5414  c1             POP BC                
  5415  f1             POP AF                
  5416  c9             RET                   

L08_5417:      ; vient de 08:555D
  5417  3aa0c3         LD A,(C3A0)           
  541A  67             LD H,A                
  541B  3a9fc3         LD A,(C39F)           
  541E  ac             XOR H                 
  541F  2813           JR Z,5434             
  5421  7c             LD A,H                
  5422  b7             OR A                  
  5423  c22b54         JP NZ,542B            
  5426  3a9fc3         LD A,(C39F)           
  5429  180d           JR 5438               

L08_542B:      ; vient de 08:5423
  542B  3a9fc3         LD A,(C39F)           
  542E  b7             OR A                  
  542F  2023           JR NZ,5454            
  5431  7c             LD A,H                
  5432  1804           JR 5438               

L08_5434:      ; vient de 08:541F
  5434  7c             LD A,H                
  5435  b7             OR A                  
  5436  2803           JR Z,543B             
L08_5438:      ; vient de 08:5429, 08:5432
  5438  cd7f52         CALL 527F             
L08_543B:      ; vient de 08:5436
  543B  ed4ba1c3       LD BC,(C3A1)          
  543F  2a9bc3         LD HL,(C39B)          
  5442  ed5b9dc3       LD DE,(C39D)          
  5446  edb8           LDDR                  
  5448  229bc3         LD (C39B),HL          
  544B  ed539dc3       LD (C39D),DE          
  544F  ed43a1c3       LD (C3A1),BC          
  5453  c9             RET                   

L08_5454:      ; vient de 08:542F
  5454  2aa1c3         LD HL,(C3A1)          
L08_5457:      ; vient de 08:549E
  5457  7c             LD A,H                
  5458  b5             OR L                  
  5459  c8             RET Z                 
  545A  e5             PUSH HL               
  545B  114000         LD DE,0040            
  545E  b7             OR A                  
  545F  ed52           SBC HL,DE             
  5461  e1             POP HL                
  5462  da6b54         JP C,546B             
  5465  014000         LD BC,0040            
  5468  c36d54         JP 546D               

L08_546B:      ; vient de 08:5462
  546B  44             LD B,H                
  546C  4d             LD C,L                
L08_546D:      ; vient de 08:5468
  546D  c5             PUSH BC               
  546E  c5             PUSH BC               
  546F  3a9fc3         LD A,(C39F)           
  5472  cd7f52         CALL 527F             
  5475  11e4c3         LD DE,C3E4            
  5478  2a9bc3         LD HL,(C39B)          
  547B  edb8           LDDR                  
  547D  229bc3         LD (C39B),HL          
  5480  3aa0c3         LD A,(C3A0)           
  5483  cd7f52         CALL 527F             
  5486  21e4c3         LD HL,C3E4            
  5489  ed5b9dc3       LD DE,(C39D)          
  548D  c1             POP BC                
  548E  edb8           LDDR                  
  5490  ed539dc3       LD (C39D),DE          
  5494  2aa1c3         LD HL,(C3A1)          
  5497  c1             POP BC                
  5498  b7             OR A                  
  5499  ed42           SBC HL,BC             
  549B  22a1c3         LD (C3A1),HL          
  549E  c35754         JP 5457               

_mm_lddr:      ; vient de 00:3D40, 08:7192
  54A1  f5             PUSH AF               
  54A2  c5             PUSH BC               
  54A3  d5             PUSH DE               
  54A4  e5             PUSH HL               
L08_54A5:      ; vient de 08:55A4
  54A5  2198c3         LD HL,C398            ; adresse de _MM_NUM_BYTES
  54A8  cd8417         CALL 1784             
  54AB  3e00           LD A,00               
  54AD  2600           LD H,00               
  54AF  2e00           LD L,00               
  54B1  cd261c         CALL 1C26             
  54B4  caa755         JP Z,55A7             
  54B7  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  54BA  cd8a17         CALL 178A             
  54BD  f5             PUSH AF               
  54BE  e5             PUSH HL               
  54BF  cd8818         CALL 1888             
  54C2  229bc3         LD (C39B),HL          
  54C5  329fc3         LD (C39F),A           
  54C8  e1             POP HL                
  54C9  f1             POP AF                
  54CA  b7             OR A                  
  54CB  ed52           SBC HL,DE             
  54CD  98             SBC A,B               
  54CE  47             LD B,A                
  54CF  54             LD D,H                
  54D0  5d             LD E,L                
  54D1  37             SCF                   
  54D2  3a9fc3         LD A,(C39F)           
  54D5  cd6252         CALL 5262             
  54D8  cd261c         CALL 1C26             
  54DB  d2eb54         JP NC,54EB            
  54DE  2198c3         LD HL,C398            ; adresse de _MM_NUM_BYTES
  54E1  cd8417         CALL 1784             
  54E4  ed53a1c3       LD (C3A1),DE          
  54E8  c3fc54         JP 54FC               

L08_54EB:      ; vient de 08:54DB
  54EB  47             LD B,A                
  54EC  54             LD D,H                
  54ED  5d             LD E,L                
  54EE  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  54F1  cd8a17         CALL 178A             
  54F4  b7             OR A                  
  54F5  ed52           SBC HL,DE             
  54F7  98             SBC A,B               
  54F8  23             INC HL                
  54F9  22a1c3         LD (C3A1),HL          
L08_54FC:      ; vient de 08:54E8
  54FC  2195c3         LD HL,C395            ; adresse de _ABS_DEST_ADDR
  54FF  cd8a17         CALL 178A             
  5502  f5             PUSH AF               
  5503  e5             PUSH HL               
  5504  cd8818         CALL 1888             
  5507  229dc3         LD (C39D),HL          
  550A  32a0c3         LD (C3A0),A           
  550D  2198c3         LD HL,C398            ; adresse de _MM_NUM_BYTES
  5510  cd8417         CALL 1784             
  5513  e1             POP HL                
  5514  f1             POP AF                
  5515  b7             OR A                  
  5516  ed52           SBC HL,DE             
  5518  98             SBC A,B               
  5519  47             LD B,A                
  551A  54             LD D,H                
  551B  5d             LD E,L                
  551C  37             SCF                   
  551D  3aa0c3         LD A,(C3A0)           
  5520  cd6252         CALL 5262             
  5523  cd261c         CALL 1C26             
  5526  d23655         JP NC,5536            
  5529  2198c3         LD HL,C398            ; adresse de _MM_NUM_BYTES
  552C  cd8417         CALL 1784             
  552F  ed53a3c3       LD (C3A3),DE          
  5533  c34755         JP 5547               

L08_5536:      ; vient de 08:5526
  5536  47             LD B,A                
  5537  54             LD D,H                
  5538  5d             LD E,L                
  5539  2195c3         LD HL,C395            ; adresse de _ABS_DEST_ADDR
  553C  cd8a17         CALL 178A             
  553F  b7             OR A                  
  5540  ed52           SBC HL,DE             
  5542  98             SBC A,B               
  5543  23             INC HL                
  5544  22a3c3         LD (C3A3),HL          
L08_5547:      ; vient de 08:5533
  5547  2aa1c3         LD HL,(C3A1)          
  554A  ed5ba3c3       LD DE,(C3A3)          
  554E  b7             OR A                  
  554F  ed52           SBC HL,DE             
  5551  da5855         JP C,5558             
  5554  ed53a1c3       LD (C3A1),DE          
L08_5558:      ; vient de 08:5551
  5558  ed5ba1c3       LD DE,(C3A1)          
  555C  d5             PUSH DE               
  555D  cd1754         CALL 5417             
  5560  0600           LD B,00               
  5562  d1             POP DE                
  5563  c5             PUSH BC               
  5564  d5             PUSH DE               
  5565  c5             PUSH BC               
  5566  d5             PUSH DE               
  5567  2198c3         LD HL,C398            ; adresse de _MM_NUM_BYTES
  556A  cd8a17         CALL 178A             
  556D  b7             OR A                  
  556E  ed52           SBC HL,DE             
  5570  98             SBC A,B               
  5571  47             LD B,A                
  5572  54             LD D,H                
  5573  5d             LD E,L                
  5574  2198c3         LD HL,C398            ; adresse de _MM_NUM_BYTES
  5577  cd9917         CALL 1799             
  557A  d1             POP DE                
  557B  c1             POP BC                
  557C  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  557F  cd8a17         CALL 178A             
  5582  b7             OR A                  
  5583  ed52           SBC HL,DE             
  5585  98             SBC A,B               
  5586  47             LD B,A                
  5587  54             LD D,H                
  5588  5d             LD E,L                
  5589  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  558C  cd9917         CALL 1799             
  558F  d1             POP DE                
  5590  c1             POP BC                
  5591  2195c3         LD HL,C395            ; adresse de _ABS_DEST_ADDR
  5594  cd8a17         CALL 178A             
  5597  b7             OR A                  
  5598  ed52           SBC HL,DE             
  559A  98             SBC A,B               
  559B  47             LD B,A                
  559C  54             LD D,H                
  559D  5d             LD E,L                
  559E  2195c3         LD HL,C395            ; adresse de _ABS_DEST_ADDR
  55A1  cd9917         CALL 1799             
  55A4  c3a554         JP 54A5               

L08_55A7:      ; vient de 08:54B4
  55A7  e1             POP HL                
  55A8  d1             POP DE                
  55A9  c1             POP BC                
  55AA  f1             POP AF                
  55AB  c9             RET                   

L08_55AC:      ; vient de 08:55C7, 08:592F
  55AC  cd7261         CALL 6172             
  55AF  b7             OR A                  
  55B0  c9             RET                   

L08_55B1:      ; vient de 08:5770, 08:5775, 08:577A
  55B1  cd8e5e         CALL 5E8E             
  55B4  cb46           BIT 0,(HL)            
  55B6  c8             RET Z                 
  55B7  fe03           CP 03                 
  55B9  c0             RET NZ                
  55BA  f5             PUSH AF               
  55BB  e5             PUSH HL               
  55BC  cd4261         CALL 6142             
  55BF  e1             POP HL                
  55C0  f1             POP AF                
  55C1  cdfc5c         CALL 5CFC             
  55C4  cd2561         CALL 6125             
  55C7  cdac55         CALL 55AC             
  55CA  200b           JR NZ,55D7            
  55CC  c5             PUSH BC               
  55CD  e1             POP HL                
  55CE  e5             PUSH HL               
  55CF  cdd417         CALL 17D4             
  55D2  cd1e11         CALL 111E             ; _OP2TOOP1
  55D5  1814           JR 55EB               

L08_55D7:      ; vient de 08:55CA
  55D7  c5             PUSH BC               
  55D8  ed43c0c0       LD (C0C0),BC          ; _OP6
  55DC  cdec46         CALL 46EC             
  55DF  210100         LD HL,0001            
  55E2  22c2c0         LD (C0C2),HL          ; _OP6EXPL
  55E5  cdb837         CALL 37B8             
  55E8  cd2561         CALL 6125             
L08_55EB:      ; vient de 08:55D5
  55EB  cde039         CALL 39E0             ; _LOGX
  55EE  213361         LD HL,6133            
  55F1  cd9411         CALL 1194             ; _MOV10TOOP2
  55F4  cda439         CALL 39A4             ; _FPDIV
  55F7  cd6417         CALL 1764             
  55FA  1600           LD D,00               
  55FC  cd0a37         CALL 370A             
  55FF  cd4f22         CALL 224F             
  5602  e1             POP HL                
  5603  e5             PUSH HL               
  5604  22c0c0         LD (C0C0),HL          ; _OP6
  5607  cdbe37         CALL 37BE             
  560A  cd4f22         CALL 224F             
  560D  cd3d61         CALL 613D             
  5610  280e           JR Z,5620             
  5612  cdaa10         CALL 10AA             ; _OP1TOOP3
  5615  cd8223         CALL 2382             
  5618  cd1910         CALL 1019             
  561B  3006           JR NC,5623            
  561D  cde910         CALL 10E9             ; _OP3TOOP1
L08_5620:      ; vient de 08:5610
  5620  cdd623         CALL 23D6             
L08_5623:      ; vient de 08:561B
  5623  e1             POP HL                
  5624  22c0c0         LD (C0C0),HL          ; _OP6
  5627  cdc437         CALL 37C4             
  562A  cdd621         CALL 21D6             
  562D  cd1611         CALL 1116             ; _OP1TOOP5
  5630  cd8c39         CALL 398C             ; _FPSUB
  5633  cdd621         CALL 21D6             
  5636  cda439         CALL 39A4             ; _FPDIV
  5639  cd3d61         CALL 613D             
  563C  280e           JR Z,564C             
  563E  cdaa10         CALL 10AA             ; _OP1TOOP3
  5641  cdff22         CALL 22FF             
  5644  cd1910         CALL 1019             
  5647  3806           JR C,564F             
  5649  cde910         CALL 10E9             ; _OP3TOOP1
L08_564C:      ; vient de 08:563C
  564C  cdf223         CALL 23F2             
L08_564F:      ; vient de 08:5647
  564F  cde410         CALL 10E4             ; _OP5TOOP1
  5652  cdff22         CALL 22FF             
  5655  f7             RST 30                
  5656  cd3d61         CALL 613D             
  5659  fdcb19ee       SET 5,(IY+25)         
  565D  fdcb19d6       SET 2,(IY+25)         
  5661  fdcb19ce       SET 1,(IY+25)         
  5665  280d           JR Z,5674             
  5667  cdaa10         CALL 10AA             ; _OP1TOOP3
  566A  cd7023         CALL 2370             
  566D  cd1910         CALL 1019             
  5670  d8             RET C                 
  5671  cde910         CALL 10E9             ; _OP3TOOP1
L08_5674:      ; vient de 08:5665
  5674  c3bd23         JP 23BD               

L08_5677:      ; vient de 08:57D7, 08:57DC, 08:57E1
  5677  326bc5         LD (C56B),A           
  567A  cd8e5e         CALL 5E8E             
  567D  cb46           BIT 0,(HL)            
  567F  c8             RET Z                 
  5680  fe03           CP 03                 
  5682  c8             RET Z                 
  5683  f5             PUSH AF               
  5684  f5             PUSH AF               
  5685  e5             PUSH HL               
  5686  cd4261         CALL 6142             
  5689  e1             POP HL                
  568A  f1             POP AF                
  568B  cdfc5c         CALL 5CFC             
  568E  cd2561         CALL 6125             
  5691  f1             POP AF                
  5692  f5             PUSH AF               
  5693  c5             PUSH BC               
  5694  ed43c0c0       LD (C0C0),BC          ; _OP6
  5698  fe02           CP 02                 
  569A  301d           JR NC,56B9            
  569C  3a1ac8         LD A,(C81A)           
  569F  2a1bc8         LD HL,(C81B)          
  56A2  cdec46         CALL 46EC             
  56A5  cdc437         CALL 37C4             
  56A8  cd2b57         CALL 572B             
  56AB  e1             POP HL                
  56AC  e5             PUSH HL               
  56AD  22c0c0         LD (C0C0),HL          ; _OP6
  56B0  cdbe37         CALL 37BE             
  56B3  cd2561         CALL 6125             
  56B6  cd0c57         CALL 570C             
L08_56B9:      ; vient de 08:569A
  56B9  e1             POP HL                
  56BA  e5             PUSH HL               
  56BB  22c0c0         LD (C0C0),HL          ; _OP6
  56BE  cdc437         CALL 37C4             
  56C1  cdd256         CALL 56D2             
  56C4  e1             POP HL                
  56C5  e5             PUSH HL               
  56C6  22c0c0         LD (C0C0),HL          ; _OP6
  56C9  cdbe37         CALL 37BE             
  56CC  cded56         CALL 56ED             
  56CF  e1             POP HL                
  56D0  f1             POP AF                
  56D1  c9             RET                   

L08_56D2:      ; vient de 08:56C1
  56D2  cdaa10         CALL 10AA             ; _OP1TOOP3
  56D5  fdcb194e       BIT 1,(IY+25)         
  56D9  280a           JR Z,56E5             
  56DB  cd7023         CALL 2370             
  56DE  cd1910         CALL 1019             
  56E1  d8             RET C                 
  56E2  cde910         CALL 10E9             ; _OP3TOOP1
L08_56E5:      ; vient de 08:56D9
  56E5  cdbd23         CALL 23BD             
  56E8  fdcb19ae       RES 5,(IY+25)         
  56EC  c9             RET                   

L08_56ED:      ; vient de 08:56CC
  56ED  cdaa10         CALL 10AA             ; _OP1TOOP3
  56F0  fdcb194e       BIT 1,(IY+25)         
  56F4  fdcb19ce       SET 1,(IY+25)         
  56F8  280a           JR Z,5704             
  56FA  cd4f23         CALL 234F             
  56FD  cd1910         CALL 1019             
  5700  d0             RET NC                
  5701  cde910         CALL 10E9             ; _OP3TOOP1
L08_5704:      ; vient de 08:56F8
  5704  cda023         CALL 23A0             
  5707  fdcb19ae       RES 5,(IY+25)         
  570B  c9             RET                   

L08_570C:      ; vient de 08:56B6
  570C  cdaa10         CALL 10AA             ; _OP1TOOP3
  570F  fdcb1956       BIT 2,(IY+25)         
  5713  fdcb19d6       SET 2,(IY+25)         
  5717  280a           JR Z,5723             
  5719  cd8223         CALL 2382             
  571C  cd1910         CALL 1019             
  571F  d0             RET NC                
  5720  cde910         CALL 10E9             ; _OP3TOOP1
L08_5723:      ; vient de 08:5717
  5723  cdd623         CALL 23D6             
  5726  fdcb19ae       RES 5,(IY+25)         
  572A  c9             RET                   

L08_572B:      ; vient de 08:56A8
  572B  cdaa10         CALL 10AA             ; _OP1TOOP3
  572E  fdcb1956       BIT 2,(IY+25)         
  5732  280a           JR Z,573E             
  5734  cd1d23         CALL 231D             
  5737  cd1910         CALL 1019             
  573A  d8             RET C                 
  573B  cde910         CALL 10E9             ; _OP3TOOP1
L08_573E:      ; vient de 08:5732
  573E  cde823         CALL 23E8             
  5741  fdcb19ae       RES 5,(IY+25)         
  5745  c9             RET                   

L08_5746:      ; vient de 00:336E
  5746  213200         LD HL,0032            
  5749  cd2d22         CALL 222D             
  574C  fdcb198e       RES 1,(IY+25)         
  5750  fdcb1996       RES 2,(IY+25)         
  5754  fdcb19ae       RES 5,(IY+25)         
  5758  2a61c5         LD HL,(C561)          
  575B  e7             RST 20                
  575C  cdf223         CALL 23F2             
  575F  2a63c5         LD HL,(C563)          
  5762  e7             RST 20                
  5763  cdd623         CALL 23D6             
  5766  2a65c5         LD HL,(C565)          
  5769  e7             RST 20                
  576A  cde823         CALL 23E8             
  576D  af             XOR A                 
  576E  3e01           LD A,01               
  5770  cdb155         CALL 55B1             
  5773  3e02           LD A,02               
  5775  cdb155         CALL 55B1             
  5778  3e03           LD A,03               
  577A  cdb155         CALL 55B1             
  577D  cd3d61         CALL 613D             
  5780  2853           JR Z,57D5             
  5782  0605           LD B,05               
L08_5784:      ; vient de 08:578C
  5784  c5             PUSH BC               
  5785  cd2f23         CALL 232F             
  5788  cd4f22         CALL 224F             
  578B  c1             POP BC                
  578C  10f6           DJNZ 5784             
  578E  cde457         CALL 57E4             
  5791  cd2112         CALL 1221             ; _OP1SET0
  5794  cd4f22         CALL 224F             
  5797  3e01           LD A,01               
  5799  cd6958         CALL 5869             
  579C  cd5f58         CALL 585F             
  579F  3e02           LD A,02               
  57A1  cd6958         CALL 5869             
  57A4  cd5f58         CALL 585F             
  57A7  3e03           LD A,03               
  57A9  cd6958         CALL 5869             
  57AC  cd5f58         CALL 585F             
  57AF  cddb21         CALL 21DB             
  57B2  cdef11         CALL 11EF             ; _OP2SET1
  57B5  3e11           LD A,11               
  57B7  3297c0         LD (C097),A           ; _OP2M
  57BA  3e70           LD A,70               
  57BC  3298c0         LD (C098),A           ; _OP2+4
  57BF  ef             RST 28                
  57C0  cde823         CALL 23E8             
  57C3  21fffb         LD HL,FBFF            
  57C6  2295c0         LD (C095),HL          ; _OP2EXPM
  57C9  3e25           LD A,25               
  57CB  3297c0         LD (C097),A           ; _OP2M
  57CE  ef             RST 28                
  57CF  cd8e3d         CALL 3D8E             
  57D2  cdd623         CALL 23D6             
L08_57D5:      ; vient de 08:5780
  57D5  3e01           LD A,01               
  57D7  cd7756         CALL 5677             
  57DA  3e02           LD A,02               
  57DC  cd7756         CALL 5677             
  57DF  3e03           LD A,03               
  57E1  cd7756         CALL 5677             
L08_57E4:      ; vient de 08:578E
  57E4  fdcb194e       BIT 1,(IY+25)         
  57E8  113200         LD DE,0032            
  57EB  ca0222         JP Z,2202             
  57EE  3e04           LD A,04               
  57F0  bf             CP A                  
  57F1  cd1058         CALL 5810             
  57F4  cd8723         CALL 2387             
  57F7  cd1216         CALL 1612             
  57FA  3e02           LD A,02               
  57FC  cd2a32         CALL 322A             
  57FF  fdcb1956       BIT 2,(IY+25)         
  5803  3e06           LD A,06               
  5805  f5             PUSH AF               
  5806  ccf021         CALL Z,21F0           
  5809  f1             POP AF                
  580A  c41058         CALL NZ,5810          
  580D  c3f321         JP 21F3               

L08_5810:      ; vient de 08:57F1, 08:580A
  5810  f5             PUSH AF               
  5811  cd7823         CALL 2378             
  5814  cd4f23         CALL 234F             
  5817  cd8c39         CALL 398C             ; _FPSUB
  581A  cdea15         CALL 15EA             
  581D  cdef11         CALL 11EF             ; _OP2SET1
  5820  21fffb         LD HL,FBFF            
  5823  2295c0         LD (C095),HL          ; _OP2EXPM
  5826  f1             POP AF                
  5827  f5             PUSH AF               
  5828  2805           JR Z,582F             
  582A  3e17           LD A,17               
  582C  3297c0         LD (C097),A           ; _OP2M
L08_582F:      ; vient de 08:5828
  582F  ef             RST 28                
  5830  cd3d61         CALL 613D             
  5833  c42112         CALL NZ,1221          ; _OP1SET0
  5836  cd4f23         CALL 234F             
  5839  cda023         CALL 23A0             
  583C  cd5c17         CALL 175C             
  583F  cd1216         CALL 1612             
  5842  f1             POP AF                
  5843  f5             PUSH AF               
  5844  cd2a32         CALL 322A             
  5847  cddb21         CALL 21DB             
  584A  cdd621         CALL 21D6             
  584D  f7             RST 30                
  584E  cd1216         CALL 1612             
  5851  f1             POP AF                
  5852  3c             INC A                 
  5853  cd2a32         CALL 322A             
  5856  c9             RET                   

L08_5857:      ; vient de 00:3410
  5857  cd0e33         CALL 330E             ; _PDspGrph
  585A  cd075a         CALL 5A07             
  585D  181d           JR 587C               

L08_585F:      ; vient de 08:579C, 08:57A4, 08:57AC
  585F  cd4f23         CALL 234F             
  5862  cd1910         CALL 1019             
  5865  d8             RET C                 
  5866  c3a023         JP 23A0               

L08_5869:      ; vient de 08:5799, 08:57A1, 08:57A9
  5869  cd8e5e         CALL 5E8E             
  586C  cb46           BIT 0,(HL)            
  586E  c8             RET Z                 
  586F  fe03           CP 03                 
  5871  c0             RET NZ                
  5872  f5             PUSH AF               
  5873  e5             PUSH HL               
  5874  cd4261         CALL 6142             
  5877  e1             POP HL                
  5878  f1             POP AF                
  5879  cdfc5c         CALL 5CFC             
L08_587C:      ; vient de 08:585D, 08:5BA3, 08:5DD3
  587C  cd2112         CALL 1221             ; _OP1SET0
  587F  cd3d61         CALL 613D             
  5882  c44f22         CALL NZ,224F          
  5885  2a5fc5         LD HL,(C55F)          
  5888  e7             RST 20                
  5889  2a5dc5         LD HL,(C55D)          
  588C  cd9411         CALL 1194             ; _MOV10TOOP2
  588F  cd9c22         CALL 229C             
  5892  cd9c22         CALL 229C             
  5895  cd8c39         CALL 398C             ; _FPSUB
  5898  2a61c5         LD HL,(C561)          
  589B  cd9411         CALL 1194             ; _MOV10TOOP2
  589E  cd6514         CALL 1465             
  58A1  caed0e         JP Z,0EED             
  58A4  cda439         CALL 39A4             ; _FPDIV
  58A7  cdea15         CALL 15EA             
  58AA  cd4f22         CALL 224F             
  58AD  cd5c2d         CALL 2D5C             
  58B0  cd6014         CALL 1460             
  58B3  caed0e         JP Z,0EED             
  58B6  3e30           LD A,30               
  58B8  cdb817         CALL 17B8             
  58BB  cd1910         CALL 1019             
  58BE  d2ed0e         JP NC,0EED            
  58C1  cdd621         CALL 21D6             
  58C4  cd1910         CALL 1019             
  58C7  cc6417         CALL Z,1764           
  58CA  cde823         CALL 23E8             
  58CD  cdda3c         CALL 3CDA             ; _CONVOP1
  58D0  f5             PUSH AF               
  58D1  2a5dc5         LD HL,(C55D)          
  58D4  e7             RST 20                
  58D5  119fc0         LD DE,C09F            ; adresse de _OP3
  58D8  cd2611         CALL 1126             ; _MOV10B
  58DB  cd1c12         CALL 121C             ; _OP2SET0
  58DE  cd1212         CALL 1212             ; _OP4SET0
  58E1  cd3d61         CALL 613D             
  58E4  2007           JR NZ,58ED            
  58E6  fdcb195e       BIT 3,(IY+25)         
  58EA  cc6440         CALL Z,4064           ; _CLine
L08_58ED:      ; vient de 08:58E4
  58ED  c1             POP BC                
  58EE  0e01           LD C,01               
L08_58F0:      ; vient de 08:59C9
  58F0  cd2c61         CALL 612C             
  58F3  cdae45         CALL 45AE             
  58F6  eb             EX DE,HL              
L08_58F7:      ; vient de 08:598F
  58F7  c5             PUSH BC               
  58F8  e5             PUSH HL               
  58F9  e5             PUSH HL               
  58FA  cdf059         CALL 59F0             
  58FD  cdbd23         CALL 23BD             
L08_5900:      ; vient de 08:59ED
  5900  cd2d24         CALL 242D             
  5903  eb             EX DE,HL              
  5904  cdb10f         CALL 0FB1             
  5907  e1             POP HL                
L08_5908:      ; vient de 08:594B
  5908  cd3d61         CALL 613D             
  590B  2005           JR NZ,5912            
  590D  cdee00         CALL 00EE             
  5910  2046           JR NZ,5958            
L08_5912:      ; vient de 08:590B
  5912  e5             PUSH HL               
  5913  cd2c61         CALL 612C             
  5916  eb             EX DE,HL              
  5917  e1             POP HL                
  5918  e5             PUSH HL               
  5919  cd9c38         CALL 389C             
  591C  cd8223         CALL 2382             
  591F  cd1910         CALL 1019             
  5922  3823           JR C,5947             
  5924  cd7023         CALL 2370             
  5927  cd1910         CALL 1019             
  592A  301b           JR NC,5947            
  592C  cdc711         CALL 11C7             ; _op1set1
  592F  cdac55         CALL 55AC             
  5932  280c           JR Z,5940             
  5934  eb             EX DE,HL              
  5935  e1             POP HL                
  5936  e5             PUSH HL               
  5937  cd9c38         CALL 389C             
  593A  cddf15         CALL 15DF             
  593D  c2ed0e         JP NZ,0EED            
L08_5940:      ; vient de 08:5932
  5940  cd4f23         CALL 234F             
  5943  f7             RST 30                
  5944  cda023         CALL 23A0             
L08_5947:      ; vient de 08:5922, 08:592A
  5947  e1             POP HL                
  5948  2b             DEC HL                
  5949  7c             LD A,H                
  594A  b5             OR L                  
  594B  20bb           JR NZ,5908            
  594D  cd3d61         CALL 613D             
  5950  204d           JR NZ,599F            
  5952  fdcb195e       BIT 3,(IY+25)         
  5956  2803           JR Z,595B             
L08_5958:      ; vient de 08:5910
  5958  e1             POP HL                
  5959  c1             POP BC                
  595A  c9             RET                   

L08_595B:      ; vient de 08:5956
  595B  cd4523         CALL 2345             
  595E  cd3423         CALL 2334             
  5961  cd1c12         CALL 121C             ; _OP2SET0
  5964  cde910         CALL 10E9             ; _OP3TOOP1
  5967  cd6440         CALL 4064             ; _CLine
  596A  cd4523         CALL 2345             
  596D  cd6b23         CALL 236B             
  5970  cd9010         CALL 1090             ; _OP4TOOP2
  5973  cd8723         CALL 2387             
  5976  cd6440         CALL 4064             ; _CLine
  5979  cd1212         CALL 1212             ; _OP4SET0
  597C  cd6b23         CALL 236B             
  597F  cd4f23         CALL 234F             
  5982  cde910         CALL 10E9             ; _OP3TOOP1
  5985  cdd623         CALL 23D6             
  5988  cd6440         CALL 4064             ; _CLine
L08_598B:      ; vient de 08:59B1
  598B  e1             POP HL                
  598C  c1             POP BC                
  598D  0c             INC C                 
  598E  05             DEC B                 
  598F  c2f758         JP NZ,58F7            
  5992  112800         LD DE,0028            
  5995  cd0222         CALL 2202             
  5998  cd3d61         CALL 613D             
  599B  c8             RET Z                 
  599C  c3db21         JP 21DB               

L08_599F:      ; vient de 08:5950
  599F  cd5423         CALL 2354             
  59A2  cdff22         CALL 22FF             
  59A5  cd1910         CALL 1019             
  59A8  d4f223         CALL NC,23F2          
  59AB  cd7823         CALL 2378             
  59AE  cdd623         CALL 23D6             
  59B1  18d8           JR 598B               

L08_59B3:      ; vient de 08:5DD8
  59B3  cd2523         CALL 2325             
  59B6  cdda3c         CALL 3CDA             ; _CONVOP1
  59B9  216dc5         LD HL,C56D            
  59BC  be             CP (HL)               
  59BD  c8             RET Z                 
  59BE  4e             LD C,(HL)             
  59BF  0c             INC C                 
  59C0  c5             PUSH BC               
  59C1  34             INC (HL)              
  59C2  cd7823         CALL 2378             
  59C5  cdd623         CALL 23D6             
  59C8  c1             POP BC                
  59C9  c3f058         JP 58F0               

L08_59CC:      ; vient de 08:5F3C
  59CC  3a6dc5         LD A,(C56D)           
  59CF  3d             DEC A                 
  59D0  c8             RET Z                 
  59D1  4f             LD C,A                
  59D2  326dc5         LD (C56D),A           
  59D5  c5             PUSH BC               
  59D6  cd8723         CALL 2387             
  59D9  cdbd23         CALL 23BD             
  59DC  c1             POP BC                
  59DD  c5             PUSH BC               
  59DE  0d             DEC C                 
  59DF  cdf059         CALL 59F0             
  59E2  cdd623         CALL 23D6             
  59E5  cd2c61         CALL 612C             
  59E8  cdae45         CALL 45AE             
  59EB  d5             PUSH DE               
  59EC  d5             PUSH DE               
  59ED  c30059         JP 5900               

L08_59F0:      ; vient de 08:58FA, 08:59DF
  59F0  79             LD A,C                
  59F1  cdb317         CALL 17B3             
  59F4  2a61c5         LD HL,(C561)          
  59F7  cd9411         CALL 1194             ; _MOV10TOOP2
  59FA  2194c0         LD HL,C094            ; adresse de _OP2
  59FD  cbbe           RES 7,(HL)            
  59FF  ef             RST 28                
  5A00  2a5dc5         LD HL,(C55D)          
  5A03  cd1a30         CALL 301A             
  5A06  c9             RET                   

L08_5A07:      ; vient de 08:585A, 08:5B5A, 08:5B62
  5A07  3e10           LD A,10               
  5A09  326cc5         LD (C56C),A           
  5A0C  3e01           LD A,01               
  5A0E  326bc5         LD (C56B),A           
  5A11  cd5423         CALL 2354             
  5A14  cdd10f         CALL 0FD1             
  5A17  2802           JR Z,5A1B             
  5A19  d7             RST 10                
  5A1A  78             LD A,B                
L08_5A1B:      ; vient de 08:5A17
  5A1B  3223c8         LD (C823),A           
  5A1E  ed5324c8       LD (C824),DE          
  5A22  180c           JR 5A30               

L08_5A24:      ; vient de 08:5A4A, 08:5A56
  5A24  cd5423         CALL 2354             
  5A27  d7             RST 10                
  5A28  78             LD A,B                
  5A29  321ac8         LD (C81A),A           
  5A2C  ed531bc8       LD (C81B),DE          
L08_5A30:      ; vient de 08:5A22
  5A30  fdcb19ae       RES 5,(IY+25)         
  5A34  fdcb19a6       RES 4,(IY+25)         
  5A38  cd7823         CALL 2378             
  5A3B  d7             RST 10                
  5A3C  78             LD A,B                
  5A3D  3214c8         LD (C814),A           
  5A40  ed5315c8       LD (C815),DE          
  5A44  1602           LD D,02               
  5A46  c9             RET                   

L08_5A47:      ; vient de 00:3416
  5A47  cd0e33         CALL 330E             ; _PDspGrph
  5A4A  cd245a         CALL 5A24             
L08_5A4D:      ; vient de 08:5B54
  5A4D  fdcb03e6       SET 4,(IY+3)          ; graphflags
  5A51  180a           JR 5A5D               

L08_5A53:      ; vient de 00:341C
  5A53  cd0e33         CALL 330E             ; _PDspGrph
  5A56  cd245a         CALL 5A24             
L08_5A59:      ; vient de 08:5B51
  5A59  fdcb03a6       RES 4,(IY+3)          ; graphflags
L08_5A5D:      ; vient de 08:5A51
  5A5D  42             LD B,D                
  5A5E  cd2c61         CALL 612C             
  5A61  cdae45         CALL 45AE             
  5A64  eb             EX DE,HL              
  5A65  e5             PUSH HL               
  5A66  110100         LD DE,0001            
  5A69  d5             PUSH DE               
  5A6A  c5             PUSH BC               
  5A6B  fdcb1966       BIT 4,(IY+25)         
  5A6F  2012           JR NZ,5A83            
  5A71  b7             OR A                  
  5A72  ed52           SBC HL,DE             
  5A74  2004           JR NZ,5A7A            
  5A76  fdcb03a6       RES 4,(IY+3)          ; graphflags
L08_5A7A:      ; vient de 08:5A74
  5A7A  cd9c22         CALL 229C             
L08_5A7D:      ; vient de 08:5AEE
  5A7D  cdee00         CALL 00EE             
  5A80  c2f15a         JP NZ,5AF1            
L08_5A83:      ; vient de 08:5A6F
  5A83  f1             POP AF                
  5A84  e1             POP HL                
  5A85  e5             PUSH HL               
  5A86  f5             PUSH AF               
  5A87  e5             PUSH HL               
  5A88  eb             EX DE,HL              
  5A89  cd2c61         CALL 612C             
  5A8C  eb             EX DE,HL              
  5A8D  cd9c38         CALL 389C             
  5A90  cd4f22         CALL 224F             
  5A93  3a1ac8         LD A,(C81A)           
  5A96  2a1bc8         LD HL,(C81B)          
  5A99  eb             EX DE,HL              
  5A9A  e1             POP HL                
  5A9B  cd9c38         CALL 389C             
  5A9E  cd4f22         CALL 224F             
  5AA1  cd065b         CALL 5B06             
  5AA4  2808           JR Z,5AAE             
  5AA6  fdcb0366       BIT 4,(IY+3)          ; graphflags
  5AAA  201e           JR NZ,5ACA            
  5AAC  1836           JR 5AE4               

L08_5AAE:      ; vient de 08:5AA4
  5AAE  f1             POP AF                
  5AAF  f5             PUSH AF               
  5AB0  cd962f         CALL 2F96             
  5AB3  fdcb1bae       RES 5,(IY+27)         
  5AB7  380b           JR C,5AC4             
  5AB9  fdcb0366       BIT 4,(IY+3)          ; graphflags
  5ABD  200b           JR NZ,5ACA            
  5ABF  cd3e30         CALL 303E             
  5AC2  1820           JR 5AE4               

L08_5AC4:      ; vient de 08:5AB7
  5AC4  fdcb0366       BIT 4,(IY+3)          ; graphflags
  5AC8  281a           JR Z,5AE4             
L08_5ACA:      ; vient de 08:5AAA, 08:5ABD
  5ACA  fdcb028e       RES 1,(IY+2)          ; plotloc (plotflags/grfmodeflags)
  5ACE  cd6b23         CALL 236B             
  5AD1  cd4523         CALL 2345             
  5AD4  cdbd23         CALL 23BD             
  5AD7  cd9623         CALL 2396             
  5ADA  f1             POP AF                
  5ADB  e1             POP HL                
  5ADC  e5             PUSH HL               
  5ADD  f5             PUSH AF               
  5ADE  2b             DEC HL                
  5ADF  7c             LD A,H                
  5AE0  b5             OR L                  
  5AE1  c46440         CALL NZ,4064          ; _CLine
L08_5AE4:      ; vient de 08:5AAC, 08:5AC2, 08:5AC8
  5AE4  f1             POP AF                
  5AE5  d1             POP DE                
  5AE6  e1             POP HL                
  5AE7  e5             PUSH HL               
  5AE8  13             INC DE                
  5AE9  d5             PUSH DE               
  5AEA  f5             PUSH AF               
  5AEB  b7             OR A                  
  5AEC  ed52           SBC HL,DE             
  5AEE  d27d5a         JP NC,5A7D            
L08_5AF1:      ; vient de 08:5A80
  5AF1  e1             POP HL                
  5AF2  e1             POP HL                
  5AF3  e1             POP HL                
  5AF4  fdcb1966       BIT 4,(IY+25)         
  5AF8  c0             RET NZ                
  5AF9  c3f021         JP 21F0               

L08_5AFC:      ; vient de 08:5DE0, 08:5E19, 08:5E6E
  5AFC  c9             RET                   

  5AFD  cdee00         CALL 00EE             
  5B00  c8             RET Z                 
  5B01  e1             POP HL                
  5B02  cdcc3b         CALL 3BCC             
  5B05  c9             RET                   

L08_5B06:      ; vient de 08:5AA1, 08:5C82
  5B06  11f6ff         LD DE,FFF6            
  5B09  cd2630         CALL 3026             
  5B0C  2006           JR NZ,5B14            
  5B0E  cd3230         CALL 3032             
  5B11  b7             OR A                  
  5B12  2806           JR Z,5B1A             
L08_5B14:      ; vient de 08:5B0C
  5B14  cde321         CALL 21E3             
  5B17  f601           OR 01                 
  5B19  c9             RET                   

L08_5B1A:      ; vient de 08:5B12
  5B1A  cd7823         CALL 2378             
  5B1D  1189c0         LD DE,C089            ; adresse de _OP1
  5B20  cd5c30         CALL 305C             
  5B23  3257c5         LD (C557),A           
  5B26  cd5423         CALL 2354             
  5B29  1189c0         LD DE,C089            ; adresse de _OP1
  5B2C  cd5630         CALL 3056             
  5B2F  3256c5         LD (C556),A           
  5B32  cde321         CALL 21E3             
  5B35  af             XOR A                 
  5B36  c9             RET                   

L08_5B37:      ; vient de 08:5BAB, 08:5E13
  5B37  fdcb15de       SET 3,(IY+21)         
  5B3B  fdcb15a6       RES 4,(IY+21)         
  5B3F  cd2561         CALL 6125             
  5B42  cd7261         CALL 6172             
  5B45  cd0147         CALL 4701             
  5B48  cde376         CALL 76E3             
  5B4B  fdcb159e       RES 3,(IY+21)         
  5B4F  c9             RET                   

L08_5B50:      ; vient de 08:5B95
  5B50  b7             OR A                  
  5B51  ca595a         JP Z,5A59             
  5B54  c34d5a         JP 5A4D               

L08_5B57:      ; vient de 00:3422
  5B57  cd0e33         CALL 330E             ; _PDspGrph
  5B5A  cd075a         CALL 5A07             
  5B5D  1847           JR 5BA6               

L08_5B5F:      ; vient de 00:3428
  5B5F  cd0e33         CALL 330E             ; _PDspGrph
  5B62  cd075a         CALL 5A07             
  5B65  fdcb15ee       SET 5,(IY+21)         
  5B69  183f           JR 5BAA               

L08_5B6B:      ; vient de 00:2DF2
  5B6B  fdcb19ae       RES 5,(IY+25)         
  5B6F  fdcb19a6       RES 4,(IY+25)         
  5B73  216bc5         LD HL,C56B            
  5B76  34             INC (HL)              
  5B77  7e             LD A,(HL)             
  5B78  f5             PUSH AF               
  5B79  cd3760         CALL 6037             
  5B7C  d7             RST 10                
  5B7D  d40520         CALL NC,2005          ; _delvar
  5B80  f1             POP AF                
  5B81  fdcb199e       RES 3,(IY+25)         
  5B85  cd8e5e         CALL 5E8E             
  5B88  cb46           BIT 0,(HL)            
  5B8A  c8             RET Z                 
  5B8B  f5             PUSH AF               
  5B8C  e5             PUSH HL               
  5B8D  cd4261         CALL 6142             
  5B90  e1             POP HL                
  5B91  f1             POP AF                
  5B92  cdfc5c         CALL 5CFC             
  5B95  38b9           JR C,5B50             
  5B97  fe03           CP 03                 
  5B99  fdcb15ee       SET 5,(IY+21)         
  5B9D  380b           JR C,5BAA             
  5B9F  fdcb15ae       RES 5,(IY+21)         
  5BA3  ca7c58         JP Z,587C             
L08_5BA6:      ; vient de 08:5B5D
  5BA6  fdcb15ae       RES 5,(IY+21)         
L08_5BAA:      ; vient de 08:5B69, 08:5B9D
  5BAA  d5             PUSH DE               
  5BAB  cd375b         CALL 5B37             
  5BAE  cdb85c         CALL 5CB8             
  5BB1  cd4f22         CALL 224F             
  5BB4  cbba           RES 7,D               
  5BB6  ed53dfc9       LD (C9DF),DE          
  5BBA  cf             RST 08                
  5BBB  cd9638         CALL 3896             
  5BBE  cd562d         CALL 2D56             
  5BC1  cd8710         CALL 1087             ; _OP2TOOP4
  5BC4  cd6440         CALL 4064             ; _CLine
  5BC7  cd4f23         CALL 234F             
  5BCA  cd8710         CALL 1087             ; _OP2TOOP4
  5BCD  cd3239         CALL 3932             
  5BD0  cd502d         CALL 2D50             
  5BD3  cd6440         CALL 4064             ; _CLine
  5BD6  11f05c         LD DE,5CF0            
  5BD9  cdbb5c         CALL 5CBB             
  5BDC  cda023         CALL 23A0             
  5BDF  cd3239         CALL 3932             
  5BE2  cd4f23         CALL 234F             
  5BE5  cda05c         CALL 5CA0             
  5BE8  11f35c         LD DE,5CF3            
  5BEB  cdbb5c         CALL 5CBB             
  5BEE  cd4f22         CALL 224F             
  5BF1  cf             RST 08                
  5BF2  cd802d         CALL 2D80             
  5BF5  cda05c         CALL 5CA0             
  5BF8  cd802d         CALL 2D80             
  5BFB  cd4f23         CALL 234F             
  5BFE  cdad5c         CALL 5CAD             
  5C01  cd3239         CALL 3932             
  5C04  cdde35         CALL 35DE             
  5C07  cdad5c         CALL 5CAD             
  5C0A  cd4523         CALL 2345             
  5C0D  cdde35         CALL 35DE             
  5C10  cdbc2d         CALL 2DBC             
  5C13  cdaa10         CALL 10AA             ; _OP1TOOP3
  5C16  cd6440         CALL 4064             ; _CLine
  5C19  11f65c         LD DE,5CF6            
  5C1C  cdbb5c         CALL 5CBB             
  5C1F  cdbd23         CALL 23BD             
  5C22  11f95c         LD DE,5CF9            
  5C25  cdbb5c         CALL 5CBB             
  5C28  cda023         CALL 23A0             
  5C2B  cd9638         CALL 3896             
  5C2E  cd955c         CALL 5C95             
  5C31  cdf035         CALL 35F0             
  5C34  cd955c         CALL 5C95             
  5C37  cdb85c         CALL 5CB8             
  5C3A  cda023         CALL 23A0             
  5C3D  cdfa34         CALL 34FA             
  5C40  cd0e11         CALL 110E             ; _OP1TOOP6
  5C43  f1             POP AF                
  5C44  32c6c0         LD (C0C6),A           ; _OP6+6
L08_5C47:      ; vient de 08:5C57
  5C47  ed4bc0c0       LD BC,(C0C0)          ; _OP6
  5C4B  0b             DEC BC                
  5C4C  ed43c0c0       LD (C0C0),BC          ; _OP6
  5C50  79             LD A,C                
  5C51  b0             OR B                  
  5C52  2805           JR Z,5C59             
  5C54  cd755c         CALL 5C75             
  5C57  18ee           JR 5C47               

L08_5C59:      ; vient de 08:5C52, 08:5C6D
  5C59  ed4bc2c0       LD BC,(C0C2)          ; _OP6EXPL
  5C5D  03             INC BC                
  5C5E  ed43c2c0       LD (C0C2),BC          ; _OP6EXPL
  5C62  2ac4c0         LD HL,(C0C4)          ; _OP6+4
  5C65  b7             OR A                  
  5C66  ed42           SBC HL,BC             
  5C68  3805           JR C,5C6F             
  5C6A  cd755c         CALL 5C75             
  5C6D  18ea           JR 5C59               

L08_5C6F:      ; vient de 08:5C68
  5C6F  115000         LD DE,0050            
  5C72  c30222         JP 2202               

L08_5C75:      ; vient de 08:5C54, 08:5C6A
  5C75  ed43c0c0       LD (C0C0),BC          ; _OP6
  5C79  cd7961         CALL 6179             
  5C7C  cd4f23         CALL 234F             
  5C7F  cd9c22         CALL 229C             
  5C82  cd065b         CALL 5B06             
  5C85  c0             RET NZ                
  5C86  3ac6c0         LD A,(C0C6)           ; _OP6+6
  5C89  cd962f         CALL 2F96             
  5C8C  fdcb1bae       RES 5,(IY+27)         
  5C90  d8             RET C                 
  5C91  cd3e30         CALL 303E             
  5C94  c9             RET                   

L08_5C95:      ; vient de 08:5C2E, 08:5C34
  5C95  cdaa10         CALL 10AA             ; _OP1TOOP3
  5C98  cd7023         CALL 2370             
  5C9B  cd4523         CALL 2345             
  5C9E  1809           JR 5CA9               

L08_5CA0:      ; vient de 08:5BE5, 08:5BF5
  5CA0  cd562d         CALL 2D56             
  5CA3  11aac0         LD DE,C0AA            ; adresse de _OP4
  5CA6  cd4a2d         CALL 2D4A             
L08_5CA9:      ; vient de 08:5C9E, 08:5CB6
  5CA9  cd6440         CALL 4064             ; _CLine
  5CAC  c9             RET                   

L08_5CAD:      ; vient de 08:5BFE, 08:5C07
  5CAD  119fc0         LD DE,C09F            ; adresse de _OP3
  5CB0  cd442d         CALL 2D44             
  5CB3  cd4523         CALL 2345             
  5CB6  18f1           JR 5CA9               

L08_5CB8:      ; vient de 08:5BAE, 08:5C37, 08:5E16
  5CB8  11ed5c         LD DE,5CED            
L08_5CBB:      ; vient de 08:5BD9, 08:5BEB, 08:5C1C, 08:5C25
  5CBB  3a6cc5         LD A,(C56C)           
  5CBE  4f             LD C,A                
  5CBF  216bc5         LD HL,C56B            
  5CC2  e60f           AND 0F                
  5CC4  be             CP (HL)               
  5CC5  3e01           LD A,01               
  5CC7  280b           JR Z,5CD4             
  5CC9  79             LD A,C                
  5CCA  cd4812         CALL 1248             
  5CCD  be             CP (HL)               
  5CCE  3e02           LD A,02               
  5CD0  2802           JR Z,5CD4             
  5CD2  3e03           LD A,03               
L08_5CD4:      ; vient de 08:5CC7, 08:5CD0
  5CD4  3d             DEC A                 
  5CD5  6f             LD L,A                
  5CD6  2600           LD H,00               
  5CD8  19             ADD HL,DE             
  5CD9  6e             LD L,(HL)             
  5CDA  2600           LD H,00               
  5CDC  cdd417         CALL 17D4             
  5CDF  2147c6         LD HL,C647            
  5CE2  e7             RST 20                
  5CE3  ef             RST 28                
  5CE4  2a65c5         LD HL,(C565)          
  5CE7  cd9411         CALL 1194             ; _MOV10TOOP2
  5CEA  c35c17         JP 175C               

  5CED  db 08h,17h,27h,02h,11h,21h,0Eh,1Dh,2Dh,07h,16h,26h,09h,18h,28h

L08_5CFC:      ; vient de 08:55C1, 08:568B, 08:5879, 08:5B92, 08:5DA6
  5CFC  11e4ff         LD DE,FFE4            
  5CFF  19             ADD HL,DE             
  5D00  47             LD B,A                
  5D01  7e             LD A,(HL)             
  5D02  b7             OR A                  
  5D03  ed52           SBC HL,DE             
  5D05  cd4812         CALL 1248             
  5D08  f5             PUSH AF               
  5D09  78             LD A,B                
  5D0A  f5             PUSH AF               
  5D0B  11e5ff         LD DE,FFE5            
  5D0E  19             ADD HL,DE             
  5D0F  cd375d         CALL 5D37             
  5D12  f1             POP AF                
  5D13  f5             PUSH AF               
  5D14  fe02           CP 02                 
  5D16  d5             PUSH DE               
  5D17  3816           JR C,5D2F             
  5D19  09             ADD HL,BC             
  5D1A  cd535d         CALL 5D53             
  5D1D  eb             EX DE,HL              
  5D1E  c1             POP BC                
  5D1F  3a23c8         LD A,(C823)           
  5D22  b7             OR A                  
  5D23  2805           JR Z,5D2A             
L08_5D25:      ; vient de 08:5D35
  5D25  ed42           SBC HL,BC             
  5D27  c2b80e         JP NZ,0EB8            
L08_5D2A:      ; vient de 08:5D23
  5D2A  f1             POP AF                
  5D2B  fe02           CP 02                 
  5D2D  d1             POP DE                
  5D2E  c9             RET                   

L08_5D2F:      ; vient de 08:5D17
  5D2F  cd475d         CALL 5D47             
  5D32  eb             EX DE,HL              
  5D33  c1             POP BC                
  5D34  b7             OR A                  
  5D35  18ee           JR 5D25               

L08_5D37:      ; vient de 08:5D0F
  5D37  e5             PUSH HL               
  5D38  cd715d         CALL 5D71             
  5D3B  3214c8         LD (C814),A           
  5D3E  2215c8         LD (C815),HL          
L08_5D41:      ; vient de 08:5D51, 08:5D5E, 08:5D6A
  5D41  e1             POP HL                
  5D42  010900         LD BC,0009            
  5D45  09             ADD HL,BC             
  5D46  c9             RET                   

L08_5D47:      ; vient de 08:5D2F
  5D47  e5             PUSH HL               
  5D48  cd715d         CALL 5D71             
  5D4B  321ac8         LD (C81A),A           
  5D4E  221bc8         LD (C81B),HL          
  5D51  18ee           JR 5D41               

L08_5D53:      ; vient de 08:5D1A
  5D53  e5             PUSH HL               
  5D54  23             INC HL                
  5D55  7e             LD A,(HL)             
  5D56  fe31           CP 31                 
  5D58  2006           JR NZ,5D60            
  5D5A  af             XOR A                 
  5D5B  3223c8         LD (C823),A           
  5D5E  18e1           JR 5D41               

L08_5D60:      ; vient de 08:5D58
  5D60  2b             DEC HL                
  5D61  cd715d         CALL 5D71             
L08_5D64:      ; vient de 08:5D6F
  5D64  3223c8         LD (C823),A           
  5D67  2224c8         LD (C824),HL          
  5D6A  18d5           JR 5D41               

  5D6C  210000         LD HL,0000            
  5D6F  18f3           JR 5D64               

L08_5D71:      ; vient de 08:5D38, 08:5D48, 08:5D61
  5D71  118ac0         LD DE,C08A            ; adresse de _OP1EXPM
  5D74  cd2811         CALL 1128             ; _MOV18
  5D77  d7             RST 10                
  5D78  da8c0e         JP C,0E8C             
  5D7B  e61f           AND 1F                
  5D7D  fe05           CP 05                 
  5D7F  ca8c0e         JP Z,0E8C             
  5D82  cbf6           SET 6,(HL)            
  5D84  eb             EX DE,HL              
  5D85  78             LD A,B                
  5D86  f5             PUSH AF               
  5D87  e5             PUSH HL               
  5D88  cdae45         CALL 45AE             
  5D8B  7a             LD A,D                
  5D8C  b3             OR E                  
  5D8D  cabc0e         JP Z,0EBC             
  5D90  e1             POP HL                
  5D91  f1             POP AF                
  5D92  c9             RET                   

L08_5D93:      ; vient de 00:2EFA
  5D93  fdcb19ae       RES 5,(IY+25)         
  5D97  cd782f         CALL 2F78             
  5D9A  326bc5         LD (C56B),A           
  5D9D  2ab1ce         LD HL,(CEB1)          
  5DA0  226dc5         LD (C56D),HL          
  5DA3  cd8e5e         CALL 5E8E             
  5DA6  cdfc5c         CALL 5CFC             
  5DA9  47             LD B,A                
  5DAA  fe01           CP 01                 
  5DAC  2001           JR NZ,5DAF            
  5DAE  af             XOR A                 
L08_5DAF:      ; vient de 08:5DAC
  5DAF  21b0ce         LD HL,CEB0            
  5DB2  be             CP (HL)               
  5DB3  2806           JR Z,5DBB             
  5DB5  210100         LD HL,0001            
  5DB8  226dc5         LD (C56D),HL          
L08_5DBB:      ; vient de 08:5DB3
  5DBB  78             LD A,B                
  5DBC  fe02           CP 02                 
  5DBE  daeb5e         JP C,5EEB             
  5DC1  fdcb15ee       SET 5,(IY+21)         
  5DC5  283f           JR Z,5E06             
  5DC7  fdcb15ae       RES 5,(IY+21)         
  5DCB  fe04           CP 04                 
  5DCD  2837           JR Z,5E06             
  5DCF  fdcb19de       SET 3,(IY+25)         
  5DD3  cd7c58         CALL 587C             
  5DD6  1803           JR 5DDB               

L08_5DD8:      ; vient de 08:5F12
  5DD8  cdb359         CALL 59B3             
L08_5DDB:      ; vient de 08:5DD6, 08:5F3F
  5DDB  3e04           LD A,04               
  5DDD  32b0ce         LD (CEB0),A           
  5DE0  cdfc5a         CALL 5AFC             
  5DE3  cd5423         CALL 2354             
  5DE6  cd6c2f         CALL 2F6C             
  5DE9  cd7023         CALL 2370             
  5DEC  cd8723         CALL 2387             
  5DEF  cd5c17         CALL 175C             
  5DF2  cd9e39         CALL 399E             ; _TIMESPT5
  5DF5  cd8223         CALL 2382             
  5DF8  f7             RST 30                
L08_5DF9:      ; vient de 08:5E22
  5DF9  cd722f         CALL 2F72             
  5DFC  2a56c5         LD HL,(C556)          
  5DFF  22aece         LD (CEAE),HL          
L08_5E02:      ; vient de 08:5E88
  5E02  cd542f         CALL 2F54             
  5E05  c9             RET                   

L08_5E06:      ; vient de 08:5DC5, 08:5DCD
  5E06  110300         LD DE,0003            
  5E09  be             CP (HL)               
  5E0A  2804           JR Z,5E10             
  5E0C  ed536dc5       LD (C56D),DE          
L08_5E10:      ; vient de 08:5E0A
  5E10  32b0ce         LD (CEB0),A           
  5E13  cd375b         CALL 5B37             
L08_5E16:      ; vient de 08:5F4A
  5E16  cdb85c         CALL 5CB8             
  5E19  cdfc5a         CALL 5AFC             
  5E1C  cd6c2f         CALL 2F6C             
  5E1F  cd245e         CALL 5E24             
  5E22  18d5           JR 5DF9               

L08_5E24:      ; vient de 08:5E1F
  5E24  cdf522         CALL 22F5             
  5E27  2a6dc5         LD HL,(C56D)          
  5E2A  7d             LD A,L                
  5E2B  b4             OR H                  
  5E2C  2808           JR Z,5E36             
  5E2E  110600         LD DE,0006            
  5E31  cd0701         CALL 0107             
  5E34  381e           JR C,5E54             
L08_5E36:      ; vient de 08:5E2C
  5E36  ed5b89c0       LD DE,(C089)          ; _OP1
  5E3A  2b             DEC HL                
  5E3B  cb7c           BIT 7,H               
  5E3D  2008           JR NZ,5E47            
  5E3F  11fcff         LD DE,FFFC            
  5E42  19             ADD HL,DE             
  5E43  ed5b8bc0       LD DE,(C08B)          ; _OP1EXPL
L08_5E47:      ; vient de 08:5E3D
  5E47  19             ADD HL,DE             
  5E48  44             LD B,H                
  5E49  4d             LD C,L                
  5E4A  cd7961         CALL 6179             
  5E4D  210300         LD HL,0003            
  5E50  22b1ce         LD (CEB1),HL          
  5E53  c9             RET                   

L08_5E54:      ; vient de 08:5E34
  5E54  22b1ce         LD (CEB1),HL          
  5E57  fe02           CP 02                 
  5E59  ca7823         JP Z,2378             
  5E5C  da2f23         JP C,232F             
  5E5F  fe04           CP 04                 
  5E61  ca5423         JP Z,2354             
  5E64  da8723         JP C,2387             
  5E67  c32523         JP 2325               

L08_5E6A:      ; vient de 08:5F03
  5E6A  ed43b1ce       LD (CEB1),BC          
  5E6E  cdfc5a         CALL 5AFC             
  5E71  69             LD L,C                
  5E72  60             LD H,B                
  5E73  e5             PUSH HL               
  5E74  cd9c38         CALL 389C             
  5E77  cd722f         CALL 2F72             
  5E7A  3a1ac8         LD A,(C81A)           
  5E7D  2a1bc8         LD HL,(C81B)          
  5E80  eb             EX DE,HL              
  5E81  e1             POP HL                
  5E82  cd9c38         CALL 389C             
  5E85  cd6c2f         CALL 2F6C             
  5E88  c3025e         JP 5E02               

L08_5E8B:      ; vient de 08:5EC5, 08:5F83
  5E8B  3a6bc5         LD A,(C56B)           
L08_5E8E:      ; 9 références
  5E8E  87             ADD A,A               
  5E8F  5f             LD E,A                
  5E90  1600           LD D,00               
  5E92  21a15e         LD HL,5EA1            
  5E95  19             ADD HL,DE             
  5E96  cd3300         CALL 0033             
  5E99  e5             PUSH HL               
  5E9A  01e4ff         LD BC,FFE4            
  5E9D  09             ADD HL,BC             
  5E9E  7e             LD A,(HL)             
  5E9F  e60f           AND 0F                
  5EA1  e1             POP HL                
  5EA2  c9             RET                   

  5EA3  db 88h,C8h,A5h,C8h,C2h,C8h

L08_5EA9:      ; trace d'un tracé statistique : P et son numéro en haut à droite, puis les coordonnées selon le type ; vient de 00:2E64
  5EA9  fdcb0466       BIT 4,(IY+4)          ; grfnocoord (grfdbflags)
  5EAD  c0             RET NZ                
  5EAE  f5             PUSH AF               
  5EAF  fdcb05ce       SET 1,(IY+5)          ; textEraseBelow (textflags)
  5EB3  217600         LD HL,0076            
  5EB6  227cc3         LD (C37C),HL          ; _penCol
  5EB9  cd0e2a         CALL 2A0E             
  5EBC  3e50           LD A,50               
  5EBE  cde23a         CALL 3AE2             ; _vputmap
  5EC1  f1             POP AF                
  5EC2  cdba2f         CALL 2FBA             
  5EC5  cd8b5e         CALL 5E8B             
  5EC8  fe02           CP 02                 
  5ECA  dab42f         JP C,2FB4             
  5ECD  2805           JR Z,5ED4             
  5ECF  fe04           CP 04                 
  5ED1  c2c62f         JP NZ,2FC6            
L08_5ED4:      ; vient de 08:5ECD
  5ED4  c3cc2f         JP 2FCC               

L08_5ED7:      ; vient de 00:2EEE
  5ED7  cd5a3e         CALL 3E5A             
  5EDA  cd782f         CALL 2F78             
  5EDD  cd8e5e         CALL 5E8E             
  5EE0  2a6dc5         LD HL,(C56D)          
  5EE3  fe02           CP 02                 
  5EE5  3027           JR NC,5F0E            
  5EE7  23             INC HL                
L08_5EE8:      ; vient de 08:5F32
  5EE8  226dc5         LD (C56D),HL          
L08_5EEB:      ; vient de 08:5DBE, 08:5F34
  5EEB  af             XOR A                 
  5EEC  32b0ce         LD (CEB0),A           
  5EEF  cd2c61         CALL 612C             
  5EF2  cdae45         CALL 45AE             
  5EF5  cdd718         CALL 18D7             ; _dec_ptr_ahl
  5EF8  cdd718         CALL 18D7             ; _dec_ptr_ahl
  5EFB  eb             EX DE,HL              
  5EFC  ed4b6dc5       LD BC,(C56D)          
L08_5F00:      ; vient de 08:5F0C
  5F00  b7             OR A                  
  5F01  ed42           SBC HL,BC             
  5F03  d26a5e         JP NC,5E6A            
  5F06  09             ADD HL,BC             
  5F07  0b             DEC BC                
  5F08  ed436dc5       LD (C56D),BC          
  5F0C  18f2           JR 5F00               

L08_5F0E:      ; vient de 08:5EE5
  5F0E  2805           JR Z,5F15             
  5F10  fe04           CP 04                 
  5F12  c2d85d         JP NZ,5DD8            
L08_5F15:      ; vient de 08:5F0E
  5F15  cd615f         CALL 5F61             
  5F18  2830           JR Z,5F4A             
  5F1A  23             INC HL                
  5F1B  182a           JR 5F47               

L08_5F1D:      ; vient de 00:2F0C
  5F1D  cd5a3e         CALL 3E5A             
  5F20  cd782f         CALL 2F78             
  5F23  cd8e5e         CALL 5E8E             
  5F26  2a6dc5         LD HL,(C56D)          
  5F29  fe02           CP 02                 
  5F2B  3009           JR NC,5F36            
  5F2D  2b             DEC HL                
  5F2E  47             LD B,A                
  5F2F  7c             LD A,H                
  5F30  b5             OR L                  
  5F31  78             LD A,B                
  5F32  20b4           JR NZ,5EE8            
  5F34  18b5           JR 5EEB               

L08_5F36:      ; vient de 08:5F2B
  5F36  280a           JR Z,5F42             
  5F38  fe04           CP 04                 
  5F3A  2806           JR Z,5F42             
  5F3C  cdcc59         CALL 59CC             
  5F3F  c3db5d         JP 5DDB               

L08_5F42:      ; vient de 08:5F36, 08:5F3A
  5F42  cd4d5f         CALL 5F4D             
  5F45  2803           JR Z,5F4A             
L08_5F47:      ; vient de 08:5F1B
  5F47  226dc5         LD (C56D),HL          
L08_5F4A:      ; vient de 08:5F18, 08:5F45
  5F4A  c3165e         JP 5E16               

L08_5F4D:      ; vient de 00:2FAE, 08:5F42
  5F4D  2b             DEC HL                
  5F4E  e5             PUSH HL               
  5F4F  1194c0         LD DE,C094            ; adresse de _OP2
  5F52  cdf822         CALL 22F8             
  5F55  e1             POP HL                
  5F56  e5             PUSH HL               
  5F57  ed5b94c0       LD DE,(C094)          ; _OP2
  5F5B  19             ADD HL,DE             
  5F5C  2b             DEC HL                
  5F5D  7c             LD A,H                
  5F5E  b5             OR L                  
  5F5F  e1             POP HL                
  5F60  c9             RET                   

L08_5F61:      ; vient de 00:2FA8, 08:5F15
  5F61  e5             PUSH HL               
  5F62  1194c0         LD DE,C094            ; adresse de _OP2
  5F65  cdf822         CALL 22F8             
  5F68  ed5b98c0       LD DE,(C098)          ; _OP2+4
  5F6C  210500         LD HL,0005            
  5F6F  19             ADD HL,DE             
  5F70  ed5b96c0       LD DE,(C096)          ; _OP2EXPL
  5F74  b7             OR A                  
  5F75  ed52           SBC HL,DE             
  5F77  eb             EX DE,HL              
  5F78  e1             POP HL                
  5F79  c30701         JP 0107               

L08_5F7C:      ; vient de 00:2EDC
  5F7C  3e03           LD A,03               
  5F7E  326bc5         LD (C56B),A           
  5F81  af             XOR A                 
  5F82  f5             PUSH AF               
L08_5F83:      ; vient de 08:5F9C
  5F83  cd8b5e         CALL 5E8B             
  5F86  cb46           BIT 0,(HL)            
  5F88  216bc5         LD HL,C56B            
  5F8B  280e           JR Z,5F9B             
  5F8D  fe02           CP 02                 
  5F8F  2804           JR Z,5F95             
  5F91  fe04           CP 04                 
  5F93  2006           JR NZ,5F9B            
L08_5F95:      ; vient de 08:5F8F
  5F95  f1             POP AF                
  5F96  cd5012         CALL 1250             
  5F99  b6             OR (HL)               
  5F9A  f5             PUSH AF               
L08_5F9B:      ; vient de 08:5F8B, 08:5F93
  5F9B  35             DEC (HL)              
  5F9C  20e5           JR NZ,5F83            
  5F9E  f1             POP AF                
  5F9F  326cc5         LD (C56C),A           
  5FA2  c9             RET                   

L08_5FA3:      ; vient de 08:5FCE, 08:5FDF
  5FA3  e1             POP HL                
  5FA4  47             LD B,A                
  5FA5  3a55c5         LD A,(C555)           
  5FA8  cd1300         CALL 0013             
  5FAB  2028           JR NZ,5FD5            
  5FAD  fe89           CP 89                 
  5FAF  2804           JR Z,5FB5             
  5FB1  fe51           CP 51                 
  5FB3  2020           JR NZ,5FD5            
L08_5FB5:      ; vient de 08:5FAF
  5FB5  78             LD A,B                
  5FB6  e9             JP (HL)               

L08_5FB7:      ; vient de 08:5FD8, 08:5FE7
  5FB7  f5             PUSH AF               
  5FB8  cd8e5e         CALL 5E8E             
  5FBB  47             LD B,A                
  5FBC  fe02           CP 02                 
  5FBE  380a           JR C,5FCA             
  5FC0  3a55c5         LD A,(C555)           
  5FC3  fe89           CP 89                 
  5FC5  2003           JR NZ,5FCA            
  5FC7  f1             POP AF                
  5FC8  bf             CP A                  
  5FC9  c9             RET                   

L08_5FCA:      ; vient de 08:5FBE, 08:5FC5
  5FCA  f1             POP AF                
  5FCB  cb46           BIT 0,(HL)            
  5FCD  c9             RET                   

L08_5FCE:      ; vient de 00:2EE8
  5FCE  cda35f         CALL 5FA3             
L08_5FD1:      ; vient de 08:5FDB
  5FD1  fe03           CP 03                 
  5FD3  2002           JR NZ,5FD7            
L08_5FD5:      ; vient de 08:5FAB, 08:5FB3, 08:5FE4
  5FD5  af             XOR A                 
  5FD6  c9             RET                   

L08_5FD7:      ; vient de 00:33C8, 08:5FD3
  5FD7  3c             INC A                 
  5FD8  cdb75f         CALL 5FB7             
  5FDB  28f4           JR Z,5FD1             
  5FDD  b7             OR A                  
  5FDE  c9             RET                   

L08_5FDF:      ; vient de 00:2F18
  5FDF  cda35f         CALL 5FA3             
L08_5FE2:      ; vient de 08:5FEA
  5FE2  fe01           CP 01                 
  5FE4  28ef           JR Z,5FD5             
  5FE6  3d             DEC A                 
  5FE7  cdb75f         CALL 5FB7             
  5FEA  28f6           JR Z,5FE2             
  5FEC  b7             OR A                  
  5FED  c9             RET                   

L08_5FEE:      ; vient de 00:2EF4
  5FEE  cd8e5e         CALL 5E8E             
  5FF1  fe03           CP 03                 
  5FF3  280d           JR Z,6002             
  5FF5  fe04           CP 04                 
  5FF7  2804           JR Z,5FFD             
  5FF9  fe02           CP 02                 
  5FFB  200b           JR NZ,6008            
L08_5FFD:      ; vient de 08:5FF7
  5FFD  113600         LD DE,0036            
  6000  1803           JR 6005               

L08_6002:      ; vient de 08:5FF3
  6002  112400         LD DE,0024            
L08_6005:      ; vient de 08:6000
  6005  cd0222         CALL 2202             
L08_6008:      ; vient de 08:5FFB
  6008  3a6bc5         LD A,(C56B)           
  600B  c9             RET                   

L08_600C:      ; vient de 08:6073, 08:6086, 08:6107, 08:611E
  600C  e5             PUSH HL               
  600D  2ac8c0         LD HL,(C0C8)          ; _OP6+8
  6010  09             ADD HL,BC             
  6011  44             LD B,H                
  6012  4d             LD C,L                
  6013  e1             POP HL                
L08_6014:      ; vient de 00:362C, 08:7A8A
  6014  e5             PUSH HL               
  6015  cdde46         CALL 46DE             
  6018  cb21           SLA C                 
  601A  cb10           RL B                  
  601C  09             ADD HL,BC             
  601D  d1             POP DE                
  601E  cdc445         CALL 45C4             
  6021  c9             RET                   

L08_6022:      ; 6 références
  6022  2ac8c0         LD HL,(C0C8)          ; _OP6+8
  6025  09             ADD HL,BC             
  6026  44             LD B,H                
  6027  4d             LD C,L                
L08_6028:      ; vient de 00:3626, 08:6179, 08:6EE2, 08:7914
  6028  cdde46         CALL 46DE             
  602B  cb21           SLA C                 
  602D  cb10           RL B                  
  602F  09             ADD HL,BC             
  6030  ce00           ADC A,00              
  6032  cdae45         CALL 45AE             
  6035  eb             EX DE,HL              
  6036  c9             RET                   

L08_6037:      ; vient de 08:5B79
  6037  3a6bc5         LD A,(C56B)           
  603A  c626           ADD A,26              
  603C  328bc0         LD (C08B),A           ; _OP1EXPL
  603F  3e01           LD A,01               
  6041  328ac0         LD (C08A),A           ; _OP1EXPM
  6044  c9             RET                   

L08_6045:      ; 6 références
  6045  b7             OR A                  
  6046  ed52           SBC HL,DE             
  6048  23             INC HL                
  6049  22c4c0         LD (C0C4),HL          ; _OP6+4
  604C  1b             DEC DE                
  604D  ed53c8c0       LD (C0C8),DE          ; _OP6+8
  6051  cb2c           SRA H                 
  6053  cb1d           RR L                  
  6055  c8             RET Z                 
  6056  23             INC HL                
L08_6057:      ; vient de 08:6122
  6057  110200         LD DE,0002            
  605A  cd0701         CALL 0107             
  605D  302c           JR NC,608B            
  605F  e5             PUSH HL               
  6060  ed4bc4c0       LD BC,(C0C4)          ; _OP6+4
  6064  c5             PUSH BC               
  6065  cd2260         CALL 6022             
  6068  22c6c0         LD (C0C6),HL          ; _OP6+6
  606B  010100         LD BC,0001            
  606E  cd2260         CALL 6022             
  6071  c1             POP BC                
  6072  c5             PUSH BC               
  6073  cd0c60         CALL 600C             
  6076  e1             POP HL                
  6077  2b             DEC HL                
  6078  22c4c0         LD (C0C4),HL          ; _OP6+4
  607B  2b             DEC HL                
  607C  7c             LD A,H                
  607D  b5             OR L                  
  607E  2015           JR NZ,6095            
  6080  010100         LD BC,0001            
  6083  2ac6c0         LD HL,(C0C6)          ; _OP6+6
  6086  cd0c60         CALL 600C             
  6089  e1             POP HL                
  608A  c9             RET                   

L08_608B:      ; vient de 08:605D
  608B  2b             DEC HL                
  608C  e5             PUSH HL               
  608D  c1             POP BC                
  608E  c5             PUSH BC               
  608F  cd2260         CALL 6022             
  6092  22c6c0         LD (C0C6),HL          ; _OP6+6
L08_6095:      ; vient de 08:607E
  6095  e1             POP HL                
  6096  e5             PUSH HL               
  6097  22c2c0         LD (C0C2),HL          ; _OP6EXPL
  609A  29             ADD HL,HL             
L08_609B:      ; vient de 08:610F, 08:6115
  609B  22c0c0         LD (C0C0),HL          ; _OP6
  609E  ed5bc4c0       LD DE,(C0C4)          ; _OP6+4
  60A2  cd0701         CALL 0107             
  60A5  2802           JR Z,60A9             
  60A7  306e           JR NC,6117            
L08_60A9:      ; vient de 08:60A5
  60A9  f5             PUSH AF               
  60AA  e5             PUSH HL               
  60AB  c1             POP BC                
  60AC  c5             PUSH BC               
  60AD  cd2260         CALL 6022             
  60B0  cd4a39         CALL 394A             
  60B3  cdc90f         CALL 0FC9             
  60B6  cc343a         CALL Z,3A34           
  60B9  cd1611         CALL 1116             ; _OP1TOOP5
  60BC  c1             POP BC                
  60BD  f1             POP AF                
  60BE  2817           JR Z,60D7             
  60C0  03             INC BC                
  60C1  cd2260         CALL 6022             
  60C4  cd4a39         CALL 394A             
  60C7  cdc90f         CALL 0FC9             
  60CA  cc343a         CALL Z,3A34           
  60CD  cdb210         CALL 10B2             ; _OP5TOOP2
  60D0  cd1910         CALL 1019             
  60D3  2802           JR Z,60D7             
  60D5  3005           JR NC,60DC            
L08_60D7:      ; vient de 08:60BE, 08:60D3
  60D7  cde410         CALL 10E4             ; _OP5TOOP1
  60DA  1807           JR 60E3               

L08_60DC:      ; vient de 08:60D5
  60DC  2ac0c0         LD HL,(C0C0)          ; _OP6
  60DF  23             INC HL                
  60E0  22c0c0         LD (C0C0),HL          ; _OP6
L08_60E3:      ; vient de 08:60DA
  60E3  cd1611         CALL 1116             ; _OP1TOOP5
  60E6  2ac6c0         LD HL,(C0C6)          ; _OP6+6
  60E9  cd4a39         CALL 394A             
  60EC  cdc90f         CALL 0FC9             
  60EF  cc343a         CALL Z,3A34           
  60F2  cf             RST 08                
  60F3  cde410         CALL 10E4             ; _OP5TOOP1
  60F6  cd1910         CALL 1019             
  60F9  3816           JR C,6111             
  60FB  ed4bc0c0       LD BC,(C0C0)          ; _OP6
  60FF  c5             PUSH BC               
  6100  cd2260         CALL 6022             
  6103  ed4bc2c0       LD BC,(C0C2)          ; _OP6EXPL
  6107  cd0c60         CALL 600C             
  610A  e1             POP HL                
  610B  22c2c0         LD (C0C2),HL          ; _OP6EXPL
  610E  29             ADD HL,HL             
  610F  188a           JR 609B               

L08_6111:      ; vient de 08:60F9
  6111  2ac4c0         LD HL,(C0C4)          ; _OP6+4
  6114  23             INC HL                
  6115  1884           JR 609B               

L08_6117:      ; vient de 08:60A7
  6117  2ac6c0         LD HL,(C0C6)          ; _OP6+6
  611A  ed4bc2c0       LD BC,(C0C2)          ; _OP6EXPL
  611E  cd0c60         CALL 600C             
  6121  e1             POP HL                
  6122  c35760         JP 6057               

L08_6125:      ; vient de 08:55C4, 08:55E8, 08:568E, 08:56B3, 08:5B3F
  6125  cd2c61         CALL 612C             
  6128  cdec46         CALL 46EC             
  612B  c9             RET                   

L08_612C:      ; rend dans A et HL les trois octets rangés en C814h ; 7 références
  612C  3a14c8         LD A,(C814)           
  612F  2a15c8         LD HL,(C815)          
  6132  c9             RET                   

  6133  db 00h,FFh,FBh,30h,10h,29h,99h,56h,63h,98h   ; nombre 3.0102999566398e-1

L08_613D:      ; teste le bit 5 de (IY+25h) ; 10 références
  613D  fdcb196e       BIT 5,(IY+25)         
  6141  c9             RET                   

L08_6142:      ; vient de 08:55BC, 08:5686, 08:5874, 08:5B8D
  6142  f5             PUSH AF               
  6143  11e5ff         LD DE,FFE5            
  6146  19             ADD HL,DE             
  6147  cd5e61         CALL 615E             
  614A  f1             POP AF                
  614B  fe02           CP 02                 
  614D  380b           JR C,615A             
  614F  09             ADD HL,BC             
  6150  23             INC HL                
  6151  7e             LD A,(HL)             
  6152  fe31           CP 31                 
  6154  c8             RET Z                 
  6155  2b             DEC HL                
  6156  cd5e61         CALL 615E             
  6159  c9             RET                   

L08_615A:      ; vient de 08:614D
  615A  cd5e61         CALL 615E             
  615D  c9             RET                   

L08_615E:      ; vient de 08:6147, 08:6156, 08:615A
  615E  e5             PUSH HL               
  615F  118ac0         LD DE,C08A            ; adresse de _OP1EXPM
  6162  cd2811         CALL 1128             ; _MOV18
  6165  d7             RST 10                
  6166  da8c0e         JP C,0E8C             
  6169  cd431a         CALL 1A43             
  616C  e1             POP HL                
  616D  010900         LD BC,0009            
  6170  09             ADD HL,BC             
  6171  c9             RET                   

L08_6172:      ; rend dans A et HL les trois octets rangés en C823h ; vient de 08:55AC, 08:5B42
  6172  3a23c8         LD A,(C823)           
  6175  2a24c8         LD HL,(C824)          
  6178  c9             RET                   

L08_6179:      ; 11 références
  6179  cd2860         CALL 6028             
  617C  cd4a39         CALL 394A             
  617F  c9             RET                   

L08_6180:      ; vient de 08:618B, 08:633C
  6180  210126         LD HL,2601            
  6183  228ac0         LD (C08A),HL          ; _OP1EXPM
  6186  d7             RST 10                
  6187  d40520         CALL NC,2005          ; _delvar
  618A  c9             RET                   

L08_618B:      ; reprise après une erreur, filet posé en 08:6330
  618B  cd8061         CALL 6180             
  618E  cd9f19         CALL 199F             
  6191  c3160f         JP 0F16               

L08_6194:      ; vient de 08:61CC
  6194  d7             RST 10                
  6195  dac00e         JP C,0EC0             
  6198  eb             EX DE,HL              
  6199  78             LD A,B                
  619A  cd0147         CALL 4701             
  619D  1130c3         LD DE,C330            
  61A0  c39a11         JP 119A               ; _MOVFROP1

L08_61A3:      ; vient de 08:61D1, 08:6314
  61A3  af             XOR A                 
  61A4  32e4c0         LD (C0E4),A           
  61A7  c9             RET                   

L08_61A8:      ; vient de 08:62FE
  61A8  cd7874         CALL 7478             
  61AB  f1             POP AF                
  61AC  f5             PUSH AF               
  61AD  fe0c           CP 0C                 
  61AF  200b           JR NZ,61BC            
  61B1  cdd621         CALL 21D6             
  61B4  cdcc21         CALL 21CC             
  61B7  cd4a22         CALL 224A             
  61BA  1815           JR 61D1               

L08_61BC:      ; vient de 08:61AF
  61BC  cd2817         CALL 1728             
  61BF  c20763         JP NZ,6307            
  61C2  1808           JR 61CC               

L08_61C4:      ; vient de 08:6304
  61C4  cd7874         CALL 7478             
  61C7  cd2817         CALL 1728             
  61CA  2805           JR Z,61D1             
L08_61CC:      ; vient de 08:61C2
  61CC  cd9461         CALL 6194             
  61CF  1806           JR 61D7               

L08_61D1:      ; vient de 08:61BA, 08:61CA
  61D1  cda361         CALL 61A3             
  61D4  cd4f22         CALL 224F             
L08_61D7:      ; vient de 08:61CF
  61D7  cddb21         CALL 21DB             
  61DA  cdd10f         CALL 0FD1             
  61DD  fe04           CP 04                 
  61DF  c2c962         JP NZ,62C9            
  61E2  cd2817         CALL 1728             
  61E5  c21763         JP NZ,6317            
  61E8  1126c3         LD DE,C326            
  61EB  cd9a11         CALL 119A             ; _MOVFROP1
  61EE  cdd121         CALL 21D1             
  61F1  219fc0         LD HL,C09F            ; adresse de _OP3
  61F4  111cc3         LD DE,C31C            
  61F7  cd2611         CALL 1126             ; _MOV10B
  61FA  3a9fc0         LD A,(C09F)           ; _OP3
  61FD  e61f           AND 1F                
  61FF  fe04           CP 04                 
  6201  c2c962         JP NZ,62C9            
  6204  2aa0c0         LD HL,(C0A0)          ; _OP3EXPM
  6207  cd3622         CALL 2236             
  620A  cdc638         CALL 38C6             
  620D  c2b80e         JP NZ,0EB8            
  6210  cdc221         CALL 21C2             
  6213  fdcb1d5e       BIT 3,(IY+29)         
  6217  c43b22         CALL NZ,223B          
  621A  c32c63         JP 632C               

L08_621D:      ; calcul statistique : entrée commune des régressions et de TwoVar, numéro de modèle dans B ; vient de 00:3434
  621D  fdcb1dae       RES 5,(IY+29)         
  6221  4f             LD C,A                
  6222  78             LD A,B                
  6223  fe0b           CP 0B                 
  6225  79             LD A,C                
  6226  2049           JR NZ,6271            
  6228  c5             PUSH BC               
  6229  f5             PUSH AF               
  622A  11aac0         LD DE,C0AA            ; adresse de _OP4
  622D  216162         LD HL,6261            
  6230  cd2611         CALL 1126             ; _MOV10B
  6233  f1             POP AF                
  6234  f5             PUSH AF               
  6235  fe03           CP 03                 
  6237  3824           JR C,625D             
  6239  3d             DEC A                 
  623A  6f             LD L,A                
  623B  2600           LD H,00               
  623D  cdbd0f         CALL 0FBD             
  6240  eb             EX DE,HL              
  6241  cd2022         CALL 2220             
  6244  b7             OR A                  
  6245  ed52           SBC HL,DE             
  6247  cd9411         CALL 1194             ; _MOV10TOOP2
  624A  3a94c0         LD A,(C094)           ; _OP2
  624D  e61f           AND 1F                
  624F  200c           JR NZ,625D            
  6251  cd8710         CALL 1087             ; _OP2TOOP4
  6254  fdcb1dd6       SET 2,(IY+29)         
  6258  f1             POP AF                
  6259  c1             POP BC                
  625A  3d             DEC A                 
  625B  1818           JR 6275               

L08_625D:      ; vient de 08:6237, 08:624F
  625D  f1             POP AF                
  625E  c1             POP BC                
  625F  1810           JR 6271               

  6261  db 00h,01h,FCh,64h,00h,00h,00h,00h,00h,00h   ; nombre 6.4e1

L08_626B:      ; calcul statistique : entrée de OneVar ; vient de 00:342E
  626B  fdcb1dee       SET 5,(IY+29)         
  626F  0600           LD B,00               
L08_6271:      ; vient de 00:2AE0, 08:6226, 08:625F
  6271  fdcb1d96       RES 2,(IY+29)         
L08_6275:      ; vient de 08:625B
  6275  fdcb1d9e       RES 3,(IY+29)         
  6279  fdcb13be       RES 7,(IY+19)         
  627D  c5             PUSH BC               
  627E  217dd2         LD HL,D27D            
  6281  3600           LD (HL),00            
  6283  f5             PUSH AF               
  6284  78             LD A,B                
  6285  fe0b           CP 0B                 
  6287  2806           JR Z,628F             
  6289  21aac0         LD HL,C0AA            ; adresse de _OP4
  628C  cdad11         CALL 11AD             
L08_628F:      ; vient de 08:6287
  628F  3eff           LD A,FF               
  6291  32c0c0         LD (C0C0),A           ; _OP6
  6294  f1             POP AF                
  6295  47             LD B,A                
  6296  cdd10f         CALL 0FD1             
  6299  cd2817         CALL 1728             
  629C  2014           JR NZ,62B2            
  629E  fe0a           CP 0A                 
  62A0  2010           JR NZ,62B2            
  62A2  c5             PUSH BC               
  62A3  cd1611         CALL 1116             ; _OP1TOOP5
  62A6  cdb621         CALL 21B6             
  62A9  c1             POP BC                
  62AA  05             DEC B                 
  62AB  cdd10f         CALL 0FD1             
  62AE  fdcb1dde       SET 3,(IY+29)         
L08_62B2:      ; vient de 08:629C, 08:62A0
  62B2  fe04           CP 04                 
  62B4  283e           JR Z,62F4             
  62B6  b7             OR A                  
  62B7  2010           JR NZ,62C9            
  62B9  c5             PUSH BC               
  62BA  cd0e11         CALL 110E             ; _OP1TOOP6
  62BD  c1             POP BC                
  62BE  f1             POP AF                
  62BF  f5             PUSH AF               
  62C0  c5             PUSH BC               
  62C1  fe0c           CP 0C                 
  62C3  2807           JR Z,62CC             
  62C5  fe0b           CP 0B                 
  62C7  2803           JR Z,62CC             
L08_62C9:      ; vient de 08:61DF, 08:6201, 08:62B7, 08:62DB, 08:62F2
  62C9  c2b00e         JP NZ,0EB0            
L08_62CC:      ; vient de 08:62C3, 08:62C7
  62CC  cdb621         CALL 21B6             
  62CF  c1             POP BC                
  62D0  05             DEC B                 
  62D1  cdd10f         CALL 0FD1             
  62D4  fe04           CP 04                 
  62D6  281c           JR Z,62F4             
  62D8  f1             POP AF                
  62D9  fe0c           CP 0C                 
  62DB  20ec           JR NZ,62C9            
  62DD  f5             PUSH AF               
  62DE  c5             PUSH BC               
  62DF  cdd10f         CALL 0FD1             
  62E2  c29c0e         JP NZ,0E9C            
  62E5  cd7e10         CALL 107E             ; _OP1TOOP4
  62E8  cdb621         CALL 21B6             
  62EB  c1             POP BC                
  62EC  05             DEC B                 
  62ED  cdd10f         CALL 0FD1             
  62F0  fe04           CP 04                 
  62F2  20d5           JR NZ,62C9            
L08_62F4:      ; vient de 08:62B4, 08:62D6
  62F4  78             LD A,B                
  62F5  fe01           CP 01                 
  62F7  2811           JR Z,630A             
  62F9  f1             POP AF                
  62FA  f5             PUSH AF               
  62FB  78             LD A,B                
  62FC  fe03           CP 03                 
  62FE  caa861         JP Z,61A8             
  6301  d2b40e         JP NC,0EB4            
  6304  c3c461         JP 61C4               

L08_6307:      ; vient de 08:61BF, 08:6312
  6307  c3b40e         JP 0EB4               

L08_630A:      ; vient de 08:62F7
  630A  cd7874         CALL 7478             
  630D  f1             POP AF                
  630E  f5             PUSH AF               
  630F  cd2817         CALL 1728             
  6312  28f3           JR Z,6307             
  6314  cda361         CALL 61A3             
L08_6317:      ; vient de 08:61E5
  6317  cd2817         CALL 1728             
  631A  cc3622         CALL Z,2236           
  631D  111cc3         LD DE,C31C            
  6320  cd9a11         CALL 119A             ; _MOVFROP1
  6323  cdcc38         CALL 38CC             
  6326  cd2817         CALL 1728             
  6329  ccc221         CALL Z,21C2           
L08_632C:      ; vient de 08:621A
  632C  f1             POP AF                
  632D  3214c4         LD (C414),A           
  6330  218b61         LD HL,618B            
  6333  cd410f         CALL 0F41             
  6336  cd8d64         CALL 648D             
  6339  cd670f         CALL 0F67             
  633C  cd8061         CALL 6180             
  633F  3a14c4         LD A,(C414)           
  6342  fe05           CP 05                 
  6344  383c           JR C,6382             
  6346  fe0c           CP 0C                 
  6348  2804           JR Z,634E             
  634A  fe0b           CP 0B                 
  634C  2004           JR NZ,6352            
L08_634E:      ; vient de 08:6348
  634E  3e04           LD A,04               
  6350  1806           JR 6358               

L08_6352:      ; vient de 08:634C
  6352  fe08           CP 08                 
  6354  302c           JR NC,6382            
  6356  d602           SUB 02                
L08_6358:      ; vient de 08:6350
  6358  f5             PUSH AF               
  6359  6f             LD L,A                
  635A  2600           LD H,00               
  635C  e5             PUSH HL               
  635D  cd8916         CALL 1689             
  6360  e1             POP HL                
  6361  cd181f         CALL 1F18             ; _CREATERLIST
  6364  eb             EX DE,HL              
  6365  78             LD A,B                
  6366  cdce18         CALL 18CE             ; _inc_ptr_ahl
  6369  cdce18         CALL 18CE             ; _inc_ptr_ahl
  636C  cd2047         CALL 4720             ; _SET_ABS_DEST_ADDR
  636F  21ddc4         LD HL,C4DD            
  6372  af             XOR A                 
  6373  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6376  c1             POP BC                
L08_6377:      ; vient de 08:637C
  6377  c5             PUSH BC               
  6378  cdb546         CALL 46B5             ; _ABS_MOV10B
  637B  c1             POP BC                
  637C  10f9           DJNZ 6377             
  637E  3e05           LD A,05               
  6380  181e           JR 63A0               

L08_6382:      ; vient de 08:6344, 08:6354
  6382  fe04           CP 04                 
  6384  301a           JR NC,63A0            
L08_6386:      ; modèles 00h à 03h : a reçoit le terme constant et b la pente (échange) ; vient de 08:63A2
  6386  3e14           LD A,14               
  6388  21ddc4         LD HL,C4DD            
  638B  e7             RST 20                
  638C  cf             RST 08                
  638D  21e7c4         LD HL,C4E7            
  6390  e7             RST 20                
  6391  3e14           LD A,14               
  6393  cd297d         CALL 7D29             
  6396  cd1e11         CALL 111E             ; _OP2TOOP1
  6399  3e15           LD A,15               
  639B  cd297d         CALL 7D29             
  639E  1804           JR 63A4               

L08_63A0:      ; vient de 08:6380, 08:6384
  63A0  fe19           CP 19                 
  63A2  28e2           JR Z,6386             
L08_63A4:      ; vient de 08:639E
  63A4  3e33           LD A,33               
  63A6  cd8564         CALL 6485             
  63A9  d5             PUSH DE               
  63AA  3a26c3         LD A,(C326)           
  63AD  b7             OR A                  
  63AE  110000         LD DE,0000            
  63B1  3e34           LD A,34               
  63B3  c48564         CALL NZ,6485          
  63B6  e1             POP HL                
  63B7  19             ADD HL,DE             
  63B8  e5             PUSH HL               
  63B9  3a30c3         LD A,(C330)           
  63BC  b7             OR A                  
  63BD  3e35           LD A,35               
  63BF  110000         LD DE,0000            
  63C2  c48564         CALL NZ,6485          
  63C5  e1             POP HL                
  63C6  19             ADD HL,DE             
  63C7  e5             PUSH HL               
  63C8  211cc3         LD HL,C31C            
  63CB  e7             RST 20                
  63CC  cd8864         CALL 6488             
  63CF  62             LD H,D                
  63D0  6b             LD L,E                
  63D1  29             ADD HL,HL             
  63D2  3a26c3         LD A,(C326)           
  63D5  b7             OR A                  
  63D6  2801           JR Z,63D9             
  63D8  19             ADD HL,DE             
L08_63D9:      ; vient de 08:63D6
  63D9  d1             POP DE                
  63DA  b7             OR A                  
  63DB  ed52           SBC HL,DE             
  63DD  3805           JR C,63E4             
  63DF  2803           JR Z,63E4             
  63E1  cd1a24         CALL 241A             
L08_63E4:      ; vient de 08:63DD, 08:63DF
  63E4  cf             RST 08                
  63E5  cd4f22         CALL 224F             
  63E8  cd823d         CALL 3D82             
  63EB  f5             PUSH AF               
  63EC  c4be3d         CALL NZ,3DBE          
  63EF  f1             POP AF                
  63F0  ccf321         CALL Z,21F3           
  63F3  3a26c3         LD A,(C326)           
  63F6  b7             OR A                  
  63F7  2814           JR Z,640D             
  63F9  2126c3         LD HL,C326            
  63FC  cd9411         CALL 1194             ; _MOV10TOOP2
  63FF  cd4a22         CALL 224A             
  6402  cd7c3d         CALL 3D7C             
  6405  f5             PUSH AF               
  6406  c4be3d         CALL NZ,3DBE          
  6409  f1             POP AF                
  640A  ccf321         CALL Z,21F3           
L08_640D:      ; vient de 08:63F7
  640D  3a30c3         LD A,(C330)           
  6410  b7             OR A                  
  6411  2835           JR Z,6448             
  6413  2130c3         LD HL,C330            
  6416  cd9411         CALL 1194             ; _MOV10TOOP2
  6419  cd4a22         CALL 224A             
  641C  cd883d         CALL 3D88             
  641F  f5             PUSH AF               
  6420  c4be3d         CALL NZ,3DBE          
  6423  f1             POP AF                
  6424  ccf321         CALL Z,21F3           
L08_6427:      ; vient de 08:6470
  6427  cdf866         CALL 66F8             
  642A  fdcb1de6       SET 4,(IY+29)         
  642E  cdea38         CALL 38EA             
  6431  cd082a         CALL 2A08             
  6434  fdcb1d5e       BIT 3,(IY+29)         
  6438  c8             RET Z                 
  6439  cd9a3d         CALL 3D9A             
  643C  cd4f22         CALL 224F             
  643F  cd7823         CALL 2378             
  6442  cdbe3d         CALL 3DBE             
  6445  c3f321         JP 21F3               

L08_6448:      ; vient de 08:6411
  6448  cdc03b         CALL 3BC0             
  644B  d7             RST 10                
  644C  eb             EX DE,HL              
  644D  78             LD A,B                
  644E  cdae45         CALL 45AE             
  6451  d5             PUSH DE               
  6452  cdb43b         CALL 3BB4             
  6455  d7             RST 10                
  6456  cd0520         CALL 2005             ; _delvar
  6459  e1             POP HL                
  645A  e5             PUSH HL               
  645B  cd181f         CALL 1F18             ; _CREATERLIST
  645E  eb             EX DE,HL              
  645F  78             LD A,B                
  6460  cdce18         CALL 18CE             ; _inc_ptr_ahl
  6463  cdce18         CALL 18CE             ; _inc_ptr_ahl
  6466  cd2047         CALL 4720             ; _SET_ABS_DEST_ADDR
  6469  cdc711         CALL 11C7             ; _op1set1
  646C  d1             POP DE                
  646D  cd0e47         CALL 470E             
  6470  18b5           JR 6427               

  6472  cd4f23         CALL 234F             
  6475  cd823d         CALL 3D82             
  6478  caf321         JP Z,21F3             
  647B  fdcb1db6       RES 6,(IY+29)         
  647F  cdbe3d         CALL 3DBE             
  6482  c3f866         JP 66F8               

L08_6485:      ; vient de 08:63A6, 08:63B3, 08:63C2
  6485  cdce33         CALL 33CE             
L08_6488:      ; vient de 08:63CC
  6488  d7             RST 10                
  6489  eb             EX DE,HL              
  648A  c30021         JP 2100               

L08_648D:      ; vient de 08:6336
  648D  cd026f         CALL 6F02             
  6490  2814           JR Z,64A6             
  6492  cde546         CALL 46E5             
  6495  cdae45         CALL 45AE             
  6498  d5             PUSH DE               
  6499  cdc946         CALL 46C9             
  649C  cdae45         CALL 45AE             
  649F  e1             POP HL                
  64A0  cd0701         CALL 0107             
  64A3  c2b80e         JP NZ,0EB8            
L08_64A6:      ; vient de 08:6490
  64A6  cdc946         CALL 46C9             
  64A9  cdae45         CALL 45AE             
  64AC  3a14c4         LD A,(C414)           
  64AF  fe08           CP 08                 
  64B1  2011           JR NZ,64C4            
  64B3  fdcb159e       RES 3,(IY+21)         
  64B7  fdcb15a6       RES 4,(IY+21)         
  64BB  cde376         CALL 76E3             
  64BE  cdb876         CALL 76B8             
  64C1  c3f57a         JP 7AF5               

L08_64C4:      ; vient de 08:64B1
  64C4  fe0b           CP 0B                 
  64C6  ca8a6f         JP Z,6F8A             
  64C9  3008           JR NC,64D3            
  64CB  fe09           CP 09                 
  64CD  2804           JR Z,64D3             
  64CF  fe05           CP 05                 
  64D1  3002           JR NC,64D5            
L08_64D3:      ; vient de 08:64C9, 08:64CD
  64D3  3e04           LD A,04               
L08_64D5:      ; vient de 08:64D1
  64D5  d602           SUB 02                
  64D7  f5             PUSH AF               
  64D8  3a14c4         LD A,(C414)           
  64DB  fe0c           CP 0C                 
  64DD  cab468         JP Z,68B4             
  64E0  cdd046         CALL 46D0             
  64E3  cdf346         CALL 46F3             
  64E6  cde546         CALL 46E5             
  64E9  cd146f         CALL 6F14             
  64EC  f1             POP AF                
  64ED  cd2817         CALL 1728             
  64F0  c20576         JP NZ,7605            
  64F3  f5             PUSH AF               
  64F4  d5             PUSH DE               
  64F5  ed53c0c0       LD (C0C0),DE          ; _OP6
  64F9  af             XOR A                 
  64FA  3a14c4         LD A,(C414)           
  64FD  cd0239         CALL 3902             
  6500  cdd746         CALL 46D7             
  6503  cd146f         CALL 6F14             
  6506  cd4f22         CALL 224F             
  6509  cd4a22         CALL 224A             
  650C  cd4022         CALL 2240             
  650F  cd4f22         CALL 224F             
  6512  1115c4         LD DE,C415            
  6515  2194c0         LD HL,C094            ; adresse de _OP2
  6518  cd2611         CALL 1126             ; _MOV10B
  651B  21aac0         LD HL,C0AA            ; adresse de _OP4
  651E  cd2611         CALL 1126             ; _MOV10B
  6521  23             INC HL                
  6522  cd2611         CALL 1126             ; _MOV10B
  6525  1179c4         LD DE,C479            
  6528  cd9a11         CALL 119A             ; _MOVFROP1
  652B  21c0c0         LD HL,C0C0            ; adresse de _OP6
  652E  cd2611         CALL 1126             ; _MOV10B
  6531  cd2c12         CALL 122C             ; _ZEROOP1
  6534  e1             POP HL                
  6535  22c4c0         LD (C0C4),HL          ; _OP6+4
  6538  cd4f22         CALL 224F             
  653B  f1             POP AF                
  653C  f5             PUSH AF               
  653D  67             LD H,A                
  653E  6f             LD L,A                
  653F  2c             INC L                 
  6540  cd451f         CALL 1F45             
  6543  eb             EX DE,HL              
  6544  78             LD A,B                
  6545  cdfa46         CALL 46FA             
  6548  cd4022         CALL 2240             
  654B  cd2112         CALL 1221             ; _OP1SET0
  654E  cd4f22         CALL 224F             
  6551  cd4f22         CALL 224F             
  6554  cbba           RES 7,D               
  6556  ed53dfc9       LD (C9DF),DE          
  655A  cd4f22         CALL 224F             
  655D  cd6e2d         CALL 2D6E             
  6560  af             XOR A                 
L08_6561:      ; régressions : sommes pondérées de (x - x̄)^k et de (y - ȳ)·(x - x̄)^k ; vient de 08:6675
  6561  32c2c0         LD (C0C2),A           ; _OP6EXPL
L08_6564:      ; vient de 08:666B
  6564  32c3c0         LD (C0C3),A           ; _OP6M
  6567  cd2112         CALL 1221             ; _OP1SET0
  656A  cd2039         CALL 3920             
  656D  cd682d         CALL 2D68             
  6570  210100         LD HL,0001            
L08_6573:      ; vient de 08:662C
  6573  22c0c0         LD (C0C0),HL          ; _OP6
  6576  cdc236         CALL 36C2             
  6579  0602           LD B,02               
  657B  cdd06e         CALL 6ED0             
  657E  cd8c2d         CALL 2D8C             
  6581  cd8c39         CALL 398C             ; _FPSUB
  6584  2ac2c0         LD HL,(C0C2)          ; _OP6EXPL
  6587  7d             LD A,L                
  6588  b7             OR A                  
  6589  f5             PUSH AF               
  658A  84             ADD A,H               
  658B  6f             LD L,A                
  658C  2600           LD H,00               
  658E  f5             PUSH AF               
  658F  cdd417         CALL 17D4             
  6592  f1             POP AF                
  6593  ccc711         CALL Z,11C7           ; _op1set1
  6596  11c0c0         LD DE,C0C0            ; adresse de _OP6
  6599  2adfc9         LD HL,(C9DF)          
  659C  0e28           LD C,28               
  659E  cda823         CALL 23A8             
  65A1  cdfe39         CALL 39FE             ; _YTOX
  65A4  cd3917         CALL 1739             
  65A7  11c0c0         LD DE,C0C0            ; adresse de _OP6
  65AA  0e28           LD C,28               
  65AC  2adfc9         LD HL,(C9DF)          
  65AF  cd5c23         CALL 235C             
  65B2  cdf96e         CALL 6EF9             
  65B5  cd7e10         CALL 107E             ; _OP1TOOP4
  65B8  cdea35         CALL 35EA             
  65BB  f7             RST 30                
  65BC  cd682d         CALL 2D68             
  65BF  f1             POP AF                
  65C0  205c           JR NZ,661E            
  65C2  2ac0c0         LD HL,(C0C0)          ; _OP6
  65C5  cd4a36         CALL 364A             
  65C8  cd4022         CALL 2240             
  65CB  0601           LD B,01               
  65CD  cdd06e         CALL 6ED0             
  65D0  cd0635         CALL 3506             
  65D3  cd8c39         CALL 398C             ; _FPSUB
  65D6  3ac3c0         LD A,(C0C3)           ; _OP6M
  65D9  b7             OR A                  
  65DA  2037           JR NZ,6613            
  65DC  cd4f22         CALL 224F             
  65DF  cd9839         CALL 3998             ; _FPSQUARE
  65E2  cdf96e         CALL 6EF9             
  65E5  cd7a2d         CALL 2D7A             
  65E8  f7             RST 30                
  65E9  cd6e2d         CALL 2D6E             
  65EC  2ac0c0         LD HL,(C0C0)          ; _OP6
  65EF  cd4a36         CALL 364A             
  65F2  0601           LD B,01               
  65F4  cdd06e         CALL 6ED0             
  65F7  cd4f22         CALL 224F             
  65FA  cdc236         CALL 36C2             
  65FD  0602           LD B,02               
  65FF  cdd06e         CALL 6ED0             
  6602  cdd621         CALL 21D6             
  6605  ef             RST 28                
  6606  cdf96e         CALL 6EF9             
  6609  cd8223         CALL 2382             
  660C  f7             RST 30                
  660D  cdd623         CALL 23D6             
  6610  cddb21         CALL 21DB             
L08_6613:      ; vient de 08:65DA
  6613  cdd621         CALL 21D6             
  6616  ef             RST 28                
  6617  cdde35         CALL 35DE             
  661A  f7             RST 30                
  661B  cd2039         CALL 3920             
L08_661E:      ; vient de 08:65C0
  661E  2ac0c0         LD HL,(C0C0)          ; _OP6
  6621  ed5bc4c0       LD DE,(C0C4)          ; _OP6+4
  6625  b7             OR A                  
  6626  ed52           SBC HL,DE             
  6628  f5             PUSH AF               
  6629  19             ADD HL,DE             
  662A  23             INC HL                
  662B  f1             POP AF                
  662C  da7365         JP C,6573             
  662F  cd3239         CALL 3932             
  6632  ed4bc2c0       LD BC,(C0C2)          ; _OP6EXPL
  6636  04             INC B                 
  6637  0c             INC C                 
  6638  c5             PUSH BC               
  6639  cdde46         CALL 46DE             
  663C  eb             EX DE,HL              
  663D  cd7835         CALL 3578             
  6640  c1             POP BC                
  6641  c5             PUSH BC               
  6642  79             LD A,C                
  6643  48             LD C,B                
  6644  47             LD B,A                
  6645  cdde46         CALL 46DE             
  6648  eb             EX DE,HL              
  6649  cd7835         CALL 3578             
  664C  cd1a39         CALL 391A             
  664F  c1             POP BC                
  6650  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  6653  b7             OR A                  
  6654  200e           JR NZ,6664            
  6656  cdde46         CALL 46DE             
  6659  cd211c         CALL 1C21             ; _GETB_AHL
  665C  4f             LD C,A                
  665D  cdde46         CALL 46DE             
  6660  eb             EX DE,HL              
  6661  cd7835         CALL 3578             
L08_6664:      ; vient de 08:6654
  6664  3ac3c0         LD A,(C0C3)           ; _OP6M
  6667  c1             POP BC                
  6668  c5             PUSH BC               
  6669  3c             INC A                 
  666A  b8             CP B                  
  666B  c26465         JP NZ,6564            
  666E  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  6671  c1             POP BC                
  6672  c5             PUSH BC               
  6673  3c             INC A                 
  6674  b8             CP B                  
  6675  c26165         JP NZ,6561            
  6678  cddb21         CALL 21DB             
  667B  3e0f           LD A,0F               
  667D  cd297d         CALL 7D29             
  6680  cdf021         CALL 21F0             
  6683  010202         LD BC,0202            
  6686  cdde46         CALL 46DE             
  6689  eb             EX DE,HL              
  668A  cdf236         CALL 36F2             
  668D  cd4f22         CALL 224F             
  6690  cbba           RES 7,D               
  6692  ed53dfc9       LD (C9DF),DE          
  6696  cd1611         CALL 1116             ; _OP1TOOP5
  6699  1147c4         LD DE,C447            
  669C  cd8268         CALL 6882             
  669F  11a1c4         LD DE,C4A1            
  66A2  cd8268         CALL 6882             
  66A5  fdcb137e       BIT 7,(IY+19)         
  66A9  2021           JR NZ,66CC            
  66AB  cdf522         CALL 22F5             
  66AE  cd6516         CALL 1665             
  66B1  3819           JR C,66CC             
  66B3  cdb639         CALL 39B6             ; _MINUS1
  66B6  cd7e10         CALL 107E             ; _OP1TOOP4
  66B9  cf             RST 08                
  66BA  cde410         CALL 10E4             ; _OP5TOOP1
  66BD  113dc4         LD DE,C43D            
  66C0  cd8768         CALL 6887             
  66C3  cd9010         CALL 1090             ; _OP4TOOP2
  66C6  1197c4         LD DE,C497            
  66C9  cd8768         CALL 6887             
L08_66CC:      ; vient de 08:66A9, 08:66B1
  66CC  cd2f23         CALL 232F             
  66CF  1133c4         LD DE,C433            
  66D2  cd9668         CALL 6896             
  66D5  cdfb7c         CALL 7CFB             
  66D8  cd1611         CALL 1116             ; _OP1TOOP5
  66DB  cd2523         CALL 2325             
  66DE  118dc4         LD DE,C48D            
  66E1  cd9668         CALL 6896             
  66E4  3a14c4         LD A,(C414)           
  66E7  fe09           CP 09                 
  66E9  2012           JR NZ,66FD            
  66EB  cd796f         CALL 6F79             
  66EE  cd1b6f         CALL 6F1B             
L08_66F1:      ; vient de 08:687F
  66F1  014600         LD BC,0046            
  66F4  cdf621         CALL 21F6             
  66F7  f1             POP AF                
L08_66F8:      ; met à 1 le bit 6 de (IY+29h) ; vient de 08:6427, 08:6482
  66F8  fdcb1df6       SET 6,(IY+29)         
  66FC  c9             RET                   

L08_66FD:      ; vient de 08:66E9
  66FD  cdde46         CALL 46DE             
  6700  cdec46         CALL 46EC             
  6703  cdae45         CALL 45AE             
  6706  eb             EX DE,HL              
  6707  e5             PUSH HL               
  6708  e5             PUSH HL               
  6709  22c0c0         LD (C0C0),HL          ; _OP6
  670C  c1             POP BC                
L08_670D:      ; vient de 08:671D
  670D  c5             PUSH BC               
  670E  cdde46         CALL 46DE             
  6711  eb             EX DE,HL              
  6712  cdf236         CALL 36F2             
  6715  cd4f22         CALL 224F             
  6718  c1             POP BC                
  6719  05             DEC B                 
  671A  78             LD A,B                
  671B  fe01           CP 01                 
  671D  20ee           JR NZ,670D            
  671F  c1             POP BC                
  6720  c5             PUSH BC               
  6721  78             LD A,B                
  6722  fe02           CP 02                 
  6724  2037           JR NZ,675D            
  6726  c5             PUSH BC               
  6727  010202         LD BC,0202            
  672A  cdde46         CALL 46DE             
  672D  eb             EX DE,HL              
  672E  cdf236         CALL 36F2             
  6731  cd4617         CALL 1746             
  6734  cf             RST 08                
  6735  c1             POP BC                
L08_6736:      ; vient de 08:674F
  6736  c5             PUSH BC               
  6737  cdde46         CALL 46DE             
  673A  eb             EX DE,HL              
  673B  cdf236         CALL 36F2             
  673E  cda439         CALL 39A4             ; _FPDIV
  6741  c1             POP BC                
  6742  c5             PUSH BC               
  6743  cdde46         CALL 46DE             
  6746  eb             EX DE,HL              
  6747  cd7835         CALL 3578             
  674A  c1             POP BC                
  674B  05             DEC B                 
  674C  78             LD A,B                
  674D  fe01           CP 01                 
  674F  20e5           JR NZ,6736            
  6751  cd2112         CALL 1221             ; _OP1SET0
  6754  cdde46         CALL 46DE             
  6757  eb             EX DE,HL              
  6758  cd7835         CALL 3578             
  675B  180d           JR 676A               

L08_675D:      ; polynôme : équations normales résolues par élimination ; vient de 08:6724
  675D  af             XOR A                 
  675E  cd9635         CALL 3596             
  6761  c1             POP BC                
  6762  c5             PUSH BC               
  6763  0d             DEC C                 
  6764  cd7838         CALL 3878             
  6767  cd4617         CALL 1746             
L08_676A:      ; corr = Σ(x - x̄)(y - ȳ) / √(Σ(x - x̄)² × Σ(y - ȳ)²), droite seulement ; vient de 08:675B
  676A  cdfa34         CALL 34FA             
  676D  cdde35         CALL 35DE             
  6770  ef             RST 28                
  6771  cd6014         CALL 1460             
  6774  2816           JR Z,678C             
  6776  c1             POP BC                
  6777  c5             PUSH BC               
  6778  78             LD A,B                
  6779  fe02           CP 02                 
  677B  200f           JR NZ,678C            
  677D  cd9239         CALL 3992             ; _SQROOT
  6780  cf             RST 08                
  6781  cd5423         CALL 2354             
  6784  cda439         CALL 39A4             ; _FPDIV
  6787  3e10           LD A,10               
  6789  cd297d         CALL 7D29             
L08_678C:      ; vient de 08:6774, 08:677B
  678C  c1             POP BC                
  678D  c5             PUSH BC               
  678E  68             LD L,B                
  678F  2600           LD H,00               
  6791  2d             DEC L                 
  6792  cdfe21         CALL 21FE             
  6795  c1             POP BC                
  6796  c5             PUSH BC               
  6797  0601           LD B,01               
  6799  c5             PUSH BC               
  679A  cd7838         CALL 3878             
  679D  cdd835         CALL 35D8             
  67A0  f7             RST 30                
  67A1  c1             POP BC                
  67A2  cd6c35         CALL 356C             
  67A5  3e01           LD A,01               
L08_67A7:      ; vient de 08:67DE
  67A7  32c0c0         LD (C0C0),A           ; _OP6
  67AA  4f             LD C,A                
  67AB  0c             INC C                 
  67AC  0601           LD B,01               
  67AE  c5             PUSH BC               
  67AF  cdc711         CALL 11C7             ; _op1set1
  67B2  c1             POP BC                
  67B3  cd6c35         CALL 356C             
  67B6  3e02           LD A,02               
L08_67B8:      ; vient de 08:67D8
  67B8  32c1c0         LD (C0C1),A           ; _OP6EXPM
  67BB  cde636         CALL 36E6             
  67BE  cf             RST 08                
  67BF  ed4bc0c0       LD BC,(C0C0)          ; _OP6
  67C3  c5             PUSH BC               
  67C4  05             DEC B                 
  67C5  cd7838         CALL 3878             
  67C8  f7             RST 30                
  67C9  c1             POP BC                
  67CA  0c             INC C                 
  67CB  cd6c35         CALL 356C             
  67CE  ed4bc0c0       LD BC,(C0C0)          ; _OP6
  67D2  78             LD A,B                
  67D3  0c             INC C                 
  67D4  b9             CP C                  
  67D5  2803           JR Z,67DA             
  67D7  3c             INC A                 
  67D8  18de           JR 67B8               

L08_67DA:      ; vient de 08:67D5
  67DA  79             LD A,C                
  67DB  c1             POP BC                
  67DC  c5             PUSH BC               
  67DD  b8             CP B                  
  67DE  20c7           JR NZ,67A7            
  67E0  cdc711         CALL 11C7             ; _op1set1
  67E3  cd1611         CALL 1116             ; _OP1TOOP5
  67E6  3e01           LD A,01               
  67E8  c1             POP BC                
L08_67E9:      ; vient de 08:6852
  67E9  c5             PUSH BC               
  67EA  32c1c0         LD (C0C1),A           ; _OP6EXPM
  67ED  3c             INC A                 
  67EE  32c0c0         LD (C0C0),A           ; _OP6
  67F1  cdb210         CALL 10B2             ; _OP5TOOP2
  67F4  cdf035         CALL 35F0             
  67F7  ef             RST 28                
  67F8  cd8e3d         CALL 3D8E             
  67FB  cd1611         CALL 1116             ; _OP1TOOP5
L08_67FE:      ; vient de 08:6819
  67FE  ed4bc0c0       LD BC,(C0C0)          ; _OP6
  6802  79             LD A,C                
  6803  90             SUB B                 
  6804  47             LD B,A                
  6805  c5             PUSH BC               
  6806  cd7838         CALL 3878             
  6809  cdb210         CALL 10B2             ; _OP5TOOP2
  680C  ef             RST 28                
  680D  c1             POP BC                
  680E  cd6c35         CALL 356C             
  6811  21c0c0         LD HL,C0C0            ; adresse de _OP6
  6814  34             INC (HL)              
  6815  c1             POP BC                
  6816  c5             PUSH BC               
  6817  78             LD A,B                
  6818  be             CP (HL)               
  6819  30e3           JR NC,67FE            
  681B  3601           LD (HL),01            
L08_681D:      ; vient de 08:684A
  681D  c1             POP BC                
  681E  c5             PUSH BC               
  681F  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  6822  3c             INC A                 
  6823  47             LD B,A                
  6824  f5             PUSH AF               
  6825  cd7838         CALL 3878             
  6828  cf             RST 08                
  6829  3ac0c0         LD A,(C0C0)           ; _OP6
  682C  c1             POP BC                
  682D  48             LD C,B                
  682E  f5             PUSH AF               
  682F  47             LD B,A                
  6830  cd7838         CALL 3878             
  6833  ef             RST 28                
  6834  cf             RST 08                
  6835  f1             POP AF                
  6836  c1             POP BC                
  6837  c5             PUSH BC               
  6838  47             LD B,A                
  6839  c5             PUSH BC               
  683A  cd7838         CALL 3878             
  683D  f7             RST 30                
  683E  c1             POP BC                
  683F  cd6c35         CALL 356C             
  6842  21c0c0         LD HL,C0C0            ; adresse de _OP6
  6845  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  6848  34             INC (HL)              
  6849  be             CP (HL)               
  684A  30d1           JR NC,681D            
  684C  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  684F  3c             INC A                 
  6850  c1             POP BC                
  6851  b8             CP B                  
  6852  2095           JR NZ,67E9            
  6854  ed43c0c0       LD (C0C0),BC          ; _OP6
  6858  11ddc4         LD DE,C4DD            
L08_685B:      ; coefficients rangés du plus haut degré au terme constant, exponentielle pour ExpR (les deux) et PwrR (terme constant) ; vient de 08:687D
  685B  d5             PUSH DE               
  685C  cde636         CALL 36E6             
  685F  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  6862  fe01           CP 01                 
  6864  3a14c4         LD A,(C414)           
  6867  2007           JR NZ,6870            
  6869  f5             PUSH AF               
  686A  fe03           CP 03                 
  686C  ccf239         CALL Z,39F2           ; _ETOX
  686F  f1             POP AF                
L08_6870:      ; vient de 08:6867
  6870  fe01           CP 01                 
  6872  ccf239         CALL Z,39F2           ; _ETOX
  6875  d1             POP DE                
  6876  cd9a11         CALL 119A             ; _MOVFROP1
  6879  21c1c0         LD HL,C0C1            ; adresse de _OP6EXPM
  687C  35             DEC (HL)              
  687D  20dc           JR NZ,685B            
  687F  c3f166         JP 66F1               

L08_6882:      ; vient de 08:669C, 08:66A2
  6882  d5             PUSH DE               
  6883  cd167d         CALL 7D16             
  6886  d1             POP DE                
L08_6887:      ; vient de 08:66C0, 08:66C9
  6887  d5             PUSH DE               
  6888  cda439         CALL 39A4             ; _FPDIV
  688B  cd9239         CALL 3992             ; _SQROOT
  688E  d1             POP DE                
  688F  cd9a11         CALL 119A             ; _MOVFROP1
  6892  cdfb7c         CALL 7CFB             
  6895  c9             RET                   

L08_6896:      ; vient de 08:66D2, 08:66E1
  6896  d5             PUSH DE               
  6897  cd9839         CALL 3998             ; _FPSQUARE
  689A  d1             POP DE                
  689B  d5             PUSH DE               
  689C  cd167d         CALL 7D16             
  689F  ef             RST 28                
  68A0  cdb210         CALL 10B2             ; _OP5TOOP2
  68A3  f7             RST 30                
  68A4  cd1216         CALL 1612             
  68A7  d1             POP DE                
  68A8  c39a11         JP 119A               ; _MOVFROP1

  68AB  eb             EX DE,HL              
  68AC  cdde46         CALL 46DE             
  68AF  eb             EX DE,HL              
  68B0  cd7835         CALL 3578             
  68B3  c9             RET                   

L08_68B4:      ; SinR (modèle 0Ch) : au moins quatre points (DIMENSION), nombre de tours inférieur à 17 (DOMAIN), puis période donnée (6B73h) ou estimation ; vient de 08:64DD
  68B4  f1             POP AF                
  68B5  d5             PUSH DE               
  68B6  210300         LD HL,0003            
  68B9  b7             OR A                  
  68BA  ed52           SBC HL,DE             
  68BC  d2bc0e         JP NC,0EBC            
  68BF  cddf10         CALL 10DF             ; _OP4TOOP1
  68C2  cd4317         CALL 1743             
  68C5  cd3e17         CALL 173E             
  68C8  cdef11         CALL 11EF             ; _OP2SET1
  68CB  2195c0         LD HL,C095            ; adresse de _OP2EXPM
  68CE  3601           LD (HL),01            
  68D0  23             INC HL                
  68D1  23             INC HL                
  68D2  3617           LD (HL),17            
  68D4  cd1910         CALL 1019             
  68D7  d29c0e         JP NC,0E9C            
  68DA  cd4022         CALL 2240             
  68DD  cd3622         CALL 2236             
  68E0  cdc946         CALL 46C9             
  68E3  cdf346         CALL 46F3             
  68E6  cdd046         CALL 46D0             
  68E9  cdec46         CALL 46EC             
  68EC  af             XOR A                 
  68ED  32dbc0         LD (C0DB),A           
  68F0  d1             POP DE                
  68F1  d5             PUSH DE               
  68F2  ed53c0c0       LD (C0C0),DE          ; _OP6
  68F6  af             XOR A                 
  68F7  37             SCF                   
  68F8  cd0239         CALL 3902             
  68FB  cdd621         CALL 21D6             
  68FE  cd4f22         CALL 224F             
  6901  3a94c0         LD A,(C094)           ; _OP2
  6904  feff           CP FF                 
  6906  c2736b         JP NZ,6B73            
  6909  cd1212         CALL 1212             ; _OP4SET0
  690C  210100         LD HL,0001            
  690F  cd4a39         CALL 394A             
  6912  cd4f23         CALL 234F             
  6915  cd8c39         CALL 398C             ; _FPSUB
  6918  cd1611         CALL 1116             ; _OP1TOOP5
  691B  cd9839         CALL 3998             ; _FPSQUARE
  691E  cdc346         CALL 46C3             
  6921  cd4f22         CALL 224F             
  6924  cd7823         CALL 2378             
  6927  cd5c17         CALL 175C             
  692A  cd0e11         CALL 110E             ; _OP1TOOP6
  692D  cd9839         CALL 3998             ; _FPSQUARE
  6930  cd4f23         CALL 234F             
  6933  f7             RST 30                
  6934  cda023         CALL 23A0             
  6937  cdd016         CALL 16D0             
  693A  cd2112         CALL 1221             ; _OP1SET0
  693D  cd4f22         CALL 224F             
  6940  cd4f22         CALL 224F             
  6943  cd4f22         CALL 224F             
  6946  cd4f22         CALL 224F             
  6949  cd4f22         CALL 224F             
  694C  cd4f22         CALL 224F             
  694F  cd4f22         CALL 224F             
  6952  cd4f22         CALL 224F             
  6955  210200         LD HL,0002            
L08_6958:      ; SinR : sommes sur les triplets d'ordonnées successives, centrées sur leur moyenne ; vient de 08:69E4
  6958  cd2117         CALL 1721             
  695B  23             INC HL                
  695C  e5             PUSH HL               
  695D  cd4a39         CALL 394A             
  6960  cdea35         CALL 35EA             
  6963  cd8c39         CALL 398C             ; _FPSUB
  6966  cdc210         CALL 10C2             ; _OP5TOOP4
  6969  21c0c0         LD HL,C0C0            ; adresse de _OP6
  696C  cd0111         CALL 1101             
  696F  cd0e11         CALL 110E             ; _OP1TOOP6
  6972  cd167d         CALL 7D16             
  6975  f7             RST 30                
  6976  cdf278         CALL 78F2             
  6979  cddf10         CALL 10DF             ; _OP4TOOP1
  697C  cd217d         CALL 7D21             
  697F  f7             RST 30                
  6980  cd0c79         CALL 790C             
  6983  cde410         CALL 10E4             ; _OP5TOOP1
  6986  cd1d7d         CALL 7D1D             
  6989  f7             RST 30                
  698A  cd0479         CALL 7904             
  698D  cddf10         CALL 10DF             ; _OP4TOOP1
  6990  cd9839         CALL 3998             ; _FPSQUARE
  6993  cd257d         CALL 7D25             
  6996  f7             RST 30                
  6997  cd0879         CALL 7908             
  699A  cde410         CALL 10E4             ; _OP5TOOP1
  699D  cd9010         CALL 1090             ; _OP4TOOP2
  69A0  ef             RST 28                
  69A1  cd1d23         CALL 231D             
  69A4  f7             RST 30                
  69A5  cde823         CALL 23E8             
  69A8  cddf10         CALL 10DF             ; _OP4TOOP1
  69AB  cdd210         CALL 10D2             ; _OP6TOOP2
  69AE  ef             RST 28                
  69AF  cd8223         CALL 2382             
  69B2  f7             RST 30                
  69B3  cdd623         CALL 23D6             
  69B6  cde410         CALL 10E4             ; _OP5TOOP1
  69B9  cd9839         CALL 3998             ; _FPSQUARE
  69BC  cd7023         CALL 2370             
  69BF  f7             RST 30                
  69C0  cdbd23         CALL 23BD             
  69C3  cde410         CALL 10E4             ; _OP5TOOP1
  69C6  cdd210         CALL 10D2             ; _OP6TOOP2
  69C9  ef             RST 28                
  69CA  cd4f23         CALL 234F             
  69CD  f7             RST 30                
  69CE  cda023         CALL 23A0             
  69D1  cdda10         CALL 10DA             ; _OP6TOOP1
  69D4  cd9839         CALL 3998             ; _FPSQUARE
  69D7  cdde35         CALL 35DE             
  69DA  f7             RST 30                
  69DB  cd2039         CALL 3920             
  69DE  e1             POP HL                
  69DF  d1             POP DE                
  69E0  d5             PUSH DE               
  69E1  cd0701         CALL 0107             
  69E4  c25869         JP NZ,6958            
  69E7  210403         LD HL,0304            
  69EA  22c0c0         LD (C0C0),HL          ; _OP6
  69ED  cd451f         CALL 1F45             
  69F0  eb             EX DE,HL              
  69F1  78             LD A,B                
  69F2  cdfa46         CALL 46FA             
  69F5  e1             POP HL                
  69F6  e5             PUSH HL               
  69F7  2b             DEC HL                
  69F8  2b             DEC HL                
  69F9  cdd417         CALL 17D4             
  69FC  cdde46         CALL 46DE             
  69FF  cde07c         CALL 7CE0             
  6A02  cd2047         CALL 4720             ; _SET_ABS_DEST_ADDR
  6A05  2194c0         LD HL,C094            ; adresse de _OP2
  6A08  af             XOR A                 
  6A09  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6A0C  cdb546         CALL 46B5             ; _ABS_MOV10B
  6A0F  2adfc9         LD HL,(C9DF)          
  6A12  3e01           LD A,01               
  6A14  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6A17  af             XOR A                 
  6A18  211e00         LD HL,001E            
  6A1B  cdb946         CALL 46B9             
  6A1E  cd8b45         CALL 458B             
  6A21  f5             PUSH AF               
  6A22  e5             PUSH HL               
  6A23  2adfc9         LD HL,(C9DF)          
  6A26  3e01           LD A,01               
  6A28  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6A2B  cdb546         CALL 46B5             ; _ABS_MOV10B
  6A2E  e1             POP HL                
  6A2F  f1             POP AF                
  6A30  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6A33  af             XOR A                 
  6A34  211e00         LD HL,001E            
  6A37  cdb946         CALL 46B9             
  6A3A  cd8b45         CALL 458B             
  6A3D  f5             PUSH AF               
  6A3E  e5             PUSH HL               
  6A3F  cdfb7c         CALL 7CFB             
  6A42  cdae46         CALL 46AE             ; _ABS_MOVFROP1
  6A45  cd2523         CALL 2325             
  6A48  cdae46         CALL 46AE             ; _ABS_MOVFROP1
  6A4B  e1             POP HL                
  6A4C  f1             POP AF                
  6A4D  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6A50  cdb546         CALL 46B5             ; _ABS_MOV10B
  6A53  cdb546         CALL 46B5             ; _ABS_MOV10B
  6A56  2adfc9         LD HL,(C9DF)          
  6A59  228dd2         LD (D28D),HL          
  6A5C  cd4022         CALL 2240             
  6A5F  cdc946         CALL 46C9             
  6A62  cd0147         CALL 4701             
  6A65  cdde46         CALL 46DE             
  6A68  cdec46         CALL 46EC             
  6A6B  af             XOR A                 
  6A6C  cd9635         CALL 3596             
  6A6F  cd2112         CALL 1221             ; _OP1SET0
  6A72  cd4f22         CALL 224F             
  6A75  cd4f22         CALL 224F             
  6A78  cd4f22         CALL 224F             
  6A7B  cd4f22         CALL 224F             
  6A7E  010403         LD BC,0304            
  6A81  cd7838         CALL 3878             
  6A84  21e77c         LD HL,7CE7            
  6A87  cd9411         CALL 1194             ; _MOV10TOOP2
  6A8A  ef             RST 28                
  6A8B  cd7e10         CALL 107E             ; _OP1TOOP4
  6A8E  010402         LD BC,0204            
  6A91  cd7838         CALL 3878             
  6A94  cdf839         CALL 39F8             ; _FPRECIP
  6A97  cf             RST 08                
  6A98  cdc711         CALL 11C7             ; _op1set1
  6A9B  cd8c39         CALL 398C             ; _FPSUB
  6A9E  cd9010         CALL 1090             ; _OP4TOOP2
  6AA1  ef             RST 28                
  6AA2  cd4f22         CALL 224F             
  6AA5  cd6014         CALL 1460             
  6AA8  2806           JR Z,6AB0             
  6AAA  cd6516         CALL 1665             
  6AAD  d2980e         JP NC,0E98            
L08_6AB0:      ; vient de 08:6AA8
  6AB0  010303         LD BC,0303            
  6AB3  cd7838         CALL 3878             
  6AB6  cd6014         CALL 1460             
  6AB9  ca980e         JP Z,0E98             
  6ABC  cdf522         CALL 22F5             
  6ABF  d7             RST 10                
  6AC0  cbfe           SET 7,(HL)            
  6AC2  cdfb7c         CALL 7CFB             
  6AC5  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  6AC8  110a00         LD DE,000A            
  6ACB  b7             OR A                  
  6ACC  ed52           SBC HL,DE             
  6ACE  228ac0         LD (C08A),HL          ; _OP1EXPM
  6AD1  dc2112         CALL C,1221           ; _OP1SET0
  6AD4  cd0479         CALL 7904             
  6AD7  cdd746         CALL 46D7             
  6ADA  cde07c         CALL 7CE0             
  6ADD  cd9f46         CALL 469F             ; _ABS_MOV10TOOP1
  6AE0  cd1611         CALL 1116             ; _OP1TOOP5
  6AE3  cd0e11         CALL 110E             ; _OP1TOOP6
  6AE6  210100         LD HL,0001            
L08_6AE9:      ; vient de 08:6B16
  6AE9  cd2117         CALL 1721             
  6AEC  d1             POP DE                
  6AED  d5             PUSH DE               
  6AEE  cd0701         CALL 0107             
  6AF1  2825           JR Z,6B18             
  6AF3  23             INC HL                
  6AF4  e5             PUSH HL               
  6AF5  2aaac0         LD HL,(C0AA)          ; _OP4
  6AF8  cda246         CALL 46A2             ; _ABS_MOV10TOOP1_noset
  6AFB  cdaa10         CALL 10AA             ; _OP1TOOP3
  6AFE  cdb210         CALL 10B2             ; _OP5TOOP2
  6B01  f7             RST 30                
  6B02  cd1611         CALL 1116             ; _OP1TOOP5
  6B05  cde910         CALL 10E9             ; _OP3TOOP1
  6B08  e1             POP HL                
  6B09  e5             PUSH HL               
  6B0A  cdd417         CALL 17D4             
  6B0D  ef             RST 28                
  6B0E  cdd210         CALL 10D2             ; _OP6TOOP2
  6B11  f7             RST 30                
  6B12  cd0e11         CALL 110E             ; _OP1TOOP6
  6B15  e1             POP HL                
  6B16  18d1           JR 6AE9               

L08_6B18:      ; vient de 08:6AF1
  6B18  23             INC HL                
  6B19  cdd417         CALL 17D4             
  6B1C  cdda10         CALL 10DA             ; _OP6TOOP1
  6B1F  cda439         CALL 39A4             ; _FPDIV
  6B22  cd6117         CALL 1761             
  6B25  cdb210         CALL 10B2             ; _OP5TOOP2
  6B28  cd8c39         CALL 398C             ; _FPSUB
  6B2B  cd1c12         CALL 121C             ; _OP2SET0
  6B2E  3e60           LD A,60               
  6B30  3297c0         LD (C097),A           ; _OP2M
  6B33  ef             RST 28                
  6B34  cd4f22         CALL 224F             
  6B37  cd0e7d         CALL 7D0E             
  6B3A  cde823         CALL 23E8             
  6B3D  cd7823         CALL 2378             
  6B40  cdbc39         CALL 39BC             
  6B43  cdd621         CALL 21D6             
  6B46  cda439         CALL 39A4             ; _FPDIV
  6B49  cda023         CALL 23A0             
  6B4C  e1             POP HL                
  6B4D  e5             PUSH HL               
  6B4E  cdd417         CALL 17D4             
  6B51  cd7d11         CALL 117D             ; _OP2TOOP3
  6B54  cd1e11         CALL 111E             ; _OP2TOOP1
  6B57  cdb639         CALL 39B6             ; _MINUS1
  6B5A  cda210         CALL 10A2             ; _OP3TOOP2
  6B5D  ef             RST 28                
  6B5E  cdd621         CALL 21D6             
  6B61  ef             RST 28                
  6B62  cda023         CALL 23A0             
  6B65  cdd746         CALL 46D7             
  6B68  cd146f         CALL 6F14             
  6B6B  cde546         CALL 46E5             
  6B6E  cdec46         CALL 46EC             
  6B71  186e           JR 6BE1               

L08_6B73:      ; SinR avec période : seuil d'arrêt, puis b = 2π / période (constante 2π en 1556h) ; vient de 08:6906
  6B73  cd1e11         CALL 111E             ; _OP2TOOP1
  6B76  cd4317         CALL 1743             
  6B79  cd4f22         CALL 224F             
  6B7C  cd1212         CALL 1212             ; _OP4SET0
  6B7F  210000         LD HL,0000            
L08_6B82:      ; vient de 08:6B9D
  6B82  23             INC HL                
  6B83  e5             PUSH HL               
  6B84  cd4a39         CALL 394A             
  6B87  cd7023         CALL 2370             
  6B8A  cd8c39         CALL 398C             ; _FPSUB
  6B8D  cd9839         CALL 3998             ; _FPSQUARE
  6B90  cd9010         CALL 1090             ; _OP4TOOP2
  6B93  f7             RST 30                
  6B94  cd7e10         CALL 107E             ; _OP1TOOP4
  6B97  e1             POP HL                
  6B98  d1             POP DE                
  6B99  d5             PUSH DE               
  6B9A  cd0701         CALL 0107             
  6B9D  20e3           JR NZ,6B82            
  6B9F  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  6BA2  110a00         LD DE,000A            
  6BA5  b7             OR A                  
  6BA6  ed52           SBC HL,DE             
  6BA8  228ac0         LD (C08A),HL          ; _OP1EXPM
  6BAB  dc2112         CALL C,1221           ; _OP1SET0
  6BAE  cdd621         CALL 21D6             
  6BB1  cd4f22         CALL 224F             
  6BB4  cd2112         CALL 1221             ; _OP1SET0
  6BB7  cd4f22         CALL 224F             
  6BBA  cd4f22         CALL 224F             
  6BBD  cd4f22         CALL 224F             
  6BC0  cd2f23         CALL 232F             
  6BC3  cd4f22         CALL 224F             
  6BC6  cd4f22         CALL 224F             
  6BC9  cd2112         CALL 1221             ; _OP1SET0
  6BCC  118cc0         LD DE,C08C            ; adresse de _OP1M
  6BCF  215615         LD HL,1556            
  6BD2  cd2c11         CALL 112C             ; _MOV7B
  6BD5  cda439         CALL 39A4             ; _FPDIV
  6BD8  cda023         CALL 23A0             
  6BDB  cdd746         CALL 46D7             
  6BDE  cd146f         CALL 6F14             
L08_6BE1:      ; SinR : début des tours de Gauss-Newton sur P, Q, d et b (système 4 × 5) ; vient de 08:6B71
  6BE1  fdcb13f6       SET 6,(IY+19)         
  6BE5  210504         LD HL,0405            
  6BE8  cd451f         CALL 1F45             
  6BEB  eb             EX DE,HL              
  6BEC  78             LD A,B                
  6BED  cdfa46         CALL 46FA             
  6BF0  cddf10         CALL 10DF             ; _OP4TOOP1
  6BF3  cd0879         CALL 7908             
  6BF6  cdd016         CALL 16D0             
  6BF9  cd2112         CALL 1221             ; _OP1SET0
  6BFC  0611           LD B,11               
L08_6BFE:      ; vient de 08:6C03
  6BFE  c5             PUSH BC               
  6BFF  cd4f22         CALL 224F             
  6C02  c1             POP BC                
  6C03  10f9           DJNZ 6BFE             
L08_6C05:      ; SinR : début d'un tour ; vient de 08:6E68
  6C05  cd2117         CALL 1721             
  6C08  cd2112         CALL 1221             ; _OP1SET0
  6C0B  0611           LD B,11               
  6C0D  cd1b22         CALL 221B             
  6C10  eb             EX DE,HL              
L08_6C11:      ; vient de 08:6C16
  6C11  c5             PUSH BC               
  6C12  cd9a11         CALL 119A             ; _MOVFROP1
  6C15  c1             POP BC                
  6C16  10f9           DJNZ 6C11             
  6C18  210000         LD HL,0000            
L08_6C1B:      ; SinR : contribution d'un point au système ; vient de 08:6CDA
  6C1B  cd2117         CALL 1721             
  6C1E  23             INC HL                
  6C1F  e5             PUSH HL               
  6C20  cd4a36         CALL 364A             
  6C23  cd4f22         CALL 224F             
  6C26  cdde35         CALL 35DE             
  6C29  ef             RST 28                
  6C2A  cdaa39         CALL 39AA             
  6C2D  cdfd78         CALL 78FD             
  6C30  cde823         CALL 23E8             
  6C33  cdd835         CALL 35D8             
  6C36  ef             RST 28                
  6C37  cd7e10         CALL 107E             ; _OP1TOOP4
  6C3A  cd2f23         CALL 232F             
  6C3D  cdd235         CALL 35D2             
  6C40  ef             RST 28                
  6C41  cd9010         CALL 1090             ; _OP4TOOP2
  6C44  cd8c39         CALL 398C             ; _FPSUB
  6C47  cdd621         CALL 21D6             
  6C4A  ef             RST 28                
  6C4B  cdbd23         CALL 23BD             
  6C4E  cdbc2d         CALL 2DBC             
  6C51  cd1d23         CALL 231D             
  6C54  ef             RST 28                
  6C55  cd7e10         CALL 107E             ; _OP1TOOP4
  6C58  cdd235         CALL 35D2             
  6C5B  cd8723         CALL 2387             
  6C5E  ef             RST 28                
  6C5F  cd9010         CALL 1090             ; _OP4TOOP2
  6C62  f7             RST 30                
  6C63  cdea35         CALL 35EA             
  6C66  f7             RST 30                
  6C67  e1             POP HL                
  6C68  e5             PUSH HL               
  6C69  cd4436         CALL 3644             
  6C6C  cd8c39         CALL 398C             ; _FPSUB
  6C6F  cda023         CALL 23A0             
  6C72  cd1b22         CALL 221B             
  6C75  e5             PUSH HL               
  6C76  cd2523         CALL 2325             
  6C79  cdb96e         CALL 6EB9             
  6C7C  cd8723         CALL 2387             
  6C7F  cdb96e         CALL 6EB9             
  6C82  cd2523         CALL 2325             
  6C85  cdbd6e         CALL 6EBD             
  6C88  cd7823         CALL 2378             
  6C8B  cdb96e         CALL 6EB9             
  6C8E  cd5423         CALL 2354             
  6C91  cdb96e         CALL 6EB9             
  6C94  cd8723         CALL 2387             
  6C97  cd9839         CALL 3998             ; _FPSQUARE
  6C9A  cdbd6e         CALL 6EBD             
  6C9D  cd8723         CALL 2387             
  6CA0  cdbd6e         CALL 6EBD             
  6CA3  cd8723         CALL 2387             
  6CA6  cd7023         CALL 2370             
  6CA9  cdbc6e         CALL 6EBC             
  6CAC  cd8723         CALL 2387             
  6CAF  cd4f23         CALL 234F             
  6CB2  cdbc6e         CALL 6EBC             
  6CB5  cd7823         CALL 2378             
  6CB8  cdbd6e         CALL 6EBD             
  6CBB  cd5423         CALL 2354             
  6CBE  cdbd6e         CALL 6EBD             
  6CC1  cd7823         CALL 2378             
  6CC4  cd9839         CALL 3998             ; _FPSQUARE
  6CC7  cdbd6e         CALL 6EBD             
  6CCA  cd7823         CALL 2378             
  6CCD  cd4f23         CALL 234F             
  6CD0  cdbc6e         CALL 6EBC             
  6CD3  d1             POP DE                
  6CD4  e1             POP HL                
  6CD5  d1             POP DE                
  6CD6  d5             PUSH DE               
  6CD7  cd0701         CALL 0107             
  6CDA  c21b6c         JP NZ,6C1B            
  6CDD  cdde46         CALL 46DE             
  6CE0  cde07c         CALL 7CE0             
  6CE3  cd2047         CALL 4720             ; _SET_ABS_DEST_ADDR
  6CE6  2adfc9         LD HL,(C9DF)          
  6CE9  3e01           LD A,01               
  6CEB  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6CEE  af             XOR A                 
  6CEF  213200         LD HL,0032            
  6CF2  cdb946         CALL 46B9             
  6CF5  cd8b45         CALL 458B             
  6CF8  f5             PUSH AF               
  6CF9  e5             PUSH HL               
  6CFA  cd1b22         CALL 221B             
  6CFD  cd8d11         CALL 118D             ; _MOV10TOOP1
  6D00  cbbc           RES 7,H               
  6D02  3e01           LD A,01               
  6D04  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6D07  cdb546         CALL 46B5             ; _ABS_MOV10B
  6D0A  cd8b45         CALL 458B             
  6D0D  329fc0         LD (C09F),A           ; _OP3
  6D10  22a0c0         LD (C0A0),HL          ; _OP3EXPM
  6D13  e1             POP HL                
  6D14  f1             POP AF                
  6D15  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6D18  212800         LD HL,0028            
  6D1B  af             XOR A                 
  6D1C  cdb946         CALL 46B9             
  6D1F  cd8b45         CALL 458B             
  6D22  f5             PUSH AF               
  6D23  e5             PUSH HL               
  6D24  3a9fc0         LD A,(C09F)           ; _OP3
  6D27  2aa0c0         LD HL,(C0A0)          ; _OP3EXPM
  6D2A  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6D2D  cdb546         CALL 46B5             ; _ABS_MOV10B
  6D30  cd8b45         CALL 458B             
  6D33  329fc0         LD (C09F),A           ; _OP3
  6D36  22a0c0         LD (C0A0),HL          ; _OP3EXPM
  6D39  cd127d         CALL 7D12             
  6D3C  cdae46         CALL 46AE             ; _ABS_MOVFROP1
  6D3F  c1             POP BC                
  6D40  d1             POP DE                
  6D41  e1             POP HL                
  6D42  e5             PUSH HL               
  6D43  d5             PUSH DE               
  6D44  c5             PUSH BC               
  6D45  cdd417         CALL 17D4             
  6D48  2194c0         LD HL,C094            ; adresse de _OP2
  6D4B  af             XOR A                 
  6D4C  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6D4F  cdb546         CALL 46B5             ; _ABS_MOV10B
  6D52  e1             POP HL                
  6D53  f1             POP AF                
  6D54  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6D57  cdb546         CALL 46B5             ; _ABS_MOV10B
  6D5A  cdb546         CALL 46B5             ; _ABS_MOV10B
  6D5D  cd8b45         CALL 458B             
  6D60  f5             PUSH AF               
  6D61  e5             PUSH HL               
  6D62  3a9fc0         LD A,(C09F)           ; _OP3
  6D65  2aa0c0         LD HL,(C0A0)          ; _OP3EXPM
  6D68  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6D6B  cdb546         CALL 46B5             ; _ABS_MOV10B
  6D6E  cd0a7d         CALL 7D0A             
  6D71  cdae46         CALL 46AE             ; _ABS_MOVFROP1
  6D74  cd067d         CALL 7D06             
  6D77  cdae46         CALL 46AE             ; _ABS_MOVFROP1
  6D7A  e1             POP HL                
  6D7B  f1             POP AF                
  6D7C  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6D7F  cdb546         CALL 46B5             ; _ABS_MOV10B
  6D82  cdb546         CALL 46B5             ; _ABS_MOV10B
  6D85  cdc946         CALL 46C9             
  6D88  cd0147         CALL 4701             
  6D8B  cdde46         CALL 46DE             
  6D8E  cdec46         CALL 46EC             
  6D91  010501         LD BC,0105            
  6D94  cd7838         CALL 3878             
  6D97  cde823         CALL 23E8             
  6D9A  010502         LD BC,0205            
  6D9D  cd7838         CALL 3878             
  6DA0  cdd623         CALL 23D6             
  6DA3  010503         LD BC,0305            
  6DA6  cd7838         CALL 3878             
  6DA9  cdbd23         CALL 23BD             
  6DAC  010504         LD BC,0405            
  6DAF  cd7838         CALL 3878             
  6DB2  cda023         CALL 23A0             
  6DB5  210504         LD HL,0405            
  6DB8  22c0c0         LD (C0C0),HL          ; _OP6
  6DBB  af             XOR A                 
  6DBC  cd9635         CALL 3596             
  6DBF  010404         LD BC,0404            
  6DC2  cd7838         CALL 3878             
  6DC5  cd6014         CALL 1460             
  6DC8  2007           JR NZ,6DD1            
  6DCA  fdcb1376       BIT 6,(IY+19)         
  6DCE  ca6b6e         JP Z,6E6B             
L08_6DD1:      ; SinR : corrections ajoutées aux paramètres, baisse attendue comparée au seuil ; vient de 08:6DC8
  6DD1  cdd835         CALL 35D8             
  6DD4  010501         LD BC,0105            
  6DD7  cd7838         CALL 3878             
  6DDA  cd5c17         CALL 175C             
  6DDD  cd742d         CALL 2D74             
  6DE0  cdd235         CALL 35D2             
  6DE3  010502         LD BC,0205            
  6DE6  cd7838         CALL 3878             
  6DE9  cd5c17         CALL 175C             
  6DEC  cd922d         CALL 2D92             
  6DEF  cdea35         CALL 35EA             
  6DF2  010503         LD BC,0305            
  6DF5  cd7838         CALL 3878             
  6DF8  cd5c17         CALL 175C             
  6DFB  cd682d         CALL 2D68             
  6DFE  cdde35         CALL 35DE             
  6E01  010504         LD BC,0405            
  6E04  cd7838         CALL 3878             
  6E07  cd5c17         CALL 175C             
  6E0A  cd2039         CALL 3920             
  6E0D  010501         LD BC,0105            
  6E10  cd7838         CALL 3878             
  6E13  cd1d23         CALL 231D             
  6E16  ef             RST 28                
  6E17  cd7e10         CALL 107E             ; _OP1TOOP4
  6E1A  010502         LD BC,0205            
  6E1D  cd7838         CALL 3878             
  6E20  cd8223         CALL 2382             
  6E23  ef             RST 28                
  6E24  cd9010         CALL 1090             ; _OP4TOOP2
  6E27  f7             RST 30                
  6E28  cd7e10         CALL 107E             ; _OP1TOOP4
  6E2B  010503         LD BC,0305            
  6E2E  cd7838         CALL 3878             
  6E31  cd7023         CALL 2370             
  6E34  ef             RST 28                
  6E35  cd9010         CALL 1090             ; _OP4TOOP2
  6E38  f7             RST 30                
  6E39  cd7e10         CALL 107E             ; _OP1TOOP4
  6E3C  010504         LD BC,0405            
  6E3F  cd7838         CALL 3878             
  6E42  cd4f23         CALL 234F             
  6E45  ef             RST 28                
  6E46  cd9010         CALL 1090             ; _OP4TOOP2
  6E49  f7             RST 30                
  6E4A  cd8c2d         CALL 2D8C             
  6E4D  cd1910         CALL 1019             
  6E50  3819           JR C,6E6B             
  6E52  fdcb13b6       RES 6,(IY+19)         
  6E56  cde546         CALL 46E5             
  6E59  cdec46         CALL 46EC             
  6E5C  cdb02d         CALL 2DB0             
  6E5F  cdb639         CALL 39B6             ; _MINUS1
  6E62  cd6e2d         CALL 2D6E             
  6E65  cd6014         CALL 1460             
  6E68  c2056c         JP NZ,6C05            
L08_6E6B:      ; SinR : a = racine de P² + Q², c = angle du point (P, Q), rangement de a à d ; vient de 08:6DCE, 08:6E50
  6E6B  2adfc9         LD HL,(C9DF)          
  6E6E  228dd2         LD (D28D),HL          
  6E71  cd2f23         CALL 232F             
  6E74  d7             RST 10                
  6E75  cbfe           SET 7,(HL)            
  6E77  e1             POP HL                
  6E78  cd2523         CALL 2325             
  6E7B  cd9839         CALL 3998             ; _FPSQUARE
  6E7E  cd7e10         CALL 107E             ; _OP1TOOP4
  6E81  cd8723         CALL 2387             
  6E84  cd9839         CALL 3998             ; _FPSQUARE
  6E87  cd9010         CALL 1090             ; _OP4TOOP2
  6E8A  f7             RST 30                
  6E8B  cd9239         CALL 3992             ; _SQROOT
  6E8E  3e14           LD A,14               
  6E90  cd297d         CALL 7D29             
  6E93  cd5423         CALL 2354             
  6E96  3e15           LD A,15               
  6E98  cd297d         CALL 7D29             
  6E9B  cd7823         CALL 2378             
  6E9E  3e17           LD A,17               
  6EA0  cd297d         CALL 7D29             
  6EA3  cd2523         CALL 2325             
  6EA6  cd8223         CALL 2382             
  6EA9  1600           LD D,00               
  6EAB  cdce39         CALL 39CE             
  6EAE  3e16           LD A,16               
  6EB0  cd297d         CALL 7D29             
  6EB3  115000         LD DE,0050            
  6EB6  c30222         JP 2202               

L08_6EB9:      ; SinR : produit ajouté à une case du système ; vient de 08:6C79, 08:6C7F, 08:6C8B, 08:6C91
  6EB9  cd1d23         CALL 231D             
L08_6EBC:      ; vient de 08:6CA9, 08:6CB2, 08:6CD0
  6EBC  ef             RST 28                
L08_6EBD:      ; 6 références
  6EBD  c1             POP BC                
  6EBE  e1             POP HL                
  6EBF  c5             PUSH BC               
  6EC0  e5             PUSH HL               
  6EC1  cd1a30         CALL 301A             
  6EC4  d1             POP DE                
  6EC5  cd9a11         CALL 119A             ; _MOVFROP1
  6EC8  e1             POP HL                
  6EC9  d5             PUSH DE               
  6ECA  e9             JP (HL)               

  6ECB  2115c4         LD HL,C415            
  6ECE  e7             RST 20                
  6ECF  c9             RET                   

L08_6ED0:      ; ln x si le bit 1 du modèle est mis (LnR, PwrR), ln y si le bit 0 l'est (ExpR, PwrR) ; vient de 08:657B, 08:65CD, 08:65F4, 08:65FF
  6ED0  3a14c4         LD A,(C414)           
  6ED3  fe04           CP 04                 
  6ED5  d0             RET NC                
  6ED6  a0             AND B                 
  6ED7  c8             RET Z                 
L08_6ED8:      ; vient de 08:74C6, 08:74D0, 08:7581
  6ED8  cdda39         CALL 39DA             ; _LNX
  6EDB  c39916         JP 1699               

L08_6EDE:      ; vient de 08:7734, 08:7A27
  6EDE  ed4bc0c0       LD BC,(C0C0)          ; _OP6
L08_6EE2:      ; vient de 08:7972
  6EE2  cd2860         CALL 6028             
L08_6EE5:      ; 6 références
  6EE5  e5             PUSH HL               
  6EE6  cdc711         CALL 11C7             ; _op1set1
  6EE9  cd026f         CALL 6F02             
  6EEC  e1             POP HL                
  6EED  c8             RET Z                 
  6EEE  eb             EX DE,HL              
  6EEF  cde546         CALL 46E5             
  6EF2  eb             EX DE,HL              
  6EF3  cd9c38         CALL 389C             
  6EF6  c33217         JP 1732               

L08_6EF9:      ; vient de 08:65B2, 08:65E2, 08:6606, 08:763A
  6EF9  cf             RST 08                
  6EFA  2ac0c0         LD HL,(C0C0)          ; _OP6
  6EFD  cde56e         CALL 6EE5             
  6F00  ef             RST 28                
  6F01  c9             RET                   

L08_6F02:      ; vient de 08:648D, 08:6EE9
  6F02  3ae4c0         LD A,(C0E4)           
  6F05  b7             OR A                  
  6F06  c9             RET                   

L08_6F07:      ; vient de 08:6F1B, 08:7BBA, 08:7C39
  6F07  cdc946         CALL 46C9             
  6F0A  f5             PUSH AF               
  6F0B  e5             PUSH HL               
  6F0C  cdd046         CALL 46D0             
  6F0F  cdec46         CALL 46EC             
  6F12  e1             POP HL                
  6F13  f1             POP AF                
L08_6F14:      ; range A et HL, trois octets, en C0DBh ; 6 références
  6F14  32dbc0         LD (C0DB),A           
  6F17  22dcc0         LD (C0DC),HL          
  6F1A  c9             RET                   

L08_6F1B:      ; vient de 08:66EE
  6F1B  cd076f         CALL 6F07             
  6F1E  cd2a6f         CALL 6F2A             
  6F21  3e08           LD A,08               
  6F23  cd297d         CALL 7D29             
  6F26  3e09           LD A,09               
  6F28  1859           JR 6F83               

L08_6F2A:      ; vient de 08:6F1E, 08:6F79
  6F2A  cdc946         CALL 46C9             
  6F2D  cdae45         CALL 45AE             
  6F30  ed53c0c0       LD (C0C0),DE          ; _OP6
  6F34  37             SCF                   
  6F35  f5             PUSH AF               
L08_6F36:      ; vient de 08:6F73
  6F36  2ac0c0         LD HL,(C0C0)          ; _OP6
  6F39  cde56e         CALL 6EE5             
  6F3C  cd6014         CALL 1460             
  6F3F  2829           JR Z,6F6A             
  6F41  cdc236         CALL 36C2             
  6F44  f1             POP AF                
  6F45  300a           JR NC,6F51            
  6F47  af             XOR A                 
  6F48  f5             PUSH AF               
  6F49  cd7e10         CALL 107E             ; _OP1TOOP4
  6F4C  cd1611         CALL 1116             ; _OP1TOOP5
  6F4F  1819           JR 6F6A               

L08_6F51:      ; vient de 08:6F45
  6F51  f5             PUSH AF               
  6F52  cdaa10         CALL 10AA             ; _OP1TOOP3
  6F55  cd9010         CALL 1090             ; _OP4TOOP2
  6F58  cd1910         CALL 1019             
  6F5B  dc7510         CALL C,1075           ; _OP3TOOP4
  6F5E  cda210         CALL 10A2             ; _OP3TOOP2
  6F61  cde410         CALL 10E4             ; _OP5TOOP1
  6F64  cd1910         CALL 1019             
  6F67  dcf610         CALL C,10F6           ; _OP3TOOP5
L08_6F6A:      ; vient de 08:6F3F, 08:6F4F
  6F6A  2ac0c0         LD HL,(C0C0)          ; _OP6
  6F6D  2b             DEC HL                
  6F6E  22c0c0         LD (C0C0),HL          ; _OP6
  6F71  7c             LD A,H                
  6F72  b5             OR L                  
  6F73  20c1           JR NZ,6F36            
  6F75  f1             POP AF                
  6F76  c3df10         JP 10DF               ; _OP4TOOP1

L08_6F79:      ; vient de 08:66EB
  6F79  cd2a6f         CALL 6F2A             
  6F7C  3e06           LD A,06               
  6F7E  cd297d         CALL 7D29             
  6F81  3e07           LD A,07               
L08_6F83:      ; vient de 08:6F28
  6F83  cde410         CALL 10E4             ; _OP5TOOP1
  6F86  cd297d         CALL 7D29             
  6F89  c9             RET                   

L08_6F8A:      ; LgstR : Levenberg-Marquardt sur a, b, c, d ; tolMet à 0 ; LgstR (modèle 0Bh) : tolMet à 0, puis calcul en boucle ; vient de 08:64C6
  6F8A  cd2112         CALL 1221             ; _OP1SET0
  6F8D  3e1f           LD A,1F               
  6F8F  cd297d         CALL 7D29             
  6F92  cddf10         CALL 10DF             ; _OP4TOOP1
  6F95  cd7014         CALL 1470             
  6F98  c29c0e         JP NZ,0E9C            
  6F9B  df             RST 18                
  6F9C  cd2112         CALL 1221             ; _OP1SET0
  6F9F  df             RST 18                
  6FA0  df             RST 18                
  6FA1  21b5c0         LD HL,C0B5            ; adresse de _OP5
  6FA4  cd2412         CALL 1224             
  6FA7  21c0c0         LD HL,C0C0            ; adresse de _OP6
  6FAA  cd3912         CALL 1239             
  6FAD  cdc946         CALL 46C9             
  6FB0  cdae45         CALL 45AE             
  6FB3  eb             EX DE,HL              
L08_6FB4:      ; LgstR : bornes des abscisses et somme des fréquences (points de fréquence nulle ignorés) ; vient de 08:7007
  6FB4  cd2117         CALL 1721             
  6FB7  e5             PUSH HL               
  6FB8  cde56e         CALL 6EE5             
  6FBB  cd6014         CALL 1460             
  6FBE  2843           JR Z,7003             
  6FC0  cdb210         CALL 10B2             ; _OP5TOOP2
  6FC3  f7             RST 30                
  6FC4  cd1611         CALL 1116             ; _OP1TOOP5
  6FC7  e1             POP HL                
  6FC8  e5             PUSH HL               
  6FC9  cd4a39         CALL 394A             
  6FCC  2ac0c0         LD HL,(C0C0)          ; _OP6
  6FCF  7c             LD A,H                
  6FD0  b5             OR L                  
  6FD1  280a           JR Z,6FDD             
  6FD3  cd7023         CALL 2370             
  6FD6  cd1910         CALL 1019             
  6FD9  280a           JR Z,6FE5             
  6FDB  3808           JR C,6FE5             
L08_6FDD:      ; vient de 08:6FD1
  6FDD  cdbd23         CALL 23BD             
  6FE0  e1             POP HL                
  6FE1  e5             PUSH HL               
  6FE2  22c2c0         LD (C0C2),HL          ; _OP6EXPL
L08_6FE5:      ; vient de 08:6FD9, 08:6FDB
  6FE5  2ac0c0         LD HL,(C0C0)          ; _OP6
  6FE8  7c             LD A,H                
  6FE9  b5             OR L                  
  6FEA  2808           JR Z,6FF4             
  6FEC  cd4f23         CALL 234F             
  6FEF  cd1910         CALL 1019             
  6FF2  3008           JR NC,6FFC            
L08_6FF4:      ; vient de 08:6FEA
  6FF4  cda023         CALL 23A0             
  6FF7  e1             POP HL                
  6FF8  e5             PUSH HL               
  6FF9  22c4c0         LD (C0C4),HL          ; _OP6+4
L08_6FFC:      ; vient de 08:6FF2
  6FFC  2ac0c0         LD HL,(C0C0)          ; _OP6
  6FFF  23             INC HL                
  7000  22c0c0         LD (C0C0),HL          ; _OP6
L08_7003:      ; vient de 08:6FBE
  7003  e1             POP HL                
  7004  2b             DEC HL                
  7005  7c             LD A,H                
  7006  b5             OR L                  
  7007  20ab           JR NZ,6FB4            
  7009  2ac0c0         LD HL,(C0C0)          ; _OP6
  700C  110400         LD DE,0004            
  700F  b7             OR A                  
  7010  ed52           SBC HL,DE             
  7012  daed0e         JP C,0EED             
  7015  cd7523         CALL 2375             
  7018  f7             RST 30                
  7019  cd9e39         CALL 399E             ; _TIMESPT5
  701C  df             RST 18                
  701D  2ac4c0         LD HL,(C0C4)          ; _OP6+4
  7020  cd4a36         CALL 364A             
  7023  df             RST 18                
  7024  cf             RST 08                
  7025  2ac2c0         LD HL,(C0C2)          ; _OP6EXPL
  7028  cd4a36         CALL 364A             
  702B  df             RST 18                
  702C  cd8c39         CALL 398C             ; _FPSUB
  702F  cd7e10         CALL 107E             ; _OP1TOOP4
  7032  cd7523         CALL 2375             
  7035  f7             RST 30                
  7036  cd9e39         CALL 399E             ; _TIMESPT5
  7039  cdbd23         CALL 23BD             
  703C  cd2112         CALL 1221             ; _OP1SET0
  703F  cda023         CALL 23A0             
  7042  cd2f23         CALL 232F             
  7045  cd1d23         CALL 231D             
  7048  cd8c39         CALL 398C             ; _FPSUB
  704B  cf             RST 08                
  704C  cdcc11         CALL 11CC             ; _OP1SET4
  704F  3aaac0         LD A,(C0AA)           ; _OP4
  7052  3289c0         LD (C089),A           ; _OP1
  7055  cda439         CALL 39A4             ; _FPDIV
  7058  df             RST 18                
  7059  cddf10         CALL 10DF             ; _OP4TOOP1
  705C  cdea15         CALL 15EA             
  705F  cd9e39         CALL 399E             ; _TIMESPT5
  7062  df             RST 18                
  7063  cd9839         CALL 3998             ; _FPSQUARE
  7066  cdb210         CALL 10B2             ; _OP5TOOP2
  7069  ef             RST 28                
  706A  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  706D  111400         LD DE,0014            
  7070  b7             OR A                  
  7071  ed52           SBC HL,DE             
  7073  228ac0         LD (C08A),HL          ; _OP1EXPM
  7076  cdf278         CALL 78F2             
  7079  cde410         CALL 10E4             ; _OP5TOOP1
  707C  3e00           LD A,00               
  707E  cd297d         CALL 7D29             
  7081  cd2523         CALL 2325             
  7084  df             RST 18                
  7085  cd2523         CALL 2325             
  7088  df             RST 18                
  7089  cd2523         CALL 2325             
  708C  df             RST 18                
  708D  cd2523         CALL 2325             
  7090  df             RST 18                
  7091  cdd016         CALL 16D0             
  7094  cd2112         CALL 1221             ; _OP1SET0
  7097  df             RST 18                
  7098  cd7672         CALL 7276             
  709B  cda023         CALL 23A0             
  709E  cdc711         CALL 11C7             ; _op1set1
  70A1  cdf415         CALL 15F4             
  70A4  df             RST 18                
  70A5  cd9e2d         CALL 2D9E             
  70A8  cdda3c         CALL 3CDA             ; _CONVOP1
  70AB  d5             PUSH DE               
  70AC  210504         LD HL,0405            
  70AF  cd451f         CALL 1F45             
  70B2  eb             EX DE,HL              
  70B3  78             LD A,B                
  70B4  cdf346         CALL 46F3             
  70B7  cd4022         CALL 2240             
  70BA  210504         LD HL,0405            
  70BD  cd451f         CALL 1F45             
  70C0  cd4022         CALL 2240             
  70C3  210100         LD HL,0001            
L08_70C6:      ; LgstR : début d'un tour (λ divisé par 10, système 4 × 5, λ sur la diagonale) ; vient de 08:71D1
  70C6  e5             PUSH HL               
  70C7  cdcd72         CALL 72CD             
  70CA  cd8723         CALL 2387             
  70CD  cdf415         CALL 15F4             
L08_70D0:      ; vient de 08:7176
  70D0  cdd623         CALL 23D6             
  70D3  cdc946         CALL 46C9             
  70D6  cdfa46         CALL 46FA             
  70D9  cd5423         CALL 2354             
  70DC  d7             RST 10                
  70DD  eb             EX DE,HL              
  70DE  78             LD A,B                
  70DF  cdec46         CALL 46EC             
  70E2  cd2047         CALL 4720             ; _SET_ABS_DEST_ADDR
  70E5  cdd746         CALL 46D7             
  70E8  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  70EB  21c800         LD HL,00C8            
  70EE  af             XOR A                 
  70EF  cdb946         CALL 46B9             
  70F2  0604           LD B,04               
L08_70F4:      ; vient de 08:7103
  70F4  48             LD C,B                
  70F5  c5             PUSH BC               
  70F6  cd7838         CALL 3878             
  70F9  cd8223         CALL 2382             
  70FC  f7             RST 30                
  70FD  c1             POP BC                
  70FE  c5             PUSH BC               
  70FF  cd6c35         CALL 356C             
  7102  c1             POP BC                
  7103  10ef           DJNZ 70F4             
  7105  210504         LD HL,0405            
  7108  22c0c0         LD (C0C0),HL          ; _OP6
  710B  22c8c0         LD (C0C8),HL          ; _OP6+8
  710E  cd2d17         CALL 172D             
  7111  af             XOR A                 
  7112  cd9635         CALL 3596             
  7115  010404         LD BC,0404            
  7118  cd7838         CALL 3878             
  711B  cd6014         CALL 1460             
  711E  ca980e         JP Z,0E98             
  7121  010501         LD BC,0105            
  7124  cd6035         CALL 3560             
  7127  cdf035         CALL 35F0             
  712A  cd8c39         CALL 398C             ; _FPSUB
  712D  cd2039         CALL 3920             
  7130  010502         LD BC,0205            
  7133  cd6035         CALL 3560             
  7136  cd9638         CALL 3896             
  7139  cd8c39         CALL 398C             ; _FPSUB
  713C  cd682d         CALL 2D68             
  713F  010503         LD BC,0305            
  7142  cd6035         CALL 3560             
  7145  cdfa34         CALL 34FA             
  7148  cd8c39         CALL 398C             ; _FPSUB
  714B  cd922d         CALL 2D92             
  714E  010504         LD BC,0405            
  7151  cd6035         CALL 3560             
  7154  cdb02d         CALL 2DB0             
  7157  cd8c39         CALL 398C             ; _FPSUB
  715A  cd742d         CALL 2D74             
  715D  cdde46         CALL 46DE             
  7160  cdec46         CALL 46EC             
  7163  cd7672         CALL 7276             
  7166  cd1d23         CALL 231D             
  7169  cd1910         CALL 1019             
  716C  380b           JR C,7179             
  716E  2809           JR Z,7179             
  7170  cd8723         CALL 2387             
  7173  cd0716         CALL 1607             
  7176  c3d070         JP 70D0               

L08_7179:      ; LgstR : correction gardée, nouvelle somme des carrés et paramètres recopiés ; vient de 08:716C, 08:716E
  7179  cde823         CALL 23E8             
  717C  2adfc9         LD HL,(C9DF)          
  717F  3e01           LD A,01               
  7181  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  7184  112800         LD DE,0028            
  7187  b7             OR A                  
  7188  ed52           SBC HL,DE             
  718A  cd2047         CALL 4720             ; _SET_ABS_DEST_ADDR
  718D  eb             EX DE,HL              
  718E  af             XOR A                 
  718F  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  7192  cda154         CALL 54A1             ; _mm_lddr
  7195  cd5423         CALL 2354             
  7198  d7             RST 10                
  7199  eb             EX DE,HL              
  719A  78             LD A,B                
  719B  cdec46         CALL 46EC             
  719E  cd1212         CALL 1212             ; _OP4SET0
  71A1  010501         LD BC,0105            
  71A4  cd5e72         CALL 725E             
  71A7  010502         LD BC,0205            
  71AA  cd5e72         CALL 725E             
  71AD  010503         LD BC,0305            
  71B0  cd5e72         CALL 725E             
  71B3  010504         LD BC,0405            
  71B6  cd5e72         CALL 725E             
  71B9  cdde46         CALL 46DE             
  71BC  cdec46         CALL 46EC             
  71BF  cf             RST 08                
  71C0  cdaa2d         CALL 2DAA             
  71C3  cd1910         CALL 1019             
  71C6  e1             POP HL                
  71C7  d1             POP DE                
  71C8  300a           JR NC,71D4            
  71CA  cd0701         CALL 0107             
  71CD  280d           JR Z,71DC             
  71CF  23             INC HL                
  71D0  d5             PUSH DE               
  71D1  c3c670         JP 70C6               

L08_71D4:      ; vient de 08:71C8
  71D4  cdc711         CALL 11C7             ; _op1set1
  71D7  3e1f           LD A,1F               
  71D9  cd297d         CALL 7D29             
L08_71DC:      ; LgstR : passage de m + h·tanh(k(x - x0) + φ) à a, b, c, d ; vient de 08:71CD
  71DC  cd5423         CALL 2354             
  71DF  d7             RST 10                
  71E0  cbfe           SET 7,(HL)            
  71E2  cd7823         CALL 2378             
  71E5  d7             RST 10                
  71E6  cbfe           SET 7,(HL)            
  71E8  2adfc9         LD HL,(C9DF)          
  71EB  228dd2         LD (D28D),HL          
  71EE  cdf035         CALL 35F0             
  71F1  cddf15         CALL 15DF             
  71F4  2818           JR Z,720E             
  71F6  cd8e3d         CALL 3D8E             
  71F9  cde435         CALL 35E4             
  71FC  cd9638         CALL 3896             
  71FF  cd8e3d         CALL 3D8E             
  7202  cdf635         CALL 35F6             
  7205  cdfa34         CALL 34FA             
  7208  cd8e3d         CALL 3D8E             
  720B  cd862d         CALL 2D86             
L08_720E:      ; vient de 08:71F4
  720E  cd9638         CALL 3896             
  7211  cd982d         CALL 2D98             
  7214  ef             RST 28                
  7215  cf             RST 08                
  7216  cdfa34         CALL 34FA             
  7219  cd8c39         CALL 398C             ; _FPSUB
  721C  cd0e11         CALL 110E             ; _OP1TOOP6
  721F  cd0635         CALL 3506             
  7222  cdb02d         CALL 2DB0             
  7225  cd8c39         CALL 398C             ; _FPSUB
  7228  3e17           LD A,17               
  722A  cd297d         CALL 7D29             
  722D  cd9638         CALL 3896             
  7230  cd6117         CALL 1761             
  7233  cd8e3d         CALL 3D8E             
  7236  3e16           LD A,16               
  7238  cd297d         CALL 7D29             
  723B  cdda10         CALL 10DA             ; _OP6TOOP1
  723E  cd6117         CALL 1761             
  7241  cd8e3d         CALL 3D8E             
  7244  cdf239         CALL 39F2             ; _ETOX
  7247  3e15           LD A,15               
  7249  cd297d         CALL 7D29             
  724C  cdf035         CALL 35F0             
  724F  cd6117         CALL 1761             
  7252  3e14           LD A,14               
  7254  cd297d         CALL 7D29             
  7257  117800         LD DE,0078            
  725A  cd0222         CALL 2202             
  725D  c9             RET                   

L08_725E:      ; LgstR : produit d'une correction par le terme du second membre gardé avant la résolution, cumulé dans OP4 ; vient de 08:71A4, 08:71AA, 08:71B0, 08:71B6
  725E  c5             PUSH BC               
  725F  cd6035         CALL 3560             
  7262  c1             POP BC                
  7263  cd6e72         CALL 726E             
  7266  ef             RST 28                
  7267  cd9010         CALL 1090             ; _OP4TOOP2
  726A  f7             RST 30                
  726B  c37e10         JP 107E               ; _OP1TOOP4

L08_726E:      ; vient de 08:7263
  726E  cdd746         CALL 46D7             
  7271  eb             EX DE,HL              
  7272  cdf236         CALL 36F2             
  7275  c9             RET                   

L08_7276:      ; LgstR : somme des carrés des écarts, pondérée par les fréquences, sur la forme m + h·tanh(k(x - x0) + φ) ; vient de 08:7098, 08:7163
  7276  cd2112         CALL 1221             ; _OP1SET0
  7279  df             RST 18                
  727A  cdc946         CALL 46C9             
  727D  cdae45         CALL 45AE             
  7280  eb             EX DE,HL              
L08_7281:      ; vient de 08:72C7
  7281  cd2117         CALL 1721             
  7284  e5             PUSH HL               
  7285  cde56e         CALL 6EE5             
  7288  cd6014         CALL 1460             
  728B  2836           JR Z,72C3             
  728D  df             RST 18                
  728E  e1             POP HL                
  728F  e5             PUSH HL               
  7290  cd4a39         CALL 394A             
  7293  cd982d         CALL 2D98             
  7296  cd8c39         CALL 398C             ; _FPSUB
  7299  cdea35         CALL 35EA             
  729C  ef             RST 28                
  729D  cdd235         CALL 35D2             
  72A0  f7             RST 30                
  72A1  cda037         CALL 37A0             ; _TANH
  72A4  cdde35         CALL 35DE             
  72A7  ef             RST 28                
  72A8  cf             RST 08                
  72A9  e1             POP HL                
  72AA  e5             PUSH HL               
  72AB  cd4a36         CALL 364A             
  72AE  cd5c17         CALL 175C             
  72B1  cdd835         CALL 35D8             
  72B4  f7             RST 30                
  72B5  cd9839         CALL 3998             ; _FPSQUARE
  72B8  cdd621         CALL 21D6             
  72BB  ef             RST 28                
  72BC  cd4f23         CALL 234F             
  72BF  f7             RST 30                
  72C0  cda023         CALL 23A0             
L08_72C3:      ; vient de 08:728B
  72C3  e1             POP HL                
  72C4  2b             DEC HL                
  72C5  7c             LD A,H                
  72C6  b5             OR L                  
  72C7  20b8           JR NZ,7281            
  72C9  cddb21         CALL 21DB             
  72CC  c9             RET                   

L08_72CD:      ; vient de 08:70C7
  72CD  cd2112         CALL 1221             ; _OP1SET0
  72D0  0612           LD B,12               
L08_72D2:      ; vient de 08:72D5
  72D2  c5             PUSH BC               
  72D3  df             RST 18                
  72D4  c1             POP BC                
  72D5  10fb           DJNZ 72D2             
  72D7  cdc946         CALL 46C9             
  72DA  cdae45         CALL 45AE             
  72DD  210000         LD HL,0000            
L08_72E0:      ; vient de 08:7385
  72E0  cd2117         CALL 1721             
  72E3  d5             PUSH DE               
  72E4  23             INC HL                
  72E5  e5             PUSH HL               
  72E6  cde56e         CALL 6EE5             
  72E9  cd6014         CALL 1460             
  72EC  ca8073         JP Z,7380             
  72EF  df             RST 18                
  72F0  cd7023         CALL 2370             
  72F3  f7             RST 30                
  72F4  cdbd23         CALL 23BD             
  72F7  e1             POP HL                
  72F8  e5             PUSH HL               
  72F9  cd4a39         CALL 394A             
  72FC  cd982d         CALL 2D98             
  72FF  cd8c39         CALL 398C             ; _FPSUB
  7302  df             RST 18                
  7303  cd8c2d         CALL 2D8C             
  7306  ef             RST 28                
  7307  cdb62d         CALL 2DB6             
  730A  f7             RST 30                
  730B  cdb039         CALL 39B0             
  730E  cd8710         CALL 1087             ; _OP2TOOP4
  7311  cda439         CALL 39A4             ; _FPDIV
  7314  cd1611         CALL 1116             ; _OP1TOOP5
  7317  cde823         CALL 23E8             
  731A  cddf10         CALL 10DF             ; _OP4TOOP1
  731D  cd9839         CALL 3998             ; _FPSQUARE
  7320  cf             RST 08                
  7321  cdf035         CALL 35F0             
  7324  cda439         CALL 39A4             ; _FPDIV
  7327  cdf278         CALL 78F2             
  732A  cdd621         CALL 21D6             
  732D  ef             RST 28                
  732E  cde823         CALL 23E8             
  7331  cdf035         CALL 35F0             
  7334  cdb210         CALL 10B2             ; _OP5TOOP2
  7337  ef             RST 28                
  7338  cd7a2d         CALL 2D7A             
  733B  f7             RST 30                
  733C  cf             RST 08                
  733D  e1             POP HL                
  733E  e5             PUSH HL               
  733F  cd4a36         CALL 364A             
  7342  cd5c17         CALL 175C             
  7345  cdf278         CALL 78F2             
  7348  cdc221         CALL 21C2             
  734B  cd2022         CALL 2220             
  734E  114cff         LD DE,FF4C            
  7351  b7             OR A                  
  7352  19             ADD HL,DE             
  7353  e5             PUSH HL               
  7354  215d74         LD HL,745D            
L08_7357:      ; vient de 08:737D
  7357  22b5c0         LD (C0B5),HL          ; _OP5
  735A  2189c0         LD HL,C089            ; adresse de _OP1
  735D  cd4274         CALL 7442             
  7360  2194c0         LD HL,C094            ; adresse de _OP2
  7363  cd4274         CALL 7442             
  7366  c4bc3f         CALL NZ,3FBC          ; _FPMULT
  7369  cdd210         CALL 10D2             ; _OP6TOOP2
  736C  ef             RST 28                
  736D  e1             POP HL                
  736E  e5             PUSH HL               
  736F  cd9411         CALL 1194             ; _MOV10TOOP2
  7372  f7             RST 30                
  7373  d1             POP DE                
  7374  cd9a11         CALL 119A             ; _MOVFROP1
  7377  d5             PUSH DE               
  7378  2ab5c0         LD HL,(C0B5)          ; _OP5
  737B  7e             LD A,(HL)             
  737C  3c             INC A                 
  737D  20d8           JR NZ,7357            
  737F  e1             POP HL                
L08_7380:      ; vient de 08:72EC
  7380  e1             POP HL                
  7381  d1             POP DE                
  7382  cd0701         CALL 0107             
  7385  c2e072         JP NZ,72E0            
  7388  cdd746         CALL 46D7             
  738B  cdce18         CALL 18CE             ; _inc_ptr_ahl
  738E  cdce18         CALL 18CE             ; _inc_ptr_ahl
  7391  cd2047         CALL 4720             ; _SET_ABS_DEST_ADDR
  7394  2a8dd2         LD HL,(D28D)          
  7397  114cff         LD DE,FF4C            
  739A  af             XOR A                 
  739B  19             ADD HL,DE             
  739C  e5             PUSH HL               
  739D  3e01           LD A,01               
  739F  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  73A2  af             XOR A                 
  73A3  213200         LD HL,0032            
  73A6  cdb946         CALL 46B9             
  73A9  e1             POP HL                
  73AA  3e01           LD A,01               
  73AC  110a00         LD DE,000A            
  73AF  19             ADD HL,DE             
  73B0  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  73B3  0602           LD B,02               
L08_73B5:      ; vient de 08:73C8
  73B5  c5             PUSH BC               
  73B6  cdd746         CALL 46D7             
  73B9  eb             EX DE,HL              
  73BA  cd4e35         CALL 354E             
  73BD  cd2047         CALL 4720             ; _SET_ABS_DEST_ADDR
  73C0  cdb546         CALL 46B5             ; _ABS_MOV10B
  73C3  c1             POP BC                
  73C4  04             INC B                 
  73C5  78             LD A,B                
  73C6  fe05           CP 05                 
  73C8  20eb           JR NZ,73B5            
  73CA  cd8b45         CALL 458B             
  73CD  110a00         LD DE,000A            
  73D0  19             ADD HL,DE             
  73D1  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  73D4  010202         LD BC,0202            
  73D7  cdd746         CALL 46D7             
  73DA  eb             EX DE,HL              
  73DB  cd5435         CALL 3554             
  73DE  cd2047         CALL 4720             ; _SET_ABS_DEST_ADDR
  73E1  212800         LD HL,0028            
  73E4  af             XOR A                 
  73E5  cdb946         CALL 46B9             
  73E8  010303         LD BC,0303            
  73EB  cdd746         CALL 46D7             
  73EE  eb             EX DE,HL              
  73EF  cd5435         CALL 3554             
  73F2  cd2047         CALL 4720             ; _SET_ABS_DEST_ADDR
  73F5  211e00         LD HL,001E            
  73F8  af             XOR A                 
  73F9  cdb946         CALL 46B9             
  73FC  010504         LD BC,0405            
  73FF  cdd746         CALL 46D7             
  7402  eb             EX DE,HL              
  7403  cd5435         CALL 3554             
  7406  cd2047         CALL 4720             ; _SET_ABS_DEST_ADDR
  7409  cdb546         CALL 46B5             ; _ABS_MOV10B
  740C  010302         LD BC,0203            
  740F  cd5a35         CALL 355A             
  7412  010203         LD BC,0302            
  7415  cd7238         CALL 3872             
  7418  010402         LD BC,0204            
  741B  cd5a35         CALL 355A             
  741E  010204         LD BC,0402            
  7421  cd7238         CALL 3872             
  7424  010403         LD BC,0304            
  7427  cd5a35         CALL 355A             
  742A  010304         LD BC,0403            
  742D  cd7238         CALL 3872             
  7430  cddb21         CALL 21DB             
  7433  010404         LD BC,0404            
  7436  cd7238         CALL 3872             
  7439  11aa00         LD DE,00AA            
  743C  cd0222         CALL 2202             
  743F  c3df10         JP 10DF               ; _OP4TOOP1

L08_7442:      ; vient de 08:735D, 08:7363
  7442  e5             PUSH HL               
  7443  2ab5c0         LD HL,(C0B5)          ; _OP5
  7446  5e             LD E,(HL)             
  7447  23             INC HL                
  7448  22b5c0         LD (C0B5),HL          ; _OP5
  744B  1600           LD D,00               
  744D  cd2022         CALL 2220             
  7450  b7             OR A                  
  7451  ed52           SBC HL,DE             
  7453  7b             LD A,E                
  7454  d1             POP DE                
  7455  b7             OR A                  
  7456  c8             RET Z                 
  7457  cd2611         CALL 1126             ; _MOV10B
  745A  f601           OR 01                 
  745C  c9             RET                   

  745D  db 14h,14h,14h,1Eh,14h,28h,14h,00h,32h,14h,1Eh,1Eh,1Eh,28h,1Eh,00h
  746D  db 32h,1Eh,28h,28h,28h,00h,32h,28h,32h,00h,FFh

L08_7478:      ; vient de 08:61A8, 08:61C4, 08:630A
  7478  cd4f22         CALL 224F             
  747B  cd9f19         CALL 199F             
  747E  c3db21         JP 21DB               

L08_7481:      ; vient de 00:3812
  7481  cdd275         CALL 75D2             
  7484  fe04           CP 04                 
  7486  da8d74         JP C,748D             
  7489  fe0b           CP 0B                 
  748B  38b4           JR C,7441             
L08_748D:      ; vient de 08:7486
  748D  fe01           CP 01                 
  748F  3030           JR NC,74C1            
L08_7491:      ; vient de 08:74DD
  7491  cd9e74         CALL 749E             
  7494  cd8c39         CALL 398C             ; _FPSUB
  7497  cda574         CALL 74A5             
L08_749A:      ; vient de 08:74D7
  749A  cda439         CALL 39A4             ; _FPDIV
  749D  c9             RET                   

L08_749E:      ; `_MOV10TOOP2` ; avec HL = C4DDh ; 7 références
  749E  21ddc4         LD HL,C4DD            
  74A1  cd9411         CALL 1194             ; _MOV10TOOP2
  74A4  c9             RET                   

L08_74A5:      ; `_MOV10TOOP2` ; avec HL = C4E7h ; 7 références
  74A5  21e7c4         LD HL,C4E7            
  74A8  cd9411         CALL 1194             ; _MOV10TOOP2
  74AB  c9             RET                   

L08_74AC:      ; `_MOV10TOOP2` ; avec HL = C4F1h ; vient de 08:7535, 08:7551, 08:75A3, 08:75C2
  74AC  21f1c4         LD HL,C4F1            
  74AF  cd9411         CALL 1194             ; _MOV10TOOP2
  74B2  c9             RET                   

L08_74B3:      ; `_MOV10TOOP2` ; avec HL = C4FBh ; vient de 08:750C, 08:751B, 08:753C, 08:75B9, 08:75CD
  74B3  21fbc4         LD HL,C4FB            
  74B6  cd9411         CALL 1194             ; _MOV10TOOP2
  74B9  c9             RET                   

L08_74BA:      ; vient de 08:74C3, 08:74E8
  74BA  cd9e74         CALL 749E             
  74BD  cda439         CALL 39A4             ; _FPDIV
  74C0  c9             RET                   

L08_74C1:      ; vient de 08:748F
  74C1  2016           JR NZ,74D9            
  74C3  cdba74         CALL 74BA             
  74C6  cdd86e         CALL 6ED8             
  74C9  cd0e11         CALL 110E             ; _OP1TOOP6
  74CC  21e7c4         LD HL,C4E7            
  74CF  e7             RST 20                
  74D0  cdd86e         CALL 6ED8             
  74D3  cf             RST 08                
  74D4  cdda10         CALL 10DA             ; _OP6TOOP1
  74D7  18c1           JR 749A               

L08_74D9:      ; vient de 08:74C1
  74D9  fe02           CP 02                 
  74DB  2007           JR NZ,74E4            
  74DD  cd9174         CALL 7491             
  74E0  cdf239         CALL 39F2             ; _ETOX
  74E3  c9             RET                   

L08_74E4:      ; vient de 08:74DB
  74E4  fe03           CP 03                 
  74E6  2017           JR NZ,74FF            
  74E8  cdba74         CALL 74BA             
  74EB  cd7e10         CALL 107E             ; _OP1TOOP4
  74EE  21e7c4         LD HL,C4E7            
  74F1  e7             RST 20                
  74F2  cdf839         CALL 39F8             ; _FPRECIP
  74F5  cf             RST 08                
  74F6  cddf10         CALL 10DF             ; _OP4TOOP1
L08_74F9:      ; vient de 08:7575
  74F9  cdfe39         CALL 39FE             ; _YTOX
  74FC  c39916         JP 1699               

L08_74FF:      ; vient de 08:74E6
  74FF  fe0b           CP 0B                 
  7501  2039           JR NZ,753C            
  7503  cd7e10         CALL 107E             ; _OP1TOOP4
  7506  cd9e74         CALL 749E             
  7509  cd8c39         CALL 398C             ; _FPSUB
  750C  cdb374         CALL 74B3             
  750F  cd8c39         CALL 398C             ; _FPSUB
  7512  cd8e3d         CALL 3D8E             
  7515  cd1611         CALL 1116             ; _OP1TOOP5
  7518  cddf10         CALL 10DF             ; _OP4TOOP1
  751B  cdb374         CALL 74B3             
  751E  cd8c39         CALL 398C             ; _FPSUB
  7521  cda574         CALL 74A5             
  7524  ef             RST 28                
  7525  cf             RST 08                
  7526  cde410         CALL 10E4             ; _OP5TOOP1
  7529  cda439         CALL 39A4             ; _FPDIV
  752C  cdda39         CALL 39DA             ; _LNX
  752F  cdc90f         CALL 0FC9             
  7532  ca9c0e         JP Z,0E9C             
  7535  cdac74         CALL 74AC             
  7538  cda439         CALL 39A4             ; _FPDIV
  753B  c9             RET                   

L08_753C:      ; vient de 08:7501
  753C  cdb374         CALL 74B3             
  753F  cd8c39         CALL 398C             ; _FPSUB
  7542  cd9e74         CALL 749E             
  7545  cda439         CALL 39A4             ; _FPDIV
  7548  cd7037         CALL 3770             ; _ASIN
  754B  cdc90f         CALL 0FC9             
  754E  ca9c0e         JP Z,0E9C             
  7551  cdac74         CALL 74AC             
  7554  cd8c39         CALL 398C             ; _FPSUB
  7557  cda574         CALL 74A5             
  755A  cda439         CALL 39A4             ; _FPDIV
  755D  c9             RET                   

L08_755E:      ; vient de 00:3818
  755E  cdd275         CALL 75D2             
  7561  fe01           CP 01                 
  7563  3009           JR NC,756E            
L08_7565:      ; vient de 08:7584
  7565  cda574         CALL 74A5             
  7568  ef             RST 28                
  7569  cd9e74         CALL 749E             
  756C  f7             RST 30                
  756D  c9             RET                   

L08_756E:      ; vient de 08:7563
  756E  200d           JR NZ,757D            
  7570  cf             RST 08                
  7571  21e7c4         LD HL,C4E7            
  7574  e7             RST 20                
L08_7575:      ; vient de 08:758B
  7575  cdf974         CALL 74F9             
  7578  cd9e74         CALL 749E             
  757B  ef             RST 28                
  757C  c9             RET                   

L08_757D:      ; vient de 08:756E
  757D  fe03           CP 03                 
  757F  3005           JR NC,7586            
  7581  cdd86e         CALL 6ED8             
  7584  18df           JR 7565               

L08_7586:      ; vient de 08:757F
  7586  2005           JR NZ,758D            
  7588  cda574         CALL 74A5             
  758B  18e8           JR 7575               

L08_758D:      ; vient de 08:7586
  758D  fe0b           CP 0B                 
  758F  3010           JR NC,75A1            
  7591  cd2d17         CALL 172D             
  7594  cd4f22         CALL 224F             
  7597  cd8916         CALL 1689             
  759A  cdcc38         CALL 38CC             
  759D  cd4037         CALL 3740             
  75A0  c9             RET                   

L08_75A1:      ; vient de 08:758F
  75A1  201b           JR NZ,75BE            
  75A3  cdac74         CALL 74AC             
  75A6  ef             RST 28                
  75A7  cdf239         CALL 39F2             ; _ETOX
  75AA  cda574         CALL 74A5             
  75AD  ef             RST 28                
  75AE  cd6417         CALL 1764             
  75B1  cf             RST 08                
  75B2  21ddc4         LD HL,C4DD            
  75B5  e7             RST 20                
  75B6  cda439         CALL 39A4             ; _FPDIV
  75B9  cdb374         CALL 74B3             
  75BC  f7             RST 30                
  75BD  c9             RET                   

L08_75BE:      ; vient de 08:75A1
  75BE  cda574         CALL 74A5             
  75C1  ef             RST 28                
  75C2  cdac74         CALL 74AC             
  75C5  f7             RST 30                
  75C6  cd6a37         CALL 376A             ; _SIN
  75C9  cd9e74         CALL 749E             
  75CC  ef             RST 28                
  75CD  cdb374         CALL 74B3             
  75D0  f7             RST 30                
  75D1  c9             RET                   

L08_75D2:      ; vient de 08:7481, 08:755E
  75D2  fdcb1d76       BIT 6,(IY+29)         
  75D6  caed0e         JP Z,0EED             
  75D9  cd2817         CALL 1728             
  75DC  c2ed0e         JP NZ,0EED            
  75DF  3a14c4         LD A,(C414)           
  75E2  fe09           CP 09                 
  75E4  2003           JR NZ,75E9            
  75E6  c3ed0e         JP 0EED               

L08_75E9:      ; vient de 08:75E4
  75E9  cf             RST 08                
  75EA  cd8416         CALL 1684             
  75ED  d7             RST 10                
  75EE  eb             EX DE,HL              
  75EF  78             LD A,B                
  75F0  cdec46         CALL 46EC             
  75F3  eb             EX DE,HL              
  75F4  cdc019         CALL 19C0             
  75F7  2802           JR Z,75FB             
  75F9  cbf6           SET 6,(HL)            
L08_75FB:      ; vient de 08:75F7
  75FB  cd1e11         CALL 111E             ; _OP2TOOP1
  75FE  cd9916         CALL 1699             
  7601  3a14c4         LD A,(C414)           
  7604  c9             RET                   

L08_7605:      ; vient de 08:64F0
  7605  fdcb13be       RES 7,(IY+19)         
  7609  d5             PUSH DE               
  760A  af             XOR A                 
  760B  37             SCF                   
  760C  cd0239         CALL 3902             
  760F  cd9c22         CALL 229C             
  7612  2194c0         LD HL,C094            ; adresse de _OP2
  7615  1115c4         LD DE,C415            
  7618  cd2611         CALL 1126             ; _MOV10B
  761B  cd9a11         CALL 119A             ; _MOVFROP1
  761E  21b5c0         LD HL,C0B5            ; adresse de _OP5
  7621  cd2611         CALL 1126             ; _MOV10B
  7624  cd2112         CALL 1221             ; _OP1SET0
  7627  e1             POP HL                
L08_7628:      ; vient de 08:7647
  7628  22c0c0         LD (C0C0),HL          ; _OP6
  762B  cd1611         CALL 1116             ; _OP1TOOP5
  762E  cd3e36         CALL 363E             
  7631  cd7823         CALL 2378             
  7634  cd5c17         CALL 175C             
  7637  cd9839         CALL 3998             ; _FPSQUARE
  763A  cdf96e         CALL 6EF9             
  763D  cdb210         CALL 10B2             ; _OP5TOOP2
  7640  f7             RST 30                
  7641  2ac0c0         LD HL,(C0C0)          ; _OP6
  7644  2b             DEC HL                
  7645  7c             LD A,H                
  7646  b5             OR L                  
  7647  20df           JR NZ,7628            
  7649  cd1611         CALL 1116             ; _OP1TOOP5
  764C  2115c4         LD HL,C415            
  764F  cd9411         CALL 1194             ; _MOV10TOOP2
  7652  cda439         CALL 39A4             ; _FPDIV
  7655  cd9239         CALL 3992             ; _SQROOT
  7658  3e05           LD A,05               
  765A  cd297d         CALL 7D29             
  765D  fdcb137e       BIT 7,(IY+19)         
  7661  201f           JR NZ,7682            
  7663  cd5423         CALL 2354             
  7666  cdef11         CALL 11EF             ; _OP2SET1
  7669  cd1910         CALL 1019             
  766C  2814           JR Z,7682             
  766E  3812           JR C,7682             
  7670  cd8c39         CALL 398C             ; _FPSUB
  7673  cf             RST 08                
  7674  cde410         CALL 10E4             ; _OP5TOOP1
  7677  cda439         CALL 39A4             ; _FPDIV
  767A  cd9239         CALL 3992             ; _SQROOT
  767D  3e04           LD A,04               
  767F  cd297d         CALL 7D29             
L08_7682:      ; vient de 08:7661, 08:766C, 08:766E
  7682  211fc4         LD HL,C41F            
  7685  e7             RST 20                
  7686  cd9839         CALL 3998             ; _FPSQUARE
  7689  2115c4         LD HL,C415            
  768C  cd9411         CALL 1194             ; _MOV10TOOP2
  768F  ef             RST 28                
  7690  cdb210         CALL 10B2             ; _OP5TOOP2
  7693  f7             RST 30                
  7694  3e03           LD A,03               
  7696  cd297d         CALL 7D29             
  7699  cdf021         CALL 21F0             
  769C  fdcb159e       RES 3,(IY+21)         
  76A0  fdcb15a6       RES 4,(IY+21)         
  76A4  fdcb15ae       RES 5,(IY+21)         
  76A8  cde376         CALL 76E3             
  76AB  cd2c12         CALL 122C             ; _ZEROOP1
  76AE  210126         LD HL,2601            
  76B1  228ac0         LD (C08A),HL          ; _OP1EXPM
  76B4  d7             RST 10                
  76B5  d40520         CALL NC,2005          ; _delvar
L08_76B8:      ; vient de 08:64BE
  76B8  cddb21         CALL 21DB             
  76BB  3e13           LD A,13               
  76BD  cd297d         CALL 7D29             
  76C0  cddb21         CALL 21DB             
  76C3  3e12           LD A,12               
  76C5  cd297d         CALL 7D29             
  76C8  cddb21         CALL 21DB             
  76CB  3e11           LD A,11               
  76CD  cd297d         CALL 7D29             
  76D0  cddb21         CALL 21DB             
  76D3  3e07           LD A,07               
  76D5  cd297d         CALL 7D29             
  76D8  cddb21         CALL 21DB             
  76DB  3e06           LD A,06               
  76DD  cd297d         CALL 7D29             
  76E0  c3f321         JP 21F3               

L08_76E3:      ; vient de 00:38A8, 08:5B48, 08:64BB, 08:76A8
  76E3  cd4d7a         CALL 7A4D             
  76E6  e5             PUSH HL               
  76E7  110100         LD DE,0001            
  76EA  cd4560         CALL 6045             
  76ED  cd4f22         CALL 224F             
  76F0  010100         LD BC,0001            
  76F3  cd7961         CALL 6179             
  76F6  cd4f22         CALL 224F             
  76F9  c1             POP BC                
  76FA  c5             PUSH BC               
  76FB  cd7961         CALL 6179             
  76FE  cd4f22         CALL 224F             
  7701  e1             POP HL                
  7702  e5             PUSH HL               
  7703  110100         LD DE,0001            
  7706  cd6279         CALL 7962             
  7709  fdcb1566       BIT 4,(IY+21)         
  770D  2807           JR Z,7716             
  770F  f1             POP AF                
  7710  cdf021         CALL 21F0             
  7713  c3f621         JP 21F6               

L08_7716:      ; vient de 08:770D
  7716  c1             POP BC                
  7717  c5             PUSH BC               
  7718  ed43c4c0       LD (C0C4),BC          ; _OP6+4
  771C  d5             PUSH DE               
  771D  e5             PUSH HL               
  771E  cd4f22         CALL 224F             
  7721  cd9c22         CALL 229C             
  7724  cd8d22         CALL 228D             
  7727  cd3b22         CALL 223B             
  772A  cdfb7c         CALL 7CFB             
  772D  fdcb137e       BIT 7,(IY+19)         
  7731  c2f877         JP NZ,77F8            
  7734  cdde6e         CALL 6EDE             
  7737  cd4f22         CALL 224F             
  773A  cd2523         CALL 2325             
  773D  cd9e39         CALL 399E             ; _TIMESPT5
  7740  cd4f22         CALL 224F             
  7743  cdd016         CALL 16D0             
  7746  212e7a         LD HL,7A2E            
  7749  cd410f         CALL 0F41             
  774C  2ac4c0         LD HL,(C0C4)          ; _OP6+4
  774F  e5             PUSH HL               
  7750  2ac2c0         LD HL,(C0C2)          ; _OP6EXPL
  7753  e5             PUSH HL               
  7754  2ac0c0         LD HL,(C0C0)          ; _OP6
  7757  e5             PUSH HL               
  7758  cd0a3a         CALL 3A0A             ; _INTGR
  775B  cf             RST 08                
  775C  cd2523         CALL 2325             
  775F  cd1910         CALL 1019             
  7762  3019           JR NC,777D            
  7764  cd5c17         CALL 175C             
  7767  cd1079         CALL 7910             
  776A  e1             POP HL                
  776B  e5             PUSH HL               
  776C  110100         LD DE,0001            
  776F  cd6279         CALL 7962             
  7772  cd0479         CALL 7904             
  7775  cd7823         CALL 2378             
  7778  cd1079         CALL 7910             
  777B  1816           JR 7793               

L08_777D:      ; vient de 08:7762
  777D  cd6014         CALL 1460             
  7780  f5             PUSH AF               
  7781  cdaa2d         CALL 2DAA             
  7784  f1             POP AF                
  7785  2809           JR Z,7790             
  7787  2ac2c0         LD HL,(C0C2)          ; _OP6EXPL
  778A  110100         LD DE,0001            
  778D  cd6279         CALL 7962             
L08_7790:      ; vient de 08:7785
  7790  cd0479         CALL 7904             
L08_7793:      ; vient de 08:777B
  7793  cd5423         CALL 2354             
  7796  cd5c2d         CALL 2D5C             
  7799  cd8223         CALL 2382             
  779C  cd1910         CALL 1019             
  779F  3036           JR NC,77D7            
  77A1  cd5c17         CALL 175C             
  77A4  cdaa10         CALL 10AA             ; _OP1TOOP3
  77A7  cd7023         CALL 2370             
  77AA  cdc711         CALL 11C7             ; _op1set1
  77AD  cd1910         CALL 1019             
  77B0  301d           JR NC,77CF            
  77B2  cde910         CALL 10E9             ; _OP3TOOP1
  77B5  cd1079         CALL 7910             
  77B8  d1             POP DE                
  77B9  c1             POP BC                
  77BA  e1             POP HL                
  77BB  e5             PUSH HL               
  77BC  c5             PUSH BC               
  77BD  d5             PUSH DE               
  77BE  cd6279         CALL 7962             
  77C1  cdf278         CALL 78F2             
  77C4  cd7823         CALL 2378             
  77C7  cd1079         CALL 7910             
  77CA  cdf522         CALL 22F5             
  77CD  1824           JR 77F3               

L08_77CF:      ; vient de 08:77B0
  77CF  d1             POP DE                
  77D0  c1             POP BC                
  77D1  e1             POP HL                
  77D2  e5             PUSH HL               
  77D3  c5             PUSH BC               
  77D4  d5             PUSH DE               
  77D5  1816           JR 77ED               

L08_77D7:      ; vient de 08:779F
  77D7  cd2f23         CALL 232F             
  77DA  cd1910         CALL 1019             
  77DD  f5             PUSH AF               
  77DE  cda42d         CALL 2DA4             
  77E1  f1             POP AF                
  77E2  380c           JR C,77F0             
  77E4  280a           JR Z,77F0             
  77E6  d1             POP DE                
  77E7  c1             POP BC                
  77E8  e1             POP HL                
  77E9  e5             PUSH HL               
  77EA  c5             PUSH BC               
  77EB  d5             PUSH DE               
  77EC  13             INC DE                
L08_77ED:      ; vient de 08:77D5
  77ED  cd6279         CALL 7962             
L08_77F0:      ; vient de 08:77E2, 08:77E4
  77F0  cdf278         CALL 78F2             
L08_77F3:      ; vient de 08:77CD
  77F3  cd670f         CALL 0F67             
  77F6  1869           JR 7861               

L08_77F8:      ; vient de 08:7731
  77F8  f1             POP AF                
  77F9  f1             POP AF                
  77FA  210000         LD HL,0000            
  77FD  22c8c0         LD (C0C8),HL          ; _OP6+8
  7800  22c0c0         LD (C0C0),HL          ; _OP6
  7803  23             INC HL                
  7804  e5             PUSH HL               
  7805  21b5c0         LD HL,C0B5            ; adresse de _OP5
  7808  cd2412         CALL 1224             
L08_780B:      ; vient de 08:7828, 08:7841, 08:784E
  780B  cd8723         CALL 2387             
  780E  21f17c         LD HL,7CF1            
  7811  cd9411         CALL 1194             ; _MOV10TOOP2
  7814  ef             RST 28                
  7815  cf             RST 08                
  7816  cde410         CALL 10E4             ; _OP5TOOP1
  7819  cd1910         CALL 1019             
  781C  3032           JR NC,7850            
  781E  cdb210         CALL 10B2             ; _OP5TOOP2
  7821  cd2079         CALL 7920             
  7824  3ac8c0         LD A,(C0C8)           ; _OP6+8
  7827  b7             OR A                  
  7828  20e1           JR NZ,780B            
  782A  cd8723         CALL 2387             
  782D  21e77c         LD HL,7CE7            
  7830  cd9411         CALL 1194             ; _MOV10TOOP2
  7833  ef             RST 28                
  7834  cdb210         CALL 10B2             ; _OP5TOOP2
  7837  cd1910         CALL 1019             
  783A  f5             PUSH AF               
  783B  cd377a         CALL 7A37             
  783E  f1             POP AF                
  783F  3805           JR C,7846             
  7841  20c8           JR NZ,780B            
  7843  cd5479         CALL 7954             
L08_7846:      ; vient de 08:783F
  7846  cd0879         CALL 7908             
  7849  3e01           LD A,01               
  784B  32c8c0         LD (C0C8),A           ; _OP6+8
  784E  18bb           JR 780B               

L08_7850:      ; vient de 08:781C
  7850  e1             POP HL                
  7851  f5             PUSH AF               
  7852  cd377a         CALL 7A37             
  7855  f1             POP AF                
  7856  cc5479         CALL Z,7954           
  7859  cde823         CALL 23E8             
  785C  111e00         LD DE,001E            
  785F  1805           JR 7866               

L08_7861:      ; vient de 08:77F6
  7861  f1             POP AF                
  7862  f1             POP AF                
  7863  113200         LD DE,0032            
L08_7866:      ; vient de 08:785F
  7866  cd0222         CALL 2202             
  7869  cf             RST 08                
  786A  c1             POP BC                
  786B  210100         LD HL,0001            
  786E  2289c0         LD (C089),HL          ; _OP1
  7871  ed438bc0       LD (C08B),BC          ; _OP1EXPL
  7875  ed438dc0       LD (C08D),BC          ; _OP1+4
  7879  c5             PUSH BC               
  787A  cdf278         CALL 78F2             
  787D  c1             POP BC                
  787E  fdcb156e       BIT 5,(IY+21)         
  7882  c8             RET Z                 
  7883  c5             PUSH BC               
  7884  cd7823         CALL 2378             
  7887  cd5c17         CALL 175C             
  788A  cdef11         CALL 11EF             ; _OP2SET1
  788D  3e15           LD A,15               
  788F  3297c0         LD (C097),A           ; _OP2M
  7892  ef             RST 28                
  7893  cd4f22         CALL 224F             
  7896  cd8223         CALL 2382             
  7899  cd5c17         CALL 175C             
  789C  cdd621         CALL 21D6             
  789F  cd0879         CALL 7908             
  78A2  cd5423         CALL 2354             
  78A5  f7             RST 30                
  78A6  cf             RST 08                
  78A7  c1             POP BC                
  78A8  c5             PUSH BC               
L08_78A9:      ; vient de 08:78B8
  78A9  c5             PUSH BC               
  78AA  cd7961         CALL 6179             
  78AD  cd1910         CALL 1019             
  78B0  c1             POP BC                
  78B1  380d           JR C,78C0             
  78B3  280b           JR Z,78C0             
  78B5  0b             DEC BC                
  78B6  78             LD A,B                
  78B7  b1             OR C                  
  78B8  20ef           JR NZ,78A9            
  78BA  03             INC BC                
  78BB  c5             PUSH BC               
  78BC  cd1e11         CALL 111E             ; _OP2TOOP1
  78BF  c1             POP BC                
L08_78C0:      ; vient de 08:78B1, 08:78B3
  78C0  ed43c2c0       LD (C0C2),BC          ; _OP6EXPL
  78C4  cde823         CALL 23E8             
  78C7  cd257d         CALL 7D25             
  78CA  010100         LD BC,0001            
L08_78CD:      ; vient de 08:78E3
  78CD  c5             PUSH BC               
  78CE  cd7961         CALL 6179             
  78D1  cd1910         CALL 1019             
  78D4  c1             POP BC                
  78D5  ed43c0c0       LD (C0C0),BC          ; _OP6
  78D9  e1             POP HL                
  78DA  300d           JR NC,78E9            
  78DC  b7             OR A                  
  78DD  e5             PUSH HL               
  78DE  ed42           SBC HL,BC             
  78E0  2803           JR Z,78E5             
  78E2  03             INC BC                
  78E3  18e8           JR 78CD               

L08_78E5:      ; vient de 08:78E0
  78E5  cd1e11         CALL 111E             ; _OP2TOOP1
  78E8  e1             POP HL                
L08_78E9:      ; vient de 08:78DA
  78E9  22c4c0         LD (C0C4),HL          ; _OP6+4
  78EC  cd0879         CALL 7908             
  78EF  cdda10         CALL 10DA             ; _OP6TOOP1
L08_78F2:      ; 7 références
  78F2  0e3c           LD C,3C               
L08_78F4:      ; vient de 08:7906, 08:790A, 08:790E
  78F4  1189c0         LD DE,C089            ; adresse de _OP1
L08_78F7:      ; vient de 08:7902
  78F7  2a8dd2         LD HL,(D28D)          
  78FA  c3a823         JP 23A8               

L08_78FD:      ; vient de 08:6C2D
  78FD  1194c0         LD DE,C094            ; adresse de _OP2
  7900  0e32           LD C,32               
  7902  18f3           JR 78F7               

L08_7904:      ; vient de 08:698A, 08:6AD4, 08:7772, 08:7790
  7904  0e46           LD C,46               
  7906  18ec           JR 78F4               

L08_7908:      ; vient de 08:6997, 08:6BF3, 08:7846, 08:789F, 08:78EC
  7908  0e32           LD C,32               
  790A  18e8           JR 78F4               

L08_790C:      ; vient de 08:6980
  790C  0e50           LD C,50               
  790E  18e4           JR 78F4               

L08_7910:      ; vient de 08:7767, 08:7778, 08:77B5, 08:77C7, 08:7A31
  7910  e1             POP HL                
  7911  c1             POP BC                
  7912  c5             PUSH BC               
  7913  e5             PUSH HL               
  7914  cd2860         CALL 6028             
  7917  eb             EX DE,HL              
  7918  cde546         CALL 46E5             
  791B  eb             EX DE,HL              
  791C  cd4238         CALL 3842             
  791F  c9             RET                   

L08_7920:      ; vient de 08:7821, 08:79E3
  7920  e1             POP HL                
  7921  22c6c0         LD (C0C6),HL          ; _OP6+6
  7924  e1             POP HL                
  7925  e5             PUSH HL               
  7926  cd247a         CALL 7A24             
  7929  cd377a         CALL 7A37             
  792C  cd7e10         CALL 107E             ; _OP1TOOP4
L08_792F:      ; vient de 08:7952
  792F  e1             POP HL                
  7930  d1             POP DE                
  7931  d5             PUSH DE               
  7932  e5             PUSH HL               
  7933  cd0701         CALL 0107             
  7936  3804           JR C,793C             
L08_7938:      ; vient de 08:7948
  7938  2ac6c0         LD HL,(C0C6)          ; _OP6+6
  793B  e9             JP (HL)               

L08_793C:      ; vient de 08:7936
  793C  c1             POP BC                
  793D  03             INC BC                
  793E  c5             PUSH BC               
  793F  cd7961         CALL 6179             
  7942  cd9010         CALL 1090             ; _OP4TOOP2
  7945  cd1910         CALL 1019             
  7948  20ee           JR NZ,7938            
  794A  cdb210         CALL 10B2             ; _OP5TOOP2
  794D  e1             POP HL                
  794E  e5             PUSH HL               
  794F  cd247a         CALL 7A24             
  7952  18db           JR 792F               

L08_7954:      ; vient de 08:7843, 08:7856, 08:79FD
  7954  cf             RST 08                
  7955  ed4bc0c0       LD BC,(C0C0)          ; _OP6
  7959  03             INC BC                
  795A  cd7961         CALL 6179             
  795D  f7             RST 30                
  795E  cd9e39         CALL 399E             ; _TIMESPT5
  7961  c9             RET                   

L08_7962:      ; 6 références
  7962  d5             PUSH DE               
  7963  e5             PUSH HL               
  7964  d5             PUSH DE               
  7965  1b             DEC DE                
  7966  ed53c0c0       LD (C0C0),DE          ; _OP6
  796A  cd1c12         CALL 121C             ; _OP2SET0
  796D  cd4a22         CALL 224A             
L08_7970:      ; vient de 08:797F
  7970  c1             POP BC                
  7971  c5             PUSH BC               
  7972  cde26e         CALL 6EE2             
  7975  f7             RST 30                
  7976  cf             RST 08                
  7977  d1             POP DE                
  7978  e1             POP HL                
  7979  e5             PUSH HL               
  797A  cd0701         CALL 0107             
  797D  13             INC DE                
  797E  d5             PUSH DE               
  797F  20ef           JR NZ,7970            
  7981  d1             POP DE                
  7982  cd4f22         CALL 224F             
  7985  21b5c0         LD HL,C0B5            ; adresse de _OP5
  7988  cd2412         CALL 1224             
  798B  fdcb137e       BIT 7,(IY+19)         
  798F  2046           JR NZ,79D7            
L08_7991:      ; vient de 08:799D
  7991  cd027a         CALL 7A02             
  7994  3809           JR C,799F             
  7996  cc117a         CALL Z,7A11           
  7999  23             INC HL                
  799A  cd247a         CALL 7A24             
  799D  18f2           JR 7991               

L08_799F:      ; vient de 08:7994
  799F  cd5423         CALL 2354             
  79A2  cd6417         CALL 1764             
  79A5  cd9e39         CALL 399E             ; _TIMESPT5
  79A8  cd0a3a         CALL 3A0A             ; _INTGR
  79AB  cd7023         CALL 2370             
  79AE  cd1910         CALL 1019             
  79B1  2001           JR NZ,79B4            
  79B3  37             SCF                   
L08_79B4:      ; vient de 08:79B1
  79B4  f5             PUSH AF               
  79B5  cd377a         CALL 7A37             
  79B8  f1             POP AF                
  79B9  300c           JR NC,79C7            
  79BB  cf             RST 08                
  79BC  ed4bc2c0       LD BC,(C0C2)          ; _OP6EXPL
  79C0  cd7961         CALL 6179             
  79C3  f7             RST 30                
  79C4  cd9e39         CALL 399E             ; _TIMESPT5
L08_79C7:      ; vient de 08:79B9, 08:79FB, 08:7A00
  79C7  cdd121         CALL 21D1             
  79CA  cdcc21         CALL 21CC             
  79CD  f1             POP AF                
  79CE  f1             POP AF                
  79CF  2ac0c0         LD HL,(C0C0)          ; _OP6
  79D2  ed5bc2c0       LD DE,(C0C2)          ; _OP6EXPL
  79D6  c9             RET                   

L08_79D7:      ; vient de 08:798F
  79D7  2ac0c0         LD HL,(C0C0)          ; _OP6
  79DA  23             INC HL                
  79DB  e5             PUSH HL               
L08_79DC:      ; vient de 08:79E6
  79DC  cd027a         CALL 7A02             
  79DF  3807           JR C,79E8             
  79E1  2805           JR Z,79E8             
  79E3  cd2079         CALL 7920             
  79E6  18f4           JR 79DC               

L08_79E8:      ; vient de 08:79DF, 08:79E1
  79E8  e1             POP HL                
  79E9  cde410         CALL 10E4             ; _OP5TOOP1
  79EC  cd6117         CALL 1761             
  79EF  cf             RST 08                
  79F0  cd5423         CALL 2354             
  79F3  cd1910         CALL 1019             
  79F6  f5             PUSH AF               
  79F7  cd377a         CALL 7A37             
  79FA  f1             POP AF                
  79FB  38ca           JR C,79C7             
  79FD  cd5479         CALL 7954             
  7A00  18c5           JR 79C7               

L08_7A02:      ; vient de 08:7991, 08:79DC
  7A02  cde410         CALL 10E4             ; _OP5TOOP1
  7A05  cd6117         CALL 1761             
  7A08  cf             RST 08                
  7A09  cd5423         CALL 2354             
  7A0C  cd1910         CALL 1019             
  7A0F  d8             RET C                 
  7A10  c8             RET Z                 
L08_7A11:      ; vient de 08:7996
  7A11  cdb210         CALL 10B2             ; _OP5TOOP2
  7A14  1194c0         LD DE,C094            ; adresse de _OP2
  7A17  cdc023         CALL 23C0             
  7A1A  2ac0c0         LD HL,(C0C0)          ; _OP6
  7A1D  22c2c0         LD (C0C2),HL          ; _OP6EXPL
  7A20  af             XOR A                 
  7A21  f601           OR 01                 
  7A23  c9             RET                   

L08_7A24:      ; vient de 08:7926, 08:794F, 08:799A, 08:7C7D, 08:7C98
  7A24  22c0c0         LD (C0C0),HL          ; _OP6
  7A27  cdde6e         CALL 6EDE             
  7A2A  f7             RST 30                
  7A2B  c31611         JP 1116               ; _OP1TOOP5

L08_7A2E:      ; reprise après une erreur, filet posé en 08:7746
  7A2E  cd7823         CALL 2378             
  7A31  cd1079         CALL 7910             
  7A34  c3160f         JP 0F16               

L08_7A37:      ; 6 références
  7A37  ed4bc0c0       LD BC,(C0C0)          ; _OP6
  7A3B  cd7961         CALL 6179             
  7A3E  c9             RET                   

L08_7A3F:      ; vient de 00:361A
  7A3F  fdcb0fde       SET 3,(IY+15)         
  7A43  cdc946         CALL 46C9             
  7A46  cdae45         CALL 45AE             
  7A49  eb             EX DE,HL              
  7A4A  c3e77a         JP 7AE7               

L08_7A4D:      ; vient de 08:76E3, 08:7AF5
  7A4D  fdcb0f9e       RES 3,(IY+15)         
  7A51  fdcb13be       RES 7,(IY+19)         
  7A55  af             XOR A                 
  7A56  010000         LD BC,0000            
L08_7A59:      ; vient de 08:7AD5
  7A59  f5             PUSH AF               
  7A5A  c5             PUSH BC               
  7A5B  cd1712         CALL 1217             ; _OP3SET0
  7A5E  cdc946         CALL 46C9             
  7A61  cdae45         CALL 45AE             
  7A64  eb             EX DE,HL              
L08_7A65:      ; vient de 08:7A9E
  7A65  e5             PUSH HL               
  7A66  fdcb0f5e       BIT 3,(IY+15)         
  7A6A  2011           JR NZ,7A7D            
  7A6C  cde56e         CALL 6EE5             
  7A6F  cd6014         CALL 1460             
  7A72  2826           JR Z,7A9A             
  7A74  cd7c14         CALL 147C             
  7A77  2804           JR Z,7A7D             
  7A79  fdcb13fe       SET 7,(IY+19)         
L08_7A7D:      ; vient de 08:7A6A, 08:7A77
  7A7D  e1             POP HL                
  7A7E  c1             POP BC                
  7A7F  f1             POP AF                
  7A80  f5             PUSH AF               
  7A81  2004           JR NZ,7A87            
  7A83  03             INC BC                
  7A84  c5             PUSH BC               
  7A85  1814           JR 7A9B               

L08_7A87:      ; vient de 08:7A81
  7A87  0b             DEC BC                
  7A88  c5             PUSH BC               
  7A89  e5             PUSH HL               
  7A8A  cd1460         CALL 6014             
  7A8D  fdcb0f5e       BIT 3,(IY+15)         
  7A91  2007           JR NZ,7A9A            
  7A93  cda210         CALL 10A2             ; _OP3TOOP2
  7A96  f7             RST 30                
  7A97  cdaa10         CALL 10AA             ; _OP1TOOP3
L08_7A9A:      ; vient de 08:7A72, 08:7A91
  7A9A  e1             POP HL                
L08_7A9B:      ; vient de 08:7A85
  7A9B  2b             DEC HL                
  7A9C  7c             LD A,H                
  7A9D  b5             OR L                  
  7A9E  20c5           JR NZ,7A65            
  7AA0  c1             POP BC                
  7AA1  f1             POP AF                
  7AA2  c2d77a         JP NZ,7AD7            
  7AA5  c5             PUSH BC               
  7AA6  fdcb1566       BIT 4,(IY+21)         
  7AAA  203a           JR NZ,7AE6            
  7AAC  cd2c12         CALL 122C             ; _ZEROOP1
  7AAF  af             XOR A                 
  7AB0  fdcb155e       BIT 3,(IY+21)         
  7AB4  2803           JR Z,7AB9             
  7AB6  3a6bc5         LD A,(C56B)           
L08_7AB9:      ; vient de 08:7AB4
  7AB9  c626           ADD A,26              
  7ABB  67             LD H,A                
  7ABC  2e01           LD L,01               
  7ABE  228ac0         LD (C08A),HL          ; _OP1EXPM
  7AC1  d7             RST 10                
  7AC2  d40520         CALL NC,2005          ; _delvar
  7AC5  e1             POP HL                
  7AC6  e5             PUSH HL               
  7AC7  29             ADD HL,HL             
  7AC8  cd651f         CALL 1F65             ; _CREATESTRNG
  7ACB  eb             EX DE,HL              
  7ACC  78             LD A,B                
L08_7ACD:      ; vient de 08:7AF3
  7ACD  cdfa46         CALL 46FA             
  7AD0  c1             POP BC                
  7AD1  c5             PUSH BC               
  7AD2  03             INC BC                
  7AD3  f601           OR 01                 
  7AD5  1882           JR 7A59               

L08_7AD7:      ; vient de 08:7AA2
  7AD7  cde910         CALL 10E9             ; _OP3TOOP1
  7ADA  e1             POP HL                
  7ADB  fdcb0f5e       BIT 3,(IY+15)         
  7ADF  c0             RET NZ                
  7AE0  7c             LD A,H                
  7AE1  b5             OR L                  
  7AE2  caed0e         JP Z,0EED             
  7AE5  c9             RET                   

L08_7AE6:      ; vient de 08:7AAA
  7AE6  e1             POP HL                
L08_7AE7:      ; vient de 08:7A4A
  7AE7  e5             PUSH HL               
  7AE8  29             ADD HL,HL             
  7AE9  cd601f         CALL 1F60             
  7AEC  c5             PUSH BC               
  7AED  d5             PUSH DE               
  7AEE  cd4022         CALL 2240             
  7AF1  e1             POP HL                
  7AF2  f1             POP AF                
  7AF3  18d8           JR 7ACD               

L08_7AF5:      ; modèle 08h, droite médiane-médiane : points résumés X1 à Y3, puis a et b ; vient de 08:64C1
  7AF5  cd4d7a         CALL 7A4D             
  7AF8  110300         LD DE,0003            
  7AFB  cd0701         CALL 0107             
  7AFE  daed0e         JP C,0EED             
  7B01  e5             PUSH HL               
  7B02  cd4f22         CALL 224F             
  7B05  e1             POP HL                
  7B06  e5             PUSH HL               
  7B07  110100         LD DE,0001            
  7B0A  cd4560         CALL 6045             
  7B0D  21b5c0         LD HL,C0B5            ; adresse de _OP5
  7B10  cd2412         CALL 1224             
  7B13  d1             POP DE                
  7B14  d5             PUSH DE               
  7B15  210100         LD HL,0001            
  7B18  cd767c         CALL 7C76             
  7B1B  e5             PUSH HL               
  7B1C  210000         LD HL,0000            
  7B1F  22c2c0         LD (C0C2),HL          ; _OP6EXPL
  7B22  cd2112         CALL 1221             ; _OP1SET0
  7B25  cd4f22         CALL 224F             
L08_7B28:      ; vient de 08:7B4A
  7B28  cde410         CALL 10E4             ; _OP5TOOP1
  7B2B  cdbf11         CALL 11BF             ; _OP2SET3
  7B2E  ef             RST 28                
  7B2F  cd7023         CALL 2370             
  7B32  cd1910         CALL 1019             
  7B35  3015           JR NC,7B4C            
  7B37  cde410         CALL 10E4             ; _OP5TOOP1
  7B3A  cda023         CALL 23A0             
  7B3D  2ac0c0         LD HL,(C0C0)          ; _OP6
  7B40  22c2c0         LD (C0C2),HL          ; _OP6EXPL
  7B43  e1             POP HL                
  7B44  d1             POP DE                
  7B45  d5             PUSH DE               
  7B46  cd767c         CALL 7C76             
  7B49  e5             PUSH HL               
  7B4A  18dc           JR 7B28               

L08_7B4C:      ; vient de 08:7B35
  7B4C  e1             POP HL                
  7B4D  cdb47c         CALL 7CB4             
  7B50  22c4c0         LD (C0C4),HL          ; _OP6+4
  7B53  21b5c0         LD HL,C0B5            ; adresse de _OP5
  7B56  cd2412         CALL 1224             
  7B59  e1             POP HL                
  7B5A  e5             PUSH HL               
  7B5B  22c0c0         LD (C0C0),HL          ; _OP6
  7B5E  cd927c         CALL 7C92             
  7B61  e5             PUSH HL               
  7B62  210000         LD HL,0000            
  7B65  22c2c0         LD (C0C2),HL          ; _OP6EXPL
  7B68  cd2112         CALL 1221             ; _OP1SET0
  7B6B  cda023         CALL 23A0             
L08_7B6E:      ; vient de 08:7B8E
  7B6E  cde410         CALL 10E4             ; _OP5TOOP1
  7B71  cdbf11         CALL 11BF             ; _OP2SET3
  7B74  ef             RST 28                
  7B75  cd7023         CALL 2370             
  7B78  cd1910         CALL 1019             
  7B7B  3013           JR NC,7B90            
  7B7D  cde410         CALL 10E4             ; _OP5TOOP1
  7B80  cda023         CALL 23A0             
  7B83  2ac0c0         LD HL,(C0C0)          ; _OP6
  7B86  22c2c0         LD (C0C2),HL          ; _OP6EXPL
  7B89  e1             POP HL                
  7B8A  cd927c         CALL 7C92             
  7B8D  e5             PUSH HL               
  7B8E  18de           JR 7B6E               

L08_7B90:      ; vient de 08:7B7B
  7B90  e1             POP HL                
  7B91  cdb47c         CALL 7CB4             
  7B94  22c6c0         LD (C0C6),HL          ; _OP6+6
  7B97  ed5bc4c0       LD DE,(C0C4)          ; _OP6+4
  7B9B  b7             OR A                  
  7B9C  ed52           SBC HL,DE             
L08_7B9E:      ; vient de 08:7BA6
  7B9E  daed0e         JP C,0EED             
  7BA1  110200         LD DE,0002            
  7BA4  ed52           SBC HL,DE             
  7BA6  38f6           JR C,7B9E             
  7BA8  cd3622         CALL 2236             
  7BAB  3e19           LD A,19               
  7BAD  cd4e7c         CALL 7C4E             
  7BB0  3e1a           LD A,1A               
  7BB2  cd5f7c         CALL 7C5F             
  7BB5  3e1b           LD A,1B               
  7BB7  cd6b7c         CALL 7C6B             
  7BBA  cd076f         CALL 6F07             
  7BBD  2ac4c0         LD HL,(C0C4)          ; _OP6+4
  7BC0  110100         LD DE,0001            
  7BC3  cd4560         CALL 6045             
  7BC6  cd4023         CALL 2340             
  7BC9  3e1c           LD A,1C               
  7BCB  cd4e7c         CALL 7C4E             
  7BCE  ed5bc4c0       LD DE,(C0C4)          ; _OP6+4
  7BD2  13             INC DE                
  7BD3  2ac6c0         LD HL,(C0C6)          ; _OP6+6
  7BD6  2b             DEC HL                
  7BD7  cd4560         CALL 6045             
  7BDA  cd4023         CALL 2340             
  7BDD  3e1d           LD A,1D               
  7BDF  cd5f7c         CALL 7C5F             
  7BE2  ed5bc6c0       LD DE,(C0C6)          ; _OP6+6
  7BE6  e1             POP HL                
  7BE7  e5             PUSH HL               
  7BE8  cd4560         CALL 6045             
  7BEB  cd4023         CALL 2340             
  7BEE  3e1e           LD A,1E               
  7BF0  cd6b7c         CALL 7C6B             
  7BF3  212dc5         LD HL,C52D            
  7BF6  cd2030         CALL 3020             
  7BF9  cdaa10         CALL 10AA             ; _OP1TOOP3
  7BFC  2123c5         LD HL,C523            
  7BFF  e7             RST 20                
  7C00  210fc5         LD HL,C50F            
  7C03  cd2030         CALL 3020             
  7C06  cf             RST 08                
  7C07  cde910         CALL 10E9             ; _OP3TOOP1
  7C0A  cda439         CALL 39A4             ; _FPDIV
  7C0D  3e14           LD A,14               
  7C0F  cd297d         CALL 7D29             
  7C12  210fc5         LD HL,C50F            
  7C15  cd437c         CALL 7C43             
  7C18  21ddc4         LD HL,C4DD            
  7C1B  cd9411         CALL 1194             ; _MOV10TOOP2
  7C1E  ef             RST 28                
  7C1F  cd4f22         CALL 224F             
  7C22  212dc5         LD HL,C52D            
  7C25  cd437c         CALL 7C43             
  7C28  cdd621         CALL 21D6             
  7C2B  cd8c39         CALL 398C             ; _FPSUB
  7C2E  cdbf11         CALL 11BF             ; _OP2SET3
  7C31  cda439         CALL 39A4             ; _FPDIV
  7C34  3e15           LD A,15               
  7C36  cd297d         CALL 7D29             
  7C39  cd076f         CALL 6F07             
  7C3C  e1             POP HL                
  7C3D  cdf321         CALL 21F3             
  7C40  c3f021         JP 21F0               

L08_7C43:      ; OP1 = somme des trois nombres qui se suivent à partir de HL ; vient de 08:7C15, 08:7C25
  7C43  e7             RST 20                
  7C44  cd9411         CALL 1194             ; _MOV10TOOP2
  7C47  e5             PUSH HL               
  7C48  f7             RST 30                
  7C49  e1             POP HL                
  7C4A  cd1a30         CALL 301A             
  7C4D  c9             RET                   

L08_7C4E:      ; vient de 08:7BAD, 08:7BCB
  7C4E  f5             PUSH AF               
  7C4F  2ac4c0         LD HL,(C0C4)          ; _OP6+4
  7C52  110100         LD DE,0001            
L08_7C55:      ; vient de 08:7C69, 08:7C74
  7C55  cd6279         CALL 7962             
  7C58  f1             POP AF                
  7C59  cd297d         CALL 7D29             
  7C5C  c34023         JP 2340               

L08_7C5F:      ; vient de 08:7BB2, 08:7BDF
  7C5F  f5             PUSH AF               
  7C60  ed5bc4c0       LD DE,(C0C4)          ; _OP6+4
  7C64  13             INC DE                
  7C65  2ac6c0         LD HL,(C0C6)          ; _OP6+6
  7C68  2b             DEC HL                
  7C69  18ea           JR 7C55               

L08_7C6B:      ; vient de 08:7BB7, 08:7BF0
  7C6B  ed5bc6c0       LD DE,(C0C6)          ; _OP6+6
  7C6F  c1             POP BC                
  7C70  e1             POP HL                
  7C71  e5             PUSH HL               
  7C72  c5             PUSH BC               
  7C73  f5             PUSH AF               
  7C74  18df           JR 7C55               

L08_7C76:      ; vient de 08:7B18, 08:7B46, 08:7C8F
  7C76  d5             PUSH DE               
  7C77  e5             PUSH HL               
  7C78  cdb210         CALL 10B2             ; _OP5TOOP2
  7C7B  e1             POP HL                
  7C7C  e5             PUSH HL               
  7C7D  cd247a         CALL 7A24             
  7C80  d1             POP DE                
  7C81  13             INC DE                
  7C82  e1             POP HL                
  7C83  cd0701         CALL 0107             
  7C86  eb             EX DE,HL              
  7C87  d8             RET C                 
  7C88  d5             PUSH DE               
  7C89  e5             PUSH HL               
  7C8A  cda87c         CALL 7CA8             
  7C8D  e1             POP HL                
  7C8E  d1             POP DE                
  7C8F  28e5           JR Z,7C76             
  7C91  c9             RET                   

L08_7C92:      ; vient de 08:7B5E, 08:7B8A, 08:7CA5
  7C92  e5             PUSH HL               
  7C93  cdb210         CALL 10B2             ; _OP5TOOP2
  7C96  e1             POP HL                
  7C97  e5             PUSH HL               
  7C98  cd247a         CALL 7A24             
  7C9B  e1             POP HL                
  7C9C  2b             DEC HL                
  7C9D  7c             LD A,H                
  7C9E  b5             OR L                  
  7C9F  c8             RET Z                 
  7CA0  e5             PUSH HL               
  7CA1  cda87c         CALL 7CA8             
  7CA4  e1             POP HL                
  7CA5  28eb           JR Z,7C92             
  7CA7  c9             RET                   

L08_7CA8:      ; vient de 08:7C8A, 08:7CA1
  7CA8  e5             PUSH HL               
  7CA9  cd377a         CALL 7A37             
  7CAC  cf             RST 08                
  7CAD  c1             POP BC                
  7CAE  cd7961         CALL 6179             
  7CB1  c31910         JP 1019               

L08_7CB4:      ; vient de 08:7B4D, 08:7B91
  7CB4  2ac2c0         LD HL,(C0C2)          ; _OP6EXPL
  7CB7  7c             LD A,H                
  7CB8  b5             OR L                  
  7CB9  2821           JR Z,7CDC             
  7CBB  cde410         CALL 10E4             ; _OP5TOOP1
  7CBE  cd4f23         CALL 234F             
  7CC1  f7             RST 30                
  7CC2  cdbf11         CALL 11BF             ; _OP2SET3
  7CC5  ef             RST 28                
  7CC6  cd4f22         CALL 224F             
  7CC9  cd8723         CALL 2387             
  7CCC  cd6117         CALL 1761             
  7CCF  cf             RST 08                
  7CD0  cddb21         CALL 21DB             
  7CD3  cd1910         CALL 1019             
  7CD6  3804           JR C,7CDC             
  7CD8  2ac2c0         LD HL,(C0C2)          ; _OP6EXPL
  7CDB  c0             RET NZ                
L08_7CDC:      ; vient de 08:7CB9, 08:7CD6
  7CDC  2ac0c0         LD HL,(C0C0)          ; _OP6
  7CDF  c9             RET                   

L08_7CE0:      ; vient de 08:69FF, 08:6ADA, 08:6CE0
  7CE0  cdce18         CALL 18CE             ; _inc_ptr_ahl
  7CE3  cdce18         CALL 18CE             ; _inc_ptr_ahl
  7CE6  c9             RET                   

  7CE7  db 00h,FFh,FBh,25h,00h,00h,00h,00h,00h,00h   ; nombre 2.5e-1

  7CF1  db 00h,FFh,FBh,75h,00h,00h,00h,00h,00h,00h   ; nombre 7.5e-1

L08_7CFB:      ; copie dans OP1 la valeur placée en 7e position depuis le sommet de la pile des valeurs ; vient de 08:66D5, 08:6892, 08:6A3F, 08:6AC2, 08:772A
  7CFB  0e46           LD C,46               
L08_7CFD:      ; vient de 08:7D08, 08:7D0C, 08:7D10, 08:7D14
  7CFD  1189c0         LD DE,C089            ; adresse de _OP1
L08_7D00:      ; vient de 08:7D1B
  7D00  2a8dd2         LD HL,(D28D)          
  7D03  c35c23         JP 235C               

L08_7D06:      ; copie dans OP1 la valeur placée en 8e position depuis le sommet de la pile des valeurs ; vient de 08:6D74
  7D06  0e50           LD C,50               
  7D08  18f3           JR 7CFD               

L08_7D0A:      ; copie dans OP1 la valeur placée en 10e position depuis le sommet de la pile des valeurs ; vient de 08:6D6E
  7D0A  0e64           LD C,64               
  7D0C  18ef           JR 7CFD               

L08_7D0E:      ; copie dans OP1 la valeur placée en 9e position depuis le sommet de la pile des valeurs ; vient de 08:6B37
  7D0E  0e5a           LD C,5A               
  7D10  18eb           JR 7CFD               

L08_7D12:      ; copie dans OP1 la valeur placée en 11e position depuis le sommet de la pile des valeurs ; vient de 08:6D39
  7D12  0e6e           LD C,6E               
  7D14  18e7           JR 7CFD               

L08_7D16:      ; copie dans OP2 la valeur placée en 6e position depuis le sommet de la pile des valeurs ; vient de 08:6883, 08:689C, 08:6972
  7D16  0e3c           LD C,3C               
L08_7D18:      ; vient de 08:7D1F, 08:7D23, 08:7D27
  7D18  1194c0         LD DE,C094            ; adresse de _OP2
  7D1B  18e3           JR 7D00               

L08_7D1D:      ; copie dans OP2 la valeur placée en 7e position depuis le sommet de la pile des valeurs ; vient de 08:6986
  7D1D  0e46           LD C,46               
  7D1F  18f7           JR 7D18               

L08_7D21:      ; copie dans OP2 la valeur placée en 8e position depuis le sommet de la pile des valeurs ; vient de 08:697C
  7D21  0e50           LD C,50               
  7D23  18f3           JR 7D18               

L08_7D25:      ; copie dans OP2 la valeur placée en 5e position depuis le sommet de la pile des valeurs ; vient de 08:6993, 08:78C7
  7D25  0e32           LD C,32               
  7D27  18ef           JR 7D18               

L08_7D29:      ; range OP1 dans le résultat statistique de rang A ; 29 références
  7D29  f5             PUSH AF               
  7D2A  cd1216         CALL 1612             
  7D2D  f1             POP AF                
  7D2E  cd417d         CALL 7D41             
  7D31  eb             EX DE,HL              
  7D32  c39a11         JP 119A               ; _MOVFROP1

L08_7D35:      ; copie dans OP1 le résultat statistique de rang A ; vient de 00:2AE6
  7D35  cd417d         CALL 7D41             
  7D38  e7             RST 20                
  7D39  c9             RET                   

L08_7D3A:      ; adresse du résultat statistique de rang A ; erreur UNDEFINED si les résultats ne sont pas à jour ; vient de 00:314C
  7D3A  fdcb1d76       BIT 6,(IY+29)         
  7D3E  cac00e         JP Z,0EC0             
L08_7D41:      ; rend dans HL l'adresse du résultat statistique de rang A : C415h + 10 × A ; vient de 08:7D2E, 08:7D35
  7D41  6f             LD L,A                
  7D42  2600           LD H,00               
  7D44  cdbd0f         CALL 0FBD             
  7D47  1115c4         LD DE,C415            
  7D4A  19             ADD HL,DE             
  7D4B  c9             RET                   

  7D4C  cd7e10         CALL 107E             ; _OP1TOOP4
  7D4F  cf             RST 08                
  7D50  f5             PUSH AF               
  7D51  3d             DEC A                 
  7D52  2806           JR Z,7D5A             
  7D54  cdce2a         CALL 2ACE             
  7D57  cd4f23         CALL 234F             
L08_7D5A:      ; vient de 08:7D52 ; non atteint par le parcours
  7D5A  cdd42a         CALL 2AD4             
  7D5D  cddf10         CALL 10DF             ; _OP4TOOP1
  7D60  f1             POP AF                
  7D61  c9             RET                   

L08_7D62:      ; vient de 00:3D1C
  7D62  cd717d         CALL 7D71             
  7D65  cd9e7d         CALL 7D9E             
  7D68  cdee00         CALL 00EE             
  7D6B  c2de7d         JP NZ,7DDE            
  7D6E  c36e24         JP 246E               

L08_7D71:      ; vient de 08:7D62
  7D71  218dc5         LD HL,C58D            
  7D74  3e00           LD A,00               
  7D76  4f             LD C,A                
  7D77  1e00           LD E,00               
  7D79  16fc           LD D,FC               
  7D7B  cdd17d         CALL 7DD1             
L08_7D7E:      ; vient de 08:7D86, 08:7D9B
  7D7E  cd0701         CALL 0107             
  7D81  2805           JR Z,7D88             
  7D83  71             LD (HL),C             
  7D84  0c             INC C                 
  7D85  23             INC HL                
  7D86  18f6           JR 7D7E               

L08_7D88:      ; vient de 08:7D81
  7D88  fe00           CP 00                 
  7D8A  2004           JR NZ,7D90            
  7D8C  1e00           LD E,00               
  7D8E  16c0           LD D,C0               
L08_7D90:      ; vient de 08:7D8A
  7D90  3c             INC A                 
  7D91  fe08           CP 08                 
  7D93  2808           JR Z,7D9D             
  7D95  cdd17d         CALL 7DD1             
  7D98  210080         LD HL,8000            
  7D9B  18e1           JR 7D7E               

L08_7D9D:      ; vient de 08:7D93
  7D9D  c9             RET                   

L08_7D9E:      ; vient de 08:7D65
  7D9E  218dc5         LD HL,C58D            
  7DA1  3e00           LD A,00               
  7DA3  47             LD B,A                
  7DA4  1e00           LD E,00               
  7DA6  16fc           LD D,FC               
  7DA8  cdd17d         CALL 7DD1             
L08_7DAB:      ; vient de 08:7DB9, 08:7DCE
  7DAB  cd0701         CALL 0107             
  7DAE  280b           JR Z,7DBB             
  7DB0  4e             LD C,(HL)             
  7DB1  f5             PUSH AF               
  7DB2  78             LD A,B                
  7DB3  b9             CP C                  
  7DB4  2022           JR NZ,7DD8            
  7DB6  04             INC B                 
  7DB7  f1             POP AF                
  7DB8  23             INC HL                
  7DB9  18f0           JR 7DAB               

L08_7DBB:      ; vient de 08:7DAE
  7DBB  fe00           CP 00                 
  7DBD  2004           JR NZ,7DC3            
  7DBF  1e00           LD E,00               
  7DC1  16c0           LD D,C0               
L08_7DC3:      ; vient de 08:7DBD
  7DC3  3c             INC A                 
  7DC4  fe08           CP 08                 
  7DC6  2808           JR Z,7DD0             
  7DC8  cdd17d         CALL 7DD1             
  7DCB  210080         LD HL,8000            
  7DCE  18db           JR 7DAB               

L08_7DD0:      ; vient de 08:7DC6
  7DD0  c9             RET                   

L08_7DD1:      ; vient de 08:7D7B, 08:7D95, 08:7DA8, 08:7DC8
  7DD1  c640           ADD A,40              
  7DD3  d306           OUT (06),A            ; écriture port 6 : page en 8000h
  7DD5  d640           SUB 40                
  7DD7  c9             RET                   

L08_7DD8:      ; vient de 08:7DB4
  7DD8  218f26         LD HL,268F            
  7DDB  c38a7e         JP 7E8A               

L08_7DDE:      ; vient de 00:3D10, 08:7D6B
  7DDE  fdcb09a6       RES 4,(IY+9)          ; onInterrupt (onflags)
  7DE2  3eff           LD A,FF               
  7DE4  cd767e         CALL 7E76             
  7DE7  97             SUB A                 
  7DE8  cd767e         CALL 7E76             
  7DEB  2100fc         LD HL,FC00            
  7DEE  0e20           LD C,20               
L08_7DF0:      ; vient de 08:7DFB
  7DF0  3e55           LD A,55               
  7DF2  cd6f7e         CALL 7E6F             
  7DF5  3eaa           LD A,AA               
  7DF7  cd6f7e         CALL 7E6F             
  7DFA  0d             DEC C                 
  7DFB  20f3           JR NZ,7DF0            
  7DFD  cd4e3e         CALL 3E4E             ; _getkey
  7E00  b7             OR A                  
  7E01  2829           JR Z,7E2C             
  7E03  2100fc         LD HL,FC00            
  7E06  0e20           LD C,20               
L08_7E08:      ; vient de 08:7E11
  7E08  97             SUB A                 
  7E09  cd6f7e         CALL 7E6F             
  7E0C  3d             DEC A                 
  7E0D  cd6f7e         CALL 7E6F             
  7E10  0d             DEC C                 
  7E11  20f5           JR NZ,7E08            
  7E13  cd4e3e         CALL 3E4E             ; _getkey
  7E16  b7             OR A                  
  7E17  2813           JR Z,7E2C             
  7E19  3eaa           LD A,AA               
  7E1B  cd767e         CALL 7E76             
  7E1E  0e1f           LD C,1F               
L08_7E20:      ; vient de 08:7E2A
  7E20  79             LD A,C                
  7E21  d302           OUT (02),A            ; écriture port 2 : contraste
  7E23  cd4e3e         CALL 3E4E             ; _getkey
  7E26  b7             OR A                  
  7E27  2803           JR Z,7E2C             
  7E29  0d             DEC C                 
  7E2A  20f4           JR NZ,7E20            
L08_7E2C:      ; vient de 08:7E01, 08:7E17, 08:7E27, 08:7E87
  7E2C  fdcb09a6       RES 4,(IY+9)          ; onInterrupt (onflags)
  7E30  cdee3d         CALL 3DEE             ; _clrScrn
  7E33  3a08c0         LD A,(C008)           
  7E36  d302           OUT (02),A            ; écriture port 2 : contraste
  7E38  dd21a47e       LD IX,7EA4            
  7E3C  0631           LD B,31               
L08_7E3E:      ; vient de 08:7E5F
  7E3E  210307         LD HL,0703            
  7E41  220fc0         LD (C00F),HL          ; _curRow
  7E44  dd6e01         LD L,(IX+1)           
  7E47  2600           LD H,00               
  7E49  af             XOR A                 
  7E4A  cd0a3d         CALL 3D0A             
L08_7E4D:      ; vient de 08:7E59
  7E4D  cd4502         CALL 0245             
  7E50  cdee00         CALL 00EE             
  7E53  c2330d         JP NZ,0D33            
  7E56  ddbe00         CP (IX+0)             
  7E59  20f2           JR NZ,7E4D            
  7E5B  dd23           INC IX                
  7E5D  dd23           INC IX                
  7E5F  10dd           DJNZ 7E3E             
  7E61  cdee3d         CALL 3DEE             ; _clrScrn
  7E64  210309         LD HL,0903            
  7E67  220fc0         LD (C00F),HL          ; _curRow
  7E6A  214d26         LD HL,264D            
  7E6D  182c           JR 7E9B               

L08_7E6F:      ; vient de 08:7DF2, 08:7DF7, 08:7E09, 08:7E0D
  7E6F  0610           LD B,10               
L08_7E71:      ; vient de 08:7E73
  7E71  77             LD (HL),A             
  7E72  23             INC HL                
  7E73  10fc           DJNZ 7E71             
  7E75  c9             RET                   

L08_7E76:      ; vient de 08:7DE4, 08:7DE8, 08:7E1B
  7E76  2100fc         LD HL,FC00            
  7E79  1101fc         LD DE,FC01            
  7E7C  01ff03         LD BC,03FF            
  7E7F  77             LD (HL),A             
  7E80  edb0           LDIR                  
  7E82  cd4e3e         CALL 3E4E             ; _getkey
  7E85  e1             POP HL                
  7E86  b7             OR A                  
  7E87  28a3           JR Z,7E2C             
  7E89  e9             JP (HL)               

L08_7E8A:      ; affiche « FAIL » ; vient de 00:3D16, 08:7DDB
  7E8A  e5             PUSH HL               
  7E8B  cdee3d         CALL 3DEE             ; _clrScrn
  7E8E  210307         LD HL,0703            
  7E91  220fc0         LD (C00F),HL          ; _curRow
  7E94  e1             POP HL                
  7E95  cdd03d         CALL 3DD0             ; _puts
  7E98  21c525         LD HL,25C5            
L08_7E9B:      ; vient de 08:7E6D
  7E9B  cdd03d         CALL 3DD0             ; _puts
  7E9E  cd4e3e         CALL 3E4E             ; _getkey
  7EA1  c3330d         JP 0D33               

; Test du clavier : 49 couples, code de touche attendu puis nombre affiché
  7EA4  db 35h,0Bh,34h,0Ch,33h,0Dh,32h,0Eh,31h,0Fh,36h,15h,37h,16h,38h,17h
  7EB4  db 02h,18h,04h,19h,03h,1Ah,30h,1Fh,28h,20h,20h,21h,01h,22h,2Fh,29h
  7EC4  db 27h,2Ah,1Fh,2Bh,17h,2Ch,0Fh,2Dh,2Eh,33h,26h,34h,1Eh,35h,16h,36h
  7ED4  db 0Eh,37h,2Dh,3Dh,25h,3Eh,1Dh,3Fh,15h,40h,0Dh,41h,2Ch,47h,24h,48h
  7EE4  db 1Ch,49h,14h,4Ah,0Ch,4Bh,2Bh,51h,23h,52h,1Bh,53h,13h,54h,0Bh,55h
  7EF4  db 2Ah,5Bh,22h,5Ch,1Ah,5Dh,12h,5Eh,0Ah,5Fh,21h,66h,19h,67h,11h,68h
  7F04  db 09h,69h

_getky:      ; getKy : lit et efface C006h, traduit le code de balayage par la table 7F21h, nombre dans OP1 ; vient de 00:313A
  7F06  2106c0         LD HL,C006            
  7F09  7e             LD A,(HL)             
  7F0A  b7             OR A                  
  7F0B  2004           JR NZ,7F11            
  7F0D  67             LD H,A                
  7F0E  6f             LD L,A                
  7F0F  180a           JR 7F1B               

L08_7F11:      ; vient de 08:7F0B
  7F11  5f             LD E,A                
  7F12  1600           LD D,00               
  7F14  72             LD (HL),D             
  7F15  21207f         LD HL,7F20            
  7F18  19             ADD HL,DE             
  7F19  6e             LD L,(HL)             
  7F1A  62             LD H,D                
L08_7F1B:      ; vient de 08:7F0F
  7F1B  cdd417         CALL 17D4             
  7F1E  c34502         JP 0245               

; getKy : nombre rendu pour chaque code de balayage 01h à 38h (dizaines = rangée, unités = colonne)
  7F21  db 22h,18h,1Ah,19h,00h,00h,00h,00h,69h,5Fh,55h,4Bh,41h,37h,2Dh,00h
  7F31  db 68h,5Eh,54h,4Ah,40h,36h,2Ch,00h,67h,5Dh,53h,49h,3Fh,35h,2Bh,21h
  7F41  db 66h,5Ch,52h,48h,3Eh,34h,2Ah,20h,00h,5Bh,51h,47h,3Dh,33h,29h,1Fh
  7F51  db 0Fh,0Eh,0Dh,0Ch,0Bh,15h,16h,17h

  7F59  ds 167, FFh            ; remplissage

