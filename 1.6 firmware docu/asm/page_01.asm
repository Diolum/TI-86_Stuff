; TI-86, ROM prototype 1.6 avec chargeur flash : page 01 (fichier 04000 a 07FFF)
; adresses CPU : 4000h à 7FFFh quand le port 5 vaut 01h
; code atteint par le parcours, code non atteint (marqué), et données typées : chaque octet de la page est classé

L01_4000:      ; installe le contexte 01:402Bh : catalogue des commandes (CATALOG) ; vient de 00:3F2C
  4000  212b40         LD HL,402B            
  4003  cddc07         CALL 07DC             
  4006  214225         LD HL,2542            
  4009  cd743c         CALL 3C74             
  400C  3e7a           LD A,7A               
  400E  cd5546         CALL 4655             
  4011  cda376         CALL 76A3             
  4014  3e0f           LD A,0F               
  4016  32c4d1         LD (D1C4),A           
  4019  fdcb0ce6       SET 4,(IY+12)         ; curLock (curflags)
  401D  cd8942         CALL 4289             
  4020  cdab42         CALL 42AB             
  4023  c33643         JP 4336               

L01_4026:      ; vient de 01:4041, 01:4115
  4026  1e00           LD E,00               
  4028  c3de3e         JP 3EDE               

; descripteur de contexte : 6 routines puis 1 octet
  402B  dw 4038h        ; L01_4038
  402D  dw 4224h        ; L01_4224
  402F  dw 4210h        ; L01_4210
  4031  dw 4224h        ; L01_4224
  4033  dw 42F8h        ; L01_42F8
  4035  dw 4248h        ; L01_4248
  4037  db 88h

L01_4038:      ; partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh)
  4038  fe07           CP 07                 
  403A  200a           JR NZ,4046            
  403C  3a3ed1         LD A,(D13E)           
  403F  fe07           CP 07                 
  4041  28e3           JR Z,4026             
  4043  c32f07         JP 072F               

L01_4046:      ; vient de 01:403A
  4046  fe06           CP 06                 
  4048  2017           JR NZ,4061            
  404A  2afbc1         LD HL,(C1FB)          
  404D  7e             LD A,(HL)             
  404E  fd7710         LD (IY+16),A          
L01_4051:      ; vient de 01:4059
  4051  23             INC HL                
  4052  7e             LD A,(HL)             
  4053  b7             OR A                  
  4054  2805           JR Z,405B             
  4056  cddb04         CALL 04DB             
  4059  18f6           JR 4051               

L01_405B:      ; vient de 01:4054, 01:41E3
  405B  cda747         CALL 47A7             
  405E  c32f07         JP 072F               

L01_4061:      ; vient de 01:4048
  4061  fe03           CP 03                 
  4063  2035           JR NZ,409A            
  4065  cd1143         CALL 4311             
  4068  381e           JR C,4088             
  406A  3a3ed1         LD A,(D13E)           
  406D  fe07           CP 07                 
  406F  2005           JR NZ,4076            
  4071  21c262         LD HL,62C2            
  4074  1803           JR 4079               

L01_4076:      ; vient de 01:406F
  4076  21c862         LD HL,62C8            
L01_4079:      ; vient de 01:4074
  4079  22fbc1         LD (C1FB),HL          
  407C  cd8c42         CALL 428C             
  407F  21d762         LD HL,62D7            
  4082  22fbc1         LD (C1FB),HL          
  4085  c32943         JP 4329               

L01_4088:      ; vient de 01:4068
  4088  cd0543         CALL 4305             
  408B  d4863c         CALL NC,3C86          
  408E  cd4443         CALL 4344             
  4091  cddf75         CALL 75DF             
  4094  dc6942         CALL C,4269           
  4097  c33943         JP 4339               

L01_409A:      ; vient de 01:4063
  409A  fe04           CP 04                 
  409C  2027           JR NZ,40C5            
  409E  cdfb42         CALL 42FB             
  40A1  3010           JR NC,40B3            
  40A3  cde542         CALL 42E5             
  40A6  d0             RET NC                
  40A7  cd4443         CALL 4344             
  40AA  cd6875         CALL 7568             
  40AD  d46942         CALL NC,4269          
  40B0  c33943         JP 4339               

L01_40B3:      ; vient de 01:40A1
  40B3  21f85b         LD HL,5BF8            
  40B6  22fbc1         LD (C1FB),HL          
  40B9  cd8c42         CALL 428C             
  40BC  21f85b         LD HL,5BF8            
  40BF  22fbc1         LD (C1FB),HL          
  40C2  c33643         JP 4336               

L01_40C5:      ; vient de 01:409C
  40C5  fe9f           CP 9F                 
  40C7  202e           JR NZ,40F7            
  40C9  cd0543         CALL 4305             
  40CC  d0             RET NC                
L01_40CD:      ; vient de 01:40F5
  40CD  cd1143         CALL 4311             
  40D0  d0             RET NC                
  40D1  cd4443         CALL 4344             
  40D4  cd4475         CALL 7544             
  40D7  3a0fc0         LD A,(C00F)           ; _curRow
  40DA  b7             OR A                  
  40DB  2015           JR NZ,40F2            
  40DD  3a3ed1         LD A,(D13E)           
  40E0  3d             DEC A                 
  40E1  3d             DEC A                 
  40E2  47             LD B,A                
L01_40E3:      ; vient de 01:40EA
  40E3  c5             PUSH BC               
  40E4  cd1143         CALL 4311             
  40E7  c1             POP BC                
  40E8  3002           JR NC,40EC            
  40EA  10f7           DJNZ 40E3             
L01_40EC:      ; vient de 01:40E8, 01:410C
  40EC  cd8c42         CALL 428C             
  40EF  c33643         JP 4336               

L01_40F2:      ; vient de 01:40DB
  40F2  cd3943         CALL 4339             
  40F5  18d6           JR 40CD               

L01_40F7:      ; vient de 01:40C7
  40F7  fe9e           CP 9E                 
  40F9  2018           JR NZ,4113            
  40FB  cdfb42         CALL 42FB             
  40FE  d0             RET NC                
L01_40FF:      ; vient de 01:4111
  40FF  cde542         CALL 42E5             
  4102  d0             RET NC                
  4103  cd4443         CALL 4344             
  4106  cdd574         CALL 74D5             ; _newline
  4109  cdcb74         CALL 74CB             
  410C  30de           JR NC,40EC            
  410E  cd3943         CALL 4339             
  4111  18ec           JR 40FF               

L01_4113:      ; vient de 01:40F9
  4113  fec1           CP C1                 
  4115  ca2640         JP Z,4026             
  4118  fe93           CP 93                 
  411A  203c           JR NZ,4158            
  411C  3e08           LD A,08               
  411E  32c3d1         LD (D1C3),A           
  4121  21c4d1         LD HL,D1C4            
  4124  cb7e           BIT 7,(HL)            
  4126  202a           JR NZ,4152            
  4128  cb76           BIT 6,(HL)            
  412A  2811           JR Z,413D             
  412C  cbb6           RES 6,(HL)            
  412E  cbfe           SET 7,(HL)            
  4130  cddb4a         CALL 4ADB             
  4133  ddcb02b6       RES 6,(IX+2)          
  4137  ddcb02fe       SET 7,(IX+2)          
  413B  183e           JR 417B               

L01_413D:      ; vient de 01:412A
  413D  3e0f           LD A,0F               
  413F  77             LD (HL),A             
  4140  cbfe           SET 7,(HL)            
L01_4142:      ; vient de 01:4195
  4142  cdc547         CALL 47C5             
  4145  3e7b           LD A,7B               
  4147  cd5546         CALL 4655             
  414A  fdcb0de6       SET 4,(IY+13)         ; appflags
  414E  fdcb0d9e       RES 3,(IY+13)         ; appflags
L01_4152:      ; vient de 01:4126, 01:4166
  4152  3e09           LD A,09               
  4154  32c3d1         LD (D1C3),A           
  4157  c9             RET                   

L01_4158:      ; vient de 01:411A
  4158  fe8b           CP 8B                 
  415A  203b           JR NZ,4197            
  415C  3e08           LD A,08               
  415E  32c3d1         LD (D1C3),A           
  4161  21c4d1         LD HL,D1C4            
  4164  cb76           BIT 6,(HL)            
  4166  20ea           JR NZ,4152            
  4168  cb7e           BIT 7,(HL)            
  416A  2824           JR Z,4190             
  416C  cbbe           RES 7,(HL)            
  416E  cbf6           SET 6,(HL)            
  4170  cddb4a         CALL 4ADB             
  4173  ddcb02be       RES 7,(IX+2)          
  4177  ddcb02f6       SET 6,(IX+2)          
L01_417B:      ; vient de 01:413B
  417B  3e09           LD A,09               
  417D  32c3d1         LD (D1C3),A           
  4180  2a0dc2         LD HL,(C20D)          
  4183  11fcff         LD DE,FFFC            
  4186  19             ADD HL,DE             
  4187  2b             DEC HL                
  4188  3afec1         LD A,(C1FE)           
  418B  77             LD (HL),A             
  418C  cd1649         CALL 4916             
  418F  c9             RET                   

L01_4190:      ; vient de 01:416A
  4190  3e0f           LD A,0F               
  4192  77             LD (HL),A             
  4193  cbf6           SET 6,(HL)            
  4195  18ab           JR 4142               

L01_4197:      ; vient de 01:415A
  4197  fec2           CP C2                 
  4199  3846           JR C,41E1             
  419B  fecc           CP CC                 
  419D  3042           JR NC,41E1            
  419F  010000         LD BC,0000            
  41A2  21c4d1         LD HL,D1C4            
  41A5  cb76           BIT 6,(HL)            
  41A7  201c           JR NZ,41C5            
  41A9  cb7e           BIT 7,(HL)            
  41AB  c8             RET Z                 
  41AC  ed4bfbc1       LD BC,(C1FB)          
  41B0  23             INC HL                
  41B1  fec7           CP C7                 
  41B3  3802           JR C,41B7             
  41B5  d605           SUB 05                
L01_41B7:      ; vient de 01:41B3
  41B7  d6c2           SUB C2                
  41B9  dd8602         ADD A,(IX+2)          
  41BC  e60f           AND 0F                
  41BE  cd2542         CALL 4225             
L01_41C1:      ; vient de 01:41DA
  41C1  cd7248         CALL 4872             
  41C4  c9             RET                   

L01_41C5:      ; vient de 01:41A7
  41C5  23             INC HL                
  41C6  fec7           CP C7                 
  41C8  3802           JR C,41CC             
  41CA  d605           SUB 05                
L01_41CC:      ; vient de 01:41C8
  41CC  d6c2           SUB C2                
  41CE  dd8602         ADD A,(IX+2)          
  41D1  e60f           AND 0F                
  41D3  87             ADD A,A               
  41D4  cddc41         CALL 41DC             
  41D7  71             LD (HL),C             
  41D8  23             INC HL                
  41D9  70             LD (HL),B             
  41DA  18e5           JR 41C1               

L01_41DC:      ; partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) ; vient de 01:41D4, 01:4228
  41DC  5f             LD E,A                
  41DD  1600           LD D,00               
  41DF  19             ADD HL,DE             
  41E0  c9             RET                   

L01_41E1:      ; vient de 01:4199, 01:419D
  41E1  fe08           CP 08                 
  41E3  ca5b40         JP Z,405B             
  41E6  2105c0         LD HL,C005            
  41E9  be             CP (HL)               
  41EA  c0             RET NZ                
  41EB  79             LD A,C                
  41EC  b7             OR A                  
  41ED  c8             RET Z                 
  41EE  fe7b           CP 7B                 
  41F0  d0             RET NC                
  41F1  fe5b           CP 5B                 
  41F3  3802           JR C,41F7             
  41F5  d620           SUB 20                
L01_41F7:      ; vient de 01:41F3
  41F7  fe41           CP 41                 
  41F9  d8             RET C                 
  41FA  d641           SUB 41                
  41FC  87             ADD A,A               
  41FD  216544         LD HL,4465            
  4200  5f             LD E,A                
  4201  1600           LD D,00               
  4203  19             ADD HL,DE             
  4204  cd3300         CALL 0033             
  4207  22fbc1         LD (C1FB),HL          
  420A  cd8c42         CALL 428C             
  420D  c33643         JP 4336               

L01_4210:      ; partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh)
  4210  fdcb1196       RES 2,(IY+17)         
  4214  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  4218  cd5d02         CALL 025D             
  421B  fdcb12be       RES 7,(IY+18)         ; indicflags/shiftflags
  421F  3e0f           LD A,0F               
  4221  32c4d1         LD (D1C4),A           
L01_4224:      ; partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh)
  4224  c9             RET                   

L01_4225:      ; vient de 01:41BE, 01:444E
  4225  c5             PUSH BC               
  4226  4f             LD C,A                
  4227  87             ADD A,A               
  4228  cddc41         CALL 41DC             
  422B  87             ADD A,A               
  422C  87             ADD A,A               
  422D  81             ADD A,C               
  422E  81             ADD A,C               
  422F  c1             POP BC                
  4230  e5             PUSH HL               
  4231  5f             LD E,A                
  4232  1600           LD D,00               
  4234  21e3d1         LD HL,D1E3            
  4237  19             ADD HL,DE             
  4238  e5             PUSH HL               
  4239  50             LD D,B                
  423A  59             LD E,C                
  423B  eb             EX DE,HL              
  423C  0e0a           LD C,0A               
  423E  0600           LD B,00               
  4240  edb0           LDIR                  
  4242  c1             POP BC                
  4243  e1             POP HL                
  4244  71             LD (HL),C             
  4245  23             INC HL                
  4246  70             LD (HL),B             
  4247  c9             RET                   

L01_4248:      ; partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh)
  4248  3804           JR C,424E             
  424A  cdcb75         CALL 75CB             
  424D  c9             RET                   

L01_424E:      ; vient de 01:4248
  424E  fdcb0da6       RES 4,(IY+13)         ; appflags
  4252  fdcb0dde       SET 3,(IY+13)         ; appflags
  4256  3e0f           LD A,0F               
  4258  32c4d1         LD (D1C4),A           
  425B  2a0fc0         LD HL,(C00F)          ; _curRow
  425E  e5             PUSH HL               
  425F  cd8f42         CALL 428F             
  4262  e1             POP HL                
  4263  220fc0         LD (C00F),HL          ; _curRow
  4266  c33943         JP 4339               

L01_4269:      ; partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) ; vient de 01:4094, 01:40AD, 01:4293
  4269  97             SUB A                 
  426A  3210c0         LD (C010),A           ; _curCol
  426D  3e20           LD A,20               
  426F  cd3672         CALL 7236             ; _putc
  4272  2afbc1         LD HL,(C1FB)          
  4275  7e             LD A,(HL)             
  4276  23             INC HL                
  4277  cdff72         CALL 72FF             ; _puts
  427A  e660           AND 60                
  427C  fe60           CP 60                 
  427E  2005           JR NZ,4285            
  4280  3e28           LD A,28               
  4282  cd3672         CALL 7236             ; _putc
L01_4285:      ; vient de 01:427E
  4285  cdf476         CALL 76F4             
  4288  c9             RET                   

L01_4289:      ; partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) ; vient de 01:401D
  4289  cdab42         CALL 42AB             
L01_428C:      ; partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) ; vient de 01:407C, 01:40B9, 01:40EC, 01:420A
  428C  cd3677         CALL 7736             
L01_428F:      ; partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) ; vient de 01:425F
  428F  2afbc1         LD HL,(C1FB)          
  4292  e5             PUSH HL               
L01_4293:      ; vient de 01:42A1
  4293  cd6942         CALL 4269             
  4296  cdd574         CALL 74D5             ; _newline
  4299  cdcb74         CALL 74CB             
  429C  3008           JR NC,42A6            
  429E  cde542         CALL 42E5             
  42A1  38f0           JR C,4293             
  42A3  cd1777         CALL 7717             
L01_42A6:      ; vient de 01:429C
  42A6  e1             POP HL                
  42A7  22fbc1         LD (C1FB),HL          
  42AA  c9             RET                   

L01_42AB:      ; partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) ; vient de 01:4020, 01:4289
  42AB  2afbc1         LD HL,(C1FB)          
  42AE  11f85b         LD DE,5BF8            
  42B1  cd0701         CALL 0107             
  42B4  3811           JR C,42C7             
  42B6  11d762         LD DE,62D7            
  42B9  cd0701         CALL 0107             
  42BC  3009           JR NC,42C7            
  42BE  2b             DEC HL                
  42BF  7e             LD A,(HL)             
  42C0  fe00           CP 00                 
  42C2  2003           JR NZ,42C7            
  42C4  23             INC HL                
  42C5  1803           JR 42CA               

L01_42C7:      ; vient de 01:42B4, 01:42BC, 01:42C2
  42C7  21f85b         LD HL,5BF8            
L01_42CA:      ; vient de 01:42C5
  42CA  22fbc1         LD (C1FB),HL          
  42CD  c9             RET                   

  42CE  cd2c12         CALL 122C             ; _ZEROOP1
  42D1  2afbc1         LD HL,(C1FB)          
  42D4  3e03           LD A,03               
  42D6  be             CP (HL)               
  42D7  2001           JR NZ,42DA            
  42D9  23             INC HL                
L01_42DA:      ; vient de 01:42D7 ; non atteint par le parcours
  42DA  23             INC HL                
  42DB  1189c0         LD DE,C089            ; adresse de _OP1
  42DE  97             SUB A                 
L01_42DF:      ; vient de 01:42E2 ; non atteint par le parcours
  42DF  eda0           LDI                   
  42E1  be             CP (HL)               
  42E2  20fb           JR NZ,42DF            
  42E4  c9             RET                   

L01_42E5:      ; partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) ; vient de 01:40A3, 01:40FF, 01:429E
  42E5  cdfb42         CALL 42FB             
  42E8  d0             RET NC                
  42E9  23             INC HL                
  42EA  23             INC HL                
  42EB  97             SUB A                 
  42EC  010a00         LD BC,000A            
  42EF  edb1           CPIR                  
  42F1  2005           JR NZ,42F8            
  42F3  22fbc1         LD (C1FB),HL          
  42F6  37             SCF                   
  42F7  c9             RET                   

L01_42F8:      ; touche QUIT : pile du processeur remise à C1D6h, retour à l'écran de calcul ; reprise après une erreur, filets posés en 09:5315, 09:4A18 ; vient de 01:42F1, 01:431D
  42F8  c36e05         JP 056E               

L01_42FB:      ; partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) ; vient de 01:409E, 01:40FB, 01:42E5
  42FB  2afbc1         LD HL,(C1FB)          
  42FE  11d762         LD DE,62D7            
  4301  cd0701         CALL 0107             
  4304  c9             RET                   

L01_4305:      ; partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) ; vient de 01:4088, 01:40C9, 01:4311
  4305  ed5bfbc1       LD DE,(C1FB)          
  4309  21f85b         LD HL,5BF8            
  430C  cd0701         CALL 0107             
  430F  eb             EX DE,HL              
  4310  c9             RET                   

L01_4311:      ; partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) ; vient de 01:4065, 01:40CD, 01:40E4
  4311  cd0543         CALL 4305             
  4314  d0             RET NC                
  4315  2b             DEC HL                
  4316  2b             DEC HL                
  4317  97             SUB A                 
  4318  010c00         LD BC,000C            
  431B  edb9           CPDR                  
  431D  20d9           JR NZ,42F8            
  431F  be             CP (HL)               
  4320  2801           JR Z,4323             
  4322  23             INC HL                
L01_4323:      ; vient de 01:4320
  4323  23             INC HL                
  4324  22fbc1         LD (C1FB),HL          
  4327  37             SCF                   
  4328  c9             RET                   

L01_4329:      ; vient de 01:4085
  4329  e5             PUSH HL               
  432A  2a3ed1         LD HL,(D13E)          
  432D  2d             DEC L                 
  432E  2600           LD H,00               
  4330  220fc0         LD (C00F),HL          ; _curRow
  4333  e1             POP HL                
  4334  1803           JR 4339               

L01_4336:      ; vient de 01:4023, 01:40C2, 01:40EF, 01:420D
  4336  cd3677         CALL 7736             
L01_4339:      ; partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) ; 6 références
  4339  cd6b02         CALL 026B             
  433C  97             SUB A                 
  433D  3210c0         LD (C010),A           ; _curCol
  4340  3e05           LD A,05               
  4342  1806           JR 434A               

L01_4344:      ; partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh) ; vient de 01:408E, 01:40A7, 01:40D1, 01:4103
  4344  97             SUB A                 
  4345  3210c0         LD (C010),A           ; _curCol
  4348  3e20           LD A,20               
L01_434A:      ; vient de 01:4342
  434A  cd6471         CALL 7164             ; _putmap
  434D  c9             RET                   

L01_434E:      ; vient de 00:3CFE
  434E  21c3d1         LD HL,D1C3            
  4351  3e09           LD A,09               
  4353  77             LD (HL),A             
  4354  23             INC HL                
  4355  3e0f           LD A,0F               
  4357  77             LD (HL),A             
  4358  23             INC HL                
  4359  87             ADD A,A               
  435A  47             LD B,A                
  435B  c34112         JP 1241               

L01_435E:      ; vient de 01:443F
  435E  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  4361  cda743         CALL 43A7             
  4364  fe41           CP 41                 
  4366  d8             RET C                 
  4367  d641           SUB 41                
  4369  87             ADD A,A               
  436A  216544         LD HL,4465            
  436D  5f             LD E,A                
  436E  1600           LD D,00               
  4370  19             ADD HL,DE             
  4371  cd3300         CALL 0033             
L01_4374:      ; vient de 01:4390
  4374  e5             PUSH HL               
  4375  118ac0         LD DE,C08A            ; adresse de _OP1EXPM
  4378  cd9543         CALL 4395             
  437B  2015           JR NZ,4392            
L01_437D:      ; vient de 01:4383
  437D  cd9543         CALL 4395             
  4380  2005           JR NZ,4387            
  4382  b7             OR A                  
  4383  20f8           JR NZ,437D            
  4385  c1             POP BC                
  4386  c9             RET                   

L01_4387:      ; vient de 01:4380, 01:438C
  4387  b7             OR A                  
  4388  2804           JR Z,438E             
  438A  23             INC HL                
  438B  7e             LD A,(HL)             
  438C  18f9           JR 4387               

L01_438E:      ; vient de 01:4388
  438E  d1             POP DE                
  438F  23             INC HL                
  4390  18e2           JR 4374               

L01_4392:      ; vient de 01:437B
  4392  e1             POP HL                
  4393  37             SCF                   
  4394  c9             RET                   

L01_4395:      ; vient de 01:4378, 01:437D, 01:4399
  4395  13             INC DE                
  4396  1a             LD A,(DE)             
  4397  fe20           CP 20                 
  4399  28fa           JR Z,4395             
  439B  23             INC HL                
  439C  7e             LD A,(HL)             
  439D  cda743         CALL 43A7             
  43A0  47             LD B,A                
  43A1  1a             LD A,(DE)             
  43A2  cda743         CALL 43A7             
  43A5  b8             CP B                  
  43A6  c9             RET                   

L01_43A7:      ; vient de 01:4361, 01:439D, 01:43A2
  43A7  fe61           CP 61                 
  43A9  d8             RET C                 
  43AA  fe7b           CP 7B                 
  43AC  d0             RET NC                
  43AD  d620           SUB 20                
  43AF  c9             RET                   

L01_43B0:      ; vient de 00:3D04
  43B0  21c5d1         LD HL,D1C5            
  43B3  3600           LD (HL),00            
  43B5  11c6d1         LD DE,D1C6            
  43B8  011d00         LD BC,001D            
  43BB  edb0           LDIR                  
L01_43BD:      ; vient de 01:445B
  43BD  2a93d2         LD HL,(D293)          
  43C0  e5             PUSH HL               
  43C1  cdce3c         CALL 3CCE             
  43C4  cdd43c         CALL 3CD4             
  43C7  cd9916         CALL 1699             
  43CA  cd6a14         CALL 146A             
  43CD  c29c0e         JP NZ,0E9C            
  43D0  e1             POP HL                
  43D1  e5             PUSH HL               
  43D2  2293d2         LD (D293),HL          
  43D5  cdda3c         CALL 3CDA             ; _CONVOP1
  43D8  210f00         LD HL,000F            
  43DB  cd0701         CALL 0107             
  43DE  da9c0e         JP C,0E9C             
  43E1  3d             DEC A                 
  43E2  f5             PUSH AF               
  43E3  cde03c         CALL 3CE0             
  43E6  fe2d           CP 2D                 
  43E8  2014           JR NZ,43FE            
  43EA  cde63c         CALL 3CE6             
  43ED  cde03c         CALL 3CE0             
  43F0  2813           JR Z,4405             
  43F2  cdec3c         CALL 3CEC             
  43F5  fe2f           CP 2F                 
  43F7  2008           JR NZ,4401            
  43F9  cde03c         CALL 3CE0             
  43FC  2007           JR NZ,4405            
L01_43FE:      ; vient de 01:43E8, 01:4403, 01:441D
  43FE  c3a40e         JP 0EA4               

L01_4401:      ; vient de 01:43F7
  4401  fe11           CP 11                 
  4403  20f9           JR NZ,43FE            
L01_4405:      ; vient de 01:43F0, 01:43FC
  4405  cdf23c         CALL 3CF2             
  4408  fe0c           CP 0C                 
  440A  c2b00e         JP NZ,0EB0            
  440D  d7             RST 10                
  440E  eb             EX DE,HL              
  440F  78             LD A,B                
  4410  cd943d         CALL 3D94             
  4413  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  4416  eb             EX DE,HL              
  4417  110900         LD DE,0009            
  441A  cd0701         CALL 0107             
  441D  30df           JR NC,43FE            
  441F  7c             LD A,H                
  4420  b5             OR L                  
  4421  200a           JR NZ,442D            
  4423  3e20           LD A,20               
  4425  218bc0         LD HL,C08B            ; adresse de _OP1EXPL
  4428  cd0212         CALL 1202             
  442B  1817           JR 4444               

L01_442D:      ; vient de 01:4421
  442D  af             XOR A                 
  442E  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  4431  218bc0         LD HL,C08B            ; adresse de _OP1EXPL
  4434  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  4437  cd643d         CALL 3D64             ; _mm_ldir
  443A  2a96c3         LD HL,(C396)          
  443D  3600           LD (HL),00            
  443F  cd5e43         CALL 435E             
  4442  3006           JR NC,444A            
L01_4444:      ; vient de 01:442B
  4444  3e00           LD A,00               
  4446  018ac0         LD BC,C08A            ; adresse de _OP1EXPM
  4449  02             LD (BC),A             
L01_444A:      ; vient de 01:4442
  444A  f1             POP AF                
  444B  21c5d1         LD HL,D1C5            
  444E  cd2542         CALL 4225             
  4451  e1             POP HL                
  4452  2293d2         LD (D293),HL          
  4455  cde03c         CALL 3CE0             
  4458  c8             RET Z                 
  4459  fe11           CP 11                 
  445B  c2bd43         JP NZ,43BD            
  445E  cdec3c         CALL 3CEC             
  4461  cdf83c         CALL 3CF8             
  4464  c9             RET                   

  4465  db F8h

  4466  db "[F\S\"

  446B  db C8h,5Ch,6Bh,5Dh,B1h,5Dh,11h

  4472  db "^@^U^"

  4477  db 99h,5Eh,99h,5Eh,99h,5Eh,F0h,5Eh,19h

  4480  db "_<_W_"

  4485  db 03h,60h,03h,60h,A4h,60h,86h,61h,C0h,61h,C7h,61h,D4h,61h,DBh,61h
  4495  db E8h,61h,E8h,61h

L01_4499:      ; fait clignoter le curseur : compteur C00Eh, puis effacement ou dessin selon curOn ; vient de 00:3FB0
  4499  210ec0         LD HL,C00E            
  449C  35             DEC (HL)              
  449D  c0             RET NZ                
  449E  2a7cc3         LD HL,(C37C)          ; _penCol
  44A1  e5             PUSH HL               
  44A2  21c3d2         LD HL,D2C3            
  44A5  11cbd2         LD DE,D2CB            
  44A8  0e08           LD C,08               
  44AA  0600           LD B,00               
  44AC  edb0           LDIR                  
  44AE  fdcb0c5e       BIT 3,(IY+12)         ; curOn (curflags)
  44B2  2805           JR Z,44B9             
  44B4  cde344         CALL 44E3             
  44B7  1803           JR 44BC               

L01_44B9:      ; vient de 01:44B2
  44B9  cd2645         CALL 4526             
L01_44BC:      ; vient de 01:44B7
  44BC  e1             POP HL                
  44BD  227cc3         LD (C37C),HL          ; _penCol
  44C0  11c3d2         LD DE,D2C3            
  44C3  21cbd2         LD HL,D2CB            
  44C6  0e08           LD C,08               
  44C8  0600           LD B,00               
  44CA  edb0           LDIR                  
  44CC  c9             RET                   

L01_44CD:      ; vient de 00:3E5A
  44CD  fdcb0c96       RES 2,(IY+12)         ; curAble (curflags)
  44D1  fdcb0d6e       BIT 5,(IY+13)         ; appflags
  44D5  280c           JR Z,44E3             
  44D7  f5             PUSH AF               
  44D8  cd383c         CALL 3C38             ; _GRBUFCPY
  44DB  cd3e3c         CALL 3C3E             
  44DE  f1             POP AF                
  44DF  fdcb0c9e       RES 3,(IY+12)         ; curOn (curflags)
L01_44E3:      ; vient de 00:3DE2, 01:44B4, 01:44D5
  44E3  f5             PUSH AF               
  44E4  3e46           LD A,46               
  44E6  320ec0         LD (C00E),A           
  44E9  f1             POP AF                
  44EA  fdcb0c5e       BIT 3,(IY+12)         ; curOn (curflags)
  44EE  c8             RET Z                 
  44EF  f5             PUSH AF               
  44F0  fdcb0d6e       BIT 5,(IY+13)         ; appflags
  44F4  2805           JR Z,44FB             
  44F6  cd443c         CALL 3C44             
  44F9  1815           JR 4510               

L01_44FB:      ; vient de 01:44F4
  44FB  fdcb0d76       BIT 6,(IY+13)         ; appflags
  44FF  2809           JR Z,450A             
  4501  dde5           PUSH IX               
  4503  cda245         CALL 45A2             
  4506  dde1           POP IX                
  4508  1806           JR 4510               

L01_450A:      ; vient de 01:44FF
  450A  3a11c0         LD A,(C011)           
  450D  cd6471         CALL 7164             ; _putmap
L01_4510:      ; vient de 01:44F9, 01:4508
  4510  fdcb0c9e       RES 3,(IY+12)         ; curOn (curflags)
  4514  f1             POP AF                
  4515  c9             RET                   

L01_4516:      ; vient de 00:3E3C
  4516  fdcb0c66       BIT 4,(IY+12)         ; curLock (curflags)
  451A  c0             RET NZ                
  451B  fdcb0d6e       BIT 5,(IY+13)         ; appflags
  451F  c44a3c         CALL NZ,3C4A          
  4522  fdcb0cd6       SET 2,(IY+12)         ; curAble (curflags)
L01_4526:      ; vient de 00:3C6E, 01:44B9
  4526  fdcb0c56       BIT 2,(IY+12)         ; curAble (curflags)
  452A  c8             RET Z                 
  452B  f5             PUSH AF               
  452C  d5             PUSH DE               
  452D  e5             PUSH HL               
  452E  3e46           LD A,46               
  4530  320ec0         LD (C00E),A           
  4533  fdcb0d6e       BIT 5,(IY+13)         ; appflags
  4537  2805           JR Z,453E             
  4539  cd443c         CALL 3C44             
  453C  185c           JR 459A               

L01_453E:      ; vient de 01:4537
  453E  fdcb0d76       BIT 6,(IY+13)         ; appflags
  4542  280a           JR Z,454E             
  4544  dde5           PUSH IX               
  4546  37             SCF                   
  4547  cda245         CALL 45A2             
  454A  dde1           POP IX                
  454C  184c           JR 459A               

L01_454E:      ; vient de 01:4542
  454E  fdcb0c5e       BIT 3,(IY+12)         ; curOn (curflags)
  4552  2007           JR NZ,455B            
  4554  cd4177         CALL 7741             
  4557  7e             LD A,(HL)             
  4558  3211c0         LD (C011),A           
L01_455B:      ; vient de 01:4552
  455B  cd563c         CALL 3C56             
  455E  2018           JR NZ,4578            
  4560  fdcb0566       BIT 4,(IY+5)          ; textflags
  4564  200e           JR NZ,4574            
  4566  cd5c3c         CALL 3C5C             
  4569  2809           JR Z,4574             
  456B  eb             EX DE,HL              
  456C  78             LD A,B                
  456D  cd211c         CALL 1C21             ; _GETB_AHL
  4570  fed6           CP D6                 
  4572  2004           JR NZ,4578            
L01_4574:      ; vient de 01:4564, 01:4569
  4574  3ee7           LD A,E7               
  4576  181f           JR 4597               

L01_4578:      ; vient de 01:455E, 01:4572
  4578  3edf           LD A,DF               
  457A  fdcb0566       BIT 4,(IY+5)          ; textflags
  457E  2802           JR Z,4582             
  4580  c604           ADD A,04              
L01_4582:      ; vient de 01:457E
  4582  fd6612         LD H,(IY+18)          
  4585  cb5c           BIT 3,H               
  4587  2803           JR Z,458C             
  4589  3c             INC A                 
  458A  180b           JR 4597               

L01_458C:      ; vient de 01:4587
  458C  cb64           BIT 4,H               
  458E  2807           JR Z,4597             
  4590  c602           ADD A,02              
  4592  cb6c           BIT 5,H               
  4594  2801           JR Z,4597             
  4596  3c             INC A                 
L01_4597:      ; vient de 01:4576, 01:458A, 01:458E, 01:4594
  4597  cd6471         CALL 7164             ; _putmap
L01_459A:      ; vient de 01:453C, 01:454C
  459A  fdcb0cde       SET 3,(IY+12)         ; curOn (curflags)
  459E  e1             POP HL                
  459F  d1             POP DE                
  45A0  f1             POP AF                
  45A1  c9             RET                   

L01_45A2:      ; vient de 01:4503, 01:4547
  45A2  f5             PUSH AF               
  45A3  dd2a3bd1       LD IX,(D13B)          
  45A7  3ab4c1         LD A,(C1B4)           
  45AA  fe49           CP 49                 
  45AC  2809           JR Z,45B7             
  45AE  fe26           CP 26                 
  45B0  280a           JR Z,45BC             
  45B2  f1             POP AF                
  45B3  cda46a         CALL 6AA4             
  45B6  c9             RET                   

L01_45B7:      ; vient de 01:45AC
  45B7  f1             POP AF                
  45B8  cd623c         CALL 3C62             
  45BB  c9             RET                   

L01_45BC:      ; vient de 01:45B0
  45BC  f1             POP AF                
  45BD  cd683c         CALL 3C68             
  45C0  c9             RET                   

  45C1  db 09h,09h

  45C3  db "kfqfxf"

  45C9  db 80h,66h,86h,66h,67h,0Ah,6Ch,D6h,78h,D6h,84h,D6h

L01_45D5:      ; trois cases d'applications du menu MATH sans effet (genre 6), puis menus 04h et 0Ah reconstruits ; vient de 00:3E24
  45D5  3e06           LD A,06               
  45D7  326cd6         LD (D66C),A           
  45DA  3278d6         LD (D678),A           
  45DD  3284d6         LD (D684),A           
L01_45E0:      ; reconstruit en RAM les deux copies du menu MATH (04h en D64Ch, 0Ah en D62Ch) depuis le modèle 45C1h ; vient de 00:3BDE
  45E0  114cd6         LD DE,D64C            
  45E3  cdf345         CALL 45F3             
  45E6  112cd6         LD DE,D62C            
  45E9  cdf345         CALL 45F3             
  45EC  21865e         LD HL,5E86            
  45EF  2238d6         LD (D638),HL          
  45F2  c9             RET                   

L01_45F3:      ; vient de 01:45E3, 01:45E9
  45F3  21c145         LD HL,45C1            
  45F6  011400         LD BC,0014            
  45F9  edb0           LDIR                  
  45FB  c9             RET                   

L01_45FC:      ; vient de 00:3BE4
  45FC  3ab4c1         LD A,(C1B4)           
  45FF  fe07           CP 07                 
  4601  2001           JR NZ,4604            
  4603  c9             RET                   

L01_4604:      ; vient de 01:4601
  4604  fe0e           CP 0E                 
  4606  2016           JR NZ,461E            
  4608  2a0fc0         LD HL,(C00F)          ; _curRow
  460B  e5             PUSH HL               
  460C  cd7e3b         CALL 3B7E             
  460F  cd843b         CALL 3B84             
  4612  cd8a3b         CALL 3B8A             
  4615  c4903b         CALL NZ,3B90          
  4618  cd963b         CALL 3B96             
  461B  cd9c3b         CALL 3B9C             
L01_461E:      ; vient de 01:4606, 01:462B, 01:463B, 01:4645
  461E  e1             POP HL                
  461F  220fc0         LD (C00F),HL          ; _curRow
  4622  c9             RET                   

  4623  fe1a           CP 1A                 
  4625  2006           JR NZ,462D            
  4627  2a0fc0         LD HL,(C00F)          ; _curRow
  462A  e5             PUSH HL               
  462B  18f1           JR 461E               

L01_462D:      ; vient de 01:4625 ; non atteint par le parcours
  462D  fe49           CP 49                 
  462F  200c           JR NZ,463D            
  4631  2a0fc0         LD HL,(C00F)          ; _curRow
  4634  e5             PUSH HL               
  4635  210000         LD HL,0000            
  4638  220fc0         LD (C00F),HL          ; _curRow
  463B  18e1           JR 461E               

L01_463D:      ; vient de 01:462F ; non atteint par le parcours
  463D  fe24           CP 24                 
  463F  2006           JR NZ,4647            
  4641  2a0fc0         LD HL,(C00F)          ; _curRow
  4644  e5             PUSH HL               
  4645  18d7           JR 461E               

