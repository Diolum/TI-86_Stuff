; TI-86, ROM prototype 1.6 avec chargeur flash : page 0B (fichier 2C000 a 2FFFF)
; adresses CPU : 4000h à 7FFFh quand le port 5 vaut 0Bh
; code atteint par le parcours, code non atteint (marqué), et données typées : chaque octet de la page est classé

  4000  db 3Ah,3Eh,D1h,21h,77h,C1h,FEh,07h,28h,03h,21h,62h,C1h,11h,00h,40h
  4010  db 01h,15h,00h,EDh,B0h,C9h

L0B_4016:      ; vient de 0B:4380, 0B:4655
  4016  cdfa37         CALL 37FA             
  4019  cd7e10         CALL 107E             ; _OP1TOOP4
  401C  d7             RST 10                
  401D  2283d2         LD (D283),HL          
  4020  cda832         CALL 32A8             
  4023  cd3c52         CALL 523C             
  4026  c9             RET                   

L0B_4027:      ; vient de 0B:454B
  4027  cde24f         CALL 4FE2             
  402A  181c           JR 4048               

L0B_402C:      ; vient de 0B:4387, 0B:4839, 0B:4856, 0B:48F8
  402C  cde84f         CALL 4FE8             
  402F  1817           JR 4048               

L0B_4031:      ; installe le contexte 0B:41E6h : éditeur de listes (LIST EDIT, STAT EDIT) ; vient de 00:3F20, 0B:50D4
  4031  3a7fd0         LD A,(D07F)           
L0B_4034:      ; vient de 0B:4046
  4034  3d             DEC A                 
  4035  2811           JR Z,4048             
  4037  f5             PUSH AF               
  4038  cd814c         CALL 4C81             
  403B  d7             RST 10                
  403C  3807           JR C,4045             
  403E  e61e           AND 1E                
  4040  fe04           CP 04                 
  4042  c47442         CALL NZ,4274          
L0B_4045:      ; vient de 0B:403C
  4045  f1             POP AF                
  4046  18ec           JR 4034               

L0B_4048:      ; vient de 0B:402A, 0B:402F, 0B:4035
  4048  fdcb1b9e       RES 3,(IY+27)         
  404C  fdcb01a6       RES 4,(IY+1)          
  4050  cd963e         CALL 3E96             
  4053  2ab1c1         LD HL,(C1B1)          
  4056  e5             PUSH HL               
  4057  3ab3c1         LD A,(C1B3)           
  405A  f5             PUSH AF               
  405B  217a54         LD HL,547A            
  405E  3e0b           LD A,0B               
  4060  22b1c1         LD (C1B1),HL          
  4063  32b3c1         LD (C1B3),A           
  4066  3e7d           LD A,7D               
  4068  cdf63b         CALL 3BF6             
  406B  f1             POP AF                
  406C  32b3c1         LD (C1B3),A           
  406F  e1             POP HL                
  4070  22b1c1         LD (C1B1),HL          
  4073  cd3c52         CALL 523C             
  4076  21e641         LD HL,41E6            
  4079  cdd107         CALL 07D1             
  407C  af             XOR A                 
  407D  323dd1         LD (D13D),A           
  4080  3a80d0         LD A,(D080)           
  4083  2181d0         LD HL,D081            
  4086  86             ADD A,(HL)            
  4087  3c             INC A                 
  4088  3265d0         LD (D065),A           
  408B  210100         LD HL,0001            
  408E  2267d0         LD (D067),HL          
  4091  3a81d0         LD A,(D081)           
  4094  3c             INC A                 
  4095  6f             LD L,A                
  4096  2601           LD H,01               
  4098  227bd0         LD (D07B),HL          
  409B  3e06           LD A,06               
  409D  326fd0         LD (D06F),A           
  40A0  cdd140         CALL 40D1             
  40A3  3aefc3         LD A,(C3EF)           
  40A6  32f0c3         LD (C3F0),A           
  40A9  af             XOR A                 
  40AA  3274d0         LD (D074),A           
  40AD  fdcb178e       RES 1,(IY+23)         
  40B1  cd0e41         CALL 410E             
  40B4  cd7d4e         CALL 4E7D             
  40B7  fdcb174e       BIT 1,(IY+23)         
  40BB  2829           JR Z,40E6             
L0B_40BD:      ; vient de 0B:476A
  40BD  3e03           LD A,03               
  40BF  cdef45         CALL 45EF             
  40C2  3e06           LD A,06               
  40C4  cdef45         CALL 45EF             
  40C7  3e06           LD A,06               
  40C9  2aa7c1         LD HL,(C1A7)          
  40CC  fdcb178e       RES 1,(IY+23)         
  40D0  e9             JP (HL)               

L0B_40D1:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:40A0, 0B:4274
  40D1  3a7fd0         LD A,(D07F)           
  40D4  fe14           CP 14                 
  40D6  2009           JR NZ,40E1            
  40D8  3a2ed1         LD A,(D12E)           
  40DB  b7             OR A                  
  40DC  3a7fd0         LD A,(D07F)           
  40DF  2001           JR NZ,40E2            
L0B_40E1:      ; vient de 0B:40D6
  40E1  3d             DEC A                 
L0B_40E2:      ; vient de 0B:40DF
  40E2  326bd0         LD (D06B),A           
  40E5  c9             RET                   

L0B_40E6:      ; vient de 0B:40BB, 0B:40FD
  40E6  fdcb1ed6       SET 2,(IY+30)         
L0B_40EA:      ; vient de 0B:54C2
  40EA  fdcb0c96       RES 2,(IY+12)         ; curAble (curflags)
  40EE  fdcb0c9e       RES 3,(IY+12)         ; curOn (curflags)
  40F2  fdcb0ce6       SET 4,(IY+12)         ; curLock (curflags)
  40F6  c9             RET                   

L0B_40F7:      ; installe le contexte 0B:41E6h : éditeur de listes (LIST EDIT, STAT EDIT) ; vient de 0B:465B, 0B:48C1, 0B:48E4, 0B:50B0
  40F7  21e641         LD HL,41E6            
  40FA  cddc07         CALL 07DC             
  40FD  18e7           JR 40E6               

L0B_40FF:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:41D1
  40FF  cd803c         CALL 3C80             
  4102  cd5e49         CALL 495E             
  4105  3e01           LD A,01               
  4107  323dd1         LD (D13D),A           
  410A  cdda49         CALL 49DA             
  410D  c9             RET                   

L0B_410E:      ; 7 références
  410E  cd803c         CALL 3C80             
  4111  cd5e49         CALL 495E             
  4114  3e01           LD A,01               
  4116  323dd1         LD (D13D),A           
  4119  cdda49         CALL 49DA             
  411C  cd064c         CALL 4C06             
  411F  cd7649         CALL 4976             
  4122  2012           JR NZ,4136            
  4124  af             XOR A                 
  4125  67             LD H,A                
  4126  6f             LD L,A                
  4127  2266d0         LD (D066),HL          
  412A  327cd0         LD (D07C),A           
  412D  211043         LD HL,4310            
  4130  22a7c1         LD (C1A7),HL          
  4133  cd7102         CALL 0271             
L0B_4136:      ; vient de 0B:4122
  4136  cdfb48         CALL 48FB             
L0B_4139:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4770
  4139  cd604c         CALL 4C60             
  413C  cdec4c         CALL 4CEC             
  413F  cd6941         CALL 4169             
  4142  c9             RET                   

  4143  cd5e49         CALL 495E             
  4146  3e01           LD A,01               
  4148  323dd1         LD (D13D),A           
  414B  cdda49         CALL 49DA             
  414E  cd064c         CALL 4C06             
  4151  cd7649         CALL 4976             
  4154  200f           JR NZ,4165            
  4156  af             XOR A                 
  4157  67             LD H,A                
  4158  6f             LD L,A                
  4159  2266d0         LD (D066),HL          
  415C  327cd0         LD (D07C),A           
  415F  211043         LD HL,4310            
  4162  22a7c1         LD (C1A7),HL          
L0B_4165:      ; vient de 0B:4154 ; non atteint par le parcours
  4165  cdfb48         CALL 48FB             
  4168  c9             RET                   

L0B_4169:      ; vient de 00:3B96, 0B:413F, 0B:448D, 0B:5463
  4169  3a65d0         LD A,(D065)           
  416C  fe0a           CP 0A                 
  416E  300c           JR NC,417C            
  4170  06d8           LD B,D8               
  4172  3e77           LD A,77               
  4174  cd9b41         CALL 419B             
  4177  3a65d0         LD A,(D065)           
  417A  181a           JR 4196               

L0B_417C:      ; vient de 0B:416E
  417C  fe14           CP 14                 
  417E  2004           JR NZ,4184            
  4180  3e32           LD A,32               
  4182  1802           JR 4186               

L0B_4184:      ; vient de 0B:417E
  4184  3e31           LD A,31               
L0B_4186:      ; vient de 0B:4182
  4186  47             LD B,A                
  4187  3e77           LD A,77               
  4189  cd9b41         CALL 419B             
  418C  3a65d0         LD A,(D065)           
  418F  d60a           SUB 0A                
  4191  fe0a           CP 0A                 
  4193  2001           JR NZ,4196            
  4195  97             SUB A                 
L0B_4196:      ; vient de 0B:417A, 0B:4193
  4196  c630           ADD A,30              
  4198  47             LD B,A                
  4199  3e7b           LD A,7B               
L0B_419B:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4174, 0B:4189
  419B  327cc3         LD (C37C),A           ; _penCol
  419E  97             SUB A                 
  419F  327dc3         LD (C37D),A           ; _penRow
  41A2  c3cd4c         JP 4CCD               

L0B_41A5:      ; routine de contexte, rangée comme sixième routine en 0B:434B ; routine de contexte, rangée comme sixième routine en 0B:4302 ; routine de contexte, rangée comme sixième routine en 0B:4409
  41A5  fd7e0e         LD A,(IY+14)          
  41A8  f5             PUSH AF               
  41A9  cd8853         CALL 5388             
  41AC  cd5653         CALL 5356             
  41AF  2a0fc0         LD HL,(C00F)          ; _curRow
  41B2  e5             PUSH HL               
  41B3  f5             PUSH AF               
  41B4  cdf353         CALL 53F3             
  41B7  f1             POP AF                
  41B8  380b           JR C,41C5             
  41BA  3a6fd0         LD A,(D06F)           
  41BD  fe04           CP 04                 
  41BF  2801           JR Z,41C2             
  41C1  3d             DEC A                 
L0B_41C2:      ; vient de 0B:41BF
  41C2  3d             DEC A                 
  41C3  1809           JR 41CE               

L0B_41C5:      ; vient de 0B:41B8
  41C5  3a6fd0         LD A,(D06F)           
  41C8  fe03           CP 03                 
  41CA  2801           JR Z,41CD             
  41CC  3c             INC A                 
L0B_41CD:      ; vient de 0B:41CA
  41CD  3c             INC A                 
L0B_41CE:      ; vient de 0B:41C3
  41CE  326fd0         LD (D06F),A           
  41D1  cdff40         CALL 40FF             
  41D4  cdc253         CALL 53C2             
  41D7  cd6e4c         CALL 4C6E             
  41DA  cdfb48         CALL 48FB             
  41DD  e1             POP HL                
  41DE  220fc0         LD (C00F),HL          ; _curRow
  41E1  f1             POP AF                
  41E2  fd770e         LD (IY+14),A          
  41E5  c9             RET                   

; descripteur de contexte : 6 routines puis 1 octet
  41E6  dw 45EFh        ; L0B_45EF
  41E8  dw 2DC2h        ; L00_2DC2
  41EA  dw 5011h        ; L0B_5011
  41EC  dw 544Dh        ; L0B_544D
  41EE  dw 410Eh        ; L0B_410E
  41F0  dw 41A5h        ; L0B_41A5
  41F2  db 0Ah

L0B_41F3:      ; routine de contexte, rangée comme cinquième routine en 0B:51E3
  41F3  3e06           LD A,06               
  41F5  326fd0         LD (D06F),A           
  41F8  cde43b         CALL 3BE4             
  41FB  af             XOR A                 
  41FC  3274d0         LD (D074),A           
  41FF  3e06           LD A,06               
  4201  320fc0         LD (C00F),A           ; _curRow
  4204  cd7e4c         CALL 4C7E             
  4207  d7             RST 10                
  4208  cdb71a         CALL 1AB7             
  420B  cda245         CALL 45A2             
  420E  cdbe3a         CALL 3ABE             
  4211  cddc2b         CALL 2BDC             
  4214  cdb83a         CALL 3AB8             
  4217  c9             RET                   

L0B_4218:      ; vient de 0B:436D
  4218  3a65d0         LD A,(D065)           
  421B  3d             DEC A                 
  421C  cd2b49         CALL 492B             
  421F  eb             EX DE,HL              
  4220  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  4223  cd2811         CALL 1128             ; _MOV18
  4226  0600           LD B,00               
  4228  cdc24b         CALL 4BC2             
  422B  2016           JR NZ,4243            
  422D  326bd0         LD (D06B),A           
  4230  fe14           CP 14                 
  4232  ca4142         JP Z,4241             
  4235  3a65d0         LD A,(D065)           
  4238  cd2b49         CALL 492B             
  423B  3600           LD (HL),00            
  423D  217fd0         LD HL,D07F            
  4240  34             INC (HL)              
L0B_4241:      ; vient de 0B:4232
  4241  0601           LD B,01               
L0B_4243:      ; vient de 0B:422B, 0B:424A, 0B:4260
  4243  3a65d0         LD A,(D065)           
  4246  b8             CP B                  
  4247  2003           JR NZ,424C            
  4249  04             INC B                 
  424A  18f7           JR 4243               

L0B_424C:      ; vient de 0B:4247
  424C  c5             PUSH BC               
  424D  78             LD A,B                
  424E  3d             DEC A                 
  424F  cd2b49         CALL 492B             
  4252  118ac0         LD DE,C08A            ; adresse de _OP1EXPM
  4255  cdc724         CALL 24C7             
  4258  c1             POP BC                
  4259  2814           JR Z,426F             
  425B  04             INC B                 
  425C  3a7fd0         LD A,(D07F)           
  425F  b8             CP B                  
  4260  30e1           JR NC,4243            
  4262  cd7e4c         CALL 4C7E             
  4265  d7             RST 10                
  4266  210000         LD HL,0000            
  4269  dc181f         CALL C,1F18           ; _CREATERLIST
  426C  c3dd42         JP 42DD               

L0B_426F:      ; vient de 0B:4259
  426F  cd8f42         CALL 428F             
  4272  1869           JR 42DD               

L0B_4274:      ; vient de 00:29EA, 0B:4042
  4274  cdd140         CALL 40D1             
  4277  0601           LD B,01               
L0B_4279:      ; vient de 0B:428D
  4279  c5             PUSH BC               
  427A  78             LD A,B                
  427B  3d             DEC A                 
  427C  cd2b49         CALL 492B             
  427F  118ac0         LD DE,C08A            ; adresse de _OP1EXPM
  4282  cdc724         CALL 24C7             
  4285  c1             POP BC                
  4286  2807           JR Z,428F             
  4288  04             INC B                 
  4289  3a7fd0         LD A,(D07F)           
  428C  b8             CP B                  
  428D  30ea           JR NC,4279            
L0B_428F:      ; vient de 0B:426F, 0B:4286
  428F  2165d0         LD HL,D065            
  4292  78             LD A,B                
  4293  be             CP (HL)               
  4294  301d           JR NC,42B3            
  4296  35             DEC (HL)              
  4297  3a81d0         LD A,(D081)           
  429A  f600           OR 00                 
  429C  200d           JR NZ,42AB            
  429E  3a80d0         LD A,(D080)           
  42A1  f600           OR 00                 
  42A3  280e           JR Z,42B3             
  42A5  2180d0         LD HL,D080            
  42A8  35             DEC (HL)              
  42A9  1808           JR 42B3               

L0B_42AB:      ; vient de 0B:429C
  42AB  217bd0         LD HL,D07B            
  42AE  35             DEC (HL)              
  42AF  2181d0         LD HL,D081            
  42B2  35             DEC (HL)              
L0B_42B3:      ; vient de 0B:4294, 0B:42A3, 0B:42A9
  42B3  2a65d0         LD HL,(D065)          
  42B6  e5             PUSH HL               
  42B7  78             LD A,B                
  42B8  3265d0         LD (D065),A           
  42BB  cd6745         CALL 4567             
  42BE  e1             POP HL                
  42BF  2265d0         LD (D065),HL          
  42C2  c9             RET                   

L0B_42C3:      ; vient de 0B:4534
  42C3  cdc24b         CALL 4BC2             
  42C6  2815           JR Z,42DD             
  42C8  326bd0         LD (D06B),A           
  42CB  fe14           CP 14                 
  42CD  280e           JR Z,42DD             
  42CF  3a65d0         LD A,(D065)           
  42D2  3d             DEC A                 
  42D3  cd2b49         CALL 492B             
  42D6  3600           LD (HL),00            
  42D8  217fd0         LD HL,D07F            
  42DB  34             INC (HL)              
  42DC  c9             RET                   

L0B_42DD:      ; vient de 0B:426C, 0B:4272, 0B:42C6, 0B:42CD
  42DD  fdcb0ce6       SET 4,(IY+12)         ; curLock (curflags)
  42E1  cd5902         CALL 0259             
L0B_42E4:      ; vient de 0B:432E
  42E4  fdcb1ed6       SET 2,(IY+30)         
  42E8  211043         LD HL,4310            
  42EB  22a7c1         LD (C1A7),HL          
  42EE  211150         LD HL,5011            
  42F1  22abc1         LD (C1AB),HL          
  42F4  cd963e         CALL 3E96             
  42F7  217a54         LD HL,547A            
  42FA  22b1c1         LD (C1B1),HL          
  42FD  3e7d           LD A,7D               
  42FF  cdf63b         CALL 3BF6             
  4302  21a541         LD HL,41A5            
  4305  22b1c1         LD (C1B1),HL          
  4308  3e06           LD A,06               
  430A  326fd0         LD (D06F),A           
  430D  c35d47         JP 475D               

L0B_4310:      ; routine de contexte, rangée comme première routine en 0B:412D ; routine de contexte, rangée comme première routine en 0B:467C ; routine de contexte, rangée comme première routine en 0B:4330 ; routine de contexte, rangée comme première routine en 0B:42E8 ; routine de contexte, rangée comme première routine en 0B:415F ; vient de 00:2B58
  4310  fdcb1e46       BIT 0,(IY+30)         
  4314  285a           JR Z,4370             
L0B_4316:      ; vient de 0B:455C
  4316  cde42c         CALL 2CE4             
  4319  d0             RET NC                
  431A  217a54         LD HL,547A            
  431D  22b1c1         LD (C1B1),HL          
  4320  cd6e30         CALL 306E             
  4323  202f           JR NZ,4354            
  4325  cdc106         CALL 06C1             
  4328  cdc24b         CALL 4BC2             
  432B  cc5f45         CALL Z,455F           
  432E  28b4           JR Z,42E4             
  4330  211043         LD HL,4310            
  4333  22a7c1         LD (C1A7),HL          
  4336  211150         LD HL,5011            
  4339  22abc1         LD (C1AB),HL          
  433C  fdcb0ce6       SET 4,(IY+12)         ; curLock (curflags)
  4340  cd5902         CALL 0259             
  4343  cd963e         CALL 3E96             
  4346  3e7d           LD A,7D               
  4348  cdf63b         CALL 3BF6             
  434B  21a541         LD HL,41A5            
  434E  22b1c1         LD (C1B1),HL          
  4351  c3c444         JP 44C4               

L0B_4354:      ; vient de 0B:4323
  4354  cd762b         CALL 2B76             
  4357  daa40e         JP C,0EA4             
  435A  fe15           CP 15                 
  435C  2807           JR Z,4365             
  435E  cb87           RES 0,A               
  4360  fe04           CP 04                 
  4362  c2b00e         JP NZ,0EB0            
L0B_4365:      ; vient de 0B:435C
  4365  3e04           LD A,04               
  4367  cdea2c         CALL 2CEA             
  436A  cdc106         CALL 06C1             
  436D  c31842         JP 4218               

L0B_4370:      ; vient de 0B:4314
  4370  fe92           CP 92                 
  4372  2016           JR NZ,438A            
  4374  cd7e4c         CALL 4C7E             
  4377  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  437A  b7             OR A                  
  437B  c8             RET Z                 
  437C  d7             RST 10                
  437D  cb47           BIT 0,A               
  437F  c8             RET Z                 
  4380  cd1640         CALL 4016             
  4383  fdcb01e6       SET 4,(IY+1)          
  4387  c32c40         JP 402C               

L0B_438A:      ; vient de 0B:4372
  438A  fe06           CP 06                 
  438C  c24344         JP NZ,4443            
  438F  cd7649         CALL 4976             
  4392  2805           JR Z,4399             
  4394  3e06           LD A,06               
  4396  c3a244         JP 44A2               

L0B_4399:      ; vient de 0B:4392, 0B:44A8, 0B:4531, 0B:4537, 0B:4557
  4399  cd963e         CALL 3E96             
  439C  fdcb1e96       RES 2,(IY+30)         
  43A0  fdcb1e9e       RES 3,(IY+30)         
  43A4  2ab1c1         LD HL,(C1B1)          
  43A7  e5             PUSH HL               
  43A8  217a54         LD HL,547A            
  43AB  22b1c1         LD (C1B1),HL          
  43AE  3e5a           LD A,5A               
  43B0  cd7a3c         CALL 3C7A             
  43B3  e1             POP HL                
  43B4  22b1c1         LD (C1B1),HL          
  43B7  3e06           LD A,06               
  43B9  326fd0         LD (D06F),A           
  43BC  cd0e41         CALL 410E             
  43BF  cd194c         CALL 4C19             
  43C2  cdb63c         CALL 3CB6             
  43C5  cd764c         CALL 4C76             
  43C8  cdbe3a         CALL 3ABE             
  43CB  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  43CF  21e24f         LD HL,4FE2            
  43D2  22abc1         LD (C1AB),HL          
  43D5  210944         LD HL,4409            
  43D8  22afc1         LD (C1AF),HL          
  43DB  cd702b         CALL 2B70             
  43DE  c9             RET                   

L0B_43DF:      ; routine de contexte, rangée comme cinquième routine en 0B:45AE ; routine de contexte, rangée comme cinquième routine en 0B:5077 ; routine de contexte, rangée comme cinquième routine en 0B:4631
  43DF  cd803c         CALL 3C80             
  43E2  3e06           LD A,06               
  43E4  326fd0         LD (D06F),A           
  43E7  cd4d54         CALL 544D             
  43EA  2ab1c1         LD HL,(C1B1)          
  43ED  e5             PUSH HL               
  43EE  217a54         LD HL,547A            
  43F1  22b1c1         LD (C1B1),HL          
  43F4  3e7d           LD A,7D               
  43F6  cdf63b         CALL 3BF6             
  43F9  e1             POP HL                
  43FA  22b1c1         LD (C1B1),HL          
  43FD  3e06           LD A,06               
  43FF  320fc0         LD (C00F),A           ; _curRow
  4402  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  4406  c33a2e         JP 2E3A               

L0B_4409:      ; routine de contexte, rangée comme cinquième routine en 0B:43D5
  4409  21a541         LD HL,41A5            
  440C  22b1c1         LD (C1B1),HL          
  440F  3e06           LD A,06               
  4411  326fd0         LD (D06F),A           
  4414  cd3554         CALL 5435             
  4417  cd0e41         CALL 410E             
  441A  2ab1c1         LD HL,(C1B1)          
  441D  e5             PUSH HL               
  441E  217a54         LD HL,547A            
  4421  22b1c1         LD (C1B1),HL          
  4424  3e5a           LD A,5A               
  4426  cdf63b         CALL 3BF6             
  4429  e1             POP HL                
  442A  22b1c1         LD (C1B1),HL          
  442D  3e06           LD A,06               
  442F  320fc0         LD (C00F),A           ; _curRow
  4432  cd4154         CALL 5441             
  4435  cddc2b         CALL 2BDC             
  4438  cd422c         CALL 2C42             
  443B  cd5a2c         CALL 2C5A             
  443E  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  4442  c9             RET                   

L0B_4443:      ; vient de 0B:438C
  4443  fe88           CP 88                 
  4445  2804           JR Z,444B             
  4447  fe01           CP 01                 
  4449  202a           JR NZ,4475            
L0B_444B:      ; vient de 0B:4445
  444B  cdde52         CALL 52DE             
  444E  3a65d0         LD A,(D065)           
  4451  fe14           CP 14                 
  4453  2805           JR Z,445A             
  4455  cd7649         CALL 4976             
  4458  200b           JR NZ,4465            
L0B_445A:      ; vient de 0B:4453
  445A  3e01           LD A,01               
  445C  3265d0         LD (D065),A           
  445F  327bd0         LD (D07B),A           
  4462  c35a47         JP 475A               

L0B_4465:      ; vient de 0B:4458
  4465  3a65d0         LD A,(D065)           
  4468  216bd0         LD HL,D06B            
  446B  be             CP (HL)               
  446C  c2db46         JP NZ,46DB            
  446F  cd7102         CALL 0271             
  4472  c3de46         JP 46DE               

L0B_4475:      ; vient de 0B:4449
  4475  fe87           CP 87                 
  4477  2804           JR Z,447D             
  4479  fe02           CP 02                 
  447B  2021           JR NZ,449E            
L0B_447D:      ; vient de 0B:4477
  447D  cdde52         CALL 52DE             
  4480  3a65d0         LD A,(D065)           
  4483  fe01           CP 01                 
  4485  c23147         JP NZ,4731            
  4488  3a6bd0         LD A,(D06B)           
  448B  d603           SUB 03                
  448D  da6941         JP C,4169             
  4490  d8             RET C                 
  4491  c603           ADD A,03              
  4493  3265d0         LD (D065),A           
  4496  3e03           LD A,03               
  4498  327bd0         LD (D07B),A           
  449B  c35a47         JP 475A               

L0B_449E:      ; vient de 0B:447B
  449E  fe04           CP 04                 
  44A0  2016           JR NZ,44B8            
L0B_44A2:      ; vient de 0B:4396
  44A2  47             LD B,A                
  44A3  c5             PUSH BC               
  44A4  cd7649         CALL 4976             
  44A7  c1             POP BC                
  44A8  ca9943         JP Z,4399             
  44AB  cd5902         CALL 0259             
  44AE  78             LD A,B                
  44AF  21ef45         LD HL,45EF            
  44B2  22a7c1         LD (C1A7),HL          
  44B5  c3ef45         JP 45EF               

L0B_44B8:      ; vient de 0B:44A0
  44B8  fe03           CP 03                 
  44BA  c8             RET Z                 
  44BB  fe09           CP 09                 
  44BD  c2d444         JP NZ,44D4            
  44C0  cd7649         CALL 4976             
  44C3  c8             RET Z                 
L0B_44C4:      ; vient de 0B:4351
  44C4  fdcb1ed6       SET 2,(IY+30)         
  44C8  cd6745         CALL 4567             
  44CB  cd7649         CALL 4976             
  44CE  cc5f45         CALL Z,455F           
  44D1  c35d47         JP 475D               

L0B_44D4:      ; vient de 0B:44BD
  44D4  fe0a           CP 0A                 
  44D6  2062           JR NZ,453A            
  44D8  f5             PUSH AF               
  44D9  cd7649         CALL 4976             
  44DC  2868           JR Z,4546             
  44DE  f1             POP AF                
  44DF  cdc74b         CALL 4BC7             
  44E2  c8             RET Z                 
  44E3  3a7fd0         LD A,(D07F)           
  44E6  fe14           CP 14                 
  44E8  2801           JR Z,44EB             
  44EA  3c             INC A                 
L0B_44EB:      ; vient de 0B:44E8
  44EB  2165d0         LD HL,D065            
  44EE  96             SUB (HL)              
  44EF  b7             OR A                  
  44F0  2818           JR Z,450A             
  44F2  210000         LD HL,0000            
  44F5  cd2e49         CALL 492E             
  44F8  7d             LD A,L                
  44F9  0600           LD B,00               
  44FB  4f             LD C,A                
  44FC  3a7fd0         LD A,(D07F)           
  44FF  fe14           CP 14                 
  4501  2801           JR Z,4504             
  4503  3c             INC A                 
L0B_4504:      ; vient de 0B:4501
  4504  cd2b49         CALL 492B             
  4507  2b             DEC HL                
  4508  1806           JR 4510               

L0B_450A:      ; vient de 0B:44F0
  450A  d5             PUSH DE               
  450B  110800         LD DE,0008            
  450E  19             ADD HL,DE             
  450F  d1             POP DE                
L0B_4510:      ; vient de 0B:4508
  4510  e5             PUSH HL               
  4511  eb             EX DE,HL              
  4512  e1             POP HL                
  4513  d5             PUSH DE               
  4514  110900         LD DE,0009            
  4517  b7             OR A                  
  4518  ed52           SBC HL,DE             
  451A  d1             POP DE                
  451B  edb8           LDDR                  
  451D  3a7fd0         LD A,(D07F)           
  4520  fe14           CP 14                 
  4522  2010           JR NZ,4534            
  4524  3a65d0         LD A,(D065)           
  4527  3d             DEC A                 
  4528  cd2b49         CALL 492B             
  452B  3600           LD (HL),00            
  452D  216bd0         LD HL,D06B            
  4530  34             INC (HL)              
  4531  c39943         JP 4399               

L0B_4534:      ; vient de 0B:4522
  4534  cdc342         CALL 42C3             
  4537  c39943         JP 4399               

L0B_453A:      ; vient de 0B:44D6
  453A  f5             PUSH AF               
  453B  c5             PUSH BC               
  453C  cd7649         CALL 4976             
  453F  c1             POP BC                
  4540  d1             POP DE                
  4541  7a             LD A,D                
  4542  c23c48         JP NZ,483C            
  4545  f5             PUSH AF               
L0B_4546:      ; vient de 0B:44DC
  4546  f1             POP AF                
  4547  fec1           CP C1                 
  4549  2005           JR NZ,4550            
  454B  cd2740         CALL 4027             
  454E  180f           JR 455F               

L0B_4550:      ; vient de 0B:4549
  4550  47             LD B,A                
  4551  79             LD A,C                
  4552  b7             OR A                  
  4553  c8             RET Z                 
  4554  78             LD A,B                
  4555  f5             PUSH AF               
  4556  c5             PUSH BC               
  4557  cd9943         CALL 4399             
  455A  c1             POP BC                
  455B  f1             POP AF                
  455C  c31643         JP 4316               

L0B_455F:      ; vient de 0B:432B, 0B:44CE, 0B:454E
  455F  cd7102         CALL 0271             
  4562  fdcb0ce6       SET 4,(IY+12)         ; curLock (curflags)
  4566  c9             RET                   

L0B_4567:      ; vient de 0B:42BB, 0B:44C8, 0B:4FE5
  4567  3a7fd0         LD A,(D07F)           
  456A  2165d0         LD HL,D065            
  456D  96             SUB (HL)              
  456E  d8             RET C                 
  456F  b7             OR A                  
  4570  2825           JR Z,4597             
  4572  210000         LD HL,0000            
  4575  cd2e49         CALL 492E             
  4578  7d             LD A,L                
  4579  0600           LD B,00               
  457B  4f             LD C,A                
  457C  3a65d0         LD A,(D065)           
  457F  3d             DEC A                 
  4580  cd2b49         CALL 492B             
  4583  eb             EX DE,HL              
  4584  3a65d0         LD A,(D065)           
  4587  cd2b49         CALL 492B             
  458A  edb0           LDIR                  
  458C  3a6bd0         LD A,(D06B)           
  458F  fe14           CP 14                 
  4591  2804           JR Z,4597             
  4593  217fd0         LD HL,D07F            
  4596  35             DEC (HL)              
L0B_4597:      ; vient de 0B:4570, 0B:4591
  4597  216bd0         LD HL,D06B            
  459A  35             DEC (HL)              
  459B  7e             LD A,(HL)             
  459C  cd2b49         CALL 492B             
  459F  3600           LD (HL),00            
  45A1  c9             RET                   

L0B_45A2:      ; vient de 0B:420B, 0B:461A
  45A2  21a550         LD HL,50A5            
  45A5  22a7c1         LD (C1A7),HL          
  45A8  21c24f         LD HL,4FC2            
  45AB  22abc1         LD (C1AB),HL          
  45AE  21df43         LD HL,43DF            
  45B1  22afc1         LD (C1AF),HL          
  45B4  f5             PUSH AF               
  45B5  cd022d         CALL 2D02             
  45B8  f1             POP AF                
  45B9  cdd252         CALL 52D2             
  45BC  d7             RST 10                
  45BD  3e0a           LD A,0A               
  45BF  cd742a         CALL 2A74             
  45C2  dacd0e         JP C,0ECD             
  45C5  3e22           LD A,22               
  45C7  cd002c         CALL 2C00             
  45CA  cd082d         CALL 2D08             
  45CD  3e22           LD A,22               
  45CF  cd002c         CALL 2C00             
  45D2  3a5cd0         LD A,(D05C)           
  45D5  2a5dd0         LD HL,(D05D)          
  45D8  327ec3         LD (C37E),A           
  45DB  227fc3         LD (C37F),HL          
  45DE  cd9c2c         CALL 2C9C             
  45E1  fdcb174e       BIT 1,(IY+23)         
  45E5  c8             RET Z                 
  45E6  fdcb05ee       SET 5,(IY+5)          ; textflags
  45EA  fdcb178e       RES 1,(IY+23)         
  45EE  c9             RET                   

L0B_45EF:      ; routine de contexte, rangée comme première routine en 0B:44AF ; vient de 0B:40BF, 0B:40C4, 0B:44B5
  45EF  fdcb1ed6       SET 2,(IY+30)         
  45F3  fe06           CP 06                 
  45F5  2053           JR NZ,464A            
  45F7  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  45FB  3a6fd0         LD A,(D06F)           
  45FE  fe06           CP 06                 
  4600  2802           JR Z,4604             
  4602  3e05           LD A,05               
L0B_4604:      ; vient de 0B:4600
  4604  320fc0         LD (C00F),A           ; _curRow
  4607  cde44c         CALL 4CE4             
  460A  2011           JR NZ,461D            
  460C  cd7e4c         CALL 4C7E             
  460F  d7             RST 10                
  4610  da6350         JP C,5063             
  4613  cdb71a         CALL 1AB7             
  4616  b7             OR A                  
  4617  ca6350         JP Z,5063             
  461A  c3a245         JP 45A2               

L0B_461D:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:460A, 0B:486F
  461D  fdcb1e96       RES 2,(IY+30)         
  4621  fdcb1e9e       RES 3,(IY+30)         
  4625  21a048         LD HL,48A0            
  4628  22a7c1         LD (C1A7),HL          
  462B  21e84f         LD HL,4FE8            
  462E  22abc1         LD (C1AB),HL          
  4631  21df43         LD HL,43DF            
  4634  22afc1         LD (C1AF),HL          
  4637  cd022d         CALL 2D02             
  463A  cdcf4b         CALL 4BCF             
  463D  3807           JR C,4646             
  463F  cd8f4d         CALL 4D8F             
  4642  cda82c         CALL 2CA8             
  4645  c9             RET                   

L0B_4646:      ; vient de 0B:463D
  4646  cd9c2c         CALL 2C9C             
  4649  c9             RET                   

L0B_464A:      ; vient de 0B:45F5
  464A  fe92           CP 92                 
  464C  2013           JR NZ,4661            
  464E  cd7e4c         CALL 4C7E             
  4651  d7             RST 10                
  4652  cb47           BIT 0,A               
  4654  c8             RET Z                 
  4655  cd1640         CALL 4016             
  4658  cd0e41         CALL 410E             
  465B  cdf740         CALL 40F7             
  465E  c3fb48         JP 48FB               

L0B_4661:      ; éditeur de listes, touche haut : élément précédent, ou nom de la colonne ; vient de 0B:464C
  4661  fe03           CP 03                 
  4663  203d           JR NZ,46A2            
L0B_4665:      ; vient de 0B:48E7
  4665  cde44c         CALL 4CE4             
  4668  c8             RET Z                 
  4669  cdff48         CALL 48FF             
  466C  2a67d0         LD HL,(D067)          
  466F  2b             DEC HL                
  4670  2267d0         LD (D067),HL          
  4673  cde44c         CALL 4CE4             
  4676  200d           JR NZ,4685            
  4678  217cd0         LD HL,D07C            
  467B  35             DEC (HL)              
  467C  211043         LD HL,4310            
  467F  22a7c1         LD (C1A7),HL          
  4682  c36d47         JP 476D               

L0B_4685:      ; vient de 0B:4676
  4685  cd8b46         CALL 468B             
  4688  c36d47         JP 476D               

L0B_468B:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4685
  468B  217cd0         LD HL,D07C            
  468E  97             SUB A                 
  468F  f5             PUSH AF               
  4690  35             DEC (HL)              
  4691  7e             LD A,(HL)             
  4692  b7             OR A                  
  4693  2804           JR Z,4699             
  4695  f1             POP AF                
  4696  d0             RET NC                
  4697  1801           JR 469A               

L0B_4699:      ; vient de 0B:4693
  4699  f1             POP AF                
L0B_469A:      ; vient de 0B:4697
  469A  34             INC (HL)              
  469B  cdf752         CALL 52F7             
  469E  cd234b         CALL 4B23             
  46A1  c9             RET                   

L0B_46A2:      ; éditeur de listes, touche bas : élément suivant, jusqu'à 9999 ; vient de 0B:4663
  46A2  fe04           CP 04                 
  46A4  2029           JR NZ,46CF            
L0B_46A6:      ; vient de 0B:48D0
  46A6  cdcf4b         CALL 4BCF             
  46A9  d8             RET C                 
  46AA  2a67d0         LD HL,(D067)          
  46AD  110f27         LD DE,270F            
  46B0  cd0701         CALL 0107             
  46B3  c8             RET Z                 
L0B_46B4:      ; vient de 0B:50BD
  46B4  cdff48         CALL 48FF             
  46B7  2a67d0         LD HL,(D067)          
  46BA  23             INC HL                
  46BB  2267d0         LD (D067),HL          
  46BE  cd645e         CALL 5E64             
  46C1  3003           JR NC,46C6            
  46C3  34             INC (HL)              
  46C4  1806           JR 46CC               

L0B_46C6:      ; vient de 0B:46C1
  46C6  cd1353         CALL 5313             
  46C9  cd234b         CALL 4B23             
L0B_46CC:      ; vient de 0B:46C4
  46CC  c36d47         JP 476D               

L0B_46CF:      ; éditeur de listes, touches droite et fin de ligne : colonne suivante ; vient de 0B:46A4
  46CF  fe88           CP 88                 
  46D1  2804           JR Z,46D7             
  46D3  fe01           CP 01                 
  46D5  2052           JR NZ,4729            
L0B_46D7:      ; vient de 0B:46D1
  46D7  cdfe4b         CALL 4BFE             
  46DA  d0             RET NC                
L0B_46DB:      ; vient de 0B:446C
  46DB  cdde52         CALL 52DE             
L0B_46DE:      ; vient de 0B:4472
  46DE  cd8148         CALL 4881             
  46E1  2165d0         LD HL,D065            
  46E4  34             INC (HL)              
  46E5  cdfd46         CALL 46FD             
  46E8  f5             PUSH AF               
  46E9  217bd0         LD HL,D07B            
  46EC  7e             LD A,(HL)             
  46ED  fe03           CP 03                 
  46EF  3803           JR C,46F4             
  46F1  f1             POP AF                
  46F2  1866           JR 475A               

L0B_46F4:      ; vient de 0B:46EF
  46F4  34             INC (HL)              
  46F5  cd7447         CALL 4774             
  46F8  f1             POP AF                
  46F9  385f           JR C,475A             
  46FB  1870           JR 476D               

L0B_46FD:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:46E5, 0B:4741
  46FD  cd064c         CALL 4C06             
  4700  cde74b         CALL 4BE7             
  4703  d0             RET NC                
  4704  2a6dd0         LD HL,(D06D)          
  4707  23             INC HL                
  4708  e5             PUSH HL               
  4709  2a67d0         LD HL,(D067)          
  470C  3a7cd0         LD A,(D07C)           
  470F  5f             LD E,A                
  4710  1600           LD D,00               
  4712  b7             OR A                  
  4713  ed52           SBC HL,DE             
  4715  eb             EX DE,HL              
  4716  e1             POP HL                
  4717  2267d0         LD (D067),HL          
  471A  b7             OR A                  
  471B  ed52           SBC HL,DE             
  471D  7d             LD A,L                
  471E  3802           JR C,4722             
  4720  2003           JR NZ,4725            
L0B_4722:      ; vient de 0B:471E
  4722  3e01           LD A,01               
  4724  37             SCF                   
L0B_4725:      ; vient de 0B:4720
  4725  327cd0         LD (D07C),A           
  4728  c9             RET                   

L0B_4729:      ; éditeur de listes, touches gauche et début de ligne : colonne précédente ; vient de 0B:46D5
  4729  fe87           CP 87                 
  472B  2804           JR Z,4731             
  472D  fe02           CP 02                 
  472F  2055           JR NZ,4786            
L0B_4731:      ; vient de 0B:4485, 0B:472B
  4731  3a65d0         LD A,(D065)           
  4734  fe02           CP 02                 
  4736  d8             RET C                 
  4737  cdde52         CALL 52DE             
  473A  cd7748         CALL 4877             
  473D  2165d0         LD HL,D065            
  4740  35             DEC (HL)              
  4741  cdfd46         CALL 46FD             
  4744  217bd0         LD HL,D07B            
  4747  f5             PUSH AF               
  4748  35             DEC (HL)              
  4749  cd7447         CALL 4774             
  474C  217bd0         LD HL,D07B            
  474F  7e             LD A,(HL)             
  4750  b7             OR A                  
  4751  2805           JR Z,4758             
  4753  f1             POP AF                
  4754  3017           JR NC,476D            
  4756  1802           JR 475A               

L0B_4758:      ; vient de 0B:4751
  4758  f1             POP AF                
  4759  34             INC (HL)              
L0B_475A:      ; 7 références
  475A  cd7447         CALL 4774             
L0B_475D:      ; vient de 0B:430D, 0B:44D1
  475D  cd3c52         CALL 523C             
  4760  cd0e41         CALL 410E             
  4763  cd7d4e         CALL 4E7D             
  4766  fdcb174e       BIT 1,(IY+23)         
  476A  c2bd40         JP NZ,40BD            
L0B_476D:      ; vient de 0B:4682, 0B:4688, 0B:46CC, 0B:46FB, 0B:4754
  476D  cdfb48         CALL 48FB             
  4770  cd3941         CALL 4139             
  4773  c9             RET                   

L0B_4774:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:46F5, 0B:4749, 0B:475A
  4774  3a7bd0         LD A,(D07B)           
  4777  3d             DEC A                 
  4778  3281d0         LD (D081),A           
  477B  3a65d0         LD A,(D065)           
  477E  217bd0         LD HL,D07B            
  4781  96             SUB (HL)              
  4782  3280d0         LD (D080),A           
  4785  c9             RET                   

L0B_4786:      ; éditeur de listes, DEL : retire l'élément, ou la colonne sur la ligne du nom ; vient de 0B:472F
  4786  fe09           CP 09                 
  4788  203e           JR NZ,47C8            
  478A  cdba51         CALL 51BA             
  478D  c0             RET NZ                
  478E  cde44c         CALL 4CE4             
  4791  c8             RET Z                 
  4792  cdcf4b         CALL 4BCF             
  4795  dadc4c         JP C,4CDC             
  4798  cd7e4c         CALL 4C7E             
  479B  d7             RST 10                
  479C  3827           JR C,47C5             
  479E  cdf016         CALL 16F0             
  47A1  cf             RST 08                
  47A2  cd9619         CALL 1996             
  47A5  cd1e11         CALL 111E             ; _OP2TOOP1
  47A8  d7             RST 10                
  47A9  ed53eec0       LD (C0EE),DE          
  47AD  78             LD A,B                
  47AE  32edc0         LD (C0ED),A           
  47B1  e5             PUSH HL               
  47B2  cd7b4d         CALL 4D7B             
  47B5  e1             POP HL                
  47B6  280d           JR Z,47C5             
  47B8  ed4b67d0       LD BC,(D067)          
  47BC  210100         LD HL,0001            
  47BF  3a89c0         LD A,(C089)           ; _OP1
  47C2  cd1c2b         CALL 2B1C             
L0B_47C5:      ; vient de 0B:479C, 0B:47B6
  47C5  c35a47         JP 475A               

L0B_47C8:      ; éditeur de listes, INS : insère 0, ou une colonne sur la ligne du nom ; vient de 0B:4788
  47C8  fe0a           CP 0A                 
  47CA  c23148         JP NZ,4831            
  47CD  cdba51         CALL 51BA             
  47D0  c0             RET NZ                
  47D1  cde44c         CALL 4CE4             
  47D4  c8             RET Z                 
  47D5  2a6dd0         LD HL,(D06D)          
  47D8  110f27         LD DE,270F            
  47DB  cd0701         CALL 0107             
  47DE  d0             RET NC                
  47DF  21b405         LD HL,05B4            
  47E2  cd410f         CALL 0F41             
  47E5  cd7e4c         CALL 4C7E             
  47E8  d7             RST 10                
  47E9  3011           JR NC,47FC            
  47EB  210100         LD HL,0001            
  47EE  cd181f         CALL 1F18             ; _CREATERLIST
  47F1  cde218         CALL 18E2             ; _inc_ptr_bde
  47F4  cde218         CALL 18E2             ; _inc_ptr_bde
  47F7  cdb831         CALL 31B8             
  47FA  1822           JR 481E               

L0B_47FC:      ; vient de 0B:47E9
  47FC  eb             EX DE,HL              
  47FD  78             LD A,B                
  47FE  cd463d         CALL 3D46             
  4801  cd943d         CALL 3D94             
  4804  42             LD B,D                
  4805  4b             LD C,E                
  4806  03             INC BC                
  4807  cdd10f         CALL 0FD1             
  480A  f5             PUSH AF               
  480B  cd261a         CALL 1A26             
  480E  f1             POP AF                
  480F  cdf016         CALL 16F0             
  4812  ed4b67d0       LD BC,(D067)          
  4816  0b             DEC BC                
  4817  210100         LD HL,0001            
  481A  b7             OR A                  
  481B  cd222b         CALL 2B22             
L0B_481E:      ; vient de 0B:47FA
  481E  cd7e4c         CALL 4C7E             
  4821  d7             RST 10                
  4822  3807           JR C,482B             
  4824  cdf016         CALL 16F0             
  4827  cf             RST 08                
  4828  cd9619         CALL 1996             
L0B_482B:      ; vient de 0B:4822
  482B  cd670f         CALL 0F67             
  482E  c35a47         JP 475A               

L0B_4831:      ; vient de 0B:47CA
  4831  fe17           CP 17                 
  4833  c8             RET Z                 
  4834  fe16           CP 16                 
  4836  c8             RET Z                 
  4837  fec1           CP C1                 
  4839  ca2c40         JP Z,402C             
L0B_483C:      ; vient de 0B:4542
  483C  47             LD B,A                
  483D  fe08           CP 08                 
  483F  2803           JR Z,4844             
  4841  79             LD A,C                
  4842  b7             OR A                  
  4843  c8             RET Z                 
L0B_4844:      ; vient de 0B:483F
  4844  78             LD A,B                
  4845  c5             PUSH BC               
  4846  f5             PUSH AF               
  4847  cd7e4c         CALL 4C7E             
  484A  d7             RST 10                
  484B  cdb71a         CALL 1AB7             
  484E  b7             OR A                  
  484F  2808           JR Z,4859             
  4851  f1             POP AF                
  4852  c1             POP BC                
  4853  fec1           CP C1                 
  4855  c0             RET NZ                
  4856  c32c40         JP 402C               

L0B_4859:      ; vient de 0B:484F
  4859  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  485D  3a6fd0         LD A,(D06F)           
  4860  fe06           CP 06                 
  4862  2802           JR Z,4866             
  4864  3e05           LD A,05               
L0B_4866:      ; vient de 0B:4862
  4866  320fc0         LD (C00F),A           ; _curRow
  4869  cde44c         CALL 4CE4             
  486C  caa050         JP Z,50A0             
  486F  cd1d46         CALL 461D             
  4872  f1             POP AF                
  4873  c1             POP BC                
  4874  c3a048         JP 48A0               

L0B_4877:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:473A
  4877  217bd0         LD HL,D07B            
  487A  7e             LD A,(HL)             
  487B  fe02           CP 02                 
  487D  d4ff48         CALL NC,48FF          
  4880  c9             RET                   

L0B_4881:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:46DE
  4881  217bd0         LD HL,D07B            
  4884  7e             LD A,(HL)             
  4885  fe03           CP 03                 
  4887  dcff48         CALL C,48FF           
  488A  c9             RET                   

L0B_488B:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:48BE, 0B:48E1
  488B  cd7e4c         CALL 4C7E             
  488E  d7             RST 10                
  488F  f5             PUSH AF               
  4890  cd154e         CALL 4E15             
  4893  cd7e4c         CALL 4C7E             
  4896  d7             RST 10                
  4897  f1             POP AF                
  4898  2189c0         LD HL,C089            ; adresse de _OP1
  489B  be             CP (HL)               
  489C  c40e41         CALL NZ,410E          
  489F  c9             RET                   

L0B_48A0:      ; routine de contexte, rangée comme première routine en 0B:4625 ; vient de 0B:4874
  48A0  fe06           CP 06                 
  48A2  2804           JR Z,48A8             
  48A4  fe04           CP 04                 
  48A6  202b           JR NZ,48D3            
L0B_48A8:      ; vient de 0B:48A2
  48A8  cd6e30         CALL 306E             
  48AB  2011           JR NZ,48BE            
  48AD  cd0b4e         CALL 4E0B             
  48B0  2a67d0         LD HL,(D067)          
  48B3  110f27         LD DE,270F            
  48B6  cd0701         CALL 0107             
  48B9  ccec4c         CALL Z,4CEC           
  48BC  1803           JR 48C1               

L0B_48BE:      ; vient de 0B:48AB
  48BE  cd8b48         CALL 488B             
L0B_48C1:      ; vient de 0B:48BC
  48C1  cdf740         CALL 40F7             
  48C4  2a67d0         LD HL,(D067)          
  48C7  110f27         LD DE,270F            
  48CA  cd0701         CALL 0107             
  48CD  cafb48         JP Z,48FB             
  48D0  c3a646         JP 46A6               

L0B_48D3:      ; vient de 0B:48A6
  48D3  fe03           CP 03                 
  48D5  2013           JR NZ,48EA            
  48D7  cd6e30         CALL 306E             
  48DA  2005           JR NZ,48E1            
  48DC  cd0b4e         CALL 4E0B             
  48DF  1803           JR 48E4               

L0B_48E1:      ; vient de 0B:48DA
  48E1  cd8b48         CALL 488B             
L0B_48E4:      ; vient de 0B:48DF
  48E4  cdf740         CALL 40F7             
  48E7  c36546         JP 4665               

L0B_48EA:      ; vient de 0B:48D5
  48EA  fdcb0e7e       BIT 7,(IY+14)         
  48EE  2003           JR NZ,48F3            
  48F0  fe16           CP 16                 
  48F2  c8             RET Z                 
L0B_48F3:      ; vient de 0B:48EE
  48F3  fec1           CP C1                 
  48F5  c2462e         JP NZ,2E46            
  48F8  c32c40         JP 402C               

L0B_48FB:      ; 8 références
  48FB  fdcb05de       SET 3,(IY+5)          ; textInverse (textflags)
L0B_48FF:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4669, 0B:46B4, 0B:487D, 0B:4887, 0B:4B72
  48FF  cdcf4b         CALL 4BCF             
  4902  3813           JR C,4917             
  4904  110000         LD DE,0000            
  4907  2a67d0         LD HL,(D067)          
  490A  cd0701         CALL 0107             
  490D  280d           JR Z,491C             
  490F  cd7c4b         CALL 4B7C             
L0B_4912:      ; vient de 0B:491A
  4912  fdcb059e       RES 3,(IY+5)          ; textInverse (textflags)
  4916  c9             RET                   

L0B_4917:      ; vient de 0B:4902
  4917  cd154b         CALL 4B15             
  491A  18f6           JR 4912               

L0B_491C:      ; vient de 0B:490D
  491C  cd5249         CALL 4952             
  491F  3a81d0         LD A,(D081)           
  4922  47             LD B,A                
  4923  cd6252         CALL 5262             
  4926  fdcb059e       RES 3,(IY+5)          ; textInverse (textflags)
  492A  c9             RET                   

L0B_492B:      ; 13 références
  492B  2183d0         LD HL,D083            
L0B_492E:      ; vient de 0B:44F5, 0B:4575
  492E  f5             PUSH AF               
  492F  d5             PUSH DE               
  4930  5f             LD E,A                
  4931  87             ADD A,A               
  4932  87             ADD A,A               
  4933  87             ADD A,A               
  4934  83             ADD A,E               
  4935  5f             LD E,A                
  4936  1600           LD D,00               
  4938  19             ADD HL,DE             
  4939  d1             POP DE                
  493A  f1             POP AF                
  493B  c9             RET                   

L0B_493C:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4C5B
  493C  3ed8           LD A,D8               
  493E  cde23a         CALL 3AE2             ; _vputmap
  4941  3a7cc3         LD A,(C37C)           ; _penCol
  4944  d604           SUB 04                
  4946  2110c0         LD HL,C010            ; adresse de _curCol
  4949  3601           LD (HL),01            
L0B_494B:      ; vient de 0B:4950
  494B  d606           SUB 06                
  494D  c8             RET Z                 
  494E  d8             RET C                 
  494F  34             INC (HL)              
  4950  18f9           JR 494B               

L0B_4952:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:491C, 0B:4967
  4952  af             XOR A                 
  4953  2601           LD H,01               
  4955  2e00           LD L,00               
  4957  220fc0         LD (C00F),HL          ; _curRow
  495A  327dc3         LD (C37D),A           ; _penRow
  495D  c9             RET                   

L0B_495E:      ; 6 références
  495E  210000         LD HL,0000            
  4961  220fc0         LD (C00F),HL          ; _curRow
  4964  cdb63c         CALL 3CB6             
  4967  cd5249         CALL 4952             
  496A  0600           LD B,00               
L0B_496C:      ; vient de 0B:4973
  496C  cd6252         CALL 5262             
  496F  04             INC B                 
  4970  78             LD A,B                
  4971  fe03           CP 03                 
  4973  20f7           JR NZ,496C            
  4975  c9             RET                   

L0B_4976:      ; 10 références
  4976  3a81d0         LD A,(D081)           
L0B_4979:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4A33, 0B:4A6E, 0B:4AA6
  4979  2180d0         LD HL,D080            
  497C  86             ADD A,(HL)            
  497D  cd2b49         CALL 492B             
  4980  7e             LD A,(HL)             
  4981  b7             OR A                  
  4982  c9             RET                   

L0B_4983:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4A2F, 0B:4A69, 0B:4AA1
  4983  cdba51         CALL 51BA             
  4986  c8             RET Z                 
  4987  2a93d2         LD HL,(D293)          
  498A  e5             PUSH HL               
  498B  21a449         LD HL,49A4            
  498E  cd410f         CALL 0F41             
  4991  cd7e4c         CALL 4C7E             
  4994  d7             RST 10                
  4995  cde831         CALL 31E8             
  4998  cd431a         CALL 1A43             
  499B  cd670f         CALL 0F67             
  499E  e1             POP HL                
  499F  2293d2         LD (D293),HL          
  49A2  b7             OR A                  
  49A3  c9             RET                   

L0B_49A4:      ; reprise après une erreur, filet posé en 0B:498B
  49A4  d1             POP DE                
  49A5  f5             PUSH AF               
  49A6  cd7c34         CALL 347C             
  49A9  f1             POP AF                
  49AA  fe8e           CP 8E                 
  49AC  2824           JR Z,49D2             
  49AE  3a74d0         LD A,(D074)           
  49B1  b7             OR A                  
  49B2  201e           JR NZ,49D2            
  49B4  3a7bd0         LD A,(D07B)           
  49B7  3c             INC A                 
  49B8  3274d0         LD (D074),A           
L0B_49BB:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4A20, 0B:4A5A, 0B:4A92
  49BB  fdcb17ce       SET 1,(IY+23)         
  49BF  2a65d0         LD HL,(D065)          
  49C2  2270d0         LD (D070),HL          
  49C5  2a7bd0         LD HL,(D07B)          
  49C8  7d             LD A,L                
  49C9  3281d0         LD (D081),A           
  49CC  2c             INC L                 
  49CD  2601           LD H,01               
  49CF  2272d0         LD (D072),HL          
L0B_49D2:      ; vient de 0B:49AC, 0B:49B2
  49D2  c3ec51         JP 51EC               

  49D5  cd2b00         CALL 002B             
  49D8  37             SCF                   
  49D9  c9             RET                   

L0B_49DA:      ; 6 références
  49DA  cdf551         CALL 51F5             
  49DD  fdcb178e       RES 1,(IY+23)         
  49E1  2a6bd0         LD HL,(D06B)          
  49E4  e5             PUSH HL               
  49E5  2a6dd0         LD HL,(D06D)          
  49E8  e5             PUSH HL               
  49E9  ed5b7bd0       LD DE,(D07B)          
  49ED  d5             PUSH DE               
  49EE  2a65d0         LD HL,(D065)          
  49F1  e5             PUSH HL               
  49F2  2a67d0         LD HL,(D067)          
  49F5  e5             PUSH HL               
  49F6  23             INC HL                
  49F7  ed5b7cd0       LD DE,(D07C)          
  49FB  1600           LD D,00               
  49FD  ed52           SBC HL,DE             
  49FF  2267d0         LD (D067),HL          
  4A02  e5             PUSH HL               
  4A03  3a65d0         LD A,(D065)           
  4A06  3c             INC A                 
  4A07  217bd0         LD HL,D07B            
  4A0A  96             SUB (HL)              
  4A0B  f5             PUSH AF               
  4A0C  3265d0         LD (D065),A           
  4A0F  97             SUB A                 
  4A10  327bd0         LD (D07B),A           
  4A13  fdcb0156       BIT 2,(IY+1)          
  4A17  2019           JR NZ,4A32            
  4A19  3a74d0         LD A,(D074)           
  4A1C  fe01           CP 01                 
  4A1E  2005           JR NZ,4A25            
  4A20  cdbb49         CALL 49BB             
  4A23  180d           JR 4A32               

L0B_4A25:      ; vient de 0B:4A1E
  4A25  fdcb1756       BIT 2,(IY+23)         
  4A29  2807           JR Z,4A32             
  4A2B  fdcb1796       RES 2,(IY+23)         
  4A2F  cd8349         CALL 4983             
L0B_4A32:      ; vient de 0B:4A17, 0B:4A23, 0B:4A29
  4A32  97             SUB A                 
  4A33  cd7949         CALL 4979             
  4A36  f5             PUSH AF               
  4A37  c4e04a         CALL NZ,4AE0          
  4A3A  f1             POP AF                
  4A3B  2005           JR NZ,4A42            
  4A3D  3e01           LD A,01               
  4A3F  327bd0         LD (D07B),A           
L0B_4A42:      ; vient de 0B:4A3B
  4A42  f1             POP AF                
  4A43  e1             POP HL                
  4A44  e5             PUSH HL               
  4A45  2267d0         LD (D067),HL          
  4A48  3c             INC A                 
  4A49  3265d0         LD (D065),A           
  4A4C  f5             PUSH AF               
  4A4D  fdcb0156       BIT 2,(IY+1)          
  4A51  2019           JR NZ,4A6C            
  4A53  3a74d0         LD A,(D074)           
  4A56  fe02           CP 02                 
  4A58  2005           JR NZ,4A5F            
  4A5A  cdbb49         CALL 49BB             
  4A5D  180d           JR 4A6C               

L0B_4A5F:      ; vient de 0B:4A58
  4A5F  fdcb175e       BIT 3,(IY+23)         
  4A63  2807           JR Z,4A6C             
  4A65  fdcb179e       RES 3,(IY+23)         
  4A69  cd8349         CALL 4983             
L0B_4A6C:      ; vient de 0B:4A51, 0B:4A5D, 0B:4A63
  4A6C  3e01           LD A,01               
  4A6E  cd7949         CALL 4979             
  4A71  f5             PUSH AF               
  4A72  c4da4a         CALL NZ,4ADA          
  4A75  f1             POP AF                
  4A76  2004           JR NZ,4A7C            
  4A78  217bd0         LD HL,D07B            
  4A7B  34             INC (HL)              
L0B_4A7C:      ; vient de 0B:4A76
  4A7C  f1             POP AF                
  4A7D  3c             INC A                 
  4A7E  3265d0         LD (D065),A           
  4A81  e1             POP HL                
  4A82  2267d0         LD (D067),HL          
  4A85  fdcb0156       BIT 2,(IY+1)          
  4A89  2019           JR NZ,4AA4            
  4A8B  3a74d0         LD A,(D074)           
  4A8E  fe03           CP 03                 
  4A90  2005           JR NZ,4A97            
  4A92  cdbb49         CALL 49BB             
  4A95  180d           JR 4AA4               

L0B_4A97:      ; vient de 0B:4A90
  4A97  fdcb1766       BIT 4,(IY+23)         
  4A9B  2807           JR Z,4AA4             
  4A9D  fdcb17a6       RES 4,(IY+23)         
  4AA1  cd8349         CALL 4983             
L0B_4AA4:      ; vient de 0B:4A89, 0B:4A95, 0B:4A9B
  4AA4  3e02           LD A,02               
  4AA6  cd7949         CALL 4979             
  4AA9  c4da4a         CALL NZ,4ADA          
L0B_4AAC:      ; vient de 0B:4B55
  4AAC  e1             POP HL                
  4AAD  2267d0         LD (D067),HL          
  4AB0  e1             POP HL                
  4AB1  fdcb174e       BIT 1,(IY+23)         
  4AB5  2813           JR Z,4ACA             
  4AB7  ed5b70d0       LD DE,(D070)          
  4ABB  cd0701         CALL 0107             
  4ABE  280a           JR Z,4ACA             
  4AC0  eb             EX DE,HL              
  4AC1  2265d0         LD (D065),HL          
  4AC4  e1             POP HL                
  4AC5  2a72d0         LD HL,(D072)          
  4AC8  1804           JR 4ACE               

L0B_4ACA:      ; vient de 0B:4AB5, 0B:4ABE
  4ACA  2265d0         LD (D065),HL          
  4ACD  e1             POP HL                
L0B_4ACE:      ; vient de 0B:4AC8
  4ACE  227bd0         LD (D07B),HL          
  4AD1  e1             POP HL                
  4AD2  226dd0         LD (D06D),HL          
  4AD5  e1             POP HL                
  4AD6  226bd0         LD (D06B),HL          
  4AD9  c9             RET                   

L0B_4ADA:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4A72, 0B:4AA9
  4ADA  3a7bd0         LD A,(D07B)           
  4ADD  3c             INC A                 
  4ADE  1802           JR 4AE2               

L0B_4AE0:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4A37
  4AE0  3e01           LD A,01               
L0B_4AE2:      ; vient de 0B:4ADE
  4AE2  327bd0         LD (D07B),A           
  4AE5  3e01           LD A,01               
  4AE7  327cd0         LD (D07C),A           
  4AEA  cd064c         CALL 4C06             
L0B_4AED:      ; vient de 0B:4B13
  4AED  cdcf4b         CALL 4BCF             
  4AF0  300d           JR NC,4AFF            
  4AF2  2a6dd0         LD HL,(D06D)          
  4AF5  23             INC HL                
  4AF6  226dd0         LD (D06D),HL          
  4AF9  cdcf4b         CALL 4BCF             
  4AFC  2817           JR Z,4B15             
  4AFE  c9             RET                   

L0B_4AFF:      ; vient de 0B:4AF0
  4AFF  cd854b         CALL 4B85             
  4B02  217cd0         LD HL,D07C            
  4B05  34             INC (HL)              
  4B06  cd645e         CALL 5E64             
  4B09  2801           JR Z,4B0C             
  4B0B  d0             RET NC                
L0B_4B0C:      ; vient de 0B:4B09
  4B0C  2a67d0         LD HL,(D067)          
  4B0F  23             INC HL                
  4B10  2267d0         LD (D067),HL          
  4B13  18d8           JR 4AED               

L0B_4B15:      ; affiche « ________ » ; vient de 0B:4917, 0B:4AFC
  4B15  cd2953         CALL 5329             
  4B18  21da28         LD HL,28DA            
  4B1B  fdcb058e       RES 1,(IY+5)          ; textEraseBelow (textflags)
  4B1F  cde83a         CALL 3AE8             ; _vputs
  4B22  c9             RET                   

L0B_4B23:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:469E, 0B:46C9
  4B23  2a6bd0         LD HL,(D06B)          
  4B26  e5             PUSH HL               
  4B27  2a6dd0         LD HL,(D06D)          
  4B2A  e5             PUSH HL               
  4B2B  ed5b7bd0       LD DE,(D07B)          
  4B2F  d5             PUSH DE               
  4B30  2a65d0         LD HL,(D065)          
  4B33  e5             PUSH HL               
  4B34  2a67d0         LD HL,(D067)          
  4B37  e5             PUSH HL               
  4B38  3a65d0         LD A,(D065)           
  4B3B  3c             INC A                 
  4B3C  93             SUB E                 
  4B3D  f5             PUSH AF               
  4B3E  3265d0         LD (D065),A           
  4B41  cd5e4b         CALL 4B5E             
  4B44  f1             POP AF                
  4B45  3c             INC A                 
  4B46  3265d0         LD (D065),A           
  4B49  f5             PUSH AF               
  4B4A  cd584b         CALL 4B58             
  4B4D  f1             POP AF                
  4B4E  3c             INC A                 
  4B4F  3265d0         LD (D065),A           
  4B52  cd584b         CALL 4B58             
  4B55  c3ac4a         JP 4AAC               

L0B_4B58:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4B4A, 0B:4B52
  4B58  3a7bd0         LD A,(D07B)           
  4B5B  3c             INC A                 
  4B5C  1802           JR 4B60               

L0B_4B5E:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4B41
  4B5E  3e01           LD A,01               
L0B_4B60:      ; vient de 0B:4B5C
  4B60  327bd0         LD (D07B),A           
  4B63  cd064c         CALL 4C06             
  4B66  23             INC HL                
  4B67  23             INC HL                
  4B68  ed5b67d0       LD DE,(D067)          
  4B6C  cd0701         CALL 0107             
  4B6F  d8             RET C                 
  4B70  2804           JR Z,4B76             
  4B72  cdff48         CALL 48FF             
  4B75  c9             RET                   

L0B_4B76:      ; vient de 0B:4B70
  4B76  cd2953         CALL 5329             
  4B79  c32261         JP 6122               

L0B_4B7C:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:490F
  4B7C  cd2953         CALL 5329             
  4B7F  cd8f4d         CALL 4D8F             
  4B82  c3e24d         JP 4DE2               

L0B_4B85:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4AFF
  4B85  cd2953         CALL 5329             
  4B88  cd8f4d         CALL 4D8F             
  4B8B  cd555d         CALL 5D55             
  4B8E  c32261         JP 6122               

L0B_4B91:      ; vient de 0B:5212, 0B:5217
  4B91  0600           LD B,00               
  4B93  4f             LD C,A                
  4B94  5f             LD E,A                
  4B95  167e           LD D,7E               
  4B97  cd882e         CALL 2E88             
  4B9A  c9             RET                   

L0B_4B9B:      ; vient de 0B:521C, 0B:5221
  4B9B  f5             PUSH AF               
  4B9C  3a6fd0         LD A,(D06F)           
  4B9F  fe06           CP 06                 
  4BA1  280c           JR Z,4BAF             
  4BA3  fe04           CP 04                 
  4BA5  2004           JR NZ,4BAB            
  4BA7  0e19           LD C,19               
  4BA9  1806           JR 4BB1               

L0B_4BAB:      ; vient de 0B:4BA5
  4BAB  0e21           LD C,21               
  4BAD  1802           JR 4BB1               

L0B_4BAF:      ; vient de 0B:4BA1
  4BAF  0e11           LD C,11               
L0B_4BB1:      ; vient de 0B:4BA9, 0B:4BAD
  4BB1  f1             POP AF                
  4BB2  47             LD B,A                
  4BB3  57             LD D,A                
  4BB4  1e3f           LD E,3F               
  4BB6  cd882e         CALL 2E88             
  4BB9  c9             RET                   

  4BBA  db 3Ah,6Bh,D0h

L0B_4BBD:      ; vient de 0B:4BC5
  4BBD  2165d0         LD HL,D065            
  4BC0  be             CP (HL)               
  4BC1  c9             RET                   

L0B_4BC2:      ; vient de 0B:4228, 0B:42C3, 0B:4328, 0B:4FE2
  4BC2  3a7fd0         LD A,(D07F)           
  4BC5  18f6           JR 4BBD               

L0B_4BC7:      ; vient de 0B:44DF
  4BC7  3a6bd0         LD A,(D06B)           
  4BCA  217fd0         LD HL,D07F            
  4BCD  be             CP (HL)               
  4BCE  c9             RET                   

L0B_4BCF:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; 7 références
  4BCF  d5             PUSH DE               
  4BD0  2a6dd0         LD HL,(D06D)          
L0B_4BD3:      ; vient de 0B:4BE5, 0B:4BEC
  4BD3  ed5b67d0       LD DE,(D067)          
  4BD7  cd0701         CALL 0107             
  4BDA  2a65d0         LD HL,(D065)          
  4BDD  d1             POP DE                
  4BDE  c9             RET                   

  4BDF  d5             PUSH DE               
  4BE0  2a6dd0         LD HL,(D06D)          
  4BE3  23             INC HL                
  4BE4  23             INC HL                
  4BE5  18ec           JR 4BD3               

L0B_4BE7:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4700
  4BE7  d5             PUSH DE               
  4BE8  2a6dd0         LD HL,(D06D)          
  4BEB  23             INC HL                
  4BEC  18e5           JR 4BD3               

L0B_4BEE:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4E58
  4BEE  d5             PUSH DE               
  4BEF  2a67d0         LD HL,(D067)          
  4BF2  ed5b6dd0       LD DE,(D06D)          
  4BF6  cd0701         CALL 0107             
  4BF9  2a6dd0         LD HL,(D06D)          
  4BFC  d1             POP DE                
  4BFD  c9             RET                   

L0B_4BFE:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:46D7
  4BFE  3a65d0         LD A,(D065)           
  4C01  216bd0         LD HL,D06B            
  4C04  be             CP (HL)               
  4C05  c9             RET                   

L0B_4C06:      ; 6 références
  4C06  cd7e4c         CALL 4C7E             
  4C09  d7             RST 10                
  4C0A  210000         LD HL,0000            
  4C0D  3806           JR C,4C15             
  4C0F  eb             EX DE,HL              
  4C10  78             LD A,B                
  4C11  cd943d         CALL 3D94             
  4C14  eb             EX DE,HL              
L0B_4C15:      ; vient de 0B:4C0D
  4C15  226dd0         LD (D06D),HL          
  4C18  c9             RET                   

L0B_4C19:      ; vient de 0B:43BF, 0B:4C37, 0B:4C60, 0B:4C6E, 0B:545D
  4C19  210600         LD HL,0006            
  4C1C  3a6fd0         LD A,(D06F)           
  4C1F  fe06           CP 06                 
  4C21  2806           JR Z,4C29             
  4C23  fe04           CP 04                 
  4C25  2801           JR Z,4C28             
  4C27  2d             DEC L                 
L0B_4C28:      ; vient de 0B:4C25
  4C28  2d             DEC L                 
L0B_4C29:      ; vient de 0B:4C21
  4C29  220fc0         LD (C00F),HL          ; _curRow
  4C2C  7d             LD A,L                
  4C2D  87             ADD A,A               
  4C2E  87             ADD A,A               
  4C2F  87             ADD A,A               
  4C30  67             LD H,A                
  4C31  2e01           LD L,01               
  4C33  227cc3         LD (C37C),HL          ; _penCol
  4C36  c9             RET                   

L0B_4C37:      ; vient de 00:3B90, 0B:4C66, 0B:4C71, 0B:5460
  4C37  cd194c         CALL 4C19             
  4C3A  cd7649         CALL 4976             
  4C3D  2837           JR Z,4C76             
  4C3F  c5             PUSH BC               
  4C40  46             LD B,(HL)             
  4C41  23             INC HL                
  4C42  cda83b         CALL 3BA8             ; _vputsn
  4C45  c1             POP BC                
  4C46  cde44c         CALL 4CE4             
  4C49  2810           JR Z,4C5B             
  4C4B  3e28           LD A,28               
  4C4D  cde23a         CALL 3AE2             ; _vputmap
  4C50  2a67d0         LD HL,(D067)          
  4C53  cd964c         CALL 4C96             
  4C56  3e29           LD A,29               
  4C58  cde23a         CALL 3AE2             ; _vputmap
L0B_4C5B:      ; vient de 0B:4C49
  4C5B  cd3c49         CALL 493C             
  4C5E  182b           JR 4C8B               

L0B_4C60:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4139
  4C60  cd194c         CALL 4C19             
  4C63  cdb63c         CALL 3CB6             
  4C66  cd374c         CALL 4C37             
  4C69  cdb63c         CALL 3CB6             
L0B_4C6C:      ; vient de 0B:4C7C
  4C6C  b7             OR A                  
  4C6D  c9             RET                   

L0B_4C6E:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:41D7
  4C6E  cd194c         CALL 4C19             
  4C71  cd374c         CALL 4C37             
  4C74  b7             OR A                  
  4C75  c9             RET                   

L0B_4C76:      ; affiche « Name= » ; vient de 0B:43C5, 0B:4C3D
  4C76  214026         LD HL,2640            
  4C79  cdd03d         CALL 3DD0             ; _puts
  4C7C  18ee           JR 4C6C               

L0B_4C7E:      ; 23 références
  4C7E  3a65d0         LD A,(D065)           
L0B_4C81:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4038
  4C81  3d             DEC A                 
L0B_4C82:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:5276
  4C82  cd2b49         CALL 492B             
  4C85  118ac0         LD DE,C08A            ; adresse de _OP1EXPM
  4C88  c32811         JP 1128               ; _MOV18

L0B_4C8B:      ; vient de 0B:4C5E
  4C8B  3e3d           LD A,3D               
L0B_4C8D:      ; vient de 0B:4CD6
  4C8D  cdb63f         CALL 3FB6             ; _putc
  4C90  c9             RET                   

L0B_4C91:      ; vient de 00:2BC4, 0B:7929
  4C91  6f             LD L,A                
  4C92  2600           LD H,00               
  4C94  1802           JR 4C98               

L0B_4C96:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4C53
  4C96  0630           LD B,30               
L0B_4C98:      ; vient de 0B:4C94
  4C98  11e803         LD DE,03E8            
  4C9B  cd0701         CALL 0107             
  4C9E  3812           JR C,4CB2             
  4CA0  cdc44c         CALL 4CC4             
  4CA3  116400         LD DE,0064            
L0B_4CA6:      ; vient de 0B:4CB8
  4CA6  cdc44c         CALL 4CC4             
  4CA9  110a00         LD DE,000A            
L0B_4CAC:      ; vient de 0B:4CC0
  4CAC  cdc44c         CALL 4CC4             
L0B_4CAF:      ; vient de 0B:4CC2
  4CAF  7d             LD A,L                
  4CB0  181b           JR 4CCD               

L0B_4CB2:      ; vient de 0B:4C9E
  4CB2  116400         LD DE,0064            
  4CB5  cd0701         CALL 0107             
  4CB8  30ec           JR NC,4CA6            
  4CBA  110a00         LD DE,000A            
  4CBD  cd0701         CALL 0107             
  4CC0  30ea           JR NC,4CAC            
  4CC2  18eb           JR 4CAF               

L0B_4CC4:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4CA0, 0B:4CA6, 0B:4CAC
  4CC4  97             SUB A                 
  4CC5  1801           JR 4CC8               

L0B_4CC7:      ; vient de 0B:4CCA
  4CC7  3c             INC A                 
L0B_4CC8:      ; vient de 0B:4CC5
  4CC8  ed52           SBC HL,DE             
  4CCA  30fb           JR NC,4CC7            
  4CCC  19             ADD HL,DE             
L0B_4CCD:      ; vient de 0B:41A2, 0B:4CB0
  4CCD  80             ADD A,B               
  4CCE  5f             LD E,A                
  4CCF  7b             LD A,E                
  4CD0  3ab4c1         LD A,(C1B4)           
  4CD3  fe0e           CP 0E                 
  4CD5  7b             LD A,E                
  4CD6  20b5           JR NZ,4C8D            
  4CD8  cde23a         CALL 3AE2             ; _vputmap
  4CDB  c9             RET                   

L0B_4CDC:      ; vient de 00:2B16, 0B:4795
  4CDC  fdcb05ee       SET 5,(IY+5)          ; textflags
  4CE0  cd4c2e         CALL 2E4C             
  4CE3  c9             RET                   

L0B_4CE4:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; 8 références
  4CE4  e5             PUSH HL               
  4CE5  2a67d0         LD HL,(D067)          
  4CE8  7c             LD A,H                
  4CE9  b5             OR L                  
  4CEA  e1             POP HL                
  4CEB  c9             RET                   

L0B_4CEC:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:413C, 0B:48B9, 0B:4E26
  4CEC  3a3ed1         LD A,(D13E)           
  4CEF  3d             DEC A                 
  4CF0  320fc0         LD (C00F),A           ; _curRow
  4CF3  cd854d         CALL 4D85             
  4CF6  cde44c         CALL 4CE4             
  4CF9  280c           JR Z,4D07             
  4CFB  cda44d         CALL 4DA4             
  4CFE  d8             RET C                 
  4CFF  fdcb0e8e       RES 1,(IY+14)         
  4D03  cdac3a         CALL 3AAC             
  4D06  c9             RET                   

L0B_4D07:      ; vient de 0B:4CF9
  4D07  cd7e4c         CALL 4C7E             
  4D0A  d7             RST 10                
  4D0B  d8             RET C                 
  4D0C  cdb71a         CALL 1AB7             
  4D0F  b7             OR A                  
  4D10  2829           JR Z,4D3B             
  4D12  cdd252         CALL 52D2             
  4D15  d7             RST 10                
  4D16  d8             RET C                 
  4D17  c5             PUSH BC               
  4D18  d5             PUSH DE               
  4D19  3e22           LD A,22               
  4D1B  cdb63f         CALL 3FB6             ; _putc
  4D1E  cd1031         CALL 3110             
  4D21  d1             POP DE                
  4D22  c1             POP BC                
  4D23  3e0a           LD A,0A               
  4D25  cd742a         CALL 2A74             
  4D28  dacd0e         JP C,0ECD             
  4D2B  cdbe3a         CALL 3ABE             
  4D2E  cddc2b         CALL 2BDC             
  4D31  cdb23a         CALL 3AB2             
  4D34  d8             RET C                 
  4D35  3e22           LD A,22               
  4D37  cdb63f         CALL 3FB6             ; _putc
  4D3A  c9             RET                   

L0B_4D3B:      ; vient de 00:2CAE, 0B:4D10
  4D3B  fdcb0e8e       RES 1,(IY+14)         
  4D3F  cd7b4d         CALL 4D7B             
  4D42  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  4D45  c8             RET Z                 
  4D46  3e7b           LD A,7B               
  4D48  cda03a         CALL 3AA0             
  4D4B  1807           JR 4D54               

L0B_4D4D:      ; vient de 0B:4D73
  4D4D  3e2c           LD A,2C               
  4D4F  cda03a         CALL 3AA0             
  4D52  3826           JR C,4D7A             
L0B_4D54:      ; vient de 0B:4D4B
  4D54  d5             PUSH DE               
  4D55  cd8438         CALL 3884             ; _ABS_MOV10TOOP1_noset
  4D58  af             XOR A                 
  4D59  2194c0         LD HL,C094            ; adresse de _OP2
  4D5C  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  4D5F  cdd10f         CALL 0FD1             
  4D62  c40e36         CALL NZ,360E          ; _ABS_MOV10B
  4D65  3e15           LD A,15               
  4D67  cdca4d         CALL 4DCA             
  4D6A  cda63a         CALL 3AA6             
  4D6D  d1             POP DE                
  4D6E  380a           JR C,4D7A             
  4D70  1b             DEC DE                
  4D71  7a             LD A,D                
  4D72  b3             OR E                  
  4D73  20d8           JR NZ,4D4D            
  4D75  3e7d           LD A,7D               
  4D77  cda03a         CALL 3AA0             
L0B_4D7A:      ; vient de 0B:4D52, 0B:4D6E
  4D7A  c9             RET                   

L0B_4D7B:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:47B2, 0B:4D3F, 0B:5089
  4D7B  eb             EX DE,HL              
  4D7C  78             LD A,B                
  4D7D  cd943d         CALL 3D94             
  4D80  47             LD B,A                
  4D81  7a             LD A,D                
  4D82  b3             OR E                  
  4D83  78             LD A,B                
  4D84  c9             RET                   

L0B_4D85:      ; vient de 00:2D2C, 0B:4CF3, 0B:7AA3
  4D85  cdf62c         CALL 2CF6             
  4D88  cd422c         CALL 2C42             
  4D8B  cdbe3a         CALL 3ABE             
  4D8E  c9             RET                   

L0B_4D8F:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:463F, 0B:4B7F, 0B:4B88, 0B:4DA4
  4D8F  cd064c         CALL 4C06             
  4D92  cdcf4b         CALL 4BCF             
  4D95  d8             RET C                 
  4D96  cd7e4c         CALL 4C7E             
  4D99  d7             RST 10                
  4D9A  d8             RET C                 
  4D9B  78             LD A,B                
  4D9C  2a67d0         LD HL,(D067)          
  4D9F  cd9c38         CALL 389C             
  4DA2  97             SUB A                 
  4DA3  c9             RET                   

L0B_4DA4:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4CFB
  4DA4  cd8f4d         CALL 4D8F             
  4DA7  d8             RET C                 
L0B_4DA8:      ; vient de 0B:5ADE, 0B:7AA9
  4DA8  3e15           LD A,15               
L0B_4DAA:      ; vient de 0B:5B0E
  4DAA  118ad1         LD DE,D18A            
  4DAD  cd9a11         CALL 119A             ; _MOVFROP1
  4DB0  2189c0         LD HL,C089            ; adresse de _OP1
  4DB3  47             LD B,A                
  4DB4  cdd10f         CALL 0FD1             
  4DB7  78             LD A,B                
  4DB8  2007           JR NZ,4DC1            
  4DBA  cdde2f         CALL 2FDE             
  4DBD  219fc0         LD HL,C09F            ; adresse de _OP3
  4DC0  c9             RET                   

L0B_4DC1:      ; vient de 0B:4DB8
  4DC1  cdbe2b         CALL 2BBE             
  4DC4  2149d1         LD HL,D149            
  4DC7  c9             RET                   

L0B_4DC8:      ; vient de 0B:4DEA, 0B:5D26, 0B:5D55, 0B:7A3C, 0B:7A4F
  4DC8  3e08           LD A,08               
L0B_4DCA:      ; vient de 0B:4D67
  4DCA  2189c0         LD HL,C089            ; adresse de _OP1
  4DCD  47             LD B,A                
  4DCE  cdd10f         CALL 0FD1             
  4DD1  78             LD A,B                
  4DD2  2007           JR NZ,4DDB            
  4DD4  cdb82b         CALL 2BB8             
  4DD7  219fc0         LD HL,C09F            ; adresse de _OP3
  4DDA  c9             RET                   

L0B_4DDB:      ; vient de 0B:4DD2
  4DDB  cdbe2b         CALL 2BBE             
  4DDE  2149d1         LD HL,D149            
  4DE1  c9             RET                   

L0B_4DE2:      ; vient de 0B:4B82, 0B:748F
  4DE2  fdcb0e8e       RES 1,(IY+14)         
  4DE6  fdcb058e       RES 1,(IY+5)          ; textEraseBelow (textflags)
  4DEA  cdc84d         CALL 4DC8             
  4DED  cdd10f         CALL 0FD1             
  4DF0  d601           SUB 01                
  4DF2  c22d5d         JP NZ,5D2D            
  4DF5  79             LD A,C                
  4DF6  fe09           CP 09                 
  4DF8  da2d5d         JP C,5D2D             
  4DFB  97             SUB A                 
  4DFC  3250d1         LD (D150),A           
  4DFF  cde83a         CALL 3AE8             ; _vputs
  4E02  3ece           LD A,CE               
  4E04  cde23a         CALL 3AE2             ; _vputmap
  4E07  cd2261         CALL 6122             
  4E0A  c9             RET                   

L0B_4E0B:      ; 14 références
  4E0B  cd5902         CALL 0259             
  4E0E  cd7a30         CALL 307A             
  4E11  cd582e         CALL 2E58             
  4E14  c9             RET                   

L0B_4E15:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4890
  4E15  cd6e30         CALL 306E             
  4E18  2003           JR NZ,4E1D            
  4E1A  33             INC SP                
  4E1B  33             INC SP                
  4E1C  c9             RET                   

L0B_4E1D:      ; vient de 0B:4E18
  4E1D  21b405         LD HL,05B4            
  4E20  cd410f         CALL 0F41             
  4E23  cd2d4e         CALL 4E2D             
  4E26  cdec4c         CALL 4CEC             
  4E29  cd670f         CALL 0F67             
  4E2C  c9             RET                   

L0B_4E2D:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4E23, 0B:5000
  4E2D  cded4e         CALL 4EED             
  4E30  cd4450         CALL 5044             
  4E33  fdcb056e       BIT 5,(IY+5)          ; textflags
  4E37  c8             RET Z                 
  4E38  df             RST 18                
  4E39  cd7e4c         CALL 4C7E             
  4E3C  cdaa10         CALL 10AA             ; _OP1TOOP3
  4E3F  cdb621         CALL 21B6             
  4E42  211e00         LD HL,001E            
  4E45  cd1a24         CALL 241A             
  4E48  cd5d50         CALL 505D             
  4E4B  d4f016         CALL NC,16F0          
  4E4E  ed4b67d0       LD BC,(D067)          
  4E52  cd8e34         CALL 348E             
  4E55  cd881d         CALL 1D88             
  4E58  cdee4b         CALL 4BEE             
  4E5B  2806           JR Z,4E63             
  4E5D  3804           JR C,4E63             
  4E5F  23             INC HL                
  4E60  226dd0         LD (D06D),HL          
L0B_4E63:      ; vient de 0B:4E5B, 0B:4E5D
  4E63  cd7e4c         CALL 4C7E             
  4E66  d7             RST 10                
  4E67  d8             RET C                 
  4E68  cf             RST 08                
  4E69  cd9619         CALL 1996             
  4E6C  fdcb1746       BIT 0,(IY+23)         
  4E70  c8             RET Z                 
  4E71  cd3c52         CALL 523C             
  4E74  cd7d4e         CALL 4E7D             
  4E77  cd5e49         CALL 495E             
  4E7A  c3da49         JP 49DA               

L0B_4E7D:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; 6 références
  4E7D  2a7bd0         LD HL,(D07B)          
  4E80  e5             PUSH HL               
  4E81  3a65d0         LD A,(D065)           
  4E84  f5             PUSH AF               
  4E85  3a80d0         LD A,(D080)           
  4E88  3c             INC A                 
  4E89  3265d0         LD (D065),A           
  4E8C  210100         LD HL,0001            
  4E8F  227bd0         LD (D07B),HL          
  4E92  3a74d0         LD A,(D074)           
  4E95  fe01           CP 01                 
  4E97  280a           JR Z,4EA3             
  4E99  fdcb1756       BIT 2,(IY+23)         
  4E9D  2809           JR Z,4EA8             
  4E9F  fdcb1796       RES 2,(IY+23)         
L0B_4EA3:      ; vient de 0B:4E97
  4EA3  cd9951         CALL 5199             
  4EA6  3800           JR C,4EA8             
L0B_4EA8:      ; vient de 0B:4E9D, 0B:4EA6
  4EA8  2165d0         LD HL,D065            
  4EAB  34             INC (HL)              
  4EAC  217bd0         LD HL,D07B            
  4EAF  34             INC (HL)              
  4EB0  3a74d0         LD A,(D074)           
  4EB3  fe02           CP 02                 
  4EB5  280a           JR Z,4EC1             
  4EB7  fdcb175e       BIT 3,(IY+23)         
  4EBB  2809           JR Z,4EC6             
  4EBD  fdcb179e       RES 3,(IY+23)         
L0B_4EC1:      ; vient de 0B:4EB5
  4EC1  cd9951         CALL 5199             
  4EC4  3800           JR C,4EC6             
L0B_4EC6:      ; vient de 0B:4EBB, 0B:4EC4
  4EC6  2165d0         LD HL,D065            
  4EC9  34             INC (HL)              
  4ECA  217bd0         LD HL,D07B            
  4ECD  34             INC (HL)              
  4ECE  3a74d0         LD A,(D074)           
  4ED1  fe03           CP 03                 
  4ED3  280a           JR Z,4EDF             
  4ED5  fdcb1766       BIT 4,(IY+23)         
  4ED9  2809           JR Z,4EE4             
  4EDB  fdcb17a6       RES 4,(IY+23)         
L0B_4EDF:      ; vient de 0B:4ED3
  4EDF  cd9951         CALL 5199             
  4EE2  3800           JR C,4EE4             
L0B_4EE4:      ; vient de 0B:4ED9, 0B:4EE2
  4EE4  f1             POP AF                
  4EE5  3265d0         LD (D065),A           
  4EE8  e1             POP HL                
  4EE9  227bd0         LD (D07B),HL          
  4EEC  c9             RET                   

L0B_4EED:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4E2D
  4EED  3a65d0         LD A,(D065)           
  4EF0  f5             PUSH AF               
  4EF1  3a80d0         LD A,(D080)           
  4EF4  3c             INC A                 
  4EF5  3265d0         LD (D065),A           
  4EF8  cdba51         CALL 51BA             
  4EFB  2018           JR NZ,4F15            
  4EFD  2165d0         LD HL,D065            
  4F00  34             INC (HL)              
  4F01  cdba51         CALL 51BA             
  4F04  200f           JR NZ,4F15            
  4F06  2165d0         LD HL,D065            
  4F09  34             INC (HL)              
  4F0A  cdba51         CALL 51BA             
  4F0D  2006           JR NZ,4F15            
  4F0F  fdcb1786       RES 0,(IY+23)         
  4F13  1804           JR 4F19               

L0B_4F15:      ; vient de 0B:4EFB, 0B:4F04, 0B:4F0D
  4F15  fdcb17c6       SET 0,(IY+23)         
L0B_4F19:      ; vient de 0B:4F13
  4F19  f1             POP AF                
  4F1A  3265d0         LD (D065),A           
  4F1D  c9             RET                   

L0B_4F1E:      ; vient de 00:2AC2
  4F1E  fdcb1d76       BIT 6,(IY+29)         
  4F22  c8             RET Z                 
  4F23  cd9f19         CALL 199F             
  4F26  c9             RET                   

L0B_4F27:      ; vient de 0B:4FA3, 0B:4FB8
  4F27  cdd95b         CALL 5BD9             
  4F2A  c8             RET Z                 
  4F2B  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  4F2E  67             LD H,A                
  4F2F  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  4F32  6f             LD L,A                
  4F33  22d5c9         LD (C9D5),HL          
  4F36  c9             RET                   

L0B_4F37:      ; vient de 00:29B4, 0B:7591, 0B:7836
  4F37  21bd4f         LD HL,4FBD            
  4F3A  cd410f         CALL 0F41             
  4F3D  fdcb0156       BIT 2,(IY+1)          
  4F41  ca2750         JP Z,5027             
  4F44  cd6e30         CALL 306E             
  4F47  ca2750         JP Z,5027             
  4F4A  fdcb0166       BIT 4,(IY+1)          
  4F4E  c22750         JP NZ,5027            
  4F51  cd342b         CALL 2B34             
  4F54  c30350         JP 5003               

L0B_4F57:      ; vient de 0B:5485
  4F57  21af4f         LD HL,4FAF            
  4F5A  cd410f         CALL 0F41             
  4F5D  fdcb0156       BIT 2,(IY+1)          
  4F61  caa94f         JP Z,4FA9             
  4F64  cd6e30         CALL 306E             
  4F67  caa94f         JP Z,4FA9             
  4F6A  fdcb0166       BIT 4,(IY+1)          
  4F6E  2039           JR NZ,4FA9            
  4F70  cdf960         CALL 60F9             
  4F73  cd8955         CALL 5589             
  4F76  1828           JR 4FA0               

L0B_4F78:      ; vient de 0B:62A1
  4F78  fdcb16ae       RES 5,(IY+22)         
  4F7C  21af4f         LD HL,4FAF            
  4F7F  cd410f         CALL 0F41             
  4F82  fdcb0156       BIT 2,(IY+1)          
  4F86  2821           JR Z,4FA9             
  4F88  2a75d0         LD HL,(D075)          
  4F8B  cd2522         CALL 2225             ; _RAM_PAGE_7
  4F8E  7e             LD A,(HL)             
  4F8F  e61f           AND 1F                
  4F91  200a           JR NZ,4F9D            
  4F93  7e             LD A,(HL)             
  4F94  e6e0           AND E0                
  4F96  eb             EX DE,HL              
  4F97  218acf         LD HL,CF8A            
  4F9A  b6             OR (HL)               
  4F9B  eb             EX DE,HL              
  4F9C  77             LD (HL),A             
L0B_4F9D:      ; vient de 0B:4F91
  4F9D  cdd462         CALL 62D4             
L0B_4FA0:      ; vient de 0B:4F76
  4FA0  cd582e         CALL 2E58             
  4FA3  cd274f         CALL 4F27             
  4FA6  c32a50         JP 502A               

L0B_4FA9:      ; vient de 0B:4F61, 0B:4F67, 0B:4F6E, 0B:4F86
  4FA9  cd0b4e         CALL 4E0B             
  4FAC  cd670f         CALL 0F67             
L0B_4FAF:      ; reprise après une erreur, filets posés en 0B:4F7C, 0B:4F57
  4FAF  cd582e         CALL 2E58             
  4FB2  212d50         LD HL,502D            
  4FB5  cd410f         CALL 0F41             
  4FB8  cd274f         CALL 4F27             
  4FBB  186d           JR 502A               

L0B_4FBD:      ; reprise après une erreur, filets posés en 0B:4FEF, 0B:4FC6, 0B:4F37
  4FBD  cd582e         CALL 2E58             
  4FC0  186b           JR 502D               

L0B_4FC2:      ; routine de contexte, rangée comme troisième routine en 0B:45A8 ; routine de contexte, rangée comme troisième routine en 0B:5071 ; vient de 0B:50D1
  4FC2  fdcb1b9e       RES 3,(IY+27)         
  4FC6  21bd4f         LD HL,4FBD            
  4FC9  cd410f         CALL 0F41             
  4FCC  fdcb0156       BIT 2,(IY+1)          
  4FD0  2855           JR Z,5027             
  4FD2  fdcb0166       BIT 4,(IY+1)          
  4FD6  204f           JR NZ,5027            
  4FD8  cd6e30         CALL 306E             
  4FDB  284a           JR Z,5027             
  4FDD  cd3e51         CALL 513E             
  4FE0  1821           JR 5003               

L0B_4FE2:      ; routine de contexte, rangée comme troisième routine en 0B:43CF ; vient de 0B:4027
  4FE2  cdc24b         CALL 4BC2             
  4FE5  c46745         CALL NZ,4567          
L0B_4FE8:      ; routine de contexte, rangée comme troisième routine en 0B:462B ; vient de 00:2B10, 0B:402C
  4FE8  fdcb1b9e       RES 3,(IY+27)         
  4FEC  cd0850         CALL 5008             
  4FEF  21bd4f         LD HL,4FBD            
  4FF2  cd410f         CALL 0F41             
  4FF5  cd6e30         CALL 306E             
  4FF8  282d           JR Z,5027             
  4FFA  fdcb0166       BIT 4,(IY+1)          
  4FFE  2027           JR NZ,5027            
  5000  cd2d4e         CALL 4E2D             
L0B_5003:      ; vient de 0B:4F54, 0B:4FE0
  5003  cd582e         CALL 2E58             
  5006  1822           JR 502A               

L0B_5008:      ; vient de 0B:4FEC, 0B:5031
  5008  fdcb08b6       RES 6,(IY+8)          
  500C  fdcb08ae       RES 5,(IY+8)          
  5010  c9             RET                   

L0B_5011:      ; routine de contexte, rangée comme troisième routine en 0B:4336 ; routine de contexte, rangée comme troisième routine en 0B:42EE
  5011  fdcb1e9e       RES 3,(IY+30)         
  5015  fdcb1e96       RES 2,(IY+30)         
  5019  fdcb128e       RES 1,(IY+18)         ; indicflags/shiftflags
L0B_501D:      ; vient de 00:2BAC
  501D  fdcb1b9e       RES 3,(IY+27)         
  5021  212d50         LD HL,502D            
  5024  cd410f         CALL 0F41             
L0B_5027:      ; 8 références
  5027  cd0b4e         CALL 4E0B             
L0B_502A:      ; vient de 0B:4FA6, 0B:4FBB, 0B:5006
  502A  cd670f         CALL 0F67             
L0B_502D:      ; reprise après une erreur, filets posés en 0B:4FB2, 0B:5021 ; vient de 00:2ADA, 0B:4FC0
  502D  fdcb1dbe       RES 7,(IY+29)         
  5031  cd0850         CALL 5008             
  5034  cd963e         CALL 3E96             
L0B_5037:      ; vient de 00:2B28
  5037  cdc106         CALL 06C1             
  503A  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  503E  cda005         CALL 05A0             
  5041  c3881d         JP 1D88               

L0B_5044:      ; vient de 00:2E52, 0B:4E30, 0B:6106, 0B:7AE4
  5044  cd1a2d         CALL 2D1A             
  5047  cdaa16         CALL 16AA             
  504A  cd2b00         CALL 002B             
  504D  cdd631         CALL 31D6             
  5050  cd1a17         CALL 171A             
  5053  cdcc0f         CALL 0FCC             
  5056  c8             RET Z                 
  5057  c39916         JP 1699               

  505A  db CDh,4Ah,23h

L0B_505D:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4E48
  505D  df             RST 18                
  505E  cde910         CALL 10E9             ; _OP3TOOP1
  5061  d7             RST 10                
  5062  c9             RET                   

L0B_5063:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4610, 0B:4617, 0B:50A0
  5063  fdcb1e96       RES 2,(IY+30)         
  5067  fdcb1e9e       RES 3,(IY+30)         
  506B  21a550         LD HL,50A5            
  506E  22a7c1         LD (C1A7),HL          
  5071  21c24f         LD HL,4FC2            
  5074  22abc1         LD (C1AB),HL          
  5077  21df43         LD HL,43DF            
  507A  22afc1         LD (C1AF),HL          
  507D  cd022d         CALL 2D02             
  5080  cd7e4c         CALL 4C7E             
  5083  d7             RST 10                
  5084  3816           JR C,509C             
L0B_5086:      ; vient de 00:2CA2
  5086  e5             PUSH HL               
  5087  c5             PUSH BC               
  5088  d5             PUSH DE               
  5089  cd7b4d         CALL 4D7B             
  508C  d1             POP DE                
  508D  c1             POP BC                
  508E  e1             POP HL                
  508F  cd2522         CALL 2225             ; _RAM_PAGE_7
  5092  7e             LD A,(HL)             
  5093  2807           JR Z,509C             
  5095  cd742a         CALL 2A74             
  5098  cd082d         CALL 2D08             
  509B  c9             RET                   

L0B_509C:      ; vient de 0B:5084, 0B:5093
  509C  cd9c2c         CALL 2C9C             
  509F  c9             RET                   

L0B_50A0:      ; vient de 0B:486C
  50A0  cd6350         CALL 5063             
  50A3  f1             POP AF                
  50A4  c1             POP BC                
L0B_50A5:      ; routine de contexte, rangée comme première routine en 0B:45A2 ; routine de contexte, rangée comme première routine en 0B:506B
  50A5  fe06           CP 06                 
  50A7  2804           JR Z,50AD             
  50A9  fe04           CP 04                 
  50AB  2013           JR NZ,50C0            
L0B_50AD:      ; vient de 0B:50A7
  50AD  cdd750         CALL 50D7             
  50B0  cdf740         CALL 40F7             
  50B3  fdcb056e       BIT 5,(IY+5)          ; textflags
  50B7  c40e41         CALL NZ,410E          
  50BA  cd7d4e         CALL 4E7D             
  50BD  c3b446         JP 46B4               

L0B_50C0:      ; vient de 0B:50AB
  50C0  fe03           CP 03                 
  50C2  c8             RET Z                 
  50C3  fdcb0e7e       BIT 7,(IY+14)         
  50C7  2003           JR NZ,50CC            
  50C9  fe16           CP 16                 
  50CB  c8             RET Z                 
L0B_50CC:      ; vient de 0B:50C7
  50CC  fec1           CP C1                 
  50CE  c2462e         JP NZ,2E46            
  50D1  cdc24f         CALL 4FC2             
  50D4  c33140         JP 4031               

L0B_50D7:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:50AD
  50D7  cd6e30         CALL 306E             
  50DA  2055           JR NZ,5131            
  50DC  cdba51         CALL 51BA             
  50DF  282d           JR Z,510E             
  50E1  3a5cd0         LD A,(D05C)           
  50E4  2a5dd0         LD HL,(D05D)          
  50E7  327ec3         LD (C37E),A           
  50EA  227fc3         LD (C37F),HL          
  50ED  3aefc3         LD A,(C3EF)           
  50F0  32f0c3         LD (C3F0),A           
  50F3  3e22           LD A,22               
  50F5  cd262d         CALL 2D26             
  50F8  d8             RET C                 
  50F9  3e22           LD A,22               
  50FB  cd262d         CALL 2D26             
  50FE  d8             RET C                 
  50FF  3a7ec3         LD A,(C37E)           
  5102  2a7fc3         LD HL,(C37F)          
  5105  cd382d         CALL 2D38             
  5108  cd3151         CALL 5131             
  510B  c37d4e         JP 4E7D               

L0B_510E:      ; vient de 0B:50DF
  510E  cd0b4e         CALL 4E0B             
  5111  cd7e4c         CALL 4C7E             
  5114  cf             RST 08                
  5115  cd9619         CALL 1996             
  5118  cd1e11         CALL 111E             ; _OP2TOOP1
  511B  d7             RST 10                
  511C  d8             RET C                 
  511D  cd0520         CALL 2005             ; _delvar
  5120  210000         LD HL,0000            
  5123  cd181f         CALL 1F18             ; _CREATERLIST
  5126  fdcb056e       BIT 5,(IY+5)          ; textflags
  512A  c43c52         CALL NZ,523C          
  512D  cd7d4e         CALL 4E7D             
  5130  c9             RET                   

L0B_5131:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:50DA, 0B:5108
  5131  21b405         LD HL,05B4            
  5134  cd410f         CALL 0F41             
  5137  cd3e51         CALL 513E             
  513A  cd670f         CALL 0F67             
  513D  c9             RET                   

L0B_513E:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4FDD, 0B:5137
  513E  cd1a2d         CALL 2D1A             
  5141  cdaa16         CALL 16AA             
  5144  cd2b00         CALL 002B             
  5147  cdd631         CALL 31D6             
  514A  cd1a17         CALL 171A             
  514D  cdd10f         CALL 0FD1             
  5150  fe0c           CP 0C                 
  5152  2809           JR Z,515D             
  5154  fe05           CP 05                 
  5156  2805           JR Z,515D             
  5158  fe04           CP 04                 
  515A  c2b00e         JP NZ,0EB0            
L0B_515D:      ; vient de 0B:5152, 0B:5156
  515D  fdcb056e       BIT 5,(IY+5)          ; textflags
  5161  c8             RET Z                 
  5162  cd3c52         CALL 523C             
  5165  df             RST 18                
  5166  cd7e4c         CALL 4C7E             
  5169  d7             RST 10                
  516A  d4f016         CALL NC,16F0          
  516D  fdcb17ae       RES 5,(IY+23)         
  5171  cdd832         CALL 32D8             
  5174  cd881d         CALL 1D88             
  5177  cd7e4c         CALL 4C7E             
  517A  d7             RST 10                
  517B  d8             RET C                 
  517C  cf             RST 08                
  517D  cd9619         CALL 1996             
  5180  3a7bd0         LD A,(D07B)           
  5183  d602           SUB 02                
  5185  3006           JR NC,518D            
  5187  fdcb1796       RES 2,(IY+23)         
  518B  180c           JR 5199               

L0B_518D:      ; vient de 0B:5185
  518D  2006           JR NZ,5195            
  518F  fdcb179e       RES 3,(IY+23)         
  5193  1804           JR 5199               

L0B_5195:      ; vient de 0B:518D
  5195  fdcb17a6       RES 4,(IY+23)         
L0B_5199:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:4EA3, 0B:4EC1, 0B:4EDF, 0B:518B, 0B:5193
  5199  cdba51         CALL 51BA             
  519C  c8             RET Z                 
  519D  2a93d2         LD HL,(D293)          
  51A0  e5             PUSH HL               
  51A1  21c751         LD HL,51C7            
  51A4  cd410f         CALL 0F41             
  51A7  cd7e4c         CALL 4C7E             
  51AA  d7             RST 10                
  51AB  cde831         CALL 31E8             
  51AE  cd431a         CALL 1A43             
  51B1  cd670f         CALL 0F67             
  51B4  e1             POP HL                
  51B5  2293d2         LD (D293),HL          
  51B8  b7             OR A                  
  51B9  c9             RET                   

L0B_51BA:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; 8 références
  51BA  cd7e4c         CALL 4C7E             
  51BD  d7             RST 10                
  51BE  3805           JR C,51C5             
  51C0  cdb71a         CALL 1AB7             
  51C3  b7             OR A                  
  51C4  c9             RET                   

L0B_51C5:      ; vient de 0B:51BE
  51C5  af             XOR A                 
  51C6  c9             RET                   

L0B_51C7:      ; reprise après une erreur, filet posé en 0B:51A1
  51C7  d1             POP DE                
  51C8  f5             PUSH AF               
  51C9  cd7c34         CALL 347C             
  51CC  f1             POP AF                
  51CD  fe8e           CP 8E                 
  51CF  281b           JR Z,51EC             
  51D1  3a7bd0         LD A,(D07B)           
  51D4  3274d0         LD (D074),A           
  51D7  cd2b00         CALL 002B             
  51DA  210000         LD HL,0000            
  51DD  2267d0         LD (D067),HL          
  51E0  226dd0         LD (D06D),HL          
  51E3  21f341         LD HL,41F3            
  51E6  22afc1         LD (C1AF),HL          
  51E9  c3160f         JP 0F16               

L0B_51EC:      ; vient de 0B:49D2, 0B:51CF
  51EC  fdcb05ee       SET 5,(IY+5)          ; textflags
  51F0  cd2b00         CALL 002B             
  51F3  37             SCF                   
  51F4  c9             RET                   

L0B_51F5:      ; 10 références
  51F5  fd7e02         LD A,(IY+2)           
  51F8  f5             PUSH AF               
  51F9  fdcb02ce       SET 1,(IY+2)          ; plotloc (plotflags/grfmodeflags)
  51FD  3a6fd0         LD A,(D06F)           
  5200  fe06           CP 06                 
  5202  280c           JR Z,5210             
  5204  fe04           CP 04                 
  5206  2004           JR NZ,520C            
  5208  3e19           LD A,19               
  520A  1806           JR 5212               

L0B_520C:      ; vient de 0B:5206
  520C  3e21           LD A,21               
  520E  1802           JR 5212               

L0B_5210:      ; vient de 0B:5202
  5210  3e11           LD A,11               
L0B_5212:      ; vient de 0B:520A, 0B:520E
  5212  cd914b         CALL 4B91             
  5215  3e38           LD A,38               
  5217  cd914b         CALL 4B91             
  521A  3e28           LD A,28               
  521C  cd9b4b         CALL 4B9B             
  521F  3e51           LD A,51               
  5221  cd9b4b         CALL 4B9B             
  5224  f1             POP AF                
  5225  fd7702         LD (IY+2),A           
  5228  c9             RET                   

  5229  cd503c         CALL 3C50             
L0B_522C:      ; vient de 0B:523A ; non atteint par le parcours
  522C  7e             LD A,(HL)             
  522D  fe20           CP 20                 
  522F  c8             RET Z                 
  5230  3a10c0         LD A,(C010)           ; _curCol
  5233  3c             INC A                 
  5234  b7             OR A                  
  5235  c8             RET Z                 
  5236  3210c0         LD (C010),A           ; _curCol
  5239  23             INC HL                
  523A  18f0           JR 522C               

L0B_523C:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; 6 références
  523C  fdcb17d6       SET 2,(IY+23)         
  5240  fdcb17de       SET 3,(IY+23)         
  5244  fdcb17e6       SET 4,(IY+23)         
  5248  c9             RET                   

L0B_5249:      ; partie de l'écran ligne des tracés (Plot1, Plot2, Plot3) en haut de l'éditeur des équations (contexte 0B:666Bh) ; vient de 0B:678B
  5249  c5             PUSH BC               
  524A  f5             PUSH AF               
  524B  3a3ed1         LD A,(D13E)           
  524E  47             LD B,A                
L0B_524F:      ; vient de 0B:525C
  524F  7e             LD A,(HL)             
  5250  23             INC HL                
  5251  b7             OR A                  
  5252  37             SCF                   
  5253  2809           JR Z,525E             
  5255  cdb63f         CALL 3FB6             ; _putc
  5258  3a0fc0         LD A,(C00F)           ; _curRow
  525B  b8             CP B                  
  525C  38f1           JR C,524F             
L0B_525E:      ; vient de 0B:5253
  525E  c1             POP BC                
  525F  78             LD A,B                
  5260  c1             POP BC                
  5261  c9             RET                   

L0B_5262:      ; éditeur de listes : noms des colonnes ; vient de 0B:4923, 0B:496C
  5262  3e01           LD A,01               
  5264  cdc052         CALL 52C0             
  5267  3a80d0         LD A,(D080)           
  526A  80             ADD A,B               
  526B  cd2b49         CALL 492B             
  526E  cd9252         CALL 5292             
  5271  c5             PUSH BC               
  5272  3a80d0         LD A,(D080)           
  5275  80             ADD A,B               
  5276  cd824c         CALL 4C82             
  5279  d7             RST 10                
  527A  3814           JR C,5290             
  527C  cdb71a         CALL 1AB7             
  527F  b7             OR A                  
  5280  280e           JR Z,5290             
  5282  c1             POP BC                
  5283  c5             PUSH BC               
  5284  cdbe52         CALL 52BE             
  5287  3ed9           LD A,D9               
  5289  fdcb059e       RES 3,(IY+5)          ; textInverse (textflags)
  528D  cde23a         CALL 3AE2             ; _vputmap
L0B_5290:      ; vient de 0B:527A, 0B:5280
  5290  c1             POP BC                
  5291  c9             RET                   

L0B_5292:      ; éditeur de listes : nom de colonne en petite police, limité à 33 points (D082h), ou ________ ; vient de 0B:526E
  5292  dde5           PUSH IX               
  5294  7e             LD A,(HL)             
  5295  b7             OR A                  
  5296  200c           JR NZ,52A4            
  5298  21da28         LD HL,28DA            
  529B  fdcb058e       RES 1,(IY+5)          ; textEraseBelow (textflags)
  529F  cde83a         CALL 3AE8             ; _vputs
  52A2  1817           JR 52BB               

L0B_52A4:      ; vient de 0B:5296
  52A4  c5             PUSH BC               
  52A5  46             LD B,(HL)             
  52A6  23             INC HL                
  52A7  3a7cc3         LD A,(C37C)           ; _penCol
  52AA  c621           ADD A,21              
  52AC  3282d0         LD (D082),A           
  52AF  fdcb1bde       SET 3,(IY+27)         
  52B3  cda83b         CALL 3BA8             ; _vputsn
  52B6  fdcb1b9e       RES 3,(IY+27)         
  52BA  c1             POP BC                
L0B_52BB:      ; vient de 0B:52A2
  52BB  dde1           POP IX                
  52BD  c9             RET                   

L0B_52BE:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:5284
  52BE  3e22           LD A,22               
L0B_52C0:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:5264
  52C0  cb40           BIT 0,B               
  52C2  2804           JR Z,52C8             
  52C4  c629           ADD A,29              
  52C6  1806           JR 52CE               

L0B_52C8:      ; vient de 0B:52C2
  52C8  cb48           BIT 1,B               
  52CA  2802           JR Z,52CE             
  52CC  c652           ADD A,52              
L0B_52CE:      ; vient de 0B:52C6, 0B:52CA
  52CE  327cc3         LD (C37C),A           ; _penCol
  52D1  c9             RET                   

L0B_52D2:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:45B9, 0B:4D12
  52D2  67             LD H,A                
  52D3  2e3f           LD L,3F               
  52D5  3e02           LD A,02               
  52D7  328ac0         LD (C08A),A           ; _OP1EXPM
  52DA  228bc0         LD (C08B),HL          ; _OP1EXPL
  52DD  c9             RET                   

L0B_52DE:      ; vient de 0B:444B, 0B:447D, 0B:46DB, 0B:4737
  52DE  fdcb1e9e       RES 3,(IY+30)         
  52E2  cd5902         CALL 0259             
  52E5  af             XOR A                 
  52E6  327dc3         LD (C37D),A           ; _penRow
  52E9  3e77           LD A,77               
  52EB  327cc3         LD (C37C),A           ; _penCol
  52EE  cdf152         CALL 52F1             
L0B_52F1:      ; `_vputmap` ; avec A = D8h ; vient de 0B:52EE
  52F1  3ed8           LD A,D8               
  52F3  cde23a         CALL 3AE2             ; _vputmap
  52F6  c9             RET                   

L0B_52F7:      ; vient de 0B:469B, 0B:5ECE
  52F7  216ffe         LD HL,FE6F            
  52FA  11cffe         LD DE,FECF            
  52FD  01e001         LD BC,01E0            
  5300  3a6fd0         LD A,(D06F)           
  5303  fe06           CP 06                 
  5305  2809           JR Z,5310             
  5307  21affd         LD HL,FDAF            
  530A  110ffe         LD DE,FE0F            
  530D  012001         LD BC,0120            
L0B_5310:      ; vient de 0B:5305
  5310  edb8           LDDR                  
  5312  c9             RET                   

L0B_5313:      ; vient de 0B:46C6, 0B:5F1B
  5313  21f0fc         LD HL,FCF0            
  5316  1190fc         LD DE,FC90            
  5319  01e001         LD BC,01E0            
  531C  3a6fd0         LD A,(D06F)           
  531F  fe06           CP 06                 
  5321  2803           JR Z,5326             
  5323  012001         LD BC,0120            
L0B_5326:      ; vient de 0B:5321
  5326  edb0           LDIR                  
  5328  c9             RET                   

L0B_5329:      ; 8 références
  5329  3a7bd0         LD A,(D07B)           
  532C  47             LD B,A                
  532D  3a7cd0         LD A,(D07C)           
L0B_5330:      ; vient de 0B:5A87
  5330  c5             PUSH BC               
  5331  3d             DEC A                 
  5332  cb27           SLA A                 
  5334  47             LD B,A                
  5335  cb27           SLA A                 
  5337  80             ADD A,B               
  5338  c609           ADD A,09              
  533A  327dc3         LD (C37D),A           ; _penRow
  533D  f1             POP AF                
  533E  3d             DEC A                 
  533F  cb27           SLA A                 
  5341  47             LD B,A                
  5342  cb27           SLA A                 
  5344  cb27           SLA A                 
  5346  cb27           SLA A                 
  5348  cb27           SLA A                 
  534A  80             ADD A,B               
  534B  80             ADD A,B               
  534C  80             ADD A,B               
  534D  80             ADD A,B               
  534E  c605           ADD A,05              
  5350  327cc3         LD (C37C),A           ; _penCol
  5353  c34a61         JP 614A               

L0B_5356:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:41AC
  5356  f5             PUSH AF               
  5357  f5             PUSH AF               
  5358  3a6fd0         LD A,(D06F)           
  535B  fe06           CP 06                 
  535D  280a           JR Z,5369             
  535F  fe04           CP 04                 
  5361  2004           JR NZ,5367            
  5363  3e05           LD A,05               
  5365  1802           JR 5369               

L0B_5367:      ; vient de 0B:5361
  5367  3e04           LD A,04               
L0B_5369:      ; vient de 0B:535D, 0B:5365
  5369  4f             LD C,A                
  536A  3a0fc0         LD A,(C00F)           ; _curRow
  536D  b9             CP C                  
  536E  2015           JR NZ,5385            
  5370  f1             POP AF                
  5371  3009           JR NC,537C            
  5373  3a0fc0         LD A,(C00F)           ; _curRow
  5376  3c             INC A                 
  5377  320fc0         LD (C00F),A           ; _curRow
  537A  180a           JR 5386               

L0B_537C:      ; vient de 0B:5371
  537C  3a0fc0         LD A,(C00F)           ; _curRow
  537F  3d             DEC A                 
  5380  320fc0         LD (C00F),A           ; _curRow
  5383  1801           JR 5386               

L0B_5385:      ; vient de 0B:536E
  5385  f1             POP AF                
L0B_5386:      ; vient de 0B:537A, 0B:5383
  5386  f1             POP AF                
  5387  c9             RET                   

L0B_5388:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:41A9
  5388  f5             PUSH AF               
  5389  f5             PUSH AF               
  538A  217cd0         LD HL,D07C            
  538D  7e             LD A,(HL)             
  538E  4f             LD C,A                
  538F  216fd0         LD HL,D06F            
  5392  7e             LD A,(HL)             
  5393  b9             CP C                  
  5394  2804           JR Z,539A             
  5396  3d             DEC A                 
  5397  b9             CP C                  
  5398  2025           JR NZ,53BF            
L0B_539A:      ; vient de 0B:5394
  539A  f1             POP AF                
  539B  3808           JR C,53A5             
  539D  0d             DEC C                 
  539E  0d             DEC C                 
  539F  217cd0         LD HL,D07C            
  53A2  71             LD (HL),C             
  53A3  181b           JR 53C0               

L0B_53A5:      ; vient de 0B:539B
  53A5  216cd0         LD HL,D06C            
  53A8  7e             LD A,(HL)             
  53A9  b9             CP C                  
  53AA  2814           JR Z,53C0             
  53AC  3812           JR C,53C0             
  53AE  2166d0         LD HL,D066            
  53B1  7e             LD A,(HL)             
  53B2  91             SUB C                 
  53B3  280b           JR Z,53C0             
  53B5  3809           JR C,53C0             
  53B7  0c             INC C                 
  53B8  0c             INC C                 
  53B9  217cd0         LD HL,D07C            
  53BC  71             LD (HL),C             
  53BD  1801           JR 53C0               

L0B_53BF:      ; vient de 0B:5398
  53BF  f1             POP AF                
L0B_53C0:      ; 6 références
  53C0  f1             POP AF                
  53C1  c9             RET                   

L0B_53C2:      ; vient de 0B:41D4, 0B:5E42
  53C2  2a0fc0         LD HL,(C00F)          ; _curRow
  53C5  e5             PUSH HL               
  53C6  3a6fd0         LD A,(D06F)           
  53C9  fe06           CP 06                 
  53CB  280a           JR Z,53D7             
  53CD  fe04           CP 04                 
  53CF  2004           JR NZ,53D5            
  53D1  3e05           LD A,05               
  53D3  1802           JR 53D7               

L0B_53D5:      ; vient de 0B:53CF
  53D5  3e04           LD A,04               
L0B_53D7:      ; vient de 0B:53CB, 0B:53D3
  53D7  320fc0         LD (C00F),A           ; _curRow
  53DA  97             SUB A                 
  53DB  3210c0         LD (C010),A           ; _curCol
  53DE  0614           LD B,14               
  53E0  21a3d2         LD HL,D2A3            
L0B_53E3:      ; vient de 0B:53E8
  53E3  7e             LD A,(HL)             
  53E4  23             INC HL                
  53E5  cdb63f         CALL 3FB6             ; _putc
  53E8  10f9           DJNZ 53E3             
  53EA  7e             LD A,(HL)             
  53EB  cdc83c         CALL 3CC8             ; _putmap
  53EE  e1             POP HL                
  53EF  220fc0         LD (C00F),HL          ; _curRow
  53F2  c9             RET                   

L0B_53F3:      ; vient de 0B:41B4, 0B:5DD5
  53F3  216fd0         LD HL,D06F            
  53F6  7e             LD A,(HL)             
  53F7  fe06           CP 06                 
  53F9  280a           JR Z,5405             
  53FB  fe04           CP 04                 
  53FD  2004           JR NZ,5403            
  53FF  3e05           LD A,05               
  5401  1802           JR 5405               

L0B_5403:      ; vient de 0B:53FD
  5403  3e04           LD A,04               
L0B_5405:      ; vient de 0B:53F9, 0B:5401
  5405  6f             LD L,A                
  5406  2615           LD H,15               
  5408  cd7816         CALL 1678             
  540B  11f9c0         LD DE,C0F9            ; adresse de _textShadow
  540E  19             ADD HL,DE             
  540F  11a3d2         LD DE,D2A3            
  5412  011500         LD BC,0015            
  5415  edb0           LDIR                  
  5417  c9             RET                   

  5418  2a0fc0         LD HL,(C00F)          ; _curRow
  541B  e5             PUSH HL               
  541C  216fd0         LD HL,D06F            
  541F  7e             LD A,(HL)             
  5420  210fc0         LD HL,C00F            ; adresse de _curRow
  5423  77             LD (HL),A             
  5424  af             XOR A                 
  5425  23             INC HL                
  5426  77             LD (HL),A             
  5427  3e20           LD A,20               
  5429  0615           LD B,15               
L0B_542B:      ; vient de 0B:542E ; non atteint par le parcours
  542B  cdb63f         CALL 3FB6             ; _putc
  542E  10fb           DJNZ 542B             
  5430  e1             POP HL                
  5431  220fc0         LD (C00F),HL          ; _curRow
  5434  c9             RET                   

L0B_5435:      ; vient de 0B:4414
  5435  2189c0         LD HL,C089            ; adresse de _OP1
  5438  11a3d2         LD DE,D2A3            
  543B  010a00         LD BC,000A            
  543E  edb0           LDIR                  
  5440  c9             RET                   

L0B_5441:      ; vient de 0B:4432
  5441  1189c0         LD DE,C089            ; adresse de _OP1
  5444  21a3d2         LD HL,D2A3            
  5447  010a00         LD BC,000A            
  544A  edb0           LDIR                  
  544C  c9             RET                   

L0B_544D:      ; vient de 0B:43E7
  544D  cd0e2d         CALL 2D0E             
  5450  2a0fc0         LD HL,(C00F)          ; _curRow
  5453  e5             PUSH HL               
  5454  cd5e49         CALL 495E             
  5457  cdda49         CALL 49DA             
  545A  cdfb48         CALL 48FB             
  545D  cd194c         CALL 4C19             
  5460  cd374c         CALL 4C37             
  5463  cd6941         CALL 4169             
  5466  e1             POP HL                
  5467  220fc0         LD (C00F),HL          ; _curRow
  546A  fdcb0156       BIT 2,(IY+1)          
  546E  2006           JR NZ,5476            
  5470  fdcb0ce6       SET 4,(IY+12)         ; curLock (curflags)
  5474  1804           JR 547A               

L0B_5476:      ; vient de 0B:546E
  5476  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
L0B_547A:      ; routine de contexte, rangée comme sixième routine en 0B:431A ; routine de contexte, rangée comme sixième routine en 0B:42F7 ; routine de contexte, rangée comme sixième routine en 0B:43A8 ; routine de contexte, rangée comme sixième routine en 0B:43EE ; routine de contexte, rangée comme sixième routine en 0B:441E ; vient de 0B:5474
  547A  c9             RET                   

L0B_547B:      ; vient de 0B:5961
  547B  fdcb1646       BIT 0,(IY+22)         
  547F  c8             RET Z                 
  5480  af             XOR A                 
  5481  321ec9         LD (C91E),A           
  5484  c9             RET                   

L0B_5485:      ; vient de 0B:6033, 0B:60D6
  5485  cd574f         CALL 4F57             
L0B_5488:      ; installe le contexte 0B:5DA2h : table de valeurs (TABLE) ; vient de 00:3F4A, 0B:62A4
  5488  210000         LD HL,0000            
  548B  22e1c8         LD (C8E1),HL          
  548E  fdcb16b6       RES 6,(IY+22)         
  5492  fdcb16ae       RES 5,(IY+22)         
  5496  21a25d         LD HL,5DA2            
  5499  cdd107         CALL 07D1             
  549C  cdee3d         CALL 3DEE             ; _clrScrn
  549F  cd963e         CALL 3E96             
  54A2  21c554         LD HL,54C5            
  54A5  22b1c1         LD (C1B1),HL          
  54A8  cd1864         CALL 6418             
  54AB  cdf63b         CALL 3BF6             
  54AE  21c95d         LD HL,5DC9            
  54B1  22b1c1         LD (C1B1),HL          
  54B4  3e06           LD A,06               
  54B6  326fd0         LD (D06F),A           
  54B9  cd2063         CALL 6320             
L0B_54BC:      ; vient de 0B:6205
  54BC  cde954         CALL 54E9             
  54BF  cd5859         CALL 5958             
L0B_54C2:      ; vient de 0B:54CC
  54C2  c3ea40         JP 40EA               

L0B_54C5:      ; routine de contexte, rangée comme sixième routine en 0B:54A2
  54C5  c9             RET                   

L0B_54C6:      ; installe le contexte 0B:5DA2h : table de valeurs (TABLE) ; 9 références
  54C6  21a25d         LD HL,5DA2            
  54C9  cddc07         CALL 07DC             
  54CC  18f4           JR 54C2               

L0B_54CE:      ; vient de 00:3326
  54CE  fdcb16e6       SET 4,(IY+22)         
  54D2  210000         LD HL,0000            
  54D5  22e1c8         LD (C8E1),HL          
  54D8  cda363         CALL 63A3             
  54DB  fdcb0d96       RES 2,(IY+13)         ; appAutoScroll (appflags)
  54DF  cd2063         CALL 6320             
  54E2  cde954         CALL 54E9             
  54E5  cd5859         CALL 5958             
  54E8  c9             RET                   

L0B_54E9:      ; vient de 0B:54BC, 0B:54E2
  54E9  97             SUB A                 
  54EA  323dd1         LD (D13D),A           
  54ED  c9             RET                   

L0B_54EE:      ; vient de 0B:5967, 0B:5999
  54EE  cd535e         CALL 5E53             
  54F1  282c           JR Z,551F             
  54F3  2120c9         LD HL,C920            
  54F6  0e06           LD C,06               
  54F8  110a00         LD DE,000A            
  54FB  3a1ec9         LD A,(C91E)           
  54FE  b7             OR A                  
  54FF  280e           JR Z,550F             
  5501  fe06           CP 06                 
  5503  305e           JR NC,5563            
  5505  47             LD B,A                
  5506  3e02           LD A,02               
L0B_5508:      ; vient de 0B:550C
  5508  cb27           SLA A                 
  550A  19             ADD HL,DE             
  550B  0d             DEC C                 
  550C  10fa           DJNZ 5508             
  550E  3d             DEC A                 
L0B_550F:      ; vient de 0B:54FF
  550F  32d4c9         LD (C9D4),A           
  5512  79             LD A,C                
  5513  cb27           SLA A                 
  5515  cb27           SLA A                 
  5517  cb27           SLA A                 
  5519  81             ADD A,C               
  551A  81             ADD A,C               
  551B  47             LD B,A                
  551C  c38355         JP 5583               

L0B_551F:      ; vient de 0B:54F1, 0B:5F21
  551F  21edc8         LD HL,C8ED            
  5522  e7             RST 20                
  5523  cd7e10         CALL 107E             ; _OP1TOOP4
  5526  2120c9         LD HL,C920            
  5529  0606           LD B,06               
  552B  c5             PUSH BC               
  552C  e5             PUSH HL               
  552D  e5             PUSH HL               
  552E  180c           JR 553C               

L0B_5530:      ; vient de 0B:5561
  5530  c5             PUSH BC               
  5531  d5             PUSH DE               
  5532  e5             PUSH HL               
  5533  cddf10         CALL 10DF             ; _OP4TOOP1
  5536  cd6417         CALL 1764             
  5539  cd7e10         CALL 107E             ; _OP1TOOP4
L0B_553C:      ; vient de 0B:552E
  553C  216955         LD HL,5569            
  553F  cd410f         CALL 0F41             
  5542  cd1216         CALL 1612             
  5545  210dc9         LD HL,C90D            
  5548  cd9411         CALL 1194             ; _MOV10TOOP2
  554B  ef             RST 28                
  554C  21f7c8         LD HL,C8F7            
  554F  cd9411         CALL 1194             ; _MOV10TOOP2
  5552  f7             RST 30                
  5553  cd1216         CALL 1612             
  5556  cd670f         CALL 0F67             
  5559  d1             POP DE                
L0B_555A:      ; vient de 0B:556B
  555A  d1             POP DE                
  555B  d5             PUSH DE               
  555C  cd9a11         CALL 119A             ; _MOVFROP1
  555F  e1             POP HL                
  5560  c1             POP BC                
  5561  10cd           DJNZ 5530             
L0B_5563:      ; vient de 0B:5503
  5563  3eff           LD A,FF               
  5565  32d4c9         LD (C9D4),A           
  5568  c9             RET                   

L0B_5569:      ; reprise après une erreur, filet posé en 0B:553C
  5569  e1             POP HL                
  556A  e7             RST 20                
  556B  18ed           JR 555A               

L0B_556D:      ; vient de 0B:5833
  556D  3eff           LD A,FF               
  556F  3289c0         LD (C089),A           ; _OP1
  5572  c9             RET                   

  5573  db 3Ah,89h,C0h,FEh,FFh,C9h

L0B_5579:      ; vient de 0B:55BC, 0B:5F61, 0B:5FCC, 0B:61B0, 0B:61BB
  5579  215cc9         LD HL,C95C            
  557C  0678           LD B,78               
  557E  1803           JR 5583               

L0B_5580:      ; vient de 0B:5704, 0B:5711, 0B:571E
  5580  19             ADD HL,DE             
  5581  060a           LD B,0A               
L0B_5583:      ; 6 références
  5583  97             SUB A                 
L0B_5584:      ; vient de 0B:5586
  5584  77             LD (HL),A             
  5585  23             INC HL                
  5586  10fc           DJNZ 5584             
  5588  c9             RET                   

L0B_5589:      ; vient de 0B:4F73, 0B:6025, 0B:607C, 0B:60B4
  5589  3a1ac9         LD A,(C91A)           
  558C  1806           JR 5594               

L0B_558E:      ; vient de 0B:5EE1
  558E  3e01           LD A,01               
  5590  1802           JR 5594               

L0B_5592:      ; vient de 0B:5F27
  5592  3e06           LD A,06               
L0B_5594:      ; vient de 0B:558C, 0B:5590
  5594  2a1bc9         LD HL,(C91B)          
  5597  e5             PUSH HL               
  5598  2a19c9         LD HL,(C919)          
  559B  e5             PUSH HL               
  559C  321ac9         LD (C91A),A           
  559F  cd865b         CALL 5B86             
  55A2  2815           JR Z,55B9             
  55A4  3219c9         LD (C919),A           
  55A7  3e01           LD A,01               
  55A9  cdb358         CALL 58B3             
  55AC  cd155c         CALL 5C15             
  55AF  2808           JR Z,55B9             
  55B1  3219c9         LD (C919),A           
  55B4  3e02           LD A,02               
  55B6  cdb358         CALL 58B3             
L0B_55B9:      ; vient de 0B:55A2, 0B:55AF
  55B9  c3825c         JP 5C82               

L0B_55BC:      ; vient de 0B:596D, 0B:599F
  55BC  cd7955         CALL 5579             
  55BF  af             XOR A                 
  55C0  32d4c9         LD (C9D4),A           
  55C3  cd4157         CALL 5741             
  55C6  cd4857         CALL 5748             
  55C9  c9             RET                   

L0B_55CA:      ; vient de 0B:596A, 0B:599C
  55CA  cd602f         CALL 2F60             
  55CD  cd2157         CALL 5721             
  55D0  3218c9         LD (C918),A           
  55D3  c9             RET                   

L0B_55D4:      ; partie de l'écran table de valeurs (TABLE) (contexte 0B:5DA2h) ; vient de 0B:5FEA
  55D4  215cc9         LD HL,C95C            
  55D7  1198c9         LD DE,C998            
  55DA  1806           JR 55E2               

L0B_55DC:      ; partie de l'écran table de valeurs (TABLE) (contexte 0B:5DA2h) ; vient de 0B:5F7A
  55DC  115cc9         LD DE,C95C            
  55DF  2198c9         LD HL,C998            
L0B_55E2:      ; vient de 0B:55DA
  55E2  013c00         LD BC,003C            
  55E5  edb0           LDIR                  
  55E7  c9             RET                   

L0B_55E8:      ; vient de 0B:5ED1
  55E8  11d3c9         LD DE,C9D3            
  55EB  21c9c9         LD HL,C9C9            
  55EE  01aa00         LD BC,00AA            
  55F1  edb8           LDDR                  
  55F3  3ad4c9         LD A,(C9D4)           
  55F6  cb27           SLA A                 
  55F8  32d4c9         LD (C9D4),A           
  55FB  c3f756         JP 56F7               

L0B_55FE:      ; vient de 0B:566B, 0B:5F1E
  55FE  1120c9         LD DE,C920            
  5601  212ac9         LD HL,C92A            
  5604  01aa00         LD BC,00AA            
  5607  edb0           LDIR                  
  5609  3ad4c9         LD A,(C9D4)           
  560C  cb27           SLA A                 
  560E  32d4c9         LD (C9D4),A           
  5611  c3f256         JP 56F2               

L0B_5614:      ; partie de l'écran table de valeurs (TABLE) (contexte 0B:5DA2h) ; vient de 0B:6019
  5614  3a1ac9         LD A,(C91A)           
  5617  fe06           CP 06                 
  5619  281f           JR Z,563A             
  561B  11d3c9         LD DE,C9D3            
  561E  21c9c9         LD HL,C9C9            
  5621  cdc656         CALL 56C6             
  5624  c5             PUSH BC               
  5625  edb8           LDDR                  
  5627  1197c9         LD DE,C997            
  562A  218dc9         LD HL,C98D            
  562D  c1             POP BC                
  562E  c5             PUSH BC               
  562F  edb8           LDDR                  
  5631  115bc9         LD DE,C95B            
  5634  2151c9         LD HL,C951            
  5637  c1             POP BC                
  5638  edb8           LDDR                  
L0B_563A:      ; vient de 0B:5619
  563A  3a1ac9         LD A,(C91A)           
  563D  b7             OR A                  
  563E  280b           JR Z,564B             
  5640  3d             DEC A                 
  5641  2808           JR Z,564B             
  5643  47             LD B,A                
  5644  97             SUB A                 
L0B_5645:      ; vient de 0B:5649
  5645  cb27           SLA A                 
  5647  c601           ADD A,01              
  5649  10fa           DJNZ 5645             
L0B_564B:      ; vient de 0B:563E, 0B:5641
  564B  21d4c9         LD HL,C9D4            
  564E  47             LD B,A                
  564F  7e             LD A,(HL)             
  5650  a0             AND B                 
  5651  4f             LD C,A                
  5652  78             LD A,B                
  5653  eeff           XOR FF                
  5655  a6             AND (HL)              
  5656  cb27           SLA A                 
  5658  b1             OR C                  
  5659  77             LD (HL),A             
  565A  cd6a58         CALL 586A             
  565D  b6             OR (HL)               
  565E  77             LD (HL),A             
  565F  cddf56         CALL 56DF             
  5662  cded56         CALL 56ED             
  5665  c9             RET                   

L0B_5666:      ; partie de l'écran table de valeurs (TABLE) (contexte 0B:5DA2h) ; vient de 0B:6002
  5666  3a1ac9         LD A,(C91A)           
  5669  fe01           CP 01                 
  566B  2891           JR Z,55FE             
  566D  fe06           CP 06                 
  566F  3028           JR NC,5699            
  5671  cdc656         CALL 56C6             
  5674  c5             PUSH BC               
  5675  115cc9         LD DE,C95C            
  5678  2152c9         LD HL,C952            
  567B  cdbe56         CALL 56BE             
  567E  edb0           LDIR                  
  5680  1198c9         LD DE,C998            
  5683  218ec9         LD HL,C98E            
  5686  c1             POP BC                
  5687  cdbe56         CALL 56BE             
  568A  c5             PUSH BC               
  568B  edb0           LDIR                  
  568D  11d4c9         LD DE,C9D4            
  5690  21cac9         LD HL,C9CA            
  5693  c1             POP BC                
  5694  cdbe56         CALL 56BE             
  5697  edb0           LDIR                  
L0B_5699:      ; vient de 0B:566F
  5699  cdf256         CALL 56F2             
  569C  21d4c9         LD HL,C9D4            
  569F  3a1ac9         LD A,(C91A)           
  56A2  b7             OR A                  
  56A3  280b           JR Z,56B0             
  56A5  3d             DEC A                 
  56A6  2808           JR Z,56B0             
  56A8  47             LD B,A                
  56A9  97             SUB A                 
L0B_56AA:      ; vient de 0B:56AE
  56AA  cb27           SLA A                 
  56AC  c601           ADD A,01              
  56AE  10fa           DJNZ 56AA             
L0B_56B0:      ; vient de 0B:56A3, 0B:56A6
  56B0  47             LD B,A                
  56B1  eeff           XOR FF                
  56B3  4f             LD C,A                
  56B4  7e             LD A,(HL)             
  56B5  a0             AND B                 
  56B6  47             LD B,A                
  56B7  7e             LD A,(HL)             
  56B8  cb3f           SRL A                 
  56BA  a1             AND C                 
  56BB  b0             OR B                  
  56BC  77             LD (HL),A             
  56BD  c9             RET                   

L0B_56BE:      ; partie de l'écran table de valeurs (TABLE) (contexte 0B:5DA2h) ; vient de 0B:567B, 0B:5687, 0B:5694
  56BE  97             SUB A                 
  56BF  ed42           SBC HL,BC             
  56C1  eb             EX DE,HL              
  56C2  97             SUB A                 
  56C3  ed42           SBC HL,BC             
  56C5  c9             RET                   

L0B_56C6:      ; partie de l'écran table de valeurs (TABLE) (contexte 0B:5DA2h) ; vient de 0B:5621, 0B:5671
  56C6  47             LD B,A                
  56C7  3e06           LD A,06               
  56C9  90             SUB B                 
  56CA  87             ADD A,A               
  56CB  47             LD B,A                
  56CC  87             ADD A,A               
  56CD  87             ADD A,A               
  56CE  80             ADD A,B               
  56CF  4f             LD C,A                
  56D0  0600           LD B,00               
  56D2  c9             RET                   

L0B_56D3:      ; vient de 0B:56E5, 0B:56ED, 0B:5C68
  56D3  3a1ac9         LD A,(C91A)           
  56D6  3d             DEC A                 
  56D7  6f             LD L,A                
  56D8  2600           LD H,00               
  56DA  cdbd0f         CALL 0FBD             
  56DD  eb             EX DE,HL              
  56DE  c9             RET                   

L0B_56DF:      ; partie de l'écran table de valeurs (TABLE) (contexte 0B:5DA2h) ; vient de 0B:565F
  56DF  cd2112         CALL 1221             ; _OP1SET0
  56E2  1120c9         LD DE,C920            
  56E5  cdd356         CALL 56D3             
  56E8  19             ADD HL,DE             
  56E9  eb             EX DE,HL              
  56EA  c39a11         JP 119A               ; _MOVFROP1

L0B_56ED:      ; vient de 0B:5662, 0B:611E
  56ED  cdd356         CALL 56D3             
  56F0  1815           JR 5707               

L0B_56F2:      ; vient de 0B:5611, 0B:5699
  56F2  113200         LD DE,0032            
  56F5  1803           JR 56FA               

L0B_56F7:      ; vient de 0B:55FB
  56F7  110000         LD DE,0000            
L0B_56FA:      ; vient de 0B:56F5
  56FA  d5             PUSH DE               
  56FB  ed5be1c8       LD DE,(C8E1)          
  56FF  2120c9         LD HL,C920            
  5702  19             ADD HL,DE             
  5703  d1             POP DE                
  5704  cd8055         CALL 5580             
L0B_5707:      ; vient de 0B:56F0
  5707  d5             PUSH DE               
  5708  ed5be1c8       LD DE,(C8E1)          
  570C  215cc9         LD HL,C95C            
  570F  19             ADD HL,DE             
  5710  d1             POP DE                
  5711  cd8055         CALL 5580             
  5714  d5             PUSH DE               
  5715  ed5be1c8       LD DE,(C8E1)          
  5719  2198c9         LD HL,C998            
  571C  19             ADD HL,DE             
  571D  d1             POP DE                
  571E  c38055         JP 5580               

L0B_5721:      ; vient de 0B:55CD, 0B:5BA8, 0B:5BEC, 0B:5C07, 0B:5C23
  5721  2aa8d1         LD HL,(D1A8)          
  5724  228dd2         LD (D28D),HL          
  5727  c9             RET                   

L0B_5728:      ; 12 références
  5728  fdcb0276       BIT 6,(IY+2)          ; grfparamm (plotflags/grfmodeflags)
  572C  c9             RET                   

L0B_572D:      ; vient de 0B:61B6, 0B:6243
  572D  cd865b         CALL 5B86             
  5730  c8             RET Z                 
  5731  f5             PUSH AF               
  5732  3e01           LD A,01               
  5734  321bc9         LD (C91B),A           
  5737  f1             POP AF                
  5738  cd6357         CALL 5763             
  573B  3e02           LD A,02               
  573D  321bc9         LD (C91B),A           
  5740  c9             RET                   

L0B_5741:      ; vient de 0B:55C3
  5741  3e01           LD A,01               
  5743  321bc9         LD (C91B),A           
  5746  1824           JR 576C               

L0B_5748:      ; vient de 0B:55C6, 0B:5F6C, 0B:5FDB, 0B:61C8, 0B:624B
  5748  3e02           LD A,02               
  574A  321bc9         LD (C91B),A           
  574D  cdd95b         CALL 5BD9             
  5750  c8             RET Z                 
  5751  cd2857         CALL 5728             
  5754  2808           JR Z,575E             
  5756  218bc0         LD HL,C08B            ; adresse de _OP1EXPL
  5759  cbc6           SET 0,(HL)            
  575B  3c             INC A                 
  575C  1805           JR 5763               

L0B_575E:      ; vient de 0B:5754
  575E  cd062f         CALL 2F06             
  5761  b7             OR A                  
  5762  c8             RET Z                 
L0B_5763:      ; vient de 0B:5738, 0B:575C
  5763  2a19c9         LD HL,(C919)          
  5766  e5             PUSH HL               
  5767  3219c9         LD (C919),A           
  576A  180d           JR 5779               

L0B_576C:      ; vient de 0B:5746
  576C  3219c9         LD (C919),A           
L0B_576F:      ; 9 références
  576F  2a19c9         LD HL,(C919)          
  5772  e5             PUSH HL               
  5773  cdd95b         CALL 5BD9             
  5776  caf557         JP Z,57F5             
L0B_5779:      ; vient de 0B:576A
  5779  97             SUB A                 
  577A  321ac9         LD (C91A),A           
  577D  0606           LD B,06               
  577F  2120c9         LD HL,C920            
L0B_5782:      ; vient de 0B:57F2
  5782  c5             PUSH BC               
  5783  e5             PUSH HL               
  5784  211ac9         LD HL,C91A            
  5787  34             INC (HL)              
  5788  cd4f22         CALL 224F             
  578B  cdca10         CALL 10CA             ; _OP1TOOP2
  578E  e1             POP HL                
  578F  e7             RST 20                
  5790  e5             PUSH HL               
  5791  cd875d         CALL 5D87             
  5794  3856           JR C,57EC             
  5796  2854           JR Z,57EC             
  5798  2a93d2         LD HL,(D293)          
  579B  e5             PUSH HL               
  579C  21fd57         LD HL,57FD            
  579F  cd410f         CALL 0F41             
  57A2  cd5458         CALL 5854             
  57A5  cd4a22         CALL 224A             
  57A8  cd670f         CALL 0F67             
  57AB  210100         LD HL,0001            
  57AE  22aad1         LD (D1AA),HL          
  57B1  fdcb03ce       SET 1,(IY+3)          ; graphflags
  57B5  af             XOR A                 
  57B6  32dec9         LD (C9DE),A           
  57B9  210158         LD HL,5801            
  57BC  cd410f         CALL 0F41             
  57BF  cde831         CALL 31E8             
  57C2  210000         LD HL,0000            
  57C5  2225ce         LD (CE25),HL          
  57C8  cd8036         CALL 3680             
  57CB  cd670f         CALL 0F67             
  57CE  fdcb038e       RES 1,(IY+3)          ; graphflags
  57D2  21fd57         LD HL,57FD            
  57D5  cd410f         CALL 0F41             
  57D8  cd3759         CALL 5937             
  57DB  cd4658         CALL 5846             
  57DE  af             XOR A                 
  57DF  32dec9         LD (C9DE),A           
  57E2  cd670f         CALL 0F67             
  57E5  e1             POP HL                
  57E6  2293d2         LD (D293),HL          
  57E9  cd3a58         CALL 583A             
L0B_57EC:      ; vient de 0B:5794, 0B:5796, 0B:580B
  57EC  cddb21         CALL 21DB             
  57EF  e1             POP HL                
  57F0  c1             POP BC                
  57F1  05             DEC B                 
  57F2  c28257         JP NZ,5782            
L0B_57F5:      ; vient de 0B:5776
  57F5  e1             POP HL                
  57F6  2219c9         LD (C919),HL          
  57F9  cd1c2e         CALL 2E1C             
  57FC  c9             RET                   

L0B_57FD:      ; reprise après une erreur, filets posés en 0B:579C, 0B:57D2
  57FD  cbbf           RES 7,A               
  57FF  1803           JR 5804               

L0B_5801:      ; reprise après une erreur, filet posé en 0B:57B9
  5801  cddb21         CALL 21DB             
L0B_5804:      ; vient de 0B:57FF
  5804  e1             POP HL                
  5805  2293d2         LD (D293),HL          
  5808  cd0d58         CALL 580D             
  580B  18df           JR 57EC               

L0B_580D:      ; vient de 0B:5808, 0B:5932
  580D  fdcb038e       RES 1,(IY+3)          ; graphflags
  5811  cd4658         CALL 5846             
  5814  3281c3         LD (C381),A           
  5817  cb7f           BIT 7,A               
  5819  2806           JR Z,5821             
  581B  fe86           CP 86                 
  581D  3814           JR C,5833             
  581F  1804           JR 5825               

L0B_5821:      ; vient de 0B:5819
  5821  fe06           CP 06                 
  5823  380e           JR C,5833             
L0B_5825:      ; vient de 0B:581F
  5825  fdcb16ce       SET 1,(IY+22)         
  5829  fdcb1776       BIT 6,(IY+23)         
  582D  c4bb63         CALL NZ,63BB          
  5830  c3160f         JP 0F16               

L0B_5833:      ; vient de 0B:581D, 0B:5823
  5833  cd6d55         CALL 556D             
  5836  af             XOR A                 
  5837  32dec9         LD (C9DE),A           
L0B_583A:      ; vient de 0B:57E9, 0B:5915
  583A  fdcb168e       RES 1,(IY+22)         
  583E  cd8958         CALL 5889             
  5841  eb             EX DE,HL              
  5842  cd9a11         CALL 119A             ; _MOVFROP1
  5845  c9             RET                   

L0B_5846:      ; vient de 0B:57DB, 0B:5811, 0B:5907
  5846  fdcb0386       RES 0,(IY+3)          ; graphdraw (graphflags)
  584A  fdcb1656       BIT 2,(IY+22)         
  584E  c8             RET Z                 
  584F  fdcb03c6       SET 0,(IY+3)          ; graphdraw (graphflags)
  5853  c9             RET                   

L0B_5854:      ; vient de 0B:57A2, 0B:58C0
  5854  fdcb1696       RES 2,(IY+22)         
  5858  fdcb0346       BIT 0,(IY+3)          ; graphdraw (graphflags)
  585C  c8             RET Z                 
  585D  fdcb16d6       SET 2,(IY+22)         
  5861  c9             RET                   

  5862  cd7358         CALL 5873             
  5865  eeff           XOR FF                
  5867  a6             AND (HL)              
  5868  77             LD (HL),A             
  5869  c9             RET                   

L0B_586A:      ; partie de l'écran table de valeurs (TABLE) (contexte 0B:5DA2h) ; vient de 0B:565A
  586A  3a1ac9         LD A,(C91A)           
  586D  21d4c9         LD HL,C9D4            
  5870  47             LD B,A                
  5871  180a           JR 587D               

L0B_5873:      ; vient de 0B:5862, 0B:5883
  5873  2a19c9         LD HL,(C919)          
  5876  44             LD B,H                
  5877  2600           LD H,00               
  5879  11d4c9         LD DE,C9D4            
  587C  19             ADD HL,DE             
L0B_587D:      ; vient de 0B:5871
  587D  3e80           LD A,80               
L0B_587F:      ; vient de 0B:5880
  587F  07             RLCA                  
  5880  10fd           DJNZ 587F             
  5882  c9             RET                   

L0B_5883:      ; vient de 0B:6111
  5883  cd7358         CALL 5873             
  5886  b6             OR (HL)               
  5887  77             LD (HL),A             
  5888  c9             RET                   

L0B_5889:      ; vient de 0B:583E, 0B:5D83, 0B:6114
  5889  3a1bc9         LD A,(C91B)           
  588C  b7             OR A                  
  588D  280f           JR Z,589E             
  588F  3d             DEC A                 
  5890  2802           JR Z,5894             
  5892  3e06           LD A,06               
L0B_5894:      ; vient de 0B:5890
  5894  2ae1c8         LD HL,(C8E1)          
  5897  115cc9         LD DE,C95C            
  589A  19             ADD HL,DE             
  589B  eb             EX DE,HL              
  589C  1808           JR 58A6               

L0B_589E:      ; vient de 0B:588D, 0B:58C7
  589E  2ae1c8         LD HL,(C8E1)          
  58A1  1120c9         LD DE,C920            
  58A4  19             ADD HL,DE             
  58A5  eb             EX DE,HL              
L0B_58A6:      ; vient de 0B:589C
  58A6  211ac9         LD HL,C91A            
  58A9  86             ADD A,(HL)            
  58AA  3d             DEC A                 
  58AB  6f             LD L,A                
  58AC  2600           LD H,00               
  58AE  cdbd0f         CALL 0FBD             
  58B1  19             ADD HL,DE             
  58B2  c9             RET                   

L0B_58B3:      ; vient de 0B:55A9, 0B:55B6
  58B3  321bc9         LD (C91B),A           
  58B6  2a93d2         LD HL,(D293)          
  58B9  e5             PUSH HL               
  58BA  212759         LD HL,5927            
  58BD  cd410f         CALL 0F41             
  58C0  cd5458         CALL 5854             
  58C3  cd4f22         CALL 224F             
  58C6  97             SUB A                 
  58C7  cd9e58         CALL 589E             
  58CA  e7             RST 20                
  58CB  cd875d         CALL 5D87             
  58CE  da1c59         JP C,591C             
  58D1  ca1c59         JP Z,591C             
  58D4  cd670f         CALL 0F67             
  58D7  210100         LD HL,0001            
  58DA  22aad1         LD (D1AA),HL          
  58DD  fdcb03ce       SET 1,(IY+3)          ; graphflags
  58E1  af             XOR A                 
  58E2  32dec9         LD (C9DE),A           
  58E5  212b59         LD HL,592B            
  58E8  cd410f         CALL 0F41             
  58EB  cde831         CALL 31E8             
  58EE  210000         LD HL,0000            
  58F1  2225ce         LD (CE25),HL          
  58F4  cd8036         CALL 3680             
  58F7  cd670f         CALL 0F67             
  58FA  fdcb038e       RES 1,(IY+3)          ; graphflags
  58FE  212759         LD HL,5927            
  5901  cd410f         CALL 0F41             
  5904  cd3759         CALL 5937             
  5907  cd4658         CALL 5846             
  590A  af             XOR A                 
  590B  32dec9         LD (C9DE),A           
  590E  cd670f         CALL 0F67             
  5911  e1             POP HL                
  5912  2293d2         LD (D293),HL          
  5915  cd3a58         CALL 583A             
L0B_5918:      ; vient de 0B:5935
  5918  cd1c2e         CALL 2E1C             
  591B  c9             RET                   

L0B_591C:      ; vient de 0B:58CE, 0B:58D1
  591C  cddb21         CALL 21DB             
  591F  cd670f         CALL 0F67             
  5922  e1             POP HL                
  5923  2293d2         LD (D293),HL          
  5926  c9             RET                   

L0B_5927:      ; reprise après une erreur, filets posés en 0B:58BA, 0B:58FE
  5927  cbbf           RES 7,A               
  5929  1803           JR 592E               

L0B_592B:      ; reprise après une erreur, filet posé en 0B:58E5
  592B  cddb21         CALL 21DB             
L0B_592E:      ; vient de 0B:5929
  592E  e1             POP HL                
  592F  2293d2         LD (D293),HL          
  5932  cd0d58         CALL 580D             
  5935  18e1           JR 5918               

L0B_5937:      ; vient de 0B:57D8, 0B:5904
  5937  cdd10f         CALL 0FD1             
  593A  c8             RET Z                 
  593B  fe01           CP 01                 
  593D  ca9c0e         JP Z,0E9C             
  5940  fe05           CP 05                 
  5942  ca9c0e         JP Z,0E9C             
  5945  fe04           CP 04                 
  5947  c2b00e         JP NZ,0EB0            
  594A  d7             RST 10                
  594B  dab00e         JP C,0EB0             
  594E  210100         LD HL,0001            
  5951  cd9c38         CALL 389C             
  5954  cd881d         CALL 1D88             
  5957  c9             RET                   

L0B_5958:      ; table : valeurs recalculées si le bit 1 de (IY+22) est levé, puis bit remis ; vient de 0B:54BF, 0B:54E5
  5958  fdcb164e       BIT 1,(IY+22)         
  595C  2819           JR Z,5977             
  595E  cdf159         CALL 59F1             
  5961  cd7b54         CALL 547B             
  5964  cde759         CALL 59E7             
  5967  cdee54         CALL 54EE             
  596A  cdca55         CALL 55CA             
  596D  cdbc55         CALL 55BC             
  5970  cde759         CALL 59E7             
  5973  fdcb168e       RES 1,(IY+22)         
L0B_5977:      ; vient de 0B:595C, 0B:6009, 0B:6028
  5977  cd6f5a         CALL 5A6F             
  597A  cd803c         CALL 3C80             
  597D  cd155b         CALL 5B15             
  5980  cdf551         CALL 51F5             
  5983  cd715c         CALL 5C71             
L0B_5986:      ; 8 références
  5986  cd9a5a         CALL 5A9A             
  5989  cd0c5a         CALL 5A0C             
  598C  c9             RET                   

L0B_598D:      ; table : valeurs recalculées si le bit 1 de (IY+22) est levé, puis bit remis ; vient de 0B:637C
  598D  fdcb164e       BIT 1,(IY+22)         
  5991  2816           JR Z,59A9             
  5993  cdf159         CALL 59F1             
  5996  cde759         CALL 59E7             
  5999  cdee54         CALL 54EE             
  599C  cdca55         CALL 55CA             
  599F  cdbc55         CALL 55BC             
  59A2  cde759         CALL 59E7             
  59A5  fdcb168e       RES 1,(IY+22)         
L0B_59A9:      ; vient de 0B:5991
  59A9  cd6f5a         CALL 5A6F             
  59AC  cd155b         CALL 5B15             
  59AF  cdf551         CALL 51F5             
  59B2  cd715c         CALL 5C71             
  59B5  cd0c5a         CALL 5A0C             
  59B8  c9             RET                   

L0B_59B9:      ; vient de 0B:5F74, 0B:5F88, 0B:5FE7, 0B:6256
  59B9  cd155b         CALL 5B15             
  59BC  cdf551         CALL 51F5             
  59BF  cddd5c         CALL 5CDD             
  59C2  cde55c         CALL 5CE5             
  59C5  18bf           JR 5986               

  59C7  db 21h,03h,C9h,CBh,B6h,21h,0Dh,C9h,CBh,B6h,21h,17h,C9h,CBh,B6h,C9h
  59D7  db 21h,03h,C9h,CBh,F6h,21h,0Dh,C9h,CBh,F6h,21h,17h,C9h,CBh,F6h,C9h

L0B_59E7:      ; vient de 0B:5964, 0B:5970, 0B:5996, 0B:59A2
  59E7  210001         LD HL,0100            
  59EA  2219c9         LD (C919),HL          
  59ED  221bc9         LD (C91B),HL          
  59F0  c9             RET                   

L0B_59F1:      ; vient de 0B:595E, 0B:5993
  59F1  cd535e         CALL 5E53             
  59F4  c0             RET NZ                
  59F5  3a6fd0         LD A,(D06F)           
  59F8  321ec9         LD (C91E),A           
  59FB  c9             RET                   

L0B_59FC:      ; vient de 0B:5EF6, 0B:5FFE, 0B:608A
  59FC  3a1ec9         LD A,(C91E)           
  59FF  211ac9         LD HL,C91A            
  5A02  be             CP (HL)               
  5A03  c9             RET                   

L0B_5A04:      ; vient de 0B:60EA, 0B:60FC
  5A04  3a1ac9         LD A,(C91A)           
  5A07  211ec9         LD HL,C91E            
  5A0A  be             CP (HL)               
  5A0B  c9             RET                   

L0B_5A0C:      ; 6 références
  5A0C  fdcb05de       SET 3,(IY+5)          ; textInverse (textflags)
L0B_5A10:      ; 7 références
  5A10  c5             PUSH BC               
  5A11  e5             PUSH HL               
  5A12  cd5f5e         CALL 5E5F             
  5A15  280d           JR Z,5A24             
  5A17  cd7f5a         CALL 5A7F             
  5A1A  cd165d         CALL 5D16             
L0B_5A1D:      ; vient de 0B:5A43, 0B:5A4B, 0B:5A5A
  5A1D  fdcb059e       RES 3,(IY+5)          ; textInverse (textflags)
  5A21  e1             POP HL                
  5A22  c1             POP BC                
  5A23  c9             RET                   

L0B_5A24:      ; vient de 0B:5A15
  5A24  fdcb0156       BIT 2,(IY+1)          
  5A28  281b           JR Z,5A45             
  5A2A  2a0fc0         LD HL,(C00F)          ; _curRow
  5A2D  e5             PUSH HL               
  5A2E  cd5c5a         CALL 5A5C             
  5A31  cdad17         CALL 17AD             
  5A34  2b             DEC HL                
  5A35  2b             DEC HL                
  5A36  2b             DEC HL                
  5A37  2b             DEC HL                
  5A38  2b             DEC HL                
  5A39  cd4064         CALL 6440             
  5A3C  cd615b         CALL 5B61             
  5A3F  e1             POP HL                
  5A40  220fc0         LD (C00F),HL          ; _curRow
  5A43  18d8           JR 5A1D               

L0B_5A45:      ; vient de 0B:5A28
  5A45  cd5c5a         CALL 5A5C             
  5A48  cdd95b         CALL 5BD9             
  5A4B  28d0           JR Z,5A1D             
  5A4D  fdcb055e       BIT 3,(IY+5)          ; textInverse (textflags)
  5A51  2004           JR NZ,5A57            
  5A53  fdcb17fe       SET 7,(IY+23)         
L0B_5A57:      ; vient de 0B:5A51
  5A57  cd615b         CALL 5B61             
  5A5A  18c1           JR 5A1D               

L0B_5A5C:      ; vient de 0B:5A2E, 0B:5A45
  5A5C  3a3dd1         LD A,(D13D)           
  5A5F  6f             LD L,A                
  5A60  2609           LD H,09               
  5A62  3a1bc9         LD A,(C91B)           
  5A65  fe02           CP 02                 
  5A67  3802           JR C,5A6B             
  5A69  260f           LD H,0F               
L0B_5A6B:      ; vient de 0B:5A67
  5A6B  220fc0         LD (C00F),HL          ; _curRow
  5A6E  c9             RET                   

L0B_5A6F:      ; vient de 0B:5977, 0B:59A9, 0B:61D7
  5A6F  3a6fd0         LD A,(D06F)           
  5A72  67             LD H,A                
  5A73  24             INC H                 
  5A74  3a1ac9         LD A,(C91A)           
  5A77  bc             CP H                  
  5A78  d8             RET C                 
  5A79  3e01           LD A,01               
  5A7B  321ac9         LD (C91A),A           
  5A7E  c9             RET                   

L0B_5A7F:      ; vient de 0B:5A17, 0B:5CAA, 0B:5D01
  5A7F  3a1bc9         LD A,(C91B)           
  5A82  47             LD B,A                
  5A83  04             INC B                 
  5A84  3a1ac9         LD A,(C91A)           
  5A87  cd3053         CALL 5330             
  5A8A  c9             RET                   

L0B_5A8B:      ; vient de 0B:5A9A, 0B:5E87, 0B:6156
  5A8B  210600         LD HL,0006            
  5A8E  3a6fd0         LD A,(D06F)           
  5A91  fe06           CP 06                 
  5A93  2801           JR Z,5A96             
  5A95  2d             DEC L                 
L0B_5A96:      ; vient de 0B:5A93
  5A96  220fc0         LD (C00F),HL          ; _curRow
  5A99  c9             RET                   

L0B_5A9A:      ; vient de 0B:5986, 0B:60A9, 0B:60F2
  5A9A  cd8b5a         CALL 5A8B             
  5A9D  cd5f5e         CALL 5E5F             
  5AA0  ca8863         JP Z,6388             
  5AA3  3a19c9         LD A,(C919)           
  5AA6  b7             OR A                  
  5AA7  2041           JR NZ,5AEA            
  5AA9  fd7e02         LD A,(IY+2)           
  5AAC  47             LD B,A                
  5AAD  3e78           LD A,78               
  5AAF  cb60           BIT 4,B               
  5AB1  2008           JR NZ,5ABB            
  5AB3  3ec1           LD A,C1               
  5AB5  cb68           BIT 5,B               
  5AB7  2002           JR NZ,5ABB            
  5AB9  3e74           LD A,74               
L0B_5ABB:      ; vient de 0B:5AB1, 0B:5AB7
  5ABB  cdb63f         CALL 3FB6             ; _putc
  5ABE  3e3d           LD A,3D               
  5AC0  cdb63f         CALL 3FB6             ; _putc
  5AC3  cdbe3a         CALL 3ABE             
  5AC6  cd835d         CALL 5D83             
  5AC9  381a           JR C,5AE5             
  5ACB  2004           JR NZ,5AD1            
L0B_5ACD:      ; vient de 0B:5B02
  5ACD  cdb63c         CALL 3CB6             
  5AD0  c9             RET                   

L0B_5AD1:      ; vient de 0B:5ACB
  5AD1  3e13           LD A,13               
  5AD3  fdcb1666       BIT 4,(IY+22)         
  5AD7  2035           JR NZ,5B0E            
  5AD9  cd535e         CALL 5E53             
  5ADC  2830           JR Z,5B0E             
  5ADE  cda84d         CALL 4DA8             
L0B_5AE1:      ; vient de 0B:5AE8
  5AE1  cdb42c         CALL 2CB4             
  5AE4  c9             RET                   

L0B_5AE5:      ; vient de 0B:5AC9, 0B:5B00
  5AE5  21b325         LD HL,25B3            
  5AE8  18f7           JR 5AE1               

L0B_5AEA:      ; vient de 0B:5AA7
  5AEA  cdd95b         CALL 5BD9             
  5AED  cd615b         CALL 5B61             
  5AF0  3e3d           LD A,3D               
  5AF2  cdb63f         CALL 3FB6             ; _putc
  5AF5  cdbe3a         CALL 3ABE             
  5AF8  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  5AFB  f5             PUSH AF               
  5AFC  cd835d         CALL 5D83             
  5AFF  c1             POP BC                
  5B00  38e3           JR C,5AE5             
  5B02  28c9           JR Z,5ACD             
  5B04  3e15           LD A,15               
  5B06  04             INC B                 
  5B07  90             SUB B                 
  5B08  cd0201         CALL 0102             
  5B0B  2801           JR Z,5B0E             
  5B0D  3c             INC A                 
L0B_5B0E:      ; vient de 0B:5AD7, 0B:5ADC, 0B:5B0B
  5B0E  cdaa4d         CALL 4DAA             
  5B11  cdb42c         CALL 2CB4             
  5B14  c9             RET                   

L0B_5B15:      ; vient de 0B:597D, 0B:59AC, 0B:59B9, 0B:61DD
  5B15  2a3dd1         LD HL,(D13D)          
  5B18  e5             PUSH HL               
  5B19  af             XOR A                 
  5B1A  323dd1         LD (D13D),A           
  5B1D  3c             INC A                 
  5B1E  323ed1         LD (D13E),A           
  5B21  cd803c         CALL 3C80             
  5B24  e1             POP HL                
  5B25  223dd1         LD (D13D),HL          
  5B28  3a3dd1         LD A,(D13D)           
  5B2B  6f             LD L,A                
  5B2C  2602           LD H,02               
  5B2E  220fc0         LD (C00F),HL          ; _curRow
  5B31  fd7e02         LD A,(IY+2)           
  5B34  47             LD B,A                
  5B35  3e78           LD A,78               
  5B37  cb60           BIT 4,B               
  5B39  2008           JR NZ,5B43            
  5B3B  3ec1           LD A,C1               
  5B3D  cb68           BIT 5,B               
  5B3F  2002           JR NZ,5B43            
  5B41  3e74           LD A,74               
L0B_5B43:      ; vient de 0B:5B39, 0B:5B3F
  5B43  cd7d5b         CALL 5B7D             
  5B46  cd865b         CALL 5B86             
  5B49  c8             RET Z                 
  5B4A  cd0c5c         CALL 5C0C             
  5B4D  cd2857         CALL 5728             
  5B50  2807           JR Z,5B59             
  5B52  218bc0         LD HL,C08B            ; adresse de _OP1EXPL
  5B55  cbc6           SET 0,(HL)            
  5B57  1804           JR 5B5D               

L0B_5B59:      ; vient de 0B:5B50
  5B59  cd062f         CALL 2F06             
  5B5C  c8             RET Z                 
L0B_5B5D:      ; vient de 0B:5B57, 0B:5C0D
  5B5D  fdcb17fe       SET 7,(IY+23)         
L0B_5B61:      ; vient de 0B:5A3C, 0B:5A57, 0B:5AED
  5B61  cd0201         CALL 0102             
  5B64  280c           JR Z,5B72             
  5B66  3e51           LD A,51               
  5B68  cdb63f         CALL 3FB6             ; _putc
  5B6B  3a8dc0         LD A,(C08D)           ; _OP1+4
  5B6E  cdb63f         CALL 3FB6             ; _putc
  5B71  c9             RET                   

L0B_5B72:      ; vient de 0B:5B64
  5B72  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  5B75  cd943a         CALL 3A94             ; _putps
  5B78  c9             RET                   

L0B_5B79:      ; vient de 0B:5C10
  5B79  3e0f           LD A,0F               
  5B7B  1805           JR 5B82               

L0B_5B7D:      ; vient de 0B:5B43
  5B7D  cdb63f         CALL 3FB6             ; _putc
  5B80  3e09           LD A,09               
L0B_5B82:      ; vient de 0B:5B7B
  5B82  3210c0         LD (C010),A           ; _curCol
  5B85  c9             RET                   

L0B_5B86:      ; vient de 0B:559F, 0B:572D, 0B:5B46
  5B86  3a1bc9         LD A,(C91B)           
  5B89  fe02           CP 02                 
  5B8B  300d           JR NC,5B9A            
  5B8D  cdd95b         CALL 5BD9             
  5B90  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  5B93  22d8c9         LD (C9D8),HL          
  5B96  32d7c9         LD (C9D7),A           
  5B99  c9             RET                   

L0B_5B9A:      ; vient de 0B:5B8B, 0B:5F9F, 0B:61F6
  5B9A  cd202a         CALL 2A20             
  5B9D  3a19c9         LD A,(C919)           
  5BA0  cd2857         CALL 5728             
  5BA3  2008           JR NZ,5BAD            
L0B_5BA5:      ; vient de 0B:5BBA
  5BA5  cd1e2f         CALL 2F1E             
  5BA8  cd2157         CALL 5721             
  5BAB  b7             OR A                  
  5BAC  c9             RET                   

L0B_5BAD:      ; vient de 0B:5BA3
  5BAD  cb3f           SRL A                 
  5BAF  3808           JR C,5BB9             
  5BB1  3d             DEC A                 
  5BB2  cd205c         CALL 5C20             
  5BB5  cb27           SLA A                 
  5BB7  3d             DEC A                 
  5BB8  c9             RET                   

L0B_5BB9:      ; vient de 0B:5BAF
  5BB9  3c             INC A                 
  5BBA  cda55b         CALL 5BA5             
  5BBD  c8             RET Z                 
  5BBE  cb27           SLA A                 
  5BC0  c9             RET                   

L0B_5BC1:      ; vient de 0B:619E, 0B:61B3
  5BC1  cd2857         CALL 5728             
  5BC4  c8             RET Z                 
  5BC5  2119c9         LD HL,C919            
  5BC8  cb46           BIT 0,(HL)            
  5BCA  c8             RET Z                 
  5BCB  34             INC (HL)              
  5BCC  c9             RET                   

L0B_5BCD:      ; vient de 0B:61BE, 0B:61F3
  5BCD  cd2857         CALL 5728             
  5BD0  c8             RET Z                 
  5BD1  2119c9         LD HL,C919            
  5BD4  cb46           BIT 0,(HL)            
  5BD6  c0             RET NZ                
  5BD7  35             DEC (HL)              
  5BD8  c9             RET                   

L0B_5BD9:      ; 8 références
  5BD9  cd202a         CALL 2A20             
  5BDC  cd5a5e         CALL 5E5A             
  5BDF  2801           JR Z,5BE2             
  5BE1  3d             DEC A                 
L0B_5BE2:      ; vient de 0B:5BDF
  5BE2  cd2857         CALL 5728             
  5BE5  281d           JR Z,5C04             
  5BE7  cb3f           SRL A                 
  5BE9  cd062f         CALL 2F06             
  5BEC  cd2157         CALL 5721             
  5BEF  b7             OR A                  
  5BF0  c8             RET Z                 
  5BF1  cd5a5e         CALL 5E5A             
  5BF4  2002           JR NZ,5BF8            
  5BF6  3c             INC A                 
  5BF7  c9             RET                   

L0B_5BF8:      ; vient de 0B:5BF4
  5BF8  3d             DEC A                 
  5BF9  e601           AND 01                
  5BFB  218bc0         LD HL,C08B            ; adresse de _OP1EXPL
  5BFE  b6             OR (HL)               
  5BFF  77             LD (HL),A             
  5C00  cd5a5e         CALL 5E5A             
  5C03  c9             RET                   

L0B_5C04:      ; vient de 0B:5BE5
  5C04  cd062f         CALL 2F06             
  5C07  cd2157         CALL 5721             
  5C0A  b7             OR A                  
  5C0B  c9             RET                   

L0B_5C0C:      ; vient de 0B:5B4A
  5C0C  f5             PUSH AF               
  5C0D  cd5d5b         CALL 5B5D             
  5C10  cd795b         CALL 5B79             
  5C13  f1             POP AF                
  5C14  c9             RET                   

L0B_5C15:      ; vient de 0B:55AC, 0B:5F3B, 0B:61A1
  5C15  cd202a         CALL 2A20             
  5C18  3a19c9         LD A,(C919)           
  5C1B  cd2857         CALL 5728             
  5C1E  2008           JR NZ,5C28            
L0B_5C20:      ; vient de 0B:5BB2, 0B:5C2E, 0B:5C39
  5C20  cd062f         CALL 2F06             
  5C23  cd2157         CALL 5721             
  5C26  b7             OR A                  
  5C27  c9             RET                   

L0B_5C28:      ; vient de 0B:5C1E
  5C28  cb47           BIT 0,A               
  5C2A  200a           JR NZ,5C36            
  5C2C  cb3f           SRL A                 
  5C2E  cd205c         CALL 5C20             
  5C31  c8             RET Z                 
  5C32  cb27           SLA A                 
  5C34  3d             DEC A                 
  5C35  c9             RET                   

L0B_5C36:      ; vient de 0B:5C2A
  5C36  3d             DEC A                 
  5C37  cb3f           SRL A                 
  5C39  cd205c         CALL 5C20             
  5C3C  c8             RET Z                 
  5C3D  218bc0         LD HL,C08B            ; adresse de _OP1EXPL
  5C40  cbc6           SET 0,(HL)            
  5C42  cb27           SLA A                 
  5C44  c9             RET                   

L0B_5C45:      ; 6 références
  5C45  2a1bc9         LD HL,(C91B)          
  5C48  e5             PUSH HL               
  5C49  1120c9         LD DE,C920            
  5C4C  af             XOR A                 
  5C4D  cd655c         CALL 5C65             
  5C50  115cc9         LD DE,C95C            
  5C53  3e01           LD A,01               
  5C55  cd655c         CALL 5C65             
  5C58  1198c9         LD DE,C998            
  5C5B  3e02           LD A,02               
  5C5D  cd655c         CALL 5C65             
  5C60  e1             POP HL                
  5C61  221bc9         LD (C91B),HL          
  5C64  c9             RET                   

L0B_5C65:      ; vient de 0B:5C4D, 0B:5C55, 0B:5C5D
  5C65  321bc9         LD (C91B),A           
  5C68  cdd356         CALL 56D3             
  5C6B  19             ADD HL,DE             
  5C6C  e7             RST 20                
  5C6D  cd105a         CALL 5A10             
  5C70  c9             RET                   

L0B_5C71:      ; vient de 0B:5983, 0B:59B2, 0B:5E39, 0B:61E3, 0B:63FD
  5C71  2a1bc9         LD HL,(C91B)          
  5C74  e5             PUSH HL               
  5C75  2a19c9         LD HL,(C919)          
  5C78  e5             PUSH HL               
  5C79  cd8b5c         CALL 5C8B             
  5C7C  cdc35c         CALL 5CC3             
  5C7F  cdd05c         CALL 5CD0             
L0B_5C82:      ; vient de 0B:55B9
  5C82  e1             POP HL                
  5C83  2219c9         LD (C919),HL          
  5C86  e1             POP HL                
  5C87  221bc9         LD (C91B),HL          
  5C8A  c9             RET                   

L0B_5C8B:      ; vient de 0B:5C79
  5C8B  2120c9         LD HL,C920            
  5C8E  ed5be1c8       LD DE,(C8E1)          
  5C92  19             ADD HL,DE             
  5C93  110000         LD DE,0000            
L0B_5C96:      ; vient de 0B:5CCE, 0B:5CDB
  5C96  3a6fd0         LD A,(D06F)           
  5C99  47             LD B,A                
  5C9A  dd2a1ac9       LD IX,(C91A)          
  5C9E  dde5           PUSH IX               
  5CA0  ed531ac9       LD (C91A),DE          
L0B_5CA4:      ; vient de 0B:5CBC
  5CA4  c5             PUSH BC               
  5CA5  e5             PUSH HL               
  5CA6  211ac9         LD HL,C91A            
  5CA9  34             INC (HL)              
  5CAA  cd7f5a         CALL 5A7F             
  5CAD  e1             POP HL                
  5CAE  e7             RST 20                
  5CAF  e5             PUSH HL               
  5CB0  cd875d         CALL 5D87             
  5CB3  3802           JR C,5CB7             
  5CB5  2803           JR Z,5CBA             
L0B_5CB7:      ; vient de 0B:5CB3
  5CB7  cd535d         CALL 5D53             
L0B_5CBA:      ; vient de 0B:5CB5
  5CBA  e1             POP HL                
  5CBB  c1             POP BC                
  5CBC  10e6           DJNZ 5CA4             
  5CBE  e1             POP HL                
  5CBF  221ac9         LD (C91A),HL          
  5CC2  c9             RET                   

L0B_5CC3:      ; vient de 0B:5C7C
  5CC3  215cc9         LD HL,C95C            
  5CC6  ed5be1c8       LD DE,(C8E1)          
  5CCA  19             ADD HL,DE             
  5CCB  110001         LD DE,0100            
  5CCE  18c6           JR 5C96               

L0B_5CD0:      ; vient de 0B:5C7F
  5CD0  2198c9         LD HL,C998            
  5CD3  ed5be1c8       LD DE,(C8E1)          
  5CD7  19             ADD HL,DE             
  5CD8  110002         LD DE,0200            
  5CDB  18b9           JR 5C96               

L0B_5CDD:      ; vient de 0B:59BF
  5CDD  215cc9         LD HL,C95C            
  5CE0  110001         LD DE,0100            
  5CE3  1806           JR 5CEB               

L0B_5CE5:      ; vient de 0B:59C2
  5CE5  2198c9         LD HL,C998            
  5CE8  110002         LD DE,0200            
L0B_5CEB:      ; vient de 0B:5CE3
  5CEB  f5             PUSH AF               
  5CEC  3a6fd0         LD A,(D06F)           
  5CEF  47             LD B,A                
  5CF0  f1             POP AF                
  5CF1  dd2a1ac9       LD IX,(C91A)          
  5CF5  dde5           PUSH IX               
  5CF7  ed531ac9       LD (C91A),DE          
L0B_5CFB:      ; vient de 0B:5D0F
  5CFB  c5             PUSH BC               
  5CFC  e5             PUSH HL               
  5CFD  211ac9         LD HL,C91A            
  5D00  34             INC (HL)              
  5D01  cd7f5a         CALL 5A7F             
  5D04  e1             POP HL                
  5D05  e7             RST 20                
  5D06  e5             PUSH HL               
  5D07  cd875d         CALL 5D87             
  5D0A  cd195d         CALL 5D19             
  5D0D  e1             POP HL                
  5D0E  c1             POP BC                
  5D0F  10ea           DJNZ 5CFB             
  5D11  e1             POP HL                
  5D12  221ac9         LD (C91A),HL          
  5D15  c9             RET                   

L0B_5D16:      ; vient de 0B:5A1A
  5D16  cd835d         CALL 5D83             
L0B_5D19:      ; vient de 0B:5D0A
  5D19  3833           JR C,5D4E             
  5D1B  2009           JR NZ,5D26            
  5D1D  97             SUB A                 
  5D1E  329fc0         LD (C09F),A           ; _OP3
  5D21  219fc0         LD HL,C09F            ; adresse de _OP3
  5D24  1803           JR 5D29               

L0B_5D26:      ; vient de 0B:5D1B
  5D26  cdc84d         CALL 4DC8             
L0B_5D29:      ; vient de 0B:5D24, 0B:5D51
  5D29  fdcb0e8e       RES 1,(IY+14)         
L0B_5D2D:      ; vient de 0B:4DF2, 0B:4DF8, 0B:7A43, 0B:7A57, 0B:7A5D
  5D2D  fdcb058e       RES 1,(IY+5)          ; textEraseBelow (textflags)
  5D31  ed5b0fc0       LD DE,(C00F)          ; _curRow
  5D35  d5             PUSH DE               
  5D36  7e             LD A,(HL)             
  5D37  b7             OR A                  
  5D38  280c           JR Z,5D46             
L0B_5D3A:      ; vient de 0B:5D42
  5D3A  7e             LD A,(HL)             
  5D3B  b7             OR A                  
  5D3C  2808           JR Z,5D46             
  5D3E  cde23a         CALL 3AE2             ; _vputmap
  5D41  23             INC HL                
  5D42  30f6           JR NC,5D3A            
  5D44  1803           JR 5D49               

L0B_5D46:      ; vient de 0B:5D38, 0B:5D3C
  5D46  cd2261         CALL 6122             
L0B_5D49:      ; vient de 0B:5D44
  5D49  e1             POP HL                
  5D4A  220fc0         LD (C00F),HL          ; _curRow
  5D4D  c9             RET                   

L0B_5D4E:      ; vient de 0B:5D19
  5D4E  21b325         LD HL,25B3            
  5D51  18d6           JR 5D29               

L0B_5D53:      ; vient de 0B:5CB7
  5D53  3829           JR C,5D7E             
L0B_5D55:      ; vient de 0B:4B8B, 0B:7A73
  5D55  cdc84d         CALL 4DC8             
  5D58  cdd10f         CALL 0FD1             
  5D5B  d601           SUB 01                
  5D5D  2013           JR NZ,5D72            
  5D5F  0609           LD B,09               
  5D61  79             LD A,C                
  5D62  b8             CP B                  
  5D63  380d           JR C,5D72             
  5D65  97             SUB A                 
  5D66  3250d1         LD (D150),A           
  5D69  cd725d         CALL 5D72             
  5D6C  3ece           LD A,CE               
  5D6E  cde23a         CALL 3AE2             ; _vputmap
  5D71  c9             RET                   

L0B_5D72:      ; vient de 0B:5D5D, 0B:5D63, 0B:5D69, 0B:5D81
  5D72  fdcb0e8e       RES 1,(IY+14)         
  5D76  fdcb058e       RES 1,(IY+5)          ; textEraseBelow (textflags)
  5D7A  cde83a         CALL 3AE8             ; _vputs
  5D7D  c9             RET                   

L0B_5D7E:      ; vient de 0B:5D53
  5D7E  21b325         LD HL,25B3            
  5D81  18ef           JR 5D72               

L0B_5D83:      ; vient de 0B:5AC6, 0B:5AFC, 0B:5D16, 0B:5E91
  5D83  cd8958         CALL 5889             
  5D86  e7             RST 20                
L0B_5D87:      ; vient de 0B:5791, 0B:58CB, 0B:5CB0, 0B:5D07
  5D87  3a89c0         LD A,(C089)           ; _OP1
  5D8A  feff           CP FF                 
  5D8C  2812           JR Z,5DA0             
  5D8E  97             SUB A                 
  5D8F  2189c0         LD HL,C089            ; adresse de _OP1
  5D92  010a00         LD BC,000A            
L0B_5D95:      ; vient de 0B:5D9A
  5D95  eda1           CPI                   
  5D97  2004           JR NZ,5D9D            
  5D99  b9             CP C                  
  5D9A  20f9           JR NZ,5D95            
  5D9C  c9             RET                   

L0B_5D9D:      ; vient de 0B:5D97
  5D9D  37             SCF                   
  5D9E  3f             CCF                   
  5D9F  c9             RET                   

L0B_5DA0:      ; vient de 0B:5D8C
  5DA0  37             SCF                   
  5DA1  c9             RET                   

; descripteur de contexte : 6 routines puis 1 octet
  5DA2  dw 5E74h        ; L0B_5E74
  5DA4  dw 2DC2h        ; L00_2DC2
  5DA6  dw 4F57h        ; L0B_4F57
  5DA8  dw 63F3h        ; L0B_63F3
  5DAA  dw 0F40h        ; L00_0F40
  5DAC  dw 5DC9h        ; L0B_5DC9
  5DAE  db 0Ah

; descripteur de contexte : 6 routines puis 1 octet
  5DAF  dw 6064h        ; L0B_6064
  5DB1  dw 2DC2h        ; L00_2DC2
  5DB3  dw 4F57h        ; L0B_4F57
  5DB5  dw 63F3h        ; L0B_63F3
  5DB7  dw 6371h        ; L0B_6371
  5DB9  dw 5DC9h        ; L0B_5DC9
  5DBB  db 0Ah

; descripteur de contexte : 6 routines puis 1 octet
  5DBC  dw 6184h        ; L0B_6184
  5DBE  dw 2DC2h        ; L00_2DC2
  5DC0  dw 4F78h        ; L0B_4F78
  5DC2  dw 63F3h        ; L0B_63F3
  5DC4  dw 6371h        ; L0B_6371
  5DC6  dw 5DC9h        ; L0B_5DC9
  5DC8  db 0Ah

L0B_5DC9:      ; routine de contexte, rangée comme sixième routine en 0B:54AE
  5DC9  cd4c64         CALL 644C             
  5DCC  fd7e0e         LD A,(IY+14)          
  5DCF  f5             PUSH AF               
  5DD0  3a10c0         LD A,(C010)           ; _curCol
  5DD3  f5             PUSH AF               
  5DD4  f5             PUSH AF               
  5DD5  cdf353         CALL 53F3             
  5DD8  f1             POP AF                
  5DD9  3816           JR C,5DF1             
  5DDB  3a0fc0         LD A,(C00F)           ; _curRow
  5DDE  3d             DEC A                 
  5DDF  320fc0         LD (C00F),A           ; _curRow
  5DE2  3a6fd0         LD A,(D06F)           
  5DE5  fe04           CP 04                 
  5DE7  2004           JR NZ,5DED            
  5DE9  0eff           LD C,FF               
  5DEB  1818           JR 5E05               

L0B_5DED:      ; vient de 0B:5DE7
  5DED  0efe           LD C,FE               
  5DEF  1814           JR 5E05               

L0B_5DF1:      ; vient de 0B:5DD9
  5DF1  3a0fc0         LD A,(C00F)           ; _curRow
  5DF4  3c             INC A                 
  5DF5  320fc0         LD (C00F),A           ; _curRow
  5DF8  3a6fd0         LD A,(D06F)           
  5DFB  fe03           CP 03                 
  5DFD  2004           JR NZ,5E03            
  5DFF  0e01           LD C,01               
  5E01  1802           JR 5E05               

L0B_5E03:      ; vient de 0B:5DFD
  5E03  0e02           LD C,02               
L0B_5E05:      ; vient de 0B:5DEB, 0B:5DEF, 0B:5E01
  5E05  2a0fc0         LD HL,(C00F)          ; _curRow
  5E08  e5             PUSH HL               
  5E09  3a6fd0         LD A,(D06F)           
  5E0C  81             ADD A,C               
  5E0D  326fd0         LD (D06F),A           
  5E10  fdcb0d8e       RES 1,(IY+13)         ; appTextSave (appflags)
  5E14  3e01           LD A,01               
  5E16  323dd1         LD (D13D),A           
  5E19  cd803c         CALL 3C80             
  5E1C  af             XOR A                 
  5E1D  323dd1         LD (D13D),A           
  5E20  fdcb0dce       SET 1,(IY+13)         ; appTextSave (appflags)
  5E24  2a3dd1         LD HL,(D13D)          
  5E27  e5             PUSH HL               
  5E28  2e04           LD L,04               
  5E2A  2606           LD H,06               
  5E2C  223dd1         LD (D13D),HL          
  5E2F  cd803c         CALL 3C80             
  5E32  e1             POP HL                
  5E33  223dd1         LD (D13D),HL          
  5E36  cdf551         CALL 51F5             
  5E39  cd715c         CALL 5C71             
  5E3C  cd0c5a         CALL 5A0C             
  5E3F  cd535e         CALL 5E53             
  5E42  cdc253         CALL 53C2             
  5E45  e1             POP HL                
  5E46  220fc0         LD (C00F),HL          ; _curRow
  5E49  f1             POP AF                
  5E4A  f1             POP AF                
  5E4B  fd770e         LD (IY+14),A          
  5E4E  af             XOR A                 
  5E4F  323dd1         LD (D13D),A           
  5E52  c9             RET                   

L0B_5E53:      ; teste le bit 0 de (IY+22h) ; 11 références
  5E53  fdcb1646       BIT 0,(IY+22)         
  5E57  c9             RET                   

  5E58  db BFh,C9h

L0B_5E5A:      ; 9 références
  5E5A  3a19c9         LD A,(C919)           
  5E5D  b7             OR A                  
  5E5E  c9             RET                   

L0B_5E5F:      ; 9 références
  5E5F  3a1ac9         LD A,(C91A)           
  5E62  b7             OR A                  
  5E63  c9             RET                   

L0B_5E64:      ; partie de l'écran éditeur de listes (LIST EDIT, STAT EDIT) (contexte 0B:41E6h) ; vient de 0B:46BE, 0B:4B06
  5E64  217cd0         LD HL,D07C            
  5E67  7e             LD A,(HL)             
  5E68  1803           JR 5E6D               

L0B_5E6A:      ; vient de 0B:5EFA, 0B:5F0F, 0B:6085
  5E6A  3a1ac9         LD A,(C91A)           
L0B_5E6D:      ; vient de 0B:5E68
  5E6D  e5             PUSH HL               
  5E6E  216fd0         LD HL,D06F            
  5E71  be             CP (HL)               
  5E72  e1             POP HL                
  5E73  c9             RET                   

L0B_5E74:      ; vient de 00:332C
  5E74  fe06           CP 06                 
  5E76  202f           JR NZ,5EA7            
  5E78  cd5a5e         CALL 5E5A             
  5E7B  2023           JR NZ,5EA0            
  5E7D  cd535e         CALL 5E53             
  5E80  c8             RET Z                 
L0B_5E81:      ; installe le contexte 0B:5DAFh : table de valeurs, saisie d'une valeur de x ; vient de 0B:605F
  5E81  21af5d         LD HL,5DAF            
  5E84  cddc07         CALL 07DC             
  5E87  cd8b5a         CALL 5A8B             
  5E8A  cd022d         CALL 2D02             
  5E8D  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  5E91  cd835d         CALL 5D83             
  5E94  3806           JR C,5E9C             
  5E96  2804           JR Z,5E9C             
  5E98  cda82c         CALL 2CA8             
  5E9B  c9             RET                   

L0B_5E9C:      ; vient de 0B:5E94, 0B:5E96
  5E9C  cd9c2c         CALL 2C9C             
  5E9F  c9             RET                   

L0B_5EA0:      ; vient de 0B:5E7B
  5EA0  cd5f5e         CALL 5E5F             
  5EA3  ca5061         JP Z,6150             
  5EA6  c9             RET                   

L0B_5EA7:      ; vient de 0B:5E76
  5EA7  fe03           CP 03                 
  5EA9  203f           JR NZ,5EEA            
L0B_5EAB:      ; vient de 0B:60C5
  5EAB  211ac9         LD HL,C91A            
  5EAE  7e             LD A,(HL)             
  5EAF  fe01           CP 01                 
  5EB1  d8             RET C                 
  5EB2  2005           JR NZ,5EB9            
  5EB4  cd5a5e         CALL 5E5A             
  5EB7  280a           JR Z,5EC3             
L0B_5EB9:      ; vient de 0B:5EB2
  5EB9  cd105a         CALL 5A10             
  5EBC  211ac9         LD HL,C91A            
  5EBF  35             DEC (HL)              
  5EC0  c38659         JP 5986               

L0B_5EC3:      ; vient de 0B:5EB7
  5EC3  cd535e         CALL 5E53             
  5EC6  c0             RET NZ                
  5EC7  cd3863         CALL 6338             
  5ECA  d8             RET C                 
  5ECB  cd105a         CALL 5A10             
  5ECE  cdf752         CALL 52F7             
  5ED1  cde855         CALL 55E8             
  5ED4  2103c9         LD HL,C903            
  5ED7  e7             RST 20                
  5ED8  1120c9         LD DE,C920            
  5EDB  cd9a11         CALL 119A             ; _MOVFROP1
  5EDE  cd455c         CALL 5C45             
  5EE1  cd8e55         CALL 558E             
  5EE4  cd455c         CALL 5C45             
  5EE7  c38659         JP 5986               

L0B_5EEA:      ; vient de 0B:5EA9
  5EEA  fe04           CP 04                 
  5EEC  2042           JR NZ,5F30            
L0B_5EEE:      ; vient de 0B:6095, 0B:6273
  5EEE  211ac9         LD HL,C91A            
  5EF1  cd535e         CALL 5E53             
  5EF4  2819           JR Z,5F0F             
  5EF6  cdfc59         CALL 59FC             
  5EF9  d8             RET C                 
  5EFA  cd6a5e         CALL 5E6A             
  5EFD  d0             RET NC                
L0B_5EFE:      ; vient de 0B:5F12
  5EFE  cd105a         CALL 5A10             
  5F01  211ac9         LD HL,C91A            
  5F04  e5             PUSH HL               
  5F05  7e             LD A,(HL)             
  5F06  b7             OR A                  
  5F07  ccf551         CALL Z,51F5           
  5F0A  e1             POP HL                
  5F0B  34             INC (HL)              
  5F0C  c38659         JP 5986               

L0B_5F0F:      ; vient de 0B:5EF4
  5F0F  cd6a5e         CALL 5E6A             
  5F12  38ea           JR C,5EFE             
  5F14  cd2f63         CALL 632F             
  5F17  d8             RET C                 
  5F18  cd105a         CALL 5A10             
  5F1B  cd1353         CALL 5313             
  5F1E  cdfe55         CALL 55FE             
  5F21  cd1f55         CALL 551F             
  5F24  cd455c         CALL 5C45             
  5F27  cd9255         CALL 5592             
  5F2A  cd455c         CALL 5C45             
  5F2D  c38659         JP 5986               

L0B_5F30:      ; vient de 0B:5EEC
  5F30  211ac9         LD HL,C91A            
  5F33  fe88           CP 88                 
  5F35  2804           JR Z,5F3B             
  5F37  fe01           CP 01                 
  5F39  2050           JR NZ,5F8B            
L0B_5F3B:      ; vient de 0B:5F35
  5F3B  cd155c         CALL 5C15             
  5F3E  c8             RET Z                 
  5F3F  47             LD B,A                
  5F40  3a1bc9         LD A,(C91B)           
  5F43  fe02           CP 02                 
  5F45  3011           JR NC,5F58            
  5F47  cd105a         CALL 5A10             
  5F4A  78             LD A,B                
  5F4B  3219c9         LD (C919),A           
  5F4E  211bc9         LD HL,C91B            
  5F51  34             INC (HL)              
  5F52  cdf551         CALL 51F5             
  5F55  c38659         JP 5986               

L0B_5F58:      ; vient de 0B:5F45
  5F58  78             LD A,B                
  5F59  3219c9         LD (C919),A           
  5F5C  cd2857         CALL 5728             
  5F5F  2816           JR Z,5F77             
  5F61  cd7955         CALL 5579             
  5F64  3e01           LD A,01               
  5F66  321bc9         LD (C91B),A           
  5F69  cd6f57         CALL 576F             
  5F6C  cd4857         CALL 5748             
  5F6F  3e01           LD A,01               
  5F71  321bc9         LD (C91B),A           
  5F74  c3b959         JP 59B9               

L0B_5F77:      ; vient de 0B:5F5F
  5F77  215cc9         LD HL,C95C            
  5F7A  cddc55         CALL 55DC             
  5F7D  2198c9         LD HL,C998            
L0B_5F80:      ; vient de 0B:5FF0
  5F80  063c           LD B,3C               
  5F82  cd8355         CALL 5583             
  5F85  cd6f57         CALL 576F             
  5F88  c3b959         JP 59B9               

L0B_5F8B:      ; vient de 0B:5F39
  5F8B  fe87           CP 87                 
  5F8D  2804           JR Z,5F93             
  5F8F  fe02           CP 02                 
  5F91  205f           JR NZ,5FF2            
L0B_5F93:      ; vient de 0B:5F8D
  5F93  cd5a5e         CALL 5E5A             
  5F96  c8             RET Z                 
  5F97  fe01           CP 01                 
  5F99  2004           JR NZ,5F9F            
  5F9B  cd5f5e         CALL 5E5F             
  5F9E  c8             RET Z                 
L0B_5F9F:      ; vient de 0B:5F99
  5F9F  cd9a5b         CALL 5B9A             
  5FA2  47             LD B,A                
  5FA3  2006           JR NZ,5FAB            
  5FA5  cd5f5e         CALL 5E5F             
  5FA8  c8             RET Z                 
  5FA9  1807           JR 5FB2               

L0B_5FAB:      ; vient de 0B:5FA3
  5FAB  3a1bc9         LD A,(C91B)           
  5FAE  fe01           CP 01                 
  5FB0  2811           JR Z,5FC3             
L0B_5FB2:      ; vient de 0B:5FA9
  5FB2  cd105a         CALL 5A10             
  5FB5  78             LD A,B                
  5FB6  3219c9         LD (C919),A           
  5FB9  211bc9         LD HL,C91B            
  5FBC  35             DEC (HL)              
  5FBD  cdf551         CALL 51F5             
  5FC0  c38659         JP 5986               

L0B_5FC3:      ; vient de 0B:5FB0
  5FC3  78             LD A,B                
  5FC4  3219c9         LD (C919),A           
  5FC7  cd2857         CALL 5728             
  5FCA  281e           JR Z,5FEA             
  5FCC  cd7955         CALL 5579             
  5FCF  3e01           LD A,01               
  5FD1  321bc9         LD (C91B),A           
  5FD4  2119c9         LD HL,C919            
  5FD7  35             DEC (HL)              
  5FD8  cd6f57         CALL 576F             
  5FDB  cd4857         CALL 5748             
  5FDE  2119c9         LD HL,C919            
  5FE1  34             INC (HL)              
  5FE2  3e02           LD A,02               
  5FE4  321bc9         LD (C91B),A           
  5FE7  c3b959         JP 59B9               

L0B_5FEA:      ; vient de 0B:5FCA
  5FEA  cdd455         CALL 55D4             
  5FED  215cc9         LD HL,C95C            
  5FF0  188e           JR 5F80               

L0B_5FF2:      ; vient de 0B:5F91
  5FF2  fe09           CP 09                 
  5FF4  2016           JR NZ,600C            
  5FF6  cd535e         CALL 5E53             
  5FF9  c8             RET Z                 
  5FFA  cd5f5e         CALL 5E5F             
  5FFD  c8             RET Z                 
  5FFE  cdfc59         CALL 59FC             
  6001  d8             RET C                 
  6002  cd6656         CALL 5666             
  6005  211ec9         LD HL,C91E            
  6008  35             DEC (HL)              
  6009  c37759         JP 5977               

L0B_600C:      ; vient de 0B:5FF4
  600C  fe0a           CP 0A                 
  600E  c22b60         JP NZ,602B            
  6011  cd535e         CALL 5E53             
  6014  c8             RET Z                 
  6015  cd5f5e         CALL 5E5F             
  6018  c8             RET Z                 
  6019  cd1456         CALL 5614             
  601C  211ec9         LD HL,C91E            
  601F  3e05           LD A,05               
  6021  be             CP (HL)               
  6022  3801           JR C,6025             
  6024  34             INC (HL)              
L0B_6025:      ; vient de 0B:6022
  6025  cd8955         CALL 5589             
  6028  c37759         JP 5977               

L0B_602B:      ; vient de 0B:600E
  602B  fe17           CP 17                 
  602D  c8             RET Z                 
  602E  fe16           CP 16                 
  6030  c8             RET Z                 
  6031  fec1           CP C1                 
  6033  ca8554         JP Z,5485             
  6036  fe08           CP 08                 
  6038  200e           JR NZ,6048            
  603A  f5             PUSH AF               
  603B  cd5a5e         CALL 5E5A             
  603E  281a           JR Z,605A             
  6040  cd5f5e         CALL 5E5F             
  6043  ca7e61         JP Z,617E             
  6046  f1             POP AF                
  6047  c9             RET                   

L0B_6048:      ; vient de 0B:6038
  6048  47             LD B,A                
  6049  79             LD A,C                
  604A  b7             OR A                  
  604B  c8             RET Z                 
  604C  c5             PUSH BC               
  604D  cd5a5e         CALL 5E5A             
  6050  2808           JR Z,605A             
  6052  cd5f5e         CALL 5E5F             
  6055  ca7e61         JP Z,617E             
L0B_6058:      ; vient de 0B:605D
  6058  f1             POP AF                
  6059  c9             RET                   

L0B_605A:      ; vient de 0B:603E, 0B:6050
  605A  cd535e         CALL 5E53             
  605D  28f9           JR Z,6058             
  605F  cd815e         CALL 5E81             
  6062  c1             POP BC                
  6063  78             LD A,B                
L0B_6064:
  6064  fe06           CP 06                 
  6066  2804           JR Z,606C             
  6068  fe04           CP 04                 
  606A  202c           JR NZ,6098            
L0B_606C:      ; vient de 0B:6066
  606C  cd6e30         CALL 306E             
  606F  2005           JR NZ,6076            
  6071  cd0b4e         CALL 4E0B             
  6074  1809           JR 607F               

L0B_6076:      ; vient de 0B:606F
  6076  cdd960         CALL 60D9             
  6079  cdc654         CALL 54C6             
  607C  cd8955         CALL 5589             
L0B_607F:      ; vient de 0B:6074
  607F  cdc654         CALL 54C6             
  6082  cd455c         CALL 5C45             
  6085  cd6a5e         CALL 5E6A             
  6088  3008           JR NC,6092            
  608A  cdfc59         CALL 59FC             
  608D  dc0c5a         CALL C,5A0C           
  6090  1803           JR 6095               

L0B_6092:      ; vient de 0B:6088
  6092  cd8659         CALL 5986             
L0B_6095:      ; vient de 0B:6090
  6095  c3ee5e         JP 5EEE               

L0B_6098:      ; vient de 0B:606A
  6098  fe03           CP 03                 
  609A  202c           JR NZ,60C8            
  609C  cd6e30         CALL 306E             
  609F  200d           JR NZ,60AE            
  60A1  cd0b4e         CALL 4E0B             
  60A4  3a1ac9         LD A,(C91A)           
  60A7  fe02           CP 02                 
  60A9  dc9a5a         CALL C,5A9A           
  60AC  1809           JR 60B7               

L0B_60AE:      ; vient de 0B:609F
  60AE  cdd960         CALL 60D9             
  60B1  cdc654         CALL 54C6             
  60B4  cd8955         CALL 5589             
L0B_60B7:      ; vient de 0B:60AC
  60B7  cdc654         CALL 54C6             
  60BA  cd455c         CALL 5C45             
  60BD  3a1ac9         LD A,(C91A)           
  60C0  fe02           CP 02                 
  60C2  dc0c5a         CALL C,5A0C           
  60C5  c3ab5e         JP 5EAB               

L0B_60C8:      ; vient de 0B:609A
  60C8  fdcb0e7e       BIT 7,(IY+14)         
  60CC  2003           JR NZ,60D1            
  60CE  fe16           CP 16                 
  60D0  c8             RET Z                 
L0B_60D1:      ; vient de 0B:60CC
  60D1  fec1           CP C1                 
  60D3  c2462e         JP NZ,2E46            
  60D6  c38554         JP 5485               

L0B_60D9:      ; vient de 0B:6076, 0B:60AE
  60D9  cd6e30         CALL 306E             
  60DC  2003           JR NZ,60E1            
  60DE  33             INC SP                
  60DF  33             INC SP                
  60E0  c9             RET                   

L0B_60E1:      ; vient de 0B:60DC
  60E1  21b405         LD HL,05B4            
  60E4  cd410f         CALL 0F41             
  60E7  cd0361         CALL 6103             
  60EA  cd045a         CALL 5A04             
  60ED  3803           JR C,60F2             
  60EF  2801           JR Z,60F2             
  60F1  34             INC (HL)              
L0B_60F2:      ; vient de 0B:60ED, 0B:60EF
  60F2  cd9a5a         CALL 5A9A             
  60F5  cd670f         CALL 0F67             
  60F8  c9             RET                   

L0B_60F9:      ; vient de 0B:4F70
  60F9  cd0361         CALL 6103             
  60FC  cd045a         CALL 5A04             
  60FF  d8             RET C                 
  6100  c8             RET Z                 
  6101  34             INC (HL)              
  6102  c9             RET                   

L0B_6103:      ; vient de 0B:60E7, 0B:60F9
  6103  cd2b00         CALL 002B             
  6106  cd4450         CALL 5044             
  6109  fdcb056e       BIT 5,(IY+5)          ; textflags
  610D  c8             RET Z                 
  610E  cd9916         CALL 1699             
  6111  cd8358         CALL 5883             
  6114  cd8958         CALL 5889             
  6117  eb             EX DE,HL              
  6118  cd9a11         CALL 119A             ; _MOVFROP1
  611B  cd582e         CALL 2E58             
  611E  cded56         CALL 56ED             
  6121  c9             RET                   

L0B_6122:      ; vient de 0B:4B79, 0B:4B8E, 0B:4E07, 0B:5D46, 0B:7A6C
  6122  3a7cc3         LD A,(C37C)           ; _penCol
  6125  d627           SUB 27                
  6127  3809           JR C,6132             
  6129  c8             RET Z                 
  612A  d628           SUB 28                
  612C  3804           JR C,6132             
  612E  c8             RET Z                 
  612F  d628           SUB 28                
  6131  d0             RET NC                
L0B_6132:      ; vient de 0B:6127, 0B:612C
  6132  ed44           NEG                   
  6134  47             LD B,A                
  6135  05             DEC B                 
  6136  2812           JR Z,614A             
L0B_6138:      ; vient de 0B:6148
  6138  78             LD A,B                
  6139  d604           SUB 04                
  613B  3806           JR C,6143             
  613D  47             LD B,A                
  613E  04             INC B                 
  613F  3ed8           LD A,D8               
  6141  1802           JR 6145               

L0B_6143:      ; vient de 0B:613B
  6143  3e20           LD A,20               
L0B_6145:      ; vient de 0B:6141
  6145  cde23a         CALL 3AE2             ; _vputmap
  6148  10ee           DJNZ 6138             
L0B_614A:      ; `_vputmap` ; avec A = 20h ; vient de 00:2A0E, 0B:5353, 0B:6136
  614A  3e20           LD A,20               
  614C  cde23a         CALL 3AE2             ; _vputmap
  614F  c9             RET                   

L0B_6150:      ; installe le contexte 0B:5DBCh : table de valeurs, équation modifiée depuis l'en-tête d'une colonne ; vient de 0B:5EA3, 0B:617F
  6150  21bc5d         LD HL,5DBC            
  6153  cddc07         CALL 07DC             
  6156  cd8b5a         CALL 5A8B             
  6159  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  615D  cdd95b         CALL 5BD9             
  6160  cd2857         CALL 5728             
  6163  2808           JR Z,616D             
  6165  cb3f           SRL A                 
  6167  3803           JR C,616C             
  6169  f680           OR 80                 
  616B  3d             DEC A                 
L0B_616C:      ; vient de 0B:6167
  616C  3c             INC A                 
L0B_616D:      ; vient de 0B:6163
  616D  32afd1         LD (D1AF),A           
  6170  cd9c29         CALL 299C             
  6173  cdf62c         CALL 2CF6             
  6176  cd422c         CALL 2C42             
  6179  fdcb05ae       RES 5,(IY+5)          ; textflags
  617D  c9             RET                   

L0B_617E:      ; vient de 0B:6043, 0B:6055
  617E  c5             PUSH BC               
  617F  cd5061         CALL 6150             
  6182  c1             POP BC                
  6183  f1             POP AF                
L0B_6184:
  6184  fdcb16ae       RES 5,(IY+22)         
  6188  fe06           CP 06                 
  618A  c25c62         JP NZ,625C            
  618D  c36b62         JP 626B               

L0B_6190:      ; vient de 0B:626B
  6190  cdd462         CALL 62D4             
  6193  cdc654         CALL 54C6             
  6196  cdad17         CALL 17AD             
  6199  cb6e           BIT 5,(HL)            
  619B  c23362         JP NZ,6233            
  619E  cdc15b         CALL 5BC1             
  61A1  cd155c         CALL 5C15             
  61A4  284d           JR Z,61F3             
  61A6  3219c9         LD (C919),A           
L0B_61A9:      ; vient de 0B:620B
  61A9  3a1bc9         LD A,(C91B)           
  61AC  fe02           CP 02                 
  61AE  380b           JR C,61BB             
  61B0  cd7955         CALL 5579             
  61B3  cdc15b         CALL 5BC1             
  61B6  cd2d57         CALL 572D             
  61B9  182b           JR 61E6               

L0B_61BB:      ; vient de 0B:61AE
  61BB  cd7955         CALL 5579             
  61BE  cdcd5b         CALL 5BCD             
  61C1  3a19c9         LD A,(C919)           
  61C4  f5             PUSH AF               
  61C5  cd6f57         CALL 576F             
  61C8  cd4857         CALL 5748             
  61CB  f1             POP AF                
  61CC  3219c9         LD (C919),A           
  61CF  3e01           LD A,01               
  61D1  321bc9         LD (C91B),A           
L0B_61D4:      ; vient de 0B:6231
  61D4  cdc654         CALL 54C6             
  61D7  cd6f5a         CALL 5A6F             
  61DA  cd803c         CALL 3C80             
  61DD  cd155b         CALL 5B15             
  61E0  cdf551         CALL 51F5             
  61E3  c3715c         JP 5C71               

L0B_61E6:      ; vient de 0B:61B9
  61E6  2198c9         LD HL,C998            
  61E9  063c           LD B,3C               
  61EB  cd8355         CALL 5583             
  61EE  cd6f57         CALL 576F             
  61F1  1860           JR 6253               

L0B_61F3:      ; vient de 0B:61A4
  61F3  cdcd5b         CALL 5BCD             
  61F6  cd9a5b         CALL 5B9A             
  61F9  3219c9         LD (C919),A           
  61FC  200a           JR NZ,6208            
  61FE  cdc654         CALL 54C6             
  6201  fdcb16ce       SET 1,(IY+22)         
  6205  c3bc54         JP 54BC               

L0B_6208:      ; vient de 0B:61FC
  6208  cd2857         CALL 5728             
  620B  209c           JR NZ,61A9            
  620D  3a1bc9         LD A,(C91B)           
  6210  fe01           CP 01                 
  6212  2812           JR Z,6226             
  6214  2198c9         LD HL,C998            
  6217  063c           LD B,3C               
  6219  cd8355         CALL 5583             
  621C  3e01           LD A,01               
  621E  321bc9         LD (C91B),A           
  6221  cd6f57         CALL 576F             
  6224  180b           JR 6231               

L0B_6226:      ; vient de 0B:6212
  6226  215cc9         LD HL,C95C            
  6229  063c           LD B,3C               
  622B  cd8355         CALL 5583             
  622E  cd6f57         CALL 576F             
L0B_6231:      ; vient de 0B:6224
  6231  18a1           JR 61D4               

L0B_6233:      ; vient de 0B:619B
  6233  fdcb056e       BIT 5,(IY+5)          ; textflags
  6237  2820           JR Z,6259             
  6239  3a1bc9         LD A,(C91B)           
  623C  fe02           CP 02                 
  623E  3808           JR C,6248             
  6240  cd6f57         CALL 576F             
  6243  cd2d57         CALL 572D             
  6246  180b           JR 6253               

L0B_6248:      ; vient de 0B:623E
  6248  cd6f57         CALL 576F             
  624B  cd4857         CALL 5748             
  624E  3e01           LD A,01               
  6250  321bc9         LD (C91B),A           
L0B_6253:      ; vient de 0B:61F1, 0B:6246
  6253  cdc654         CALL 54C6             
  6256  c3b959         JP 59B9               

L0B_6259:      ; vient de 0B:6237
  6259  c3c654         JP 54C6               

L0B_625C:      ; vient de 0B:618A
  625C  fea2           CP A2                 
  625E  2007           JR NZ,6267            
  6260  cd2d64         CALL 642D             
  6263  daed62         JP C,62ED             
  6266  c9             RET                   

L0B_6267:      ; vient de 0B:625E
  6267  fe04           CP 04                 
  6269  200b           JR NZ,6276            
L0B_626B:      ; vient de 0B:618D, 0B:631D
  626B  cd9061         CALL 6190             
  626E  3a19c9         LD A,(C919)           
  6271  b7             OR A                  
  6272  c8             RET Z                 
  6273  c3ee5e         JP 5EEE               

L0B_6276:      ; vient de 0B:6269
  6276  fe03           CP 03                 
  6278  c8             RET Z                 
  6279  fe02           CP 02                 
  627B  c28962         JP NZ,6289            
  627E  fdcb05a6       RES 4,(IY+5)          ; textflags
  6282  cde22b         CALL 2BE2             
  6285  cd3c2c         CALL 2C3C             
  6288  c9             RET                   

L0B_6289:      ; vient de 0B:627B
  6289  fe17           CP 17                 
  628B  2007           JR NZ,6294            
  628D  fdcb16ee       SET 5,(IY+22)         
  6291  c3c230         JP 30C2               

L0B_6294:      ; vient de 0B:628B
  6294  fdcb0e7e       BIT 7,(IY+14)         
  6298  2003           JR NZ,629D            
  629A  fe16           CP 16                 
  629C  c8             RET Z                 
L0B_629D:      ; vient de 0B:6298
  629D  fec1           CP C1                 
  629F  2006           JR NZ,62A7            
  62A1  cd784f         CALL 4F78             
  62A4  c38854         JP 5488               

L0B_62A7:      ; vient de 0B:629F
  62A7  cd962c         CALL 2C96             
  62AA  fe08           CP 08                 
  62AC  2011           JR NZ,62BF            
  62AE  0e00           LD C,00               
L0B_62B0:      ; vient de 0B:62BD
  62B0  cda229         CALL 29A2             
  62B3  c9             RET                   

L0B_62B4:      ; vient de 0B:62C8, 0B:62D1
  62B4  cdc500         CALL 00C5             
  62B7  fdcb1bbe       RES 7,(IY+27)         
  62BB  0e01           LD C,01               
  62BD  18f1           JR 62B0               

L0B_62BF:      ; vient de 0B:62AC
  62BF  fe09           CP 09                 
  62C1  2007           JR NZ,62CA            
  62C3  fdcb056e       BIT 5,(IY+5)          ; textflags
  62C7  c8             RET Z                 
  62C8  18ea           JR 62B4               

L0B_62CA:      ; vient de 0B:62C1
  62CA  fe6e           CP 6E                 
  62CC  c8             RET Z                 
  62CD  fdcb056e       BIT 5,(IY+5)          ; textflags
  62D1  20e1           JR NZ,62B4            
  62D3  c9             RET                   

L0B_62D4:      ; vient de 0B:4F9D, 0B:6190
  62D4  cdad17         CALL 17AD             
  62D7  cb6e           BIT 5,(HL)            
  62D9  2806           JR Z,62E1             
  62DB  fdcb056e       BIT 5,(IY+5)          ; textflags
  62DF  2804           JR Z,62E5             
L0B_62E1:      ; vient de 0B:62D9
  62E1  fdcb16ce       SET 1,(IY+22)         
L0B_62E5:      ; vient de 0B:62DF
  62E5  cda829         CALL 29A8             
  62E8  c9             RET                   

  62E9  fe06           CP 06                 
  62EB  2021           JR NZ,630E            
L0B_62ED:      ; vient de 0B:6263
  62ED  fdcb05ee       SET 5,(IY+5)          ; textflags
  62F1  cdad17         CALL 17AD             
  62F4  0e01           LD C,01               
  62F6  cb6e           BIT 5,(HL)            
  62F8  2801           JR Z,62FB             
  62FA  0d             DEC C                 
L0B_62FB:      ; vient de 0B:62F8
  62FB  3a3ed1         LD A,(D13E)           
  62FE  3d             DEC A                 
  62FF  2a0fc0         LD HL,(C00F)          ; _curRow
  6302  e5             PUSH HL               
  6303  320fc0         LD (C00F),A           ; _curRow
  6306  cda229         CALL 29A2             
  6309  e1             POP HL                
  630A  220fc0         LD (C00F),HL          ; _curRow
  630D  c9             RET                   

L0B_630E:      ; vient de 0B:62EB ; non atteint par le parcours
  630E  fe01           CP 01                 
  6310  2005           JR NZ,6317            
L0B_6312:      ; vient de 0B:631A ; non atteint par le parcours
  6312  2110c0         LD HL,C010            ; adresse de _curCol
  6315  34             INC (HL)              
  6316  c9             RET                   

L0B_6317:      ; vient de 0B:6310 ; non atteint par le parcours
  6317  fe04           CP 04                 
  6319  c0             RET NZ                
  631A  cd1263         CALL 6312             
  631D  c36b62         JP 626B               

L0B_6320:      ; vient de 0B:54B9, 0B:54DF
  6320  11edc8         LD DE,C8ED            
  6323  cdb10f         CALL 0FB1             
  6326  2103c9         LD HL,C903            
  6329  11f7c8         LD DE,C8F7            
  632C  c32811         JP 1128               ; _MOV18

L0B_632F:      ; vient de 0B:5F14
  632F  21edc8         LD HL,C8ED            
  6332  e7             RST 20                
  6333  cd6417         CALL 1764             
  6336  1807           JR 633F               

L0B_6338:      ; vient de 0B:5EC7
  6338  21edc8         LD HL,C8ED            
  633B  e7             RST 20                
  633C  cdb639         CALL 39B6             ; _MINUS1
L0B_633F:      ; vient de 0B:6336
  633F  216f63         LD HL,636F            
  6342  cd410f         CALL 0F41             
  6345  cd1216         CALL 1612             
  6348  cd1611         CALL 1116             ; _OP1TOOP5
  634B  210dc9         LD HL,C90D            
  634E  cd9411         CALL 1194             ; _MOV10TOOP2
  6351  ef             RST 28                
  6352  21f7c8         LD HL,C8F7            
  6355  cd9411         CALL 1194             ; _MOV10TOOP2
  6358  f7             RST 30                
  6359  cd1216         CALL 1612             
  635C  3e36           LD A,36               
  635E  cd2a32         CALL 322A             
  6361  21b5c0         LD HL,C0B5            ; adresse de _OP5
  6364  11edc8         LD DE,C8ED            
  6367  cd2811         CALL 1128             ; _MOV18
  636A  cd670f         CALL 0F67             
  636D  b7             OR A                  
  636E  c9             RET                   

L0B_636F:      ; reprise après une erreur, filet posé en 0B:633F
  636F  37             SCF                   
  6370  c9             RET                   

L0B_6371:
  6371  fdcb16f6       SET 6,(IY+22)         
  6375  cd142d         CALL 2D14             
  6378  2a0fc0         LD HL,(C00F)          ; _curRow
  637B  e5             PUSH HL               
  637C  cd8d59         CALL 598D             
  637F  e1             POP HL                
  6380  220fc0         LD (C00F),HL          ; _curRow
  6383  fdcb16b6       RES 6,(IY+22)         
  6387  c9             RET                   

L0B_6388:      ; vient de 0B:5AA0
  6388  cdd95b         CALL 5BD9             
  638B  c8             RET Z                 
  638C  cd2857         CALL 5728             
  638F  2808           JR Z,6399             
  6391  cb3f           SRL A                 
  6393  3803           JR C,6398             
  6395  f680           OR 80                 
  6397  3d             DEC A                 
L0B_6398:      ; vient de 0B:6393
  6398  3c             INC A                 
L0B_6399:      ; vient de 0B:638F
  6399  32afd1         LD (D1AF),A           
  639C  cdbe3a         CALL 3ABE             
  639F  cdae29         CALL 29AE             
  63A2  c9             RET                   

L0B_63A3:      ; vient de 0B:54D8
  63A3  cdfa3a         CALL 3AFA             
  63A6  fd7e0c         LD A,(IY+12)          
  63A9  32dbc9         LD (C9DB),A           
  63AC  fd7e0d         LD A,(IY+13)          
  63AF  32dac9         LD (C9DA),A           
  63B2  fdcb0dae       RES 5,(IY+13)         ; appflags
  63B6  fdcb0d8e       RES 1,(IY+13)         ; appTextSave (appflags)
  63BA  c9             RET                   

L0B_63BB:      ; vient de 0B:582D
  63BB  f5             PUSH AF               
  63BC  cd0c3b         CALL 3B0C             
  63BF  3adac9         LD A,(C9DA)           
  63C2  fd770d         LD (IY+13),A          
  63C5  3adbc9         LD A,(C9DB)           
  63C8  fd770c         LD (IY+12),A          
  63CB  f1             POP AF                
  63CC  c9             RET                   

  63CD  cf             RST 08                
  63CE  fd7e02         LD A,(IY+2)           
  63D1  cb67           BIT 4,A               
  63D3  c2bf16         JP NZ,16BF            
  63D6  cb6f           BIT 5,A               
  63D8  c2b416         JP NZ,16B4            
  63DB  c3cb16         JP 16CB               

  63DE  3e85           LD A,85               
  63E0  cdf300         CALL 00F3             
  63E3  c0             RET NZ                
  63E4  3e86           LD A,86               
  63E6  cdf800         CALL 00F8             
  63E9  c0             RET NZ                
  63EA  3e87           LD A,87               
  63EC  cdfd00         CALL 00FD             
  63EF  c0             RET NZ                
  63F0  3e88           LD A,88               
  63F2  c9             RET                   

L0B_63F3:
  63F3  cd0e2d         CALL 2D0E             
  63F6  2a0fc0         LD HL,(C00F)          ; _curRow
  63F9  e5             PUSH HL               
  63FA  cdf551         CALL 51F5             
  63FD  cd715c         CALL 5C71             
  6400  cd0c5a         CALL 5A0C             
  6403  e1             POP HL                
  6404  220fc0         LD (C00F),HL          ; _curRow
  6407  fdcb0156       BIT 2,(IY+1)          
  640B  2006           JR NZ,6413            
  640D  fdcb0ce6       SET 4,(IY+12)         ; curLock (curflags)
  6411  1804           JR 6417               

L0B_6413:      ; vient de 0B:640B
  6413  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
L0B_6417:      ; vient de 0B:6411
  6417  c9             RET                   

L0B_6418:      ; vient de 0B:54A8
  6418  3e85           LD A,85               
  641A  cdf300         CALL 00F3             
  641D  c0             RET NZ                
  641E  3e86           LD A,86               
  6420  cdf800         CALL 00F8             
  6423  c0             RET NZ                
  6424  3e87           LD A,87               
  6426  cdfd00         CALL 00FD             
  6429  c0             RET NZ                
  642A  3e88           LD A,88               
  642C  c9             RET                   

L0B_642D:      ; vient de 0B:6260
  642D  3a1ac9         LD A,(C91A)           
  6430  fe00           CP 00                 
  6432  2007           JR NZ,643B            
  6434  cd5a5e         CALL 5E5A             
  6437  2802           JR Z,643B             
  6439  1803           JR 643E               

L0B_643B:      ; vient de 0B:6432, 0B:6437
  643B  b7             OR A                  
  643C  1801           JR 643F               

L0B_643E:      ; vient de 0B:6439
  643E  37             SCF                   
L0B_643F:      ; vient de 0B:643C
  643F  c9             RET                   

L0B_6440:      ; vient de 0B:5A39
  6440  118ac0         LD DE,C08A            ; adresse de _OP1EXPM
  6443  0609           LD B,09               
L0B_6445:      ; vient de 0B:6449
  6445  7e             LD A,(HL)             
  6446  12             LD (DE),A             
  6447  13             INC DE                
  6448  2b             DEC HL                
  6449  10fa           DJNZ 6445             
  644B  c9             RET                   

L0B_644C:      ; vient de 0B:5DC9
  644C  f5             PUSH AF               
  644D  3845           JR C,6494             
  644F  3a6fd0         LD A,(D06F)           
  6452  fe06           CP 06                 
  6454  2022           JR NZ,6478            
  6456  3a1ac9         LD A,(C91A)           
  6459  32e0c8         LD (C8E0),A           
  645C  fe05           CP 05                 
  645E  dae164         JP C,64E1             
  6461  3e04           LD A,04               
  6463  321ac9         LD (C91A),A           
  6466  2008           JR NZ,6470            
  6468  210a00         LD HL,000A            
  646B  22e1c8         LD (C8E1),HL          
  646E  1871           JR 64E1               

L0B_6470:      ; vient de 0B:6466
  6470  211400         LD HL,0014            
  6473  22e1c8         LD (C8E1),HL          
  6476  1869           JR 64E1               

L0B_6478:      ; vient de 0B:6454
  6478  fe04           CP 04                 
  647A  2065           JR NZ,64E1            
  647C  3a1ac9         LD A,(C91A)           
  647F  fe04           CP 04                 
  6481  385e           JR C,64E1             
  6483  3e03           LD A,03               
  6485  321ac9         LD (C91A),A           
  6488  2ae1c8         LD HL,(C8E1)          
  648B  110a00         LD DE,000A            
  648E  19             ADD HL,DE             
  648F  22e1c8         LD (C8E1),HL          
  6492  184d           JR 64E1               

L0B_6494:      ; vient de 0B:644D
  6494  3a6fd0         LD A,(D06F)           
  6497  fe03           CP 03                 
  6499  2016           JR NZ,64B1            
  649B  2ae1c8         LD HL,(C8E1)          
  649E  110000         LD DE,0000            
  64A1  cd0701         CALL 0107             
  64A4  283b           JR Z,64E1             
  64A6  11f6ff         LD DE,FFF6            
  64A9  19             ADD HL,DE             
  64AA  22e1c8         LD (C8E1),HL          
  64AD  0601           LD B,01               
  64AF  1829           JR 64DA               

L0B_64B1:      ; vient de 0B:6499
  64B1  2ae1c8         LD HL,(C8E1)          
  64B4  110000         LD DE,0000            
  64B7  cd0701         CALL 0107             
  64BA  2825           JR Z,64E1             
  64BC  110a00         LD DE,000A            
  64BF  cd0701         CALL 0107             
  64C2  2004           JR NZ,64C8            
  64C4  0601           LD B,01               
  64C6  180b           JR 64D3               

L0B_64C8:      ; vient de 0B:64C2
  64C8  0602           LD B,02               
  64CA  3ae0c8         LD A,(C8E0)           
  64CD  fe05           CP 05                 
  64CF  2002           JR NZ,64D3            
  64D1  0601           LD B,01               
L0B_64D3:      ; vient de 0B:64C6, 0B:64CF
  64D3  110000         LD DE,0000            
  64D6  ed53e1c8       LD (C8E1),DE          
L0B_64DA:      ; vient de 0B:64AF
  64DA  3a1ac9         LD A,(C91A)           
  64DD  80             ADD A,B               
  64DE  321ac9         LD (C91A),A           
L0B_64E1:      ; 8 références
  64E1  cd535e         CALL 5E53             
  64E4  2006           JR NZ,64EC            
  64E6  210000         LD HL,0000            
  64E9  22e1c8         LD (C8E1),HL          
L0B_64EC:      ; vient de 0B:64E4
  64EC  f1             POP AF                
  64ED  c9             RET                   

L0B_64EE:      ; vient de 00:3464
  64EE  fdcb11ae       RES 5,(IY+17)         
  64F2  21c9cf         LD HL,CFC9            
  64F5  110800         LD DE,0008            
  64F8  060f           LD B,0F               
  64FA  97             SUB A                 
L0B_64FB:      ; vient de 0B:64FD
  64FB  77             LD (HL),A             
  64FC  19             ADD HL,DE             
  64FD  10fc           DJNZ 64FB             
  64FF  21abcf         LD HL,CFAB            ; adresse de _cmdShadow
  6502  061e           LD B,1E               
L0B_6504:      ; vient de 0B:6506
  6504  77             LD (HL),A             
  6505  23             INC HL                
  6506  10fc           DJNZ 6504             
  6508  3afdc1         LD A,(C1FD)           
  650B  b7             OR A                  
  650C  c8             RET Z                 
  650D  21ffff         LD HL,FFFF            
  6510  11feff         LD DE,FFFE            
  6513  017f00         LD BC,007F            
  6516  3d             DEC A                 
  6517  2803           JR Z,651C             
  6519  01ff00         LD BC,00FF            
L0B_651C:      ; vient de 0B:6517
  651C  3600           LD (HL),00            
  651E  edb8           LDDR                  
  6520  cd963e         CALL 3E96             
  6523  3e08           LD A,08               
  6525  323ed1         LD (D13E),A           
  6528  c9             RET                   

L0B_6529:      ; vient de 00:3470
  6529  87             ADD A,A               
  652A  5f             LD E,A                
  652B  1600           LD D,00               
  652D  21a9cf         LD HL,CFA9            
  6530  19             ADD HL,DE             
  6531  e5             PUSH HL               
  6532  87             ADD A,A               
  6533  87             ADD A,A               
  6534  5f             LD E,A                
  6535  21c1cf         LD HL,CFC1            
  6538  19             ADD HL,DE             
  6539  e5             PUSH HL               
  653A  3680           LD (HL),80            
  653C  fdcb11e6       SET 4,(IY+17)         
  6540  cd1235         CALL 3512             
  6543  cd943d         CALL 3D94             
  6546  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6549  eb             EX DE,HL              
  654A  110600         LD DE,0006            
  654D  cd0701         CALL 0107             
  6550  3801           JR C,6553             
  6552  eb             EX DE,HL              
L0B_6553:      ; vient de 0B:6550
  6553  af             XOR A                 
  6554  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  6557  7c             LD A,H                
  6558  b5             OR L                  
  6559  d1             POP DE                
  655A  e1             POP HL                
  655B  c8             RET Z                 
  655C  73             LD (HL),E             
  655D  23             INC HL                
  655E  72             LD (HL),D             
  655F  eb             EX DE,HL              
  6560  af             XOR A                 
  6561  23             INC HL                
  6562  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  6565  cd643d         CALL 3D64             ; _mm_ldir
  6568  2a96c3         LD HL,(C396)          
  656B  af             XOR A                 
  656C  3600           LD (HL),00            
  656E  c9             RET                   

L0B_656F:      ; vient de 00:3476
  656F  018000         LD BC,0080            
  6572  119cc2         LD DE,C29C            
  6575  2180ff         LD HL,FF80            
  6578  edb0           LDIR                  
  657A  0601           LD B,01               
  657C  3a41d0         LD A,(D041)           
  657F  d606           SUB 06                
  6581  3806           JR C,6589             
  6583  04             INC B                 
  6584  d605           SUB 05                
  6586  3801           JR C,6589             
  6588  04             INC B                 
L0B_6589:      ; vient de 0B:6581, 0B:6586
  6589  78             LD A,B                
  658A  3241d0         LD (D041),A           
  658D  3e01           LD A,01               
  658F  3242d0         LD (D042),A           
  6592  32fdc1         LD (C1FD),A           
  6595  21b4c1         LD HL,C1B4            
  6598  7e             LD A,(HL)             
  6599  f5             PUSH AF               
  659A  3600           LD (HL),00            
  659C  3eaa           LD A,AA               
  659E  3288c0         LD (C088),A           
  65A1  3e01           LD A,01               
L0B_65A3:      ; vient de 0B:660C
  65A3  3242d0         LD (D042),A           
  65A6  47             LD B,A                
  65A7  3efc           LD A,FC               
L0B_65A9:      ; vient de 0B:65AB
  65A9  c605           ADD A,05              
  65AB  10fc           DJNZ 65A9             
  65AD  87             ADD A,A               
  65AE  f5             PUSH AF               
  65AF  5f             LD E,A                
  65B0  1600           LD D,00               
  65B2  21a9cf         LD HL,CFA9            
  65B5  19             ADD HL,DE             
  65B6  112ec2         LD DE,C22E            
  65B9  cd2611         CALL 1126             ; _MOV10B
  65BC  f1             POP AF                
  65BD  87             ADD A,A               
  65BE  87             ADD A,A               
  65BF  5f             LD E,A                
  65C0  1600           LD D,00               
  65C2  21c1cf         LD HL,CFC1            
  65C5  19             ADD HL,DE             
  65C6  1174c2         LD DE,C274            
  65C9  012800         LD BC,0028            
  65CC  edb0           LDIR                  
  65CE  fdcb11ae       RES 5,(IY+17)         
  65D2  3a42d0         LD A,(D042)           
  65D5  47             LD B,A                
  65D6  3a41d0         LD A,(D041)           
  65D9  b8             CP B                  
  65DA  2804           JR Z,65E0             
  65DC  fdcb11ee       SET 5,(IY+17)         
L0B_65E0:      ; vient de 0B:65DA
  65E0  cdaa3c         CALL 3CAA             
L0B_65E3:      ; vient de 0B:65F9, 0B:6610, 0B:661C, 0B:662C
  65E3  cd4e3e         CALL 3E4E             ; _getkey
  65E6  47             LD B,A                
  65E7  b7             OR A                  
  65E8  2844           JR Z,662E             
  65EA  fe0b           CP 0B                 
  65EC  2020           JR NZ,660E            
  65EE  3a42d0         LD A,(D042)           
  65F1  fdcb116e       BIT 5,(IY+17)         
  65F5  2005           JR NZ,65FC            
  65F7  fe01           CP 01                 
  65F9  28e8           JR Z,65E3             
  65FB  af             XOR A                 
L0B_65FC:      ; vient de 0B:65F5
  65FC  f5             PUSH AF               
  65FD  21ffff         LD HL,FFFF            
  6600  11feff         LD DE,FFFE            
  6603  017f00         LD BC,007F            
  6606  3600           LD (HL),00            
  6608  edb8           LDDR                  
  660A  f1             POP AF                
  660B  3c             INC A                 
  660C  1895           JR 65A3               

L0B_660E:      ; vient de 0B:65EC
  660E  fec2           CP C2                 
  6610  38d1           JR C,65E3             
  6612  06c1           LD B,C1               
  6614  fec7           CP C7                 
  6616  3806           JR C,661E             
  6618  06c6           LD B,C6               
  661A  fecc           CP CC                 
  661C  30c5           JR NC,65E3            
L0B_661E:      ; vient de 0B:6616
  661E  90             SUB B                 
  661F  47             LD B,A                
  6620  87             ADD A,A               
  6621  87             ADD A,A               
  6622  87             ADD A,A               
  6623  5f             LD E,A                
  6624  1600           LD D,00               
  6626  216cc2         LD HL,C26C            
  6629  19             ADD HL,DE             
  662A  7e             LD A,(HL)             
  662B  b7             OR A                  
  662C  28b5           JR Z,65E3             
L0B_662E:      ; vient de 0B:65E8
  662E  f1             POP AF                
  662F  32b4c1         LD (C1B4),A           
  6632  78             LD A,B                
L0B_6633:      ; vient de 00:3DDC
  6633  fdcb1166       BIT 4,(IY+17)         
  6637  c8             RET Z                 
  6638  f5             PUSH AF               
  6639  3ef0           LD A,F0               
  663B  3288c0         LD (C088),A           
  663E  cd963e         CALL 3E96             
  6641  018000         LD BC,0080            
  6644  1180ff         LD DE,FF80            
  6647  219cc2         LD HL,C29C            
  664A  edb0           LDIR                  
  664C  97             SUB A                 
  664D  3206c0         LD (C006),A           
  6650  fdcb11a6       RES 4,(IY+17)         
  6654  f1             POP AF                
  6655  c9             RET                   

L0B_6656:      ; installe le contexte 0B:666Bh : ligne des tracés (Plot1, Plot2, Plot3) en haut de l'éditeur des équations ; vient de 00:2996
  6656  216b66         LD HL,666B            
  6659  cddc07         CALL 07DC             
  665C  21a873         LD HL,73A8            
  665F  3e03           LD A,03               
  6661  cd3567         CALL 6735             
  6664  af             XOR A                 
  6665  323ad1         LD (D13A),A           
  6668  c33c67         JP 673C               

; descripteur de contexte : 6 routines puis 1 octet
  666B  dw 6678h        ; L0B_6678
  666D  dw 66FCh        ; L0B_66FC
  666F  dw 66FFh        ; L0B_66FF
  6671  dw 66E4h        ; L0B_66E4
  6673  dw 66E3h        ; L0B_66E3
  6675  dw 6712h        ; L0B_6712
  6677  db 42h

L0B_6678:      ; touches de la ligne des tracés : ENTER ou A2h inverse le tracé, flèches vers les voisins, FFh sort de la ligne
  6678  dd2a3bd1       LD IX,(D13B)          
  667C  fea2           CP A2                 
  667E  2804           JR Z,6684             
  6680  fe06           CP 06                 
  6682  2013           JR NZ,6697            
L0B_6684:      ; vient de 0B:667E
  6684  cdeb67         CALL 67EB             
  6687  7e             LD A,(HL)             
  6688  ee01           XOR 01                
  668A  77             LD (HL),A             
  668B  ddcb067e       BIT 7,(IX+6)          
  668F  c8             RET Z                 
  6690  fdcb15ce       SET 1,(IY+21)         
  6694  c3c500         JP 00C5               

L0B_6697:      ; vient de 0B:6682
  6697  fe01           CP 01                 
  6699  dabf66         JP C,66BF             
  669C  fe05           CP 05                 
  669E  d2bf66         JP NC,66BF            
  66A1  3d             DEC A                 
  66A2  5f             LD E,A                
  66A3  1600           LD D,00               
  66A5  dde5           PUSH IX               
  66A7  dd19           ADD IX,DE             
  66A9  dd7e00         LD A,(IX+0)           
  66AC  dde1           POP IX                
  66AE  feff           CP FF                 
  66B0  cac766         JP Z,66C7             
  66B3  f5             PUSH AF               
  66B4  b7             OR A                  
  66B5  cd5567         CALL 6755             
  66B8  f1             POP AF                
  66B9  323ad1         LD (D13A),A           
  66BC  c33c67         JP 673C               

L0B_66BF:      ; vient de 0B:6699, 0B:669E
  66BF  c9             RET                   

  66C0  fdcb15ce       SET 1,(IY+21)         
  66C4  c3c500         JP 00C5               

L0B_66C7:      ; vient de 0B:66B0
  66C7  3e01           LD A,01               
  66C9  32fec1         LD (C1FE),A           
  66CC  c3083f         JP 3F08               

L0B_66CF:      ; partie de l'écran ligne des tracés (Plot1, Plot2, Plot3) en haut de l'éditeur des équations (contexte 0B:666Bh) ; vient de 0B:66F4
  66CF  3a39d1         LD A,(D139)           
  66D2  47             LD B,A                
  66D3  dd2a37d1       LD IX,(D137)          
L0B_66D7:      ; vient de 0B:66E0
  66D7  b7             OR A                  
  66D8  cd5567         CALL 6755             
  66DB  110a00         LD DE,000A            
  66DE  dd19           ADD IX,DE             
  66E0  10f5           DJNZ 66D7             
  66E2  c9             RET                   

L0B_66E3:
  66E3  c9             RET                   

L0B_66E4:      ; partie de l'écran ligne des tracés (Plot1, Plot2, Plot3) en haut de l'éditeur des équations (contexte 0B:666Bh)
  66E4  cd063b         CALL 3B06             
  66E7  2a0fc0         LD HL,(C00F)          ; _curRow
  66EA  e5             PUSH HL               
  66EB  210000         LD HL,0000            
  66EE  220fc0         LD (C00F),HL          ; _curRow
  66F1  cdb63c         CALL 3CB6             
  66F4  cdcf66         CALL 66CF             
  66F7  e1             POP HL                
  66F8  220fc0         LD (C00F),HL          ; _curRow
  66FB  c9             RET                   

L0B_66FC:
  66FC  c3f43a         JP 3AF4               

L0B_66FF:
  66FF  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  6703  fdcb1b86       RES 0,(IY+27)         
  6707  fdcb1b8e       RES 1,(IY+27)         
  670B  cd0773         CALL 7307             
  670E  cd582e         CALL 2E58             
  6711  c9             RET                   

L0B_6712:      ; partie de l'écran ligne des tracés (Plot1, Plot2, Plot3) en haut de l'éditeur des équations (contexte 0B:666Bh)
  6712  3a6fd0         LD A,(D06F)           
  6715  3003           JR NC,671A            
  6717  3c             INC A                 
  6718  1801           JR 671B               

L0B_671A:      ; vient de 0B:6715
  671A  3d             DEC A                 
L0B_671B:      ; vient de 0B:6718
  671B  326fd0         LD (D06F),A           
  671E  2aadc1         LD HL,(C1AD)          
  6721  e9             JP (HL)               

L0B_6722:      ; partie de l'écran ligne des tracés (Plot1, Plot2, Plot3) en haut de l'éditeur des équations (contexte 0B:666Bh) ; vient de 0B:67B9
  6722  f5             PUSH AF               
  6723  d5             PUSH DE               
  6724  dde5           PUSH IX               
L0B_6726:      ; vient de 0B:672E
  6726  7e             LD A,(HL)             
  6727  23             INC HL                
  6728  b7             OR A                  
  6729  2805           JR Z,6730             
  672B  cde23a         CALL 3AE2             ; _vputmap
  672E  30f6           JR NC,6726            
L0B_6730:      ; vient de 0B:6729
  6730  dde1           POP IX                
  6732  d1             POP DE                
  6733  f1             POP AF                
  6734  c9             RET                   

L0B_6735:      ; partie de l'écran ligne des tracés (Plot1, Plot2, Plot3) en haut de l'éditeur des équations (contexte 0B:666Bh) ; vient de 0B:6661
  6735  2237d1         LD (D137),HL          
  6738  3239d1         LD (D139),A           
  673B  c9             RET                   

L0B_673C:      ; IX = adresse de l'article courant de la ligne des tracés (liste + 10 × D13Ah), aussi en D13Bh ; vient de 0B:6668, 0B:66BC
  673C  3a3ad1         LD A,(D13A)           
  673F  6f             LD L,A                
  6740  2600           LD H,00               
  6742  5d             LD E,L                
  6743  54             LD D,H                
  6744  29             ADD HL,HL             
  6745  29             ADD HL,HL             
  6746  29             ADD HL,HL             
  6747  19             ADD HL,DE             
  6748  19             ADD HL,DE             
  6749  ed5b37d1       LD DE,(D137)          
  674D  19             ADD HL,DE             
  674E  223bd1         LD (D13B),HL          
  6751  e5             PUSH HL               
  6752  dde1           POP IX                
  6754  c9             RET                   

L0B_6755:      ; vient de 00:3C62, 0B:66B5, 0B:66D8
  6755  c5             PUSH BC               
  6756  3aeac3         LD A,(C3EA)           
  6759  f5             PUSH AF               
  675A  ddcb0676       BIT 6,(IX+6)          
  675E  2034           JR NZ,6794            
  6760  dd6e04         LD L,(IX+4)           
  6763  dd6605         LD H,(IX+5)           
  6766  220fc0         LD (C00F),HL          ; _curRow
  6769  3013           JR NC,677E            
  676B  dd7e06         LD A,(IX+6)           
  676E  e60f           AND 0F                
  6770  47             LD B,A                
  6771  fdcb05de       SET 3,(IY+5)          ; textInverse (textflags)
  6775  3e20           LD A,20               
L0B_6777:      ; vient de 0B:677A
  6777  cdb63f         CALL 3FB6             ; _putc
  677A  10fb           DJNZ 6777             
  677C  1810           JR 678E               

L0B_677E:      ; vient de 0B:6769
  677E  cdbe67         CALL 67BE             
  6781  fdcb055e       BIT 3,(IY+5)          ; textInverse (textflags)
  6785  2004           JR NZ,678B            
  6787  fdcb17fe       SET 7,(IY+23)         
L0B_678B:      ; vient de 0B:6785
  678B  cd4952         CALL 5249             
L0B_678E:      ; vient de 0B:677C, 0B:67B4, 0B:67BC
  678E  f1             POP AF                
  678F  32eac3         LD (C3EA),A           
  6792  c1             POP BC                
  6793  c9             RET                   

L0B_6794:      ; vient de 0B:675E
  6794  dd6604         LD H,(IX+4)           
  6797  dd6e05         LD L,(IX+5)           
  679A  227cc3         LD (C37C),HL          ; _penCol
  679D  fdcb05ce       SET 1,(IY+5)          ; textEraseBelow (textflags)
  67A1  3013           JR NC,67B6            
  67A3  dd7e06         LD A,(IX+6)           
  67A6  e61f           AND 1F                
  67A8  47             LD B,A                
  67A9  fdcb05de       SET 3,(IY+5)          ; textInverse (textflags)
L0B_67AD:      ; vient de 0B:67B2
  67AD  3e20           LD A,20               
  67AF  cde23a         CALL 3AE2             ; _vputmap
  67B2  10f9           DJNZ 67AD             
  67B4  18d8           JR 678E               

L0B_67B6:      ; vient de 0B:67A1
  67B6  cdbe67         CALL 67BE             
  67B9  cd2267         CALL 6722             
  67BC  18d0           JR 678E               

L0B_67BE:      ; partie de l'écran ligne des tracés (Plot1, Plot2, Plot3) en haut de l'éditeur des équations (contexte 0B:666Bh) ; vient de 0B:677E, 0B:67B6
  67BE  cdd367         CALL 67D3             
  67C1  2004           JR NZ,67C7            
  67C3  fdcb05de       SET 3,(IY+5)          ; textInverse (textflags)
L0B_67C7:      ; vient de 0B:67C1
  67C7  dd5e07         LD E,(IX+7)           
  67CA  1600           LD D,00               
  67CC  21a273         LD HL,73A2            
  67CF  19             ADD HL,DE             
  67D0  c33300         JP 0033               

L0B_67D3:      ; partie de l'écran ligne des tracés (Plot1, Plot2, Plot3) en haut de l'éditeur des équations (contexte 0B:666Bh) ; vient de 0B:67BE
  67D3  cdeb67         CALL 67EB             
  67D6  f5             PUSH AF               
  67D7  3ab4c1         LD A,(C1B4)           
  67DA  fe49           CP 49                 
  67DC  2806           JR Z,67E4             
  67DE  f1             POP AF                
  67DF  dc4812         CALL C,1248           
  67E2  1801           JR 67E5               

L0B_67E4:      ; vient de 0B:67DC
  67E4  f1             POP AF                
L0B_67E5:      ; vient de 0B:67E2
  67E5  e60f           AND 0F                
  67E7  ddbe09         CP (IX+9)             
  67EA  c9             RET                   

L0B_67EB:      ; octet de marche du tracé de l'article IX : C86Bh + (IX+8) / 2 ; vient de 0B:6684, 0B:67D3
  67EB  dd7e08         LD A,(IX+8)           
  67EE  5f             LD E,A                
  67EF  cb3b           SRL E                 
  67F1  f5             PUSH AF               
  67F2  1600           LD D,00               
  67F4  216bc8         LD HL,C86B            
  67F7  19             ADD HL,DE             
  67F8  f1             POP AF                
  67F9  7e             LD A,(HL)             
  67FA  c9             RET                   

L0B_67FB:      ; installe le contexte 0B:684Ch : réglage de la table (TABLE SETUP) ; vient de 00:3F50
  67FB  cdee3d         CALL 3DEE             ; _clrScrn
  67FE  cd963e         CALL 3E96             
  6801  fdcb11d6       SET 2,(IY+17)         
  6805  3e89           LD A,89               
  6807  cdf63b         CALL 3BF6             
  680A  214c68         LD HL,684C            
  680D  cdd107         CALL 07D1             
  6810  215d28         LD HL,285D            
  6813  cd743c         CALL 3C74             
  6816  21cc50         LD HL,50CC            
  6819  cd2868         CALL 6828             
  681C  3e03           LD A,03               
  681E  cd783b         CALL 3B78             
  6821  cd723b         CALL 3B72             
  6824  cd182c         CALL 2C18             
  6827  c9             RET                   

L0B_6828:      ; partie de l'écran réglage de la table (TABLE SETUP) (contexte 0B:684Ch) ; vient de 0B:6819
  6828  2269d0         LD (D069),HL          
  682B  cd0c2c         CALL 2C0C             
  682E  c9             RET                   

L0B_682F:      ; installe le contexte 0B:684Ch : réglage de la table (TABLE SETUP) ; vient de 0B:6836
  682F  214c68         LD HL,684C            
  6832  cddc07         CALL 07DC             
  6835  c9             RET                   

L0B_6836:      ; vient de 00:3B2A
  6836  cd2f68         CALL 682F             
  6839  cd122c         CALL 2C12             
  683C  c9             RET                   

L0B_683D:      ; partie de l'écran réglage de la table (TABLE SETUP) (contexte 0B:684Ch)
  683D  cd842c         CALL 2C84             
  6840  2a0fc0         LD HL,(C00F)          ; _curRow
  6843  e5             PUSH HL               
  6844  cd723b         CALL 3B72             
  6847  e1             POP HL                
  6848  220fc0         LD (C00F),HL          ; _curRow
  684B  c9             RET                   

; descripteur de contexte : 6 routines puis 1 octet
  684C  dw 2C1Eh        ; L00_2C1E
  684E  dw 2DC2h        ; L00_2DC2
  6850  dw 2C78h        ; L00_2C78
  6852  dw 6859h        ; L0B_6859
  6854  dw 683Dh        ; L0B_683D
  6856  dw 2C7Eh        ; L00_2C7E
  6858  db 0Ah

L0B_6859:      ; partie de l'écran réglage de la table (TABLE SETUP) (contexte 0B:684Ch)
  6859  cd063b         CALL 3B06             
  685C  2a0fc0         LD HL,(C00F)          ; _curRow
  685F  e5             PUSH HL               
  6860  cd723b         CALL 3B72             
  6863  e1             POP HL                
  6864  220fc0         LD (C00F),HL          ; _curRow
  6867  c9             RET                   

L0B_6868:      ; vient de 0B:6B04
  6868  3e05           LD A,05               
  686A  32b9d2         LD (D2B9),A           
  686D  2e00           LD L,00               
  686F  7d             LD A,L                
  6870  e5             PUSH HL               
  6871  32b8d2         LD (D2B8),A           
  6874  cdd068         CALL 68D0             
  6877  c39b68         JP 689B               

L0B_687A:      ; vient de 0B:6B09
  687A  3e05           LD A,05               
  687C  32b9d2         LD (D2B9),A           
  687F  2e01           LD L,01               
  6881  7d             LD A,L                
  6882  e5             PUSH HL               
  6883  32b8d2         LD (D2B8),A           
  6886  cdd068         CALL 68D0             
  6889  c39b68         JP 689B               

L0B_688C:      ; vient de 0B:6B0E
  688C  3e05           LD A,05               
  688E  32b9d2         LD (D2B9),A           
  6891  2e02           LD L,02               
  6893  7d             LD A,L                
  6894  e5             PUSH HL               
  6895  32b8d2         LD (D2B8),A           
  6898  cdd068         CALL 68D0             
L0B_689B:      ; vient de 0B:6877, 0B:6889, 0B:69A0
  689B  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  689F  cdb268         CALL 68B2             
  68A2  cdee3d         CALL 3DEE             ; _clrScrn
  68A5  cdaa3c         CALL 3CAA             
  68A8  e1             POP HL                
  68A9  cd5d71         CALL 715D             
  68AC  cdbc6f         CALL 6FBC             
  68AF  cd603b         CALL 3B60             
L0B_68B2:      ; vient de 0B:689F, 0B:6BB2, 0B:6FA6, 0B:6FB8
  68B2  3ab8d2         LD A,(D2B8)           
  68B5  3c             INC A                 
  68B6  32fec1         LD (C1FE),A           
  68B9  fdcb1bc6       SET 0,(IY+27)         
  68BD  c9             RET                   

L0B_68BE:      ; partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) ; vient de 0B:69B3, 0B:6D53, 0B:6E1B, 0B:6EF7
  68BE  3ab8d2         LD A,(D2B8)           
  68C1  3c             INC A                 
  68C2  c605           ADD A,05              
  68C4  32fec1         LD (C1FE),A           
  68C7  fdcb1b86       RES 0,(IY+27)         
  68CB  fdcb1bce       SET 1,(IY+27)         
  68CF  c9             RET                   

L0B_68D0:      ; partie de l'écran tracés statistiques (STAT PLOTS) (contexte 0B:6AE4h) ; vient de 0B:6874, 0B:6886, 0B:6898
  68D0  cd5371         CALL 7153             
  68D3  11c3c8         LD DE,C8C3            
  68D6  011d00         LD BC,001D            
  68D9  edb0           LDIR                  
  68DB  c9             RET                   

L0B_68DC:      ; vient de 00:3B24, 0B:6D00, 0B:72FC
  68DC  3ab8d2         LD A,(D2B8)           
  68DF  6f             LD L,A                
  68E0  cd8e71         CALL 718E             
  68E3  fe00           CP 00                 
  68E5  280f           JR Z,68F6             
  68E7  3ab8d2         LD A,(D2B8)           
  68EA  6f             LD L,A                
  68EB  cd5d71         CALL 715D             
  68EE  cdf768         CALL 68F7             
  68F1  3003           JR NC,68F6            
  68F3  cdc500         CALL 00C5             
L0B_68F6:      ; vient de 0B:68E5, 0B:68F1
  68F6  c9             RET                   

L0B_68F7:      ; partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) ; vient de 0B:68EE
  68F7  dde5           PUSH IX               
  68F9  dd210000       LD IX,0000            
  68FD  dd39           ADD IX,SP             
  68FF  e5             PUSH HL               
  6900  3b             DEC SP                
  6901  21c673         LD HL,73C6            
  6904  5f             LD E,A                
  6905  1600           LD D,00               
  6907  19             ADD HL,DE             
  6908  7e             LD A,(HL)             
  6909  dd77fe         LD (IX-2),A           
  690C  cb47           BIT 0,A               
  690E  2810           JR Z,6920             
  6910  3ab8d2         LD A,(D2B8)           
  6913  6f             LD L,A                
  6914  cd5d71         CALL 715D             
  6917  6f             LD L,A                
  6918  3ac3c8         LD A,(C8C3)           
  691B  e60f           AND 0F                
  691D  bd             CP L                  
  691E  205d           JR NZ,697D            
L0B_6920:      ; vient de 0B:690E
  6920  dd7efe         LD A,(IX-2)           
  6923  cb4f           BIT 1,A               
  6925  280f           JR Z,6936             
  6927  3ab8d2         LD A,(D2B8)           
  692A  6f             LD L,A                
  692B  cd9971         CALL 7199             
  692E  11c4c8         LD DE,C8C4            
  6931  cd8c69         CALL 698C             
  6934  3847           JR C,697D             
L0B_6936:      ; vient de 0B:6925
  6936  dd7efe         LD A,(IX-2)           
  6939  cb57           BIT 2,A               
  693B  280f           JR Z,694C             
  693D  3ab8d2         LD A,(D2B8)           
  6940  6f             LD L,A                
  6941  cda171         CALL 71A1             
  6944  11cdc8         LD DE,C8CD            
  6947  cd8c69         CALL 698C             
  694A  3831           JR C,697D             
L0B_694C:      ; vient de 0B:693B
  694C  dd7efe         LD A,(IX-2)           
  694F  cb5f           BIT 3,A               
  6951  280f           JR Z,6962             
  6953  3ab8d2         LD A,(D2B8)           
  6956  6f             LD L,A                
  6957  cda971         CALL 71A9             
  695A  11d6c8         LD DE,C8D6            
  695D  cd8c69         CALL 698C             
  6960  381b           JR C,697D             
L0B_6962:      ; vient de 0B:6951
  6962  dd7efe         LD A,(IX-2)           
  6965  cb67           BIT 4,A               
  6967  2811           JR Z,697A             
  6969  3ab8d2         LD A,(D2B8)           
  696C  6f             LD L,A                
  696D  cd7171         CALL 7171             
  6970  6f             LD L,A                
  6971  3ac3c8         LD A,(C8C3)           
  6974  cd8369         CALL 6983             
  6977  bd             CP L                  
  6978  2003           JR NZ,697D            
L0B_697A:      ; vient de 0B:6967
  697A  b7             OR A                  
  697B  1801           JR 697E               

L0B_697D:      ; vient de 0B:691E, 0B:6934, 0B:694A, 0B:6960, 0B:6978
  697D  37             SCF                   
L0B_697E:      ; vient de 0B:697B
  697E  ddf9           LD SP,IX              
  6980  dde1           POP IX                
  6982  c9             RET                   

L0B_6983:      ; vient de 0B:6974, 0B:7175
  6983  cb3f           SRL A                 
  6985  cb3f           SRL A                 
  6987  cb3f           SRL A                 
  6989  cb3f           SRL A                 
  698B  c9             RET                   

L0B_698C:      ; partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) ; vient de 0B:6931, 0B:6947, 0B:695D
  698C  46             LD B,(HL)             
  698D  1a             LD A,(DE)             
  698E  b8             CP B                  
  698F  200d           JR NZ,699E            
  6991  23             INC HL                
  6992  13             INC DE                
L0B_6993:      ; vient de 0B:6999
  6993  1a             LD A,(DE)             
  6994  be             CP (HL)               
  6995  2007           JR NZ,699E            
  6997  23             INC HL                
  6998  13             INC DE                
  6999  10f8           DJNZ 6993             
  699B  b7             OR A                  
  699C  1801           JR 699F               

L0B_699E:      ; vient de 0B:698F, 0B:6995
  699E  37             SCF                   
L0B_699F:      ; vient de 0B:699C
  699F  c9             RET                   

L0B_69A0:      ; vient de 0B:6DEF, 0B:6EC2, 0B:6F3C
  69A0  c39b68         JP 689B               

L0B_69A3:      ; installe le contexte 0B:6AF1h : définition d'un tracé statistique (« Xlist Name= ») ; vient de 00:3B30, 0B:6DD8
  69A3  21f16a         LD HL,6AF1            
  69A6  cddc07         CALL 07DC             
  69A9  3e00           LD A,00               
  69AB  32b9d2         LD (D2B9),A           
  69AE  3e26           LD A,26               
  69B0  32b4c1         LD (C1B4),A           
  69B3  cdbe68         CALL 68BE             
  69B6  3e81           LD A,81               
  69B8  cdf63b         CALL 3BF6             
  69BB  c9             RET                   

L0B_69BC:      ; vient de 0B:69D6
  69BC  cdee3d         CALL 3DEE             ; _clrScrn
  69BF  cdaa3c         CALL 3CAA             
  69C2  3e80           LD A,80               
  69C4  cd7a3c         CALL 3C7A             
  69C7  c9             RET                   

L0B_69C8:      ; installe le contexte 0B:6AE4h : tracés statistiques (STAT PLOTS) ; vient de 00:3F26, 0B:6D03
  69C8  fdcb1b86       RES 0,(IY+27)         
  69CC  fdcb11fe       SET 7,(IY+17)         
  69D0  21e46a         LD HL,6AE4            
  69D3  cddc07         CALL 07DC             
  69D6  cdbc69         CALL 69BC             
  69D9  3e06           LD A,06               
  69DB  326fd0         LD (D06F),A           
  69DE  3eff           LD A,FF               
  69E0  32b9d2         LD (D2B9),A           
L0B_69E3:      ; affiche « K(Q(W(ᵇ » ; vient de 0B:6AFE
  69E3  fdcb0ce6       SET 4,(IY+12)         ; curLock (curflags)
  69E7  21a128         LD HL,28A1            
  69EA  cd743c         CALL 3C74             
  69ED  2600           LD H,00               
  69EF  2e01           LD L,01               
  69F1  220fc0         LD (C00F),HL          ; _curRow
  69F4  2610           LD H,10               
  69F6  2e00           LD L,00               
  69F8  227cc3         LD (C37C),HL          ; _penCol
  69FB  0e00           LD C,00               
L0B_69FD:      ; vient de 0B:6AE0
  69FD  3e00           LD A,00               
  69FF  3210c0         LD (C010),A           ; _curCol
  6A02  327cc3         LD (C37C),A           ; _penCol
  6A05  79             LD A,C                
  6A06  3c             INC A                 
  6A07  c630           ADD A,30              
  6A09  cdb63f         CALL 3FB6             ; _putc
  6A0C  3e3a           LD A,3A               
  6A0E  cdb63f         CALL 3FB6             ; _putc
  6A11  59             LD E,C                
  6A12  cb23           SLA E                 
  6A14  1600           LD D,00               
  6A16  21a273         LD HL,73A2            
  6A19  19             ADD HL,DE             
  6A1A  cd3300         CALL 0033             
  6A1D  cdd03d         CALL 3DD0             ; _puts
  6A20  3ece           LD A,CE               
  6A22  cdb63f         CALL 3FB6             ; _putc
  6A25  3e4f           LD A,4F               
  6A27  cdb63f         CALL 3FB6             ; _putc
  6A2A  69             LD L,C                
  6A2B  cd8e71         CALL 718E             
  6A2E  cb47           BIT 0,A               
  6A30  2807           JR Z,6A39             
  6A32  3e6e           LD A,6E               
  6A34  cdb63f         CALL 3FB6             ; _putc
  6A37  180a           JR 6A43               

L0B_6A39:      ; vient de 0B:6A30
  6A39  3e66           LD A,66               
  6A3B  cdb63f         CALL 3FB6             ; _putc
  6A3E  3e66           LD A,66               
  6A40  cdb63f         CALL 3FB6             ; _putc
L0B_6A43:      ; vient de 0B:6A37
  6A43  2a0fc0         LD HL,(C00F)          ; _curRow
  6A46  2c             INC L                 
  6A47  220fc0         LD (C00F),HL          ; _curRow
  6A4A  3a6fd0         LD A,(D06F)           
  6A4D  bd             CP L                  
  6A4E  dae36a         JP C,6AE3             
  6A51  69             LD L,C                
  6A52  cd5d71         CALL 715D             
  6A55  cdd070         CALL 70D0             
  6A58  3e13           LD A,13               
  6A5A  327cc3         LD (C37C),A           ; _penCol
  6A5D  69             LD L,C                
  6A5E  cd9971         CALL 7199             
  6A61  3e00           LD A,00               
  6A63  be             CP (HL)               
  6A64  2007           JR NZ,6A6D            
  6A66  cd3a72         CALL 723A             
  6A69  69             LD L,C                
  6A6A  cd9971         CALL 7199             
L0B_6A6D:      ; vient de 0B:6A64
  6A6D  cd4671         CALL 7146             
  6A70  3e46           LD A,46               
  6A72  327cc3         LD (C37C),A           ; _penCol
  6A75  69             LD L,C                
  6A76  cd5d71         CALL 715D             
  6A79  21c673         LD HL,73C6            
  6A7C  5f             LD E,A                
  6A7D  1600           LD D,00               
  6A7F  19             ADD HL,DE             
  6A80  7e             LD A,(HL)             
  6A81  f5             PUSH AF               
  6A82  cb57           BIT 2,A               
  6A84  2815           JR Z,6A9B             
  6A86  69             LD L,C                
  6A87  cda171         CALL 71A1             
  6A8A  3e00           LD A,00               
  6A8C  be             CP (HL)               
  6A8D  2007           JR NZ,6A96            
  6A8F  cd4572         CALL 7245             
  6A92  69             LD L,C                
  6A93  cda171         CALL 71A1             
L0B_6A96:      ; vient de 0B:6A8D
  6A96  cd4671         CALL 7146             
  6A99  1819           JR 6AB4               

L0B_6A9B:      ; vient de 0B:6A84
  6A9B  f1             POP AF                
  6A9C  f5             PUSH AF               
  6A9D  cb5f           BIT 3,A               
  6A9F  2813           JR Z,6AB4             
  6AA1  69             LD L,C                
  6AA2  cda971         CALL 71A9             
  6AA5  3e00           LD A,00               
  6AA7  be             CP (HL)               
  6AA8  2007           JR NZ,6AB1            
  6AAA  cd4572         CALL 7245             
  6AAD  69             LD L,C                
  6AAE  cda971         CALL 71A9             
L0B_6AB1:      ; vient de 0B:6AA8
  6AB1  cd4671         CALL 7146             
L0B_6AB4:      ; vient de 0B:6A99, 0B:6A9F
  6AB4  f1             POP AF                
  6AB5  f5             PUSH AF               
  6AB6  cb67           BIT 4,A               
  6AB8  280c           JR Z,6AC6             
  6ABA  3e14           LD A,14               
  6ABC  3210c0         LD (C010),A           ; _curCol
  6ABF  69             LD L,C                
  6AC0  cd7171         CALL 7171             
  6AC3  cdb870         CALL 70B8             
L0B_6AC6:      ; vient de 0B:6AB8
  6AC6  f1             POP AF                
  6AC7  2a0fc0         LD HL,(C00F)          ; _curRow
  6ACA  2c             INC L                 
  6ACB  220fc0         LD (C00F),HL          ; _curRow
  6ACE  3a6fd0         LD A,(D06F)           
  6AD1  bd             CP L                  
  6AD2  380f           JR C,6AE3             
  6AD4  0c             INC C                 
  6AD5  3a7dc3         LD A,(C37D)           ; _penRow
  6AD8  c610           ADD A,10              
  6ADA  327dc3         LD (C37D),A           ; _penRow
  6ADD  79             LD A,C                
  6ADE  fe03           CP 03                 
  6AE0  dafd69         JP C,69FD             
L0B_6AE3:      ; vient de 0B:6A4E, 0B:6AD2
  6AE3  c9             RET                   

; descripteur de contexte : 6 routines puis 1 octet
  6AE4  dw 6B02h        ; L0B_6B02
  6AE6  dw 66FCh        ; L0B_66FC
  6AE8  dw 66FFh        ; L0B_66FF
  6AEA  dw 6AFEh        ; L0B_6AFE
  6AEC  dw 66E3h        ; L0B_66E3
  6AEE  dw 7365h        ; L0B_7365
  6AF0  db 12h

; descripteur de contexte : 6 routines puis 1 octet
  6AF1  dw 6C8Ah        ; L0B_6C8A
  6AF3  dw 7283h        ; L0B_7283
  6AF5  dw 7283h        ; L0B_7283
  6AF7  dw 6B1Bh        ; L0B_6B1B
  6AF9  dw 6C07h        ; L0B_6C07
  6AFB  dw 7365h        ; L0B_7365
  6AFD  db D2h

L0B_6AFE:      ; affiche « K(Q(W(ᵇ »
  6AFE  cde369         CALL 69E3             
  6B01  c9             RET                   

L0B_6B02:      ; partie de l'écran tracés statistiques (STAT PLOTS) (contexte 0B:6AE4h)
  6B02  fed0           CP D0                 
  6B04  ca6868         JP Z,6868             
  6B07  fed1           CP D1                 
  6B09  ca7a68         JP Z,687A             
  6B0C  fed2           CP D2                 
  6B0E  ca8c68         JP Z,688C             
  6B11  fe06           CP 06                 
  6B13  c8             RET Z                 
  6B14  79             LD A,C                
  6B15  fe00           CP 00                 
  6B17  c27705         JP NZ,0577            
  6B1A  c9             RET                   

L0B_6B1B:      ; partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) ; vient de 0B:6BC2, 0B:6BD5, 0B:6DAB
  6B1B  3ab8d2         LD A,(D2B8)           
  6B1E  6f             LD L,A                
  6B1F  cd5d71         CALL 715D             
  6B22  cdbc6f         CALL 6FBC             
  6B25  c9             RET                   

L0B_6B26:      ; vient de 00:3B36, 0B:6D06
  6B26  2a0fc0         LD HL,(C00F)          ; _curRow
  6B29  e5             PUSH HL               
  6B2A  fed0           CP D0                 
  6B2C  2004           JR NZ,6B32            
  6B2E  3e00           LD A,00               
  6B30  1829           JR 6B5B               

L0B_6B32:      ; vient de 0B:6B2C
  6B32  fed1           CP D1                 
  6B34  2004           JR NZ,6B3A            
  6B36  3e01           LD A,01               
  6B38  1821           JR 6B5B               

L0B_6B3A:      ; vient de 0B:6B34
  6B3A  fed2           CP D2                 
  6B3C  2004           JR NZ,6B42            
  6B3E  3e02           LD A,02               
  6B40  1819           JR 6B5B               

L0B_6B42:      ; vient de 0B:6B3C
  6B42  f5             PUSH AF               
  6B43  cd1073         CALL 7310             
  6B46  dae46b         JP C,6BE4             
  6B49  79             LD A,C                
  6B4A  fe00           CP 00                 
  6B4C  cae46b         JP Z,6BE4             
  6B4F  f1             POP AF                
  6B50  e1             POP HL                
  6B51  220fc0         LD (C00F),HL          ; _curRow
  6B54  fe06           CP 06                 
  6B56  c27705         JP NZ,0577            
  6B59  b7             OR A                  
  6B5A  c9             RET                   

L0B_6B5B:      ; vient de 0B:6B30, 0B:6B38, 0B:6B40
  6B5B  f5             PUSH AF               
  6B5C  3ab9d2         LD A,(D2B9)           
  6B5F  fe01           CP 01                 
  6B61  2015           JR NZ,6B78            
  6B63  3e06           LD A,06               
  6B65  cd3673         CALL 7336             
  6B68  3ab8d2         LD A,(D2B8)           
  6B6B  6f             LD L,A                
  6B6C  cd9971         CALL 7199             
  6B6F  cdc071         CALL 71C0             
  6B72  cd1470         CALL 7014             
  6B75  c3cb6b         JP 6BCB               

L0B_6B78:      ; vient de 0B:6B61
  6B78  fe02           CP 02                 
  6B7A  2015           JR NZ,6B91            
  6B7C  3e06           LD A,06               
  6B7E  cd3673         CALL 7336             
  6B81  3ab8d2         LD A,(D2B8)           
  6B84  6f             LD L,A                
  6B85  cda171         CALL 71A1             
  6B88  cdc071         CALL 71C0             
  6B8B  cd3870         CALL 7038             
  6B8E  c3cb6b         JP 6BCB               

L0B_6B91:      ; vient de 0B:6B7A
  6B91  fe03           CP 03                 
  6B93  2015           JR NZ,6BAA            
  6B95  3e06           LD A,06               
  6B97  cd3673         CALL 7336             
  6B9A  3ab8d2         LD A,(D2B8)           
  6B9D  6f             LD L,A                
  6B9E  cda971         CALL 71A9             
  6BA1  cdc071         CALL 71C0             
  6BA4  cd5c70         CALL 705C             
  6BA7  c3cb6b         JP 6BCB               

L0B_6BAA:      ; vient de 0B:6B93
  6BAA  fe05           CP 05                 
  6BAC  201d           JR NZ,6BCB            
  6BAE  f1             POP AF                
  6BAF  32b8d2         LD (D2B8),A           
  6BB2  cdb268         CALL 68B2             
  6BB5  2a0fc0         LD HL,(C00F)          ; _curRow
  6BB8  e5             PUSH HL               
  6BB9  cdee3d         CALL 3DEE             ; _clrScrn
  6BBC  cdaa3c         CALL 3CAA             
  6BBF  cd663b         CALL 3B66             
  6BC2  cd1b6b         CALL 6B1B             
  6BC5  e1             POP HL                
  6BC6  220fc0         LD (C00F),HL          ; _curRow
  6BC9  1810           JR 6BDB               

L0B_6BCB:      ; vient de 0B:6B75, 0B:6B8E, 0B:6BA7, 0B:6BAC
  6BCB  f1             POP AF                
  6BCC  32b8d2         LD (D2B8),A           
  6BCF  cdee3d         CALL 3DEE             ; _clrScrn
  6BD2  cd663b         CALL 3B66             
  6BD5  cd1b6b         CALL 6B1B             
  6BD8  cda66f         CALL 6FA6             
L0B_6BDB:      ; vient de 0B:6BC9
  6BDB  e1             POP HL                
  6BDC  220fc0         LD (C00F),HL          ; _curRow
  6BDF  cdeb6b         CALL 6BEB             
  6BE2  37             SCF                   
  6BE3  c9             RET                   

L0B_6BE4:      ; vient de 0B:6B46, 0B:6B4C
  6BE4  f1             POP AF                
  6BE5  b7             OR A                  
  6BE6  e1             POP HL                
  6BE7  220fc0         LD (C00F),HL          ; _curRow
  6BEA  c9             RET                   

L0B_6BEB:      ; partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) ; vient de 0B:6BDF
  6BEB  3ab9d2         LD A,(D2B9)           
  6BEE  fe01           CP 01                 
  6BF0  2004           JR NZ,6BF6            
  6BF2  3e0b           LD A,0B               
  6BF4  180d           JR 6C03               

L0B_6BF6:      ; vient de 0B:6BF0
  6BF6  fe02           CP 02                 
  6BF8  2004           JR NZ,6BFE            
  6BFA  3e0b           LD A,0B               
  6BFC  1805           JR 6C03               

L0B_6BFE:      ; vient de 0B:6BF8
  6BFE  fe03           CP 03                 
  6C00  c0             RET NZ                
  6C01  3e05           LD A,05               
L0B_6C03:      ; vient de 0B:6BF4, 0B:6BFC
  6C03  3210c0         LD (C010),A           ; _curCol
  6C06  c9             RET                   

L0B_6C07:      ; partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h)
  6C07  cdee3d         CALL 3DEE             ; _clrScrn
  6C0A  cdaa3c         CALL 3CAA             
  6C0D  3e36           LD A,36               
  6C0F  cdf63b         CALL 3BF6             
  6C12  cddc2b         CALL 2BDC             
  6C15  cd422c         CALL 2C42             
  6C18  3ab9d2         LD A,(D2B9)           
  6C1B  fe01           CP 01                 
  6C1D  2018           JR NZ,6C37            
  6C1F  0600           LD B,00               
  6C21  0e03           LD C,03               
  6C23  118328         LD DE,2883            
  6C26  cd0a70         CALL 700A             
  6C29  3ab8d2         LD A,(D2B8)           
  6C2C  6f             LD L,A                
  6C2D  cd5d71         CALL 715D             
  6C30  cb8f           RES 1,A               
  6C32  21030b         LD HL,0B03            
  6C35  1835           JR 6C6C               

L0B_6C37:      ; vient de 0B:6C1D
  6C37  fe02           CP 02                 
  6C39  2018           JR NZ,6C53            
  6C3B  0600           LD B,00               
  6C3D  0e04           LD C,04               
  6C3F  118f28         LD DE,288F            
  6C42  cd0a70         CALL 700A             
  6C45  3ab8d2         LD A,(D2B8)           
  6C48  6f             LD L,A                
  6C49  cd5d71         CALL 715D             
  6C4C  cb97           RES 2,A               
  6C4E  21040b         LD HL,0B04            
  6C51  1819           JR 6C6C               

L0B_6C53:      ; vient de 0B:6C39
  6C53  fe03           CP 03                 
  6C55  c0             RET NZ                
  6C56  0600           LD B,00               
  6C58  0e04           LD C,04               
  6C5A  117d28         LD DE,287D            
  6C5D  cd0a70         CALL 700A             
  6C60  3ab8d2         LD A,(D2B8)           
  6C63  6f             LD L,A                
  6C64  cd5d71         CALL 715D             
  6C67  cb9f           RES 3,A               
  6C69  210405         LD HL,0504            
L0B_6C6C:      ; vient de 0B:6C35, 0B:6C51
  6C6C  e5             PUSH HL               
  6C6D  cdbc6f         CALL 6FBC             
  6C70  e1             POP HL                
  6C71  220fc0         LD (C00F),HL          ; _curRow
  6C74  cd5a2c         CALL 2C5A             
  6C77  216573         LD HL,7365            
  6C7A  22b1c1         LD (C1B1),HL          
  6C7D  218372         LD HL,7283            
  6C80  22a9c1         LD (C1A9),HL          
  6C83  218372         LD HL,7283            
  6C86  22abc1         LD (C1AB),HL          
  6C89  c9             RET                   

L0B_6C8A:      ; partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h)
  6C8A  fe07           CP 07                 
  6C8C  2078           JR NZ,6D06            
  6C8E  cd1073         CALL 7310             
  6C91  3067           JR NC,6CFA            
  6C93  2a10c2         LD HL,(C210)          
  6C96  113256         LD DE,5632            
  6C99  cd0701         CALL 0107             
  6C9C  2809           JR Z,6CA7             
  6C9E  cd8a3e         CALL 3E8A             
  6CA1  3e36           LD A,36               
  6CA3  cdf63b         CALL 3BF6             
  6CA6  c9             RET                   

L0B_6CA7:      ; vient de 0B:6C9C
  6CA7  3ab9d2         LD A,(D2B9)           
  6CAA  fe01           CP 01                 
  6CAC  2806           JR Z,6CB4             
  6CAE  fe02           CP 02                 
  6CB0  281a           JR Z,6CCC             
  6CB2  1830           JR 6CE4               

L0B_6CB4:      ; vient de 0B:6CAC
  6CB4  cd6e30         CALL 306E             
  6CB7  2841           JR Z,6CFA             
  6CB9  3e06           LD A,06               
  6CBB  cd6673         CALL 7366             
  6CBE  383a           JR C,6CFA             
  6CC0  3ab8d2         LD A,(D2B8)           
  6CC3  6f             LD L,A                
  6CC4  cd9971         CALL 7199             
  6CC7  cdc071         CALL 71C0             
  6CCA  182e           JR 6CFA               

L0B_6CCC:      ; vient de 0B:6CB0
  6CCC  cd6e30         CALL 306E             
  6CCF  2829           JR Z,6CFA             
  6CD1  3e06           LD A,06               
  6CD3  cd6673         CALL 7366             
  6CD6  3822           JR C,6CFA             
  6CD8  3ab8d2         LD A,(D2B8)           
  6CDB  6f             LD L,A                
  6CDC  cda171         CALL 71A1             
  6CDF  cdc071         CALL 71C0             
  6CE2  1816           JR 6CFA               

L0B_6CE4:      ; vient de 0B:6CB2
  6CE4  cd6e30         CALL 306E             
  6CE7  2811           JR Z,6CFA             
  6CE9  3e06           LD A,06               
  6CEB  cd6673         CALL 7366             
  6CEE  380a           JR C,6CFA             
  6CF0  3ab8d2         LD A,(D2B8)           
  6CF3  6f             LD L,A                
  6CF4  cda971         CALL 71A9             
  6CF7  cdc071         CALL 71C0             
L0B_6CFA:      ; 9 références
  6CFA  cd582e         CALL 2E58             
  6CFD  cd963e         CALL 3E96             
  6D00  cddc68         CALL 68DC             
  6D03  c3c869         JP 69C8               

L0B_6D06:      ; vient de 0B:6C8C
  6D06  cd266b         CALL 6B26             
  6D09  d8             RET C                 
  6D0A  f5             PUSH AF               
  6D0B  3ab9d2         LD A,(D2B9)           
  6D0E  fe00           CP 00                 
  6D10  c2b16d         JP NZ,6DB1            
  6D13  f1             POP AF                
  6D14  fe02           CP 02                 
  6D16  caa36f         JP Z,6FA3             
  6D19  fe03           CP 03                 
  6D1B  caa36f         JP Z,6FA3             
  6D1E  fe01           CP 01                 
  6D20  280a           JR Z,6D2C             
  6D22  fe06           CP 06                 
  6D24  2806           JR Z,6D2C             
  6D26  fe04           CP 04                 
  6D28  2802           JR Z,6D2C             
  6D2A  183a           JR 6D66               

L0B_6D2C:      ; vient de 0B:6D20, 0B:6D24, 0B:6D28
  6D2C  cd9570         CALL 7095             
L0B_6D2F:      ; vient de 0B:6EB1, 0B:6F26
  6D2F  fdcb0dde       SET 3,(IY+13)         ; appflags
  6D33  2e03           LD L,03               
  6D35  260b           LD H,0B               
  6D37  220fc0         LD (C00F),HL          ; _curRow
  6D3A  cdbe3a         CALL 3ABE             
  6D3D  cd702b         CALL 2B70             
  6D40  3ab8d2         LD A,(D2B8)           
  6D43  6f             LD L,A                
  6D44  cd9971         CALL 7199             
  6D47  cdb171         CALL 71B1             
  6D4A  3e01           LD A,01               
  6D4C  32b9d2         LD (D2B9),A           
  6D4F  fdcb0db6       RES 6,(IY+13)         ; appflags
  6D53  cdbe68         CALL 68BE             
  6D56  cd0773         CALL 7307             
  6D59  cd8a3e         CALL 3E8A             
  6D5C  3e36           LD A,36               
  6D5E  cdf63b         CALL 3BF6             
  6D61  fdcb1ece       SET 1,(IY+30)         
  6D65  c9             RET                   

L0B_6D66:      ; vient de 0B:6D2A
  6D66  fed8           CP D8                 
  6D68  c2736d         JP NZ,6D73            
  6D6B  3ab8d2         LD A,(D2B8)           
  6D6E  6f             LD L,A                
  6D6F  3e03           LD A,03               
  6D71  1832           JR 6DA5               

L0B_6D73:      ; vient de 0B:6D68
  6D73  fed9           CP D9                 
  6D75  c2806d         JP NZ,6D80            
  6D78  3ab8d2         LD A,(D2B8)           
  6D7B  6f             LD L,A                
  6D7C  3e00           LD A,00               
  6D7E  1825           JR 6DA5               

L0B_6D80:      ; vient de 0B:6D75
  6D80  feda           CP DA                 
  6D82  c28d6d         JP NZ,6D8D            
  6D85  3ab8d2         LD A,(D2B8)           
  6D88  6f             LD L,A                
  6D89  3e01           LD A,01               
  6D8B  1818           JR 6DA5               

L0B_6D8D:      ; vient de 0B:6D82
  6D8D  fedc           CP DC                 
  6D8F  c29a6d         JP NZ,6D9A            
  6D92  3ab8d2         LD A,(D2B8)           
  6D95  6f             LD L,A                
  6D96  3e02           LD A,02               
  6D98  180b           JR 6DA5               

L0B_6D9A:      ; vient de 0B:6D8F
  6D9A  fedb           CP DB                 
  6D9C  c2a26f         JP NZ,6FA2            
  6D9F  3ab8d2         LD A,(D2B8)           
  6DA2  6f             LD L,A                
  6DA3  3e04           LD A,04               
L0B_6DA5:      ; vient de 0B:6D71, 0B:6D7E, 0B:6D8B, 0B:6D98
  6DA5  cd6471         CALL 7164             
  6DA8  cd803c         CALL 3C80             
  6DAB  cd1b6b         CALL 6B1B             
  6DAE  c3a26f         JP 6FA2               

L0B_6DB1:      ; vient de 0B:6D10
  6DB1  fe01           CP 01                 
  6DB3  c2846e         JP NZ,6E84            
  6DB6  f1             POP AF                
  6DB7  fe03           CP 03                 
  6DB9  2021           JR NZ,6DDC            
  6DBB  cd6e30         CALL 306E             
  6DBE  c8             RET Z                 
  6DBF  3e06           LD A,06               
  6DC1  cd3673         CALL 7336             
  6DC4  3ab8d2         LD A,(D2B8)           
  6DC7  6f             LD L,A                
  6DC8  cd9971         CALL 7199             
  6DCB  cdc071         CALL 71C0             
  6DCE  cd1470         CALL 7014             
  6DD1  cd8a3e         CALL 3E8A             
  6DD4  fdcb0d9e       RES 3,(IY+13)         ; appflags
  6DD8  cda369         CALL 69A3             
  6DDB  c9             RET                   

L0B_6DDC:      ; vient de 0B:6DB9
  6DDC  fe04           CP 04                 
  6DDE  2006           JR NZ,6DE6            
  6DE0  cd6e30         CALL 306E             
  6DE3  c8             RET Z                 
  6DE4  3e06           LD A,06               
L0B_6DE6:      ; vient de 0B:6DDE
  6DE6  fdcb1e46       BIT 0,(IY+30)         
  6DEA  cade2c         JP Z,2CDE             
  6DED  fec1           CP C1                 
  6DEF  caa069         JP Z,69A0             
  6DF2  fdcb1e4e       BIT 1,(IY+30)         
  6DF6  2807           JR Z,6DFF             
  6DF8  fe06           CP 06                 
  6DFA  2803           JR Z,6DFF             
  6DFC  cd5e72         CALL 725E             
L0B_6DFF:      ; vient de 0B:6DF6, 0B:6DFA
  6DFF  cd3673         CALL 7336             
  6E02  d0             RET NC                
  6E03  3ab8d2         LD A,(D2B8)           
  6E06  6f             LD L,A                
  6E07  cd9971         CALL 7199             
  6E0A  cdc071         CALL 71C0             
  6E0D  cd1470         CALL 7014             
L0B_6E10:      ; vient de 0B:6F78, 0B:6F7D
  6E10  fdcb0dde       SET 3,(IY+13)         ; appflags
  6E14  cdc106         CALL 06C1             
  6E17  fdcb0db6       RES 6,(IY+13)         ; appflags
  6E1B  cdbe68         CALL 68BE             
  6E1E  cd0773         CALL 7307             
  6E21  cd8a3e         CALL 3E8A             
  6E24  3e36           LD A,36               
  6E26  cdf63b         CALL 3BF6             
  6E29  2e04           LD L,04               
  6E2B  260b           LD H,0B               
  6E2D  220fc0         LD (C00F),HL          ; _curRow
  6E30  cdbe3a         CALL 3ABE             
  6E33  cd702b         CALL 2B70             
  6E36  3ab8d2         LD A,(D2B8)           
  6E39  cd2473         CALL 7324             
  6E3C  281a           JR Z,6E58             
  6E3E  3ab8d2         LD A,(D2B8)           
  6E41  6f             LD L,A                
  6E42  cda171         CALL 71A1             
  6E45  3e00           LD A,00               
  6E47  be             CP (HL)               
  6E48  2007           JR NZ,6E51            
  6E4A  cd4572         CALL 7245             
  6E4D  69             LD L,C                
  6E4E  cda171         CALL 71A1             
L0B_6E51:      ; vient de 0B:6E48
  6E51  cdb171         CALL 71B1             
  6E54  3e02           LD A,02               
  6E56  1824           JR 6E7C               

L0B_6E58:      ; vient de 0B:6E3C
  6E58  3ab8d2         LD A,(D2B8)           
  6E5B  6f             LD L,A                
  6E5C  cda971         CALL 71A9             
  6E5F  3e00           LD A,00               
  6E61  be             CP (HL)               
  6E62  2013           JR NZ,6E77            
  6E64  cd2f72         CALL 722F             
  6E67  69             LD L,C                
  6E68  cda971         CALL 71A9             
  6E6B  3e00           LD A,00               
  6E6D  be             CP (HL)               
  6E6E  2007           JR NZ,6E77            
  6E70  cd2f72         CALL 722F             
  6E73  69             LD L,C                
  6E74  cda971         CALL 71A9             
L0B_6E77:      ; vient de 0B:6E62, 0B:6E6E
  6E77  cdb171         CALL 71B1             
  6E7A  3e03           LD A,03               
L0B_6E7C:      ; vient de 0B:6E56, 0B:6F04
  6E7C  32b9d2         LD (D2B9),A           
  6E7F  fdcb1ece       SET 1,(IY+30)         
  6E83  c9             RET                   

L0B_6E84:      ; vient de 0B:6DB3
  6E84  fe02           CP 02                 
  6E86  c2076f         JP NZ,6F07            
  6E89  f1             POP AF                
  6E8A  fe03           CP 03                 
  6E8C  2806           JR Z,6E94             
  6E8E  fe04           CP 04                 
  6E90  2802           JR Z,6E94             
  6E92  1825           JR 6EB9               

L0B_6E94:      ; vient de 0B:6E8C, 0B:6E90
  6E94  f5             PUSH AF               
  6E95  cd6e30         CALL 306E             
  6E98  2002           JR NZ,6E9C            
  6E9A  f1             POP AF                
  6E9B  c9             RET                   

L0B_6E9C:      ; vient de 0B:6E98
  6E9C  3e06           LD A,06               
  6E9E  cd3673         CALL 7336             
  6EA1  3ab8d2         LD A,(D2B8)           
  6EA4  6f             LD L,A                
  6EA5  cda171         CALL 71A1             
  6EA8  cdc071         CALL 71C0             
  6EAB  cd3870         CALL 7038             
  6EAE  f1             POP AF                
  6EAF  fe03           CP 03                 
  6EB1  ca2f6d         JP Z,6D2F             
  6EB4  fe04           CP 04                 
  6EB6  ca5d6f         JP Z,6F5D             
L0B_6EB9:      ; vient de 0B:6E92
  6EB9  fdcb1e46       BIT 0,(IY+30)         
  6EBD  cade2c         JP Z,2CDE             
  6EC0  fec1           CP C1                 
  6EC2  caa069         JP Z,69A0             
  6EC5  fdcb1e4e       BIT 1,(IY+30)         
  6EC9  2807           JR Z,6ED2             
  6ECB  fe06           CP 06                 
  6ECD  2803           JR Z,6ED2             
  6ECF  cd5e72         CALL 725E             
L0B_6ED2:      ; vient de 0B:6EC9, 0B:6ECD
  6ED2  cd3673         CALL 7336             
  6ED5  d0             RET NC                
  6ED6  3ab8d2         LD A,(D2B8)           
  6ED9  6f             LD L,A                
  6EDA  cda171         CALL 71A1             
  6EDD  cdc071         CALL 71C0             
  6EE0  cd3870         CALL 7038             
L0B_6EE3:      ; vient de 0B:6F6F
  6EE3  fdcb0d9e       RES 3,(IY+13)         ; appflags
  6EE7  cdc106         CALL 06C1             
  6EEA  cddc2b         CALL 2BDC             
  6EED  2e05           LD L,05               
  6EEF  2605           LD H,05               
  6EF1  220fc0         LD (C00F),HL          ; _curRow
  6EF4  cd8a3e         CALL 3E8A             
  6EF7  cdbe68         CALL 68BE             
  6EFA  3e82           LD A,82               
  6EFC  cdf63b         CALL 3BF6             
  6EFF  cd5902         CALL 0259             
  6F02  3e04           LD A,04               
  6F04  c37c6e         JP 6E7C               

L0B_6F07:      ; vient de 0B:6E86
  6F07  fe03           CP 03                 
  6F09  2067           JR NZ,6F72            
  6F0B  f1             POP AF                
  6F0C  fe03           CP 03                 
  6F0E  2019           JR NZ,6F29            
  6F10  cd6e30         CALL 306E             
  6F13  c8             RET Z                 
  6F14  3e06           LD A,06               
  6F16  cd3673         CALL 7336             
  6F19  3ab8d2         LD A,(D2B8)           
  6F1C  6f             LD L,A                
  6F1D  cda971         CALL 71A9             
  6F20  cdc071         CALL 71C0             
  6F23  cd5c70         CALL 705C             
  6F26  c32f6d         JP 6D2F               

L0B_6F29:      ; vient de 0B:6F0E
  6F29  fe04           CP 04                 
  6F2B  2006           JR NZ,6F33            
  6F2D  cd6e30         CALL 306E             
  6F30  c8             RET Z                 
  6F31  3e06           LD A,06               
L0B_6F33:      ; vient de 0B:6F2B
  6F33  fdcb1e46       BIT 0,(IY+30)         
  6F37  cade2c         JP Z,2CDE             
  6F3A  fec1           CP C1                 
  6F3C  caa069         JP Z,69A0             
  6F3F  fdcb1e4e       BIT 1,(IY+30)         
  6F43  2807           JR Z,6F4C             
  6F45  fe06           CP 06                 
  6F47  2803           JR Z,6F4C             
  6F49  cd5e72         CALL 725E             
L0B_6F4C:      ; vient de 0B:6F43, 0B:6F47
  6F4C  cd3673         CALL 7336             
  6F4F  d0             RET NC                
  6F50  3ab8d2         LD A,(D2B8)           
  6F53  6f             LD L,A                
  6F54  cda971         CALL 71A9             
  6F57  cdc071         CALL 71C0             
  6F5A  cd5c70         CALL 705C             
L0B_6F5D:      ; vient de 0B:6EB6
  6F5D  3ab8d2         LD A,(D2B8)           
  6F60  6f             LD L,A                
  6F61  cd5d71         CALL 715D             
  6F64  21c673         LD HL,73C6            
  6F67  5f             LD E,A                
  6F68  1600           LD D,00               
  6F6A  19             ADD HL,DE             
  6F6B  7e             LD A,(HL)             
  6F6C  cb67           BIT 4,A               
  6F6E  c8             RET Z                 
  6F6F  c3e36e         JP 6EE3               

L0B_6F72:      ; vient de 0B:6F09
  6F72  fe04           CP 04                 
  6F74  c0             RET NZ                
  6F75  f1             POP AF                
  6F76  fe02           CP 02                 
  6F78  ca106e         JP Z,6E10             
  6F7B  fe03           CP 03                 
  6F7D  ca106e         JP Z,6E10             
  6F80  fed6           CP D6                 
  6F82  2004           JR NZ,6F88            
  6F84  3e02           LD A,02               
  6F86  180e           JR 6F96               

L0B_6F88:      ; vient de 0B:6F82
  6F88  fed7           CP D7                 
  6F8A  2004           JR NZ,6F90            
  6F8C  3e01           LD A,01               
  6F8E  1806           JR 6F96               

L0B_6F90:      ; vient de 0B:6F8A
  6F90  fed5           CP D5                 
  6F92  200e           JR NZ,6FA2            
  6F94  3e00           LD A,00               
L0B_6F96:      ; vient de 0B:6F86, 0B:6F8E
  6F96  4f             LD C,A                
  6F97  3ab8d2         LD A,(D2B8)           
  6F9A  6f             LD L,A                
  6F9B  79             LD A,C                
  6F9C  cd7971         CALL 7179             
  6F9F  cd8070         CALL 7080             
L0B_6FA2:      ; vient de 0B:6D9C, 0B:6DAE, 0B:6F92
  6FA2  c9             RET                   

L0B_6FA3:      ; vient de 0B:6D16, 0B:6D1B
  6FA3  cd9570         CALL 7095             
L0B_6FA6:      ; partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) ; vient de 0B:6BD8
  6FA6  cdb268         CALL 68B2             
  6FA9  fdcb0df6       SET 6,(IY+13)         ; appflags
  6FAD  cd2f07         CALL 072F             
  6FB0  3e05           LD A,05               
  6FB2  32b9d2         LD (D2B9),A           
  6FB5  cd603b         CALL 3B60             
  6FB8  cdb268         CALL 68B2             
  6FBB  c9             RET                   

L0B_6FBC:      ; vient de 0B:68AC, 0B:6B22, 0B:6C6D
  6FBC  dde5           PUSH IX               
  6FBE  dd210000       LD IX,0000            
  6FC2  dd39           ADD IX,SP             
  6FC4  e5             PUSH HL               
  6FC5  3b             DEC SP                
  6FC6  f5             PUSH AF               
  6FC7  cdeb71         CALL 71EB             
  6FCA  f1             POP AF                
  6FCB  21c673         LD HL,73C6            
  6FCE  5f             LD E,A                
  6FCF  1600           LD D,00               
  6FD1  19             ADD HL,DE             
  6FD2  7e             LD A,(HL)             
  6FD3  dd77fe         LD (IX-2),A           
  6FD6  cb47           BIT 0,A               
  6FD8  2803           JR Z,6FDD             
  6FDA  cd9570         CALL 7095             
L0B_6FDD:      ; vient de 0B:6FD8
  6FDD  dd7efe         LD A,(IX-2)           
  6FE0  cb4f           BIT 1,A               
  6FE2  2803           JR Z,6FE7             
  6FE4  cd1470         CALL 7014             
L0B_6FE7:      ; vient de 0B:6FE2
  6FE7  dd7efe         LD A,(IX-2)           
  6FEA  cb57           BIT 2,A               
  6FEC  2803           JR Z,6FF1             
  6FEE  cd3870         CALL 7038             
L0B_6FF1:      ; vient de 0B:6FEC
  6FF1  dd7efe         LD A,(IX-2)           
  6FF4  cb5f           BIT 3,A               
  6FF6  2803           JR Z,6FFB             
  6FF8  cd5c70         CALL 705C             
L0B_6FFB:      ; vient de 0B:6FF6
  6FFB  dd7efe         LD A,(IX-2)           
  6FFE  cb67           BIT 4,A               
  7000  2803           JR Z,7005             
  7002  cd8070         CALL 7080             
L0B_7005:      ; vient de 0B:7000
  7005  ddf9           LD SP,IX              
  7007  dde1           POP IX                
  7009  c9             RET                   

L0B_700A:      ; 8 références
  700A  60             LD H,B                
  700B  69             LD L,C                
  700C  220fc0         LD (C00F),HL          ; _curRow
  700F  eb             EX DE,HL              
  7010  cdd03d         CALL 3DD0             ; _puts
  7013  c9             RET                   

L0B_7014:      ; vient de 0B:6B72, 0B:6DCE, 0B:6E0D, 0B:6FE4
  7014  0600           LD B,00               
  7016  0e03           LD C,03               
  7018  118328         LD DE,2883            
  701B  cd0a70         CALL 700A             
  701E  3ab8d2         LD A,(D2B8)           
  7021  6f             LD L,A                
  7022  cd9971         CALL 7199             
  7025  3e00           LD A,00               
  7027  be             CP (HL)               
  7028  200a           JR NZ,7034            
  702A  cd3a72         CALL 723A             
  702D  3ab8d2         LD A,(D2B8)           
  7030  6f             LD L,A                
  7031  cd9971         CALL 7199             
L0B_7034:      ; vient de 0B:7028
  7034  cd3971         CALL 7139             
  7037  c9             RET                   

L0B_7038:      ; vient de 0B:6B8B, 0B:6EAB, 0B:6EE0, 0B:6FEE
  7038  0600           LD B,00               
  703A  0e04           LD C,04               
  703C  118f28         LD DE,288F            
  703F  cd0a70         CALL 700A             
  7042  3ab8d2         LD A,(D2B8)           
  7045  6f             LD L,A                
  7046  cda171         CALL 71A1             
  7049  3e00           LD A,00               
  704B  be             CP (HL)               
  704C  200a           JR NZ,7058            
  704E  cd4572         CALL 7245             
  7051  3ab8d2         LD A,(D2B8)           
  7054  6f             LD L,A                
  7055  cda171         CALL 71A1             
L0B_7058:      ; vient de 0B:704C
  7058  cd3971         CALL 7139             
  705B  c9             RET                   

L0B_705C:      ; vient de 0B:6BA4, 0B:6F23, 0B:6F5A, 0B:6FF8
  705C  0600           LD B,00               
  705E  0e04           LD C,04               
  7060  117d28         LD DE,287D            
  7063  cd0a70         CALL 700A             
  7066  3ab8d2         LD A,(D2B8)           
  7069  6f             LD L,A                
  706A  cda971         CALL 71A9             
  706D  3e00           LD A,00               
  706F  be             CP (HL)               
  7070  200a           JR NZ,707C            
  7072  cd2f72         CALL 722F             
  7075  3ab8d2         LD A,(D2B8)           
  7078  6f             LD L,A                
  7079  cda971         CALL 71A9             
L0B_707C:      ; vient de 0B:7070
  707C  cd3971         CALL 7139             
  707F  c9             RET                   

L0B_7080:      ; vient de 0B:6F9F, 0B:7002
  7080  0600           LD B,00               
  7082  0e05           LD C,05               
  7084  119b28         LD DE,289B            
  7087  cd0a70         CALL 700A             
  708A  3ab8d2         LD A,(D2B8)           
  708D  6f             LD L,A                
  708E  cd7171         CALL 7171             
  7091  cdb870         CALL 70B8             
  7094  c9             RET                   

L0B_7095:      ; vient de 0B:6D2C, 0B:6FA3, 0B:6FDA
  7095  0600           LD B,00               
  7097  0e01           LD C,01               
  7099  117728         LD DE,2877            
  709C  cd0a70         CALL 700A             
L0B_709F:      ; vient de 0B:7130
  709F  3ab8d2         LD A,(D2B8)           
  70A2  2609           LD H,09               
  70A4  2e1e           LD L,1E               
  70A6  227cc3         LD (C37C),HL          ; _penCol
  70A9  2e01           LD L,01               
  70AB  2605           LD H,05               
  70AD  220fc0         LD (C00F),HL          ; _curRow
  70B0  6f             LD L,A                
  70B1  cd5d71         CALL 715D             
  70B4  cdd070         CALL 70D0             
  70B7  c9             RET                   

L0B_70B8:      ; vient de 0B:6AC3, 0B:7091
  70B8  2a0fc0         LD HL,(C00F)          ; _curRow
  70BB  e5             PUSH HL               
  70BC  5f             LD E,A                
  70BD  cb23           SLA E                 
  70BF  1600           LD D,00               
  70C1  21d573         LD HL,73D5            
  70C4  19             ADD HL,DE             
  70C5  cd3300         CALL 0033             
  70C8  cdd03d         CALL 3DD0             ; _puts
  70CB  e1             POP HL                
  70CC  220fc0         LD (C00F),HL          ; _curRow
  70CF  c9             RET                   

L0B_70D0:      ; vient de 0B:6A55, 0B:70B4
  70D0  f5             PUSH AF               
  70D1  3e20           LD A,20               
  70D3  cdb63f         CALL 3FB6             ; _putc
  70D6  3e20           LD A,20               
  70D8  cdb63f         CALL 3FB6             ; _putc
  70DB  f1             POP AF                
  70DC  5f             LD E,A                
  70DD  cb23           SLA E                 
  70DF  1600           LD D,00               
  70E1  21cb73         LD HL,73CB            
  70E4  19             ADD HL,DE             
  70E5  cd3300         CALL 0033             
  70E8  cde83a         CALL 3AE8             ; _vputs
  70EB  2a7cc3         LD HL,(C37C)          ; _penCol
  70EE  c5             PUSH BC               
  70EF  d5             PUSH DE               
  70F0  dde5           PUSH IX               
  70F2  7c             LD A,H                
  70F3  c607           ADD A,07              
  70F5  67             LD H,A                
  70F6  3e40           LD A,40               
  70F8  94             SUB H                 
  70F9  4f             LD C,A                
  70FA  5f             LD E,A                
  70FB  55             LD D,L                
  70FC  7d             LD A,L                
  70FD  d60b           SUB 0B                
  70FF  47             LD B,A                
  7100  2601           LD H,01               
  7102  fdcb02ce       SET 1,(IY+2)          ; plotloc (plotflags/grfmodeflags)
  7106  cd482f         CALL 2F48             ; _ILine
  7109  fdcb028e       RES 1,(IY+2)          ; plotloc (plotflags/grfmodeflags)
  710D  dde1           POP IX                
  710F  d1             POP DE                
  7110  c1             POP BC                
  7111  c9             RET                   

L0B_7112:      ; vient de 00:3C68
  7112  c5             PUSH BC               
  7113  3aeac3         LD A,(C3EA)           
  7116  f5             PUSH AF               
  7117  3017           JR NC,7130            
  7119  2e01           LD L,01               
  711B  2605           LD H,05               
  711D  220fc0         LD (C00F),HL          ; _curRow
  7120  3e02           LD A,02               
  7122  47             LD B,A                
  7123  fdcb05de       SET 3,(IY+5)          ; textInverse (textflags)
  7127  3e20           LD A,20               
L0B_7129:      ; vient de 0B:712C
  7129  cdb63f         CALL 3FB6             ; _putc
  712C  10fb           DJNZ 7129             
  712E  1803           JR 7133               

L0B_7130:      ; vient de 0B:7117
  7130  cd9f70         CALL 709F             
L0B_7133:      ; vient de 0B:712E
  7133  f1             POP AF                
  7134  32eac3         LD (C3EA),A           
  7137  c1             POP BC                
  7138  c9             RET                   

L0B_7139:      ; vient de 0B:7034, 0B:7058, 0B:707C
  7139  46             LD B,(HL)             
  713A  78             LD A,B                
  713B  fe00           CP 00                 
  713D  c8             RET Z                 
L0B_713E:      ; vient de 0B:7143
  713E  23             INC HL                
  713F  7e             LD A,(HL)             
  7140  cdb63f         CALL 3FB6             ; _putc
  7143  10f9           DJNZ 713E             
  7145  c9             RET                   

L0B_7146:      ; vient de 0B:6A6D, 0B:6A96, 0B:6AB1
  7146  46             LD B,(HL)             
  7147  78             LD A,B                
  7148  fe00           CP 00                 
  714A  c8             RET Z                 
L0B_714B:      ; vient de 0B:7150
  714B  23             INC HL                
  714C  7e             LD A,(HL)             
  714D  cde23a         CALL 3AE2             ; _vputmap
  7150  10f9           DJNZ 714B             
  7152  c9             RET                   

L0B_7153:      ; 9 références
  7153  261d           LD H,1D               
  7155  cd7816         CALL 1678             
  7158  116cc8         LD DE,C86C            
  715B  19             ADD HL,DE             
  715C  c9             RET                   

L0B_715D:      ; 12 références
  715D  cd5371         CALL 7153             
  7160  7e             LD A,(HL)             
  7161  e60f           AND 0F                
  7163  c9             RET                   

L0B_7164:      ; partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) ; vient de 0B:6DA5
  7164  cd5371         CALL 7153             
  7167  4e             LD C,(HL)             
  7168  e60f           AND 0F                
  716A  47             LD B,A                
  716B  79             LD A,C                
  716C  e6f0           AND F0                
  716E  b0             OR B                  
  716F  77             LD (HL),A             
  7170  c9             RET                   

L0B_7171:      ; vient de 0B:696D, 0B:6AC0, 0B:708E
  7171  cd5371         CALL 7153             
  7174  7e             LD A,(HL)             
  7175  cd8369         CALL 6983             
  7178  c9             RET                   

L0B_7179:      ; partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) ; vient de 0B:6F9C
  7179  f5             PUSH AF               
  717A  cd5371         CALL 7153             
  717D  f1             POP AF                
  717E  4e             LD C,(HL)             
  717F  cb17           RL A                  
  7181  cb17           RL A                  
  7183  cb17           RL A                  
  7185  cb17           RL A                  
  7187  47             LD B,A                
  7188  79             LD A,C                
  7189  e60f           AND 0F                
  718B  b0             OR B                  
  718C  77             LD (HL),A             
  718D  c9             RET                   

L0B_718E:      ; vient de 0B:68E0, 0B:6A2B, 0B:71F6
  718E  cd5371         CALL 7153             
  7191  111c00         LD DE,001C            
  7194  19             ADD HL,DE             
  7195  7e             LD A,(HL)             
  7196  e60f           AND 0F                
  7198  c9             RET                   

L0B_7199:      ; 12 références
  7199  cd5371         CALL 7153             
  719C  110100         LD DE,0001            
  719F  19             ADD HL,DE             
  71A0  c9             RET                   

L0B_71A1:      ; 13 références
  71A1  cd5371         CALL 7153             
  71A4  110a00         LD DE,000A            
  71A7  19             ADD HL,DE             
  71A8  c9             RET                   

L0B_71A9:      ; 14 références
  71A9  cd5371         CALL 7153             
  71AC  111300         LD DE,0013            
  71AF  19             ADD HL,DE             
  71B0  c9             RET                   

L0B_71B1:      ; partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) ; vient de 0B:6D47, 0B:6E51, 0B:6E77
  71B1  e5             PUSH HL               
  71B2  118ac0         LD DE,C08A            ; adresse de _OP1EXPM
  71B5  0e0a           LD C,0A               
  71B7  0600           LD B,00               
  71B9  edb0           LDIR                  
  71BB  cdc82a         CALL 2AC8             
  71BE  e1             POP HL                
  71BF  c9             RET                   

L0B_71C0:      ; partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) ; 15 références
  71C0  118ac0         LD DE,C08A            ; adresse de _OP1EXPM
  71C3  eb             EX DE,HL              
  71C4  0e09           LD C,09               
  71C6  0600           LD B,00               
  71C8  edb0           LDIR                  
  71CA  c9             RET                   

  71CB  db 21h,88h,C8h,CBh,C6h,21h,A5h,C8h,CBh,C6h,21h,C2h,C8h,CBh,C6h,C9h
  71DB  db 21h,88h,C8h,CBh,86h,21h,A5h,C8h,CBh,86h,21h,C2h,C8h,CBh,86h,C9h

L0B_71EB:      ; vient de 0B:6FC7
  71EB  2e00           LD L,00               
  71ED  2600           LD H,00               
  71EF  220fc0         LD (C00F),HL          ; _curRow
  71F2  3ab8d2         LD A,(D2B8)           
  71F5  6f             LD L,A                
  71F6  cd8e71         CALL 718E             
  71F9  cb47           BIT 0,A               
  71FB  2006           JR NZ,7203            
  71FD  fdcb059e       RES 3,(IY+5)          ; textInverse (textflags)
  7201  1804           JR 7207               

L0B_7203:      ; vient de 0B:71FB
  7203  fdcb05de       SET 3,(IY+5)          ; textInverse (textflags)
L0B_7207:      ; vient de 0B:7201
  7207  21ac28         LD HL,28AC            
  720A  cdd03d         CALL 3DD0             ; _puts
  720D  2e00           LD L,00               
  720F  2605           LD H,05               
  7211  220fc0         LD (C00F),HL          ; _curRow
  7214  fdcb055e       BIT 3,(IY+5)          ; textInverse (textflags)
  7218  2806           JR Z,7220             
  721A  fdcb059e       RES 3,(IY+5)          ; textInverse (textflags)
  721E  1804           JR 7224               

L0B_7220:      ; vient de 0B:7218
  7220  fdcb05de       SET 3,(IY+5)          ; textInverse (textflags)
L0B_7224:      ; vient de 0B:721E
  7224  21af28         LD HL,28AF            
  7227  cdd03d         CALL 3DD0             ; _puts
  722A  fdcb059e       RES 3,(IY+5)          ; textInverse (textflags)
  722E  c9             RET                   

L0B_722F:      ; vient de 0B:6E64, 0B:6E70, 0B:7072, 0B:72F9
  722F  f5             PUSH AF               
  7230  c5             PUSH BC               
  7231  e5             PUSH HL               
  7232  23             INC HL                
  7233  11a073         LD DE,73A0            
  7236  0600           LD B,00               
  7238  1814           JR 724E               

L0B_723A:      ; vient de 0B:6A66, 0B:702A, 0B:72A9
  723A  f5             PUSH AF               
  723B  c5             PUSH BC               
  723C  e5             PUSH HL               
  723D  23             INC HL                
  723E  119473         LD DE,7394            
  7241  0600           LD B,00               
  7243  1809           JR 724E               

L0B_7245:      ; vient de 0B:6A8F, 0B:6AAA, 0B:6E4A, 0B:704E, 0B:72D1
  7245  f5             PUSH AF               
  7246  c5             PUSH BC               
  7247  e5             PUSH HL               
  7248  23             INC HL                
  7249  0600           LD B,00               
  724B  119a73         LD DE,739A            
L0B_724E:      ; vient de 0B:7238, 0B:7243, 0B:7257
  724E  1a             LD A,(DE)             
  724F  fe00           CP 00                 
  7251  2806           JR Z,7259             
  7253  77             LD (HL),A             
  7254  23             INC HL                
  7255  13             INC DE                
  7256  04             INC B                 
  7257  18f5           JR 724E               

L0B_7259:      ; vient de 0B:7251
  7259  e1             POP HL                
  725A  70             LD (HL),B             
  725B  c1             POP BC                
  725C  f1             POP AF                
  725D  c9             RET                   

L0B_725E:      ; partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) ; vient de 0B:6DFC, 0B:6ECF, 0B:6F49
  725E  fdcb1e8e       RES 1,(IY+30)         
  7262  f5             PUSH AF               
  7263  c5             PUSH BC               
  7264  79             LD A,C                
  7265  fe00           CP 00                 
  7267  2817           JR Z,7280             
  7269  cdb63c         CALL 3CB6             
  726C  cdbe3a         CALL 3ABE             
  726F  cd6a2b         CALL 2B6A             
  7272  215401         LD HL,0154            
  7275  22e0c1         LD (C1E0),HL          
  7278  fdcb11fe       SET 7,(IY+17)         
  727C  fdcb1ec6       SET 0,(IY+30)         
L0B_7280:      ; vient de 0B:7267
  7280  c1             POP BC                
  7281  f1             POP AF                
  7282  c9             RET                   

L0B_7283:      ; routine de contexte, rangée comme deuxième routine en 0B:6C7D ; routine de contexte, rangée comme troisième routine en 0B:6C83 ; vient de 00:3BD8
  7283  3ab9d2         LD A,(D2B9)           
  7286  fe01           CP 01                 
  7288  2024           JR NZ,72AE            
  728A  cd6e30         CALL 306E             
  728D  2813           JR Z,72A2             
  728F  3e06           LD A,06               
  7291  cd6673         CALL 7366             
  7294  3866           JR C,72FC             
  7296  3ab8d2         LD A,(D2B8)           
  7299  6f             LD L,A                
  729A  cd9971         CALL 7199             
  729D  cdc071         CALL 71C0             
  72A0  185a           JR 72FC               

L0B_72A2:      ; vient de 0B:728D
  72A2  3ab8d2         LD A,(D2B8)           
  72A5  6f             LD L,A                
  72A6  cd9971         CALL 7199             
  72A9  cd3a72         CALL 723A             
  72AC  184e           JR 72FC               

L0B_72AE:      ; vient de 0B:7288
  72AE  fe02           CP 02                 
  72B0  2024           JR NZ,72D6            
  72B2  cd6e30         CALL 306E             
  72B5  2813           JR Z,72CA             
  72B7  3e06           LD A,06               
  72B9  cd6673         CALL 7366             
  72BC  383e           JR C,72FC             
  72BE  3ab8d2         LD A,(D2B8)           
  72C1  6f             LD L,A                
  72C2  cda171         CALL 71A1             
  72C5  cdc071         CALL 71C0             
  72C8  1832           JR 72FC               

L0B_72CA:      ; vient de 0B:72B5
  72CA  3ab8d2         LD A,(D2B8)           
  72CD  6f             LD L,A                
  72CE  cda171         CALL 71A1             
  72D1  cd4572         CALL 7245             
  72D4  1826           JR 72FC               

L0B_72D6:      ; vient de 0B:72B0
  72D6  fe03           CP 03                 
  72D8  2022           JR NZ,72FC            
  72DA  cd6e30         CALL 306E             
  72DD  2813           JR Z,72F2             
  72DF  3e06           LD A,06               
  72E1  cd6673         CALL 7366             
  72E4  3816           JR C,72FC             
  72E6  3ab8d2         LD A,(D2B8)           
  72E9  6f             LD L,A                
  72EA  cda971         CALL 71A9             
  72ED  cdc071         CALL 71C0             
  72F0  180a           JR 72FC               

L0B_72F2:      ; vient de 0B:72DD
  72F2  3ab8d2         LD A,(D2B8)           
  72F5  6f             LD L,A                
  72F6  cda971         CALL 71A9             
  72F9  cd2f72         CALL 722F             
L0B_72FC:      ; 9 références
  72FC  cddc68         CALL 68DC             
  72FF  fdcb1b86       RES 0,(IY+27)         
  7303  fdcb1b8e       RES 1,(IY+27)         
L0B_7307:      ; vient de 0B:670B, 0B:6D56, 0B:6E1E
  7307  fdcb08b6       RES 6,(IY+8)          
  730B  fdcb08ae       RES 5,(IY+8)          
  730F  c9             RET                   

L0B_7310:      ; partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) ; vient de 0B:6B43, 0B:6C8E
  7310  3ab9d2         LD A,(D2B9)           
  7313  fe01           CP 01                 
  7315  280b           JR Z,7322             
  7317  fe02           CP 02                 
  7319  2807           JR Z,7322             
  731B  fe03           CP 03                 
  731D  2803           JR Z,7322             
  731F  b7             OR A                  
  7320  1801           JR 7323               

L0B_7322:      ; vient de 0B:7315, 0B:7319, 0B:731D
  7322  37             SCF                   
L0B_7323:      ; vient de 0B:7320
  7323  c9             RET                   

L0B_7324:      ; partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) ; vient de 0B:6E39
  7324  6f             LD L,A                
  7325  4f             LD C,A                
  7326  cd5d71         CALL 715D             
  7329  21c673         LD HL,73C6            
  732C  5f             LD E,A                
  732D  1600           LD D,00               
  732F  19             ADD HL,DE             
  7330  7e             LD A,(HL)             
  7331  cb57           BIT 2,A               
  7333  79             LD A,C                
  7334  69             LD L,C                
  7335  c9             RET                   

L0B_7336:      ; partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) ; 9 références
  7336  cde42c         CALL 2CE4             
  7339  d0             RET NC                
  733A  f5             PUSH AF               
  733B  cd762b         CALL 2B76             
  733E  3024           JR NC,7364            
  7340  3ab9d2         LD A,(D2B9)           
  7343  fe03           CP 03                 
  7345  200e           JR NZ,7355            
  7347  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  734A  fe01           CP 01                 
  734C  2007           JR NZ,7355            
  734E  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  7351  fe31           CP 31                 
  7353  280f           JR Z,7364             
L0B_7355:      ; vient de 0B:7345, 0B:734C
  7355  216573         LD HL,7365            
  7358  22b1c1         LD (C1B1),HL          
  735B  22a9c1         LD (C1A9),HL          
  735E  22abc1         LD (C1AB),HL          
  7361  c3a40e         JP 0EA4               

L0B_7364:      ; vient de 0B:733E, 0B:7353
  7364  f1             POP AF                
L0B_7365:      ; routine de contexte, rangée comme sixième routine en 0B:7355 ; routine de contexte, rangée comme sixième routine en 0B:6C77
  7365  c9             RET                   

L0B_7366:      ; partie de l'écran définition d'un tracé statistique (« Xlist Name= ») (contexte 0B:6AF1h) ; 6 références
  7366  cde42c         CALL 2CE4             
  7369  cd762b         CALL 2B76             
  736C  3018           JR NC,7386            
  736E  3ab9d2         LD A,(D2B9)           
  7371  fe03           CP 03                 
  7373  200e           JR NZ,7383            
  7375  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  7378  fe01           CP 01                 
  737A  2007           JR NZ,7383            
  737C  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  737F  fe31           CP 31                 
  7381  2803           JR Z,7386             
L0B_7383:      ; vient de 0B:7373, 0B:737A
  7383  37             SCF                   
  7384  1801           JR 7387               

L0B_7386:      ; vient de 0B:736C, 0B:7381
  7386  b7             OR A                  
L0B_7387:      ; vient de 0B:7384
  7387  c9             RET                   

L0B_7388:      ; vient de 00:2A80
  7388  21db73         LD HL,73DB            
  738B  116cc8         LD DE,C86C            
  738E  015700         LD BC,0057            
  7391  edb0           LDIR                  
  7393  c9             RET                   

  7394  db "xStat",0

  739A  db "yStat",0

  73A0  db 31h,00h

  73A2  db "K(Q(W("

; Ligne des tracés de l'éditeur des équations : trois articles de 10 octets (voisins, ligne, colonne, options, puis deux fois le décalage de l'octet de marche du tracé à partir de C86Bh)
  73A8  db 01h,00h,00h,FFh,00h,06h,D2h,00h,3Ah,01h,02h,00h,01h,FFh,00h,1Eh
  73B8  db D2h,02h,74h,01h,02h,01h,02h,FFh,00h,36h,D2h,04h,AEh,01h

  73C6  db 17h,17h,1Bh,0Bh,0Bh,C8h,28h,CBh,28h,D4h,28h,D1h,28h,CEh,28h,BEh
  73D6  db 28h,C0h,28h,C2h,28h,00h,05h

  73DD  db "xStat   "

  73E5  db 05h

  73E6  db "yStat   "

  73EE  db 01h

  73EF  db "1       ",0

  73F8  db 00h,05h

  73FA  db "xStat   "

  7402  db 05h

  7403  db "yStat   "

  740B  db 01h

  740C  db "1       ",0

  7415  db 00h,05h

  7417  db "xStat   "

  741F  db 05h

  7420  db "yStat   "

  7428  db 01h

  7429  db "1    "

; Fin de la table de noms de listes qui précède (« 1 » complété d'espaces, octet nul)
  742E  db 20h,20h,20h,00h

L0B_7432:      ; vient de 0B:772F
  7432  cd3279         CALL 7932             
L0B_7435:      ; vient de 00:2966
  7435  cd7f74         CALL 747F             
  7438  cde276         CALL 76E2             
  743B  fdcb1ed6       SET 2,(IY+30)         
L0B_743F:      ; vient de 0B:7511, 0B:7732, 0B:7774, 0B:7795
  743F  21a774         LD HL,74A7            
  7442  22a7c1         LD (C1A7),HL          
  7445  3e0b           LD A,0B               
  7447  32b3c1         LD (C1B3),A           
  744A  217174         LD HL,7471            
  744D  22afc1         LD (C1AF),HL          
  7450  21ac2b         LD HL,2BAC            
  7453  22abc1         LD (C1AB),HL          
  7456  fdcb0ce6       SET 4,(IY+12)         ; curLock (curflags)
  745A  fdcb1ed6       SET 2,(IY+30)         
  745E  c9             RET                   

L0B_745F:      ; vient de 0B:7474, 0B:7972
  745F  118f52         LD DE,528F            
  7462  2aa7c1         LD HL,(C1A7)          
  7465  c30701         JP 0107               

L0B_7468:      ; vient de 0B:7977
  7468  11aa53         LD DE,53AA            
  746B  2aa7c1         LD HL,(C1A7)          
  746E  c30701         JP 0107               

L0B_7471:      ; routine de contexte, rangée comme cinquième routine en 0B:744A
  7471  cd4b7b         CALL 7B4B             
  7474  cd5f74         CALL 745F             
  7477  c8             RET Z                 
  7478  113629         LD DE,2936            
  747B  cd0701         CALL 0107             
  747E  c8             RET Z                 
L0B_747F:      ; vient de 0B:7435, 0B:756D, 0B:7577, 0B:797C, 0B:7B74
  747F  fdcb05de       SET 3,(IY+5)          ; textInverse (textflags)
  7483  1804           JR 7489               

L0B_7485:      ; vient de 0B:74E5, 0B:76C8, 0B:76DE, 0B:794E
  7485  fdcb059e       RES 3,(IY+5)          ; textInverse (textflags)
L0B_7489:      ; vient de 0B:7483
  7489  cd2953         CALL 5329             
  748C  cdb07a         CALL 7AB0             
  748F  cde24d         CALL 4DE2             
  7492  fdcb059e       RES 3,(IY+5)          ; textInverse (textflags)
  7496  c9             RET                   

L0B_7497:      ; vient de 0B:7ADA
  7497  3a6cd0         LD A,(D06C)           
  749A  2166d0         LD HL,D066            
  749D  be             CP (HL)               
  749E  c9             RET                   

L0B_749F:      ; vient de 0B:74FA, 0B:770B, 0B:772C, 0B:7760, 0B:7777
  749F  3a66d0         LD A,(D066)           
  74A2  216cd0         LD HL,D06C            
  74A5  be             CP (HL)               
  74A6  c9             RET                   

L0B_74A7:      ; routine de contexte, rangée comme première routine en 0B:743F ; vient de 00:296C
  74A7  fe06           CP 06                 
  74A9  2025           JR NZ,74D0            
  74AB  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  74AF  216fd0         LD HL,D06F            
  74B2  7e             LD A,(HL)             
  74B3  320fc0         LD (C00F),A           ; _curRow
  74B6  21fa76         LD HL,76FA            
  74B9  22a7c1         LD (C1A7),HL          
  74BC  3e0b           LD A,0B               
  74BE  32b3c1         LD (C1B3),A           
  74C1  21b429         LD HL,29B4            
  74C4  22abc1         LD (C1AB),HL          
  74C7  213c29         LD HL,293C            
  74CA  22afc1         LD (C1AF),HL          
  74CD  c38077         JP 7780               

L0B_74D0:      ; vient de 0B:74A9
  74D0  fe03           CP 03                 
  74D2  2022           JR NZ,74F6            
L0B_74D4:      ; vient de 0B:7798
  74D4  3a66d0         LD A,(D066)           
  74D7  fe02           CP 02                 
  74D9  dae574         JP C,74E5             
  74DC  cdc276         CALL 76C2             
  74DF  2166d0         LD HL,D066            
  74E2  35             DEC (HL)              
  74E3  186e           JR 7553               

L0B_74E5:      ; vient de 0B:74D9
  74E5  cd8574         CALL 7485             
  74E8  cd803c         CALL 3C80             
  74EB  fdcb1e96       RES 2,(IY+30)         
  74EF  fdcb1e9e       RES 3,(IY+30)         
  74F3  c34229         JP 2942               

L0B_74F6:      ; vient de 0B:74D2
  74F6  fe04           CP 04                 
  74F8  201c           JR NZ,7516            
  74FA  cd9f74         CALL 749F             
  74FD  d0             RET NC                
L0B_74FE:      ; vient de 0B:777A
  74FE  cdcc76         CALL 76CC             
  7501  2166d0         LD HL,D066            
  7504  34             INC (HL)              
  7505  217cd0         LD HL,D07C            
  7508  7e             LD A,(HL)             
  7509  e5             PUSH HL               
  750A  216fd0         LD HL,D06F            
  750D  be             CP (HL)               
  750E  e1             POP HL                
  750F  181e           JR 752F               

L0B_7511:      ; vient de 0B:7722
  7511  cd3f74         CALL 743F             
  7514  180c           JR 7522               

L0B_7516:      ; vient de 0B:74F8
  7516  fe88           CP 88                 
  7518  2804           JR Z,751E             
  751A  fe01           CP 01                 
  751C  201b           JR NZ,7539            
L0B_751E:      ; vient de 0B:7518
  751E  cd937a         CALL 7A93             
  7521  d0             RET NC                
L0B_7522:      ; vient de 0B:7514
  7522  cdd876         CALL 76D8             
  7525  2165d0         LD HL,D065            
  7528  34             INC (HL)              
  7529  217bd0         LD HL,D07B            
  752C  7e             LD A,(HL)             
  752D  fe03           CP 03                 
L0B_752F:      ; vient de 0B:750F
  752F  3003           JR NC,7534            
  7531  34             INC (HL)              
  7532  1803           JR 7537               

L0B_7534:      ; vient de 0B:752F
  7534  cd5778         CALL 7857             
L0B_7537:      ; vient de 0B:7532
  7537  1826           JR 755F               

L0B_7539:      ; vient de 0B:751C
  7539  fe87           CP 87                 
  753B  2804           JR Z,7541             
  753D  fe02           CP 02                 
  753F  203d           JR NZ,757E            
L0B_7541:      ; vient de 0B:753B
  7541  3a65d0         LD A,(D065)           
  7544  fe02           CP 02                 
  7546  d8             RET C                 
  7547  cdbd76         CALL 76BD             
  754A  2165d0         LD HL,D065            
  754D  35             DEC (HL)              
  754E  217bd0         LD HL,D07B            
  7551  1803           JR 7556               

L0B_7553:      ; vient de 0B:74E3
  7553  217cd0         LD HL,D07C            
L0B_7556:      ; vient de 0B:7551
  7556  35             DEC (HL)              
  7557  7e             LD A,(HL)             
  7558  b7             OR A                  
  7559  2004           JR NZ,755F            
  755B  34             INC (HL)              
  755C  cd5778         CALL 7857             
L0B_755F:      ; vient de 0B:7537, 0B:7559, 0B:7751, 0B:777D
  755F  cd5423         CALL 2354             
  7562  d7             RST 10                
  7563  e607           AND 07                
  7565  47             LD B,A                
  7566  3abbd2         LD A,(D2BB)           
  7569  b8             CP B                  
  756A  c45778         CALL NZ,7857          
  756D  cd7f74         CALL 747F             
  7570  cde276         CALL 76E2             
  7573  c9             RET                   

L0B_7574:      ; vient de 00:2972
  7574  cd5f78         CALL 785F             
  7577  cd7f74         CALL 747F             
  757A  cde276         CALL 76E2             
  757D  c9             RET                   

L0B_757E:      ; vient de 0B:753F
  757E  fe81           CP 81                 
  7580  c8             RET Z                 
  7581  fe17           CP 17                 
  7583  c8             RET Z                 
  7584  fe16           CP 16                 
  7586  c8             RET Z                 
  7587  fe09           CP 09                 
  7589  c8             RET Z                 
  758A  fe0a           CP 0A                 
  758C  c8             RET Z                 
  758D  fec1           CP C1                 
  758F  2006           JR NZ,7597            
  7591  cd374f         CALL 4F37             
  7594  c3f03e         JP 3EF0               

L0B_7597:      ; vient de 0B:758F
  7597  fe92           CP 92                 
  7599  201a           JR NZ,75B5            
  759B  fdcb0156       BIT 2,(IY+1)          
  759F  c4787b         CALL NZ,7B78          
  75A2  cd5423         CALL 2354             
  75A5  d7             RST 10                
  75A6  cb47           BIT 0,A               
  75A8  c8             RET Z                 
  75A9  21b405         LD HL,05B4            
  75AC  cd410f         CALL 0F41             
  75AF  cdfa37         CALL 37FA             
  75B2  c34a76         JP 764A               

L0B_75B5:      ; vient de 0B:7599
  75B5  fe99           CP 99                 
  75B7  2032           JR NZ,75EB            
  75B9  fdcb0156       BIT 2,(IY+1)          
  75BD  f5             PUSH AF               
  75BE  c4cf75         CALL NZ,75CF          
  75C1  c1             POP BC                
L0B_75C2:      ; vient de 0B:75D3
  75C2  3a6bd0         LD A,(D06B)           
  75C5  3c             INC A                 
  75C6  c2d575         JP NZ,75D5            
  75C9  cb71           BIT 6,C               
  75CB  ca8077         JP Z,7780             
  75CE  c9             RET                   

L0B_75CF:      ; vient de 0B:75BE
  75CF  f1             POP AF                
  75D0  cd787b         CALL 7B78             
  75D3  18ed           JR 75C2               

L0B_75D5:      ; vient de 0B:75C6
  75D5  21b405         LD HL,05B4            
  75D8  cd410f         CALL 0F41             
  75DB  cd4829         CALL 2948             
  75DE  3a65d0         LD A,(D065)           
  75E1  3d             DEC A                 
  75E2  4f             LD C,A                
  75E3  cdeb7b         CALL 7BEB             
  75E6  216bd0         LD HL,D06B            
  75E9  185e           JR 7649               

L0B_75EB:      ; vient de 0B:75B7
  75EB  fe94           CP 94                 
  75ED  2027           JR NZ,7616            
  75EF  3a6bd0         LD A,(D06B)           
  75F2  3d             DEC A                 
  75F3  c8             RET Z                 
  75F4  cd0b4e         CALL 4E0B             
  75F7  21b405         LD HL,05B4            
  75FA  cd410f         CALL 0F41             
  75FD  cd4829         CALL 2948             
  7600  3a65d0         LD A,(D065)           
  7603  4f             LD C,A                
  7604  cd8c2a         CALL 2A8C             
  7607  216bd0         LD HL,D06B            
  760A  3a65d0         LD A,(D065)           
  760D  be             CP (HL)               
  760E  3804           JR C,7614             
  7610  3d             DEC A                 
  7611  3265d0         LD (D065),A           
L0B_7614:      ; vient de 0B:760E
  7614  1870           JR 7686               

L0B_7616:      ; vient de 0B:75ED
  7616  fe9b           CP 9B                 
  7618  203c           JR NZ,7656            
L0B_761A:      ; vient de 0B:77BD
  761A  fdcb0156       BIT 2,(IY+1)          
  761E  f5             PUSH AF               
  761F  200e           JR NZ,762F            
  7621  c1             POP BC                
L0B_7622:      ; vient de 0B:7633
  7622  3a6cd0         LD A,(D06C)           
  7625  3c             INC A                 
  7626  c23576         JP NZ,7635            
  7629  cb71           BIT 6,C               
  762B  ca8077         JP Z,7780             
  762E  c9             RET                   

L0B_762F:      ; vient de 0B:761F
  762F  f1             POP AF                
  7630  cd787b         CALL 7B78             
  7633  18ed           JR 7622               

L0B_7635:      ; vient de 0B:7626
  7635  21b405         LD HL,05B4            
  7638  cd410f         CALL 0F41             
  763B  cd4829         CALL 2948             
  763E  3a66d0         LD A,(D066)           
  7641  3d             DEC A                 
  7642  4f             LD C,A                
  7643  cdc97b         CALL 7BC9             
  7646  216cd0         LD HL,D06C            
L0B_7649:      ; vient de 0B:75E9, 0B:77F9
  7649  34             INC (HL)              
L0B_764A:      ; vient de 0B:75B2, 0B:7684, 0B:7687, 0B:77B6
  764A  cd5423         CALL 2354             
  764D  cdec16         CALL 16EC             
  7650  cd670f         CALL 0F67             
  7653  c34e29         JP 294E               

L0B_7656:      ; vient de 0B:7618
  7656  fe97           CP 97                 
  7658  202f           JR NZ,7689            
L0B_765A:      ; vient de 0B:77C4
  765A  3a6cd0         LD A,(D06C)           
  765D  3d             DEC A                 
  765E  c8             RET Z                 
  765F  cd0b4e         CALL 4E0B             
  7662  21b405         LD HL,05B4            
  7665  cd410f         CALL 0F41             
  7668  cd4829         CALL 2948             
  766B  3a66d0         LD A,(D066)           
  766E  4f             LD C,A                
  766F  cd982a         CALL 2A98             
  7672  216cd0         LD HL,D06C            
  7675  3a66d0         LD A,(D066)           
  7678  be             CP (HL)               
  7679  380b           JR C,7686             
  767B  3d             DEC A                 
  767C  3266d0         LD (D066),A           
  767F  35             DEC (HL)              
  7680  210fc0         LD HL,C00F            ; adresse de _curRow
  7683  be             CP (HL)               
  7684  30c4           JR NC,764A            
L0B_7686:      ; vient de 0B:7614, 0B:7679, 0B:7825
  7686  35             DEC (HL)              
  7687  18c1           JR 764A               

L0B_7689:      ; vient de 0B:7658
  7689  fe08           CP 08                 
  768B  2804           JR Z,7691             
  768D  fe77           CP 77                 
  768F  2800           JR Z,7691             
L0B_7691:      ; vient de 0B:768B, 0B:768F
  7691  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  7695  f5             PUSH AF               
  7696  c5             PUSH BC               
  7697  216fd0         LD HL,D06F            
  769A  7e             LD A,(HL)             
  769B  320fc0         LD (C00F),A           ; _curRow
  769E  21fa76         LD HL,76FA            
  76A1  22a7c1         LD (C1A7),HL          
  76A4  3e0b           LD A,0B               
  76A6  32b3c1         LD (C1B3),A           
  76A9  21b429         LD HL,29B4            
  76AC  22abc1         LD (C1AB),HL          
  76AF  213c29         LD HL,293C            
  76B2  22afc1         LD (C1AF),HL          
  76B5  cdbd7a         CALL 7ABD             
  76B8  c1             POP BC                
  76B9  f1             POP AF                
  76BA  c3fa76         JP 76FA               

L0B_76BD:      ; vient de 0B:7547
  76BD  217bd0         LD HL,D07B            
  76C0  1803           JR 76C5               

L0B_76C2:      ; vient de 0B:74DC
  76C2  217cd0         LD HL,D07C            
L0B_76C5:      ; vient de 0B:76C0
  76C5  7e             LD A,(HL)             
  76C6  fe02           CP 02                 
  76C8  d48574         CALL NC,7485          
  76CB  c9             RET                   

L0B_76CC:      ; vient de 0B:74FE
  76CC  217cd0         LD HL,D07C            
  76CF  7e             LD A,(HL)             
  76D0  e5             PUSH HL               
  76D1  216fd0         LD HL,D06F            
  76D4  be             CP (HL)               
  76D5  e1             POP HL                
  76D6  1806           JR 76DE               

L0B_76D8:      ; vient de 0B:7522
  76D8  217bd0         LD HL,D07B            
  76DB  7e             LD A,(HL)             
  76DC  fe03           CP 03                 
L0B_76DE:      ; vient de 0B:76D6
  76DE  dc8574         CALL C,7485           
  76E1  c9             RET                   

L0B_76E2:      ; vient de 0B:7438, 0B:7570, 0B:757A
  76E2  2a0fc0         LD HL,(C00F)          ; _curRow
  76E5  e5             PUSH HL               
  76E6  216fd0         LD HL,D06F            
  76E9  6e             LD L,(HL)             
  76EA  2600           LD H,00               
  76EC  220fc0         LD (C00F),HL          ; _curRow
  76EF  cd0c79         CALL 790C             
  76F2  cda37a         CALL 7AA3             
  76F5  e1             POP HL                
  76F6  220fc0         LD (C00F),HL          ; _curRow
  76F9  c9             RET                   

L0B_76FA:      ; routine de contexte, rangée comme première routine en 0B:74B6 ; routine de contexte, rangée comme première routine en 0B:769E ; vient de 0B:76BA
  76FA  fe06           CP 06                 
  76FC  2056           JR NZ,7754            
  76FE  cd6e30         CALL 306E             
  7701  2010           JR NZ,7713            
  7703  cd0b4e         CALL 4E0B             
  7706  cd937a         CALL 7A93             
  7709  3814           JR C,771F             
  770B  cd9f74         CALL 749F             
  770E  d4a37a         CALL NC,7AA3          
  7711  180c           JR 771F               

L0B_7713:      ; vient de 0B:7701
  7713  cd5423         CALL 2354             
  7716  d7             RST 10                
  7717  e607           AND 07                
  7719  32bbd2         LD (D2BB),A           
  771C  cd787b         CALL 7B78             
L0B_771F:      ; vient de 0B:7709, 0B:7711
  771F  cd937a         CALL 7A93             
  7722  da1175         JP C,7511             
  7725  3ab4c1         LD A,(C1B4)           
  7728  fe07           CP 07                 
  772A  2054           JR NZ,7780            
  772C  cd9f74         CALL 749F             
  772F  d23274         JP NC,7432            
  7732  cd3f74         CALL 743F             
  7735  3e01           LD A,01               
  7737  3265d0         LD (D065),A           
  773A  327bd0         LD (D07B),A           
  773D  2166d0         LD HL,D066            
  7740  34             INC (HL)              
  7741  217cd0         LD HL,D07C            
  7744  7e             LD A,(HL)             
  7745  e5             PUSH HL               
  7746  216fd0         LD HL,D06F            
  7749  be             CP (HL)               
  774A  e1             POP HL                
  774B  3001           JR NC,774E            
  774D  34             INC (HL)              
L0B_774E:      ; vient de 0B:774B
  774E  cd5778         CALL 7857             
  7751  c35f75         JP 755F               

L0B_7754:      ; vient de 0B:76FC
  7754  fe04           CP 04                 
  7756  202c           JR NZ,7784            
  7758  cd6e30         CALL 306E             
  775B  200b           JR NZ,7768            
  775D  cd0b4e         CALL 4E0B             
  7760  cd9f74         CALL 749F             
  7763  d4a37a         CALL NC,7AA3          
  7766  180c           JR 7774               

L0B_7768:      ; vient de 0B:775B
  7768  cd5423         CALL 2354             
  776B  d7             RST 10                
  776C  e607           AND 07                
  776E  32bbd2         LD (D2BB),A           
  7771  cd787b         CALL 7B78             
L0B_7774:      ; vient de 0B:7766
  7774  cd3f74         CALL 743F             
  7777  cd9f74         CALL 749F             
  777A  dafe74         JP C,74FE             
  777D  c35f75         JP 755F               

L0B_7780:      ; vient de 0B:74CD, 0B:75CB, 0B:762B, 0B:772A, 0B:77DC
  7780  cdbd7a         CALL 7ABD             
  7783  c9             RET                   

L0B_7784:      ; vient de 0B:7756
  7784  fe03           CP 03                 
  7786  2013           JR NZ,779B            
  7788  cd6e30         CALL 306E             
  778B  2005           JR NZ,7792            
  778D  cd0b4e         CALL 4E0B             
  7790  1803           JR 7795               

L0B_7792:      ; vient de 0B:778B
  7792  cd787b         CALL 7B78             
L0B_7795:      ; vient de 0B:7790
  7795  cd3f74         CALL 743F             
  7798  c3d474         JP 74D4               

L0B_779B:      ; vient de 0B:7786
  779B  fe92           CP 92                 
  779D  201a           JR NZ,77B9            
  779F  fdcb0156       BIT 2,(IY+1)          
  77A3  c4787b         CALL NZ,7B78          
  77A6  cd5423         CALL 2354             
  77A9  d7             RST 10                
  77AA  cb47           BIT 0,A               
  77AC  c8             RET Z                 
  77AD  21b405         LD HL,05B4            
  77B0  cd410f         CALL 0F41             
  77B3  cdfa37         CALL 37FA             
  77B6  c34a76         JP 764A               

L0B_77B9:      ; vient de 0B:779D
  77B9  fe9b           CP 9B                 
  77BB  2003           JR NZ,77C0            
  77BD  c31a76         JP 761A               

L0B_77C0:      ; vient de 0B:77BB
  77C0  fe97           CP 97                 
  77C2  2003           JR NZ,77C7            
  77C4  c35a76         JP 765A               

L0B_77C7:      ; vient de 0B:77C2
  77C7  fe99           CP 99                 
  77C9  2031           JR NZ,77FC            
  77CB  fdcb0156       BIT 2,(IY+1)          
  77CF  f5             PUSH AF               
  77D0  200d           JR NZ,77DF            
  77D2  c1             POP BC                
L0B_77D3:      ; vient de 0B:77E3
  77D3  3a6bd0         LD A,(D06B)           
  77D6  3c             INC A                 
  77D7  c2e577         JP NZ,77E5            
  77DA  cb71           BIT 6,C               
  77DC  28a2           JR Z,7780             
  77DE  c9             RET                   

L0B_77DF:      ; vient de 0B:77D0
  77DF  f1             POP AF                
  77E0  cd787b         CALL 7B78             
  77E3  18ee           JR 77D3               

L0B_77E5:      ; vient de 0B:77D7
  77E5  21b405         LD HL,05B4            
  77E8  cd410f         CALL 0F41             
  77EB  cd4829         CALL 2948             
  77EE  3a65d0         LD A,(D065)           
  77F1  3d             DEC A                 
  77F2  4f             LD C,A                
  77F3  cdeb7b         CALL 7BEB             
  77F6  216bd0         LD HL,D06B            
  77F9  c34976         JP 7649               

L0B_77FC:      ; vient de 0B:77C9
  77FC  fe94           CP 94                 
  77FE  2028           JR NZ,7828            
  7800  3a6bd0         LD A,(D06B)           
  7803  3d             DEC A                 
  7804  c8             RET Z                 
  7805  cd0b4e         CALL 4E0B             
  7808  21b405         LD HL,05B4            
  780B  cd410f         CALL 0F41             
  780E  cd4829         CALL 2948             
  7811  3a65d0         LD A,(D065)           
  7814  4f             LD C,A                
  7815  cd8c2a         CALL 2A8C             
  7818  216bd0         LD HL,D06B            
  781B  3a65d0         LD A,(D065)           
  781E  be             CP (HL)               
  781F  3804           JR C,7825             
  7821  3d             DEC A                 
  7822  3265d0         LD (D065),A           
L0B_7825:      ; vient de 0B:781F
  7825  c38676         JP 7686               

L0B_7828:      ; vient de 0B:77FE
  7828  fdcb0e7e       BIT 7,(IY+14)         
  782C  2003           JR NZ,7831            
  782E  fe16           CP 16                 
  7830  c8             RET Z                 
L0B_7831:      ; vient de 0B:782C
  7831  fec1           CP C1                 
  7833  c2462e         JP NZ,2E46            
  7836  cd374f         CALL 4F37             
  7839  c3f03e         JP 3EF0               

L0B_783C:      ; vient de 0B:785F
  783C  3a7bd0         LD A,(D07B)           
  783F  4f             LD C,A                
  7840  3a6bd0         LD A,(D06B)           
  7843  b9             CP C                  
  7844  3003           JR NC,7849            
  7846  327bd0         LD (D07B),A           
L0B_7849:      ; vient de 0B:7844
  7849  3a7cd0         LD A,(D07C)           
  784C  4f             LD C,A                
  784D  3a6cd0         LD A,(D06C)           
  7850  b9             CP C                  
  7851  3003           JR NC,7856            
  7853  327cd0         LD (D07C),A           
L0B_7856:      ; vient de 0B:7851
  7856  c9             RET                   

L0B_7857:      ; vient de 0B:7534, 0B:755C, 0B:756A, 0B:774E, 0B:796C
  7857  cd803c         CALL 3C80             
  785A  1803           JR 785F               

L0B_785C:      ; vient de 00:2978
  785C  cd197b         CALL 7B19             
L0B_785F:      ; vient de 00:297E, 0B:7574, 0B:785A, 0B:793F, 0B:7B5E
  785F  cd3c78         CALL 783C             
  7862  2a7bd0         LD HL,(D07B)          
  7865  e5             PUSH HL               
  7866  2a65d0         LD HL,(D065)          
  7869  e5             PUSH HL               
  786A  24             INC H                 
  786B  2c             INC L                 
  786C  2001           JR NZ,786F            
  786E  24             INC H                 
L0B_786F:      ; vient de 0B:786C
  786F  ed5b7bd0       LD DE,(D07B)          
  7873  97             SUB A                 
  7874  ed52           SBC HL,DE             
  7876  2265d0         LD (D065),HL          
  7879  7d             LD A,L                
  787A  f5             PUSH AF               
  787B  cd5429         CALL 2954             
L0B_787E:      ; vient de 0B:78E9
  787E  327cd0         LD (D07C),A           
  7881  3e01           LD A,01               
  7883  327bd0         LD (D07B),A           
  7886  f1             POP AF                
  7887  f5             PUSH AF               
  7888  3265d0         LD (D065),A           
  788B  cd2953         CALL 5329             
  788E  97             SUB A                 
  788F  327cc3         LD (C37C),A           ; _penCol
  7892  3a65d0         LD A,(D065)           
  7895  fe02           CP 02                 
  7897  3004           JR NC,789D            
  7899  3e5b           LD A,5B               
  789B  1802           JR 789F               

L0B_789D:      ; vient de 0B:7897
  789D  3e5f           LD A,5F               
L0B_789F:      ; vient de 0B:789B
  789F  cde23a         CALL 3AE2             ; _vputmap
  78A2  cd2953         CALL 5329             
  78A5  cd707a         CALL 7A70             
  78A8  cdf878         CALL 78F8             
  78AB  cdf878         CALL 78F8             
  78AE  3e78           LD A,78               
  78B0  327cc3         LD (C37C),A           ; _penCol
  78B3  cd937a         CALL 7A93             
  78B6  3804           JR C,78BC             
  78B8  3e5d           LD A,5D               
  78BA  1802           JR 78BE               

L0B_78BC:      ; vient de 0B:78B6
  78BC  3ece           LD A,CE               
L0B_78BE:      ; vient de 0B:78BA
  78BE  cde23a         CALL 3AE2             ; _vputmap
  78C1  3a7cd0         LD A,(D07C)           
  78C4  fe02           CP 02                 
  78C6  3008           JR NC,78D0            
  78C8  3a66d0         LD A,(D066)           
  78CB  fe02           CP 02                 
  78CD  d4097b         CALL NC,7B09          
L0B_78D0:      ; vient de 0B:78C6
  78D0  3a66d0         LD A,(D066)           
  78D3  216cd0         LD HL,D06C            
  78D6  be             CP (HL)               
  78D7  3015           JR NC,78EE            
  78D9  3c             INC A                 
  78DA  3266d0         LD (D066),A           
  78DD  3a7cd0         LD A,(D07C)           
  78E0  3c             INC A                 
  78E1  e5             PUSH HL               
  78E2  216fd0         LD HL,D06F            
  78E5  3d             DEC A                 
  78E6  be             CP (HL)               
  78E7  3c             INC A                 
  78E8  e1             POP HL                
  78E9  3893           JR C,787E             
  78EB  cd157b         CALL 7B15             
L0B_78EE:      ; vient de 0B:78D7
  78EE  f1             POP AF                
  78EF  e1             POP HL                
  78F0  2265d0         LD (D065),HL          
  78F3  e1             POP HL                
  78F4  227bd0         LD (D07B),HL          
  78F7  c9             RET                   

L0B_78F8:      ; vient de 0B:78A8, 0B:78AB
  78F8  cd9b7a         CALL 7A9B             
  78FB  c8             RET Z                 
  78FC  d8             RET C                 
  78FD  34             INC (HL)              
  78FE  3a7bd0         LD A,(D07B)           
  7901  3c             INC A                 
  7902  327bd0         LD (D07B),A           
  7905  cd2953         CALL 5329             
  7908  cd707a         CALL 7A70             
  790B  c9             RET                   

L0B_790C:      ; vient de 0B:76EF
  790C  97             SUB A                 
  790D  3210c0         LD (C010),A           ; _curCol
  7910  3a66d0         LD A,(D066)           
  7913  cd2779         CALL 7927             
  7916  3e2c           LD A,2C               
  7918  cdb63f         CALL 3FB6             ; _putc
  791B  3a65d0         LD A,(D065)           
  791E  cd2779         CALL 7927             
  7921  3e3d           LD A,3D               
  7923  cdb63f         CALL 3FB6             ; _putc
  7926  c9             RET                   

L0B_7927:      ; vient de 0B:7913, 0B:791E
  7927  0680           LD B,80               
  7929  c3914c         JP 4C91               

  792C  db 21h,01h,01h,22h,7Bh,D0h

L0B_7932:      ; vient de 0B:7432
  7932  97             SUB A                 
  7933  323dd1         LD (D13D),A           
  7936  cd803c         CALL 3C80             
  7939  cd5a29         CALL 295A             
  793C  cd6029         CALL 2960             
  793F  cd5f78         CALL 785F             
  7942  cd5429         CALL 2954             
  7945  c9             RET                   

L0B_7946:      ; vient de 00:2984
  7946  cdbb79         CALL 79BB             
  7949  2a0fc0         LD HL,(C00F)          ; _curRow
  794C  e5             PUSH HL               
  794D  f5             PUSH AF               
  794E  cd8574         CALL 7485             
  7951  cd017a         CALL 7A01             
  7954  cd1c7a         CALL 7A1C             
  7957  f1             POP AF                
  7958  3804           JR C,795E             
  795A  0eff           LD C,FF               
  795C  1802           JR 7960               

L0B_795E:      ; vient de 0B:7958
  795E  0e01           LD C,01               
L0B_7960:      ; vient de 0B:795C
  7960  216fd0         LD HL,D06F            
  7963  7e             LD A,(HL)             
L0B_7964:      ; vient de 0B:7967
  7964  81             ADD A,C               
  7965  fe04           CP 04                 
  7967  28fb           JR Z,7964             
  7969  77             LD (HL),A             
  796A  47             LD B,A                
  796B  c5             PUSH BC               
  796C  cd5778         CALL 7857             
  796F  cd237b         CALL 7B23             
  7972  cd5f74         CALL 745F             
  7975  2808           JR Z,797F             
  7977  cd6874         CALL 7468             
  797A  2803           JR Z,797F             
  797C  cd7f74         CALL 747F             
L0B_797F:      ; vient de 0B:7975, 0B:797A
  797F  c1             POP BC                
  7980  e1             POP HL                
  7981  7d             LD A,L                
  7982  90             SUB B                 
  7983  feff           CP FF                 
  7985  2806           JR Z,798D             
  7987  fe01           CP 01                 
  7989  2802           JR Z,798D             
  798B  0e00           LD C,00               
L0B_798D:      ; vient de 0B:7985, 0B:7989
  798D  220fc0         LD (C00F),HL          ; _curRow
  7990  210fc0         LD HL,C00F            ; adresse de _curRow
  7993  7e             LD A,(HL)             
  7994  81             ADD A,C               
  7995  77             LD (HL),A             
  7996  c9             RET                   

L0B_7997:      ; vient de 0B:79CD, 0B:79EA
  7997  3819           JR C,79B2             
  7999  fe06           CP 06                 
  799B  2809           JR Z,79A6             
  799D  91             SUB C                 
  799E  fe00           CP 00                 
  79A0  280c           JR Z,79AE             
L0B_79A2:      ; vient de 0B:79A9
  79A2  3eff           LD A,FF               
  79A4  1814           JR 79BA               

L0B_79A6:      ; vient de 0B:799B
  79A6  91             SUB C                 
  79A7  fe00           CP 00                 
  79A9  28f7           JR Z,79A2             
  79AB  af             XOR A                 
  79AC  180c           JR 79BA               

L0B_79AE:      ; vient de 0B:79A0
  79AE  3efe           LD A,FE               
  79B0  1808           JR 79BA               

L0B_79B2:      ; vient de 0B:7997
  79B2  fe03           CP 03                 
  79B4  2002           JR NZ,79B8            
  79B6  3e02           LD A,02               
L0B_79B8:      ; vient de 0B:79B4
  79B8  3e01           LD A,01               
L0B_79BA:      ; vient de 0B:79A4, 0B:79AC, 0B:79B0
  79BA  c9             RET                   

L0B_79BB:      ; vient de 0B:7946
  79BB  f5             PUSH AF               
  79BC  f5             PUSH AF               
  79BD  3a7cd0         LD A,(D07C)           
  79C0  4f             LD C,A                
  79C1  3a6fd0         LD A,(D06F)           
  79C4  b9             CP C                  
  79C5  202c           JR NZ,79F3            
L0B_79C7:      ; vient de 0B:79FC
  79C7  f1             POP AF                
  79C8  380c           JR C,79D6             
  79CA  3a6fd0         LD A,(D06F)           
  79CD  cd9779         CALL 7997             
  79D0  81             ADD A,C               
  79D1  327cd0         LD (D07C),A           
  79D4  1829           JR 79FF               

L0B_79D6:      ; vient de 0B:79C8
  79D6  3a6cd0         LD A,(D06C)           
  79D9  b9             CP C                  
  79DA  2823           JR Z,79FF             
  79DC  3821           JR C,79FF             
  79DE  3a66d0         LD A,(D066)           
  79E1  91             SUB C                 
  79E2  281b           JR Z,79FF             
  79E4  3819           JR C,79FF             
  79E6  3a6fd0         LD A,(D06F)           
  79E9  37             SCF                   
  79EA  cd9779         CALL 7997             
  79ED  81             ADD A,C               
  79EE  327cd0         LD (D07C),A           
  79F1  180c           JR 79FF               

L0B_79F3:      ; vient de 0B:79C5
  79F3  f1             POP AF                
  79F4  3809           JR C,79FF             
  79F6  f5             PUSH AF               
  79F7  3a6fd0         LD A,(D06F)           
  79FA  3d             DEC A                 
  79FB  b9             CP C                  
  79FC  28c9           JR Z,79C7             
  79FE  f1             POP AF                
L0B_79FF:      ; 7 références
  79FF  f1             POP AF                
  7A00  c9             RET                   

L0B_7A01:      ; vient de 0B:7951
  7A01  3a6fd0         LD A,(D06F)           
  7A04  fe03           CP 03                 
  7A06  2001           JR NZ,7A09            
  7A08  3c             INC A                 
L0B_7A09:      ; vient de 0B:7A06
  7A09  6f             LD L,A                
  7A0A  2615           LD H,15               
  7A0C  cd7816         CALL 1678             
  7A0F  11f9c0         LD DE,C0F9            ; adresse de _textShadow
  7A12  19             ADD HL,DE             
  7A13  11a3d2         LD DE,D2A3            
  7A16  011500         LD BC,0015            
  7A19  edb0           LDIR                  
  7A1B  c9             RET                   

L0B_7A1C:      ; vient de 0B:7954
  7A1C  2a0fc0         LD HL,(C00F)          ; _curRow
  7A1F  e5             PUSH HL               
  7A20  216fd0         LD HL,D06F            
  7A23  7e             LD A,(HL)             
  7A24  210fc0         LD HL,C00F            ; adresse de _curRow
  7A27  77             LD (HL),A             
  7A28  af             XOR A                 
  7A29  23             INC HL                
  7A2A  77             LD (HL),A             
  7A2B  3e20           LD A,20               
  7A2D  0615           LD B,15               
L0B_7A2F:      ; vient de 0B:7A32
  7A2F  cdb63f         CALL 3FB6             ; _putc
  7A32  10fb           DJNZ 7A2F             
  7A34  e1             POP HL                
  7A35  220fc0         LD (C00F),HL          ; _curRow
  7A38  c9             RET                   

  7A39  cdb07a         CALL 7AB0             
  7A3C  cdc84d         CALL 4DC8             
  7A3F  fdcb0e8e       RES 1,(IY+14)         
  7A43  cd2d5d         CALL 5D2D             
  7A46  c9             RET                   

  7A47  fdcb0e8e       RES 1,(IY+14)         
  7A4B  fdcb058e       RES 1,(IY+5)          ; textEraseBelow (textflags)
  7A4F  cdc84d         CALL 4DC8             
  7A52  3a89c0         LD A,(C089)           ; _OP1
  7A55  d601           SUB 01                
  7A57  c22d5d         JP NZ,5D2D            
  7A5A  79             LD A,C                
  7A5B  fe07           CP 07                 
  7A5D  da2d5d         JP C,5D2D             
  7A60  97             SUB A                 
  7A61  324ed1         LD (D14E),A           
  7A64  cde83a         CALL 3AE8             ; _vputs
  7A67  3ece           LD A,CE               
  7A69  cde23a         CALL 3AE2             ; _vputmap
  7A6C  cd2261         CALL 6122             
  7A6F  c9             RET                   

L0B_7A70:      ; vient de 0B:78A5, 0B:7908
  7A70  cdb07a         CALL 7AB0             
  7A73  c3555d         JP 5D55               

  7A76  3e06           LD A,06               
  7A78  2189c0         LD HL,C089            ; adresse de _OP1
  7A7B  47             LD B,A                
  7A7C  3a89c0         LD A,(C089)           ; _OP1
  7A7F  cdcc0f         CALL 0FCC             
  7A82  78             LD A,B                
  7A83  2807           JR Z,7A8C             
  7A85  cdb82b         CALL 2BB8             
  7A88  219fc0         LD HL,C09F            ; adresse de _OP3
  7A8B  c9             RET                   

L0B_7A8C:      ; vient de 0B:7A83 ; non atteint par le parcours
  7A8C  cdbe2b         CALL 2BBE             
  7A8F  2149d1         LD HL,D149            
  7A92  c9             RET                   

L0B_7A93:      ; vient de 0B:751E, 0B:7706, 0B:771F, 0B:78B3
  7A93  3a65d0         LD A,(D065)           
  7A96  216bd0         LD HL,D06B            
  7A99  be             CP (HL)               
  7A9A  c9             RET                   

L0B_7A9B:      ; vient de 0B:78F8
  7A9B  3a6bd0         LD A,(D06B)           
  7A9E  2165d0         LD HL,D065            
  7AA1  be             CP (HL)               
  7AA2  c9             RET                   

L0B_7AA3:      ; vient de 0B:76F2, 0B:770E, 0B:7763
  7AA3  cd854d         CALL 4D85             
  7AA6  cdb07a         CALL 7AB0             
  7AA9  cda84d         CALL 4DA8             
  7AAC  cdb42c         CALL 2CB4             
  7AAF  c9             RET                   

L0B_7AB0:      ; vient de 0B:748C, 0B:7A39, 0B:7A70, 0B:7AA6, 0B:7ACF
  7AB0  cd5423         CALL 2354             
  7AB3  d7             RST 10                
  7AB4  78             LD A,B                
  7AB5  ed4b65d0       LD BC,(D065)          
  7AB9  cdf236         CALL 36F2             
  7ABC  c9             RET                   

L0B_7ABD:      ; vient de 00:298A, 0B:76B5, 0B:7780
  7ABD  fdcb1e96       RES 2,(IY+30)         
  7AC1  fdcb1e9e       RES 3,(IY+30)         
  7AC5  cd022d         CALL 2D02             
  7AC8  cdda7a         CALL 7ADA             
  7ACB  2802           JR Z,7ACF             
  7ACD  3807           JR C,7AD6             
L0B_7ACF:      ; vient de 0B:7ACB
  7ACF  cdb07a         CALL 7AB0             
  7AD2  cda82c         CALL 2CA8             
  7AD5  c9             RET                   

L0B_7AD6:      ; vient de 0B:7ACD
  7AD6  cd9c2c         CALL 2C9C             
  7AD9  c9             RET                   

L0B_7ADA:      ; vient de 0B:7AC8, 0B:7AFE
  7ADA  cd9774         CALL 7497             
  7ADD  c0             RET NZ                
  7ADE  2b             DEC HL                
  7ADF  3a6bd0         LD A,(D06B)           
  7AE2  be             CP (HL)               
  7AE3  c9             RET                   

L0B_7AE4:      ; vient de 0B:7B86
  7AE4  cd4450         CALL 5044             
  7AE7  fdcb056e       BIT 5,(IY+5)          ; textflags
  7AEB  2811           JR Z,7AFE             
  7AED  cdb22b         CALL 2BB2             
  7AF0  2a65d0         LD HL,(D065)          
  7AF3  1600           LD D,00               
  7AF5  5c             LD E,H                
  7AF6  42             LD B,D                
  7AF7  4d             LD C,L                
  7AF8  cd8834         CALL 3488             
  7AFB  cd881d         CALL 1D88             
L0B_7AFE:      ; vient de 0B:7AEB
  7AFE  cdda7a         CALL 7ADA             
  7B01  d0             RET NC                
  7B02  2a65d0         LD HL,(D065)          
  7B05  226bd0         LD (D06B),HL          
  7B08  c9             RET                   

L0B_7B09:      ; vient de 0B:78CD
  7B09  0e1e           LD C,1E               
L0B_7B0B:      ; vient de 0B:7B17
  7B0B  3e78           LD A,78               
  7B0D  327cc3         LD (C37C),A           ; _penCol
  7B10  79             LD A,C                
  7B11  cde23a         CALL 3AE2             ; _vputmap
  7B14  c9             RET                   

L0B_7B15:      ; vient de 0B:78EB
  7B15  0e1f           LD C,1F               
  7B17  18f2           JR 7B0B               

L0B_7B19:      ; vient de 0B:785C
  7B19  210101         LD HL,0101            
  7B1C  2265d0         LD (D065),HL          
  7B1F  227bd0         LD (D07B),HL          
  7B22  c9             RET                   

L0B_7B23:      ; vient de 0B:796F
  7B23  2a0fc0         LD HL,(C00F)          ; _curRow
  7B26  e5             PUSH HL               
  7B27  3a6fd0         LD A,(D06F)           
  7B2A  fe03           CP 03                 
  7B2C  2001           JR NZ,7B2F            
  7B2E  3c             INC A                 
L0B_7B2F:      ; vient de 0B:7B2C
  7B2F  320fc0         LD (C00F),A           ; _curRow
  7B32  97             SUB A                 
  7B33  3210c0         LD (C010),A           ; _curCol
  7B36  0614           LD B,14               
  7B38  21a3d2         LD HL,D2A3            
L0B_7B3B:      ; vient de 0B:7B40
  7B3B  7e             LD A,(HL)             
  7B3C  23             INC HL                
  7B3D  cdb63f         CALL 3FB6             ; _putc
  7B40  10f9           DJNZ 7B3B             
  7B42  7e             LD A,(HL)             
  7B43  cdc83c         CALL 3CC8             ; _putmap
  7B46  e1             POP HL                
  7B47  220fc0         LD (C00F),HL          ; _curRow
  7B4A  c9             RET                   

L0B_7B4B:      ; vient de 00:2990, 0B:7471
  7B4B  fdcb0156       BIT 2,(IY+1)          
  7B4F  2806           JR Z,7B57             
  7B51  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  7B55  1804           JR 7B5B               

L0B_7B57:      ; vient de 0B:7B4F
  7B57  fdcb0ce6       SET 4,(IY+12)         ; curLock (curflags)
L0B_7B5B:      ; vient de 0B:7B55
  7B5B  cd0e2d         CALL 2D0E             
  7B5E  cd5f78         CALL 785F             
  7B61  2aa7c1         LD HL,(C1A7)          
  7B64  11a774         LD DE,74A7            
  7B67  cd0701         CALL 0107             
  7B6A  2808           JR Z,7B74             
  7B6C  11fa76         LD DE,76FA            
  7B6F  cd0701         CALL 0107             
  7B72  2003           JR NZ,7B77            
L0B_7B74:      ; vient de 0B:7B6A
  7B74  cd7f74         CALL 747F             
L0B_7B77:      ; vient de 0B:7B72
  7B77  c9             RET                   

L0B_7B78:      ; 8 références
  7B78  cd6e30         CALL 306E             
  7B7B  2003           JR NZ,7B80            
  7B7D  33             INC SP                
  7B7E  33             INC SP                
  7B7F  c9             RET                   

L0B_7B80:      ; vient de 0B:7B7B
  7B80  21b405         LD HL,05B4            
  7B83  cd410f         CALL 0F41             
  7B86  cde47a         CALL 7AE4             
  7B89  cd3a2b         CALL 2B3A             
  7B8C  cd670f         CALL 0F67             
  7B8F  c9             RET                   

L0B_7B90:      ; vient de 0B:7BE3, 0B:7C05
  7B90  cd7816         CALL 1678             
  7B93  29             ADD HL,HL             
  7B94  dac40e         JP C,0EC4             
  7B97  29             ADD HL,HL             
  7B98  dac40e         JP C,0EC4             
  7B9B  eb             EX DE,HL              
  7B9C  216300         LD HL,0063            
  7B9F  19             ADD HL,DE             
  7BA0  e5             PUSH HL               
  7BA1  eb             EX DE,HL              
  7BA2  29             ADD HL,HL             
  7BA3  dac40e         JP C,0EC4             
  7BA6  29             ADD HL,HL             
  7BA7  d1             POP DE                
  7BA8  19             ADD HL,DE             
  7BA9  dac40e         JP C,0EC4             
  7BAC  c9             RET                   

L0B_7BAD:      ; vient de 0B:7BDD, 0B:7BFF
  7BAD  cd7816         CALL 1678             
  7BB0  29             ADD HL,HL             
  7BB1  dac40e         JP C,0EC4             
  7BB4  eb             EX DE,HL              
  7BB5  216300         LD HL,0063            
  7BB8  19             ADD HL,DE             
  7BB9  e5             PUSH HL               
  7BBA  eb             EX DE,HL              
  7BBB  29             ADD HL,HL             
  7BBC  dac40e         JP C,0EC4             
  7BBF  29             ADD HL,HL             
  7BC0  dac40e         JP C,0EC4             
  7BC3  d1             POP DE                
  7BC4  19             ADD HL,DE             
  7BC5  dac40e         JP C,0EC4             
  7BC8  c9             RET                   

L0B_7BC9:      ; vient de 0B:7643
  7BC9  c5             PUSH BC               
  7BCA  3a6cd0         LD A,(D06C)           
  7BCD  3c             INC A                 
  7BCE  67             LD H,A                
  7BCF  3a6bd0         LD A,(D06B)           
  7BD2  6f             LD L,A                
  7BD3  e5             PUSH HL               
  7BD4  cd5423         CALL 2354             
  7BD7  d7             RST 10                
  7BD8  cb47           BIT 0,A               
  7BDA  2006           JR NZ,7BE2            
  7BDC  e1             POP HL                
  7BDD  cdad7b         CALL 7BAD             
  7BE0  1804           JR 7BE6               

L0B_7BE2:      ; vient de 0B:7BDA
  7BE2  e1             POP HL                
  7BE3  cd907b         CALL 7B90             
L0B_7BE6:      ; vient de 0B:7BE0
  7BE6  c1             POP BC                
  7BE7  cda631         CALL 31A6             
  7BEA  c9             RET                   

L0B_7BEB:      ; vient de 0B:75E3, 0B:77F3
  7BEB  c5             PUSH BC               
  7BEC  3a6cd0         LD A,(D06C)           
  7BEF  67             LD H,A                
  7BF0  3a6bd0         LD A,(D06B)           
  7BF3  3c             INC A                 
  7BF4  6f             LD L,A                
  7BF5  e5             PUSH HL               
  7BF6  cd5423         CALL 2354             
  7BF9  d7             RST 10                
  7BFA  cb47           BIT 0,A               
  7BFC  2006           JR NZ,7C04            
  7BFE  e1             POP HL                
  7BFF  cdad7b         CALL 7BAD             
  7C02  1804           JR 7C08               

L0B_7C04:      ; vient de 0B:7BFC
  7C04  e1             POP HL                
  7C05  cd907b         CALL 7B90             
L0B_7C08:      ; vient de 0B:7C02
  7C08  c1             POP BC                
  7C09  cd922a         CALL 2A92             
  7C0C  c9             RET                   

  7C0D  ds 1011, FFh            ; remplissage

