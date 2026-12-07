; TI-86, ROM prototype 1.6 avec chargeur flash : page 07 (fichier 1C000 a 1FFFF)
; adresses CPU : 4000h à 7FFFh quand le port 5 vaut 07h
; code atteint par le parcours, code non atteint (marqué), et données typées : chaque octet de la page est classé

L07_4000:      ; vient de 00:37FA
  4000  d7             RST 10                
  4001  e5             PUSH HL               
  4002  78             LD A,B                
  4003  eb             EX DE,HL              
  4004  cd943d         CALL 3D94             
  4007  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  400A  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  400D  eb             EX DE,HL              
  400E  3a89c0         LD A,(C089)           ; _OP1
  4011  e61e           AND 1E                
  4013  fe04           CP 04                 
  4015  c47816         CALL NZ,1678          
  4018  7c             LD A,H                
  4019  b5             OR L                  
  401A  2003           JR NZ,401F            
  401C  e1             POP HL                
  401D  182c           JR 404B               

L07_401F:      ; vient de 07:401A
  401F  cdbd0f         CALL 0FBD             
  4022  e5             PUSH HL               
  4023  c5             PUSH BC               
  4024  cd1235         CALL 3512             
L07_4027:      ; vient de 07:4042
  4027  cd8018         CALL 1880             ; _load_ram_ahl
  402A  cb86           RES 0,(HL)            
  402C  cd0e36         CALL 360E             ; _ABS_MOV10B
  402F  c1             POP BC                
  4030  0b             DEC BC                
  4031  78             LD A,B                
  4032  b1             OR C                  
  4033  280f           JR Z,4044             
  4035  c5             PUSH BC               
  4036  010a00         LD BC,000A            
  4039  cd1235         CALL 3512             
  403C  09             ADD HL,BC             
  403D  ce00           ADC A,00              
  403F  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  4042  18e3           JR 4027               

L07_4044:      ; vient de 07:4033
  4044  cdfc35         CALL 35FC             
  4047  d1             POP DE                
  4048  cd7c20         CALL 207C             
L07_404B:      ; vient de 07:401D
  404B  e1             POP HL                
  404C  cd2522         CALL 2225             ; _RAM_PAGE_7
  404F  cb86           RES 0,(HL)            
  4051  2189c0         LD HL,C089            ; adresse de _OP1
  4054  cb86           RES 0,(HL)            
  4056  c9             RET                   

L07_4057:      ; vient de 00:2A86
  4057  e5             PUSH HL               
  4058  d7             RST 10                
  4059  e61f           AND 1F                
  405B  c1             POP BC                
  405C  c5             PUSH BC               
  405D  cd261a         CALL 1A26             
  4060  e1             POP HL                
  4061  e5             PUSH HL               
  4062  cd7816         CALL 1678             
  4065  e5             PUSH HL               
  4066  d7             RST 10                
  4067  cd2d17         CALL 172D             
  406A  e601           AND 01                
  406C  2803           JR Z,4071             
  406E  cdfb16         CALL 16FB             
L07_4071:      ; vient de 07:406C
  4071  eb             EX DE,HL              
  4072  78             LD A,B                
  4073  cdfe36         CALL 36FE             
  4076  cd943d         CALL 3D94             
  4079  ed539fc0       LD (C09F),DE          ; _OP3
  407D  eb             EX DE,HL              
  407E  cd7816         CALL 1678             
  4081  d1             POP DE                
  4082  eb             EX DE,HL              
  4083  b7             OR A                  
  4084  ed52           SBC HL,DE             
  4086  2808           JR Z,4090             
  4088  3806           JR C,4090             
  408A  cdc241         CALL 41C2             
  408D  cd1a24         CALL 241A             
L07_4090:      ; vient de 07:4086, 07:4088
  4090  e1             POP HL                
  4091  ed4b9fc0       LD BC,(C09F)          ; _OP3
  4095  78             LD A,B                
  4096  94             SUB H                 
  4097  3853           JR C,40EC             
  4099  47             LD B,A                
  409A  cdb841         CALL 41B8             
  409D  4f             LD C,A                
  409E  c5             PUSH BC               
  409F  3862           JR C,4103             
  40A1  e5             PUSH HL               
  40A2  cd9641         CALL 4196             
  40A5  c1             POP BC                
  40A6  0c             INC C                 
  40A7  e1             POP HL                
  40A8  45             LD B,L                
L07_40A9:      ; vient de 00:2A8C, 07:40F9
  40A9  c5             PUSH BC               
  40AA  cdd041         CALL 41D0             
  40AD  2002           JR NZ,40B1            
  40AF  c1             POP BC                
  40B0  c9             RET                   

L07_40B1:      ; vient de 07:40AD
  40B1  47             LD B,A                
  40B2  cd0819         CALL 1908             
  40B5  f5             PUSH AF               
  40B6  e5             PUSH HL               
L07_40B7:      ; vient de 07:40D2
  40B7  c5             PUSH BC               
  40B8  d5             PUSH DE               
  40B9  cdf836         CALL 36F8             
  40BC  eb             EX DE,HL              
  40BD  cd5435         CALL 3554             
  40C0  d1             POP DE                
  40C1  d5             PUSH DE               
  40C2  cde31f         CALL 1FE3             
  40C5  d1             POP DE                
  40C6  c1             POP BC                
  40C7  cd0819         CALL 1908             
  40CA  b7             OR A                  
  40CB  ed52           SBC HL,DE             
  40CD  de00           SBC A,00              
  40CF  cdab46         CALL 46AB             
  40D2  10e3           DJNZ 40B7             
  40D4  e1             POP HL                
  40D5  f1             POP AF                
  40D6  cdab46         CALL 46AB             
  40D9  ed4b7ad2       LD BC,(D27A)          
  40DD  cdf836         CALL 36F8             
  40E0  eb             EX DE,HL              
  40E1  2600           LD H,00               
  40E3  cd8120         CALL 2081             
  40E6  cdf836         CALL 36F8             
  40E9  c3b041         JP 41B0               

L07_40EC:      ; vient de 07:4097
  40EC  7c             LD A,H                
  40ED  90             SUB B                 
  40EE  47             LD B,A                
  40EF  cdb841         CALL 41B8             
  40F2  4f             LD C,A                
  40F3  c5             PUSH BC               
  40F4  3867           JR C,415D             
  40F6  41             LD B,C                
  40F7  4d             LD C,L                
  40F8  0c             INC C                 
  40F9  cda940         CALL 40A9             
  40FC  c1             POP BC                
  40FD  3aa0c0         LD A,(C0A0)           ; _OP3EXPM
  4100  4f             LD C,A                
  4101  1867           JR 416A               

L07_4103:      ; vient de 07:409F
  4103  cd9641         CALL 4196             
  4106  c1             POP BC                
  4107  41             LD B,C                
  4108  3a9fc0         LD A,(C09F)           ; _OP3
  410B  4f             LD C,A                
L07_410C:      ; vient de 00:2A92, 07:4162
  410C  c5             PUSH BC               
  410D  cdd041         CALL 41D0             
  4110  2002           JR NZ,4114            
  4112  c1             POP BC                
  4113  c9             RET                   

L07_4114:      ; vient de 07:4110
  4114  47             LD B,A                
  4115  0c             INC C                 
  4116  c5             PUSH BC               
  4117  d5             PUSH DE               
  4118  cd1a24         CALL 241A             
  411B  d1             POP DE                
  411C  c1             POP BC                
  411D  cd0819         CALL 1908             
  4120  f5             PUSH AF               
  4121  e5             PUSH HL               
L07_4122:      ; vient de 07:4146
  4122  c5             PUSH BC               
  4123  d5             PUSH DE               
  4124  cdf836         CALL 36F8             
  4127  eb             EX DE,HL              
  4128  cd5435         CALL 3554             
  412B  eb             EX DE,HL              
  412C  e1             POP HL                
  412D  e5             PUSH HL               
  412E  cd561d         CALL 1D56             
  4131  c1             POP BC                
  4132  c5             PUSH BC               
  4133  f5             PUSH AF               
  4134  cd0819         CALL 1908             
  4137  09             ADD HL,BC             
  4138  ce00           ADC A,00              
  413A  cdab46         CALL 46AB             
  413D  f1             POP AF                
  413E  e1             POP HL                
  413F  e5             PUSH HL               
  4140  b7             OR A                  
  4141  cd0f42         CALL 420F             
  4144  d1             POP DE                
  4145  c1             POP BC                
  4146  10da           DJNZ 4122             
  4148  e1             POP HL                
  4149  f1             POP AF                
  414A  cdab46         CALL 46AB             
  414D  ed4b7ad2       LD BC,(D27A)          
  4151  cdf836         CALL 36F8             
  4154  eb             EX DE,HL              
  4155  cdee20         CALL 20EE             
  4158  cdf836         CALL 36F8             
  415B  1832           JR 418F               

L07_415D:      ; vient de 07:40F4
  415D  41             LD B,C                
  415E  3a9fc0         LD A,(C09F)           ; _OP3
  4161  4f             LD C,A                
  4162  cd0c41         CALL 410C             
  4165  c1             POP BC                
  4166  3aa0c0         LD A,(C0A0)           ; _OP3EXPM
  4169  4f             LD C,A                
L07_416A:      ; vient de 00:31A6, 07:4101
  416A  cde341         CALL 41E3             
  416D  c8             RET Z                 
  416E  c5             PUSH BC               
  416F  e5             PUSH HL               
  4170  41             LD B,C                
  4171  04             INC B                 
  4172  c5             PUSH BC               
  4173  cd1a24         CALL 241A             
  4176  c1             POP BC                
  4177  cdf836         CALL 36F8             
  417A  eb             EX DE,HL              
  417B  cd4e35         CALL 354E             
  417E  eb             EX DE,HL              
  417F  e1             POP HL                
  4180  e5             PUSH HL               
  4181  cd481d         CALL 1D48             
  4184  e1             POP HL                
  4185  b7             OR A                  
  4186  cd0f42         CALL 420F             
  4189  cdf836         CALL 36F8             
  418C  cdce18         CALL 18CE             ; _inc_ptr_ahl
L07_418F:      ; vient de 07:415B
  418F  cd8018         CALL 1880             ; _load_ram_ahl
  4192  f1             POP AF                
  4193  86             ADD A,(HL)            
  4194  77             LD (HL),A             
  4195  c9             RET                   

L07_4196:      ; vient de 07:40A2, 07:4103
  4196  4c             LD C,H                
  4197  0c             INC C                 
L07_4198:      ; vient de 00:2A98
  4198  cde341         CALL 41E3             
  419B  c8             RET Z                 
  419C  c5             PUSH BC               
  419D  e5             PUSH HL               
  419E  41             LD B,C                
  419F  cdf836         CALL 36F8             
  41A2  eb             EX DE,HL              
  41A3  cd4e35         CALL 354E             
  41A6  d1             POP DE                
  41A7  cd7c20         CALL 207C             
  41AA  cdf836         CALL 36F8             
  41AD  cdce18         CALL 18CE             ; _inc_ptr_ahl
L07_41B0:      ; vient de 07:40E9
  41B0  c1             POP BC                
  41B1  cd8018         CALL 1880             ; _load_ram_ahl
  41B4  7e             LD A,(HL)             
  41B5  90             SUB B                 
  41B6  77             LD (HL),A             
  41B7  c9             RET                   

L07_41B8:      ; vient de 07:409A, 07:40EF
  41B8  79             LD A,C                
  41B9  95             SUB L                 
  41BA  d0             RET NC                
  41BB  7d             LD A,L                
  41BC  91             SUB C                 
  41BD  37             SCF                   
  41BE  c9             RET                   

L07_41BF:      ; vient de 07:41D4, 07:41EE
  41BF  68             LD L,B                
  41C0  2600           LD H,00               
L07_41C2:      ; vient de 07:408A, 07:4377
  41C2  cdbd0f         CALL 0FBD             
L07_41C5:      ; vient de 07:41CD
  41C5  dac40e         JP C,0EC4             
  41C8  cdf616         CALL 16F6             
  41CB  c8             RET Z                 
  41CC  29             ADD HL,HL             
  41CD  38f6           JR C,41C5             
  41CF  c9             RET                   

L07_41D0:      ; vient de 07:40AA, 07:410D
  41D0  78             LD A,B                
  41D1  b7             OR A                  
  41D2  c8             RET Z                 
  41D3  c5             PUSH BC               
  41D4  cdbf41         CALL 41BF             
  41D7  eb             EX DE,HL              
  41D8  cdf836         CALL 36F8             
  41DB  cdce18         CALL 18CE             ; _inc_ptr_ahl
  41DE  cd211c         CALL 1C21             ; _GETB_AHL
  41E1  1811           JR 41F4               

L07_41E3:      ; vient de 07:416A, 07:4198
  41E3  78             LD A,B                
  41E4  b7             OR A                  
  41E5  c8             RET Z                 
  41E6  c5             PUSH BC               
  41E7  cdf836         CALL 36F8             
  41EA  cd8018         CALL 1880             ; _load_ram_ahl
  41ED  46             LD B,(HL)             
  41EE  cdbf41         CALL 41BF             
  41F1  eb             EX DE,HL              
  41F2  f1             POP AF                
  41F3  f5             PUSH AF               
L07_41F4:      ; vient de 07:41E1
  41F4  47             LD B,A                
  41F5  210000         LD HL,0000            
L07_41F8:      ; vient de 07:41FC
  41F8  19             ADD HL,DE             
  41F9  dac40e         JP C,0EC4             
  41FC  10fa           DJNZ 41F8             
  41FE  d5             PUSH DE               
  41FF  116400         LD DE,0064            
  4202  19             ADD HL,DE             
  4203  dac40e         JP C,0EC4             
  4206  ed52           SBC HL,DE             
  4208  d1             POP DE                
  4209  227ad2         LD (D27A),HL          
  420C  05             DEC B                 
  420D  c1             POP BC                
  420E  c9             RET                   

L07_420F:      ; vient de 07:4141, 07:4186, 07:4390
  420F  f5             PUSH AF               
  4210  eb             EX DE,HL              
  4211  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  4214  19             ADD HL,DE             
  4215  ce00           ADC A,00              
  4217  47             LD B,A                
  4218  f1             POP AF                
  4219  e5             PUSH HL               
  421A  c5             PUSH BC               
  421B  f5             PUSH AF               
  421C  cd4f22         CALL 224F             
  421F  cdf616         CALL 16F6             
  4222  2022           JR NZ,4246            
L07_4224:      ; vient de 07:4244
  4224  f1             POP AF                
  4225  f5             PUSH AF               
  4226  3005           JR NC,422D            
  4228  cdc711         CALL 11C7             ; _op1set1
  422B  1803           JR 4230               

L07_422D:      ; vient de 07:4226
  422D  cd2112         CALL 1221             ; _OP1SET0
L07_4230:      ; vient de 07:422B
  4230  cd1436         CALL 3614             ; _ABS_MOVFROP1
  4233  cdfc35         CALL 35FC             
  4236  eb             EX DE,HL              
  4237  47             LD B,A                
  4238  f1             POP AF                
  4239  e1             POP HL                
  423A  7c             LD A,H                
  423B  e1             POP HL                
  423C  e5             PUSH HL               
  423D  f5             PUSH AF               
  423E  f5             PUSH AF               
  423F  cd261c         CALL 1C26             
  4242  2827           JR Z,426B             
  4244  18de           JR 4224               

L07_4246:      ; vient de 07:4222, 07:4269
  4246  f1             POP AF                
  4247  f5             PUSH AF               
  4248  21890f         LD HL,0F89            
  424B  3003           JR NC,4250            
  424D  217f0f         LD HL,0F7F            
L07_4250:      ; vient de 07:424B
  4250  e7             RST 20                
  4251  e5             PUSH HL               
  4252  cd1436         CALL 3614             ; _ABS_MOVFROP1
  4255  e1             POP HL                
  4256  e7             RST 20                
  4257  cd1436         CALL 3614             ; _ABS_MOVFROP1
  425A  cdfc35         CALL 35FC             
  425D  eb             EX DE,HL              
  425E  47             LD B,A                
  425F  f1             POP AF                
  4260  e1             POP HL                
  4261  7c             LD A,H                
  4262  e1             POP HL                
  4263  e5             PUSH HL               
  4264  f5             PUSH AF               
  4265  f5             PUSH AF               
  4266  cd261c         CALL 1C26             
  4269  20db           JR NZ,4246            
L07_426B:      ; vient de 07:4242
  426B  f1             POP AF                
  426C  e1             POP HL                
  426D  e1             POP HL                
  426E  cddb21         CALL 21DB             
  4271  c9             RET                   

L07_4272:      ; vient de 00:317C
  4272  0602           LD B,02               
  4274  1802           JR 4278               

L07_4276:      ; vient de 00:3182
  4276  0606           LD B,06               
L07_4278:      ; vient de 07:4274, 07:433A
  4278  cd463d         CALL 3D46             
  427B  4f             LD C,A                
  427C  78             LD A,B                
  427D  41             LD B,C                
  427E  cd0021         CALL 2100             
  4281  1b             DEC DE                
  4282  1b             DEC DE                
  4283  d5             PUSH DE               
  4284  d5             PUSH DE               
  4285  eb             EX DE,HL              
  4286  116400         LD DE,0064            
  4289  19             ADD HL,DE             
  428A  dac40e         JP C,0EC4             
  428D  d1             POP DE                
  428E  19             ADD HL,DE             
  428F  dac40e         JP C,0EC4             
  4292  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  4295  c608           ADD A,08              
  4297  5f             LD E,A                
  4298  1600           LD D,00               
  429A  19             ADD HL,DE             
  429B  dac40e         JP C,0EC4             
  429E  d1             POP DE                
  429F  eb             EX DE,HL              
  42A0  cd1a24         CALL 241A             
  42A3  cd4c3d         CALL 3D4C             
  42A6  cdce18         CALL 18CE             ; _inc_ptr_ahl
  42A9  cdce18         CALL 18CE             ; _inc_ptr_ahl
  42AC  19             ADD HL,DE             
  42AD  ce00           ADC A,00              
  42AF  eb             EX DE,HL              
  42B0  cd481d         CALL 1D48             
  42B3  eb             EX DE,HL              
  42B4  f5             PUSH AF               
  42B5  e5             PUSH HL               
  42B6  29             ADD HL,HL             
  42B7  8f             ADC A,A               
  42B8  ed5beec0       LD DE,(C0EE)          
  42BC  f5             PUSH AF               
  42BD  3aedc0         LD A,(C0ED)           
  42C0  47             LD B,A                
  42C1  f1             POP AF                
  42C2  cde218         CALL 18E2             ; _inc_ptr_bde
  42C5  cde218         CALL 18E2             ; _inc_ptr_bde
  42C8  b7             OR A                  
  42C9  ed52           SBC HL,DE             
  42CB  98             SBC A,B               
L07_42CC:      ; vient de 07:432D
  42CC  d1             POP DE                
  42CD  c1             POP BC                
  42CE  f5             PUSH AF               
  42CF  e5             PUSH HL               
  42D0  eb             EX DE,HL              
  42D1  78             LD A,B                
  42D2  110a00         LD DE,000A            
  42D5  b7             OR A                  
  42D6  ed52           SBC HL,DE             
  42D8  de00           SBC A,00              
  42DA  d1             POP DE                
  42DB  c1             POP BC                
  42DC  f5             PUSH AF               
  42DD  e5             PUSH HL               
  42DE  c5             PUSH BC               
  42DF  d5             PUSH DE               
  42E0  ed5beec0       LD DE,(C0EE)          
  42E4  ed4becc0       LD BC,(C0EC)          
  42E8  b7             OR A                  
  42E9  ed52           SBC HL,DE             
  42EB  98             SBC A,B               
  42EC  3841           JR C,432F             
  42EE  e1             POP HL                
  42EF  f1             POP AF                
  42F0  110a00         LD DE,000A            
  42F3  b7             OR A                  
  42F4  ed52           SBC HL,DE             
  42F6  de00           SBC A,00              
  42F8  f5             PUSH AF               
  42F9  e5             PUSH HL               
  42FA  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  42FD  af             XOR A                 
  42FE  21890f         LD HL,0F89            
  4301  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  4304  cd0e36         CALL 360E             ; _ABS_MOV10B
  4307  e1             POP HL                
  4308  f1             POP AF                
  4309  110a00         LD DE,000A            
  430C  b7             OR A                  
  430D  ed52           SBC HL,DE             
  430F  de00           SBC A,00              
  4311  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  4314  d1             POP DE                
  4315  c1             POP BC                
  4316  c5             PUSH BC               
  4317  d5             PUSH DE               
  4318  f5             PUSH AF               
  4319  e5             PUSH HL               
  431A  eb             EX DE,HL              
  431B  78             LD A,B                
  431C  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  431F  cd0e36         CALL 360E             ; _ABS_MOV10B
  4322  e1             POP HL                
  4323  f1             POP AF                
  4324  f5             PUSH AF               
  4325  e5             PUSH HL               
  4326  cd8018         CALL 1880             ; _load_ram_ahl
  4329  cbc6           SET 0,(HL)            
  432B  e1             POP HL                
  432C  f1             POP AF                
  432D  189d           JR 42CC               

L07_432F:      ; vient de 07:42EC
  432F  f1             POP AF                
  4330  e1             POP HL                
  4331  f1             POP AF                
  4332  e1             POP HL                
  4333  cd4c3d         CALL 3D4C             
  4336  1811           JR 4349               

L07_4338:      ; vient de 07:4347
  4338  0604           LD B,04               
  433A  c37842         JP 4278               

L07_433D:      ; vient de 00:36E0
  433D  f5             PUSH AF               
  433E  e5             PUSH HL               
  433F  cd943d         CALL 3D94             
  4342  7a             LD A,D                
  4343  b3             OR E                  
  4344  e1             POP HL                
  4345  c1             POP BC                
  4346  78             LD A,B                
  4347  20ef           JR NZ,4338            
L07_4349:      ; vient de 07:4336
  4349  f5             PUSH AF               
  434A  e5             PUSH HL               
  434B  cd5423         CALL 2354             
  434E  d7             RST 10                
  434F  f601           OR 01                 
  4351  77             LD (HL),A             
  4352  3289c0         LD (C089),A           ; _OP1
  4355  cda023         CALL 23A0             
  4358  d1             POP DE                
  4359  c1             POP BC                
  435A  c9             RET                   

L07_435B:      ; vient de 00:3500
  435B  f5             PUSH AF               
  435C  78             LD A,B                
  435D  cd463d         CALL 3D46             
  4360  cd943d         CALL 3D94             
  4363  42             LD B,D                
  4364  4b             LD C,E                
  4365  f1             POP AF                
  4366  210100         LD HL,0001            
  4369  b7             OR A                  
L07_436A:      ; vient de 00:2B22
  436A  e5             PUSH HL               
  436B  f5             PUSH AF               
  436C  c5             PUSH BC               
  436D  cd2d17         CALL 172D             
  4370  e601           AND 01                
  4372  2803           JR Z,4377             
  4374  cdfb16         CALL 16FB             
L07_4377:      ; vient de 07:4372
  4377  cdc241         CALL 41C2             
  437A  cd1a24         CALL 241A             
  437D  cd4c3d         CALL 3D4C             
  4380  eb             EX DE,HL              
  4381  e3             EX (SP),HL            
  4382  23             INC HL                
  4383  cd3836         CALL 3638             
  4386  eb             EX DE,HL              
  4387  e1             POP HL                
  4388  e5             PUSH HL               
  4389  cd481d         CALL 1D48             
  438C  47             LD B,A                
  438D  e1             POP HL                
  438E  f1             POP AF                
  438F  78             LD A,B                
  4390  cd0f42         CALL 420F             
  4393  cd4c3d         CALL 3D4C             
  4396  cd943d         CALL 3D94             
  4399  cdd718         CALL 18D7             ; _dec_ptr_ahl
  439C  42             LD B,D                
  439D  4b             LD C,E                
  439E  d1             POP DE                
  439F  eb             EX DE,HL              
  43A0  09             ADD HL,BC             
  43A1  cdd043         CALL 43D0             
  43A4  eb             EX DE,HL              
  43A5  c9             RET                   

L07_43A6:      ; vient de 00:2B1C
  43A6  e5             PUSH HL               
  43A7  c5             PUSH BC               
  43A8  e601           AND 01                
  43AA  2801           JR Z,43AD             
  43AC  29             ADD HL,HL             
L07_43AD:      ; vient de 07:43AA
  43AD  cdbd0f         CALL 0FBD             
  43B0  e3             EX (SP),HL            
  43B1  3aedc0         LD A,(C0ED)           
  43B4  ed5beec0       LD DE,(C0EE)          
  43B8  cd3836         CALL 3638             
  43BB  d1             POP DE                
  43BC  cd7c20         CALL 207C             
  43BF  3aedc0         LD A,(C0ED)           
  43C2  2aeec0         LD HL,(C0EE)          
  43C5  c1             POP BC                
  43C6  cd943d         CALL 3D94             
  43C9  cdd718         CALL 18D7             ; _dec_ptr_ahl
  43CC  eb             EX DE,HL              
  43CD  b7             OR A                  
  43CE  ed42           SBC HL,BC             
L07_43D0:      ; vient de 07:43A1
  43D0  eb             EX DE,HL              
  43D1  cdd718         CALL 18D7             ; _dec_ptr_ahl
  43D4  f5             PUSH AF               
  43D5  e5             PUSH HL               
  43D6  cd523d         CALL 3D52             
  43D9  e1             POP HL                
  43DA  f1             POP AF                
  43DB  c9             RET                   

L07_43DC:      ; prête la mémoire libre à la variable éditée : les données suivantes montent contre la table ; vient de 00:2A9E
  43DC  eb             EX DE,HL              
  43DD  cdfe36         CALL 36FE             
  43E0  cd943d         CALL 3D94             
  43E3  b7             OR A                  
  43E4  ed5a           ADC HL,DE             
  43E6  ce00           ADC A,00              
  43E8  cdda36         CALL 36DA             
  43EB  eb             EX DE,HL              
  43EC  47             LD B,A                
  43ED  cd0819         CALL 1908             
  43F0  b7             OR A                  
  43F1  ed52           SBC HL,DE             
  43F3  98             SBC A,B               
  43F4  cd4235         CALL 3542             
  43F7  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  43FA  cd0819         CALL 1908             
  43FD  cdd718         CALL 18D7             ; _dec_ptr_ahl
  4400  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  4403  3a9ad2         LD A,(D29A)           
  4406  2a9bd2         LD HL,(D29B)          
  4409  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  440C  cd403d         CALL 3D40             ; _mm_lddr
  440F  cd1235         CALL 3512             
  4412  f5             PUSH AF               
  4413  e5             PUSH HL               
  4414  cdfc35         CALL 35FC             
  4417  cdce18         CALL 18CE             ; _inc_ptr_ahl
  441A  cd3a37         CALL 373A             
  441D  cdec36         CALL 36EC             
  4420  eb             EX DE,HL              
  4421  47             LD B,A                
  4422  cdd436         CALL 36D4             
  4425  b7             OR A                  
  4426  ed52           SBC HL,DE             
  4428  98             SBC A,B               
  4429  f5             PUSH AF               
  442A  7d             LD A,L                
  442B  2f             CPL                   
  442C  6f             LD L,A                
  442D  7c             LD A,H                
  442E  2f             CPL                   
  442F  67             LD H,A                
  4430  f1             POP AF                
  4431  2f             CPL                   
  4432  cdce18         CALL 18CE             ; _inc_ptr_ahl
  4435  327ad2         LD (D27A),A           
  4438  227bd2         LD (D27B),HL          
  443B  d1             POP DE                
  443C  f1             POP AF                
  443D  cd7a2a         CALL 2A7A             
  4440  c38c20         JP 208C               

L07_4443:      ; rend la mémoire prêtée à la fin d'une édition : les données redescendent ; vient de 00:2AA4
  4443  cd4835         CALL 3548             
  4446  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  4449  cdec36         CALL 36EC             
  444C  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  444F  cdd436         CALL 36D4             
  4452  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  4455  cd643d         CALL 3D64             ; _mm_ldir
  4458  cdec36         CALL 36EC             
  445B  f5             PUSH AF               
  445C  eb             EX DE,HL              
  445D  47             LD B,A                
  445E  cdd436         CALL 36D4             
  4461  b7             OR A                  
  4462  ed52           SBC HL,DE             
  4464  98             SBC A,B               
  4465  327ad2         LD (D27A),A           
  4468  227bd2         LD (D27B),HL          
  446B  f1             POP AF                
  446C  eb             EX DE,HL              
  446D  cdd718         CALL 18D7             ; _dec_ptr_ahl
  4470  eb             EX DE,HL              
  4471  cd7a2a         CALL 2A7A             
  4474  c38c20         JP 208C               

L07_4477:      ; vient de 00:31AC
  4477  cd2522         CALL 2225             ; _RAM_PAGE_7
  447A  21ffbf         LD HL,BFFF            
  447D  ed4b9bd2       LD BC,(D29B)          
  4481  03             INC BC                
  4482  1600           LD D,00               
L07_4484:      ; vient de 07:4493
  4484  ed42           SBC HL,BC             
  4486  d8             RET C                 
  4487  09             ADD HL,BC             
  4488  cbb6           RES 6,(HL)            
  448A  2b             DEC HL                
  448B  2b             DEC HL                
  448C  2b             DEC HL                
  448D  2b             DEC HL                
  448E  2b             DEC HL                
  448F  5e             LD E,(HL)             
  4490  1c             INC E                 
  4491  ed52           SBC HL,DE             
  4493  18ef           JR 4484               

L07_4495:      ; vient de 00:347C
  4495  cd2522         CALL 2225             ; _RAM_PAGE_7
  4498  7a             LD A,D                
  4499  b3             OR E                  
  449A  ca881d         JP Z,1D88             
  449D  ed5393d2       LD (D293),DE          
  44A1  2a98d2         LD HL,(D298)          
L07_44A4:      ; vient de 07:44CB
  44A4  e5             PUSH HL               
  44A5  b7             OR A                  
  44A6  110700         LD DE,0007            
  44A9  ed52           SBC HL,DE             
  44AB  ed4b9bd2       LD BC,(D29B)          
  44AF  ed42           SBC HL,BC             
  44B1  3002           JR NC,44B5            
  44B3  e1             POP HL                
  44B4  c9             RET                   

L07_44B5:      ; vient de 07:44B1
  44B5  09             ADD HL,BC             
  44B6  5e             LD E,(HL)             
  44B7  2b             DEC HL                
  44B8  56             LD D,(HL)             
  44B9  2b             DEC HL                
  44BA  c1             POP BC                
  44BB  e5             PUSH HL               
  44BC  2a93d2         LD HL,(D293)          
  44BF  b7             OR A                  
  44C0  ed52           SBC HL,DE             
  44C2  3802           JR C,44C6             
  44C4  2004           JR NZ,44CA            
L07_44C6:      ; vient de 07:44C2
  44C6  60             LD H,B                
  44C7  69             LD L,C                
  44C8  cbfe           SET 7,(HL)            
L07_44CA:      ; vient de 07:44C4
  44CA  e1             POP HL                
  44CB  18d7           JR 44A4               

L07_44CD:      ; vient de 00:3914
  44CD  cd4f22         CALL 224F             
  44D0  d7             RST 10                
  44D1  300b           JR NC,44DE            
  44D3  cdc01e         CALL 1EC0             ; _CREATEREAL
  44D6  cdb831         CALL 31B8             
  44D9  cd2112         CALL 1221             ; _OP1SET0
  44DC  1813           JR 44F1               

L07_44DE:      ; vient de 07:44D1
  44DE  3a89c0         LD A,(C089)           ; _OP1
  44E1  e61e           AND 1E                
  44E3  2005           JR NZ,44EA            
  44E5  cd2639         CALL 3926             
  44E8  1807           JR 44F1               

L07_44EA:      ; vient de 07:44E3
  44EA  fe04           CP 04                 
  44EC  2803           JR Z,44F1             
  44EE  cd2112         CALL 1221             ; _OP1SET0
L07_44F1:      ; vient de 07:44DC, 07:44E8, 07:44EC
  44F1  df             RST 18                
  44F2  3a79d2         LD A,(D279)           
  44F5  f5             PUSH AF               
  44F6  47             LD B,A                
  44F7  3c             INC A                 
  44F8  3279d2         LD (D279),A           
  44FB  210200         LD HL,0002            
  44FE  228ac0         LD (C08A),HL          ; _OP1EXPM
  4501  78             LD A,B                
  4502  328cc0         LD (C08C),A           ; _OP1M
  4505  cdbe3d         CALL 3DBE             
  4508  f1             POP AF                
  4509  210200         LD HL,0002            
  450C  228ac0         LD (C08A),HL          ; _OP1EXPM
  450F  328cc0         LD (C08C),A           ; _OP1M
  4512  d7             RST 10                
  4513  c5             PUSH BC               
  4514  d5             PUSH DE               
  4515  e5             PUSH HL               
  4516  cddb21         CALL 21DB             
  4519  d7             RST 10                
L07_451A:      ; vient de 07:4566, 07:456A
  451A  e3             EX (SP),HL            
  451B  cd2a45         CALL 452A             
  451E  23             INC HL                
  451F  23             INC HL                
  4520  23             INC HL                
  4521  d1             POP DE                
  4522  1a             LD A,(DE)             
  4523  46             LD B,(HL)             
  4524  77             LD (HL),A             
  4525  78             LD A,B                
  4526  12             LD (DE),A             
  4527  eb             EX DE,HL              
  4528  d1             POP DE                
  4529  c1             POP BC                
L07_452A:      ; vient de 07:451B
  452A  cd2522         CALL 2225             ; _RAM_PAGE_7
  452D  2b             DEC HL                
  452E  73             LD (HL),E             
  452F  2b             DEC HL                
  4530  72             LD (HL),D             
  4531  2b             DEC HL                
  4532  70             LD (HL),B             
  4533  c9             RET                   

L07_4534:      ; vient de 00:384E
  4534  d7             RST 10                
  4535  1801           JR 4538               

L07_4537:      ; vient de 07:4554
  4537  c1             POP BC                
L07_4538:      ; vient de 07:4535
  4538  c5             PUSH BC               
  4539  3a79d2         LD A,(D279)           
  453C  d601           SUB 01                
  453E  3002           JR NC,4542            
  4540  c1             POP BC                
  4541  c9             RET                   

L07_4542:      ; vient de 07:453E
  4542  3279d2         LD (D279),A           
  4545  010200         LD BC,0002            
  4548  ed438ac0       LD (C08A),BC          ; _OP1EXPM
  454C  328cc0         LD (C08C),A           ; _OP1M
  454F  d5             PUSH DE               
  4550  e5             PUSH HL               
  4551  d7             RST 10                
  4552  e1             POP HL                
  4553  d1             POP DE                
  4554  38e1           JR C,4537             
  4556  c1             POP BC                
  4557  cd5f45         CALL 455F             
  455A  d7             RST 10                
  455B  cd0520         CALL 2005             ; _delvar
  455E  c9             RET                   

L07_455F:      ; vient de 07:4557
  455F  c5             PUSH BC               
  4560  d5             PUSH DE               
  4561  e5             PUSH HL               
  4562  d7             RST 10                
  4563  cdc019         CALL 19C0             
  4566  28b2           JR Z,451A             
  4568  cbf6           SET 6,(HL)            
  456A  18ae           JR 451A               

L07_456C:      ; nom suivant, par ordre alphabétique, dans la famille du type de OP1 ; vient de 00:3BC6
  456C  37             SCF                   
  456D  1802           JR 4571               

L07_456F:      ; nom précédent, par ordre alphabétique, dans la famille du type de OP1 ; vient de 00:2CF0
  456F  37             SCF                   
  4570  3f             CCF                   
L07_4571:      ; vient de 07:456D
  4571  e5             PUSH HL               
  4572  cb8f           RES 1,A               
  4574  f5             PUSH AF               
  4575  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  4578  cd9c46         CALL 469C             
  457B  cdaa10         CALL 10AA             ; _OP1TOOP3
  457E  cd2522         CALL 2225             ; _RAM_PAGE_7
  4581  21ffbf         LD HL,BFFF            
  4584  cdd10f         CALL 0FD1             
  4587  47             LD B,A                
  4588  f1             POP AF                
  4589  f5             PUSH AF               
  458A  78             LD A,B                
  458B  c48246         CALL NZ,4682          
  458E  fe14           CP 14                 
  4590  2002           JR NZ,4594            
  4592  3e0a           LD A,0A               
L07_4594:      ; vient de 07:4590
  4594  3289c0         LD (C089),A           ; _OP1
L07_4597:      ; 7 références
  4597  3a89c0         LD A,(C089)           ; _OP1
  459A  47             LD B,A                
  459B  ed5b98d2       LD DE,(D298)          
  459F  13             INC DE                
  45A0  b7             OR A                  
  45A1  ed52           SBC HL,DE             
  45A3  da1646         JP C,4616             
  45A6  19             ADD HL,DE             
  45A7  22f1c0         LD (C0F1),HL          
  45AA  4e             LD C,(HL)             
  45AB  2b             DEC HL                
  45AC  2b             DEC HL                
  45AD  2b             DEC HL                
  45AE  2b             DEC HL                
  45AF  2b             DEC HL                
  45B0  f1             POP AF                
  45B1  f5             PUSH AF               
  45B2  cb47           BIT 0,A               
  45B4  2022           JR NZ,45D8            
  45B6  79             LD A,C                
  45B7  e61f           AND 1F                
  45B9  3294c0         LD (C094),A           ; _OP2
  45BC  f1             POP AF                
  45BD  f5             PUSH AF               
  45BE  3a94c0         LD A,(C094)           ; _OP2
  45C1  c48246         CALL NZ,4682          
  45C4  fe14           CP 14                 
  45C6  2002           JR NZ,45CA            
  45C8  3e0a           LD A,0A               
L07_45CA:      ; vient de 07:45C6
  45CA  b8             CP B                  
  45CB  280b           JR Z,45D8             
  45CD  1600           LD D,00               
  45CF  5e             LD E,(HL)             
  45D0  1c             INC E                 
  45D1  b7             OR A                  
  45D2  ed52           SBC HL,DE             
  45D4  3840           JR C,4616             
  45D6  18bf           JR 4597               

L07_45D8:      ; vient de 07:45B4, 07:45CB
  45D8  cd2046         CALL 4620             
  45DB  38ba           JR C,4597             
  45DD  e5             PUSH HL               
  45DE  1192c0         LD DE,C092            ; adresse de _OP1+9
  45E1  cd5d46         CALL 465D             
  45E4  e1             POP HL                
  45E5  381b           JR C,4602             
  45E7  cb59           BIT 3,C               
  45E9  c29745         JP NZ,4597            
  45EC  f1             POP AF                
  45ED  f5             PUSH AF               
  45EE  da9745         JP C,4597             
  45F1  cb4f           BIT 1,A               
  45F3  2879           JR Z,466E             
  45F5  e5             PUSH HL               
  45F6  11a8c0         LD DE,C0A8            ; adresse de _OP3+9
  45F9  cd5d46         CALL 465D             
  45FC  3875           JR C,4673             
L07_45FE:      ; vient de 07:4612
  45FE  e1             POP HL                
  45FF  c39745         JP 4597               

L07_4602:      ; vient de 07:45E5
  4602  f1             POP AF                
  4603  f5             PUSH AF               
  4604  d29745         JP NC,4597            
  4607  cb4f           BIT 1,A               
  4609  2863           JR Z,466E             
  460B  e5             PUSH HL               
  460C  11a8c0         LD DE,C0A8            ; adresse de _OP3+9
  460F  cd5d46         CALL 465D             
  4612  38ea           JR C,45FE             
  4614  185d           JR 4673               

L07_4616:      ; vient de 07:45A3, 07:45D4
  4616  cde910         CALL 10E9             ; _OP3TOOP1
  4619  f1             POP AF                
  461A  e1             POP HL                
  461B  cb87           RES 0,A               
  461D  d602           SUB 02                
  461F  c9             RET                   

L07_4620:      ; vient de 00:2AAA, 07:45D8
  4620  23             INC HL                
  4621  7e             LD A,(HL)             
  4622  329ec0         LD (C09E),A           ; _OP2EXT
  4625  2b             DEC HL                
  4626  1195c0         LD DE,C095            ; adresse de _OP2EXPM
  4629  7e             LD A,(HL)             
  462A  47             LD B,A                
  462B  12             LD (DE),A             
L07_462C:      ; vient de 07:4630
  462C  2b             DEC HL                
  462D  13             INC DE                
  462E  7e             LD A,(HL)             
  462F  12             LD (DE),A             
  4630  10fa           DJNZ 462C             
  4632  eb             EX DE,HL              
  4633  1b             DEC DE                
  4634  2195c0         LD HL,C095            ; adresse de _OP2EXPM
  4637  7e             LD A,(HL)             
  4638  fe03           CP 03                 
  463A  2017           JR NZ,4653            
  463C  2a96c0         LD HL,(C096)          ; _OP2EXPL
  463F  01416e         LD BC,6E41            
  4642  ed42           SBC HL,BC             
  4644  200a           JR NZ,4650            
  4646  3a98c0         LD A,(C098)           ; _OP2+4
  4649  fe73           CP 73                 
  464B  2003           JR NZ,4650            
  464D  eb             EX DE,HL              
  464E  37             SCF                   
  464F  c9             RET                   

L07_4650:      ; vient de 07:4644, 07:464B
  4650  2195c0         LD HL,C095            ; adresse de _OP2EXPM
L07_4653:      ; vient de 07:463A
  4653  cd9c46         CALL 469C             
  4656  eb             EX DE,HL              
  4657  3a96c0         LD A,(C096)           ; _OP2EXPL
  465A  fe41           CP 41                 
  465C  c9             RET                   

L07_465D:      ; vient de 07:45E1, 07:45F9, 07:460F
  465D  219dc0         LD HL,C09D            ; adresse de _OP2+9
  4660  0608           LD B,08               
  4662  af             XOR A                 
  4663  4f             LD C,A                
L07_4664:      ; vient de 07:466B
  4664  1a             LD A,(DE)             
  4665  9e             SBC A,(HL)            
  4666  2001           JR NZ,4669            
  4668  0c             INC C                 
L07_4669:      ; vient de 07:4666
  4669  1b             DEC DE                
  466A  2b             DEC HL                
  466B  10f7           DJNZ 4664             
  466D  c9             RET                   

L07_466E:      ; vient de 07:45F3, 07:4609
  466E  f1             POP AF                
  466F  cbcf           SET 1,A               
  4671  f5             PUSH AF               
  4672  e5             PUSH HL               
L07_4673:      ; vient de 07:45FC, 07:4614
  4673  cd7d11         CALL 117D             ; _OP2TOOP3
  4676  e1             POP HL                
  4677  f1             POP AF                
  4678  d1             POP DE                
  4679  ed5bf1c0       LD DE,(C0F1)          
  467D  d5             PUSH DE               
  467E  f5             PUSH AF               
  467F  c39745         JP 4597               

L07_4682:      ; famille d'un type : réel et complexe réunis, bases graphiques réunies en 0Dh, 14h compté avec les équations ; vient de 00:2AB0, 07:458B, 07:45C1
  4682  fe02           CP 02                 
  4684  d8             RET C                 
  4685  fe14           CP 14                 
  4687  2003           JR NZ,468C            
  4689  3e0a           LD A,0A               
  468B  c9             RET                   

L07_468C:      ; vient de 07:4687
  468C  fe0a           CP 0A                 
  468E  3003           JR NC,4693            
  4690  e61e           AND 1E                
  4692  c9             RET                   

L07_4693:      ; vient de 07:468E
  4693  fe0d           CP 0D                 
  4695  d8             RET C                 
  4696  fe11           CP 11                 
  4698  d0             RET NC                
  4699  3e0d           LD A,0D               
  469B  c9             RET                   

L07_469C:      ; vient de 07:4578, 07:4653
  469C  4e             LD C,(HL)             
  469D  0600           LD B,00               
  469F  09             ADD HL,BC             
  46A0  3e08           LD A,08               
  46A2  91             SUB C                 
  46A3  c8             RET Z                 
  46A4  47             LD B,A                
L07_46A5:      ; vient de 07:46A8
  46A5  23             INC HL                
  46A6  3620           LD (HL),20            
  46A8  10fb           DJNZ 46A5             
  46AA  c9             RET                   

L07_46AB:      ; range A et HL, trois octets, en D29Dh ; vient de 07:40CF, 07:40D6, 07:413A, 07:414A
  46AB  329dd2         LD (D29D),A           
  46AE  229ed2         LD (D29E),HL          
  46B1  c9             RET                   

L07_46B2:      ; affiche « Mem cleared », « Defaults set » ; vient de 00:3E0C
  46B2  3e0a           LD A,0A               
  46B4  3208c0         LD (C008),A           
  46B7  d302           OUT (02),A            ; écriture port 2 : contraste
  46B9  3ec0           LD A,C0               
  46BB  d307           OUT (07),A            ; écriture port 7 : port link
  46BD  fdcb09de       SET 3,(IY+9)          ; onRunning (onflags)
  46C1  cd9b01         CALL 019B             
  46C4  fdcb08d6       SET 2,(IY+8)          
  46C8  3e03           LD A,03               
  46CA  320bc0         LD (C00B),A           
  46CD  fdcb0dce       SET 1,(IY+13)         ; appTextSave (appflags)
  46D1  210008         LD HL,0800            
  46D4  223dd1         LD (D13D),HL          
  46D7  cdee3d         CALL 3DEE             ; _clrScrn
  46DA  210305         LD HL,0503            
  46DD  220fc0         LD (C00F),HL          ; _curRow
  46E0  212326         LD HL,2623            
  46E3  cdd03d         CALL 3DD0             ; _puts
  46E6  210405         LD HL,0504            
  46E9  220fc0         LD (C00F),HL          ; _curRow
  46EC  216225         LD HL,2562            
  46EF  cdd03d         CALL 3DD0             ; _puts
  46F2  cdbc3c         CALL 3CBC             
  46F5  cd3c3e         CALL 3E3C             
  46F8  3eff           LD A,FF               
  46FA  3248d1         LD (D148),A           
  46FD  cdaa0d         CALL 0DAA             
  4700  cdfe3c         CALL 3CFE             
  4703  cd842f         CALL 2F84             
  4706  cdc82d         CALL 2DC8             
  4709  cdce2d         CALL 2DCE             
  470C  cd2647         CALL 4726             
  470F  cd802a         CALL 2A80             
L07_4712:      ; vient de 00:2DD4
  4712  21efce         LD HL,CEEF            
  4715  11f0ce         LD DE,CEF0            
  4718  3600           LD (HL),00            
  471A  019600         LD BC,0096            
  471D  edb0           LDIR                  
  471F  3611           LD (HL),11            
  4721  0e04           LD C,04               
  4723  edb0           LDIR                  
  4725  c9             RET                   

L07_4726:      ; vient de 07:470C
  4726  cd2112         CALL 1221             ; _OP1SET0
  4729  3e36           LD A,36               
  472B  cd2a32         CALL 322A             
  472E  cdc711         CALL 11C7             ; _op1set1
  4731  3e37           LD A,37               
  4733  cd2a32         CALL 322A             
  4736  fdcb16ce       SET 1,(IY+22)         
  473A  c9             RET                   

L07_473B:      ; vient de 00:3E12
  473B  210040         LD HL,4000            
  473E  3e01           LD A,01               
  4740  3288d2         LD (D288),A           
  4743  2289d2         LD (D289),HL          
  4746  329dd2         LD (D29D),A           
  4749  229ed2         LD (D29E),HL          
  474C  32a0d2         LD (D2A0),A           
  474F  22a1d2         LD (D2A1),HL          
  4752  210000         LD HL,0000            
  4755  228bd2         LD (D28B),HL          
  4758  228dd2         LD (D28D),HL          
  475B  21ff3f         LD HL,3FFF            
  475E  228fd2         LD (D28F),HL          
  4761  2291d2         LD (D291),HL          
  4764  c9             RET                   

L07_4765:      ; vient de 00:2AB6, 07:4789
  4765  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  4768  dd4600         LD B,(IX+0)           
  476B  04             INC B                 
L07_476C:      ; vient de 07:4773
  476C  dd7e00         LD A,(IX+0)           
  476F  dd23           INC IX                
  4771  77             LD (HL),A             
  4772  23             INC HL                
  4773  10f7           DJNZ 476C             
  4775  c9             RET                   

L07_4776:      ; vient de 00:3E18
  4776  3e04           LD A,04               
  4778  327fd0         LD (D07F),A           
  477B  210000         LD HL,0000            
  477E  2280d0         LD (D080),HL          
  4781  dd21a447       LD IX,47A4            
  4785  1183d0         LD DE,D083            
  4788  d5             PUSH DE               
L07_4789:      ; vient de 07:479F
  4789  cd6547         CALL 4765             
  478C  d1             POP DE                
  478D  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  4790  cd2811         CALL 1128             ; _MOV18
  4793  d5             PUSH DE               
  4794  d7             RST 10                
  4795  210000         LD HL,0000            
  4798  dc181f         CALL C,1F18           ; _CREATERLIST
  479B  dd7e00         LD A,(IX+0)           
  479E  b7             OR A                  
  479F  20e8           JR NZ,4789            
  47A1  d1             POP DE                
  47A2  12             LD (DE),A             
  47A3  c9             RET                   

  47A4  db 05h

  47A5  db "xStat"

  47AA  db 05h

  47AB  db "yStat"

  47B0  db 05h

  47B1  db "fStat",0

L07_47B7:      ; vient de 00:30EC
  47B7  fdcb244e       BIT 1,(IY+36)         
  47BB  c42c2a         CALL NZ,2A2C          
  47BE  c0             RET NZ                
  47BF  97             SUB A                 
  47C0  323fd1         LD (D13F),A           
  47C3  3a89c0         LD A,(C089)           ; _OP1
  47C6  e61f           AND 1F                
  47C8  201a           JR NZ,47E4            
  47CA  3e13           LD A,13               
  47CC  cdc64c         CALL 4CC6             
  47CF  79             LD A,C                
  47D0  fe16           CP 16                 
  47D2  300a           JR NC,47DE            
  47D4  cdb955         CALL 55B9             
  47D7  219fc0         LD HL,C09F            ; adresse de _OP3
  47DA  cdd03d         CALL 3DD0             ; _puts
  47DD  c9             RET                   

L07_47DE:      ; vient de 07:47D2
  47DE  cd6456         CALL 5664             
  47E1  c32549         JP 4925               

L07_47E4:      ; vient de 07:47C8
  47E4  fe01           CP 01                 
  47E6  2018           JR NZ,4800            
  47E8  cde051         CALL 51E0             
  47EB  79             LD A,C                
  47EC  fe16           CP 16                 
  47EE  300a           JR NC,47FA            
  47F0  cdb955         CALL 55B9             
  47F3  2149d1         LD HL,D149            
  47F6  cdd03d         CALL 3DD0             ; _puts
  47F9  c9             RET                   

L07_47FA:      ; vient de 07:47EE
  47FA  cd6456         CALL 5664             
  47FD  c33349         JP 4933               

L07_4800:      ; vient de 07:47E6
  4800  fe02           CP 02                 
  4802  200c           JR NZ,4810            
  4804  cd6456         CALL 5664             
  4807  cd5652         CALL 5256             
  480A  cdc655         CALL 55C6             
  480D  c34149         JP 4941               

L07_4810:      ; vient de 07:4802
  4810  fe03           CP 03                 
  4812  200c           JR NZ,4820            
  4814  cd6456         CALL 5664             
  4817  cdb453         CALL 53B4             
  481A  cdc655         CALL 55C6             
  481D  c35f49         JP 495F               

L07_4820:      ; vient de 07:4812
  4820  fe04           CP 04                 
  4822  2018           JR NZ,483C            
  4824  fdcb13ae       RES 5,(IY+19)         
  4828  cd6456         CALL 5664             
  482B  cd2054         CALL 5420             
  482E  79             LD A,C                
  482F  fe16           CP 16                 
  4831  3006           JR NC,4839            
  4833  3e15           LD A,15               
  4835  91             SUB C                 
  4836  3246d1         LD (D146),A           
L07_4839:      ; vient de 07:4831
  4839  c3fd49         JP 49FD               

L07_483C:      ; vient de 07:4822
  483C  fe05           CP 05                 
  483E  2018           JR NZ,4858            
  4840  fdcb13ee       SET 5,(IY+19)         
  4844  cd6456         CALL 5664             
  4847  cd2054         CALL 5420             
  484A  79             LD A,C                
  484B  fe16           CP 16                 
  484D  3006           JR NC,4855            
  484F  3e15           LD A,15               
  4851  91             SUB C                 
  4852  3246d1         LD (D146),A           
L07_4855:      ; vient de 07:484D
  4855  c3084a         JP 4A08               

L07_4858:      ; vient de 07:483E
  4858  fe06           CP 06                 
  485A  200c           JR NZ,4868            
  485C  cd8156         CALL 5681             
  485F  cd9b54         CALL 549B             
  4862  cdc655         CALL 55C6             
  4865  c3234b         JP 4B23               

L07_4868:      ; vient de 07:485A
  4868  fe07           CP 07                 
  486A  200c           JR NZ,4878            
  486C  cd8156         CALL 5681             
  486F  cda154         CALL 54A1             
  4872  cdc655         CALL 55C6             
  4875  c32e4b         JP 4B2E               

L07_4878:      ; vient de 07:486A
  4878  fe0c           CP 0C                 
  487A  200d           JR NZ,4889            
  487C  cd6456         CALL 5664             
  487F  d7             RST 10                
  4880  21e7c0         LD HL,C0E7            
  4883  cd9917         CALL 1799             
  4886  c3224c         JP 4C22               

L07_4889:      ; écrit Done à partir de la colonne 17 (texte 2583h) ; vient de 00:2A32, 07:487A
  4889  2110c0         LD HL,C010            ; adresse de _curCol
  488C  3611           LD (HL),11            
  488E  218325         LD HL,2583            
  4891  cdd03d         CALL 3DD0             ; _puts
  4894  c9             RET                   

L07_4895:      ; vient de 00:2A38
  4895  fdcb015e       BIT 3,(IY+1)          
  4899  c8             RET Z                 
  489A  fdcb0e56       BIT 2,(IY+14)         
  489E  2809           JR Z,48A9             
  48A0  2a42d1         LD HL,(D142)          
  48A3  2b             DEC HL                
  48A4  2242d1         LD (D142),HL          
  48A7  1805           JR 48AE               

L07_48A9:      ; vient de 07:489E
  48A9  fdcb0e5e       BIT 3,(IY+14)         
  48AD  c8             RET Z                 
L07_48AE:      ; vient de 07:48A7
  48AE  210fc0         LD HL,C00F            ; adresse de _curRow
  48B1  34             INC (HL)              
  48B2  1860           JR 4914               

L07_48B4:      ; écran des statistiques : coefficients PRegC un caractère vers la gauche ; vient de 00:2A3E
  48B4  fdcb0e66       BIT 4,(IY+14)         
  48B8  c8             RET Z                 
  48B9  2a40d1         LD HL,(D140)          
  48BC  2b             DEC HL                
  48BD  2240d1         LD (D140),HL          
  48C0  1846           JR 4908               

L07_48C2:      ; écran des statistiques : coefficients PRegC un caractère vers la droite ; vient de 00:2A44
  48C2  fdcb0e6e       BIT 5,(IY+14)         
  48C6  c8             RET Z                 
  48C7  2a40d1         LD HL,(D140)          
  48CA  23             INC HL                
  48CB  2240d1         LD (D140),HL          
  48CE  1838           JR 4908               

L07_48D0:      ; résultat défilant : un caractère vers la gauche ; vient de 00:2A4A, 00:30FE
  48D0  fdcb0e66       BIT 4,(IY+14)         
  48D4  c8             RET Z                 
  48D5  2a40d1         LD HL,(D140)          
  48D8  2b             DEC HL                
  48D9  2240d1         LD (D140),HL          
  48DC  1836           JR 4914               

L07_48DE:      ; résultat défilant : une ligne vers le haut ; vient de 00:2A50, 00:3104
  48DE  fdcb0e56       BIT 2,(IY+14)         
  48E2  c8             RET Z                 
  48E3  2a42d1         LD HL,(D142)          
  48E6  2b             DEC HL                
  48E7  2242d1         LD (D142),HL          
  48EA  1828           JR 4914               

L07_48EC:      ; résultat défilant : une ligne vers le bas ; vient de 00:2A56, 00:310A
  48EC  fdcb0e5e       BIT 3,(IY+14)         
  48F0  c8             RET Z                 
  48F1  2a42d1         LD HL,(D142)          
  48F4  23             INC HL                
  48F5  2242d1         LD (D142),HL          
  48F8  181a           JR 4914               

L07_48FA:      ; résultat défilant : un caractère vers la droite ; vient de 00:2A5C, 00:30F8
  48FA  fdcb0e6e       BIT 5,(IY+14)         
  48FE  c8             RET Z                 
  48FF  2a40d1         LD HL,(D140)          
  4902  23             INC HL                
  4903  2240d1         LD (D140),HL          
  4906  180c           JR 4914               

L07_4908:      ; vient de 07:48C0, 07:48CE
  4908  97             SUB A                 
  4909  323fd1         LD (D13F),A           
  490C  cdb83a         CALL 3AB8             
  490F  cd8916         CALL 1689             
  4912  180a           JR 491E               

L07_4914:      ; réécrit le dernier résultat à la position D140h, D142h ; vient de 07:48B2, 07:48DC, 07:48EA, 07:48F8, 07:4906
  4914  97             SUB A                 
  4915  323fd1         LD (D13F),A           
  4918  cdb83a         CALL 3AB8             
  491B  cd8432         CALL 3284             
L07_491E:      ; vient de 00:2BD0, 07:4912
  491E  3a89c0         LD A,(C089)           ; _OP1
  4921  e61f           AND 1F                
  4923  200a           JR NZ,492F            
L07_4925:      ; vient de 07:47E1
  4925  cd6d55         CALL 556D             
  4928  219fc0         LD HL,C09F            ; adresse de _OP3
  492B  cda63a         CALL 3AA6             
  492E  c9             RET                   

L07_492F:      ; vient de 07:4923
  492F  fe01           CP 01                 
  4931  200a           JR NZ,493D            
L07_4933:      ; vient de 07:47FD
  4933  cd6d55         CALL 556D             
L07_4936:      ; vient de 07:4952
  4936  2149d1         LD HL,D149            
  4939  cda63a         CALL 3AA6             
  493C  c9             RET                   

L07_493D:      ; vient de 07:4931
  493D  fe02           CP 02                 
  493F  2019           JR NZ,495A            
L07_4941:      ; vient de 07:480D
  4941  cd6d55         CALL 556D             
  4944  21e7c0         LD HL,C0E7            
  4947  cd8a17         CALL 178A             
  494A  cdce18         CALL 18CE             ; _inc_ptr_ahl
  494D  cd211c         CALL 1C21             ; _GETB_AHL
  4950  fe04           CP 04                 
  4952  38e2           JR C,4936             
  4954  fdcb13ae       RES 5,(IY+19)         
  4958  1818           JR 4972               

L07_495A:      ; vient de 07:493F
  495A  fe03           CP 03                 
  495C  c2f849         JP NZ,49F8            
L07_495F:      ; vient de 07:481D
  495F  cd6d55         CALL 556D             
  4962  21e7c0         LD HL,C0E7            
  4965  cd8a17         CALL 178A             
  4968  cdce18         CALL 18CE             ; _inc_ptr_ahl
  496B  cd211c         CALL 1C21             ; _GETB_AHL
  496E  fdcb13ee       SET 5,(IY+19)         
L07_4972:      ; vient de 07:4958
  4972  dde5           PUSH IX               
  4974  dd210000       LD IX,0000            
  4978  dd39           ADD IX,SP             
  497A  e5             PUSH HL               
  497B  3b             DEC SP                
  497C  4f             LD C,A                
  497D  ed5b0fc0       LD DE,(C00F)          ; _curRow
  4981  d5             PUSH DE               
  4982  cdc256         CALL 56C2             
  4985  3e5b           LD A,5B               
  4987  cda03a         CALL 3AA0             
  498A  21e7c0         LD HL,C0E7            
  498D  cd8417         CALL 1784             
  4990  cde218         CALL 18E2             ; _inc_ptr_bde
  4993  cde218         CALL 18E2             ; _inc_ptr_bde
  4996  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  4999  cd9917         CALL 1799             
  499C  41             LD B,C                
  499D  1805           JR 49A4               

L07_499F:      ; vient de 07:49E8
  499F  cd685c         CALL 5C68             
  49A2  384b           JR C,49EF             
L07_49A4:      ; vient de 07:499D
  49A4  c5             PUSH BC               
  49A5  fdcb136e       BIT 5,(IY+19)         
  49A9  2805           JR Z,49B0             
  49AB  cd6e5c         CALL 5C6E             
  49AE  1803           JR 49B3               

L07_49B0:      ; vient de 07:49A9
  49B0  cd855c         CALL 5C85             
L07_49B3:      ; vient de 07:49AE
  49B3  cdef56         CALL 56EF             
  49B6  2a46d1         LD HL,(D146)          
  49B9  09             ADD HL,BC             
  49BA  eb             EX DE,HL              
  49BB  2a40d1         LD HL,(D140)          
  49BE  23             INC HL                
  49BF  cd0701         CALL 0107             
  49C2  facc49         JP M,49CC             
  49C5  ed5346d1       LD (D146),DE          
  49C9  c1             POP BC                
  49CA  181c           JR 49E8               

L07_49CC:      ; vient de 07:49C2
  49CC  fdcb136e       BIT 5,(IY+19)         
  49D0  200a           JR NZ,49DC            
  49D2  3e13           LD A,13               
  49D4  cdc64c         CALL 4CC6             
  49D7  219fc0         LD HL,C09F            ; adresse de _OP3
  49DA  1806           JR 49E2               

L07_49DC:      ; vient de 07:49D0
  49DC  cde051         CALL 51E0             
  49DF  2149d1         LD HL,D149            
L07_49E2:      ; vient de 07:49DA
  49E2  cda63a         CALL 3AA6             
  49E5  c1             POP BC                
  49E6  3807           JR C,49EF             
L07_49E8:      ; vient de 07:49CA
  49E8  10b5           DJNZ 499F             
  49EA  3e5d           LD A,5D               
  49EC  cda03a         CALL 3AA0             
L07_49EF:      ; vient de 07:49A2, 07:49E6
  49EF  e1             POP HL                
  49F0  220fc0         LD (C00F),HL          ; _curRow
  49F3  ddf9           LD SP,IX              
  49F5  dde1           POP IX                
  49F7  c9             RET                   

L07_49F8:      ; vient de 07:495C
  49F8  fe04           CP 04                 
  49FA  c2034a         JP NZ,4A03            
L07_49FD:      ; vient de 07:4839
  49FD  fdcb13ae       RES 5,(IY+19)         
  4A01  1809           JR 4A0C               

L07_4A03:      ; vient de 07:49FA
  4A03  fe05           CP 05                 
  4A05  c21e4b         JP NZ,4B1E            
L07_4A08:      ; vient de 07:4855
  4A08  fdcb13ee       SET 5,(IY+19)         
L07_4A0C:      ; vient de 07:4A01
  4A0C  cd6d55         CALL 556D             
  4A0F  2a40d1         LD HL,(D140)          
  4A12  ed5b9ed1       LD DE,(D19E)          
  4A16  cd0701         CALL 0107             
  4A19  f26a4a         JP P,4A6A             
  4A1C  21e7c0         LD HL,C0E7            
  4A1F  cd8a17         CALL 178A             
  4A22  06ff           LD B,FF               
  4A24  11f6ff         LD DE,FFF6            
  4A27  19             ADD HL,DE             
  4A28  88             ADC A,B               
  4A29  fdcb136e       BIT 5,(IY+19)         
  4A2D  ca324a         JP Z,4A32             
  4A30  19             ADD HL,DE             
  4A31  88             ADC A,B               
L07_4A32:      ; vient de 07:4A2D
  4A32  47             LD B,A                
  4A33  54             LD D,H                
  4A34  5d             LD E,L                
  4A35  21e7c0         LD HL,C0E7            
  4A38  cd9917         CALL 1799             
  4A3B  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  4A3E  cd9917         CALL 1799             
  4A41  fdcb136e       BIT 5,(IY+19)         
  4A45  2808           JR Z,4A4F             
  4A47  cd6e5c         CALL 5C6E             
  4A4A  cde051         CALL 51E0             
  4A4D  1808           JR 4A57               

L07_4A4F:      ; vient de 07:4A45
  4A4F  cd855c         CALL 5C85             
  4A52  3e13           LD A,13               
  4A54  cdc64c         CALL 4CC6             
L07_4A57:      ; vient de 07:4A4D
  4A57  03             INC BC                
  4A58  2a9ed1         LD HL,(D19E)          
  4A5B  b7             OR A                  
  4A5C  ed42           SBC HL,BC             
  4A5E  229ed1         LD (D19E),HL          
  4A61  2aa0d1         LD HL,(D1A0)          
  4A64  23             INC HL                
  4A65  22a0d1         LD (D1A0),HL          
  4A68  1856           JR 4AC0               

L07_4A6A:      ; vient de 07:4A19
  4A6A  21e7c0         LD HL,C0E7            
  4A6D  cd8417         CALL 1784             
  4A70  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  4A73  cd9917         CALL 1799             
  4A76  fdcb136e       BIT 5,(IY+19)         
  4A7A  2808           JR Z,4A84             
  4A7C  cd6e5c         CALL 5C6E             
  4A7F  cde051         CALL 51E0             
  4A82  1808           JR 4A8C               

L07_4A84:      ; vient de 07:4A7A
  4A84  cd855c         CALL 5C85             
  4A87  3e13           LD A,13               
  4A89  cdc64c         CALL 4CC6             
L07_4A8C:      ; vient de 07:4A82
  4A8C  03             INC BC                
  4A8D  2a9ed1         LD HL,(D19E)          
  4A90  09             ADD HL,BC             
  4A91  ed5b40d1       LD DE,(D140)          
  4A95  cd0701         CALL 0107             
  4A98  f2c04a         JP P,4AC0             
  4A9B  229ed1         LD (D19E),HL          
  4A9E  cd5e3d         CALL 3D5E             
  4AA1  0600           LD B,00               
  4AA3  110a00         LD DE,000A            
  4AA6  19             ADD HL,DE             
  4AA7  88             ADC A,B               
  4AA8  fdcb136e       BIT 5,(IY+19)         
  4AAC  2802           JR Z,4AB0             
  4AAE  19             ADD HL,DE             
  4AAF  88             ADC A,B               
L07_4AB0:      ; vient de 07:4AAC
  4AB0  47             LD B,A                
  4AB1  54             LD D,H                
  4AB2  5d             LD E,L                
  4AB3  21e7c0         LD HL,C0E7            
  4AB6  cd9917         CALL 1799             
  4AB9  2aa0d1         LD HL,(D1A0)          
  4ABC  2b             DEC HL                
  4ABD  22a0d1         LD (D1A0),HL          
L07_4AC0:      ; vient de 07:4A68, 07:4A98
  4AC0  2a0fc0         LD HL,(C00F)          ; _curRow
  4AC3  e5             PUSH HL               
  4AC4  3e7b           LD A,7B               
  4AC6  cda03a         CALL 3AA0             
  4AC9  2a46d1         LD HL,(D146)          
  4ACC  ed5b9ed1       LD DE,(D19E)          
  4AD0  19             ADD HL,DE             
  4AD1  2246d1         LD (D146),HL          
  4AD4  21e7c0         LD HL,C0E7            
  4AD7  cd8417         CALL 1784             
  4ADA  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  4ADD  cd9917         CALL 1799             
  4AE0  ed4ba0d1       LD BC,(D1A0)          
  4AE4  1805           JR 4AEB               

L07_4AE6:      ; vient de 07:4B12
  4AE6  cd685c         CALL 5C68             
  4AE9  382e           JR C,4B19             
L07_4AEB:      ; vient de 07:4AE4
  4AEB  c5             PUSH BC               
  4AEC  fdcb136e       BIT 5,(IY+19)         
  4AF0  280c           JR Z,4AFE             
  4AF2  cd6e5c         CALL 5C6E             
  4AF5  cde051         CALL 51E0             
  4AF8  2149d1         LD HL,D149            
  4AFB  c3094b         JP 4B09               

L07_4AFE:      ; vient de 07:4AF0
  4AFE  cd855c         CALL 5C85             
  4B01  3e13           LD A,13               
  4B03  cdc64c         CALL 4CC6             
  4B06  219fc0         LD HL,C09F            ; adresse de _OP3
L07_4B09:      ; vient de 07:4AFB
  4B09  cda63a         CALL 3AA6             
  4B0C  c1             POP BC                
  4B0D  380a           JR C,4B19             
  4B0F  0b             DEC BC                
  4B10  79             LD A,C                
  4B11  b0             OR B                  
  4B12  20d2           JR NZ,4AE6            
  4B14  3e7d           LD A,7D               
  4B16  cda03a         CALL 3AA0             
L07_4B19:      ; vient de 07:4AE9, 07:4B0D
  4B19  e1             POP HL                
  4B1A  220fc0         LD (C00F),HL          ; _curRow
  4B1D  c9             RET                   

L07_4B1E:      ; vient de 07:4A05
  4B1E  fe06           CP 06                 
  4B20  c2294b         JP NZ,4B29            
L07_4B23:      ; vient de 07:4865
  4B23  fdcb13ae       RES 5,(IY+19)         
  4B27  1809           JR 4B32               

L07_4B29:      ; vient de 07:4B20
  4B29  fe07           CP 07                 
  4B2B  c21d4c         JP NZ,4C1D            
L07_4B2E:      ; vient de 07:4875
  4B2E  fdcb13ee       SET 5,(IY+19)         
L07_4B32:      ; vient de 07:4B27
  4B32  dde5           PUSH IX               
  4B34  dd210000       LD IX,0000            
  4B38  dd39           ADD IX,SP             
  4B3A  e5             PUSH HL               
  4B3B  e5             PUSH HL               
  4B3C  e5             PUSH HL               
  4B3D  e5             PUSH HL               
  4B3E  e5             PUSH HL               
  4B3F  2a0fc0         LD HL,(C00F)          ; _curRow
  4B42  e5             PUSH HL               
  4B43  cd8c4c         CALL 4C8C             
  4B46  181a           JR 4B62               

L07_4B48:      ; vient de 07:4C01
  4B48  cd685c         CALL 5C68             
  4B4B  2a44d1         LD HL,(D144)          
  4B4E  23             INC HL                
  4B4F  2244d1         LD (D144),HL          
  4B52  210000         LD HL,0000            
  4B55  2246d1         LD (D146),HL          
  4B58  fdcb0e86       RES 0,(IY+14)         
  4B5C  fdcb0e8e       RES 1,(IY+14)         
  4B60  3e20           LD A,20               
L07_4B62:      ; vient de 07:4B46
  4B62  cda03a         CALL 3AA0             
  4B65  daf64b         JP C,4BF6             
  4B68  cdc256         CALL 56C2             
  4B6B  dd46fc         LD B,(IX-4)           
  4B6E  0e01           LD C,01               
  4B70  dd71fa         LD (IX-6),C           
  4B73  21e7c0         LD HL,C0E7            
  4B76  cd7e17         CALL 177E             
  4B79  cd5435         CALL 3554             
  4B7C  47             LD B,A                
  4B7D  54             LD D,H                
  4B7E  5d             LD E,L                
  4B7F  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  4B82  cd9917         CALL 1799             
  4B85  3e5b           LD A,5B               
  4B87  cda03a         CALL 3AA0             
  4B8A  1805           JR 4B91               

L07_4B8C:      ; vient de 07:4BEF
  4B8C  cd685c         CALL 5C68             
  4B8F  3865           JR C,4BF6             
L07_4B91:      ; vient de 07:4B8A
  4B91  fdcb136e       BIT 5,(IY+19)         
  4B95  ca9f4b         JP Z,4B9F             
  4B98  c5             PUSH BC               
  4B99  cd6e5c         CALL 5C6E             
  4B9C  c1             POP BC                
  4B9D  1803           JR 4BA2               

L07_4B9F:      ; vient de 07:4B95
  4B9F  cd855c         CALL 5C85             
L07_4BA2:      ; vient de 07:4B9D
  4BA2  cdef56         CALL 56EF             
  4BA5  2a46d1         LD HL,(D146)          
  4BA8  09             ADD HL,BC             
  4BA9  eb             EX DE,HL              
  4BAA  2a40d1         LD HL,(D140)          
  4BAD  23             INC HL                
  4BAE  cd0701         CALL 0107             
  4BB1  faba4b         JP M,4BBA             
  4BB4  ed5346d1       LD (D146),DE          
  4BB8  182a           JR 4BE4               

L07_4BBA:      ; vient de 07:4BB1
  4BBA  c5             PUSH BC               
  4BBB  fdcb136e       BIT 5,(IY+19)         
  4BBF  caca4b         JP Z,4BCA             
  4BC2  cde051         CALL 51E0             
  4BC5  2149d1         LD HL,D149            
  4BC8  1808           JR 4BD2               

L07_4BCA:      ; vient de 07:4BBF
  4BCA  3e13           LD A,13               
  4BCC  cdc64c         CALL 4CC6             
  4BCF  219fc0         LD HL,C09F            ; adresse de _OP3
L07_4BD2:      ; vient de 07:4BC8
  4BD2  cda63a         CALL 3AA6             
  4BD5  d1             POP DE                
  4BD6  381e           JR C,4BF6             
  4BD8  7b             LD A,E                
  4BD9  91             SUB C                 
  4BDA  2808           JR Z,4BE4             
  4BDC  47             LD B,A                
L07_4BDD:      ; vient de 07:4BE2
  4BDD  cd685c         CALL 5C68             
  4BE0  3814           JR C,4BF6             
  4BE2  10f9           DJNZ 4BDD             
L07_4BE4:      ; vient de 07:4BB8, 07:4BDA
  4BE4  dd7efa         LD A,(IX-6)           
  4BE7  ddbef9         CP (IX-7)             
  4BEA  2805           JR Z,4BF1             
  4BEC  dd34fa         INC (IX-6)            
  4BEF  189b           JR 4B8C               

L07_4BF1:      ; vient de 07:4BEA
  4BF1  3e5d           LD A,5D               
  4BF3  cda03a         CALL 3AA0             
L07_4BF6:      ; vient de 07:4B65, 07:4B8F, 07:4BD6, 07:4BE0
  4BF6  dd7efc         LD A,(IX-4)           
  4BF9  ddbefb         CP (IX-5)             
  4BFC  2806           JR Z,4C04             
  4BFE  dd34fc         INC (IX-4)            
  4C01  c3484b         JP 4B48               

L07_4C04:      ; vient de 07:4BFC
  4C04  3e5d           LD A,5D               
  4C06  cda03a         CALL 3AA0             
  4C09  cd4156         CALL 5641             
  4C0C  213ed1         LD HL,D13E            
  4C0F  34             INC (HL)              
  4C10  fdcb0dd6       SET 2,(IY+13)         ; appAutoScroll (appflags)
  4C14  e1             POP HL                
  4C15  220fc0         LD (C00F),HL          ; _curRow
  4C18  ddf9           LD SP,IX              
  4C1A  dde1           POP IX                
  4C1C  c9             RET                   

L07_4C1D:      ; vient de 07:4B2B
  4C1D  fe0c           CP 0C                 
  4C1F  c28b4c         JP NZ,4C8B            
L07_4C22:      ; vient de 07:4886
  4C22  dde5           PUSH IX               
  4C24  dd210000       LD IX,0000            
  4C28  dd39           ADD IX,SP             
  4C2A  e5             PUSH HL               
  4C2B  3b             DEC SP                
  4C2C  2a0fc0         LD HL,(C00F)          ; _curRow
  4C2F  e5             PUSH HL               
  4C30  cd6d55         CALL 556D             
  4C33  21e7c0         LD HL,C0E7            
  4C36  cd8417         CALL 1784             
  4C39  78             LD A,B                
  4C3A  62             LD H,D                
  4C3B  6b             LD L,E                
  4C3C  cd211c         CALL 1C21             ; _GETB_AHL
  4C3F  4f             LD C,A                
  4C40  cde218         CALL 18E2             ; _inc_ptr_bde
  4C43  78             LD A,B                
  4C44  62             LD H,D                
  4C45  6b             LD L,E                
  4C46  cd211c         CALL 1C21             ; _GETB_AHL
  4C49  cde218         CALL 18E2             ; _inc_ptr_bde
  4C4C  dd70fd         LD (IX-3),B           
  4C4F  dd72fe         LD (IX-2),D           
  4C52  dd73ff         LD (IX-1),E           
  4C55  47             LD B,A                
L07_4C56:      ; vient de 07:4C81
  4C56  79             LD A,C                
  4C57  b0             OR B                  
  4C58  2829           JR Z,4C83             
  4C5A  dd7efd         LD A,(IX-3)           
  4C5D  dd66fe         LD H,(IX-2)           
  4C60  dd6eff         LD L,(IX-1)           
  4C63  cd211c         CALL 1C21             ; _GETB_AHL
  4C66  cda03a         CALL 3AA0             
  4C69  3818           JR C,4C83             
  4C6B  0b             DEC BC                
  4C6C  dd7efd         LD A,(IX-3)           
  4C6F  dd66fe         LD H,(IX-2)           
  4C72  dd6eff         LD L,(IX-1)           
  4C75  cdce18         CALL 18CE             ; _inc_ptr_ahl
  4C78  dd77fd         LD (IX-3),A           
  4C7B  dd74fe         LD (IX-2),H           
  4C7E  dd75ff         LD (IX-1),L           
  4C81  18d3           JR 4C56               

L07_4C83:      ; vient de 07:4C58, 07:4C69
  4C83  e1             POP HL                
  4C84  220fc0         LD (C00F),HL          ; _curRow
  4C87  ddf9           LD SP,IX              
  4C89  dde1           POP IX                
L07_4C8B:      ; vient de 07:4C1F
  4C8B  c9             RET                   

L07_4C8C:      ; vient de 07:4B43
  4C8C  cd6d55         CALL 556D             
  4C8F  213ed1         LD HL,D13E            
  4C92  35             DEC (HL)              
  4C93  fdcb0d96       RES 2,(IY+13)         ; appAutoScroll (appflags)
  4C97  21e7c0         LD HL,C0E7            
  4C9A  cd8a17         CALL 178A             
  4C9D  cd211c         CALL 1C21             ; _GETB_AHL
  4CA0  dd77f9         LD (IX-7),A           
  4CA3  21e7c0         LD HL,C0E7            
  4CA6  cd8a17         CALL 178A             
  4CA9  cdce18         CALL 18CE             ; _inc_ptr_ahl
  4CAC  cd211c         CALL 1C21             ; _GETB_AHL
  4CAF  dd77fb         LD (IX-5),A           
  4CB2  3e01           LD A,01               
  4CB4  dd77fc         LD (IX-4),A           
  4CB7  3e5b           LD A,5B               
  4CB9  c9             RET                   

L07_4CBA:      ; texte décimal de OP1 à 14 chiffres, sans le mode Fix (champs modifiables) ; vient de 00:2FDE
  4CBA  fdcb0cc6       SET 0,(IY+12)         ; curflags
  4CBE  cda24f         CALL 4FA2             
  4CC1  fdcb0c86       RES 0,(IY+12)         ; curflags
  4CC5  c9             RET                   

L07_4CC6:      ; met le réel de OP1 en texte dans OP3, dans la base des modes ; A = place permise, longueur dans BC ; 13 références
  4CC6  dde5           PUSH IX               
  4CC8  dd210000       LD IX,0000            
  4CCC  dd39           ADD IX,SP             
  4CCE  e5             PUSH HL               
  4CCF  21cfff         LD HL,FFCF            
  4CD2  39             ADD HL,SP             
  4CD3  f9             LD SP,HL              
  4CD4  dd6efe         LD L,(IX-2)           
  4CD7  dd66ff         LD H,(IX-1)           
  4CDA  dd77e9         LD (IX-23),A          
  4CDD  fd460a         LD B,(IY+10)          
  4CE0  cdc951         CALL 51C9             
  4CE3  dd77eb         LD (IX-21),A          
  4CE6  fd460b         LD B,(IY+11)          
  4CE9  cdc951         CALL 51C9             
L07_4CEC:      ; vient de 07:4D56, 07:4D59, 07:4F10
  4CEC  dd77ea         LD (IX-22),A          
  4CEF  b7             OR A                  
  4CF0  203d           JR NZ,4D2F            
  4CF2  ddbeeb         CP (IX-21)            
  4CF5  2008           JR NZ,4CFF            
  4CF7  dd7ee9         LD A,(IX-23)          
  4CFA  cda24f         CALL 4FA2             
  4CFD  182b           JR 4D2A               

L07_4CFF:      ; vient de 07:4CF5
  4CFF  3eff           LD A,FF               
  4D01  cd414f         CALL 4F41             
  4D04  dd7ee9         LD A,(IX-23)          
  4D07  cda24f         CALL 4FA2             
  4D0A  cd544f         CALL 4F54             
L07_4D0D:      ; vient de 07:4D4B
  4D0D  dd7eea         LD A,(IX-22)          
  4D10  1e03           LD E,03               
  4D12  b7             OR A                  
  4D13  280c           JR Z,4D21             
  4D15  1e04           LD E,04               
  4D17  3d             DEC A                 
  4D18  2807           JR Z,4D21             
  4D1A  1e02           LD E,02               
  4D1C  3d             DEC A                 
  4D1D  2802           JR Z,4D21             
  4D1F  1e01           LD E,01               
L07_4D21:      ; vient de 07:4D13, 07:4D18, 07:4D1D
  4D21  219fc0         LD HL,C09F            ; adresse de _OP3
  4D24  09             ADD HL,BC             
  4D25  73             LD (HL),E             
  4D26  23             INC HL                
  4D27  3600           LD (HL),00            
  4D29  03             INC BC                
L07_4D2A:      ; vient de 07:4CFD
  4D2A  ddf9           LD SP,IX              
  4D2C  dde1           POP IX                
  4D2E  c9             RET                   

L07_4D2F:      ; vient de 07:4CF0
  4D2F  fe04           CP 04                 
  4D31  3028           JR NC,4D5B            
  4D33  cd134f         CALL 4F13             
  4D36  214d4d         LD HL,4D4D            
  4D39  cd410f         CALL 0F41             
  4D3C  dd7eea         LD A,(IX-22)          
  4D3F  cdee37         CALL 37EE             
  4D42  cd670f         CALL 0F67             
  4D45  cd304f         CALL 4F30             
  4D48  cd614f         CALL 4F61             
  4D4B  18c0           JR 4D0D               

L07_4D4D:      ; reprise après une erreur, filet posé en 07:4D36
  4D4D  cd2a4f         CALL 4F2A             
  4D50  dd7eeb         LD A,(IX-21)          
  4D53  ddbeea         CP (IX-22)            
  4D56  2094           JR NZ,4CEC            
L07_4D58:      ; vient de 07:4D7A
  4D58  97             SUB A                 
  4D59  1891           JR 4CEC               

L07_4D5B:      ; vient de 07:4D31
  4D5B  cd134f         CALL 4F13             
  4D5E  fe04           CP 04                 
  4D60  2069           JR NZ,4DCB            
  4D62  cdca37         CALL 37CA             
  4D65  3810           JR C,4D77             
  4D67  1195c0         LD DE,C095            ; adresse de _OP2EXPM
  4D6A  21800f         LD HL,0F80            
  4D6D  0609           LD B,09               
L07_4D6F:      ; vient de 07:4D75
  4D6F  1a             LD A,(DE)             
  4D70  be             CP (HL)               
  4D71  2009           JR NZ,4D7C            
  4D73  13             INC DE                
  4D74  23             INC HL                
  4D75  10f8           DJNZ 4D6F             
L07_4D77:      ; vient de 07:4D65
  4D77  cd2a4f         CALL 4F2A             
  4D7A  18dc           JR 4D58               

L07_4D7C:      ; vient de 07:4D71
  4D7C  97             SUB A                 
  4D7D  cd414f         CALL 4F41             
  4D80  2edc           LD L,DC               
  4D82  cd3a4f         CALL 4F3A             
  4D85  1189c0         LD DE,C089            ; adresse de _OP1
  4D88  cd264f         CALL 4F26             
  4D8B  cd1e11         CALL 111E             ; _OP2TOOP1
  4D8E  3e15           LD A,15               
  4D90  cda24f         CALL 4FA2             
  4D93  cd384f         CALL 4F38             
  4D96  eb             EX DE,HL              
  4D97  219fc0         LD HL,C09F            ; adresse de _OP3
  4D9A  cdb824         CALL 24B8             
  4D9D  2edc           LD L,DC               
  4D9F  cd3a4f         CALL 4F3A             
  4DA2  e7             RST 20                
  4DA3  3e15           LD A,15               
  4DA5  cda24f         CALL 4FA2             
  4DA8  cd544f         CALL 4F54             
  4DAB  219fc0         LD HL,C09F            ; adresse de _OP3
  4DAE  09             ADD HL,BC             
  4DAF  362f           LD (HL),2F            
  4DB1  23             INC HL                
  4DB2  3600           LD (HL),00            
  4DB4  cd384f         CALL 4F38             
  4DB7  119fc0         LD DE,C09F            ; adresse de _OP3
  4DBA  cdc024         CALL 24C0             
  4DBD  cd2a4f         CALL 4F2A             
  4DC0  219fc0         LD HL,C09F            ; adresse de _OP3
  4DC3  cda524         CALL 24A5             
  4DC6  ddf9           LD SP,IX              
  4DC8  dde1           POP IX                
  4DCA  c9             RET                   

L07_4DCB:      ; vient de 07:4D60
  4DCB  cdea15         CALL 15EA             
  4DCE  cf             RST 08                
  4DCF  cd043a         CALL 3A04             ; _FRAC
  4DD2  cd7e10         CALL 107E             ; _OP1TOOP4
  4DD5  cd5c17         CALL 175C             
  4DD8  ed5b8ac0       LD DE,(C08A)          ; _OP1EXPM
  4DDC  21fa03         LD HL,03FA            
  4DDF  19             ADD HL,DE             
  4DE0  da0c4f         JP C,4F0C             
  4DE3  3e0c           LD A,0C               
  4DE5  93             SUB E                 
  4DE6  f5             PUSH AF               
  4DE7  2edc           LD L,DC               
  4DE9  cd3a4f         CALL 4F3A             
  4DEC  1189c0         LD DE,C089            ; adresse de _OP1
  4DEF  cd264f         CALL 4F26             
  4DF2  cddf10         CALL 10DF             ; _OP4TOOP1
  4DF5  cdf431         CALL 31F4             
  4DF8  ef             RST 28                
  4DF9  cf             RST 08                
  4DFA  cd043a         CALL 3A04             ; _FRAC
  4DFD  cd7e10         CALL 107E             ; _OP1TOOP4
  4E00  cd5c17         CALL 175C             
  4E03  e1             POP HL                
  4E04  25             DEC H                 
  4E05  25             DEC H                 
  4E06  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  4E09  b7             OR A                  
  4E0A  3a8cc0         LD A,(C08C)           ; _OP1M
  4E0D  2004           JR NZ,4E13            
  4E0F  cd4812         CALL 1248             
  4E12  24             INC H                 
L07_4E13:      ; vient de 07:4E0D
  4E13  e5             PUSH HL               
  4E14  dd77cf         LD (IX-49),A          
  4E17  cddf10         CALL 10DF             ; _OP4TOOP1
  4E1A  cdf431         CALL 31F4             
  4E1D  ef             RST 28                
  4E1E  3eff           LD A,FF               
  4E20  cd414f         CALL 4F41             
  4E23  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  4E26  3efc           LD A,FC               
  4E28  bc             CP H                  
  4E29  2824           JR Z,4E4F             
  4E2B  010404         LD BC,0404            
  4E2E  09             ADD HL,BC             
  4E2F  301b           JR NC,4E4C            
  4E31  7d             LD A,L                
  4E32  b4             OR H                  
  4E33  2013           JR NZ,4E48            
  4E35  3a8cc0         LD A,(C08C)           ; _OP1M
  4E38  c650           ADD A,50              
  4E3A  27             DAA                   
  4E3B  300f           JR NC,4E4C            
  4E3D  211000         LD HL,0010            
  4E40  228cc0         LD (C08C),HL          ; _OP1M
  4E43  3efd           LD A,FD               
  4E45  328ac0         LD (C08A),A           ; _OP1EXPM
L07_4E48:      ; vient de 07:4E33
  4E48  3e04           LD A,04               
  4E4A  1808           JR 4E54               

L07_4E4C:      ; vient de 07:4E2F, 07:4E3B
  4E4C  cd2112         CALL 1221             ; _OP1SET0
L07_4E4F:      ; vient de 07:4E29
  4E4F  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  4E52  c605           ADD A,05              
L07_4E54:      ; vient de 07:4E4A
  4E54  d1             POP DE                
  4E55  ba             CP D                  
  4E56  3801           JR C,4E59             
  4E58  7a             LD A,D                
L07_4E59:      ; vient de 07:4E56
  4E59  cda24f         CALL 4FA2             
  4E5C  2a9fc0         LD HL,(C09F)          ; _OP3
  4E5F  113630         LD DE,3036            
  4E62  b7             OR A                  
  4E63  ed52           SBC HL,DE             
  4E65  dd7ecf         LD A,(IX-49)          
  4E68  200b           JR NZ,4E75            
  4E6A  219fc0         LD HL,C09F            ; adresse de _OP3
  4E6D  3630           LD (HL),30            
  4E6F  010100         LD BC,0001            
  4E72  c601           ADD A,01              
  4E74  27             DAA                   
L07_4E75:      ; vient de 07:4E68
  4E75  219fc0         LD HL,C09F            ; adresse de _OP3
  4E78  09             ADD HL,BC             
  4E79  3622           LD (HL),22            
  4E7B  23             INC HL                
  4E7C  3600           LD (HL),00            
  4E7E  fe60           CP 60                 
  4E80  f5             PUSH AF               
  4E81  2001           JR NZ,4E84            
  4E83  af             XOR A                 
L07_4E84:      ; vient de 07:4E81
  4E84  2194c0         LD HL,C094            ; adresse de _OP2
  4E87  fe10           CP 10                 
  4E89  3809           JR C,4E94             
  4E8B  f5             PUSH AF               
  4E8C  cd4812         CALL 1248             
  4E8F  c630           ADD A,30              
  4E91  77             LD (HL),A             
  4E92  23             INC HL                
  4E93  f1             POP AF                
L07_4E94:      ; vient de 07:4E89
  4E94  e60f           AND 0F                
  4E96  c630           ADD A,30              
  4E98  77             LD (HL),A             
  4E99  23             INC HL                
  4E9A  3627           LD (HL),27            
  4E9C  3a9fc0         LD A,(C09F)           ; _OP3
  4E9F  fe2e           CP 2E                 
  4EA1  2004           JR NZ,4EA7            
  4EA3  23             INC HL                
  4EA4  3e30           LD A,30               
  4EA6  77             LD (HL),A             
L07_4EA7:      ; vient de 07:4EA1
  4EA7  23             INC HL                
  4EA8  eb             EX DE,HL              
  4EA9  219fc0         LD HL,C09F            ; adresse de _OP3
  4EAC  cdb824         CALL 24B8             
  4EAF  2edc           LD L,DC               
  4EB1  cd3a4f         CALL 4F3A             
  4EB4  e5             PUSH HL               
  4EB5  e7             RST 20                
  4EB6  d1             POP DE                
  4EB7  2194c0         LD HL,C094            ; adresse de _OP2
  4EBA  cdb824         CALL 24B8             
  4EBD  f1             POP AF                
  4EBE  200a           JR NZ,4ECA            
  4EC0  cd6417         CALL 1764             
  4EC3  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  4EC6  fe08           CP 08                 
  4EC8  283f           JR Z,4F09             
L07_4ECA:      ; vient de 07:4EBE
  4ECA  3e08           LD A,08               
  4ECC  cda24f         CALL 4FA2             
  4ECF  219fc0         LD HL,C09F            ; adresse de _OP3
  4ED2  09             ADD HL,BC             
  4ED3  3614           LD (HL),14            
  4ED5  23             INC HL                
  4ED6  3600           LD (HL),00            
  4ED8  2edc           LD L,DC               
  4EDA  cd3a4f         CALL 4F3A             
  4EDD  119fc0         LD DE,C09F            ; adresse de _OP3
  4EE0  cdc024         CALL 24C0             
  4EE3  cd2a4f         CALL 4F2A             
  4EE6  cddf15         CALL 15DF             
  4EE9  2810           JR Z,4EFB             
  4EEB  21b2c0         LD HL,C0B2            ; adresse de _OP4+8
  4EEE  11b3c0         LD DE,C0B3            ; adresse de _OP4+9
  4EF1  011400         LD BC,0014            
  4EF4  edb8           LDDR                  
  4EF6  3e1a           LD A,1A               
  4EF8  329fc0         LD (C09F),A           ; _OP3
L07_4EFB:      ; vient de 07:4EE9
  4EFB  cd544f         CALL 4F54             
  4EFE  219fc0         LD HL,C09F            ; adresse de _OP3
  4F01  cda524         CALL 24A5             
  4F04  ddf9           LD SP,IX              
  4F06  dde1           POP IX                
  4F08  c9             RET                   

L07_4F09:      ; vient de 07:4EC8
  4F09  cd544f         CALL 4F54             
L07_4F0C:      ; vient de 07:4DE0
  4F0C  cd2a4f         CALL 4F2A             
  4F0F  97             SUB A                 
  4F10  c3ec4c         JP 4CEC               

L07_4F13:      ; vient de 07:4D33, 07:4D5B
  4F13  2ef6           LD L,F6               
  4F15  cd3a4f         CALL 4F3A             
  4F18  1189c0         LD DE,C089            ; adresse de _OP1
  4F1B  cd264f         CALL 4F26             
  4F1E  2eec           LD L,EC               
  4F20  cd3a4f         CALL 4F3A             
  4F23  1194c0         LD DE,C094            ; adresse de _OP2
L07_4F26:      ; vient de 07:4D88, 07:4DEF, 07:4F1B
  4F26  eb             EX DE,HL              
  4F27  c32611         JP 1126               ; _MOV10B

L07_4F2A:      ; vient de 07:4D4D, 07:4D77, 07:4DBD, 07:4EE3, 07:4F0C
  4F2A  2ef6           LD L,F6               
  4F2C  cd3a4f         CALL 4F3A             
  4F2F  e7             RST 20                
L07_4F30:      ; vient de 07:4D45
  4F30  2eec           LD L,EC               
  4F32  cd3a4f         CALL 4F3A             
  4F35  c39411         JP 1194               ; _MOV10TOOP2

L07_4F38:      ; vient de 07:4D93, 07:4DB4
  4F38  2ecf           LD L,CF               
L07_4F3A:      ; 9 références
  4F3A  dde5           PUSH IX               
  4F3C  d1             POP DE                
  4F3D  26ff           LD H,FF               
  4F3F  19             ADD HL,DE             
  4F40  c9             RET                   

L07_4F41:      ; vient de 07:4D01, 07:4D7D, 07:4E20
  4F41  2148d1         LD HL,D148            
  4F44  46             LD B,(HL)             
  4F45  dd70ce         LD (IX-50),B          
  4F48  77             LD (HL),A             
  4F49  3aefc3         LD A,(C3EF)           
  4F4C  dd77cd         LD (IX-51),A          
  4F4F  fd360a00       LD (IY+10),00         
  4F53  c9             RET                   

L07_4F54:      ; vient de 07:4D0A, 07:4DA8, 07:4EFB, 07:4F09
  4F54  dd7ece         LD A,(IX-50)          
  4F57  3248d1         LD (D148),A           
  4F5A  dd7ecd         LD A,(IX-51)          
  4F5D  32efc3         LD (C3EF),A           
  4F60  c9             RET                   

L07_4F61:      ; vient de 07:4D48
  4F61  119fc0         LD DE,C09F            ; adresse de _OP3
  4F64  0608           LD B,08               
  4F66  218cc0         LD HL,C08C            ; adresse de _OP1M
  4F69  cb81           RES 0,C               
L07_4F6B:      ; vient de 07:4F7C
  4F6B  7e             LD A,(HL)             
  4F6C  07             RLCA                  
  4F6D  07             RLCA                  
  4F6E  07             RLCA                  
  4F6F  07             RLCA                  
  4F70  e60f           AND 0F                
  4F72  cd924f         CALL 4F92             
  4F75  7e             LD A,(HL)             
  4F76  e60f           AND 0F                
  4F78  cd924f         CALL 4F92             
  4F7B  23             INC HL                
  4F7C  10ed           DJNZ 4F6B             
  4F7E  cb41           BIT 0,C               
  4F80  2004           JR NZ,4F86            
  4F82  3e30           LD A,30               
  4F84  12             LD (DE),A             
  4F85  13             INC DE                
L07_4F86:      ; vient de 07:4F80
  4F86  219fc0         LD HL,C09F            ; adresse de _OP3
  4F89  eb             EX DE,HL              
  4F8A  3600           LD (HL),00            
  4F8C  b7             OR A                  
  4F8D  ed52           SBC HL,DE             
  4F8F  4d             LD C,L                
  4F90  44             LD B,H                
  4F91  c9             RET                   

L07_4F92:      ; vient de 07:4F72, 07:4F78
  4F92  2003           JR NZ,4F97            
  4F94  cb41           BIT 0,C               
  4F96  c8             RET Z                 
L07_4F97:      ; vient de 07:4F92
  4F97  fe0a           CP 0A                 
  4F99  3002           JR NC,4F9D            
  4F9B  c630           ADD A,30              
L07_4F9D:      ; vient de 07:4F99
  4F9D  12             LD (DE),A             
  4F9E  13             INC DE                
  4F9F  cbc1           SET 0,C               
  4FA1  c9             RET                   

L07_4FA2:      ; texte décimal de OP1 dans OP3 : 12 chiffres, modes Normal, Sci, Eng et Fix ; A = place permise ; 8 références
  4FA2  dde5           PUSH IX               
  4FA4  dd210000       LD IX,0000            
  4FA8  dd39           ADD IX,SP             
  4FAA  e5             PUSH HL               
  4FAB  e5             PUSH HL               
  4FAC  3b             DEC SP                
  4FAD  fdcb0c8e       RES 1,(IY+12)         ; curflags
  4FB1  dd77fd         LD (IX-3),A           
  4FB4  dd77fe         LD (IX-2),A           
  4FB7  97             SUB A                 
  4FB8  3293c0         LD (C093),A           ; _OP1EXT
  4FBB  cd6014         CALL 1460             
  4FBE  200c           JR NZ,4FCC            
  4FC0  1189c0         LD DE,C089            ; adresse de _OP1
  4FC3  1a             LD A,(DE)             
  4FC4  e61f           AND 1F                
  4FC6  47             LD B,A                
  4FC7  cd2112         CALL 1221             ; _OP1SET0
  4FCA  78             LD A,B                
  4FCB  12             LD (DE),A             
L07_4FCC:      ; vient de 07:4FBE
  4FCC  cd1611         CALL 1116             ; _OP1TOOP5
L07_4FCF:      ; vient de 07:5129
  4FCF  97             SUB A                 
  4FD0  fdcb0c46       BIT 0,(IY+12)         ; curflags
  4FD4  2003           JR NZ,4FD9            
  4FD6  3aefc3         LD A,(C3EF)           
L07_4FD9:      ; vient de 07:4FD4, 07:5048
  4FD9  dd77ff         LD (IX-1),A           
  4FDC  3a89c0         LD A,(C089)           ; _OP1
  4FDF  b7             OR A                  
  4FE0  f2e64f         JP P,4FE6             
  4FE3  dd35fd         DEC (IX-3)            
L07_4FE6:      ; vient de 07:4FE0
  4FE6  ddcbff46       BIT 0,(IX-1)          
  4FEA  2028           JR NZ,5014            
  4FEC  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  4FEF  cb54           BIT 2,H               
  4FF1  c29250         JP NZ,5092            
  4FF4  11fdfb         LD DE,FBFD            
  4FF7  cd0701         CALL 0107             
  4FFA  3814           JR C,5010             
  4FFC  13             INC DE                
  4FFD  13             INC DE                
L07_4FFE:      ; vient de 07:500E
  4FFE  cd0701         CALL 0107             
  5001  ca9250         JP Z,5092             
  5004  cd6912         CALL 1269             
  5007  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  500A  23             INC HL                
  500B  228ac0         LD (C08A),HL          ; _OP1EXPM
  500E  18ee           JR 4FFE               

L07_5010:      ; vient de 07:4FFA
  5010  ddcbffc6       SET 0,(IX-1)          
L07_5014:      ; vient de 07:4FEA
  5014  ddcbff4e       BIT 1,(IX-1)          
  5018  2830           JR Z,504A             
  501A  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  501D  3e03           LD A,03               
  501F  cd1501         CALL 0115             
  5022  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  5025  5f             LD E,A                
  5026  1600           LD D,00               
  5028  b7             OR A                  
  5029  ed52           SBC HL,DE             
  502B  16fc           LD D,FC               
  502D  ed538ac0       LD (C08A),DE          ; _OP1EXPM
  5031  1821           JR 5054               

L07_5033:      ; vient de 07:50A8, 07:50B0, 07:50C0, 07:50C9
  5033  dd7efe         LD A,(IX-2)           
  5036  dd77fd         LD (IX-3),A           
  5039  fdcb0c46       BIT 0,(IY+12)         ; curflags
  503D  2007           JR NZ,5046            
  503F  fdcb0a4e       BIT 1,(IY+10)         ; fmtEng (fmtflags)
  5043  c4e410         CALL NZ,10E4          ; _OP5TOOP1
L07_5046:      ; vient de 07:503D
  5046  3e01           LD A,01               
  5048  188f           JR 4FD9               

L07_504A:      ; vient de 07:5018
  504A  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  504D  1100fc         LD DE,FC00            
  5050  ed538ac0       LD (C08A),DE          ; _OP1EXPM
L07_5054:      ; vient de 07:5031
  5054  dd35fd         DEC (IX-3)            
  5057  97             SUB A                 
  5058  110004         LD DE,0400            
  505B  19             ADD HL,DE             
  505C  380b           JR C,5069             
  505E  3e1a           LD A,1A               
  5060  eb             EX DE,HL              
  5061  210000         LD HL,0000            
  5064  ed52           SBC HL,DE             
  5066  dd35fd         DEC (IX-3)            
L07_5069:      ; vient de 07:505C
  5069  dd77fc         LD (IX-4),A           
  506C  97             SUB A                 
  506D  f5             PUSH AF               
L07_506E:      ; vient de 07:507C
  506E  cd1301         CALL 0113             
  5071  c630           ADD A,30              
  5073  f5             PUSH AF               
  5074  dd35fd         DEC (IX-3)            
  5077  fa900e         JP M,0E90             
  507A  7d             LD A,L                
  507B  b4             OR H                  
  507C  20f0           JR NZ,506E            
  507E  21c0c0         LD HL,C0C0            ; adresse de _OP6
  5081  361b           LD (HL),1B            
  5083  23             INC HL                
  5084  dd7efc         LD A,(IX-4)           
  5087  b7             OR A                  
  5088  2802           JR Z,508C             
  508A  77             LD (HL),A             
  508B  23             INC HL                
L07_508C:      ; vient de 07:5088, 07:5090
  508C  f1             POP AF                
  508D  77             LD (HL),A             
  508E  23             INC HL                
  508F  b7             OR A                  
  5090  20fa           JR NZ,508C            
L07_5092:      ; vient de 07:4FF1, 07:5001
  5092  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  5095  110104         LD DE,0401            
  5098  19             ADD HL,DE             
  5099  dd75fb         LD (IX-5),L           
  509C  fdcb0c46       BIT 0,(IY+12)         ; curflags
  50A0  2818           JR Z,50BA             
  50A2  110f00         LD DE,000F            
  50A5  cd0701         CALL 0107             
  50A8  3089           JR NC,5033            
  50AA  7d             LD A,L                
  50AB  ddbefd         CP (IX-3)             
  50AE  287c           JR Z,512C             
  50B0  d23350         JP NC,5033            
  50B3  dd35fd         DEC (IX-3)            
  50B6  2e10           LD L,10               
  50B8  182a           JR 50E4               

L07_50BA:      ; vient de 07:50A0
  50BA  110d00         LD DE,000D            
  50BD  cd0701         CALL 0107             
  50C0  d23350         JP NC,5033            
  50C3  7d             LD A,L                
  50C4  ddbefd         CP (IX-3)             
  50C7  2810           JR Z,50D9             
  50C9  d23350         JP NC,5033            
  50CC  dd35fd         DEC (IX-3)            
  50CF  3e0c           LD A,0C               
  50D1  ddbefd         CP (IX-3)             
  50D4  3003           JR NC,50D9            
  50D6  dd77fd         LD (IX-3),A           
L07_50D9:      ; vient de 07:50C7, 07:50D4
  50D9  3a48d1         LD A,(D148)           
  50DC  b7             OR A                  
  50DD  faf350         JP M,50F3             
  50E0  dd86fb         ADD A,(IX-5)          
  50E3  6f             LD L,A                
L07_50E4:      ; vient de 07:50B8
  50E4  dd7efd         LD A,(IX-3)           
  50E7  bd             CP L                  
  50E8  3809           JR C,50F3             
  50EA  dd75fd         LD (IX-3),L           
  50ED  fdcb0c46       BIT 0,(IY+12)         ; curflags
  50F1  2039           JR NZ,512C            
L07_50F3:      ; vient de 07:50DD, 07:50E8
  50F3  3e05           LD A,05               
  50F5  dd4efd         LD C,(IX-3)           
  50F8  cb29           SRA C                 
  50FA  3802           JR C,50FE             
  50FC  3e50           LD A,50               
L07_50FE:      ; vient de 07:50FA
  50FE  218cc0         LD HL,C08C            ; adresse de _OP1M
  5101  0600           LD B,00               
  5103  09             ADD HL,BC             
  5104  41             LD B,C                
  5105  04             INC B                 
  5106  cd1313         CALL 1313             
  5109  3021           JR NC,512C            
  510B  cd6011         CALL 1160             
  510E  2ab6c0         LD HL,(C0B6)          ; _OP5EXPM
  5111  11e7ff         LD DE,FFE7            
  5114  cd0701         CALL 0107             
  5117  2813           JR Z,512C             
  5119  23             INC HL                
  511A  228ac0         LD (C08A),HL          ; _OP1EXPM
  511D  218cc0         LD HL,C08C            ; adresse de _OP1M
  5120  cdeb11         CALL 11EB             
  5123  dd7efe         LD A,(IX-2)           
  5126  dd77fd         LD (IX-3),A           
  5129  c3cf4f         JP 4FCF               

L07_512C:      ; vient de 07:50AE, 07:50F1, 07:5109, 07:5117
  512C  dd4efb         LD C,(IX-5)           
  512F  218cc0         LD HL,C08C            ; adresse de _OP1M
  5132  119fc0         LD DE,C09F            ; adresse de _OP3
  5135  3ab5c0         LD A,(C0B5)           ; _OP5
  5138  b7             OR A                  
  5139  f24051         JP P,5140             
  513C  3e1a           LD A,1A               
  513E  12             LD (DE),A             
  513F  13             INC DE                
L07_5140:      ; vient de 07:5139
  5140  dd7efd         LD A,(IX-3)           
  5143  b7             OR A                  
  5144  2005           JR NZ,514B            
  5146  cda751         CALL 51A7             
  5149  1821           JR 516C               

L07_514B:      ; vient de 07:5144, 07:516A
  514B  cd9651         CALL 5196             
  514E  7e             LD A,(HL)             
  514F  1f             RRA                   
  5150  1f             RRA                   
  5151  1f             RRA                   
  5152  1f             RRA                   
  5153  e60f           AND 0F                
  5155  cda751         CALL 51A7             
  5158  dd35fd         DEC (IX-3)            
  515B  280f           JR Z,516C             
  515D  cd9651         CALL 5196             
  5160  7e             LD A,(HL)             
  5161  23             INC HL                
  5162  e60f           AND 0F                
  5164  cda751         CALL 51A7             
  5167  dd35fd         DEC (IX-3)            
  516A  20df           JR NZ,514B            
L07_516C:      ; vient de 07:5149, 07:515B
  516C  ed5bc8c0       LD DE,(C0C8)          ; _OP6+8
  5170  ddcbff46       BIT 0,(IX-1)          
  5174  280c           JR Z,5182             
  5176  21c0c0         LD HL,C0C0            ; adresse de _OP6
L07_5179:      ; vient de 07:5180
  5179  7e             LD A,(HL)             
  517A  23             INC HL                
  517B  b7             OR A                  
  517C  2804           JR Z,5182             
  517E  12             LD (DE),A             
  517F  13             INC DE                
  5180  18f7           JR 5179               

L07_5182:      ; vient de 07:5174, 07:517C
  5182  97             SUB A                 
  5183  12             LD (DE),A             
  5184  eb             EX DE,HL              
  5185  119fc0         LD DE,C09F            ; adresse de _OP3
  5188  ed52           SBC HL,DE             
  518A  4d             LD C,L                
  518B  44             LD B,H                
  518C  c5             PUSH BC               
  518D  cde410         CALL 10E4             ; _OP5TOOP1
  5190  c1             POP BC                
  5191  ddf9           LD SP,IX              
  5193  dde1           POP IX                
  5195  c9             RET                   

L07_5196:      ; vient de 07:514B, 07:515D
  5196  79             LD A,C                
  5197  0d             DEC C                 
  5198  b7             OR A                  
  5199  c0             RET NZ                
  519A  3e2e           LD A,2E               
  519C  12             LD (DE),A             
  519D  ed53c8c0       LD (C0C8),DE          ; _OP6+8
  51A1  13             INC DE                
  51A2  fdcb0cce       SET 1,(IY+12)         ; curflags
  51A6  c9             RET                   

L07_51A7:      ; vient de 07:5146, 07:5155, 07:5164
  51A7  fe0a           CP 0A                 
  51A9  3002           JR NC,51AD            
  51AB  c630           ADD A,30              
L07_51AD:      ; vient de 07:51A9
  51AD  12             LD (DE),A             
  51AE  13             INC DE                
  51AF  fdcb0c4e       BIT 1,(IY+12)         ; curflags
  51B3  280f           JR Z,51C4             
  51B5  fe30           CP 30                 
  51B7  200b           JR NZ,51C4            
  51B9  fdcb0c46       BIT 0,(IY+12)         ; curflags
  51BD  c0             RET NZ                
  51BE  3a48d1         LD A,(D148)           
  51C1  feff           CP FF                 
  51C3  c8             RET Z                 
L07_51C4:      ; vient de 07:51B3, 07:51B7
  51C4  ed53c8c0       LD (C0C8),DE          ; _OP6+8
  51C8  c9             RET                   

L07_51C9:      ; base d'affichage tirée des bits 2 à 4 de B (table 51D8h) ; vient de 07:4CE0, 07:4CE9
  51C9  78             LD A,B                
  51CA  e61c           AND 1C                
  51CC  0f             RRCA                  
  51CD  0f             RRCA                  
  51CE  5f             LD E,A                
  51CF  1600           LD D,00               
  51D1  21d851         LD HL,51D8            
  51D4  19             ADD HL,DE             
  51D5  7e             LD A,(HL)             
  51D6  b7             OR A                  
  51D7  c9             RET                   

  51D8  db 00h,01h,02h,04h,03h,00h,00h,05h

L07_51E0:      ; met le complexe de OP1 en texte : deux parties séparées par une virgule, en polaire si le mode le demande ; 11 références
  51E0  dde5           PUSH IX               
  51E2  dd210000       LD IX,0000            
  51E6  dd39           ADD IX,SP             
  51E8  3b             DEC SP                
  51E9  dd36ff2c       LD (IX-1),2C          
  51ED  fdcb0b6e       BIT 5,(IY+11)         
  51F1  281d           JR Z,5210             
  51F3  2189c0         LD HL,C089            ; adresse de _OP1
  51F6  118ad1         LD DE,D18A            
  51F9  cd2611         CALL 1126             ; _MOV10B
  51FC  23             INC HL                
  51FD  cd2611         CALL 1126             ; _MOV10B
  5200  214e52         LD HL,524E            
  5203  cd410f         CALL 0F41             
  5206  cd335c         CALL 5C33             
  5209  cd670f         CALL 0F67             
  520C  dd36ff13       LD (IX-1),13          
L07_5210:      ; vient de 07:51F1, 07:5254
  5210  212800         LD HL,0028            
  5213  2249d1         LD (D149),HL          
  5216  3e15           LD A,15               
  5218  cdc64c         CALL 4CC6             
  521B  219fc0         LD HL,C09F            ; adresse de _OP3
  521E  1149d1         LD DE,D149            
  5221  cdc024         CALL 24C0             
  5224  dd7eff         LD A,(IX-1)           
  5227  cd2e56         CALL 562E             
  522A  cd4914         CALL 1449             
  522D  3e15           LD A,15               
  522F  cdc64c         CALL 4CC6             
  5232  cd4914         CALL 1449             
  5235  219fc0         LD HL,C09F            ; adresse de _OP3
  5238  1149d1         LD DE,D149            
  523B  cdc024         CALL 24C0             
  523E  3e29           LD A,29               
  5240  cd2e56         CALL 562E             
  5243  2149d1         LD HL,D149            
  5246  cda524         CALL 24A5             
  5249  ddf9           LD SP,IX              
  524B  dde1           POP IX                
  524D  c9             RET                   

L07_524E:      ; reprise après une erreur, filet posé en 07:5200
  524E  218ad1         LD HL,D18A            
  5251  cd9311         CALL 1193             
  5254  18ba           JR 5210               

L07_5256:      ; vient de 07:4807
  5256  dde5           PUSH IX               
  5258  dd210000       LD IX,0000            
  525C  dd39           ADD IX,SP             
  525E  e5             PUSH HL               
  525F  e5             PUSH HL               
  5260  e5             PUSH HL               
  5261  e5             PUSH HL               
  5262  3b             DEC SP                
  5263  d7             RST 10                
  5264  21e7c0         LD HL,C0E7            
  5267  cd9917         CALL 1799             
  526A  78             LD A,B                
  526B  62             LD H,D                
  526C  6b             LD L,E                
  526D  cdce18         CALL 18CE             ; _inc_ptr_ahl
  5270  dd77f7         LD (IX-9),A           
  5273  dd74f8         LD (IX-8),H           
  5276  dd75f9         LD (IX-7),L           
  5279  cd211c         CALL 1C21             ; _GETB_AHL
  527C  dd77fa         LD (IX-6),A           
  527F  fe04           CP 04                 
  5281  d2ae53         JP NC,53AE            
  5284  fe02           CP 02                 
  5286  da8053         JP C,5380             
  5289  2041           JR NZ,52CC            
  528B  fdcb0b76       BIT 6,(IY+11)         
  528F  ca8053         JP Z,5380             
  5292  dd46f7         LD B,(IX-9)           
  5295  dd56f8         LD D,(IX-8)           
  5298  dd5ef9         LD E,(IX-7)           
  529B  cde218         CALL 18E2             ; _inc_ptr_bde
  529E  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  52A1  cd9917         CALL 1799             
  52A4  cd6e5c         CALL 5C6E             
  52A7  218053         LD HL,5380            
  52AA  cd410f         CALL 0F41             
  52AD  cd335c         CALL 5C33             
  52B0  cd670f         CALL 0F67             
  52B3  cd1c56         CALL 561C             
  52B6  cd3356         CALL 5633             
  52B9  3e13           LD A,13               
  52BB  cd2e56         CALL 562E             
  52BE  cd1e11         CALL 111E             ; _OP2TOOP1
  52C1  cd3356         CALL 5633             
  52C4  cd2356         CALL 5623             
  52C7  ddf9           LD SP,IX              
  52C9  dde1           POP IX                
  52CB  c9             RET                   

L07_52CC:      ; vient de 07:5289
  52CC  fdcb0b76       BIT 6,(IY+11)         
  52D0  ca8053         JP Z,5380             
  52D3  dd46f7         LD B,(IX-9)           
  52D6  dd56f8         LD D,(IX-8)           
  52D9  dd5ef9         LD E,(IX-7)           
  52DC  cde218         CALL 18E2             ; _inc_ptr_bde
  52DF  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  52E2  cd9917         CALL 1799             
  52E5  cd6e5c         CALL 5C6E             
  52E8  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  52EB  cd8417         CALL 1784             
  52EE  21eac0         LD HL,C0EA            
  52F1  cd9917         CALL 1799             
  52F4  218053         LD HL,5380            
  52F7  cd410f         CALL 0F41             
  52FA  cd335c         CALL 5C33             
  52FD  cd670f         CALL 0F67             
  5300  fdcb0b7e       BIT 7,(IY+11)         
  5304  284a           JR Z,5350             
  5306  2194c0         LD HL,C094            ; adresse de _OP2
  5309  118ad1         LD DE,D18A            
  530C  cd2611         CALL 1126             ; _MOV10B
  530F  cf             RST 08                
  5310  21eac0         LD HL,C0EA            
  5313  cd8417         CALL 1784             
  5316  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  5319  cd9917         CALL 1799             
  531C  cd855c         CALL 5C85             
  531F  218053         LD HL,5380            
  5322  cd410f         CALL 0F41             
  5325  cd335c         CALL 5C33             
  5328  cd670f         CALL 0F67             
  532B  cd1c56         CALL 561C             
  532E  cd3356         CALL 5633             
  5331  3e13           LD A,13               
  5333  cd2e56         CALL 562E             
  5336  218ad1         LD HL,D18A            
  5339  e7             RST 20                
  533A  cd3356         CALL 5633             
  533D  3e13           LD A,13               
  533F  cd2e56         CALL 562E             
  5342  cd1e11         CALL 111E             ; _OP2TOOP1
  5345  cd3356         CALL 5633             
  5348  cd2356         CALL 5623             
  534B  ddf9           LD SP,IX              
  534D  dde1           POP IX                
  534F  c9             RET                   

L07_5350:      ; vient de 07:5304
  5350  cd1c56         CALL 561C             
  5353  cd3356         CALL 5633             
  5356  3e13           LD A,13               
  5358  cd2e56         CALL 562E             
  535B  cd1e11         CALL 111E             ; _OP2TOOP1
  535E  cd3356         CALL 5633             
  5361  3e20           LD A,20               
  5363  cd2e56         CALL 562E             
  5366  21eac0         LD HL,C0EA            
  5369  cd8417         CALL 1784             
  536C  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  536F  cd9917         CALL 1799             
  5372  cd855c         CALL 5C85             
  5375  cd3356         CALL 5633             
  5378  cd2356         CALL 5623             
  537B  ddf9           LD SP,IX              
  537D  dde1           POP IX                
  537F  c9             RET                   

L07_5380:      ; reprise après une erreur, filets posés en 07:52A7, 07:52F4, 07:531F ; vient de 07:5286, 07:528F, 07:52D0
  5380  cd1c56         CALL 561C             
  5383  21e7c0         LD HL,C0E7            
  5386  cd8417         CALL 1784             
  5389  cde218         CALL 18E2             ; _inc_ptr_bde
  538C  cde218         CALL 18E2             ; _inc_ptr_bde
  538F  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  5392  cd9917         CALL 1799             
L07_5395:      ; vient de 07:53A3
  5395  cd855c         CALL 5C85             
  5398  cd3356         CALL 5633             
  539B  3e20           LD A,20               
  539D  cd2e56         CALL 562E             
  53A0  dd35fa         DEC (IX-6)            
  53A3  20f0           JR NZ,5395            
  53A5  1b             DEC DE                
  53A6  cd2356         CALL 5623             
  53A9  ddf9           LD SP,IX              
  53AB  dde1           POP IX                
  53AD  c9             RET                   

L07_53AE:      ; vient de 07:5281
  53AE  fdcb13ae       RES 5,(IY+19)         
  53B2  1824           JR 53D8               

L07_53B4:      ; vient de 07:4817
  53B4  dde5           PUSH IX               
  53B6  dd210000       LD IX,0000            
  53BA  dd39           ADD IX,SP             
  53BC  e5             PUSH HL               
  53BD  e5             PUSH HL               
  53BE  e5             PUSH HL               
  53BF  e5             PUSH HL               
  53C0  3b             DEC SP                
  53C1  d7             RST 10                
  53C2  21e7c0         LD HL,C0E7            
  53C5  cd9917         CALL 1799             
  53C8  cde218         CALL 18E2             ; _inc_ptr_bde
  53CB  78             LD A,B                
  53CC  62             LD H,D                
  53CD  6b             LD L,E                
  53CE  cd211c         CALL 1C21             ; _GETB_AHL
  53D1  dd77fa         LD (IX-6),A           
  53D4  fdcb13ee       SET 5,(IY+19)         
L07_53D8:      ; vient de 07:53B2
  53D8  cdcf55         CALL 55CF             
  53DB  cdba56         CALL 56BA             
  53DE  21e7c0         LD HL,C0E7            
  53E1  cd8417         CALL 1784             
  53E4  cde218         CALL 18E2             ; _inc_ptr_bde
  53E7  cde218         CALL 18E2             ; _inc_ptr_bde
  53EA  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  53ED  cd9917         CALL 1799             
L07_53F0:      ; vient de 07:5412
  53F0  fdcb136e       BIT 5,(IY+19)         
  53F4  2808           JR Z,53FE             
  53F6  cd6e5c         CALL 5C6E             
  53F9  cde051         CALL 51E0             
  53FC  1808           JR 5406               

L07_53FE:      ; vient de 07:53F4
  53FE  cd855c         CALL 5C85             
  5401  3e13           LD A,13               
  5403  cdc64c         CALL 4CC6             
L07_5406:      ; vient de 07:53FC
  5406  cdd256         CALL 56D2             
  5409  0600           LD B,00               
  540B  0c             INC C                 
  540C  cd0e57         CALL 570E             
  540F  dd35fa         DEC (IX-6)            
  5412  20dc           JR NZ,53F0            
  5414  dd4efb         LD C,(IX-5)           
  5417  dd46fc         LD B,(IX-4)           
  541A  0b             DEC BC                
  541B  ddf9           LD SP,IX              
  541D  dde1           POP IX                
  541F  c9             RET                   

L07_5420:      ; vient de 07:482B, 07:4847
  5420  cd6a54         CALL 546A             
  5423  dde5           PUSH IX               
  5425  dd210000       LD IX,0000            
  5429  dd39           ADD IX,SP             
  542B  3b             DEC SP                
  542C  dd36ff02       LD (IX-1),02          
  5430  cd5e3d         CALL 3D5E             
  5433  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
L07_5436:      ; vient de 07:545D
  5436  c5             PUSH BC               
  5437  fdcb136e       BIT 5,(IY+19)         
  543B  2808           JR Z,5445             
  543D  cd6e5c         CALL 5C6E             
  5440  cde051         CALL 51E0             
  5443  1808           JR 544D               

L07_5445:      ; vient de 07:543B
  5445  cd855c         CALL 5C85             
  5448  3e13           LD A,13               
  544A  cdc64c         CALL 4CC6             
L07_544D:      ; vient de 07:5443
  544D  0c             INC C                 
  544E  dd7eff         LD A,(IX-1)           
  5451  81             ADD A,C               
  5452  dd77ff         LD (IX-1),A           
  5455  c1             POP BC                
  5456  fe16           CP 16                 
  5458  3005           JR NC,545F            
  545A  0b             DEC BC                
  545B  79             LD A,C                
  545C  b0             OR B                  
  545D  20d7           JR NZ,5436            
L07_545F:      ; vient de 07:5458
  545F  dd4eff         LD C,(IX-1)           
  5462  0600           LD B,00               
  5464  0b             DEC BC                
  5465  ddf9           LD SP,IX              
  5467  dde1           POP IX                
  5469  c9             RET                   

L07_546A:      ; vient de 07:5420
  546A  210000         LD HL,0000            
  546D  229ed1         LD (D19E),HL          
  5470  d7             RST 10                
  5471  78             LD A,B                
  5472  62             LD H,D                
  5473  6b             LD L,E                
  5474  cd211c         CALL 1C21             ; _GETB_AHL
  5477  4f             LD C,A                
  5478  cde218         CALL 18E2             ; _inc_ptr_bde
  547B  78             LD A,B                
  547C  62             LD H,D                
  547D  6b             LD L,E                
  547E  cd211c         CALL 1C21             ; _GETB_AHL
  5481  cde218         CALL 18E2             ; _inc_ptr_bde
  5484  21e7c0         LD HL,C0E7            
  5487  cd9917         CALL 1799             
  548A  47             LD B,A                
  548B  ed43a0d1       LD (D1A0),BC          
  548F  79             LD A,C                
  5490  b0             OR B                  
  5491  c0             RET NZ                
  5492  21ffff         LD HL,FFFF            
  5495  2284c3         LD (C384),HL          
  5498  c3bc0e         JP 0EBC               

L07_549B:      ; vient de 07:485F
  549B  fdcb13ae       RES 5,(IY+19)         
  549F  1804           JR 54A5               

L07_54A1:      ; vient de 07:486F
  54A1  fdcb13ee       SET 5,(IY+19)         
L07_54A5:      ; vient de 07:549F
  54A5  dde5           PUSH IX               
  54A7  dd210000       LD IX,0000            
  54AB  dd39           ADD IX,SP             
  54AD  e5             PUSH HL               
  54AE  e5             PUSH HL               
  54AF  cdda55         CALL 55DA             
  54B2  21e7c0         LD HL,C0E7            
  54B5  cd8417         CALL 1784             
  54B8  cde218         CALL 18E2             ; _inc_ptr_bde
  54BB  78             LD A,B                
  54BC  62             LD H,D                
  54BD  6b             LD L,E                
  54BE  cd211c         CALL 1C21             ; _GETB_AHL
  54C1  dd77ff         LD (IX-1),A           
  54C4  cde218         CALL 18E2             ; _inc_ptr_bde
  54C7  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  54CA  cd9917         CALL 1799             
L07_54CD:      ; vient de 07:5520
  54CD  21a5d1         LD HL,D1A5            
  54D0  cd8a17         CALL 178A             
  54D3  dd77fc         LD (IX-4),A           
  54D6  dd74fd         LD (IX-3),H           
  54D9  dd75fe         LD (IX-2),L           
  54DC  41             LD B,C                
L07_54DD:      ; vient de 07:551B
  54DD  c5             PUSH BC               
  54DE  fdcb136e       BIT 5,(IY+19)         
  54E2  2808           JR Z,54EC             
  54E4  cd6e5c         CALL 5C6E             
  54E7  cde051         CALL 51E0             
  54EA  1808           JR 54F4               

L07_54EC:      ; vient de 07:54E2
  54EC  cd855c         CALL 5C85             
  54EF  3e13           LD A,13               
  54F1  cdc64c         CALL 4CC6             
L07_54F4:      ; vient de 07:54EA
  54F4  dd7efc         LD A,(IX-4)           
  54F7  dd66fd         LD H,(IX-3)           
  54FA  dd6efe         LD L,(IX-2)           
  54FD  cd211c         CALL 1C21             ; _GETB_AHL
  5500  b9             CP C                  
  5501  3002           JR NC,5505            
  5503  79             LD A,C                
  5504  77             LD (HL),A             
L07_5505:      ; vient de 07:5501
  5505  dd7efc         LD A,(IX-4)           
  5508  dd66fd         LD H,(IX-3)           
  550B  dd6efe         LD L,(IX-2)           
  550E  cdce18         CALL 18CE             ; _inc_ptr_ahl
  5511  dd77fc         LD (IX-4),A           
  5514  dd74fd         LD (IX-3),H           
  5517  dd75fe         LD (IX-2),L           
  551A  c1             POP BC                
  551B  10c0           DJNZ 54DD             
  551D  dd35ff         DEC (IX-1)            
  5520  20ab           JR NZ,54CD            
  5522  dd71ff         LD (IX-1),C           
  5525  21a5d1         LD HL,D1A5            
  5528  cd8417         CALL 1784             
  552B  dd70fc         LD (IX-4),B           
  552E  dd72fd         LD (IX-3),D           
  5531  dd73fe         LD (IX-2),E           
  5534  210300         LD HL,0003            
  5537  e5             PUSH HL               
L07_5538:      ; vient de 07:5563
  5538  dd7efc         LD A,(IX-4)           
  553B  dd66fd         LD H,(IX-3)           
  553E  dd6efe         LD L,(IX-2)           
  5541  cd211c         CALL 1C21             ; _GETB_AHL
  5544  3c             INC A                 
  5545  5f             LD E,A                
  5546  1600           LD D,00               
  5548  e1             POP HL                
  5549  19             ADD HL,DE             
  554A  e5             PUSH HL               
  554B  dd7efc         LD A,(IX-4)           
  554E  dd66fd         LD H,(IX-3)           
  5551  dd6efe         LD L,(IX-2)           
  5554  cdce18         CALL 18CE             ; _inc_ptr_ahl
  5557  dd77fc         LD (IX-4),A           
  555A  dd74fd         LD (IX-3),H           
  555D  dd75fe         LD (IX-2),L           
  5560  dd35ff         DEC (IX-1)            
  5563  20d3           JR NZ,5538            
  5565  e1             POP HL                
  5566  4d             LD C,L                
  5567  44             LD B,H                
  5568  ddf9           LD SP,IX              
  556A  dde1           POP IX                
  556C  c9             RET                   

L07_556D:      ; 8 références
  556D  3af3c3         LD A,(C3F3)           
  5570  e6c0           AND C0                
  5572  32f3c3         LD (C3F3),A           
  5575  c9             RET                   

L07_5576:      ; l'écran remonte d'une ligne : D142h suit pour un résultat de plusieurs lignes ; vient de 00:2A62
  5576  c5             PUSH BC               
  5577  d5             PUSH DE               
  5578  e5             PUSH HL               
  5579  cd8432         CALL 3284             
  557C  3a89c0         LD A,(C089)           ; _OP1
  557F  e61f           AND 1F                
  5581  2832           JR Z,55B5             
  5583  fe08           CP 08                 
  5585  3804           JR C,558B             
  5587  fe0c           CP 0C                 
  5589  202a           JR NZ,55B5            
L07_558B:      ; vient de 07:5585
  558B  2a42d1         LD HL,(D142)          
  558E  23             INC HL                
  558F  2242d1         LD (D142),HL          
  5592  eb             EX DE,HL              
  5593  210000         LD HL,0000            
  5596  cd0701         CALL 0107             
  5599  f2b555         JP P,55B5             
  559C  2a0fc0         LD HL,(C00F)          ; _curRow
  559F  e5             PUSH HL               
  55A0  fdcb0ed6       SET 2,(IY+14)         
  55A4  2a3dd1         LD HL,(D13D)          
  55A7  2614           LD H,14               
  55A9  220fc0         LD (C00F),HL          ; _curRow
  55AC  3e1e           LD A,1E               
  55AE  cdc83c         CALL 3CC8             ; _putmap
  55B1  e1             POP HL                
  55B2  220fc0         LD (C00F),HL          ; _curRow
L07_55B5:      ; vient de 07:5581, 07:5589, 07:5599
  55B5  e1             POP HL                
  55B6  d1             POP DE                
  55B7  c1             POP BC                
  55B8  c9             RET                   

L07_55B9:      ; espaces devant un texte de C caractères pour l'aligner à droite sur 21 colonnes ; vient de 07:47D4, 07:47F0
  55B9  3e15           LD A,15               
  55BB  91             SUB C                 
  55BC  c8             RET Z                 
  55BD  47             LD B,A                
  55BE  3e20           LD A,20               
L07_55C0:      ; vient de 07:55C3
  55C0  cdb63f         CALL 3FB6             ; _putc
  55C3  10fb           DJNZ 55C0             
  55C5  c9             RET                   

L07_55C6:      ; vient de 07:480A, 07:481A, 07:4862, 07:4872
  55C6  21ebff         LD HL,FFEB            
  55C9  09             ADD HL,BC             
  55CA  d8             RET C                 
  55CB  2240d1         LD (D140),HL          
  55CE  c9             RET                   

L07_55CF:      ; vient de 07:53D8
  55CF  21e7c0         LD HL,C0E7            
  55D2  cd8a17         CALL 178A             
  55D5  cdce18         CALL 18CE             ; _inc_ptr_ahl
  55D8  1806           JR 55E0               

L07_55DA:      ; vient de 07:54AF
  55DA  21e7c0         LD HL,C0E7            
  55DD  cd8a17         CALL 178A             
L07_55E0:      ; vient de 07:55D8
  55E0  cd211c         CALL 1C21             ; _GETB_AHL
  55E3  6f             LD L,A                
  55E4  2600           LD H,00               
  55E6  e5             PUSH HL               
  55E7  110125         LD DE,2501            
  55EA  ed538ac0       LD (C08A),DE          ; _OP1EXPM
  55EE  cd651f         CALL 1F65             ; _CREATESTRNG
  55F1  22a3d1         LD (D1A3),HL          
  55F4  cde218         CALL 18E2             ; _inc_ptr_bde
  55F7  cde218         CALL 18E2             ; _inc_ptr_bde
  55FA  21a5d1         LD HL,D1A5            
  55FD  cd9917         CALL 1799             
  5600  fdcb05fe       SET 7,(IY+5)          ; textflags
  5604  c1             POP BC                
  5605  41             LD B,C                
  5606  97             SUB A                 
  5607  21a5d1         LD HL,D1A5            
  560A  cd7e17         CALL 177E             
L07_560D:      ; vient de 07:5619
  560D  62             LD H,D                
  560E  6b             LD L,E                
  560F  f5             PUSH AF               
  5610  cd8018         CALL 1880             ; _load_ram_ahl
  5613  3600           LD (HL),00            
  5615  f1             POP AF                
  5616  cd6917         CALL 1769             
  5619  10f2           DJNZ 560D             
  561B  c9             RET                   

L07_561C:      ; vient de 07:52B3, 07:532B, 07:5350, 07:5380
  561C  215b00         LD HL,005B            
  561F  2249d1         LD (D149),HL          
  5622  c9             RET                   

L07_5623:      ; vient de 07:52C4, 07:5348, 07:5378, 07:53A6
  5623  3e5d           LD A,5D               
  5625  cd2e56         CALL 562E             
  5628  2149d1         LD HL,D149            
  562B  c3a524         JP 24A5               

L07_562E:      ; 9 références
  562E  12             LD (DE),A             
  562F  13             INC DE                
  5630  97             SUB A                 
  5631  12             LD (DE),A             
  5632  c9             RET                   

L07_5633:      ; 9 références
  5633  3e13           LD A,13               
  5635  cdc64c         CALL 4CC6             
  5638  219fc0         LD HL,C09F            ; adresse de _OP3
  563B  1149d1         LD DE,D149            
  563E  c3c024         JP 24C0               

L07_5641:      ; vient de 07:4C09
  5641  fdcb0e56       BIT 2,(IY+14)         
  5645  2808           JR Z,564F             
  5647  2a3dd1         LD HL,(D13D)          
  564A  3e1e           LD A,1E               
  564C  cd5b56         CALL 565B             
L07_564F:      ; vient de 07:5645
  564F  fdcb0e5e       BIT 3,(IY+14)         
  5653  c8             RET Z                 
  5654  3a3ed1         LD A,(D13E)           
  5657  3d             DEC A                 
  5658  6f             LD L,A                
  5659  3e1f           LD A,1F               
L07_565B:      ; vient de 07:564C
  565B  2614           LD H,14               
  565D  220fc0         LD (C00F),HL          ; _curRow
  5660  cdc83c         CALL 3CC8             ; _putmap
  5663  c9             RET                   

L07_5664:      ; passe en mode défilant (bit 3 de (IY+1)) : D140h et D142h à la position de départ ; 7 références
  5664  fdcb01de       SET 3,(IY+1)          
  5668  cd9e3c         CALL 3C9E             ; _newline
L07_566B:      ; vient de 00:2AEC
  566B  cdb83a         CALL 3AB8             
  566E  2240d1         LD (D140),HL          
  5671  97             SUB A                 
  5672  323fd1         LD (D13F),A           
  5675  3a0fc0         LD A,(C00F)           ; _curRow
  5678  3d             DEC A                 
  5679  5f             LD E,A                
  567A  54             LD D,H                
  567B  ed52           SBC HL,DE             
  567D  2242d1         LD (D142),HL          
  5680  c9             RET                   

L07_5681:      ; vient de 07:485C, 07:486C
  5681  d7             RST 10                
  5682  21e7c0         LD HL,C0E7            
  5685  cd9917         CALL 1799             
  5688  78             LD A,B                
  5689  62             LD H,D                
  568A  6b             LD L,E                
  568B  cdce18         CALL 18CE             ; _inc_ptr_ahl
  568E  cd211c         CALL 1C21             ; _GETB_AHL
  5691  47             LD B,A                
  5692  3a3ed1         LD A,(D13E)           
  5695  213dd1         LD HL,D13D            
  5698  96             SUB (HL)              
  5699  3d             DEC A                 
  569A  b8             CP B                  
  569B  3001           JR NC,569E            
  569D  47             LD B,A                
L07_569E:      ; vient de 07:569B
  569E  48             LD C,B                
L07_569F:      ; vient de 07:56A2
  569F  cd9e3c         CALL 3C9E             ; _newline
  56A2  10fb           DJNZ 569F             
  56A4  cdb83a         CALL 3AB8             
  56A7  2240d1         LD (D140),HL          
  56AA  3a0fc0         LD A,(C00F)           ; _curRow
  56AD  91             SUB C                 
  56AE  5f             LD E,A                
  56AF  54             LD D,H                
  56B0  ed52           SBC HL,DE             
  56B2  2242d1         LD (D142),HL          
  56B5  fdcb01de       SET 3,(IY+1)          
  56B9  c9             RET                   

L07_56BA:      ; vient de 07:53DB
  56BA  dd36fb02       LD (IX-5),02          
  56BE  dd36fc00       LD (IX-4),00          
L07_56C2:      ; vient de 07:4982, 07:4B68
  56C2  21a5d1         LD HL,D1A5            
  56C5  cd8417         CALL 1784             
  56C8  dd70fd         LD (IX-3),B           
  56CB  dd72fe         LD (IX-2),D           
  56CE  dd73ff         LD (IX-1),E           
  56D1  c9             RET                   

L07_56D2:      ; vient de 07:5406
  56D2  dd46fd         LD B,(IX-3)           
  56D5  dd56fe         LD D,(IX-2)           
  56D8  dd5eff         LD E,(IX-1)           
  56DB  78             LD A,B                
  56DC  62             LD H,D                
  56DD  6b             LD L,E                
  56DE  cd8018         CALL 1880             ; _load_ram_ahl
  56E1  71             LD (HL),C             
  56E2  cde218         CALL 18E2             ; _inc_ptr_bde
  56E5  dd70fd         LD (IX-3),B           
  56E8  dd72fe         LD (IX-2),D           
  56EB  dd73ff         LD (IX-1),E           
  56EE  c9             RET                   

L07_56EF:      ; vient de 07:49B3, 07:4BA2
  56EF  dd46fd         LD B,(IX-3)           
  56F2  dd56fe         LD D,(IX-2)           
  56F5  dd5eff         LD E,(IX-1)           
  56F8  78             LD A,B                
  56F9  62             LD H,D                
  56FA  6b             LD L,E                
  56FB  cd8018         CALL 1880             ; _load_ram_ahl
  56FE  4e             LD C,(HL)             
  56FF  cde218         CALL 18E2             ; _inc_ptr_bde
  5702  dd70fd         LD (IX-3),B           
  5705  dd72fe         LD (IX-2),D           
  5708  dd73ff         LD (IX-1),E           
  570B  0600           LD B,00               
  570D  c9             RET                   

L07_570E:      ; vient de 07:540C
  570E  dd6efb         LD L,(IX-5)           
  5711  dd66fc         LD H,(IX-4)           
  5714  09             ADD HL,BC             
  5715  dd75fb         LD (IX-5),L           
  5718  dd74fc         LD (IX-4),H           
  571B  c9             RET                   

L07_571C:      ; vient de 00:30F2
  571C  fdcb1d66       BIT 4,(IY+29)         
  5720  2808           JR Z,572A             
  5722  af             XOR A                 
  5723  323dd1         LD (D13D),A           
  5726  fdcb1da6       RES 4,(IY+29)         
L07_572A:      ; vient de 07:5720
  572A  fdcb019e       RES 3,(IY+1)          
  572E  fdcb057e       BIT 7,(IY+5)          ; textflags
  5732  c8             RET Z                 
  5733  21a5d1         LD HL,D1A5            
  5736  cd8417         CALL 1784             
  5739  cdef18         CALL 18EF             ; _dec_ptr_dbe
  573C  cdef18         CALL 18EF             ; _dec_ptr_dbe
  573F  2aa3d1         LD HL,(D1A3)          
  5742  cd0520         CALL 2005             ; _delvar
  5745  fdcb05be       RES 7,(IY+5)          ; textflags
  5749  c9             RET                   

L07_574A:      ; vient de 00:2D20
  574A  cdbc30         CALL 30BC             
  574D  fdcb0cc6       SET 0,(IY+12)         ; curflags
  5751  215cd0         LD HL,D05C            
  5754  cd8417         CALL 1784             
  5757  217ec3         LD HL,C37E            
  575A  cd9917         CALL 1799             
  575D  3aefc3         LD A,(C3EF)           
  5760  32f0c3         LD (C3F0),A           
  5763  3a89c0         LD A,(C089)           ; _OP1
  5766  e61f           AND 1F                
  5768  2804           JR Z,576E             
  576A  fe08           CP 08                 
  576C  2005           JR NZ,5773            
L07_576E:      ; vient de 07:5768
  576E  cd425c         CALL 5C42             
  5771  180e           JR 5781               

L07_5773:      ; vient de 07:576C
  5773  fe01           CP 01                 
  5775  2804           JR Z,577B             
  5777  fe09           CP 09                 
  5779  2005           JR NZ,5780            
L07_577B:      ; vient de 07:5775
  577B  cd3a5c         CALL 5C3A             
  577E  1801           JR 5781               

L07_5780:      ; vient de 07:5779
  5780  37             SCF                   
L07_5781:      ; vient de 07:5771, 07:577E
  5781  fdcb0c86       RES 0,(IY+12)         ; curflags
  5785  d8             RET C                 
  5786  217ec3         LD HL,C37E            
  5789  cd8417         CALL 1784             
  578C  215cd0         LD HL,D05C            
  578F  cd9917         CALL 1799             
  5792  c9             RET                   

L07_5793:      ; vient de 00:2A68
  5793  3e12           LD A,12               
  5795  1801           JR 5798               

L07_5797:      ; vient de 00:2A6E
  5797  d7             RST 10                
L07_5798:      ; vient de 00:2A74, 07:5795
  5798  cdbc30         CALL 30BC             
  579B  fdcb0cc6       SET 0,(IY+12)         ; curflags
  579F  cdc657         CALL 57C6             
L07_57A2:      ; vient de 07:57C4
  57A2  fdcb0c86       RES 0,(IY+12)         ; curflags
  57A6  d8             RET C                 
  57A7  217ec3         LD HL,C37E            
  57AA  cd8417         CALL 1784             
  57AD  215cd0         LD HL,D05C            
  57B0  cd9917         CALL 1799             
  57B3  c9             RET                   

  57B4  cdbc30         CALL 30BC             
  57B7  fdcb0cc6       SET 0,(IY+12)         ; curflags
  57BB  3e0a           LD A,0A               
  57BD  fdcb1cce       SET 1,(IY+28)         
  57C1  cdca57         CALL 57CA             
  57C4  18dc           JR 57A2               

L07_57C6:      ; vient de 00:3116, 07:579F
  57C6  fdcb1c8e       RES 1,(IY+28)         
L07_57CA:      ; vient de 07:57C1
  57CA  f5             PUSH AF               
  57CB  21e7c0         LD HL,C0E7            
  57CE  cd9917         CALL 1799             
  57D1  78             LD A,B                
  57D2  62             LD H,D                
  57D3  6b             LD L,E                
  57D4  215cd0         LD HL,D05C            
  57D7  cd8417         CALL 1784             
  57DA  e5             PUSH HL               
  57DB  217ec3         LD HL,C37E            
  57DE  cd9917         CALL 1799             
  57E1  e1             POP HL                
  57E2  3aefc3         LD A,(C3EF)           
  57E5  32f0c3         LD (C3F0),A           
  57E8  f1             POP AF                
  57E9  e61f           AND 1F                
  57EB  2804           JR Z,57F1             
  57ED  fe08           CP 08                 
  57EF  2012           JR NZ,5803            
L07_57F1:      ; vient de 07:57EB
  57F1  21e7c0         LD HL,C0E7            
  57F4  cd8417         CALL 1784             
  57F7  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  57FA  cd9917         CALL 1799             
  57FD  cd855c         CALL 5C85             
  5800  c3425c         JP 5C42               

L07_5803:      ; vient de 07:57EF
  5803  fe01           CP 01                 
  5805  2804           JR Z,580B             
  5807  fe09           CP 09                 
  5809  2012           JR NZ,581D            
L07_580B:      ; vient de 07:5805
  580B  21e7c0         LD HL,C0E7            
  580E  cd8417         CALL 1784             
  5811  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  5814  cd9917         CALL 1799             
  5817  cd6e5c         CALL 5C6E             
  581A  c33a5c         JP 5C3A               

L07_581D:      ; vient de 07:5809
  581D  fe02           CP 02                 
  581F  c24c59         JP NZ,594C            
  5822  21e7c0         LD HL,C0E7            
  5825  cd8417         CALL 1784             
  5828  cde218         CALL 18E2             ; _inc_ptr_bde
  582B  78             LD A,B                
  582C  62             LD H,D                
  582D  6b             LD L,E                
  582E  cd211c         CALL 1C21             ; _GETB_AHL
  5831  fe04           CP 04                 
  5833  d21a59         JP NC,591A            
  5836  fe02           CP 02                 
  5838  da1a59         JP C,591A             
  583B  2036           JR NZ,5873            
  583D  fdcb0a76       BIT 6,(IY+10)         ; fmtflags
  5841  ca1a59         JP Z,591A             
  5844  cde218         CALL 18E2             ; _inc_ptr_bde
  5847  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  584A  cd9917         CALL 1799             
  584D  cd6e5c         CALL 5C6E             
  5850  211a59         LD HL,591A            
  5853  cd410f         CALL 0F41             
  5856  cd335c         CALL 5C33             
  5859  cd670f         CALL 0F67             
  585C  cd625c         CALL 5C62             
  585F  cd425c         CALL 5C42             
  5862  3e13           LD A,13               
  5864  cd262d         CALL 2D26             
  5867  cd1e11         CALL 111E             ; _OP2TOOP1
  586A  cd425c         CALL 5C42             
  586D  3e5d           LD A,5D               
  586F  cd262d         CALL 2D26             
  5872  c9             RET                   

L07_5873:      ; vient de 07:583B
  5873  fdcb0a76       BIT 6,(IY+10)         ; fmtflags
  5877  ca1a59         JP Z,591A             
  587A  cde218         CALL 18E2             ; _inc_ptr_bde
  587D  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  5880  cd9917         CALL 1799             
  5883  cd6e5c         CALL 5C6E             
  5886  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  5889  cd8417         CALL 1784             
  588C  21eac0         LD HL,C0EA            
  588F  cd9917         CALL 1799             
  5892  211a59         LD HL,591A            
  5895  cd410f         CALL 0F41             
  5898  cd335c         CALL 5C33             
  589B  cd670f         CALL 0F67             
  589E  fdcb0a7e       BIT 7,(IY+10)         ; fmtflags
  58A2  2848           JR Z,58EC             
  58A4  2194c0         LD HL,C094            ; adresse de _OP2
  58A7  118ad1         LD DE,D18A            
  58AA  cd2611         CALL 1126             ; _MOV10B
  58AD  cf             RST 08                
  58AE  21eac0         LD HL,C0EA            
  58B1  cd8417         CALL 1784             
  58B4  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  58B7  cd9917         CALL 1799             
  58BA  cd855c         CALL 5C85             
  58BD  211a59         LD HL,591A            
  58C0  cd410f         CALL 0F41             
  58C3  cd335c         CALL 5C33             
  58C6  cd670f         CALL 0F67             
  58C9  cd625c         CALL 5C62             
  58CC  cd425c         CALL 5C42             
  58CF  3e13           LD A,13               
  58D1  cd262d         CALL 2D26             
  58D4  218ad1         LD HL,D18A            
  58D7  e7             RST 20                
  58D8  cd425c         CALL 5C42             
  58DB  3e13           LD A,13               
  58DD  cd262d         CALL 2D26             
  58E0  cd1e11         CALL 111E             ; _OP2TOOP1
  58E3  cd425c         CALL 5C42             
  58E6  3e5d           LD A,5D               
  58E8  cd262d         CALL 2D26             
  58EB  c9             RET                   

L07_58EC:      ; vient de 07:58A2
  58EC  cd625c         CALL 5C62             
  58EF  cd425c         CALL 5C42             
  58F2  3e13           LD A,13               
  58F4  cd262d         CALL 2D26             
  58F7  cd1e11         CALL 111E             ; _OP2TOOP1
  58FA  cd425c         CALL 5C42             
  58FD  3e2c           LD A,2C               
  58FF  cd262d         CALL 2D26             
  5902  21eac0         LD HL,C0EA            
  5905  cd8417         CALL 1784             
  5908  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  590B  cd9917         CALL 1799             
  590E  cd855c         CALL 5C85             
  5911  cd425c         CALL 5C42             
  5914  3e5d           LD A,5D               
  5916  cd262d         CALL 2D26             
  5919  c9             RET                   

L07_591A:      ; reprise après une erreur, filets posés en 07:5850, 07:5892, 07:58BD ; vient de 07:5833, 07:5838, 07:5841, 07:5877
  591A  cd625c         CALL 5C62             
  591D  d8             RET C                 
  591E  21e7c0         LD HL,C0E7            
  5921  cd8417         CALL 1784             
  5924  cde218         CALL 18E2             ; _inc_ptr_bde
  5927  78             LD A,B                
  5928  62             LD H,D                
  5929  6b             LD L,E                
  592A  cd211c         CALL 1C21             ; _GETB_AHL
  592D  cde218         CALL 18E2             ; _inc_ptr_bde
  5930  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  5933  cd9917         CALL 1799             
  5936  47             LD B,A                
L07_5937:      ; vient de 07:5945
  5937  c5             PUSH BC               
  5938  cd855c         CALL 5C85             
  593B  cd425c         CALL 5C42             
  593E  3e2c           LD A,2C               
  5940  cd262d         CALL 2D26             
  5943  c1             POP BC                
  5944  d8             RET C                 
  5945  10f0           DJNZ 5937             
  5947  3e5d           LD A,5D               
  5949  c34e5c         JP 5C4E               

L07_594C:      ; vient de 07:581F
  594C  fe03           CP 03                 
  594E  2032           JR NZ,5982            
  5950  cd625c         CALL 5C62             
  5953  d8             RET C                 
  5954  21e7c0         LD HL,C0E7            
  5957  cd8417         CALL 1784             
  595A  cde218         CALL 18E2             ; _inc_ptr_bde
  595D  78             LD A,B                
  595E  62             LD H,D                
  595F  6b             LD L,E                
  5960  cd211c         CALL 1C21             ; _GETB_AHL
  5963  cde218         CALL 18E2             ; _inc_ptr_bde
  5966  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  5969  cd9917         CALL 1799             
  596C  47             LD B,A                
L07_596D:      ; vient de 07:597B
  596D  c5             PUSH BC               
  596E  cd6e5c         CALL 5C6E             
  5971  cd3a5c         CALL 5C3A             
  5974  3e2c           LD A,2C               
  5976  cd262d         CALL 2D26             
  5979  c1             POP BC                
  597A  d8             RET C                 
  597B  10f0           DJNZ 596D             
  597D  3e5d           LD A,5D               
  597F  c34e5c         JP 5C4E               

L07_5982:      ; vient de 07:594E
  5982  fe04           CP 04                 
  5984  2006           JR NZ,598C            
  5986  fdcb13ae       RES 5,(IY+19)         
  598A  1808           JR 5994               

L07_598C:      ; vient de 07:5984
  598C  fe05           CP 05                 
  598E  205b           JR NZ,59EB            
  5990  fdcb13ee       SET 5,(IY+19)         
L07_5994:      ; vient de 07:598A
  5994  3e7b           LD A,7B               
  5996  cd262d         CALL 2D26             
  5999  d8             RET C                 
  599A  21e7c0         LD HL,C0E7            
  599D  cd8417         CALL 1784             
  59A0  78             LD A,B                
  59A1  62             LD H,D                
  59A2  6b             LD L,E                
  59A3  cd211c         CALL 1C21             ; _GETB_AHL
  59A6  4f             LD C,A                
  59A7  cde218         CALL 18E2             ; _inc_ptr_bde
  59AA  78             LD A,B                
  59AB  62             LD H,D                
  59AC  6b             LD L,E                
  59AD  cd211c         CALL 1C21             ; _GETB_AHL
  59B0  cde218         CALL 18E2             ; _inc_ptr_bde
  59B3  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  59B6  cd9917         CALL 1799             
  59B9  47             LD B,A                
  59BA  79             LD A,C                
  59BB  b0             OR B                  
  59BC  2827           JR Z,59E5             
L07_59BE:      ; vient de 07:59DE
  59BE  c5             PUSH BC               
  59BF  fdcb136e       BIT 5,(IY+19)         
  59C3  cace59         JP Z,59CE             
  59C6  cd6e5c         CALL 5C6E             
  59C9  cd3a5c         CALL 5C3A             
  59CC  1806           JR 59D4               

L07_59CE:      ; vient de 07:59C3
  59CE  cd855c         CALL 5C85             
  59D1  cd425c         CALL 5C42             
L07_59D4:      ; vient de 07:59CC
  59D4  3e2c           LD A,2C               
  59D6  cd262d         CALL 2D26             
  59D9  c1             POP BC                
  59DA  d8             RET C                 
  59DB  0b             DEC BC                
  59DC  79             LD A,C                
  59DD  b0             OR B                  
  59DE  20de           JR NZ,59BE            
  59E0  3e7d           LD A,7D               
  59E2  c34e5c         JP 5C4E               

L07_59E5:      ; vient de 07:59BC
  59E5  3e7d           LD A,7D               
  59E7  cd262d         CALL 2D26             
  59EA  c9             RET                   

L07_59EB:      ; vient de 07:598E
  59EB  fe06           CP 06                 
  59ED  2006           JR NZ,59F5            
  59EF  fdcb13ae       RES 5,(IY+19)         
  59F3  1809           JR 59FE               

L07_59F5:      ; vient de 07:59ED
  59F5  fe07           CP 07                 
  59F7  c2665a         JP NZ,5A66            
  59FA  fdcb13ee       SET 5,(IY+19)         
L07_59FE:      ; vient de 07:59F3
  59FE  cd625c         CALL 5C62             
  5A01  d8             RET C                 
  5A02  dde5           PUSH IX               
  5A04  dd210000       LD IX,0000            
  5A08  dd39           ADD IX,SP             
  5A0A  3b             DEC SP                
  5A0B  21e7c0         LD HL,C0E7            
  5A0E  cd8417         CALL 1784             
  5A11  78             LD A,B                
  5A12  62             LD H,D                
  5A13  6b             LD L,E                
  5A14  cd211c         CALL 1C21             ; _GETB_AHL
  5A17  4f             LD C,A                
  5A18  dd71ff         LD (IX-1),C           
  5A1B  cde218         CALL 18E2             ; _inc_ptr_bde
  5A1E  78             LD A,B                
  5A1F  62             LD H,D                
  5A20  6b             LD L,E                
  5A21  cd211c         CALL 1C21             ; _GETB_AHL
  5A24  cde218         CALL 18E2             ; _inc_ptr_bde
  5A27  2192c3         LD HL,C392            ; adresse de _ABS_SRC_ADDR
  5A2A  cd9917         CALL 1799             
  5A2D  47             LD B,A                
L07_5A2E:      ; vient de 07:5A5A
  5A2E  cd625c         CALL 5C62             
L07_5A31:      ; vient de 07:5A50
  5A31  c5             PUSH BC               
  5A32  fdcb136e       BIT 5,(IY+19)         
  5A36  ca415a         JP Z,5A41             
  5A39  cd6e5c         CALL 5C6E             
  5A3C  cd3a5c         CALL 5C3A             
  5A3F  1806           JR 5A47               

L07_5A41:      ; vient de 07:5A36
  5A41  cd855c         CALL 5C85             
  5A44  cd425c         CALL 5C42             
L07_5A47:      ; vient de 07:5A3F
  5A47  3e2c           LD A,2C               
  5A49  cd262d         CALL 2D26             
  5A4C  c1             POP BC                
  5A4D  3812           JR C,5A61             
  5A4F  0d             DEC C                 
  5A50  20df           JR NZ,5A31            
  5A52  3e5d           LD A,5D               
  5A54  cd4e5c         CALL 5C4E             
  5A57  dd4eff         LD C,(IX-1)           
  5A5A  10d2           DJNZ 5A2E             
  5A5C  3e5d           LD A,5D               
  5A5E  cd262d         CALL 2D26             
L07_5A61:      ; vient de 07:5A4D
  5A61  ddf9           LD SP,IX              
  5A63  dde1           POP IX                
  5A65  c9             RET                   

L07_5A66:      ; vient de 07:59F7
  5A66  cd4c17         CALL 174C             
  5A69  2805           JR Z,5A70             
  5A6B  fe12           CP 12                 
  5A6D  c2b05b         JP NZ,5BB0            
L07_5A70:      ; vient de 07:5A69
  5A70  dde5           PUSH IX               
  5A72  dd210000       LD IX,0000            
  5A76  dd39           ADD IX,SP             
  5A78  e5             PUSH HL               
  5A79  e5             PUSH HL               
  5A7A  e5             PUSH HL               
  5A7B  e5             PUSH HL               
  5A7C  e5             PUSH HL               
  5A7D  e5             PUSH HL               
  5A7E  e5             PUSH HL               
  5A7F  e5             PUSH HL               
  5A80  3b             DEC SP                
  5A81  2159d0         LD HL,D059            
  5A84  cd8a17         CALL 178A             
  5A87  dd77fd         LD (IX-3),A           
  5A8A  dd74fe         LD (IX-2),H           
  5A8D  dd75ff         LD (IX-1),L           
  5A90  2162d0         LD HL,D062            
  5A93  cd8a17         CALL 178A             
  5A96  dd77fa         LD (IX-6),A           
  5A99  dd74fb         LD (IX-5),H           
  5A9C  dd75fc         LD (IX-4),L           
  5A9F  215cd0         LD HL,D05C            
  5AA2  cd8417         CALL 1784             
  5AA5  dd70f7         LD (IX-9),B           
  5AA8  dd72f8         LD (IX-8),D           
  5AAB  dd73f9         LD (IX-7),E           
  5AAE  2159d0         LD HL,D059            
  5AB1  cd9917         CALL 1799             
  5AB4  215fd0         LD HL,D05F            
  5AB7  cd8417         CALL 1784             
  5ABA  dd70f4         LD (IX-12),B          
  5ABD  dd72f5         LD (IX-11),D          
  5AC0  dd73f6         LD (IX-10),E          
  5AC3  2162d0         LD HL,D062            
  5AC6  cd9917         CALL 1799             
  5AC9  21e7c0         LD HL,C0E7            
  5ACC  cd8417         CALL 1784             
  5ACF  78             LD A,B                
  5AD0  62             LD H,D                
  5AD1  6b             LD L,E                
  5AD2  cd211c         CALL 1C21             ; _GETB_AHL
  5AD5  4f             LD C,A                
  5AD6  cde218         CALL 18E2             ; _inc_ptr_bde
  5AD9  78             LD A,B                
  5ADA  62             LD H,D                
  5ADB  6b             LD L,E                
  5ADC  cd211c         CALL 1C21             ; _GETB_AHL
  5ADF  cde218         CALL 18E2             ; _inc_ptr_bde
  5AE2  dd70f1         LD (IX-15),B          
  5AE5  dd72f2         LD (IX-14),D          
  5AE8  dd73f3         LD (IX-13),E          
  5AEB  dd77ef         LD (IX-17),A          
  5AEE  dd71f0         LD (IX-16),C          
  5AF1  47             LD B,A                
  5AF2  fdcb1c4e       BIT 1,(IY+28)         
  5AF6  2807           JR Z,5AFF             
  5AF8  c5             PUSH BC               
  5AF9  3e2d           LD A,2D               
  5AFB  cd002c         CALL 2C00             
  5AFE  c1             POP BC                
L07_5AFF:      ; vient de 07:5AF6, 07:5B31
  5AFF  79             LD A,C                
  5B00  b0             OR B                  
  5B01  2830           JR Z,5B33             
  5B03  dd46f1         LD B,(IX-15)          
  5B06  dd56f2         LD D,(IX-14)          
  5B09  dd5ef3         LD E,(IX-13)          
  5B0C  78             LD A,B                
  5B0D  62             LD H,D                
  5B0E  6b             LD L,E                
  5B0F  cd211c         CALL 1C21             ; _GETB_AHL
  5B12  cde218         CALL 18E2             ; _inc_ptr_bde
  5B15  dd70f1         LD (IX-15),B          
  5B18  dd72f2         LD (IX-14),D          
  5B1B  dd73f3         LD (IX-13),E          
  5B1E  cd002c         CALL 2C00             
  5B21  caad5b         JP Z,5BAD             
  5B24  dd46ef         LD B,(IX-17)          
  5B27  dd4ef0         LD C,(IX-16)          
  5B2A  0b             DEC BC                
  5B2B  dd70ef         LD (IX-17),B          
  5B2E  dd71f0         LD (IX-16),C          
  5B31  18cc           JR 5AFF               

L07_5B33:      ; vient de 07:5B01
  5B33  fdcb1c4e       BIT 1,(IY+28)         
  5B37  2805           JR Z,5B3E             
  5B39  3e2d           LD A,2D               
  5B3B  cd002c         CALL 2C00             
L07_5B3E:      ; vient de 07:5B37
  5B3E  cddc2b         CALL 2BDC             
  5B41  cd8e2b         CALL 2B8E             
  5B44  2817           JR Z,5B5D             
  5B46  b7             OR A                  
  5B47  2008           JR NZ,5B51            
  5B49  cdaa30         CALL 30AA             
  5B4C  cda02b         CALL 2BA0             
  5B4F  180c           JR 5B5D               

L07_5B51:      ; vient de 07:5B47
  5B51  21ad5b         LD HL,5BAD            
  5B54  cd410f         CALL 0F41             
  5B57  cdb567         CALL 67B5             
  5B5A  cd670f         CALL 0F67             
L07_5B5D:      ; vient de 07:5B44, 07:5B4F
  5B5D  215cd0         LD HL,D05C            
  5B60  cd8417         CALL 1784             
  5B63  217ec3         LD HL,C37E            
  5B66  cd9917         CALL 1799             
  5B69  b7             OR A                  
L07_5B6A:      ; vient de 07:5BAE
  5B6A  f5             PUSH AF               
  5B6B  dd46fd         LD B,(IX-3)           
  5B6E  dd56fe         LD D,(IX-2)           
  5B71  dd5eff         LD E,(IX-1)           
  5B74  2159d0         LD HL,D059            
  5B77  cd9917         CALL 1799             
  5B7A  dd46fa         LD B,(IX-6)           
  5B7D  dd56fb         LD D,(IX-5)           
  5B80  dd5efc         LD E,(IX-4)           
  5B83  2162d0         LD HL,D062            
  5B86  cd9917         CALL 1799             
  5B89  dd46f7         LD B,(IX-9)           
  5B8C  dd56f8         LD D,(IX-8)           
  5B8F  dd5ef9         LD E,(IX-7)           
  5B92  215cd0         LD HL,D05C            
  5B95  cd9917         CALL 1799             
  5B98  dd46f4         LD B,(IX-12)          
  5B9B  dd56f5         LD D,(IX-11)          
  5B9E  dd5ef6         LD E,(IX-10)          
  5BA1  215fd0         LD HL,D05F            
  5BA4  cd9917         CALL 1799             
  5BA7  f1             POP AF                
  5BA8  ddf9           LD SP,IX              
  5BAA  dde1           POP IX                
  5BAC  c9             RET                   

L07_5BAD:      ; reprise après une erreur, filet posé en 07:5B51 ; vient de 07:5B21
  5BAD  37             SCF                   
  5BAE  18ba           JR 5B6A               

L07_5BB0:      ; vient de 07:5A6D
  5BB0  fe0c           CP 0C                 
  5BB2  c2325c         JP NZ,5C32            
  5BB5  dde5           PUSH IX               
  5BB7  dd210000       LD IX,0000            
  5BBB  dd39           ADD IX,SP             
  5BBD  e5             PUSH HL               
  5BBE  e5             PUSH HL               
  5BBF  3b             DEC SP                
  5BC0  3e22           LD A,22               
  5BC2  fdcb0c76       BIT 6,(IY+12)         ; curflags
  5BC6  cc262d         CALL Z,2D26           
  5BC9  21e7c0         LD HL,C0E7            
  5BCC  cd8417         CALL 1784             
  5BCF  78             LD A,B                
  5BD0  62             LD H,D                
  5BD1  6b             LD L,E                
  5BD2  cd211c         CALL 1C21             ; _GETB_AHL
  5BD5  4f             LD C,A                
  5BD6  cde218         CALL 18E2             ; _inc_ptr_bde
  5BD9  78             LD A,B                
  5BDA  62             LD H,D                
  5BDB  6b             LD L,E                
  5BDC  cd211c         CALL 1C21             ; _GETB_AHL
  5BDF  cde218         CALL 18E2             ; _inc_ptr_bde
  5BE2  dd70fd         LD (IX-3),B           
  5BE5  dd72fe         LD (IX-2),D           
  5BE8  dd73ff         LD (IX-1),E           
  5BEB  dd77fb         LD (IX-5),A           
  5BEE  dd71fc         LD (IX-4),C           
  5BF1  47             LD B,A                
L07_5BF2:      ; vient de 07:5C23
  5BF2  79             LD A,C                
  5BF3  b0             OR B                  
  5BF4  282f           JR Z,5C25             
  5BF6  dd46fd         LD B,(IX-3)           
  5BF9  dd56fe         LD D,(IX-2)           
  5BFC  dd5eff         LD E,(IX-1)           
  5BFF  78             LD A,B                
  5C00  62             LD H,D                
  5C01  6b             LD L,E                
  5C02  cd211c         CALL 1C21             ; _GETB_AHL
  5C05  cde218         CALL 18E2             ; _inc_ptr_bde
  5C08  dd70fd         LD (IX-3),B           
  5C0B  dd72fe         LD (IX-2),D           
  5C0E  dd73ff         LD (IX-1),E           
  5C11  cd262d         CALL 2D26             
  5C14  3818           JR C,5C2E             
  5C16  dd46fb         LD B,(IX-5)           
  5C19  dd4efc         LD C,(IX-4)           
  5C1C  0b             DEC BC                
  5C1D  dd70fb         LD (IX-5),B           
  5C20  dd71fc         LD (IX-4),C           
  5C23  18cd           JR 5BF2               

L07_5C25:      ; vient de 07:5BF4
  5C25  3e22           LD A,22               
  5C27  fdcb0c76       BIT 6,(IY+12)         ; curflags
  5C2B  cc262d         CALL Z,2D26           
L07_5C2E:      ; vient de 07:5C14
  5C2E  ddf9           LD SP,IX              
  5C30  dde1           POP IX                
L07_5C32:      ; vient de 07:5BB2
  5C32  c9             RET                   

L07_5C33:      ; 7 références
  5C33  cde837         CALL 37E8             
  5C36  cd1216         CALL 1612             
  5C39  c9             RET                   

L07_5C3A:      ; vient de 07:577B, 07:581A, 07:5971, 07:59C9, 07:5A3C
  5C3A  cde051         CALL 51E0             
  5C3D  0149d1         LD BC,D149            
  5C40  1808           JR 5C4A               

L07_5C42:      ; 13 références
  5C42  3e15           LD A,15               
  5C44  cdc64c         CALL 4CC6             
  5C47  019fc0         LD BC,C09F            ; adresse de _OP3
L07_5C4A:      ; vient de 07:5C40
  5C4A  cdbc2a         CALL 2ABC             
  5C4D  c9             RET                   

L07_5C4E:      ; vient de 07:5949, 07:597F, 07:59E2, 07:5A54
  5C4E  f5             PUSH AF               
  5C4F  e5             PUSH HL               
  5C50  4f             LD C,A                
  5C51  217ec3         LD HL,C37E            
  5C54  cd8a17         CALL 178A             
  5C57  cdd718         CALL 18D7             ; _dec_ptr_ahl
  5C5A  cd8018         CALL 1880             ; _load_ram_ahl
  5C5D  71             LD (HL),C             
  5C5E  b7             OR A                  
  5C5F  e1             POP HL                
  5C60  f1             POP AF                
  5C61  c9             RET                   

L07_5C62:      ; 7 références
  5C62  3e5b           LD A,5B               
  5C64  cd262d         CALL 2D26             
  5C67  c9             RET                   

L07_5C68:      ; vient de 07:499F, 07:4AE6, 07:4B48, 07:4B8C, 07:4BDD
  5C68  3e20           LD A,20               
  5C6A  cda03a         CALL 3AA0             
  5C6D  c9             RET                   

L07_5C6E:      ; 16 références
  5C6E  f5             PUSH AF               
  5C6F  e5             PUSH HL               
  5C70  c5             PUSH BC               
  5C71  d5             PUSH DE               
  5C72  2189c0         LD HL,C089            ; adresse de _OP1
  5C75  af             XOR A                 
  5C76  cd302f         CALL 2F30             ; _ABS_MOV10B_SET_D
  5C79  2194c0         LD HL,C094            ; adresse de _OP2
  5C7C  af             XOR A                 
  5C7D  cd302f         CALL 2F30             ; _ABS_MOV10B_SET_D
  5C80  d1             POP DE                
  5C81  c1             POP BC                
  5C82  e1             POP HL                
  5C83  f1             POP AF                
  5C84  c9             RET                   

L07_5C85:      ; 17 références
  5C85  f5             PUSH AF               
  5C86  e5             PUSH HL               
  5C87  c5             PUSH BC               
  5C88  d5             PUSH DE               
  5C89  0600           LD B,00               
  5C8B  1189c0         LD DE,C089            ; adresse de _OP1
  5C8E  2195c3         LD HL,C395            ; adresse de _ABS_DEST_ADDR
  5C91  cd9917         CALL 1799             
  5C94  50             LD D,B                
  5C95  1e0a           LD E,0A               
  5C97  2198c3         LD HL,C398            ; adresse de _MM_NUM_BYTES
  5C9A  cd9917         CALL 1799             
  5C9D  cd643d         CALL 3D64             ; _mm_ldir
  5CA0  d1             POP DE                
  5CA1  c1             POP BC                
  5CA2  e1             POP HL                
  5CA3  f1             POP AF                
  5CA4  c9             RET                   

L07_5CA5:      ; convertit en jetons le texte du tampon d'édition ; vient de 00:3074, 07:65CD, 07:685D
  5CA5  fdcb1396       RES 2,(IY+19)         
  5CA9  cda02b         CALL 2BA0             
  5CAC  3eff           LD A,FF               
  5CAE  cd002c         CALL 2C00             
  5CB1  2011           JR NZ,5CC4            
  5CB3  cd7468         CALL 6874             
  5CB6  cd8018         CALL 1880             ; _load_ram_ahl
  5CB9  36ff           LD (HL),FF            
  5CBB  cd7468         CALL 6874             
  5CBE  cdce18         CALL 18CE             ; _inc_ptr_ahl
  5CC1  cda62b         CALL 2BA6             
L07_5CC4:      ; vient de 07:5CB1
  5CC4  cddc2b         CALL 2BDC             
  5CC7  af             XOR A                 
  5CC8  210000         LD HL,0000            
  5CCB  3277c0         LD (C077),A           
  5CCE  2278c0         LD (C078),HL          
  5CD1  fdcb1386       RES 0,(IY+19)         
  5CD5  cd8e2b         CALL 2B8E             
  5CD8  b7             OR A                  
  5CD9  2015           JR NZ,5CF0            
  5CDB  1e02           LD E,02               
  5CDD  cd645f         CALL 5F64             
  5CE0  cdaa30         CALL 30AA             
  5CE3  3e8e           LD A,8E               
  5CE5  cd002c         CALL 2C00             
  5CE8  3e29           LD A,29               
  5CEA  cd002c         CALL 2C00             
L07_5CED:      ; vient de 07:5CF7
  5CED  cd8e2b         CALL 2B8E             
L07_5CF0:      ; vient de 07:5CD9
  5CF0  c8             RET Z                 
  5CF1  3c             INC A                 
  5CF2  2805           JR Z,5CF9             
  5CF4  cdfd5c         CALL 5CFD             
  5CF7  18f4           JR 5CED               

L07_5CF9:      ; vient de 07:5CF2
  5CF9  cdaa30         CALL 30AA             
  5CFC  c9             RET                   

L07_5CFD:      ; conversion en jetons : traduit le mot qui commence au curseur, selon la classe rendue par 601Fh ; vient de 07:5CF4
  5CFD  cd6d68         CALL 686D             
  5D00  e5             PUSH HL               
  5D01  cd1f60         CALL 601F             
  5D04  c1             POP BC                
  5D05  b7             OR A                  
  5D06  ed42           SBC HL,BC             
  5D08  227ac0         LD (C07A),HL          
  5D0B  fe44           CP 44                 
  5D0D  201b           JR NZ,5D2A            
  5D0F  fdcb1346       BIT 0,(IY+19)         
  5D13  c2355f         JP NZ,5F35            
  5D16  1e02           LD E,02               
  5D18  cd645f         CALL 5F64             
  5D1B  cd002c         CALL 2C00             
  5D1E  cd9f5e         CALL 5E9F             
  5D21  97             SUB A                 
  5D22  cd002c         CALL 2C00             
  5D25  fdcb13c6       SET 0,(IY+19)         
  5D29  c9             RET                   

L07_5D2A:      ; vient de 07:5D0D
  5D2A  b7             OR A                  
  5D2B  2004           JR NZ,5D31            
  5D2D  ccf25f         CALL Z,5FF2           
  5D30  c9             RET                   

L07_5D31:      ; vient de 07:5D2B
  5D31  fdcb1386       RES 0,(IY+19)         
  5D35  fe33           CP 33                 
  5D37  c2855e         JP NZ,5E85            
  5D3A  cdcd5f         CALL 5FCD             
  5D3D  da435f         JP C,5F43             
  5D40  cd0d62         CALL 620D             
  5D43  dad75d         JP C,5DD7             
  5D46  cdf25f         CALL 5FF2             
  5D49  cd002c         CALL 2C00             
  5D4C  79             LD A,C                
  5D4D  fee0           CP E0                 
  5D4F  280b           JR Z,5D5C             
  5D51  fee1           CP E1                 
  5D53  c0             RET NZ                
  5D54  97             SUB A                 
  5D55  cd002c         CALL 2C00             
  5D58  97             SUB A                 
  5D59  cd002c         CALL 2C00             
L07_5D5C:      ; vient de 07:5D4F
  5D5C  cd6d68         CALL 686D             
  5D5F  327dc0         LD (C07D),A           
L07_5D62:      ; vient de 07:5D67
  5D62  cd3863         CALL 6338             
  5D65  fe20           CP 20                 
  5D67  28f9           JR Z,5D62             
  5D69  3a7dc0         LD A,(C07D)           
  5D6C  cdd718         CALL 18D7             ; _dec_ptr_ahl
  5D6F  cde267         CALL 67E2             
  5D72  cd1f60         CALL 601F             
  5D75  fe33           CP 33                 
  5D77  c2435f         JP NZ,5F43            
  5D7A  e5             PUSH HL               
  5D7B  ed42           SBC HL,BC             
  5D7D  227ac0         LD (C07A),HL          
  5D80  7a             LD A,D                
  5D81  e1             POP HL                
  5D82  cd211c         CALL 1C21             ; _GETB_AHL
  5D85  fe20           CP 20                 
  5D87  2018           JR NZ,5DA1            
  5D89  cd6d68         CALL 686D             
  5D8C  f5             PUSH AF               
  5D8D  e5             PUSH HL               
L07_5D8E:      ; vient de 07:5D9A
  5D8E  e1             POP HL                
  5D8F  f1             POP AF                
  5D90  cdce18         CALL 18CE             ; _inc_ptr_ahl
  5D93  f5             PUSH AF               
  5D94  e5             PUSH HL               
  5D95  cd211c         CALL 1C21             ; _GETB_AHL
  5D98  fe20           CP 20                 
  5D9A  28f2           JR Z,5D8E             
  5D9C  e1             POP HL                
  5D9D  e1             POP HL                
  5D9E  2a7ac0         LD HL,(C07A)          
L07_5DA1:      ; vient de 07:5D87
  5DA1  fe3a           CP 3A                 
  5DA3  2808           JR Z,5DAD             
  5DA5  fed6           CP D6                 
  5DA7  2804           JR Z,5DAD             
  5DA9  3c             INC A                 
  5DAA  c2435f         JP NZ,5F43            
L07_5DAD:      ; vient de 07:5DA3, 07:5DA7
  5DAD  7d             LD A,L                
  5DAE  b4             OR H                  
  5DAF  ca435f         JP Z,5F43             
  5DB2  cdcd5f         CALL 5FCD             
  5DB5  da435f         JP C,5F43             
  5DB8  cd0d62         CALL 620D             
  5DBB  d2435f         JP NC,5F43            
  5DBE  cd1362         CALL 6213             
  5DC1  d2435f         JP NC,5F43            
  5DC4  cd1f62         CALL 621F             
  5DC7  d2435f         JP NC,5F43            
  5DCA  cd2562         CALL 6225             
  5DCD  d2435f         JP NC,5F43            
  5DD0  cd9f5e         CALL 5E9F             
  5DD3  cd002c         CALL 2C00             
  5DD6  c9             RET                   

L07_5DD7:      ; vient de 07:5D43
  5DD7  cd1362         CALL 6213             
  5DDA  3813           JR C,5DEF             
  5DDC  1e02           LD E,02               
  5DDE  cd645f         CALL 5F64             
  5DE1  cdf25f         CALL 5FF2             
  5DE4  47             LD B,A                
  5DE5  3e3d           LD A,3D               
  5DE7  cd002c         CALL 2C00             
  5DEA  78             LD A,B                
  5DEB  cd002c         CALL 2C00             
  5DEE  c9             RET                   

L07_5DEF:      ; vient de 07:5DDA
  5DEF  cd1962         CALL 6219             
  5DF2  383c           JR C,5E30             
  5DF4  fe27           CP 27                 
  5DF6  200d           JR NZ,5E05            
  5DF8  2a5ad0         LD HL,(D05A)          
  5DFB  ed5b5dd0       LD DE,(D05D)          
  5DFF  cd0701         CALL 0107             
  5E02  c2435f         JP NZ,5F43            
L07_5E05:      ; vient de 07:5DF6
  5E05  1e02           LD E,02               
  5E07  cd645f         CALL 5F64             
  5E0A  cdf25f         CALL 5FF2             
  5E0D  fe27           CP 27                 
  5E0F  2014           JR NZ,5E25            
  5E11  cd255e         CALL 5E25             
L07_5E14:      ; vient de 07:5E1E
  5E14  cd8e2b         CALL 2B8E             
  5E17  feff           CP FF                 
  5E19  2805           JR Z,5E20             
  5E1B  cd062c         CALL 2C06             
  5E1E  18f4           JR 5E14               

L07_5E20:      ; vient de 07:5E19
  5E20  97             SUB A                 
  5E21  cd002c         CALL 2C00             
  5E24  c9             RET                   

L07_5E25:      ; vient de 07:5E0F, 07:5E11
  5E25  47             LD B,A                
  5E26  3e8e           LD A,8E               
  5E28  cd002c         CALL 2C00             
  5E2B  78             LD A,B                
  5E2C  cd002c         CALL 2C00             
  5E2F  c9             RET                   

L07_5E30:      ; vient de 07:5DF2
  5E30  cd1f62         CALL 621F             
  5E33  381a           JR C,5E4F             
  5E35  1e02           LD E,02               
  5E37  cd645f         CALL 5F64             
  5E3A  3e3c           LD A,3C               
L07_5E3C:      ; vient de 07:5E6E
  5E3C  f5             PUSH AF               
  5E3D  cd7b68         CALL 687B             
  5E40  3277c0         LD (C077),A           
  5E43  2278c0         LD (C078),HL          
  5E46  f1             POP AF                
  5E47  cd002c         CALL 2C00             
  5E4A  3a7ac0         LD A,(C07A)           
  5E4D  1834           JR 5E83               

L07_5E4F:      ; écrit le jeton d'une fonction d'application : 8Eh 32h, numéro, octet suivant de l'index, longueur du nom, nom ; vient de 07:5E33
  5E4F  cd2562         CALL 6225             
  5E52  381c           JR C,5E70             
  5E54  23             INC HL                
  5E55  4e             LD C,(HL)             
  5E56  1e04           LD E,04               
  5E58  cd645f         CALL 5F64             
  5E5B  47             LD B,A                
  5E5C  c5             PUSH BC               
  5E5D  3e8e           LD A,8E               
  5E5F  cd002c         CALL 2C00             
  5E62  3e32           LD A,32               
  5E64  cd002c         CALL 2C00             
  5E67  c1             POP BC                
  5E68  78             LD A,B                
  5E69  41             LD B,C                
  5E6A  cd002c         CALL 2C00             
  5E6D  78             LD A,B                
  5E6E  18cc           JR 5E3C               

L07_5E70:      ; vient de 07:5E52
  5E70  1e01           LD E,01               
  5E72  cd645f         CALL 5F64             
  5E75  cd7b68         CALL 687B             
  5E78  3277c0         LD (C077),A           
  5E7B  2278c0         LD (C078),HL          
  5E7E  3a7ac0         LD A,(C07A)           
  5E81  c632           ADD A,32              
L07_5E83:      ; vient de 07:5E4D
  5E83  1817           JR 5E9C               

L07_5E85:      ; vient de 07:5D37
  5E85  fe32           CP 32                 
  5E87  2808           JR Z,5E91             
  5E89  fe3c           CP 3C                 
  5E8B  2804           JR Z,5E91             
  5E8D  fe3b           CP 3B                 
  5E8F  201b           JR NZ,5EAC            
L07_5E91:      ; vient de 07:5E87, 07:5E8B
  5E91  1e02           LD E,02               
  5E93  cd645f         CALL 5F64             
  5E96  cd002c         CALL 2C00             
  5E99  3a7ac0         LD A,(C07A)           
L07_5E9C:      ; vient de 07:5E83
  5E9C  cd002c         CALL 2C00             
L07_5E9F:      ; conversion en jetons : recopie en clair les C07Ah caractères du mot ; vient de 07:5D1E, 07:5DD0
  5E9F  ed4b7ac0       LD BC,(C07A)          
L07_5EA3:      ; vient de 07:5EA9
  5EA3  cd062c         CALL 2C06             
  5EA6  0b             DEC BC                
  5EA7  79             LD A,C                
  5EA8  b0             OR B                  
  5EA9  20f8           JR NZ,5EA3            
  5EAB  c9             RET                   

L07_5EAC:      ; vient de 07:5E8F
  5EAC  fe2d           CP 2D                 
  5EAE  202d           JR NZ,5EDD            
  5EB0  1e02           LD E,02               
  5EB2  cd645f         CALL 5F64             
  5EB5  cdaa30         CALL 30AA             
  5EB8  3e2d           LD A,2D               
  5EBA  cd002c         CALL 2C00             
L07_5EBD:      ; vient de 07:5ED3
  5EBD  cd8e2b         CALL 2B8E             
  5EC0  feff           CP FF                 
  5EC2  2814           JR Z,5ED8             
  5EC4  fe22           CP 22                 
  5EC6  280d           JR Z,5ED5             
  5EC8  fe1c           CP 1C                 
  5ECA  280c           JR Z,5ED8             
  5ECC  fed6           CP D6                 
  5ECE  2808           JR Z,5ED8             
  5ED0  cd062c         CALL 2C06             
  5ED3  18e8           JR 5EBD               

L07_5ED5:      ; vient de 07:5EC6
  5ED5  cdaa30         CALL 30AA             
L07_5ED8:      ; vient de 07:5EC2, 07:5ECA, 07:5ECE
  5ED8  97             SUB A                 
  5ED9  cd002c         CALL 2C00             
  5EDC  c9             RET                   

L07_5EDD:      ; vient de 07:5EAE
  5EDD  feff           CP FF                 
  5EDF  2862           JR Z,5F43             
  5EE1  fe3e           CP 3E                 
  5EE3  2049           JR NZ,5F2E            
  5EE5  3a77c0         LD A,(C077)           
  5EE8  2a78c0         LD HL,(C078)          
  5EEB  f5             PUSH AF               
  5EEC  e5             PUSH HL               
  5EED  cd211c         CALL 1C21             ; _GETB_AHL
  5EF0  d631           SUB 31                
  5EF2  4f             LD C,A                
  5EF3  0600           LD B,00               
  5EF5  e1             POP HL                
  5EF6  f1             POP AF                
  5EF7  09             ADD HL,BC             
  5EF8  ce00           ADC A,00              
  5EFA  ed5b5dd0       LD DE,(D05D)          
  5EFE  cd0701         CALL 0107             
  5F01  2040           JR NZ,5F43            
  5F03  cdd718         CALL 18D7             ; _dec_ptr_ahl
  5F06  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  5F09  cd7b68         CALL 687B             
  5F0C  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  5F0F  ed4399c3       LD (C399),BC          
  5F13  af             XOR A                 
  5F14  3298c3         LD (C398),A           ; _MM_NUM_BYTES
  5F17  cd403d         CALL 3D40             ; _mm_lddr
  5F1A  cdfc35         CALL 35FC             
  5F1D  cd8018         CALL 1880             ; _load_ram_ahl
  5F20  363e           LD (HL),3E            
  5F22  cd7b68         CALL 687B             
  5F25  cdce18         CALL 18CE             ; _inc_ptr_ahl
  5F28  cd382d         CALL 2D38             
  5F2B  c3f25f         JP 5FF2               

L07_5F2E:      ; vient de 07:5EE3
  5F2E  cdf25f         CALL 5FF2             
  5F31  cd002c         CALL 2C00             
  5F34  c9             RET                   

L07_5F35:      ; conversion en jetons : nombre après un nombre, reste de l'instruction gardé en clair après FFh et une espace ; vient de 07:5D13
  5F35  3eff           LD A,FF               
  5F37  cd002c         CALL 2C00             
  5F3A  2851           JR Z,5F8D             
  5F3C  3e20           LD A,20               
  5F3E  cd002c         CALL 2C00             
  5F41  1807           JR 5F4A               

L07_5F43:      ; conversion en jetons : échec, reste de l'instruction gardé en clair après FFh, jusqu'à : ou fin de ligne ; 12 références
  5F43  3eff           LD A,FF               
  5F45  cd002c         CALL 2C00             
  5F48  2843           JR Z,5F8D             
L07_5F4A:      ; vient de 07:5F41, 07:5F5B
  5F4A  cd8e2b         CALL 2B8E             
  5F4D  fed6           CP D6                 
  5F4F  280c           JR Z,5F5D             
  5F51  fe3a           CP 3A                 
  5F53  2808           JR Z,5F5D             
  5F55  3c             INC A                 
  5F56  2805           JR Z,5F5D             
  5F58  cd062c         CALL 2C06             
  5F5B  20ed           JR NZ,5F4A            
L07_5F5D:      ; vient de 07:5F4F, 07:5F53, 07:5F56
  5F5D  97             SUB A                 
  5F5E  cd002c         CALL 2C00             
  5F61  c0             RET NZ                
  5F62  1851           JR 5FB5               

L07_5F64:      ; conversion en jetons : vérifie que le trou garde E octets, sinon arrêt et bit 2 de (IY+19) ; 9 références
  5F64  f5             PUSH AF               
  5F65  e5             PUSH HL               
  5F66  c5             PUSH BC               
  5F67  d5             PUSH DE               
  5F68  0600           LD B,00               
  5F6A  1600           LD D,00               
  5F6C  215fd0         LD HL,D05F            
  5F6F  cd8a17         CALL 178A             
  5F72  b7             OR A                  
  5F73  ed52           SBC HL,DE             
  5F75  98             SBC A,B               
  5F76  e5             PUSH HL               
  5F77  215cd0         LD HL,D05C            
  5F7A  cd8417         CALL 1784             
  5F7D  e1             POP HL                
  5F7E  b7             OR A                  
  5F7F  ed52           SBC HL,DE             
  5F81  98             SBC A,B               
  5F82  d1             POP DE                
  5F83  c1             POP BC                
  5F84  e1             POP HL                
  5F85  3004           JR NC,5F8B            
  5F87  f1             POP AF                
  5F88  e1             POP HL                
  5F89  1802           JR 5F8D               

L07_5F8B:      ; vient de 07:5F85
  5F8B  f1             POP AF                
  5F8C  c9             RET                   

L07_5F8D:      ; vient de 07:5F3A, 07:5F48, 07:5F89
  5F8D  2a63d0         LD HL,(D063)          
  5F90  ed5b60d0       LD DE,(D060)          
  5F94  37             SCF                   
  5F95  ed52           SBC HL,DE             
  5F97  af             XOR A                 
  5F98  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  5F9B  cd7468         CALL 6874             
  5F9E  cdd718         CALL 18D7             ; _dec_ptr_ahl
  5FA1  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  5FA4  cdd718         CALL 18D7             ; _dec_ptr_ahl
  5FA7  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  5FAA  cd403d         CALL 3D40             ; _mm_lddr
  5FAD  cdfc35         CALL 35FC             
  5FB0  cd8018         CALL 1880             ; _load_ram_ahl
  5FB3  36ff           LD (HL),FF            
L07_5FB5:      ; vient de 07:5F62
  5FB5  cda02b         CALL 2BA0             
  5FB8  cd7468         CALL 6874             
  5FBB  cdce18         CALL 18CE             ; _inc_ptr_ahl
  5FBE  cda62b         CALL 2BA6             
  5FC1  cde267         CALL 67E2             
  5FC4  97             SUB A                 
  5FC5  cd002c         CALL 2C00             
  5FC8  fdcb13d6       SET 2,(IY+19)         
  5FCC  c9             RET                   

L07_5FCD:      ; copie le mot dans OP1 ; retenue s'il dépasse 8 caractères ; vient de 07:5D3A, 07:5DB2
  5FCD  2a7ac0         LD HL,(C07A)          
  5FD0  af             XOR A                 
  5FD1  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  5FD4  01f7ff         LD BC,FFF7            
  5FD7  09             ADD HL,BC             
  5FD8  d8             RET C                 
  5FD9  218bc0         LD HL,C08B            ; adresse de _OP1EXPL
  5FDC  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  5FDF  cd6d68         CALL 686D             
  5FE2  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  5FE5  cd643d         CALL 3D64             ; _mm_ldir
  5FE8  cdfc35         CALL 35FC             
  5FEB  cd8018         CALL 1880             ; _load_ram_ahl
  5FEE  3600           LD (HL),00            
  5FF0  b7             OR A                  
  5FF1  c9             RET                   

L07_5FF2:      ; conversion en jetons : retire le texte du mot (la fin du trou avance de C07Ah) ; 6 références
  5FF2  f5             PUSH AF               
  5FF3  ed5b7ac0       LD DE,(C07A)          
  5FF7  cd6d68         CALL 686D             
  5FFA  19             ADD HL,DE             
  5FFB  ce00           ADC A,00              
  5FFD  cde267         CALL 67E2             
  6000  f1             POP AF                
  6001  c9             RET                   

L07_6002:      ; vient de 07:60B4, 07:6103, 07:6134
  6002  e5             PUSH HL               
  6003  60             LD H,B                
  6004  69             LD L,C                
  6005  3a7cc0         LD A,(C07C)           
  6008  cd211c         CALL 1C21             ; _GETB_AHL
  600B  e1             POP HL                
  600C  c9             RET                   

L07_600D:      ; vient de 07:607C, 07:60BE, 07:6107, 07:6138
  600D  e5             PUSH HL               
  600E  210100         LD HL,0001            
  6011  3a7cc0         LD A,(C07C)           
  6014  b7             OR A                  
  6015  09             ADD HL,BC             
  6016  ce00           ADC A,00              
  6018  327cc0         LD (C07C),A           
  601B  44             LD B,H                
  601C  4d             LD C,L                
  601D  e1             POP HL                
  601E  c9             RET                   

L07_601F:      ; analyseur du texte tapé : suit la table d'états de 792Fh ; rend la classe (table 77D5h) et la longueur du plus long mot reconnu par l'automate de 792Fh, avec retour arrière ; vient de 07:5D01, 07:5D72
  601F  dde5           PUSH IX               
  6021  dd210000       LD IX,0000            
  6025  dd39           ADD IX,SP             
  6027  e5             PUSH HL               
  6028  e5             PUSH HL               
  6029  e5             PUSH HL               
  602A  e5             PUSH HL               
  602B  dd77fd         LD (IX-3),A           
  602E  dd75fe         LD (IX-2),L           
  6031  dd74ff         LD (IX-1),H           
  6034  4d             LD C,L                
  6035  44             LD B,H                
  6036  327cc0         LD (C07C),A           
  6039  21ffff         LD HL,FFFF            
  603C  e5             PUSH HL               
  603D  212f79         LD HL,792F            
L07_6040:      ; 7 références
  6040  e3             EX (SP),HL            
  6041  dd75f8         LD (IX-8),L           
  6044  dd74f9         LD (IX-7),H           
  6047  e3             EX (SP),HL            
  6048  dd7ef9         LD A,(IX-7)           
  604B  bc             CP H                  
  604C  3808           JR C,6056             
  604E  200b           JR NZ,605B            
  6050  dd7ef8         LD A,(IX-8)           
  6053  bd             CP L                  
  6054  3005           JR NC,605B            
L07_6056:      ; vient de 07:604C
  6056  f1             POP AF                
  6057  f1             POP AF                
  6058  f1             POP AF                
L07_6059:      ; vient de 07:60C4, 07:60C9
  6059  18e5           JR 6040               

L07_605B:      ; vient de 07:604E, 07:6054, 07:60AB
  605B  5e             LD E,(HL)             
  605C  23             INC HL                
  605D  56             LD D,(HL)             
  605E  23             INC HL                
  605F  7b             LD A,E                
  6060  e60f           AND 0F                
  6062  281d           JR Z,6081             
  6064  3d             DEC A                 
  6065  2832           JR Z,6099             
  6067  3d             DEC A                 
  6068  285c           JR Z,60C6             
  606A  3d             DEC A                 
  606B  2814           JR Z,6081             
  606D  3d             DEC A                 
  606E  285b           JR Z,60CB             
  6070  3d             DEC A                 
  6071  ca0061         JP Z,6100             
  6074  3d             DEC A                 
  6075  ca2c61         JP Z,612C             
  6078  3d             DEC A                 
  6079  ca2561         JP Z,6125             
  607C  cd0d60         CALL 600D             
  607F  18bf           JR 6040               

L07_6081:      ; vient de 07:6062, 07:606B
  6081  dd5efc         LD E,(IX-4)           
  6084  1600           LD D,00               
  6086  21d577         LD HL,77D5            
  6089  19             ADD HL,DE             
  608A  7e             LD A,(HL)             
  608B  dd56fd         LD D,(IX-3)           
  608E  dd6efe         LD L,(IX-2)           
  6091  dd66ff         LD H,(IX-1)           
  6094  ddf9           LD SP,IX              
  6096  dde1           POP IX                
  6098  c9             RET                   

L07_6099:      ; vient de 07:6065
  6099  fdcb139e       RES 3,(IY+19)         
  609D  7a             LD A,D                
  609E  3c             INC A                 
  609F  280c           JR Z,60AD             
  60A1  3a7cc0         LD A,(C07C)           
  60A4  f5             PUSH AF               
  60A5  c5             PUSH BC               
  60A6  e5             PUSH HL               
  60A7  cd6761         CALL 6167             
  60AA  e3             EX (SP),HL            
L07_60AB:      ; vient de 07:60FE
  60AB  18ae           JR 605B               

L07_60AD:      ; vient de 07:609F
  60AD  e5             PUSH HL               
  60AE  dd6efa         LD L,(IX-6)           
  60B1  dd66fb         LD H,(IX-5)           
L07_60B4:      ; vient de 07:60C1
  60B4  cd0260         CALL 6002             
  60B7  e5             PUSH HL               
  60B8  cdf024         CALL 24F0             
  60BB  e1             POP HL                
  60BC  2805           JR Z,60C3             
  60BE  cd0d60         CALL 600D             
  60C1  18f1           JR 60B4               

L07_60C3:      ; vient de 07:60BC
  60C3  e1             POP HL                
  60C4  1893           JR 6059               

L07_60C6:      ; vient de 07:6068
  60C6  cd6761         CALL 6167             
  60C9  188e           JR 6059               

L07_60CB:      ; vient de 07:606E
  60CB  e5             PUSH HL               
  60CC  dd7efd         LD A,(IX-3)           
  60CF  217cc0         LD HL,C07C            
  60D2  be             CP (HL)               
  60D3  e1             POP HL                
  60D4  3810           JR C,60E6             
  60D6  2020           JR NZ,60F8            
  60D8  dd7eff         LD A,(IX-1)           
  60DB  b8             CP B                  
  60DC  3808           JR C,60E6             
  60DE  2018           JR NZ,60F8            
  60E0  dd7efe         LD A,(IX-2)           
  60E3  b9             CP C                  
  60E4  3012           JR NC,60F8            
L07_60E6:      ; vient de 07:60D4, 07:60DC
  60E6  cd5661         CALL 6156             
  60E9  dd77fc         LD (IX-4),A           
  60EC  3a7cc0         LD A,(C07C)           
  60EF  dd77fd         LD (IX-3),A           
  60F2  dd71fe         LD (IX-2),C           
  60F5  dd70ff         LD (IX-1),B           
L07_60F8:      ; vient de 07:60D6, 07:60DE, 07:60E4
  60F8  e1             POP HL                
  60F9  c1             POP BC                
  60FA  f1             POP AF                
  60FB  327cc0         LD (C07C),A           
  60FE  18ab           JR 60AB               

L07_6100:      ; vient de 07:6071
  6100  cd5661         CALL 6156             
  6103  cd0260         CALL 6002             
  6106  f5             PUSH AF               
  6107  cd0d60         CALL 600D             
  610A  f1             POP AF                
  610B  bb             CP E                  
  610C  ca4060         JP Z,6040             
  610F  fdcb135e       BIT 3,(IY+19)         
  6113  2838           JR Z,614D             
  6115  fe61           CP 61                 
  6117  3834           JR C,614D             
  6119  fe7b           CP 7B                 
  611B  3030           JR NC,614D            
  611D  d620           SUB 20                
  611F  bb             CP E                  
  6120  202b           JR NZ,614D            
  6122  c34060         JP 6040               

L07_6125:      ; vient de 07:6079
  6125  fdcb13de       SET 3,(IY+19)         
  6129  c34060         JP 6040               

L07_612C:      ; vient de 07:6075
  612C  7b             LD A,E                
  612D  e6f0           AND F0                
  612F  87             ADD A,A               
  6130  cb12           RL D                  
  6132  5f             LD E,A                
  6133  e5             PUSH HL               
  6134  cd0260         CALL 6002             
  6137  f5             PUSH AF               
  6138  cd0d60         CALL 600D             
  613B  f1             POP AF                
  613C  212f78         LD HL,782F            
  613F  19             ADD HL,DE             
  6140  dd75fa         LD (IX-6),L           
  6143  dd74fb         LD (IX-5),H           
  6146  cdf024         CALL 24F0             
  6149  e1             POP HL                
  614A  c24060         JP NZ,6040            
L07_614D:      ; vient de 07:6113, 07:6117, 07:611B, 07:6120
  614D  e1             POP HL                
  614E  c1             POP BC                
  614F  f1             POP AF                
  6150  327cc0         LD (C07C),A           
  6153  c34060         JP 6040               

L07_6156:      ; vient de 07:60E6, 07:6100
  6156  7b             LD A,E                
  6157  e6f0           AND F0                
  6159  cb2a           SRA D                 
  615B  1f             RRA                   
  615C  cb2a           SRA D                 
  615E  1f             RRA                   
  615F  cb2a           SRA D                 
  6161  1f             RRA                   
  6162  cb2a           SRA D                 
  6164  1f             RRA                   
  6165  5f             LD E,A                
  6166  c9             RET                   

L07_6167:      ; vient de 07:60A7, 07:60C6
  6167  7b             LD A,E                
  6168  e6f0           AND F0                
  616A  cb2a           SRA D                 
  616C  1f             RRA                   
  616D  cb2a           SRA D                 
  616F  1f             RRA                   
  6170  cb2a           SRA D                 
  6172  1f             RRA                   
  6173  5f             LD E,A                
  6174  1b             DEC DE                
  6175  1b             DEC DE                
  6176  19             ADD HL,DE             
  6177  c9             RET                   

L07_6178:      ; cherche un nom par dichotomie dans un index alphabétique ; vient de 07:620F, 07:6215, 07:621B, 07:6221, 07:6256
  6178  dde5           PUSH IX               
  617A  dd210000       LD IX,0000            
  617E  dd39           ADD IX,SP             
  6180  e5             PUSH HL               
  6181  e5             PUSH HL               
  6182  fe00           CP 00                 
  6184  200b           JR NZ,6191            
  6186  017d6b         LD BC,6B7D            
  6189  16b5           LD D,B5               
  618B  ddcbfc86       RES 0,(IX-4)          
  618F  1834           JR 61C5               

L07_6191:      ; vient de 07:6184
  6191  fe01           CP 01                 
  6193  200b           JR NZ,61A0            
  6195  011d77         LD BC,771D            
  6198  163f           LD D,3F               
  619A  ddcbfcc6       SET 0,(IX-4)          
  619E  1825           JR 61C5               

L07_61A0:      ; vient de 07:6193
  61A0  fe02           CP 02                 
  61A2  200b           JR NZ,61AF            
  61A4  012f73         LD BC,732F            
  61A7  1630           LD D,30               
  61A9  ddcbfc86       RES 0,(IX-4)          
  61AD  1816           JR 61C5               

L07_61AF:      ; vient de 07:61A2
  61AF  fe03           CP 03                 
  61B1  200b           JR NZ,61BE            
  61B3  01c477         LD BC,77C4            
  61B6  1609           LD D,09               
  61B8  ddcbfcc6       SET 0,(IX-4)          
  61BC  1807           JR 61C5               

L07_61BE:      ; vient de 07:61B1
  61BE  0b             DEC BC                
  61BF  0b             DEC BC                
  61C0  14             INC D                 
  61C1  ddcbfc86       RES 0,(IX-4)          
L07_61C5:      ; vient de 07:618F, 07:619E, 07:61AD, 07:61BC
  61C5  dd71fd         LD (IX-3),C           
  61C8  dd70fe         LD (IX-2),B           
  61CB  4a             LD C,D                
  61CC  0601           LD B,01               
L07_61CE:      ; vient de 07:6206
  61CE  78             LD A,B                
  61CF  81             ADD A,C               
  61D0  1f             RRA                   
  61D1  dd77ff         LD (IX-1),A           
  61D4  6f             LD L,A                
  61D5  2600           LD H,00               
  61D7  29             ADD HL,HL             
  61D8  dd5efd         LD E,(IX-3)           
  61DB  dd56fe         LD D,(IX-2)           
  61DE  19             ADD HL,DE             
  61DF  7e             LD A,(HL)             
  61E0  23             INC HL                
  61E1  66             LD H,(HL)             
  61E2  6f             LD L,A                
  61E3  118bc0         LD DE,C08B            ; adresse de _OP1EXPL
  61E6  ddcbfc46       BIT 0,(IX-4)          
  61EA  c2f361         JP NZ,61F3            
  61ED  cd6662         CALL 6266             
  61F0  c3f661         JP 61F6               

L07_61F3:      ; vient de 07:61EA
  61F3  cd5c62         CALL 625C             
L07_61F6:      ; vient de 07:61F0
  61F6  2810           JR Z,6208             
  61F8  3806           JR C,6200             
  61FA  dd46ff         LD B,(IX-1)           
  61FD  04             INC B                 
  61FE  1804           JR 6204               

L07_6200:      ; vient de 07:61F8
  6200  dd4eff         LD C,(IX-1)           
  6203  0d             DEC C                 
L07_6204:      ; vient de 07:61FE
  6204  79             LD A,C                
  6205  b8             CP B                  
  6206  30c6           JR NC,61CE            
L07_6208:      ; vient de 07:61F6
  6208  ddf9           LD SP,IX              
  620A  dde1           POP IX                
  620C  c9             RET                   

L07_620D:      ; liste 1 de la conversion : 180 mots à jeton d'un octet (6B7Dh) ; vient de 07:5D40, 07:5DB8
  620D  3e00           LD A,00               
  620F  cd7861         CALL 6178             
  6212  c9             RET                   

L07_6213:      ; liste 2 : 62 variables intégrées (771Dh), comparaison exacte ; vient de 00:2B52, 07:5DBE, 07:5DD7
  6213  3e01           LD A,01               
  6215  cd7861         CALL 6178             
  6218  c9             RET                   

L07_6219:      ; liste 3 : 47 mots à jeton de deux octets (732Fh) ; vient de 07:5DEF
  6219  3e02           LD A,02               
  621B  cd7861         CALL 6178             
  621E  c9             RET                   

L07_621F:      ; liste 4 : 8 résultats de nom 3Ch (77C4h), comparaison exacte ; vient de 07:5DC4, 07:5E30
  621F  3e03           LD A,03               
  6221  cd7861         CALL 6178             
  6224  c9             RET                   

L07_6225:      ; cherche un nom dans l'index des fonctions des applications installées (C = emplacement) ; vient de 00:3188, 07:5DCA, 07:5E4F
  6225  ed4b06d7       LD BC,(D706)          
  6229  3a0ed7         LD A,(D70E)           
  622C  cd4c62         CALL 624C             
  622F  0e01           LD C,01               
  6231  d0             RET NC                
  6232  ed4b08d7       LD BC,(D708)          
  6236  3a0fd7         LD A,(D70F)           
  6239  cd4c62         CALL 624C             
  623C  0e02           LD C,02               
  623E  d0             RET NC                
  623F  ed4b0ad7       LD BC,(D70A)          
  6243  3a10d7         LD A,(D710)           
  6246  cd4c62         CALL 624C             
  6249  0e03           LD C,03               
  624B  c9             RET                   

L07_624C:      ; vient de 07:622C, 07:6239, 07:6246
  624C  b7             OR A                  
  624D  280b           JR Z,625A             
  624F  57             LD D,A                
  6250  78             LD A,B                
  6251  b1             OR C                  
  6252  2806           JR Z,625A             
  6254  3e04           LD A,04               
  6256  cd7861         CALL 6178             
  6259  c9             RET                   

L07_625A:      ; vient de 07:624D, 07:6252
  625A  37             SCF                   
  625B  c9             RET                   

L07_625C:      ; compare OP1 à un nom rangé, à l'octet près ; rend le code qui suit ; vient de 07:61F3, 07:6262
  625C  1a             LD A,(DE)             
  625D  13             INC DE                
  625E  be             CP (HL)               
  625F  c0             RET NZ                
  6260  23             INC HL                
  6261  b7             OR A                  
  6262  20f8           JR NZ,625C            
  6264  7e             LD A,(HL)             
  6265  c9             RET                   

L07_6266:      ; compare OP1 à un nom rangé, sans tenir compte des majuscules ni des espaces du nom rangé ; rend le code qui suit ; vient de 07:61ED
  6266  c5             PUSH BC               
L07_6267:      ; vient de 07:626B, 07:627A
  6267  7e             LD A,(HL)             
  6268  23             INC HL                
  6269  fe20           CP 20                 
  626B  28fa           JR Z,6267             
  626D  cd7f62         CALL 627F             
  6270  47             LD B,A                
  6271  1a             LD A,(DE)             
  6272  13             INC DE                
  6273  cd7f62         CALL 627F             
  6276  b8             CP B                  
  6277  2004           JR NZ,627D            
  6279  b7             OR A                  
  627A  20eb           JR NZ,6267            
  627C  7e             LD A,(HL)             
L07_627D:      ; vient de 07:6277
  627D  c1             POP BC                
  627E  c9             RET                   

L07_627F:      ; vient de 07:626D, 07:6273
  627F  fe61           CP 61                 
  6281  d8             RET C                 
  6282  fe7b           CP 7B                 
  6284  d0             RET NC                
  6285  d620           SUB 20                
  6287  c9             RET                   

L07_6288:      ; 6 références
  6288  3a7dc0         LD A,(C07D)           
L07_628B:      ; vient de 07:6299, 07:62CA, 07:6398, 07:6431
  628B  f5             PUSH AF               
  628C  e5             PUSH HL               
  628D  03             INC BC                
  628E  cd211c         CALL 1C21             ; _GETB_AHL
  6291  e1             POP HL                
  6292  b7             OR A                  
  6293  2806           JR Z,629B             
  6295  f1             POP AF                
  6296  cdce18         CALL 18CE             ; _inc_ptr_ahl
  6299  18f0           JR 628B               

L07_629B:      ; vient de 07:6293
  629B  f1             POP AF                
  629C  cdce18         CALL 18CE             ; _inc_ptr_ahl
  629F  c9             RET                   

L07_62A0:      ; vient de 07:6678, 07:6742
  62A0  c5             PUSH BC               
  62A1  d5             PUSH DE               
  62A2  e5             PUSH HL               
  62A3  cd4f22         CALL 224F             
  62A6  e1             POP HL                
  62A7  e7             RST 20                
  62A8  2189c0         LD HL,C089            ; adresse de _OP1
  62AB  af             XOR A                 
  62AC  d1             POP DE                
  62AD  c1             POP BC                
  62AE  cdbc62         CALL 62BC             
  62B1  c5             PUSH BC               
  62B2  d5             PUSH DE               
  62B3  cddb21         CALL 21DB             
  62B6  d1             POP DE                
  62B7  c1             POP BC                
  62B8  c9             RET                   

L07_62B9:      ; vient de 07:6622, 07:662F, 07:66A2, 07:6752
  62B9  3a7dc0         LD A,(C07D)           
L07_62BC:      ; vient de 07:62AE, 07:677C
  62BC  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  62BF  eb             EX DE,HL              
  62C0  78             LD A,B                
  62C1  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  62C4  cd1235         CALL 3512             
  62C7  01ffff         LD BC,FFFF            
  62CA  cd8b62         CALL 628B             
  62CD  ed4399c3       LD (C399),BC          
  62D1  af             XOR A                 
  62D2  3298c3         LD (C398),A           ; _MM_NUM_BYTES
  62D5  cd643d         CALL 3D64             ; _mm_ldir
  62D8  cdfc35         CALL 35FC             
  62DB  eb             EX DE,HL              
  62DC  47             LD B,A                
  62DD  cd1235         CALL 3512             
  62E0  cdce18         CALL 18CE             ; _inc_ptr_ahl
  62E3  c9             RET                   

L07_62E4:      ; octet de classe d'un jeton : longueur du nom dans A, bit 7 dans la retenue, bit 6 dans le signe ; vient de 07:6478, 07:6707
  62E4  d5             PUSH DE               
  62E5  e5             PUSH HL               
  62E6  fe8e           CP 8E                 
  62E8  c2fa62         JP NZ,62FA            
  62EB  3ad3d2         LD A,(D2D3)           
  62EE  fe33           CP 33                 
  62F0  3802           JR C,62F4             
  62F2  3e33           LD A,33               
L07_62F4:      ; vient de 07:62F0
  62F4  219672         LD HL,7296            
  62F7  c3fd62         JP 62FD               

L07_62FA:      ; vient de 07:62E8
  62FA  218168         LD HL,6881            
L07_62FD:      ; vient de 07:62F7
  62FD  5f             LD E,A                
  62FE  1600           LD D,00               
  6300  19             ADD HL,DE             
  6301  7e             LD A,(HL)             
  6302  5f             LD E,A                
  6303  e60f           AND 0F                
  6305  cb13           RL E                  
  6307  e1             POP HL                
  6308  d1             POP DE                
  6309  c9             RET                   

L07_630A:      ; taille en octets d'un jeton et de ses données ; vient de 07:64B9
  630A  010100         LD BC,0001            
  630D  327dc0         LD (C07D),A           
  6310  cd3863         CALL 6338             
  6313  fe44           CP 44                 
  6315  ca8862         JP Z,6288             
  6318  fe2d           CP 2D                 
  631A  ca8862         JP Z,6288             
  631D  fe3b           CP 3B                 
  631F  3009           JR NC,632A            
  6321  fe33           CP 33                 
  6323  3805           JR C,632A             
  6325  d632           SUB 32                
  6327  5f             LD E,A                
  6328  1851           JR 637B               

L07_632A:      ; vient de 07:631F, 07:6323
  632A  fe3d           CP 3D                 
  632C  2022           JR NZ,6350            
  632E  03             INC BC                
L07_632F:      ; vient de 07:66B6
  632F  3a7dc0         LD A,(C07D)           
  6332  e5             PUSH HL               
  6333  cd211c         CALL 1C21             ; _GETB_AHL
  6336  e1             POP HL                
  6337  c9             RET                   

L07_6338:      ; 20 références
  6338  3a7dc0         LD A,(C07D)           
  633B  e5             PUSH HL               
  633C  cd211c         CALL 1C21             ; _GETB_AHL
  633F  e1             POP HL                
  6340  f5             PUSH AF               
  6341  cd4963         CALL 6349             
  6344  327dc0         LD (C07D),A           
  6347  f1             POP AF                
  6348  c9             RET                   

L07_6349:      ; vient de 07:6341, 07:66BF, 07:66C2
  6349  3a7dc0         LD A,(C07D)           
  634C  cdce18         CALL 18CE             ; _inc_ptr_ahl
  634F  c9             RET                   

L07_6350:      ; vient de 07:632C
  6350  fe8e           CP 8E                 
  6352  2016           JR NZ,636A            
  6354  03             INC BC                
  6355  cd3863         CALL 6338             
  6358  fe27           CP 27                 
  635A  ca8862         JP Z,6288             
  635D  fe32           CP 32                 
  635F  c0             RET NZ                
  6360  03             INC BC                
  6361  cd3863         CALL 6338             
  6364  03             INC BC                
  6365  cd3863         CALL 6338             
  6368  180c           JR 6376               

L07_636A:      ; vient de 07:6352
  636A  fe3b           CP 3B                 
  636C  2808           JR Z,6376             
  636E  fe32           CP 32                 
  6370  2804           JR Z,6376             
  6372  fe3c           CP 3C                 
  6374  2013           JR NZ,6389            
L07_6376:      ; vient de 07:6368, 07:636C, 07:6370
  6376  cd3863         CALL 6338             
  6379  5f             LD E,A                
  637A  1c             INC E                 
L07_637B:      ; vient de 07:6328
  637B  3a7dc0         LD A,(C07D)           
  637E  1600           LD D,00               
  6380  19             ADD HL,DE             
  6381  ce00           ADC A,00              
  6383  eb             EX DE,HL              
  6384  09             ADD HL,BC             
  6385  4d             LD C,L                
  6386  44             LD B,H                
  6387  eb             EX DE,HL              
  6388  c9             RET                   

L07_6389:      ; vient de 07:6374
  6389  fee1           CP E1                 
  638B  200e           JR NZ,639B            
  638D  03             INC BC                
  638E  03             INC BC                
  638F  3a7dc0         LD A,(C07D)           
  6392  cdce18         CALL 18CE             ; _inc_ptr_ahl
  6395  cdce18         CALL 18CE             ; _inc_ptr_ahl
  6398  c38b62         JP 628B               

L07_639B:      ; vient de 07:638B
  639B  fee0           CP E0                 
  639D  2802           JR Z,63A1             
  639F  feff           CP FF                 
L07_63A1:      ; vient de 07:639D
  63A1  ca8862         JP Z,6288             
  63A4  3a7dc0         LD A,(C07D)           
  63A7  c9             RET                   

L07_63A8:      ; une espace sera due avant le jeton suivant (bit 6 de la classe, ou nom de variable) ; 6 références
  63A8  fdcb13ce       SET 1,(IY+19)         
  63AC  c9             RET                   

L07_63AD:      ; nombre de caractères qu'un jeton donnera en texte ; vient de 00:2A26, 07:64C3, 07:64F7
  63AD  010000         LD BC,0000            
  63B0  327dc0         LD (C07D),A           
  63B3  cd3863         CALL 6338             
  63B6  fe44           CP 44                 
  63B8  2009           JR NZ,63C3            
  63BA  cd9064         CALL 6490             
  63BD  cd3c66         CALL 663C             
  63C0  0b             DEC BC                
  63C1  1808           JR 63CB               

L07_63C3:      ; vient de 07:63B8
  63C3  fe2d           CP 2D                 
  63C5  2007           JR NZ,63CE            
  63C7  03             INC BC                
L07_63C8:      ; vient de 07:6450
  63C8  cd3c66         CALL 663C             
L07_63CB:      ; vient de 07:63C1
  63CB  c38862         JP 6288               

L07_63CE:      ; vient de 07:63C5
  63CE  fe3b           CP 3B                 
  63D0  3008           JR NC,63DA            
  63D2  fe33           CP 33                 
  63D4  3804           JR C,63DA             
  63D6  d632           SUB 32                
  63D8  1824           JR 63FE               

L07_63DA:      ; vient de 07:63D0, 07:63D4
  63DA  fe3d           CP 3D                 
  63DC  2011           JR NZ,63EF            
  63DE  cd3863         CALL 6338             
  63E1  e5             PUSH HL               
  63E2  5f             LD E,A                
  63E3  50             LD D,B                
  63E4  21f874         LD HL,74F8            
  63E7  19             ADD HL,DE             
  63E8  4e             LD C,(HL)             
  63E9  e1             POP HL                
  63EA  3a7dc0         LD A,(C07D)           
  63ED  1818           JR 6407               

L07_63EF:      ; vient de 07:63DC
  63EF  fe3b           CP 3B                 
  63F1  2808           JR Z,63FB             
  63F3  fe32           CP 32                 
  63F5  2804           JR Z,63FB             
  63F7  fe3c           CP 3C                 
  63F9  2011           JR NZ,640C            
L07_63FB:      ; vient de 07:63F1, 07:63F5
  63FB  cd3863         CALL 6338             
L07_63FE:      ; vient de 07:63D8
  63FE  4f             LD C,A                
  63FF  c5             PUSH BC               
L07_6400:      ; vient de 07:6473
  6400  3a7dc0         LD A,(C07D)           
  6403  09             ADD HL,BC             
  6404  ce00           ADC A,00              
  6406  c1             POP BC                
L07_6407:      ; vient de 07:63ED
  6407  cd9064         CALL 6490             
  640A  189c           JR 63A8               

L07_640C:      ; vient de 07:63F9
  640C  fee1           CP E1                 
  640E  2009           JR NZ,6419            
  6410  03             INC BC                
  6411  cdce18         CALL 18CE             ; _inc_ptr_ahl
  6414  cdce18         CALL 18CE             ; _inc_ptr_ahl
  6417  1804           JR 641D               

L07_6419:      ; vient de 07:640E
  6419  fee0           CP E0                 
  641B  2017           JR NZ,6434            
L07_641D:      ; vient de 07:6417
  641D  03             INC BC                
  641E  03             INC BC                
  641F  03             INC BC                
  6420  3a7dc0         LD A,(C07D)           
  6423  e5             PUSH HL               
  6424  cd211c         CALL 1C21             ; _GETB_AHL
  6427  3c             INC A                 
  6428  e1             POP HL                
  6429  3a7dc0         LD A,(C07D)           
  642C  2003           JR NZ,6431            
  642E  cdce18         CALL 18CE             ; _inc_ptr_ahl
L07_6431:      ; vient de 07:642C
  6431  c38b62         JP 628B               

L07_6434:      ; vient de 07:641B
  6434  feff           CP FF                 
  6436  ca8862         JP Z,6288             
  6439  fe3e           CP 3E                 
  643B  2004           JR NZ,6441            
  643D  03             INC BC                
  643E  c33c66         JP 663C               

L07_6441:      ; vient de 07:643B
  6441  fe8e           CP 8E                 
  6443  c27764         JP NZ,6477            
  6446  cd3863         CALL 6338             
  6449  fe27           CP 27                 
  644B  2006           JR NZ,6453            
  644D  010700         LD BC,0007            
  6450  c3c863         JP 63C8               

L07_6453:      ; vient de 07:644B
  6453  32d3d2         LD (D2D3),A           
  6456  fe32           CP 32                 
  6458  201b           JR NZ,6475            
  645A  cd3863         CALL 6338             
  645D  47             LD B,A                
  645E  cd3863         CALL 6338             
  6461  cd3863         CALL 6338             
  6464  cb40           BIT 0,B               
  6466  4f             LD C,A                
  6467  2801           JR Z,646A             
  6469  0c             INC C                 
L07_646A:      ; vient de 07:6467
  646A  cb48           BIT 1,B               
  646C  0600           LD B,00               
  646E  2801           JR Z,6471             
  6470  0c             INC C                 
L07_6471:      ; vient de 07:646E
  6471  c5             PUSH BC               
  6472  4f             LD C,A                
  6473  188b           JR 6400               

L07_6475:      ; vient de 07:6458
  6475  3e8e           LD A,8E               
L07_6477:      ; vient de 07:6443
  6477  e5             PUSH HL               
  6478  cde462         CALL 62E4             
  647B  f5             PUSH AF               
  647C  dc9064         CALL C,6490           
  647F  f1             POP AF                
  6480  cd3c66         CALL 663C             
  6483  fca863         CALL M,63A8           
  6486  6f             LD L,A                
  6487  60             LD H,B                
  6488  09             ADD HL,BC             
  6489  4d             LD C,L                
  648A  44             LD B,H                
  648B  3a7dc0         LD A,(C07D)           
  648E  e1             POP HL                
  648F  c9             RET                   

L07_6490:      ; compte l'espace due (bit 1 de (IY+19)) avant un jeton dont la classe a le bit 7 ; vient de 07:63BA, 07:6407, 07:647C
  6490  fdcb134e       BIT 1,(IY+19)         
  6494  c8             RET Z                 
  6495  03             INC BC                
  6496  c9             RET                   

L07_6497:      ; avant la reconversion en texte : vérifie que le trou suffit pour tous les jetons, MEMORY sinon ; vient de 07:67B5
  6497  cddc2b         CALL 2BDC             
  649A  cd3c66         CALL 663C             
  649D  cd6d68         CALL 686D             
  64A0  327ec0         LD (C07E),A           
  64A3  e5             PUSH HL               
  64A4  ed5b5dd0       LD DE,(D05D)          
  64A8  b7             OR A                  
  64A9  ed52           SBC HL,DE             
  64AB  e3             EX (SP),HL            
L07_64AC:      ; vient de 07:64D1
  64AC  ed5b63d0       LD DE,(D063)          
  64B0  cd0701         CALL 0107             
  64B3  281e           JR Z,64D3             
  64B5  e5             PUSH HL               
  64B6  3a7ec0         LD A,(C07E)           
  64B9  cd0a63         CALL 630A             
  64BC  e1             POP HL                
  64BD  e3             EX (SP),HL            
  64BE  09             ADD HL,BC             
  64BF  e3             EX (SP),HL            
  64C0  3a7ec0         LD A,(C07E)           
  64C3  cdad63         CALL 63AD             
  64C6  327ec0         LD (C07E),A           
  64C9  e3             EX (SP),HL            
  64CA  b7             OR A                  
  64CB  ed42           SBC HL,BC             
  64CD  dacd0e         JP C,0ECD             
  64D0  e3             EX (SP),HL            
  64D1  18d9           JR 64AC               

L07_64D3:      ; vient de 07:64B3
  64D3  e1             POP HL                
  64D4  c9             RET                   

L07_64D5:      ; vient de 07:651C
  64D5  dde5           PUSH IX               
  64D7  dd210000       LD IX,0000            
  64DB  dd39           ADD IX,SP             
  64DD  e5             PUSH HL               
  64DE  d5             PUSH DE               
  64DF  cd943d         CALL 3D94             
  64E2  dd36fe00       LD (IX-2),00          
  64E6  dd36ff00       LD (IX-1),00          
  64EA  e5             PUSH HL               
  64EB  19             ADD HL,DE             
  64EC  e3             EX (SP),HL            
  64ED  cd3c66         CALL 663C             
L07_64F0:      ; vient de 07:6509
  64F0  d1             POP DE                
  64F1  cd0701         CALL 0107             
  64F4  2815           JR Z,650B             
  64F6  d5             PUSH DE               
  64F7  cdad63         CALL 63AD             
  64FA  e5             PUSH HL               
  64FB  dd6efe         LD L,(IX-2)           
  64FE  dd66ff         LD H,(IX-1)           
  6501  09             ADD HL,BC             
  6502  dd75fe         LD (IX-2),L           
  6505  dd74ff         LD (IX-1),H           
  6508  e1             POP HL                
  6509  18e5           JR 64F0               

L07_650B:      ; vient de 07:64F4
  650B  dd6efe         LD L,(IX-2)           
  650E  dd66ff         LD H,(IX-1)           
  6511  ddf9           LD SP,IX              
  6513  dde1           POP IX                
  6515  c9             RET                   

L07_6516:      ; vient de 00:32FC
  6516  d7             RST 10                
  6517  eb             EX DE,HL              
  6518  78             LD A,B                
  6519  cd2237         CALL 3722             
  651C  cdd564         CALL 64D5             
  651F  e5             PUSH HL               
  6520  cd1e11         CALL 111E             ; _OP2TOOP1
  6523  d7             RST 10                
  6524  3828           JR C,654E             
  6526  3282d2         LD (D282),A           
  6529  2283d2         LD (D283),HL          
  652C  cd211c         CALL 1C21             ; _GETB_AHL
  652F  32aac0         LD (C0AA),A           ; _OP4
  6532  eb             EX DE,HL              
  6533  78             LD A,B                
  6534  cd1c37         CALL 371C             
  6537  d1             POP DE                
  6538  d5             PUSH DE               
  6539  13             INC DE                
  653A  13             INC DE                
  653B  3e0c           LD A,0C               
  653D  3289c0         LD (C089),A           ; _OP1
  6540  cda21f         CALL 1FA2             
  6543  cd5e3d         CALL 3D5E             
  6546  d1             POP DE                
  6547  cd523d         CALL 3D52             
  654A  47             LD B,A                
  654B  eb             EX DE,HL              
  654C  180a           JR 6558               

L07_654E:      ; vient de 07:6524
  654E  e1             POP HL                
  654F  cd651f         CALL 1F65             ; _CREATESTRNG
  6552  cde218         CALL 18E2             ; _inc_ptr_bde
  6555  cde218         CALL 18E2             ; _inc_ptr_bde
L07_6558:      ; vient de 07:654C
  6558  cd583d         CALL 3D58             
  655B  fdcb13a6       RES 4,(IY+19)         
  655F  cd3c66         CALL 663C             
  6562  d5             PUSH DE               
  6563  cd943d         CALL 3D94             
  6566  f5             PUSH AF               
  6567  e5             PUSH HL               
  6568  78             LD A,B                
  6569  327dc0         LD (C07D),A           
  656C  19             ADD HL,DE             
  656D  4d             LD C,L                
  656E  44             LD B,H                
  656F  e1             POP HL                
  6570  f1             POP AF                
  6571  d1             POP DE                
L07_6572:      ; vient de 07:6584
  6572  b7             OR A                  
  6573  ed42           SBC HL,BC             
  6575  c8             RET Z                 
  6576  09             ADD HL,BC             
  6577  c5             PUSH BC               
  6578  ed4b7cc0       LD BC,(C07C)          
  657C  cd1266         CALL 6612             
  657F  ed437cc0       LD (C07C),BC          
  6583  c1             POP BC                
  6584  18ec           JR 6572               

L07_6586:      ; vient de 00:3302
  6586  cd1611         CALL 1116             ; _OP1TOOP5
  6589  cd0611         CALL 1106             ; _OP2TOOP6
  658C  21012f         LD HL,2F01            
  658F  228ac0         LD (C08A),HL          ; _OP1EXPM
  6592  210200         LD HL,0002            
  6595  cd791f         CALL 1F79             ; _CREATEEQU
  6598  cd6230         CALL 3062             
  659B  b7             OR A                  
  659C  ed52           SBC HL,DE             
  659E  98             SBC A,B               
  659F  e5             PUSH HL               
  65A0  f5             PUSH AF               
  65A1  cdda10         CALL 10DA             ; _OP6TOOP1
  65A4  d7             RST 10                
  65A5  eb             EX DE,HL              
  65A6  78             LD A,B                
  65A7  cd943d         CALL 3D94             
  65AA  47             LD B,A                
  65AB  f1             POP AF                
  65AC  e3             EX (SP),HL            
  65AD  b7             OR A                  
  65AE  ed52           SBC HL,DE             
  65B0  de00           SBC A,00              
  65B2  e1             POP HL                
  65B3  3843           JR C,65F8             
  65B5  78             LD A,B                
  65B6  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  65B9  eb             EX DE,HL              
  65BA  af             XOR A                 
  65BB  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  65BE  cd7b68         CALL 687B             
  65C1  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  65C4  cd643d         CALL 3D64             ; _mm_ldir
  65C7  cdfc35         CALL 35FC             
  65CA  cd382d         CALL 2D38             
  65CD  cda55c         CALL 5CA5             
  65D0  cd7a30         CALL 307A             
  65D3  fdcb1356       BIT 2,(IY+19)         
  65D7  2022           JR NZ,65FB            
  65D9  cde410         CALL 10E4             ; _OP5TOOP1
  65DC  21012f         LD HL,2F01            
  65DF  22b6c0         LD (C0B6),HL          ; _OP5EXPM
  65E2  3e0a           LD A,0A               
  65E4  32b5c0         LD (C0B5),A           ; _OP5
  65E7  cd3b22         CALL 223B             
  65EA  210166         LD HL,6601            
  65ED  cd410f         CALL 0F41             
  65F0  cdbe3d         CALL 3DBE             
  65F3  cd670f         CALL 0F67             
  65F6  180f           JR 6607               

L07_65F8:      ; vient de 07:65B3
  65F8  cd7a30         CALL 307A             
L07_65FB:      ; vient de 07:65D7
  65FB  cd0766         CALL 6607             
  65FE  c3c40e         JP 0EC4               

L07_6601:      ; reprise après une erreur, filet posé en 07:65EA
  6601  cd0766         CALL 6607             
  6604  c3160f         JP 0F16               

L07_6607:      ; vient de 07:65F6, 07:65FB, 07:6601
  6607  21012f         LD HL,2F01            
  660A  228ac0         LD (C08A),HL          ; _OP1EXPM
  660D  d7             RST 10                
  660E  d40520         CALL NC,2005          ; _delvar
  6611  c9             RET                   

L07_6612:      ; vient de 07:657C, 07:67D3
  6612  327dc0         LD (C07D),A           
  6615  cd3863         CALL 6338             
  6618  fe44           CP 44                 
  661A  2009           JR NZ,6625            
  661C  cda867         CALL 67A8             
  661F  cd3c66         CALL 663C             
  6622  c3b962         JP 62B9               

L07_6625:      ; vient de 07:661A
  6625  fe2d           CP 2D                 
  6627  2018           JR NZ,6641            
  6629  cd3c66         CALL 663C             
  662C  cd7f67         CALL 677F             
  662F  cdb962         CALL 62B9             
  6632  cd7f67         CALL 677F             
L07_6635:      ; 6 références
  6635  3a7dc0         LD A,(C07D)           
  6638  c9             RET                   

L07_6639:      ; vient de 07:6665, 07:66B0
  6639  3a7dc0         LD A,(C07D)           
L07_663C:      ; met à 0 le bit 1 de (IY+19h) ; 12 références
  663C  fdcb138e       RES 1,(IY+19)         
  6640  c9             RET                   

L07_6641:      ; vient de 07:6627
  6641  fe3b           CP 3B                 
  6643  3022           JR NC,6667            
  6645  fe33           CP 33                 
  6647  381e           JR C,6667             
  6649  d632           SUB 32                
  664B  f5             PUSH AF               
  664C  cda867         CALL 67A8             
  664F  cda863         CALL 63A8             
  6652  f1             POP AF                
  6653  cd9366         CALL 6693             
  6656  fdcb1366       BIT 4,(IY+19)         
  665A  28d9           JR Z,6635             
  665C  3e05           LD A,05               
  665E  cd8167         CALL 6781             
  6661  fdcb13a6       RES 4,(IY+19)         
  6665  18d2           JR 6639               

L07_6667:      ; vient de 07:6643, 07:6647
  6667  fe3d           CP 3D                 
  6669  2013           JR NZ,667E            
  666B  cda867         CALL 67A8             
  666E  cda863         CALL 63A8             
  6671  cd3863         CALL 6338             
  6674  e5             PUSH HL               
  6675  cd9b67         CALL 679B             
  6678  cda062         CALL 62A0             
  667B  e1             POP HL                
  667C  18b7           JR 6635               

L07_667E:      ; vient de 07:6669
  667E  fe3b           CP 3B                 
  6680  2808           JR Z,668A             
  6682  fe32           CP 32                 
  6684  2804           JR Z,668A             
  6686  fe3c           CP 3C                 
  6688  2016           JR NZ,66A0            
L07_668A:      ; vient de 07:6680, 07:6684
  668A  cda867         CALL 67A8             
  668D  cda863         CALL 63A8             
L07_6690:      ; vient de 07:66DD
  6690  cd3863         CALL 6338             
L07_6693:      ; vient de 07:6653, 07:669C
  6693  f5             PUSH AF               
  6694  cd3863         CALL 6338             
  6697  cd8167         CALL 6781             
  669A  f1             POP AF                
  669B  3d             DEC A                 
  669C  20f5           JR NZ,6693            
  669E  1895           JR 6635               

L07_66A0:      ; vient de 07:6688
  66A0  feff           CP FF                 
  66A2  cab962         JP Z,62B9             
  66A5  fe3e           CP 3E                 
  66A7  2009           JR NZ,66B2            
  66A9  fdcb13e6       SET 4,(IY+19)         
  66AD  cdad67         CALL 67AD             
  66B0  1887           JR 6639               

L07_66B2:      ; vient de 07:66A7
  66B2  fe8e           CP 8E                 
  66B4  2035           JR NZ,66EB            
  66B6  cd2f63         CALL 632F             
  66B9  fe32           CP 32                 
  66BB  3e8e           LD A,8E               
  66BD  202c           JR NZ,66EB            
  66BF  cd4963         CALL 6349             
  66C2  cd4963         CALL 6349             
  66C5  f5             PUSH AF               
  66C6  e5             PUSH HL               
  66C7  cd211c         CALL 1C21             ; _GETB_AHL
  66CA  3227ce         LD (CE27),A           
  66CD  e1             POP HL                
  66CE  f1             POP AF                
  66CF  cdce18         CALL 18CE             ; _inc_ptr_ahl
  66D2  327dc0         LD (C07D),A           
  66D5  3a27ce         LD A,(CE27)           
  66D8  cb4f           BIT 1,A               
  66DA  c4ad67         CALL NZ,67AD          
  66DD  cd9066         CALL 6690             
  66E0  3a27ce         LD A,(CE27)           
  66E3  cb47           BIT 0,A               
  66E5  c4ad67         CALL NZ,67AD          
  66E8  c33566         JP 6635               

L07_66EB:      ; vient de 07:66B4, 07:66BD
  66EB  f5             PUSH AF               
  66EC  f5             PUSH AF               
  66ED  e5             PUSH HL               
  66EE  e5             PUSH HL               
  66EF  3a7dc0         LD A,(C07D)           
  66F2  cd211c         CALL 1C21             ; _GETB_AHL
  66F5  32d3d2         LD (D2D3),A           
  66F8  3a7dc0         LD A,(C07D)           
  66FB  e1             POP HL                
  66FC  cdce18         CALL 18CE             ; _inc_ptr_ahl
  66FF  cd211c         CALL 1C21             ; _GETB_AHL
  6702  32d4d2         LD (D2D4),A           
  6705  e1             POP HL                
  6706  f1             POP AF                
  6707  cde462         CALL 62E4             
  670A  f5             PUSH AF               
  670B  dca867         CALL C,67A8           
  670E  f1             POP AF                
  670F  cd3c66         CALL 663C             
  6712  fca863         CALL M,63A8           
  6715  f1             POP AF                
  6716  fe8e           CP 8E                 
  6718  280e           JR Z,6728             
  671A  e5             PUSH HL               
  671B  c5             PUSH BC               
  671C  6f             LD L,A                
  671D  2600           LD H,00               
  671F  29             ADD HL,HL             
  6720  017f69         LD BC,697F            
  6723  09             ADD HL,BC             
  6724  c1             POP BC                
  6725  f5             PUSH AF               
  6726  1817           JR 673F               

L07_6728:      ; rend l'adresse du nom du jeton 8Eh xx ; vient de 07:6718
  6728  e5             PUSH HL               
  6729  c5             PUSH BC               
  672A  3ad3d2         LD A,(D2D3)           
  672D  fe33           CP 33                 
  672F  3802           JR C,6733             
  6731  3e33           LD A,33               
L07_6733:      ; vient de 07:672F
  6733  01c972         LD BC,72C9            
  6736  6f             LD L,A                
  6737  2600           LD H,00               
  6739  29             ADD HL,HL             
  673A  09             ADD HL,BC             
  673B  c1             POP BC                
  673C  3e8e           LD A,8E               
  673E  f5             PUSH AF               
L07_673F:      ; vient de 07:6726
  673F  cd3300         CALL 0033             
  6742  cda062         CALL 62A0             
  6745  f1             POP AF                
  6746  e1             POP HL                
  6747  fe8e           CP 8E                 
  6749  200f           JR NZ,675A            
  674B  cd3863         CALL 6338             
  674E  fe27           CP 27                 
  6750  2006           JR NZ,6758            
  6752  cdb962         CALL 62B9             
  6755  c33566         JP 6635               

L07_6758:      ; vient de 07:6750
  6758  3e8e           LD A,8E               
L07_675A:      ; vient de 07:6749
  675A  fee1           CP E1                 
  675C  2008           JR NZ,6766            
  675E  cd3863         CALL 6338             
  6761  cd3863         CALL 6338             
  6764  1805           JR 676B               

L07_6766:      ; vient de 07:675C
  6766  fee0           CP E0                 
  6768  c23566         JP NZ,6635            
L07_676B:      ; vient de 07:6764
  676B  3a7dc0         LD A,(C07D)           
  676E  e5             PUSH HL               
  676F  cd211c         CALL 1C21             ; _GETB_AHL
  6772  3c             INC A                 
  6773  e1             POP HL                
  6774  3a7dc0         LD A,(C07D)           
  6777  2003           JR NZ,677C            
  6779  cdce18         CALL 18CE             ; _inc_ptr_ahl
L07_677C:      ; vient de 07:6777
  677C  c3bc62         JP 62BC               

L07_677F:      ; vient de 07:662C, 07:6632
  677F  3e22           LD A,22               
L07_6781:      ; vient de 07:665E, 07:6697, 07:67AF
  6781  d5             PUSH DE               
  6782  f5             PUSH AF               
  6783  eb             EX DE,HL              
  6784  78             LD A,B                
  6785  cd8018         CALL 1880             ; _load_ram_ahl
  6788  f1             POP AF                
  6789  77             LD (HL),A             
  678A  eb             EX DE,HL              
  678B  d1             POP DE                
  678C  cde218         CALL 18E2             ; _inc_ptr_bde
  678F  c9             RET                   

L07_6790:      ; vient de 00:30E6
  6790  cd9b67         CALL 679B             
  6793  0600           LD B,00               
  6795  1124c3         LD DE,C324            
  6798  c3b824         JP 24B8               

L07_679B:      ; rend l'adresse du nom de la variable intégrée A ; vient de 07:6675, 07:6790
  679B  c5             PUSH BC               
  679C  6f             LD L,A                
  679D  2600           LD H,00               
  679F  29             ADD HL,HL             
  67A0  013675         LD BC,7536            
  67A3  09             ADD HL,BC             
  67A4  c1             POP BC                
  67A5  c33300         JP 0033               

L07_67A8:      ; écrit l'espace due (bit 1 de (IY+19)) avant un jeton dont la classe a le bit 7 ; vient de 07:661C, 07:664C, 07:666B, 07:668A, 07:670B
  67A8  fdcb134e       BIT 1,(IY+19)         
  67AC  c8             RET Z                 
L07_67AD:      ; vient de 07:66AD, 07:66DA, 07:66E5
  67AD  3e20           LD A,20               
  67AF  cd8167         CALL 6781             
  67B2  c33c66         JP 663C               

L07_67B5:      ; convertit des jetons en texte dans le tampon d'édition ; vient de 00:30DA, 07:5B57
  67B5  cd9764         CALL 6497             
  67B8  fdcb13a6       RES 4,(IY+19)         
  67BC  cd3c66         CALL 663C             
  67BF  cd6d68         CALL 686D             
L07_67C2:      ; vient de 07:67E0
  67C2  ed5b63d0       LD DE,(D063)          
  67C6  cd0701         CALL 0107             
  67C9  2817           JR Z,67E2             
  67CB  ed4b5bd0       LD BC,(D05B)          
  67CF  ed5b5dd0       LD DE,(D05D)          
  67D3  cd1266         CALL 6612             
  67D6  ed535dd0       LD (D05D),DE          
  67DA  f5             PUSH AF               
  67DB  78             LD A,B                
  67DC  325cd0         LD (D05C),A           
  67DF  f1             POP AF                
  67E0  18e0           JR 67C2               

L07_67E2:      ; range A et HL, trois octets, en D05Fh ; vient de 00:2B9A, 07:5D6F, 07:5FC1, 07:5FFD, 07:67C9
  67E2  325fd0         LD (D05F),A           
  67E5  2260d0         LD (D060),HL          
  67E8  c9             RET                   

L07_67E9:      ; vient de 00:3110
  67E9  f5             PUSH AF               
  67EA  c5             PUSH BC               
  67EB  e5             PUSH HL               
  67EC  d5             PUSH DE               
  67ED  219dd2         LD HL,D29D            
  67F0  cd8417         CALL 1784             
  67F3  2159d0         LD HL,D059            
  67F6  cd9917         CALL 1799             
  67F9  215cd0         LD HL,D05C            
  67FC  cd9917         CALL 1799             
  67FF  219ad2         LD HL,D29A            
  6802  cd8a17         CALL 178A             
  6805  b7             OR A                  
  6806  ed52           SBC HL,DE             
  6808  98             SBC A,B               
  6809  0600           LD B,00               
  680B  16ff           LD D,FF               
  680D  1e9c           LD E,9C               
  680F  cd261c         CALL 1C26             
  6812  380b           JR C,681F             
  6814  219dd2         LD HL,D29D            
  6817  cd8a17         CALL 178A             
  681A  19             ADD HL,DE             
  681B  88             ADC A,B               
  681C  c32568         JP 6825               

L07_681F:      ; vient de 07:6812
  681F  219ad2         LD HL,D29A            
  6822  cd8a17         CALL 178A             
L07_6825:      ; vient de 07:681C
  6825  47             LD B,A                
  6826  54             LD D,H                
  6827  5d             LD E,L                
  6828  215fd0         LD HL,D05F            
  682B  cd9917         CALL 1799             
  682E  2162d0         LD HL,D062            
  6831  cd9917         CALL 1799             
  6834  d1             POP DE                
  6835  e1             POP HL                
  6836  c1             POP BC                
  6837  f1             POP AF                
  6838  c9             RET                   

L07_6839:      ; convertit en jetons une variable rangée en texte (programme commençant par 00h, équation) ; vient de 00:3134
  6839  eb             EX DE,HL              
  683A  78             LD A,B                
  683B  cd943d         CALL 3D94             
  683E  47             LD B,A                
  683F  7a             LD A,D                
  6840  b3             OR E                  
  6841  c8             RET Z                 
  6842  cdd10f         CALL 0FD1             
  6845  fe12           CP 12                 
  6847  2006           JR NZ,684F            
  6849  78             LD A,B                
  684A  cd211c         CALL 1C21             ; _GETB_AHL
  684D  b7             OR A                  
  684E  c0             RET NZ                
L07_684F:      ; vient de 07:6847
  684F  cdaa10         CALL 10AA             ; _OP1TOOP3
  6852  cdd430         CALL 30D4             
  6855  cdd10f         CALL 0FD1             
  6858  fe12           CP 12                 
  685A  ccaa30         CALL Z,30AA           
  685D  cda55c         CALL 5CA5             
  6860  cd7a30         CALL 307A             
  6863  fdcb1356       BIT 2,(IY+19)         
  6867  c2c40e         JP NZ,0EC4            
  686A  c3e910         JP 10E9               ; _OP3TOOP1

L07_686D:      ; rend dans A et HL les trois octets rangés en D05Fh ; 7 références
  686D  3a5fd0         LD A,(D05F)           
  6870  2a60d0         LD HL,(D060)          
  6873  c9             RET                   

L07_6874:      ; rend dans A et HL les trois octets rangés en D062h ; vient de 07:5CB3, 07:5CBB, 07:5F9B, 07:5FB8
  6874  3a62d0         LD A,(D062)           
  6877  2a63d0         LD HL,(D063)          
  687A  c9             RET                   

L07_687B:      ; rend dans A et HL les trois octets rangés en D05Ch ; vient de 07:5E3D, 07:5E75, 07:5F09, 07:5F22, 07:65BE
  687B  3a5cd0         LD A,(D05C)           
  687E  2a5dd0         LD HL,(D05D)          
  6881  c9             RET                   

; Classe de chaque jeton d'un octet (indice = code du jeton, 01h à FFh)
  6882  db 44h,44h,44h,44h,44h,44h,44h,44h,44h,45h,01h,01h,01h,01h,01h,01h
  6892  db 01h,C5h,C3h,C3h,C3h,C5h,C3h,C3h,C5h,C4h,C5h,C5h,C3h,C3h,C3h,C6h
  68A2  db C5h,C5h,C5h,C3h,C5h,C5h,C3h,C4h,C4h,C4h,C4h,C4h,00h,01h,01h,04h
  68B2  db 05h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,02h,01h,05h
  68C2  db C4h,01h,C5h,00h,01h,01h,01h,01h,01h,01h,01h,C4h,86h,86h,86h,02h
  68D2  db 01h,01h,01h,01h,01h,C6h,C6h,C6h,C3h,C3h,C5h,84h,C5h,C4h,C7h,01h
  68E2  db 01h,C4h,C5h,C3h,C5h,C3h,C3h,C3h,C3h,C5h,C6h,C6h,C6h,01h,01h,01h
  68F2  db 01h,C4h,C6h,C7h,C6h,C7h,C8h,C8h,C7h,C6h,C7h,C6h,C7h,C7h,C8h,05h
  6902  db 05h,C5h,C5h,C4h,C5h,C4h,C3h,C4h,C4h,C4h,C5h,C5h,C4h,C7h,86h,85h
  6912  db 86h,86h,86h,86h,86h,C4h,85h,C4h,C5h,C5h,C5h,C5h,C4h,C5h,86h,01h
  6922  db 01h,84h,86h,86h,84h,83h,82h,84h,02h,84h,85h,84h,85h,84h,85h,85h
  6932  db 86h,85h,86h,85h,86h,85h,84h,86h,86h,85h,86h,86h,84h,85h,84h,85h
  6942  db 84h,85h,86h,86h,86h,86h,86h,85h,85h,85h,86h,84h,85h,85h,86h,86h
  6952  db 86h,86h,85h,85h,86h,86h,85h,83h,C4h,C4h,86h,87h,C3h,C3h,C6h,84h
  6962  db 85h,86h,C4h,83h,83h,86h,87h,86h,85h,C5h,C5h,C5h,C5h,C5h,C4h,01h
  6972  db 02h,C6h,87h,85h,85h,84h,85h,C5h,85h,87h,88h,86h,86h,C2h,00h

; Adresse du nom de chaque jeton d'un octet (indice = code du jeton, 01h à FFh)
  6981  dw 6CE7h        ; 01h ►Rec
  6983  dw 6CECh        ; 02h ►Pol
  6985  dw 6CF1h        ; 03h ►Cyl
  6987  dw 6CF6h        ; 04h ►Sph
  6989  dw 6CFBh        ; 05h ►DMS
  698B  dw 6D00h        ; 06h ►Bin
  698D  dw 6D05h        ; 07h ►Hex
  698F  dw 6D0Ah        ; 08h ►Oct
  6991  dw 6D0Fh        ; 09h ►Dec
  6993  dw 6D14h        ; 0Ah ►Frac
  6995  dw 6D1Ah        ; 0Bh →
  6997  dw 6D1Ch        ; 0Ch [
  6999  dw 6D1Eh        ; 0Dh ]
  699B  dw 6D20h        ; 0Eh {
  699D  dw 6D22h        ; 0Fh }
  699F  dw 6D24h        ; 10h (
  69A1  dw 6D26h        ; 11h )
  69A3  dw 6D28h        ; 12h round
  69A5  dw 6D2Fh        ; 13h max
  69A7  dw 6D34h        ; 14h min
  69A9  dw 6D39h        ; 15h mod
  69AB  dw 6D3Eh        ; 16h cross
  69AD  dw 6D45h        ; 17h dot
  69AF  dw 6D4Ah        ; 18h aug
  69B1  dw 6D4Fh        ; 19h rSwap
  69B3  dw 6D56h        ; 1Ah rAdd
  69B5  dw 6D5Ch        ; 1Bh multR
  69B7  dw 6D63h        ; 1Ch mRAdd
  69B9  dw 6D6Ah        ; 1Dh sub
  69BB  dw 6D6Fh        ; 1Eh lcm
  69BD  dw 6D74h        ; 1Fh gcd
  69BF  dw 6D79h        ; 20h simult
  69C1  dw 6D81h        ; 21h inter
  69C3  dw 6D88h        ; 22h pEval
  69C5  dw 6D8Fh        ; 23h randM
  69C7  dw 6D96h        ; 24h seq
  69C9  dw 6D9Bh        ; 25h evalF
  69CB  dw 6DA2h        ; 26h fnInt
  69CD  dw 6DA9h        ; 27h arc
  69CF  dw 6DAEh        ; 28h fMin
  69D1  dw 6DB4h        ; 29h fMax
  69D3  dw 6DBAh        ; 2Ah der1
  69D5  dw 6DC0h        ; 2Bh der2
  69D7  dw 6DC6h        ; 2Ch nDer
  69D9  dw 0000h        ; 2Dh aucun
  69DB  dw 6DCCh        ; 2Eh ∠
  69DD  dw 6DCEh        ; 2Fh ,
  69DF  dw 6DD0h        ; 30h  or 
  69E1  dw 6DD6h        ; 31h  xor 
  69E3  dw 0000h        ; 32h aucun
  69E5  dw 0000h        ; 33h aucun
  69E7  dw 0000h        ; 34h aucun
  69E9  dw 0000h        ; 35h aucun
  69EB  dw 0000h        ; 36h aucun
  69ED  dw 0000h        ; 37h aucun
  69EF  dw 0000h        ; 38h aucun
  69F1  dw 0000h        ; 39h aucun
  69F3  dw 0000h        ; 3Ah aucun
  69F5  dw 0000h        ; 3Bh aucun
  69F7  dw 0000h        ; 3Ch aucun
  69F9  dw 0000h        ; 3Dh aucun
  69FB  dw 6DDDh        ; 3Eh ►
  69FD  dw 6DDFh        ; 3Fh =
  69FF  dw 6DE1h        ; 40h  and 
  6A01  dw 6DE8h        ; 41h rand
  6A03  dw 6DEEh        ; 42h π
  6A05  dw 6DF0h        ; 43h getKy
  6A07  dw 0000h        ; 44h aucun
  6A09  dw 6DF7h        ; 45h %
  6A0B  dw 6DF9h        ; 46h !
  6A0D  dw 6DFBh        ; 47h ʳ
  6A0F  dw 6DFDh        ; 48h °
  6A11  dw 6DFFh        ; 49h ⁻¹
  6A13  dw 6E01h        ; 4Ah ²
  6A15  dw 6E03h        ; 4Bh ᵀ
  6A17  dw 6E05h        ; 4Ch Menu
  6A19  dw 6E0Bh        ; 4Dh P2Reg 
  6A1B  dw 6E13h        ; 4Eh P3Reg 
  6A1D  dw 6E1Bh        ; 4Fh P4Reg 
  6A1F  dw 6E23h        ; 50h ==
  6A21  dw 6E26h        ; 51h <
  6A23  dw 6E28h        ; 52h >
  6A25  dw 6E2Ah        ; 53h ≤
  6A27  dw 6E2Ch        ; 54h ≥
  6A29  dw 6E2Eh        ; 55h ≠
  6A2B  dw 6E30h        ; 56h Radian
  6A2D  dw 6E38h        ; 57h Degree
  6A2F  dw 6E40h        ; 58h Normal
  6A31  dw 6E48h        ; 59h Sci
  6A33  dw 6E4Dh        ; 5Ah Eng
  6A35  dw 6E52h        ; 5Bh Float
  6A37  dw 6E59h        ; 5Ch Fix 
  6A39  dw 6E5Fh        ; 5Dh RectV
  6A3B  dw 6E66h        ; 5Eh CylV
  6A3D  dw 6E6Ch        ; 5Fh SphereV
  6A3F  dw 6E75h        ; 60h +
  6A41  dw 6E77h        ; 61h -
  6A43  dw 6E79h        ; 62h Func
  6A45  dw 6E7Fh        ; 63h Param
  6A47  dw 6E86h        ; 64h Pol
  6A49  dw 6E8Bh        ; 65h DifEq
  6A4B  dw 6E92h        ; 66h Bin
  6A4D  dw 6E97h        ; 67h Oct
  6A4F  dw 6E9Ch        ; 68h Dec
  6A51  dw 6EA1h        ; 69h Hex
  6A53  dw 6EA6h        ; 6Ah RectC
  6A55  dw 6EADh        ; 6Bh PolarC
  6A57  dw 6EB5h        ; 6Ch dxDer1
  6A59  dw 6EBDh        ; 6Dh dxNDer
  6A5B  dw 6EC5h        ; 6Eh :
  6A5D  dw 6EC7h        ; 6Fh ↵
  6A5F  dw 6EC9h        ; 70h *
  6A61  dw 6ECBh        ; 71h /
  6A63  dw 6ECDh        ; 72h SeqG
  6A65  dw 6ED3h        ; 73h SimulG
  6A67  dw 6EDBh        ; 74h PolarGC
  6A69  dw 6EE4h        ; 75h RectGC
  6A6B  dw 6EECh        ; 76h CoordOn
  6A6D  dw 6EF5h        ; 77h CoordOff
  6A6F  dw 6EFFh        ; 78h DrawLine
  6A71  dw 6F09h        ; 79h DrawDot
  6A73  dw 6F12h        ; 7Ah AxesOn
  6A75  dw 6F1Ah        ; 7Bh AxesOff
  6A77  dw 6F23h        ; 7Ch GridOn
  6A79  dw 6F2Bh        ; 7Dh GridOff
  6A7B  dw 6F34h        ; 7Eh LabelOn
  6A7D  dw 6F3Dh        ; 7Fh LabelOff
  6A7F  dw 6F47h        ; 80h  nPr 
  6A81  dw 6F4Eh        ; 81h  nCr 
  6A83  dw 6F55h        ; 82h Trace
  6A85  dw 6F5Ch        ; 83h ClDrw
  6A87  dw 6F63h        ; 84h ZStd
  6A89  dw 6F69h        ; 85h ZTrig
  6A8B  dw 6F70h        ; 86h ZFit
  6A8D  dw 6F76h        ; 87h ZIn
  6A8F  dw 6F7Bh        ; 88h ZOut
  6A91  dw 6F81h        ; 89h ZSqr
  6A93  dw 6F87h        ; 8Ah ZInt
  6A95  dw 6F8Dh        ; 8Bh ZPrev
  6A97  dw 6F94h        ; 8Ch ZDecm
  6A99  dw 6F9Bh        ; 8Dh ZRcl
  6A9B  dw 0000h        ; 8Eh aucun
  6A9D  dw 6FA1h        ; 8Fh DrawF 
  6A9F  dw 6FA9h        ; 90h FnOn 
  6AA1  dw 6FB0h        ; 91h FnOff 
  6AA3  dw 6FB8h        ; 92h StPic 
  6AA5  dw 6FC0h        ; 93h RcPic 
  6AA7  dw 6FC8h        ; 94h StGDB 
  6AA9  dw 6FD0h        ; 95h RcGDB 
  6AAB  dw 6FD8h        ; 96h Line
  6AAD  dw 6FDEh        ; 97h Vert 
  6AAF  dw 6FE5h        ; 98h PtOn
  6AB1  dw 6FEBh        ; 99h PtOff
  6AB3  dw 6FF2h        ; 9Ah PtChg
  6AB5  dw 6FF9h        ; 9Bh Shade
  6AB7  dw 7000h        ; 9Ch Circl
  6AB9  dw 7007h        ; 9Dh Axes
  6ABB  dw 700Dh        ; 9Eh TanLn
  6ABD  dw 7014h        ; 9Fh DrInv 
  6ABF  dw 701Ch        ; A0h √
  6AC1  dw 701Eh        ; A1h ⁻
  6AC3  dw 7020h        ; A2h abs 
  6AC5  dw 7026h        ; A3h iPart 
  6AC7  dw 702Eh        ; A4h fPart 
  6AC9  dw 7036h        ; A5h int 
  6ACB  dw 703Ch        ; A6h ln 
  6ACD  dw 7041h        ; A7h e^
  6ACF  dw 7044h        ; A8h log 
  6AD1  dw 704Ah        ; A9h ₁₀^
  6AD3  dw 704Dh        ; AAh sin 
  6AD5  dw 7053h        ; ABh sin⁻¹ 
  6AD7  dw 7059h        ; ACh cos 
  6AD9  dw 705Fh        ; ADh cos⁻¹ 
  6ADB  dw 7065h        ; AEh tan 
  6ADD  dw 706Bh        ; AFh tan⁻¹ 
  6ADF  dw 7071h        ; B0h sinh 
  6AE1  dw 7078h        ; B1h sinh⁻¹ 
  6AE3  dw 707Fh        ; B2h cosh 
  6AE5  dw 7086h        ; B3h cosh⁻¹ 
  6AE7  dw 708Dh        ; B4h tanh 
  6AE9  dw 7094h        ; B5h tanh⁻¹ 
  6AEB  dw 709Bh        ; B6h sign 
  6AED  dw 70A2h        ; B7h det 
  6AEF  dw 70A8h        ; B8h ident 
  6AF1  dw 70B0h        ; B9h unitV 
  6AF3  dw 70B8h        ; BAh norm 
  6AF5  dw 70BFh        ; BBh rnorm 
  6AF7  dw 70C7h        ; BCh cnorm 
  6AF9  dw 70CFh        ; BDh ref 
  6AFB  dw 70D5h        ; BEh rref 
  6AFD  dw 70DCh        ; BFh dim 
  6AFF  dw 70E2h        ; C0h dimL 
  6B01  dw 70E9h        ; C1h sum 
  6B03  dw 70EFh        ; C2h prod 
  6B05  dw 70F6h        ; C3h sortA 
  6B07  dw 70FEh        ; C4h sortD 
  6B09  dw 7106h        ; C5h li►vc 
  6B0B  dw 710Dh        ; C6h vc►li 
  6B0D  dw 7114h        ; C7h lngth 
  6B0F  dw 711Ch        ; C8h conj 
  6B11  dw 7123h        ; C9h real 
  6B13  dw 712Ah        ; CAh imag 
  6B15  dw 7131h        ; CBh angle 
  6B17  dw 7139h        ; CCh not 
  6B19  dw 713Fh        ; CDh rotR 
  6B1B  dw 7146h        ; CEh rotL 
  6B1D  dw 714Dh        ; CFh shftR 
  6B1F  dw 7155h        ; D0h shftL 
  6B21  dw 715Dh        ; D1h eigVl 
  6B23  dw 7165h        ; D2h eigVc 
  6B25  dw 716Dh        ; D3h cond 
  6B27  dw 7174h        ; D4h poly 
  6B29  dw 717Bh        ; D5h fcstx 
  6B2B  dw 7183h        ; D6h fcsty 
  6B2D  dw 718Bh        ; D7h eval 
  6B2F  dw 7192h        ; D8h If 
  6B31  dw 7197h        ; D9h Then
  6B33  dw 719Dh        ; DAh Else
  6B35  dw 71A3h        ; DBh While 
  6B37  dw 71ABh        ; DCh Repeat 
  6B39  dw 71B4h        ; DDh For
  6B3B  dw 71B9h        ; DEh End
  6B3D  dw 71BEh        ; DFh Return
  6B3F  dw 71C6h        ; E0h Lbl 
  6B41  dw 71CCh        ; E1h Goto 
  6B43  dw 71D3h        ; E2h Pause 
  6B45  dw 71DBh        ; E3h Stop
  6B47  dw 71E1h        ; E4h IS>
  6B49  dw 71E5h        ; E5h DS<
  6B4B  dw 71E9h        ; E6h Input 
  6B4D  dw 71F1h        ; E7h Prompt 
  6B4F  dw 71FAh        ; E8h InpSt 
  6B51  dw 7202h        ; E9h Disp 
  6B53  dw 7209h        ; EAh DispG
  6B55  dw 7210h        ; EBh Outpt
  6B57  dw 7217h        ; ECh ClLCD
  6B59  dw 721Eh        ; EDh Eq►St
  6B5B  dw 7224h        ; EEh St►Eq
  6B5D  dw 722Ah        ; EFh Fill
  6B5F  dw 7230h        ; F0h ^
  6B61  dw 7232h        ; F1h ˣ√
  6B63  dw 7235h        ; F2h Solver
  6B65  dw 723Dh        ; F3h OneVar 
  6B67  dw 7246h        ; F4h LinR 
  6B69  dw 724Dh        ; F5h ExpR 
  6B6B  dw 7254h        ; F6h LnR 
  6B6D  dw 725Ah        ; F7h PwrR 
  6B6F  dw 7261h        ; F8h ShwSt
  6B71  dw 7268h        ; F9h Hist 
  6B73  dw 726Fh        ; FAh xyline 
  6B75  dw 7278h        ; FBh Scatter 
  6B77  dw 7282h        ; FCh Sortx 
  6B79  dw 728Ah        ; FDh Sorty 
  6B7B  dw 7292h        ; FEh LU
  6B7D  dw 0000h        ; FFh aucun

; Index alphabétique des noms de jetons d'un octet (180 adresses, recherche par dichotomie)
  6B7F  dw 7020h        ; abs 
  6B81  dw 6DE1h        ;  and 
  6B83  dw 7131h        ; angle 
  6B85  dw 6DA9h        ; arc
  6B87  dw 6D4Ah        ; aug
  6B89  dw 7007h        ; Axes
  6B8B  dw 6F1Ah        ; AxesOff
  6B8D  dw 6F12h        ; AxesOn
  6B8F  dw 6E92h        ; Bin
  6B91  dw 7000h        ; Circl
  6B93  dw 6F5Ch        ; ClDrw
  6B95  dw 7217h        ; ClLCD
  6B97  dw 70C7h        ; cnorm 
  6B99  dw 716Dh        ; cond 
  6B9B  dw 711Ch        ; conj 
  6B9D  dw 6EF5h        ; CoordOff
  6B9F  dw 6EECh        ; CoordOn
  6BA1  dw 7059h        ; cos 
  6BA3  dw 707Fh        ; cosh 
  6BA5  dw 6D3Eh        ; cross
  6BA7  dw 6E66h        ; CylV
  6BA9  dw 6E9Ch        ; Dec
  6BAB  dw 6E38h        ; Degree
  6BAD  dw 6DBAh        ; der1
  6BAF  dw 6DC0h        ; der2
  6BB1  dw 70A2h        ; det 
  6BB3  dw 6E8Bh        ; DifEq
  6BB5  dw 70DCh        ; dim 
  6BB7  dw 70E2h        ; dimL 
  6BB9  dw 7202h        ; Disp 
  6BBB  dw 7209h        ; DispG
  6BBD  dw 6D45h        ; dot
  6BBF  dw 6F09h        ; DrawDot
  6BC1  dw 6FA1h        ; DrawF 
  6BC3  dw 6EFFh        ; DrawLine
  6BC5  dw 7014h        ; DrInv 
  6BC7  dw 6EB5h        ; dxDer1
  6BC9  dw 6EBDh        ; dxNDer
  6BCB  dw 7165h        ; eigVc 
  6BCD  dw 715Dh        ; eigVl 
  6BCF  dw 719Dh        ; Else
  6BD1  dw 71B9h        ; End
  6BD3  dw 6E4Dh        ; Eng
  6BD5  dw 718Bh        ; eval 
  6BD7  dw 6D9Bh        ; evalF
  6BD9  dw 724Dh        ; ExpR 
  6BDB  dw 717Bh        ; fcstx 
  6BDD  dw 7183h        ; fcsty 
  6BDF  dw 722Ah        ; Fill
  6BE1  dw 6E59h        ; Fix 
  6BE3  dw 6E52h        ; Float
  6BE5  dw 6DB4h        ; fMax
  6BE7  dw 6DAEh        ; fMin
  6BE9  dw 6DA2h        ; fnInt
  6BEB  dw 6FB0h        ; FnOff 
  6BED  dw 6FA9h        ; FnOn 
  6BEF  dw 71B4h        ; For
  6BF1  dw 702Eh        ; fPart 
  6BF3  dw 6E79h        ; Func
  6BF5  dw 6D74h        ; gcd
  6BF7  dw 6DF0h        ; getKy
  6BF9  dw 71CCh        ; Goto 
  6BFB  dw 6F2Bh        ; GridOff
  6BFD  dw 6F23h        ; GridOn
  6BFF  dw 6EA1h        ; Hex
  6C01  dw 7268h        ; Hist 
  6C03  dw 70A8h        ; ident 
  6C05  dw 7192h        ; If 
  6C07  dw 712Ah        ; imag 
  6C09  dw 71FAh        ; InpSt 
  6C0B  dw 71E9h        ; Input 
  6C0D  dw 7036h        ; int 
  6C0F  dw 6D81h        ; inter
  6C11  dw 7026h        ; iPart 
  6C13  dw 6F3Dh        ; LabelOff
  6C15  dw 6F34h        ; LabelOn
  6C17  dw 71C6h        ; Lbl 
  6C19  dw 6D6Fh        ; lcm
  6C1B  dw 6FD8h        ; Line
  6C1D  dw 7246h        ; LinR 
  6C1F  dw 703Ch        ; ln 
  6C21  dw 7114h        ; lngth 
  6C23  dw 7254h        ; LnR 
  6C25  dw 7044h        ; log 
  6C27  dw 7292h        ; LU
  6C29  dw 6D2Fh        ; max
  6C2B  dw 6E05h        ; Menu
  6C2D  dw 6D34h        ; min
  6C2F  dw 6D39h        ; mod
  6C31  dw 6D63h        ; mRAdd
  6C33  dw 6D5Ch        ; multR
  6C35  dw 6F4Eh        ;  nCr 
  6C37  dw 6DC6h        ; nDer
  6C39  dw 70B8h        ; norm 
  6C3B  dw 6E40h        ; Normal
  6C3D  dw 7139h        ; not 
  6C3F  dw 6F47h        ;  nPr 
  6C41  dw 6E97h        ; Oct
  6C43  dw 723Dh        ; OneVar 
  6C45  dw 6DD0h        ;  or 
  6C47  dw 7210h        ; Outpt
  6C49  dw 6E0Bh        ; P2Reg 
  6C4B  dw 6E13h        ; P3Reg 
  6C4D  dw 6E1Bh        ; P4Reg 
  6C4F  dw 6E7Fh        ; Param
  6C51  dw 71D3h        ; Pause 
  6C53  dw 6D88h        ; pEval
  6C55  dw 6E86h        ; Pol
  6C57  dw 6EADh        ; PolarC
  6C59  dw 6EDBh        ; PolarGC
  6C5B  dw 7174h        ; poly 
  6C5D  dw 70EFh        ; prod 
  6C5F  dw 71F1h        ; Prompt 
  6C61  dw 6FF2h        ; PtChg
  6C63  dw 6FEBh        ; PtOff
  6C65  dw 6FE5h        ; PtOn
  6C67  dw 725Ah        ; PwrR 
  6C69  dw 6D56h        ; rAdd
  6C6B  dw 6E30h        ; Radian
  6C6D  dw 6DE8h        ; rand
  6C6F  dw 6D8Fh        ; randM
  6C71  dw 6FD0h        ; RcGDB 
  6C73  dw 6FC0h        ; RcPic 
  6C75  dw 7123h        ; real 
  6C77  dw 6EA6h        ; RectC
  6C79  dw 6EE4h        ; RectGC
  6C7B  dw 6E5Fh        ; RectV
  6C7D  dw 70CFh        ; ref 
  6C7F  dw 71ABh        ; Repeat 
  6C81  dw 71BEh        ; Return
  6C83  dw 70BFh        ; rnorm 
  6C85  dw 7146h        ; rotL 
  6C87  dw 713Fh        ; rotR 
  6C89  dw 6D28h        ; round
  6C8B  dw 70D5h        ; rref 
  6C8D  dw 6D4Fh        ; rSwap
  6C8F  dw 7278h        ; Scatter 
  6C91  dw 6E48h        ; Sci
  6C93  dw 6D96h        ; seq
  6C95  dw 6ECDh        ; SeqG
  6C97  dw 6FF9h        ; Shade
  6C99  dw 7155h        ; shftL 
  6C9B  dw 714Dh        ; shftR 
  6C9D  dw 7261h        ; ShwSt
  6C9F  dw 709Bh        ; sign 
  6CA1  dw 6ED3h        ; SimulG
  6CA3  dw 6D79h        ; simult
  6CA5  dw 704Dh        ; sin 
  6CA7  dw 7071h        ; sinh 
  6CA9  dw 7235h        ; Solver
  6CAB  dw 70F6h        ; sortA 
  6CAD  dw 70FEh        ; sortD 
  6CAF  dw 7282h        ; Sortx 
  6CB1  dw 728Ah        ; Sorty 
  6CB3  dw 6E6Ch        ; SphereV
  6CB5  dw 6FC8h        ; StGDB 
  6CB7  dw 71DBh        ; Stop
  6CB9  dw 6FB8h        ; StPic 
  6CBB  dw 6D6Ah        ; sub
  6CBD  dw 70E9h        ; sum 
  6CBF  dw 7065h        ; tan 
  6CC1  dw 708Dh        ; tanh 
  6CC3  dw 700Dh        ; TanLn
  6CC5  dw 7197h        ; Then
  6CC7  dw 6F55h        ; Trace
  6CC9  dw 70B0h        ; unitV 
  6CCB  dw 6FDEh        ; Vert 
  6CCD  dw 71A3h        ; While 
  6CCF  dw 6DD6h        ;  xor 
  6CD1  dw 726Fh        ; xyline 
  6CD3  dw 6F94h        ; ZDecm
  6CD5  dw 6F70h        ; ZFit
  6CD7  dw 6F76h        ; ZIn
  6CD9  dw 6F87h        ; ZInt
  6CDB  dw 6F7Bh        ; ZOut
  6CDD  dw 6F8Dh        ; ZPrev
  6CDF  dw 6F9Bh        ; ZRcl
  6CE1  dw 6F81h        ; ZSqr
  6CE3  dw 6F63h        ; ZStd
  6CE5  dw 6F69h        ; ZTrig

; Noms des jetons d'un octet ; un nom de l'index alphabétique est suivi de son code
  6CE7  db 05h,52h,65h,63h,00h   ; ►Rec
  6CEC  db 05h,50h,6Fh,6Ch,00h   ; ►Pol
  6CF1  db 05h,43h,79h,6Ch,00h   ; ►Cyl
  6CF6  db 05h,53h,70h,68h,00h   ; ►Sph
  6CFB  db 05h,44h,4Dh,53h,00h   ; ►DMS
  6D00  db 05h,42h,69h,6Eh,00h   ; ►Bin
  6D05  db 05h,48h,65h,78h,00h   ; ►Hex
  6D0A  db 05h,4Fh,63h,74h,00h   ; ►Oct
  6D0F  db 05h,44h,65h,63h,00h   ; ►Dec
  6D14  db 05h,46h,72h,61h,63h,00h   ; ►Frac
  6D1A  db 1Ch,00h   ; →
  6D1C  db 5Bh,00h   ; [
  6D1E  db 5Dh,00h   ; ]
  6D20  db 7Bh,00h   ; {
  6D22  db 7Dh,00h   ; }
  6D24  db 28h,00h   ; (
  6D26  db 29h,00h   ; )
  6D28  db 72h,6Fh,75h,6Eh,64h,00h   ; round
  6D2E  db 12h             ; code du nom qui précède
  6D2F  db 6Dh,61h,78h,00h   ; max
  6D33  db 13h             ; code du nom qui précède
  6D34  db 6Dh,69h,6Eh,00h   ; min
  6D38  db 14h             ; code du nom qui précède
  6D39  db 6Dh,6Fh,64h,00h   ; mod
  6D3D  db 15h             ; code du nom qui précède
  6D3E  db 63h,72h,6Fh,73h,73h,00h   ; cross
  6D44  db 16h             ; code du nom qui précède
  6D45  db 64h,6Fh,74h,00h   ; dot
  6D49  db 17h             ; code du nom qui précède
  6D4A  db 61h,75h,67h,00h   ; aug
  6D4E  db 18h             ; code du nom qui précède
  6D4F  db 72h,53h,77h,61h,70h,00h   ; rSwap
  6D55  db 19h             ; code du nom qui précède
  6D56  db 72h,41h,64h,64h,00h   ; rAdd
  6D5B  db 1Ah             ; code du nom qui précède
  6D5C  db 6Dh,75h,6Ch,74h,52h,00h   ; multR
  6D62  db 1Bh             ; code du nom qui précède
  6D63  db 6Dh,52h,41h,64h,64h,00h   ; mRAdd
  6D69  db 1Ch             ; code du nom qui précède
  6D6A  db 73h,75h,62h,00h   ; sub
  6D6E  db 1Dh             ; code du nom qui précède
  6D6F  db 6Ch,63h,6Dh,00h   ; lcm
  6D73  db 1Eh             ; code du nom qui précède
  6D74  db 67h,63h,64h,00h   ; gcd
  6D78  db 1Fh             ; code du nom qui précède
  6D79  db 73h,69h,6Dh,75h,6Ch,74h,00h   ; simult
  6D80  db 20h             ; code du nom qui précède
  6D81  db 69h,6Eh,74h,65h,72h,00h   ; inter
  6D87  db 21h             ; code du nom qui précède
  6D88  db 70h,45h,76h,61h,6Ch,00h   ; pEval
  6D8E  db 22h             ; code du nom qui précède
  6D8F  db 72h,61h,6Eh,64h,4Dh,00h   ; randM
  6D95  db 23h             ; code du nom qui précède
  6D96  db 73h,65h,71h,00h   ; seq
  6D9A  db 24h             ; code du nom qui précède
  6D9B  db 65h,76h,61h,6Ch,46h,00h   ; evalF
  6DA1  db 25h             ; code du nom qui précède
  6DA2  db 66h,6Eh,49h,6Eh,74h,00h   ; fnInt
  6DA8  db 26h             ; code du nom qui précède
  6DA9  db 61h,72h,63h,00h   ; arc
  6DAD  db 27h             ; code du nom qui précède
  6DAE  db 66h,4Dh,69h,6Eh,00h   ; fMin
  6DB3  db 28h             ; code du nom qui précède
  6DB4  db 66h,4Dh,61h,78h,00h   ; fMax
  6DB9  db 29h             ; code du nom qui précède
  6DBA  db 64h,65h,72h,31h,00h   ; der1
  6DBF  db 2Ah             ; code du nom qui précède
  6DC0  db 64h,65h,72h,32h,00h   ; der2
  6DC5  db 2Bh             ; code du nom qui précède
  6DC6  db 6Eh,44h,65h,72h,00h   ; nDer
  6DCB  db 2Ch             ; code du nom qui précède
  6DCC  db 13h,00h   ; ∠
  6DCE  db 2Ch,00h   ; ,
  6DD0  db 20h,6Fh,72h,20h,00h   ;  or 
  6DD5  db 30h             ; code du nom qui précède
  6DD6  db 20h,78h,6Fh,72h,20h,00h   ;  xor 
  6DDC  db 31h             ; code du nom qui précède
  6DDD  db 05h,00h   ; ►
  6DDF  db 3Dh,00h   ; =
  6DE1  db 20h,61h,6Eh,64h,20h,00h   ;  and 
  6DE7  db 40h             ; code du nom qui précède
  6DE8  db 72h,61h,6Eh,64h,00h   ; rand
  6DED  db 41h             ; code du nom qui précède
  6DEE  db C4h,00h   ; π
  6DF0  db 67h,65h,74h,4Bh,79h,00h   ; getKy
  6DF6  db 43h             ; code du nom qui précède
  6DF7  db 25h,00h   ; %
  6DF9  db 21h,00h   ; !
  6DFB  db 15h,00h   ; ʳ
  6DFD  db 14h,00h   ; °
  6DFF  db 11h,00h   ; ⁻¹
  6E01  db 12h,00h   ; ²
  6E03  db 16h,00h   ; ᵀ
  6E05  db 4Dh,65h,6Eh,75h,00h   ; Menu
  6E0A  db 4Ch             ; code du nom qui précède
  6E0B  db 50h,32h,52h,65h,67h,20h,00h   ; P2Reg 
  6E12  db 4Dh             ; code du nom qui précède
  6E13  db 50h,33h,52h,65h,67h,20h,00h   ; P3Reg 
  6E1A  db 4Eh             ; code du nom qui précède
  6E1B  db 50h,34h,52h,65h,67h,20h,00h   ; P4Reg 
  6E22  db 4Fh             ; code du nom qui précède
  6E23  db 3Dh,3Dh,00h   ; ==
  6E26  db 3Ch,00h   ; <
  6E28  db 3Eh,00h   ; >
  6E2A  db 17h,00h   ; ≤
  6E2C  db 19h,00h   ; ≥
  6E2E  db 18h,00h   ; ≠
  6E30  db 52h,61h,64h,69h,61h,6Eh,00h   ; Radian
  6E37  db 56h             ; code du nom qui précède
  6E38  db 44h,65h,67h,72h,65h,65h,00h   ; Degree
  6E3F  db 57h             ; code du nom qui précède
  6E40  db 4Eh,6Fh,72h,6Dh,61h,6Ch,00h   ; Normal
  6E47  db 58h             ; code du nom qui précède
  6E48  db 53h,63h,69h,00h   ; Sci
  6E4C  db 59h             ; code du nom qui précède
  6E4D  db 45h,6Eh,67h,00h   ; Eng
  6E51  db 5Ah             ; code du nom qui précède
  6E52  db 46h,6Ch,6Fh,61h,74h,00h   ; Float
  6E58  db 5Bh             ; code du nom qui précède
  6E59  db 46h,69h,78h,20h,00h   ; Fix 
  6E5E  db 5Ch             ; code du nom qui précède
  6E5F  db 52h,65h,63h,74h,56h,00h   ; RectV
  6E65  db 5Dh             ; code du nom qui précède
  6E66  db 43h,79h,6Ch,56h,00h   ; CylV
  6E6B  db 5Eh             ; code du nom qui précède
  6E6C  db 53h,70h,68h,65h,72h,65h,56h,00h   ; SphereV
  6E74  db 5Fh             ; code du nom qui précède
  6E75  db 2Bh,00h   ; +
  6E77  db 2Dh,00h   ; -
  6E79  db 46h,75h,6Eh,63h,00h   ; Func
  6E7E  db 62h             ; code du nom qui précède
  6E7F  db 50h,61h,72h,61h,6Dh,00h   ; Param
  6E85  db 63h             ; code du nom qui précède
  6E86  db 50h,6Fh,6Ch,00h   ; Pol
  6E8A  db 64h             ; code du nom qui précède
  6E8B  db 44h,69h,66h,45h,71h,00h   ; DifEq
  6E91  db 65h             ; code du nom qui précède
  6E92  db 42h,69h,6Eh,00h   ; Bin
  6E96  db 66h             ; code du nom qui précède
  6E97  db 4Fh,63h,74h,00h   ; Oct
  6E9B  db 67h             ; code du nom qui précède
  6E9C  db 44h,65h,63h,00h   ; Dec
  6EA0  db 68h             ; code du nom qui précède
  6EA1  db 48h,65h,78h,00h   ; Hex
  6EA5  db 69h             ; code du nom qui précède
  6EA6  db 52h,65h,63h,74h,43h,00h   ; RectC
  6EAC  db 6Ah             ; code du nom qui précède
  6EAD  db 50h,6Fh,6Ch,61h,72h,43h,00h   ; PolarC
  6EB4  db 6Bh             ; code du nom qui précède
  6EB5  db 64h,78h,44h,65h,72h,31h,00h   ; dxDer1
  6EBC  db 6Ch             ; code du nom qui précède
  6EBD  db 64h,78h,4Eh,44h,65h,72h,00h   ; dxNDer
  6EC4  db 6Dh             ; code du nom qui précède
  6EC5  db 3Ah,00h   ; :
  6EC7  db D6h,00h   ; ↵
  6EC9  db 2Ah,00h   ; *
  6ECB  db 2Fh,00h   ; /
  6ECD  db 53h,65h,71h,47h,00h   ; SeqG
  6ED2  db 72h             ; code du nom qui précède
  6ED3  db 53h,69h,6Dh,75h,6Ch,47h,00h   ; SimulG
  6EDA  db 73h             ; code du nom qui précède
  6EDB  db 50h,6Fh,6Ch,61h,72h,47h,43h,00h   ; PolarGC
  6EE3  db 74h             ; code du nom qui précède
  6EE4  db 52h,65h,63h,74h,47h,43h,00h   ; RectGC
  6EEB  db 75h             ; code du nom qui précède
  6EEC  db 43h,6Fh,6Fh,72h,64h,4Fh,6Eh,00h   ; CoordOn
  6EF4  db 76h             ; code du nom qui précède
  6EF5  db 43h,6Fh,6Fh,72h,64h,4Fh,66h,66h,00h   ; CoordOff
  6EFE  db 77h             ; code du nom qui précède
  6EFF  db 44h,72h,61h,77h,4Ch,69h,6Eh,65h,00h   ; DrawLine
  6F08  db 78h             ; code du nom qui précède
  6F09  db 44h,72h,61h,77h,44h,6Fh,74h,00h   ; DrawDot
  6F11  db 79h             ; code du nom qui précède
  6F12  db 41h,78h,65h,73h,4Fh,6Eh,00h   ; AxesOn
  6F19  db 7Ah             ; code du nom qui précède
  6F1A  db 41h,78h,65h,73h,4Fh,66h,66h,00h   ; AxesOff
  6F22  db 7Bh             ; code du nom qui précède
  6F23  db 47h,72h,69h,64h,4Fh,6Eh,00h   ; GridOn
  6F2A  db 7Ch             ; code du nom qui précède
  6F2B  db 47h,72h,69h,64h,4Fh,66h,66h,00h   ; GridOff
  6F33  db 7Dh             ; code du nom qui précède
  6F34  db 4Ch,61h,62h,65h,6Ch,4Fh,6Eh,00h   ; LabelOn
  6F3C  db 7Eh             ; code du nom qui précède
  6F3D  db 4Ch,61h,62h,65h,6Ch,4Fh,66h,66h,00h   ; LabelOff
  6F46  db 7Fh             ; code du nom qui précède
  6F47  db 20h,6Eh,50h,72h,20h,00h   ;  nPr 
  6F4D  db 80h             ; code du nom qui précède
  6F4E  db 20h,6Eh,43h,72h,20h,00h   ;  nCr 
  6F54  db 81h             ; code du nom qui précède
  6F55  db 54h,72h,61h,63h,65h,00h   ; Trace
  6F5B  db 82h             ; code du nom qui précède
  6F5C  db 43h,6Ch,44h,72h,77h,00h   ; ClDrw
  6F62  db 83h             ; code du nom qui précède
  6F63  db 5Ah,53h,74h,64h,00h   ; ZStd
  6F68  db 84h             ; code du nom qui précède
  6F69  db 5Ah,54h,72h,69h,67h,00h   ; ZTrig
  6F6F  db 85h             ; code du nom qui précède
  6F70  db 5Ah,46h,69h,74h,00h   ; ZFit
  6F75  db 86h             ; code du nom qui précède
  6F76  db 5Ah,49h,6Eh,00h   ; ZIn
  6F7A  db 87h             ; code du nom qui précède
  6F7B  db 5Ah,4Fh,75h,74h,00h   ; ZOut
  6F80  db 88h             ; code du nom qui précède
  6F81  db 5Ah,53h,71h,72h,00h   ; ZSqr
  6F86  db 89h             ; code du nom qui précède
  6F87  db 5Ah,49h,6Eh,74h,00h   ; ZInt
  6F8C  db 8Ah             ; code du nom qui précède
  6F8D  db 5Ah,50h,72h,65h,76h,00h   ; ZPrev
  6F93  db 8Bh             ; code du nom qui précède
  6F94  db 5Ah,44h,65h,63h,6Dh,00h   ; ZDecm
  6F9A  db 8Ch             ; code du nom qui précède
  6F9B  db 5Ah,52h,63h,6Ch,00h   ; ZRcl
  6FA0  db 8Dh             ; code du nom qui précède
  6FA1  db 44h,72h,61h,77h,46h,20h,00h   ; DrawF 
  6FA8  db 8Fh             ; code du nom qui précède
  6FA9  db 46h,6Eh,4Fh,6Eh,20h,00h   ; FnOn 
  6FAF  db 90h             ; code du nom qui précède
  6FB0  db 46h,6Eh,4Fh,66h,66h,20h,00h   ; FnOff 
  6FB7  db 91h             ; code du nom qui précède
  6FB8  db 53h,74h,50h,69h,63h,20h,00h   ; StPic 
  6FBF  db 92h             ; code du nom qui précède
  6FC0  db 52h,63h,50h,69h,63h,20h,00h   ; RcPic 
  6FC7  db 93h             ; code du nom qui précède
  6FC8  db 53h,74h,47h,44h,42h,20h,00h   ; StGDB 
  6FCF  db 94h             ; code du nom qui précède
  6FD0  db 52h,63h,47h,44h,42h,20h,00h   ; RcGDB 
  6FD7  db 95h             ; code du nom qui précède
  6FD8  db 4Ch,69h,6Eh,65h,00h   ; Line
  6FDD  db 96h             ; code du nom qui précède
  6FDE  db 56h,65h,72h,74h,20h,00h   ; Vert 
  6FE4  db 97h             ; code du nom qui précède
  6FE5  db 50h,74h,4Fh,6Eh,00h   ; PtOn
  6FEA  db 98h             ; code du nom qui précède
  6FEB  db 50h,74h,4Fh,66h,66h,00h   ; PtOff
  6FF1  db 99h             ; code du nom qui précède
  6FF2  db 50h,74h,43h,68h,67h,00h   ; PtChg
  6FF8  db 9Ah             ; code du nom qui précède
  6FF9  db 53h,68h,61h,64h,65h,00h   ; Shade
  6FFF  db 9Bh             ; code du nom qui précède
  7000  db 43h,69h,72h,63h,6Ch,00h   ; Circl
  7006  db 9Ch             ; code du nom qui précède
  7007  db 41h,78h,65h,73h,00h   ; Axes
  700C  db 9Dh             ; code du nom qui précède
  700D  db 54h,61h,6Eh,4Ch,6Eh,00h   ; TanLn
  7013  db 9Eh             ; code du nom qui précède
  7014  db 44h,72h,49h,6Eh,76h,20h,00h   ; DrInv 
  701B  db 9Fh             ; code du nom qui précède
  701C  db 10h,00h   ; √
  701E  db 1Ah,00h   ; ⁻
  7020  db 61h,62h,73h,20h,00h   ; abs 
  7025  db A2h             ; code du nom qui précède
  7026  db 69h,50h,61h,72h,74h,20h,00h   ; iPart 
  702D  db A3h             ; code du nom qui précède
  702E  db 66h,50h,61h,72h,74h,20h,00h   ; fPart 
  7035  db A4h             ; code du nom qui précède
  7036  db 69h,6Eh,74h,20h,00h   ; int 
  703B  db A5h             ; code du nom qui précède
  703C  db 6Ch,6Eh,20h,00h   ; ln 
  7040  db A6h             ; code du nom qui précède
  7041  db 65h,5Eh,00h   ; e^
  7044  db 6Ch,6Fh,67h,20h,00h   ; log 
  7049  db A8h             ; code du nom qui précède
  704A  db 1Dh,5Eh,00h   ; ₁₀^
  704D  db 73h,69h,6Eh,20h,00h   ; sin 
  7052  db AAh             ; code du nom qui précède
  7053  db 73h,69h,6Eh,11h,20h,00h   ; sin⁻¹ 
  7059  db 63h,6Fh,73h,20h,00h   ; cos 
  705E  db ACh             ; code du nom qui précède
  705F  db 63h,6Fh,73h,11h,20h,00h   ; cos⁻¹ 
  7065  db 74h,61h,6Eh,20h,00h   ; tan 
  706A  db AEh             ; code du nom qui précède
  706B  db 74h,61h,6Eh,11h,20h,00h   ; tan⁻¹ 
  7071  db 73h,69h,6Eh,68h,20h,00h   ; sinh 
  7077  db B0h             ; code du nom qui précède
  7078  db 73h,69h,6Eh,68h,11h,20h,00h   ; sinh⁻¹ 
  707F  db 63h,6Fh,73h,68h,20h,00h   ; cosh 
  7085  db B2h             ; code du nom qui précède
  7086  db 63h,6Fh,73h,68h,11h,20h,00h   ; cosh⁻¹ 
  708D  db 74h,61h,6Eh,68h,20h,00h   ; tanh 
  7093  db B4h             ; code du nom qui précède
  7094  db 74h,61h,6Eh,68h,11h,20h,00h   ; tanh⁻¹ 
  709B  db 73h,69h,67h,6Eh,20h,00h   ; sign 
  70A1  db B6h             ; code du nom qui précède
  70A2  db 64h,65h,74h,20h,00h   ; det 
  70A7  db B7h             ; code du nom qui précède
  70A8  db 69h,64h,65h,6Eh,74h,20h,00h   ; ident 
  70AF  db B8h             ; code du nom qui précède
  70B0  db 75h,6Eh,69h,74h,56h,20h,00h   ; unitV 
  70B7  db B9h             ; code du nom qui précède
  70B8  db 6Eh,6Fh,72h,6Dh,20h,00h   ; norm 
  70BE  db BAh             ; code du nom qui précède
  70BF  db 72h,6Eh,6Fh,72h,6Dh,20h,00h   ; rnorm 
  70C6  db BBh             ; code du nom qui précède
  70C7  db 63h,6Eh,6Fh,72h,6Dh,20h,00h   ; cnorm 
  70CE  db BCh             ; code du nom qui précède
  70CF  db 72h,65h,66h,20h,00h   ; ref 
  70D4  db BDh             ; code du nom qui précède
  70D5  db 72h,72h,65h,66h,20h,00h   ; rref 
  70DB  db BEh             ; code du nom qui précède
  70DC  db 64h,69h,6Dh,20h,00h   ; dim 
  70E1  db BFh             ; code du nom qui précède
  70E2  db 64h,69h,6Dh,4Ch,20h,00h   ; dimL 
  70E8  db C0h             ; code du nom qui précède
  70E9  db 73h,75h,6Dh,20h,00h   ; sum 
  70EE  db C1h             ; code du nom qui précède
  70EF  db 70h,72h,6Fh,64h,20h,00h   ; prod 
  70F5  db C2h             ; code du nom qui précède
  70F6  db 73h,6Fh,72h,74h,41h,20h,00h   ; sortA 
  70FD  db C3h             ; code du nom qui précède
  70FE  db 73h,6Fh,72h,74h,44h,20h,00h   ; sortD 
  7105  db C4h             ; code du nom qui précède
  7106  db 6Ch,69h,05h,76h,63h,20h,00h   ; li►vc 
  710D  db 76h,63h,05h,6Ch,69h,20h,00h   ; vc►li 
  7114  db 6Ch,6Eh,67h,74h,68h,20h,00h   ; lngth 
  711B  db C7h             ; code du nom qui précède
  711C  db 63h,6Fh,6Eh,6Ah,20h,00h   ; conj 
  7122  db C8h             ; code du nom qui précède
  7123  db 72h,65h,61h,6Ch,20h,00h   ; real 
  7129  db C9h             ; code du nom qui précède
  712A  db 69h,6Dh,61h,67h,20h,00h   ; imag 
  7130  db CAh             ; code du nom qui précède
  7131  db 61h,6Eh,67h,6Ch,65h,20h,00h   ; angle 
  7138  db CBh             ; code du nom qui précède
  7139  db 6Eh,6Fh,74h,20h,00h   ; not 
  713E  db CCh             ; code du nom qui précède
  713F  db 72h,6Fh,74h,52h,20h,00h   ; rotR 
  7145  db CDh             ; code du nom qui précède
  7146  db 72h,6Fh,74h,4Ch,20h,00h   ; rotL 
  714C  db CEh             ; code du nom qui précède
  714D  db 73h,68h,66h,74h,52h,20h,00h   ; shftR 
  7154  db CFh             ; code du nom qui précède
  7155  db 73h,68h,66h,74h,4Ch,20h,00h   ; shftL 
  715C  db D0h             ; code du nom qui précède
  715D  db 65h,69h,67h,56h,6Ch,20h,00h   ; eigVl 
  7164  db D1h             ; code du nom qui précède
  7165  db 65h,69h,67h,56h,63h,20h,00h   ; eigVc 
  716C  db D2h             ; code du nom qui précède
  716D  db 63h,6Fh,6Eh,64h,20h,00h   ; cond 
  7173  db D3h             ; code du nom qui précède
  7174  db 70h,6Fh,6Ch,79h,20h,00h   ; poly 
  717A  db D4h             ; code du nom qui précède
  717B  db 66h,63h,73h,74h,78h,20h,00h   ; fcstx 
  7182  db D5h             ; code du nom qui précède
  7183  db 66h,63h,73h,74h,79h,20h,00h   ; fcsty 
  718A  db D6h             ; code du nom qui précède
  718B  db 65h,76h,61h,6Ch,20h,00h   ; eval 
  7191  db D7h             ; code du nom qui précède
  7192  db 49h,66h,20h,00h   ; If 
  7196  db D8h             ; code du nom qui précède
  7197  db 54h,68h,65h,6Eh,00h   ; Then
  719C  db D9h             ; code du nom qui précède
  719D  db 45h,6Ch,73h,65h,00h   ; Else
  71A2  db DAh             ; code du nom qui précède
  71A3  db 57h,68h,69h,6Ch,65h,20h,00h   ; While 
  71AA  db DBh             ; code du nom qui précède
  71AB  db 52h,65h,70h,65h,61h,74h,20h,00h   ; Repeat 
  71B3  db DCh             ; code du nom qui précède
  71B4  db 46h,6Fh,72h,00h   ; For
  71B8  db DDh             ; code du nom qui précède
  71B9  db 45h,6Eh,64h,00h   ; End
  71BD  db DEh             ; code du nom qui précède
  71BE  db 52h,65h,74h,75h,72h,6Eh,00h   ; Return
  71C5  db DFh             ; code du nom qui précède
  71C6  db 4Ch,62h,6Ch,20h,00h   ; Lbl 
  71CB  db E0h             ; code du nom qui précède
  71CC  db 47h,6Fh,74h,6Fh,20h,00h   ; Goto 
  71D2  db E1h             ; code du nom qui précède
  71D3  db 50h,61h,75h,73h,65h,20h,00h   ; Pause 
  71DA  db E2h             ; code du nom qui précède
  71DB  db 53h,74h,6Fh,70h,00h   ; Stop
  71E0  db E3h             ; code du nom qui précède
  71E1  db 49h,53h,3Eh,00h   ; IS>
  71E5  db 44h,53h,3Ch,00h   ; DS<
  71E9  db 49h,6Eh,70h,75h,74h,20h,00h   ; Input 
  71F0  db E6h             ; code du nom qui précède
  71F1  db 50h,72h,6Fh,6Dh,70h,74h,20h,00h   ; Prompt 
  71F9  db E7h             ; code du nom qui précède
  71FA  db 49h,6Eh,70h,53h,74h,20h,00h   ; InpSt 
  7201  db E8h             ; code du nom qui précède
  7202  db 44h,69h,73h,70h,20h,00h   ; Disp 
  7208  db E9h             ; code du nom qui précède
  7209  db 44h,69h,73h,70h,47h,00h   ; DispG
  720F  db EAh             ; code du nom qui précède
  7210  db 4Fh,75h,74h,70h,74h,00h   ; Outpt
  7216  db EBh             ; code du nom qui précède
  7217  db 43h,6Ch,4Ch,43h,44h,00h   ; ClLCD
  721D  db ECh             ; code du nom qui précède
  721E  db 45h,71h,05h,53h,74h,00h   ; Eq►St
  7224  db 53h,74h,05h,45h,71h,00h   ; St►Eq
  722A  db 46h,69h,6Ch,6Ch,00h   ; Fill
  722F  db EFh             ; code du nom qui précède
  7230  db 5Eh,00h   ; ^
  7232  db CDh,10h,00h   ; ˣ√
  7235  db 53h,6Fh,6Ch,76h,65h,72h,00h   ; Solver
  723C  db F2h             ; code du nom qui précède
  723D  db 4Fh,6Eh,65h,56h,61h,72h,20h,00h   ; OneVar 
  7245  db F3h             ; code du nom qui précède
  7246  db 4Ch,69h,6Eh,52h,20h,00h   ; LinR 
  724C  db F4h             ; code du nom qui précède
  724D  db 45h,78h,70h,52h,20h,00h   ; ExpR 
  7253  db F5h             ; code du nom qui précède
  7254  db 4Ch,6Eh,52h,20h,00h   ; LnR 
  7259  db F6h             ; code du nom qui précède
  725A  db 50h,77h,72h,52h,20h,00h   ; PwrR 
  7260  db F7h             ; code du nom qui précède
  7261  db 53h,68h,77h,53h,74h,00h   ; ShwSt
  7267  db F8h             ; code du nom qui précède
  7268  db 48h,69h,73h,74h,20h,00h   ; Hist 
  726E  db F9h             ; code du nom qui précède
  726F  db 78h,79h,6Ch,69h,6Eh,65h,20h,00h   ; xyline 
  7277  db FAh             ; code du nom qui précède
  7278  db 53h,63h,61h,74h,74h,65h,72h,20h,00h   ; Scatter 
  7281  db FBh             ; code du nom qui précède
  7282  db 53h,6Fh,72h,74h,78h,20h,00h   ; Sortx 
  7289  db FCh             ; code du nom qui précède
  728A  db 53h,6Fh,72h,74h,79h,20h,00h   ; Sorty 
  7291  db FDh             ; code du nom qui précède
  7292  db 4Ch,55h,00h   ; LU
  7295  db FEh             ; code du nom qui précède

; Classe de chaque jeton 8Eh xx (indice = second octet)
  7296  db C4h,C5h,C5h,C3h,C4h,85h,86h,87h,C5h,C5h,C5h,C4h,C6h,85h,86h,C6h
  72A6  db C5h,C4h,C5h,C4h,86h,C5h,C5h,C6h,C3h,C4h,C7h,C6h,C6h,C6h,89h,C5h
  72B6  db C5h,C5h,C2h,C5h,C5h,C3h,C7h,C7h,00h,00h,C6h,C7h,C7h,C7h,C6h,00h
  72C6  db C4h,C8h,87h

; Adresse du nom de chaque jeton 8Eh xx (indice = second octet, 00h à 33h)
  72C9  dw 738Fh        ; 00h PxOn
  72CB  dw 7395h        ; 01h PxOff
  72CD  dw 739Ch        ; 02h PxChg
  72CF  dw 73A3h        ; 03h Get
  72D1  dw 73A8h        ; 04h Send
  72D3  dw 73AEh        ; 05h SinR 
  72D5  dw 73B5h        ; 06h LgstR 
  72D7  dw 73BDh        ; 07h TwoVar 
  72D9  dw 73C6h        ; 08h GrStl
  72DB  dw 73CDh        ; 09h DrEqu
  72DD  dw 73D4h        ; 0Ah LCust
  72DF  dw 73DBh        ; 0Bh Form
  72E1  dw 73E1h        ; 0Ch Select
  72E3  dw 73E9h        ; 0Dh PlOn 
  72E5  dw 73F0h        ; 0Eh PlOff 
  72E7  dw 73F8h        ; 0Fh ClrEnt
  72E9  dw 7400h        ; 10h StReg
  72EB  dw 7407h        ; 11h IAsk
  72ED  dw 740Dh        ; 12h IAuto
  72EF  dw 7414h        ; 13h Text
  72F1  dw 741Ah        ; 14h Horiz 
  72F3  dw 7422h        ; 15h DispT
  72F5  dw 7429h        ; 16h ClTbl
  72F7  dw 7430h        ; 17h DelVar
  72F9  dw 7438h        ; 18h Box
  72FB  dw 743Dh        ; 19h MBox
  72FD  dw 7443h        ; 1Ah ClrLsts
  72FF  dw 744Ch        ; 1Bh FldOff
  7301  dw 7454h        ; 1Ch DirFld
  7303  dw 745Ch        ; 1Dh SlpFld
  7305  dw 7464h        ; 1Eh SetLEdit 
  7307  dw 746Fh        ; 1Fh Plot1
  7309  dw 7476h        ; 20h Plot2
  730B  dw 747Dh        ; 21h Plot3
  730D  dw 7484h        ; 22h RK
  730F  dw 7488h        ; 23h Euler
  7311  dw 74CBh        ; 24h ZData
  7313  dw 74D2h        ; 25h Asm
  7315  dw 74D7h        ; 26h AsmComp
  7317  dw 74E0h        ; 27h AsmPrgm
  7319  dw 74E9h        ; 28h ³³³³³
  731B  dw 74E9h        ; 29h ³³³³³
  731D  dw 748Fh        ; 2Ah PxTest
  731F  dw 7497h        ; 2Bh randInt
  7321  dw 74A0h        ; 2Ch randBin
  7323  dw 74A9h        ; 2Dh randNorm
  7325  dw 74B3h        ; 2Eh median
  7327  dw 74BBh        ; 2Fh cSum
  7329  dw 74BBh        ; 30h cSum
  732B  dw 74C1h        ; 31h Deltalst
  732D  dw 74E9h        ; 32h ³³³³³
  732F  dw 74F0h        ; 33h PrtScrn

; Index alphabétique des noms de jetons 8Eh xx (47 adresses)
  7331  dw 74D2h        ; Asm
  7333  dw 74D7h        ; AsmComp
  7335  dw 74E0h        ; AsmPrgm
  7337  dw 7438h        ; Box
  7339  dw 73F8h        ; ClrEnt
  733B  dw 7443h        ; ClrLsts
  733D  dw 7429h        ; ClTbl
  733F  dw 74BBh        ; cSum
  7341  dw 74C1h        ; Deltalst
  7343  dw 7430h        ; DelVar
  7345  dw 7454h        ; DirFld
  7347  dw 7422h        ; DispT
  7349  dw 73CDh        ; DrEqu
  734B  dw 7488h        ; Euler
  734D  dw 744Ch        ; FldOff
  734F  dw 73DBh        ; Form
  7351  dw 73A3h        ; Get
  7353  dw 73C6h        ; GrStl
  7355  dw 741Ah        ; Horiz 
  7357  dw 7407h        ; IAsk
  7359  dw 740Dh        ; IAuto
  735B  dw 73D4h        ; LCust
  735D  dw 73B5h        ; LgstR 
  735F  dw 743Dh        ; MBox
  7361  dw 74B3h        ; median
  7363  dw 73F0h        ; PlOff 
  7365  dw 73E9h        ; PlOn 
  7367  dw 746Fh        ; Plot1
  7369  dw 7476h        ; Plot2
  736B  dw 747Dh        ; Plot3
  736D  dw 739Ch        ; PxChg
  736F  dw 7395h        ; PxOff
  7371  dw 738Fh        ; PxOn
  7373  dw 748Fh        ; PxTest
  7375  dw 74A0h        ; randBin
  7377  dw 7497h        ; randInt
  7379  dw 74A9h        ; randNorm
  737B  dw 7484h        ; RK
  737D  dw 73E1h        ; Select
  737F  dw 73A8h        ; Send
  7381  dw 7464h        ; SetLEdit 
  7383  dw 73AEh        ; SinR 
  7385  dw 745Ch        ; SlpFld
  7387  dw 7400h        ; StReg
  7389  dw 7414h        ; Text
  738B  dw 73BDh        ; TwoVar 
  738D  dw 74CBh        ; ZData

; Noms des jetons 8Eh xx, chacun suivi de son second octet
  738F  db 50h,78h,4Fh,6Eh,00h   ; PxOn
  7394  db 00h             ; code du nom qui précède
  7395  db 50h,78h,4Fh,66h,66h,00h   ; PxOff
  739B  db 01h             ; code du nom qui précède
  739C  db 50h,78h,43h,68h,67h,00h   ; PxChg
  73A2  db 02h             ; code du nom qui précède
  73A3  db 47h,65h,74h,00h   ; Get
  73A7  db 03h             ; code du nom qui précède
  73A8  db 53h,65h,6Eh,64h,00h   ; Send
  73AD  db 04h             ; code du nom qui précède
  73AE  db 53h,69h,6Eh,52h,20h,00h   ; SinR 
  73B4  db 05h             ; code du nom qui précède
  73B5  db 4Ch,67h,73h,74h,52h,20h,00h   ; LgstR 
  73BC  db 06h             ; code du nom qui précède
  73BD  db 54h,77h,6Fh,56h,61h,72h,20h,00h   ; TwoVar 
  73C5  db 07h             ; code du nom qui précède
  73C6  db 47h,72h,53h,74h,6Ch,00h   ; GrStl
  73CC  db 08h             ; code du nom qui précède
  73CD  db 44h,72h,45h,71h,75h,00h   ; DrEqu
  73D3  db 09h             ; code du nom qui précède
  73D4  db 4Ch,43h,75h,73h,74h,00h   ; LCust
  73DA  db 0Ah             ; code du nom qui précède
  73DB  db 46h,6Fh,72h,6Dh,00h   ; Form
  73E0  db 0Bh             ; code du nom qui précède
  73E1  db 53h,65h,6Ch,65h,63h,74h,00h   ; Select
  73E8  db 0Ch             ; code du nom qui précède
  73E9  db 50h,6Ch,4Fh,6Eh,20h,00h   ; PlOn 
  73EF  db 0Dh             ; code du nom qui précède
  73F0  db 50h,6Ch,4Fh,66h,66h,20h,00h   ; PlOff 
  73F7  db 0Eh             ; code du nom qui précède
  73F8  db 43h,6Ch,72h,45h,6Eh,74h,00h   ; ClrEnt
  73FF  db 0Fh             ; code du nom qui précède
  7400  db 53h,74h,52h,65h,67h,00h   ; StReg
  7406  db 10h             ; code du nom qui précède
  7407  db 49h,41h,73h,6Bh,00h   ; IAsk
  740C  db 11h             ; code du nom qui précède
  740D  db 49h,41h,75h,74h,6Fh,00h   ; IAuto
  7413  db 12h             ; code du nom qui précède
  7414  db 54h,65h,78h,74h,00h   ; Text
  7419  db 13h             ; code du nom qui précède
  741A  db 48h,6Fh,72h,69h,7Ah,20h,00h   ; Horiz 
  7421  db 14h             ; code du nom qui précède
  7422  db 44h,69h,73h,70h,54h,00h   ; DispT
  7428  db 15h             ; code du nom qui précède
  7429  db 43h,6Ch,54h,62h,6Ch,00h   ; ClTbl
  742F  db 16h             ; code du nom qui précède
  7430  db 44h,65h,6Ch,56h,61h,72h,00h   ; DelVar
  7437  db 17h             ; code du nom qui précède
  7438  db 42h,6Fh,78h,00h   ; Box
  743C  db 18h             ; code du nom qui précède
  743D  db 4Dh,42h,6Fh,78h,00h   ; MBox
  7442  db 19h             ; code du nom qui précède
  7443  db 43h,6Ch,72h,4Ch,73h,74h,73h,00h   ; ClrLsts
  744B  db 1Ah             ; code du nom qui précède
  744C  db 46h,6Ch,64h,4Fh,66h,66h,00h   ; FldOff
  7453  db 1Bh             ; code du nom qui précède
  7454  db 44h,69h,72h,46h,6Ch,64h,00h   ; DirFld
  745B  db 1Ch             ; code du nom qui précède
  745C  db 53h,6Ch,70h,46h,6Ch,64h,00h   ; SlpFld
  7463  db 1Dh             ; code du nom qui précède
  7464  db 53h,65h,74h,4Ch,45h,64h,69h,74h,20h,00h   ; SetLEdit 
  746E  db 1Eh             ; code du nom qui précède
  746F  db 50h,6Ch,6Fh,74h,31h,00h   ; Plot1
  7475  db 1Fh             ; code du nom qui précède
  7476  db 50h,6Ch,6Fh,74h,32h,00h   ; Plot2
  747C  db 20h             ; code du nom qui précède
  747D  db 50h,6Ch,6Fh,74h,33h,00h   ; Plot3
  7483  db 21h             ; code du nom qui précède
  7484  db 52h,4Bh,00h   ; RK
  7487  db 22h             ; code du nom qui précède
  7488  db 45h,75h,6Ch,65h,72h,00h   ; Euler
  748E  db 23h             ; code du nom qui précède
  748F  db 50h,78h,54h,65h,73h,74h,00h   ; PxTest
  7496  db 2Ah             ; code du nom qui précède
  7497  db 72h,61h,6Eh,64h,49h,6Eh,74h,00h   ; randInt
  749F  db 2Bh             ; code du nom qui précède
  74A0  db 72h,61h,6Eh,64h,42h,69h,6Eh,00h   ; randBin
  74A8  db 2Ch             ; code du nom qui précède
  74A9  db 72h,61h,6Eh,64h,4Eh,6Fh,72h,6Dh,00h   ; randNorm
  74B2  db 2Dh             ; code du nom qui précède
  74B3  db 6Dh,65h,64h,69h,61h,6Eh,00h   ; median
  74BA  db 2Eh             ; code du nom qui précède
  74BB  db 63h,53h,75h,6Dh,00h   ; cSum
  74C0  db 30h             ; code du nom qui précède
  74C1  db 44h,65h,6Ch,74h,61h,6Ch,73h,74h,00h   ; Deltalst
  74CA  db 31h             ; code du nom qui précède
  74CB  db 5Ah,44h,61h,74h,61h,00h   ; ZData
  74D1  db 24h             ; code du nom qui précède
  74D2  db 41h,73h,6Dh,00h   ; Asm
  74D6  db 25h             ; code du nom qui précède
  74D7  db 41h,73h,6Dh,43h,6Fh,6Dh,70h,00h   ; AsmComp
  74DF  db 26h             ; code du nom qui précède
  74E0  db 41h,73h,6Dh,50h,72h,67h,6Dh,00h   ; AsmPrgm
  74E8  db 27h             ; code du nom qui précède
  74E9  db D5h,D5h,D5h,D5h,D5h,00h   ; ³³³³³
  74EF  db 32h             ; code du nom qui précède
  74F0  db 50h,72h,74h,53h,63h,72h,6Eh,00h   ; PrtScrn

; Longueur du nom de chaque variable intégrée (indice = numéro, 00h à 3Dh)
  74F8  db 05h,05h,04h,04h,04h,04h,04h,04h,04h,04h,05h,05h,06h,06h,05h,04h
  7508  db 04h,05h,05h,05h,05h,06h,05h,05h,05h,05h,05h,05h,02h,02h,05h,05h
  7518  db 06h,03h,01h,02h,01h,02h,02h,02h,02h,01h,02h,02h,02h,02h,02h,01h
  7528  db 01h,01h,01h,05h,05h,05h,08h,04h,06h,05h,05h,04h,05h,06h

; Adresse du nom de chaque variable intégrée (jeton 3Dh xx, indice = xx)
  7536  dw 75B2h        ; 00h zxScl
  7538  dw 75B9h        ; 01h zyScl
  753A  dw 75C0h        ; 02h xScl
  753C  dw 75C6h        ; 03h yScl
  753E  dw 75CCh        ; 04h xMin
  7540  dw 75D2h        ; 05h xMax
  7542  dw 75D8h        ; 06h yMin
  7544  dw 75DEh        ; 07h yMax
  7546  dw 75E4h        ; 08h tMin
  7548  dw 75EAh        ; 09h tMax
  754A  dw 75F0h        ; 0Ah tStep
  754C  dw 75F7h        ; 0Bh θStep
  754E  dw 75FEh        ; 0Ch ztStep
  7550  dw 7606h        ; 0Dh zθStep
  7552  dw 760Eh        ; 0Eh tPlot
  7554  dw 7615h        ; 0Fh θMin
  7556  dw 761Bh        ; 10h θMax
  7558  dw 7621h        ; 11h zxMin
  755A  dw 7628h        ; 12h zxMax
  755C  dw 762Fh        ; 13h zyMin
  755E  dw 7636h        ; 14h zyMax
  7560  dw 763Dh        ; 15h ztPlot
  7562  dw 7645h        ; 16h zθMin
  7564  dw 764Ch        ; 17h zθMax
  7566  dw 7653h        ; 18h ztMin
  7568  dw 765Ah        ; 19h ztMax
  756A  dw 7661h        ; 1Ah lower
  756C  dw 7668h        ; 1Bh upper
  756E  dw 766Fh        ; 1Ch Δx
  7570  dw 7673h        ; 1Dh Δy
  7572  dw 7677h        ; 1Eh xFact
  7574  dw 767Eh        ; 1Fh yFact
  7576  dw 7685h        ; 20h difTol
  7578  dw 768Dh        ; 21h tol
  757A  dw 7692h        ; 22h δ
  757C  dw 7695h        ; 23h Na
  757E  dw 7699h        ; 24h k
  7580  dw 769Ch        ; 25h Cc
  7582  dw 76A0h        ; 26h ec
  7584  dw 76A4h        ; 27h Rc
  7586  dw 76A8h        ; 28h Gc
  7588  dw 76ACh        ; 29h g
  758A  dw 76AFh        ; 2Ah Me
  758C  dw 76B3h        ; 2Bh Mp
  758E  dw 76B7h        ; 2Ch Mn
  7590  dw 76BBh        ; 2Dh μ0
  7592  dw 76BFh        ; 2Eh ε0
  7594  dw 76C3h        ; 2Fh h
  7596  dw 76C6h        ; 30h c
  7598  dw 76C9h        ; 31h u
  759A  dw 76CCh        ; 32h e
  759C  dw 76CFh        ; 33h xStat
  759E  dw 76D6h        ; 34h yStat
  75A0  dw 76DDh        ; 35h fStat
  75A2  dw 76E4h        ; 36h TblStart
  75A4  dw 76EEh        ; 37h ΔTbl
  75A6  dw 76F4h        ; 38h fldRes
  75A8  dw 76FCh        ; 39h EStep
  75AA  dw 7703h        ; 3Ah dTime
  75AC  dw 770Ah        ; 3Bh xRes
  75AE  dw 7710h        ; 3Ch zxRes
  75B0  dw 7717h        ; 3Dh FldPic

; Noms des variables intégrées, chacun suivi de son numéro
  75B2  db 7Ah,78h,53h,63h,6Ch,00h   ; zxScl
  75B8  db 00h             ; code du nom qui précède
  75B9  db 7Ah,79h,53h,63h,6Ch,00h   ; zyScl
  75BF  db 01h             ; code du nom qui précède
  75C0  db 78h,53h,63h,6Ch,00h   ; xScl
  75C5  db 02h             ; code du nom qui précède
  75C6  db 79h,53h,63h,6Ch,00h   ; yScl
  75CB  db 03h             ; code du nom qui précède
  75CC  db 78h,4Dh,69h,6Eh,00h   ; xMin
  75D1  db 04h             ; code du nom qui précède
  75D2  db 78h,4Dh,61h,78h,00h   ; xMax
  75D7  db 05h             ; code du nom qui précède
  75D8  db 79h,4Dh,69h,6Eh,00h   ; yMin
  75DD  db 06h             ; code du nom qui précède
  75DE  db 79h,4Dh,61h,78h,00h   ; yMax
  75E3  db 07h             ; code du nom qui précède
  75E4  db 74h,4Dh,69h,6Eh,00h   ; tMin
  75E9  db 08h             ; code du nom qui précède
  75EA  db 74h,4Dh,61h,78h,00h   ; tMax
  75EF  db 09h             ; code du nom qui précède
  75F0  db 74h,53h,74h,65h,70h,00h   ; tStep
  75F6  db 0Ah             ; code du nom qui précède
  75F7  db C1h,53h,74h,65h,70h,00h   ; θStep
  75FD  db 0Bh             ; code du nom qui précède
  75FE  db 7Ah,74h,53h,74h,65h,70h,00h   ; ztStep
  7605  db 0Ch             ; code du nom qui précède
  7606  db 7Ah,C1h,53h,74h,65h,70h,00h   ; zθStep
  760D  db 0Dh             ; code du nom qui précède
  760E  db 74h,50h,6Ch,6Fh,74h,00h   ; tPlot
  7614  db 0Eh             ; code du nom qui précède
  7615  db C1h,4Dh,69h,6Eh,00h   ; θMin
  761A  db 0Fh             ; code du nom qui précède
  761B  db C1h,4Dh,61h,78h,00h   ; θMax
  7620  db 10h             ; code du nom qui précède
  7621  db 7Ah,78h,4Dh,69h,6Eh,00h   ; zxMin
  7627  db 11h             ; code du nom qui précède
  7628  db 7Ah,78h,4Dh,61h,78h,00h   ; zxMax
  762E  db 12h             ; code du nom qui précède
  762F  db 7Ah,79h,4Dh,69h,6Eh,00h   ; zyMin
  7635  db 13h             ; code du nom qui précède
  7636  db 7Ah,79h,4Dh,61h,78h,00h   ; zyMax
  763C  db 14h             ; code du nom qui précède
  763D  db 7Ah,74h,50h,6Ch,6Fh,74h,00h   ; ztPlot
  7644  db 15h             ; code du nom qui précède
  7645  db 7Ah,C1h,4Dh,69h,6Eh,00h   ; zθMin
  764B  db 16h             ; code du nom qui précède
  764C  db 7Ah,C1h,4Dh,61h,78h,00h   ; zθMax
  7652  db 17h             ; code du nom qui précède
  7653  db 7Ah,74h,4Dh,69h,6Eh,00h   ; ztMin
  7659  db 18h             ; code du nom qui précède
  765A  db 7Ah,74h,4Dh,61h,78h,00h   ; ztMax
  7660  db 19h             ; code du nom qui précède
  7661  db 6Ch,6Fh,77h,65h,72h,00h   ; lower
  7667  db 1Ah             ; code du nom qui précède
  7668  db 75h,70h,70h,65h,72h,00h   ; upper
  766E  db 1Bh             ; code du nom qui précède
  766F  db BEh,78h,00h   ; Δx
  7672  db 1Ch             ; code du nom qui précède
  7673  db BEh,79h,00h   ; Δy
  7676  db 1Dh             ; code du nom qui précède
  7677  db 78h,46h,61h,63h,74h,00h   ; xFact
  767D  db 1Eh             ; code du nom qui précède
  767E  db 79h,46h,61h,63h,74h,00h   ; yFact
  7684  db 1Fh             ; code du nom qui précède
  7685  db 64h,69h,66h,54h,6Fh,6Ch,00h   ; difTol
  768C  db 20h             ; code du nom qui précède
  768D  db 74h,6Fh,6Ch,00h   ; tol
  7691  db 21h             ; code du nom qui précède
  7692  db BFh,00h   ; δ
  7694  db 22h             ; code du nom qui précède
  7695  db 4Eh,61h,00h   ; Na
  7698  db 23h             ; code du nom qui précède
  7699  db 6Bh,00h   ; k
  769B  db 24h             ; code du nom qui précède
  769C  db 43h,63h,00h   ; Cc
  769F  db 25h             ; code du nom qui précède
  76A0  db 65h,63h,00h   ; ec
  76A3  db 26h             ; code du nom qui précède
  76A4  db 52h,63h,00h   ; Rc
  76A7  db 27h             ; code du nom qui précède
  76A8  db 47h,63h,00h   ; Gc
  76AB  db 28h             ; code du nom qui précède
  76AC  db 67h,00h   ; g
  76AE  db 29h             ; code du nom qui précède
  76AF  db 4Dh,65h,00h   ; Me
  76B2  db 2Ah             ; code du nom qui précède
  76B3  db 4Dh,70h,00h   ; Mp
  76B6  db 2Bh             ; code du nom qui précède
  76B7  db 4Dh,6Eh,00h   ; Mn
  76BA  db 2Ch             ; code du nom qui précède
  76BB  db C3h,30h,00h   ; μ0
  76BE  db 2Dh             ; code du nom qui précède
  76BF  db C0h,30h,00h   ; ε0
  76C2  db 2Eh             ; code du nom qui précède
  76C3  db 68h,00h   ; h
  76C5  db 2Fh             ; code du nom qui précède
  76C6  db 63h,00h   ; c
  76C8  db 30h             ; code du nom qui précède
  76C9  db 75h,00h   ; u
  76CB  db 31h             ; code du nom qui précède
  76CC  db 65h,00h   ; e
  76CE  db 32h             ; code du nom qui précède
  76CF  db 78h,53h,74h,61h,74h,00h   ; xStat
  76D5  db 33h             ; code du nom qui précède
  76D6  db 79h,53h,74h,61h,74h,00h   ; yStat
  76DC  db 34h             ; code du nom qui précède
  76DD  db 66h,53h,74h,61h,74h,00h   ; fStat
  76E3  db 35h             ; code du nom qui précède
  76E4  db 54h,62h,6Ch,53h,74h,61h,72h,74h,00h   ; TblStart
  76ED  db 36h             ; code du nom qui précède
  76EE  db BEh,54h,62h,6Ch,00h   ; ΔTbl
  76F3  db 37h             ; code du nom qui précède
  76F4  db 66h,6Ch,64h,52h,65h,73h,00h   ; fldRes
  76FB  db 38h             ; code du nom qui précède
  76FC  db 45h,53h,74h,65h,70h,00h   ; EStep
  7702  db 39h             ; code du nom qui précède
  7703  db 64h,54h,69h,6Dh,65h,00h   ; dTime
  7709  db 3Ah             ; code du nom qui précède
  770A  db 78h,52h,65h,73h,00h   ; xRes
  770F  db 3Bh             ; code du nom qui précède
  7710  db 7Ah,78h,52h,65h,73h,00h   ; zxRes
  7716  db 3Ch             ; code du nom qui précède
  7717  db 46h,6Ch,64h,50h,69h,63h,00h   ; FldPic
  771E  db 3Dh             ; code du nom qui précède

; Index alphabétique des variables intégrées (62 adresses)
  771F  dw 769Ch        ; Cc
  7721  dw 76FCh        ; EStep
  7723  dw 7717h        ; FldPic
  7725  dw 76A8h        ; Gc
  7727  dw 76AFh        ; Me
  7729  dw 76B7h        ; Mn
  772B  dw 76B3h        ; Mp
  772D  dw 7695h        ; Na
  772F  dw 76A4h        ; Rc
  7731  dw 76E4h        ; TblStart
  7733  dw 76C6h        ; c
  7735  dw 7703h        ; dTime
  7737  dw 7685h        ; difTol
  7739  dw 76CCh        ; e
  773B  dw 76A0h        ; ec
  773D  dw 76DDh        ; fStat
  773F  dw 76F4h        ; fldRes
  7741  dw 76ACh        ; g
  7743  dw 76C3h        ; h
  7745  dw 7699h        ; k
  7747  dw 7661h        ; lower
  7749  dw 75EAh        ; tMax
  774B  dw 75E4h        ; tMin
  774D  dw 760Eh        ; tPlot
  774F  dw 75F0h        ; tStep
  7751  dw 768Dh        ; tol
  7753  dw 76C9h        ; u
  7755  dw 7668h        ; upper
  7757  dw 7677h        ; xFact
  7759  dw 75D2h        ; xMax
  775B  dw 75CCh        ; xMin
  775D  dw 770Ah        ; xRes
  775F  dw 75C0h        ; xScl
  7761  dw 76CFh        ; xStat
  7763  dw 767Eh        ; yFact
  7765  dw 75DEh        ; yMax
  7767  dw 75D8h        ; yMin
  7769  dw 75C6h        ; yScl
  776B  dw 76D6h        ; yStat
  776D  dw 765Ah        ; ztMax
  776F  dw 7653h        ; ztMin
  7771  dw 763Dh        ; ztPlot
  7773  dw 75FEh        ; ztStep
  7775  dw 7628h        ; zxMax
  7777  dw 7621h        ; zxMin
  7779  dw 7710h        ; zxRes
  777B  dw 75B2h        ; zxScl
  777D  dw 7636h        ; zyMax
  777F  dw 762Fh        ; zyMin
  7781  dw 75B9h        ; zyScl
  7783  dw 764Ch        ; zθMax
  7785  dw 7645h        ; zθMin
  7787  dw 7606h        ; zθStep
  7789  dw 76EEh        ; ΔTbl
  778B  dw 766Fh        ; Δx
  778D  dw 7673h        ; Δy
  778F  dw 7692h        ; δ
  7791  dw 76BFh        ; ε0
  7793  dw 761Bh        ; θMax
  7795  dw 7615h        ; θMin
  7797  dw 75F7h        ; θStep
  7799  dw 76BBh        ; μ0

; Noms de résultats statistiques
  779B  db 6Dh,61h,78h,58h,00h   ; maxX
  77A0  db 6Dh,61h,78h,59h,00h   ; maxY
  77A5  db 6Dh,69h,6Eh,58h,00h   ; minX
  77AA  db 6Dh,69h,6Eh,59h,00h   ; minY
  77AF  db 51h,72h,74h,6Ch,31h,00h   ; Qrtl1
  77B5  db 51h,72h,74h,6Ch,33h,00h   ; Qrtl3
  77BB  db 4Dh,65h,64h,00h   ; Med
  77BF  db 74h,6Fh,6Ch,4Dh,65h,74h,00h   ; tolMet

; Index alphabétique de ces huit noms
  77C6  dw 77BBh        ; Med
  77C8  dw 77AFh        ; Qrtl1
  77CA  dw 77B5h        ; Qrtl3
  77CC  dw 779Bh        ; maxX
  77CE  dw 77A0h        ; maxY
  77D0  dw 77A5h        ; minX
  77D2  dw 77AAh        ; minY
  77D4  dw 77BFh        ; tolMet

; Codes de jetons rendus par l'analyseur de texte (indice = numéro de l'état final)
  77D6  db 44h,44h,44h,44h,44h,44h,44h,44h,44h,32h,3Bh,3Bh,3Ch,3Ch,3Ch,3Ch
  77E6  db 3Ch,3Ch,3Ch,3Ch,3Ch,3Ch,3Ch,3Ch,2Dh,06h,03h,09h,05h,0Ah,07h,08h
  77F6  db 02h,01h,04h,3Eh,A0h,49h,4Ah,2Eh,48h,47h,4Bh,53h,55h,54h,A1h,0Bh
  7806  db A9h,A7h,46h,45h,10h,11h,70h,60h,2Fh,61h,71h,6Eh,51h,50h,3Fh,52h
  7816  db ADh,B3h,E5h,EDh,E4h,C5h,C6h,ABh,B1h,EEh,AFh,B5h,0Ch,0Dh,F0h,0Eh
  7826  db 0Fh,42h,F1h,33h,33h,6Fh,00h,FFh,FFh

; Huit ensembles de caractères de 32 octets, un bit par caractère : chiffres binaires, octaux, décimaux, hexadécimaux, lettres, lettres et chiffres, chiffres 1 à 9, chiffres 0 à 5
  782F  db 00h,00h,00h,00h,00h,00h,03h,00h,00h,00h,00h,00h,00h,00h,00h,00h
  783F  db 00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h
  784F  db 00h,00h,00h,00h,00h,00h,FFh,00h,00h,00h,00h,00h,00h,00h,00h,00h
  785F  db 00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h
  786F  db 00h,00h,00h,00h,00h,00h,FFh,03h,00h,00h,00h,00h,00h,00h,00h,00h
  787F  db 00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h
  788F  db 00h,FCh,00h,00h,00h,00h,FFh,03h,00h,00h,00h,00h,00h,00h,00h,00h
  789F  db 00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h
  78AF  db 00h,00h,00h,00h,00h,00h,00h,00h,FEh,FFh,FFh,07h,FEh,FFh,FFh,07h
  78BF  db 00h,FCh,FFh,FFh,FFh,FFh,3Fh,F8h,EFh,07h,10h,00h,00h,00h,00h,00h
  78CF  db 00h,FCh,00h,00h,00h,00h,FFh,03h,FEh,FFh,FFh,07h,FEh,FFh,FFh,07h
  78DF  db 04h,FCh,FFh,FFh,FFh,FFh,3Fh,F8h,EFh,07h,3Eh,00h,00h,00h,00h,00h
  78EF  db 00h,00h,00h,00h,00h,00h,FEh,03h,00h,00h,00h,00h,00h,00h,00h,00h
  78FF  db 00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h
  790F  db 00h,00h,00h,00h,00h,00h,3Fh,00h,00h,00h,00h,00h,00h,00h,00h,00h
  791F  db 00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h

; Programme de l'analyseur de texte (601Fh) : 539 instructions de 2 octets, opération dans les 4 bits bas, argument signé dans les 12 bits hauts
  792F  dw 0061h        ; alternative : garde la position, essaie la suite, sinon reprend en 7935h
  7931  dw 0006h        ; le caractère suivant doit être dans l'ensemble 0
  7933  dw FFF1h        ; avance tant que le caractère est dans le dernier ensemble testé
  7935  dw 0021h        ; alternative : garde la position, essaie la suite, sinon reprend en 7937h
  7937  dw 0015h        ; le caractère suivant doit être ᵇ (01h)
  7939  dw 0014h        ; retient le résultat 1 si la lecture est allée plus loin, puis revient à la dernière alternative
  793B  dw 0061h        ; alternative : garde la position, essaie la suite, sinon reprend en 7941h
  793D  dw 0016h        ; le caractère suivant doit être dans l'ensemble 1
  793F  dw FFF1h        ; avance tant que le caractère est dans le dernier ensemble testé
  7941  dw 0021h        ; alternative : garde la position, essaie la suite, sinon reprend en 7943h
  7943  dw 0025h        ; le caractère suivant doit être ᵒ (02h)
  7945  dw 0024h        ; retient le résultat 2 si la lecture est allée plus loin, puis revient à la dernière alternative
  7947  dw 00C1h        ; alternative : garde la position, essaie la suite, sinon reprend en 7953h
  7949  dw 0026h        ; le caractère suivant doit être dans l'ensemble 2
  794B  dw FFF1h        ; avance tant que le caractère est dans le dernier ensemble testé
  794D  dw 0061h        ; alternative : garde la position, essaie la suite, sinon reprend en 7953h
  794F  dw 01B5h        ; le caractère suivant doit être ᴇ (1Bh)
  7951  dw 0021h        ; alternative : garde la position, essaie la suite, sinon reprend en 7953h
  7953  dw 01A5h        ; le caractère suivant doit être ⁻ (1Ah)
  7955  dw 0026h        ; le caractère suivant doit être dans l'ensemble 2
  7957  dw FFF1h        ; avance tant que le caractère est dans le dernier ensemble testé
  7959  dw 0021h        ; alternative : garde la position, essaie la suite, sinon reprend en 795Bh
  795B  dw 0035h        ; le caractère suivant doit être ᵈ (03h)
  795D  dw 0034h        ; retient le résultat 3 si la lecture est allée plus loin, puis revient à la dernière alternative
  795F  dw 0091h        ; alternative : garde la position, essaie la suite, sinon reprend en 7968h
  7961  dw 01B5h        ; le caractère suivant doit être ᴇ (1Bh)
  7963  dw 0021h        ; alternative : garde la position, essaie la suite, sinon reprend en 7965h
  7965  dw 01A5h        ; le caractère suivant doit être ⁻ (1Ah)
  7967  dw 0026h        ; le caractère suivant doit être dans l'ensemble 2
  7969  dw FFF1h        ; avance tant que le caractère est dans le dernier ensemble testé
  796B  dw 0021h        ; alternative : garde la position, essaie la suite, sinon reprend en 796Dh
  796D  dw 0035h        ; le caractère suivant doit être ᵈ (03h)
  796F  dw 0044h        ; retient le résultat 4 si la lecture est allée plus loin, puis revient à la dernière alternative
  7971  dw 0061h        ; alternative : garde la position, essaie la suite, sinon reprend en 7977h
  7973  dw 0036h        ; le caractère suivant doit être dans l'ensemble 3
  7975  dw FFF1h        ; avance tant que le caractère est dans le dernier ensemble testé
  7977  dw 0021h        ; alternative : garde la position, essaie la suite, sinon reprend en 7979h
  7979  dw 0045h        ; le caractère suivant doit être ʰ (04h)
  797B  dw 0054h        ; retient le résultat 5 si la lecture est allée plus loin, puis revient à la dernière alternative
  797D  dw 00D1h        ; alternative : garde la position, essaie la suite, sinon reprend en 798Ah
  797F  dw 0026h        ; le caractère suivant doit être dans l'ensemble 2
  7981  dw FFF1h        ; avance tant que le caractère est dans le dernier ensemble testé
  7983  dw 02E5h        ; le caractère suivant doit être . (2Eh)
  7985  dw 0061h        ; alternative : garde la position, essaie la suite, sinon reprend en 798Bh
  7987  dw 01B5h        ; le caractère suivant doit être ᴇ (1Bh)
  7989  dw 0021h        ; alternative : garde la position, essaie la suite, sinon reprend en 798Bh
  798B  dw 01A5h        ; le caractère suivant doit être ⁻ (1Ah)
  798D  dw 0026h        ; le caractère suivant doit être dans l'ensemble 2
  798F  dw FFF1h        ; avance tant que le caractère est dans le dernier ensemble testé
  7991  dw 0021h        ; alternative : garde la position, essaie la suite, sinon reprend en 7993h
  7993  dw 0035h        ; le caractère suivant doit être ᵈ (03h)
  7995  dw 0064h        ; retient le résultat 6 si la lecture est allée plus loin, puis revient à la dernière alternative
  7997  dw 00D1h        ; alternative : garde la position, essaie la suite, sinon reprend en 79A4h
  7999  dw 02E5h        ; le caractère suivant doit être . (2Eh)
  799B  dw 0026h        ; le caractère suivant doit être dans l'ensemble 2
  799D  dw FFF1h        ; avance tant que le caractère est dans le dernier ensemble testé
  799F  dw 0061h        ; alternative : garde la position, essaie la suite, sinon reprend en 79A5h
  79A1  dw 01B5h        ; le caractère suivant doit être ᴇ (1Bh)
  79A3  dw 0021h        ; alternative : garde la position, essaie la suite, sinon reprend en 79A5h
  79A5  dw 01A5h        ; le caractère suivant doit être ⁻ (1Ah)
  79A7  dw 0026h        ; le caractère suivant doit être dans l'ensemble 2
  79A9  dw FFF1h        ; avance tant que le caractère est dans le dernier ensemble testé
  79AB  dw 0021h        ; alternative : garde la position, essaie la suite, sinon reprend en 79ADh
  79AD  dw 0035h        ; le caractère suivant doit être ᵈ (03h)
  79AF  dw 0074h        ; retient le résultat 7 si la lecture est allée plus loin, puis revient à la dernière alternative
  79B1  dw 00F1h        ; alternative : garde la position, essaie la suite, sinon reprend en 79C0h
  79B3  dw 0026h        ; le caractère suivant doit être dans l'ensemble 2
  79B5  dw FFF1h        ; avance tant que le caractère est dans le dernier ensemble testé
  79B7  dw 02E5h        ; le caractère suivant doit être . (2Eh)
  79B9  dw 0026h        ; le caractère suivant doit être dans l'ensemble 2
  79BB  dw FFF1h        ; avance tant que le caractère est dans le dernier ensemble testé
  79BD  dw 0061h        ; alternative : garde la position, essaie la suite, sinon reprend en 79C3h
  79BF  dw 01B5h        ; le caractère suivant doit être ᴇ (1Bh)
  79C1  dw 0021h        ; alternative : garde la position, essaie la suite, sinon reprend en 79C3h
  79C3  dw 01A5h        ; le caractère suivant doit être ⁻ (1Ah)
  79C5  dw 0026h        ; le caractère suivant doit être dans l'ensemble 2
  79C7  dw FFF1h        ; avance tant que le caractère est dans le dernier ensemble testé
  79C9  dw 0021h        ; alternative : garde la position, essaie la suite, sinon reprend en 79CBh
  79CB  dw 0035h        ; le caractère suivant doit être ᵈ (03h)
  79CD  dw 0084h        ; retient le résultat 8 si la lecture est allée plus loin, puis revient à la dernière alternative
  79CF  dw 0221h        ; alternative : garde la position, essaie la suite, sinon reprend en 79F1h
  79D1  dw 0026h        ; le caractère suivant doit être dans l'ensemble 2
  79D3  dw 00A1h        ; alternative : garde la position, essaie la suite, sinon reprend en 79DDh
  79D5  dw 0026h        ; le caractère suivant doit être dans l'ensemble 2
  79D7  dw 0081h        ; alternative : garde la position, essaie la suite, sinon reprend en 79DFh
  79D9  dw 0026h        ; le caractère suivant doit être dans l'ensemble 2
  79DB  dw 0061h        ; alternative : garde la position, essaie la suite, sinon reprend en 79E1h
  79DD  dw 0026h        ; le caractère suivant doit être dans l'ensemble 2
  79DF  dw 0041h        ; alternative : garde la position, essaie la suite, sinon reprend en 79E3h
  79E1  dw 0026h        ; le caractère suivant doit être dans l'ensemble 2
  79E3  dw 0021h        ; alternative : garde la position, essaie la suite, sinon reprend en 79E5h
  79E5  dw 0026h        ; le caractère suivant doit être dans l'ensemble 2
  79E7  dw 0275h        ; le caractère suivant doit être ' (27h)
  79E9  dw 0141h        ; alternative : garde la position, essaie la suite, sinon reprend en 79FDh
  79EB  dw 0021h        ; alternative : garde la position, essaie la suite, sinon reprend en 79EDh
  79ED  dw 0076h        ; le caractère suivant doit être dans l'ensemble 7
  79EF  dw 0026h        ; le caractère suivant doit être dans l'ensemble 2
  79F1  dw 0275h        ; le caractère suivant doit être ' (27h)
  79F3  dw 00F1h        ; alternative : garde la position, essaie la suite, sinon reprend en 7A02h
  79F5  dw 00A1h        ; alternative : garde la position, essaie la suite, sinon reprend en 79FFh
  79F7  dw 0021h        ; alternative : garde la position, essaie la suite, sinon reprend en 79F9h
  79F9  dw 0076h        ; le caractère suivant doit être dans l'ensemble 7
  79FB  dw 0026h        ; le caractère suivant doit être dans l'ensemble 2
  79FD  dw 0051h        ; alternative : garde la position, essaie la suite, sinon reprend en 7A02h
  79FF  dw 02E5h        ; le caractère suivant doit être . (2Eh)
  7A01  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7A04h
  7A03  dw 0026h        ; le caractère suivant doit être dans l'ensemble 2
  7A05  dw FFF1h        ; avance tant que le caractère est dans le dernier ensemble testé
  7A07  dw 0042h        ; saut en 7A0Bh
  7A09  dw 02E5h        ; le caractère suivant doit être . (2Eh)
  7A0B  dw 0026h        ; le caractère suivant doit être dans l'ensemble 2
  7A0D  dw FFF1h        ; avance tant que le caractère est dans le dernier ensemble testé
  7A0F  dw 0275h        ; le caractère suivant doit être ' (27h)
  7A11  dw 0094h        ; retient le résultat 9 si la lecture est allée plus loin, puis revient à la dernière alternative
  7A13  dw 01F1h        ; alternative : garde la position, essaie la suite, sinon reprend en 7A32h
  7A15  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7A18h
  7A17  dw 0725h        ; le caractère suivant doit être r (72h)
  7A19  dw 01B2h        ; saut en 7A34h
  7A1B  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7A1Eh
  7A1D  dw 0745h        ; le caractère suivant doit être t (74h)
  7A1F  dw 0182h        ; saut en 7A37h
  7A21  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7A24h
  7A23  dw 0785h        ; le caractère suivant doit être x (78h)
  7A25  dw 0152h        ; saut en 7A3Ah
  7A27  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7A2Ah
  7A29  dw 0795h        ; le caractère suivant doit être y (79h)
  7A2B  dw 0122h        ; saut en 7A3Dh
  7A2D  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7A30h
  7A2F  dw 0C15h        ; le caractère suivant doit être θ (C1h)
  7A31  dw 00F2h        ; saut en 7A40h
  7A33  dw 0061h        ; alternative : garde la position, essaie la suite, sinon reprend en 7A39h
  7A35  dw 0515h        ; le caractère suivant doit être Q (51h)
  7A37  dw 0021h        ; alternative : garde la position, essaie la suite, sinon reprend en 7A39h
  7A39  dw 0495h        ; le caractère suivant doit être I (49h)
  7A3B  dw 0066h        ; le caractère suivant doit être dans l'ensemble 6
  7A3D  dw 0092h        ; saut en 7A46h
  7A3F  dw 0051h        ; alternative : garde la position, essaie la suite, sinon reprend en 7A44h
  7A41  dw 0655h        ; le caractère suivant doit être e (65h)
  7A43  dw 0715h        ; le caractère suivant doit être q (71h)
  7A45  dw 06E5h        ; le caractère suivant doit être n (6Eh)
  7A47  dw 0042h        ; saut en 7A4Bh
  7A49  dw 0655h        ; le caractère suivant doit être e (65h)
  7A4B  dw 0785h        ; le caractère suivant doit être x (78h)
  7A4D  dw 0705h        ; le caractère suivant doit être p (70h)
  7A4F  dw 00A4h        ; retient le résultat 10 si la lecture est allée plus loin, puis revient à la dernière alternative
  7A51  dw 00F1h        ; alternative : garde la position, essaie la suite, sinon reprend en 7A60h
  7A53  dw 0041h        ; alternative : garde la position, essaie la suite, sinon reprend en 7A57h
  7A55  dw 0785h        ; le caractère suivant doit être x (78h)
  7A57  dw 0745h        ; le caractère suivant doit être t (74h)
  7A59  dw 0072h        ; saut en 7A60h
  7A5B  dw 0051h        ; alternative : garde la position, essaie la suite, sinon reprend en 7A60h
  7A5D  dw 0795h        ; le caractère suivant doit être y (79h)
  7A5F  dw 0021h        ; alternative : garde la position, essaie la suite, sinon reprend en 7A61h
  7A61  dw 0745h        ; le caractère suivant doit être t (74h)
  7A63  dw 0022h        ; saut en 7A65h
  7A65  dw 0725h        ; le caractère suivant doit être r (72h)
  7A67  dw 0066h        ; le caractère suivant doit être dans l'ensemble 6
  7A69  dw 0021h        ; alternative : garde la position, essaie la suite, sinon reprend en 7A6Bh
  7A6B  dw 0026h        ; le caractère suivant doit être dans l'ensemble 2
  7A6D  dw 00B4h        ; retient le résultat 11 si la lecture est allée plus loin, puis revient à la dernière alternative
  7A6F  dw 0051h        ; alternative : garde la position, essaie la suite, sinon reprend en 7A74h
  7A71  dw 0515h        ; le caractère suivant doit être Q (51h)
  7A73  dw 0275h        ; le caractère suivant doit être ' (27h)
  7A75  dw 0066h        ; le caractère suivant doit être dans l'ensemble 6
  7A77  dw 00C4h        ; retient le résultat 12 si la lecture est allée plus loin, puis revient à la dernière alternative
  7A79  dw 00D1h        ; alternative : garde la position, essaie la suite, sinon reprend en 7A86h
  7A7B  dw 0C65h        ; le caractère suivant doit être Σ (C6h)
  7A7D  dw 0041h        ; alternative : garde la position, essaie la suite, sinon reprend en 7A81h
  7A7F  dw 0785h        ; le caractère suivant doit être x (78h)
  7A81  dw 0795h        ; le caractère suivant doit être y (79h)
  7A83  dw 0072h        ; saut en 7A8Ah
  7A85  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7A88h
  7A87  dw 0785h        ; le caractère suivant doit être x (78h)
  7A89  dw 0022h        ; saut en 7A8Bh
  7A8B  dw 0795h        ; le caractère suivant doit être y (79h)
  7A8D  dw 0021h        ; alternative : garde la position, essaie la suite, sinon reprend en 7A8Fh
  7A8F  dw 0125h        ; le caractère suivant doit être ² (12h)
  7A91  dw 00D4h        ; retient le résultat 13 si la lecture est allée plus loin, puis revient à la dernière alternative
  7A93  dw 00A1h        ; alternative : garde la position, essaie la suite, sinon reprend en 7A9Dh
  7A95  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7A98h
  7A97  dw 0C75h        ; le caractère suivant doit être σ (C7h)
  7A99  dw 0022h        ; saut en 7A9Bh
  7A9B  dw 0535h        ; le caractère suivant doit être S (53h)
  7A9D  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7AA0h
  7A9F  dw 0785h        ; le caractère suivant doit être x (78h)
  7AA1  dw 0022h        ; saut en 7AA3h
  7AA3  dw 0795h        ; le caractère suivant doit être y (79h)
  7AA5  dw 00E4h        ; retient le résultat 14 si la lecture est allée plus loin, puis revient à la dernière alternative
  7AA7  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7AAAh
  7AA9  dw 0CB5h        ; le caractère suivant doit être x̄ (CBh)
  7AAB  dw 00F4h        ; retient le résultat 15 si la lecture est allée plus loin, puis revient à la dernière alternative
  7AAD  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7AB0h
  7AAF  dw 0CC5h        ; le caractère suivant doit être ȳ (CCh)
  7AB1  dw 0104h        ; retient le résultat 16 si la lecture est allée plus loin, puis revient à la dernière alternative
  7AB3  dw 0051h        ; alternative : garde la position, essaie la suite, sinon reprend en 7AB8h
  7AB5  dw 0415h        ; le caractère suivant doit être A (41h)
  7AB7  dw 06E5h        ; le caractère suivant doit être n (6Eh)
  7AB9  dw 0735h        ; le caractère suivant doit être s (73h)
  7ABB  dw 0114h        ; retient le résultat 17 si la lecture est allée plus loin, puis revient à la dernière alternative
  7ABD  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7AC0h
  7ABF  dw 0615h        ; le caractère suivant doit être a (61h)
  7AC1  dw 0124h        ; retient le résultat 18 si la lecture est allée plus loin, puis revient à la dernière alternative
  7AC3  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7AC6h
  7AC5  dw 0625h        ; le caractère suivant doit être b (62h)
  7AC7  dw 0134h        ; retient le résultat 19 si la lecture est allée plus loin, puis revient à la dernière alternative
  7AC9  dw 0061h        ; alternative : garde la position, essaie la suite, sinon reprend en 7ACFh
  7ACB  dw 0635h        ; le caractère suivant doit être c (63h)
  7ACD  dw 06F5h        ; le caractère suivant doit être o (6Fh)
  7ACF  dw 0725h        ; le caractère suivant doit être r (72h)
  7AD1  dw 0725h        ; le caractère suivant doit être r (72h)
  7AD3  dw 0144h        ; retient le résultat 20 si la lecture est allée plus loin, puis revient à la dernière alternative
  7AD5  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7AD8h
  7AD7  dw 06E5h        ; le caractère suivant doit être n (6Eh)
  7AD9  dw 0154h        ; retient le résultat 21 si la lecture est allée plus loin, puis revient à la dernière alternative
  7ADB  dw 0071h        ; alternative : garde la position, essaie la suite, sinon reprend en 7AE2h
  7ADD  dw 0525h        ; le caractère suivant doit être R (52h)
  7ADF  dw 0655h        ; le caractère suivant doit être e (65h)
  7AE1  dw 0675h        ; le caractère suivant doit être g (67h)
  7AE3  dw 0455h        ; le caractère suivant doit être E (45h)
  7AE5  dw 0715h        ; le caractère suivant doit être q (71h)
  7AE7  dw 0164h        ; retient le résultat 22 si la lecture est allée plus loin, puis revient à la dernière alternative
  7AE9  dw 0071h        ; alternative : garde la position, essaie la suite, sinon reprend en 7AF0h
  7AEB  dw 0505h        ; le caractère suivant doit être P (50h)
  7AED  dw 0525h        ; le caractère suivant doit être R (52h)
  7AEF  dw 0655h        ; le caractère suivant doit être e (65h)
  7AF1  dw 0675h        ; le caractère suivant doit être g (67h)
  7AF3  dw 0435h        ; le caractère suivant doit être C (43h)
  7AF5  dw 0174h        ; retient le résultat 23 si la lecture est allée plus loin, puis revient à la dernière alternative
  7AF7  dw 00A1h        ; alternative : garde la position, essaie la suite, sinon reprend en 7B01h
  7AF9  dw 0665h        ; le caractère suivant doit être f (66h)
  7AFB  dw 06E5h        ; le caractère suivant doit être n (6Eh)
  7AFD  dw 0495h        ; le caractère suivant doit être I (49h)
  7AFF  dw 06E5h        ; le caractère suivant doit être n (6Eh)
  7B01  dw 0745h        ; le caractère suivant doit être t (74h)
  7B03  dw 0455h        ; le caractère suivant doit être E (45h)
  7B05  dw 0725h        ; le caractère suivant doit être r (72h)
  7B07  dw 0725h        ; le caractère suivant doit être r (72h)
  7B09  dw 0184h        ; retient le résultat 24 si la lecture est allée plus loin, puis revient à la dernière alternative
  7B0B  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7B0Eh
  7B0D  dw 0225h        ; le caractère suivant doit être " (22h)
  7B0F  dw 0194h        ; retient le résultat 25 si la lecture est allée plus loin, puis revient à la dernière alternative
  7B11  dw 0071h        ; alternative : garde la position, essaie la suite, sinon reprend en 7B18h
  7B13  dw 0007h        ; compare désormais sans tenir compte des minuscules
  7B15  dw 0055h        ; le caractère suivant doit être ► (05h)
  7B17  dw 0425h        ; le caractère suivant doit être B (42h)
  7B19  dw 0495h        ; le caractère suivant doit être I (49h)
  7B1B  dw 04E5h        ; le caractère suivant doit être N (4Eh)
  7B1D  dw 01A4h        ; retient le résultat 26 si la lecture est allée plus loin, puis revient à la dernière alternative
  7B1F  dw 0071h        ; alternative : garde la position, essaie la suite, sinon reprend en 7B26h
  7B21  dw 0007h        ; compare désormais sans tenir compte des minuscules
  7B23  dw 0055h        ; le caractère suivant doit être ► (05h)
  7B25  dw 0435h        ; le caractère suivant doit être C (43h)
  7B27  dw 0595h        ; le caractère suivant doit être Y (59h)
  7B29  dw 04C5h        ; le caractère suivant doit être L (4Ch)
  7B2B  dw 01B4h        ; retient le résultat 27 si la lecture est allée plus loin, puis revient à la dernière alternative
  7B2D  dw 0071h        ; alternative : garde la position, essaie la suite, sinon reprend en 7B34h
  7B2F  dw 0007h        ; compare désormais sans tenir compte des minuscules
  7B31  dw 0055h        ; le caractère suivant doit être ► (05h)
  7B33  dw 0445h        ; le caractère suivant doit être D (44h)
  7B35  dw 0455h        ; le caractère suivant doit être E (45h)
  7B37  dw 0435h        ; le caractère suivant doit être C (43h)
  7B39  dw 01C4h        ; retient le résultat 28 si la lecture est allée plus loin, puis revient à la dernière alternative
  7B3B  dw 0071h        ; alternative : garde la position, essaie la suite, sinon reprend en 7B42h
  7B3D  dw 0007h        ; compare désormais sans tenir compte des minuscules
  7B3F  dw 0055h        ; le caractère suivant doit être ► (05h)
  7B41  dw 0445h        ; le caractère suivant doit être D (44h)
  7B43  dw 04D5h        ; le caractère suivant doit être M (4Dh)
  7B45  dw 0535h        ; le caractère suivant doit être S (53h)
  7B47  dw 01D4h        ; retient le résultat 29 si la lecture est allée plus loin, puis revient à la dernière alternative
  7B49  dw 0081h        ; alternative : garde la position, essaie la suite, sinon reprend en 7B51h
  7B4B  dw 0007h        ; compare désormais sans tenir compte des minuscules
  7B4D  dw 0055h        ; le caractère suivant doit être ► (05h)
  7B4F  dw 0465h        ; le caractère suivant doit être F (46h)
  7B51  dw 0525h        ; le caractère suivant doit être R (52h)
  7B53  dw 0415h        ; le caractère suivant doit être A (41h)
  7B55  dw 0435h        ; le caractère suivant doit être C (43h)
  7B57  dw 01E4h        ; retient le résultat 30 si la lecture est allée plus loin, puis revient à la dernière alternative
  7B59  dw 0071h        ; alternative : garde la position, essaie la suite, sinon reprend en 7B60h
  7B5B  dw 0007h        ; compare désormais sans tenir compte des minuscules
  7B5D  dw 0055h        ; le caractère suivant doit être ► (05h)
  7B5F  dw 0485h        ; le caractère suivant doit être H (48h)
  7B61  dw 0455h        ; le caractère suivant doit être E (45h)
  7B63  dw 0585h        ; le caractère suivant doit être X (58h)
  7B65  dw 01F4h        ; retient le résultat 31 si la lecture est allée plus loin, puis revient à la dernière alternative
  7B67  dw 0071h        ; alternative : garde la position, essaie la suite, sinon reprend en 7B6Eh
  7B69  dw 0007h        ; compare désormais sans tenir compte des minuscules
  7B6B  dw 0055h        ; le caractère suivant doit être ► (05h)
  7B6D  dw 04F5h        ; le caractère suivant doit être O (4Fh)
  7B6F  dw 0435h        ; le caractère suivant doit être C (43h)
  7B71  dw 0545h        ; le caractère suivant doit être T (54h)
  7B73  dw 0204h        ; retient le résultat 32 si la lecture est allée plus loin, puis revient à la dernière alternative
  7B75  dw 0071h        ; alternative : garde la position, essaie la suite, sinon reprend en 7B7Ch
  7B77  dw 0007h        ; compare désormais sans tenir compte des minuscules
  7B79  dw 0055h        ; le caractère suivant doit être ► (05h)
  7B7B  dw 0505h        ; le caractère suivant doit être P (50h)
  7B7D  dw 04F5h        ; le caractère suivant doit être O (4Fh)
  7B7F  dw 04C5h        ; le caractère suivant doit être L (4Ch)
  7B81  dw 0214h        ; retient le résultat 33 si la lecture est allée plus loin, puis revient à la dernière alternative
  7B83  dw 0071h        ; alternative : garde la position, essaie la suite, sinon reprend en 7B8Ah
  7B85  dw 0007h        ; compare désormais sans tenir compte des minuscules
  7B87  dw 0055h        ; le caractère suivant doit être ► (05h)
  7B89  dw 0525h        ; le caractère suivant doit être R (52h)
  7B8B  dw 0455h        ; le caractère suivant doit être E (45h)
  7B8D  dw 0435h        ; le caractère suivant doit être C (43h)
  7B8F  dw 0224h        ; retient le résultat 34 si la lecture est allée plus loin, puis revient à la dernière alternative
  7B91  dw 0071h        ; alternative : garde la position, essaie la suite, sinon reprend en 7B98h
  7B93  dw 0007h        ; compare désormais sans tenir compte des minuscules
  7B95  dw 0055h        ; le caractère suivant doit être ► (05h)
  7B97  dw 0535h        ; le caractère suivant doit être S (53h)
  7B99  dw 0505h        ; le caractère suivant doit être P (50h)
  7B9B  dw 0485h        ; le caractère suivant doit être H (48h)
  7B9D  dw 0234h        ; retient le résultat 35 si la lecture est allée plus loin, puis revient à la dernière alternative
  7B9F  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7BA2h
  7BA1  dw 0055h        ; le caractère suivant doit être ► (05h)
  7BA3  dw 0244h        ; retient le résultat 36 si la lecture est allée plus loin, puis revient à la dernière alternative
  7BA5  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7BA8h
  7BA7  dw 0105h        ; le caractère suivant doit être √ (10h)
  7BA9  dw 0254h        ; retient le résultat 37 si la lecture est allée plus loin, puis revient à la dernière alternative
  7BAB  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7BAEh
  7BAD  dw 0115h        ; le caractère suivant doit être ⁻¹ (11h)
  7BAF  dw 0264h        ; retient le résultat 38 si la lecture est allée plus loin, puis revient à la dernière alternative
  7BB1  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7BB4h
  7BB3  dw 0125h        ; le caractère suivant doit être ² (12h)
  7BB5  dw 0274h        ; retient le résultat 39 si la lecture est allée plus loin, puis revient à la dernière alternative
  7BB7  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7BBAh
  7BB9  dw 0135h        ; le caractère suivant doit être ∠ (13h)
  7BBB  dw 0284h        ; retient le résultat 40 si la lecture est allée plus loin, puis revient à la dernière alternative
  7BBD  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7BC0h
  7BBF  dw 0145h        ; le caractère suivant doit être ° (14h)
  7BC1  dw 0294h        ; retient le résultat 41 si la lecture est allée plus loin, puis revient à la dernière alternative
  7BC3  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7BC6h
  7BC5  dw 0155h        ; le caractère suivant doit être ʳ (15h)
  7BC7  dw 02A4h        ; retient le résultat 42 si la lecture est allée plus loin, puis revient à la dernière alternative
  7BC9  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7BCCh
  7BCB  dw 0165h        ; le caractère suivant doit être ᵀ (16h)
  7BCD  dw 02B4h        ; retient le résultat 43 si la lecture est allée plus loin, puis revient à la dernière alternative
  7BCF  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7BD2h
  7BD1  dw 0175h        ; le caractère suivant doit être ≤ (17h)
  7BD3  dw 02C4h        ; retient le résultat 44 si la lecture est allée plus loin, puis revient à la dernière alternative
  7BD5  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7BD8h
  7BD7  dw 0185h        ; le caractère suivant doit être ≠ (18h)
  7BD9  dw 02D4h        ; retient le résultat 45 si la lecture est allée plus loin, puis revient à la dernière alternative
  7BDB  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7BDEh
  7BDD  dw 0195h        ; le caractère suivant doit être ≥ (19h)
  7BDF  dw 02E4h        ; retient le résultat 46 si la lecture est allée plus loin, puis revient à la dernière alternative
  7BE1  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7BE4h
  7BE3  dw 01A5h        ; le caractère suivant doit être ⁻ (1Ah)
  7BE5  dw 02F4h        ; retient le résultat 47 si la lecture est allée plus loin, puis revient à la dernière alternative
  7BE7  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7BEAh
  7BE9  dw 01C5h        ; le caractère suivant doit être → (1Ch)
  7BEB  dw 0304h        ; retient le résultat 48 si la lecture est allée plus loin, puis revient à la dernière alternative
  7BED  dw 0041h        ; alternative : garde la position, essaie la suite, sinon reprend en 7BF1h
  7BEF  dw 01D5h        ; le caractère suivant doit être ₁₀ (1Dh)
  7BF1  dw 05E5h        ; le caractère suivant doit être ^ (5Eh)
  7BF3  dw 0314h        ; retient le résultat 49 si la lecture est allée plus loin, puis revient à la dernière alternative
  7BF5  dw 0041h        ; alternative : garde la position, essaie la suite, sinon reprend en 7BF9h
  7BF7  dw 0655h        ; le caractère suivant doit être e (65h)
  7BF9  dw 05E5h        ; le caractère suivant doit être ^ (5Eh)
  7BFB  dw 0324h        ; retient le résultat 50 si la lecture est allée plus loin, puis revient à la dernière alternative
  7BFD  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7C00h
  7BFF  dw 0215h        ; le caractère suivant doit être ! (21h)
  7C01  dw 0334h        ; retient le résultat 51 si la lecture est allée plus loin, puis revient à la dernière alternative
  7C03  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7C06h
  7C05  dw 0255h        ; le caractère suivant doit être % (25h)
  7C07  dw 0344h        ; retient le résultat 52 si la lecture est allée plus loin, puis revient à la dernière alternative
  7C09  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7C0Ch
  7C0B  dw 0285h        ; le caractère suivant doit être ( (28h)
  7C0D  dw 0354h        ; retient le résultat 53 si la lecture est allée plus loin, puis revient à la dernière alternative
  7C0F  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7C12h
  7C11  dw 0295h        ; le caractère suivant doit être ) (29h)
  7C13  dw 0364h        ; retient le résultat 54 si la lecture est allée plus loin, puis revient à la dernière alternative
  7C15  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7C18h
  7C17  dw 02A5h        ; le caractère suivant doit être * (2Ah)
  7C19  dw 0374h        ; retient le résultat 55 si la lecture est allée plus loin, puis revient à la dernière alternative
  7C1B  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7C1Eh
  7C1D  dw 02B5h        ; le caractère suivant doit être + (2Bh)
  7C1F  dw 0384h        ; retient le résultat 56 si la lecture est allée plus loin, puis revient à la dernière alternative
  7C21  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7C24h
  7C23  dw 02C5h        ; le caractère suivant doit être , (2Ch)
  7C25  dw 0394h        ; retient le résultat 57 si la lecture est allée plus loin, puis revient à la dernière alternative
  7C27  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7C2Ah
  7C29  dw 02D5h        ; le caractère suivant doit être - (2Dh)
  7C2B  dw 03A4h        ; retient le résultat 58 si la lecture est allée plus loin, puis revient à la dernière alternative
  7C2D  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7C30h
  7C2F  dw 02F5h        ; le caractère suivant doit être / (2Fh)
  7C31  dw 03B4h        ; retient le résultat 59 si la lecture est allée plus loin, puis revient à la dernière alternative
  7C33  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7C36h
  7C35  dw 03A5h        ; le caractère suivant doit être : (3Ah)
  7C37  dw 03C4h        ; retient le résultat 60 si la lecture est allée plus loin, puis revient à la dernière alternative
  7C39  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7C3Ch
  7C3B  dw 03C5h        ; le caractère suivant doit être < (3Ch)
  7C3D  dw 03D4h        ; retient le résultat 61 si la lecture est allée plus loin, puis revient à la dernière alternative
  7C3F  dw 0041h        ; alternative : garde la position, essaie la suite, sinon reprend en 7C43h
  7C41  dw 03D5h        ; le caractère suivant doit être = (3Dh)
  7C43  dw 03D5h        ; le caractère suivant doit être = (3Dh)
  7C45  dw 03E4h        ; retient le résultat 62 si la lecture est allée plus loin, puis revient à la dernière alternative
  7C47  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7C4Ah
  7C49  dw 03D5h        ; le caractère suivant doit être = (3Dh)
  7C4B  dw 03F4h        ; retient le résultat 63 si la lecture est allée plus loin, puis revient à la dernière alternative
  7C4D  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7C50h
  7C4F  dw 03E5h        ; le caractère suivant doit être > (3Eh)
  7C51  dw 0404h        ; retient le résultat 64 si la lecture est allée plus loin, puis revient à la dernière alternative
  7C53  dw 0071h        ; alternative : garde la position, essaie la suite, sinon reprend en 7C5Ah
  7C55  dw 0007h        ; compare désormais sans tenir compte des minuscules
  7C57  dw 0435h        ; le caractère suivant doit être C (43h)
  7C59  dw 04F5h        ; le caractère suivant doit être O (4Fh)
  7C5B  dw 0535h        ; le caractère suivant doit être S (53h)
  7C5D  dw 0115h        ; le caractère suivant doit être ⁻¹ (11h)
  7C5F  dw 0414h        ; retient le résultat 65 si la lecture est allée plus loin, puis revient à la dernière alternative
  7C61  dw 0081h        ; alternative : garde la position, essaie la suite, sinon reprend en 7C69h
  7C63  dw 0007h        ; compare désormais sans tenir compte des minuscules
  7C65  dw 0435h        ; le caractère suivant doit être C (43h)
  7C67  dw 04F5h        ; le caractère suivant doit être O (4Fh)
  7C69  dw 0535h        ; le caractère suivant doit être S (53h)
  7C6B  dw 0485h        ; le caractère suivant doit être H (48h)
  7C6D  dw 0115h        ; le caractère suivant doit être ⁻¹ (11h)
  7C6F  dw 0424h        ; retient le résultat 66 si la lecture est allée plus loin, puis revient à la dernière alternative
  7C71  dw 0061h        ; alternative : garde la position, essaie la suite, sinon reprend en 7C77h
  7C73  dw 0007h        ; compare désormais sans tenir compte des minuscules
  7C75  dw 0445h        ; le caractère suivant doit être D (44h)
  7C77  dw 0535h        ; le caractère suivant doit être S (53h)
  7C79  dw 03C5h        ; le caractère suivant doit être < (3Ch)
  7C7B  dw 0434h        ; retient le résultat 67 si la lecture est allée plus loin, puis revient à la dernière alternative
  7C7D  dw 0081h        ; alternative : garde la position, essaie la suite, sinon reprend en 7C85h
  7C7F  dw 0007h        ; compare désormais sans tenir compte des minuscules
  7C81  dw 0455h        ; le caractère suivant doit être E (45h)
  7C83  dw 0515h        ; le caractère suivant doit être Q (51h)
  7C85  dw 0055h        ; le caractère suivant doit être ► (05h)
  7C87  dw 0535h        ; le caractère suivant doit être S (53h)
  7C89  dw 0545h        ; le caractère suivant doit être T (54h)
  7C8B  dw 0444h        ; retient le résultat 68 si la lecture est allée plus loin, puis revient à la dernière alternative
  7C8D  dw 0061h        ; alternative : garde la position, essaie la suite, sinon reprend en 7C93h
  7C8F  dw 0007h        ; compare désormais sans tenir compte des minuscules
  7C91  dw 0495h        ; le caractère suivant doit être I (49h)
  7C93  dw 0535h        ; le caractère suivant doit être S (53h)
  7C95  dw 03E5h        ; le caractère suivant doit être > (3Eh)
  7C97  dw 0454h        ; retient le résultat 69 si la lecture est allée plus loin, puis revient à la dernière alternative
  7C99  dw 0081h        ; alternative : garde la position, essaie la suite, sinon reprend en 7CA1h
  7C9B  dw 0007h        ; compare désormais sans tenir compte des minuscules
  7C9D  dw 04C5h        ; le caractère suivant doit être L (4Ch)
  7C9F  dw 0495h        ; le caractère suivant doit être I (49h)
  7CA1  dw 0055h        ; le caractère suivant doit être ► (05h)
  7CA3  dw 0565h        ; le caractère suivant doit être V (56h)
  7CA5  dw 0435h        ; le caractère suivant doit être C (43h)
  7CA7  dw 0464h        ; retient le résultat 70 si la lecture est allée plus loin, puis revient à la dernière alternative
  7CA9  dw 0081h        ; alternative : garde la position, essaie la suite, sinon reprend en 7CB1h
  7CAB  dw 0007h        ; compare désormais sans tenir compte des minuscules
  7CAD  dw 0565h        ; le caractère suivant doit être V (56h)
  7CAF  dw 0435h        ; le caractère suivant doit être C (43h)
  7CB1  dw 0055h        ; le caractère suivant doit être ► (05h)
  7CB3  dw 04C5h        ; le caractère suivant doit être L (4Ch)
  7CB5  dw 0495h        ; le caractère suivant doit être I (49h)
  7CB7  dw 0474h        ; retient le résultat 71 si la lecture est allée plus loin, puis revient à la dernière alternative
  7CB9  dw 0071h        ; alternative : garde la position, essaie la suite, sinon reprend en 7CC0h
  7CBB  dw 0007h        ; compare désormais sans tenir compte des minuscules
  7CBD  dw 0535h        ; le caractère suivant doit être S (53h)
  7CBF  dw 0495h        ; le caractère suivant doit être I (49h)
  7CC1  dw 04E5h        ; le caractère suivant doit être N (4Eh)
  7CC3  dw 0115h        ; le caractère suivant doit être ⁻¹ (11h)
  7CC5  dw 0484h        ; retient le résultat 72 si la lecture est allée plus loin, puis revient à la dernière alternative
  7CC7  dw 0081h        ; alternative : garde la position, essaie la suite, sinon reprend en 7CCFh
  7CC9  dw 0007h        ; compare désormais sans tenir compte des minuscules
  7CCB  dw 0535h        ; le caractère suivant doit être S (53h)
  7CCD  dw 0495h        ; le caractère suivant doit être I (49h)
  7CCF  dw 04E5h        ; le caractère suivant doit être N (4Eh)
  7CD1  dw 0485h        ; le caractère suivant doit être H (48h)
  7CD3  dw 0115h        ; le caractère suivant doit être ⁻¹ (11h)
  7CD5  dw 0494h        ; retient le résultat 73 si la lecture est allée plus loin, puis revient à la dernière alternative
  7CD7  dw 0081h        ; alternative : garde la position, essaie la suite, sinon reprend en 7CDFh
  7CD9  dw 0007h        ; compare désormais sans tenir compte des minuscules
  7CDB  dw 0535h        ; le caractère suivant doit être S (53h)
  7CDD  dw 0545h        ; le caractère suivant doit être T (54h)
  7CDF  dw 0055h        ; le caractère suivant doit être ► (05h)
  7CE1  dw 0455h        ; le caractère suivant doit être E (45h)
  7CE3  dw 0515h        ; le caractère suivant doit être Q (51h)
  7CE5  dw 04A4h        ; retient le résultat 74 si la lecture est allée plus loin, puis revient à la dernière alternative
  7CE7  dw 0071h        ; alternative : garde la position, essaie la suite, sinon reprend en 7CEEh
  7CE9  dw 0007h        ; compare désormais sans tenir compte des minuscules
  7CEB  dw 0545h        ; le caractère suivant doit être T (54h)
  7CED  dw 0415h        ; le caractère suivant doit être A (41h)
  7CEF  dw 04E5h        ; le caractère suivant doit être N (4Eh)
  7CF1  dw 0115h        ; le caractère suivant doit être ⁻¹ (11h)
  7CF3  dw 04B4h        ; retient le résultat 75 si la lecture est allée plus loin, puis revient à la dernière alternative
  7CF5  dw 0081h        ; alternative : garde la position, essaie la suite, sinon reprend en 7CFDh
  7CF7  dw 0007h        ; compare désormais sans tenir compte des minuscules
  7CF9  dw 0545h        ; le caractère suivant doit être T (54h)
  7CFB  dw 0415h        ; le caractère suivant doit être A (41h)
  7CFD  dw 04E5h        ; le caractère suivant doit être N (4Eh)
  7CFF  dw 0485h        ; le caractère suivant doit être H (48h)
  7D01  dw 0115h        ; le caractère suivant doit être ⁻¹ (11h)
  7D03  dw 04C4h        ; retient le résultat 76 si la lecture est allée plus loin, puis revient à la dernière alternative
  7D05  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7D08h
  7D07  dw 05B5h        ; le caractère suivant doit être [ (5Bh)
  7D09  dw 04D4h        ; retient le résultat 77 si la lecture est allée plus loin, puis revient à la dernière alternative
  7D0B  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7D0Eh
  7D0D  dw 05D5h        ; le caractère suivant doit être ] (5Dh)
  7D0F  dw 04E4h        ; retient le résultat 78 si la lecture est allée plus loin, puis revient à la dernière alternative
  7D11  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7D14h
  7D13  dw 05E5h        ; le caractère suivant doit être ^ (5Eh)
  7D15  dw 04F4h        ; retient le résultat 79 si la lecture est allée plus loin, puis revient à la dernière alternative
  7D17  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7D1Ah
  7D19  dw 07B5h        ; le caractère suivant doit être { (7Bh)
  7D1B  dw 0504h        ; retient le résultat 80 si la lecture est allée plus loin, puis revient à la dernière alternative
  7D1D  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7D20h
  7D1F  dw 07D5h        ; le caractère suivant doit être } (7Dh)
  7D21  dw 0514h        ; retient le résultat 81 si la lecture est allée plus loin, puis revient à la dernière alternative
  7D23  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7D26h
  7D25  dw 0C45h        ; le caractère suivant doit être π (C4h)
  7D27  dw 0524h        ; retient le résultat 82 si la lecture est allée plus loin, puis revient à la dernière alternative
  7D29  dw 0041h        ; alternative : garde la position, essaie la suite, sinon reprend en 7D2Dh
  7D2B  dw 0CD5h        ; le caractère suivant doit être ˣ (CDh)
  7D2D  dw 0105h        ; le caractère suivant doit être √ (10h)
  7D2F  dw 0534h        ; retient le résultat 83 si la lecture est allée plus loin, puis revient à la dernière alternative
  7D31  dw 0061h        ; alternative : garde la position, essaie la suite, sinon reprend en 7D37h
  7D33  dw 0046h        ; le caractère suivant doit être dans l'ensemble 4
  7D35  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7D38h
  7D37  dw 0056h        ; le caractère suivant doit être dans l'ensemble 5
  7D39  dw FFF1h        ; avance tant que le caractère est dans le dernier ensemble testé
  7D3B  dw 0544h        ; retient le résultat 84 si la lecture est allée plus loin, puis revient à la dernière alternative
  7D3D  dw 0041h        ; alternative : garde la position, essaie la suite, sinon reprend en 7D41h
  7D3F  dw 0515h        ; le caractère suivant doit être Q (51h)
  7D41  dw 0275h        ; le caractère suivant doit être ' (27h)
  7D43  dw 0554h        ; retient le résultat 85 si la lecture est allée plus loin, puis revient à la dernière alternative
  7D45  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7D48h
  7D47  dw 0D65h        ; le caractère suivant doit être ↵ (D6h)
  7D49  dw 0564h        ; retient le résultat 86 si la lecture est allée plus loin, puis revient à la dernière alternative
  7D4B  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7D4Eh
  7D4D  dw 0205h        ; le caractère suivant doit être espace (20h)
  7D4F  dw 0574h        ; retient le résultat 87 si la lecture est allée plus loin, puis revient à la dernière alternative
  7D51  dw 0061h        ; alternative : garde la position, essaie la suite, sinon reprend en 7D57h
  7D53  dw 0515h        ; le caractère suivant doit être Q (51h)
  7D55  dw 0275h        ; le caractère suivant doit être ' (27h)
  7D57  dw 0056h        ; le caractère suivant doit être dans l'ensemble 5
  7D59  dw FFF1h        ; avance tant que le caractère est dans le dernier ensemble testé
  7D5B  dw 0584h        ; retient le résultat 88 si la lecture est allée plus loin, puis revient à la dernière alternative
  7D5D  dw 0031h        ; alternative : garde la position, essaie la suite, sinon reprend en 7D60h
  7D5F  dw 02E9h        ; passe un caractère
  7D61  dw 0594h        ; retient le résultat 89 si la lecture est allée plus loin, puis revient à la dernière alternative
  7D63  dw 0000h        ; fin : rend le résultat retenu (table 77D5h)

  7D65  ds 667, FFh            ; remplissage