L01_4647:      ; vient de 01:463F ; non atteint par le parcours
  4647  fe19           CP 19                 
  4649  c0             RET NZ                
  464A  cc5479         CALL Z,7954           
  464D  fdcb1e46       BIT 0,(IY+30)         
  4651  c45479         CALL NZ,7954          
  4654  c9             RET                   

L01_4655:      ; ouvre le menu de numéro A comme menu d'écran (pile 1) ; vient de 00:3C7A, 01:400E, 01:4147
  4655  fdcb11de       SET 3,(IY+17)         
  4659  1839           JR 4694               

L01_465B:      ; vient de 00:3BEA
  465B  3a1ec2         LD A,(C21E)           
  465E  b7             OR A                  
  465F  c8             RET Z                 
  4660  2a10c2         LD HL,(C210)          
  4663  113954         LD DE,5439            
  4666  cd0701         CALL 0107             
  4669  d8             RET C                 
  466A  114c55         LD DE,554C            
  466D  cd0701         CALL 0107             
  4670  d0             RET NC                
L01_4671:      ; vient de 00:3BF0, 01:4D47, 01:6909
  4671  cdc547         CALL 47C5             
  4674  cdf94c         CALL 4CF9             
  4677  181b           JR 4694               

L01_4679:      ; ouvre le menu désigné par un article de genre 2 ou 5 ; vient de 00:3E72
  4679  3afec1         LD A,(C1FE)           
  467C  fe06           CP 06                 
  467E  3805           JR C,4685             
  4680  d605           SUB 05                
  4682  32fec1         LD (C1FE),A           
L01_4685:      ; vient de 01:467E
  4685  7e             LD A,(HL)             
  4686  23             INC HL                
  4687  fe05           CP 05                 
  4689  2008           JR NZ,4693            
  468B  cd3300         CALL 0033             
  468E  cdae46         CALL 46AE             
  4691  1804           JR 4697               

L01_4693:      ; vient de 01:4689
  4693  7e             LD A,(HL)             
L01_4694:      ; ouvre le menu de numéro A ; vient de 00:3BF6, 01:4659, 01:4677
  4694  cda346         CALL 46A3             
L01_4697:      ; vient de 01:4691
  4697  c37248         JP 4872               

L01_469A:      ; vient de 00:3BFC
  469A  cdf94c         CALL 4CF9             
  469D  1804           JR 46A3               

L01_469F:      ; vient de 00:3C02
  469F  fdcb11de       SET 3,(IY+17)         
L01_46A3:      ; vient de 00:3C08, 01:4694, 01:469D
  46A3  6f             LD L,A                
  46A4  2600           LD H,00               
  46A6  29             ADD HL,HL             
  46A7  11684e         LD DE,4E68            
  46AA  19             ADD HL,DE             
  46AB  cd3300         CALL 0033             
L01_46AE:      ; ouvre la définition de menu désignée par HL selon son octet d'options ; vient de 00:3C0E, 01:468E
  46AE  4e             LD C,(HL)             
  46AF  cb51           BIT 2,C               
  46B1  2815           JR Z,46C8             
  46B3  3ab4c1         LD A,(C1B4)           
  46B6  e640           AND 40                
  46B8  2807           JR Z,46C1             
  46BA  cb49           BIT 1,C               
  46BC  c4d147         CALL NZ,47D1          
  46BF  1870           JR 4731               

L01_46C1:      ; vient de 01:46B8
  46C1  cb41           BIT 0,C               
  46C3  c4c547         CALL NZ,47C5          
  46C6  1847           JR 470F               

L01_46C8:      ; vient de 01:46B1
  46C8  cb61           BIT 4,C               
  46CA  2814           JR Z,46E0             
  46CC  cdf64a         CALL 4AF6             
  46CF  ccdb4a         CALL Z,4ADB           
  46D2  280c           JR Z,46E0             
  46D4  dd5e00         LD E,(IX+0)           
  46D7  dd5601         LD D,(IX+1)           
  46DA  1a             LD A,(DE)             
  46DB  cb67           BIT 4,A               
  46DD  c4d147         CALL NZ,47D1          
L01_46E0:      ; vient de 01:46CA, 01:46D2
  46E0  fdcb115e       BIT 3,(IY+17)         
  46E4  2810           JR Z,46F6             
  46E6  fdcb119e       RES 3,(IY+17)         
  46EA  cb89           RES 1,C               
  46EC  cb41           BIT 0,C               
  46EE  2804           JR Z,46F4             
  46F0  cbc9           SET 1,C               
  46F2  cb81           RES 0,C               
L01_46F4:      ; vient de 01:46EE
  46F4  cb99           RES 3,C               
L01_46F6:      ; vient de 01:46E4
  46F6  cb41           BIT 0,C               
  46F8  c4c547         CALL NZ,47C5          
  46FB  cb49           BIT 1,C               
  46FD  c4d147         CALL NZ,47D1          
  4700  cb59           BIT 3,C               
  4702  200b           JR NZ,470F            
  4704  182b           JR 4731               

L01_4706:      ; vient de 00:3C14
  4706  217d55         LD HL,557D            
  4709  3a1ec2         LD A,(C21E)           
  470C  b7             OR A                  
  470D  2822           JR Z,4731             
L01_470F:      ; ajoute un menu à la pile 2 ; vient de 01:46C6, 01:4702
  470F  e5             PUSH HL               
  4710  eb             EX DE,HL              
  4711  2a1cc2         LD HL,(C21C)          
  4714  3a1ec2         LD A,(C21E)           
  4717  b7             OR A                  
  4718  2806           JR Z,4720             
  471A  2b             DEC HL                
  471B  3afec1         LD A,(C1FE)           
  471E  77             LD (HL),A             
  471F  23             INC HL                
L01_4720:      ; vient de 01:4718
  4720  73             LD (HL),E             
  4721  23             INC HL                
  4722  72             LD (HL),D             
  4723  23             INC HL                
  4724  97             SUB A                 
  4725  77             LD (HL),A             
  4726  23             INC HL                
  4727  23             INC HL                
  4728  221cc2         LD (C21C),HL          
  472B  211ec2         LD HL,C21E            
  472E  34             INC (HL)              
  472F  e1             POP HL                
  4730  c9             RET                   

L01_4731:      ; ajoute un menu à la pile 1 ; vient de 01:46BF, 01:4704, 01:470D
  4731  e5             PUSH HL               
  4732  eb             EX DE,HL              
  4733  2a0dc2         LD HL,(C20D)          
  4736  3a0fc2         LD A,(C20F)           
  4739  b7             OR A                  
  473A  2806           JR Z,4742             
  473C  2b             DEC HL                
  473D  3afec1         LD A,(C1FE)           
  4740  77             LD (HL),A             
  4741  23             INC HL                
L01_4742:      ; vient de 01:473A
  4742  73             LD (HL),E             
  4743  23             INC HL                
  4744  72             LD (HL),D             
  4745  23             INC HL                
  4746  97             SUB A                 
  4747  fdcb1176       BIT 6,(IY+17)         
  474B  2803           JR Z,4750             
  474D  3a9cc2         LD A,(C29C)           
L01_4750:      ; vient de 01:474B
  4750  77             LD (HL),A             
  4751  e5             PUSH HL               
  4752  3ab4c1         LD A,(C1B4)           
  4755  fe97           CP 97                 
  4757  2804           JR Z,475D             
  4759  fe96           CP 96                 
  475B  2010           JR NZ,476D            
L01_475D:      ; vient de 01:4757
  475D  21c3d1         LD HL,D1C3            
  4760  ed52           SBC HL,DE             
  4762  2009           JR NZ,476D            
  4764  eb             EX DE,HL              
  4765  23             INC HL                
  4766  7e             LD A,(HL)             
  4767  e6c0           AND C0                
  4769  e1             POP HL                
  476A  77             LD (HL),A             
  476B  1801           JR 476E               

L01_476D:      ; vient de 01:475B, 01:4762
  476D  e1             POP HL                
L01_476E:      ; vient de 01:476B
  476E  23             INC HL                
  476F  23             INC HL                
  4770  220dc2         LD (C20D),HL          
  4773  210fc2         LD HL,C20F            
  4776  34             INC (HL)              
  4777  e1             POP HL                
  4778  c9             RET                   

L01_4779:      ; retire un menu de la pile 2 ; vient de 00:3EA2
  4779  e5             PUSH HL               
  477A  2a1cc2         LD HL,(C21C)          
  477D  11fcff         LD DE,FFFC            
  4780  19             ADD HL,DE             
  4781  221cc2         LD (C21C),HL          
  4784  211ec2         LD HL,C21E            
  4787  35             DEC (HL)              
  4788  e1             POP HL                
  4789  c9             RET                   

L01_478A:      ; retire un menu de la pile 1 ; vient de 00:3EA8
  478A  e5             PUSH HL               
  478B  2a0dc2         LD HL,(C20D)          
  478E  11fcff         LD DE,FFFC            
  4791  19             ADD HL,DE             
  4792  220dc2         LD (C20D),HL          
  4795  210fc2         LD HL,C20F            
  4798  35             DEC (HL)              
  4799  e1             POP HL                
  479A  c9             RET                   

L01_479B:      ; vient de 00:3C1A
  479B  cddb4a         CALL 4ADB             
  479E  dd6e00         LD L,(IX+0)           
  47A1  dd6601         LD H,(IX+1)           
  47A4  cb66           BIT 4,(HL)            
  47A6  c9             RET                   

L01_47A7:      ; vide les deux piles de menus et rend à l'écran ses 8 lignes ; vient de 00:3E96, 01:405B, 01:6979
  47A7  cdc547         CALL 47C5             
  47AA  cdd147         CALL 47D1             
  47AD  cd954a         CALL 4A95             
  47B0  11dfff         LD DE,FFDF            
  47B3  1a             LD A,(DE)             
  47B4  cb87           RES 0,A               
  47B6  12             LD (DE),A             
  47B7  3e08           LD A,08               
  47B9  323ed1         LD (D13E),A           
  47BC  97             SUB A                 
  47BD  32fdc1         LD (C1FD),A           
L01_47C0:      ; vient de 01:4C78
  47C0  fdcb08b6       RES 6,(IY+8)          
  47C4  c9             RET                   

L01_47C5:      ; vide la pile 2 des menus ; 6 références
  47C5  97             SUB A                 
  47C6  321ec2         LD (C21E),A           
  47C9  1110c2         LD DE,C210            
  47CC  ed531cc2       LD (C21C),DE          
  47D0  c9             RET                   

L01_47D1:      ; vide la pile 1 des menus ; vient de 00:3C20, 01:46BC, 01:46DD, 01:46FD, 01:47AA
  47D1  97             SUB A                 
  47D2  320fc2         LD (C20F),A           
  47D5  1101c2         LD DE,C201            
  47D8  ed530dc2       LD (C20D),DE          
  47DC  c9             RET                   

L01_47DD:      ; vient de 01:4890, 01:48B2, 01:48CD
  47DD  f5             PUSH AF               
  47DE  e5             PUSH HL               
  47DF  1138c2         LD DE,C238            
  47E2  2b             DEC HL                
  47E3  3af6c3         LD A,(C3F6)           
  47E6  f5             PUSH AF               
  47E7  fdcb1b4e       BIT 1,(IY+27)         
  47EB  2004           JR NZ,47F1            
  47ED  7e             LD A,(HL)             
  47EE  32fec1         LD (C1FE),A           
L01_47F1:      ; vient de 01:47EB
  47F1  cd1f48         CALL 481F             
  47F4  f1             POP AF                
  47F5  32f6c3         LD (C3F6),A           
  47F8  3afec1         LD A,(C1FE)           
  47FB  3d             DEC A                 
  47FC  2011           JR NZ,480F            
  47FE  118d66         LD DE,668D            
  4801  2a38c2         LD HL,(C238)          
  4804  cd0701         CALL 0107             
  4807  2006           JR NZ,480F            
  4809  210aff         LD HL,FF0A            
  480C  2238c2         LD (C238),HL          
L01_480F:      ; vient de 01:47FC, 01:4807
  480F  e1             POP HL                
  4810  f1             POP AF                
  4811  c9             RET                   

L01_4812:      ; vient de 01:4888, 01:48A2, 01:48C0
  4812  e5             PUSH HL               
  4813  f5             PUSH AF               
  4814  112ec2         LD DE,C22E            
  4817  2b             DEC HL                
  4818  cd1f48         CALL 481F             
  481B  e1             POP HL                
  481C  7c             LD A,H                
  481D  e1             POP HL                
  481E  c9             RET                   

L01_481F:      ; recopie dans un tampon de rangée les adresses des cinq articles affichés, ou appelle la routine d'un menu de noms ; vient de 01:47F1, 01:4818
  481F  fdcb11ae       RES 5,(IY+17)         
  4823  d5             PUSH DE               
  4824  2b             DEC HL                
  4825  7e             LD A,(HL)             
  4826  e61f           AND 1F                
  4828  4f             LD C,A                
  4829  2b             DEC HL                
  482A  56             LD D,(HL)             
  482B  2b             DEC HL                
  482C  5e             LD E,(HL)             
  482D  3a0fc2         LD A,(C20F)           
  4830  b7             OR A                  
  4831  2810           JR Z,4843             
  4833  7b             LD A,E                
  4834  fe42           CP 42                 
  4836  200b           JR NZ,4843            
  4838  7a             LD A,D                
  4839  fe50           CP 50                 
  483B  2006           JR NZ,4843            
  483D  114e50         LD DE,504E            
  4840  73             LD (HL),E             
  4841  23             INC HL                
  4842  72             LD (HL),D             
L01_4843:      ; vient de 01:4831, 01:4836, 01:483B
  4843  eb             EX DE,HL              
  4844  cb66           BIT 4,(HL)            
  4846  2806           JR Z,484E             
  4848  23             INC HL                
  4849  cd3300         CALL 0033             
  484C  e3             EX (SP),HL            
  484D  c9             RET                   

L01_484E:      ; vient de 01:4846
  484E  23             INC HL                
  484F  7e             LD A,(HL)             
  4850  e61f           AND 1F                
  4852  281b           JR Z,486F             
  4854  23             INC HL                
  4855  91             SUB C                 
  4856  fe06           CP 06                 
  4858  3806           JR C,4860             
  485A  3e05           LD A,05               
  485C  fdcb11ee       SET 5,(IY+17)         
L01_4860:      ; vient de 01:4858
  4860  87             ADD A,A               
  4861  47             LD B,A                
  4862  79             LD A,C                
  4863  87             ADD A,A               
  4864  5f             LD E,A                
  4865  1600           LD D,00               
  4867  19             ADD HL,DE             
  4868  48             LD C,B                
  4869  42             LD B,D                
  486A  d1             POP DE                
  486B  edb0           LDIR                  
  486D  b7             OR A                  
  486E  c9             RET                   

L01_486F:      ; vient de 01:4852
  486F  d1             POP DE                
  4870  37             SCF                   
  4871  c9             RET                   

L01_4872:      ; choisit et dessine les deux rangées de menu ; vient de 00:3E90, 01:41C1, 01:4697, 01:4AD2
  4872  fdcb118e       RES 1,(IY+17)         
  4876  cd954a         CALL 4A95             
  4879  3a0fc2         LD A,(C20F)           
  487C  b7             OR A                  
  487D  2838           JR Z,48B7             
  487F  3a1ec2         LD A,(C21E)           
  4882  b7             OR A                  
  4883  281a           JR Z,489F             
  4885  2a1cc2         LD HL,(C21C)          
  4888  cd1248         CALL 4812             
  488B  3845           JR C,48D2             
  488D  2a0dc2         LD HL,(C20D)          
  4890  cddd47         CALL 47DD             
  4893  fdcb1b4e       BIT 1,(IY+27)         
  4897  2040           JR NZ,48D9            
  4899  97             SUB A                 
  489A  32fec1         LD (C1FE),A           
  489D  183a           JR 48D9               

L01_489F:      ; vient de 01:4883
  489F  2a0dc2         LD HL,(C20D)          
  48A2  cd1248         CALL 4812             
  48A5  382b           JR C,48D2             
  48A7  3a0fc2         LD A,(C20F)           
  48AA  fe02           CP 02                 
  48AC  382b           JR C,48D9             
  48AE  11fcff         LD DE,FFFC            
  48B1  19             ADD HL,DE             
  48B2  cddd47         CALL 47DD             
  48B5  1822           JR 48D9               

L01_48B7:      ; vient de 01:487D
  48B7  3a1ec2         LD A,(C21E)           
  48BA  b7             OR A                  
  48BB  281c           JR Z,48D9             
  48BD  2a1cc2         LD HL,(C21C)          
  48C0  cd1248         CALL 4812             
  48C3  380d           JR C,48D2             
  48C5  fe02           CP 02                 
  48C7  3810           JR C,48D9             
  48C9  11fcff         LD DE,FFFC            
  48CC  19             ADD HL,DE             
  48CD  cddd47         CALL 47DD             
  48D0  1807           JR 48D9               

L01_48D2:      ; vient de 01:488B, 01:48A5, 01:48C3
  48D2  97             SUB A                 
  48D3  fdcb11ce       SET 1,(IY+17)         
  48D7  180d           JR 48E6               

L01_48D9:      ; 7 références
  48D9  3a1ec2         LD A,(C21E)           
  48DC  210fc2         LD HL,C20F            
  48DF  86             ADD A,(HL)            
  48E0  fe03           CP 03                 
  48E2  3802           JR C,48E6             
  48E4  3e02           LD A,02               
L01_48E6:      ; vient de 01:48D7, 01:48E2
  48E6  21fdc1         LD HL,C1FD            
  48E9  be             CP (HL)               
  48EA  282a           JR Z,4916             
  48EC  77             LD (HL),A             
  48ED  3019           JR NC,4908            
  48EF  fdcb11d6       SET 2,(IY+17)         
  48F3  2100ff         LD HL,FF00            
  48F6  3600           LD (HL),00            
  48F8  017f00         LD BC,007F            
  48FB  b7             OR A                  
  48FC  2003           JR NZ,4901            
  48FE  01ff00         LD BC,00FF            
L01_4901:      ; vient de 01:48FC
  4901  1101ff         LD DE,FF01            
  4904  edb0           LDIR                  
  4906  180b           JR 4913               

L01_4908:      ; vient de 01:48ED
  4908  fdcb1156       BIT 2,(IY+17)         
  490C  fdcb1196       RES 2,(IY+17)         
  4910  cceb06         CALL Z,06EB           
L01_4913:      ; vient de 01:4906
  4913  cda04a         CALL 4AA0             
L01_4916:      ; vient de 00:3CAA, 01:418C, 01:48EA
  4916  dde5           PUSH IX               
  4918  dd210000       LD IX,0000            
  491C  dd39           ADD IX,SP             
  491E  e5             PUSH HL               
  491F  e5             PUSH HL               
  4920  e5             PUSH HL               
  4921  e5             PUSH HL               
  4922  3afdc1         LD A,(C1FD)           
  4925  b7             OR A                  
  4926  2868           JR Z,4990             
  4928  212ec2         LD HL,C22E            
  492B  1180ff         LD DE,FF80            
  492E  fdcb1b46       BIT 0,(IY+27)         
  4932  280e           JR Z,4942             
  4934  3afec1         LD A,(C1FE)           
  4937  47             LD B,A                
  4938  97             SUB A                 
  4939  37             SCF                   
L01_493A:      ; vient de 01:493B
  493A  17             RLA                   
  493B  10fd           DJNZ 493A             
  493D  dd77ff         LD (IX-1),A           
  4940  1804           JR 4946               

L01_4942:      ; vient de 01:4932
  4942  dd36ff1f       LD (IX-1),1F          
L01_4946:      ; vient de 01:4940
  4946  3e3a           LD A,3A               
  4948  cd9b49         CALL 499B             
  494B  fdcb116e       BIT 5,(IY+17)         
  494F  2818           JR Z,4969             
  4951  219549         LD HL,4995            
  4954  e5             PUSH HL               
  4955  21afff         LD HL,FFAF            
  4958  111000         LD DE,0010            
  495B  0606           LD B,06               
L01_495D:      ; vient de 01:4966
  495D  7e             LD A,(HL)             
  495E  e6f8           AND F8                
  4960  e3             EX (SP),HL            
  4961  b6             OR (HL)               
  4962  23             INC HL                
  4963  e3             EX (SP),HL            
  4964  77             LD (HL),A             
  4965  19             ADD HL,DE             
  4966  10f5           DJNZ 495D             
  4968  e1             POP HL                
L01_4969:      ; vient de 01:494F
  4969  3afdc1         LD A,(C1FD)           
  496C  fe02           CP 02                 
  496E  2020           JR NZ,4990            
  4970  2138c2         LD HL,C238            
  4973  1100ff         LD DE,FF00            
  4976  3afec1         LD A,(C1FE)           
  4979  b7             OR A                  
  497A  280c           JR Z,4988             
  497C  fe06           CP 06                 
  497E  3802           JR C,4982             
  4980  d605           SUB 05                
L01_4982:      ; vient de 01:497E
  4982  47             LD B,A                
  4983  97             SUB A                 
  4984  37             SCF                   
L01_4985:      ; vient de 01:4986
  4985  17             RLA                   
  4986  10fd           DJNZ 4985             
L01_4988:      ; vient de 01:497A
  4988  dd77ff         LD (IX-1),A           
  498B  3e32           LD A,32               
  498D  cd9b49         CALL 499B             
L01_4990:      ; vient de 01:4926, 01:496E
  4990  ddf9           LD SP,IX              
  4992  dde1           POP IX                
  4994  c9             RET                   

  4995  db 00h,04h,06h,07h,06h,04h

L01_499B:      ; dessine une rangée de cinq cases ; vient de 01:4948, 01:498D
  499B  327dc3         LD (C37D),A           ; _penRow
  499E  dd75fc         LD (IX-4),L           
  49A1  dd74fd         LD (IX-3),H           
  49A4  21184e         LD HL,4E18            
  49A7  dd75f8         LD (IX-8),L           
  49AA  dd74f9         LD (IX-7),H           
  49AD  011000         LD BC,0010            
  49B0  21f84d         LD HL,4DF8            
  49B3  e5             PUSH HL               
  49B4  edb0           LDIR                  
  49B6  e1             POP HL                
  49B7  012000         LD BC,0020            
  49BA  edb0           LDIR                  
  49BC  6b             LD L,E                
  49BD  62             LD H,D                
  49BE  01f0ff         LD BC,FFF0            
  49C1  09             ADD HL,BC             
  49C2  dd75fa         LD (IX-6),L           
  49C5  dd74fb         LD (IX-5),H           
  49C8  015000         LD BC,0050            
  49CB  edb0           LDIR                  
  49CD  0e05           LD C,05               
  49CF  3e03           LD A,03               
L01_49D1:      ; vient de 01:4A64
  49D1  dd77fe         LD (IX-2),A           
  49D4  dd6ef8         LD L,(IX-8)           
  49D7  dd66f9         LD H,(IX-7)           
  49DA  ddcbff1e       RR (IX-1)             
  49DE  381c           JR C,49FC             
  49E0  fdcb05de       SET 3,(IY+5)          ; textInverse (textflags)
  49E4  dd5efa         LD E,(IX-6)           
  49E7  dd56fb         LD D,(IX-5)           
  49EA  c5             PUSH BC               
  49EB  0e06           LD C,06               
L01_49ED:      ; vient de 01:49F9
  49ED  e5             PUSH HL               
  49EE  0610           LD B,10               
L01_49F0:      ; vient de 01:49F5
  49F0  1a             LD A,(DE)             
  49F1  b6             OR (HL)               
  49F2  23             INC HL                
  49F3  12             LD (DE),A             
  49F4  13             INC DE                
  49F5  10f9           DJNZ 49F0             
  49F7  e1             POP HL                
  49F8  0d             DEC C                 
  49F9  20f2           JR NZ,49ED            
  49FB  c1             POP BC                
L01_49FC:      ; vient de 01:49DE
  49FC  111000         LD DE,0010            
  49FF  19             ADD HL,DE             
  4A00  dd75f8         LD (IX-8),L           
  4A03  dd74f9         LD (IX-7),H           
  4A06  dd6efc         LD L,(IX-4)           
  4A09  dd66fd         LD H,(IX-3)           
  4A0C  5e             LD E,(HL)             
  4A0D  23             INC HL                
  4A0E  56             LD D,(HL)             
  4A0F  23             INC HL                
  4A10  dd75fc         LD (IX-4),L           
  4A13  dd74fd         LD (IX-3),H           
  4A16  7a             LD A,D                
  4A17  b3             OR E                  
  4A18  2844           JR Z,4A5E             
  4A1A  7a             LD A,D                
  4A1B  3c             INC A                 
  4A1C  2006           JR NZ,4A24            
  4A1E  21ffc1         LD HL,C1FF            
  4A21  73             LD (HL),E             
  4A22  1837           JR 4A5B               

L01_4A24:      ; vient de 01:4A1C
  4A24  eb             EX DE,HL              
  4A25  7e             LD A,(HL)             
  4A26  23             INC HL                
  4A27  e607           AND 07                
  4A29  2830           JR Z,4A5B             
  4A2B  fe02           CP 02                 
  4A2D  282b           JR Z,4A5A             
  4A2F  fe06           CP 06                 
  4A31  282b           JR Z,4A5E             
  4A33  fe05           CP 05                 
  4A35  2003           JR NZ,4A3A            
  4A37  23             INC HL                
  4A38  1820           JR 4A5A               

L01_4A3A:      ; vient de 01:4A35
  4A3A  fe03           CP 03                 
  4A3C  2014           JR NZ,4A52            
  4A3E  f5             PUSH AF               
  4A3F  e5             PUSH HL               
  4A40  7e             LD A,(HL)             
  4A41  fefd           CP FD                 
  4A43  2804           JR Z,4A49             
  4A45  fefe           CP FE                 
  4A47  2005           JR NZ,4A4E            
L01_4A49:      ; vient de 01:4A43
  4A49  23             INC HL                
  4A4A  f1             POP AF                
  4A4B  f1             POP AF                
  4A4C  180c           JR 4A5A               

L01_4A4E:      ; vient de 01:4A47
  4A4E  e1             POP HL                
  4A4F  f1             POP AF                
  4A50  1808           JR 4A5A               

L01_4A52:      ; vient de 01:4A3C
  4A52  23             INC HL                
  4A53  23             INC HL                
  4A54  fe04           CP 04                 
  4A56  2802           JR Z,4A5A             
  4A58  23             INC HL                
  4A59  23             INC HL                
L01_4A5A:      ; vient de 01:4A2D, 01:4A38, 01:4A4C, 01:4A50, 01:4A56
  4A5A  23             INC HL                
L01_4A5B:      ; vient de 01:4A22, 01:4A29
  4A5B  cd6c4a         CALL 4A6C             
L01_4A5E:      ; vient de 01:4A18, 01:4A31
  4A5E  dd7efe         LD A,(IX-2)           
  4A61  c619           ADD A,19              
  4A63  0d             DEC C                 
  4A64  c2d149         JP NZ,49D1            
  4A67  fdcb059e       RES 3,(IY+5)          ; textInverse (textflags)
  4A6B  c9             RET                   

L01_4A6C:      ; vient de 01:4A5B
  4A6C  d5             PUSH DE               
  4A6D  e5             PUSH HL               
  4A6E  06ff           LD B,FF               
  4A70  3ee9           LD A,E9               
L01_4A72:      ; vient de 01:4A7D
  4A72  5f             LD E,A                
  4A73  04             INC B                 
  4A74  7e             LD A,(HL)             
  4A75  23             INC HL                
  4A76  b7             OR A                  
  4A77  2806           JR Z,4A7F             
  4A79  cdc274         CALL 74C2             
  4A7C  83             ADD A,E               
  4A7D  30f3           JR NC,4A72            
L01_4A7F:      ; vient de 01:4A77
  4A7F  7b             LD A,E                
  4A80  ed44           NEG                   
  4A82  3d             DEC A                 
  4A83  cb3f           SRL A                 
  4A85  e1             POP HL                
  4A86  d1             POP DE                
  4A87  dd86fe         ADD A,(IX-2)          
  4A8A  327cc3         LD (C37C),A           ; _penCol
  4A8D  cd9678         CALL 7896             ; _vputsn
  4A90  fdcb059e       RES 3,(IY+5)          ; textInverse (textflags)
  4A94  c9             RET                   

L01_4A95:      ; vient de 01:47AD, 01:4876
  4A95  e5             PUSH HL               
  4A96  212ec2         LD HL,C22E            
  4A99  0614           LD B,14               
  4A9B  cd4112         CALL 1241             
  4A9E  e1             POP HL                
  4A9F  c9             RET                   

L01_4AA0:      ; D13Eh = 8 moins le nombre de rangées de menu ; vient de 00:3C26, 01:4913
  4AA0  3e08           LD A,08               
  4AA2  21fdc1         LD HL,C1FD            
  4AA5  96             SUB (HL)              
  4AA6  323ed1         LD (D13E),A           
  4AA9  c9             RET                   

L01_4AAA:      ; touche MORE : avance de cinq articles dans le menu du bas ; vient de 00:3FA4
  4AAA  cddb4a         CALL 4ADB             
  4AAD  ca8502         JP Z,0285             
  4AB0  dd6e00         LD L,(IX+0)           
  4AB3  dd6601         LD H,(IX+1)           
  4AB6  3e02           LD A,02               
  4AB8  cb66           BIT 4,(HL)            
  4ABA  2013           JR NZ,4ACF            
  4ABC  23             INC HL                
  4ABD  7e             LD A,(HL)             
  4ABE  e61f           AND 1F                
  4AC0  4f             LD C,A                
  4AC1  dd7e02         LD A,(IX+2)           
  4AC4  c605           ADD A,05              
  4AC6  47             LD B,A                
  4AC7  e61f           AND 1F                
  4AC9  b9             CP C                  
  4ACA  78             LD A,B                
  4ACB  3802           JR C,4ACF             
  4ACD  e6c0           AND C0                
L01_4ACF:      ; vient de 01:4ABA, 01:4ACB
  4ACF  dd7702         LD (IX+2),A           
  4AD2  cd7248         CALL 4872             
  4AD5  cd303e         CALL 3E30             
  4AD8  c38502         JP 0285               

L01_4ADB:      ; IX = niveau de pile du menu de la rangée du bas ; 6 références
  4ADB  3a1ec2         LD A,(C21E)           
  4ADE  b7             OR A                  
  4ADF  2806           JR Z,4AE7             
  4AE1  dd2a1cc2       LD IX,(C21C)          
  4AE5  1809           JR 4AF0               

L01_4AE7:      ; vient de 01:4ADF
  4AE7  3a0fc2         LD A,(C20F)           
  4AEA  b7             OR A                  
  4AEB  c8             RET Z                 
L01_4AEC:      ; vient de 01:4B0F, 01:4B13
  4AEC  dd2a0dc2       LD IX,(C20D)          
L01_4AF0:      ; vient de 01:4AE5
  4AF0  11fcff         LD DE,FFFC            
  4AF3  dd19           ADD IX,DE             
  4AF5  c9             RET                   

L01_4AF6:      ; IX = niveau de pile du menu de la rangée du haut ; vient de 00:3E6C, 01:46CC
  4AF6  3a1ec2         LD A,(C21E)           
  4AF9  5f             LD E,A                
  4AFA  3a0fc2         LD A,(C20F)           
  4AFD  b7             OR A                  
  4AFE  200a           JR NZ,4B0A            
  4B00  b3             OR E                  
  4B01  c8             RET Z                 
  4B02  1d             DEC E                 
  4B03  c8             RET Z                 
  4B04  dd2a1cc2       LD IX,(C21C)          
  4B08  1810           JR 4B1A               

L01_4B0A:      ; vient de 01:4AFE
  4B0A  3d             DEC A                 
  4B0B  2004           JR NZ,4B11            
  4B0D  b3             OR E                  
  4B0E  c8             RET Z                 
  4B0F  18db           JR 4AEC               

L01_4B11:      ; vient de 01:4B0B
  4B11  7b             LD A,E                
  4B12  b7             OR A                  
  4B13  20d7           JR NZ,4AEC            
  4B15  3c             INC A                 
  4B16  dd2a0dc2       LD IX,(C20D)          
L01_4B1A:      ; vient de 01:4B08
  4B1A  11f8ff         LD DE,FFF8            
  4B1D  dd19           ADD IX,DE             
  4B1F  c9             RET                   

L01_4B20:      ; routine du menu 1Ah ; menu des noms de constantes
  4B20  3e08           LD A,08               
  4B22  183f           JR 4B63               

L01_4B24:      ; routine du menu 1Dh ; menu des noms de vecteurs
  4B24  3e02           LD A,02               
  4B26  183b           JR 4B63               

L01_4B28:      ; routine du menu 23h ; menu des noms de matrices
  4B28  3e06           LD A,06               
  4B2A  1837           JR 4B63               

L01_4B2C:      ; routine du menu 29h ; routine du menu 2Ah ; menu des noms de programmes
  4B2C  3e12           LD A,12               
  4B2E  fdcb08ae       RES 5,(IY+8)          
  4B32  182f           JR 4B63               

L01_4B34:      ; routine du menu 36h ; menu des noms de listes, avec xStat, yStat et fStat en tête
  4B34  fdcb0876       BIT 6,(IY+8)          
  4B38  2004           JR NZ,4B3E            
  4B3A  fdcb08ee       SET 5,(IY+8)          
L01_4B3E:      ; routine du menu 5Ah ; menu des noms de listes ; vient de 01:4B38
  4B3E  3e04           LD A,04               
  4B40  1821           JR 4B63               

L01_4B42:      ; routine du menu 64h ; menu des noms de équations
  4B42  3e0a           LD A,0A               
  4B44  181d           JR 4B63               

L01_4B46:      ; routine du menu 69h ; menu des noms de images
  4B46  3e11           LD A,11               
  4B48  1819           JR 4B63               

L01_4B4A:      ; routine du menu 6Ah ; menu des noms de bases de données graphiques du mode courant
  4B4A  3e0d           LD A,0D               
  4B4C  cdf300         CALL 00F3             
  4B4F  2012           JR NZ,4B63            
  4B51  3e0e           LD A,0E               
  4B53  cdf800         CALL 00F8             
  4B56  200b           JR NZ,4B63            
  4B58  3e0f           LD A,0F               
  4B5A  cdfd00         CALL 00FD             
  4B5D  2004           JR NZ,4B63            
  4B5F  3e10           LD A,10               
  4B61  1800           JR 4B63               

L01_4B63:      ; remplit une rangée de menu avec les noms des variables de type A (articles construits en C242h) ; 11 références
  4B63  f5             PUSH AF               
  4B64  d5             PUSH DE               
  4B65  e5             PUSH HL               
  4B66  11a7c2         LD DE,C2A7            
  4B69  cd9a11         CALL 119A             ; _MOVFROP1
  4B6C  e1             POP HL                
  4B6D  d1             POP DE                
  4B6E  f1             POP AF                
  4B6F  cd774b         CALL 4B77             
  4B72  21a7c2         LD HL,C2A7            
  4B75  e7             RST 20                
  4B76  c9             RET                   

L01_4B77:      ; vient de 01:4B6F
  4B77  f5             PUSH AF               
  4B78  eb             EX DE,HL              
  4B79  23             INC HL                
  4B7A  23             INC HL                
  4B7B  7e             LD A,(HL)             
  4B7C  3601           LD (HL),01            
  4B7E  eb             EX DE,HL              
  4B7F  fe01           CP 01                 
  4B81  381b           JR C,4B9E             
  4B83  2013           JR NZ,4B98            
  4B85  e5             PUSH HL               
  4B86  2143c2         LD HL,C243            
  4B89  cdce4c         CALL 4CCE             
  4B8C  e1             POP HL                
  4B8D  280f           JR Z,4B9E             
  4B8F  cddc4c         CALL 4CDC             
  4B92  f1             POP AF                
  4B93  cdaa4b         CALL 4BAA             
  4B96  b7             OR A                  
  4B97  c9             RET                   

L01_4B98:      ; vient de 01:4B83
  4B98  f1             POP AF                
  4B99  cda64c         CALL 4CA6             
  4B9C  1804           JR 4BA2               

L01_4B9E:      ; vient de 01:4B81, 01:4B8D
  4B9E  f1             POP AF                
  4B9F  cd7d4c         CALL 4C7D             
L01_4BA2:      ; vient de 01:4B9C
  4BA2  cddc4c         CALL 4CDC             
  4BA5  d4aa4b         CALL NC,4BAA          
  4BA8  b7             OR A                  
  4BA9  c9             RET                   

L01_4BAA:      ; vient de 01:4B93, 01:4BA5
  4BAA  dde5           PUSH IX               
  4BAC  dd210000       LD IX,0000            
  4BB0  dd39           ADD IX,SP             
  4BB2  e5             PUSH HL               
  4BB3  e5             PUSH HL               
  4BB4  dd77ff         LD (IX-1),A           
  4BB7  dd36fe05       LD (IX-2),05          
  4BBB  2142c2         LD HL,C242            
  4BBE  e5             PUSH HL               
L01_4BBF:      ; vient de 01:4BF4, 01:4BFE, 01:4C1C
  4BBF  d1             POP DE                
  4BC0  e1             POP HL                
  4BC1  73             LD (HL),E             
  4BC2  23             INC HL                
  4BC3  72             LD (HL),D             
  4BC4  23             INC HL                
  4BC5  e5             PUSH HL               
  4BC6  d5             PUSH DE               
  4BC7  3e10           LD A,10               
  4BC9  12             LD (DE),A             
  4BCA  13             INC DE                
  4BCB  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  4BCE  46             LD B,(HL)             
  4BCF  23             INC HL                
L01_4BD0:      ; vient de 01:4BD4
  4BD0  7e             LD A,(HL)             
  4BD1  23             INC HL                
  4BD2  12             LD (DE),A             
  4BD3  13             INC DE                
  4BD4  10fa           DJNZ 4BD0             
  4BD6  97             SUB A                 
  4BD7  12             LD (DE),A             
  4BD8  dd35fe         DEC (IX-2)            
  4BDB  2841           JR Z,4C1E             
  4BDD  e1             POP HL                
  4BDE  110a00         LD DE,000A            
  4BE1  19             ADD HL,DE             
  4BE2  e5             PUSH HL               
  4BE3  fdcb086e       BIT 5,(IY+8)          
  4BE7  2826           JR Z,4C0F             
  4BE9  dd7efe         LD A,(IX-2)           
  4BEC  fe04           CP 04                 
  4BEE  2006           JR NZ,4BF6            
  4BF0  cdae3b         CALL 3BAE             
  4BF3  d7             RST 10                
  4BF4  18c9           JR 4BBF               

L01_4BF6:      ; vient de 01:4BEE
  4BF6  fe03           CP 03                 
  4BF8  2006           JR NZ,4C00            
  4BFA  cdb43b         CALL 3BB4             
  4BFD  d7             RST 10                
  4BFE  18bf           JR 4BBF               

L01_4C00:      ; vient de 01:4BF8
  4C00  fdcb08ae       RES 5,(IY+8)          
  4C04  fdcb08f6       SET 6,(IY+8)          
  4C08  3e04           LD A,04               
  4C0A  cd7d4c         CALL 4C7D             
  4C0D  1806           JR 4C15               

L01_4C0F:      ; vient de 01:4BE7, 01:4C1A
  4C0F  dd7eff         LD A,(IX-1)           
  4C12  cdeb4c         CALL 4CEB             
L01_4C15:      ; vient de 01:4C0D
  4C15  cd364c         CALL 4C36             
  4C18  3815           JR C,4C2F             
  4C1A  28f3           JR Z,4C0F             
  4C1C  18a1           JR 4BBF               

L01_4C1E:      ; vient de 01:4BDB, 01:4C29
  4C1E  dd7eff         LD A,(IX-1)           
  4C21  cdeb4c         CALL 4CEB             
  4C24  cd364c         CALL 4C36             
  4C27  3806           JR C,4C2F             
  4C29  28f3           JR Z,4C1E             
  4C2B  fdcb11ee       SET 5,(IY+17)         
L01_4C2F:      ; vient de 01:4C18, 01:4C27
  4C2F  e1             POP HL                
  4C30  e1             POP HL                
  4C31  ddf9           LD SP,IX              
  4C33  dde1           POP IX                
  4C35  c9             RET                   

L01_4C36:      ; vient de 01:4C15, 01:4C24, 01:4C97, 01:4CBA
  4C36  3836           JR C,4C6E             
  4C38  3a89c0         LD A,(C089)           ; _OP1
  4C3B  fdcb0876       BIT 6,(IY+8)          
  4C3F  281d           JR Z,4C5E             
  4C41  fe05           CP 05                 
  4C43  c8             RET Z                 
  4C44  cf             RST 08                
  4C45  cd7c3d         CALL 3D7C             
  4C48  c8             RET Z                 
  4C49  cd823d         CALL 3D82             
  4C4C  c8             RET Z                 
  4C4D  cd883d         CALL 3D88             
  4C50  c8             RET Z                 
L01_4C51:      ; vient de 01:4C6C
  4C51  cd8916         CALL 1689             
  4C54  cdba3b         CALL 3BBA             
  4C57  cd1e11         CALL 111E             ; _OP2TOOP1
  4C5A  c8             RET Z                 
L01_4C5B:      ; vient de 01:4C62, 01:4C69
  4C5B  97             SUB A                 
  4C5C  3c             INC A                 
  4C5D  c9             RET                   

L01_4C5E:      ; vient de 01:4C3F
  4C5E  e61e           AND 1E                
  4C60  fe04           CP 04                 
  4C62  20f7           JR NZ,4C5B            
  4C64  3ab4c1         LD A,(C1B4)           
  4C67  fe10           CP 10                 
  4C69  20f0           JR NZ,4C5B            
  4C6B  cf             RST 08                
  4C6C  18e3           JR 4C51               

L01_4C6E:      ; vient de 01:4C36
  4C6E  fdcb0876       BIT 6,(IY+8)          
  4C72  2807           JR Z,4C7B             
  4C74  fdcb08ee       SET 5,(IY+8)          
  4C78  cdc047         CALL 47C0             
L01_4C7B:      ; vient de 01:4C72
  4C7B  37             SCF                   
  4C7C  c9             RET                   

L01_4C7D:      ; vient de 01:4B9F, 01:4C0A, 01:4CC6
  4C7D  e5             PUSH HL               
  4C7E  d5             PUSH DE               
  4C7F  f5             PUSH AF               
  4C80  fdcb086e       BIT 5,(IY+8)          
  4C84  2806           JR Z,4C8C             
  4C86  cdc03b         CALL 3BC0             
  4C89  d7             RST 10                
  4C8A  1815           JR 4CA1               

L01_4C8C:      ; vient de 01:4C84
  4C8C  3289c0         LD (C089),A           ; _OP1
  4C8F  cdaa16         CALL 16AA             
L01_4C92:      ; vient de 01:4C9F
  4C92  cdeb4c         CALL 4CEB             
  4C95  380a           JR C,4CA1             
  4C97  cd364c         CALL 4C36             
  4C9A  2005           JR NZ,4CA1            
  4C9C  3a89c0         LD A,(C089)           ; _OP1
  4C9F  18f1           JR 4C92               

L01_4CA1:      ; vient de 01:4C8A, 01:4C95, 01:4C9A
  4CA1  e1             POP HL                
  4CA2  7c             LD A,H                
  4CA3  d1             POP DE                
  4CA4  e1             POP HL                
  4CA5  c9             RET                   

L01_4CA6:      ; vient de 01:4B99
  4CA6  e5             PUSH HL               
  4CA7  d5             PUSH DE               
  4CA8  f5             PUSH AF               
  4CA9  3289c0         LD (C089),A           ; _OP1
  4CAC  216bc2         LD HL,C26B            
  4CAF  cdce4c         CALL 4CCE             
  4CB2  280f           JR Z,4CC3             
L01_4CB4:      ; vient de 01:4CBF
  4CB4  3a89c0         LD A,(C089)           ; _OP1
  4CB7  cdeb4c         CALL 4CEB             
  4CBA  cd364c         CALL 4C36             
  4CBD  3804           JR C,4CC3             
  4CBF  28f3           JR Z,4CB4             
  4CC1  1806           JR 4CC9               

L01_4CC3:      ; vient de 01:4CB2, 01:4CBD
  4CC3  3a89c0         LD A,(C089)           ; _OP1
  4CC6  cd7d4c         CALL 4C7D             
L01_4CC9:      ; vient de 01:4CC1
  4CC9  e1             POP HL                
  4CCA  7c             LD A,H                
  4CCB  d1             POP DE                
  4CCC  e1             POP HL                
  4CCD  c9             RET                   

L01_4CCE:      ; vient de 01:4B89, 01:4CAF
  4CCE  cda524         CALL 24A5             
  4CD1  79             LD A,C                
  4CD2  b7             OR A                  
  4CD3  c8             RET Z                 
  4CD4  118ac0         LD DE,C08A            ; adresse de _OP1EXPM
  4CD7  12             LD (DE),A             
  4CD8  13             INC DE                
  4CD9  edb0           LDIR                  
  4CDB  c9             RET                   

L01_4CDC:      ; vient de 01:4B8F, 01:4BA2
  4CDC  f5             PUSH AF               
  4CDD  e5             PUSH HL               
  4CDE  2142c2         LD HL,C242            
  4CE1  0632           LD B,32               
  4CE3  97             SUB A                 
L01_4CE4:      ; vient de 01:4CE6
  4CE4  77             LD (HL),A             
  4CE5  23             INC HL                
  4CE6  10fc           DJNZ 4CE4             
  4CE8  e1             POP HL                
  4CE9  f1             POP AF                
  4CEA  c9             RET                   

L01_4CEB:      ; vient de 01:4C12, 01:4C21, 01:4C92, 01:4CB7
  4CEB  3289c0         LD (C089),A           ; _OP1
  4CEE  fe0a           CP 0A                 
  4CF0  3e00           LD A,00               
  4CF2  3801           JR C,4CF5             
  4CF4  bf             CP A                  
L01_4CF5:      ; vient de 01:4CF2
  4CF5  cdc63b         CALL 3BC6             
  4CF8  c9             RET                   

L01_4CF9:      ; vient de 01:4674, 01:469A
  4CF9  21e7c3         LD HL,C3E7            
  4CFC  3e41           LD A,41               
  4CFE  cb66           BIT 4,(HL)            
  4D00  c0             RET NZ                
  4D01  3e45           LD A,45               
  4D03  cb6e           BIT 5,(HL)            
  4D05  c0             RET NZ                
  4D06  3e48           LD A,48               
  4D08  cb76           BIT 6,(HL)            
  4D0A  c0             RET NZ                
  4D0B  3e4a           LD A,4A               
  4D0D  c9             RET                   

L01_4D0E:      ; vient de 00:3FAA
  4D0E  cdde4d         CALL 4DDE             
  4D11  fdcb0d66       BIT 4,(IY+13)         ; appflags
  4D15  c28502         JP NZ,0285            
  4D18  cdcc3b         CALL 3BCC             
  4D1B  cd1300         CALL 0013             
  4D1E  280b           JR Z,4D2B             
  4D20  fdcb088e       RES 1,(IY+8)          
  4D24  fdcb0d9e       RES 3,(IY+13)         ; appflags
  4D28  cdcc00         CALL 00CC             
L01_4D2B:      ; vient de 01:4D1E
  4D2B  fdcb0346       BIT 0,(IY+3)          ; graphdraw (graphflags)
  4D2F  2008           JR NZ,4D39            
  4D31  21b309         LD HL,09B3            
  4D34  cdc105         CALL 05C1             
  4D37  180a           JR 4D43               

L01_4D39:      ; vient de 01:4D2F
  4D39  fdcb0d5e       BIT 3,(IY+13)         ; appflags
  4D3D  214c09         LD HL,094C            
  4D40  ccc105         CALL Z,05C1           
L01_4D43:      ; vient de 01:4D37
  4D43  fdcb01f6       SET 6,(IY+1)          
  4D47  cd7146         CALL 4671             
  4D4A  fdcb01b6       RES 6,(IY+1)          
  4D4E  3e81           LD A,81               
  4D50  0e00           LD C,00               
  4D52  c3a103         JP 03A1               

L01_4D55:      ; accent 1 (article de genre 4) : numéro d'accent en C1A6h ; vient de 01:67EF
  4D55  3e01           LD A,01               
  4D57  180a           JR 4D63               

L01_4D59:      ; vient de 01:67F5
  4D59  3e02           LD A,02               
  4D5B  1806           JR 4D63               

L01_4D5D:      ; vient de 01:67FB
  4D5D  3e03           LD A,03               
  4D5F  1802           JR 4D63               

L01_4D61:      ; vient de 01:6801
  4D61  3e04           LD A,04               
L01_4D63:      ; vient de 01:4D57, 01:4D5B, 01:4D5F
  4D63  32a6c1         LD (C1A6),A           
  4D66  fdcb1266       BIT 4,(IY+18)         ; shiftAlpha (indicflags/shiftflags)
  4D6A  cc7102         CALL Z,0271           
  4D6D  c38502         JP 0285               

L01_4D70:      ; lit un nom d'unité dans le programme et rend son code dans A ; vient de 00:3C2C
  4D70  cdd23b         CALL 3BD2             
  4D73  fe33           CP 33                 
  4D75  daa40e         JP C,0EA4             
  4D78  fe3b           CP 3B                 
  4D7A  d2a40e         JP NC,0EA4            
  4D7D  d632           SUB 32                
  4D7F  212464         LD HL,6424            
L01_4D82:      ; vient de 01:4D9E
  4D82  f5             PUSH AF               
  4D83  c5             PUSH BC               
  4D84  d5             PUSH DE               
L01_4D85:      ; vient de 01:4DD1
  4D85  f5             PUSH AF               
  4D86  23             INC HL                
  4D87  7e             LD A,(HL)             
  4D88  b7             OR A                  
  4D89  2021           JR NZ,4DAC            
  4D8B  f1             POP AF                
  4D8C  b7             OR A                  
  4D8D  2811           JR Z,4DA0             
L01_4D8F:      ; vient de 01:4DCC
  4D8F  23             INC HL                
  4D90  23             INC HL                
  4D91  e5             PUSH HL               
  4D92  114d66         LD DE,664D            
  4D95  ed52           SBC HL,DE             
  4D97  d2a40e         JP NC,0EA4            
  4D9A  e1             POP HL                
  4D9B  d1             POP DE                
  4D9C  c1             POP BC                
  4D9D  f1             POP AF                
  4D9E  18e2           JR 4D82               

L01_4DA0:      ; vient de 01:4D8D
  4DA0  23             INC HL                
  4DA1  7e             LD A,(HL)             
  4DA2  211bce         LD HL,CE1B            
  4DA5  cd9917         CALL 1799             
  4DA8  c1             POP BC                
  4DA9  c1             POP BC                
  4DAA  c1             POP BC                
  4DAB  c9             RET                   

L01_4DAC:      ; vient de 01:4D89
  4DAC  cdd54d         CALL 4DD5             
  4DAF  329bc3         LD (C39B),A           
  4DB2  cde218         CALL 18E2             ; _inc_ptr_bde
  4DB5  e5             PUSH HL               
  4DB6  78             LD A,B                
  4DB7  62             LD H,D                
  4DB8  6b             LD L,E                
  4DB9  cd211c         CALL 1C21             ; _GETB_AHL
  4DBC  cdd54d         CALL 4DD5             
  4DBF  219bc3         LD HL,C39B            
  4DC2  be             CP (HL)               
  4DC3  e1             POP HL                
  4DC4  2808           JR Z,4DCE             
  4DC6  f1             POP AF                
L01_4DC7:      ; vient de 01:4DD3
  4DC7  af             XOR A                 
L01_4DC8:      ; vient de 01:4DCA
  4DC8  23             INC HL                
  4DC9  be             CP (HL)               
  4DCA  20fc           JR NZ,4DC8            
  4DCC  18c1           JR 4D8F               

L01_4DCE:      ; vient de 01:4DC4
  4DCE  f1             POP AF                
  4DCF  d601           SUB 01                
  4DD1  30b2           JR NC,4D85            
  4DD3  18f2           JR 4DC7               

L01_4DD5:      ; met une lettre minuscule en majuscule ; vient de 01:4DAC, 01:4DBC
  4DD5  fe61           CP 61                 
  4DD7  d8             RET C                 
  4DD8  fe7b           CP 7B                 
  4DDA  d0             RET NC                
  4DDB  d620           SUB 20                
  4DDD  c9             RET                   

L01_4DDE:      ; vient de 01:4D0E
  4DDE  f5             PUSH AF               
  4DDF  3ab4c1         LD A,(C1B4)           
  4DE2  fe24           CP 24                 
  4DE4  3810           JR C,4DF6             
  4DE6  fe26           CP 26                 
  4DE8  3802           JR C,4DEC             
  4DEA  200a           JR NZ,4DF6            
L01_4DEC:      ; vient de 01:4DE8
  4DEC  f1             POP AF                
  4DED  cdd83b         CALL 3BD8             
  4DF0  3a05c0         LD A,(C005)           
  4DF3  c38b05         JP 058B               

L01_4DF6:      ; vient de 01:4DE4, 01:4DEA
  4DF6  f1             POP AF                
  4DF7  c9             RET                   

  4DF8  ds 15, FFh            ; remplissage

  4E07  db FEh,C0h,00h,00h,60h,00h,00h,30h,00h,00h,18h,00h,00h,0Ch,00h,00h
  4E17  db 06h,FFh,FFh,FFh,E0h,00h,00h,30h,00h,00h,18h,00h,00h,0Ch,00h,00h
  4E27  db 06h,C0h,00h,00h,7Fh,FFh,FFh,F0h,00h,00h,18h,00h,00h,0Ch,00h,00h
  4E37  db 06h,C0h,00h,00h,60h,00h,00h,3Fh,FFh,FFh,F8h,00h,00h,0Ch,00h,00h
  4E47  db 06h,C0h,00h,00h,60h,00h,00h,30h,00h,00h,1Fh,FFh,FFh,FCh,00h,00h
  4E57  db 06h,C0h,00h,00h,60h,00h,00h,30h,00h,00h,18h,00h,00h,0Fh,FFh,FFh
  4E67  db FEh

; Adresse de la définition de chaque menu, par numéro (00h à 8Bh)
  4E68  dw 4F80h,4F88h,4FA8h,4FC8h,D64Ch,4FD2h,4FE6h,4FF6h
  4E78  dw 5000h,500Eh,D62Ch,5024h,5036h,5042h,5064h,506Eh
  4E88  dw 5078h,5082h,5179h,51BFh,51E7h,508Ch,509Ah,50AAh
  4E98  dw 50B6h,50BEh,50DEh,50E1h,50E7h,50F3h,50F6h,5100h
  4EA8  dw 5112h,511Ch,5163h,5128h,512Bh,514Bh,513Fh,516Fh
  4EB8  dw 51F1h,51F7h,51FAh,51FDh,520Fh,522Bh,5251h,526Fh
  4EC8  dw 5291h,52B3h,52CBh,52D5h,52F9h,5307h,5632h,532Dh
  4ED8  dw 5347h,5353h,53A7h,53BDh,5311h,53CFh,53EFh,540Fh
  4EE8  dw 541Fh,5439h,5455h,5477h,548Fh,54B5h,54D1h,54DDh
  4EF8  dw 5501h,551Dh,552Bh,554Bh,5571h,557Dh,557Fh,558Bh
  4F08  dw 5591h,559Dh,55A9h,55B5h,55BFh,55D1h,55E3h,55F7h
  4F18  dw 560Dh,5615h,5621h,5635h,563Dh,5657h,5675h,567Fh
  4F28  dw 5683h,5689h,5693h,5697h,569Dh,56A0h,56ACh,56BCh
  4F38  dw 56C8h,56D2h,56D5h,57BAh,57C6h,57CEh,56D8h,56F0h
  4F48  dw 5710h,5724h,5744h,5758h,5762h,5772h,577Eh,5790h
  4F58  dw 57A2h,57AEh,57DAh,D1C3h,57E4h,5624h,5185h,51B9h
  4F68  dw 5387h,5393h,539Fh,5579h,5419h,518Fh,5199h,51A3h
  4F78  dw 51AFh,518Bh,5645h,53E3h

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  4F80  db 09h,03h         ; menu 00h : options, 3 cases
  4F82  dw 664Eh        ; MISC
  4F84  dw 6655h        ; GREEK
  4F86  dw 665Dh        ; INTL

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  4F88  db 08h,0Fh         ; menu 01h : options, 15 cases
  4F8A  dw FF3Fh        ; caractère ?
  4F8C  dw FF23h        ; caractère #
  4F8E  dw FF26h        ; caractère &
  4F90  dw FF25h        ; caractère %
  4F92  dw FF27h        ; caractère '
  4F94  dw FF21h        ; caractère !
  4F96  dw FF40h        ; caractère @
  4F98  dw FF24h        ; caractère $
  4F9A  dw FF7Eh        ; caractère ~
  4F9C  dw FF7Ch        ; caractère |
  4F9E  dw FFB9h        ; caractère ¿
  4FA0  dw FFB4h        ; caractère Ñ
  4FA2  dw FFB5h        ; caractère ñ
  4FA4  dw FFB2h        ; caractère Ç
  4FA6  dw FFB3h        ; caractère ç

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  4FA8  db 08h,0Fh         ; menu 02h : options, 15 cases
  4FAA  dw FFBBh        ; caractère α
  4FAC  dw FFBCh        ; caractère β
  4FAE  dw FFBDh        ; caractère γ
  4FB0  dw FFBEh        ; caractère Δ
  4FB2  dw FFBFh        ; caractère δ
  4FB4  dw FFC0h        ; caractère ε
  4FB6  dw FFC1h        ; caractère θ
  4FB8  dw FFC2h        ; caractère λ
  4FBA  dw FFC3h        ; caractère μ
  4FBC  dw FFC5h        ; caractère ρ
  4FBE  dw FFC6h        ; caractère Σ
  4FC0  dw FFC7h        ; caractère σ
  4FC2  dw FFC8h        ; caractère τ
  4FC4  dw FFC9h        ; caractère φ
  4FC6  dw FFCAh        ; caractère Ω

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  4FC8  db 08h,04h         ; menu 03h : options, 4 cases
  4FCA  dw 67EEh        ; ´
  4FCC  dw 67F4h        ; `
  4FCE  dw 67FAh        ; ^
  4FD0  dw 6800h        ; ¨

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  4FD2  db 08h,09h         ; menu 05h : options, 9 cases
  4FD4  dw 6090h        ; round
  4FD6  dw 5E8Dh        ; iPart
  4FD8  dw 5E04h        ; fPart
  4FDA  dw 5E81h        ; int
  4FDC  dw 5BF8h        ; abs
  4FDE  dw 60F1h        ; sign
  4FE0  dw 5F01h        ; min
  4FE2  dw 5EF0h        ; max
  4FE4  dw 5F06h        ; mod

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  4FE6  db 08h,07h         ; menu 06h : options, 7 cases
  4FE8  dw FF21h        ; caractère !
  4FEA  dw 5F37h        ; nPr
  4FEC  dw 5F19h        ; nCr
  4FEE  dw 6011h        ; rand
  4FF0  dw 6020h        ; randInt
  4FF2  dw 6030h        ; randNorm
  4FF4  dw 6017h        ; randBin

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  4FF6  db 08h,04h         ; menu 07h : options, 4 cases
  4FF8  dw FF14h        ; caractère °
  4FFA  dw FF15h        ; caractère ʳ
  4FFC  dw FF27h        ; caractère '
  4FFE  dw 62A3h        ; ►DMS

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5000  db 08h,06h         ; menu 08h : options, 6 cases
  5002  dw 6112h        ; sinh
  5004  dw 5CA8h        ; cosh
  5006  dw 6191h        ; tanh
  5008  dw 6118h        ; sinh⁻¹
  500A  dw 5CAEh        ; cosh⁻¹
  500C  dw 6197h        ; tanh⁻¹

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  500E  db 08h,0Ah         ; menu 09h : options, 10 cases
  5010  dw 6181h        ; sum
  5012  dw 5FBFh        ; prod
  5014  dw 60C0h        ; seq
  5016  dw 5EB1h        ; lcm
  5018  dw 5E11h        ; gcd
  501A  dw 62A9h        ; ►Frac
  501C  dw FF25h        ; caractère %
  501E  dw 5F7Ah        ; pEval
  5020  dw 6245h        ; ˣ√
  5022  dw 5D9Ah        ; eval

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5024  db 09h,08h         ; menu 0Bh : options, 8 cases
  5026  dw 5DA0h        ; evalF
  5028  dw 5F1Eh        ; nDer
  502A  dw 5CE7h        ; der1
  502C  dw 5CEDh        ; der2
  502E  dw 5DE5h        ; fnInt
  5030  dw 5DDFh        ; fMin
  5032  dw 5DD9h        ; fMax
  5034  dw 5C0Eh        ; arc

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5036  db 09h,05h         ; menu 0Ch : options, 5 cases
  5038  dw 668Dh        ; A-F
  503A  dw 6693h        ; TYPE
  503C  dw 669Ah        ; CONV
  503E  dw 66A1h        ; BOOL
  5040  dw 66A8h        ; BIT

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5042  db 08h,05h         ; menu 0Dh : options, 5 cases
  5044  dw FF0Bh        ; caractère B
  5046  dw FF0Ch        ; caractère C
  5048  dw FF0Dh        ; caractère D
  504A  dw FF0Eh        ; caractère E
  504C  dw FF0Fh        ; caractère F

  504E  db 08h,0Ah,06h,68h,0Ch,FFh,0Dh,FFh,0Eh,FFh,0Fh,FFh,0Ah,FFh,0Bh,FFh
  505E  db 0Ch,FFh,0Dh,FFh,0Eh,68h

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5064  db 08h,04h         ; menu 0Eh : options, 4 cases
  5066  dw FF01h        ; caractère ᵇ
  5068  dw FF04h        ; caractère ʰ
  506A  dw FF02h        ; caractère ᵒ
  506C  dw FF03h        ; caractère ᵈ

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  506E  db 08h,04h         ; menu 0Fh : options, 4 cases
  5070  dw 6291h        ; ►Bin
  5072  dw 62B0h        ; ►Hex
  5074  dw 62B6h        ; ►Oct
  5076  dw 629Dh        ; ►Dec

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5078  db 08h,04h         ; menu 10h : options, 4 cases
  507A  dw 5BFDh        ; and
  507C  dw 5F49h        ; or
  507E  dw 61DBh        ; xor
  5080  dw 5F32h        ; not

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5082  db 08h,04h         ; menu 11h : options, 4 cases
  5084  dw 608Ah        ; rotR
  5086  dw 6084h        ; rotL
  5088  dw 60E3h        ; shftR
  508A  dw 60DCh        ; shftL

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  508C  db 09h,06h         ; menu 15h : options, 6 cases
  508E  dw 6266h        ; ==
  5090  dw FF3Ch        ; caractère <
  5092  dw FF3Eh        ; caractère >
  5094  dw FF17h        ; caractère ≤
  5096  dw FF19h        ; caractère ≥
  5098  dw FF18h        ; caractère ≠

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  509A  db 09h,07h         ; menu 16h : options, 7 cases
  509C  dw 5C84h        ; conj
  509E  dw 6048h        ; real
  50A0  dw 5E6Dh        ; imag
  50A2  dw 5BF8h        ; abs
  50A4  dw 5C02h        ; angle
  50A6  dw 62C2h        ; ►Rec
  50A8  dw 62BCh        ; ►Pol

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  50AA  db 09h,05h         ; menu 17h : options, 5 cases
  50AC  dw FF22h        ; caractère "
  50AE  dw 617Ch        ; sub
  50B0  dw 5EDBh        ; lngth
  50B2  dw 5D8Ch        ; Eq►St
  50B4  dw 6175h        ; St►Eq

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  50B6  db 09h,03h         ; menu 18h : options, 3 cases
  50B8  dw 66B4h        ; BLTIN
  50BA  dw 0987h        ; article de genre 1
  50BC  dw 66BCh        ; USER

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  50BE  db 08h,0Fh         ; menu 19h : options, 15 cases
  50C0  dw 63EDh        ; Na
  50C2  dw 63F1h        ; k
  50C4  dw 63F4h        ; Cc
  50C6  dw 63F8h        ; ec
  50C8  dw 63FCh        ; Rc
  50CA  dw 6400h        ; Gc
  50CC  dw 6404h        ; g
  50CE  dw 6407h        ; Me
  50D0  dw 640Bh        ; Mp
  50D2  dw 640Fh        ; Mn
  50D4  dw 6413h        ; μ0
  50D6  dw 6417h        ; ε0
  50D8  dw 641Bh        ; h
  50DA  dw 641Eh        ; c
  50DC  dw 6421h        ; u

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  50DE  db 18h             ; menu 1Ah : options
  50DF  dw 4B20h           ; routine qui remplit les cases avec des noms de variables

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  50E1  db 09h,02h         ; menu 1Bh : options, 2 cases
  50E3  dw 66B4h        ; BLTIN
  50E5  dw 66BCh        ; USER

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  50E7  db 09h,05h         ; menu 1Ch : options, 5 cases
  50E9  dw 66C3h        ; NAM▶S
  50EB  dw 0992h        ; article de genre 1
  50ED  dw 66CBh        ; MATH
  50EF  dw 66D2h        ; OPS
  50F1  dw 66EDh        ; CPLX

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  50F3  db 18h             ; menu 1Dh : options
  50F4  dw 4B24h           ; routine qui remplit les cases avec des noms de variables

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  50F6  db 08h,04h         ; menu 1Eh : options, 4 cases
  50F8  dw 5CB5h        ; cross
  50FA  dw 61C0h        ; unitV
  50FC  dw 5F24h        ; norm
  50FE  dw 5D26h        ; dot

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5100  db 08h,08h         ; menu 1Fh : options, 8 cases
  5102  dw 5CFFh        ; dim
  5104  dw 5DBFh        ; Fill
  5106  dw 62BCh        ; ►Pol
  5108  dw 6297h        ; ►Cyl
  510A  dw 62C8h        ; ►Sph
  510C  dw 62C2h        ; ►Rec
  510E  dw 5ED0h        ; li►vc
  5110  dw 61C7h        ; vc►li

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5112  db 09h,04h         ; menu 20h : options, 4 cases
  5114  dw 66C3h        ; NAM▶S
  5116  dw 66CBh        ; MATH
  5118  dw 66D2h        ; OPS
  511A  dw 66EDh        ; CPLX

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  511C  db 09h,05h         ; menu 21h : options, 5 cases
  511E  dw 66D8h        ; NAM▶S
  5120  dw 099Dh        ; article de genre 1
  5122  dw 66E0h        ; MATH
  5124  dw 66E7h        ; OPS
  5126  dw 66EDh        ; CPLX

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5128  db 18h             ; menu 23h : options
  5129  dw 4B28h           ; routine qui remplit les cases avec des noms de variables

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  512B  db 08h,09h         ; menu 24h : options, 9 cases
  512D  dw 5CF3h        ; det
  512F  dw FF16h        ; caractère ᵀ
  5131  dw 5F24h        ; norm
  5133  dw 5D75h        ; eigVl
  5135  dw 5D6Eh        ; eigVc
  5137  dw 607Dh        ; rnorm
  5139  dw 5C77h        ; cnorm
  513B  dw 5EECh        ; LU
  513D  dw 5C7Eh        ; cond

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  513F  db 08h,05h         ; menu 26h : options, 5 cases
  5141  dw 5C84h        ; conj
  5143  dw 6048h        ; real
  5145  dw 5E6Dh        ; imag
  5147  dw 5BF8h        ; abs
  5149  dw 5C02h        ; angle

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  514B  db 08h,0Bh         ; menu 25h : options, 11 cases
  514D  dw 5CFFh        ; dim
  514F  dw 5DBFh        ; Fill
  5151  dw 5E62h        ; ident
  5153  dw 6064h        ; ref
  5155  dw 6097h        ; rref
  5157  dw 5C2Ah        ; aug
  5159  dw 609Dh        ; rSwap
  515B  dw 6003h        ; rAdd
  515D  dw 5F12h        ; multR
  515F  dw 5F0Bh        ; mRAdd
  5161  dw 6029h        ; randM

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5163  db 03h,05h         ; menu 22h : options, 5 cases
  5165  dw 5902h        ; INSr
  5167  dw 5872h        ; DELr
  5169  dw 58EDh        ; INSc
  516B  dw 5855h        ; DELc
  516D  dw 5A62h        ; ►REAL

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  516F  db 09h,04h         ; menu 27h : options, 4 cases
  5171  dw 66D8h        ; NAM▶S
  5173  dw 66E0h        ; MATH
  5175  dw 66E7h        ; OPS
  5177  dw 66EDh        ; CPLX

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5179  db 09h,05h         ; menu 12h : options, 5 cases
  517B  dw FF7Bh        ; caractère {
  517D  dw FF7Dh        ; caractère }
  517F  dw 6763h        ; NAM▶S
  5181  dw 0A24h        ; article de genre 1
  5183  dw 66AEh        ; OPS

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5185  db 03h,02h         ; menu 7Eh : options, 2 cases
  5187  dw 0A7Eh        ; article de genre 1
  5189  dw 0A90h        ; article de genre 1

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  518B  db 03h,01h         ; menu 89h : options, 1 cases
  518D  dw 0A7Eh        ; article de genre 1

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  518F  db 03h,04h         ; menu 85h : options, 4 cases
  5191  dw 0A90h        ; article de genre 1
  5193  dw 59AFh        ; SELCT
  5195  dw 0949h        ; x
  5197  dw FF79h        ; caractère y

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5199  db 03h,04h         ; menu 86h : options, 4 cases
  519B  dw 0A90h        ; article de genre 1
  519D  dw 59AFh        ; SELCT
  519F  dw FFC1h        ; caractère θ
  51A1  dw FF72h        ; caractère r

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  51A3  db 03h,05h         ; menu 87h : options, 5 cases
  51A5  dw 0A90h        ; article de genre 1
  51A7  dw 59AFh        ; SELCT
  51A9  dw FF74h        ; caractère t
  51AB  dw 5BF0h        ; xt
  51AD  dw 5BF4h        ; yt

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  51AF  db 03h,04h         ; menu 88h : options, 4 cases
  51B1  dw 0A90h        ; article de genre 1
  51B3  dw 59AFh        ; SELCT
  51B5  dw FF74h        ; caractère t
  51B7  dw FF51h        ; caractère Q

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  51B9  db 09h,02h         ; menu 7Fh : options, 2 cases
  51BB  dw 5E5Bh        ; IAuto
  51BD  dw 5E55h        ; IAsk

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  51BF  db 08h,13h         ; menu 13h : options, 19 cases
  51C1  dw 5D04h        ; dimL
  51C3  dw 6135h        ; sortA
  51C5  dw 613Ch        ; sortD
  51C7  dw 5F01h        ; min
  51C9  dw 5EF0h        ; max
  51CB  dw 6181h        ; sum
  51CD  dw 5FBFh        ; prod
  51CF  dw 60C0h        ; seq
  51D1  dw 5ED0h        ; li►vc
  51D3  dw 61C7h        ; vc►li
  51D5  dw 5DBFh        ; Fill
  51D7  dw 5C2Ah        ; aug
  51D9  dw 5CBCh        ; cSum
  51DB  dw 5CD5h        ; Deltalst
  51DD  dw 6143h        ; Sortx
  51DF  dw 614Ah        ; Sorty
  51E1  dw 60B2h        ; Select
  51E3  dw 60CBh        ; SetLEdit
  51E5  dw 5DFEh        ; Form

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  51E7  db 09h,04h         ; menu 14h : options, 4 cases
  51E9  dw FF7Bh        ; caractère {
  51EB  dw FF7Dh        ; caractère }
  51ED  dw 6763h        ; NAM▶S
  51EF  dw 66AEh        ; OPS

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  51F1  db 09h,02h         ; menu 28h : options, 2 cases
  51F3  dw 66F4h        ; NAM▶S
  51F5  dw 09A8h        ; article de genre 1

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  51F7  db 18h             ; menu 29h : options
  51F8  dw 4B2Ch           ; routine qui remplit les cases avec des noms de variables

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  51FA  db 19h             ; menu 2Ah : options
  51FB  dw 4B2Ch           ; routine qui remplit les cases avec des noms de variables

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  51FD  db 03h,08h         ; menu 2Bh : options, 8 cases
  51FF  dw 594Eh        ; PAGE↓
  5201  dw 5946h        ; PAGE↑
  5203  dw 66FCh        ; I/O
  5205  dw 6702h        ; CTL
  5207  dw 58EDh        ; INSc
  5209  dw 5855h        ; DELc
  520B  dw 5A17h        ; UNDEL
  520D  dw FF3Ah        ; caractère :

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  520F  db 00h,0Dh         ; menu 2Ch : options, 13 cases
  5211  dw 5E7Ah        ; Input
  5213  dw 5FC5h        ; Prompt
  5215  dw 5D12h        ; Disp
  5217  dw 5D18h        ; DispG
  5219  dw 5D1Fh        ; DispT
  521B  dw 5C70h        ; ClTbl
  521D  dw 5E16h        ; Get
  521F  dw 60BAh        ; Send
  5221  dw 5E1Bh        ; getKy
  5223  dw 5C61h        ; ClLCD
  5225  dw FF22h        ; caractère "
  5227  dw 5F4Dh        ; Outpt
  5229  dw 5E73h        ; InpSt

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  522B  db 00h,12h         ; menu 2Dh : options, 18 cases
  522D  dw 5E69h        ; If
  522F  dw 61ABh        ; Then
  5231  dw 5D7Ch        ; Else
  5233  dw 5DF9h        ; For
  5235  dw 5D82h        ; End
  5237  dw 61D4h        ; While
  5239  dw 6069h        ; Repeat
  523B  dw 5EFBh        ; Menu
  523D  dw 5EACh        ; Lbl
  523F  dw 5E22h        ; Goto
  5241  dw 5E94h        ; IS>
  5243  dw 5D53h        ; DS<
  5245  dw 5F73h        ; Pause
  5247  dw 6071h        ; Return
  5249  dw 6161h        ; Stop
  524B  dw 5CDFh        ; DelVar
  524D  dw 5E39h        ; GrStl
  524F  dw 5EB6h        ; LCust

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5251  db 09h,0Eh         ; menu 2Eh : options, 14 cases
  5253  dw 6708h        ; VARS
  5255  dw 670Fh        ; WIND
  5257  dw 6716h        ; ZOOM
  5259  dw 61B1h        ; Trace
  525B  dw 5D18h        ; DispG
  525D  dw 671Dh        ; MATH
  525F  dw 6724h        ; DRAW
  5261  dw 0A0Ch        ; article de genre 1
  5263  dw 5D45h        ; DrEqu
  5265  dw 615Ah        ; StGDB
  5267  dw 603Ah        ; RcGDB
  5269  dw 5D9Ah        ; eval
  526B  dw 6167h        ; StPic
  526D  dw 6041h        ; RcPic

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  526F  db 08h,10h         ; menu 2Fh : options, 16 cases
  5271  dw 62EFh        ; y
  5273  dw 0949h        ; x
  5275  dw 62EBh        ; xt
  5277  dw 62F2h        ; yt
  5279  dw 62E8h        ; t
  527B  dw 62E5h        ; r
  527D  dw 62F6h        ; θ
  527F  dw 62DAh        ; Q
  5281  dw 62DDh        ; Q'
  5283  dw 62E8h        ; t
  5285  dw 5DF3h        ; FnOn
  5287  dw 5DECh        ; FnOff
  5289  dw 5C2Fh        ; Axes
  528B  dw 62E1h        ; QI
  528D  dw 62F9h        ; dTime
  528F  dw 6300h        ; fldRes

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5291  db 08h,10h         ; menu 30h : options, 16 cases
  5293  dw 6315h        ; xMin
  5295  dw 631Bh        ; xMax
  5297  dw 6321h        ; xScl
  5299  dw 6327h        ; yMin
  529B  dw 632Dh        ; yMax
  529D  dw 6333h        ; yScl
  529F  dw 6339h        ; tMin
  52A1  dw 633Fh        ; tMax
  52A3  dw 6345h        ; tStep
  52A5  dw 634Ch        ; θMin
  52A7  dw 6352h        ; θMax
  52A9  dw 6358h        ; θStep
  52AB  dw 635Fh        ; tPlot
  52AD  dw 6366h        ; difTol
  52AF  dw 6308h        ; xRes
  52B1  dw 630Eh        ; EStep

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  52B3  db 08h,0Bh         ; menu 31h : options, 11 cases
  52B5  dw 6201h        ; ZInt
  52B7  dw 61FCh        ; ZIn
  52B9  dw 6207h        ; ZOut
  52BB  dw 6220h        ; ZStd
  52BD  dw 620Dh        ; ZPrev
  52BF  dw 61F6h        ; ZFit
  52C1  dw 621Ah        ; ZSqr
  52C3  dw 6226h        ; ZTrig
  52C5  dw 61EFh        ; ZDecm
  52C7  dw 61E8h        ; ZData
  52C9  dw 6214h        ; ZRcl

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  52CB  db 08h,04h         ; menu 32h : options, 4 cases
  52CD  dw 5DDFh        ; fMin
  52CF  dw 5DD9h        ; fMax
  52D1  dw 5C0Eh        ; arc
  52D3  dw 5DE5h        ; fnInt

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  52D5  db 08h,11h         ; menu 33h : options, 17 cases
  52D7  dw 60D5h        ; Shade
  52D9  dw 5EC4h        ; Line
  52DB  dw 61CEh        ; Vert
  52DD  dw 5E4Bh        ; Horiz
  52DF  dw 5C53h        ; Circl
  52E1  dw 5D34h        ; DrawF
  52E3  dw 5FDBh        ; PtOn
  52E5  dw 5FD4h        ; PtOff
  52E7  dw 5FCDh        ; PtChg
  52E9  dw 5C5Ah        ; ClDrw
  52EB  dw 5FF5h        ; PxOn
  52ED  dw 5FEEh        ; PxOff
  52EF  dw 5FE7h        ; PxChg
  52F1  dw 5FFBh        ; PxTest
  52F3  dw 61A5h        ; Text
  52F5  dw 619Eh        ; TanLn
  52F7  dw 5D4Ch        ; DrInv

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  52F9  db 09h,06h         ; menu 34h : options, 6 cases
  52FB  dw 6664h        ; CALC
  52FD  dw 0A24h        ; article de genre 1
  52FF  dw 0A2Fh        ; article de genre 1
  5301  dw 09B9h        ; article de genre 1
  5303  dw 676Bh        ; VARS
  5305  dw 0B02h        ; article de genre 1

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5307  db 09h,04h         ; menu 35h : options, 4 cases
  5309  dw 0A9Ch        ; article de genre 1
  530B  dw 0A24h        ; article de genre 1
  530D  dw 09B9h        ; article de genre 1
  530F  dw 0B02h        ; article de genre 1

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5311  db 08h,0Dh         ; menu 3Ch : options, 13 cases
  5313  dw 5BA7h        ; OneVar
  5315  dw 5BAFh        ; TwoVar
  5317  dw 5BB7h        ; LinR
  5319  dw 5BBDh        ; LnR
  531B  dw 5BC2h        ; ExpR
  531D  dw 5BC8h        ; PwrR
  531F  dw 5BCEh        ; SinR
  5321  dw 5BD4h        ; LgstR
  5323  dw 5BDBh        ; P2Reg
  5325  dw 5BE2h        ; P3Reg
  5327  dw 5BE9h        ; P4Reg
  5329  dw 616Eh        ; StReg
  532B  dw 60EAh        ; ShwSt

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  532D  db 08h,0Ch         ; menu 37h : options, 12 cases
  532F  dw 5BA7h        ; OneVar
  5331  dw 5BAFh        ; TwoVar
  5333  dw 5BB7h        ; LinR
  5335  dw 5BBDh        ; LnR
  5337  dw 5BC2h        ; ExpR
  5339  dw 5BC8h        ; PwrR
  533B  dw 5BCEh        ; SinR
  533D  dw 5BD4h        ; LgstR
  533F  dw 5BDBh        ; P2Reg
  5341  dw 5BE2h        ; P3Reg
  5343  dw 5BE9h        ; P4Reg
  5345  dw 616Eh        ; StReg

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5347  db 00h,05h         ; menu 38h : options, 5 cases
  5349  dw 58FBh        ; INSi
  534B  dw 586Bh        ; DELi
  534D  dw 6143h        ; Sortx
  534F  dw 614Ah        ; Sorty
  5351  dw 5828h        ; CLRxy

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5353  db 08h,19h         ; menu 39h : options, 25 cases
  5355  dw FFCBh        ; caractère x̄
  5357  dw 6376h        ; σx
  5359  dw 637Ah        ; Sx
  535B  dw FFCCh        ; caractère ȳ
  535D  dw 637Eh        ; σy
  535F  dw 6382h        ; Sy
  5361  dw 6386h        ; Σx
  5363  dw 638Ah        ; Σx²
  5365  dw 638Fh        ; Σy
  5367  dw 6393h        ; Σy²
  5369  dw 6398h        ; Σxy
  536B  dw 639Dh        ; RegEq
  536D  dw 63A4h        ; corr
  536F  dw 63AAh        ; a
  5371  dw 63ADh        ; b
  5373  dw 63B0h        ; n
  5375  dw 63BAh        ; minX
  5377  dw 63C0h        ; maxX
  5379  dw 63C6h        ; minY
  537B  dw 63CCh        ; maxY
  537D  dw 63D2h        ; Med
  537F  dw 63B3h        ; PRegC
  5381  dw 63D7h        ; Qrtl1
  5383  dw 63DEh        ; Qrtl3
  5385  dw 63E5h        ; tolMet

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5387  db 00h,05h         ; menu 80h : options, 5 cases
  5389  dw 5AEEh        ; PLOT1
  538B  dw 5AF6h        ; PLOT2
  538D  dw 5AFEh        ; PLOT3
  538F  dw 5F88h        ; PlOn
  5391  dw 5F81h        ; PlOff

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5393  db 08h,05h         ; menu 81h : options, 5 cases
  5395  dw 5B0Dh        ; SCAT
  5397  dw 5B14h        ; xyLIN▶
  5399  dw 5B23h        ; MBOX
  539B  dw 5B06h        ; HIST
  539D  dw 5B1Dh        ; BOX

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  539F  db 08h,03h         ; menu 82h : options, 3 cases
  53A1  dw 5B32h        ; <E4>
  53A3  dw 5B2Eh        ; <E5>
  53A5  dw 5B2Ah        ; <E6>

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  53A7  db 00h,0Ah         ; menu 3Ah : options, 10 cases
  53A9  dw 58DCh        ; HIST
  53AB  dw 59A7h        ; SCAT
  53AD  dw 5A40h        ; xyLIN▶
  53AF  dw 592Bh        ; BOX
  53B1  dw 5923h        ; MBOX
  53B3  dw 588Ah        ; DRREG
  53B5  dw 5818h        ; CLDRW
  53B7  dw 5D34h        ; DrawF
  53B9  dw 59F3h        ; STPIC
  53BB  dw 5987h        ; RCPIC

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  53BD  db 09h,08h         ; menu 3Bh : options, 8 cases
  53BF  dw 6779h        ; CALC
  53C1  dw 676Bh        ; VARS
  53C3  dw 6787h        ; PLOT
  53C5  dw 6780h        ; DRAW
  53C7  dw 5DB1h        ; fcstx
  53C9  dw 5DB8h        ; fcsty
  53CB  dw 6143h        ; Sortx
  53CD  dw 614Ah        ; Sorty

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  53CF  db 08h,09h         ; menu 3Dh : options, 9 cases
  53D1  dw 5E45h        ; Hist
  53D3  dw 60A4h        ; Scatter
  53D5  dw 61E0h        ; xyline
  53D7  dw 5C4Bh        ; Box
  53D9  dw 5EF5h        ; MBox
  53DB  dw 5D34h        ; DrawF
  53DD  dw 5C5Ah        ; ClDrw
  53DF  dw 6167h        ; StPic
  53E1  dw 6041h        ; RcPic

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  53E3  db 08h,05h         ; menu 8Bh : options, 5 cases
  53E5  dw 5F8Eh        ; Plot1
  53E7  dw 5F95h        ; Plot2
  53E9  dw 5F9Ch        ; Plot3
  53EB  dw 5F88h        ; PlOn
  53ED  dw 5F81h        ; PlOff

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  53EF  db 03h,0Fh         ; menu 3Eh : options, 15 cases
  53F1  dw 5B9Fh        ; CATLG
  53F3  dw 5B36h        ; ALL
  53F5  dw 5B81h        ; REAL
  53F7  dw 5B4Bh        ; CPLX
  53F9  dw 5B5Eh        ; LIST
  53FB  dw 5B97h        ; VECTR
  53FD  dw 5B65h        ; MATRX
  53FF  dw 5B8Fh        ; STRNG
  5401  dw 5B52h        ; EQU
  5403  dw 5B44h        ; CONS
  5405  dw 5B73h        ; PRGM
  5407  dw 5B58h        ; GDB
  5409  dw 5B6Dh        ; PIC
  540B  dw 5B88h        ; STAT
  540D  dw 5B7Ah        ; WIND

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  540F  db 03h,04h         ; menu 3Fh : options, 4 cases
  5411  dw 594Eh        ; PAGE↓
  5413  dw 5946h        ; PAGE↑
  5415  dw 584Dh        ; CUSTM
  5417  dw 5807h        ; BLANK

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5419  db 03h,02h         ; menu 84h : options, 2 cases
  541B  dw 594Eh        ; PAGE↓
  541D  dw 5946h        ; PAGE↑

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  541F  db 03h,0Ch         ; menu 40h : options, 12 cases
  5421  dw 5B36h        ; ALL
  5423  dw 5B81h        ; REAL
  5425  dw 5B4Bh        ; CPLX
  5427  dw 5B5Eh        ; LIST
  5429  dw 5B97h        ; VECTR
  542B  dw 5B65h        ; MATRX
  542D  dw 5B8Fh        ; STRNG
  542F  dw 5B52h        ; EQU
  5431  dw 5B44h        ; CONS
  5433  dw 5B73h        ; PRGM
  5435  dw 5B58h        ; GDB
  5437  dw 5B6Dh        ; PIC

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5439  db 07h,0Dh         ; menu 41h : options, 13 cases
  543B  dw 09C4h        ; article de genre 1
  543D  dw 09F5h        ; article de genre 1
  543F  dw 672Bh        ; ZOOM
  5441  dw 5A05h        ; TRACE
  5443  dw 58D4h        ; GRAPH
  5445  dw 6732h        ; MATH
  5447  dw 6739h        ; DRAW
  5449  dw 0A00h        ; article de genre 1
  544B  dw 59D5h        ; STGDB
  544D  dw 597Eh        ; RCGDB
  544F  dw 58AEh        ; EVAL
  5451  dw 59F3h        ; STPIC
  5453  dw 5987h        ; RCPIC

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5455  db 04h,10h         ; menu 42h : options, 16 cases
  5457  dw 5A6Ah        ; BOX
  5459  dw 5A8Bh        ; ZIN
  545B  dw 5AACh        ; ZOUT
  545D  dw 5AC5h        ; ZSTD
  545F  dw 5AB4h        ; ZPREV
  5461  dw 5A83h        ; ZFIT
  5463  dw 5ABDh        ; ZSQR
  5465  dw 5AD5h        ; ZTRIG
  5467  dw 5A71h        ; ZDECM
  5469  dw 5A7Ah        ; ZDATA
  546B  dw 5ADEh        ; ZRCL
  546D  dw 0A18h        ; article de genre 1
  546F  dw 5A9Ah        ; ZOOMX
  5471  dw 5AA3h        ; ZOOMY
  5473  dw 5A92h        ; ZINT
  5475  dw 5ACDh        ; ZSTO

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5477  db 04h,0Bh         ; menu 43h : options, 11 cases
  5479  dw 599Fh        ; ROOT
  547B  dw 58A5h        ; dy/dx
  547D  dw 5A59h        ; ∫f(x)
  547F  dw 58C5h        ; FMIN
  5481  dw 58BDh        ; FMAX
  5483  dw 58E4h        ; INFLC
  5485  dw 5A50h        ; YICPT
  5487  dw 5909h        ; ISECT
  5489  dw 5879h        ; DIST
  548B  dw 5800h        ; ARC
  548D  dw 59FCh        ; TANLN

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  548F  db 04h,12h         ; menu 44h : options, 18 cases
  5491  dw 60D5h        ; Shade
  5493  dw 5912h        ; LINE
  5495  dw 5A28h        ; VERT
  5497  dw 5A30h        ; HORIZ
  5499  dw 580Fh        ; CIRCL
  549B  dw 5D34h        ; DrawF
  549D  dw 5956h        ; PEN
  549F  dw 5976h        ; PTON
  54A1  dw 596Dh        ; PTOFF
  54A3  dw 5964h        ; PTCHG
  54A5  dw 5818h        ; CLDRW
  54A7  dw 5FF5h        ; PxOn
  54A9  dw 5FEEh        ; PxOff
  54AB  dw 5FE7h        ; PxChg
  54AD  dw 5FFBh        ; PxTest
  54AF  dw 5AE6h        ; TEXT
  54B1  dw 619Eh        ; TanLn
  54B3  dw 5D4Ch        ; DrInv

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  54B5  db 07h,0Dh         ; menu 45h : options, 13 cases
  54B7  dw 09DCh        ; article de genre 1
  54B9  dw 09F5h        ; article de genre 1
  54BB  dw 672Bh        ; ZOOM
  54BD  dw 5A05h        ; TRACE
  54BF  dw 58D4h        ; GRAPH
  54C1  dw 6740h        ; MATH
  54C3  dw 6747h        ; DRAW
  54C5  dw 0A00h        ; article de genre 1
  54C7  dw 59D5h        ; STGDB
  54C9  dw 597Eh        ; RCGDB
  54CB  dw 58AEh        ; EVAL
  54CD  dw 59F3h        ; STPIC
  54CF  dw 5987h        ; RCPIC

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  54D1  db 04h,05h         ; menu 46h : options, 5 cases
  54D3  dw 5879h        ; DIST
  54D5  dw 58A5h        ; dy/dx
  54D7  dw 5881h        ; dr/dθ
  54D9  dw 5800h        ; ARC
  54DB  dw 59FCh        ; TANLN

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  54DD  db 04h,11h         ; menu 47h : options, 17 cases
  54DF  dw 60D5h        ; Shade
  54E1  dw 5912h        ; LINE
  54E3  dw 5A28h        ; VERT
  54E5  dw 5A30h        ; HORIZ
  54E7  dw 580Fh        ; CIRCL
  54E9  dw 5D34h        ; DrawF
  54EB  dw 5956h        ; PEN
  54ED  dw 5976h        ; PTON
  54EF  dw 596Dh        ; PTOFF
  54F1  dw 5964h        ; PTCHG
  54F3  dw 5818h        ; CLDRW
  54F5  dw 5FF5h        ; PxOn
  54F7  dw 5FEEh        ; PxOff
  54F9  dw 5FE7h        ; PxChg
  54FB  dw 5FFBh        ; PxTest
  54FD  dw 5AE6h        ; TEXT
  54FF  dw 619Eh        ; TanLn

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5501  db 07h,0Dh         ; menu 48h : options, 13 cases
  5503  dw 09D0h        ; article de genre 1
  5505  dw 09F5h        ; article de genre 1
  5507  dw 672Bh        ; ZOOM
  5509  dw 5A05h        ; TRACE
  550B  dw 58D4h        ; GRAPH
  550D  dw 674Eh        ; MATH
  550F  dw 6747h        ; DRAW
  5511  dw 0A00h        ; article de genre 1
  5513  dw 59D5h        ; STGDB
  5515  dw 597Eh        ; RCGDB
  5517  dw 58AEh        ; EVAL
  5519  dw 59F3h        ; STPIC
  551B  dw 5987h        ; RCPIC

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  551D  db 04h,06h         ; menu 49h : options, 6 cases
  551F  dw 5879h        ; DIST
  5521  dw 58A5h        ; dy/dx
  5523  dw 589Ch        ; dy/dt
  5525  dw 5893h        ; dx/dt
  5527  dw 5800h        ; ARC
  5529  dw 59FCh        ; TANLN

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  552B  db 07h,0Fh         ; menu 4Ah : options, 15 cases
  552D  dw 09E8h        ; article de genre 1
  552F  dw 09F5h        ; article de genre 1
  5531  dw 0B19h        ; article de genre 1
  5533  dw 0B30h        ; article de genre 1
  5535  dw 58D4h        ; GRAPH
  5537  dw 0A00h        ; article de genre 1
  5539  dw 6755h        ; DRAW
  553B  dw 672Bh        ; ZOOM
  553D  dw 5A05h        ; TRACE
  553F  dw 5A0Eh        ; EXPLR
  5541  dw 58AEh        ; EVAL
  5543  dw 59D5h        ; STGDB
  5545  dw 597Eh        ; RCGDB
  5547  dw 59F3h        ; STPIC
  5549  dw 5987h        ; RCPIC

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  554B  db 04h,12h         ; menu 4Bh : options, 18 cases
  554D  dw 5D45h        ; DrEqu
  554F  dw 60D5h        ; Shade
  5551  dw 5912h        ; LINE
  5553  dw 5A30h        ; HORIZ
  5555  dw 5A28h        ; VERT
  5557  dw 580Fh        ; CIRCL
  5559  dw 5D34h        ; DrawF
  555B  dw 5956h        ; PEN
  555D  dw 5976h        ; PTON
  555F  dw 596Dh        ; PTOFF
  5561  dw 5964h        ; PTCHG
  5563  dw 5818h        ; CLDRW
  5565  dw 5FF5h        ; PxOn
  5567  dw 5FEEh        ; PxOff
  5569  dw 5FE7h        ; PxChg
  556B  dw 5FFBh        ; PxTest
  556D  dw 5AE6h        ; TEXT
  556F  dw 619Eh        ; TanLn

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5571  db 00h,03h         ; menu 4Ch : options, 3 cases
  5573  dw 62DAh        ; Q
  5575  dw 62E8h        ; t
  5577  dw 62DDh        ; Q'

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5579  db 00h,01h         ; menu 83h : options, 1 cases
  557B  dw 62DAh        ; Q

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  557D  db 00h,00h         ; menu 4Dh : options, 0 cases

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  557F  db 03h,05h         ; menu 4Eh : options, 5 cases
  5581  dw 5821h        ; CLRa
  5583  dw 0000h        ; case vide
  5585  dw 0000h        ; case vide
  5587  dw 0000h        ; case vide
  5589  dw 59CDh        ; SOLVE

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  558B  db 03h,02h         ; menu 4Fh : options, 2 cases
  558D  dw 5830h        ; COEFS
  558F  dw 59DEh        ; STOa

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5591  db 00h,05h         ; menu 50h : options, 5 cases
  5593  dw 58CDh        ; GOTO
  5595  dw 0000h        ; case vide
  5597  dw 0000h        ; case vide
  5599  dw 0000h        ; case vide
  559B  dw 0BD5h        ; QUIT

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  559D  db 00h,05h         ; menu 51h : options, 5 cases
  559F  dw 0000h        ; case vide
  55A1  dw 0000h        ; case vide
  55A3  dw 0000h        ; case vide
  55A5  dw 0000h        ; case vide
  55A7  dw 0BD5h        ; QUIT

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  55A9  db 03h,05h         ; menu 52h : options, 5 cases
  55AB  dw 595Dh        ; PREV
  55AD  dw 5932h        ; NEXT
  55AF  dw 5821h        ; CLRa
  55B1  dw 0000h        ; case vide
  55B3  dw 59CDh        ; SOLVE

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  55B5  db 03h,04h         ; menu 53h : options, 4 cases
  55B7  dw 5830h        ; COEFS
  55B9  dw 59DEh        ; STOa
  55BB  dw 59E5h        ; STOb
  55BD  dw 59ECh        ; STOx

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  55BF  db 00h,08h         ; menu 54h : options, 8 cases
  55C1  dw 0949h        ; x
  55C3  dw 62EFh        ; y
  55C5  dw 58F4h        ; INSf
  55C7  dw 5864h        ; DELf
  55C9  dw 59AFh        ; SELCT
  55CB  dw 57F1h        ; ALL+
  55CD  dw 57EAh        ; ALL-
  55CF  dw 57F8h        ; STYLE

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  55D1  db 00h,08h         ; menu 55h : options, 8 cases
  55D3  dw 62F6h        ; θ
  55D5  dw 62E5h        ; r
  55D7  dw 58F4h        ; INSf
  55D9  dw 5864h        ; DELf
  55DB  dw 59AFh        ; SELCT
  55DD  dw 57F1h        ; ALL+
  55DF  dw 57EAh        ; ALL-
  55E1  dw 57F8h        ; STYLE

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  55E3  db 00h,09h         ; menu 56h : options, 9 cases
  55E5  dw 62E8h        ; t
  55E7  dw 62EBh        ; xt
  55E9  dw 62F2h        ; yt
  55EB  dw 5864h        ; DELf
  55ED  dw 59AFh        ; SELCT
  55EF  dw 58F4h        ; INSf
  55F1  dw 57F1h        ; ALL+
  55F3  dw 57EAh        ; ALL-
  55F5  dw 57F8h        ; STYLE

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  55F7  db 00h,08h         ; menu 57h : options, 8 cases
  55F9  dw 62E8h        ; t
  55FB  dw 62DAh        ; Q
  55FD  dw 58F4h        ; INSf
  55FF  dw 5864h        ; DELf
  5601  dw 59AFh        ; SELCT
  5603  dw 57F1h        ; ALL+
  5605  dw 57EAh        ; ALL-
  5607  dw 57F8h        ; STYLE

  5609  db 00h,01h,25h,0Bh

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  560D  db 03h,03h         ; menu 58h : options, 3 cases
  560F  dw 58FBh        ; INSi
  5611  dw 586Bh        ; DELi
  5613  dw 5A62h        ; ►REAL

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5615  db 00h,05h         ; menu 59h : options, 5 cases
  5617  dw 0000h        ; case vide
  5619  dw 0000h        ; case vide
  561B  dw 0000h        ; case vide
  561D  dw 0000h        ; case vide
  561F  dw 59CDh        ; SOLVE

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5621  db 18h             ; menu 5Ah : options
  5622  dw 4B3Eh           ; routine qui remplit les cases avec des noms de variables

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5624  db 03h,06h         ; menu 7Dh : options, 6 cases
  5626  dw FF7Bh        ; caractère {
  5628  dw FF7Dh        ; caractère }
  562A  dw 6763h        ; NAM▶S
  562C  dw FF22h        ; caractère "
  562E  dw 66AEh        ; OPS
  5630  dw 5A62h        ; ►REAL

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5632  db 18h             ; menu 36h : options
  5633  dw 4B34h           ; routine qui remplit les cases avec des noms de variables

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5635  db 03h,03h         ; menu 5Bh : options, 3 cases
  5637  dw 595Dh        ; PREV
  5639  dw 5932h        ; NEXT
  563B  dw 585Ch        ; DELET

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  563D  db 02h,03h         ; menu 5Ch : options, 3 cases
  563F  dw 59B7h        ; SEND
  5641  dw 5990h        ; RECV
  5643  dw 59BEh        ; SND85

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5645  db 00h,08h         ; menu 8Ah : options, 8 cases
  5647  dw 5B65h        ; MATRX
  5649  dw 5B5Eh        ; LIST
  564B  dw 5B97h        ; VECTR
  564D  dw 5B81h        ; REAL
  564F  dw 5B4Bh        ; CPLX
  5651  dw 5B44h        ; CONS
  5653  dw 5B6Dh        ; PIC
  5655  dw 5B8Fh        ; STRNG

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5657  db 00h,0Eh         ; menu 5Dh : options, 14 cases
  5659  dw 5B3Ch        ; BCKUP
  565B  dw 5B73h        ; PRGM
  565D  dw 5B65h        ; MATRX
  565F  dw 5B58h        ; GDB
  5661  dw 5B36h        ; ALL
  5663  dw 5B5Eh        ; LIST
  5665  dw 5B97h        ; VECTR
  5667  dw 5B81h        ; REAL
  5669  dw 5B4Bh        ; CPLX
  566B  dw 5B52h        ; EQU
  566D  dw 5B44h        ; CONS
  566F  dw 5B6Dh        ; PIC
  5671  dw 5B7Ah        ; WIND
  5673  dw 5B8Fh        ; STRNG

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5675  db 00h,04h         ; menu 5Eh : options, 4 cases
  5677  dw 5A39h        ; XMIT
  5679  dw 59AFh        ; SELCT
  567B  dw 57F1h        ; ALL+
  567D  dw 57EAh        ; ALL-

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  567F  db 02h,01h         ; menu 5Fh : options, 1 cases
  5681  dw 5A39h        ; XMIT

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5683  db 02h,02h         ; menu 60h : options, 2 cases
  5685  dw 5846h        ; CONT
  5687  dw 58B6h        ; EXIT

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5689  db 02h,04h         ; menu 61h : options, 4 cases
  568B  dw 5997h        ; R▶NAM
  568D  dw 593Eh        ; OVERW
  568F  dw 59C6h        ; SKIP
  5691  dw 58B6h        ; EXIT

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5693  db 02h,01h         ; menu 62h : options, 1 cases
  5695  dw 58B6h        ; EXIT

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5697  db 02h,02h         ; menu 63h : options, 2 cases
  5699  dw 59C6h        ; SKIP
  569B  dw 58B6h        ; EXIT

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  569D  db 13h             ; menu 64h : options
  569E  dw 4B42h           ; routine qui remplit les cases avec des noms de variables

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  56A0  db 03h,05h         ; menu 65h : options, 5 cases
  56A2  dw 58D4h        ; GRAPH
  56A4  dw 09F5h        ; article de genre 1
  56A6  dw 675Ch        ; ZOOM
  56A8  dw 5A05h        ; TRACE
  56AA  dw 59CDh        ; SOLVE

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  56AC  db 03h,05h         ; menu 66h : options, 5 cases
  56AE  dw 0964h        ; article de genre 1
  56B0  dw 09F5h        ; article de genre 1
  56B2  dw 675Ch        ; ZOOM
  56B4  dw 5A05h        ; TRACE
  56B6  dw 097Bh        ; article de genre 1

  56B8  db 1Ah,59h,1Fh,5Ah

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  56BC  db 00h,05h         ; menu 67h : options, 5 cases
  56BE  dw 5A6Ah        ; BOX
  56C0  dw 5A8Bh        ; ZIN
  56C2  dw 5AACh        ; ZOUT
  56C4  dw 0A18h        ; article de genre 1
  56C6  dw 5AC5h        ; ZSTD

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  56C8  db 03h,04h         ; menu 68h : options, 4 cases
  56CA  dw 58D4h        ; GRAPH
  56CC  dw 0964h        ; article de genre 1
  56CE  dw 675Ch        ; ZOOM
  56D0  dw 5A05h        ; TRACE

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  56D2  db 18h             ; menu 69h : options
  56D3  dw 4B46h           ; routine qui remplit les cases avec des noms de variables

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  56D5  db 18h             ; menu 6Ah : options
  56D6  dw 4B4Ah           ; routine qui remplit les cases avec des noms de variables

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  56D8  db 09h,0Bh         ; menu 6Eh : options, 11 cases
  56DA  dw 679Ch        ; LNGTH
  56DC  dw 67A4h        ; AREA
  56DE  dw 67ABh        ; VOL
  56E0  dw 67B1h        ; TIME
  56E2  dw 67B8h        ; TEMP
  56E4  dw 67BFh        ; MASS
  56E6  dw 67C6h        ; FORCE
  56E8  dw 67CEh        ; PRESS
  56EA  dw 67D6h        ; ENRGY
  56EC  dw 67DEh        ; POWER
  56EE  dw 67E6h        ; SPEED

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  56F0  db 08h,0Fh         ; menu 6Fh : options, 15 cases
  56F2  dw 658Fh        ; mm
  56F4  dw 6460h        ; cm
  56F6  dw 6566h        ; m
  56F8  dw 64E9h        ; in
  56FA  dw 649Eh        ; ft
  56FC  dw 662Ah        ; yd
  56FE  dw 6518h        ; km
  5700  dw 6575h        ; mile
  5702  dw 65C8h        ; nmile
  5704  dw 6556h        ; lt-yr
  5706  dw 656Fh        ; mil
  5708  dw 6431h        ; Ang
  570A  dw 6496h        ; fermi
  570C  dw 65F2h        ; rod
  570E  dw 648Fh        ; fath

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5710  db 08h,09h         ; menu 70h : options, 9 cases
  5712  dw 64A3h        ; ft²
  5714  dw 65B4h        ; m²
  5716  dw 657Ch        ; mi²
  5718  dw 651Dh        ; km²
  571A  dw 6424h        ; acre
  571C  dw 64FDh        ; in²
  571E  dw 6465h        ; cm²
  5720  dw 662Fh        ; yd²
  5722  dw 64DAh        ; ha

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5724  db 08h,0Fh         ; menu 71h : options, 15 cases
  5726  dw 654Eh        ; liter
  5728  dw 64C7h        ; gal
  572A  dw 65EDh        ; qt
  572C  dw 65E8h        ; pt
  572E  dw 65DCh        ; oz
  5730  dw 646Bh        ; cm³
  5732  dw 6503h        ; in³
  5734  dw 64A9h        ; ft³
  5736  dw 656Ah        ; m³
  5738  dw 6471h        ; cup
  573A  dw 660Ch        ; tsp
  573C  dw 6605h        ; tbsp
  573E  dw 658Ah        ; ml
  5740  dw 64CDh        ; galUK
  5742  dw 65E1h        ; ozUK

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5744  db 08h,09h         ; menu 72h : options, 9 cases
  5746  dw 65F8h        ; sec
  5748  dw 65A3h        ; mn
  574A  dw 64E4h        ; hr
  574C  dw 6477h        ; day
  574E  dw 6635h        ; yr
  5750  dw 6623h        ; week
  5752  dw 65A8h        ; ms
  5754  dw 65BFh        ; μs
  5756  dw 65D0h        ; ns

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5758  db 08h,04h         ; menu 73h : options, 4 cases
  575A  dw 663Ah        ; °C
  575C  dw 663Fh        ; °F
  575E  dw 6644h        ; °K
  5760  dw 6649h        ; °R

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5762  db 08h,07h         ; menu 74h : options, 7 cases
  5764  dw 64D5h        ; gm
  5766  dw 650Dh        ; kg
  5768  dw 653Ah        ; lb
  576A  dw 642Bh        ; amu
  576C  dw 65FEh        ; slug
  576E  dw 6612h        ; ton
  5770  dw 65ADh        ; mton

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5772  db 08h,05h         ; menu 75h : options, 5 cases
  5774  dw 65C4h        ; N
  5776  dw 647Dh        ; dyne
  5778  dw 6618h        ; tonf
  577A  dw 6512h        ; kgf
  577C  dw 653Fh        ; lbf

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  577E  db 08h,08h         ; menu 76h : options, 8 cases
  5780  dw 6437h        ; atm
  5782  dw 643Dh        ; bar
  5784  dw 65D5h        ; N⁄m²
  5786  dw 6545h        ; lb⁄in²
  5788  dw 6594h        ; mmHg
  578A  dw 659Bh        ; mmH₂O
  578C  dw 64EEh        ; inHg
  578E  dw 64F5h        ; inH₂O

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  5790  db 08h,08h         ; menu 77h : options, 8 cases
  5792  dw 6509h        ; J
  5794  dw 6452h        ; cal
  5796  dw 6443h        ; Btu
  5798  dw 64AFh        ; ft-lb
  579A  dw 6532h        ; kw-hr
  579C  dw 648Ah        ; eV
  579E  dw 6484h        ; erg
  57A0  dw 655Eh        ; l-atm

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  57A2  db 08h,05h         ; menu 78h : options, 5 cases
  57A4  dw 64DFh        ; hp
  57A6  dw 661Fh        ; W
  57A8  dw 64BEh        ; ftlb⁄s
  57AA  dw 6458h        ; cal⁄s
  57AC  dw 6449h        ; Btu⁄mn

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  57AE  db 08h,05h         ; menu 79h : options, 5 cases
  57B0  dw 64B7h        ; ft⁄s
  57B2  dw 65B9h        ; m⁄s
  57B4  dw 6582h        ; mi⁄hr
  57B6  dw 6523h        ; km⁄hr
  57B8  dw 652Bh        ; knot

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  57BA  db 09h,05h         ; menu 6Bh : options, 5 cases
  57BC  dw 0B69h        ; article de genre 1
  57BE  dw 096Fh        ; article de genre 1
  57C0  dw 6794h        ; RESET
  57C2  dw 0B0Fh        ; article de genre 1
  57C4  dw 5C68h        ; ClrEnt

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  57C6  db 08h,03h         ; menu 6Ch : options, 3 cases
  57C8  dw 0B51h        ; article de genre 1
  57CA  dw 0B3Bh        ; article de genre 1
  57CC  dw 0B45h        ; article de genre 1

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  57CE  db 00h,05h         ; menu 6Dh : options, 5 cases
  57D0  dw 0000h        ; case vide
  57D2  dw 0000h        ; case vide
  57D4  dw 0000h        ; case vide
  57D6  dw 5A4Ah        ; YES
  57D8  dw 5939h        ; NO

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  57DA  db 03h,04h         ; menu 7Ah : options, 4 cases
  57DC  dw 594Eh        ; PAGE↓
  57DE  dw 5946h        ; PAGE↑
  57E0  dw 584Dh        ; CUSTM
  57E2  dw 5807h        ; BLANK

; Définition de menu : octet d'options, puis soit l'adresse de la routine qui fournit les cases (bit 4 mis), soit le nombre de cases et l'adresse de chaque article (0000h : case vide, FFxxh : le caractère xx)
  57E4  db 09h,02h         ; menu 7Ch : options, 2 cases
  57E6  dw 636Eh        ; δ
  57E8  dw 6371h        ; tol

; Articles de menu : genre (02h sous-menu, 03h touche), numéro du sous-menu ou code de touche (FEh annonce un code de deux octets), libellé, octet nul
  57EA  db 03h,89h,41h,4Ch,4Ch,2Dh,00h   ; ALL- : touche 89h
  57F1  db 03h,8Ah,41h,4Ch,4Ch,2Bh,00h   ; ALL+ : touche 8Ah
  57F8  db 03h,CDh,53h,54h,59h,4Ch,45h,00h   ; STYLE : touche CDh
  5800  db 03h,FEh,D9h,41h,52h,43h,00h   ; ARC : touche FED9h
  5807  db 03h,8Bh,42h,4Ch,41h,4Eh,4Bh,00h   ; BLANK : touche 8Bh
  580F  db 03h,FEh,CEh,43h,49h,52h,43h,4Ch,00h   ; CIRCL : touche FECEh
  5818  db 03h,FEh,CFh,43h,4Ch,44h,52h,57h,00h   ; CLDRW : touche FECFh
  5821  db 03h,8Ch,43h,4Ch,52h,61h,00h   ; CLRa : touche 8Ch
  5828  db 03h,8Dh,43h,4Ch,52h,78h,79h,00h   ; CLRxy : touche 8Dh
  5830  db 03h,8Eh,43h,4Fh,45h,46h,53h,00h   ; COEFS : touche 8Eh
  5838  db 03h,8Fh,CFh,43h,4Fh,4Ch,00h   ; ◄COL : touche 8Fh

  583F  db 03h,91h,43h,4Fh,4Ch,05h,00h

; Articles de menu : genre (02h sous-menu, 03h touche), numéro du sous-menu ou code de touche (FEh annonce un code de deux octets), libellé, octet nul
  5846  db 03h,90h,43h,4Fh,4Eh,54h,00h   ; CONT : touche 90h
  584D  db 03h,93h,43h,55h,53h,54h,4Dh,00h   ; CUSTM : touche 93h
  5855  db 03h,94h,44h,45h,4Ch,63h,00h   ; DELc : touche 94h
  585C  db 03h,95h,44h,45h,4Ch,45h,54h,00h   ; DELET : touche 95h
  5864  db 03h,96h,44h,45h,4Ch,66h,00h   ; DELf : touche 96h
  586B  db 03h,96h,44h,45h,4Ch,69h,00h   ; DELi : touche 96h
  5872  db 03h,97h,44h,45h,4Ch,72h,00h   ; DELr : touche 97h
  5879  db 03h,FEh,D1h,44h,49h,53h,54h,00h   ; DIST : touche FED1h
  5881  db 03h,FEh,D2h,64h,72h,2Fh,64h,C1h,00h   ; dr/dθ : touche FED2h
  588A  db 03h,FEh,D3h,44h,52h,52h,45h,47h,00h   ; DRREG : touche FED3h
  5893  db 03h,FEh,D4h,64h,78h,2Fh,64h,74h,00h   ; dx/dt : touche FED4h
  589C  db 03h,FEh,D5h,64h,79h,2Fh,64h,74h,00h   ; dy/dt : touche FED5h
  58A5  db 03h,FEh,D6h,64h,79h,2Fh,64h,78h,00h   ; dy/dx : touche FED6h
  58AE  db 03h,FEh,D7h,45h,56h,41h,4Ch,00h   ; EVAL : touche FED7h
  58B6  db 03h,BEh,45h,58h,49h,54h,00h   ; EXIT : touche BEh
  58BD  db 03h,FEh,DAh,46h,4Dh,41h,58h,00h   ; FMAX : touche FEDAh
  58C5  db 03h,FEh,DBh,46h,4Dh,49h,4Eh,00h   ; FMIN : touche FEDBh
  58CD  db 03h,98h,47h,4Fh,54h,4Fh,00h   ; GOTO : touche 98h
  58D4  db 03h,FFh,47h,52h,41h,50h,48h,00h   ; GRAPH : touche FFh
  58DC  db 03h,FEh,DCh,48h,49h,53h,54h,00h   ; HIST : touche FEDCh
  58E4  db 03h,FEh,DDh,49h,4Eh,46h,4Ch,43h,00h   ; INFLC : touche FEDDh
  58ED  db 03h,99h,49h,4Eh,53h,63h,00h   ; INSc : touche 99h
  58F4  db 03h,9Ah,49h,4Eh,53h,66h,00h   ; INSf : touche 9Ah
  58FB  db 03h,9Ah,49h,4Eh,53h,69h,00h   ; INSi : touche 9Ah
  5902  db 03h,9Bh,49h,4Eh,53h,72h,00h   ; INSr : touche 9Bh
  5909  db 03h,FEh,E0h,49h,53h,45h,43h,54h,00h   ; ISECT : touche FEE0h
  5912  db 03h,FEh,E1h,4Ch,49h,4Eh,45h,00h   ; LINE : touche FEE1h
  591A  db 03h,FEh,E2h,4Ch,4Fh,57h,45h,52h,00h   ; LOWER : touche FEE2h
  5923  db 03h,FEh,BDh,4Dh,42h,4Fh,58h,00h   ; MBOX : touche FEBDh
  592B  db 03h,FEh,C0h,42h,4Fh,58h,00h   ; BOX : touche FEC0h
  5932  db 03h,A5h,4Eh,45h,58h,54h,00h   ; NEXT : touche A5h
  5939  db 03h,9Ch,4Eh,4Fh,00h   ; NO : touche 9Ch
  593E  db 03h,9Dh,4Fh,56h,45h,52h,57h,00h   ; OVERW : touche 9Dh

  5946  db 03h,9Fh

  5948  db "PAGE"

  594C  db 1Eh,00h,03h,9Eh

  5950  db "PAGE"

  5954  db 1Fh,00h

; Articles de menu : genre (02h sous-menu, 03h touche), numéro du sous-menu ou code de touche (FEh annonce un code de deux octets), libellé, octet nul
  5956  db 03h,FEh,E3h,50h,45h,4Eh,00h   ; PEN : touche FEE3h
  595D  db 03h,A9h,50h,52h,45h,56h,00h   ; PREV : touche A9h
  5964  db 03h,FEh,E4h,50h,54h,43h,48h,47h,00h   ; PTCHG : touche FEE4h
  596D  db 03h,FEh,E5h,50h,54h,4Fh,46h,46h,00h   ; PTOFF : touche FEE5h
  5976  db 03h,FEh,E6h,50h,54h,4Fh,4Eh,00h   ; PTON : touche FEE6h

  597E  db 43h,FEh,E7h

  5981  db "RCGDB",0

  5987  db 43h,FEh,E8h

  598A  db "RCPIC",0

; Articles de menu : genre (02h sous-menu, 03h touche), numéro du sous-menu ou code de touche (FEh annonce un code de deux octets), libellé, octet nul
  5990  db 03h,A0h,52h,45h,43h,56h,00h   ; RECV : touche A0h
  5997  db 03h,A1h,52h,D7h,4Eh,41h,4Dh,00h   ; R▶NAM : touche A1h
  599F  db 03h,FEh,E9h,52h,4Fh,4Fh,54h,00h   ; ROOT : touche FEE9h
  59A7  db 03h,FEh,EAh,53h,43h,41h,54h,00h   ; SCAT : touche FEEAh
  59AF  db 03h,A2h,53h,45h,4Ch,43h,54h,00h   ; SELCT : touche A2h
  59B7  db 03h,A3h,53h,45h,4Eh,44h,00h   ; SEND : touche A3h
  59BE  db 03h,CFh,53h,4Eh,44h,38h,35h,00h   ; SND85 : touche CFh
  59C6  db 03h,A4h,53h,4Bh,49h,50h,00h   ; SKIP : touche A4h
  59CD  db 03h,A6h,53h,4Fh,4Ch,56h,45h,00h   ; SOLVE : touche A6h

  59D5  db 43h,FEh,EEh

  59D8  db "STGDB",0

; Articles de menu : genre (02h sous-menu, 03h touche), numéro du sous-menu ou code de touche (FEh annonce un code de deux octets), libellé, octet nul
  59DE  db 03h,AAh,53h,54h,4Fh,61h,00h   ; STOa : touche AAh
  59E5  db 03h,ABh,53h,54h,4Fh,62h,00h   ; STOb : touche ABh
  59EC  db 03h,ACh,53h,54h,4Fh,78h,00h   ; STOx : touche ACh

  59F3  db 43h,FEh,EFh

  59F6  db "STPIC",0

; Articles de menu : genre (02h sous-menu, 03h touche), numéro du sous-menu ou code de touche (FEh annonce un code de deux octets), libellé, octet nul
  59FC  db 03h,FEh,F0h,54h,41h,4Eh,4Ch,4Eh,00h   ; TANLN : touche FEF0h
  5A05  db 03h,FEh,F1h,54h,52h,41h,43h,45h,00h   ; TRACE : touche FEF1h
  5A0E  db 03h,FEh,BCh,45h,58h,50h,4Ch,52h,00h   ; EXPLR : touche FEBCh
  5A17  db 03h,AEh,55h,4Eh,44h,45h,4Ch,00h   ; UNDEL : touche AEh
  5A1F  db 03h,FEh,F3h,55h,50h,50h,45h,52h,00h   ; UPPER : touche FEF3h
  5A28  db 03h,FEh,F5h,56h,45h,52h,54h,00h   ; VERT : touche FEF5h
  5A30  db 03h,FEh,BFh,48h,4Fh,52h,49h,5Ah,00h   ; HORIZ : touche FEBFh
  5A39  db 03h,BFh,58h,4Dh,49h,54h,00h   ; XMIT : touche BFh
  5A40  db 03h,FEh,F6h,78h,79h,4Ch,49h,4Eh,D7h,00h   ; xyLIN▶ : touche FEF6h
  5A4A  db 03h,C0h,59h,45h,53h,00h   ; YES : touche C0h
  5A50  db 03h,FEh,F7h,59h,49h,43h,50h,54h,00h   ; YICPT : touche FEF7h

  5A59  db 03h,FEh,DEh,08h

  5A5D  db "f(x)",0

  5A62  db 03h,92h,05h

  5A65  db "REAL",0

; Articles de menu : genre (02h sous-menu, 03h touche), numéro du sous-menu ou code de touche (FEh annonce un code de deux octets), libellé, octet nul
  5A6A  db 03h,FEh,CDh,42h,4Fh,58h,00h   ; BOX : touche FECDh
  5A71  db 03h,FEh,D0h,5Ah,44h,45h,43h,4Dh,00h   ; ZDECM : touche FED0h
  5A7A  db 03h,FEh,BEh,5Ah,44h,41h,54h,41h,00h   ; ZDATA : touche FEBEh
  5A83  db 03h,FEh,D8h,5Ah,46h,49h,54h,00h   ; ZFIT : touche FED8h
  5A8B  db 03h,FEh,F8h,5Ah,49h,4Eh,00h   ; ZIN : touche FEF8h
  5A92  db 03h,FEh,DFh,5Ah,49h,4Eh,54h,00h   ; ZINT : touche FEDFh
  5A9A  db 03h,FEh,F9h,5Ah,4Fh,4Fh,4Dh,58h,00h   ; ZOOMX : touche FEF9h
  5AA3  db 03h,FEh,FAh,5Ah,4Fh,4Fh,4Dh,59h,00h   ; ZOOMY : touche FEFAh
  5AAC  db 03h,FEh,FBh,5Ah,4Fh,55h,54h,00h   ; ZOUT : touche FEFBh
  5AB4  db 03h,FEh,FCh,5Ah,50h,52h,45h,56h,00h   ; ZPREV : touche FEFCh
  5ABD  db 03h,FEh,ECh,5Ah,53h,51h,52h,00h   ; ZSQR : touche FEECh
  5AC5  db 03h,FEh,EDh,5Ah,53h,54h,44h,00h   ; ZSTD : touche FEEDh
  5ACD  db 03h,FEh,EBh,5Ah,53h,54h,4Fh,00h   ; ZSTO : touche FEEBh
  5AD5  db 03h,FEh,F2h,5Ah,54h,52h,49h,47h,00h   ; ZTRIG : touche FEF2h
  5ADE  db 03h,FEh,F4h,5Ah,52h,43h,4Ch,00h   ; ZRCL : touche FEF4h
  5AE6  db 03h,FEh,CCh,54h,45h,58h,54h,00h   ; TEXT : touche FECCh
  5AEE  db 03h,D0h,50h,4Ch,4Fh,54h,31h,00h   ; PLOT1 : touche D0h
  5AF6  db 03h,D1h,50h,4Ch,4Fh,54h,32h,00h   ; PLOT2 : touche D1h
  5AFE  db 03h,D2h,50h,4Ch,4Fh,54h,33h,00h   ; PLOT3 : touche D2h
  5B06  db 03h,D8h,48h,49h,53h,54h,00h   ; HIST : touche D8h
  5B0D  db 03h,D9h,53h,43h,41h,54h,00h   ; SCAT : touche D9h
  5B14  db 03h,DAh,78h,79h,4Ch,49h,4Eh,D7h,00h   ; xyLIN▶ : touche DAh
  5B1D  db 03h,DBh,42h,4Fh,58h,00h   ; BOX : touche DBh
  5B23  db 03h,DCh,4Dh,42h,4Fh,58h,00h   ; MBOX : touche DCh

  5B2A  db 03h,D6h,E6h,00h,03h,D7h,E5h,00h,03h,D5h,E4h,00h

; Articles de menu : genre (02h sous-menu, 03h touche), numéro du sous-menu ou code de touche (FEh annonce un code de deux octets), libellé, octet nul
  5B36  db 03h,AFh,41h,4Ch,4Ch,00h   ; ALL : touche AFh
  5B3C  db 03h,B0h,42h,43h,4Bh,55h,50h,00h   ; BCKUP : touche B0h
  5B44  db 03h,B1h,43h,4Fh,4Eh,53h,00h   ; CONS : touche B1h
  5B4B  db 03h,B2h,43h,50h,4Ch,58h,00h   ; CPLX : touche B2h
  5B52  db 03h,B3h,45h,51h,55h,00h   ; EQU : touche B3h
  5B58  db 03h,B4h,47h,44h,42h,00h   ; GDB : touche B4h
  5B5E  db 03h,B5h,4Ch,49h,53h,54h,00h   ; LIST : touche B5h
  5B65  db 03h,B6h,4Dh,41h,54h,52h,58h,00h   ; MATRX : touche B6h
  5B6D  db 03h,B7h,50h,49h,43h,00h   ; PIC : touche B7h
  5B73  db 03h,B8h,50h,52h,47h,4Dh,00h   ; PRGM : touche B8h
  5B7A  db 03h,B9h,57h,49h,4Eh,44h,00h   ; WIND : touche B9h
  5B81  db 03h,BAh,52h,45h,41h,4Ch,00h   ; REAL : touche BAh
  5B88  db 03h,BBh,53h,54h,41h,54h,00h   ; STAT : touche BBh
  5B8F  db 03h,BCh,53h,54h,52h,4Eh,47h,00h   ; STRNG : touche BCh
  5B97  db 03h,BDh,56h,45h,43h,54h,52h,00h   ; VECTR : touche BDh
  5B9F  db 03h,DDh,43h,41h,54h,4Ch,47h,00h   ; CATLG : touche DDh

  5BA7  db " OneVar",0

  5BAF  db " TwoVar",0

  5BB7  db " LinR",0

  5BBD  db " LnR",0

  5BC2  db " ExpR",0

  5BC8  db " PwrR",0

  5BCE  db " SinR",0

  5BD4  db " LgstR",0

  5BDB  db " P2Reg",0

  5BE2  db " P3Reg",0

  5BE9  db " P4Reg",0

  5BF0  db 30h,78h,74h,00h,30h,79h,74h,00h

  5BF8  db "0abs",0

  5BFD  db D0h,61h,6Eh,64h,00h

  5C02  db "0angle",0

  5C09  db 10h,41h,6Eh,73h,00h

  5C0E  db "parc",0

  5C13  db "`Asm",0

  5C18  db "`AsmComp",0

  5C21  db 00h

  5C22  db "AsmPrgm",0

  5C2A  db "paug",0

  5C2F  db "`Axes",0

  5C35  db 00h

  5C36  db "AxesOff",0

  5C3E  db 00h

  5C3F  db "AxesOn",0

  5C46  db 00h,42h,69h,6Eh,00h

  5C4B  db " Box",0

  5C50  db 00h,01h,00h

  5C53  db "`Circl",0

  5C5A  db 00h

  5C5B  db "ClDrw",0

  5C61  db 00h

  5C62  db "ClLCD",0

  5C68  db 00h

  5C69  db "ClrEnt",0

  5C70  db 00h

  5C71  db "ClTbl",0

  5C77  db "0cnorm",0

  5C7E  db "0cond",0

  5C84  db "0conj",0

  5C8A  db 00h

  5C8B  db "CoordOff",0

  5C94  db 00h

  5C95  db "CoordOn",0

  5C9D  db "0cos",0

  5CA2  db "0cos"

  5CA6  db 11h,00h

  5CA8  db "0cosh",0

  5CAE  db "0cosh"

  5CB3  db 11h,00h

  5CB5  db "pcross",0

  5CBC  db "pcSum",0

  5CC2  db 00h

  5CC3  db "CylV",0

  5CC8  db 00h,44h,65h,63h,00h,00h

  5CCE  db "Degree",0

  5CD5  db "pDeltalst",0

  5CDF  db "pDelVar",0

  5CE7  db "pder1",0

  5CED  db "pder2",0

  5CF3  db "0det",0

  5CF8  db 00h

  5CF9  db "DifEq",0

  5CFF  db "0dim",0

  5D04  db "0dimL",0

  5D0A  db 00h

  5D0B  db "DirFld",0

  5D12  db " Disp",0

  5D18  db 00h

  5D19  db "DispG",0

  5D1F  db 00h

  5D20  db "DispT",0

  5D26  db "pdot",0

  5D2B  db 00h

  5D2C  db "DrawDot",0

  5D34  db " DrawF",0

  5D3B  db 00h

  5D3C  db "DrawLine",0

  5D45  db "`DrEqu",0

  5D4C  db " DrInv",0

  5D53  db "`DS<",0

  5D58  db 00h

  5D59  db "dxDer1",0

  5D60  db 00h

  5D61  db "dxNDer",0

  5D68  db 00h,03h,00h,00h,1Bh,00h

  5D6E  db "0eigVc",0

  5D75  db "0eigVl",0

  5D7C  db 00h

  5D7D  db "Else",0

  5D82  db 00h,45h,6Eh,64h,00h,00h,45h,6Eh,67h,00h,60h,45h,71h,05h,53h,74h
  5D92  db 00h,00h

  5D94  db "Euler",0

  5D9A  db "0eval",0

  5DA0  db "pevalF",0

  5DA7  db " ExpR",0

  5DAD  db 10h,65h,5Eh,00h

  5DB1  db "0fcstx",0

  5DB8  db "0fcsty",0

  5DBF  db "`Fill",0

  5DC5  db " Fix",0

  5DCA  db 00h

  5DCB  db "FldOff",0

  5DD2  db 00h

  5DD3  db "Float",0

  5DD9  db "pfMax",0

  5DDF  db "pfMin",0

  5DE5  db "pfnInt",0

  5DEC  db " FnOff",0

  5DF3  db " FnOn",0

  5DF9  db "`For",0

  5DFE  db "`Form",0

  5E04  db "0fPart",0

  5E0B  db 00h

  5E0C  db "Func",0

  5E11  db "pgcd",0

  5E16  db "`Get",0

  5E1B  db 10h

  5E1C  db "getKy",0

  5E22  db " Goto",0

  5E28  db 00h

  5E29  db "GridOff",0

  5E31  db 00h

  5E32  db "GridOn",0

  5E39  db "pGrStl",0

  5E40  db 00h,48h,65h,78h,00h

  5E45  db " Hist",0

  5E4B  db " Horiz",0

  5E52  db 00h,04h,00h,00h

  5E56  db "IAsk",0

  5E5B  db 00h

  5E5C  db "IAuto",0

  5E62  db "0ident",0

  5E69  db 20h,49h,66h,00h

  5E6D  db "0imag",0

  5E73  db " InpSt",0

  5E7A  db " Input",0

  5E81  db "0int",0

  5E86  db "pinter",0

  5E8D  db "0iPart",0

  5E94  db "`IS>",0

  5E99  db 00h

  5E9A  db "LabelOff",0

  5EA3  db 00h

  5EA4  db "LabelOn",0

  5EAC  db " Lbl",0

  5EB1  db "plcm",0

  5EB6  db "`LCust",0

  5EBD  db 00h

  5EBE  db "LgstR",0

  5EC4  db "`Line",0

  5ECA  db " LinR",0

  5ED0  db 30h,6Ch,69h,05h,76h,63h,00h,30h,6Ch,6Eh,00h

  5EDB  db "0lngth",0

  5EE2  db " LnR",0

  5EE7  db "0log",0

  5EEC  db 70h,4Ch,55h,00h

  5EF0  db "pmax",0

  5EF5  db " MBox",0

  5EFB  db "`Menu",0

  5F01  db "pmin",0

  5F06  db "pmod",0

  5F0B  db "pmRAdd",0

  5F12  db "pmultR",0

  5F19  db D0h,6Eh,43h,72h,00h

  5F1E  db "pnDer",0

  5F24  db "0norm",0

  5F2A  db 00h

  5F2B  db "Normal",0

  5F32  db "0not",0

  5F37  db D0h,6Eh,50h,72h,00h,00h,4Fh,63h,74h,00h

  5F41  db " OneVar",0

  5F49  db D0h,6Fh,72h,00h

  5F4D  db "`Outpt",0

  5F54  db 00h,02h,00h

  5F57  db " P2Reg",0

  5F5E  db " P3Reg",0

  5F65  db " P4Reg",0

  5F6C  db 00h

  5F6D  db "Param",0

  5F73  db " Pause",0

  5F7A  db "ppEval",0

  5F81  db " PlOff",0

  5F88  db " PlOn",0

  5F8E  db "`Plot1",0

  5F95  db "`Plot2",0

  5F9C  db "`Plot3",0

  5FA3  db 00h,50h,6Fh,6Ch,00h,00h

  5FA9  db "PolarC",0

  5FB0  db 00h

  5FB1  db "PolarGC",0

  5FB9  db "0poly",0

  5FBF  db "0prod",0

  5FC5  db " Prompt",0

  5FCD  db "`PtChg",0

  5FD4  db "`PtOff",0

  5FDB  db "`PtOn",0

  5FE1  db " PwrR",0

  5FE7  db "`PxChg",0

  5FEE  db "`PxOff",0

  5FF5  db "`PxOn",0

  5FFB  db "pPxTest",0

  6003  db "prAdd",0

  6009  db 00h

  600A  db "Radian",0

  6011  db 10h

  6012  db "rand",0

  6017  db "prandBin",0

  6020  db "prandInt",0

  6029  db "prandM",0

  6030  db "prandNorm",0

  603A  db " RcGDB",0

  6041  db " RcPic",0

  6048  db "0real",0

  604E  db 00h

  604F  db "RectC",0

  6055  db 00h

  6056  db "RectGC",0

  605D  db 00h

  605E  db "RectV",0

  6064  db "0ref",0

  6069  db " Repeat",0

  6071  db 00h

  6072  db "Return",0

  6079  db 00h,52h,4Bh,00h

  607D  db "0rnorm",0

  6084  db "0rotL",0

  608A  db "0rotR",0

  6090  db "pround",0

  6097  db "0rref",0

  609D  db "prSwap",0

  60A4  db " Scatter",0

  60AD  db 00h,53h,63h,69h,00h

  60B2  db "`Select",0

  60BA  db "`Send",0

  60C0  db "pseq",0

  60C5  db 00h

  60C6  db "SeqG",0

  60CB  db " SetLEdit",0

  60D5  db "pShade",0

  60DC  db "0shftL",0

  60E3  db "0shftR",0

  60EA  db 00h

  60EB  db "ShwSt",0

  60F1  db "0sign",0

  60F7  db 00h

  60F8  db "SimulG",0

  60FF  db "psimult",0

  6107  db "0sin",0

  610C  db "0sin"

  6110  db 11h,00h

  6112  db "0sinh",0

  6118  db "0sinh"

  611D  db 11h,00h

  611F  db " SinR",0

  6125  db 00h

  6126  db "SlpFld",0

  612D  db "`Solver",0

  6135  db "0sortA",0

  613C  db "0sortD",0

  6143  db " Sortx",0

  614A  db " Sorty",0

  6151  db 00h

  6152  db "SphereV",0

  615A  db " StGDB",0

  6161  db 00h

  6162  db "Stop",0

  6167  db " StPic",0

  616E  db "pStReg",0

  6175  db 60h,53h,74h,05h,45h,71h,00h

  617C  db "psub",0

  6181  db "0sum",0

  6186  db "0tan",0

  618B  db "0tan"

  618F  db 11h,00h

  6191  db "0tanh",0

  6197  db "0tanh"

  619C  db 11h,00h

  619E  db "`TanLn",0

  61A5  db "`Text",0

  61AB  db 00h

  61AC  db "Then",0

  61B1  db 00h

  61B2  db "Trace",0

  61B8  db 00h

  61B9  db "TwoVar",0

  61C0  db "0unitV",0

  61C7  db 30h,76h,63h,05h,6Ch,69h,00h

  61CE  db " Vert",0

  61D4  db " While",0

  61DB  db D0h,78h,6Fh,72h,00h

  61E0  db " xyline",0

  61E8  db 00h

  61E9  db "ZData",0

  61EF  db 00h

  61F0  db "ZDecm",0

  61F6  db 00h

  61F7  db "ZFit",0

  61FC  db 00h,5Ah,49h,6Eh,00h,00h

  6202  db "ZInt",0

  6207  db 00h

  6208  db "ZOut",0

  620D  db 00h

  620E  db "ZPrev",0

  6214  db 00h

  6215  db "ZRcl",0

  621A  db 00h

  621B  db "ZSqr",0

  6220  db 00h

  6221  db "ZStd",0

  6226  db 00h

  6227  db "ZTrig",0

  622D  db 80h,21h,00h,80h,14h,00h,80h,15h,00h,80h,25h,00h,80h,11h,00h,80h
  623D  db 12h,00h,80h,16h,00h,80h,5Eh,00h,80h,CDh,10h,00h,00h,1Ah,00h,10h
  624D  db 65h,5Eh,00h,00h,1Dh,5Eh,00h,00h,10h,00h,80h,2Ah,00h,80h,2Fh,00h
  625D  db 80h,2Bh,00h,80h,2Dh,00h,00h,3Dh,00h,80h,3Dh,3Dh,00h,80h,18h,00h
  626D  db 80h,3Ch,00h,80h,3Eh,00h,80h,17h,00h,80h,19h,00h,00h,7Bh,00h,00h
  627D  db 5Bh,00h,00h,28h,00h,00h,7Dh,00h,00h,5Dh,00h,00h,29h,00h,00h,2Ch
  628D  db 00h,00h,13h,00h,80h,05h,42h,69h,6Eh,00h,80h,05h,43h,79h,6Ch,00h
  629D  db 80h,05h,44h,65h,63h,00h,80h,05h,44h,4Dh,53h,00h,80h,05h

  62AB  db "Frac",0

  62B0  db 80h,05h,48h,65h,78h,00h,80h,05h,4Fh,63h,74h,00h,80h,05h,50h,6Fh
  62C0  db 6Ch,00h,80h,05h,52h,65h,63h,00h,80h,05h,53h,70h,68h,00h,00h,27h
  62D0  db 00h,00h,22h,00h,00h,3Ah,00h,00h,C4h,00h,10h,51h,00h,10h,51h,27h
  62E0  db 00h,10h,51h,49h,00h,10h,72h,00h,10h,74h,00h,10h,78h,74h,00h

; table de pointeurs vers du code
  62EF  dw 7910h        ; L01_7910
  62F1  dw 1000h        ; L00_1000
  62F3  dw 7479h        ; L01_7479
  62F5  dw 1000h        ; L00_1000

  62F7  db C1h,00h,10h

  62FA  db "dTime",0

  6300  db 10h

  6301  db "fldRes",0

  6308  db 10h

  6309  db "xRes",0

  630E  db 10h

  630F  db "EStep",0

  6315  db 10h

  6316  db "xMin",0

  631B  db 10h

  631C  db "xMax",0

  6321  db 10h

  6322  db "xScl",0

  6327  db 10h

  6328  db "yMin",0

  632D  db 10h

  632E  db "yMax",0

  6333  db 10h

  6334  db "yScl",0

  6339  db 10h

  633A  db "tMin",0

  633F  db 10h

  6340  db "tMax",0

  6345  db 10h

  6346  db "tStep",0

  634C  db 10h,C1h,4Dh,69h,6Eh,00h,10h,C1h,4Dh,61h,78h,00h,10h,C1h

  635A  db "Step",0

  635F  db 10h

  6360  db "tPlot",0

  6366  db 10h

  6367  db "difTol",0

  636E  db 10h,BFh,00h,10h,74h

; table de pointeurs vers du code
  6373  dw 6C6Fh        ; L01_6C6F
  6375  dw 1000h        ; L00_1000
  6377  dw 78C7h        ; L01_78C7
  6379  dw 1000h        ; L00_1000
  637B  dw 7853h        ; L01_7853
  637D  dw 1000h        ; L00_1000
  637F  dw 79C7h        ; L01_79C7
  6381  dw 1000h        ; L00_1000

  6383  db 53h,79h,00h,10h,C6h,78h,00h,10h,C6h,78h,12h,00h,10h,C6h,79h,00h
  6393  db 10h,C6h,79h,12h,00h,10h,C6h,78h,79h,00h,10h

  639E  db "RegEq",0

  63A4  db 10h

  63A5  db "corr",0

  63AA  db 10h,61h,00h,10h,62h,00h,10h,6Eh,00h,10h

  63B4  db "PRegC",0

  63BA  db 10h

  63BB  db "minX",0

  63C0  db 10h

  63C1  db "maxX",0

  63C6  db 10h

  63C7  db "minY",0

  63CC  db 10h

  63CD  db "maxY",0

  63D2  db 10h,4Dh,65h,64h,00h,10h

  63D8  db "Qrtl1",0

  63DE  db 10h

  63DF  db "Qrtl3",0

  63E5  db 10h

  63E6  db "tolMet",0

  63ED  db 10h,4Eh,61h,00h,10h,6Bh,00h,10h,43h,63h,00h,10h,65h,63h,00h,10h
  63FD  db 52h,63h,00h,10h,47h,63h,00h,10h,67h,00h,10h,4Dh,65h,00h,10h,4Dh
  640D  db 70h,00h,10h,4Dh,6Eh,00h,10h,C3h,30h,00h,10h,C0h,30h,00h,10h,68h
  641D  db 00h,10h,63h,00h,10h,75h,00h

; Noms des 90 unités de conversion : octet 98h, nom, octet nul, code de l'unité
  6424  db 98h,61h,63h,72h,65h,00h,16h   ; acre : unité 16h
  642B  db 98h,61h,6Dh,75h,00h,62h   ; amu : unité 62h
  6431  db 98h,41h,6Eh,67h,00h,0Ah   ; Ang : unité 0Ah
  6437  db 98h,61h,74h,6Dh,00h,87h   ; atm : unité 87h
  643D  db 98h,62h,61h,72h,00h,80h   ; bar : unité 80h
  6443  db 98h,42h,74h,75h,00h,91h   ; Btu : unité 91h
  6449  db 98h,42h,74h,75h,D1h,6Dh,6Eh,00h,A3h   ; Btu⁄mn : unité A3h
  6452  db 98h,63h,61h,6Ch,00h,90h   ; cal : unité 90h
  6458  db 98h,63h,61h,6Ch,D1h,73h,00h,A2h   ; cal⁄s : unité A2h
  6460  db 98h,63h,6Dh,00h,01h   ; cm : unité 01h
  6465  db 98h,63h,6Dh,D3h,00h,14h   ; cm² : unité 14h
  646B  db 98h,63h,6Dh,D5h,00h,24h   ; cm³ : unité 24h
  6471  db 98h,63h,75h,70h,00h,28h   ; cup : unité 28h
  6477  db 98h,64h,61h,79h,00h,32h   ; day : unité 32h
  647D  db 98h,64h,79h,6Eh,65h,00h,70h   ; dyne : unité 70h
  6484  db 98h,65h,72h,67h,00h,95h   ; erg : unité 95h
  648A  db 98h,65h,56h,00h,94h   ; eV : unité 94h
  648F  db 98h,66h,61h,74h,68h,00h,0Dh   ; fath : unité 0Dh
  6496  db 98h,66h,65h,72h,6Dh,69h,00h,0Bh   ; fermi : unité 0Bh
  649E  db 98h,66h,74h,00h,03h   ; ft : unité 03h
  64A3  db 98h,66h,74h,D3h,00h,10h   ; ft² : unité 10h
  64A9  db 98h,66h,74h,D5h,00h,26h   ; ft³ : unité 26h
  64AF  db 98h,66h,74h,D2h,6Ch,62h,00h,92h   ; ft-lb : unité 92h
  64B7  db 98h,66h,74h,D1h,73h,00h,50h   ; ft⁄s : unité 50h
  64BE  db 98h,66h,74h,6Ch,62h,D1h,73h,00h,A1h   ; ftlb⁄s : unité A1h
  64C7  db 98h,67h,61h,6Ch,00h,20h   ; gal : unité 20h
  64CD  db 98h,67h,61h,6Ch,55h,4Bh,00h,2Ch   ; galUK : unité 2Ch
  64D5  db 98h,67h,6Dh,00h,60h   ; gm : unité 60h
  64DA  db 98h,68h,61h,00h,17h   ; ha : unité 17h
  64DF  db 98h,68h,70h,00h,A4h   ; hp : unité A4h
  64E4  db 98h,68h,72h,00h,31h   ; hr : unité 31h
  64E9  db 98h,69h,6Eh,00h,02h   ; in : unité 02h
  64EE  db 98h,69h,6Eh,48h,67h,00h,85h   ; inHg : unité 85h
  64F5  db 98h,69h,6Eh,48h,82h,4Fh,00h,86h   ; inH₂O : unité 86h
  64FD  db 98h,69h,6Eh,D3h,00h,13h   ; in² : unité 13h
  6503  db 98h,69h,6Eh,D5h,00h,25h   ; in³ : unité 25h
  6509  db 98h,4Ah,00h,97h   ; J : unité 97h
  650D  db 98h,6Bh,67h,00h,66h   ; kg : unité 66h
  6512  db 98h,6Bh,67h,66h,00h,72h   ; kgf : unité 72h
  6518  db 98h,6Bh,6Dh,00h,05h   ; km : unité 05h
  651D  db 98h,6Bh,6Dh,D3h,00h,12h   ; km² : unité 12h
  6523  db 98h,6Bh,6Dh,D1h,68h,72h,00h,52h   ; km⁄hr : unité 52h
  652B  db 98h,6Bh,6Eh,6Fh,74h,00h,53h   ; knot : unité 53h
  6532  db 98h,6Bh,77h,D2h,68h,72h,00h,93h   ; kw-hr : unité 93h
  653A  db 98h,6Ch,62h,00h,61h   ; lb : unité 61h
  653F  db 98h,6Ch,62h,66h,00h,73h   ; lbf : unité 73h
  6545  db 98h,6Ch,62h,D1h,69h,6Eh,D3h,00h,82h   ; lb⁄in² : unité 82h
  654E  db 98h,6Ch,69h,74h,65h,72h,00h,2Eh   ; liter : unité 2Eh
  6556  db 98h,6Ch,74h,D2h,79h,72h,00h,08h   ; lt-yr : unité 08h
  655E  db 98h,6Ch,D2h,61h,74h,6Dh,00h,96h   ; l-atm : unité 96h
  6566  db 98h,6Dh,00h,0Eh   ; m : unité 0Eh
  656A  db 98h,6Dh,D5h,00h,27h   ; m³ : unité 27h
  656F  db 98h,6Dh,69h,6Ch,00h,09h   ; mil : unité 09h
  6575  db 98h,6Dh,69h,6Ch,65h,00h,06h   ; mile : unité 06h
  657C  db 98h,6Dh,69h,D3h,00h,11h   ; mi² : unité 11h
  6582  db 98h,6Dh,69h,D1h,68h,72h,00h,51h   ; mi⁄hr : unité 51h
  658A  db 98h,6Dh,6Ch,00h,2Bh   ; ml : unité 2Bh
  658F  db 98h,6Dh,6Dh,00h,00h   ; mm : unité 00h
  6594  db 98h,6Dh,6Dh,48h,67h,00h,83h   ; mmHg : unité 83h
  659B  db 98h,6Dh,6Dh,48h,82h,4Fh,00h,84h   ; mmH₂O : unité 84h
  65A3  db 98h,6Dh,6Eh,00h,30h   ; mn : unité 30h
  65A8  db 98h,6Dh,73h,00h,35h   ; ms : unité 35h
  65AD  db 98h,6Dh,74h,6Fh,6Eh,00h,65h   ; mton : unité 65h
  65B4  db 98h,6Dh,D3h,00h,18h   ; m² : unité 18h
  65B9  db 98h,6Dh,D1h,73h,00h,54h   ; m⁄s : unité 54h
  65BF  db 98h,C3h,73h,00h,36h   ; μs : unité 36h
  65C4  db 98h,4Eh,00h,74h   ; N : unité 74h
  65C8  db 98h,6Eh,6Dh,69h,6Ch,65h,00h,07h   ; nmile : unité 07h
  65D0  db 98h,6Eh,73h,00h,37h   ; ns : unité 37h
  65D5  db 98h,4Eh,D1h,6Dh,D3h,00h,81h   ; N⁄m² : unité 81h
  65DC  db 98h,6Fh,7Ah,00h,23h   ; oz : unité 23h
  65E1  db 98h,6Fh,7Ah,55h,4Bh,00h,2Dh   ; ozUK : unité 2Dh
  65E8  db 98h,70h,74h,00h,22h   ; pt : unité 22h
  65ED  db 98h,71h,74h,00h,21h   ; qt : unité 21h
  65F2  db 98h,72h,6Fh,64h,00h,0Ch   ; rod : unité 0Ch
  65F8  db 98h,73h,65h,63h,00h,38h   ; sec : unité 38h
  65FE  db 98h,73h,6Ch,75h,67h,00h,63h   ; slug : unité 63h
  6605  db 98h,74h,62h,73h,70h,00h,2Ah   ; tbsp : unité 2Ah
  660C  db 98h,74h,73h,70h,00h,29h   ; tsp : unité 29h
  6612  db 98h,74h,6Fh,6Eh,00h,64h   ; ton : unité 64h
  6618  db 98h,74h,6Fh,6Eh,66h,00h,71h   ; tonf : unité 71h
  661F  db 98h,57h,00h,A0h   ; W : unité A0h
  6623  db 98h,77h,65h,65h,6Bh,00h,34h   ; week : unité 34h
  662A  db 98h,79h,64h,00h,04h   ; yd : unité 04h
  662F  db 98h,79h,64h,D3h,00h,15h   ; yd² : unité 15h
  6635  db 98h,79h,72h,00h,33h   ; yr : unité 33h
  663A  db 98h,D4h,43h,00h,43h   ; °C : unité 43h
  663F  db 98h,D4h,46h,00h,40h   ; °F : unité 40h
  6644  db 98h,D4h,4Bh,00h,41h   ; °K : unité 41h
  6649  db 98h,D4h,52h,00h,42h   ; °R : unité 42h

  664E  db 42h,01h

  6650  db "MISC",0

  6655  db 42h,02h

  6657  db "GREEK",0

  665D  db 42h,03h

  665F  db "INTL",0

  6664  db "B7CALC",0

; Articles de menu : genre (02h sous-menu, 03h touche), numéro du sous-menu ou code de touche (FEh annonce un code de deux octets), libellé, octet nul
  666B  db 02h,05h,4Eh,55h,4Dh,00h   ; NUM : ouvre le menu 05h
  6671  db 02h,06h,50h,52h,4Fh,42h,00h   ; PROB : ouvre le menu 06h
  6678  db 02h,07h,41h,4Eh,47h,4Ch,45h,00h   ; ANGLE : ouvre le menu 07h
  6680  db 02h,08h,48h,59h,50h,00h   ; HYP : ouvre le menu 08h
  6686  db 02h,09h,4Dh,49h,53h,43h,00h   ; MISC : ouvre le menu 09h

  668D  db 42h,0Dh,0Ah,2Dh,0Fh,00h

; Articles de menu : genre (02h sous-menu, 03h touche), numéro du sous-menu ou code de touche (FEh annonce un code de deux octets), libellé, octet nul
  6693  db 02h,0Eh,54h,59h,50h,45h,00h   ; TYPE : ouvre le menu 0Eh
  669A  db 02h,0Fh,43h,4Fh,4Eh,56h,00h   ; CONV : ouvre le menu 0Fh
  66A1  db 02h,10h,42h,4Fh,4Fh,4Ch,00h   ; BOOL : ouvre le menu 10h
  66A8  db 02h,11h,42h,49h,54h,00h   ; BIT : ouvre le menu 11h
  66AE  db 02h,13h,4Fh,50h,53h,00h   ; OPS : ouvre le menu 13h
  66B4  db 02h,19h,42h,4Ch,54h,49h,4Eh,00h   ; BLTIN : ouvre le menu 19h
  66BC  db 02h,1Ah,55h,53h,45h,52h,00h   ; USER : ouvre le menu 1Ah
  66C3  db 02h,1Dh,4Eh,41h,4Dh,D7h,53h,00h   ; NAM▶S : ouvre le menu 1Dh
  66CB  db 02h,1Eh,4Dh,41h,54h,48h,00h   ; MATH : ouvre le menu 1Eh
  66D2  db 02h,1Fh,4Fh,50h,53h,00h   ; OPS : ouvre le menu 1Fh
  66D8  db 02h,23h,4Eh,41h,4Dh,D7h,53h,00h   ; NAM▶S : ouvre le menu 23h
  66E0  db 02h,24h,4Dh,41h,54h,48h,00h   ; MATH : ouvre le menu 24h
  66E7  db 02h,25h,4Fh,50h,53h,00h   ; OPS : ouvre le menu 25h
  66ED  db 02h,26h,43h,50h,4Ch,58h,00h   ; CPLX : ouvre le menu 26h
  66F4  db 02h,29h,4Eh,41h,4Dh,D7h,53h,00h   ; NAM▶S : ouvre le menu 29h
  66FC  db 02h,2Ch,49h,2Fh,4Fh,00h   ; I/O : ouvre le menu 2Ch
  6702  db 02h,2Dh,43h,54h,4Ch,00h   ; CTL : ouvre le menu 2Dh
  6708  db 02h,2Fh,56h,41h,52h,53h,00h   ; VARS : ouvre le menu 2Fh
  670F  db 02h,30h,57h,49h,4Eh,44h,00h   ; WIND : ouvre le menu 30h
  6716  db 02h,31h,5Ah,4Fh,4Fh,4Dh,00h   ; ZOOM : ouvre le menu 31h
  671D  db 02h,32h,4Dh,41h,54h,48h,00h   ; MATH : ouvre le menu 32h
  6724  db 02h,33h,44h,52h,41h,57h,00h   ; DRAW : ouvre le menu 33h
  672B  db 02h,42h,5Ah,4Fh,4Fh,4Dh,00h   ; ZOOM : ouvre le menu 42h
  6732  db 02h,43h,4Dh,41h,54h,48h,00h   ; MATH : ouvre le menu 43h
  6739  db 02h,44h,44h,52h,41h,57h,00h   ; DRAW : ouvre le menu 44h
  6740  db 02h,46h,4Dh,41h,54h,48h,00h   ; MATH : ouvre le menu 46h
  6747  db 02h,47h,44h,52h,41h,57h,00h   ; DRAW : ouvre le menu 47h
  674E  db 02h,49h,4Dh,41h,54h,48h,00h   ; MATH : ouvre le menu 49h
  6755  db 02h,4Bh,44h,52h,41h,57h,00h   ; DRAW : ouvre le menu 4Bh
  675C  db 02h,67h,5Ah,4Fh,4Fh,4Dh,00h   ; ZOOM : ouvre le menu 67h
  6763  db 02h,5Ah,4Eh,41h,4Dh,D7h,53h,00h   ; NAM▶S : ouvre le menu 5Ah
  676B  db 02h,39h,56h,41h,52h,53h,00h   ; VARS : ouvre le menu 39h
  6772  db 02h,3Ah,44h,52h,41h,57h,00h   ; DRAW : ouvre le menu 3Ah
  6779  db 02h,3Ch,43h,41h,4Ch,43h,00h   ; CALC : ouvre le menu 3Ch
  6780  db 02h,3Dh,44h,52h,41h,57h,00h   ; DRAW : ouvre le menu 3Dh
  6787  db 02h,8Bh,50h,4Ch,4Fh,54h,00h   ; PLOT : ouvre le menu 8Bh
  678E  db 02h,6Bh,4Dh,45h,4Dh,00h   ; MEM : ouvre le menu 6Bh
  6794  db 02h,6Ch,52h,45h,53h,45h,54h,00h   ; RESET : ouvre le menu 6Ch
  679C  db 02h,6Fh,4Ch,4Eh,47h,54h,48h,00h   ; LNGTH : ouvre le menu 6Fh
  67A4  db 02h,70h,41h,52h,45h,41h,00h   ; AREA : ouvre le menu 70h
  67AB  db 02h,71h,56h,4Fh,4Ch,00h   ; VOL : ouvre le menu 71h
  67B1  db 02h,72h,54h,49h,4Dh,45h,00h   ; TIME : ouvre le menu 72h
  67B8  db 02h,73h,54h,45h,4Dh,50h,00h   ; TEMP : ouvre le menu 73h
  67BF  db 02h,74h,4Dh,41h,53h,53h,00h   ; MASS : ouvre le menu 74h
  67C6  db 02h,75h,46h,4Fh,52h,43h,45h,00h   ; FORCE : ouvre le menu 75h
  67CE  db 02h,76h,50h,52h,45h,53h,53h,00h   ; PRESS : ouvre le menu 76h
  67D6  db 02h,77h,45h,4Eh,52h,47h,59h,00h   ; ENRGY : ouvre le menu 77h
  67DE  db 02h,78h,50h,4Fh,57h,45h,52h,00h   ; POWER : ouvre le menu 78h
  67E6  db 02h,79h,53h,50h,45h,45h,44h,00h   ; SPEED : ouvre le menu 79h

; Article de menu de genre 4 : octet de genre ; l'instruction JP qui suit est exécutée en place (00:04AFh)
  67EE  db 04h

  67EF  c3554d         JP 4D55               

; libellé de l'article de genre 4, puis l'octet nul
  67F2  db B6h,00h

; Article de menu de genre 4 : octet de genre ; l'instruction JP qui suit est exécutée en place (00:04AFh)
  67F4  db 04h

  67F5  c3594d         JP 4D59               

; libellé de l'article de genre 4, puis l'octet nul
  67F8  db B7h,00h

; Article de menu de genre 4 : octet de genre ; l'instruction JP qui suit est exécutée en place (00:04AFh)
  67FA  db 04h

  67FB  c35d4d         JP 4D5D               

; libellé de l'article de genre 4, puis l'octet nul
  67FE  db 5Eh,00h

; Article de menu de genre 4 : octet de genre ; l'instruction JP qui suit est exécutée en place (00:04AFh)
  6800  db 04h

  6801  c3614d         JP 4D61               

; libellé de l'article de genre 4, puis l'octet nul
  6804  db B8h,00h

; Deux articles de genre 4 (JP 4AAAh, la touche MORE ; libellés A-B et E-F) de la définition de menu 504Eh, que la table des numéros de menu ne désigne pas
  6806  db 04h,C3h,AAh,4Ah,0Ah,2Dh,0Bh,00h,04h,C3h,AAh,4Ah,0Eh,2Dh,0Fh,00h

L01_6816:      ; appel d'une fonction numérotée de la page 01h (entrée système 5724h) ; vient de 00:3B54
  6816  e5             PUSH HL               
  6817  211d68         LD HL,681D            
  681A  c3e51b         JP 1BE5               

; table de pointeurs vers du code
  681D  dw 6A4Dh        ; fonction 00h : L01_6A4D
  681F  dw 685Eh        ; fonction 01h : L01_685E
  6821  dw 6965h        ; fonction 02h : L01_6965
  6823  dw 6982h        ; fonction 03h : L01_6982
  6825  dw 6AEFh        ; fonction 04h : L01_6AEF

L01_6827:      ; installe le contexte 01:68D0h : réglages de mode (MODE) ; vient de 00:3F32
  6827  21d068         LD HL,68D0            
  682A  cddc07         CALL 07DC             
  682D  21546b         LD HL,6B54            
  6830  3e21           LD A,21               
  6832  cd4e68         CALL 684E             
  6835  c9             RET                   

L01_6836:      ; vient de 01:6A19
  6836  2237d1         LD (D137),HL          
  6839  3239d1         LD (D139),A           
  683C  3e0c           LD A,0C               
  683E  323ad1         LD (D13A),A           
  6841  cd4d6a         CALL 6A4D             
  6844  cd8d76         CALL 768D             ; _clrScrn
  6847  cd5e68         CALL 685E             
  684A  cd3c6b         CALL 6B3C             
  684D  c9             RET                   

L01_684E:      ; pose une liste de réglages : adresse en D137h, nombre d'articles en D139h, article 0 ; vient de 01:6832, 01:68FB, 01:6A22
  684E  2237d1         LD (D137),HL          
  6851  3239d1         LD (D139),A           
  6854  97             SUB A                 
  6855  323ad1         LD (D13A),A           
  6858  cd4d6a         CALL 6A4D             
  685B  cd8d76         CALL 768D             ; _clrScrn
L01_685E:      ; fonction 01h de la page 01h ; redessine l'écran de réglages : chaque article de la liste par 6AA4h ; vient de 01:6847, 01:6972
  685E  3a39d1         LD A,(D139)           
  6861  47             LD B,A                
  6862  111100         LD DE,0011            
  6865  dd2a37d1       LD IX,(D137)          
L01_6869:      ; vient de 01:686F
  6869  b7             OR A                  
  686A  cda46a         CALL 6AA4             
  686D  dd19           ADD IX,DE             
  686F  10f8           DJNZ 6869             
  6871  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  6875  c9             RET                   

L01_6876:
  6876  c9             RET                   

L01_6877:      ; partie de l'écran réglages d'un tracé statistique, sur le modèle de MODE (contexte 01:692Eh)
  6877  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  687B  fdcb1b86       RES 0,(IY+27)         
  687F  fdcb1b8e       RES 1,(IY+27)         
  6883  c9             RET                   

L01_6884:      ; partie de l'écran format du graphe (FORMT) (contexte 01:6921h)
  6884  cd0201         CALL 0102             
  6887  280d           JR Z,6896             
  6889  fd7e1a         LD A,(IY+26)          
  688C  e607           AND 07                
  688E  4f             LD C,A                
  688F  3abcd2         LD A,(D2BC)           
  6892  a9             XOR C                 
  6893  2026           JR NZ,68BB            
  6895  c9             RET                   

L01_6896:      ; vient de 01:6887
  6896  fd7e04         LD A,(IY+4)           
  6899  e601           AND 01                
  689B  4f             LD C,A                
  689C  3abcd2         LD A,(D2BC)           
  689F  a9             XOR C                 
  68A0  2001           JR NZ,68A3            
L01_68A2:
  68A2  c9             RET                   

L01_68A3:      ; vient de 00:3B5A, 01:68A0
  68A3  cb41           BIT 0,C               
  68A5  2004           JR NZ,68AB            
  68A7  0600           LD B,00               
  68A9  1802           JR 68AD               

L01_68AB:      ; vient de 01:68A5
  68AB  0606           LD B,06               
L01_68AD:      ; vient de 01:68A9
  68AD  1e00           LD E,00               
  68AF  0e64           LD C,64               
L01_68B1:      ; vient de 01:68B8, 01:68C4
  68B1  78             LD A,B                
  68B2  cd1e3b         CALL 3B1E             
  68B5  1c             INC E                 
  68B6  7b             LD A,E                
  68B7  b9             CP C                  
  68B8  38f7           JR C,68B1             
  68BA  c9             RET                   

L01_68BB:      ; vient de 01:6893
  68BB  cb51           BIT 2,C               
  68BD  c0             RET NZ                
  68BE  0601           LD B,01               
  68C0  1e00           LD E,00               
  68C2  0e0a           LD C,0A               
  68C4  18eb           JR 68B1               

  68C6  db 2Ah,A7h,C1h,11h,82h,69h,B7h,EDh,52h,C9h

; descripteur de contexte : 6 routines puis 1 octet
  68D0  dw 6982h        ; L01_6982
  68D2  dw 6876h        ; L01_6876
  68D4  dw 6876h        ; L01_6876
  68D6  dw 6B37h        ; L01_6B37
  68D8  dw 6876h        ; L01_6876
  68DA  dw 68A2h        ; L01_68A2
  68DC  db 40h

L01_68DD:      ; installe le contexte 01:6921h : format du graphe (FORMT) ; vient de 00:3F14
  68DD  cdc03e         CALL 3EC0             
  68E0  212169         LD HL,6921            
  68E3  cddc07         CALL 07DC             
  68E6  21856d         LD HL,6D85            
  68E9  3e0e           LD A,0E               
  68EB  cd0201         CALL 0102             
  68EE  280b           JR Z,68FB             
  68F0  fdcb0946       BIT 0,(IY+9)          ; onflags
  68F4  2005           JR NZ,68FB            
  68F6  21c86e         LD HL,6EC8            
  68F9  3e0d           LD A,0D               
L01_68FB:      ; vient de 01:68EE, 01:68F4
  68FB  cd4e68         CALL 684E             
  68FE  fdcb0946       BIT 0,(IY+9)          ; onflags
  6902  2805           JR Z,6909             
  6904  cd3c6b         CALL 6B3C             
  6907  1817           JR 6920               

L01_6909:      ; vient de 01:6902
  6909  cd7146         CALL 4671             
  690C  cd0201         CALL 0102             
  690F  2807           JR Z,6918             
  6911  fd7e1a         LD A,(IY+26)          
  6914  e607           AND 07                
  6916  1805           JR 691D               

L01_6918:      ; vient de 01:690F
  6918  fd7e04         LD A,(IY+4)           
  691B  e601           AND 01                
L01_691D:      ; vient de 01:6916
  691D  32bcd2         LD (D2BC),A           
L01_6920:      ; vient de 01:6907
  6920  c9             RET                   

; descripteur de contexte : 6 routines puis 1 octet
  6921  dw 6982h        ; L01_6982
  6923  dw 6876h        ; L01_6876
  6925  dw 6884h        ; L01_6884
  6927  dw 6B37h        ; L01_6B37
  6929  dw 6876h        ; L01_6876
  692B  dw 6B2Ch        ; L01_6B2C
  692D  db 48h

; descripteur de contexte : 6 routines puis 1 octet
  692E  dw 6975h        ; L01_6975
  6930  dw 6876h        ; L01_6876
  6932  dw 6877h        ; L01_6877
  6934  dw 6B37h        ; L01_6B37
  6936  dw 6876h        ; L01_6876
  6938  dw 6B2Ch        ; L01_6B2C
  693A  db D2h

L01_693B:      ; installe le contexte 01:692Eh : réglages d'un tracé statistique, sur le modèle de MODE ; vient de 00:3B60
  693B  212e69         LD HL,692E            
  693E  cddc07         CALL 07DC             
  6941  3e25           LD A,25               
  6943  32b4c1         LD (C1B4),A           
L01_6946:      ; vient de 00:3B66
  6946  3ab8d2         LD A,(D2B8)           
  6949  cb27           SLA A                 
  694B  5f             LD E,A                
  694C  1600           LD D,00               
  694E  212d70         LD HL,702D            
  6951  19             ADD HL,DE             
  6952  cd3300         CALL 0033             
  6955  3e02           LD A,02               
  6957  c36569         JP 6965               

L01_695A:      ; installe le contexte 01:6921h : format du graphe (FORMT) ; vient de 00:3B6C
  695A  212169         LD HL,6921            
  695D  cddc07         CALL 07DC             
L01_6960:      ; vient de 00:3B72
  6960  21a56f         LD HL,6FA5            
  6963  3e02           LD A,02               
L01_6965:      ; fonction 02h de la page 01h ; pose la liste de réglages HL de A articles, article 0, puis redessine ; vient de 01:6957
  6965  2237d1         LD (D137),HL          
  6968  3239d1         LD (D139),A           
  696B  97             SUB A                 
  696C  323ad1         LD (D13A),A           
  696F  cd4d6a         CALL 6A4D             
  6972  c35e68         JP 685E               

L01_6975:      ; partie de l'écran réglages d'un tracé statistique, sur le modèle de MODE (contexte 01:692Eh)
  6975  fe07           CP 07                 
  6977  2009           JR NZ,6982            
  6979  cda747         CALL 47A7             
  697C  cd243b         CALL 3B24             
  697F  c3263f         JP 3F26               

L01_6982:      ; fonction 03h de la page 01h ; touches d'un écran de réglages : ENTER, flèches vers les voisins de l'article courant ; vient de 01:6977
  6982  dd2a3bd1       LD IX,(D13B)          
  6986  fe06           CP 06                 
  6988  2046           JR NZ,69D0            
  698A  fdcb0946       BIT 0,(IY+9)          ; onflags
  698E  2834           JR Z,69C4             
  6990  dd6e07         LD L,(IX+7)           
  6993  dd6608         LD H,(IX+8)           
  6996  7e             LD A,(HL)             
  6997  fe30           CP 30                 
  6999  3823           JR C,69BE             
  699B  fe3a           CP 3A                 
  699D  301f           JR NC,69BE            
  699F  21c170         LD HL,70C1            
  69A2  cd236b         CALL 6B23             
  69A5  dd7e0f         LD A,(IX+15)          
  69A8  fe0a           CP 0A                 
  69AA  380a           JR C,69B6             
  69AC  3e31           LD A,31               
  69AE  cddb04         CALL 04DB             
  69B1  dd7e0f         LD A,(IX+15)          
  69B4  d60a           SUB 0A                
L01_69B6:      ; vient de 01:69AA
  69B6  c630           ADD A,30              
  69B8  cddb04         CALL 04DB             
  69BB  c32f07         JP 072F               

L01_69BE:      ; vient de 01:6999, 01:699D
  69BE  cd236b         CALL 6B23             
  69C1  c32f07         JP 072F               

L01_69C4:      ; ENTER sur un écran de réglages : exécute les quatre octets de code de l'article (IX + 11), retour en 685Eh ; vient de 01:698E
  69C4  215e68         LD HL,685E            
  69C7  e5             PUSH HL               
  69C8  dde5           PUSH IX               
  69CA  e1             POP HL                
  69CB  110b00         LD DE,000B            
  69CE  19             ADD HL,DE             
  69CF  e9             JP (HL)               

L01_69D0:      ; vient de 01:6988
  69D0  fe01           CP 01                 
  69D2  da666a         JP C,6A66             
  69D5  fe05           CP 05                 
  69D7  d2666a         JP NC,6A66            
  69DA  3d             DEC A                 
  69DB  5f             LD E,A                
  69DC  1600           LD D,00               
  69DE  dde5           PUSH IX               
  69E0  dd19           ADD IX,DE             
  69E2  dd7e00         LD A,(IX+0)           
  69E5  dde1           POP IX                
  69E7  fefe           CP FE                 
  69E9  2013           JR NZ,69FE            
  69EB  f5             PUSH AF               
  69EC  cdfe69         CALL 69FE             
  69EF  f1             POP AF                
  69F0  3ab4c1         LD A,(C1B4)           
  69F3  fe1a           CP 1A                 
  69F5  ca2a3b         JP Z,3B2A             
  69F8  fe25           CP 25                 
  69FA  ca303b         JP Z,3B30             
  69FD  c9             RET                   

L01_69FE:      ; vient de 01:69E9, 01:69EC
  69FE  feff           CP FF                 
  6A00  c2336a         JP NZ,6A33            
  6A03  fdcb0946       BIT 0,(IY+9)          ; onflags
  6A07  2820           JR Z,6A29             
  6A09  2a37d1         LD HL,(D137)          
  6A0C  11736e         LD DE,6E73            
  6A0F  cd0701         CALL 0107             
  6A12  2009           JR NZ,6A1D            
  6A14  21856d         LD HL,6D85            
  6A17  3e0e           LD A,0E               
  6A19  cd3668         CALL 6836             
  6A1C  c9             RET                   

L01_6A1D:      ; vient de 01:6A12
  6A1D  21736e         LD HL,6E73            
  6A20  3e05           LD A,05               
  6A22  cd4e68         CALL 684E             
  6A25  cd486b         CALL 6B48             
  6A28  c9             RET                   

L01_6A29:      ; vient de 01:6A07
  6A29  f5             PUSH AF               
  6A2A  b7             OR A                  
  6A2B  cda46a         CALL 6AA4             
  6A2E  f1             POP AF                
  6A2F  cd4d6a         CALL 6A4D             
  6A32  c9             RET                   

L01_6A33:      ; vient de 01:6A00
  6A33  f5             PUSH AF               
  6A34  b7             OR A                  
  6A35  cda46a         CALL 6AA4             
  6A38  f1             POP AF                
  6A39  323ad1         LD (D13A),A           
  6A3C  cd4d6a         CALL 6A4D             
  6A3F  c9             RET                   

L01_6A40:      ; vient de 00:3B78
  6A40  320fc0         LD (C00F),A           ; _curRow
  6A43  97             SUB A                 
  6A44  3210c0         LD (C010),A           ; _curCol
  6A47  21e470         LD HL,70E4            
  6A4A  c3ff72         JP 72FF               ; _puts

L01_6A4D:      ; fonction 00h de la page 01h ; IX = adresse de l'article de réglage courant (liste + 17 × D13Ah), aussi rangée en D13Bh ; vient de 01:6841, 01:6858, 01:696F, 01:6A2F, 01:6A3C
  6A4D  3a3ad1         LD A,(D13A)           
  6A50  6f             LD L,A                
  6A51  2600           LD H,00               
  6A53  5d             LD E,L                
  6A54  54             LD D,H                
  6A55  29             ADD HL,HL             
  6A56  29             ADD HL,HL             
  6A57  29             ADD HL,HL             
  6A58  29             ADD HL,HL             
  6A59  19             ADD HL,DE             
  6A5A  ed5b37d1       LD DE,(D137)          
  6A5E  19             ADD HL,DE             
  6A5F  223bd1         LD (D13B),HL          
  6A62  e5             PUSH HL               
  6A63  dde1           POP IX                
  6A65  c9             RET                   

L01_6A66:      ; vient de 01:69D2, 01:69D7
  6A66  fe08           CP 08                 
  6A68  200a           JR NZ,6A74            
  6A6A  fdcb0946       BIT 0,(IY+9)          ; onflags
  6A6E  ca7705         JP Z,0577             
  6A71  c32f07         JP 072F               

L01_6A74:      ; vient de 01:6A68
  6A74  f5             PUSH AF               
  6A75  3ab4c1         LD A,(C1B4)           
  6A78  fe62           CP 62                 
  6A7A  2813           JR Z,6A8F             
  6A7C  fe25           CP 25                 
  6A7E  2004           JR NZ,6A84            
  6A80  f1             POP AF                
  6A81  c3363b         JP 3B36               

L01_6A84:      ; vient de 01:6A7E
  6A84  fdcb0946       BIT 0,(IY+9)          ; onflags
  6A88  2005           JR NZ,6A8F            
  6A8A  79             LD A,C                
  6A8B  fe00           CP 00                 
  6A8D  2002           JR NZ,6A91            
L01_6A8F:      ; vient de 01:6A7A, 01:6A88
  6A8F  f1             POP AF                
  6A90  c9             RET                   

L01_6A91:      ; vient de 01:6A8D
  6A91  f1             POP AF                
  6A92  79             LD A,C                
  6A93  c3007f         JP 7F00               

L01_6A96:      ; vient de 01:7F11
  6A96  fdcb0946       BIT 0,(IY+9)          ; onflags
  6A9A  c0             RET NZ                
  6A9B  3ab4c1         LD A,(C1B4)           
  6A9E  fe21           CP 21                 
  6AA0  ca4024         JP Z,2440             
  6AA3  c9             RET                   

L01_6AA4:      ; écrit le libellé de l'article de réglage IX, en vidéo inverse s'il est le réglage en cours ; vient de 01:45B3, 01:686A, 01:6A2B, 01:6A35
  6AA4  c5             PUSH BC               
  6AA5  3aeac3         LD A,(C3EA)           
  6AA8  f5             PUSH AF               
  6AA9  dd6e04         LD L,(IX+4)           
  6AAC  dd6605         LD H,(IX+5)           
  6AAF  220fc0         LD (C00F),HL          ; _curRow
  6AB2  3013           JR NC,6AC7            
  6AB4  dd7e06         LD A,(IX+6)           
  6AB7  e60f           AND 0F                
  6AB9  47             LD B,A                
  6ABA  fdcb05de       SET 3,(IY+5)          ; textInverse (textflags)
  6ABE  3e20           LD A,20               
L01_6AC0:      ; vient de 01:6AC3
  6AC0  cd3672         CALL 7236             ; _putc
  6AC3  10fb           DJNZ 6AC0             
  6AC5  1822           JR 6AE9               

L01_6AC7:      ; vient de 01:6AB2
  6AC7  fdcb0946       BIT 0,(IY+9)          ; onflags
  6ACB  2013           JR NZ,6AE0            
  6ACD  dd6e09         LD L,(IX+9)           
  6AD0  dd660a         LD H,(IX+10)          
  6AD3  7e             LD A,(HL)             
  6AD4  dda610         AND (IX+16)           
  6AD7  ddbe0f         CP (IX+15)            
  6ADA  2004           JR NZ,6AE0            
  6ADC  fdcb05de       SET 3,(IY+5)          ; textInverse (textflags)
L01_6AE0:      ; vient de 01:6ACB, 01:6ADA
  6AE0  dd6e07         LD L,(IX+7)           
  6AE3  dd6608         LD H,(IX+8)           
  6AE6  cdff72         CALL 72FF             ; _puts
L01_6AE9:      ; vient de 01:6AC5
  6AE9  f1             POP AF                
  6AEA  32eac3         LD (C3EA),A           
  6AED  c1             POP BC                
  6AEE  c9             RET                   

L01_6AEF:      ; fonction 04h de la page 01h ; applique l'article de réglage IX : valeur à la place des bits du masque dans l'octet réglé, puis drapeaux selon l'octet d'options ; 69 références
  6AEF  dd6e09         LD L,(IX+9)           
  6AF2  dd660a         LD H,(IX+10)          
  6AF5  7e             LD A,(HL)             
  6AF6  dda610         AND (IX+16)           
  6AF9  ddbe0f         CP (IX+15)            
  6AFC  c8             RET Z                 
  6AFD  dd7e10         LD A,(IX+16)          
  6B00  2f             CPL                   
  6B01  a6             AND (HL)              
  6B02  ddb60f         OR (IX+15)            
  6B05  77             LD (HL),A             
  6B06  ddcb066e       BIT 5,(IX+6)          
  6B0A  2804           JR Z,6B10             
  6B0C  fdcb16ce       SET 1,(IY+22)         
L01_6B10:      ; vient de 01:6B0A
  6B10  ddcb067e       BIT 7,(IX+6)          
  6B14  c8             RET Z                 
  6B15  fdcb15ce       SET 1,(IY+21)         
  6B19  ddcb0676       BIT 6,(IX+6)          
  6B1D  c2e600         JP NZ,00E6            
  6B20  c3cc00         JP 00CC               

L01_6B23:      ; vient de 01:69A2, 01:69BE, 01:6B2A
  6B23  7e             LD A,(HL)             
  6B24  b7             OR A                  
  6B25  c8             RET Z                 
  6B26  cddb04         CALL 04DB             
  6B29  23             INC HL                
  6B2A  18f7           JR 6B23               

L01_6B2C:
  6B2C  d8             RET C                 
  6B2D  cd0201         CALL 0102             
  6B30  c0             RET NZ                
  6B31  3e01           LD A,01               
  6B33  32fdc1         LD (C1FD),A           
  6B36  c9             RET                   

L01_6B37:
  6B37  0e00           LD C,00               
  6B39  c37705         JP 0577               

L01_6B3C:      ; vient de 01:684A, 01:6904
  6B3C  210614         LD HL,1406            
  6B3F  220fc0         LD (C00F),HL          ; _curRow
  6B42  3e1f           LD A,1F               
  6B44  cd3672         CALL 7236             ; _putc
  6B47  c9             RET                   

L01_6B48:      ; écrit la flèche 1Eh en haut à droite de l'écran (ligne 0, colonne 20) ; vient de 01:6A25
  6B48  210014         LD HL,1400            
  6B4B  220fc0         LD (C00F),HL          ; _curRow
  6B4E  3e1e           LD A,1E               
  6B50  cd3672         CALL 7236             ; _putc
  6B53  c9             RET                   

; Réglage 0 de la liste « écran MODE », libellé « Normal » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6B54  db 01h,00h,00h,03h,00h,00h,06h,FDh,70h,EFh,C3h

  6B5F  cdef6a         CALL 6AEF             
  6B62  c9             RET                   

; valeur et masque du réglage « Normal »
  6B63  db 00h,03h

; Réglage 1 de la liste « écran MODE », libellé « Sci » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6B65  db 02h,00h,01h,03h,00h,07h,03h,45h,71h,EFh,C3h

  6B70  cdef6a         CALL 6AEF             
  6B73  c9             RET                   

; valeur et masque du réglage « Sci »
  6B74  db 01h,03h

; Réglage 2 de la liste « écran MODE », libellé « Eng » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6B76  db 02h,01h,02h,03h,00h,0Bh,03h,B0h,70h,EFh,C3h

  6B81  cdef6a         CALL 6AEF             
  6B84  c9             RET                   

; valeur et masque du réglage « Eng »
  6B85  db 03h,03h

; Réglage 3 de la liste « écran MODE », libellé « Float » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6B87  db 04h,03h,00h,10h,01h,00h,05h,C6h,70h,48h,D1h

  6B92  cdef6a         CALL 6AEF             
  6B95  c9             RET                   

; valeur et masque du réglage « Float »
  6B96  db FFh,FFh

; Réglage 4 de la liste « écran MODE », libellé « 0 » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6B98  db 05h,03h,00h,10h,01h,06h,01h,33h,70h,48h,D1h

  6BA3  cdef6a         CALL 6AEF             
  6BA6  c9             RET                   

; valeur et masque du réglage « 0 »
  6BA7  db 00h,FFh

; Réglage 5 de la liste « écran MODE », libellé « 1 » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6BA9  db 06h,04h,00h,10h,01h,07h,01h,35h,70h,48h,D1h

  6BB4  cdef6a         CALL 6AEF             
  6BB7  c9             RET                   

; valeur et masque du réglage « 1 »
  6BB8  db 01h,FFh

; Réglage 6 de la liste « écran MODE », libellé « 2 » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6BBA  db 07h,05h,00h,10h,01h,08h,01h,37h,70h,48h,D1h

  6BC5  cdef6a         CALL 6AEF             
  6BC8  c9             RET                   

; valeur et masque du réglage « 2 »
  6BC9  db 02h,FFh

; Réglage 7 de la liste « écran MODE », libellé « 3 » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6BCB  db 08h,06h,00h,10h,01h,09h,01h,39h,70h,48h,D1h

  6BD6  cdef6a         CALL 6AEF             
  6BD9  c9             RET                   

; valeur et masque du réglage « 3 »
  6BDA  db 03h,FFh

; Réglage 8 de la liste « écran MODE », libellé « 4 » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6BDC  db 09h,07h,00h,10h,01h,0Ah,01h,3Bh,70h,48h,D1h

  6BE7  cdef6a         CALL 6AEF             
  6BEA  c9             RET                   

; valeur et masque du réglage « 4 »
  6BEB  db 04h,FFh

; Réglage 9 de la liste « écran MODE », libellé « 5 » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6BED  db 0Ah,08h,00h,10h,01h,0Bh,01h,3Dh,70h,48h,D1h

  6BF8  cdef6a         CALL 6AEF             
  6BFB  c9             RET                   

; valeur et masque du réglage « 5 »
  6BFC  db 05h,FFh

; Réglage 10 de la liste « écran MODE », libellé « 6 » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6BFE  db 0Bh,09h,00h,10h,01h,0Ch,01h,3Fh,70h,48h,D1h

  6C09  cdef6a         CALL 6AEF             
  6C0C  c9             RET                   

; valeur et masque du réglage « 6 »
  6C0D  db 06h,FFh

; Réglage 11 de la liste « écran MODE », libellé « 7 » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6C0F  db 0Ch,0Ah,00h,10h,01h,0Dh,01h,41h,70h,48h,D1h

  6C1A  cdef6a         CALL 6AEF             
  6C1D  c9             RET                   

; valeur et masque du réglage « 7 »
  6C1E  db 07h,FFh

; Réglage 12 de la liste « écran MODE », libellé « 8 » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6C20  db 0Dh,0Bh,00h,10h,01h,0Eh,01h,43h,70h,48h,D1h

  6C2B  cdef6a         CALL 6AEF             
  6C2E  c9             RET                   

; valeur et masque du réglage « 8 »
  6C2F  db 08h,FFh

; Réglage 13 de la liste « écran MODE », libellé « 9 » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6C31  db 0Eh,0Ch,00h,10h,01h,0Fh,01h,45h,70h,48h,D1h

  6C3C  cdef6a         CALL 6AEF             
  6C3F  c9             RET                   

; valeur et masque du réglage « 9 »
  6C40  db 09h,FFh

; Réglage 14 de la liste « écran MODE », libellé « 0 » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6C42  db 0Fh,0Dh,00h,10h,01h,10h,01h,33h,70h,48h,D1h

  6C4D  cdef6a         CALL 6AEF             
  6C50  c9             RET                   

; valeur et masque du réglage « 0 »
  6C51  db 0Ah,FFh

; Réglage 15 de la liste « écran MODE », libellé « 1 » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6C53  db 0Fh,0Eh,00h,10h,01h,11h,01h,35h,70h,48h,D1h

  6C5E  cdef6a         CALL 6AEF             
  6C61  c9             RET                   

; valeur et masque du réglage « 1 »
  6C62  db 0Bh,FFh

; Réglage 16 de la liste « écran MODE », libellé « Radian » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6C64  db 11h,10h,03h,12h,02h,00h,86h,28h,71h,E5h,C3h

L01_6C6F:      ; fonction 04h de la page 01h ; applique l'article de réglage IX : valeur à la place des bits du masque dans l'octet réglé, puis drapeaux selon l'octet d'options
  6C6F  cdef6a         CALL 6AEF             
  6C72  c9             RET                   

; valeur et masque du réglage « Radian »
  6C73  db 00h,04h

; Réglage 17 de la liste « écran MODE », libellé « Degree » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6C75  db 11h,10h,03h,12h,02h,07h,86h,7Dh,70h,E5h,C3h

  6C80  cdef6a         CALL 6AEF             
  6C83  c9             RET                   

; valeur et masque du réglage « Degree »
  6C84  db 04h,04h

; Réglage 18 de la liste « écran MODE », libellé « RectC » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6C86  db 13h,12h,10h,14h,03h,00h,05h,2Fh,71h,EFh,C3h

  6C91  cdef6a         CALL 6AEF             
  6C94  c9             RET                   

; valeur et masque du réglage « RectC »
  6C95  db 00h,20h

; Réglage 19 de la liste « écran MODE », libellé « PolarC » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6C97  db 13h,12h,10h,14h,03h,06h,06h,19h,71h,EFh,C3h

  6CA2  cdef6a         CALL 6AEF             
  6CA5  c9             RET                   

; valeur et masque du réglage « PolarC »
  6CA6  db 20h,20h

; Réglage 20 de la liste « écran MODE », libellé « Func » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6CA8  db 15h,14h,12h,18h,04h,00h,84h,CCh,70h,E7h,C3h

  6CB3  cd3c3b         CALL 3B3C             
  6CB6  c9             RET                   

; valeur et masque du réglage « Func »
  6CB7  db 10h,F0h

; Réglage 21 de la liste « écran MODE », libellé « Pol » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6CB9  db 16h,14h,12h,18h,04h,05h,83h,15h,71h,E7h,C3h

  6CC4  cd423b         CALL 3B42             
  6CC7  c9             RET                   

; valeur et masque du réglage « Pol »
  6CC8  db 20h,F0h

; Réglage 22 de la liste « écran MODE », libellé « Param » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6CCA  db 17h,15h,12h,18h,04h,09h,85h,0Fh,71h,E7h,C3h

  6CD5  cd483b         CALL 3B48             
  6CD8  c9             RET                   

; valeur et masque du réglage « Param »
  6CD9  db 40h,F0h

; Réglage 23 de la liste « écran MODE », libellé « DifEq » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6CDB  db 17h,16h,12h,18h,04h,0Fh,85h,84h,70h,E7h,C3h

  6CE6  cd4e3b         CALL 3B4E             
  6CE9  c9             RET                   

; valeur et masque du réglage « DifEq »
  6CEA  db 80h,F0h

; Réglage 24 de la liste « écran MODE », libellé « Dec » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6CEC  db 19h,18h,14h,1Ch,05h,00h,83h,79h,70h,EFh,C3h

  6CF7  cdef6a         CALL 6AEF             
  6CFA  c9             RET                   

; valeur et masque du réglage « Dec »
  6CFB  db 00h,1Ch

; Réglage 25 de la liste « écran MODE », libellé « Bin » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6CFD  db 1Ah,18h,14h,1Ch,05h,04h,83h,5Fh,70h,EFh,C3h

  6D08  cdef6a         CALL 6AEF             
  6D0B  c9             RET                   

; valeur et masque du réglage « Bin »
  6D0C  db 10h,1Ch

; Réglage 26 de la liste « écran MODE », libellé « Oct » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6D0E  db 1Bh,19h,14h,1Ch,05h,08h,83h,04h,71h,EFh,C3h

  6D19  cdef6a         CALL 6AEF             
  6D1C  c9             RET                   

; valeur et masque du réglage « Oct »
  6D1D  db 08h,1Ch

; Réglage 27 de la liste « écran MODE », libellé « Hex » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6D1F  db 1Bh,1Ah,14h,1Ch,05h,0Ch,83h,E0h,70h,EFh,C3h

  6D2A  cdef6a         CALL 6AEF             
  6D2D  c9             RET                   

; valeur et masque du réglage « Hex »
  6D2E  db 04h,1Ch

; Réglage 28 de la liste « écran MODE », libellé « RectV » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6D30  db 1Dh,1Ch,18h,1Fh,06h,00h,05h,3Ch,71h,EFh,C3h

  6D3B  cdef6a         CALL 6AEF             
  6D3E  c9             RET                   

; valeur et masque du réglage « RectV »
  6D3F  db 00h,C0h

; Réglage 29 de la liste « écran MODE », libellé « CylV » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6D41  db 1Eh,1Ch,18h,1Fh,06h,06h,04h,74h,70h,EFh,C3h

  6D4C  cdef6a         CALL 6AEF             
  6D4F  c9             RET                   

; valeur et masque du réglage « CylV »
  6D50  db 40h,C0h

; Réglage 30 de la liste « écran MODE », libellé « SphereV » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6D52  db 1Eh,1Dh,18h,1Fh,06h,0Bh,07h,5Ch,71h,EFh,C3h

  6D5D  cdef6a         CALL 6AEF             
  6D60  c9             RET                   

; valeur et masque du réglage « SphereV »
  6D61  db C0h,C0h

; Réglage 31 de la liste « écran MODE », libellé « dxDer1 » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6D63  db 20h,1Fh,1Ch,1Fh,07h,00h,86h,A2h,70h,EDh,C3h

  6D6E  cdef6a         CALL 6AEF             
  6D71  c9             RET                   

; valeur et masque du réglage « dxDer1 »
  6D72  db 00h,01h

; Réglage 32 de la liste « écran MODE », libellé « dxNDer » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6D74  db 20h,1Fh,1Ch,20h,07h,07h,86h,A9h,70h,EDh,C3h

  6D7F  cdef6a         CALL 6AEF             
  6D82  c9             RET                   

; valeur et masque du réglage « dxNDer »
  6D83  db 01h,01h

; Réglage 0 de la liste « écran FORMT, première page », libellé « RectGC » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6D85  db 01h,00h,00h,02h,00h,00h,06h,35h,71h,E9h,C3h

  6D90  cdef6a         CALL 6AEF             
  6D93  c9             RET                   

; valeur et masque du réglage « RectGC »
  6D94  db 00h,08h

; Réglage 1 de la liste « écran FORMT, première page », libellé « PolarGC » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6D96  db 01h,00h,01h,02h,00h,07h,07h,20h,71h,E9h,C3h

  6DA1  cdef6a         CALL 6AEF             
  6DA4  c9             RET                   

; valeur et masque du réglage « PolarGC »
  6DA5  db 08h,08h

; Réglage 2 de la liste « écran FORMT, première page », libellé « CoordOn » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6DA7  db 03h,02h,00h,04h,01h,00h,07h,6Ch,70h,E9h,C3h

  6DB2  cdef6a         CALL 6AEF             
  6DB5  c9             RET                   

; valeur et masque du réglage « CoordOn »
  6DB6  db 00h,10h

; Réglage 3 de la liste « écran FORMT, première page », libellé « CoordOff » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6DB8  db 03h,02h,00h,04h,01h,08h,08h,63h,70h,E9h,C3h

  6DC3  cdef6a         CALL 6AEF             
  6DC6  c9             RET                   

; valeur et masque du réglage « CoordOff »
  6DC7  db 10h,10h

; Réglage 4 de la liste « écran FORMT, première page », libellé « DrawLine » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6DC9  db 05h,04h,02h,06h,02h,00h,88h,99h,70h,E9h,C3h

  6DD4  cdef6a         CALL 6AEF             
  6DD7  c9             RET                   

; valeur et masque du réglage « DrawLine »
  6DD8  db 00h,01h

; Réglage 5 de la liste « écran FORMT, première page », libellé « DrawDot » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6DDA  db 05h,04h,02h,06h,02h,09h,87h,91h,70h,E9h,C3h

  6DE5  cdef6a         CALL 6AEF             
  6DE8  c9             RET                   

; valeur et masque du réglage « DrawDot »
  6DE9  db 01h,01h

; Réglage 6 de la liste « écran FORMT, première page », libellé « SeqG » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6DEB  db 07h,06h,04h,08h,03h,00h,84h,49h,71h,E9h,C3h

  6DF6  cdef6a         CALL 6AEF             
  6DF9  c9             RET                   

; valeur et masque du réglage « SeqG »
  6DFA  db 00h,02h

; Réglage 7 de la liste « écran FORMT, première page », libellé « SimulG » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6DFC  db 07h,06h,04h,08h,03h,05h,86h,4Eh,71h,E9h,C3h

  6E07  cdef6a         CALL 6AEF             
  6E0A  c9             RET                   

; valeur et masque du réglage « SimulG »
  6E0B  db 02h,02h

; Réglage 8 de la liste « écran FORMT, première page », libellé « GridOff » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6E0D  db 09h,08h,06h,0Ah,04h,00h,87h,D1h,70h,E9h,C3h

  6E18  cdef6a         CALL 6AEF             
  6E1B  c9             RET                   

; valeur et masque du réglage « GridOff »
  6E1C  db 00h,04h

; Réglage 9 de la liste « écran FORMT, première page », libellé « GridOn » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6E1E  db 09h,08h,06h,0Ah,04h,08h,86h,D9h,70h,E9h,C3h

  6E29  cdef6a         CALL 6AEF             
  6E2C  c9             RET                   

; valeur et masque du réglage « GridOn »
  6E2D  db 04h,04h

; Réglage 10 de la liste « écran FORMT, première page », libellé « AxesOn » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6E2F  db 0Bh,0Ah,08h,0Ch,05h,00h,86h,53h,70h,E9h,C3h

  6E3A  cdef6a         CALL 6AEF             
  6E3D  c9             RET                   

; valeur et masque du réglage « AxesOn »
  6E3E  db 00h,20h

; Réglage 11 de la liste « écran FORMT, première page », libellé « AxesOff » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6E40  db 0Bh,0Ah,08h,0Ch,05h,07h,87h,4Bh,70h,E9h,C3h

  6E4B  cdef6a         CALL 6AEF             
  6E4E  c9             RET                   

; valeur et masque du réglage « AxesOff »
  6E4F  db 20h,20h

; Réglage 12 de la liste « écran FORMT, première page », libellé « LabelOff » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6E51  db 0Dh,0Ch,0Ah,FFh,06h,00h,08h,ECh,70h,E9h,C3h

  6E5C  cdef6a         CALL 6AEF             
  6E5F  c9             RET                   

; valeur et masque du réglage « LabelOff »
  6E60  db 00h,40h

; Réglage 13 de la liste « écran FORMT, première page », libellé « LabelOn » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6E62  db 0Dh,0Ch,0Ah,FFh,06h,09h,07h,F5h,70h,E9h,C3h

  6E6D  cdef6a         CALL 6AEF             
  6E70  c9             RET                   

; valeur et masque du réglage « LabelOn »
  6E71  db 40h,40h

; Réglage 0 de la liste « écran FORMT, seconde page (équations différentielles) », libellé « RK » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6E73  db 01h,00h,FFh,02h,00h,00h,02h,42h,71h,FFh,C3h

  6E7E  cdef6a         CALL 6AEF             
  6E81  c9             RET                   

; valeur et masque du réglage « RK »
  6E82  db 00h,20h

; Réglage 1 de la liste « écran FORMT, seconde page (équations différentielles) », libellé « Euler » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6E84  db 01h,00h,FFh,02h,00h,03h,05h,B4h,70h,FFh,C3h

  6E8F  cdef6a         CALL 6AEF             
  6E92  c9             RET                   

; valeur et masque du réglage « Euler »
  6E93  db 20h,20h

; Réglage 2 de la liste « écran FORMT, seconde page (équations différentielles) », libellé « SlpFld » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6E95  db 03h,02h,00h,02h,01h,00h,06h,55h,71h,FFh,C3h

  6EA0  cdef6a         CALL 6AEF             
  6EA3  c9             RET                   

; valeur et masque du réglage « SlpFld »
  6EA4  db 01h,07h

; Réglage 3 de la liste « écran FORMT, seconde page (équations différentielles) », libellé « DirFld » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6EA6  db 04h,02h,00h,03h,01h,07h,06h,8Ah,70h,FFh,C3h

  6EB1  cdef6a         CALL 6AEF             
  6EB4  c9             RET                   

; valeur et masque du réglage « DirFld »
  6EB5  db 02h,07h

; Réglage 4 de la liste « écran FORMT, seconde page (équations différentielles) », libellé « FldOff » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6EB7  db 04h,03h,00h,04h,01h,0Eh,06h,BAh,70h,FFh,C3h

  6EC2  cdef6a         CALL 6AEF             
  6EC5  c9             RET                   

; valeur et masque du réglage « FldOff »
  6EC6  db 04h,07h

; Réglage 0 de la liste « écran FORMT du mode des équations différentielles », libellé « CoordOn » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6EC8  db 01h,00h,00h,02h,00h,00h,07h,6Ch,70h,E9h,C3h

  6ED3  cdef6a         CALL 6AEF             
  6ED6  c9             RET                   

; valeur et masque du réglage « CoordOn »
  6ED7  db 00h,10h

; Réglage 1 de la liste « écran FORMT du mode des équations différentielles », libellé « CoordOff » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6ED9  db 01h,00h,01h,02h,00h,08h,08h,63h,70h,E9h,C3h

  6EE4  cdef6a         CALL 6AEF             
  6EE7  c9             RET                   

; valeur et masque du réglage « CoordOff »
  6EE8  db 10h,10h

; Réglage 2 de la liste « écran FORMT du mode des équations différentielles », libellé « AxesOn » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6EEA  db 03h,02h,00h,04h,01h,00h,86h,53h,70h,E9h,C3h

  6EF5  cdef6a         CALL 6AEF             
  6EF8  c9             RET                   

; valeur et masque du réglage « AxesOn »
  6EF9  db 00h,20h

; Réglage 3 de la liste « écran FORMT du mode des équations différentielles », libellé « AxesOff » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6EFB  db 03h,02h,00h,04h,01h,07h,87h,4Bh,70h,E9h,C3h

  6F06  cdef6a         CALL 6AEF             
  6F09  c9             RET                   

; valeur et masque du réglage « AxesOff »
  6F0A  db 20h,20h

; Réglage 4 de la liste « écran FORMT du mode des équations différentielles », libellé « GridOff » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6F0C  db 05h,04h,02h,06h,02h,00h,87h,D1h,70h,E9h,C3h

  6F17  cdef6a         CALL 6AEF             
  6F1A  c9             RET                   

; valeur et masque du réglage « GridOff »
  6F1B  db 00h,04h

; Réglage 5 de la liste « écran FORMT du mode des équations différentielles », libellé « GridOn » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6F1D  db 05h,04h,02h,06h,02h,08h,86h,D9h,70h,E9h,C3h

  6F28  cdef6a         CALL 6AEF             
  6F2B  c9             RET                   

; valeur et masque du réglage « GridOn »
  6F2C  db 04h,04h

; Réglage 6 de la liste « écran FORMT du mode des équations différentielles », libellé « LabelOff » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6F2E  db 07h,06h,04h,08h,03h,00h,08h,ECh,70h,E9h,C3h

  6F39  cdef6a         CALL 6AEF             
  6F3C  c9             RET                   

; valeur et masque du réglage « LabelOff »
  6F3D  db 00h,40h

; Réglage 7 de la liste « écran FORMT du mode des équations différentielles », libellé « LabelOn » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6F3F  db 07h,06h,04h,08h,03h,09h,07h,F5h,70h,E9h,C3h

  6F4A  cdef6a         CALL 6AEF             
  6F4D  c9             RET                   

; valeur et masque du réglage « LabelOn »
  6F4E  db 40h,40h

; Réglage 8 de la liste « écran FORMT du mode des équations différentielles », libellé « RK » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6F50  db 09h,08h,06h,0Ah,04h,00h,C2h,42h,71h,FFh,C3h

  6F5B  cdef6a         CALL 6AEF             
  6F5E  c9             RET                   

; valeur et masque du réglage « RK »
  6F5F  db 00h,20h

; Réglage 9 de la liste « écran FORMT du mode des équations différentielles », libellé « Euler » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6F61  db 09h,08h,06h,0Ah,04h,03h,C5h,B4h,70h,FFh,C3h

  6F6C  cdef6a         CALL 6AEF             
  6F6F  c9             RET                   

; valeur et masque du réglage « Euler »
  6F70  db 20h,20h

; Réglage 10 de la liste « écran FORMT du mode des équations différentielles », libellé « SlpFld » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6F72  db 0Bh,0Ah,08h,0Ah,05h,00h,86h,55h,71h,FFh,C3h

  6F7D  cdef6a         CALL 6AEF             
  6F80  c9             RET                   

; valeur et masque du réglage « SlpFld »
  6F81  db 01h,07h

; Réglage 11 de la liste « écran FORMT du mode des équations différentielles », libellé « DirFld » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6F83  db 0Ch,0Ah,08h,0Bh,05h,07h,86h,8Ah,70h,FFh,C3h

  6F8E  cdef6a         CALL 6AEF             
  6F91  c9             RET                   

; valeur et masque du réglage « DirFld »
  6F92  db 02h,07h

; Réglage 12 de la liste « écran FORMT du mode des équations différentielles », libellé « FldOff » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6F94  db 0Ch,0Bh,08h,0Ch,05h,0Eh,86h,BAh,70h,FFh,C3h

  6F9F  cdef6a         CALL 6AEF             
  6FA2  c9             RET                   

; valeur et masque du réglage « FldOff »
  6FA3  db 04h,07h

; Réglage 0 de la liste « réglage de la table, Indpnt », libellé « Auto » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6FA5  db 01h,00h,FEh,00h,03h,08h,24h,5Ah,70h,FBh,C3h

  6FB0  cdef6a         CALL 6AEF             
  6FB3  c9             RET                   

; valeur et masque du réglage « Auto »
  6FB4  db 00h,01h

; Réglage 1 de la liste « réglage de la table, Indpnt », libellé « Ask » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6FB6  db 01h,00h,FEh,01h,03h,0Dh,23h,47h,70h,FBh,C3h

  6FC1  cdef6a         CALL 6AEF             
  6FC4  c9             RET                   

; valeur et masque du réglage « Ask »
  6FC5  db 01h,01h

; Réglage 0 de la liste « tracé statistique 1 », libellé « On » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6FC7  db 01h,00h,00h,FEh,00h,00h,82h,08h,71h,88h,C8h

  6FD2  cdef6a         CALL 6AEF             
  6FD5  c9             RET                   

; valeur et masque du réglage « On »
  6FD6  db 01h,01h

; Réglage 1 de la liste « tracé statistique 1 », libellé « Off » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6FD8  db 01h,00h,01h,FEh,00h,05h,83h,0Bh,71h,88h,C8h

  6FE3  cdef6a         CALL 6AEF             
  6FE6  c9             RET                   

; valeur et masque du réglage « Off »
  6FE7  db 00h,01h

; Réglage 0 de la liste « tracé statistique 2 », libellé « On » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6FE9  db 01h,00h,00h,FEh,00h,00h,82h,08h,71h,A5h,C8h

  6FF4  cdef6a         CALL 6AEF             
  6FF7  c9             RET                   

; valeur et masque du réglage « On »
  6FF8  db 01h,01h

; Réglage 1 de la liste « tracé statistique 2 », libellé « Off » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  6FFA  db 01h,00h,01h,FEh,00h,05h,83h,0Bh,71h,A5h,C8h

  7005  cdef6a         CALL 6AEF             
  7008  c9             RET                   

; valeur et masque du réglage « Off »
  7009  db 00h,01h

; Réglage 0 de la liste « tracé statistique 3 », libellé « On » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  700B  db 01h,00h,00h,FEh,00h,00h,82h,08h,71h,C2h,C8h

  7016  cdef6a         CALL 6AEF             
  7019  c9             RET                   

; valeur et masque du réglage « On »
  701A  db 01h,01h

; Réglage 1 de la liste « tracé statistique 3 », libellé « Off » : voisins droite, gauche, haut, bas ; ligne, colonne ; options ; adresse du libellé ; case réglée
  701C  db 01h,00h,01h,FEh,00h,05h,83h,0Bh,71h,C2h,C8h

  7027  cdef6a         CALL 6AEF             
  702A  c9             RET                   

; valeur et masque du réglage « Off »
  702B  db 00h,01h

  702D  db C7h,6Fh,E9h,6Fh,0Bh,70h,30h,00h,31h,00h,32h,00h,33h,00h,34h,00h
  703D  db 35h,00h,36h,00h,37h,00h,38h,00h,39h,00h,41h,73h,6Bh,00h

  704B  db "AxesOff",0

  7053  db "AxesOn",0

  705A  db "Auto",0

  705F  db 42h,69h,6Eh,00h

  7063  db "CoordOff",0

  706C  db "CoordOn",0

  7074  db "CylV",0

  7079  db 44h,65h,63h,00h

  707D  db "Degree",0

  7084  db "DifEq",0

  708A  db "DirFld",0

  7091  db "DrawDot",0

  7099  db "DrawLine",0

  70A2  db "dxDer1",0

  70A9  db "dxNDer",0

  70B0  db 45h,6Eh,67h,00h

  70B4  db "Euler",0

  70BA  db "FldOff",0

; table de pointeurs vers du code
  70C1  dw 6946h        ; L01_6946
  70C3  dw 2078h        ; L00_2078

  70C5  db 00h

  70C6  db "Float",0

  70CC  db "Func",0

  70D1  db "GridOff",0

  70D9  db "GridOn",0

  70E0  db 48h,65h,78h,00h

  70E4  db "Indpnt:",0

  70EC  db "LabelOff",0

  70F5  db "LabelOn",0

  70FD  db "Normal",0

  7104  db 4Fh,63h,74h,00h,4Fh,6Eh,00h,4Fh,66h,66h,00h

  710F  db "Param",0

  7115  db 50h,6Fh,6Ch,00h

  7119  db "PolarC",0

  7120  db "PolarGC",0

  7128  db "Radian",0

  712F  db "RectC",0

  7135  db "RectGC",0

  713C  db "RectV",0

  7142  db 52h,4Bh,00h,53h,63h,69h,00h

  7149  db "SeqG",0

  714E  db "SimulG",0

  7155  db "SlpFld",0

  715C  db "SphereV",0

_putmap:      ; 12 références
  7164  f5             PUSH AF               
  7165  c5             PUSH BC               
  7166  d5             PUSH DE               
  7167  e5             PUSH HL               
  7168  dde5           PUSH IX               
  716A  fdcb0296       RES 2,(IY+2)          ; plotdisp (plotflags/grfmodeflags)
  716E  fdcb0d4e       BIT 1,(IY+13)         ; appTextSave (appflags)
  7172  2804           JR Z,7178             
  7174  cd4177         CALL 7741             
  7177  77             LD (HL),A             
L01_7178:      ; vient de 01:7172
  7178  b7             OR A                  
  7179  2804           JR Z,717F             
  717B  feed           CP ED                 
  717D  3802           JR C,7181             
L01_717F:      ; vient de 01:7179
  717F  3ed0           LD A,D0               
L01_7181:      ; vient de 01:717D
  7181  cd7c3a         CALL 3A7C             
  7184  e5             PUSH HL               
  7185  dde1           POP IX                
  7187  2a0ec0         LD HL,(C00E)          
  718A  2e00           LD L,00               
  718C  cb3c           SRL H                 
  718E  cb1d           RR L                  
  7190  3a10c0         LD A,(C010)           ; _curCol
  7193  47             LD B,A                
  7194  e6fc           AND FC                
  7196  0f             RRCA                  
  7197  5f             LD E,A                
  7198  0f             RRCA                  
  7199  83             ADD A,E               
  719A  85             ADD A,L               
  719B  6f             LD L,A                
  719C  1100fc         LD DE,FC00            
  719F  19             ADD HL,DE             
  71A0  78             LD A,B                
  71A1  0608           LD B,08               
  71A3  111000         LD DE,0010            
  71A6  e603           AND 03                
  71A8  2812           JR Z,71BC             
  71AA  3d             DEC A                 
  71AB  282e           JR Z,71DB             
  71AD  3d             DEC A                 
  71AE  284d           JR Z,71FD             
  71B0  23             INC HL                
  71B1  23             INC HL                
L01_71B2:      ; vient de 01:71B8
  71B2  7e             LD A,(HL)             
  71B3  cd2372         CALL 7223             
  71B6  77             LD (HL),A             
  71B7  19             ADD HL,DE             
  71B8  10f8           DJNZ 71B2             
  71BA  1860           JR 721C               

L01_71BC:      ; _putmap, colonne multiple de 4 ; à la colonne 20, le point 126 est effacé (masque FDh) pour séparer le texte de l'indicateur d'activité, au point 127 ; vient de 01:71A8
  71BC  0e00           LD C,00               
  71BE  3a10c0         LD A,(C010)           ; _curCol
  71C1  fe14           CP 14                 
  71C3  2002           JR NZ,71C7            
  71C5  cbc1           SET 0,C               
L01_71C7:      ; vient de 01:71C3, 01:71D7
  71C7  7e             LD A,(HL)             
  71C8  0f             RRCA                  
  71C9  0f             RRCA                  
  71CA  cd2372         CALL 7223             
  71CD  07             RLCA                  
  71CE  07             RLCA                  
  71CF  cb41           BIT 0,C               
  71D1  2802           JR Z,71D5             
  71D3  e6fd           AND FD                
L01_71D5:      ; vient de 01:71D1
  71D5  77             LD (HL),A             
  71D6  19             ADD HL,DE             
  71D7  10ee           DJNZ 71C7             
  71D9  1841           JR 721C               

L01_71DB:      ; vient de 01:71AB, 01:71F9
  71DB  c5             PUSH BC               
  71DC  cd2372         CALL 7223             
  71DF  0f             RRCA                  
  71E0  0f             RRCA                  
  71E1  0f             RRCA                  
  71E2  0f             RRCA                  
  71E3  4f             LD C,A                
  71E4  e603           AND 03                
  71E6  47             LD B,A                
  71E7  7e             LD A,(HL)             
  71E8  e6fc           AND FC                
  71EA  b0             OR B                  
  71EB  77             LD (HL),A             
  71EC  23             INC HL                
  71ED  79             LD A,C                
  71EE  e6f0           AND F0                
  71F0  47             LD B,A                
  71F1  7e             LD A,(HL)             
  71F2  e60f           AND 0F                
  71F4  b0             OR B                  
  71F5  77             LD (HL),A             
  71F6  2b             DEC HL                
  71F7  c1             POP BC                
  71F8  19             ADD HL,DE             
  71F9  10e0           DJNZ 71DB             
  71FB  181f           JR 721C               

L01_71FD:      ; vient de 01:71AE
  71FD  23             INC HL                
L01_71FE:      ; vient de 01:721A
  71FE  c5             PUSH BC               
  71FF  cd2372         CALL 7223             
  7202  0f             RRCA                  
  7203  0f             RRCA                  
  7204  4f             LD C,A                
  7205  e60f           AND 0F                
  7207  47             LD B,A                
  7208  7e             LD A,(HL)             
  7209  e6f0           AND F0                
  720B  b0             OR B                  
  720C  77             LD (HL),A             
  720D  23             INC HL                
  720E  79             LD A,C                
  720F  e6c0           AND C0                
  7211  47             LD B,A                
  7212  7e             LD A,(HL)             
  7213  e63f           AND 3F                
  7215  b0             OR B                  
  7216  77             LD (HL),A             
  7217  2b             DEC HL                
  7218  c1             POP BC                
  7219  19             ADD HL,DE             
  721A  10e2           DJNZ 71FE             
L01_721C:      ; 9 références
  721C  dde1           POP IX                
L01_721E:      ; vient de 01:7714, 01:78B7
  721E  e1             POP HL                
  721F  d1             POP DE                
  7220  c1             POP BC                
  7221  f1             POP AF                
  7222  c9             RET                   

L01_7223:      ; prépare une ligne de points d'un caractère, inversée si textInverse est mis ; vient de 01:71B3, 01:71CA, 01:71DC, 01:71FF
  7223  e6c0           AND C0                
  7225  05             DEC B                 
  7226  2805           JR Z,722D             
  7228  ddb600         OR (IX+0)             
  722B  dd23           INC IX                
L01_722D:      ; vient de 01:7226
  722D  04             INC B                 
  722E  fdcb055e       BIT 3,(IY+5)          ; textInverse (textflags)
  7232  c8             RET Z                 
  7233  ee3f           XOR 3F                
  7235  c9             RET                   

_putc:      ; 13 références
  7236  f5             PUSH AF               
  7237  e5             PUSH HL               
  7238  fed6           CP D6                 
  723A  2012           JR NZ,724E            
  723C  cdf476         CALL 76F4             
  723F  cdd574         CALL 74D5             ; _newline
  7242  3a3ed1         LD A,(D13E)           
  7245  6f             LD L,A                
  7246  3a0fc0         LD A,(C00F)           ; _curRow
  7249  bd             CP L                  
  724A  300f           JR NC,725B            
  724C  3e3a           LD A,3A               
L01_724E:      ; vient de 01:723A
  724E  cd6471         CALL 7164             ; _putmap
  7251  2110c0         LD HL,C010            ; adresse de _curCol
  7254  34             INC (HL)              
  7255  7e             LD A,(HL)             
  7256  fe15           CP 15                 
  7258  d4d574         CALL NC,74D5          ; _newline
L01_725B:      ; vient de 01:724A
  725B  e1             POP HL                
  725C  f1             POP AF                
  725D  c9             RET                   

L01_725E:      ; vient de 00:3A8E
  725E  c5             PUSH BC               
  725F  d5             PUSH DE               
  7260  e5             PUSH HL               
  7261  2110c0         LD HL,C010            ; adresse de _curCol
  7264  fed6           CP D6                 
  7266  204c           JR NZ,72B4            
  7268  35             DEC (HL)              
  7269  3e3a           LD A,3A               
  726B  cd6471         CALL 7164             ; _putmap
  726E  cd4475         CALL 7544             
  7271  3a0fc0         LD A,(C00F)           ; _curRow
  7274  213dd1         LD HL,D13D            
  7277  be             CP (HL)               
  7278  faca72         JP M,72CA             
  727B  3a59d0         LD A,(D059)           
  727E  2a5ad0         LD HL,(D05A)          
  7281  47             LD B,A                
  7282  eb             EX DE,HL              
  7283  3a5cd0         LD A,(D05C)           
  7286  2a5dd0         LD HL,(D05D)          
L01_7289:      ; vient de 01:72A0
  7289  cdd718         CALL 18D7             ; _dec_ptr_ahl
  728C  f5             PUSH AF               
  728D  e5             PUSH HL               
  728E  cd261c         CALL 1C26             
  7291  380f           JR C,72A2             
  7293  c5             PUSH BC               
  7294  d5             PUSH DE               
  7295  cd211c         CALL 1C21             ; _GETB_AHL
  7298  d1             POP DE                
  7299  c1             POP BC                
  729A  fed6           CP D6                 
  729C  2804           JR Z,72A2             
  729E  e1             POP HL                
  729F  f1             POP AF                
  72A0  18e7           JR 7289               

L01_72A2:      ; vient de 01:7291, 01:729C
  72A2  d1             POP DE                
  72A3  c1             POP BC                
  72A4  2a5dd0         LD HL,(D05D)          
  72A7  b7             OR A                  
  72A8  ed52           SBC HL,DE             
  72AA  3e15           LD A,15               
  72AC  cd1501         CALL 0115             
  72AF  3210c0         LD (C010),A           ; _curCol
  72B2  181d           JR 72D1               

L01_72B4:      ; vient de 01:7266
  72B4  47             LD B,A                
  72B5  7e             LD A,(HL)             
  72B6  3d             DEC A                 
  72B7  fabd72         JP M,72BD             
  72BA  77             LD (HL),A             
  72BB  1803           JR 72C0               

L01_72BD:      ; vient de 01:72B7
  72BD  cd4475         CALL 7544             
L01_72C0:      ; vient de 01:72BB
  72C0  3a0fc0         LD A,(C00F)           ; _curRow
  72C3  213dd1         LD HL,D13D            
  72C6  be             CP (HL)               
  72C7  f2cd72         JP P,72CD             
L01_72CA:      ; vient de 01:7278
  72CA  b7             OR A                  
  72CB  1805           JR 72D2               

L01_72CD:      ; vient de 01:72C7
  72CD  78             LD A,B                
  72CE  cd6471         CALL 7164             ; _putmap
L01_72D1:      ; vient de 01:72B2
  72D1  37             SCF                   
L01_72D2:      ; vient de 01:72CB
  72D2  e1             POP HL                
  72D3  d1             POP DE                
  72D4  c1             POP BC                
  72D5  c9             RET                   

L01_72D6:      ; écrit HL en décimal sur cinq caractères, zéros de tête remplacés par des espaces ; vient de 00:3D0A
  72D6  c5             PUSH BC               
  72D7  118dc0         LD DE,C08D            ; adresse de _OP1+4
  72DA  0605           LD B,05               
  72DC  cd2501         CALL 0125             
  72DF  1803           JR 72E4               

L01_72E1:      ; vient de 01:72E8
  72E1  cd1301         CALL 0113             
L01_72E4:      ; vient de 01:72DF
  72E4  c630           ADD A,30              
  72E6  12             LD (DE),A             
  72E7  1b             DEC DE                
  72E8  10f7           DJNZ 72E1             
  72EA  97             SUB A                 
  72EB  328ec0         LD (C08E),A           ; _OP1+5
  72EE  eb             EX DE,HL              
  72EF  3e30           LD A,30               
  72F1  0604           LD B,04               
L01_72F3:      ; vient de 01:72F9
  72F3  23             INC HL                
  72F4  be             CP (HL)               
  72F5  2004           JR NZ,72FB            
  72F7  3620           LD (HL),20            
  72F9  10f8           DJNZ 72F3             
L01_72FB:      ; vient de 01:72F5
  72FB  2189c0         LD HL,C089            ; adresse de _OP1
  72FE  c1             POP BC                
_puts:      ; vient de 00:3DD0, 01:4277, 01:6A4A, 01:6AE6
  72FF  c5             PUSH BC               
  7300  f5             PUSH AF               
  7301  3a3ed1         LD A,(D13E)           
  7304  47             LD B,A                
L01_7305:      ; vient de 01:7312
  7305  7e             LD A,(HL)             
  7306  23             INC HL                
  7307  b7             OR A                  
  7308  37             SCF                   
  7309  2809           JR Z,7314             
  730B  cd3672         CALL 7236             ; _putc
  730E  3a0fc0         LD A,(C00F)           ; _curRow
  7311  b8             CP B                  
  7312  38f1           JR C,7305             
L01_7314:      ; vient de 01:7309
  7314  c1             POP BC                
  7315  78             LD A,B                
  7316  c1             POP BC                
  7317  c9             RET                   

_putps:      ; vient de 00:3A94
  7318  46             LD B,(HL)             
  7319  23             INC HL                
L01_731A:      ; vient de 01:731F
  731A  7e             LD A,(HL)             
  731B  23             INC HL                
  731C  cd3672         CALL 7236             ; _putc
  731F  10f9           DJNZ 731A             
  7321  c9             RET                   

L01_7322:      ; vient de 01:747A
  7322  d1             POP DE                
  7323  e1             POP HL                
  7324  f1             POP AF                
  7325  cdce18         CALL 18CE             ; _inc_ptr_ahl
  7328  f5             PUSH AF               
  7329  e5             PUSH HL               
  732A  d5             PUSH DE               
  732B  cdd718         CALL 18D7             ; _dec_ptr_ahl
  732E  cd211c         CALL 1C21             ; _GETB_AHL
  7331  c9             RET                   

L01_7332:      ; vient de 00:3A9A
  7332  4f             LD C,A                
  7333  3a62d0         LD A,(D062)           
  7336  2a63d0         LD HL,(D063)          
  7339  eb             EX DE,HL              
  733A  47             LD B,A                
  733B  3a5cd0         LD A,(D05C)           
  733E  2a5dd0         LD HL,(D05D)          
  7341  cd261c         CALL 1C26             
  7344  2016           JR NZ,735C            
  7346  3ab4c1         LD A,(C1B4)           
  7349  fe07           CP 07                 
  734B  200f           JR NZ,735C            
  734D  3a0fc0         LD A,(C00F)           ; _curRow
  7350  b7             OR A                  
  7351  2009           JR NZ,735C            
  7353  79             LD A,C                
  7354  cd6471         CALL 7164             ; _putmap
  7357  cd823a         CALL 3A82             
  735A  79             LD A,C                
  735B  c9             RET                   

L01_735C:      ; vient de 01:7344, 01:734B, 01:7351
  735C  79             LD A,C                
  735D  c33672         JP 7236               ; _putc

L01_7360:      ; vient de 00:3AA0, 01:740F, 01:7423, 01:747D
  7360  c5             PUSH BC               
  7361  d5             PUSH DE               
  7362  e5             PUSH HL               
  7363  4f             LD C,A                
  7364  2a44d1         LD HL,(D144)          
  7367  ed5b42d1       LD DE,(D142)          
  736B  b7             OR A                  
  736C  ed52           SBC HL,DE             
  736E  f27773         JP P,7377             
  7371  fdcb0ed6       SET 2,(IY+14)         
  7375  185c           JR 73D3               

L01_7377:      ; vient de 01:736E
  7377  3a3ed1         LD A,(D13E)           
  737A  5f             LD E,A                
  737B  1600           LD D,00               
  737D  cd0701         CALL 0107             
  7380  3807           JR C,7389             
  7382  37             SCF                   
  7383  fdcb0ede       SET 3,(IY+14)         
  7387  184a           JR 73D3               

L01_7389:      ; vient de 01:7380
  7389  7d             LD A,L                
  738A  320fc0         LD (C00F),A           ; _curRow
  738D  2a40d1         LD HL,(D140)          
  7390  3a3fd1         LD A,(D13F)           
  7393  5f             LD E,A                
  7394  19             ADD HL,DE             
  7395  eb             EX DE,HL              
  7396  2a46d1         LD HL,(D146)          
  7399  cd0701         CALL 0107             
  739C  fad773         JP M,73D7             
  739F  2a40d1         LD HL,(D140)          
  73A2  111500         LD DE,0015            
  73A5  19             ADD HL,DE             
  73A6  eb             EX DE,HL              
  73A7  2a46d1         LD HL,(D146)          
  73AA  cd0701         CALL 0107             
  73AD  f2eb73         JP P,73EB             
  73B0  ed5b40d1       LD DE,(D140)          
  73B4  b7             OR A                  
  73B5  ed52           SBC HL,DE             
  73B7  7d             LD A,L                
  73B8  213fd1         LD HL,D13F            
  73BB  be             CP (HL)               
  73BC  2006           JR NZ,73C4            
  73BE  fdcb0e46       BIT 0,(IY+14)         
  73C2  2008           JR NZ,73CC            
L01_73C4:      ; vient de 01:73BC
  73C4  3210c0         LD (C010),A           ; _curCol
  73C7  79             LD A,C                
  73C8  cd3672         CALL 7236             ; _putc
  73CB  b7             OR A                  
L01_73CC:      ; vient de 01:73C2, 01:73DC, 01:73F0, 01:7404
  73CC  2a46d1         LD HL,(D146)          
  73CF  23             INC HL                
  73D0  2246d1         LD (D146),HL          
L01_73D3:      ; vient de 01:7375, 01:7387
  73D3  e1             POP HL                
  73D4  d1             POP DE                
  73D5  c1             POP BC                
  73D6  c9             RET                   

L01_73D7:      ; vient de 01:739C
  73D7  b7             OR A                  
  73D8  fdcb0e46       BIT 0,(IY+14)         
  73DC  20ee           JR NZ,73CC            
  73DE  fdcb0ec6       SET 0,(IY+14)         
  73E2  fdcb0ee6       SET 4,(IY+14)         
  73E6  3a3fd1         LD A,(D13F)           
  73E9  1811           JR 73FC               

L01_73EB:      ; vient de 01:73AD
  73EB  37             SCF                   
  73EC  fdcb0e4e       BIT 1,(IY+14)         
  73F0  20da           JR NZ,73CC            
  73F2  fdcb0ece       SET 1,(IY+14)         
  73F6  fdcb0eee       SET 5,(IY+14)         
  73FA  3e14           LD A,14               
L01_73FC:      ; vient de 01:73E9
  73FC  3210c0         LD (C010),A           ; _curCol
  73FF  3ece           LD A,CE               
  7401  cd6471         CALL 7164             ; _putmap
  7404  18c6           JR 73CC               

L01_7406:      ; vient de 00:3AA6
  7406  ed5b0fc0       LD DE,(C00F)          ; _curRow
  740A  d5             PUSH DE               
L01_740B:      ; vient de 01:7413
  740B  7e             LD A,(HL)             
  740C  b7             OR A                  
  740D  2806           JR Z,7415             
  740F  cd6073         CALL 7360             
  7412  23             INC HL                
  7413  30f6           JR NC,740B            
L01_7415:      ; vient de 01:740D, 01:7429, 01:7433, 01:7469, 01:748F
  7415  e1             POP HL                
  7416  220fc0         LD (C00F),HL          ; _curRow
  7419  c9             RET                   

L01_741A:      ; vient de 00:3AAC
  741A  ed5b0fc0       LD DE,(C00F)          ; _curRow
  741E  d5             PUSH DE               
L01_741F:      ; vient de 01:7427
  741F  7e             LD A,(HL)             
  7420  b7             OR A                  
  7421  2808           JR Z,742B             
  7423  cd6073         CALL 7360             
  7426  23             INC HL                
  7427  30f6           JR NC,741F            
  7429  18ea           JR 7415               

L01_742B:      ; vient de 01:7421
  742B  3a10c0         LD A,(C010)           ; _curCol
  742E  b7             OR A                  
  742F  c4f476         CALL NZ,76F4          
  7432  b7             OR A                  
  7433  18e0           JR 7415               

L01_7435:      ; vient de 00:3AB2
  7435  3ab4c1         LD A,(C1B4)           
  7438  fe0e           CP 0E                 
  743A  2804           JR Z,7440             
  743C  2a0fc0         LD HL,(C00F)          ; _curRow
  743F  e5             PUSH HL               
L01_7440:      ; vient de 01:743A
  7440  3a5fd0         LD A,(D05F)           
  7443  2a60d0         LD HL,(D060)          
  7446  f5             PUSH AF               
  7447  e5             PUSH HL               
L01_7448:      ; vient de 01:7480
  7448  3a62d0         LD A,(D062)           
  744B  2a63d0         LD HL,(D063)          
  744E  eb             EX DE,HL              
  744F  47             LD B,A                
  7450  e1             POP HL                
  7451  f1             POP AF                
  7452  f5             PUSH AF               
  7453  e5             PUSH HL               
  7454  cd261c         CALL 1C26             
  7457  2021           JR NZ,747A            
  7459  e1             POP HL                
  745A  e1             POP HL                
  745B  3a10c0         LD A,(C010)           ; _curCol
  745E  b7             OR A                  
  745F  f5             PUSH AF               
  7460  c4f476         CALL NZ,76F4          
  7463  3ab4c1         LD A,(C1B4)           
  7466  fe0e           CP 0E                 
  7468  d1             POP DE                
  7469  20aa           JR NZ,7415            
  746B  7a             LD A,D                
  746C  cb73           BIT 6,E               
  746E  2805           JR Z,7475             
  7470  3210c0         LD (C010),A           ; _curCol
  7473  37             SCF                   
  7474  c9             RET                   

L01_7475:      ; vient de 01:746E
  7475  3210c0         LD (C010),A           ; _curCol
  7478  b7             OR A                  
L01_7479:
  7479  c9             RET                   

L01_747A:      ; vient de 01:7457
  747A  cd2273         CALL 7322             
  747D  cd6073         CALL 7360             
  7480  30c6           JR NC,7448            
  7482  e1             POP HL                
  7483  e1             POP HL                
  7484  f5             PUSH AF               
  7485  3ab4c1         LD A,(C1B4)           
  7488  fe0e           CP 0E                 
  748A  2002           JR NZ,748E            
  748C  f1             POP AF                
  748D  c9             RET                   

L01_748E:      ; vient de 01:748A
  748E  f1             POP AF                
  748F  1884           JR 7415               

L01_7491:      ; vient de 00:3AB8, 01:749B
  7491  210000         LD HL,0000            
  7494  2244d1         LD (D144),HL          
  7497  2246d1         LD (D146),HL          
  749A  c9             RET                   

L01_749B:      ; vient de 00:3ABE
  749B  cd9174         CALL 7491             
  749E  3a0fc0         LD A,(C00F)           ; _curRow
  74A1  5f             LD E,A                
  74A2  54             LD D,H                
  74A3  b7             OR A                  
  74A4  ed52           SBC HL,DE             
  74A6  2242d1         LD (D142),HL          
  74A9  3a10c0         LD A,(C010)           ; _curCol
  74AC  323fd1         LD (D13F),A           
  74AF  5f             LD E,A                
  74B0  210000         LD HL,0000            
  74B3  b7             OR A                  
  74B4  ed52           SBC HL,DE             
  74B6  2240d1         LD (D140),HL          
  74B9  fdcb0e8e       RES 1,(IY+14)         
  74BD  fdcb0e86       RES 0,(IY+14)         
  74C1  c9             RET                   

L01_74C2:      ; vient de 01:4A79
  74C2  d5             PUSH DE               
  74C3  e5             PUSH HL               
  74C4  cd883a         CALL 3A88             
  74C7  7e             LD A,(HL)             
  74C8  e1             POP HL                
  74C9  d1             POP DE                
  74CA  c9             RET                   

L01_74CB:      ; vient de 00:3CA4, 01:4109, 01:4299
  74CB  e5             PUSH HL               
  74CC  3a0fc0         LD A,(C00F)           ; _curRow
  74CF  213ed1         LD HL,D13E            
  74D2  be             CP (HL)               
  74D3  e1             POP HL                
  74D4  c9             RET                   

_newline:      ; 6 références
  74D5  f5             PUSH AF               
  74D6  c5             PUSH BC               
  74D7  d5             PUSH DE               
  74D8  e5             PUSH HL               
  74D9  dde5           PUSH IX               
  74DB  97             SUB A                 
  74DC  3210c0         LD (C010),A           ; _curCol
  74DF  210fc0         LD HL,C00F            ; adresse de _curRow
  74E2  dd213dd1       LD IX,D13D            
  74E6  7e             LD A,(HL)             
  74E7  3c             INC A                 
  74E8  ddbe01         CP (IX+1)             
  74EB  3853           JR C,7540             
  74ED  fdcb0d56       BIT 2,(IY+13)         ; appAutoScroll (appflags)
  74F1  284d           JR Z,7540             
  74F3  fdcb05d6       SET 2,(IY+5)          ; textScrolled (textflags)
  74F7  dd6600         LD H,(IX+0)           
  74FA  2e00           LD L,00               
  74FC  cb3c           SRL H                 
  74FE  cb1d           RR L                  
  7500  1100fc         LD DE,FC00            
  7503  19             ADD HL,DE             
  7504  54             LD D,H                
  7505  5d             LD E,L                
  7506  018000         LD BC,0080            
  7509  09             ADD HL,BC             
  750A  cd4c76         CALL 764C             
  750D  edb0           LDIR                  
  750F  62             LD H,D                
  7510  6b             LD L,E                
  7511  13             INC DE                
  7512  71             LD (HL),C             
  7513  017f00         LD BC,007F            
  7516  edb0           LDIR                  
  7518  fdcb0d4e       BIT 1,(IY+13)         ; appTextSave (appflags)
  751C  2823           JR Z,7541             
  751E  dd7e00         LD A,(IX+0)           
  7521  cde479         CALL 79E4             
  7524  6f             LD L,A                
  7525  2600           LD H,00               
  7527  11f9c0         LD DE,C0F9            ; adresse de _textShadow
  752A  19             ADD HL,DE             
  752B  5d             LD E,L                
  752C  54             LD D,H                
  752D  011500         LD BC,0015            
  7530  09             ADD HL,BC             
  7531  cd5b76         CALL 765B             
  7534  edb0           LDIR                  
  7536  0615           LD B,15               
  7538  3e20           LD A,20               
L01_753A:      ; vient de 01:753C
  753A  12             LD (DE),A             
  753B  13             INC DE                
  753C  10fc           DJNZ 753A             
  753E  1801           JR 7541               

L01_7540:      ; vient de 01:74EB, 01:74F1
  7540  77             LD (HL),A             
L01_7541:      ; vient de 01:751C, 01:753E
  7541  c31c72         JP 721C               

L01_7544:      ; recule le curseur à la fin de la ligne précédente ; vient de 00:3C98, 01:40D4, 01:726E, 01:72BD
  7544  f5             PUSH AF               
  7545  d5             PUSH DE               
  7546  e5             PUSH HL               
  7547  3e14           LD A,14               
  7549  3210c0         LD (C010),A           ; _curCol
  754C  110fc0         LD DE,C00F            ; adresse de _curRow
  754F  1a             LD A,(DE)             
  7550  3d             DEC A                 
  7551  213dd1         LD HL,D13D            
  7554  be             CP (HL)               
  7555  f26375         JP P,7563             
  7558  fdcb0d56       BIT 2,(IY+13)         ; appAutoScroll (appflags)
  755C  2805           JR Z,7563             
  755E  cdee75         CALL 75EE             
  7561  1801           JR 7564               

L01_7563:      ; vient de 01:7555, 01:755C
  7563  12             LD (DE),A             
L01_7564:      ; vient de 01:7561
  7564  e1             POP HL                
  7565  d1             POP DE                
  7566  f1             POP AF                
  7567  c9             RET                   

L01_7568:      ; curseur une ligne plus bas, sans dépasser la dernière ligne (D13Eh) ; vient de 00:3C92, 01:40AA
  7568  3a0fc0         LD A,(C00F)           ; _curRow
  756B  3c             INC A                 
  756C  213ed1         LD HL,D13E            
  756F  be             CP (HL)               
  7570  3004           JR NC,7576            
  7572  320fc0         LD (C00F),A           ; _curRow
  7575  c9             RET                   

L01_7576:      ; vient de 00:3AC4, 01:7570, 01:75D8
  7576  f5             PUSH AF               
  7577  c5             PUSH BC               
  7578  d5             PUSH DE               
  7579  e5             PUSH HL               
  757A  dde5           PUSH IX               
  757C  dd213dd1       LD IX,D13D            
  7580  dd6600         LD H,(IX+0)           
  7583  2e00           LD L,00               
  7585  cb3c           SRL H                 
  7587  cb1d           RR L                  
  7589  1100fc         LD DE,FC00            
  758C  19             ADD HL,DE             
  758D  5d             LD E,L                
  758E  54             LD D,H                
  758F  018000         LD BC,0080            
  7592  09             ADD HL,BC             
  7593  cd4c76         CALL 764C             
  7596  edb0           LDIR                  
  7598  6b             LD L,E                
  7599  62             LD H,D                
  759A  13             INC DE                
  759B  71             LD (HL),C             
  759C  017f00         LD BC,007F            
  759F  edb0           LDIR                  
  75A1  fdcb0d4e       BIT 1,(IY+13)         ; appTextSave (appflags)
  75A5  ca1c72         JP Z,721C             
  75A8  dd7e00         LD A,(IX+0)           
  75AB  cde479         CALL 79E4             
  75AE  6f             LD L,A                
  75AF  2600           LD H,00               
  75B1  11f9c0         LD DE,C0F9            ; adresse de _textShadow
  75B4  19             ADD HL,DE             
  75B5  5d             LD E,L                
  75B6  54             LD D,H                
  75B7  011500         LD BC,0015            
  75BA  09             ADD HL,BC             
  75BB  cd5b76         CALL 765B             
  75BE  edb0           LDIR                  
  75C0  0615           LD B,15               
  75C2  3e20           LD A,20               
L01_75C4:      ; vient de 01:75C6
  75C4  12             LD (DE),A             
  75C5  13             INC DE                
  75C6  10fc           DJNZ 75C4             
  75C8  c31c72         JP 721C               

L01_75CB:      ; vient de 00:3ACA, 00:3CB0, 01:424A
  75CB  3a0fc0         LD A,(C00F)           ; _curRow
  75CE  80             ADD A,B               
  75CF  d607           SUB 07                
  75D1  fe01           CP 01                 
  75D3  f8             RET M                 
  75D4  47             LD B,A                
  75D5  210fc0         LD HL,C00F            ; adresse de _curRow
L01_75D8:      ; vient de 01:75DC
  75D8  cd7675         CALL 7576             
  75DB  35             DEC (HL)              
  75DC  10fa           DJNZ 75D8             
  75DE  c9             RET                   

L01_75DF:      ; curseur une ligne plus haut, sans dépasser la première (D13Dh) ; vient de 00:3C8C, 01:4091
  75DF  3a0fc0         LD A,(C00F)           ; _curRow
  75E2  3d             DEC A                 
  75E3  213dd1         LD HL,D13D            
  75E6  be             CP (HL)               
  75E7  faee75         JP M,75EE             
  75EA  320fc0         LD (C00F),A           ; _curRow
  75ED  c9             RET                   

L01_75EE:      ; vient de 00:3AD0, 01:755E, 01:75E7
  75EE  f5             PUSH AF               
  75EF  c5             PUSH BC               
  75F0  d5             PUSH DE               
  75F1  e5             PUSH HL               
  75F2  dde5           PUSH IX               
  75F4  cdba78         CALL 78BA             ; _runindicoff
  75F7  fdcb05d6       SET 2,(IY+5)          ; textScrolled (textflags)
  75FB  dd213dd1       LD IX,D13D            
  75FF  dd6601         LD H,(IX+1)           
  7602  2e00           LD L,00               
  7604  cb3c           SRL H                 
  7606  cb1d           RR L                  
  7608  11fffb         LD DE,FBFF            
  760B  19             ADD HL,DE             
  760C  5d             LD E,L                
  760D  54             LD D,H                
  760E  0180ff         LD BC,FF80            
  7611  09             ADD HL,BC             
  7612  cd4c76         CALL 764C             
  7615  edb8           LDDR                  
  7617  6b             LD L,E                
  7618  62             LD H,D                
  7619  1b             DEC DE                
  761A  71             LD (HL),C             
  761B  017f00         LD BC,007F            
  761E  edb8           LDDR                  
  7620  cda278         CALL 78A2             ; _runindicon
  7623  fdcb0d4e       BIT 1,(IY+13)         ; appTextSave (appflags)
  7627  2820           JR Z,7649             
  7629  dd7e01         LD A,(IX+1)           
  762C  cde479         CALL 79E4             
  762F  6f             LD L,A                
  7630  2600           LD H,00               
  7632  11f8c0         LD DE,C0F8            
  7635  19             ADD HL,DE             
  7636  5d             LD E,L                
  7637  54             LD D,H                
  7638  01ebff         LD BC,FFEB            
  763B  09             ADD HL,BC             
  763C  cd5b76         CALL 765B             
  763F  edb8           LDDR                  
  7641  0615           LD B,15               
  7643  3e20           LD A,20               
L01_7645:      ; vient de 01:7647
  7645  12             LD (DE),A             
  7646  1b             DEC DE                
  7647  10fc           DJNZ 7645             
L01_7649:      ; vient de 01:7627
  7649  c31c72         JP 721C               

L01_764C:      ; vient de 01:750A, 01:7593, 01:7612
  764C  dd7e01         LD A,(IX+1)           
  764F  dd9600         SUB (IX+0)            
  7652  3d             DEC A                 
  7653  47             LD B,A                
  7654  0e00           LD C,00               
  7656  cb38           SRL B                 
  7658  cb19           RR C                  
  765A  c9             RET                   

L01_765B:      ; vient de 01:7531, 01:75BB, 01:763C
  765B  dd7e01         LD A,(IX+1)           
  765E  dd9600         SUB (IX+0)            
  7661  3d             DEC A                 
  7662  cde479         CALL 79E4             
  7665  4f             LD C,A                
  7666  0600           LD B,00               
  7668  c9             RET                   

_clrLCD:      ; vient de 00:3DCA, 01:768D
  7669  f5             PUSH AF               
  766A  cd8076         CALL 7680             
  766D  01ff03         LD BC,03FF            
  7670  1101fc         LD DE,FC01            
  7673  2100fc         LD HL,FC00            
  7676  3600           LD (HL),00            
  7678  edb0           LDIR                  
  767A  f1             POP AF                
  767B  e1             POP HL                
  767C  b6             OR (HL)               
  767D  77             LD (HL),A             
  767E  f1             POP AF                
  767F  c9             RET                   

L01_7680:      ; vient de 01:766A, 01:76A6
  7680  d1             POP DE                
  7681  21f7c3         LD HL,C3F7            
  7684  e5             PUSH HL               
  7685  7e             LD A,(HL)             
  7686  e601           AND 01                
  7688  f5             PUSH AF               
  7689  cb86           RES 0,(HL)            
  768B  eb             EX DE,HL              
  768C  e9             JP (HL)               

_clrScrn:      ; vient de 00:3DEE, 01:6844, 01:685B
  768D  cd6976         CALL 7669             ; _clrLCD
  7690  fdcb0d4e       BIT 1,(IY+13)         ; appTextSave (appflags)
  7694  c8             RET Z                 
  7695  01a700         LD BC,00A7            
  7698  11fac0         LD DE,C0FA            
  769B  21f9c0         LD HL,C0F9            ; adresse de _textShadow
  769E  3620           LD (HL),20            
  76A0  edb0           LDIR                  
  76A2  c9             RET                   

L01_76A3:      ; efface la zone de texte de l'écran et sa copie en mémoire, curseur en haut ; vient de 00:3C80, 01:4011
  76A3  cd3677         CALL 7736             
  76A6  cd8076         CALL 7680             
  76A9  3a3dd1         LD A,(D13D)           
  76AC  67             LD H,A                
  76AD  2e00           LD L,00               
  76AF  cb3c           SRL H                 
  76B1  cb1d           RR L                  
  76B3  1100fc         LD DE,FC00            
  76B6  19             ADD HL,DE             
  76B7  5d             LD E,L                
  76B8  54             LD D,H                
  76B9  13             INC DE                
  76BA  3a3dd1         LD A,(D13D)           
  76BD  47             LD B,A                
  76BE  3a3ed1         LD A,(D13E)           
  76C1  90             SUB B                 
  76C2  47             LD B,A                
  76C3  0e00           LD C,00               
  76C5  cb38           SRL B                 
  76C7  cb19           RR C                  
  76C9  0b             DEC BC                
  76CA  3600           LD (HL),00            
  76CC  edb0           LDIR                  
  76CE  47             LD B,A                
  76CF  f1             POP AF                
  76D0  e1             POP HL                
  76D1  b6             OR (HL)               
  76D2  77             LD (HL),A             
  76D3  fdcb0d4e       BIT 1,(IY+13)         ; appTextSave (appflags)
  76D7  c8             RET Z                 
  76D8  78             LD A,B                
  76D9  cde479         CALL 79E4             
  76DC  3d             DEC A                 
  76DD  4f             LD C,A                
  76DE  3a3dd1         LD A,(D13D)           
  76E1  cde479         CALL 79E4             
  76E4  6f             LD L,A                
  76E5  2600           LD H,00               
  76E7  44             LD B,H                
  76E8  11f9c0         LD DE,C0F9            ; adresse de _textShadow
  76EB  19             ADD HL,DE             
  76EC  5d             LD E,L                
  76ED  54             LD D,H                
  76EE  13             INC DE                
  76EF  3620           LD (HL),20            
  76F1  edb0           LDIR                  
  76F3  c9             RET                   

L01_76F4:      ; remplit d'espaces la fin de la ligne de texte ; 6 références
  76F4  f5             PUSH AF               
  76F5  c5             PUSH BC               
  76F6  d5             PUSH DE               
  76F7  e5             PUSH HL               
  76F8  3a10c0         LD A,(C010)           ; _curCol
  76FB  f5             PUSH AF               
  76FC  d615           SUB 15                
  76FE  3010           JR NC,7710            
  7700  ed44           NEG                   
  7702  47             LD B,A                
  7703  3e20           LD A,20               
  7705  05             DEC B                 
  7706  2805           JR Z,770D             
L01_7708:      ; vient de 01:770B
  7708  cd3672         CALL 7236             ; _putc
  770B  10fb           DJNZ 7708             
L01_770D:      ; vient de 01:7706
  770D  cd6471         CALL 7164             ; _putmap
L01_7710:      ; vient de 01:76FE
  7710  f1             POP AF                
  7711  3210c0         LD (C010),A           ; _curCol
  7714  c31e72         JP 721E               

L01_7717:      ; vient de 00:3AD6, 00:3CC2, 01:42A3
  7717  f5             PUSH AF               
  7718  e5             PUSH HL               
  7719  2a0fc0         LD HL,(C00F)          ; _curRow
  771C  e5             PUSH HL               
  771D  7d             LD A,L                
  771E  213ed1         LD HL,D13E            
  7721  96             SUB (HL)              
  7722  280b           JR Z,772F             
L01_7724:      ; vient de 01:772D
  7724  cdf476         CALL 76F4             
  7727  3c             INC A                 
  7728  2805           JR Z,772F             
  772A  cdd574         CALL 74D5             ; _newline
  772D  18f5           JR 7724               

L01_772F:      ; vient de 01:7722, 01:7728
  772F  e1             POP HL                
  7730  220fc0         LD (C00F),HL          ; _curRow
  7733  e1             POP HL                
  7734  f1             POP AF                
  7735  c9             RET                   

L01_7736:      ; vient de 00:3CBC, 01:428C, 01:4336, 01:76A3
  7736  e5             PUSH HL               
  7737  2a3dd1         LD HL,(D13D)          
  773A  2600           LD H,00               
  773C  220fc0         LD (C00F),HL          ; _curRow
  773F  e1             POP HL                
  7740  c9             RET                   

L01_7741:      ; rend dans HL l'adresse, dans _textShadow, de la case du curseur ; vient de 00:3C50, 01:4554, 01:7174, 01:795C, 01:7973
  7741  f5             PUSH AF               
  7742  c5             PUSH BC               
  7743  d5             PUSH DE               
  7744  2a0fc0         LD HL,(C00F)          ; _curRow
  7747  7d             LD A,L                
  7748  cde479         CALL 79E4             
  774B  84             ADD A,H               
  774C  6f             LD L,A                
  774D  2600           LD H,00               
  774F  11f9c0         LD DE,C0F9            ; adresse de _textShadow
  7752  19             ADD HL,DE             
  7753  d1             POP DE                
  7754  c1             POP BC                
  7755  f1             POP AF                
  7756  c9             RET                   

L01_7757:      ; vient de 00:3ADC
  7757  fdcb1dc6       SET 0,(IY+29)         
  775B  1804           JR 7761               

_vputmap:      ; vient de 00:3AE2, 01:788D, 01:789B
  775D  fdcb1d86       RES 0,(IY+29)         
L01_7761:      ; vient de 01:775B
  7761  c5             PUSH BC               
  7762  e5             PUSH HL               
  7763  cd883a         CALL 3A88             
  7766  e5             PUSH HL               
  7767  dde1           POP IX                
  7769  dd5e00         LD E,(IX+0)           
  776C  1600           LD D,00               
  776E  216978         LD HL,7869            
  7771  19             ADD HL,DE             
  7772  56             LD D,(HL)             
  7773  d5             PUSH DE               
  7774  2a7cc3         LD HL,(C37C)          ; _penCol
  7777  7d             LD A,L                
  7778  83             ADD A,E               
  7779  0e80           LD C,80               
  777B  fdcb1b5e       BIT 3,(IY+27)         
  777F  280e           JR Z,778F             
  7781  47             LD B,A                
  7782  3ab4c1         LD A,(C1B4)           
  7785  fe0e           CP 0E                 
  7787  78             LD A,B                
  7788  2005           JR NZ,778F            
  778A  3a82d0         LD A,(D082)           
  778D  4f             LD C,A                
  778E  78             LD A,B                
L01_778F:      ; vient de 01:777F, 01:7788
  778F  b9             CP C                  
  7790  3002           JR NC,7794            
  7792  1804           JR 7798               

L01_7794:      ; vient de 01:7790
  7794  d1             POP DE                
  7795  c36678         JP 7866               

L01_7798:      ; vient de 01:7792
  7798  327cc3         LD (C37C),A           ; _penCol
  779B  cb25           SLA L                 
  779D  cb3c           SRL H                 
  779F  cb1d           RR L                  
  77A1  7d             LD A,L                
  77A2  e607           AND 07                
  77A4  4f             LD C,A                
  77A5  cb3c           SRL H                 
  77A7  cb1d           RR L                  
  77A9  cb3c           SRL H                 
  77AB  cb1d           RR L                  
  77AD  cb3c           SRL H                 
  77AF  cb1d           RR L                  
  77B1  11fac9         LD DE,C9FA            ; adresse de _plotSScreen
  77B4  fdcb1876       BIT 6,(IY+24)         ; textwrite (new_grf_flgs)
  77B8  2003           JR NZ,77BD            
  77BA  1100fc         LD DE,FC00            
L01_77BD:      ; vient de 01:77B8
  77BD  19             ADD HL,DE             
  77BE  d1             POP DE                
  77BF  0606           LD B,06               
  77C1  fdcb054e       BIT 1,(IY+5)          ; textEraseBelow (textflags)
  77C5  2801           JR Z,77C8             
  77C7  04             INC B                 
L01_77C8:      ; vient de 01:77C5
  77C8  fdcb1d46       BIT 0,(IY+29)         
  77CC  281c           JR Z,77EA             
  77CE  3a3ed1         LD A,(D13E)           
  77D1  fe08           CP 08                 
  77D3  2815           JR Z,77EA             
  77D5  e5             PUSH HL               
  77D6  fe07           CP 07                 
  77D8  3e38           LD A,38               
  77DA  2802           JR Z,77DE             
  77DC  3e30           LD A,30               
L01_77DE:      ; vient de 01:77DA
  77DE  217dc3         LD HL,C37D            ; adresse de _penRow
  77E1  96             SUB (HL)              
  77E2  3001           JR NC,77E5            
  77E4  af             XOR A                 
L01_77E5:      ; vient de 01:77E2
  77E5  b8             CP B                  
  77E6  3001           JR NC,77E9            
  77E8  47             LD B,A                
L01_77E9:      ; vient de 01:77E6
  77E9  e1             POP HL                
L01_77EA:      ; vient de 01:77CC, 01:77D3
  77EA  3e08           LD A,08               
  77EC  91             SUB C                 
  77ED  dd9600         SUB (IX+0)            
  77F0  dd23           INC IX                
  77F2  fa2a78         JP M,782A             
  77F5  4f             LD C,A                
  77F6  0c             INC C                 
L01_77F7:      ; vient de 01:7824
  77F7  c5             PUSH BC               
  77F8  78             LD A,B                
  77F9  41             LD B,C                
  77FA  b7             OR A                  
  77FB  2003           JR NZ,7800            
L01_77FD:      ; vient de 01:7831
  77FD  c1             POP BC                
  77FE  1826           JR 7826               

L01_7800:      ; vient de 01:77FB
  7800  fe01           CP 01                 
  7802  200a           JR NZ,780E            
  7804  fdcb054e       BIT 1,(IY+5)          ; textEraseBelow (textflags)
  7808  2804           JR Z,780E             
  780A  dd216978       LD IX,7869            
L01_780E:      ; vient de 01:7802, 01:7808
  780E  7e             LD A,(HL)             
  780F  1801           JR 7812               

L01_7811:      ; vient de 01:7812
  7811  0f             RRCA                  
L01_7812:      ; vient de 01:780F
  7812  10fd           DJNZ 7811             
  7814  cd7078         CALL 7870             
  7817  1801           JR 781A               

L01_7819:      ; vient de 01:781A
  7819  07             RLCA                  
L01_781A:      ; vient de 01:7817
  781A  10fd           DJNZ 7819             
  781C  77             LD (HL),A             
  781D  d5             PUSH DE               
  781E  111000         LD DE,0010            
  7821  19             ADD HL,DE             
  7822  d1             POP DE                
  7823  c1             POP BC                
  7824  10d1           DJNZ 77F7             
L01_7826:      ; vient de 01:77FE
  7826  e1             POP HL                
  7827  c1             POP BC                
  7828  af             XOR A                 
  7829  c9             RET                   

L01_782A:      ; vient de 01:77F2
  782A  ed44           NEG                   
  782C  4f             LD C,A                
L01_782D:      ; vient de 01:7863
  782D  c5             PUSH BC               
  782E  78             LD A,B                
  782F  41             LD B,C                
  7830  b7             OR A                  
  7831  28ca           JR Z,77FD             
  7833  fe01           CP 01                 
  7835  200a           JR NZ,7841            
  7837  fdcb054e       BIT 1,(IY+5)          ; textEraseBelow (textflags)
  783B  2804           JR Z,7841             
  783D  dd216978       LD IX,7869            
L01_7841:      ; vient de 01:7835, 01:783B
  7841  7e             LD A,(HL)             
  7842  23             INC HL                
  7843  5e             LD E,(HL)             
L01_7844:      ; vient de 01:784A
  7844  cb23           SLA E                 
  7846  17             RLA                   
  7847  3001           JR NC,784A            
  7849  1c             INC E                 
L01_784A:      ; vient de 01:7847
  784A  10f8           DJNZ 7844             
  784C  cd7078         CALL 7870             
L01_784F:      ; vient de 01:7857
  784F  cb3f           SRL A                 
  7851  cb1b           RR E                  
L01_7853:
  7853  3002           JR NC,7857            
  7855  c680           ADD A,80              
L01_7857:      ; vient de 01:7853
  7857  10f6           DJNZ 784F             
  7859  73             LD (HL),E             
  785A  2b             DEC HL                
  785B  77             LD (HL),A             
  785C  d5             PUSH DE               
  785D  111000         LD DE,0010            
  7860  19             ADD HL,DE             
  7861  d1             POP DE                
  7862  c1             POP BC                
  7863  10c8           DJNZ 782D             
  7865  af             XOR A                 
L01_7866:      ; vient de 01:7795
  7866  e1             POP HL                
  7867  c1             POP BC                
  7868  c9             RET                   

  7869  db 00h,FEh,FCh,F8h,F0h,E0h,C0h

L01_7870:      ; vient de 01:7814, 01:784C
  7870  fdcb055e       BIT 3,(IY+5)          ; textInverse (textflags)
  7874  2807           JR Z,787D             
  7876  47             LD B,A                
  7877  3eff           LD A,FF               
  7879  aa             XOR D                 
  787A  b0             OR B                  
  787B  1801           JR 787E               

L01_787D:      ; vient de 01:7874
  787D  a2             AND D                 
L01_787E:      ; vient de 01:787B
  787E  ddae00         XOR (IX+0)            
  7881  dd23           INC IX                
  7883  41             LD B,C                
  7884  c9             RET                   

_vputs:      ; vient de 00:3AE8
  7885  d5             PUSH DE               
  7886  dde5           PUSH IX               
L01_7888:      ; vient de 01:7890
  7888  7e             LD A,(HL)             
  7889  23             INC HL                
  788A  b7             OR A                  
  788B  2805           JR Z,7892             
  788D  cd5d77         CALL 775D             ; _vputmap
  7890  18f6           JR 7888               

L01_7892:      ; vient de 01:788B, 01:78A0
  7892  dde1           POP IX                
  7894  d1             POP DE                
  7895  c9             RET                   

_vputsn:      ; vient de 00:3BA8, 01:4A8D
  7896  d5             PUSH DE               
  7897  dde5           PUSH IX               
L01_7899:      ; vient de 01:789E
  7899  7e             LD A,(HL)             
  789A  23             INC HL                
  789B  cd5d77         CALL 775D             ; _vputmap
  789E  10f9           DJNZ 7899             
  78A0  18f0           JR 7892               

_runindicon:      ; vient de 00:3E60, 01:7620
  78A2  f5             PUSH AF               
  78A3  c5             PUSH BC               
  78A4  d5             PUSH DE               
  78A5  e5             PUSH HL               
  78A6  3ef0           LD A,F0               
  78A8  3288c0         LD (C088),A           
  78AB  3e01           LD A,01               
  78AD  3287c0         LD (C087),A           
  78B0  cd2a01         CALL 012A             
  78B3  fdcb12c6       SET 0,(IY+18)         ; indicRun (indicflags/shiftflags)
  78B7  c31e72         JP 721E               

_runindicoff:      ; vient de 00:3E36, 01:75F4
  78BA  c5             PUSH BC               
  78BB  d5             PUSH DE               
  78BC  e5             PUSH HL               
  78BD  fdcb1286       RES 0,(IY+18)         ; indicRun (indicflags/shiftflags)
  78C1  210ffc         LD HL,FC0F            
  78C4  111000         LD DE,0010            
L01_78C7:      ; partie de l'écran catalogue des commandes (CATALOG) (contexte 01:402Bh)
  78C7  0609           LD B,09               
L01_78C9:      ; vient de 01:78CC
  78C9  cb86           RES 0,(HL)            
  78CB  19             ADD HL,DE             
  78CC  10fb           DJNZ 78C9             
  78CE  e1             POP HL                
  78CF  d1             POP DE                
  78D0  c1             POP BC                
  78D1  c9             RET                   

L01_78D2:      ; vient de 00:3AEE
  78D2  cde778         CALL 78E7             
  78D5  11abcf         LD DE,CFAB            ; adresse de _cmdShadow
  78D8  21f9c0         LD HL,C0F9            ; adresse de _textShadow
  78DB  01a800         LD BC,00A8            
  78DE  edb0           LDIR                  
  78E0  2a0fc0         LD HL,(C00F)          ; _curRow
  78E3  2253d0         LD (D053),HL          
  78E6  c9             RET                   

L01_78E7:      ; vient de 00:3AF4, 00:3AFA, 01:78D2
  78E7  2a0fc0         LD HL,(C00F)          ; _curRow
  78EA  22a1c1         LD (C1A1),HL          
  78ED  3a3dd1         LD A,(D13D)           
  78F0  32a3c1         LD (C1A3),A           
  78F3  3af7c3         LD A,(C3F7)           
  78F6  32a4c1         LD (C1A4),A           
  78F9  3aeac3         LD A,(C3EA)           
  78FC  e610           AND 10                
  78FE  32a5c1         LD (C1A5),A           
  7901  c9             RET                   

L01_7902:      ; vient de 00:3B00, 00:3B06
  7902  3aa3c1         LD A,(C1A3)           
  7905  323dd1         LD (D13D),A           
  7908  3e08           LD A,08               
  790A  210fc2         LD HL,C20F            
  790D  96             SUB (HL)              
  790E  fe06           CP 06                 
L01_7910:
  7910  3002           JR NC,7914            
  7912  3e06           LD A,06               
L01_7914:      ; vient de 01:7910
  7914  323ed1         LD (D13E),A           
  7917  210000         LD HL,0000            
  791A  220fc0         LD (C00F),HL          ; _curRow
  791D  21f9c0         LD HL,C0F9            ; adresse de _textShadow
  7920  cde479         CALL 79E4             
  7923  47             LD B,A                
  7924  05             DEC B                 
L01_7925:      ; vient de 01:792A, 01:7961
  7925  7e             LD A,(HL)             
  7926  23             INC HL                
  7927  cd3672         CALL 7236             ; _putc
  792A  10f9           DJNZ 7925             
  792C  7e             LD A,(HL)             
  792D  cd6471         CALL 7164             ; _putmap
L01_7930:      ; vient de 01:7952
  7930  2aa1c1         LD HL,(C1A1)          
  7933  220fc0         LD (C00F),HL          ; _curRow
  7936  3aa4c1         LD A,(C1A4)           
  7939  32f7c3         LD (C3F7),A           
  793C  3aa5c1         LD A,(C1A5)           
  793F  e6ef           AND EF                
  7941  21eac3         LD HL,C3EA            
  7944  b6             OR (HL)               
  7945  77             LD (HL),A             
  7946  c9             RET                   

L01_7947:      ; vient de 00:3B0C
  7947  3aa3c1         LD A,(C1A3)           
  794A  323dd1         LD (D13D),A           
  794D  3e08           LD A,08               
  794F  323ed1         LD (D13E),A           
  7952  18dc           JR 7930               

L01_7954:      ; vient de 00:3BA2, 01:464A, 01:4651
  7954  2aa1c1         LD HL,(C1A1)          
  7957  2600           LD H,00               
  7959  220fc0         LD (C00F),HL          ; _curRow
  795C  cd4177         CALL 7741             
  795F  0614           LD B,14               
  7961  18c2           JR 7925               

L01_7963:      ; vient de 00:3B12
  7963  3a0fc0         LD A,(C00F)           ; _curRow
  7966  fe06           CP 06                 
  7968  d8             RET C                 
  7969  2a0fc0         LD HL,(C00F)          ; _curRow
  796C  e5             PUSH HL               
  796D  97             SUB A                 
  796E  3210c0         LD (C010),A           ; _curCol
  7971  0614           LD B,14               
  7973  cd4177         CALL 7741             
L01_7976:      ; vient de 01:797B, 01:7990
  7976  7e             LD A,(HL)             
  7977  23             INC HL                
  7978  cd3672         CALL 7236             ; _putc
  797B  10f9           DJNZ 7976             
  797D  7e             LD A,(HL)             
  797E  cd6471         CALL 7164             ; _putmap
  7981  e1             POP HL                
  7982  220fc0         LD (C00F),HL          ; _curRow
  7985  c9             RET                   

  7986  2a0fc0         LD HL,(C00F)          ; _curRow
  7989  e5             PUSH HL               
  798A  97             SUB A                 
  798B  3210c0         LD (C010),A           ; _curCol
  798E  0614           LD B,14               
  7990  18e4           JR 7976               

L01_7992:      ; vient de 00:3B18
  7992  fdcb124e       BIT 1,(IY+18)         ; indicflags/shiftflags
  7996  c0             RET NZ                
  7997  f5             PUSH AF               
  7998  c5             PUSH BC               
  7999  d5             PUSH DE               
  799A  e5             PUSH HL               
  799B  dde5           PUSH IX               
  799D  fdcb12ce       SET 1,(IY+18)         ; indicflags/shiftflags
  79A1  210ffc         LD HL,FC0F            
  79A4  0608           LD B,08               
  79A6  111000         LD DE,0010            
  79A9  dd217fc0       LD IX,C07F            
L01_79AD:      ; vient de 01:79B4
  79AD  7e             LD A,(HL)             
  79AE  19             ADD HL,DE             
  79AF  dd7700         LD (IX+0),A           
  79B2  dd23           INC IX                
  79B4  10f7           DJNZ 79AD             
  79B6  c31c72         JP 721C               

L01_79B9:      ; vient de 00:3E54
  79B9  fdcb124e       BIT 1,(IY+18)         ; indicflags/shiftflags
  79BD  c8             RET Z                 
  79BE  f5             PUSH AF               
  79BF  c5             PUSH BC               
  79C0  d5             PUSH DE               
  79C1  e5             PUSH HL               
  79C2  dde5           PUSH IX               
  79C4  210ffc         LD HL,FC0F            
L01_79C7:      ; utilisée seulement par `_getkey`
  79C7  0608           LD B,08               
  79C9  111000         LD DE,0010            
  79CC  dd217fc0       LD IX,C07F            
L01_79D0:      ; vient de 01:79D7
  79D0  dd7e00         LD A,(IX+0)           
  79D3  dd23           INC IX                
  79D5  77             LD (HL),A             
  79D6  19             ADD HL,DE             
  79D7  10f7           DJNZ 79D0             
  79D9  fdcb128e       RES 1,(IY+18)         ; indicflags/shiftflags
  79DD  fdcb1e9e       RES 3,(IY+30)         
  79E1  c31c72         JP 721C               

L01_79E4:      ; 8 références
  79E4  47             LD B,A                
  79E5  87             ADD A,A               
  79E6  87             ADD A,A               
  79E7  80             ADD A,B               
  79E8  87             ADD A,A               
  79E9  87             ADD A,A               
  79EA  80             ADD A,B               
  79EB  c9             RET                   

L01_79EC:      ; vient de 00:3E78
  79EC  5f             LD E,A                
  79ED  1d             DEC E                 
  79EE  79             LD A,C                
  79EF  168a           LD D,8A               
  79F1  fe41           CP 41                 
  79F3  2836           JR Z,7A2B             
  79F5  168e           LD D,8E               
  79F7  fe61           CP 61                 
  79F9  2830           JR Z,7A2B             
  79FB  1692           LD D,92               
  79FD  fe45           CP 45                 
  79FF  282a           JR Z,7A2B             
  7A01  1696           LD D,96               
  7A03  fe65           CP 65                 
  7A05  2824           JR Z,7A2B             
  7A07  169a           LD D,9A               
  7A09  fe49           CP 49                 
  7A0B  281e           JR Z,7A2B             
  7A0D  169e           LD D,9E               
  7A0F  fe69           CP 69                 
  7A11  2818           JR Z,7A2B             
  7A13  16a2           LD D,A2               
  7A15  fe4f           CP 4F                 
  7A17  2812           JR Z,7A2B             
  7A19  16a6           LD D,A6               
  7A1B  fe6f           CP 6F                 
  7A1D  280c           JR Z,7A2B             
  7A1F  16aa           LD D,AA               
  7A21  fe55           CP 55                 
  7A23  2806           JR Z,7A2B             
  7A25  16ae           LD D,AE               
  7A27  fe75           CP 75                 
  7A29  2003           JR NZ,7A2E            
L01_7A2B:      ; 9 références
  7A2B  7a             LD A,D                
  7A2C  83             ADD A,E               
  7A2D  4f             LD C,A                
L01_7A2E:      ; vient de 01:7A29
  7A2E  97             SUB A                 
  7A2F  32a6c1         LD (C1A6),A           
  7A32  c9             RET                   

  7A33  ds 1229, FFh            ; remplissage

L01_7F00:      ; vient de 01:6A93
  7F00  fe46           CP 46                 
  7F02  200a           JR NZ,7F0E            
  7F04  216374         LD HL,7463            
  7F07  22d8c1         LD (C1D8),HL          
  7F0A  cd4b18         CALL 184B             
  7F0D  c9             RET                   

L01_7F0E:      ; vient de 01:7F02
  7F0E  fe53           CP 53                 
  7F10  c0             RET NZ                
  7F11  c3966a         JP 6A96               

  7F14  ds 236, FFh            ; remplissage

