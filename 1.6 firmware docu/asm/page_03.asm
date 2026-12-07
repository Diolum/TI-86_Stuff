; TI-86, ROM prototype 1.6 avec chargeur flash : page 03 (fichier 0C000 a 0FFFF)
; adresses CPU : 4000h à 7FFFh quand le port 5 vaut 03h
; code atteint par le parcours, code non atteint (marqué), et données typées : chaque octet de la page est classé

; table de pointeurs vers du code
  4000  dw 4297h        ; If : L03_4297
  4002  dw 4944h        ; Then : L03_4944
  4004  dw 431Ah        ; Else : L03_431A
  4006  dw 42C6h        ; While : L03_42C6
  4008  dw 42D3h        ; Repeat : L03_42D3
  400A  dw 42E0h        ; For : L03_42E0
  400C  dw 42FEh        ; End : L03_42FE
  400E  dw 431Eh        ; Return : L03_431E
  4010  dw 496Eh        ; Lbl : L03_496E
  4012  dw 497Bh        ; Goto : L03_497B
  4014  dw 4947h        ; Pause : L03_4947
  4016  dw 432Eh        ; Stop : L03_432E
  4018  dw 435Bh        ; IS> : L03_435B
  401A  dw 435Eh        ; DS< : L03_435E
  401C  dw 4724h        ; Input : L03_4724
  401E  dw 4820h        ; Prompt : L03_4820
  4020  dw 471Bh        ; InpSt : L03_471B
  4022  dw 4860h        ; Disp : L03_4860
  4024  dw 4A06h        ; DispG : L03_4A06
  4026  dw 4A0Fh        ; Outpt : L03_4A0F
  4028  dw 4967h        ; ClLCD : L03_4967
  402A  dw 43D7h        ; Eq►St : L03_43D7
  402C  dw 4451h        ; St►Eq : L03_4451
  402E  dw 4B73h        ; Fill : L03_4B73
  4030  dw 44C1h        ; Solver : L03_44C1
  4032  dw 45D5h        ; OneVar : L03_45D5
  4034  dw 44F1h        ; LinR : L03_44F1
  4036  dw 44F6h        ; ExpR : L03_44F6
  4038  dw 44FBh        ; LnR : L03_44FB
  403A  dw 4500h        ; PwrR : L03_4500
  403C  dw 44D2h        ; ShwSt : L03_44D2
  403E  dw 4652h        ; Hist : L03_4652
  4040  dw 469Bh        ; xyline : L03_469B
  4042  dw 46A2h        ; Scatter : L03_46A2
  4044  dw 46A9h        ; Sortx : L03_46A9
  4046  dw 46B0h        ; Sorty : L03_46B0
  4048  dw 46C4h        ; LU : L03_46C4
  404A  dw 4505h        ; P2Reg : L03_4505
  404C  dw 450Ah        ; P3Reg : L03_450A
  404E  dw 450Fh        ; P4Reg : L03_450F
  4050  dw 4BC4h        ; PxOn : L03_4BC4
  4052  dw 4BC8h        ; PxOff : L03_4BC8
  4054  dw 4BCCh        ; PxChg : L03_4BCC
  4056  dw 540Ch        ; Get : L03_540C
  4058  dw 4A5Fh        ; Send : L03_4A5F
  405A  dw 44DEh        ; SinR : L03_44DE
  405C  dw 44E5h        ; LgstR : L03_44E5
  405E  dw 44ECh        ; TwoVar : L03_44EC
  4060  dw 41B5h        ; GrStl : L03_41B5
  4062  dw 4BFDh        ; DrEqu : L03_4BFD
  4064  dw 4102h        ; LCust : L03_4102
  4066  dw 412Dh        ; Form : L03_412D
  4068  dw 4D32h        ; Select : L03_4D32
  406A  dw 4B30h        ; PlOn : L03_4B30
  406C  dw 4B50h        ; PlOff : L03_4B50
  406E  dw 4186h        ; ClrEnt : L03_4186
  4070  dw 410Bh        ; StReg : L03_410B
  4072  dw 4118h        ; IAsk : L03_4118
  4074  dw 4124h        ; IAuto : L03_4124
  4076  dw 41B0h        ; Text : L03_41B0
  4078  dw 41ACh        ; Horiz : L03_41AC
  407A  dw 4890h        ; DispT : L03_4890
  407C  dw 41B9h        ; ClTbl : L03_41B9
  407E  dw 4198h        ; DelVar : L03_4198
  4080  dw 468Dh        ; Box : L03_468D
  4082  dw 4694h        ; MBox : L03_4694
  4084  dw 4114h        ; ClrLsts : L03_4114
  4086  dw 40DDh        ; FldOff : L03_40DD
  4088  dw 40FAh        ; DirFld : L03_40FA
  408A  dw 40FEh        ; SlpFld : L03_40FE
  408C  dw 4CD4h        ; SetLEdit : L03_4CD4
  408E  dw 4DDDh        ; Plot1 : L03_4DDD
  4090  dw 4DD3h        ; Plot2 : L03_4DD3
  4092  dw 4DD8h        ; Plot3 : L03_4DD8
  4094  dw 40C1h        ; RK : L03_40C1
  4096  dw 40CFh        ; Euler : L03_40CF
  4098  dw 4AF8h        ; ZData : L03_4AF8
  409A  dw 40A2h        ; Asm : L03_40A2
  409C  dw 409Eh        ; AsmComp : L03_409E

L03_409E:      ; exécute la commande AsmComp
  409E  cdc032         CALL 32C0             
  40A1  c9             RET                   

L03_40A2:      ; exécute la commande Asm
  40A2  cdf642         CALL 42F6             
  40A5  cd3877         CALL 7738             
  40A8  c44a43         CALL NZ,434A          
  40AB  fdcb0fa6       RES 4,(IY+15)         
  40AF  fdcb1f96       RES 2,(IY+31)         
  40B3  cdcc32         CALL 32CC             
  40B6  fdcb0786       RES 0,(IY+7)          
  40BA  c9             RET                   

L03_40BB:      ; vient de 03:4108, 03:4111, 03:41A9
  40BB  cd4643         CALL 4346             
  40BE  c34852         JP 5248               

L03_40C1:      ; exécute la commande RK ; RK : méthode de Runge-Kutta pour les équations différentielles
  40C1  cd0a5b         CALL 5B0A             
  40C4  fdcb1a6e       BIT 5,(IY+26)         
  40C8  c8             RET Z                 
  40C9  fdcb1aae       RES 5,(IY+26)         
  40CD  1828           JR 40F7               

L03_40CF:      ; exécute la commande Euler ; Euler : méthode d'Euler pour les équations différentielles
  40CF  cd0a5b         CALL 5B0A             
  40D2  fdcb1a6e       BIT 5,(IY+26)         
  40D6  c0             RET NZ                
  40D7  fdcb1aee       SET 5,(IY+26)         
  40DB  181a           JR 40F7               

L03_40DD:      ; exécute la commande FldOff ; FldOff : aucun champ
  40DD  0604           LD B,04               
L03_40DF:      ; vient de 03:40FC, 03:4100
  40DF  c5             PUSH BC               
  40E0  cd0a5b         CALL 5B0A             
  40E3  c1             POP BC                
  40E4  fd7e1a         LD A,(IY+26)          
  40E7  4f             LD C,A                
  40E8  e607           AND 07                
  40EA  a0             AND B                 
  40EB  c0             RET NZ                
  40EC  79             LD A,C                
  40ED  e6f8           AND F8                
  40EF  b0             OR B                  
  40F0  fd771a         LD (IY+26),A          
  40F3  cd0201         CALL 0102             
  40F6  c8             RET Z                 
L03_40F7:      ; vient de 03:40CD, 03:40DB
  40F7  c3cc00         JP 00CC               

L03_40FA:      ; exécute la commande DirFld ; DirFld : champ de directions
  40FA  0602           LD B,02               
  40FC  18e1           JR 40DF               

L03_40FE:      ; exécute la commande SlpFld ; SlpFld : champ de pentes
  40FE  0601           LD B,01               
  4100  18dd           JR 40DF               

L03_4102:      ; exécute la commande LCust
  4102  cdf642         CALL 42F6             
  4105  cd043d         CALL 3D04             
  4108  c3bb40         JP 40BB               

L03_410B:      ; exécute la commande StReg
  410B  cdf642         CALL 42F6             
  410E  cdd232         CALL 32D2             
  4111  c3bb40         JP 40BB               

L03_4114:      ; exécute la commande ClrLsts
  4114  cd5036         CALL 3650             
  4117  c9             RET                   

L03_4118:      ; exécute la commande IAsk
  4118  cd0a5b         CALL 5B0A             
  411B  fdcb16c6       SET 0,(IY+22)         
L03_411F:      ; vient de 03:412B
  411F  fdcb16ce       SET 1,(IY+22)         
  4123  c9             RET                   

L03_4124:      ; exécute la commande IAuto
  4124  cd0a5b         CALL 5B0A             
  4127  fdcb1686       RES 0,(IY+22)         
  412B  18f2           JR 411F               

L03_412D:      ; exécute la commande Form
  412D  cdf642         CALL 42F6             
  4130  cd8377         CALL 7783             
  4133  fe2d           CP 2D                 
  4135  c2a40e         JP NZ,0EA4            
  4138  bf             CP A                  
  4139  cd2a46         CALL 462A             
  413C  cdd10f         CALL 0FD1             
  413F  fe0c           CP 0C                 
  4141  c2b00e         JP NZ,0EB0            
  4144  df             RST 18                
  4145  cd8377         CALL 7783             
  4148  cab40e         JP Z,0EB4             
  414B  cd1077         CALL 7710             
  414E  cd8377         CALL 7783             
  4151  2808           JR Z,415B             
  4153  cd6e5a         CALL 5A6E             
  4156  fe11           CP 11                 
  4158  c2a40e         JP NZ,0EA4            
L03_415B:      ; vient de 03:4151
  415B  cd4f22         CALL 224F             
  415E  210000         LD HL,0000            
  4161  cd131f         CALL 1F13             
  4164  cddf10         CALL 10DF             ; _OP4TOOP1
  4167  cd4f22         CALL 224F             
  416A  cd7823         CALL 2378             
  416D  d7             RST 10                
  416E  380b           JR C,417B             
  4170  e61e           AND 1E                
  4172  fe04           CP 04                 
  4174  2005           JR NZ,417B            
  4176  cdf321         CALL 21F3             
  4179  1803           JR 417E               

L03_417B:      ; vient de 03:416E, 03:4174
  417B  cdcf62         CALL 62CF             
L03_417E:      ; vient de 03:4179
  417E  cddb21         CALL 21DB             
  4181  cd9662         CALL 6296             
  4184  180f           JR 4195               

L03_4186:      ; exécute la commande ClrEnt
  4186  cd0a5b         CALL 5B0A             
  4189  212cce         LD HL,CE2C            
  418C  222ace         LD (CE2A),HL          
  418F  210000         LD HL,0000            
  4192  22acce         LD (CEAC),HL          
L03_4195:      ; vient de 03:4184
  4195  c34852         JP 5248               

L03_4198:      ; exécute la commande DelVar
  4198  cdf642         CALL 42F6             
  419B  cdbf76         CALL 76BF             
  419E  cde975         CALL 75E9             
  41A1  fe3c           CP 3C                 
  41A3  cd5977         CALL 7759             
  41A6  cde432         CALL 32E4             
  41A9  c3bb40         JP 40BB               

L03_41AC:      ; exécute la commande Horiz
  41AC  0620           LD B,20               
  41AE  1802           JR 41B2               

L03_41B0:      ; exécute la commande Text
  41B0  0621           LD B,21               
L03_41B2:      ; vient de 03:41AE, 03:41B7
  41B2  c3ac4b         JP 4BAC               

L03_41B5:      ; exécute la commande GrStl
  41B5  061f           LD B,1F               
  41B7  18f9           JR 41B2               

L03_41B9:      ; exécute la commande ClTbl
  41B9  cd0a5b         CALL 5B0A             
  41BC  2117c9         LD HL,C917            
  41BF  cdf016         CALL 16F0             
  41C2  fdcb16ce       SET 1,(IY+22)         
  41C6  210000         LD HL,0000            
  41C9  221ec9         LD (C91E),HL          
  41CC  c9             RET                   

L03_41CD:      ; vient de 03:560B, 03:567E, 03:5700, 03:5720
  41CD  110000         LD DE,0000            
L03_41D0:      ; vient de 03:4218
  41D0  d5             PUSH DE               
L03_41D1:      ; vient de 03:41F8
  41D1  cde276         CALL 76E2             
  41D4  e1             POP HL                
  41D5  d8             RET C                 
  41D6  feda           CP DA                 
  41D8  200f           JR NZ,41E9            
  41DA  7c             LD A,H                
  41DB  b5             OR L                  
  41DC  2016           JR NZ,41F4            
  41DE  3eda           LD A,DA               
L03_41E0:      ; vient de 03:41F1
  41E0  cd6e5a         CALL 5A6E             
  41E3  f5             PUSH AF               
  41E4  cd0a5b         CALL 5B0A             
  41E7  f1             POP AF                
  41E8  c9             RET                   

L03_41E9:      ; vient de 03:41D8
  41E9  fede           CP DE                 
  41EB  200d           JR NZ,41FA            
  41ED  7c             LD A,H                
  41EE  b5             OR L                  
  41EF  3ede           LD A,DE               
  41F1  28ed           JR Z,41E0             
  41F3  2b             DEC HL                
L03_41F4:      ; vient de 03:41DC, 03:41FF, 03:420B
  41F4  e5             PUSH HL               
  41F5  cd1d42         CALL 421D             
  41F8  18d7           JR 41D1               

L03_41FA:      ; vient de 03:41EB
  41FA  fedd           CP DD                 
  41FC  2003           JR NZ,4201            
L03_41FE:      ; vient de 03:4203, 03:4207, 03:421B
  41FE  23             INC HL                
  41FF  18f3           JR 41F4               

L03_4201:      ; vient de 03:41FC
  4201  fedb           CP DB                 
  4203  28f9           JR Z,41FE             
  4205  fedc           CP DC                 
  4207  28f5           JR Z,41FE             
  4209  fed8           CP D8                 
  420B  20e7           JR NZ,41F4            
  420D  e5             PUSH HL               
  420E  cd1d42         CALL 421D             
  4211  cde276         CALL 76E2             
  4214  d1             POP DE                
  4215  d8             RET C                 
  4216  fed9           CP D9                 
  4218  20b6           JR NZ,41D0            
  421A  eb             EX DE,HL              
  421B  18e1           JR 41FE               

L03_421D:      ; fonction 00h de la page 03h : avance jusqu'à la fin de l'instruction en sautant les données écrites en clair ; 11 références
  421D  cd8377         CALL 7783             
  4220  cd6e5a         CALL 5A6E             
  4223  c8             RET Z                 
  4224  fe44           CP 44                 
  4226  2819           JR Z,4241             
  4228  fee0           CP E0                 
  422A  2815           JR Z,4241             
  422C  fe2d           CP 2D                 
  422E  2811           JR Z,4241             
  4230  feff           CP FF                 
  4232  280d           JR Z,4241             
  4234  fee1           CP E1                 
  4236  2012           JR NZ,424A            
  4238  cde218         CALL 18E2             ; _inc_ptr_bde
  423B  cde218         CALL 18E2             ; _inc_ptr_bde
  423E  cd6e5a         CALL 5A6E             
L03_4241:      ; vient de 03:4226, 03:422A, 03:422E, 03:4232, 03:4246
  4241  cdbf76         CALL 76BF             
  4244  d8             RET C                 
  4245  b7             OR A                  
  4246  20f9           JR NZ,4241            
  4248  18d3           JR 421D               

L03_424A:      ; vient de 03:4236
  424A  2e01           LD L,01               
  424C  fe8e           CP 8E                 
  424E  2016           JR NZ,4266            
  4250  cd8377         CALL 7783             
  4253  2e00           LD L,00               
  4255  fe32           CP 32                 
  4257  2808           JR Z,4261             
  4259  fe29           CP 29                 
  425B  2018           JR NZ,4275            
  425D  cdbf76         CALL 76BF             
  4260  c9             RET                   

L03_4261:      ; vient de 03:4257
  4261  cdc91b         CALL 1BC9             
  4264  18b7           JR 421D               

L03_4266:      ; vient de 03:424E
  4266  fe32           CP 32                 
  4268  281d           JR Z,4287             
  426A  fe33           CP 33                 
  426C  38af           JR C,421D             
  426E  fe3b           CP 3B                 
  4270  300f           JR NC,4281            
  4272  d632           SUB 32                
  4274  6f             LD L,A                
L03_4275:      ; vient de 03:425B, 03:4291
  4275  2600           LD H,00               
  4277  eb             EX DE,HL              
  4278  78             LD A,B                
  4279  19             ADD HL,DE             
  427A  ce00           ADC A,00              
  427C  cd2743         CALL 4327             
  427F  189c           JR 421D               

L03_4281:      ; vient de 03:4270
  4281  fe3d           CP 3D                 
  4283  2802           JR Z,4287             
  4285  3096           JR NC,421D            
L03_4287:      ; vient de 03:4268, 03:4283
  4287  f5             PUSH AF               
  4288  cdbf76         CALL 76BF             
  428B  3808           JR C,4295             
  428D  6f             LD L,A                
  428E  f1             POP AF                
  428F  fe3d           CP 3D                 
  4291  20e2           JR NZ,4275            
  4293  1888           JR 421D               

L03_4295:      ; vient de 03:428B
  4295  e1             POP HL                
  4296  c9             RET                   

L03_4297:      ; exécute la commande If
  4297  cd7576         CALL 7675             
  429A  cab40e         JP Z,0EB4             
  429D  cd2076         CALL 7620             
  42A0  cdbc76         CALL 76BC             
  42A3  daa40e         JP C,0EA4             
  42A6  cde276         CALL 76E2             
  42A9  daa40e         JP C,0EA4             
  42AC  fed9           CP D9                 
  42AE  200a           JR NZ,42BA            
  42B0  cd6e5a         CALL 5A6E             
  42B3  cd0a5b         CALL 5B0A             
  42B6  e1             POP HL                
  42B7  c3f856         JP 56F8               

L03_42BA:      ; vient de 03:42AE
  42BA  cd4f22         CALL 224F             
  42BD  cdd053         CALL 53D0             
  42C0  c2b00e         JP NZ,0EB0            
  42C3  c3ce43         JP 43CE               

L03_42C6:      ; exécute la commande While
  42C6  cd7576         CALL 7675             
  42C9  cab40e         JP Z,0EB4             
  42CC  cd2076         CALL 7620             
  42CF  e1             POP HL                
  42D0  c30356         JP 5603               

L03_42D3:      ; exécute la commande Repeat
  42D3  cd7576         CALL 7675             
  42D6  cab40e         JP Z,0EB4             
  42D9  cd2076         CALL 7620             
  42DC  e1             POP HL                
  42DD  c33c56         JP 563C               

L03_42E0:      ; exécute la commande For
  42E0  0619           LD B,19               
  42E2  0e01           LD C,01               
  42E4  cd4421         CALL 2144             
  42E7  cdf642         CALL 42F6             
  42EA  cd7a21         CALL 217A             
  42ED  cd3877         CALL 7738             
  42F0  cdf375         CALL 75F3             
  42F3  c3e04b         JP 4BE0               

L03_42F6:      ; 18 références
  42F6  cdbc76         CALL 76BC             
  42F9  fe10           CP 10                 
  42FB  205b           JR NZ,4358            
  42FD  c9             RET                   

L03_42FE:      ; exécute la commande End
  42FE  3e01           LD A,01               
L03_4300:      ; vient de 03:431C
  4300  329fc0         LD (C09F),A           ; _OP3
  4303  cd0a5b         CALL 5B0A             
  4306  cd8f21         CALL 218F             
  4309  cd7121         CALL 2171             
  430C  e1             POP HL                
  430D  c5             PUSH BC               
  430E  cd8e77         CALL 778E             
  4311  2845           JR Z,4358             
  4313  cd7121         CALL 2171             
  4316  3a9fc0         LD A,(C09F)           ; _OP3
  4319  c9             RET                   

L03_431A:      ; exécute la commande Else
  431A  3e02           LD A,02               
  431C  18e2           JR 4300               

L03_431E:      ; exécute la commande Return ; vient de 03:432E
  431E  cd0a5b         CALL 5B0A             
  4321  3a1ece         LD A,(CE1E)           
  4324  2a1fce         LD HL,(CE1F)          
L03_4327:      ; range A et HL, trois octets, en CE1Bh ; 17 références
  4327  321bce         LD (CE1B),A           
  432A  221cce         LD (CE1C),HL          
  432D  c9             RET                   

L03_432E:      ; exécute la commande Stop
  432E  cd1e43         CALL 431E             
  4331  2a8bd2         LD HL,(D28B)          
  4334  110a00         LD DE,000A            
  4337  19             ADD HL,DE             
  4338  228dd2         LD (D28D),HL          
  433B  2a8fd2         LD HL,(D28F)          
  433E  11f5ff         LD DE,FFF5            
  4341  19             ADD HL,DE             
  4342  2291d2         LD (D291),HL          
  4345  c9             RET                   

L03_4346:      ; attend la fin de l'instruction, éventuellement après une parenthèse fermante ; sinon SYNTAX ; 9 références
  4346  cd8377         CALL 7783             
  4349  c8             RET Z                 
L03_434A:      ; vient de 03:40A8, 03:4431, 03:44B3
  434A  cd6e5a         CALL 5A6E             
L03_434D:      ; vient de 00:3CF8, 03:5388
  434D  fe11           CP 11                 
  434F  2007           JR NZ,4358            
  4351  cd8377         CALL 7783             
  4354  c8             RET Z                 
  4355  cd6e5a         CALL 5A6E             
L03_4358:      ; vient de 03:42FB, 03:4311, 03:434F, 03:438E, 03:4393
  4358  c3a40e         JP 0EA4               

L03_435B:      ; exécute la commande IS>
  435B  af             XOR A                 
  435C  1802           JR 4360               

L03_435E:      ; exécute la commande DS<
  435E  3e01           LD A,01               
L03_4360:      ; vient de 03:435C
  4360  f5             PUSH AF               
  4361  cdf642         CALL 42F6             
  4364  cd3877         CALL 7738             
  4367  cd6e5a         CALL 5A6E             
  436A  cdf375         CALL 75F3             
  436D  d7             RST 10                
  436E  dac00e         JP C,0EC0             
  4371  e61f           AND 1F                
  4373  c2b00e         JP NZ,0EB0            
  4376  78             LD A,B                
  4377  3220c8         LD (C820),A           
  437A  ed5321c8       LD (C821),DE          
  437E  cd0e11         CALL 110E             ; _OP1TOOP6
  4381  cd2878         CALL 7828             
  4384  b7             OR A                  
  4385  cd0776         CALL 7607             
  4388  cd4643         CALL 4346             
  438B  cdbc76         CALL 76BC             
  438E  38c8           JR C,4358             
  4390  cde276         CALL 76E2             
  4393  38c3           JR C,4358             
  4395  cd4f22         CALL 224F             
  4398  cd3622         CALL 2236             
  439B  cdd053         CALL 53D0             
  439E  c2b00e         JP NZ,0EB0            
  43A1  cd0e11         CALL 110E             ; _OP1TOOP6
  43A4  cd5555         CALL 5555             
  43A7  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
  43AA  f1             POP AF                
  43AB  f5             PUSH AF               
  43AC  b7             OR A                  
  43AD  2805           JR Z,43B4             
  43AF  cdb639         CALL 39B6             ; _MINUS1
  43B2  1803           JR 43B7               

L03_43B4:      ; vient de 03:43AD
  43B4  cd6417         CALL 1764             
L03_43B7:      ; vient de 03:43B2
  43B7  cf             RST 08                
  43B8  cddb21         CALL 21DB             
  43BB  cd4a22         CALL 224A             
  43BE  cdcf62         CALL 62CF             
  43C1  cdd210         CALL 10D2             ; _OP6TOOP2
  43C4  f1             POP AF                
  43C5  b7             OR A                  
  43C6  f5             PUSH AF               
  43C7  ccb636         CALL Z,36B6           
  43CA  f1             POP AF                
  43CB  c4bc36         CALL NZ,36BC          
L03_43CE:      ; vient de 03:42C3
  43CE  cd6014         CALL 1460             
  43D1  cc1d42         CALL Z,421D           
  43D4  c3384c         JP 4C38               

L03_43D7:      ; exécute la commande Eq►St
  43D7  cdf642         CALL 42F6             
  43DA  cde675         CALL 75E6             
  43DD  fe32           CP 32                 
  43DF  daa40e         JP C,0EA4             
  43E2  fe3c           CP 3C                 
  43E4  2803           JR Z,43E9             
  43E6  d2a40e         JP NC,0EA4            
L03_43E9:      ; vient de 03:43E4
  43E9  f5             PUSH AF               
  43EA  cd5f77         CALL 775F             
  43ED  cd6e5a         CALL 5A6E             
  43F0  cdf375         CALL 75F3             
  43F3  f1             POP AF                
  43F4  200b           JR NZ,4401            
  43F6  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  43F9  fe41           CP 41                 
  43FB  2804           JR Z,4401             
  43FD  fe52           CP 52                 
  43FF  204d           JR NZ,444E            
L03_4401:      ; vient de 03:43F4, 03:43FB
  4401  d7             RST 10                
  4402  dac00e         JP C,0EC0             
  4405  e61f           AND 1F                
  4407  cd4c17         CALL 174C             
  440A  2042           JR NZ,444E            
  440C  eb             EX DE,HL              
  440D  78             LD A,B                
  440E  cd1c37         CALL 371C             
  4411  cd943d         CALL 3D94             
  4414  eb             EX DE,HL              
  4415  e5             PUSH HL               
  4416  cd741f         CALL 1F74             
  4419  eb             EX DE,HL              
  441A  78             LD A,B                
  441B  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  441E  cd5e3d         CALL 3D5E             
  4421  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  4424  e1             POP HL                
  4425  af             XOR A                 
  4426  23             INC HL                
  4427  23             INC HL                
  4428  cd3638         CALL 3836             
  442B  cd4022         CALL 2240             
  442E  cd3877         CALL 7738             
  4431  c44a43         CALL NZ,434A          
  4434  cd9c77         CALL 779C             
  4437  cf             RST 08                
  4438  cddb21         CALL 21DB             
  443B  cdfc32         CALL 32FC             
  443E  c9             RET                   

L03_443F:      ; vient de 00:3848, 03:50A8, 03:522F
  443F  010200         LD BC,0002            
L03_4442:      ; vient de 00:34AC, 03:5112, 03:527B, 03:528B
  4442  fdcb068e       RES 1,(IY+6)          
  4446  cde771         CALL 71E7             
  4449  fdcb064e       BIT 1,(IY+6)          
  444D  c8             RET Z                 
L03_444E:      ; lève l'erreur 10 « DATA TYPE » ; vient de 03:43FF, 03:440A, 03:4475, 03:447F
  444E  c3b00e         JP 0EB0               

L03_4451:      ; exécute la commande St►Eq
  4451  cdf642         CALL 42F6             
  4454  cde675         CALL 75E6             
  4457  fe32           CP 32                 
  4459  daa40e         JP C,0EA4             
  445C  fe3c           CP 3C                 
  445E  2803           JR Z,4463             
  4460  d2a40e         JP NC,0EA4            
L03_4463:      ; vient de 03:445E
  4463  f5             PUSH AF               
  4464  cd5f77         CALL 775F             
  4467  cd6e5a         CALL 5A6E             
  446A  cdf375         CALL 75F3             
  446D  f1             POP AF                
  446E  2007           JR NZ,4477            
  4470  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  4473  fe41           CP 41                 
  4475  20d7           JR NZ,444E            
L03_4477:      ; vient de 03:446E
  4477  d7             RST 10                
  4478  dac00e         JP C,0EC0             
  447B  e61f           AND 1F                
  447D  fe0c           CP 0C                 
  447F  20cd           JR NZ,444E            
  4481  eb             EX DE,HL              
  4482  78             LD A,B                
  4483  cd1c37         CALL 371C             
  4486  cd943d         CALL 3D94             
  4489  eb             EX DE,HL              
  448A  e5             PUSH HL               
  448B  cd601f         CALL 1F60             
  448E  eb             EX DE,HL              
  448F  78             LD A,B                
  4490  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  4493  cd5e3d         CALL 3D5E             
  4496  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  4499  e1             POP HL                
  449A  af             XOR A                 
  449B  23             INC HL                
  449C  23             INC HL                
  449D  cd3638         CALL 3836             
  44A0  cd4022         CALL 2240             
  44A3  cde675         CALL 75E6             
  44A6  fe32           CP 32                 
  44A8  daa40e         JP C,0EA4             
  44AB  fe3c           CP 3C                 
  44AD  d2a40e         JP NC,0EA4            
  44B0  cd5f77         CALL 775F             
  44B3  c44a43         CALL NZ,434A          
  44B6  d7             RST 10                
  44B7  d44d66         CALL NC,664D          
  44BA  cdd621         CALL 21D6             
  44BD  cd0233         CALL 3302             
  44C0  c9             RET                   

L03_44C1:      ; exécute la commande Solver
  44C1  0604           LD B,04               
  44C3  0e01           LD C,01               
  44C5  cd4421         CALL 2144             
  44C8  cdf642         CALL 42F6             
  44CB  cd7a21         CALL 217A             
  44CE  e1             POP HL                
  44CF  c32469         JP 6924               

L03_44D2:      ; exécute la commande ShwSt
  44D2  cd0a5b         CALL 5B0A             
  44D5  cd0833         CALL 3308             
  44D8  dac00e         JP C,0EC0             
  44DB  c34852         JP 5248               

L03_44DE:      ; exécute la commande SinR
  44DE  11b751         LD DE,51B7            
  44E1  3e0c           LD A,0C               
  44E3  182e           JR 4513               

L03_44E5:      ; exécute la commande LgstR
  44E5  11bb51         LD DE,51BB            
  44E8  3e0b           LD A,0B               
  44EA  1826           JR 4512               

L03_44EC:      ; exécute la commande TwoVar
  44EC  11bf51         LD DE,51BF            
  44EF  1821           JR 4512               

L03_44F1:      ; exécute la commande LinR
  44F1  11d051         LD DE,51D0            
  44F4  181c           JR 4512               

L03_44F6:      ; exécute la commande ExpR
  44F6  11db51         LD DE,51DB            
  44F9  1817           JR 4512               

L03_44FB:      ; exécute la commande LnR
  44FB  11df51         LD DE,51DF            
  44FE  1812           JR 4512               

L03_4500:      ; exécute la commande PwrR
  4500  11e351         LD DE,51E3            
  4503  180d           JR 4512               

L03_4505:      ; exécute la commande P2Reg
  4505  11e751         LD DE,51E7            
  4508  1808           JR 4512               

L03_450A:      ; exécute la commande P3Reg
  450A  11eb51         LD DE,51EB            
  450D  1803           JR 4512               

L03_450F:      ; exécute la commande P4Reg
  450F  11ef51         LD DE,51EF            
L03_4512:      ; 8 références
  4512  af             XOR A                 
L03_4513:      ; vient de 03:44E3
  4513  d5             PUSH DE               
  4514  f5             PUSH AF               
  4515  cdc175         CALL 75C1             
  4518  cd8377         CALL 7783             
  451B  e1             POP HL                
  451C  7c             LD A,H                
  451D  2005           JR NZ,4524            
  451F  cdfe45         CALL 45FE             
  4522  184b           JR 456F               

L03_4524:      ; vient de 03:451D, 03:45DC
  4524  f5             PUSH AF               
  4525  cd7145         CALL 4571             
  4528  e1             POP HL                
  4529  fe01           CP 01                 
  452B  2821           JR Z,454E             
  452D  fe02           CP 02                 
  452F  203e           JR NZ,456F            
  4531  326fc5         LD (C56F),A           
  4534  7c             LD A,H                
  4535  fe0b           CP 0B                 
  4537  3833           JR C,456C             
  4539  cdd10f         CALL 0FD1             
  453C  fe0a           CP 0A                 
  453E  202c           JR NZ,456C            
  4540  e5             PUSH HL               
  4541  cd4a23         CALL 234A             
  4544  3a9fc0         LD A,(C09F)           ; _OP3
  4547  e61f           AND 1F                
  4549  e1             POP HL                
  454A  2020           JR NZ,456C            
  454C  1814           JR 4562               

L03_454E:      ; vient de 03:452B
  454E  cdd10f         CALL 0FD1             
  4551  fe0a           CP 0A                 
L03_4553:
  4553  280d           JR Z,4562             
  4555  b7             OR A                  
  4556  3e01           LD A,01               
  4558  2015           JR NZ,456F            
  455A  e5             PUSH HL               
  455B  df             RST 18                
  455C  f1             POP AF                
  455D  cdfe45         CALL 45FE             
  4560  180a           JR 456C               

L03_4562:      ; vient de 03:454C, 03:4553
  4562  7c             LD A,H                
  4563  cdfe45         CALL 45FE             
  4566  cd4f22         CALL 224F             
  4569  cd1e11         CALL 111E             ; _OP2TOOP1
L03_456C:      ; vient de 03:4537, 03:453E, 03:454A, 03:4560
  456C  3a6fc5         LD A,(C56F)           
L03_456F:      ; vient de 03:4522, 03:452F, 03:4558, 03:45F0
  456F  e1             POP HL                
  4570  e9             JP (HL)               

L03_4571:      ; vient de 03:4525
  4571  cd8377         CALL 7783             
  4574  fe10           CP 10                 
  4576  f5             PUSH AF               
  4577  2003           JR NZ,457C            
  4579  cd6e5a         CALL 5A6E             
L03_457C:      ; vient de 03:4577
  457C  af             XOR A                 
  457D  326fc5         LD (C56F),A           
L03_4580:      ; vient de 03:45C5
  4580  cd8377         CALL 7783             
  4583  2845           JR Z,45CA             
  4585  fe3b           CP 3B                 
  4587  280a           JR Z,4593             
L03_4589:      ; vient de 03:45AC
  4589  f1             POP AF                
  458A  f5             PUSH AF               
  458B  cd2a46         CALL 462A             
  458E  3a6fc5         LD A,(C56F)           
  4591  1827           JR 45BA               

L03_4593:      ; vient de 03:4587
  4593  cdb07b         CALL 7BB0             
  4596  f5             PUSH AF               
  4597  e5             PUSH HL               
  4598  cdbf76         CALL 76BF             
  459B  cd5f77         CALL 775F             
  459E  cd8377         CALL 7783             
  45A1  d1             POP DE                
  45A2  c1             POP BC                
  45A3  2809           JR Z,45AE             
  45A5  fe11           CP 11                 
  45A7  2805           JR Z,45AE             
  45A9  cd6e5a         CALL 5A6E             
  45AC  18db           JR 4589               

L03_45AE:      ; vient de 03:45A3, 03:45A7
  45AE  cd2549         CALL 4925             
  45B1  3e0a           LD A,0A               
  45B3  3289c0         LD (C089),A           ; _OP1
  45B6  3a6fc5         LD A,(C56F)           
  45B9  3c             INC A                 
L03_45BA:      ; vient de 03:4591
  45BA  fe06           CP 06                 
  45BC  cab40e         JP Z,0EB4             
  45BF  326fc5         LD (C56F),A           
  45C2  cd4f22         CALL 224F             
  45C5  18b9           JR 4580               

  45C7  f1             POP AF                
  45C8  1804           JR 45CE               

L03_45CA:      ; vient de 03:4583
  45CA  f1             POP AF                
  45CB  cddb21         CALL 21DB             
L03_45CE:      ; vient de 03:45C8
  45CE  cd0a5b         CALL 5B0A             
  45D1  3a6fc5         LD A,(C56F)           
  45D4  c9             RET                   

L03_45D5:      ; exécute la commande OneVar
  45D5  11af51         LD DE,51AF            
  45D8  d5             PUSH DE               
  45D9  cd8377         CALL 7783             
  45DC  c22445         JP NZ,4524            
  45DF  cdc03b         CALL 3BC0             
  45E2  cdf345         CALL 45F3             
  45E5  cd4f22         CALL 224F             
  45E8  cdb43b         CALL 3BB4             
  45EB  cdf345         CALL 45F3             
  45EE  3e02           LD A,02               
  45F0  c36f45         JP 456F               

L03_45F3:      ; vient de 03:45E2, 03:45EB, 03:4605, 03:460E, 03:461C
  45F3  cdec16         CALL 16EC             
  45F6  e61f           AND 1F                
  45F8  fe04           CP 04                 
  45FA  c8             RET Z                 
  45FB  c3b00e         JP 0EB0               

L03_45FE:      ; vient de 03:451F, 03:455D, 03:4563
  45FE  cf             RST 08                
  45FF  fe0c           CP 0C                 
  4601  f5             PUSH AF               
  4602  cdc03b         CALL 3BC0             
  4605  cdf345         CALL 45F3             
  4608  cd4f22         CALL 224F             
  460B  cdae3b         CALL 3BAE             
  460E  cdf345         CALL 45F3             
  4611  0602           LD B,02               
  4613  f1             POP AF                
  4614  280b           JR Z,4621             
  4616  cd4f22         CALL 224F             
  4619  cdb43b         CALL 3BB4             
  461C  cdf345         CALL 45F3             
  461F  0603           LD B,03               
L03_4621:      ; vient de 03:4614
  4621  3a6fc5         LD A,(C56F)           
  4624  80             ADD A,B               
  4625  326fc5         LD (C56F),A           
  4628  78             LD A,B                
  4629  c9             RET                   

L03_462A:      ; vient de 03:4139, 03:458B
  462A  2a93d2         LD HL,(D293)          
  462D  e5             PUSH HL               
  462E  f5             PUSH AF               
  462F  cdfe75         CALL 75FE             
  4632  cd2549         CALL 4925             
  4635  cd4f22         CALL 224F             
  4638  cdd053         CALL 53D0             
  463B  cdd121         CALL 21D1             
  463E  df             RST 18                
  463F  cde910         CALL 10E9             ; _OP3TOOP1
  4642  d7             RST 10                
  4643  cbfe           SET 7,(HL)            
  4645  cdb621         CALL 21B6             
  4648  3a6fc5         LD A,(C56F)           
  464B  3c             INC A                 
  464C  326fc5         LD (C56F),A           
  464F  f1             POP AF                
  4650  e1             POP HL                
  4651  c9             RET                   

L03_4652:      ; exécute la commande Hist
  4652  060c           LD B,0C               
  4654  113951         LD DE,5139            
L03_4657:      ; 6 références
  4657  d5             PUSH DE               
  4658  c5             PUSH BC               
  4659  cdc175         CALL 75C1             
  465C  cd8377         CALL 7783             
  465F  c1             POP BC                
  4660  d1             POP DE                
  4661  c2ac4b         JP NZ,4BAC            
  4664  d5             PUSH DE               
  4665  c5             PUSH BC               
  4666  cdc03b         CALL 3BC0             
  4669  cd4f22         CALL 224F             
  466C  f1             POP AF                
  466D  fe25           CP 25                 
  466F  2815           JR Z,4686             
  4671  fe24           CP 24                 
  4673  2811           JR Z,4686             
  4675  fe0c           CP 0C                 
  4677  280d           JR Z,4686             
  4679  fe0f           CP 0F                 
  467B  3804           JR C,4681             
  467D  fe19           CP 19                 
  467F  3005           JR NC,4686            
L03_4681:      ; vient de 03:467B
  4681  cdae3b         CALL 3BAE             
  4684  1803           JR 4689               

L03_4686:      ; vient de 03:466F, 03:4673, 03:4677, 03:467F
  4686  cdb43b         CALL 3BB4             
L03_4689:      ; vient de 03:4684
  4689  3e02           LD A,02               
  468B  e1             POP HL                
  468C  e9             JP (HL)               

L03_468D:      ; exécute la commande Box
  468D  0624           LD B,24               
  468F  115f51         LD DE,515F            
  4692  18c3           JR 4657               

L03_4694:      ; exécute la commande MBox
  4694  0625           LD B,25               
  4696  116c51         LD DE,516C            
  4699  18bc           JR 4657               

L03_469B:      ; exécute la commande xyline
  469B  060d           LD B,0D               
  469D  114551         LD DE,5145            
  46A0  18b5           JR 4657               

L03_46A2:      ; exécute la commande Scatter
  46A2  060e           LD B,0E               
  46A4  115251         LD DE,5152            
  46A7  18ae           JR 4657               

L03_46A9:      ; exécute la commande Sortx
  46A9  111052         LD DE,5210            
  46AC  0617           LD B,17               
  46AE  1805           JR 46B5               

L03_46B0:      ; exécute la commande Sorty
  46B0  111452         LD DE,5214            
  46B3  0618           LD B,18               
L03_46B5:      ; vient de 03:46AE
  46B5  c5             PUSH BC               
  46B6  d5             PUSH DE               
  46B7  cd8377         CALL 7783             
  46BA  d1             POP DE                
  46BB  c1             POP BC                
  46BC  2099           JR NZ,4657            
  46BE  2121ce         LD HL,CE21            
  46C1  34             INC (HL)              
  46C2  1893           JR 4657               

L03_46C4:      ; exécute la commande LU
  46C4  cdf642         CALL 42F6             
  46C7  cd2878         CALL 7828             
  46CA  cd0476         CALL 7604             
  46CD  cd4f22         CALL 224F             
  46D0  cdd053         CALL 53D0             
  46D3  cdd121         CALL 21D1             
  46D6  df             RST 18                
  46D7  cde910         CALL 10E9             ; _OP3TOOP1
  46DA  d7             RST 10                
  46DB  cbfe           SET 7,(HL)            
  46DD  0603           LD B,03               
L03_46DF:      ; vient de 03:46EE
  46DF  c5             PUSH BC               
  46E0  cdbc76         CALL 76BC             
  46E3  cdf375         CALL 75F3             
  46E6  cd3877         CALL 7738             
  46E9  cd9c77         CALL 779C             
  46EC  df             RST 18                
  46ED  c1             POP BC                
  46EE  10ef           DJNZ 46DF             
  46F0  cd4643         CALL 4346             
  46F3  cddb21         CALL 21DB             
  46F6  3efe           LD A,FE               
  46F8  210400         LD HL,0004            
  46FB  cdda6b         CALL 6BDA             
  46FE  c34852         JP 5248               

L03_4701:      ; vient de 03:472D
  4701  f1             POP AF                
  4702  cd0e33         CALL 330E             ; _PDspGrph
L03_4705:      ; vient de 03:4C25
  4705  fdcb1bb6       RES 6,(IY+27)         
  4709  21aece         LD HL,CEAE            
  470C  34             INC (HL)              
  470D  2aaece         LD HL,(CEAE)          
  4710  2256c5         LD (C556),HL          
  4713  3e04           LD A,04               
  4715  cd1433         CALL 3314             
  4718  c3024e         JP 4E02               

L03_471B:      ; exécute la commande InpSt
  471B  cd8377         CALL 7783             
  471E  cab40e         JP Z,0EB4             
  4721  af             XOR A                 
  4722  1801           JR 4725               

L03_4724:      ; exécute la commande Input
  4724  37             SCF                   
L03_4725:      ; vient de 03:4722
  4725  f5             PUSH AF               
  4726  af             XOR A                 
  4727  3289c0         LD (C089),A           ; _OP1
  472A  cd8377         CALL 7783             
  472D  28d2           JR Z,4701             
  472F  fe10           CP 10                 
  4731  f5             PUSH AF               
  4732  2003           JR NZ,4737            
  4734  cd6e5a         CALL 5A6E             
L03_4737:      ; vient de 03:4732
  4737  cd2c78         CALL 782C             
  473A  3822           JR C,475E             
  473C  cd0776         CALL 7607             
  473F  cdc753         CALL 53C7             
  4742  fe0c           CP 0C                 
  4744  c2b00e         JP NZ,0EB0            
  4747  cd0e11         CALL 110E             ; _OP1TOOP6
  474A  21fb53         LD HL,53FB            
  474D  cde053         CALL 53E0             
  4750  200f           JR NZ,4761            
  4752  e1             POP HL                
  4753  f1             POP AF                
  4754  3004           JR NC,475A            
  4756  e5             PUSH HL               
  4757  c31154         JP 5411               

L03_475A:      ; vient de 03:4754
  475A  f5             PUSH AF               
  475B  e5             PUSH HL               
  475C  1803           JR 4761               

L03_475E:      ; vient de 03:473A
  475E  cd0e11         CALL 110E             ; _OP1TOOP6
L03_4761:      ; vient de 03:4750, 03:475C
  4761  cdaf47         CALL 47AF             
  4764  cd8377         CALL 7783             
  4767  2813           JR Z,477C             
  4769  cd6e5a         CALL 5A6E             
  476C  fe11           CP 11                 
  476E  c2a40e         JP NZ,0EA4            
  4771  f1             POP AF                
  4772  f5             PUSH AF               
  4773  c2a40e         JP NZ,0EA4            
  4776  cd8377         CALL 7783             
  4779  c2a40e         JP NZ,0EA4            
L03_477C:      ; vient de 03:4767
  477C  f1             POP AF                
  477D  cdda10         CALL 10DA             ; _OP6TOOP1
  4780  3a89c0         LD A,(C089)           ; _OP1
  4783  b7             OR A                  
  4784  2805           JR Z,478B             
  4786  cd2d7e         CALL 7E2D             
  4789  1803           JR 478E               

L03_478B:      ; vient de 03:4784
  478B  cd267e         CALL 7E26             
L03_478E:      ; vient de 03:4789
  478E  f1             POP AF                
  478F  3006           JR NC,4797            
  4791  cdef47         CALL 47EF             
  4794  c34852         JP 5248               

L03_4797:      ; vient de 03:478F
  4797  2a95d2         LD HL,(D295)          
  479A  e5             PUSH HL               
  479B  2a93d2         LD HL,(D293)          
  479E  2295d2         LD (D295),HL          
  47A1  cd807e         CALL 7E80             
  47A4  e1             POP HL                
  47A5  fdcb07c6       SET 0,(IY+7)          
  47A9  cd0948         CALL 4809             
  47AC  c34852         JP 5248               

L03_47AF:      ; vient de 03:4761, 03:4832
  47AF  cdbc76         CALL 76BC             
  47B2  f5             PUSH AF               
  47B3  d5             PUSH DE               
  47B4  fe3d           CP 3D                 
  47B6  f5             PUSH AF               
  47B7  cc5f77         CALL Z,775F           
  47BA  f1             POP AF                
  47BB  c43b77         CALL NZ,773B          
  47BE  d5             PUSH DE               
  47BF  cd1611         CALL 1116             ; _OP1TOOP5
  47C2  e1             POP HL                
  47C3  c1             POP BC                
  47C4  b7             OR A                  
  47C5  ed42           SBC HL,BC             
  47C7  23             INC HL                
  47C8  23             INC HL                
  47C9  cd2076         CALL 7620             
  47CC  cd4f22         CALL 224F             
  47CF  d7             RST 10                
  47D0  3a0fce         LD A,(CE0F)           
  47D3  c605           ADD A,05              
  47D5  6f             LD L,A                
  47D6  2600           LD H,00               
  47D8  78             LD A,B                
  47D9  19             ADD HL,DE             
  47DA  ce00           ADC A,00              
  47DC  113dfd         LD DE,FD3D            
  47DF  cd523d         CALL 3D52             
  47E2  cde410         CALL 10E4             ; _OP5TOOP1
  47E5  f1             POP AF                
  47E6  fe3d           CP 3D                 
  47E8  c8             RET Z                 
  47E9  d7             RST 10                
  47EA  d44d66         CALL NC,664D          
  47ED  af             XOR A                 
  47EE  c9             RET                   

L03_47EF:      ; vient de 03:4791, 03:484C
  47EF  2a95d2         LD HL,(D295)          
  47F2  e5             PUSH HL               
  47F3  2a93d2         LD HL,(D293)          
  47F6  2295d2         LD (D295),HL          
  47F9  cdf159         CALL 59F1             
  47FC  cd867e         CALL 7E86             
  47FF  cd0e11         CALL 110E             ; _OP1TOOP6
  4802  cdb559         CALL 59B5             
  4805  cdda10         CALL 10DA             ; _OP6TOOP1
  4808  e1             POP HL                
L03_4809:      ; vient de 03:47A9
  4809  2295d2         LD (D295),HL          
  480C  cd2117         CALL 1721             
  480F  cd1a17         CALL 171A             
  4812  cdd121         CALL 21D1             
  4815  df             RST 18                
  4816  cde910         CALL 10E9             ; _OP3TOOP1
  4819  cd1458         CALL 5814             
  481C  cd787e         CALL 7E78             
  481F  c9             RET                   

L03_4820:      ; exécute la commande Prompt
  4820  cd8377         CALL 7783             
  4823  cab40e         JP Z,0EB4             
  4826  2a93d2         LD HL,(D293)          
  4829  e5             PUSH HL               
  482A  fe10           CP 10                 
  482C  f5             PUSH AF               
  482D  2003           JR NZ,4832            
  482F  cd6e5a         CALL 5A6E             
L03_4832:      ; vient de 03:482D, 03:4859
  4832  cdaf47         CALL 47AF             
  4835  3289c0         LD (C089),A           ; _OP1
  4838  cd2549         CALL 4925             
  483B  3a89c0         LD A,(C089)           ; _OP1
  483E  b7             OR A                  
  483F  2005           JR NZ,4846            
  4841  cd577e         CALL 7E57             
  4844  1806           JR 484C               

L03_4846:      ; vient de 03:483F
  4846  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  4849  cd6c7e         CALL 7E6C             
L03_484C:      ; vient de 03:4844
  484C  cdef47         CALL 47EF             
  484F  f1             POP AF                
  4850  e1             POP HL                
  4851  e5             PUSH HL               
  4852  f5             PUSH AF               
  4853  2293d2         LD (D293),HL          
  4856  cd8377         CALL 7783             
  4859  20d7           JR NZ,4832            
  485B  e1             POP HL                
  485C  e1             POP HL                
  485D  c34852         JP 5248               

L03_4860:      ; exécute la commande Disp
  4860  cd8377         CALL 7783             
  4863  2006           JR NZ,486B            
  4865  cdbe7e         CALL 7EBE             
  4868  c34852         JP 5248               

L03_486B:      ; vient de 03:4863
  486B  2a93d2         LD HL,(D293)          
  486E  e5             PUSH HL               
  486F  f5             PUSH AF               
  4870  cd2878         CALL 7828             
L03_4873:      ; vient de 03:4889
  4873  cdfe75         CALL 75FE             
  4876  cd2549         CALL 4925             
  4879  cdd053         CALL 53D0             
  487C  cdd97e         CALL 7ED9             
  487F  f1             POP AF                
  4880  e1             POP HL                
  4881  e5             PUSH HL               
  4882  f5             PUSH AF               
  4883  2293d2         LD (D293),HL          
  4886  cd8377         CALL 7783             
  4889  20e8           JR NZ,4873            
  488B  e1             POP HL                
  488C  e1             POP HL                
  488D  c34852         JP 5248               

L03_4890:      ; exécute la commande DispT
  4890  cdc175         CALL 75C1             
  4893  cd6a7c         CALL 7C6A             
  4896  cd0a5b         CALL 5B0A             
  4899  2a0fc0         LD HL,(C00F)          ; _curRow
  489C  e5             PUSH HL               
  489D  211349         LD HL,4913            
  48A0  cd410f         CALL 0F41             
  48A3  cdf159         CALL 59F1             
  48A6  3e06           LD A,06               
  48A8  326fd0         LD (D06F),A           
  48AB  210000         LD HL,0000            
  48AE  22e1c8         LD (C8E1),HL          
  48B1  cd2633         CALL 3326             
  48B4  cd670f         CALL 0F67             
  48B7  d1             POP DE                
  48B8  cd4c7f         CALL 7F4C             
  48BB  d5             PUSH DE               
L03_48BC:      ; vient de 03:48D3, 03:48E1
  48BC  e1             POP HL                
  48BD  220fc0         LD (C00F),HL          ; _curRow
  48C0  e5             PUSH HL               
  48C1  af             XOR A                 
  48C2  3205c0         LD (C005),A           
  48C5  cd4e3e         CALL 3E4E             ; _getkey
  48C8  cdee00         CALL 00EE             
  48CB  2016           JR NZ,48E3            
  48CD  fe06           CP 06                 
  48CF  2812           JR Z,48E3             
  48D1  fe05           CP 05                 
  48D3  30e7           JR NC,48BC            
  48D5  211349         LD HL,4913            
  48D8  cd410f         CALL 0F41             
  48DB  cd2c33         CALL 332C             
  48DE  cd670f         CALL 0F67             
  48E1  18d9           JR 48BC               

L03_48E3:      ; vient de 03:48CB, 03:48CF
  48E3  fdcb16a6       RES 4,(IY+22)         
  48E7  cd3233         CALL 3332             
  48EA  cddb21         CALL 21DB             
  48ED  cdb859         CALL 59B8             
  48F0  e1             POP HL                
  48F1  220fc0         LD (C00F),HL          ; _curRow
  48F4  97             SUB A                 
  48F5  3206c0         LD (C006),A           
  48F8  3ef0           LD A,F0               
  48FA  3288c0         LD (C088),A           
  48FD  f1             POP AF                
  48FE  32b4c1         LD (C1B4),A           
  4901  cd063b         CALL 3B06             
  4904  3adac9         LD A,(C9DA)           
  4907  fd770d         LD (IY+13),A          
  490A  3adbc9         LD A,(C9DB)           
  490D  fd770c         LD (IY+12),A          
  4910  c34852         JP 5248               

L03_4913:      ; reprise après une erreur, filets posés en 03:489D, 03:48D5
  4913  cd3233         CALL 3332             
  4916  e1             POP HL                
  4917  220fc0         LD (C00F),HL          ; _curRow
  491A  f1             POP AF                
  491B  32b4c1         LD (C1B4),A           
  491E  fdcb16a6       RES 4,(IY+22)         
  4922  c3160f         JP 0F16               

L03_4925:      ; vient de 03:45AE, 03:4632, 03:4838, 03:4876
  4925  cd8377         CALL 7783             
  4928  c8             RET Z                 
  4929  cd6e5a         CALL 5A6E             
  492C  fe2f           CP 2F                 
  492E  2006           JR NZ,4936            
  4930  cd8377         CALL 7783             
  4933  c0             RET NZ                
  4934  180e           JR 4944               

L03_4936:      ; vient de 03:492E
  4936  fe11           CP 11                 
  4938  200a           JR NZ,4944            
  493A  e1             POP HL                
  493B  f1             POP AF                
  493C  f5             PUSH AF               
  493D  e5             PUSH HL               
  493E  2004           JR NZ,4944            
  4940  cd8377         CALL 7783             
  4943  c8             RET Z                 
L03_4944:      ; exécute la commande Then ; 9 références
  4944  c3a40e         JP 0EA4               

L03_4947:      ; exécute la commande Pause
  4947  cd7576         CALL 7675             
  494A  2812           JR Z,495E             
  494C  cd2076         CALL 7620             
  494F  cd4f22         CALL 224F             
  4952  cdd053         CALL 53D0             
  4955  cd8462         CALL 6284             
  4958  cd047f         CALL 7F04             
  495B  c3384c         JP 4C38               

L03_495E:      ; vient de 03:494A
  495E  cdbc4a         CALL 4ABC             
  4961  1800           JR 4963               

L03_4963:      ; vient de 03:4961
  4963  cde77e         CALL 7EE7             
  4966  c9             RET                   

L03_4967:      ; exécute la commande ClLCD
  4967  cd0a5b         CALL 5B0A             
  496A  cdaf7e         CALL 7EAF             
  496D  c9             RET                   

L03_496E:      ; exécute la commande Lbl ; vient de 03:4978
  496E  cdbf76         CALL 76BF             
  4971  38d1           JR C,4944             
  4973  feff           CP FF                 
  4975  28cd           JR Z,4944             
  4977  b7             OR A                  
  4978  20f4           JR NZ,496E            
  497A  c9             RET                   

L03_497B:      ; exécute la commande Goto
  497B  cdbf76         CALL 76BF             
  497E  38c4           JR C,4944             
  4980  f5             PUSH AF               
  4981  cdbf76         CALL 76BF             
  4984  38be           JR C,4944             
  4986  e1             POP HL                
  4987  6f             LD L,A                
  4988  b4             OR H                  
  4989  eb             EX DE,HL              
  498A  206f           JR NZ,49FB            
  498C  c5             PUSH BC               
  498D  e5             PUSH HL               
  498E  218bc0         LD HL,C08B            ; adresse de _OP1EXPL
L03_4991:      ; vient de 03:499F
  4991  e5             PUSH HL               
  4992  cdbf76         CALL 76BF             
  4995  38ad           JR C,4944             
  4997  feff           CP FF                 
  4999  28a9           JR Z,4944             
  499B  e1             POP HL                
  499C  77             LD (HL),A             
  499D  23             INC HL                
  499E  b7             OR A                  
  499F  20f0           JR NZ,4991            
L03_49A1:      ; vient de 03:53BE
  49A1  d5             PUSH DE               
  49A2  c5             PUSH BC               
  49A3  cdb77b         CALL 7BB7             
  49A6  cdd718         CALL 18D7             ; _dec_ptr_ahl
  49A9  cd2743         CALL 4327             
  49AC  1810           JR 49BE               

L03_49AE:      ; Goto : cherche Lbl et le nom d'étiquette depuis le début du programme ; vient de 03:49C3, 03:49D6
  49AE  cd1d42         CALL 421D             
  49B1  b7             OR A                  
  49B2  200a           JR NZ,49BE            
  49B4  f1             POP AF                
  49B5  e1             POP HL                
  49B6  cd2743         CALL 4327             
  49B9  3e96           LD A,96               
  49BB  c3130f         JP 0F13               

L03_49BE:      ; vient de 03:49AC, 03:49B2
  49BE  cde276         CALL 76E2             
  49C1  fee0           CP E0                 
  49C3  20e9           JR NZ,49AE            
  49C5  eb             EX DE,HL              
  49C6  78             LD A,B                
  49C7  118bc0         LD DE,C08B            ; adresse de _OP1EXPL
L03_49CA:      ; vient de 03:49DC
  49CA  cdce18         CALL 18CE             ; _inc_ptr_ahl
  49CD  f5             PUSH AF               
  49CE  e5             PUSH HL               
  49CF  cd211c         CALL 1C21             ; _GETB_AHL
  49D2  eb             EX DE,HL              
  49D3  be             CP (HL)               
  49D4  d1             POP DE                
  49D5  c1             POP BC                
  49D6  20d6           JR NZ,49AE            
  49D8  eb             EX DE,HL              
  49D9  13             INC DE                
  49DA  b7             OR A                  
  49DB  78             LD A,B                
  49DC  20ec           JR NZ,49CA            
  49DE  ed5b19ce       LD DE,(CE19)          
  49E2  ed52           SBC HL,DE             
  49E4  eb             EX DE,HL              
  49E5  e1             POP HL                
  49E6  e1             POP HL                
  49E7  e1             POP HL                
  49E8  f1             POP AF                
  49E9  b7             OR A                  
  49EA  280f           JR Z,49FB             
  49EC  f5             PUSH AF               
  49ED  e5             PUSH HL               
  49EE  cd8018         CALL 1880             ; _load_ram_ahl
  49F1  73             LD (HL),E             
  49F2  e1             POP HL                
  49F3  f1             POP AF                
  49F4  cdd718         CALL 18D7             ; _dec_ptr_ahl
  49F7  cd8018         CALL 1880             ; _load_ram_ahl
  49FA  72             LD (HL),D             
L03_49FB:      ; vient de 03:498A, 03:49EA
  49FB  cdb77b         CALL 7BB7             
  49FE  19             ADD HL,DE             
  49FF  ce00           ADC A,00              
  4A01  cd2743         CALL 4327             
  4A04  1806           JR 4A0C               

L03_4A06:      ; exécute la commande DispG
  4A06  cd0a5b         CALL 5B0A             
L03_4A09:      ; vient de 03:503D
  4A09  cd0e33         CALL 330E             ; _PDspGrph
L03_4A0C:      ; vient de 03:4A04, 03:4A5D
  4A0C  c34852         JP 5248               

L03_4A0F:      ; exécute la commande Outpt
  4A0F  161a           LD D,1A               
  4A11  cda24b         CALL 4BA2             
  4A14  cd7a21         CALL 217A             
  4A17  cde675         CALL 75E6             
  4A1A  cd0476         CALL 7604             
  4A1D  cdd053         CALL 53D0             
  4A20  fe0c           CP 0C                 
  4A22  c2e04b         JP NZ,4BE0            
  4A25  cd8f21         CALL 218F             
  4A28  cd7121         CALL 2171             
  4A2B  210354         LD HL,5403            
  4A2E  cde053         CALL 53E0             
  4A31  c2a40e         JP NZ,0EA4            
  4A34  cdbf76         CALL 76BF             
L03_4A37:      ; vient de 03:4A62
  4A37  fdcb0786       RES 0,(IY+7)          
  4A3B  0626           LD B,26               
  4A3D  cdac4b         CALL 4BAC             
  4A40  3e10           LD A,10               
  4A42  cd7a21         CALL 217A             
  4A45  cde276         CALL 76E2             
  4A48  fe0e           CP 0E                 
  4A4A  c8             RET Z                 
  4A4B  cd1077         CALL 7710             
  4A4E  c3e04b         JP 4BE0               

L03_4A51:
  4A51  fe01           CP 01                 
  4A53  c2b40e         JP NZ,0EB4            
  4A56  d7             RST 10                
  4A57  dac00e         JP C,0EC0             
  4A5A  cd3e33         CALL 333E             
  4A5D  18ad           JR 4A0C               

L03_4A5F:      ; exécute la commande Send
  4A5F  cdf642         CALL 42F6             
  4A62  18d3           JR 4A37               

; table de pointeurs vers du code
  4A64  dw 4DE6h        ; Trace : L03_4DE6
  4A66  dw 4AB5h        ; ClDrw : L03_4AB5
  4A68  dw 4B00h        ; ZStd : L03_4B00
  4A6A  dw 4B12h        ; ZTrig : L03_4B12
  4A6C  dw 4B17h        ; ZFit : L03_4B17
  4A6E  dw 4AD2h        ; ZIn : L03_4AD2
  4A70  dw 4ADBh        ; ZOut : L03_4ADB
  4A72  dw 4B1Ch        ; ZSqr : L03_4B1C
  4A74  dw 4AF0h        ; ZInt : L03_4AF0
  4A76  dw 4B21h        ; ZPrev : L03_4B21
  4A78  dw 4B26h        ; ZDecm : L03_4B26
  4A7A  dw 4B2Bh        ; ZRcl : L03_4B2B
  4A7C  dw 0EC0h        ; case du préfixe 8Eh, jamais utilisée : L00_0EC0
  4A7E  dw 4C29h        ; DrawF : L03_4C29
  4A80  dw 4B5Bh        ; FnOn : L03_4B5B
  4A82  dw 4B68h        ; FnOff : L03_4B68
  4A84  dw 4AA0h        ; StPic : L03_4AA0
  4A86  dw 4AA6h        ; RcPic : L03_4AA6
  4A88  dw 4AABh        ; StGDB : L03_4AAB
  4A8A  dw 4AB0h        ; RcGDB : L03_4AB0
  4A8C  dw 4BB2h        ; Line : L03_4BB2
  4A8E  dw 4BBAh        ; Vert : L03_4BBA
  4A90  dw 4B98h        ; PtOn : L03_4B98
  4A92  dw 4B9Ch        ; PtOff : L03_4B9C
  4A94  dw 4BA0h        ; PtChg : L03_4BA0
  4A96  dw 4BE5h        ; Shade : L03_4BE5
  4A98  dw 4BB6h        ; Circl : L03_4BB6
  4A9A  dw 4C53h        ; Axes : L03_4C53
  4A9C  dw 4BD0h        ; TanLn : L03_4BD0
  4A9E  dw 4C43h        ; DrInv : L03_4C43

L03_4AA0:      ; exécute la commande StPic
  4AA0  cd4433         CALL 3344             
L03_4AA3:      ; vient de 03:4AA9, 03:4AAE, 03:4AB3
  4AA3  c34852         JP 5248               

L03_4AA6:      ; exécute la commande RcPic
  4AA6  cd4a33         CALL 334A             
  4AA9  18f8           JR 4AA3               

L03_4AAB:      ; exécute la commande StGDB
  4AAB  cd5033         CALL 3350             
  4AAE  18f3           JR 4AA3               

L03_4AB0:      ; exécute la commande RcGDB
  4AB0  cd5633         CALL 3356             
  4AB3  18ee           JR 4AA3               

L03_4AB5:      ; exécute la commande ClDrw
  4AB5  cdc500         CALL 00C5             
  4AB8  fdcb15ce       SET 1,(IY+21)         
L03_4ABC:      ; vient de 03:495E
  4ABC  fdcb0256       BIT 2,(IY+2)          ; plotdisp (plotflags/grfmodeflags)
  4AC0  c8             RET Z                 
  4AC1  fdcb0346       BIT 0,(IY+3)          ; graphdraw (graphflags)
  4AC5  c8             RET Z                 
  4AC6  1841           JR 4B09               

L03_4AC8:      ; reprise après une erreur, filets posés en 03:4AD2, 03:4ADB
  4AC8  e67f           AND 7F                
  4ACA  fe06           CP 06                 
  4ACC  d2160f         JP NC,0F16            
  4ACF  c3e50e         JP 0EE5               

L03_4AD2:      ; exécute la commande ZIn
  4AD2  21c84a         LD HL,4AC8            
  4AD5  cd410f         CALL 0F41             
  4AD8  37             SCF                   
  4AD9  1807           JR 4AE2               

L03_4ADB:      ; exécute la commande ZOut
  4ADB  21c84a         LD HL,4AC8            
  4ADE  cd410f         CALL 0F41             
  4AE1  b7             OR A                  
L03_4AE2:      ; vient de 03:4AD9
  4AE2  2133c6         LD HL,C633            
  4AE5  1129c6         LD DE,C629            
  4AE8  cd5c33         CALL 335C             
  4AEB  cd670f         CALL 0F67             
  4AEE  1816           JR 4B06               

L03_4AF0:      ; exécute la commande ZInt
  4AF0  cd6233         CALL 3362             
  4AF3  cd6833         CALL 3368             
  4AF6  180e           JR 4B06               

L03_4AF8:      ; exécute la commande ZData
  4AF8  cd0a5b         CALL 5B0A             
  4AFB  cd6e33         CALL 336E             
  4AFE  1806           JR 4B06               

L03_4B00:      ; exécute la commande ZStd
  4B00  cd7433         CALL 3374             
  4B03  cd7a33         CALL 337A             
L03_4B06:      ; 9 références
  4B06  cdc500         CALL 00C5             
L03_4B09:      ; vient de 03:4AC6
  4B09  cd8033         CALL 3380             
  4B0C  cd3e3c         CALL 3C3E             
  4B0F  c34852         JP 5248               

L03_4B12:      ; exécute la commande ZTrig
  4B12  cd8633         CALL 3386             
  4B15  18ef           JR 4B06               

L03_4B17:      ; exécute la commande ZFit
  4B17  cd8c33         CALL 338C             
  4B1A  18ea           JR 4B06               

L03_4B1C:      ; exécute la commande ZSqr
  4B1C  cd9233         CALL 3392             
  4B1F  18e5           JR 4B06               

L03_4B21:      ; exécute la commande ZPrev
  4B21  cd9833         CALL 3398             
  4B24  18e0           JR 4B06               

L03_4B26:      ; exécute la commande ZDecm
  4B26  cd9e33         CALL 339E             
  4B29  18db           JR 4B06               

L03_4B2B:      ; exécute la commande ZRcl
  4B2B  cda433         CALL 33A4             
  4B2E  18d6           JR 4B06               

L03_4B30:      ; exécute la commande PlOn
  4B30  cd8377         CALL 7783             
  4B33  0622           LD B,22               
  4B35  2075           JR NZ,4BAC            
  4B37  0601           LD B,01               
L03_4B39:      ; vient de 00:34B2, 03:4B59
  4B39  2188c8         LD HL,C888            
  4B3C  cd424b         CALL 4B42             
  4B3F  cd424b         CALL 4B42             
L03_4B42:      ; vient de 03:4B3C, 03:4B3F
  4B42  7e             LD A,(HL)             
  4B43  e601           AND 01                
  4B45  a8             XOR B                 
  4B46  c4cc00         CALL NZ,00CC          
  4B49  78             LD A,B                
  4B4A  77             LD (HL),A             
  4B4B  111d00         LD DE,001D            
  4B4E  19             ADD HL,DE             
  4B4F  c9             RET                   

L03_4B50:      ; exécute la commande PlOff
  4B50  cd8377         CALL 7783             
  4B53  0623           LD B,23               
  4B55  2055           JR NZ,4BAC            
  4B57  0600           LD B,00               
  4B59  18de           JR 4B39               

L03_4B5B:      ; exécute la commande FnOn
  4B5B  cd8377         CALL 7783             
  4B5E  0602           LD B,02               
  4B60  204a           JR NZ,4BAC            
  4B62  3e03           LD A,03               
L03_4B64:      ; vient de 03:4B71
  4B64  cdaa33         CALL 33AA             
  4B67  c9             RET                   

L03_4B68:      ; exécute la commande FnOff
  4B68  cd8377         CALL 7783             
  4B6B  0603           LD B,03               
  4B6D  203d           JR NZ,4BAC            
  4B6F  3e04           LD A,04               
  4B71  18f1           JR 4B64               

L03_4B73:      ; exécute la commande Fill
  4B73  cdbf76         CALL 76BF             
  4B76  cdef18         CALL 18EF             ; _dec_ptr_dbe
  4B79  c5             PUSH BC               
  4B7A  d5             PUSH DE               
  4B7B  fe10           CP 10                 
  4B7D  2010           JR NZ,4B8F            
  4B7F  cd2c78         CALL 782C             
  4B82  380b           JR C,4B8F             
  4B84  cd6e5a         CALL 5A6E             
  4B87  cdbf76         CALL 76BF             
  4B8A  fe3c           CP 3C                 
  4B8C  cad10e         JP Z,0ED1             
L03_4B8F:      ; vient de 03:4B7D, 03:4B82
  4B8F  d1             POP DE                
  4B90  c1             POP BC                
  4B91  cd6e5a         CALL 5A6E             
  4B94  160b           LD D,0B               
  4B96  180a           JR 4BA2               

L03_4B98:      ; exécute la commande PtOn
  4B98  1606           LD D,06               
  4B9A  1806           JR 4BA2               

L03_4B9C:      ; exécute la commande PtOff
  4B9C  1605           LD D,05               
  4B9E  1802           JR 4BA2               

L03_4BA0:      ; exécute la commande PtChg
  4BA0  1607           LD D,07               
L03_4BA2:      ; 9 références
  4BA2  d5             PUSH DE               
  4BA3  cde276         CALL 76E2             
  4BA6  c1             POP BC                
  4BA7  fe10           CP 10                 
  4BA9  c2a40e         JP NZ,0EA4            
L03_4BAC:      ; empile B puis C sur la pile des opérateurs ; avec C = 01h ; 8 références
  4BAC  0e01           LD C,01               
  4BAE  cd4421         CALL 2144             
  4BB1  c9             RET                   

L03_4BB2:      ; exécute la commande Line
  4BB2  1608           LD D,08               
  4BB4  18ec           JR 4BA2               

L03_4BB6:      ; exécute la commande Circl
  4BB6  160a           LD D,0A               
  4BB8  18e8           JR 4BA2               

L03_4BBA:      ; exécute la commande Vert
  4BBA  cd8377         CALL 7783             
  4BBD  cab40e         JP Z,0EB4             
  4BC0  0609           LD B,09               
  4BC2  18e8           JR 4BAC               

L03_4BC4:      ; exécute la commande PxOn
  4BC4  161d           LD D,1D               
  4BC6  18da           JR 4BA2               

L03_4BC8:      ; exécute la commande PxOff
  4BC8  161c           LD D,1C               
  4BCA  18d6           JR 4BA2               

L03_4BCC:      ; exécute la commande PxChg
  4BCC  161e           LD D,1E               
  4BCE  18d2           JR 4BA2               

L03_4BD0:      ; exécute la commande TanLn
  4BD0  061b           LD B,1B               
L03_4BD2:      ; vient de 03:4BE7
  4BD2  0e01           LD C,01               
  4BD4  cd4421         CALL 2144             
  4BD7  cdf642         CALL 42F6             
  4BDA  cd7a21         CALL 217A             
  4BDD  cd0476         CALL 7604             
L03_4BE0:      ; vient de 03:42F3, 03:4A22, 03:4A4E, 03:4BFB
  4BE0  fdcb07c6       SET 0,(IY+7)          
  4BE4  c9             RET                   

L03_4BE5:      ; exécute la commande Shade
  4BE5  0601           LD B,01               
  4BE7  cdd24b         CALL 4BD2             
  4BEA  cdb07b         CALL 7BB0             
  4BED  cdce18         CALL 18CE             ; _inc_ptr_ahl
  4BF0  cd2743         CALL 4327             
  4BF3  162f           LD D,2F               
  4BF5  cd456a         CALL 6A45             
  4BF8  cdfe75         CALL 75FE             
  4BFB  18e3           JR 4BE0               

L03_4BFD:      ; exécute la commande DrEqu
  4BFD  cdb033         CALL 33B0             
  4C00  3c             INC A                 
  4C01  f5             PUSH AF               
  4C02  cd963e         CALL 3E96             
  4C05  cd0e33         CALL 330E             ; _PDspGrph
  4C08  180a           JR 4C14               

L03_4C0A:      ; vient de 03:4C15
  4C0A  c5             PUSH BC               
  4C0B  cddb21         CALL 21DB             
  4C0E  d7             RST 10                
  4C0F  cb76           BIT 6,(HL)            
  4C11  c2d50e         JP NZ,0ED5            
L03_4C14:      ; vient de 03:4C08
  4C14  c1             POP BC                
  4C15  10f3           DJNZ 4C0A             
  4C17  1803           JR 4C1C               

L03_4C19:      ; vient de 03:4EF5
  4C19  cd0e33         CALL 330E             ; _PDspGrph
L03_4C1C:      ; vient de 03:4C17
  4C1C  fdcb1c86       RES 0,(IY+28)         
  4C20  3e33           LD A,33               
  4C22  3255c5         LD (C555),A           
  4C25  c30547         JP 4705               

  4C28  db C9h

L03_4C29:      ; exécute la commande DrawF
  4C29  cd7576         CALL 7675             
  4C2C  caa40e         JP Z,0EA4             
  4C2F  cd2076         CALL 7620             
  4C32  cd4f22         CALL 224F             
  4C35  cdb633         CALL 33B6             
L03_4C38:      ; vient de 03:43D4, 03:495B, 03:4C51, 03:511B, 03:511E
  4C38  fdcb0786       RES 0,(IY+7)          
  4C3C  cddb21         CALL 21DB             
  4C3F  cdd716         CALL 16D7             
L03_4C42:
  4C42  c9             RET                   

L03_4C43:      ; exécute la commande DrInv
  4C43  cd7576         CALL 7675             
  4C46  286e           JR Z,4CB6             
  4C48  cd2076         CALL 7620             
  4C4B  cd4f22         CALL 224F             
  4C4E  cdbc33         CALL 33BC             
  4C51  18e5           JR 4C38               

L03_4C53:      ; exécute la commande Axes
  4C53  cdf642         CALL 42F6             
  4C56  cd814c         CALL 4C81             
  4C59  f5             PUSH AF               
  4C5A  cdbc76         CALL 76BC             
  4C5D  cdf375         CALL 75F3             
  4C60  cd814c         CALL 4C81             
  4C63  f5             PUSH AF               
  4C64  cd4643         CALL 4346             
  4C67  c1             POP BC                
  4C68  21eec7         LD HL,C7EE            
  4C6B  cd724c         CALL 4C72             
  4C6E  c1             POP BC                
  4C6F  21edc7         LD HL,C7ED            
L03_4C72:      ; utilisée seulement par la commande Axes ; vient de 03:4C6B
  4C72  af             XOR A                 
L03_4C73:      ; vient de 03:59AA
  4C73  cd8018         CALL 1880             ; _load_ram_ahl
  4C76  78             LD A,B                
  4C77  be             CP (HL)               
  4C78  c8             RET Z                 
  4C79  77             LD (HL),A             
  4C7A  cd0201         CALL 0102             
  4C7D  c2cc00         JP NZ,00CC            
  4C80  c9             RET                   

L03_4C81:      ; vient de 03:4C56, 03:4C60, 03:599D
  4C81  cde675         CALL 75E6             
  4C84  fe3b           CP 3B                 
  4C86  2010           JR NZ,4C98            
  4C88  cd5f77         CALL 775F             
  4C8B  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  4C8E  fe51           CP 51                 
  4C90  2024           JR NZ,4CB6            
  4C92  3a8dc0         LD A,(C08D)           ; _OP1+4
  4C95  e62f           AND 2F                
  4C97  c9             RET                   

L03_4C98:      ; vient de 03:4C86
  4C98  301c           JR NC,4CB6            
  4C9A  fe32           CP 32                 
  4C9C  3818           JR C,4CB6             
  4C9E  cd5f77         CALL 775F             
  4CA1  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  4CA4  fe02           CP 02                 
  4CA6  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  4CA9  2810           JR Z,4CBB             
  4CAB  3009           JR NC,4CB6            
  4CAD  fe74           CP 74                 
  4CAF  2808           JR Z,4CB9             
  4CB1  fe51           CP 51                 
  4CB3  3e10           LD A,10               
  4CB5  c8             RET Z                 
L03_4CB6:      ; 8 références
  4CB6  c3a40e         JP 0EA4               

L03_4CB9:      ; vient de 03:4CAF
  4CB9  af             XOR A                 
  4CBA  c9             RET                   

L03_4CBB:      ; vient de 03:4CA9
  4CBB  fe51           CP 51                 
  4CBD  20f7           JR NZ,4CB6            
  4CBF  3a8cc0         LD A,(C08C)           ; _OP1M
  4CC2  fe27           CP 27                 
  4CC4  280b           JR Z,4CD1             
  4CC6  fe31           CP 31                 
  4CC8  38ec           JR C,4CB6             
  4CCA  fe3a           CP 3A                 
  4CCC  30e8           JR NC,4CB6            
  4CCE  e61f           AND 1F                
  4CD0  c9             RET                   

L03_4CD1:      ; vient de 03:4CC4
  4CD1  3e20           LD A,20               
  4CD3  c9             RET                   

L03_4CD4:      ; exécute la commande SetLEdit
  4CD4  cd8377         CALL 7783             
  4CD7  2004           JR NZ,4CDD            
  4CD9  cd183e         CALL 3E18             
  4CDC  c9             RET                   

L03_4CDD:      ; vient de 03:4CD7
  4CDD  fe10           CP 10                 
  4CDF  f5             PUSH AF               
  4CE0  ccbf76         CALL Z,76BF           
  4CE3  cd814d         CALL 4D81             
  4CE6  fe11           CP 11                 
  4CE8  2005           JR NZ,4CEF            
  4CEA  f1             POP AF                
  4CEB  c2a40e         JP NZ,0EA4            
  4CEE  f5             PUSH AF               
L03_4CEF:      ; vient de 03:4CE8
  4CEF  f1             POP AF                
  4CF0  3a6fc5         LD A,(C56F)           
  4CF3  47             LD B,A                
  4CF4  cd1b22         CALL 221B             
  4CF7  23             INC HL                
  4CF8  1183d0         LD DE,D083            
L03_4CFB:      ; vient de 03:4D01
  4CFB  c5             PUSH BC               
  4CFC  cd2811         CALL 1128             ; _MOV18
  4CFF  23             INC HL                
  4D00  c1             POP BC                
  4D01  10f8           DJNZ 4CFB             
  4D03  210000         LD HL,0000            
  4D06  2280d0         LD (D080),HL          
  4D09  3a6fc5         LD A,(C56F)           
  4D0C  f5             PUSH AF               
  4D0D  fe14           CP 14                 
  4D0F  280e           JR Z,4D1F             
  4D11  eb             EX DE,HL              
  4D12  3600           LD (HL),00            
  4D14  3c             INC A                 
  4D15  fe02           CP 02                 
  4D17  2006           JR NZ,4D1F            
  4D19  110900         LD DE,0009            
  4D1C  19             ADD HL,DE             
  4D1D  3600           LD (HL),00            
L03_4D1F:      ; vient de 03:4D0F, 03:4D17
  4D1F  327fd0         LD (D07F),A           
  4D22  c1             POP BC                
L03_4D23:      ; vient de 03:4D2F
  4D23  c5             PUSH BC               
  4D24  cddb21         CALL 21DB             
  4D27  d7             RST 10                
  4D28  210000         LD HL,0000            
  4D2B  dc181f         CALL C,1F18           ; _CREATERLIST
  4D2E  c1             POP BC                
  4D2F  10f2           DJNZ 4D23             
  4D31  c9             RET                   

L03_4D32:      ; exécute la commande Select
  4D32  cdf642         CALL 42F6             
  4D35  cd5c4d         CALL 4D5C             
  4D38  cd4f22         CALL 224F             
  4D3B  cdf075         CALL 75F0             
  4D3E  cd5c4d         CALL 4D5C             
  4D41  cd4f22         CALL 224F             
  4D44  cd4643         CALL 4346             
  4D47  af             XOR A                 
  4D48  f5             PUSH AF               
L03_4D49:      ; vient de 03:4D54
  4D49  f1             POP AF                
  4D4A  cdc833         CALL 33C8             
  4D4D  cad50e         JP Z,0ED5             
  4D50  f5             PUSH AF               
  4D51  78             LD A,B                
  4D52  fe02           CP 02                 
  4D54  30f3           JR NC,4D49            
  4D56  f1             POP AF                
  4D57  3efd           LD A,FD               
  4D59  c3e84d         JP 4DE8               

L03_4D5C:      ; vient de 00:34B8, 03:4D35, 03:4D3E, 03:4D90
  4D5C  cdbc76         CALL 76BC             
L03_4D5F:      ; vient de 00:34BE
  4D5F  fe3d           CP 3D                 
  4D61  2011           JR NZ,4D74            
  4D63  cdbf76         CALL 76BF             
  4D66  fe33           CP 33                 
  4D68  2805           JR Z,4D6F             
  4D6A  fe36           CP 36                 
  4D6C  d2a40e         JP NC,0EA4            
L03_4D6F:      ; vient de 03:4D68
  4D6F  cdce33         CALL 33CE             
  4D72  1803           JR 4D77               

L03_4D74:      ; vient de 03:4D61
  4D74  cd3b77         CALL 773B             
L03_4D77:      ; vient de 03:4D72
  4D77  d7             RST 10                
  4D78  d8             RET C                 
  4D79  e61e           AND 1E                
  4D7B  fe04           CP 04                 
  4D7D  c2b00e         JP NZ,0EB0            
  4D80  c9             RET                   

L03_4D81:      ; vient de 03:4CE3
  4D81  cdd016         CALL 16D0             
  4D84  210000         LD HL,0000            
  4D87  226fc5         LD (C56F),HL          
L03_4D8A:      ; vient de 03:4DCD
  4D8A  cd8377         CALL 7783             
  4D8D  cab40e         JP Z,0EB4             
  4D90  cd5c4d         CALL 4D5C             
  4D93  3a6fc5         LD A,(C56F)           
  4D96  fe14           CP 14                 
  4D98  2827           JR Z,4DC1             
  4D9A  3c             INC A                 
  4D9B  326fc5         LD (C56F),A           
  4D9E  cd1b22         CALL 221B             
  4DA1  23             INC HL                
L03_4DA2:      ; vient de 03:4DBC
  4DA2  ed5b8dd2       LD DE,(D28D)          
  4DA6  cbfa           SET 7,D               
  4DA8  cd0701         CALL 0107             
  4DAB  3011           JR NC,4DBE            
  4DAD  e5             PUSH HL               
  4DAE  118ac0         LD DE,C08A            ; adresse de _OP1EXPM
  4DB1  cdc724         CALL 24C7             
  4DB4  cad50e         JP Z,0ED5             
  4DB7  110a00         LD DE,000A            
  4DBA  e1             POP HL                
  4DBB  19             ADD HL,DE             
  4DBC  18e4           JR 4DA2               

L03_4DBE:      ; vient de 03:4DAB
  4DBE  cd4f22         CALL 224F             
L03_4DC1:      ; vient de 03:4D98
  4DC1  cd8377         CALL 7783             
  4DC4  280c           JR Z,4DD2             
  4DC6  fe2f           CP 2F                 
  4DC8  2005           JR NZ,4DCF            
  4DCA  cd6e5a         CALL 5A6E             
  4DCD  18bb           JR 4D8A               

L03_4DCF:      ; vient de 03:4DC8
  4DCF  cd4643         CALL 4346             
L03_4DD2:      ; vient de 03:4DC4
  4DD2  c9             RET                   

L03_4DD3:      ; exécute la commande Plot2
  4DD3  1189c8         LD DE,C889            
  4DD6  1808           JR 4DE0               

L03_4DD8:      ; exécute la commande Plot3
  4DD8  11a6c8         LD DE,C8A6            
  4DDB  1803           JR 4DE0               

L03_4DDD:      ; exécute la commande Plot1
  4DDD  116cc8         LD DE,C86C            
L03_4DE0:      ; vient de 03:4DD6, 03:4DDB
  4DE0  cdd433         CALL 33D4             
  4DE3  c34852         JP 5248               

L03_4DE6:      ; exécute la commande Trace
  4DE6  3ef1           LD A,F1               
L03_4DE8:      ; vient de 03:4D59
  4DE8  3207c0         LD (C007),A           
  4DEB  fdcb0346       BIT 0,(IY+3)          ; graphdraw (graphflags)
  4DEF  cc383c         CALL Z,3C38           ; _GRBUFCPY
  4DF2  3efe           LD A,FE               
  4DF4  cd1433         CALL 3314             
  4DF7  fdcb0246       BIT 0,(IY+2)          ; plotflags/grfmodeflags
  4DFB  ca4852         JP Z,5248             
  4DFE  fdcb1bb6       RES 6,(IY+27)         
L03_4E02:      ; vient de 03:4718, 03:4ECB
  4E02  fdcb0dee       SET 5,(IY+13)         ; appflags
  4E06  fdcb1c46       BIT 0,(IY+28)         
  4E0A  cc4c7f         CALL Z,7F4C           
L03_4E0D:      ; vient de 03:4E36
  4E0D  fdcb1b76       BIT 6,(IY+27)         
  4E11  cc3c3e         CALL Z,3E3C           
  4E14  af             XOR A                 
  4E15  3205c0         LD (C005),A           
  4E18  cd4e3e         CALL 3E4E             ; _getkey
  4E1B  cd5a3e         CALL 3E5A             
  4E1E  cdee00         CALL 00EE             
  4E21  2015           JR NZ,4E38            
  4E23  fdcb1b76       BIT 6,(IY+27)         
  4E27  c2ce4e         JP NZ,4ECE            
  4E2A  fe06           CP 06                 
  4E2C  280a           JR Z,4E38             
  4E2E  fe05           CP 05                 
  4E30  dc1433         CALL C,3314           
L03_4E33:      ; vient de 03:4E4F
  4E33  cd303e         CALL 3E30             
  4E36  18d5           JR 4E0D               

L03_4E38:      ; vient de 03:4E21, 03:4E2C
  4E38  3a55c5         LD A,(C555)           
  4E3B  fe8b           CP 8B                 
  4E3D  ca594f         JP Z,4F59             
  4E40  fe89           CP 89                 
  4E42  200d           JR NZ,4E51            
  4E44  cdee00         CALL 00EE             
  4E47  c2594f         JP NZ,4F59            
  4E4A  3e06           LD A,06               
  4E4C  cd1433         CALL 3314             
  4E4F  18e2           JR 4E33               

L03_4E51:      ; vient de 03:4E42
  4E51  fdcb0dae       RES 5,(IY+13)         ; appflags
  4E55  97             SUB A                 
  4E56  3206c0         LD (C006),A           
  4E59  fdcb1c46       BIT 0,(IY+28)         
  4E5D  2009           JR NZ,4E68            
  4E5F  3ef0           LD A,F0               
  4E61  3288c0         LD (C088),A           
  4E64  f1             POP AF                
  4E65  32b4c1         LD (C1B4),A           
L03_4E68:      ; vient de 03:4E5D
  4E68  cdee00         CALL 00EE             
  4E6B  c24e4f         JP NZ,4F4E            
  4E6E  3a55c5         LD A,(C555)           
  4E71  fe33           CP 33                 
  4E73  c24e4f         JP NZ,4F4E            
L03_4E76:      ; EXPLR : trace une seule solution depuis le point du curseur ; vient de 00:34C4
  4E76  3aedc7         LD A,(C7ED)           
  4E79  f5             PUSH AF               
  4E7A  3aeec7         LD A,(C7EE)           
  4E7D  f5             PUSH AF               
  4E7E  cd8767         CALL 6787             ; _RCLX
  4E81  11cece         LD DE,CECE            
  4E84  1a             LD A,(DE)             
  4E85  32edc7         LD (C7ED),A           
  4E88  13             INC DE                
  4E89  cd284f         CALL 4F28             
  4E8C  cd8267         CALL 6782             ; _RCLY
  4E8F  11d9ce         LD DE,CED9            
  4E92  1a             LD A,(DE)             
  4E93  32eec7         LD (C7EE),A           
  4E96  13             INC DE                
  4E97  cd284f         CALL 4F28             
  4E9A  213c4f         LD HL,4F3C            
  4E9D  cd410f         CALL 0F41             
  4EA0  fdcb1af6       SET 6,(IY+26)         
  4EA4  cde633         CALL 33E6             
  4EA7  2aa8d1         LD HL,(D1A8)          
  4EAA  228dd2         LD (D28D),HL          
  4EAD  fdcb039e       RES 3,(IY+3)          ; graphflags
  4EB1  cd670f         CALL 0F67             
  4EB4  f1             POP AF                
  4EB5  32eec7         LD (C7EE),A           
  4EB8  f1             POP AF                
  4EB9  32edc7         LD (C7ED),A           
  4EBC  cd0d4f         CALL 4F0D             
  4EBF  fdcb1c46       BIT 0,(IY+28)         
  4EC3  c0             RET NZ                
  4EC4  fdcb1bf6       SET 6,(IY+27)         
L03_4EC8:      ; vient de 03:4F02
  4EC8  cdec33         CALL 33EC             
  4ECB  c3024e         JP 4E02               

L03_4ECE:      ; vient de 03:4E27
  4ECE  47             LD B,A                
  4ECF  fdcb0dae       RES 5,(IY+13)         ; appflags
  4ED3  97             SUB A                 
  4ED4  3206c0         LD (C006),A           
  4ED7  3ef0           LD A,F0               
  4ED9  3288c0         LD (C088),A           
  4EDC  f1             POP AF                
  4EDD  32b4c1         LD (C1B4),A           
  4EE0  78             LD A,B                
  4EE1  fe05           CP 05                 
  4EE3  3808           JR C,4EED             
  4EE5  fe1c           CP 1C                 
  4EE7  2804           JR Z,4EED             
  4EE9  fe40           CP 40                 
  4EEB  200b           JR NZ,4EF8            
L03_4EED:      ; vient de 03:4EE3, 03:4EE7
  4EED  fdcb1af6       SET 6,(IY+26)         
  4EF1  fdcb1bb6       RES 6,(IY+27)         
  4EF5  c3194c         JP 4C19               

L03_4EF8:      ; vient de 03:4EEB
  4EF8  fe07           CP 07                 
  4EFA  2808           JR Z,4F04             
  4EFC  fe25           CP 25                 
  4EFE  2804           JR Z,4F04             
  4F00  fe35           CP 35                 
  4F02  20c4           JR NZ,4EC8            
L03_4F04:      ; vient de 03:4EFA, 03:4EFE
  4F04  fdcb1bb6       RES 6,(IY+27)         
  4F08  fdcb1c86       RES 0,(IY+28)         
  4F0C  c9             RET                   

L03_4F0D:      ; fin de EXPLR : rend tMin et les valeurs des axes ; vient de 03:4EBC, 03:4F48
  4F0D  fdcb1ab6       RES 6,(IY+26)         
  4F11  3acece         LD A,(CECE)           
  4F14  11cfce         LD DE,CECF            
  4F17  cd244f         CALL 4F24             
  4F1A  3ad9ce         LD A,(CED9)           
  4F1D  11dace         LD DE,CEDA            
  4F20  cd244f         CALL 4F24             
  4F23  c9             RET                   

L03_4F24:      ; vient de 03:4F17, 03:4F20
  4F24  d5             PUSH DE               
  4F25  eb             EX DE,HL              
  4F26  e7             RST 20                
  4F27  d1             POP DE                
L03_4F28:      ; vient de 03:4E89, 03:4E97
  4F28  e60f           AND 0F                
  4F2A  200d           JR NZ,4F39            
  4F2C  d5             PUSH DE               
  4F2D  2193c7         LD HL,C793            
  4F30  1189c0         LD DE,C089            ; adresse de _OP1
  4F33  060a           LD B,0A               
  4F35  cd5114         CALL 1451             
  4F38  d1             POP DE                
L03_4F39:      ; vient de 03:4F2A
  4F39  c39a11         JP 119A               ; _MOVFROP1

L03_4F3C:      ; reprise après une erreur, filet posé en 03:4E9A
  4F3C  fdcb039e       RES 3,(IY+3)          ; graphflags
  4F40  f1             POP AF                
  4F41  32eec7         LD (C7EE),A           
  4F44  f1             POP AF                
  4F45  32edc7         LD (C7ED),A           
  4F48  cd0d4f         CALL 4F0D             
  4F4B  c3160f         JP 0F16               

L03_4F4E:      ; vient de 03:4E6B, 03:4E73
  4F4E  fdcb1c46       BIT 0,(IY+28)         
  4F52  c0             RET NZ                
  4F53  cdcc3b         CALL 3BCC             
  4F56  c34852         JP 5248               

L03_4F59:      ; vient de 03:4E3D, 03:4E47
  4F59  cdcc3b         CALL 3BCC             
  4F5C  fdcb0dae       RES 5,(IY+13)         ; appflags
  4F60  97             SUB A                 
  4F61  3206c0         LD (C006),A           
  4F64  3ef0           LD A,F0               
  4F66  3288c0         LD (C088),A           
  4F69  f1             POP AF                
  4F6A  32b4c1         LD (C1B4),A           
  4F6D  cdee00         CALL 00EE             
  4F70  c2e90e         JP NZ,0EE9            
  4F73  214050         LD HL,5040            
  4F76  cd410f         CALL 0F41             
  4F79  21a4c6         LD HL,C6A4            
  4F7C  e7             RST 20                
  4F7D  df             RST 18                
  4F7E  cf             RST 08                
  4F7F  cd8767         CALL 6787             ; _RCLX
  4F82  cd4f22         CALL 224F             
  4F85  cd1910         CALL 1019             
  4F88  dadd0e         JP C,0EDD             
  4F8B  210000         LD HL,0000            
  4F8E  cd131f         CALL 1F13             
  4F91  227ed2         LD (D27E),HL          
  4F94  eb             EX DE,HL              
  4F95  78             LD A,B                
  4F96  cdfe36         CALL 36FE             
  4F99  cd4022         CALL 2240             
  4F9C  210000         LD HL,0000            
  4F9F  cd131f         CALL 1F13             
  4FA2  2280d2         LD (D280),HL          
  4FA5  eb             EX DE,HL              
  4FA6  78             LD A,B                
  4FA7  cdda36         CALL 36DA             
  4FAA  cd4022         CALL 2240             
  4FAD  cdf233         CALL 33F2             
  4FB0  cd943d         CALL 3D94             
  4FB3  210000         LD HL,0000            
L03_4FB6:      ; vient de 03:4FFE
  4FB6  23             INC HL                
  4FB7  d5             PUSH DE               
  4FB8  e5             PUSH HL               
  4FB9  3a14c8         LD A,(C814)           
  4FBC  ed5b15c8       LD DE,(C815)          
  4FC0  cd9c38         CALL 389C             
  4FC3  cd1d23         CALL 231D             
  4FC6  cd1910         CALL 1019             
  4FC9  382e           JR C,4FF9             
  4FCB  cd8223         CALL 2382             
  4FCE  cd1910         CALL 1019             
  4FD1  3802           JR C,4FD5             
  4FD3  2024           JR NZ,4FF9            
L03_4FD5:      ; vient de 03:4FD1
  4FD5  cdf836         CALL 36F8             
  4FD8  47             LD B,A                
  4FD9  3e04           LD A,04               
  4FDB  cd0035         CALL 3500             
  4FDE  cd4238         CALL 3842             
  4FE1  e1             POP HL                
  4FE2  e5             PUSH HL               
  4FE3  3a1ac8         LD A,(C81A)           
  4FE6  ed5b1bc8       LD DE,(C81B)          
  4FEA  cd9c38         CALL 389C             
  4FED  cdec36         CALL 36EC             
  4FF0  47             LD B,A                
  4FF1  3e04           LD A,04               
  4FF3  cd0035         CALL 3500             
  4FF6  cd4238         CALL 3842             
L03_4FF9:      ; vient de 03:4FC9, 03:4FD3
  4FF9  e1             POP HL                
  4FFA  d1             POP DE                
  4FFB  cd0701         CALL 0107             
  4FFE  20b6           JR NZ,4FB6            
  5000  cd2f23         CALL 232F             
  5003  cdcf62         CALL 62CF             
  5006  cd2f23         CALL 232F             
  5009  cdcf62         CALL 62CF             
  500C  cd2523         CALL 2325             
  500F  3a6bc5         LD A,(C56B)           
  5012  116dc8         LD DE,C86D            
  5015  3d             DEC A                 
  5016  2809           JR Z,5021             
  5018  118ac8         LD DE,C88A            
  501B  3d             DEC A                 
  501C  2803           JR Z,5021             
  501E  11a7c8         LD DE,C8A7            
L03_5021:      ; vient de 03:5016, 03:501C
  5021  cd670f         CALL 0F67             
  5024  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  5027  e5             PUSH HL               
  5028  cd2811         CALL 1128             ; _MOV18
  502B  d5             PUSH DE               
  502C  cd8723         CALL 2387             
  502F  d1             POP DE                
  5030  e1             POP HL                
  5031  cd2811         CALL 1128             ; _MOV18
  5034  cdcc00         CALL 00CC             
  5037  012800         LD BC,0028            
  503A  cdf621         CALL 21F6             
  503D  c3094a         JP 4A09               

L03_5040:      ; reprise après une erreur, filet posé en 03:4F73
  5040  e67f           AND 7F                
  5042  c3130f         JP 0F13               

; table de pointeurs vers du code
  5045  dw 5238h        ; indice 00h : Fix, une fois les arguments évalués : L03_5238
  5047  dw 50E1h        ; indice 01h : Shade, une fois les arguments évalués : L03_50E1
  5049  dw 5205h        ; indice 02h : FnOn, une fois les arguments évalués : L03_5205
  504B  dw 5208h        ; indice 03h : FnOff, une fois les arguments évalués : L03_5208
  504D  dw 521Ch        ; indice 04h : Solver, une fois les arguments évalués : L03_521C
  504F  dw 5226h        ; indice 05h : PtOff, une fois les arguments évalués : L03_5226
  5051  dw 5226h        ; indice 06h : PtOn, une fois les arguments évalués : L03_5226
  5053  dw 5226h        ; indice 07h : PtChg, une fois les arguments évalués : L03_5226
  5055  dw 5273h        ; indice 08h : Line, une fois les arguments évalués : L03_5273
  5057  dw 5294h        ; indice 09h : Vert, une fois les arguments évalués : L03_5294
  5059  dw 5283h        ; indice 0Ah : Circl, une fois les arguments évalués : L03_5283
  505B  dw 5218h        ; indice 0Bh : Fill, une fois les arguments évalués : L03_5218
  505D  dw 5134h        ; indice 0Ch : Hist, une fois les arguments évalués : L03_5134
  505F  dw 5141h        ; indice 0Dh : xyline, une fois les arguments évalués : L03_5141
  5061  dw 514Dh        ; indice 0Eh : Scatter, une fois les arguments évalués : L03_514D
  5063  dw 51AFh        ; indice 0Fh : OneVar, une fois les arguments évalués : L03_51AF
  5065  dw 51D0h        ; indice 10h : LinR, une fois les arguments évalués : L03_51D0
  5067  dw 51DBh        ; indice 11h : ExpR, une fois les arguments évalués : L03_51DB
  5069  dw 51DFh        ; indice 12h : LnR, une fois les arguments évalués : L03_51DF
  506B  dw 51E3h        ; indice 13h : PwrR, une fois les arguments évalués : L03_51E3
  506D  dw 51E7h        ; indice 14h : P2Reg, une fois les arguments évalués : L03_51E7
  506F  dw 51EBh        ; indice 15h : P3Reg, une fois les arguments évalués : L03_51EB
  5071  dw 51EFh        ; indice 16h : P4Reg, une fois les arguments évalués : L03_51EF
  5073  dw 5210h        ; indice 17h : Sortx, une fois les arguments évalués : L03_5210
  5075  dw 5214h        ; indice 18h : Sorty, une fois les arguments évalués : L03_5214
  5077  dw 51F3h        ; indice 19h : For, une fois les arguments évalués : L03_51F3
  5079  dw 52B2h        ; indice 1Ah : Outpt, une fois les arguments évalués : L03_52B2
  507B  dw 50B2h        ; indice 1Bh : TanLn, une fois les arguments évalués : L03_50B2
  507D  dw 509Eh        ; indice 1Ch : PxOff, une fois les arguments évalués : L03_509E
  507F  dw 509Eh        ; indice 1Dh : PxOn, une fois les arguments évalués : L03_509E
  5081  dw 509Eh        ; indice 1Eh : PxChg, une fois les arguments évalués : L03_509E
  5083  dw 51F7h        ; indice 1Fh : GrStl, une fois les arguments évalués : L03_51F7
  5085  dw 52A3h        ; indice 20h : Horiz, une fois les arguments évalués : L03_52A3
  5087  dw 5093h        ; indice 21h : Text, une fois les arguments évalués : L03_5093
  5089  dw 51FDh        ; indice 22h : PlOn, une fois les arguments évalués : L03_51FD
  508B  dw 5200h        ; indice 23h : PlOff, une fois les arguments évalués : L03_5200
  508D  dw 515Ah        ; indice 24h : Box, une fois les arguments évalués : L03_515A
  508F  dw 5167h        ; indice 25h : MBox, une fois les arguments évalués : L03_5167
  5091  dw 4A51h        ; indice 26h : Send, une fois les arguments évalués : L03_4A51

L03_5093:
  5093  fe03           CP 03                 
  5095  dab40e         JP C,0EB4             
  5098  cdf833         CALL 33F8             
  509B  c34852         JP 5248               

L03_509E:
  509E  fe02           CP 02                 
  50A0  c2b40e         JP NZ,0EB4            
  50A3  3ee4           LD A,E4               
  50A5  83             ADD A,E               
  50A6  f5             PUSH AF               
  50A7  df             RST 18                
  50A8  cd3f44         CALL 443F             
  50AB  f1             POP AF                
  50AC  cdfe33         CALL 33FE             
  50AF  c34852         JP 5248               

L03_50B2:
  50B2  fe02           CP 02                 
  50B4  c2b40e         JP NZ,0EB4            
  50B7  cdd10f         CALL 0FD1             
  50BA  c2b00e         JP NZ,0EB0            
  50BD  cd4f23         CALL 234F             
  50C0  cda023         CALL 23A0             
  50C3  cd4a22         CALL 224A             
  50C6  cdb633         CALL 33B6             
  50C9  cd7823         CALL 2378             
  50CC  cd5555         CALL 5555             
  50CF  cd1835         CALL 3518             ; _ABS_MOVFROP1_SET_D
  50D2  cd5423         CALL 2354             
  50D5  cdd053         CALL 53D0             
  50D8  c2b00e         JP NZ,0EB0            
  50DB  cd0434         CALL 3404             
  50DE  c3f321         JP 21F3               

L03_50E1:
  50E1  f5             PUSH AF               
  50E2  df             RST 18                
  50E3  f1             POP AF                
  50E4  fe07           CP 07                 
  50E6  d2b40e         JP NC,0EB4            
  50E9  fe05           CP 05                 
  50EB  3804           JR C,50F1             
  50ED  2020           JR NZ,510F            
  50EF  1818           JR 5109               

L03_50F1:      ; vient de 03:50EB
  50F1  fe03           CP 03                 
  50F3  2808           JR Z,50FD             
  50F5  300c           JR NC,5103            
  50F7  2a5dc5         LD HL,(C55D)          
  50FA  cd5222         CALL 2252             
L03_50FD:      ; vient de 03:50F3
  50FD  2a5fc5         LD HL,(C55F)          
  5100  cd5222         CALL 2252             
L03_5103:      ; vient de 03:50F5
  5103  cdc711         CALL 11C7             ; _op1set1
  5106  cd4f22         CALL 224F             
L03_5109:      ; vient de 03:50EF
  5109  cdc711         CALL 11C7             ; _op1set1
  510C  cd4f22         CALL 224F             
L03_510F:      ; vient de 03:50ED
  510F  010400         LD BC,0004            
  5112  cd4244         CALL 4442             
  5115  cd0a34         CALL 340A             
  5118  cdf021         CALL 21F0             
L03_511B:      ; vient de 03:513F, 03:514B, 03:5158, 03:5165, 03:5172
  511B  cd384c         CALL 4C38             
  511E  c3384c         JP 4C38               

L03_5121:      ; vient de 03:5139, 03:515F, 03:516C
  5121  f5             PUSH AF               
  5122  fe01           CP 01                 
  5124  cc9222         CALL Z,2292           
  5127  cd7451         CALL 5174             
  512A  f1             POP AF                
  512B  fe01           CP 01                 
  512D  c0             RET NZ                
  512E  cd2d24         CALL 242D             
  5131  af             XOR A                 
  5132  77             LD (HL),A             
  5133  c9             RET                   

L03_5134:
  5134  fe03           CP 03                 
  5136  d2b40e         JP NC,0EB4            
L03_5139:      ; vient de 00:34CA
  5139  cd2151         CALL 5121             
  513C  cd1034         CALL 3410             
  513F  18da           JR 511B               

L03_5141:
  5141  fe02           CP 02                 
  5143  200a           JR NZ,514F            
L03_5145:      ; vient de 00:34D0
  5145  cd7451         CALL 5174             
  5148  cd1634         CALL 3416             
  514B  18ce           JR 511B               

L03_514D:
  514D  fe02           CP 02                 
L03_514F:      ; vient de 03:5143
  514F  c2b40e         JP NZ,0EB4            
L03_5152:      ; vient de 00:34D6
  5152  cd7451         CALL 5174             
  5155  cd1c34         CALL 341C             
  5158  18c1           JR 511B               

L03_515A:
  515A  fe03           CP 03                 
  515C  d2b40e         JP NC,0EB4            
L03_515F:      ; vient de 00:34DC
  515F  cd2151         CALL 5121             
  5162  cd2234         CALL 3422             
  5165  18b4           JR 511B               

L03_5167:
  5167  fe03           CP 03                 
  5169  d2b40e         JP NC,0EB4            
L03_516C:      ; vient de 00:34E2
  516C  cd2151         CALL 5121             
  516F  cd2834         CALL 3428             
  5172  18a7           JR 511B               

L03_5174:      ; vient de 03:5127, 03:5145, 03:5152
  5174  df             RST 18                
  5175  cd2022         CALL 2220             
  5178  0602           LD B,02               
L03_517A:      ; vient de 03:519F
  517A  cd0f22         CALL 220F             ; _RAM_PAGE_1
  517D  c5             PUSH BC               
  517E  11f6ff         LD DE,FFF6            
  5181  19             ADD HL,DE             
  5182  e5             PUSH HL               
  5183  e7             RST 20                
  5184  cdd10f         CALL 0FD1             
  5187  fe02           CP 02                 
  5189  dab00e         JP C,0EB0             
  518C  cd3f1a         CALL 1A3F             
  518F  d7             RST 10                
  5190  e61f           AND 1F                
  5192  fe04           CP 04                 
  5194  c2b00e         JP NZ,0EB0            
  5197  eb             EX DE,HL              
  5198  78             LD A,B                
  5199  cd943d         CALL 3D94             
  519C  e1             POP HL                
  519D  c1             POP BC                
  519E  d5             PUSH DE               
  519F  10d9           DJNZ 517A             
  51A1  d1             POP DE                
  51A2  e1             POP HL                
  51A3  b7             OR A                  
  51A4  ed52           SBC HL,DE             
  51A6  c2b80e         JP NZ,0EB8            
  51A9  7a             LD A,D                
  51AA  b3             OR E                  
  51AB  c0             RET NZ                
  51AC  c3bc0e         JP 0EBC               

L03_51AF:
  51AF  cdc351         CALL 51C3             
  51B2  cd2e34         CALL 342E             
  51B5  1821           JR 51D8               

  51B7  060c           LD B,0C               
  51B9  1817           JR 51D2               

  51BB  060b           LD B,0B               
  51BD  1813           JR 51D2               

  51BF  0609           LD B,09               
  51C1  180f           JR 51D2               

L03_51C3:      ; vient de 03:51AF, 03:51D2
  51C3  f5             PUSH AF               
  51C4  af             XOR A                 
  51C5  321cc3         LD (C31C),A           
  51C8  3230c3         LD (C330),A           
  51CB  3226c3         LD (C326),A           
  51CE  f1             POP AF                
  51CF  c9             RET                   

L03_51D0:
  51D0  0600           LD B,00               
L03_51D2:      ; 9 références
  51D2  cdc351         CALL 51C3             
  51D5  cd3434         CALL 3434             
L03_51D8:      ; vient de 03:51B5
  51D8  c34852         JP 5248               

L03_51DB:
  51DB  0601           LD B,01               
  51DD  18f3           JR 51D2               

L03_51DF:
  51DF  0602           LD B,02               
  51E1  18ef           JR 51D2               

L03_51E3:
  51E3  0603           LD B,03               
  51E5  18eb           JR 51D2               

L03_51E7:
  51E7  0605           LD B,05               
  51E9  18e7           JR 51D2               

L03_51EB:
  51EB  0606           LD B,06               
  51ED  18e3           JR 51D2               

L03_51EF:
  51EF  0607           LD B,07               
  51F1  18df           JR 51D2               

L03_51F3:
  51F3  e1             POP HL                
  51F4  c35a56         JP 565A               

L03_51F7:
  51F7  cd3a34         CALL 343A             
  51FA  c34852         JP 5248               

L03_51FD:
  51FD  37             SCF                   
  51FE  1801           JR 5201               

L03_5200:
  5200  b7             OR A                  
L03_5201:      ; vient de 03:51FE
  5201  0601           LD B,01               
  5203  1806           JR 520B               

L03_5205:
  5205  37             SCF                   
  5206  1801           JR 5209               

L03_5208:
  5208  b7             OR A                  
L03_5209:      ; vient de 03:5206
  5209  0600           LD B,00               
L03_520B:      ; vient de 03:5203
  520B  cd4034         CALL 3440             
  520E  1838           JR 5248               

L03_5210:
  5210  3efc           LD A,FC               
  5212  180a           JR 521E               

L03_5214:
  5214  3efd           LD A,FD               
  5216  1806           JR 521E               

L03_5218:
  5218  3eef           LD A,EF               
  521A  1802           JR 521E               

L03_521C:
  521C  3ef2           LD A,F2               
L03_521E:      ; vient de 03:5212, 03:5216, 03:521A
  521E  2a21ce         LD HL,(CE21)          
  5221  cdda6b         CALL 6BDA             
  5224  1822           JR 5248               

L03_5226:
  5226  fe02           CP 02                 
  5228  2010           JR NZ,523A            
  522A  3efb           LD A,FB               
  522C  83             ADD A,E               
  522D  f5             PUSH AF               
  522E  df             RST 18                
  522F  cd3f44         CALL 443F             
  5232  f1             POP AF                
  5233  cd4634         CALL 3446             
  5236  1810           JR 5248               

L03_5238:      ; Fix, arguments évalués : un entier de 0 à 11, rangé en D148h
  5238  fe01           CP 01                 
L03_523A:      ; 6 références
  523A  c2b40e         JP NZ,0EB4            
  523D  cd4d52         CALL 524D             
  5240  fe0c           CP 0C                 
  5242  d29c0e         JP NC,0E9C            
  5245  3248d1         LD (D148),A           
L03_5248:      ; 29 références
  5248  fdcb0786       RES 0,(IY+7)          
  524C  c9             RET                   

L03_524D:      ; vient de 00:34EE, 03:523D, 03:52BC, 03:52C3
  524D  3a89c0         LD A,(C089)           ; _OP1
  5250  e61f           AND 1F                
  5252  c2b00e         JP NZ,0EB0            
  5255  3293c0         LD (C093),A           ; _OP1EXT
  5258  3a8cc0         LD A,(C08C)           ; _OP1M
  525B  b7             OR A                  
  525C  c8             RET Z                 
  525D  ed5b8ac0       LD DE,(C08A)          ; _OP1EXPM
  5261  2101fc         LD HL,FC01            
  5264  ed52           SBC HL,DE             
  5266  da9c0e         JP C,0E9C             
  5269  cd7614         CALL 1476             
  526C  c29c0e         JP NZ,0E9C            
  526F  cdda3c         CALL 3CDA             ; _CONVOP1
  5272  c9             RET                   

L03_5273:
  5273  fe04           CP 04                 
  5275  20c3           JR NZ,523A            
  5277  df             RST 18                
  5278  010400         LD BC,0004            
  527B  cd4244         CALL 4442             
  527E  cd4c34         CALL 344C             
  5281  180e           JR 5291               

L03_5283:
  5283  fe03           CP 03                 
  5285  20b3           JR NZ,523A            
  5287  df             RST 18                
  5288  010300         LD BC,0003            
  528B  cd4244         CALL 4442             
  528E  cd5234         CALL 3452             
L03_5291:      ; vient de 03:5281, 03:52A1, 03:52B0
  5291  c34852         JP 5248               

L03_5294:
  5294  fe01           CP 01                 
  5296  20a2           JR NZ,523A            
  5298  cdd10f         CALL 0FD1             
  529B  c2b00e         JP NZ,0EB0            
  529E  cd5834         CALL 3458             
  52A1  18ee           JR 5291               

L03_52A3:
  52A3  fe01           CP 01                 
  52A5  2093           JR NZ,523A            
  52A7  cdd10f         CALL 0FD1             
  52AA  c2b00e         JP NZ,0EB0            
  52AD  cd5e34         CALL 345E             
  52B0  18df           JR 5291               

L03_52B2:
  52B2  fe03           CP 03                 
  52B4  2084           JR NZ,523A            
  52B6  cdaa10         CALL 10AA             ; _OP1TOOP3
  52B9  cddb21         CALL 21DB             
  52BC  cd4d52         CALL 524D             
  52BF  f5             PUSH AF               
  52C0  cddb21         CALL 21DB             
  52C3  cd4d52         CALL 524D             
  52C6  e1             POP HL                
  52C7  6f             LD L,A                
  52C8  e5             PUSH HL               
  52C9  cde910         CALL 10E9             ; _OP3TOOP1
  52CC  e1             POP HL                
  52CD  cd5a7f         CALL 7F5A             
  52D0  c34852         JP 5248               

L03_52D3:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:748B
  52D3  cdf642         CALL 42F6             
  52D6  cd2878         CALL 7828             
  52D9  cd6434         CALL 3464             
  52DC  210f00         LD HL,000F            
  52DF  cd131f         CALL 1F13             
  52E2  eb             EX DE,HL              
  52E3  78             LD A,B                
  52E4  3220c8         LD (C820),A           
  52E7  2221c8         LD (C821),HL          
  52EA  cd943d         CALL 3D94             
  52ED  110f00         LD DE,000F            
  52F0  cd6a34         CALL 346A             
  52F3  21c153         LD HL,53C1            
  52F6  cd410f         CALL 0F41             
  52F9  2a93d2         LD HL,(D293)          
  52FC  e5             PUSH HL               
  52FD  af             XOR A                 
  52FE  3241d0         LD (D041),A           
L03_5301:      ; vient de 03:5385
  5301  cd0476         CALL 7604             
  5304  cdc753         CALL 53C7             
  5307  af             XOR A                 
  5308  3293c0         LD (C093),A           ; _OP1EXT
  530B  cd9916         CALL 1699             
  530E  cd6a14         CALL 146A             
  5311  c29c0e         JP NZ,0E9C            
  5314  e1             POP HL                
  5315  e5             PUSH HL               
  5316  2293d2         LD (D293),HL          
  5319  cdda3c         CALL 3CDA             ; _CONVOP1
  531C  210f00         LD HL,000F            
  531F  cd0701         CALL 0107             
  5322  da9c0e         JP C,0E9C             
  5325  f5             PUSH AF               
  5326  47             LD B,A                
  5327  3a41d0         LD A,(D041)           
  532A  b8             CP B                  
  532B  3004           JR NC,5331            
  532D  78             LD A,B                
  532E  3241d0         LD (D041),A           
L03_5331:      ; vient de 03:532B
  5331  78             LD A,B                
  5332  87             ADD A,A               
  5333  87             ADD A,A               
  5334  87             ADD A,A               
  5335  1600           LD D,00               
  5337  5f             LD E,A                
  5338  21c1cf         LD HL,CFC1            
  533B  19             ADD HL,DE             
  533C  7e             LD A,(HL)             
  533D  b7             OR A                  
  533E  c2a40e         JP NZ,0EA4            
  5341  cd0476         CALL 7604             
  5344  cdc753         CALL 53C7             
  5347  fe0c           CP 0C                 
  5349  c2b00e         JP NZ,0EB0            
  534C  d7             RST 10                
  534D  eb             EX DE,HL              
  534E  78             LD A,B                
  534F  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  5352  f1             POP AF                
  5353  32c0c0         LD (C0C0),A           ; _OP6
  5356  cd7034         CALL 3470             
  5359  e1             POP HL                
  535A  e5             PUSH HL               
  535B  2293d2         LD (D293),HL          
  535E  cdbf76         CALL 76BF             
  5361  fe32           CP 32                 
  5363  caa40e         JP Z,0EA4             
  5366  cd3b77         CALL 773B             
  5369  3a20c8         LD A,(C820)           
  536C  ed5b21c8       LD DE,(C821)          
  5370  2ac0c0         LD HL,(C0C0)          ; _OP6
  5373  2600           LD H,00               
  5375  cd3836         CALL 3638             
  5378  cd1835         CALL 3518             ; _ABS_MOVFROP1_SET_D
  537B  cd8377         CALL 7783             
  537E  280b           JR Z,538B             
  5380  cd6e5a         CALL 5A6E             
  5383  fe2f           CP 2F                 
  5385  ca0153         JP Z,5301             
  5388  cd4d43         CALL 434D             
L03_538B:      ; vient de 03:537E
  538B  cd7634         CALL 3476             
  538E  b7             OR A                  
  538F  cae90e         JP Z,0EE9             
  5392  5f             LD E,A                
  5393  1600           LD D,00               
  5395  3a42d0         LD A,(D042)           
  5398  fe02           CP 02                 
  539A  3e00           LD A,00               
  539C  3805           JR C,53A3             
  539E  3e05           LD A,05               
  53A0  2801           JR Z,53A3             
  53A2  87             ADD A,A               
L03_53A3:      ; vient de 03:539C, 03:53A0
  53A3  83             ADD A,E               
  53A4  5f             LD E,A                
  53A5  cd5555         CALL 5555             
  53A8  eb             EX DE,HL              
  53A9  cd9c38         CALL 389C             
  53AC  d1             POP DE                
  53AD  1b             DEC DE                
  53AE  cd7c34         CALL 347C             
  53B1  cd670f         CALL 0F67             
  53B4  210000         LD HL,0000            
  53B7  e5             PUSH HL               
  53B8  e5             PUSH HL               
  53B9  cdb07b         CALL 7BB0             
  53BC  eb             EX DE,HL              
  53BD  47             LD B,A                
  53BE  c3a149         JP 49A1               

L03_53C1:      ; reprise après une erreur, filet posé en 03:52F3
  53C1  cddc3d         CALL 3DDC             
  53C4  c3160f         JP 0F16               

L03_53C7:      ; vient de 00:3CD4, 03:473F, 03:5304, 03:5344
  53C7  cdb07b         CALL 7BB0             
  53CA  cdce18         CALL 18CE             ; _inc_ptr_ahl
  53CD  cd2743         CALL 4327             
L03_53D0:      ; 10 références
  53D0  cd1458         CALL 5814             
  53D3  cd1a17         CALL 171A             
  53D6  c3d10f         JP 0FD1               

L03_53D9:      ; rend dans A et HL les trois octets rangés en _ABS_DEST_ADDR (C395h) ; 10 références
  53D9  3a95c3         LD A,(C395)           ; _ABS_DEST_ADDR
  53DC  2a96c3         LD HL,(C396)          
  53DF  c9             RET                   

L03_53E0:      ; vient de 03:474D, 03:4A2E
  53E0  e5             PUSH HL               
  53E1  d7             RST 10                
  53E2  e1             POP HL                
  53E3  d8             RET C                 
  53E4  e5             PUSH HL               
  53E5  eb             EX DE,HL              
  53E6  78             LD A,B                
  53E7  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
  53EA  e1             POP HL                
  53EB  1189c0         LD DE,C089            ; adresse de _OP1
  53EE  46             LD B,(HL)             
  53EF  04             INC B                 
  53F0  04             INC B                 
L03_53F1:      ; vient de 03:53F8
  53F1  1a             LD A,(DE)             
  53F2  e6df           AND DF                
  53F4  be             CP (HL)               
  53F5  c0             RET NZ                
  53F6  23             INC HL                
  53F7  13             INC DE                
  53F8  10f7           DJNZ 53F1             
  53FA  c9             RET                   

  53FB  db 06h,00h

  53FD  db "CBLGET"

  5403  db 07h

; table de pointeurs vers du code
  5404  dw 4300h        ; L03_4300
  5406  dw 4C42h        ; L03_4C42
  5408  dw 4553h        ; L03_4553
  540A  dw 444Eh        ; L03_444E

L03_540C:      ; exécute la commande Get
  540C  cdf642         CALL 42F6             
  540F  af             XOR A                 
  5410  f5             PUSH AF               
L03_5411:      ; vient de 03:4757
  5411  cd1077         CALL 7710             
  5414  f5             PUSH AF               
  5415  d7             RST 10                
  5416  3814           JR C,542C             
  5418  e61e           AND 1E                
  541A  280d           JR Z,5429             
  541C  fe08           CP 08                 
  541E  384b           JR C,546B             
  5420  2804           JR Z,5426             
  5422  fe12           CP 12                 
  5424  3803           JR C,5429             
L03_5426:      ; vient de 03:5420
  5426  c3b00e         JP 0EB0               

L03_5429:      ; vient de 03:541A, 03:5424
  5429  f1             POP AF                
  542A  180b           JR 5437               

L03_542C:      ; vient de 03:5416
  542C  3e1e           LD A,1E               
  542E  3289c0         LD (C089),A           ; _OP1
  5431  f1             POP AF                
  5432  fe10           CP 10                 
  5434  cac00e         JP Z,0EC0             
L03_5437:      ; vient de 03:542A, 03:546F
  5437  f1             POP AF                
  5438  2005           JR NZ,543F            
  543A  cd4643         CALL 4346             
  543D  1806           JR 5445               

L03_543F:      ; vient de 03:5438
  543F  cd8377         CALL 7783             
  5442  c2a40e         JP NZ,0EA4            
L03_5445:      ; vient de 03:543D
  5445  215454         LD HL,5454            
  5448  cd410f         CALL 0F41             
  544B  cd8234         CALL 3482             
  544E  cd670f         CALL 0F67             
  5451  c34852         JP 5248               

L03_5454:      ; reprise après une erreur, filet posé en 03:5445
  5454  216254         LD HL,5462            
  5457  cd410f         CALL 0F41             
  545A  3e01           LD A,01               
  545C  cd423e         CALL 3E42             
  545F  cd670f         CALL 0F67             
L03_5462:      ; reprise après une erreur, filet posé en 03:5454
  5462  f3             DI                    
  5463  fdcb1296       RES 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
  5467  fb             EI                    
  5468  c34852         JP 5248               

L03_546B:      ; vient de 03:541E
  546B  47             LD B,A                
  546C  f1             POP AF                
  546D  fe10           CP 10                 
  546F  20c6           JR NZ,5437            
  5471  c5             PUSH BC               
  5472  cd4f22         CALL 224F             
  5475  cdbf76         CALL 76BF             
  5478  f1             POP AF                
  5479  f5             PUSH AF               
  547A  cd2a55         CALL 552A             
  547D  f1             POP AF                
  547E  d5             PUSH DE               
  547F  fe04           CP 04                 
  5481  2849           JR Z,54CC             
  5483  fe06           CP 06                 
  5485  2805           JR Z,548C             
  5487  110100         LD DE,0001            
  548A  1816           JR 54A2               

L03_548C:      ; vient de 03:5485
  548C  cd8377         CALL 7783             
L03_548F:      ; vient de 03:549D
  548F  cab40e         JP Z,0EB4             
  5492  fe2f           CP 2F                 
  5494  c2a40e         JP NZ,0EA4            
  5497  cd6e5a         CALL 5A6E             
  549A  cd8377         CALL 7783             
  549D  28f0           JR Z,548F             
  549F  cd2a55         CALL 552A             
L03_54A2:      ; vient de 03:548A
  54A2  c1             POP BC                
  54A3  51             LD D,C                
  54A4  f1             POP AF                
  54A5  cd0555         CALL 5505             
  54A8  7c             LD A,H                
  54A9  ba             CP D                  
  54AA  dabc0e         JP C,0EBC             
  54AD  7d             LD A,L                
  54AE  bb             CP E                  
  54AF  dabc0e         JP C,0EBC             
  54B2  cde054         CALL 54E0             
  54B5  3a89c0         LD A,(C089)           ; _OP1
  54B8  e61e           AND 1E                
  54BA  fe02           CP 02                 
  54BC  2005           JR NZ,54C3            
  54BE  48             LD C,B                
  54BF  0600           LD B,00               
  54C1  1817           JR 54DA               

L03_54C3:      ; vient de 03:54BC
  54C3  58             LD E,B                
  54C4  af             XOR A                 
  54C5  47             LD B,A                
  54C6  57             LD D,A                
  54C7  cddc6e         CALL 6EDC             
  54CA  1811           JR 54DD               

L03_54CC:      ; vient de 03:5481
  54CC  d1             POP DE                
  54CD  f1             POP AF                
  54CE  cd0555         CALL 5505             
  54D1  b7             OR A                  
  54D2  ed52           SBC HL,DE             
  54D4  dabc0e         JP C,0EBC             
  54D7  cde054         CALL 54E0             
L03_54DA:      ; vient de 03:54C1
  54DA  cde56e         CALL 6EE5             
L03_54DD:      ; vient de 03:54CA, 03:5503
  54DD  c34852         JP 5248               

L03_54E0:      ; vient de 03:54B2, 03:54D7
  54E0  d5             PUSH DE               
  54E1  ed5346c3       LD (C346),DE          
  54E5  3e16           LD A,16               
  54E7  323bc3         LD (C33B),A           
  54EA  3eff           LD A,FF               
  54EC  329ec0         LD (C09E),A           ; _OP2EXT
  54EF  cd9434         CALL 3494             
  54F2  cdd121         CALL 21D1             
  54F5  3a9ec0         LD A,(C09E)           ; _OP2EXT
  54F8  b7             OR A                  
  54F9  2006           JR NZ,5501            
  54FB  df             RST 18                
  54FC  cde910         CALL 10E9             ; _OP3TOOP1
  54FF  c1             POP BC                
  5500  c9             RET                   

L03_5501:      ; vient de 03:54F9
  5501  f1             POP AF                
  5502  f1             POP AF                
  5503  18d8           JR 54DD               

L03_5505:      ; vient de 03:54A5, 03:54CE
  5505  d5             PUSH DE               
  5506  200d           JR NZ,5515            
  5508  cd8377         CALL 7783             
  550B  280b           JR Z,5518             
  550D  fe11           CP 11                 
  550F  c2a40e         JP NZ,0EA4            
  5512  cd6e5a         CALL 5A6E             
L03_5515:      ; vient de 03:5506
  5515  cd4643         CALL 4346             
L03_5518:      ; vient de 03:550B
  5518  cd5423         CALL 2354             
  551B  d7             RST 10                
  551C  eb             EX DE,HL              
  551D  78             LD A,B                
  551E  22f8c9         LD (C9F8),HL          
  5521  32f7c9         LD (C9F7),A           
  5524  cd943d         CALL 3D94             
  5527  eb             EX DE,HL              
  5528  d1             POP DE                
  5529  c9             RET                   

L03_552A:      ; vient de 03:547A, 03:549F
  552A  2a93d2         LD HL,(D293)          
  552D  e5             PUSH HL               
  552E  f5             PUSH AF               
  552F  cdfe75         CALL 75FE             
  5532  cdd053         CALL 53D0             
  5535  c2b00e         JP NZ,0EB0            
  5538  f1             POP AF                
  5539  fe04           CP 04                 
  553B  200f           JR NZ,554C            
  553D  af             XOR A                 
  553E  3293c0         LD (C093),A           ; _OP1EXT
  5541  cd6a14         CALL 146A             
  5544  c2bc0e         JP NZ,0EBC            
  5547  cdda3c         CALL 3CDA             ; _CONVOP1
  554A  1804           JR 5550               

L03_554C:      ; vient de 03:553B
  554C  af             XOR A                 
  554D  cd9a34         CALL 349A             
L03_5550:      ; vient de 03:554A
  5550  e1             POP HL                
  5551  2293d2         LD (D293),HL          
  5554  c9             RET                   

L03_5555:      ; rend dans A et HL les trois octets rangés en C820h ; vient de 03:43A4, 03:50CC, 03:53A5
  5555  3a20c8         LD A,(C820)           
  5558  2a21c8         LD HL,(C821)          
  555B  c9             RET                   

L03_555C:      ; vient de 00:34F4, 03:7307, 03:797F
  555C  cdce18         CALL 18CE             ; _inc_ptr_ahl
  555F  cdce18         CALL 18CE             ; _inc_ptr_ahl
  5562  c9             RET                   

  5563  db 00h,17h,FCh,60h,22h,13h,67h,00h,00h,00h   ; nombre 6.0221367e23

  556D  db 00h,E9h,FBh,13h,80h,65h,80h,00h,00h,00h   ; nombre 1.380658e-23

  5577  db 00h,09h,FCh,89h,87h,55h,17h,87h,36h,82h   ; nombre 8.9875517873682e9

  5581  db 00h,EDh,FBh,16h,02h,17h,73h,30h,00h,00h   ; nombre 1.60217733e-19

  558B  db 00h,00h,FCh,83h,14h,51h,00h,00h,00h,00h   ; nombre 8.31451e0

  5595  db 00h,F5h,FBh,66h,72h,59h,00h,00h,00h,00h   ; nombre 6.67259e-11

  559F  db 00h,00h,FCh,98h,06h,65h,00h,00h,00h,00h   ; nombre 9.80665e0

  55A9  db 00h,E1h,FBh,91h,09h,38h,97h,00h,00h,00h   ; nombre 9.1093897e-31

  55B3  db 00h,E5h,FBh,16h,72h,62h,31h,00h,00h,00h   ; nombre 1.6726231e-27

  55BD  db 00h,E5h,FBh,16h,74h,92h,86h,00h,00h,00h   ; nombre 1.6749286e-27

  55C7  db 00h,FAh,FBh,12h,56h,63h,70h,61h,43h,59h   ; nombre 1.2566370614359e-6

  55D1  db 00h,F4h,FBh,88h,54h,18h,78h,17h,62h,04h   ; nombre 8.8541878176204e-12

  55DB  db 00h,DEh,FBh,66h,26h,07h,55h,00h,00h,00h   ; nombre 6.6260755e-34

  55E5  db 00h,08h,FCh,29h,97h,92h,45h,80h,00h,00h   ; nombre 2.99792458e8

  55EF  db 00h,E5h,FBh,16h,60h,54h,02h,00h,00h,00h   ; nombre 1.6605402e-27

  55F9  db 00h,00h,FCh,27h,18h,28h,18h,28h,45h,90h   ; nombre 2.718281828459e0

L03_5603:      ; vient de 03:42D0
  5603  cd2b57         CALL 572B             
  5606  cd4a57         CALL 574A             
  5609  2010           JR NZ,561B            
L03_560B:      ; vient de 03:5610
  560B  cdcd41         CALL 41CD             
  560E  feda           CP DA                 
  5610  28f9           JR Z,560B             
L03_5612:      ; 6 références
  5612  cdf321         CALL 21F3             
L03_5615:      ; vient de 03:568B
  5615  cd3c57         CALL 573C             
  5618  c3af69         JP 69AF               

L03_561B:      ; vient de 03:5609
  561B  cdef57         CALL 57EF             
L03_561E:      ; vient de 03:563A
  561E  fe01           CP 01                 
  5620  3006           JR NC,5628            
L03_5622:      ; vient de 03:5644, 03:570D, 03:571A
  5622  cdf321         CALL 21F3             
  5625  c33c57         JP 573C               

L03_5628:      ; vient de 03:5620
  5628  2803           JR Z,562D             
  562A  c3a40e         JP 0EA4               

L03_562D:      ; vient de 03:5628
  562D  c5             PUSH BC               
  562E  cd5423         CALL 2354             
  5631  cd4a57         CALL 574A             
  5634  e1             POP HL                
  5635  28db           JR Z,5612             
  5637  cdf357         CALL 57F3             
  563A  18e2           JR 561E               

L03_563C:      ; vient de 03:42DD
  563C  cd2b57         CALL 572B             
  563F  cdef57         CALL 57EF             
L03_5642:      ; vient de 03:5658
  5642  fe01           CP 01                 
  5644  38dc           JR C,5622             
  5646  2803           JR Z,564B             
  5648  c3a40e         JP 0EA4               

L03_564B:      ; vient de 03:5646
  564B  c5             PUSH BC               
  564C  cd5423         CALL 2354             
  564F  cd4a57         CALL 574A             
  5652  e1             POP HL                
  5653  20bd           JR NZ,5612            
  5655  cdf357         CALL 57F3             
  5658  18e8           JR 5642               

L03_565A:      ; vient de 03:51F4
  565A  fe04           CP 04                 
  565C  2809           JR Z,5667             
  565E  fe03           CP 03                 
  5660  c2b40e         JP NZ,0EB4            
  5663  df             RST 18                
  5664  cdc711         CALL 11C7             ; _op1set1
L03_5667:      ; vient de 03:565C
  5667  cd0c35         CALL 350C             
  566A  cd2e57         CALL 572E             
  566D  cd2523         CALL 2325             
  5670  cd8223         CALL 2382             
  5673  cd4a22         CALL 224A             
  5676  cdcf62         CALL 62CF             
  5679  cddc56         CALL 56DC             
  567C  3810           JR C,568E             
L03_567E:      ; vient de 03:5683
  567E  cdcd41         CALL 41CD             
  5681  feda           CP DA                 
  5683  28f9           JR Z,567E             
L03_5685:      ; vient de 03:56C7
  5685  112800         LD DE,0028            
  5688  cd0222         CALL 2202             
  568B  c31556         JP 5615               

L03_568E:      ; vient de 03:567C
  568E  cdef57         CALL 57EF             
L03_5691:      ; vient de 03:56DA
  5691  fe01           CP 01                 
  5693  3009           JR NC,569E            
  5695  112800         LD DE,0028            
  5698  cd0222         CALL 2202             
  569B  c33c57         JP 573C               

L03_569E:      ; vient de 03:5693
  569E  2803           JR Z,56A3             
  56A0  c3a40e         JP 0EA4               

L03_56A3:      ; vient de 03:569E
  56A3  c5             PUSH BC               
  56A4  cd4f23         CALL 234F             
  56A7  cd2523         CALL 2325             
  56AA  cdec16         CALL 16EC             
  56AD  cd9916         CALL 1699             
  56B0  c5             PUSH BC               
  56B1  d5             PUSH DE               
  56B2  eb             EX DE,HL              
  56B3  78             LD A,B                
  56B4  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
  56B7  cd7e10         CALL 107E             ; _OP1TOOP4
  56BA  f7             RST 30                
  56BB  cd1611         CALL 1116             ; _OP1TOOP5
  56BE  e1             POP HL                
  56BF  f1             POP AF                
  56C0  cd1835         CALL 3518             ; _ABS_MOVFROP1_SET_D
  56C3  cddc56         CALL 56DC             
  56C6  e1             POP HL                
  56C7  30bc           JR NC,5685            
  56C9  e5             PUSH HL               
  56CA  cd9010         CALL 1090             ; _OP4TOOP2
  56CD  cde410         CALL 10E4             ; _OP5TOOP1
  56D0  cd1910         CALL 1019             
  56D3  caa00e         JP Z,0EA0             
  56D6  e1             POP HL                
  56D7  cdf357         CALL 57F3             
  56DA  18b5           JR 5691               

L03_56DC:      ; vient de 03:5679, 03:56C3
  56DC  cd4f23         CALL 234F             
  56DF  cdd915         CALL 15D9             
  56E2  37             SCF                   
  56E3  f5             PUSH AF               
  56E4  cd7023         CALL 2370             
  56E7  cd1910         CALL 1019             
  56EA  2002           JR NZ,56EE            
  56EC  f1             POP AF                
  56ED  c9             RET                   

L03_56EE:      ; vient de 03:56EA
  56EE  3804           JR C,56F4             
  56F0  f1             POP AF                
  56F1  2803           JR Z,56F6             
  56F3  c9             RET                   

L03_56F4:      ; vient de 03:56EE
  56F4  f1             POP AF                
  56F5  c8             RET Z                 
L03_56F6:      ; vient de 03:56F1
  56F6  af             XOR A                 
  56F7  c9             RET                   

L03_56F8:      ; vient de 03:42B7
  56F8  cd2b57         CALL 572B             
  56FB  cd4a57         CALL 574A             
  56FE  2015           JR NZ,5715            
  5700  cdcd41         CALL 41CD             
  5703  feda           CP DA                 
  5705  c21256         JP NZ,5612            
  5708  cdef57         CALL 57EF             
  570B  fe01           CP 01                 
  570D  da2256         JP C,5622             
  5710  ca1256         JP Z,5612             
  5713  1813           JR 5728               

L03_5715:      ; vient de 03:56FE
  5715  cdef57         CALL 57EF             
  5718  fe01           CP 01                 
  571A  da2256         JP C,5622             
  571D  ca1256         JP Z,5612             
  5720  cdcd41         CALL 41CD             
  5723  feda           CP DA                 
  5725  c21256         JP NZ,5612            
L03_5728:      ; vient de 03:5713
  5728  c3a40e         JP 0EA4               

L03_572B:      ; vient de 03:5603, 03:563C, 03:56F8
  572B  cd4f22         CALL 224F             
L03_572E:      ; vient de 03:566A
  572E  ed4b95d2       LD BC,(D295)          
  5732  cd4421         CALL 2144             
  5735  2a93d2         LD HL,(D293)          
  5738  2295d2         LD (D295),HL          
  573B  c9             RET                   

L03_573C:      ; vient de 03:5615, 03:5625, 03:569B
  573C  2a95d2         LD HL,(D295)          
  573F  2293d2         LD (D293),HL          
  5742  cd7121         CALL 2171             
  5745  ed4395d2       LD (D295),BC          
  5749  c9             RET                   

L03_574A:      ; vient de 03:5606, 03:5631, 03:564F, 03:56FB
  574A  cd1458         CALL 5814             
  574D  cd1a17         CALL 171A             
  5750  cd9916         CALL 1699             
  5753  c36014         JP 1460               

L03_5756:      ; vient de 00:31BE
  5756  3a59c5         LD A,(C559)           
  5759  cd1c31         CALL 311C             
L03_575C:      ; vient de 00:31C4
  575C  210000         LD HL,0000            
  575F  2225ce         LD (CE25),HL          
  5762  2a93d2         LD HL,(D293)          
  5765  e5             PUSH HL               
  5766  cdf159         CALL 59F1             
  5769  218c57         LD HL,578C            
  576C  cd410f         CALL 0F41             
  576F  cd1458         CALL 5814             
  5772  cd670f         CALL 0F67             
  5775  cdf321         CALL 21F3             
  5778  cd7121         CALL 2171             
  577B  e1             POP HL                
L03_577C:      ; vient de 00:367A
  577C  2189c0         LD HL,C089            ; adresse de _OP1
  577F  cbae           RES 5,(HL)            
  5781  cd0b00         CALL 000B             
  5784  2817           JR Z,579D             
  5786  cdd10f         CALL 0FD1             
  5789  c8             RET Z                 
  578A  1811           JR 579D               

L03_578C:      ; reprise après une erreur, filet posé en 03:5769
  578C  fdcb149e       RES 3,(IY+20)         
  5790  e67f           AND 7F                
  5792  fe07           CP 07                 
  5794  3048           JR NC,57DE            
  5796  cdb559         CALL 59B5             
  5799  d1             POP DE                
  579A  cd7c34         CALL 347C             
L03_579D:      ; vient de 03:5784, 03:578A
  579D  2189c0         LD HL,C089            ; adresse de _OP1
  57A0  cbee           SET 5,(HL)            
  57A2  fdcb0786       RES 0,(IY+7)          
  57A6  c9             RET                   

L03_57A7:      ; vient de 00:31CA
  57A7  cdf159         CALL 59F1             
  57AA  21c857         LD HL,57C8            
  57AD  cd410f         CALL 0F41             
  57B0  cd2231         CALL 3122             
  57B3  210000         LD HL,0000            
  57B6  2225ce         LD (CE25),HL          
  57B9  cd0858         CALL 5808             
  57BC  cd670f         CALL 0F67             
  57BF  cdf321         CALL 21F3             
  57C2  cd7121         CALL 2171             
  57C5  c31a17         JP 171A               

L03_57C8:      ; reprise après une erreur, filet posé en 03:57AA
  57C8  47             LD B,A                
  57C9  3ab4c1         LD A,(C1B4)           
  57CC  fe19           CP 19                 
  57CE  280e           JR Z,57DE             
  57D0  fdcb1666       BIT 4,(IY+22)         
  57D4  2008           JR NZ,57DE            
  57D6  78             LD A,B                
  57D7  e67f           AND 7F                
  57D9  fe06           CP 06                 
  57DB  ccb559         CALL Z,59B5           
L03_57DE:      ; vient de 03:5794, 03:57CE, 03:57D4
  57DE  c3160f         JP 0F16               

L03_57E1:      ; vient de 03:57EF, 03:59F1
  57E1  f5             PUSH AF               
  57E2  cdb77b         CALL 7BB7             
  57E5  eb             EX DE,HL              
  57E6  47             LD B,A                
  57E7  cdb07b         CALL 7BB0             
  57EA  b7             OR A                  
  57EB  ed52           SBC HL,DE             
  57ED  f1             POP AF                
  57EE  c9             RET                   

L03_57EF:      ; vient de 03:561B, 03:563F, 03:568E, 03:5708, 03:5715
  57EF  cde157         CALL 57E1             
  57F2  23             INC HL                
L03_57F3:      ; vient de 03:5637, 03:5655, 03:56D7
  57F3  eb             EX DE,HL              
  57F4  cdb77b         CALL 7BB7             
  57F7  19             ADD HL,DE             
  57F8  ce00           ADC A,00              
  57FA  cd2743         CALL 4327             
  57FD  cd2117         CALL 1721             
  5800  42             LD B,D                
  5801  4b             LD C,E                
  5802  cd4421         CALL 2144             
  5805  c1             POP BC                
  5806  183f           JR 5847               

L03_5808:      ; vient de 03:57B9
  5808  fdcb0246       BIT 0,(IY+2)          ; plotflags/grfmodeflags
  580C  2806           JR Z,5814             
  580E  3a55c5         LD A,(C555)           
  5811  b7             OR A                  
  5812  2803           JR Z,5817             
L03_5814:      ; 8 références
  5814  cd5b5a         CALL 5A5B             
L03_5817:      ; vient de 00:3DB2, 03:5812, 03:6062
  5817  cdff59         CALL 59FF             
  581A  c1             POP BC                
  581B  cd4421         CALL 2144             
  581E  013e59         LD BC,593E            
  5821  1824           JR 5847               

L03_5823:      ; vient de 00:31D0
  5823  cda516         CALL 16A5             
L03_5826:      ; vient de 00:31D6
  5826  af             XOR A                 
  5827  32dec9         LD (C9DE),A           
  582A  fdcb1a9e       RES 3,(IY+26)         
  582E  fdcb1aa6       RES 4,(IY+26)         
  5832  cd5b5a         CALL 5A5B             
L03_5835:      ; vient de 00:3938
  5835  cdff59         CALL 59FF             
  5838  c1             POP BC                
  5839  cd4421         CALL 2144             
  583C  c1             POP BC                
  583D  cd4421         CALL 2144             
  5840  c1             POP BC                
  5841  cd4421         CALL 2144             
  5844  013659         LD BC,5936            
L03_5847:      ; vient de 03:5806, 03:5821
  5847  cd4421         CALL 2144             
  584A  fdcb2446       BIT 0,(IY+36)         
  584E  2803           JR Z,5853             
  5850  cd2831         CALL 3128             
L03_5853:      ; vient de 03:584E, 03:68B2
  5853  fdcb17ae       RES 5,(IY+23)         
  5857  fdcb0786       RES 0,(IY+7)          
  585B  3e00           LD A,00               
  585D  cd7a21         CALL 217A             
  5860  210100         LD HL,0001            
  5863  2221ce         LD (CE21),HL          
  5866  cdca76         CALL 76CA             
  5869  fe8e           CP 8E                 
  586B  2019           JR NZ,5886            
  586D  f5             PUSH AF               
  586E  cde276         CALL 76E2             
  5871  fe27           CP 27                 
L03_5873:      ; vient de 03:5878
  5873  caa40e         JP Z,0EA4             
  5876  fe28           CP 28                 
  5878  28f9           JR Z,5873             
  587A  fe29           CP 29                 
  587C  e1             POP HL                
  587D  7c             LD A,H                
  587E  2006           JR NZ,5886            
  5880  cd6e5a         CALL 5A6E             
  5883  cdbf76         CALL 76BF             
L03_5886:      ; boucle de l'interpréteur : lit un jeton et le trie par plage de codes ; vient de 03:586B, 03:587E, 03:6960
  5886  fdcb19be       RES 7,(IY+25)         
  588A  cd8977         CALL 7789             
  588D  ca7b68         JP Z,687B             
  5890  fdcb1d66       BIT 4,(IY+29)         
  5894  280a           JR Z,58A0             
  5896  f5             PUSH AF               
  5897  af             XOR A                 
  5898  323dd1         LD (D13D),A           
  589B  fdcb1da6       RES 4,(IY+29)         
  589F  f1             POP AF                
L03_58A0:      ; vient de 03:5894
  58A0  fe44           CP 44                 
  58A2  ca795a         JP Z,5A79             
  58A5  fe0b           CP 0B                 
  58A7  ca4d69         JP Z,694D             
  58AA  dafe74         JP C,74FE             
  58AD  fe0d           CP 0D                 
  58AF  ca315d         JP Z,5D31             
  58B2  dae05c         JP C,5CE0             
  58B5  fe0f           CP 0F                 
  58B7  ca565d         JP Z,5D56             
  58BA  da425d         JP C,5D42             
  58BD  fe11           CP 11                 
  58BF  ca5a69         JP Z,695A             
  58C2  da6369         JP C,6963             
  58C5  fe2d           CP 2D                 
  58C7  ca995c         JP Z,5C99             
  58CA  da0769         JP C,6907             
  58CD  fe32           CP 32                 
  58CF  da5a69         JP C,695A             
  58D2  fe3e           CP 3E                 
  58D4  cab568         JP Z,68B5             
  58D7  da9c5d         JP C,5D9C             
  58DA  fe40           CP 40                 
  58DC  ca5a69         JP Z,695A             
  58DF  da8169         JP C,6981             
  58E2  fe44           CP 44                 
  58E4  dad65a         JP C,5AD6             
  58E7  fe4c           CP 4C                 
  58E9  ca8874         JP Z,7488             
  58EC  daf068         JP C,68F0             
  58EF  fe50           CP 50                 
  58F1  da9074         JP C,7490             
  58F4  fe56           CP 56                 
  58F6  da5a69         JP C,695A             
  58F9  fe60           CP 60                 
  58FB  daca74         JP C,74CA             
  58FE  fe62           CP 62                 
  5900  da5a69         JP C,695A             
  5903  fe6e           CP 6E                 
  5905  ca7568         JP Z,6875             
  5908  dac874         JP C,74C8             
  590B  fe72           CP 72                 
  590D  da5a69         JP C,695A             
  5910  fe80           CP 80                 
  5912  dac174         JP C,74C1             
  5915  fe82           CP 82                 
  5917  da5a69         JP C,695A             
  591A  fea0           CP A0                 
  591C  daa474         JP C,74A4             
  591F  fed8           CP D8                 
  5921  dab569         JP C,69B5             
  5924  fef0           CP F0                 
  5926  da9674         JP C,7496             
  5929  fef2           CP F2                 
  592B  da5a69         JP C,695A             
  592E  feff           CP FF                 
  5930  da9474         JP C,7494             
L03_5933:      ; lève l'erreur 7 « SYNTAX » ; vient de 03:59A5
  5933  c3a40e         JP 0EA4               

  5936  cd7121         CALL 2171             
  5939  c5             PUSH BC               
  593A  cd7121         CALL 2171             
  593D  c5             PUSH BC               
  593E  cd7121         CALL 2171             
  5941  c5             PUSH BC               
  5942  fdcb075e       BIT 3,(IY+7)          
  5946  2824           JR Z,596C             
  5948  cd777b         CALL 7B77             
  594B  201f           JR NZ,596C            
  594D  cdb621         CALL 21B6             
  5950  cd6839         CALL 3968             
  5953  cdb621         CALL 21B6             
  5956  fdcb0756       BIT 2,(IY+7)          
  595A  2806           JR Z,5962             
  595C  cd6e39         CALL 396E             
  595F  cdb621         CALL 21B6             
L03_5962:      ; vient de 03:595A
  5962  cd6239         CALL 3962             
  5965  37             SCF                   
  5966  f5             PUSH AF               
  5967  cddb21         CALL 21DB             
  596A  1809           JR 5975               

L03_596C:      ; vient de 03:5946, 03:594B
  596C  af             XOR A                 
  596D  f5             PUSH AF               
  596E  cdd121         CALL 21D1             
  5971  df             RST 18                
  5972  cde910         CALL 10E9             ; _OP3TOOP1
L03_5975:      ; vient de 03:596A
  5975  cdb859         CALL 59B8             
  5978  f1             POP AF                
  5979  d2b621         JP NC,21B6            
  597C  cd7439         CALL 3974             
  597F  df             RST 18                
  5980  fdcb0756       BIT 2,(IY+7)          
  5984  2804           JR Z,598A             
  5986  cd8039         CALL 3980             
  5989  df             RST 18                
L03_598A:      ; vient de 03:5984
  598A  cd7a39         CALL 397A             
  598D  df             RST 18                
  598E  c9             RET                   

L03_598F:      ; vient de 00:31DC
  598F  f5             PUSH AF               
  5990  e5             PUSH HL               
  5991  cdff59         CALL 59FF             
  5994  cdb07b         CALL 7BB0             
  5997  cdd718         CALL 18D7             ; _dec_ptr_ahl
  599A  cd2743         CALL 4327             
  599D  cd814c         CALL 4C81             
  59A0  f5             PUSH AF               
  59A1  cdbf76         CALL 76BF             
  59A4  b7             OR A                  
  59A5  208c           JR NZ,5933            
  59A7  c1             POP BC                
  59A8  e1             POP HL                
  59A9  f1             POP AF                
  59AA  cd734c         CALL 4C73             
  59AD  1806           JR 59B5               

L03_59AF:      ; fonction 13h de la page 03h : relève les variables de l'équation nommée dans OP1 (écran « eqn: » du solveur), par la fonction 14h ; vient de 00:31E2
  59AF  cdff59         CALL 59FF             
  59B2  cd2a79         CALL 792A             
L03_59B5:      ; vient de 03:4802, 03:5796, 03:57DB, 03:59AD, 03:7952
  59B5  cddb21         CALL 21DB             
L03_59B8:      ; vient de 00:3DC4, 03:48ED, 03:5975
  59B8  cd7121         CALL 2171             
  59BB  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  59BE  b7             OR A                  
  59BF  282a           JR Z,59EB             
  59C1  c5             PUSH BC               
  59C2  d7             RST 10                
  59C3  eb             EX DE,HL              
  59C4  d1             POP DE                
  59C5  3006           JR NC,59CD            
  59C7  af             XOR A                 
  59C8  328ac0         LD (C08A),A           ; _OP1EXPM
  59CB  181e           JR 59EB               

L03_59CD:      ; vient de 03:59C5
  59CD  d5             PUSH DE               
  59CE  cd2d5a         CALL 5A2D             
  59D1  d1             POP DE                
  59D2  3218ce         LD (CE18),A           
  59D5  2219ce         LD (CE19),HL          
  59D8  f5             PUSH AF               
  59D9  eb             EX DE,HL              
  59DA  19             ADD HL,DE             
  59DB  ce00           ADC A,00              
  59DD  cd2743         CALL 4327             
  59E0  f1             POP AF                
  59E1  eb             EX DE,HL              
L03_59E2:      ; vient de 03:5A2B
  59E2  09             ADD HL,BC             
  59E3  ce00           ADC A,00              
  59E5  cdd718         CALL 18D7             ; _dec_ptr_ahl
  59E8  cd2e31         CALL 312E             
L03_59EB:      ; vient de 03:59BF, 03:59CB
  59EB  110ece         LD DE,CE0E            
  59EE  c39a11         JP 119A               ; _MOVFROP1

L03_59F1:      ; 6 références
  59F1  cde157         CALL 57E1             
  59F4  44             LD B,H                
  59F5  4d             LD C,L                
  59F6  cd4421         CALL 2144             
  59F9  210ece         LD HL,CE0E            
  59FC  c35222         JP 2252               

L03_59FF:      ; lance le programme nommé dans OP1 : UNDEFINED s'il manque, conversion en jetons si besoin ; vient de 03:5817, 03:5835, 03:5991, 03:59AF
  59FF  d7             RST 10                
  5A00  dac00e         JP C,0EC0             
  5A03  e61f           AND 1F                
  5A05  cd4c17         CALL 174C             
  5A08  2809           JR Z,5A13             
  5A0A  fe12           CP 12                 
  5A0C  c2a40e         JP NZ,0EA4            
  5A0F  cd3431         CALL 3134             
  5A12  d7             RST 10                
L03_5A13:      ; vient de 03:5A08, 03:79D3
  5A13  cd1b5e         CALL 5E1B             
  5A16  cdf159         CALL 59F1             
  5A19  f5             PUSH AF               
  5A1A  cd5e3d         CALL 3D5E             
  5A1D  47             LD B,A                
  5A1E  f1             POP AF                
  5A1F  cd2d5a         CALL 5A2D             
  5A22  3218ce         LD (CE18),A           
  5A25  2219ce         LD (CE19),HL          
  5A28  cd2743         CALL 4327             
  5A2B  18b5           JR 59E2               

L03_5A2D:      ; vient de 03:59CE, 03:5A1F
  5A2D  e61f           AND 1F                
  5A2F  fe12           CP 12                 
  5A31  f5             PUSH AF               
  5A32  78             LD A,B                
  5A33  cd943d         CALL 3D94             
  5A36  4b             LD C,E                
  5A37  42             LD B,D                
  5A38  57             LD D,A                
  5A39  f1             POP AF                
  5A3A  7a             LD A,D                
  5A3B  c8             RET Z                 
  5A3C  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  5A3F  fe24           CP 24                 
  5A41  7a             LD A,D                
  5A42  c0             RET NZ                
  5A43  f5             PUSH AF               
  5A44  e5             PUSH HL               
  5A45  cd211c         CALL 1C21             ; _GETB_AHL
  5A48  b7             OR A                  
  5A49  280d           JR Z,5A58             
  5A4B  c603           ADD A,03              
L03_5A4D:      ; vient de 03:5A59
  5A4D  5f             LD E,A                
  5A4E  e1             POP HL                
  5A4F  f1             POP AF                
L03_5A50:      ; vient de 03:5A55
  5A50  cdce18         CALL 18CE             ; _inc_ptr_ahl
  5A53  0b             DEC BC                
  5A54  1d             DEC E                 
  5A55  20f9           JR NZ,5A50            
  5A57  c9             RET                   

L03_5A58:      ; vient de 03:5A49
  5A58  3c             INC A                 
  5A59  18f2           JR 5A4D               

L03_5A5B:      ; vient de 00:31E8, 03:5814, 03:5832
  5A5B  fdcb17ae       RES 5,(IY+23)         
  5A5F  fd360600       LD (IY+6),00          
  5A63  fd360700       LD (IY+7),00          
L03_5A67:      ; vient de 00:3DB8, 03:6068, 03:68A8
  5A67  fd7e0a         LD A,(IY+10)          
  5A6A  fd770b         LD (IY+11),A          
  5A6D  c9             RET                   

L03_5A6E:      ; range B:DE comme position courante (CE1Bh, CE1Ch) ; 31 références
  5A6E  f5             PUSH AF               
  5A6F  78             LD A,B                
  5A70  321bce         LD (CE1B),A           
  5A73  ed531cce       LD (CE1C),DE          
  5A77  f1             POP AF                
  5A78  c9             RET                   

L03_5A79:      ; vient de 03:58A2
  5A79  cd126a         CALL 6A12             
  5A7C  cd145b         CALL 5B14             
  5A7F  cdca76         CALL 76CA             
  5A82  fe27           CP 27                 
  5A84  203c           JR NZ,5AC2            
  5A86  cde276         CALL 76E2             
  5A89  b7             OR A                  
  5A8A  2833           JR Z,5ABF             
  5A8C  cd0e11         CALL 110E             ; _OP1TOOP6
  5A8F  cd145b         CALL 5B14             
  5A92  cd275c         CALL 5C27             
  5A95  cda439         CALL 39A4             ; _FPDIV
  5A98  cdd210         CALL 10D2             ; _OP6TOOP2
  5A9B  f7             RST 30                
  5A9C  cde276         CALL 76E2             
  5A9F  b7             OR A                  
  5AA0  281d           JR Z,5ABF             
  5AA2  cd0e11         CALL 110E             ; _OP1TOOP6
  5AA5  cd145b         CALL 5B14             
  5AA8  cd275c         CALL 5C27             
  5AAB  34             INC (HL)              
  5AAC  34             INC (HL)              
  5AAD  3e36           LD A,36               
  5AAF  3297c0         LD (C097),A           ; _OP2M
  5AB2  cda439         CALL 39A4             ; _FPDIV
  5AB5  cdd210         CALL 10D2             ; _OP6TOOP2
  5AB8  f7             RST 30                
  5AB9  cde276         CALL 76E2             
  5ABC  b7             OR A                  
  5ABD  2052           JR NZ,5B11            
L03_5ABF:      ; vient de 03:5A8A, 03:5AA0
  5ABF  cd6e5a         CALL 5A6E             
L03_5AC2:      ; 12 références
  5AC2  fdcb07c6       SET 0,(IY+7)          
  5AC6  fdcb075e       BIT 3,(IY+7)          
  5ACA  ca5d69         JP Z,695D             
  5ACD  cd777b         CALL 7B77             
  5AD0  ccd26c         CALL Z,6CD2           
  5AD3  c35d69         JP 695D               

L03_5AD6:      ; vient de 03:58E4
  5AD6  f5             PUSH AF               
  5AD7  cd126a         CALL 6A12             
  5ADA  f1             POP AF                
  5ADB  fe42           CP 42                 
  5ADD  280a           JR Z,5AE9             
  5ADF  380f           JR C,5AF0             
  5AE1  cd3a31         CALL 313A             ; _getky
  5AE4  cd1e11         CALL 111E             ; _OP2TOOP1
  5AE7  18d9           JR 5AC2               

L03_5AE9:      ; vient de 03:5ADD
  5AE9  3e04           LD A,04               
  5AEB  cdf814         CALL 14F8             
  5AEE  18d2           JR 5AC2               

L03_5AF0:      ; vient de 03:5ADF
  5AF0  cdea76         CALL 76EA             
  5AF3  fe0b           CP 0B                 
  5AF5  2805           JR Z,5AFC             
  5AF7  cd2e37         CALL 372E             ; _RANDOM
  5AFA  18c6           JR 5AC2               

L03_5AFC:      ; vient de 03:5AF5
  5AFC  cd0a5b         CALL 5B0A             
  5AFF  cd8f21         CALL 218F             
  5B02  cdb621         CALL 21B6             
  5B05  cd4031         CALL 3140             
  5B08  18b8           JR 5AC2               

L03_5B0A:      ; 23 références
  5B0A  cd8377         CALL 7783             
  5B0D  c8             RET Z                 
L03_5B0E:      ; vient de 03:6998, 03:699D, 03:77BE, 03:787E
  5B0E  cd6e5a         CALL 5A6E             
L03_5B11:      ; vient de 03:5ABD, 03:5B31
  5B11  c3a40e         JP 0EA4               

L03_5B14:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:5A7C, 03:5A8F, 03:5AA5
  5B14  cd2112         CALL 1221             ; _OP1SET0
  5B17  21fffb         LD HL,FBFF            
  5B1A  228ac0         LD (C08A),HL          ; _OP1EXPM
  5B1D  cdbf76         CALL 76BF             
  5B20  fe1b           CP 1B                 
  5B22  2859           JR Z,5B7D             
L03_5B24:      ; vient de 03:5B5C
  5B24  2189c0         LD HL,C089            ; adresse de _OP1
  5B27  b7             OR A                  
  5B28  cad15b         JP Z,5BD1             
  5B2B  fe05           CP 05                 
  5B2D  3876           JR C,5BA5             
  5B2F  fe0a           CP 0A                 
  5B31  38de           JR C,5B11             
  5B33  fe10           CP 10                 
  5B35  381f           JR C,5B56             
  5B37  fe1a           CP 1A                 
  5B39  2866           JR Z,5BA1             
  5B3B  fe1b           CP 1B                 
  5B3D  2841           JR Z,5B80             
  5B3F  fe27           CP 27                 
  5B41  cae35b         JP Z,5BE3             
  5B44  fe2e           CP 2E                 
  5B46  2831           JR Z,5B79             
  5B48  fe30           CP 30                 
  5B4A  2812           JR Z,5B5E             
  5B4C  3828           JR C,5B76             
  5B4E  fe3a           CP 3A                 
  5B50  3024           JR NC,5B76            
  5B52  cb76           BIT 6,(HL)            
  5B54  2037           JR NZ,5B8D            
L03_5B56:      ; vient de 03:5B35, 03:5B69
  5B56  cd365c         CALL 5C36             
L03_5B59:      ; 6 références
  5B59  cdbc76         CALL 76BC             
  5B5C  18c6           JR 5B24               

L03_5B5E:      ; vient de 03:5B4A
  5B5E  cb76           BIT 6,(HL)            
  5B60  202b           JR NZ,5B8D            
  5B62  3a8cc0         LD A,(C08C)           ; _OP1M
  5B65  e6f0           AND F0                
  5B67  3e30           LD A,30               
  5B69  20eb           JR NZ,5B56            
  5B6B  cb7e           BIT 7,(HL)            
  5B6D  28ea           JR Z,5B59             
  5B6F  cdff15         CALL 15FF             
  5B72  cb5c           BIT 3,H               
  5B74  20e3           JR NZ,5B59            
L03_5B76:      ; vient de 03:5B4C, 03:5B50, 03:5B9D, 03:5BAA
  5B76  c3a40e         JP 0EA4               

L03_5B79:      ; vient de 03:5B46
  5B79  cbfe           SET 7,(HL)            
  5B7B  18dc           JR 5B59               

L03_5B7D:      ; vient de 03:5B22
  5B7D  cd345c         CALL 5C34             
L03_5B80:      ; vient de 03:5B3D
  5B80  210000         LD HL,0000            
  5B83  2294c0         LD (C094),HL          ; _OP2
  5B86  3e40           LD A,40               
  5B88  3289c0         LD (C089),A           ; _OP1
  5B8B  18cc           JR 5B59               

L03_5B8D:      ; vient de 03:5B54, 03:5B60
  5B8D  34             INC (HL)              
  5B8E  2195c0         LD HL,C095            ; adresse de _OP2EXPM
  5B91  ed6f           RLD                   
  5B93  2b             DEC HL                
  5B94  ed6f           RLD                   
  5B96  3a89c0         LD A,(C089)           ; _OP1
  5B99  e60f           AND 0F                
  5B9B  fe04           CP 04                 
  5B9D  28d7           JR Z,5B76             
  5B9F  18b8           JR 5B59               

L03_5BA1:      ; vient de 03:5B39
  5BA1  cbee           SET 5,(HL)            
  5BA3  18b4           JR 5B59               

L03_5BA5:      ; vient de 03:5B2D
  5BA5  f5             PUSH AF               
  5BA6  cdbf76         CALL 76BF             
  5BA9  b7             OR A                  
  5BAA  20ca           JR NZ,5B76            
  5BAC  2189c0         LD HL,C089            ; adresse de _OP1
  5BAF  f1             POP AF                
  5BB0  fe04           CP 04                 
  5BB2  2817           JR Z,5BCB             
  5BB4  fe02           CP 02                 
  5BB6  280d           JR Z,5BC5             
  5BB8  fe01           CP 01                 
  5BBA  2027           JR NZ,5BE3            
L03_5BBC:      ; vient de 03:5BE1
  5BBC  1611           LD D,11               
  5BBE  1e03           LD E,03               
L03_5BC0:      ; vient de 03:5BC9, 03:5BCF
  5BC0  cd5c5c         CALL 5C5C             
  5BC3  184d           JR 5C12               

L03_5BC5:      ; vient de 03:5BB6, 03:5BDB
  5BC5  1677           LD D,77               
  5BC7  1e02           LD E,02               
  5BC9  18f5           JR 5BC0               

L03_5BCB:      ; vient de 03:5BB2, 03:5BD5
  5BCB  16ff           LD D,FF               
  5BCD  1e01           LD E,01               
  5BCF  18ef           JR 5BC0               

L03_5BD1:      ; vient de 03:5B28
  5BD1  fdcb0a56       BIT 2,(IY+10)         ; fmtflags
  5BD5  20f4           JR NZ,5BCB            
  5BD7  fdcb0a5e       BIT 3,(IY+10)         ; fmtflags
  5BDB  20e8           JR NZ,5BC5            
  5BDD  fdcb0a66       BIT 4,(IY+10)         ; fmtflags
  5BE1  20d9           JR NZ,5BBC            
L03_5BE3:      ; vient de 03:5B41, 03:5BBA
  5BE3  110099         LD DE,9900            
  5BE6  cd625c         CALL 5C62             
  5BE9  2189c0         LD HL,C089            ; adresse de _OP1
  5BEC  cb76           BIT 6,(HL)            
  5BEE  281e           JR Z,5C0E             
  5BF0  3a8cc0         LD A,(C08C)           ; _OP1M
  5BF3  e6f0           AND F0                
  5BF5  2817           JR Z,5C0E             
  5BF7  2195c0         LD HL,C095            ; adresse de _OP2EXPM
  5BFA  cdae15         CALL 15AE             
  5BFD  2189c0         LD HL,C089            ; adresse de _OP1
  5C00  cb6e           BIT 5,(HL)            
  5C02  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  5C05  2016           JR NZ,5C1D            
  5C07  19             ADD HL,DE             
  5C08  da900e         JP C,0E90             
L03_5C0B:      ; vient de 03:5C20
  5C0B  228ac0         LD (C08A),HL          ; _OP1EXPM
L03_5C0E:      ; vient de 03:5BEE, 03:5BF5, 03:5C25
  5C0E  af             XOR A                 
  5C0F  3289c0         LD (C089),A           ; _OP1
L03_5C12:      ; vient de 03:5BC3
  5C12  3a8cc0         LD A,(C08C)           ; _OP1M
  5C15  e6f0           AND F0                
  5C17  cc2112         CALL Z,1221           ; _OP1SET0
  5C1A  c31216         JP 1612               

L03_5C1D:      ; vient de 03:5C05
  5C1D  af             XOR A                 
  5C1E  ed52           SBC HL,DE             
  5C20  30e9           JR NC,5C0B            
  5C22  328cc0         LD (C08C),A           ; _OP1M
  5C25  18e7           JR 5C0E               

L03_5C27:      ; vient de 00:31F4, 03:5A92, 03:5AA8
  5C27  cd1c12         CALL 121C             ; _OP2SET0
  5C2A  3e60           LD A,60               
  5C2C  3297c0         LD (C097),A           ; _OP2M
  5C2F  2195c0         LD HL,C095            ; adresse de _OP2EXPM
  5C32  34             INC (HL)              
  5C33  c9             RET                   

L03_5C34:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:5B7D
  5C34  3e01           LD A,01               
L03_5C36:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:5B56
  5C36  e60f           AND 0F                
  5C38  47             LD B,A                
  5C39  2189c0         LD HL,C089            ; adresse de _OP1
  5C3C  7e             LD A,(HL)             
  5C3D  cb67           BIT 4,A               
  5C3F  2012           JR NZ,5C53            
  5C41  e60f           AND 0F                
  5C43  34             INC (HL)              
  5C44  4f             LD C,A                
  5C45  78             LD A,B                
  5C46  0600           LD B,00               
  5C48  218cc0         LD HL,C08C            ; adresse de _OP1M
  5C4B  cb39           SRL C                 
  5C4D  d45012         CALL NC,1250          
  5C50  09             ADD HL,BC             
  5C51  86             ADD A,(HL)            
  5C52  77             LD (HL),A             
L03_5C53:      ; vient de 03:5C3F
  5C53  2189c0         LD HL,C089            ; adresse de _OP1
  5C56  cb7e           BIT 7,(HL)            
  5C58  c0             RET NZ                
  5C59  c30716         JP 1607               

L03_5C5C:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:5BC0
  5C5C  7e             LD A,(HL)             
  5C5D  fe40           CP 40                 
  5C5F  d2a40e         JP NC,0EA4            
L03_5C62:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:5BE6
  5C62  218cc0         LD HL,C08C            ; adresse de _OP1M
  5C65  0608           LD B,08               
L03_5C67:      ; vient de 03:5C77
  5C67  7e             LD A,(HL)             
  5C68  ba             CP D                  
  5C69  280b           JR Z,5C76             
  5C6B  d2a80e         JP NC,0EA8            
  5C6E  0f             RRCA                  
  5C6F  0f             RRCA                  
  5C70  0f             RRCA                  
  5C71  0f             RRCA                  
  5C72  ba             CP D                  
  5C73  d2a80e         JP NC,0EA8            
L03_5C76:      ; vient de 03:5C69
  5C76  23             INC HL                
  5C77  10ee           DJNZ 5C67             
  5C79  7b             LD A,E                
  5C7A  b7             OR A                  
  5C7B  c8             RET Z                 
  5C7C  ed4b8ac0       LD BC,(C08A)          ; _OP1EXPM
L03_5C80:      ; vient de 03:5C8F
  5C80  210ffc         LD HL,FC0F            
  5C83  af             XOR A                 
  5C84  ed42           SBC HL,BC             
  5C86  2809           JR Z,5C91             
  5C88  da900e         JP C,0E90             
  5C8B  cd6912         CALL 1269             
  5C8E  03             INC BC                
  5C8F  18ef           JR 5C80               

L03_5C91:      ; vient de 03:5C86
  5C91  3289c0         LD (C089),A           ; _OP1
  5C94  7b             LD A,E                
  5C95  cd4631         CALL 3146             
  5C98  c9             RET                   

L03_5C99:      ; vient de 03:58C7
  5C99  fdcb075e       BIT 3,(IY+7)          
  5C9D  c2d50e         JP NZ,0ED5            
  5CA0  cd0b00         CALL 000B             
  5CA3  c2b00e         JP NZ,0EB0            
  5CA6  110000         LD DE,0000            
L03_5CA9:      ; vient de 03:5CB5
  5CA9  d5             PUSH DE               
  5CAA  cdbf76         CALL 76BF             
  5CAD  d1             POP DE                
  5CAE  daa40e         JP C,0EA4             
  5CB1  b7             OR A                  
  5CB2  2803           JR Z,5CB7             
  5CB4  13             INC DE                
  5CB5  18f2           JR 5CA9               

L03_5CB7:      ; vient de 03:5CB2
  5CB7  eb             EX DE,HL              
  5CB8  e5             PUSH HL               
  5CB9  cd601f         CALL 1F60             
  5CBC  eb             EX DE,HL              
  5CBD  78             LD A,B                
  5CBE  cdce18         CALL 18CE             ; _inc_ptr_ahl
  5CC1  cdce18         CALL 18CE             ; _inc_ptr_ahl
  5CC4  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  5CC7  e1             POP HL                
  5CC8  af             XOR A                 
  5CC9  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  5CCC  eb             EX DE,HL              
  5CCD  cdb07b         CALL 7BB0             
  5CD0  ed52           SBC HL,DE             
  5CD2  de00           SBC A,00              
  5CD4  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  5CD7  cd643d         CALL 3D64             ; _mm_ldir
  5CDA  cddf10         CALL 10DF             ; _OP4TOOP1
  5CDD  c3c25a         JP 5AC2               

L03_5CE0:      ; vient de 03:58B2
  5CE0  fdcb075e       BIT 3,(IY+7)          
  5CE4  c2d50e         JP NZ,0ED5            
  5CE7  fdcb066e       BIT 5,(IY+6)          
  5CEB  2052           JR NZ,5D3F            
  5CED  f5             PUSH AF               
  5CEE  fdcb067e       BIT 7,(IY+6)          
  5CF2  2031           JR NZ,5D25            
  5CF4  fdcb0676       BIT 6,(IY+6)          
  5CF8  281a           JR Z,5D14             
  5CFA  fdcb06fe       SET 7,(IY+6)          
L03_5CFE:      ; vient de 03:5D2F
  5CFE  cd0b00         CALL 000B             
  5D01  203c           JR NZ,5D3F            
  5D03  cdea76         CALL 76EA             
  5D06  fe0c           CP 0C                 
  5D08  2035           JR NZ,5D3F            
  5D0A  2124ce         LD HL,CE24            
  5D0D  34             INC (HL)              
  5D0E  c2ab69         JP NZ,69AB            
  5D11  c3bc0e         JP 0EBC               

L03_5D14:      ; vient de 03:5CF8
  5D14  210000         LD HL,0000            
  5D17  2223ce         LD (CE23),HL          
  5D1A  fd7406         LD (IY+6),H           
  5D1D  fdcb06f6       SET 6,(IY+6)          
  5D21  f1             POP AF                
  5D22  c3a769         JP 69A7               

L03_5D25:      ; vient de 03:5CF2
  5D25  fdcb0676       BIT 6,(IY+6)          
  5D29  2014           JR NZ,5D3F            
  5D2B  fdcb06f6       SET 6,(IY+6)          
  5D2F  18cd           JR 5CFE               

L03_5D31:      ; vient de 03:58AF
  5D31  fdcb0676       BIT 6,(IY+6)          
  5D35  c25a69         JP NZ,695A            
  5D38  fdcb067e       BIT 7,(IY+6)          
  5D3C  c25a69         JP NZ,695A            
L03_5D3F:      ; 6 références
  5D3F  c3a40e         JP 0EA4               

L03_5D42:      ; vient de 03:58BA
  5D42  fd7e06         LD A,(IY+6)           
  5D45  e6e0           AND E0                
  5D47  20f6           JR NZ,5D3F            
  5D49  fd360600       LD (IY+6),00          
  5D4D  fdcb06ee       SET 5,(IY+6)          
  5D51  3e0e           LD A,0E               
  5D53  c37469         JP 6974               

L03_5D56:      ; vient de 03:58B7
  5D56  fdcb066e       BIT 5,(IY+6)          
  5D5A  28e3           JR Z,5D3F             
  5D5C  c35a69         JP 695A               

L03_5D5F:      ; vient de 03:5DBC
  5D5F  f1             POP AF                
  5D60  cdb07b         CALL 7BB0             
  5D63  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  5D66  2189c0         LD HL,C089            ; adresse de _OP1
  5D69  af             XOR A                 
  5D6A  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  5D6D  210500         LD HL,0005            
  5D70  cd3638         CALL 3836             
  5D73  cd1235         CALL 3512             
  5D76  cdd718         CALL 18D7             ; _dec_ptr_ahl
  5D79  cd2743         CALL 4327             
  5D7C  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  5D7F  22acd1         LD (D1AC),HL          
  5D82  2a8cc0         LD HL,(C08C)          ; _OP1M
  5D85  22aad1         LD (D1AA),HL          
  5D88  180f           JR 5D99               

L03_5D8A:      ; vient de 03:5DC0
  5D8A  f1             POP AF                
  5D8B  cdd121         CALL 21D1             
  5D8E  cdb621         CALL 21B6             
  5D91  cd4522         CALL 2245             
  5D94  160b           LD D,0B               
  5D96  cd456a         CALL 6A45             
L03_5D99:      ; vient de 03:5D88
  5D99  c35d69         JP 695D               

L03_5D9C:      ; vient de 03:58D7
  5D9C  f5             PUSH AF               
  5D9D  cd126a         CALL 6A12             
  5DA0  f1             POP AF                
  5DA1  f5             PUSH AF               
  5DA2  cd5f77         CALL 775F             
  5DA5  f1             POP AF                
  5DA6  f5             PUSH AF               
  5DA7  fe3c           CP 3C                 
  5DA9  da3a5e         JP C,5E3A             
  5DAC  2009           JR NZ,5DB7            
  5DAE  cdc019         CALL 19C0             
  5DB1  c46a7a         CALL NZ,7A6A          
  5DB4  c33a5e         JP 5E3A               

L03_5DB7:      ; vient de 03:5DAC
  5DB7  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  5DBA  fefe           CP FE                 
  5DBC  28a1           JR Z,5D5F             
  5DBE  fefd           CP FD                 
  5DC0  28c8           JR Z,5D8A             
  5DC2  fe23           CP 23                 
  5DC4  3830           JR C,5DF6             
  5DC6  fe3d           CP 3D                 
  5DC8  2868           JR Z,5E32             
  5DCA  fe33           CP 33                 
  5DCC  3806           JR C,5DD4             
  5DCE  fe36           CP 36                 
  5DD0  3865           JR C,5E37             
  5DD2  1822           JR 5DF6               

L03_5DD4:      ; vient de 03:5DCC
  5DD4  f1             POP AF                
  5DD5  cdea76         CALL 76EA             
  5DD8  fe0b           CP 0B                 
  5DDA  cab00e         JP Z,0EB0             
  5DDD  b7             OR A                  
  5DDE  200d           JR NZ,5DED            
  5DE0  cd0877         CALL 7708             
  5DE3  2008           JR NZ,5DED            
  5DE5  cde276         CALL 76E2             
  5DE8  fe3f           CP 3F                 
  5DEA  cab00e         JP Z,0EB0             
L03_5DED:      ; vient de 03:5DDE, 03:5DE3
  5DED  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  5DF0  cd7461         CALL 6174             
  5DF3  c3c25a         JP 5AC2               

L03_5DF6:      ; vient de 03:5DC4, 03:5DD2
  5DF6  cdc019         CALL 19C0             
  5DF9  c4777a         CALL NZ,7A77          
  5DFC  cdc861         CALL 61C8             
  5DFF  3282d2         LD (D282),A           
  5E02  2283d2         LD (D283),HL          
  5E05  cd1c37         CALL 371C             
  5E08  cd9361         CALL 6193             
  5E0B  caac0e         JP Z,0EAC             
  5E0E  1843           JR 5E53               

L03_5E10:      ; vient de 00:31FA, 03:5E46, 03:626A, 03:67ED
  5E10  d7             RST 10                
L03_5E11:      ; 8 références
  5E11  f5             PUSH AF               
  5E12  3e02           LD A,02               
  5E14  3282d2         LD (D282),A           
  5E17  2283d2         LD (D283),HL          
  5E1A  f1             POP AF                
L03_5E1B:      ; 7 références
  5E1B  f5             PUSH AF               
  5E1C  78             LD A,B                
  5E1D  32e7c0         LD (C0E7),A           
  5E20  ed53e8c0       LD (C0E8),DE          
  5E24  f1             POP AF                
  5E25  c9             RET                   

L03_5E26:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:5FBC, 03:5FC7, 03:5FD2
  5E26  cd5e3d         CALL 3D5E             
  5E29  eb             EX DE,HL              
  5E2A  47             LD B,A                
L03_5E2B:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; 11 références
  5E2B  2a83d2         LD HL,(D283)          
  5E2E  cd2522         CALL 2225             ; _RAM_PAGE_7
  5E31  c9             RET                   

L03_5E32:      ; vient de 03:5DC8
  5E32  cd191a         CALL 1A19             
  5E35  1803           JR 5E3A               

L03_5E37:      ; vient de 03:5DD0
  5E37  cdce33         CALL 33CE             
L03_5E3A:      ; vient de 03:5DA9, 03:5DB4, 03:5E35
  5E3A  f1             POP AF                
  5E3B  f5             PUSH AF               
  5E3C  fe32           CP 32                 
  5E3E  ccb07a         CALL Z,7AB0           
  5E41  3eff           LD A,FF               
  5E43  3289c0         LD (C089),A           ; _OP1
  5E46  cd105e         CALL 5E10             
  5E49  cd7e10         CALL 107E             ; _OP1TOOP4
  5E4C  fdcb035e       BIT 3,(IY+3)          ; graphflags
  5E50  c4137b         CALL NZ,7B13          
L03_5E53:      ; vient de 03:5E0E
  5E53  cdea76         CALL 76EA             
  5E56  fe0b           CP 0B                 
  5E58  ca6e60         JP Z,606E             
  5E5B  b7             OR A                  
  5E5C  c2fc5e         JP NZ,5EFC            
  5E5F  cd0877         CALL 7708             
  5E62  c2fc5e         JP NZ,5EFC            
  5E65  cdd10f         CALL 0FD1             
  5E68  fe12           CP 12                 
  5E6A  ca3560         JP Z,6035             
  5E6D  cde276         CALL 76E2             
  5E70  fe3f           CP 3F                 
  5E72  c2fc5e         JP NZ,5EFC            
  5E75  cd6e5a         CALL 5A6E             
  5E78  f1             POP AF                
  5E79  f5             PUSH AF               
  5E7A  fe3c           CP 3C                 
  5E7C  d2d10e         JP NC,0ED1            
  5E7F  3a89c0         LD A,(C089)           ; _OP1
  5E82  cd4d66         CALL 664D             
  5E85  cd7576         CALL 7675             
  5E88  3a89c0         LD A,(C089)           ; _OP1
  5E8B  feff           CP FF                 
  5E8D  284b           JR Z,5EDA             
  5E8F  e5             PUSH HL               
  5E90  23             INC HL                
  5E91  23             INC HL                
  5E92  eb             EX DE,HL              
  5E93  cd2b5e         CALL 5E2B             
  5E96  7e             LD A,(HL)             
  5E97  e61f           AND 1F                
  5E99  f5             PUSH AF               
  5E9A  cb76           BIT 6,(HL)            
  5E9C  c4cc00         CALL NZ,00CC          
  5E9F  cd8561         CALL 6185             
  5EA2  f1             POP AF                
  5EA3  f5             PUSH AF               
  5EA4  fe14           CP 14                 
  5EA6  2802           JR Z,5EAA             
  5EA8  3e0a           LD A,0A               
L03_5EAA:      ; vient de 03:5EA6
  5EAA  3289c0         LD (C089),A           ; _OP1
  5EAD  cda21f         CALL 1FA2             
L03_5EB0:      ; vient de 03:5EFA
  5EB0  f1             POP AF                
  5EB1  d1             POP DE                
  5EB2  f5             PUSH AF               
  5EB3  cd5e3d         CALL 3D5E             
  5EB6  cd523d         CALL 3D52             
  5EB9  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  5EBC  eb             EX DE,HL              
  5EBD  af             XOR A                 
  5EBE  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  5EC1  eb             EX DE,HL              
  5EC2  1b             DEC DE                
  5EC3  cdb07b         CALL 7BB0             
  5EC6  ed52           SBC HL,DE             
  5EC8  de00           SBC A,00              
  5ECA  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  5ECD  cd643d         CALL 3D64             ; _mm_ldir
  5ED0  e1             POP HL                
  5ED1  f1             POP AF                
  5ED2  fe3b           CP 3B                 
  5ED4  cc6766         CALL Z,6667           
  5ED7  c3c25a         JP 5AC2               

L03_5EDA:      ; équation définie par = : type 14h pour un nom de code 3Bh, 0Ah sinon ; vient de 03:5E8D
  5EDA  f1             POP AF                
  5EDB  f5             PUSH AF               
  5EDC  fe3b           CP 3B                 
  5EDE  3e0a           LD A,0A               
  5EE0  200a           JR NZ,5EEC            
  5EE2  3a8cc0         LD A,(C08C)           ; _OP1M
  5EE5  fe74           CP 74                 
  5EE7  cc0467         CALL Z,6704           
  5EEA  3e14           LD A,14               
L03_5EEC:      ; vient de 03:5EE0
  5EEC  e5             PUSH HL               
  5EED  f5             PUSH AF               
  5EEE  cd791f         CALL 1F79             ; _CREATEEQU
  5EF1  f1             POP AF                
  5EF2  77             LD (HL),A             
  5EF3  f5             PUSH AF               
  5EF4  cd115e         CALL 5E11             
  5EF7  cddf10         CALL 10DF             ; _OP4TOOP1
  5EFA  18b4           JR 5EB0               

L03_5EFC:      ; lit la valeur d'une variable désignée par son nom dans une expression ; recalcule une liste à formule (5F8Fh) ; vient de 03:5E5C, 03:5E62, 03:5E72
  5EFC  3a89c0         LD A,(C089)           ; _OP1
  5EFF  feff           CP FF                 
  5F01  caa760         JP Z,60A7             
  5F04  e61f           AND 1F                
  5F06  fe12           CP 12                 
  5F08  caa95f         JP Z,5FA9             
  5F0B  cdc019         CALL 19C0             
  5F0E  2805           JR Z,5F15             
  5F10  cd2b5e         CALL 5E2B             
  5F13  cbf6           SET 6,(HL)            
L03_5F15:      ; vient de 03:5F0E
  5F15  cd4c17         CALL 174C             
  5F18  e1             POP HL                
  5F19  204b           JR NZ,5F66            
  5F1B  7c             LD A,H                
  5F1C  fe3b           CP 3B                 
  5F1E  c26260         JP NZ,6062            
  5F21  cde276         CALL 76E2             
  5F24  fe10           CP 10                 
  5F26  c26260         JP NZ,6062            
  5F29  fdcb075e       BIT 3,(IY+7)          
  5F2D  c2d50e         JP NZ,0ED5            
  5F30  cd0201         CALL 0102             
  5F33  200a           JR NZ,5F3F            
  5F35  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  5F38  fe51           CP 51                 
  5F3A  caac0e         JP Z,0EAC             
  5F3D  181a           JR 5F59               

L03_5F3F:      ; vient de 03:5F33
  5F3F  cdc019         CALL 19C0             
  5F42  200d           JR NZ,5F51            
  5F44  fdcb035e       BIT 3,(IY+3)          ; graphflags
  5F48  c2d50e         JP NZ,0ED5            
  5F4B  fdcb1856       BIT 2,(IY+24)         ; new_grf_flgs
  5F4F  2808           JR Z,5F59             
L03_5F51:      ; vient de 03:5F42
  5F51  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  5F54  fe51           CP 51                 
  5F56  cad50e         JP Z,0ED5             
L03_5F59:      ; vient de 03:5F3D, 03:5F4F
  5F59  cd6e5a         CALL 5A6E             
  5F5C  3e87           LD A,87               
  5F5E  cd006a         CALL 6A00             
  5F61  cd4f22         CALL 224F             
  5F64  1872           JR 5FD8               

L03_5F66:      ; vient de 03:5F19
  5F66  fdcb075e       BIT 3,(IY+7)          
  5F6A  280b           JR Z,5F77             
  5F6C  cd777b         CALL 7B77             
  5F6F  2806           JR Z,5F77             
  5F71  cd7d7b         CALL 7B7D             
  5F74  cad50e         JP Z,0ED5             
L03_5F77:      ; vient de 03:5F6A, 03:5F6F
  5F77  fdcb07c6       SET 0,(IY+7)          
  5F7B  cdd10f         CALL 0FD1             
  5F7E  fe02           CP 02                 
  5F80  382a           JR C,5FAC             
  5F82  cdbe7b         CALL 7BBE             
  5F85  200b           JR NZ,5F92            
  5F87  cd6c16         CALL 166C             
  5F8A  2806           JR Z,5F92             
  5F8C  cd2b5e         CALL 5E2B             
  5F8F  cd431a         CALL 1A43             
L03_5F92:      ; vient de 03:5F85, 03:5F8A
  5F92  cdd10f         CALL 0FD1             
  5F95  fe08           CP 08                 
  5F97  dadb5f         JP C,5FDB             
  5F9A  fe0a           CP 0A                 
  5F9C  380e           JR C,5FAC             
  5F9E  fdcb075e       BIT 3,(IY+7)          
  5FA2  c2d50e         JP NZ,0ED5            
  5FA5  fe0c           CP 0C                 
  5FA7  282f           JR Z,5FD8             
L03_5FA9:      ; vient de 03:5F08
  5FA9  c3b00e         JP 0EB0               

L03_5FAC:      ; vient de 03:5F80, 03:5F9C
  5FAC  fdcb075e       BIT 3,(IY+7)          
  5FB0  2820           JR Z,5FD2             
  5FB2  cd777b         CALL 7B77             
  5FB5  201b           JR NZ,5FD2            
  5FB7  cd7d7b         CALL 7B7D             
  5FBA  280b           JR Z,5FC7             
  5FBC  cd265e         CALL 5E26             
  5FBF  cd8e67         CALL 678E             
  5FC2  cdd26c         CALL 6CD2             
  5FC5  1811           JR 5FD8               

L03_5FC7:      ; vient de 03:5FBA
  5FC7  cd265e         CALL 5E26             
  5FCA  cd8e67         CALL 678E             
  5FCD  cd016d         CALL 6D01             
  5FD0  1806           JR 5FD8               

L03_5FD2:      ; vient de 03:5FB0, 03:5FB5
  5FD2  cd265e         CALL 5E26             
  5FD5  cd8e67         CALL 678E             
L03_5FD8:      ; 7 références
  5FD8  c35d69         JP 695D               

L03_5FDB:      ; vient de 03:5F97
  5FDB  fdcb075e       BIT 3,(IY+7)          
  5FDF  283c           JR Z,601D             
  5FE1  cd777b         CALL 7B77             
  5FE4  2037           JR NZ,601D            
  5FE6  cd7d7b         CALL 7B7D             
  5FE9  2013           JR NZ,5FFE            
  5FEB  cde276         CALL 76E2             
  5FEE  fe10           CP 10                 
  5FF0  2809           JR Z,5FFB             
  5FF2  3a89c0         LD A,(C089)           ; _OP1
  5FF5  e61e           AND 1E                
  5FF7  fe04           CP 04                 
  5FF9  280a           JR Z,6005             
L03_5FFB:      ; vient de 03:5FF0, 03:6016
  5FFB  c3d50e         JP 0ED5               

L03_5FFE:      ; vient de 03:5FE9
  5FFE  cde276         CALL 76E2             
  6001  fe10           CP 10                 
  6003  281f           JR Z,6024             
L03_6005:      ; vient de 03:5FF9
  6005  cd7d7b         CALL 7B7D             
  6008  2005           JR NZ,600F            
  600A  cd016d         CALL 6D01             
  600D  18c9           JR 5FD8               

L03_600F:      ; vient de 03:6008
  600F  3a89c0         LD A,(C089)           ; _OP1
  6012  e61e           AND 1E                
  6014  fe04           CP 04                 
  6016  20e3           JR NZ,5FFB            
  6018  cdd26c         CALL 6CD2             
  601B  18bb           JR 5FD8               

L03_601D:      ; vient de 03:5FDF, 03:5FE4
  601D  cde276         CALL 76E2             
  6020  fe10           CP 10                 
  6022  207b           JR NZ,609F            
L03_6024:      ; vient de 03:6003
  6024  2ae6c9         LD HL,(C9E6)          
  6027  23             INC HL                
  6028  22e6c9         LD (C9E6),HL          
  602B  cdbf76         CALL 76BF             
L03_602E:      ; vient de 03:6088, 03:6090
  602E  162d           LD D,2D               
  6030  cd456a         CALL 6A45             
  6033  18a3           JR 5FD8               

L03_6035:      ; vient de 03:5E6A
  6035  e1             POP HL                
  6036  cd8377         CALL 7783             
  6039  c2a40e         JP NZ,0EA4            
  603C  3a3ed1         LD A,(D13E)           
  603F  fe08           CP 08                 
  6041  2806           JR Z,6049             
  6043  cd963e         CALL 3E96             
  6046  cdc23c         CALL 3CC2             
L03_6049:      ; vient de 03:6041
  6049  fdcb1776       BIT 6,(IY+23)         
  604D  200d           JR NZ,605C            
  604F  fdcb17f6       SET 6,(IY+23)         
  6053  cd1458         CALL 5814             
  6056  fdcb17b6       RES 6,(IY+23)         
  605A  1803           JR 605F               

L03_605C:      ; vient de 03:604D
  605C  cd1458         CALL 5814             
L03_605F:      ; vient de 03:605A
  605F  c35d69         JP 695D               

L03_6062:      ; vient de 03:5F1E, 03:5F26
  6062  cd1758         CALL 5817             
  6065  cd1a17         CALL 171A             
  6068  cd675a         CALL 5A67             
  606B  c35d69         JP 695D               

L03_606E:      ; vient de 03:5E58
  606E  cd8377         CALL 7783             
  6071  2822           JR Z,6095             
  6073  cdbf76         CALL 76BF             
  6076  fe10           CP 10                 
  6078  c2a40e         JP NZ,0EA4            
  607B  3a89c0         LD A,(C089)           ; _OP1
  607E  cd4d66         CALL 664D             
  6081  47             LD B,A                
  6082  f1             POP AF                
  6083  3289c0         LD (C089),A           ; _OP1
  6086  fe3b           CP 3B                 
  6088  38a4           JR C,602E             
  608A  fe3d           CP 3D                 
  608C  2004           JR NZ,6092            
  608E  cb00           RLC B                 
  6090  209c           JR NZ,602E            
L03_6092:      ; vient de 03:608C
  6092  c3d10e         JP 0ED1               

L03_6095:      ; vient de 03:6071
  6095  cd8f21         CALL 218F             
  6098  f1             POP AF                
  6099  cdda62         CALL 62DA             
  609C  c3c25a         JP 5AC2               

L03_609F:      ; vient de 03:6022
  609F  0600           LD B,00               
  60A1  cdc967         CALL 67C9             
  60A4  c35d69         JP 695D               

L03_60A7:      ; vient de 03:5F01
  60A7  f1             POP AF                
  60A8  fe3c           CP 3C                 
  60AA  2035           JR NZ,60E1            
  60AC  cdb260         CALL 60B2             
  60AF  c3c25a         JP 5AC2               

L03_60B2:      ; cherche le nom de OP1 dans la table des 32 résultats statistiques (60E4h) et lit la case correspondante ; vient de 00:320C, 03:60AC
  60B2  0620           LD B,20               
  60B4  21e460         LD HL,60E4            
L03_60B7:      ; vient de 03:60DF
  60B7  118ac0         LD DE,C08A            ; adresse de _OP1EXPM
  60BA  c5             PUSH BC               
  60BB  46             LD B,(HL)             
  60BC  04             INC B                 
L03_60BD:      ; vient de 03:60C3
  60BD  1a             LD A,(DE)             
  60BE  be             CP (HL)               
  60BF  13             INC DE                
  60C0  23             INC HL                
  60C1  2017           JR NZ,60DA            
  60C3  10f8           DJNZ 60BD             
  60C5  c1             POP BC                
  60C6  7e             LD A,(HL)             
  60C7  cd4c31         CALL 314C             
  60CA  cdc019         CALL 19C0             
  60CD  2802           JR Z,60D1             
  60CF  cbf6           SET 6,(HL)            
L03_60D1:      ; vient de 03:60CD
  60D1  e7             RST 20                
  60D2  cdd10f         CALL 0FD1             
  60D5  fe0b           CP 0B                 
  60D7  2808           JR Z,60E1             
  60D9  c9             RET                   

L03_60DA:      ; vient de 03:60C1
  60DA  48             LD C,B                
  60DB  0600           LD B,00               
  60DD  09             ADD HL,BC             
  60DE  c1             POP BC                
  60DF  10d6           DJNZ 60B7             
L03_60E1:      ; vient de 03:60AA, 03:60D7
  60E1  c3c00e         JP 0EC0               

; Noms des 32 résultats statistiques : longueur, caractères, rang de la case dans le bloc C415h
  60E4  db 01h,CBh,01h   ; x̄, rang 01h
  60E7  db 02h,C6h,78h,02h   ; Σx, rang 02h
  60EB  db 03h,C6h,78h,12h,03h   ; Σx², rang 03h
  60F0  db 02h,53h,78h,04h   ; Sx, rang 04h
  60F4  db 02h,C7h,78h,05h   ; σx, rang 05h
  60F8  db 01h,6Eh,00h   ; n, rang 00h
  60FB  db 01h,CCh,0Ah   ; ȳ, rang 0Ah
  60FE  db 02h,C6h,79h,0Bh   ; Σy, rang 0Bh
  6102  db 03h,C6h,79h,12h,0Ch   ; Σy², rang 0Ch
  6107  db 03h,C6h,78h,79h,0Fh   ; Σxy, rang 0Fh
  610C  db 02h,53h,79h,0Dh   ; Sy, rang 0Dh
  6110  db 02h,C7h,79h,0Eh   ; σy, rang 0Eh
  6114  db 04h,63h,6Fh,72h,72h,10h   ; corr, rang 10h
  611A  db 01h,61h,14h   ; a, rang 14h
  611D  db 01h,62h,15h   ; b, rang 15h
  6120  db 04h,6Dh,69h,6Eh,58h,06h   ; minX, rang 06h
  6126  db 04h,6Dh,61h,78h,58h,07h   ; maxX, rang 07h
  612C  db 04h,6Dh,69h,6Eh,59h,08h   ; minY, rang 08h
  6132  db 04h,6Dh,61h,78h,59h,09h   ; maxY, rang 09h
  6138  db 03h,4Dh,65h,64h,11h   ; Med, rang 11h
  613D  db 05h,51h,72h,74h,6Ch,31h,12h   ; Qrtl1, rang 12h
  6144  db 05h,51h,72h,74h,6Ch,33h,13h   ; Qrtl3, rang 13h
  614B  db 01h,63h,16h   ; c, rang 16h
  614E  db 01h,64h,17h   ; d, rang 17h
  6151  db 01h,65h,18h   ; e, rang 18h
  6154  db 02h,58h,31h,19h   ; X1, rang 19h
  6158  db 02h,58h,32h,1Ah   ; X2, rang 1Ah
  615C  db 02h,58h,33h,1Bh   ; X3, rang 1Bh
  6160  db 02h,59h,31h,1Ch   ; Y1, rang 1Ch
  6164  db 02h,59h,32h,1Dh   ; Y2, rang 1Dh
  6168  db 02h,59h,33h,1Eh   ; Y3, rang 1Eh
  616C  db 06h,74h,6Fh,6Ch,4Dh,65h,74h,1Fh   ; tolMet, rang 1Fh

L03_6174:      ; vient de 00:3212, 03:5DF0
  6174  d623           SUB 23                
  6176  6f             LD L,A                
  6177  2600           LD H,00               
  6179  cdbd0f         CALL 0FBD             
  617C  116355         LD DE,5563            
  617F  19             ADD HL,DE             
  6180  e7             RST 20                
  6181  c9             RET                   

L03_6182:      ; vient de 00:3218, 03:6F30
  6182  cd2b5e         CALL 5E2B             
L03_6185:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:5E9F, 03:651B
  6185  7e             LD A,(HL)             
  6186  e61f           AND 1F                
  6188  fe15           CP 15                 
  618A  c0             RET NZ                
  618B  7e             LD A,(HL)             
  618C  e6e0           AND E0                
  618E  77             LD (HL),A             
  618F  32aac0         LD (C0AA),A           ; _OP4
  6192  c9             RET                   

L03_6193:      ; vient de 00:321E, 03:5E08
  6193  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  6196  010800         LD BC,0008            
  6199  21bd61         LD HL,61BD            
  619C  cdf300         CALL 00F3             
  619F  2019           JR NZ,61BA            
  61A1  21c061         LD HL,61C0            
  61A4  010500         LD BC,0005            
  61A7  cdf800         CALL 00F8             
  61AA  200e           JR NZ,61BA            
  61AC  21c361         LD HL,61C3            
  61AF  cdfd00         CALL 00FD             
  61B2  2006           JR NZ,61BA            
  61B4  21bd61         LD HL,61BD            
  61B7  010300         LD BC,0003            
L03_61BA:      ; vient de 03:619F, 03:61AA, 03:61B2
  61BA  edb1           CPIR                  
  61BC  c9             RET                   

  61BD  db 0Fh,10h,0Bh,08h,09h,0Ah,20h,0Eh,0Fh,10h,0Bh

L03_61C8:      ; vient de 00:3224, 03:5DFC, 03:625B, 03:67B3
  61C8  cdcd61         CALL 61CD             
  61CB  af             XOR A                 
  61CC  c9             RET                   

L03_61CD:      ; adresse de la variable intégrée de numéro A, par la table 61FCh ; vient de 03:61C8
  61CD  f5             PUSH AF               
  61CE  fe36           CP 36                 
  61D0  3802           JR C,61D4             
  61D2  d613           SUB 13                
L03_61D4:      ; vient de 03:61D0
  61D4  21fc61         LD HL,61FC            
  61D7  87             ADD A,A               
  61D8  5f             LD E,A                
  61D9  1600           LD D,00               
  61DB  19             ADD HL,DE             
  61DC  cd3300         CALL 0033             
  61DF  f1             POP AF                
  61E0  fe02           CP 02                 
  61E2  d8             RET C                 
  61E3  fe08           CP 08                 
  61E5  da3300         JP C,0033             
  61E8  fe0b           CP 0B                 
  61EA  d0             RET NC                
  61EB  cd0201         CALL 0102             
  61EE  c8             RET Z                 
  61EF  d607           SUB 07                
  61F1  2189c7         LD HL,C789            
  61F4  110a00         LD DE,000A            
L03_61F7:      ; vient de 03:61F9
  61F7  19             ADD HL,DE             
  61F8  3d             DEC A                 
  61F9  20fc           JR NZ,61F7            
  61FB  c9             RET                   

; Adresse de la valeur de chaque variable intégrée, par numéro (les numéros à partir de 36h rangés 13h places plus bas)
  61FC  dw C5E2h,C600h,C561h,C567h,C55Dh,C55Fh,C563h,C565h
  620C  dw C722h,C72Ch,C736h,C6D9h,C5C4h,C59Ch,C789h,C6C5h
  621C  dw C6CFh,C5CEh,C5D8h,C5ECh,C5F6h,C5A6h,C588h,C592h
  622C  dw C5B0h,C5BAh,C6A4h,C6AEh,C63Dh,C647h,C629h,C633h
  623C  dw C77Fh,C61Fh,C615h,C903h,C90Dh,C7FCh,C806h,C7F2h
  624C  dw C6B8h,C60Ah

L03_6250:      ; range OP1 dans la variable intégrée de numéro A ; vient de 00:322A
  6250  f5             PUSH AF               
  6251  df             RST 18                
  6252  3e01           LD A,01               
  6254  32abc0         LD (C0AB),A           ; _OP4EXPM
  6257  f1             POP AF                
  6258  32acc0         LD (C0AC),A           ; _OP4EXPL
  625B  cdc861         CALL 61C8             
  625E  cd1c37         CALL 371C             
  6261  cdf662         CALL 62F6             
  6264  c9             RET                   

L03_6265:      ; vient de 00:3230
  6265  3eff           LD A,FF               
  6267  3289c0         LD (C089),A           ; _OP1
  626A  cd105e         CALL 5E10             
  626D  3a89c0         LD A,(C089)           ; _OP1
  6270  cd6366         CALL 6663             
  6273  cd7e10         CALL 107E             ; _OP1TOOP4
  6276  cd5423         CALL 2354             
  6279  3a89c0         LD A,(C089)           ; _OP1
  627C  f608           OR 08                 
  627E  3289c0         LD (C089),A           ; _OP1
  6281  c3a164         JP 64A1               

L03_6284:      ; vient de 00:3E1E, 03:4955, 03:688A, 03:7555
  6284  df             RST 18                
  6285  cd6a7b         CALL 7B6A             
  6288  1845           JR 62CF               

L03_628A:      ; vient de 00:3236
  628A  f5             PUSH AF               
  628B  df             RST 18                
  628C  f1             POP AF                
  628D  f5             PUSH AF               
  628E  cd5231         CALL 3152             
  6291  cdcf62         CALL 62CF             
  6294  f1             POP AF                
  6295  c9             RET                   

L03_6296:      ; vient de 00:32D8, 03:4181
  6296  3eff           LD A,FF               
  6298  3289c0         LD (C089),A           ; _OP1
  629B  d7             RST 10                
  629C  3e33           LD A,33               
  629E  cd115e         CALL 5E11             
  62A1  fdcb19fe       SET 7,(IY+25)         
  62A5  cdde62         CALL 62DE             
  62A8  fdcb19be       RES 7,(IY+25)         
  62AC  c9             RET                   

L03_62AD:      ; vient de 00:323C
  62AD  df             RST 18                
  62AE  cdaf16         CALL 16AF             
  62B1  181c           JR 62CF               

L03_62B3:      ; retrouve la variable θ et garde ses adresses ; vient de 00:3242
  62B3  df             RST 18                
  62B4  cdb416         CALL 16B4             
  62B7  1816           JR 62CF               

L03_62B9:      ; retrouve la variable r et garde ses adresses ; vient de 00:3248
  62B9  df             RST 18                
  62BA  cdba16         CALL 16BA             
  62BD  1810           JR 62CF               

L03_62BF:      ; retrouve la variable y et garde ses adresses ; vient de 00:324E
  62BF  df             RST 18                
  62C0  cdc616         CALL 16C6             
  62C3  180a           JR 62CF               

L03_62C5:      ; retrouve la variable t et garde ses adresses ; vient de 00:3254
  62C5  df             RST 18                
  62C6  cdcb16         CALL 16CB             
  62C9  1804           JR 62CF               

L03_62CB:      ; retrouve la variable x et garde ses adresses ; vient de 00:325A
  62CB  df             RST 18                
  62CC  cdbf16         CALL 16BF             
L03_62CF:      ; 15 références
  62CF  3eff           LD A,FF               
  62D1  3289c0         LD (C089),A           ; _OP1
  62D4  d7             RST 10                
  62D5  3e33           LD A,33               
  62D7  cd115e         CALL 5E11             
L03_62DA:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:6099
  62DA  fdcb19be       RES 7,(IY+25)         
L03_62DE:      ; vient de 03:62A5
  62DE  f5             PUSH AF               
  62DF  3a89c0         LD A,(C089)           ; _OP1
  62E2  cd4d66         CALL 664D             
  62E5  cd7e10         CALL 107E             ; _OP1TOOP4
  62E8  cd5423         CALL 2354             
  62EB  f1             POP AF                
  62EC  fe3b           CP 3B                 
  62EE  da8564         JP C,6485             
  62F1  fe3d           CP 3D                 
  62F3  c2d10e         JP NZ,0ED1            
L03_62F6:      ; vient de 03:6261
  62F6  3aabc0         LD A,(C0AB)           ; _OP4EXPM
  62F9  fe05           CP 05                 
  62FB  3a89c0         LD A,(C089)           ; _OP1
  62FE  ca7e64         JP Z,647E             
  6301  e61f           AND 1F                
  6303  c2b00e         JP NZ,0EB0            
  6306  3aacc0         LD A,(C0AC)           ; _OP4EXPL
  6309  f5             PUSH AF               
  630A  fd7e1b         LD A,(IY+27)          
  630D  f5             PUSH AF               
  630E  cd3863         CALL 6338             
  6311  c1             POP BC                
  6312  f1             POP AF                
  6313  cd0201         CALL 0102             
  6316  c8             RET Z                 
  6317  cb78           BIT 7,B               
  6319  c8             RET Z                 
  631A  fdcb1b7e       BIT 7,(IY+27)         
  631E  c0             RET NZ                
  631F  fdcb0346       BIT 0,(IY+3)          ; graphdraw (graphflags)
  6323  c8             RET Z                 
  6324  213263         LD HL,6332            
  6327  010600         LD BC,0006            
  632A  edb1           CPIR                  
  632C  c0             RET NZ                
  632D  fdcb1bfe       SET 7,(IY+27)         
  6331  c9             RET                   

  6332  db 20h,39h,08h,09h,0Ah,0Eh

L03_6338:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:630E
  6338  3aacc0         LD A,(C0AC)           ; _OP4EXPL
  633B  f5             PUSH AF               
  633C  fe36           CP 36                 
  633E  2019           JR NZ,6359            
L03_6340:      ; vient de 03:6357
  6340  cddb21         CALL 21DB             
  6343  cd5e3d         CALL 3D5E             
  6346  cdcc77         CALL 77CC             
  6349  2804           JR Z,634F             
  634B  fdcb16ce       SET 1,(IY+22)         
L03_634F:      ; vient de 03:6349
  634F  c33364         JP 6433               

L03_6352:      ; vient de 03:635D
  6352  cd6014         CALL 1460             
  6355  285e           JR Z,63B5             
  6357  18e7           JR 6340               

L03_6359:      ; vient de 03:633E
  6359  fe37           CP 37                 
  635B  3825           JR C,6382             
  635D  ca5263         JP Z,6352             
  6360  fe3a           CP 3A                 
  6362  2841           JR Z,63A5             
  6364  fe38           CP 38                 
  6366  2804           JR Z,636C             
  6368  fe39           CP 39                 
  636A  2011           JR NZ,637D            
L03_636C:      ; vient de 03:6366
  636C  cd6a14         CALL 146A             
  636F  2044           JR NZ,63B5            
  6371  3e1a           LD A,1A               
  6373  cdb817         CALL 17B8             
  6376  cd1910         CALL 1019             
  6379  303a           JR NC,63B5            
  637B  181c           JR 6399               

L03_637D:      ; vient de 03:636A
  637D  fe3d           CP 3D                 
  637F  da5164         JP C,6451             
L03_6382:      ; vient de 03:635B
  6382  fe23           CP 23                 
  6384  d2d10e         JP NC,0ED1            
  6387  fe04           CP 04                 
  6389  da2a64         JP C,642A             
  638C  fe0a           CP 0A                 
  638E  3815           JR C,63A5             
  6390  fe0e           CP 0E                 
  6392  300d           JR NC,63A1            
  6394  cd6014         CALL 1460             
  6397  281c           JR Z,63B5             
L03_6399:      ; vient de 03:637B
  6399  c32a64         JP 642A               

L03_639C:      ; vient de 00:3260
  639C  3eff           LD A,FF               
L03_639E:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:63FC
  639E  f5             PUSH AF               
  639F  1807           JR 63A8               

L03_63A1:      ; vient de 03:6392
  63A1  fe1c           CP 1C                 
  63A3  3013           JR NC,63B8            
L03_63A5:      ; vient de 03:6362, 03:638E
  63A5  cddb21         CALL 21DB             
L03_63A8:      ; vient de 03:639F
  63A8  cd0038         CALL 3800             ; _RNDGUARD
  63AB  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  63AE  111800         LD DE,0018            
  63B1  19             ADD HL,DE             
  63B2  d22d64         JP NC,642D            
L03_63B5:      ; 10 références
  63B5  c39c0e         JP 0E9C               

L03_63B8:      ; vient de 03:63A3
  63B8  217e00         LD HL,007E            
  63BB  ed5b5dc5       LD DE,(C55D)          
  63BF  0605           LD B,05               
  63C1  280d           JR Z,63D0             
  63C3  fe1d           CP 1D                 
  63C5  203e           JR NZ,6405            
  63C7  213e00         LD HL,003E            
  63CA  ed5b63c5       LD DE,(C563)          
  63CE  0607           LD B,07               
L03_63D0:      ; vient de 03:63C1
  63D0  c5             PUSH BC               
  63D1  d5             PUSH DE               
  63D2  cdd417         CALL 17D4             
  63D5  cd6014         CALL 1460             
  63D8  28db           JR Z,63B5             
  63DA  cddf15         CALL 15DF             
  63DD  20d6           JR NZ,63B5            
  63DF  ef             RST 28                
  63E0  e1             POP HL                
  63E1  cd9411         CALL 1194             ; _MOV10TOOP2
  63E4  e5             PUSH HL               
  63E5  f7             RST 30                
  63E6  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  63E9  111800         LD DE,0018            
  63EC  19             ADD HL,DE             
  63ED  38c6           JR C,63B5             
  63EF  cd1216         CALL 1612             
  63F2  e1             POP HL                
  63F3  f1             POP AF                
  63F4  ed5be8c0       LD DE,(C0E8)          
  63F8  d5             PUSH DE               
  63F9  22e8c0         LD (C0E8),HL          
  63FC  cd9e63         CALL 639E             
  63FF  e1             POP HL                
  6400  22e8c0         LD (C0E8),HL          
  6403  1825           JR 642A               

L03_6405:      ; vient de 03:63C5
  6405  fe20           CP 20                 
  6407  280c           JR Z,6415             
  6409  3015           JR NC,6420            
  640B  cdef11         CALL 11EF             ; _OP2SET1
L03_640E:      ; vient de 03:641E
  640E  cd1910         CALL 1019             
  6411  38a2           JR C,63B5             
  6413  1815           JR 642A               

L03_6415:      ; vient de 03:6407
  6415  cdef11         CALL 11EF             ; _OP2SET1
  6418  21f4fb         LD HL,FBF4            
  641B  2295c0         LD (C095),HL          ; _OP2EXPM
  641E  18ee           JR 640E               

L03_6420:      ; vient de 03:6409
  6420  cddf15         CALL 15DF             
  6423  2090           JR NZ,63B5            
  6425  cd6014         CALL 1460             
  6428  288b           JR Z,63B5             
L03_642A:      ; 6 références
  642A  cddb21         CALL 21DB             
L03_642D:      ; vient de 03:63B2
  642D  cd5e3d         CALL 3D5E             
  6430  cdcc77         CALL 77CC             
L03_6433:      ; vient de 03:634F
  6433  f5             PUSH AF               
  6434  7e             LD A,(HL)             
  6435  f5             PUSH AF               
  6436  eb             EX DE,HL              
  6437  cd9a11         CALL 119A             ; _MOVFROP1
  643A  2ae8c0         LD HL,(C0E8)          
  643D  cbb6           RES 6,(HL)            
  643F  f1             POP AF                
  6440  e640           AND 40                
  6442  280a           JR Z,644E             
  6444  cbf6           SET 6,(HL)            
  6446  f1             POP AF                
  6447  2806           JR Z,644F             
  6449  cdcc00         CALL 00CC             
  644C  1801           JR 644F               

L03_644E:      ; vient de 03:6442
  644E  f1             POP AF                
L03_644F:      ; vient de 03:6447, 03:644C
  644F  f1             POP AF                
  6450  c9             RET                   

L03_6451:      ; vient de 03:637F
  6451  cd0038         CALL 3800             ; _RNDGUARD
  6454  cd6a14         CALL 146A             
  6457  c29c0e         JP NZ,0E9C            
  645A  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  645D  1101fc         LD DE,FC01            
  6460  b7             OR A                  
  6461  ed52           SBC HL,DE             
L03_6463:      ; vient de 03:646B
  6463  d29c0e         JP NC,0E9C            
  6466  3a8cc0         LD A,(C08C)           ; _OP1M
  6469  fe90           CP 90                 
  646B  30f6           JR NC,6463            
  646D  2ae8c0         LD HL,(C0E8)          
  6470  cbb6           RES 6,(HL)            
  6472  cd1300         CALL 0013             
  6475  ccf300         CALL Z,00F3           
  6478  28b0           JR Z,642A             
  647A  cbf6           SET 6,(HL)            
  647C  18ac           JR 642A               

L03_647E:      ; vient de 03:62FE
  647E  e61e           AND 1E                
  6480  fe04           CP 04                 
  6482  c2b00e         JP NZ,0EB0            
L03_6485:      ; vient de 03:62EE
  6485  cdd10f         CALL 0FD1             
  6488  fe02           CP 02                 
  648A  3815           JR C,64A1             
  648C  fe14           CP 14                 
  648E  2805           JR Z,6495             
  6490  fe0d           CP 0D                 
  6492  d2a40e         JP NC,0EA4            
L03_6495:      ; vient de 03:648E
  6495  d7             RST 10                
  6496  dac00e         JP C,0EC0             
  6499  2286d2         LD (D286),HL          
  649C  eb             EX DE,HL              
  649D  78             LD A,B                
  649E  cd2237         CALL 3722             
L03_64A1:      ; vient de 03:6281, 03:648A
  64A1  3aaac0         LD A,(C0AA)           ; _OP4
  64A4  feff           CP FF                 
  64A6  ca2a65         JP Z,652A             
  64A9  cdd10f         CALL 0FD1             
  64AC  fe0c           CP 0C                 
  64AE  cd2b5e         CALL 5E2B             
  64B1  2066           JR NZ,6519            
  64B3  3aaac0         LD A,(C0AA)           ; _OP4
  64B6  e61f           AND 1F                
  64B8  fdcb197e       BIT 7,(IY+25)         
  64BC  285b           JR Z,6519             
  64BE  cdbe7b         CALL 7BBE             
  64C1  2056           JR NZ,6519            
  64C3  e5             PUSH HL               
  64C4  cd583d         CALL 3D58             
  64C7  cd943d         CALL 3D94             
  64CA  7a             LD A,D                
  64CB  b3             OR E                  
  64CC  e1             POP HL                
  64CD  200a           JR NZ,64D9            
  64CF  fdcb17ae       RES 5,(IY+23)         
  64D3  cdc47b         CALL 7BC4             
  64D6  c3447c         JP 7C44               

L03_64D9:      ; vient de 03:64CD
  64D9  cdb71a         CALL 1AB7             
  64DC  b7             OR A                  
  64DD  200e           JR NZ,64ED            
  64DF  cde67b         CALL 7BE6             
  64E2  f5             PUSH AF               
L03_64E3:      ; vient de 03:6517
  64E3  e5             PUSH HL               
  64E4  cdb71a         CALL 1AB7             
  64E7  3600           LD (HL),00            
  64E9  e1             POP HL                
  64EA  c33a7c         JP 7C3A               

L03_64ED:      ; vient de 03:64DD
  64ED  f5             PUSH AF               
  64EE  df             RST 18                
  64EF  cd8511         CALL 1185             ; _OP4TOOP6
  64F2  f1             POP AF                
  64F3  f5             PUSH AF               
  64F4  cda63d         CALL 3DA6             
  64F7  cdcf62         CALL 62CF             
  64FA  cd2b5e         CALL 5E2B             
  64FD  360a           LD (HL),0A            
  64FF  cd3622         CALL 2236             
  6502  f1             POP AF                
  6503  f5             PUSH AF               
  6504  cda63d         CALL 3DA6             
  6507  3e0a           LD A,0A               
  6509  3289c0         LD (C089),A           ; _OP1
  650C  d7             RST 10                
  650D  cd3431         CALL 3134             
  6510  cdc221         CALL 21C2             
  6513  cdda10         CALL 10DA             ; _OP6TOOP1
  6516  d7             RST 10                
  6517  18ca           JR 64E3               

L03_6519:      ; rangement dans une variable qui existe déjà : ancien type gardé, formule détachée, graphe à retracer si le type portait le bit 6 (657Ch) ; vient de 03:64B1, 03:64BC, 03:64C1
  6519  7e             LD A,(HL)             
  651A  f5             PUSH AF               
  651B  cd8561         CALL 6185             
  651E  cd981f         CALL 1F98             
  6521  cd9010         CALL 1090             ; _OP4TOOP2
  6524  cdc47b         CALL 7BC4             
  6527  c3b765         JP 65B7               

L03_652A:      ; vient de 03:64A6
  652A  cdd10f         CALL 0FD1             
  652D  fe14           CP 14                 
  652F  2005           JR NZ,6536            
  6531  211a66         LD HL,661A            
  6534  180b           JR 6541               

L03_6536:      ; vient de 03:652F
  6536  213366         LD HL,6633            
  6539  87             ADD A,A               
  653A  4f             LD C,A                
  653B  0600           LD B,00               
  653D  09             ADD HL,BC             
  653E  cd3300         CALL 0033             
L03_6541:      ; vient de 03:6534
  6541  e5             PUSH HL               
  6542  cddf10         CALL 10DF             ; _OP4TOOP1
  6545  cd583d         CALL 3D58             
  6548  cd943d         CALL 3D94             
  654B  eb             EX DE,HL              
  654C  c9             RET                   

L03_654D:      ; appelle la création d'une variable de type 08h (constante réelle)
  654D  cdc61e         CALL 1EC6             ; _CREATERCONST
  6550  1803           JR 6555               

L03_6552:      ; appelle la création d'une variable de type 00h (réel)
  6552  cdc01e         CALL 1EC0             ; _CREATEREAL
L03_6555:      ; vient de 03:6550
  6555  cd115e         CALL 5E11             
  6558  af             XOR A                 
  6559  f5             PUSH AF               
  655A  cddb21         CALL 21DB             
L03_655D:      ; vient de 03:65C2
  655D  cd5e3d         CALL 3D5E             
  6560  cdcc77         CALL 77CC             
  6563  f5             PUSH AF               
  6564  cd1835         CALL 3518             ; _ABS_MOVFROP1_SET_D
L03_6567:      ; vient de 03:65AC
  6567  f1             POP AF                
  6568  e1             POP HL                
  6569  c8             RET Z                 
L03_656A:      ; vient de 03:65FD
  656A  e5             PUSH HL               
  656B  cd4f22         CALL 224F             
  656E  cddf10         CALL 10DF             ; _OP4TOOP1
  6571  cd727c         CALL 7C72             
  6574  f5             PUSH AF               
  6575  cddb21         CALL 21DB             
  6578  f1             POP AF                
  6579  e1             POP HL                
  657A  2806           JR Z,6582             
  657C  cb74           BIT 6,H               
  657E  c8             RET Z                 
  657F  c3cc00         JP 00CC               

L03_6582:      ; vient de 03:657A
  6582  cb74           BIT 6,H               
  6584  2005           JR NZ,658B            
  6586  fdcb1b56       BIT 2,(IY+27)         
  658A  c8             RET Z                 
L03_658B:      ; vient de 03:6584
  658B  fdcb15ce       SET 1,(IY+21)         
  658F  c3e600         JP 00E6               

L03_6592:      ; appelle la création d'une variable de type 09h (constante complexe)
  6592  cdca1e         CALL 1ECA             ; _CREATECCONST
  6595  1803           JR 659A               

L03_6597:      ; appelle la création d'une variable de type 01h (complexe)
  6597  cdce1e         CALL 1ECE             ; _CREATECPLX
L03_659A:      ; vient de 03:6595
  659A  cd1b5e         CALL 5E1B             
  659D  af             XOR A                 
  659E  f5             PUSH AF               
  659F  cde321         CALL 21E3             
L03_65A2:      ; vient de 03:65C6
  65A2  cd5e3d         CALL 3D5E             
  65A5  cdcc77         CALL 77CC             
  65A8  f5             PUSH AF               
  65A9  cdc573         CALL 73C5             
  65AC  18b9           JR 6567               

L03_65AE:      ; appelle la création d'une variable de type 02h (vecteur réel)
  65AE  6c             LD L,H                
  65AF  cdde1e         CALL 1EDE             ; _CREATERVECT
L03_65B2:      ; 6 références
  65B2  cd115e         CALL 5E11             
  65B5  af             XOR A                 
  65B6  f5             PUSH AF               
L03_65B7:      ; vient de 03:6527
  65B7  cdb621         CALL 21B6             
  65BA  3a89c0         LD A,(C089)           ; _OP1
  65BD  32aac0         LD (C0AA),A           ; _OP4
  65C0  e61f           AND 1F                
  65C2  2899           JR Z,655D             
  65C4  fe01           CP 01                 
  65C6  28da           JR Z,65A2             
  65C8  f5             PUSH AF               
  65C9  cd583d         CALL 3D58             
  65CC  47             LD B,A                
  65CD  f1             POP AF                
  65CE  cd0021         CALL 2100             
  65D1  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  65D4  eb             EX DE,HL              
  65D5  af             XOR A                 
  65D6  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  65D9  cd5e3d         CALL 3D5E             
  65DC  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  65DF  cd643d         CALL 3D64             ; _mm_ldir
  65E2  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  65E5  fe24           CP 24                 
  65E7  2008           JR NZ,65F1            
  65E9  2a86d2         LD HL,(D286)          
  65EC  cd2522         CALL 2225             ; _RAM_PAGE_7
  65EF  cbfe           SET 7,(HL)            
L03_65F1:      ; vient de 03:65E7
  65F1  cddf10         CALL 10DF             ; _OP4TOOP1
  65F4  cd0e1b         CALL 1B0E             
  65F7  e1             POP HL                
  65F8  e5             PUSH HL               
  65F9  dc6766         CALL C,6667           
  65FC  e1             POP HL                
  65FD  c36a65         JP 656A               

L03_6600:      ; appelle la création d'une variable de type 03h (vecteur complexe)
  6600  6c             LD L,H                
  6601  cd0b1f         CALL 1F0B             ; _CREATECVECT
  6604  18ac           JR 65B2               

L03_6606:      ; appelle la création d'une variable de type 04h (liste réelle)
  6606  cd181f         CALL 1F18             ; _CREATERLIST
  6609  18a7           JR 65B2               

L03_660B:      ; appelle la création d'une variable de type 05h (liste complexe)
  660B  cd3f1f         CALL 1F3F             ; _CREATECLIST
  660E  18a2           JR 65B2               

L03_6610:      ; appelle la création d'une variable de type 06h (matrice réelle)
  6610  cd4a1f         CALL 1F4A             ; _CREATERMAT
  6613  189d           JR 65B2               

L03_6615:      ; appelle la création d'une variable de type 07h (matrice complexe)
  6615  cd571f         CALL 1F57             ; _CREATECMAT
  6618  1898           JR 65B2               

L03_661A:      ; appelle la création d'une variable de type 0Ah (équation)
  661A  e5             PUSH HL               
  661B  cd0e1b         CALL 1B0E             
  661E  e1             POP HL                
  661F  3008           JR NC,6629            
  6621  3a8cc0         LD A,(C08C)           ; _OP1M
  6624  fe74           CP 74                 
  6626  cc0467         CALL Z,6704           
L03_6629:      ; vient de 03:661F
  6629  cd791f         CALL 1F79             ; _CREATEEQU
L03_662C:      ; vient de 03:6631
  662C  1884           JR 65B2               

L03_662E:      ; appelle la création d'une variable de type 0Ch (chaîne)
  662E  cd651f         CALL 1F65             ; _CREATESTRNG
  6631  18f9           JR 662C               

; table de pointeurs vers du code
  6633  dw 6552h        ; type 00h, réel : L03_6552
  6635  dw 6597h        ; type 01h, complexe : L03_6597
  6637  dw 65AEh        ; type 02h, vecteur réel : L03_65AE
  6639  dw 6600h        ; type 03h, vecteur complexe : L03_6600
  663B  dw 6606h        ; type 04h, liste réelle : L03_6606
  663D  dw 660Bh        ; type 05h, liste complexe : L03_660B
  663F  dw 6610h        ; type 06h, matrice réelle : L03_6610
  6641  dw 6615h        ; type 07h, matrice complexe : L03_6615
  6643  dw 654Dh        ; type 08h, constante réelle : L03_654D
  6645  dw 6592h        ; type 09h, constante complexe : L03_6592
  6647  dw 661Ah        ; type 0Ah, équation : L03_661A
  6649  dw 5933h        ; type 0Bh : erreur : L03_5933
  664B  dw 662Eh        ; type 0Ch, chaîne : L03_662E

L03_664D:      ; erreur DATA TYPE pour les types 08h, 09h et 0Dh à 12h (AND 1Fh) ; 7 références
  664D  e61f           AND 1F                
  664F  fe08           CP 08                 
  6651  280d           JR Z,6660             
  6653  fe09           CP 09                 
  6655  2809           JR Z,6660             
L03_6657:      ; vient de 03:6665
  6657  fe14           CP 14                 
  6659  c8             RET Z                 
  665A  fe0d           CP 0D                 
  665C  d8             RET C                 
  665D  fe13           CP 13                 
  665F  d0             RET NC                
L03_6660:      ; vient de 03:6651, 03:6655
  6660  c3b00e         JP 0EB0               

L03_6663:      ; vient de 00:3266, 03:6270
  6663  e61f           AND 1F                
  6665  18f0           JR 6657               

L03_6667:      ; vient de 00:326C, 03:5ED4, 03:65F9
  6667  e5             PUSH HL               
  6668  cd5e3d         CALL 3D5E             
  666B  cd943d         CALL 3D94             
  666E  7a             LD A,D                
  666F  b3             OR E                  
  6670  2867           JR Z,66D9             
  6672  c1             POP BC                
  6673  3a8cc0         LD A,(C08C)           ; _OP1M
  6676  fe74           CP 74                 
  6678  2025           JR NZ,669F            
  667A  c5             PUSH BC               
  667B  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  667E  ee01           XOR 01                
  6680  328bc0         LD (C08B),A           ; _OP1EXPL
  6683  d7             RST 10                
  6684  dac00e         JP C,0EC0             
  6687  eb             EX DE,HL              
  6688  78             LD A,B                
  6689  c1             POP BC                
  668A  d5             PUSH DE               
  668B  cd943d         CALL 3D94             
  668E  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  6691  ee01           XOR 01                
  6693  328bc0         LD (C08B),A           ; _OP1EXPL
  6696  7a             LD A,D                
  6697  b3             OR E                  
  6698  e1             POP HL                
  6699  c8             RET Z                 
  669A  cd2522         CALL 2225             ; _RAM_PAGE_7
  669D  cbee           SET 5,(HL)            
L03_669F:      ; vient de 03:6678
  669F  cd2b5e         CALL 5E2B             
  66A2  cbee           SET 5,(HL)            
L03_66A4:      ; vient de 03:66E7
  66A4  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  66A7  fe72           CP 72                 
  66A9  2019           JR NZ,66C4            
  66AB  cdf800         CALL 00F8             
L03_66AE:      ; vient de 03:66CB, 03:66D7, 03:6702
  66AE  c8             RET Z                 
  66AF  78             LD A,B                
  66B0  e61f           AND 1F                
  66B2  fe14           CP 14                 
L03_66B4:      ; vient de 03:66BB
  66B4  c2cc00         JP NZ,00CC            
  66B7  fdcb154e       BIT 1,(IY+21)         
  66BB  20f7           JR NZ,66B4            
  66BD  fdcb15c6       SET 0,(IY+21)         
  66C1  c3d600         JP 00D6               

L03_66C4:      ; vient de 03:66A9
  66C4  fe51           CP 51                 
  66C6  2005           JR NZ,66CD            
  66C8  cd0201         CALL 0102             
  66CB  18e1           JR 66AE               

L03_66CD:      ; vient de 03:66C6
  66CD  3a8cc0         LD A,(C08C)           ; _OP1M
  66D0  fe74           CP 74                 
  66D2  282b           JR Z,66FF             
  66D4  cdf300         CALL 00F3             
  66D7  18d5           JR 66AE               

L03_66D9:      ; vient de 03:6670
  66D9  c1             POP BC                
  66DA  cd2b5e         CALL 5E2B             
  66DD  cb6e           BIT 5,(HL)            
  66DF  c8             RET Z                 
  66E0  cbae           RES 5,(HL)            
  66E2  3a8cc0         LD A,(C08C)           ; _OP1M
  66E5  fe74           CP 74                 
  66E7  20bb           JR NZ,66A4            
  66E9  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  66EC  ee01           XOR 01                
  66EE  328bc0         LD (C08B),A           ; _OP1EXPL
  66F1  d7             RST 10                
  66F2  dac00e         JP C,0EC0             
  66F5  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  66F8  ee01           XOR 01                
  66FA  328bc0         LD (C08B),A           ; _OP1EXPL
  66FD  cbae           RES 5,(HL)            
L03_66FF:      ; vient de 03:66D2
  66FF  cdfd00         CALL 00FD             
  6702  18aa           JR 66AE               

L03_6704:      ; crée l'équation partenaire xt ou yt de même numéro ; vient de 03:5EE7, 03:6626
  6704  e5             PUSH HL               
  6705  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  6708  87             ADD A,A               
  6709  c610           ADD A,10              
  670B  5f             LD E,A                
  670C  1600           LD D,00               
  670E  19             ADD HL,DE             
  670F  cd1a24         CALL 241A             
  6712  cd4f22         CALL 224F             
  6715  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  6718  ee01           XOR 01                
  671A  328bc0         LD (C08B),A           ; _OP1EXPL
  671D  210000         LD HL,0000            
  6720  cd791f         CALL 1F79             ; _CREATEEQU
  6723  cddb21         CALL 21DB             
  6726  e1             POP HL                
  6727  c9             RET                   

L03_6728:      ; valeur de départ d'une solution ; pendant EXPLR, coordonnée du point choisi ; vient de 00:3272
  6728  f5             PUSH AF               
  6729  fdcb1a76       BIT 6,(IY+26)         
  672D  283b           JR Z,676A             
  672F  47             LD B,A                
  6730  21cece         LD HL,CECE            
  6733  7e             LD A,(HL)             
  6734  e60f           AND 0F                
  6736  b8             CP B                  
  6737  282d           JR Z,6766             
  6739  21d9ce         LD HL,CED9            
  673C  7e             LD A,(HL)             
  673D  e60f           AND 0F                
  673F  b8             CP B                  
  6740  2824           JR Z,6766             
  6742  f1             POP AF                
  6743  f5             PUSH AF               
  6744  cd6367         CALL 6763             
  6747  cdd10f         CALL 0FD1             
  674A  2815           JR Z,6761             
  674C  fe04           CP 04                 
  674E  c2b00e         JP NZ,0EB0            
  6751  d7             RST 10                
  6752  eb             EX DE,HL              
  6753  78             LD A,B                
  6754  cd943d         CALL 3D94             
  6757  4f             LD C,A                
  6758  7b             LD A,E                
  6759  b2             OR D                  
  675A  cabc0e         JP Z,0EBC             
  675D  79             LD A,C                
  675E  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
L03_6761:      ; vient de 03:674A
  6761  f1             POP AF                
  6762  c9             RET                   

L03_6763:      ; vient de 03:6744
  6763  f5             PUSH AF               
  6764  1804           JR 676A               

L03_6766:      ; vient de 03:6737, 03:6740
  6766  23             INC HL                
  6767  e7             RST 20                
  6768  f1             POP AF                
  6769  c9             RET                   

L03_676A:      ; vient de 03:672D, 03:6764
  676A  cd5831         CALL 3158             
  676D  1804           JR 6773               

L03_676F:      ; vient de 00:3278
  676F  f5             PUSH AF               
  6770  cd5231         CALL 3152             
L03_6773:      ; vient de 03:676D
  6773  cd8a67         CALL 678A             
  6776  f1             POP AF                
  6777  c9             RET                   

L03_6778:      ; vient de 00:327E
  6778  cdaf16         CALL 16AF             
  677B  180d           JR 678A               

L03_677D:      ; vient de 00:3284
  677D  cd6a7b         CALL 7B6A             
  6780  1808           JR 678A               

_RCLY:      ; vient de 00:33E0, 03:4E8C
  6782  cdc616         CALL 16C6             
  6785  1803           JR 678A               

_RCLX:      ; vient de 00:33DA, 03:4E7E, 03:4F7F
  6787  cdbf16         CALL 16BF             
L03_678A:      ; vient de 00:3926, 03:6773, 03:677B, 03:6780, 03:6785
  678A  d7             RST 10                
  678B  dac00e         JP C,0EC0             
L03_678E:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:5FBF, 03:5FCA, 03:5FD5
  678E  cdd10f         CALL 0FD1             
  6791  281c           JR Z,67AF             
  6793  fe01           CP 01                 
  6795  2808           JR Z,679F             
  6797  fe08           CP 08                 
  6799  d8             RET C                 
  679A  2813           JR Z,67AF             
  679C  fe09           CP 09                 
  679E  c0             RET NZ                
L03_679F:      ; vient de 03:6795
  679F  eb             EX DE,HL              
  67A0  78             LD A,B                
  67A1  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
  67A4  2194c0         LD HL,C094            ; adresse de _OP2
  67A7  af             XOR A                 
  67A8  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  67AB  cd0e36         CALL 360E             ; _ABS_MOV10B
  67AE  c9             RET                   

L03_67AF:      ; vient de 03:6791, 03:679A
  67AF  eb             EX DE,HL              
  67B0  78             LD A,B                
  67B1  180b           JR 67BE               

L03_67B3:      ; vient de 00:392C
  67B3  cdc861         CALL 61C8             
  67B6  cdc019         CALL 19C0             
  67B9  2803           JR Z,67BE             
  67BB  cbf6           SET 6,(HL)            
  67BD  af             XOR A                 
L03_67BE:      ; vient de 03:67B1, 03:67B9
  67BE  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
  67C1  2189c0         LD HL,C089            ; adresse de _OP1
  67C4  cbb6           RES 6,(HL)            
  67C6  c9             RET                   

L03_67C7:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:68E0, 03:6C37, 03:6C68, 03:6CD2, 03:6D01
  67C7  0601           LD B,01               
L03_67C9:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:60A1, 03:6E7D
  67C9  fdcb0246       BIT 0,(IY+2)          ; plotflags/grfmodeflags
  67CD  2004           JR NZ,67D3            
  67CF  cdc019         CALL 19C0             
  67D2  c8             RET Z                 
L03_67D3:      ; vient de 03:67CD
  67D3  cd1300         CALL 0013             
  67D6  c0             RET NZ                
  67D7  cd0201         CALL 0102             
  67DA  c0             RET NZ                
  67DB  2a25ce         LD HL,(CE25)          
  67DE  7c             LD A,H                
  67DF  b5             OR L                  
  67E0  c0             RET NZ                
  67E1  3a89c0         LD A,(C089)           ; _OP1
  67E4  e61e           AND 1E                
  67E6  fe04           CP 04                 
  67E8  c0             RET NZ                
  67E9  cb00           RLC B                 
  67EB  2803           JR Z,67F0             
  67ED  cd105e         CALL 5E10             
L03_67F0:      ; vient de 03:67EB
  67F0  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  67F3  fe24           CP 24                 
  67F5  2005           JR NZ,67FC            
  67F7  cd2b5e         CALL 5E2B             
  67FA  cbfe           SET 7,(HL)            
L03_67FC:      ; vient de 03:67F5
  67FC  cd5e3d         CALL 3D5E             
  67FF  cd943d         CALL 3D94             
  6802  7a             LD A,D                
  6803  b3             OR E                  
  6804  cabc0e         JP Z,0EBC             
  6807  3ab4c1         LD A,(C1B4)           
  680A  fe19           CP 19                 
  680C  2852           JR Z,6860             
  680E  fdcb1666       BIT 4,(IY+22)         
  6812  204c           JR NZ,6860            
  6814  2aacd1         LD HL,(D1AC)          
  6817  7d             LD A,L                
  6818  b4             OR H                  
  6819  2016           JR NZ,6831            
  681B  ed53acd1       LD (D1AC),DE          
  681F  fdcb0246       BIT 0,(IY+2)          ; plotflags/grfmodeflags
  6823  2812           JR Z,6837             
  6825  fdcb036e       BIT 5,(IY+3)          ; graphflags
  6829  2835           JR Z,6860             
  682B  ed53aad1       LD (D1AA),DE          
  682F  182f           JR 6860               

L03_6831:      ; vient de 03:6819
  6831  b7             OR A                  
  6832  ed52           SBC HL,DE             
  6834  c2b80e         JP NZ,0EB8            
L03_6837:      ; vient de 03:6823
  6837  cdc019         CALL 19C0             
  683A  2824           JR Z,6860             
  683C  fdcb0246       BIT 0,(IY+2)          ; plotflags/grfmodeflags
  6840  201e           JR NZ,6860            
  6842  2aaad1         LD HL,(D1AA)          
  6845  b7             OR A                  
  6846  ed52           SBC HL,DE             
  6848  f5             PUSH AF               
  6849  3a59c5         LD A,(C559)           
  684C  2aa8d1         LD HL,(D1A8)          
  684F  cd0d22         CALL 220D             
  6852  111400         LD DE,0014            
  6855  19             ADD HL,DE             
  6856  cdf024         CALL 24F0             
  6859  47             LD B,A                
  685A  f1             POP AF                
  685B  78             LD A,B                
  685C  300d           JR NC,686B            
  685E  b6             OR (HL)               
  685F  77             LD (HL),A             
L03_6860:      ; 7 références
  6860  cd5e3d         CALL 3D5E             
  6863  eb             EX DE,HL              
  6864  2aaad1         LD HL,(D1AA)          
  6867  cd9c38         CALL 389C             
  686A  c9             RET                   

L03_686B:      ; vient de 03:685C
  686B  f5             PUSH AF               
  686C  2f             CPL                   
  686D  a6             AND (HL)              
  686E  77             LD (HL),A             
  686F  f1             POP AF                
  6870  28ee           JR Z,6860             
  6872  c3900e         JP 0E90               

L03_6875:      ; jeton deux-points : fin d'instruction ; vient de 03:5905
  6875  cd0877         CALL 7708             
  6878  c2a40e         JP NZ,0EA4            
L03_687B:      ; fin d'instruction ou de programme ; vient de 03:588D
  687B  af             XOR A                 
  687C  cd186a         CALL 6A18             
  687F  cd8f21         CALL 218F             
  6882  cd0877         CALL 7708             
  6885  2006           JR NZ,688D            
  6887  cd0b00         CALL 000B             
  688A  c48462         CALL NZ,6284          
L03_688D:      ; vient de 03:6885
  688D  cdbc76         CALL 76BC             
  6890  b7             OR A                  
  6891  2015           JR NZ,68A8            
L03_6893:      ; vient de 00:328A, 03:68A6
  6893  cd7121         CALL 2171             
  6896  c5             PUSH BC               
  6897  cd8e77         CALL 778E             
  689A  c8             RET Z                 
  689B  cd7121         CALL 2171             
  689E  e1             POP HL                
  689F  af             XOR A                 
  68A0  cdbb76         CALL 76BB             
  68A3  cd8f21         CALL 218F             
  68A6  18eb           JR 6893               

L03_68A8:      ; vient de 03:6891
  68A8  cd675a         CALL 5A67             
  68AB  ed5b95d2       LD DE,(D295)          
  68AF  cd7c34         CALL 347C             
  68B2  c35358         JP 5853               

L03_68B5:      ; jeton ► (3Eh) : conversion d'unités d'un réel ou d'une liste ; vient de 03:58D4
  68B5  cd0b00         CALL 000B             
  68B8  caa40e         JP Z,0EA4             
  68BB  fdcb075e       BIT 3,(IY+7)          
  68BF  2806           JR Z,68C7             
  68C1  cd777b         CALL 7B77             
  68C4  cad50e         JP Z,0ED5             
L03_68C7:      ; vient de 03:68BF
  68C7  cd2c3c         CALL 3C2C             
  68CA  f5             PUSH AF               
  68CB  cd2c3c         CALL 3C2C             
  68CE  e1             POP HL                
  68CF  6f             LD L,A                
  68D0  cdd10f         CALL 0FD1             
  68D3  2810           JR Z,68E5             
  68D5  fe04           CP 04                 
  68D7  c2b00e         JP NZ,0EB0            
  68DA  cdde38         CALL 38DE             
  68DD  cde369         CALL 69E3             
  68E0  cdc767         CALL 67C7             
  68E3  1817           JR 68FC               

L03_68E5:      ; vient de 03:68D3
  68E5  cd4c37         CALL 374C             
  68E8  cde369         CALL 69E3             
  68EB  cd1216         CALL 1612             
  68EE  180c           JR 68FC               

L03_68F0:      ; exécute tout de suite un opérateur placé après son argument ; vient de 03:58EC
  68F0  cd0b00         CALL 000B             
  68F3  caa40e         JP Z,0EA4             
  68F6  210100         LD HL,0001            
  68F9  cdda6b         CALL 6BDA             
L03_68FC:      ; vient de 03:68E3, 03:68EE, 03:7435
  68FC  fdcb07c6       SET 0,(IY+7)          
  6900  185b           JR 695D               

L03_6902:      ; vient de 03:741D, 03:742C
  6902  79             LD A,C                
  6903  c687           ADD A,87              
  6905  c1             POP BC                
  6906  4f             LD C,A                
L03_6907:      ; met en attente un jeton de fonction ; vient de 03:58CA, 03:747A
  6907  f5             PUSH AF               
  6908  fdcb075e       BIT 3,(IY+7)          
  690C  c2d50e         JP NZ,0ED5            
  690F  cd006a         CALL 6A00             
  6912  cdbc76         CALL 76BC             
  6915  fe10           CP 10                 
  6917  2079           JR NZ,6992            
  6919  f1             POP AF                
  691A  fe82           CP 82                 
  691C  303f           JR NC,695D            
  691E  fe24           CP 24                 
  6920  383b           JR C,695D             
  6922  2803           JR Z,6927             
L03_6924:      ; vient de 03:44CF
  6924  cdc175         CALL 75C1             
L03_6927:      ; vient de 03:6922
  6927  cd0476         CALL 7604             
  692A  cdbc76         CALL 76BC             
  692D  57             LD D,A                
  692E  cd456a         CALL 6A45             
  6931  cd3877         CALL 7738             
  6934  f5             PUSH AF               
  6935  cd9c77         CALL 779C             
  6938  cdb07a         CALL 7AB0             
  693B  f1             POP AF                
  693C  280c           JR Z,694A             
  693E  fe2f           CP 2F                 
  6940  2808           JR Z,694A             
  6942  fe11           CP 11                 
  6944  2804           JR Z,694A             
  6946  fe0c           CP 0C                 
  6948  3048           JR NC,6992            
L03_694A:      ; vient de 03:693C, 03:6940, 03:6944
  694A  c3c25a         JP 5AC2               

L03_694D:      ; vient de 03:58A7
  694D  cd0877         CALL 7708             
  6950  2040           JR NZ,6992            
  6952  cde276         CALL 76E2             
  6955  cda677         CALL 77A6             
  6958  3e0b           LD A,0B               
L03_695A:      ; 12 références
  695A  cd186a         CALL 6A18             
L03_695D:      ; retour à la boucle après un jeton ; 15 références
  695D  cdbc76         CALL 76BC             
  6960  c38658         JP 5886               

L03_6963:      ; vient de 03:58C2
  6963  fdcb075e       BIT 3,(IY+7)          
  6967  283c           JR Z,69A5             
  6969  cd2c78         CALL 782C             
  696C  3004           JR NC,6972            
  696E  fe2e           CP 2E                 
  6970  2033           JR NZ,69A5            
L03_6972:      ; vient de 03:696C
  6972  3e10           LD A,10               
L03_6974:      ; vient de 03:5D53
  6974  f5             PUSH AF               
  6975  cd126a         CALL 6A12             
  6978  2ae6c9         LD HL,(C9E6)          
  697B  23             INC HL                
  697C  22e6c9         LD (C9E6),HL          
  697F  182a           JR 69AB               

L03_6981:      ; vient de 03:58DF
  6981  cd1622         CALL 2216             
L03_6984:      ; vient de 03:6990
  6984  23             INC HL                
  6985  7e             LD A,(HL)             
  6986  b7             OR A                  
  6987  280c           JR Z,6995             
  6989  cd557c         CALL 7C55             
  698C  3004           JR NC,6992            
  698E  fe30           CP 30                 
  6990  30f2           JR NC,6984            
L03_6992:      ; vient de 03:6917, 03:6948, 03:6950, 03:698C
  6992  c3a40e         JP 0EA4               

L03_6995:      ; vient de 03:6987
  6995  cd2c78         CALL 782C             
  6998  d20e5b         JP NC,5B0E            
  699B  fe2e           CP 2E                 
  699D  ca0e5b         JP Z,5B0E             
  69A0  3e61           LD A,61               
  69A2  cd186a         CALL 6A18             
L03_69A5:      ; vient de 03:6967, 03:6970
  69A5  3e10           LD A,10               
L03_69A7:      ; vient de 03:5D22
  69A7  f5             PUSH AF               
  69A8  cd126a         CALL 6A12             
L03_69AB:      ; vient de 03:5D0E, 03:697F
  69AB  f1             POP AF                
  69AC  cd7a21         CALL 217A             
L03_69AF:      ; vient de 03:5618
  69AF  fdcb0786       RES 0,(IY+7)          
  69B3  18a8           JR 695D               

L03_69B5:      ; fonctions à un argument (A0h à D7h) : mise en attente ; vient de 03:5921, 03:7481
  69B5  fec0           CP C0                 
  69B7  cc5e31         CALL Z,315E           
  69BA  febf           CP BF                 
  69BC  cc6431         CALL Z,3164           
L03_69BF:      ; vient de 03:7418
  69BF  cd006a         CALL 6A00             
  69C2  1899           JR 695D               

L03_69C4:      ; utilisée seulement par la commande ClrLsts ; vient de 03:6A09
  69C4  21d569         LD HL,69D5            
  69C7  010a00         LD BC,000A            
  69CA  edb1           CPIR                  
  69CC  c0             RET NZ                
L03_69CD:      ; vient de 00:3DAC
  69CD  2a25ce         LD HL,(CE25)          
  69D0  23             INC HL                
  69D1  2225ce         LD (CE25),HL          
  69D4  c9             RET                   

  69D5  db 13h,14h,22h,C1h,C2h,C3h,C4h,C5h,D4h,C0h

L03_69DF:      ; vient de 03:6A30
  69DF  cd0b00         CALL 000B             
  69E2  c8             RET Z                 
L03_69E3:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:68DD, 03:68E8, 03:6A3D, 03:6C62
  69E3  fdcb0a56       BIT 2,(IY+10)         ; fmtflags
  69E7  200b           JR NZ,69F4            
  69E9  fdcb0a5e       BIT 3,(IY+10)         ; fmtflags
  69ED  2005           JR NZ,69F4            
  69EF  fdcb0a66       BIT 4,(IY+10)         ; fmtflags
  69F3  c8             RET Z                 
L03_69F4:      ; vient de 03:69E7, 03:69ED
  69F4  cdd10f         CALL 0FD1             
  69F7  fe08           CP 08                 
  69F9  d0             RET NC                
  69FA  3ea3           LD A,A3               
  69FC  cd0839         CALL 3908             
  69FF  c9             RET                   

L03_6A00:      ; empile un jeton en attente sur la seconde pile ; empile une fonction placée avant son argument ; vient de 03:5F5E, 03:690F, 03:69BF
  6A00  c5             PUSH BC               
  6A01  f5             PUSH AF               
  6A02  cd126a         CALL 6A12             
  6A05  f1             POP AF                
  6A06  c1             POP BC                
  6A07  f5             PUSH AF               
  6A08  c5             PUSH BC               
  6A09  cdc469         CALL 69C4             
  6A0C  f1             POP AF                
  6A0D  3227ce         LD (CE27),A           
  6A10  183a           JR 6A4C               

L03_6A12:      ; multiplication sous-entendue : fait passer l'opérateur 70h si une valeur est présente ; 6 références
  6A12  3e70           LD A,70               
  6A14  cd0b00         CALL 000B             
  6A17  c8             RET Z                 
L03_6A18:      ; opérateur : compare son niveau (quartet haut du code) au sommet de la pile des opérateurs, puis l'empile ou exécute le sommet ; 6 références
  6A18  f5             PUSH AF               
  6A19  78             LD A,B                
  6A1A  3227ce         LD (CE27),A           
  6A1D  f1             POP AF                
  6A1E  57             LD D,A                
  6A1F  cd637c         CALL 7C63             
  6A22  3801           JR C,6A25             
  6A24  78             LD A,B                
L03_6A25:      ; vient de 03:6A22
  6A25  e6f0           AND F0                
  6A27  5f             LD E,A                
  6A28  cdea76         CALL 76EA             
  6A2B  b7             OR A                  
  6A2C  2066           JR NZ,6A94            
  6A2E  7a             LD A,D                
  6A2F  b7             OR A                  
  6A30  28ad           JR Z,69DF             
  6A32  cd0b00         CALL 000B             
  6A35  caa40e         JP Z,0EA4             
  6A38  fe0c           CP 0C                 
  6A3A  3034           JR NC,6A70            
  6A3C  d5             PUSH DE               
  6A3D  cde369         CALL 69E3             
  6A40  d1             POP DE                
  6A41  7a             LD A,D                
  6A42  fe0b           CP 0B                 
  6A44  d8             RET C                 
L03_6A45:      ; 12 références
  6A45  3e11           LD A,11               
  6A47  ba             CP D                  
  6A48  2840           JR Z,6A8A             
  6A4A  d5             PUSH DE               
  6A4B  df             RST 18                
L03_6A4C:      ; vient de 03:6A10
  6A4C  fdcb0786       RES 0,(IY+7)          
  6A50  f1             POP AF                
  6A51  cd626a         CALL 6A62             
  6A54  3809           JR C,6A5F             
  6A56  4f             LD C,A                
  6A57  3a27ce         LD A,(CE27)           
  6A5A  47             LD B,A                
  6A5B  cd4421         CALL 2144             
  6A5E  c9             RET                   

L03_6A5F:      ; vient de 03:6A54
  6A5F  c37a21         JP 217A               

L03_6A62:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:6A51, 03:6BF2
  6A62  fe88           CP 88                 
  6A64  d8             RET C                 
  6A65  fe8b           CP 8B                 
  6A67  3f             CCF                   
  6A68  d0             RET NC                
  6A69  feda           CP DA                 
  6A6B  d8             RET C                 
  6A6C  fee0           CP E0                 
  6A6E  3f             CCF                   
  6A6F  c9             RET                   

L03_6A70:      ; vient de 03:6A3A
  6A70  fe12           CP 12                 
  6A72  3869           JR C,6ADD             
  6A74  fe2e           CP 2E                 
  6A76  2865           JR Z,6ADD             
  6A78  fe2f           CP 2F                 
  6A7A  2861           JR Z,6ADD             
L03_6A7C:      ; vient de 03:6AE2, 03:6AFC, 03:6B01, 03:6B65
  6A7C  fdcb075e       BIT 3,(IY+7)          
  6A80  28c3           JR Z,6A45             
  6A82  cd777b         CALL 7B77             
  6A85  20be           JR NZ,6A45            
  6A87  3e11           LD A,11               
  6A89  ba             CP D                  
L03_6A8A:      ; vient de 03:6A48
  6A8A  2851           JR Z,6ADD             
  6A8C  fdcb0786       RES 0,(IY+7)          
  6A90  7a             LD A,D                
  6A91  c37a21         JP 217A               

L03_6A94:      ; vient de 03:6A2C
  6A94  47             LD B,A                
  6A95  fe0b           CP 0B                 
  6A97  2844           JR Z,6ADD             
  6A99  cd0b00         CALL 000B             
  6A9C  2009           JR NZ,6AA7            
  6A9E  fe0c           CP 0C                 
  6AA0  203b           JR NZ,6ADD            
  6AA2  7a             LD A,D                
  6AA3  fe0e           CP 0E                 
  6AA5  3036           JR NC,6ADD            
L03_6AA7:      ; vient de 03:6A9C
  6AA7  7a             LD A,D                
  6AA8  fe2f           CP 2F                 
  6AAA  2042           JR NZ,6AEE            
  6AAC  78             LD A,B                
  6AAD  fe2e           CP 2E                 
  6AAF  2011           JR NZ,6AC2            
  6AB1  cdf076         CALL 76F0             
  6AB4  fe0c           CP 0C                 
  6AB6  2025           JR NZ,6ADD            
  6AB8  fdcb0696       RES 2,(IY+6)          
  6ABC  fdcb06de       SET 3,(IY+6)          
  6AC0  1883           JR 6A45               

L03_6AC2:      ; vient de 03:6AAF
  6AC2  fe2f           CP 2F                 
  6AC4  201a           JR NZ,6AE0            
  6AC6  cdf076         CALL 76F0             
  6AC9  fe2e           CP 2E                 
  6ACB  2810           JR Z,6ADD             
  6ACD  fe10           CP 10                 
  6ACF  c2456a         JP NZ,6A45            
  6AD2  23             INC HL                
  6AD3  7e             LD A,(HL)             
  6AD4  fe01           CP 01                 
  6AD6  3805           JR C,6ADD             
  6AD8  fe05           CP 05                 
  6ADA  da456a         JP C,6A45             
L03_6ADD:      ; 17 références
  6ADD  c3a40e         JP 0EA4               

L03_6AE0:      ; vient de 03:6AC4
  6AE0  fe2e           CP 2E                 
  6AE2  da7c6a         JP C,6A7C             
  6AE5  cd557c         CALL 7C55             
  6AE8  d2456a         JP NC,6A45            
  6AEB  c3686b         JP 6B68               

L03_6AEE:      ; vient de 03:6AAA
  6AEE  fe2e           CP 2E                 
  6AF0  2046           JR NZ,6B38            
  6AF2  78             LD A,B                
  6AF3  fe10           CP 10                 
  6AF5  200f           JR NZ,6B06            
  6AF7  cdf076         CALL 76F0             
  6AFA  fe01           CP 01                 
  6AFC  da7c6a         JP C,6A7C             
  6AFF  fe05           CP 05                 
  6B01  d27c6a         JP NC,6A7C            
  6B04  18d7           JR 6ADD               

L03_6B06:      ; vient de 03:6AF5
  6B06  fe0c           CP 0C                 
  6B08  200d           JR NZ,6B17            
  6B0A  fdcb067e       BIT 7,(IY+6)          
  6B0E  20cd           JR NZ,6ADD            
  6B10  fdcb06d6       SET 2,(IY+6)          
  6B14  c3456a         JP 6A45               

L03_6B17:      ; vient de 03:6B08
  6B17  fe2e           CP 2E                 
  6B19  2012           JR NZ,6B2D            
  6B1B  cdf076         CALL 76F0             
  6B1E  fe0c           CP 0C                 
  6B20  20bb           JR NZ,6ADD            
  6B22  fdcb0696       RES 2,(IY+6)          
  6B26  fdcb06e6       SET 4,(IY+6)          
  6B2A  c3456a         JP 6A45               

L03_6B2D:      ; vient de 03:6B19
  6B2D  cd557c         CALL 7C55             
  6B30  30ab           JR NC,6ADD            
  6B32  fe30           CP 30                 
  6B34  38a7           JR C,6ADD             
  6B36  1830           JR 6B68               

L03_6B38:      ; vient de 03:6AF0
  6B38  fe0d           CP 0D                 
  6B3A  2804           JR Z,6B40             
  6B3C  fe0f           CP 0F                 
  6B3E  200e           JR NZ,6B4E            
L03_6B40:      ; vient de 03:6B3A
  6B40  78             LD A,B                
  6B41  fe10           CP 10                 
  6B43  3809           JR C,6B4E             
  6B45  fe2e           CP 2E                 
  6B47  3894           JR C,6ADD             
  6B49  cd557c         CALL 7C55             
  6B4C  308f           JR NC,6ADD            
L03_6B4E:      ; vient de 03:6B3E, 03:6B43
  6B4E  78             LD A,B                
  6B4F  cd557c         CALL 7C55             
  6B52  3807           JR C,6B5B             
  6B54  4f             LD C,A                
  6B55  3e29           LD A,29               
  6B57  bb             CP E                  
  6B58  79             LD A,C                
  6B59  180a           JR 6B65               

L03_6B5B:      ; vient de 03:6B52
  6B5B  cd637c         CALL 7C63             
  6B5E  3804           JR C,6B64             
  6B60  4f             LD C,A                
  6B61  cdf076         CALL 76F0             
L03_6B64:      ; vient de 03:6B5E
  6B64  bb             CP E                  
L03_6B65:      ; vient de 03:6B59
  6B65  da7c6a         JP C,6A7C             
L03_6B68:      ; vient de 03:6AEB, 03:6B36
  6B68  58             LD E,B                
  6B69  3a27ce         LD A,(CE27)           
  6B6C  f5             PUSH AF               
  6B6D  d5             PUSH DE               
  6B6E  cd8f21         CALL 218F             
  6B71  2a21ce         LD HL,(CE21)          
  6B74  cd557c         CALL 7C55             
  6B77  3012           JR NC,6B8B            
  6B79  cd637c         CALL 7C63             
  6B7C  300c           JR NC,6B8A            
  6B7E  fe30           CP 30                 
  6B80  3809           JR C,6B8B             
  6B82  fe91           CP 91                 
  6B84  3804           JR C,6B8A             
  6B86  fee0           CP E0                 
  6B88  3801           JR C,6B8B             
L03_6B8A:      ; vient de 03:6B7C, 03:6B84
  6B8A  23             INC HL                
L03_6B8B:      ; vient de 03:6B77, 03:6B80, 03:6B88
  6B8B  cdda6b         CALL 6BDA             
  6B8E  d1             POP DE                
  6B8F  f1             POP AF                
  6B90  47             LD B,A                
  6B91  7a             LD A,D                
  6B92  fe11           CP 11                 
  6B94  2009           JR NZ,6B9F            
  6B96  7b             LD A,E                
  6B97  fe2e           CP 2E                 
  6B99  d8             RET C                 
  6B9A  cd557c         CALL 7C55             
  6B9D  d0             RET NC                
  6B9E  7a             LD A,D                
L03_6B9F:      ; vient de 03:6B94
  6B9F  c3186a         JP 6A18               

L03_6BA2:      ; vient de 03:6BF5
  6BA2  e5             PUSH HL               
  6BA3  0687           LD B,87               
  6BA5  fe8b           CP 8B                 
  6BA7  3810           JR C,6BB9             
  6BA9  06d9           LD B,D9               
  6BAB  fedd           CP DD                 
  6BAD  380a           JR C,6BB9             
  6BAF  d6dc           SUB DC                
  6BB1  f5             PUSH AF               
  6BB2  cd8f21         CALL 218F             
  6BB5  e60f           AND 0F                
  6BB7  1805           JR 6BBE               

L03_6BB9:      ; vient de 03:6BA7, 03:6BAD
  6BB9  90             SUB B                 
  6BBA  f5             PUSH AF               
  6BBB  cd8f21         CALL 218F             
L03_6BBE:      ; vient de 03:6BB7
  6BBE  47             LD B,A                
  6BBF  f1             POP AF                
  6BC0  e1             POP HL                
L03_6BC1:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:7432
  6BC1  cd6a31         CALL 316A             
  6BC4  c3626c         JP 6C62               

L03_6BC7:      ; vient de 03:6CB8
  6BC7  cd8f21         CALL 218F             
L03_6BCA:      ; vient de 03:6BF0
  6BCA  d601           SUB 01                
  6BCC  3227ce         LD (CE27),A           
  6BCF  d1             POP DE                
  6BD0  f1             POP AF                
  6BD1  c1             POP BC                
  6BD2  cd7031         CALL 3170             
  6BD5  fdcb0786       RES 0,(IY+7)          
  6BD9  c9             RET                   

L03_6BDA:      ; exécute le jeton A retiré de la pile des opérateurs, avec le nombre d'arguments de CE21h ; vient de 03:46FB, 03:5221, 03:68F9, 03:6B8B
  6BDA  fe0e           CP 0E                 
  6BDC  ca496e         JP Z,6E49             
  6BDF  fe0c           CP 0C                 
  6BE1  ca446d         JP Z,6D44             
  6BE4  cb04           RLC H                 
  6BE6  c2b40e         JP NZ,0EB4            
  6BE9  fe01           CP 01                 
  6BEB  ca9276         JP Z,7692             
  6BEE  fe05           CP 05                 
  6BF0  38d8           JR C,6BCA             
  6BF2  cd626a         CALL 6A62             
  6BF5  30ab           JR NC,6BA2            
  6BF7  fe10           CP 10                 
  6BF9  caaa6c         JP Z,6CAA             
  6BFC  fe2d           CP 2D                 
  6BFE  ca856e         JP Z,6E85             
  6C01  fe2e           CP 2E                 
  6C03  ca906c         JP Z,6C90             
  6C06  fe2f           CP 2F                 
  6C08  ca8a6c         JP Z,6C8A             
  6C0B  f5             PUSH AF               
  6C0C  fdcb075e       BIT 3,(IY+7)          
  6C10  2835           JR Z,6C47             
  6C12  ed5be6c9       LD DE,(C9E6)          
  6C16  7a             LD A,D                
  6C17  b3             OR E                  
  6C18  202d           JR NZ,6C47            
  6C1A  f1             POP AF                
  6C1B  2d             DEC L                 
  6C1C  2005           JR NZ,6C23            
  6C1E  cd5039         CALL 3950             
  6C21  1807           JR 6C2A               

L03_6C23:      ; vient de 03:6C1C
  6C23  2d             DEC L                 
  6C24  c2d50e         JP NZ,0ED5            
  6C27  cd5639         CALL 3956             
L03_6C2A:      ; vient de 03:6C21
  6C2A  cd9621         CALL 2196             
  6C2D  fdcb0756       BIT 2,(IY+7)          
  6C31  c4a621         CALL NZ,21A6          
  6C34  cdb621         CALL 21B6             
  6C37  cdc767         CALL 67C7             
  6C3A  df             RST 18                
  6C3B  fdcb0756       BIT 2,(IY+7)          
  6C3F  c47a22         CALL NZ,227A          
  6C42  cd6c22         CALL 226C             
  6C45  1824           JR 6C6B               

L03_6C47:      ; vient de 03:6C10, 03:6C18
  6C47  f1             POP AF                
  6C48  fdcb2456       BIT 2,(IY+36)         
  6C4C  c47631         CALL NZ,3176          
  6C4F  2d             DEC L                 
  6C50  2824           JR Z,6C76             
  6C52  2d             DEC L                 
  6C53  2826           JR Z,6C7B             
  6C55  2d             DEC L                 
  6C56  2828           JR Z,6C80             
  6C58  2d             DEC L                 
  6C59  282a           JR Z,6C85             
  6C5B  2d             DEC L                 
  6C5C  c2b40e         JP NZ,0EB4            
  6C5F  cdfc38         CALL 38FC             
L03_6C62:      ; 6 références
  6C62  cde369         CALL 69E3             
  6C65  cd1216         CALL 1612             
  6C68  cdc767         CALL 67C7             
L03_6C6B:      ; vient de 03:6C45, 03:6CBC, 03:6D41, 03:7198
  6C6B  fdcb07c6       SET 0,(IY+7)          
  6C6F  210100         LD HL,0001            
  6C72  2221ce         LD (CE21),HL          
  6C75  c9             RET                   

L03_6C76:      ; vient de 03:6C50
  6C76  cd0839         CALL 3908             
  6C79  18e7           JR 6C62               

L03_6C7B:      ; vient de 03:6C53
  6C7B  cd0e39         CALL 390E             
  6C7E  18e2           JR 6C62               

L03_6C80:      ; vient de 03:6C56
  6C80  cdf038         CALL 38F0             
  6C83  18dd           JR 6C62               

L03_6C85:      ; vient de 03:6C59
  6C85  cdf638         CALL 38F6             
  6C88  18d8           JR 6C62               

L03_6C8A:      ; vient de 03:6C08
  6C8A  fdcb0686       RES 0,(IY+6)          
  6C8E  1804           JR 6C94               

L03_6C90:      ; vient de 03:6C03
  6C90  fdcb06c6       SET 0,(IY+6)          
L03_6C94:      ; vient de 03:6C8E, 03:6CA8
  6C94  2a21ce         LD HL,(CE21)          
  6C97  23             INC HL                
  6C98  2221ce         LD (CE21),HL          
  6C9B  cdea76         CALL 76EA             
  6C9E  fe2f           CP 2F                 
  6CA0  2803           JR Z,6CA5             
  6CA2  fe2e           CP 2E                 
  6CA4  c0             RET NZ                
L03_6CA5:      ; vient de 03:6CA0
  6CA5  cd8f21         CALL 218F             
  6CA8  18ea           JR 6C94               

L03_6CAA:      ; vient de 03:6BF9
  6CAA  e5             PUSH HL               
  6CAB  cdea76         CALL 76EA             
  6CAE  e1             POP HL                
  6CAF  fe01           CP 01                 
  6CB1  3808           JR C,6CBB             
  6CB3  ca8f76         JP Z,768F             
  6CB6  fe05           CP 05                 
  6CB8  dac76b         JP C,6BC7             
L03_6CBB:      ; vient de 03:6CB1
  6CBB  2d             DEC L                 
  6CBC  28ad           JR Z,6C6B             
  6CBE  fdcb075e       BIT 3,(IY+7)          
  6CC2  2869           JR Z,6D2D             
  6CC4  2ae6c9         LD HL,(C9E6)          
  6CC7  2b             DEC HL                
  6CC8  22e6c9         LD (C9E6),HL          
  6CCB  7c             LD A,H                
  6CCC  b5             OR L                  
  6CCD  205e           JR NZ,6D2D            
  6CCF  cd2d6d         CALL 6D2D             
L03_6CD2:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:5AD0, 03:5FC2, 03:6018, 03:6E01, 03:7195
  6CD2  cdc767         CALL 67C7             
  6CD5  df             RST 18                
  6CD6  cdd10f         CALL 0FD1             
  6CD9  fe04           CP 04                 
  6CDB  3818           JR C,6CF5             
  6CDD  cdeb6c         CALL 6CEB             
L03_6CE0:      ; vient de 03:6D1B
  6CE0  fdcb0756       BIT 2,(IY+7)          
  6CE4  c8             RET Z                 
  6CE5  cd5423         CALL 2354             
  6CE8  cdd10f         CALL 0FD1             
L03_6CEB:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:6CDD
  6CEB  cd977b         CALL 7B97             
  6CEE  cd6638         CALL 3866             
  6CF1  cd2837         CALL 3728             
  6CF4  c9             RET                   

L03_6CF5:      ; vient de 03:6CDB
  6CF5  cd2112         CALL 1221             ; _OP1SET0
  6CF8  df             RST 18                
  6CF9  fdcb0756       BIT 2,(IY+7)          
  6CFD  c24f22         JP NZ,224F            
  6D00  c9             RET                   

L03_6D01:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:5FCD, 03:600A
  6D01  cdc767         CALL 67C7             
  6D04  df             RST 18                
  6D05  cdd10f         CALL 0FD1             
  6D08  fe04           CP 04                 
  6D0A  3811           JR C,6D1D             
  6D0C  cd977b         CALL 7B97             
  6D0F  cdc711         CALL 11C7             ; _op1set1
  6D12  cdf616         CALL 16F6             
  6D15  c4ee0f         CALL NZ,0FEE          
  6D18  cd2837         CALL 3728             
  6D1B  18c3           JR 6CE0               

L03_6D1D:      ; vient de 03:6D0A
  6D1D  cdc711         CALL 11C7             ; _op1set1
  6D20  df             RST 18                
  6D21  fdcb0756       BIT 2,(IY+7)          
  6D25  c8             RET Z                 
  6D26  af             XOR A                 
  6D27  328cc0         LD (C08C),A           ; _OP1M
  6D2A  c34f22         JP 224F               

L03_6D2D:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:6CC2, 03:6CCD, 03:6CCF
  6D2D  cd9916         CALL 1699             
  6D30  cf             RST 08                
  6D31  cdb621         CALL 21B6             
  6D34  cd9916         CALL 1699             
  6D37  fdcb0646       BIT 0,(IY+6)          
  6D3B  c42435         CALL NZ,3524          
  6D3E  cdf10f         CALL 0FF1             
  6D41  c36b6c         JP 6C6B               

L03_6D44:      ; vient de 03:6BE1
  6D44  cb04           RLC H                 
  6D46  c2bc0e         JP NZ,0EBC            
  6D49  fdcb0676       BIT 6,(IY+6)          
  6D4D  2837           JR Z,6D86             
  6D4F  cd0b00         CALL 000B             
  6D52  caa40e         JP Z,0EA4             
  6D55  fdcb06b6       RES 6,(IY+6)          
  6D59  e5             PUSH HL               
  6D5A  df             RST 18                
  6D5B  c1             POP BC                
  6D5C  cdd10f         CALL 0FD1             
  6D5F  fe02           CP 02                 
  6D61  2844           JR Z,6DA7             
  6D63  fe03           CP 03                 
  6D65  283c           JR Z,6DA3             
  6D67  3a23ce         LD A,(CE23)           
  6D6A  b7             OR A                  
  6D6B  2004           JR NZ,6D71            
  6D6D  79             LD A,C                
  6D6E  3223ce         LD (CE23),A           
L03_6D71:      ; vient de 03:6D6B
  6D71  b9             CP C                  
  6D72  c2bc0e         JP NZ,0EBC            
  6D75  cde771         CALL 71E7             
L03_6D78:      ; vient de 03:6DC6
  6D78  fdcb067e       BIT 7,(IY+6)          
  6D7C  284a           JR Z,6DC8             
  6D7E  fdcb0786       RES 0,(IY+7)          
  6D82  3e0d           LD A,0D               
  6D84  1871           JR 6DF7               

L03_6D86:      ; vient de 03:6D4D
  6D86  cd0b00         CALL 000B             
  6D89  c2a40e         JP NZ,0EA4            
  6D8C  fdcb06be       RES 7,(IY+6)          
  6D90  2a23ce         LD HL,(CE23)          
  6D93  fdcb064e       BIT 1,(IY+6)          
  6D97  2805           JR Z,6D9E             
  6D99  cd521f         CALL 1F52             
  6D9C  184d           JR 6DEB               

L03_6D9E:      ; vient de 03:6D97
  6D9E  cd451f         CALL 1F45             
  6DA1  1848           JR 6DEB               

L03_6DA3:      ; vient de 03:6D65
  6DA3  fdcb06ce       SET 1,(IY+6)          
L03_6DA7:      ; vient de 03:6D61
  6DA7  fdcb067e       BIT 7,(IY+6)          
  6DAB  caa40e         JP Z,0EA4             
  6DAE  0d             DEC C                 
  6DAF  c2a40e         JP NZ,0EA4            
  6DB2  d7             RST 10                
  6DB3  eb             EX DE,HL              
  6DB4  78             LD A,B                
  6DB5  cd943d         CALL 3D94             
  6DB8  3a23ce         LD A,(CE23)           
  6DBB  b7             OR A                  
  6DBC  2004           JR NZ,6DC2            
  6DBE  7a             LD A,D                
  6DBF  3223ce         LD (CE23),A           
L03_6DC2:      ; vient de 03:6DBC
  6DC2  ba             CP D                  
  6DC3  c2bc0e         JP NZ,0EBC            
  6DC6  18b0           JR 6D78               

L03_6DC8:      ; vient de 03:6D7C
  6DC8  3e01           LD A,01               
  6DCA  3224ce         LD (CE24),A           
  6DCD  2a23ce         LD HL,(CE23)          
  6DD0  fd7e06         LD A,(IY+6)           
  6DD3  cb4f           BIT 1,A               
  6DD5  280a           JR Z,6DE1             
  6DD7  e61c           AND 1C                
  6DD9  c2b00e         JP NZ,0EB0            
  6DDC  cd021f         CALL 1F02             
  6DDF  1803           JR 6DE4               

L03_6DE1:      ; vient de 03:6DD5
  6DE1  cdd51e         CALL 1ED5             
L03_6DE4:      ; vient de 03:6DDF
  6DE4  fd7e06         LD A,(IY+6)           
  6DE7  e61c           AND 1C                
  6DE9  2029           JR NZ,6E14            
L03_6DEB:      ; vient de 03:6D9C, 03:6DA1
  6DEB  cd0672         CALL 7206             
  6DEE  cddf10         CALL 10DF             ; _OP4TOOP1
L03_6DF1:      ; vient de 03:6E3F
  6DF1  3e0d           LD A,0D               
L03_6DF3:      ; vient de 03:6E82
  6DF3  fdcb07c6       SET 0,(IY+7)          
L03_6DF7:      ; vient de 03:6D84
  6DF7  f5             PUSH AF               
  6DF8  fdcb075e       BIT 3,(IY+7)          
  6DFC  2806           JR Z,6E04             
  6DFE  cd777b         CALL 7B77             
  6E01  ccd26c         CALL Z,6CD2           
L03_6E04:      ; vient de 03:6DFC
  6E04  f1             POP AF                
  6E05  210100         LD HL,0001            
  6E08  2221ce         LD (CE21),HL          
  6E0B  d1             POP DE                
  6E0C  d1             POP DE                
  6E0D  c1             POP BC                
  6E0E  ba             CP D                  
  6E0F  c8             RET Z                 
  6E10  7a             LD A,D                
  6E11  c3186a         JP 6A18               

L03_6E14:      ; vient de 03:6DE9
  6E14  78             LD A,B                
  6E15  eb             EX DE,HL              
  6E16  cd3a37         CALL 373A             
  6E19  cde321         CALL 21E3             
  6E1C  fdcb0656       BIT 2,(IY+6)          
  6E20  201f           JR NZ,6E41            
  6E22  cdd121         CALL 21D1             
  6E25  cd4022         CALL 2240             
  6E28  cd4522         CALL 2245             
  6E2B  cd9c22         CALL 229C             
  6E2E  fdcb065e       BIT 3,(IY+6)          
  6E32  c48435         CALL NZ,3584          
  6E35  fdcb0666       BIT 4,(IY+6)          
  6E39  c49035         CALL NZ,3590          
L03_6E3C:      ; vient de 03:6E47
  6E3C  cddb21         CALL 21DB             
  6E3F  18b0           JR 6DF1               

L03_6E41:      ; vient de 03:6E20
  6E41  cd4022         CALL 2240             
  6E44  cd8a35         CALL 358A             
  6E47  18f3           JR 6E3C               

L03_6E49:      ; vient de 03:6BDC
  6E49  fdcb06ae       RES 5,(IY+6)          
  6E4D  ed5be6c9       LD DE,(C9E6)          
  6E51  1b             DEC DE                
  6E52  ed53e6c9       LD (C9E6),DE          
  6E56  2223ce         LD (CE23),HL          
  6E59  df             RST 18                
  6E5A  ed4b23ce       LD BC,(CE23)          
  6E5E  cde771         CALL 71E7             
  6E61  2a23ce         LD HL,(CE23)          
  6E64  fdcb064e       BIT 1,(IY+6)          
  6E68  2805           JR Z,6E6F             
  6E6A  cd3a1f         CALL 1F3A             
  6E6D  1803           JR 6E72               

L03_6E6F:      ; vient de 03:6E68
  6E6F  cd131f         CALL 1F13             
L03_6E72:      ; vient de 03:6E6D
  6E72  cd115e         CALL 5E11             
  6E75  cdbc72         CALL 72BC             
  6E78  cddf10         CALL 10DF             ; _OP4TOOP1
  6E7B  0600           LD B,00               
  6E7D  cdc967         CALL 67C9             
  6E80  3e0f           LD A,0F               
  6E82  c3f36d         JP 6DF3               

L03_6E85:      ; vient de 03:6BFE
  6E85  7d             LD A,L                
  6E86  fe05           CP 05                 
  6E88  d2b40e         JP NC,0EB4            
  6E8B  fe03           CP 03                 
  6E8D  cab40e         JP Z,0EB4             
  6E90  3296c0         LD (C096),A           ; _OP2EXPL
  6E93  f5             PUSH AF               
  6E94  cdea76         CALL 76EA             
  6E97  3295c0         LD (C095),A           ; _OP2EXPM
  6E9A  1804           JR 6EA0               

L03_6E9C:      ; vient de 03:6EB3
  6E9C  c5             PUSH BC               
  6E9D  cdb621         CALL 21B6             
L03_6EA0:      ; vient de 03:6E9A
  6EA0  af             XOR A                 
  6EA1  3293c0         LD (C093),A           ; _OP1EXT
  6EA4  cd6a14         CALL 146A             
  6EA7  c2bc0e         JP NZ,0EBC            
  6EAA  cdda3c         CALL 3CDA             ; _CONVOP1
  6EAD  42             LD B,D                
  6EAE  4b             LD C,E                
  6EAF  cd4421         CALL 2144             
  6EB2  c1             POP BC                
  6EB3  10e7           DJNZ 6E9C             
  6EB5  cddb21         CALL 21DB             
  6EB8  3a95c0         LD A,(C095)           ; _OP2EXPM
  6EBB  fe0b           CP 0B                 
  6EBD  c2c270         JP NZ,70C2            
  6EC0  c1             POP BC                
  6EC1  d1             POP DE                
  6EC2  d5             PUSH DE               
  6EC3  c5             PUSH BC               
  6EC4  cb02           RLC D                 
  6EC6  c40a5b         CALL NZ,5B0A          
  6EC9  3a89c0         LD A,(C089)           ; _OP1
  6ECC  cded6e         CALL 6EED             
  6ECF  fdcb07c6       SET 0,(IY+7)          
  6ED3  210100         LD HL,0001            
  6ED6  2221ce         LD (CE21),HL          
  6ED9  c38f21         JP 218F               

L03_6EDC:      ; vient de 00:3488, 03:54C7
  6EDC  d5             PUSH DE               
  6EDD  cd4421         CALL 2144             
  6EE0  c1             POP BC                
  6EE1  3e02           LD A,02               
  6EE3  1802           JR 6EE7               

L03_6EE5:      ; vient de 00:348E, 03:54DA
  6EE5  3e01           LD A,01               
L03_6EE7:      ; vient de 03:6EE3
  6EE7  3296c0         LD (C096),A           ; _OP2EXPL
  6EEA  cd4421         CALL 2144             
L03_6EED:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:6ECC
  6EED  cd7e10         CALL 107E             ; _OP1TOOP4
  6EF0  3eff           LD A,FF               
  6EF2  3289c0         LD (C089),A           ; _OP1
  6EF5  d7             RST 10                
  6EF6  32aac0         LD (C0AA),A           ; _OP4
  6EF9  7e             LD A,(HL)             
  6EFA  f5             PUSH AF               
  6EFB  3818           JR C,6F15             
  6EFD  cd115e         CALL 5E11             
  6F00  cdd10f         CALL 0FD1             
  6F03  fe02           CP 02                 
  6F05  380e           JR C,6F15             
  6F07  fe04           CP 04                 
  6F09  dae56f         JP C,6FE5             
  6F0C  fe06           CP 06                 
  6F0E  3858           JR C,6F68             
  6F10  fe08           CP 08                 
  6F12  daef6f         JP C,6FEF             
L03_6F15:      ; vient de 03:6EFB, 03:6F05
  6F15  cdca71         CALL 71CA             
L03_6F18:      ; vient de 03:7002
  6F18  210100         LD HL,0001            
  6F1B  b7             OR A                  
  6F1C  ed42           SBC HL,BC             
  6F1E  c2bc0e         JP NZ,0EBC            
  6F21  fe02           CP 02                 
  6F23  d2b00e         JP NC,0EB0            
  6F26  f5             PUSH AF               
  6F27  cd4421         CALL 2144             
  6F2A  c1             POP BC                
  6F2B  f1             POP AF                
  6F2C  c5             PUSH BC               
  6F2D  3827           JR C,6F56             
  6F2F  f5             PUSH AF               
  6F30  cd8261         CALL 6182             
  6F33  110c00         LD DE,000C            
  6F36  78             LD A,B                
  6F37  b7             OR A                  
  6F38  2803           JR Z,6F3D             
  6F3A  111600         LD DE,0016            
L03_6F3D:      ; vient de 03:6F38
  6F3D  c604           ADD A,04              
  6F3F  3289c0         LD (C089),A           ; _OP1
  6F42  cda21f         CALL 1FA2             
  6F45  cd5e3d         CALL 3D5E             
  6F48  110100         LD DE,0001            
  6F4B  cd523d         CALL 3D52             
  6F4E  3a89c0         LD A,(C089)           ; _OP1
  6F51  32aac0         LD (C0AA),A           ; _OP4
  6F54  1812           JR 6F68               

L03_6F56:      ; vient de 03:6F2D
  6F56  210100         LD HL,0001            
  6F59  f1             POP AF                
  6F5A  b7             OR A                  
  6F5B  f5             PUSH AF               
  6F5C  cc181f         CALL Z,1F18           ; _CREATERLIST
  6F5F  f1             POP AF                
  6F60  c43f1f         CALL NZ,1F3F          ; _CREATECLIST
  6F63  cd1b5e         CALL 5E1B             
  6F66  af             XOR A                 
  6F67  f5             PUSH AF               
L03_6F68:      ; vient de 03:6F0E, 03:6F54
  6F68  cdca71         CALL 71CA             
  6F6B  fe02           CP 02                 
  6F6D  d2b00e         JP NC,0EB0            
  6F70  23             INC HL                
  6F71  b7             OR A                  
  6F72  ed42           SBC HL,BC             
  6F74  dabc0e         JP C,0EBC             
  6F77  c5             PUSH BC               
  6F78  f5             PUSH AF               
  6F79  47             LD B,A                
  6F7A  3aaac0         LD A,(C0AA)           ; _OP4
  6F7D  e601           AND 01                
  6F7F  b8             CP B                  
  6F80  281b           JR Z,6F9D             
  6F82  fe01           CP 01                 
  6F84  2008           JR NZ,6F8E            
  6F86  cd5423         CALL 2354             
  6F89  cdee0f         CALL 0FEE             
  6F8C  1813           JR 6FA1               

L03_6F8E:      ; vient de 03:6F84
  6F8E  cd4022         CALL 2240             
  6F91  cd5e3d         CALL 3D5E             
  6F94  cde036         CALL 36E0             
  6F97  cd1b5e         CALL 5E1B             
  6F9A  cdcc21         CALL 21CC             
L03_6F9D:      ; vient de 03:6F80
  6F9D  cdb621         CALL 21B6             
  6FA0  df             RST 18                
L03_6FA1:      ; vient de 03:6F8C
  6FA1  f1             POP AF                
  6FA2  cd5e3d         CALL 3D5E             
  6FA5  2026           JR NZ,6FCD            
  6FA7  df             RST 18                
  6FA8  cdd10f         CALL 0FD1             
  6FAB  f5             PUSH AF               
  6FAC  cddf10         CALL 10DF             ; _OP4TOOP1
  6FAF  cd5e3d         CALL 3D5E             
  6FB2  cd943d         CALL 3D94             
  6FB5  42             LD B,D                
  6FB6  4b             LD C,E                
  6FB7  03             INC BC                
  6FB8  f1             POP AF                
  6FB9  f5             PUSH AF               
  6FBA  c604           ADD A,04              
  6FBC  cd261a         CALL 1A26             
  6FBF  cd5e3d         CALL 3D5E             
  6FC2  47             LD B,A                
  6FC3  f1             POP AF                
  6FC4  cd0035         CALL 3500             
  6FC7  cdb621         CALL 21B6             
  6FCA  cd4c3d         CALL 3D4C             
L03_6FCD:      ; vient de 03:6FA5
  6FCD  eb             EX DE,HL              
  6FCE  e1             POP HL                
  6FCF  cd4238         CALL 3842             
  6FD2  cd9010         CALL 1090             ; _OP4TOOP2
  6FD5  cd9619         CALL 1996             
  6FD8  cdc47b         CALL 7BC4             
L03_6FDB:      ; vient de 03:70BF
  6FDB  cdb621         CALL 21B6             
  6FDE  f1             POP AF                
  6FDF  cb77           BIT 6,A               
  6FE1  c8             RET Z                 
  6FE2  c3cc00         JP 00CC               

L03_6FE5:      ; vient de 03:6F09
  6FE5  cdca71         CALL 71CA             
  6FE8  fe02           CP 02                 
  6FEA  d2b00e         JP NC,0EB0            
  6FED  1816           JR 7005               

L03_6FEF:      ; vient de 03:6F12
  6FEF  3a96c0         LD A,(C096)           ; _OP2EXPL
  6FF2  fe02           CP 02                 
  6FF4  2835           JR Z,702B             
  6FF6  d2b40e         JP NC,0EB4            
  6FF9  cdd271         CALL 71D2             
  6FFC  fe02           CP 02                 
  6FFE  2805           JR Z,7005             
  7000  fe03           CP 03                 
  7002  c2186f         JP NZ,6F18            
L03_7005:      ; vient de 03:6FED, 03:6FFE
  7005  e5             PUSH HL               
  7006  cb00           RLC B                 
  7008  c2bc0e         JP NZ,0EBC            
  700B  41             LD B,C                
  700C  0e01           LD C,01               
  700E  182f           JR 703F               

L03_7010:      ; vient de 03:7069
  7010  7a             LD A,D                
  7011  81             ADD A,C               
  7012  2803           JR Z,7017             
  7014  dab80e         JP C,0EB8             
L03_7017:      ; vient de 03:7012
  7017  3d             DEC A                 
  7018  4f             LD C,A                
  7019  3a96c0         LD A,(C096)           ; _OP2EXPL
  701C  fe01           CP 01                 
  701E  205d           JR NZ,707D            
  7020  f1             POP AF                
  7021  e1             POP HL                
  7022  e3             EX (SP),HL            
  7023  f5             PUSH AF               
  7024  7d             LD A,L                
  7025  b9             CP C                  
  7026  c2b80e         JP NZ,0EB8            
  7029  185b           JR 7086               

L03_702B:      ; vient de 03:6FF4
  702B  cdd271         CALL 71D2             
  702E  cb00           RLC B                 
  7030  c2bc0e         JP NZ,0EBC            
  7033  e5             PUSH HL               
  7034  c5             PUSH BC               
  7035  cd7121         CALL 2171             
  7038  cb00           RLC B                 
  703A  c2bc0e         JP NZ,0EBC            
  703D  e1             POP HL                
  703E  45             LD B,L                
L03_703F:      ; vient de 03:700E
  703F  c5             PUSH BC               
  7040  fe02           CP 02                 
  7042  383a           JR C,707E             
  7044  fe04           CP 04                 
  7046  380a           JR C,7052             
  7048  fe06           CP 06                 
  704A  dab00e         JP C,0EB0             
  704D  fe08           CP 08                 
  704F  d2b00e         JP NC,0EB0            
L03_7052:      ; vient de 03:7046
  7052  e601           AND 01                
  7054  f5             PUSH AF               
  7055  c5             PUSH BC               
  7056  cd5423         CALL 2354             
  7059  d7             RST 10                
  705A  dac00e         JP C,0EC0             
  705D  f5             PUSH AF               
  705E  78             LD A,B                
  705F  eb             EX DE,HL              
  7060  cd943d         CALL 3D94             
  7063  f1             POP AF                
  7064  c1             POP BC                
  7065  e61f           AND 1F                
  7067  fe04           CP 04                 
  7069  38a5           JR C,7010             
  706B  7b             LD A,E                
  706C  81             ADD A,C               
  706D  2803           JR Z,7072             
  706F  dab80e         JP C,0EB8             
L03_7072:      ; vient de 03:706D
  7072  3d             DEC A                 
  7073  4f             LD C,A                
  7074  7a             LD A,D                
  7075  80             ADD A,B               
  7076  2803           JR Z,707B             
  7078  dab80e         JP C,0EB8             
L03_707B:      ; vient de 03:7076
  707B  3d             DEC A                 
  707C  47             LD B,A                
L03_707D:      ; vient de 03:701E
  707D  f1             POP AF                
L03_707E:      ; vient de 03:7042
  707E  e1             POP HL                
  707F  e3             EX (SP),HL            
  7080  f5             PUSH AF               
  7081  7d             LD A,L                
  7082  b9             CP C                  
  7083  dab80e         JP C,0EB8             
L03_7086:      ; vient de 03:7029
  7086  7c             LD A,H                
  7087  b8             CP B                  
  7088  dab80e         JP C,0EB8             
  708B  c1             POP BC                
  708C  3aaac0         LD A,(C0AA)           ; _OP4
  708F  e601           AND 01                
  7091  2021           JR NZ,70B4            
  7093  b8             CP B                  
  7094  281e           JR Z,70B4             
  7096  cd4022         CALL 2240             
  7099  cd5e3d         CALL 3D5E             
  709C  47             LD B,A                
  709D  3aaac0         LD A,(C0AA)           ; _OP4
  70A0  e61f           AND 1F                
  70A2  fe06           CP 06                 
  70A4  f5             PUSH AF               
  70A5  78             LD A,B                
  70A6  dc7c31         CALL C,317C           
  70A9  f1             POP AF                
  70AA  78             LD A,B                
  70AB  d48231         CALL NC,3182          
  70AE  cd1b5e         CALL 5E1B             
  70B1  cdf321         CALL 21F3             
L03_70B4:      ; vient de 03:7091, 03:7094
  70B4  cdb621         CALL 21B6             
  70B7  df             RST 18                
  70B8  c1             POP BC                
  70B9  cd5e3d         CALL 3D5E             
  70BC  cde472         CALL 72E4             
  70BF  c3db6f         JP 6FDB               

L03_70C2:      ; vient de 03:6EBD
  70C2  d7             RST 10                
  70C3  dac00e         JP C,0EC0             
  70C6  cd1b5e         CALL 5E1B             
  70C9  cdc019         CALL 19C0             
  70CC  2802           JR Z,70D0             
  70CE  cbf6           SET 6,(HL)            
L03_70D0:      ; vient de 03:70CC
  70D0  e61f           AND 1F                
  70D2  fe04           CP 04                 
  70D4  da6671         JP C,7166             
  70D7  fe06           CP 06                 
  70D9  da9b71         JP C,719B             
  70DC  3a96c0         LD A,(C096)           ; _OP2EXPL
  70DF  fe02           CP 02                 
  70E1  287e           JR Z,7161             
  70E3  385d           JR C,7142             
  70E5  cdad71         CALL 71AD             
  70E8  c5             PUSH BC               
  70E9  cdad71         CALL 71AD             
  70EC  e1             POP HL                
  70ED  e5             PUSH HL               
  70EE  78             LD A,B                
  70EF  94             SUB H                 
  70F0  dabc0e         JP C,0EBC             
  70F3  3c             INC A                 
  70F4  67             LD H,A                
  70F5  79             LD A,C                
  70F6  95             SUB L                 
  70F7  dabc0e         JP C,0EBC             
  70FA  3c             INC A                 
  70FB  6f             LD L,A                
  70FC  e5             PUSH HL               
  70FD  3a89c0         LD A,(C089)           ; _OP1
  7100  1f             RRA                   
  7101  f5             PUSH AF               
  7102  d4451f         CALL NC,1F45          
  7105  f1             POP AF                
  7106  dc521f         CALL C,1F52           
L03_7109:      ; vient de 03:715F
  7109  eb             EX DE,HL              
  710A  78             LD A,B                
  710B  cd2237         CALL 3722             
  710E  e1             POP HL                
  710F  c1             POP BC                
  7110  110101         LD DE,0101            
L03_7113:      ; vient de 03:713B
  7113  c5             PUSH BC               
L03_7114:      ; vient de 03:7130
  7114  e5             PUSH HL               
  7115  c5             PUSH BC               
  7116  d5             PUSH DE               
  7117  cd5e3d         CALL 3D5E             
  711A  eb             EX DE,HL              
  711B  cdf236         CALL 36F2             
  711E  c1             POP BC                
  711F  c5             PUSH BC               
  7120  cd583d         CALL 3D58             
  7123  eb             EX DE,HL              
  7124  cd7835         CALL 3578             
  7127  d1             POP DE                
  7128  c1             POP BC                
  7129  e1             POP HL                
  712A  7d             LD A,L                
  712B  bb             CP E                  
  712C  2804           JR Z,7132             
  712E  1c             INC E                 
  712F  0c             INC C                 
  7130  18e2           JR 7114               

L03_7132:      ; vient de 03:712C
  7132  7c             LD A,H                
  7133  ba             CP D                  
  7134  c1             POP BC                
  7135  2806           JR Z,713D             
  7137  04             INC B                 
  7138  14             INC D                 
  7139  1e01           LD E,01               
  713B  18d6           JR 7113               

L03_713D:      ; vient de 03:7135
  713D  cddf10         CALL 10DF             ; _OP4TOOP1
  7140  183a           JR 717C               

L03_7142:      ; vient de 03:70E3
  7142  cdd271         CALL 71D2             
  7145  cb00           RLC B                 
  7147  207e           JR NZ,71C7            
  7149  7c             LD A,H                
  714A  b9             CP C                  
  714B  387a           JR C,71C7             
  714D  41             LD B,C                
  714E  0e01           LD C,01               
  7150  c5             PUSH BC               
  7151  61             LD H,C                
  7152  e5             PUSH HL               
  7153  3a89c0         LD A,(C089)           ; _OP1
  7156  1f             RRA                   
  7157  f5             PUSH AF               
  7158  d4d51e         CALL NC,1ED5          
  715B  f1             POP AF                
  715C  dc021f         CALL C,1F02           
  715F  18a8           JR 7109               

L03_7161:      ; vient de 03:70E1
  7161  cdad71         CALL 71AD             
  7164  180f           JR 7175               

L03_7166:      ; vient de 03:70D4
  7166  cdca71         CALL 71CA             
  7169  cb00           RLC B                 
  716B  205a           JR NZ,71C7            
  716D  41             LD B,C                
  716E  0e01           LD C,01               
  7170  b7             OR A                  
  7171  ed42           SBC HL,BC             
  7173  3852           JR C,71C7             
L03_7175:      ; vient de 03:7164
  7175  cd5e3d         CALL 3D5E             
  7178  eb             EX DE,HL              
  7179  cdf236         CALL 36F2             
L03_717C:      ; vient de 03:7140, 03:71AB
  717C  fdcb075e       BIT 3,(IY+7)          
  7180  2816           JR Z,7198             
  7182  2ae6c9         LD HL,(C9E6)          
  7185  2b             DEC HL                
  7186  22e6c9         LD (C9E6),HL          
  7189  7c             LD A,H                
  718A  b5             OR L                  
  718B  200b           JR NZ,7198            
  718D  3a89c0         LD A,(C089)           ; _OP1
  7190  e61e           AND 1E                
  7192  c2d50e         JP NZ,0ED5            
  7195  cdd26c         CALL 6CD2             
L03_7198:      ; vient de 03:7180, 03:718B
  7198  c36b6c         JP 6C6B               

L03_719B:      ; vient de 03:70D9
  719B  cdca71         CALL 71CA             
  719E  ed42           SBC HL,BC             
  71A0  3825           JR C,71C7             
  71A2  cd5e3d         CALL 3D5E             
  71A5  eb             EX DE,HL              
  71A6  60             LD H,B                
  71A7  69             LD L,C                
  71A8  cd9c38         CALL 389C             
  71AB  18cf           JR 717C               

L03_71AD:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:70E5, 03:70E9, 03:7161
  71AD  cdd271         CALL 71D2             
  71B0  cb00           RLC B                 
  71B2  2013           JR NZ,71C7            
  71B4  e5             PUSH HL               
  71B5  c5             PUSH BC               
  71B6  cd7121         CALL 2171             
  71B9  cb00           RLC B                 
  71BB  200a           JR NZ,71C7            
  71BD  e1             POP HL                
  71BE  45             LD B,L                
  71BF  e1             POP HL                
  71C0  7d             LD A,L                
  71C1  b9             CP C                  
  71C2  3803           JR C,71C7             
  71C4  ed42           SBC HL,BC             
  71C6  d0             RET NC                
L03_71C7:      ; 8 références
  71C7  c3bc0e         JP 0EBC               

L03_71CA:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:6F15, 03:6F68, 03:6FE5, 03:7166, 03:719B
  71CA  3a96c0         LD A,(C096)           ; _OP2EXPL
  71CD  fe01           CP 01                 
  71CF  c2b40e         JP NZ,0EB4            
L03_71D2:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:6FF9, 03:702B, 03:7142, 03:71AD
  71D2  cd7121         CALL 2171             
  71D5  c5             PUSH BC               
  71D6  cd2d24         CALL 242D             
  71D9  7e             LD A,(HL)             
  71DA  e61f           AND 1F                
  71DC  f5             PUSH AF               
  71DD  cd5e3d         CALL 3D5E             
  71E0  cd943d         CALL 3D94             
  71E3  eb             EX DE,HL              
  71E4  f1             POP AF                
  71E5  c1             POP BC                
  71E6  c9             RET                   

L03_71E7:      ; vient de 03:4446, 03:6D75, 03:6E5E
  71E7  cd2022         CALL 2220             
  71EA  11f6ff         LD DE,FFF6            
L03_71ED:      ; vient de 03:7200, 03:7203
  71ED  19             ADD HL,DE             
  71EE  7e             LD A,(HL)             
  71EF  e61f           AND 1F                
  71F1  280a           JR Z,71FD             
  71F3  fe01           CP 01                 
  71F5  c2b00e         JP NZ,0EB0            
  71F8  fdcb06ce       SET 1,(IY+6)          
  71FC  19             ADD HL,DE             
L03_71FD:      ; vient de 03:71F1
  71FD  0b             DEC BC                
  71FE  79             LD A,C                
  71FF  b7             OR A                  
  7200  20eb           JR NZ,71ED            
  7202  b8             CP B                  
  7203  20e8           JR NZ,71ED            
  7205  c9             RET                   

L03_7206:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:6DEB
  7206  c5             PUSH BC               
  7207  d5             PUSH DE               
  7208  3a24ce         LD A,(CE24)           
  720B  f5             PUSH AF               
  720C  78             LD A,B                
  720D  ed4b23ce       LD BC,(CE23)          
  7211  cd5435         CALL 3554             
  7214  fdcb064e       BIT 1,(IY+6)          
  7218  2806           JR Z,7220             
  721A  110a00         LD DE,000A            
  721D  19             ADD HL,DE             
  721E  ce00           ADC A,00              
L03_7220:      ; vient de 03:7218, 03:7294
  7220  ed4b22ce       LD BC,(CE22)          
L03_7224:      ; vient de 03:728B, 03:72E1
  7224  c5             PUSH BC               
  7225  f5             PUSH AF               
  7226  e5             PUSH HL               
  7227  cddb21         CALL 21DB             
  722A  cdd10f         CALL 0FD1             
  722D  283d           JR Z,726C             
  722F  fe01           CP 01                 
  7231  2864           JR Z,7297             
  7233  df             RST 18                
  7234  e1             POP HL                
  7235  f1             POP AF                
  7236  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  7239  c1             POP BC                
  723A  c1             POP BC                
  723B  d1             POP DE                
  723C  f1             POP AF                
  723D  f5             PUSH AF               
  723E  d5             PUSH DE               
  723F  4f             LD C,A                
  7240  c5             PUSH BC               
  7241  cd1235         CALL 3512             
  7244  f5             PUSH AF               
  7245  e5             PUSH HL               
  7246  eb             EX DE,HL              
  7247  79             LD A,C                
  7248  0e01           LD C,01               
  724A  cde472         CALL 72E4             
  724D  cddb21         CALL 21DB             
  7250  cdd716         CALL 16D7             
  7253  2a23ce         LD HL,(CE23)          
  7256  2600           LD H,00               
  7258  fdcb064e       BIT 1,(IY+6)          
  725C  2801           JR Z,725F             
  725E  29             ADD HL,HL             
L03_725F:      ; vient de 03:725C
  725F  cdbd0f         CALL 0FBD             
  7262  d1             POP DE                
  7263  f1             POP AF                
  7264  eb             EX DE,HL              
  7265  b7             OR A                  
  7266  ed52           SBC HL,DE             
  7268  de00           SBC A,00              
  726A  1821           JR 728D               

L03_726C:      ; vient de 03:722D
  726C  fdcb064e       BIT 1,(IY+6)          
  7270  283a           JR Z,72AC             
  7272  e1             POP HL                
  7273  f1             POP AF                
  7274  110a00         LD DE,000A            
  7277  b7             OR A                  
  7278  ed52           SBC HL,DE             
  727A  de00           SBC A,00              
  727C  cdbe73         CALL 73BE             
  727F  cdd953         CALL 53D9             
  7282  111e00         LD DE,001E            
L03_7285:      ; vient de 03:72B7
  7285  b7             OR A                  
  7286  ed52           SBC HL,DE             
  7288  de00           SBC A,00              
  728A  c1             POP BC                
  728B  1097           DJNZ 7224             
L03_728D:      ; vient de 03:726A
  728D  47             LD B,A                
  728E  f1             POP AF                
  728F  3d             DEC A                 
  7290  2827           JR Z,72B9             
  7292  f5             PUSH AF               
  7293  78             LD A,B                
  7294  c32072         JP 7220               

L03_7297:      ; vient de 03:7231
  7297  e1             POP HL                
  7298  f1             POP AF                
  7299  cd1835         CALL 3518             ; _ABS_MOVFROP1_SET_D
  729C  cdd953         CALL 53D9             
  729F  111400         LD DE,0014            
  72A2  b7             OR A                  
  72A3  ed52           SBC HL,DE             
  72A5  de00           SBC A,00              
  72A7  f5             PUSH AF               
  72A8  e5             PUSH HL               
  72A9  cddb21         CALL 21DB             
L03_72AC:      ; vient de 03:7270
  72AC  e1             POP HL                
  72AD  f1             POP AF                
  72AE  cd1835         CALL 3518             ; _ABS_MOVFROP1_SET_D
  72B1  cdd953         CALL 53D9             
  72B4  111400         LD DE,0014            
  72B7  18cc           JR 7285               

L03_72B9:      ; vient de 03:7290
  72B9  d1             POP DE                
  72BA  c1             POP BC                
  72BB  c9             RET                   

L03_72BC:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:6E75
  72BC  c5             PUSH BC               
  72BD  d5             PUSH DE               
  72BE  78             LD A,B                
  72BF  2a23ce         LD HL,(CE23)          
  72C2  cd3836         CALL 3638             
  72C5  f5             PUSH AF               
  72C6  ed4b23ce       LD BC,(CE23)          
  72CA  af             XOR A                 
  72CB  3223ce         LD (CE23),A           
  72CE  b9             CP C                  
  72CF  2801           JR Z,72D2             
  72D1  04             INC B                 
L03_72D2:      ; vient de 03:72CF
  72D2  f1             POP AF                
  72D3  c5             PUSH BC               
  72D4  41             LD B,C                
  72D5  fdcb064e       BIT 1,(IY+6)          
  72D9  2806           JR Z,72E1             
  72DB  110a00         LD DE,000A            
  72DE  19             ADD HL,DE             
  72DF  ce00           ADC A,00              
L03_72E1:      ; vient de 03:72D9
  72E1  c32472         JP 7224               

L03_72E4:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:70BC, 03:724A
  72E4  f5             PUSH AF               
  72E5  cdd10f         CALL 0FD1             
  72E8  fe02           CP 02                 
  72EA  2802           JR Z,72EE             
  72EC  fe03           CP 03                 
L03_72EE:      ; vient de 03:72EA
  72EE  1601           LD D,01               
  72F0  2808           JR Z,72FA             
  72F2  f1             POP AF                
  72F3  f5             PUSH AF               
  72F4  e5             PUSH HL               
  72F5  cd211c         CALL 1C21             ; _GETB_AHL
  72F8  57             LD D,A                
  72F9  e1             POP HL                
L03_72FA:      ; vient de 03:72F0
  72FA  f1             POP AF                
  72FB  d5             PUSH DE               
  72FC  f5             PUSH AF               
  72FD  e5             PUSH HL               
  72FE  eb             EX DE,HL              
  72FF  cd5435         CALL 3554             
  7302  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  7305  e1             POP HL                
  7306  f1             POP AF                
  7307  cd5c55         CALL 555C             
  730A  cd211c         CALL 1C21             ; _GETB_AHL
  730D  4f             LD C,A                
  730E  cdd10f         CALL 0FD1             
  7311  cab273         JP Z,73B2             
  7314  fe01           CP 01                 
  7316  caaf73         JP Z,73AF             
  7319  79             LD A,C                
  731A  e601           AND 01                
  731C  f5             PUSH AF               
  731D  d7             RST 10                
  731E  eb             EX DE,HL              
  731F  78             LD A,B                
  7320  cd943d         CALL 3D94             
  7323  42             LD B,D                
  7324  4b             LD C,E                
  7325  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  7328  cd211c         CALL 1C21             ; _GETB_AHL
  732B  e601           AND 01                
  732D  d1             POP DE                
  732E  ba             CP D                  
  732F  203d           JR NZ,736E            
L03_7331:      ; vient de 03:736C
  7331  c5             PUSH BC               
  7332  cb46           BIT 0,(HL)            
  7334  69             LD L,C                
  7335  2600           LD H,00               
  7337  2801           JR Z,733A             
  7339  29             ADD HL,HL             
L03_733A:      ; vient de 03:7337
  733A  cdbd0f         CALL 0FBD             
  733D  af             XOR A                 
  733E  cd3638         CALL 3836             
  7341  c1             POP BC                
  7342  f1             POP AF                
  7343  05             DEC B                 
  7344  c8             RET Z                 
  7345  f5             PUSH AF               
  7346  c5             PUSH BC               
  7347  91             SUB C                 
  7348  f5             PUSH AF               
  7349  cd1235         CALL 3512             
  734C  cd8018         CALL 1880             ; _load_ram_ahl
  734F  f1             POP AF                
  7350  cb46           BIT 0,(HL)            
  7352  6f             LD L,A                
  7353  2600           LD H,00               
  7355  2801           JR Z,7358             
  7357  29             ADD HL,HL             
L03_7358:      ; vient de 03:7355
  7358  cdbd0f         CALL 0FBD             
  735B  eb             EX DE,HL              
  735C  cdd953         CALL 53D9             
  735F  19             ADD HL,DE             
  7360  ce00           ADC A,00              
  7362  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  7365  cd1235         CALL 3512             
  7368  cd8018         CALL 1880             ; _load_ram_ahl
  736B  c1             POP BC                
  736C  18c3           JR 7331               

L03_736E:      ; vient de 03:732F, 03:73AD
  736E  c5             PUSH BC               
L03_736F:      ; vient de 03:7392
  736F  c5             PUSH BC               
  7370  cdd953         CALL 53D9             
  7373  f5             PUSH AF               
  7374  e5             PUSH HL               
  7375  cd1235         CALL 3512             
  7378  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
  737B  e1             POP HL                
  737C  f1             POP AF                
  737D  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  7380  cd1235         CALL 3512             
  7383  f5             PUSH AF               
  7384  e5             PUSH HL               
  7385  cdd953         CALL 53D9             
  7388  cdbe73         CALL 73BE             
  738B  e1             POP HL                
  738C  f1             POP AF                
  738D  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  7390  c1             POP BC                
  7391  0d             DEC C                 
  7392  20db           JR NZ,736F            
  7394  c1             POP BC                
  7395  f1             POP AF                
  7396  05             DEC B                 
  7397  c8             RET Z                 
  7398  f5             PUSH AF               
  7399  c5             PUSH BC               
  739A  91             SUB C                 
  739B  6f             LD L,A                
  739C  2600           LD H,00               
  739E  29             ADD HL,HL             
  739F  cdbd0f         CALL 0FBD             
  73A2  eb             EX DE,HL              
  73A3  cdd953         CALL 53D9             
  73A6  19             ADD HL,DE             
  73A7  ce00           ADC A,00              
  73A9  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  73AC  c1             POP BC                
  73AD  18bf           JR 736E               

L03_73AF:      ; vient de 03:7316
  73AF  f1             POP AF                
  73B0  1816           JR 73C8               

L03_73B2:      ; vient de 03:7311
  73B2  f1             POP AF                
  73B3  cb41           BIT 0,C               
  73B5  cdd953         CALL 53D9             
  73B8  2004           JR NZ,73BE            
  73BA  cd1436         CALL 3614             ; _ABS_MOVFROP1
  73BD  c9             RET                   

L03_73BE:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:727C, 03:7388, 03:73B8
  73BE  f5             PUSH AF               
  73BF  e5             PUSH HL               
  73C0  cdee0f         CALL 0FEE             
  73C3  e1             POP HL                
  73C4  f1             POP AF                
L03_73C5:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:65A9
  73C5  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
L03_73C8:      ; vient de 03:73B0
  73C8  cd1436         CALL 3614             ; _ABS_MOVFROP1
  73CB  af             XOR A                 
  73CC  2194c0         LD HL,C094            ; adresse de _OP2
  73CF  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  73D2  cd0e36         CALL 360E             ; _ABS_MOV10B
  73D5  c9             RET                   

L03_73D6:      ; jeton de fonction d'application : nom recopié dans OP1, cherché dans les applications installées, UNDEFINED s'il manque ; vient de 03:746B
  73D6  cd4f22         CALL 224F             
  73D9  cdbf76         CALL 76BF             
  73DC  cdbf76         CALL 76BF             
  73DF  cdbf76         CALL 76BF             
  73E2  118ac0         LD DE,C08A            ; adresse de _OP1EXPM
  73E5  12             LD (DE),A             
  73E6  13             INC DE                
  73E7  47             LD B,A                
L03_73E8:      ; vient de 03:73F1
  73E8  c5             PUSH BC               
  73E9  d5             PUSH DE               
  73EA  cdbf76         CALL 76BF             
  73ED  d1             POP DE                
  73EE  c1             POP BC                
  73EF  12             LD (DE),A             
  73F0  13             INC DE                
  73F1  10f5           DJNZ 73E8             
  73F3  af             XOR A                 
  73F4  12             LD (DE),A             
  73F5  cd8831         CALL 3188             
  73F8  dac00e         JP C,0EC0             
  73FB  f5             PUSH AF               
  73FC  c5             PUSH BC               
  73FD  cddb21         CALL 21DB             
  7400  c1             POP BC                
  7401  f1             POP AF                
  7402  cd8e31         CALL 318E             
  7405  f5             PUSH AF               
  7406  23             INC HL                
  7407  23             INC HL                
  7408  7e             LD A,(HL)             
  7409  b7             OR A                  
  740A  cac00e         JP Z,0EC0             
  740D  fe02           CP 02                 
  740F  383c           JR C,744D             
  7411  2008           JR NZ,741B            
  7413  79             LD A,C                
  7414  c1             POP BC                
  7415  c6d9           ADD A,D9              
  7417  4f             LD C,A                
  7418  c3bf69         JP 69BF               

L03_741B:      ; vient de 03:7411
  741B  fe04           CP 04                 
  741D  da0269         JP C,6902             
  7420  2016           JR NZ,7438            
  7422  c5             PUSH BC               
  7423  f5             PUSH AF               
  7424  cde276         CALL 76E2             
  7427  fe10           CP 10                 
  7429  c1             POP BC                
  742A  78             LD A,B                
  742B  c1             POP BC                
  742C  ca0269         JP Z,6902             
  742F  180b           JR 743C               

L03_7431:      ; vient de 03:7440
  7431  c1             POP BC                
  7432  cdc16b         CALL 6BC1             
  7435  c3fc68         JP 68FC               

L03_7438:      ; vient de 03:7420
  7438  fe05           CP 05                 
  743A  2006           JR NZ,7442            
L03_743C:      ; vient de 03:742F
  743C  210000         LD HL,0000            
  743F  79             LD A,C                
  7440  18ef           JR 7431               

L03_7442:      ; vient de 03:743A
  7442  f1             POP AF                
  7443  23             INC HL                
  7444  86             ADD A,(HL)            
  7445  47             LD B,A                
  7446  79             LD A,C                
  7447  c6dc           ADD A,DC              
  7449  4f             LD C,A                
  744A  c35a69         JP 695A               

L03_744D:      ; vient de 03:740F
  744D  cdf676         CALL 76F6             
  7450  79             LD A,C                
  7451  c1             POP BC                
  7452  4f             LD C,A                
  7453  fdcb16be       RES 7,(IY+22)         
  7457  cd9431         CALL 3194             
  745A  c35d69         JP 695D               

L03_745D:      ; jetons de deux octets 8Eh xx ; jeton 8Eh xx : 2Ah à 2Fh vers les codes 82h à 87h, 30h et plus vers D8h et plus, 27h et 29h refusés ; vient de 03:74A6
  745D  cdbf76         CALL 76BF             
  7460  fe29           CP 29                 
L03_7462:      ; vient de 03:7467
  7462  caa40e         JP Z,0EA4             
  7465  fe27           CP 27                 
  7467  28f9           JR Z,7462             
  7469  fe32           CP 32                 
  746B  cad673         JP Z,73D6             
  746E  fe2a           CP 2A                 
  7470  3812           JR C,7484             
  7472  fe30           CP 30                 
  7474  3007           JR NC,747D            
  7476  d62a           SUB 2A                
  7478  c682           ADD A,82              
  747A  c30769         JP 6907               

L03_747D:      ; vient de 03:7474
  747D  d630           SUB 30                
  747F  c6d8           ADD A,D8              
  7481  c3b569         JP 69B5               

L03_7484:      ; vient de 03:7470
  7484  c628           ADD A,28              
  7486  1810           JR 7498               

L03_7488:      ; vient de 03:58E9
  7488  cdf676         CALL 76F6             
  748B  cdd352         CALL 52D3             
  748E  185f           JR 74EF               

L03_7490:      ; vient de 03:58F1
  7490  c6b0           ADD A,B0              
  7492  1802           JR 7496               

L03_7494:      ; commandes (F2h à FEh) : table 4000h ; vient de 03:5930
  7494  d602           SUB 02                
L03_7496:      ; commandes (D8h à EFh) : table 4000h ; vient de 03:5926, 03:7492
  7496  d6d8           SUB D8                
L03_7498:      ; vient de 03:7486
  7498  f5             PUSH AF               
  7499  cdf676         CALL 76F6             
  749C  f1             POP AF                
  749D  210040         LD HL,4000            
  74A0  0600           LD B,00               
  74A2  1837           JR 74DB               

L03_74A4:      ; commandes graphiques (82h à 9Fh) : table 4960h ; vient de 03:591C
  74A4  fe8e           CP 8E                 
  74A6  ca5d74         JP Z,745D             
  74A9  f5             PUSH AF               
  74AA  c4c175         CALL NZ,75C1          
  74AD  cdf676         CALL 76F6             
  74B0  f1             POP AF                
  74B1  fe8f           CP 8F                 
  74B3  3005           JR NC,74BA            
  74B5  f5             PUSH AF               
  74B6  cd0a5b         CALL 5B0A             
  74B9  f1             POP AF                
L03_74BA:      ; vient de 03:74B3
  74BA  216049         LD HL,4960            
  74BD  0601           LD B,01               
  74BF  181a           JR 74DB               

L03_74C1:      ; vient de 03:5912
  74C1  cdc175         CALL 75C1             
  74C4  d606           SUB 06                
  74C6  1802           JR 74CA               

L03_74C8:      ; vient de 03:5908
  74C8  d602           SUB 02                
L03_74CA:      ; réglages de mode : exécution en page 0Ah par le relais 319Ah ; vient de 03:58FB, 03:74C6
  74CA  fe5c           CP 5C                 
  74CC  2824           JR Z,74F2             
  74CE  f5             PUSH AF               
  74CF  cdf676         CALL 76F6             
  74D2  cd0a5b         CALL 5B0A             
  74D5  f1             POP AF                
  74D6  cd9a31         CALL 319A             
  74D9  1814           JR 74EF               

L03_74DB:      ; répartiteur : appel du programme d'extension CMDTOK s'il existe, puis saut par la table HL ; vient de 03:74A2, 03:74BF, 03:750E
  74DB  fdcb246e       BIT 5,(IY+36)         
  74DF  c4a031         CALL NZ,31A0          
  74E2  200b           JR NZ,74EF            
  74E4  5f             LD E,A                
  74E5  1600           LD D,00               
  74E7  19             ADD HL,DE             
  74E8  19             ADD HL,DE             
  74E9  cd3300         CALL 0033             
  74EC  cdbb76         CALL 76BB             
L03_74EF:      ; vient de 03:748E, 03:74D9, 03:74E2, 03:74FC
  74EF  c35d69         JP 695D               

L03_74F2:      ; vient de 03:74CC
  74F2  cdf676         CALL 76F6             
  74F5  0600           LD B,00               
  74F7  0e01           LD C,01               
  74F9  cd4421         CALL 2144             
  74FC  18f1           JR 74EF               

L03_74FE:      ; vient de 03:58AA
  74FE  f5             PUSH AF               
  74FF  cd8377         CALL 7783             
  7502  c2a40e         JP NZ,0EA4            
  7505  f1             POP AF                
  7506  cd186a         CALL 6A18             
  7509  210e75         LD HL,750E            
  750C  0602           LD B,02               
  750E  18cb           JR 74DB               

; table de pointeurs vers du code
  7510  dw 7569h        ; L03_7569
  7512  dw 7524h        ; L03_7524
  7514  dw 7537h        ; L03_7537
  7516  dw 753Eh        ; L03_753E
  7518  dw 7589h        ; L03_7589
  751A  dw 759Eh        ; L03_759E
  751C  dw 75A2h        ; L03_75A2
  751E  dw 75A6h        ; L03_75A6
  7520  dw 75AAh        ; L03_75AA
  7522  dw 7590h        ; L03_7590

L03_7524:      ; conversion ►Pol (jeton 02h), par la table 7510h
  7524  fdcb0bee       SET 5,(IY+11)         
  7528  cdd575         CALL 75D5             
  752B  2052           JR NZ,757F            
  752D  fe02           CP 02                 
  752F  c2bc0e         JP NZ,0EBC            
  7532  fdcb0bf6       SET 6,(IY+11)         
  7536  c9             RET                   

L03_7537:      ; conversion ►Cyl (jeton 03h), par la table 7510h
  7537  fd7e0b         LD A,(IY+11)          
  753A  cbbf           RES 7,A               
  753C  1805           JR 7543               

L03_753E:      ; conversion ►Sph (jeton 04h), par la table 7510h
  753E  fd7e0b         LD A,(IY+11)          
  7541  cbff           SET 7,A               
L03_7543:      ; vient de 03:753C
  7543  cbf7           SET 6,A               
  7545  fd770b         LD (IY+11),A          
  7548  cdd575         CALL 75D5             
  754B  2039           JR NZ,7586            
  754D  fe03           CP 03                 
  754F  c8             RET Z                 
  7550  fe02           CP 02                 
  7552  c2bc0e         JP NZ,0EBC            
  7555  cd8462         CALL 6284             
  7558  cd5e3d         CALL 3D5E             
  755B  cdfe36         CALL 36FE             
  755E  fdcb0086       RES 0,(IY+0)          ; trigflags
  7562  010201         LD BC,0102            
  7565  cda631         CALL 31A6             
  7568  c9             RET                   

L03_7569:      ; conversion ►Rec (jeton 01h), par la table 7510h
  7569  fdcb0bae       RES 5,(IY+11)         
  756D  fdcb0bb6       RES 6,(IY+11)         
  7571  cdd575         CALL 75D5             
  7574  2009           JR NZ,757F            
  7576  fe02           CP 02                 
  7578  c8             RET Z                 
  7579  fe03           CP 03                 
  757B  c8             RET Z                 
  757C  c3bc0e         JP 0EBC               

L03_757F:      ; vient de 03:752B, 03:7574
  757F  fe08           CP 08                 
  7581  3003           JR NC,7586            
  7583  cb47           BIT 0,A               
  7585  c0             RET NZ                
L03_7586:      ; vient de 03:754B, 03:7581, 03:75BE
  7586  c3b00e         JP 0EB0               

L03_7589:      ; conversion ►DMS (jeton 05h), par la table 7510h
  7589  cd9916         CALL 1699             
  758C  0610           LD B,10               
  758E  1802           JR 7592               

L03_7590:      ; conversion ►Frac (jeton 0Ah), par la table 7510h
  7590  0600           LD B,00               
L03_7592:      ; vient de 03:758E
  7592  cdc175         CALL 75C1             
  7595  fd7e0b         LD A,(IY+11)          
  7598  cbd7           SET 2,A               
  759A  cbdf           SET 3,A               
  759C  1815           JR 75B3               

L03_759E:      ; conversion ►Bin (jeton 06h), par la table 7510h
  759E  0610           LD B,10               
  75A0  180a           JR 75AC               

L03_75A2:      ; conversion ►Hex (jeton 07h), par la table 7510h
  75A2  0604           LD B,04               
  75A4  1806           JR 75AC               

L03_75A6:      ; conversion ►Oct (jeton 08h), par la table 7510h
  75A6  0608           LD B,08               
  75A8  1802           JR 75AC               

L03_75AA:      ; conversion ►Dec (jeton 09h), par la table 7510h
  75AA  0600           LD B,00               
L03_75AC:      ; vient de 03:75A0, 03:75A4, 03:75A8
  75AC  fd7e0b         LD A,(IY+11)          
  75AF  cb97           RES 2,A               
  75B1  cb9f           RES 3,A               
L03_75B3:      ; vient de 03:759C
  75B3  cba7           RES 4,A               
  75B5  b0             OR B                  
  75B6  fd770b         LD (IY+11),A          
  75B9  cdd10f         CALL 0FD1             
  75BC  fe08           CP 08                 
  75BE  30c6           JR NC,7586            
  75C0  c9             RET                   

L03_75C1:      ; 8 références
  75C1  fdcb0a56       BIT 2,(IY+10)         ; fmtflags
  75C5  200b           JR NZ,75D2            
  75C7  fdcb0a5e       BIT 3,(IY+10)         ; fmtflags
  75CB  2005           JR NZ,75D2            
  75CD  fdcb0a66       BIT 4,(IY+10)         ; fmtflags
  75D1  c8             RET Z                 
L03_75D2:      ; vient de 03:75C5, 03:75CB
  75D2  c3a80e         JP 0EA8               

L03_75D5:      ; vient de 03:7528, 03:7548, 03:7571
  75D5  cdd10f         CALL 0FD1             
  75D8  fe02           CP 02                 
  75DA  c0             RET NZ                
  75DB  d7             RST 10                
  75DC  eb             EX DE,HL              
  75DD  78             LD A,B                
  75DE  cdce18         CALL 18CE             ; _inc_ptr_ahl
  75E1  cd211c         CALL 1C21             ; _GETB_AHL
  75E4  bf             CP A                  
  75E5  c9             RET                   

L03_75E6:      ; avance et lit le jeton ; ARGUMENT s'il termine l'instruction ; 7 références
  75E6  cdbc76         CALL 76BC             
L03_75E9:      ; vient de 03:419E, 03:773B
  75E9  cd8677         CALL 7786             
  75EC  c0             RET NZ                
L03_75ED:      ; vient de 03:75F9
  75ED  c3b40e         JP 0EB4               

L03_75F0:      ; vient de 00:33C2, 03:4D3B
  75F0  cdbf76         CALL 76BF             
L03_75F3:      ; Z sur une virgule ; ARGUMENT en fin d'instruction, SYNTAX sur un autre jeton ; 7 références
  75F3  fe2f           CP 2F                 
  75F5  c8             RET Z                 
  75F6  cd8677         CALL 7786             
L03_75F9:      ; vient de 03:7619
  75F9  28f2           JR Z,75ED             
L03_75FB:      ; vient de 03:761E
  75FB  c3a40e         JP 0EA4               

L03_75FE:      ; met de côté l'argument suivant, dernier ou non, dans une équation temporaire ; vient de 00:3CE6, 03:462F, 03:4873, 03:4BF8, 03:552F
  75FE  cd2c78         CALL 782C             
  7601  b7             OR A                  
  7602  1803           JR 7607               

L03_7604:      ; met de côté l'argument suivant, qui ne doit pas être le dernier, dans une équation temporaire ; 7 références
  7604  cd2c78         CALL 782C             
L03_7607:      ; fonction 01h de la page 03h : argument délimité par 782Ch : lecture replacée sur le jeton d'arrêt, puis fonction 02h ; vient de 03:4385, 03:473C, 03:7602
  7607  f5             PUSH AF               
  7608  cdb07b         CALL 7BB0             
  760B  cdef18         CALL 18EF             ; _dec_ptr_dbe
  760E  eb             EX DE,HL              
  760F  4f             LD C,A                
  7610  78             LD A,B                
  7611  cd2743         CALL 4327             
  7614  41             LD B,C                
  7615  f1             POP AF                
L03_7616:      ; fonction 02h de la page 03h : retenue : ARGUMENT (A = 0) ou SYNTAX ; argument vide : SYNTAX ; sinon fonction 03h
  7616  3003           JR NC,761B            
  7618  b7             OR A                  
  7619  18de           JR 75F9               

L03_761B:      ; vient de 03:7616
  761B  b7             OR A                  
  761C  ed52           SBC HL,DE             
  761E  28db           JR Z,75FB             
L03_7620:      ; fonction 03h de la page 03h : recopie HL octets du programme dans une équation temporaire, après le nom du programme (CE0Fh) ; nom dans OP1 ; 7 références
  7620  e5             PUSH HL               
  7621  3a0fce         LD A,(CE0F)           
  7624  c603           ADD A,03              
  7626  5f             LD E,A                
  7627  1600           LD D,00               
  7629  19             ADD HL,DE             
  762A  cd741f         CALL 1F74             
  762D  cde218         CALL 18E2             ; _inc_ptr_bde
  7630  cde218         CALL 18E2             ; _inc_ptr_bde
  7633  eb             EX DE,HL              
  7634  78             LD A,B                
  7635  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  7638  210fce         LD HL,CE0F            
  763B  af             XOR A                 
  763C  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  763F  6e             LD L,(HL)             
  7640  67             LD H,A                
  7641  23             INC HL                
  7642  cd3638         CALL 3836             
  7645  c1             POP BC                
  7646  60             LD H,B                
  7647  69             LD L,C                
  7648  af             XOR A                 
  7649  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  764C  cdb07b         CALL 7BB0             
  764F  cdce18         CALL 18CE             ; _inc_ptr_ahl
  7652  b7             OR A                  
  7653  ed42           SBC HL,BC             
  7655  de00           SBC A,00              
  7657  f5             PUSH AF               
  7658  e5             PUSH HL               
  7659  ed5b19ce       LD DE,(CE19)          
  765D  b7             OR A                  
  765E  ed52           SBC HL,DE             
  7660  eb             EX DE,HL              
  7661  cdd953         CALL 53D9             
  7664  cd523d         CALL 3D52             
  7667  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  766A  e1             POP HL                
  766B  f1             POP AF                
  766C  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  766F  cd643d         CALL 3D64             ; _mm_ldir
  7672  c3df10         JP 10DF               ; _OP4TOOP1

L03_7675:      ; fonction 04h de la page 03h : mesure l'expression qui suit jusqu'à la fin de l'instruction : longueur dans HL, Z si vide ; 7 références
  7675  cdb07b         CALL 7BB0             
  7678  cdce18         CALL 18CE             ; _inc_ptr_ahl
  767B  f5             PUSH AF               
  767C  e5             PUSH HL               
  767D  cd1d42         CALL 421D             
  7680  78             LD A,B                
  7681  62             LD H,D                
  7682  6b             LD L,E                
  7683  cdef18         CALL 18EF             ; _dec_ptr_dbe
  7686  cd6e5a         CALL 5A6E             
  7689  d1             POP DE                
  768A  c1             POP BC                
  768B  b7             OR A                  
  768C  ed52           SBC HL,DE             
  768E  c9             RET                   

L03_768F:      ; vient de 03:6CB3
  768F  cd8f21         CALL 218F             
L03_7692:      ; exécute une commande à arguments : indice repris sur la pile, saut par la table 5045h ; vient de 03:6BEB
  7692  d1             POP DE                
  7693  f1             POP AF                
  7694  c1             POP BC                
  7695  b7             OR A                  
  7696  2808           JR Z,76A0             
  7698  fe11           CP 11                 
  769A  c2a40e         JP NZ,0EA4            
  769D  cd0a5b         CALL 5B0A             
L03_76A0:      ; vient de 03:7696
  76A0  cd8f21         CALL 218F             
  76A3  214550         LD HL,5045            
  76A6  0603           LD B,03               
  76A8  fdcb246e       BIT 5,(IY+36)         
  76AC  c4a031         CALL NZ,31A0          
  76AF  c0             RET NZ                
  76B0  5f             LD E,A                
  76B1  1600           LD D,00               
  76B3  19             ADD HL,DE             
  76B4  19             ADD HL,DE             
  76B5  cd3300         CALL 0033             
  76B8  3a21ce         LD A,(CE21)           
L03_76BB:      ; saute à la routine HL avec A = (CE21h) ; vient de 03:68A0, 03:74EC
  76BB  e9             JP (HL)               

L03_76BC:      ; 14 références
  76BC  cd2117         CALL 1721             
L03_76BF:      ; avance d'un octet dans le programme et lit le jeton ; 39 références
  76BF  cdb07b         CALL 7BB0             
  76C2  cdce18         CALL 18CE             ; _inc_ptr_ahl
  76C5  cd2743         CALL 4327             
  76C8  1803           JR 76CD               

L03_76CA:      ; lit le jeton à la position courante ; rend 0 après la fin du programme ; vient de 03:5866, 03:5A7F, 03:793C
  76CA  cdb07b         CALL 7BB0             
L03_76CD:      ; vient de 03:76C8, 03:76E8
  76CD  47             LD B,A                
  76CE  54             LD D,H                
  76CF  5d             LD E,L                
  76D0  cd211c         CALL 1C21             ; _GETB_AHL
  76D3  4f             LD C,A                
  76D4  3a1ece         LD A,(CE1E)           
  76D7  2a1fce         LD HL,(CE1F)          
  76DA  cd261c         CALL 1C26             
  76DD  3e00           LD A,00               
  76DF  d8             RET C                 
  76E0  79             LD A,C                
  76E1  c9             RET                   

L03_76E2:      ; fonction 06h de la page 03h : lit le jeton qui suit sans déplacer la position (adresse dans B:DE) ; 22 références
  76E2  cdb07b         CALL 7BB0             
  76E5  cdce18         CALL 18CE             ; _inc_ptr_ahl
  76E8  18e3           JR 76CD               

L03_76EA:      ; rend dans A le sommet de la pile des opérateurs, sans le retirer ; 10 références
  76EA  cd1622         CALL 2216             
L03_76ED:      ; vient de 03:76F4
  76ED  23             INC HL                
  76EE  7e             LD A,(HL)             
  76EF  c9             RET                   

L03_76F0:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:6AB1, 03:6AC6, 03:6AF7, 03:6B1B, 03:6B61
  76F0  cd1622         CALL 2216             
  76F3  23             INC HL                
  76F4  18f7           JR 76ED               

L03_76F6:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; 6 références
  76F6  cd0877         CALL 7708             
  76F9  200a           JR NZ,7705            
  76FB  cd0b00         CALL 000B             
  76FE  2005           JR NZ,7705            
  7700  cdea76         CALL 76EA             
  7703  b7             OR A                  
  7704  c8             RET Z                 
L03_7705:      ; 7 références
  7705  c3a40e         JP 0EA4               

L03_7708:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; 6 références
  7708  3a0ece         LD A,(CE0E)           
  770B  e61f           AND 1F                
  770D  fe12           CP 12                 
  770F  c9             RET                   

L03_7710:      ; fonction 07h de la page 03h : lit un nom de variable en argument : nom en clair, xStat, yStat, fStat ou FldPic ; vient de 03:414B, 03:4A4B, 03:5411
  7710  cde675         CALL 75E6             
  7713  fe3c           CP 3C                 
  7715  28ee           JR Z,7705             
  7717  fe3d           CP 3D                 
  7719  203e           JR NZ,7759            
  771B  cdbf76         CALL 76BF             
  771E  fe3d           CP 3D                 
  7720  2811           JR Z,7733             
  7722  fe33           CP 33                 
  7724  2808           JR Z,772E             
  7726  fe34           CP 34                 
  7728  2804           JR Z,772E             
  772A  fe35           CP 35                 
  772C  20d7           JR NZ,7705            
L03_772E:      ; vient de 03:7724, 03:7728
  772E  cdce33         CALL 33CE             
  7731  1850           JR 7783               

L03_7733:      ; vient de 03:7720
  7733  cd191a         CALL 1A19             
  7736  184b           JR 7783               

L03_7738:      ; 7 références
  7738  cdbf76         CALL 76BF             
L03_773B:      ; vient de 00:331A, 03:47BB, 03:4D74, 03:5366
  773B  cde975         CALL 75E9             
  773E  fdcb1c76       BIT 6,(IY+28)         
  7742  2813           JR Z,7757             
  7744  fdcb1cb6       RES 6,(IY+28)         
  7748  fe3d           CP 3D                 
  774A  200b           JR NZ,7757            
  774C  cde276         CALL 76E2             
  774F  fe3d           CP 3D                 
  7751  20b2           JR NZ,7705            
  7753  3e3d           LD A,3D               
  7755  1808           JR 775F               

L03_7757:      ; vient de 03:7742, 03:774A
  7757  fe3b           CP 3B                 
L03_7759:      ; fonction 08h de la page 03h : met dans OP1 le nom de variable écrit en clair (jetons 32h à 3Dh), puis teste la fin d'instruction ; vient de 03:41A3, 03:7719
  7759  30aa           JR NC,7705            
  775B  fe32           CP 32                 
  775D  38a6           JR C,7705             
L03_775F:      ; 11 références
  775F  f5             PUSH AF               
  7760  cd2112         CALL 1221             ; _OP1SET0
  7763  f1             POP AF                
  7764  d632           SUB 32                
  7766  2804           JR Z,776C             
  7768  fe09           CP 09                 
  776A  3807           JR C,7773             
L03_776C:      ; vient de 03:7766
  776C  fe0b           CP 0B                 
  776E  3e01           LD A,01               
  7770  c4bf76         CALL NZ,76BF          
L03_7773:      ; vient de 03:776A
  7773  47             LD B,A                
  7774  118ac0         LD DE,C08A            ; adresse de _OP1EXPM
  7777  12             LD (DE),A             
L03_7778:      ; vient de 03:7781
  7778  c5             PUSH BC               
  7779  d5             PUSH DE               
  777A  cdbf76         CALL 76BF             
  777D  d1             POP DE                
  777E  13             INC DE                
  777F  12             LD (DE),A             
  7780  c1             POP BC                
  7781  10f5           DJNZ 7778             
L03_7783:      ; lit le jeton suivant sans avancer ; Z sur :, fin de ligne ou fin du programme ; 48 références
  7783  cde276         CALL 76E2             
L03_7786:      ; vient de 03:75E9, 03:75F6
  7786  fe6e           CP 6E                 
  7788  c8             RET Z                 
L03_7789:      ; teste la fin d'instruction (00h ou 6Fh) ; vient de 03:588A
  7789  b7             OR A                  
  778A  c8             RET Z                 
  778B  fe6f           CP 6F                 
  778D  c9             RET                   

L03_778E:      ; vient de 03:430E, 03:6897
  778E  213e59         LD HL,593E            
  7791  b7             OR A                  
  7792  ed42           SBC HL,BC             
  7794  c8             RET Z                 
  7795  213659         LD HL,5936            
  7798  b7             OR A                  
  7799  ed42           SBC HL,BC             
  779B  c9             RET                   

L03_779C:      ; vient de 03:4434, 03:46E9, 03:6935
  779C  d7             RST 10                
  779D  d8             RET C                 
  779E  cd4d66         CALL 664D             
  77A1  af             XOR A                 
  77A2  3289c0         LD (C089),A           ; _OP1
  77A5  c9             RET                   

L03_77A6:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:6955
  77A6  fe32           CP 32                 
  77A8  3814           JR C,77BE             
  77AA  fe3b           CP 3B                 
  77AC  d8             RET C                 
  77AD  fe3d           CP 3D                 
  77AF  380d           JR C,77BE             
  77B1  c8             RET Z                 
  77B2  fe41           CP 41                 
  77B4  3808           JR C,77BE             
  77B6  c8             RET Z                 
  77B7  febf           CP BF                 
  77B9  3803           JR C,77BE             
  77BB  fec1           CP C1                 
  77BD  d8             RET C                 
L03_77BE:      ; vient de 03:77A8, 03:77AF, 03:77B4, 03:77B9
  77BE  c30e5b         JP 5B0E               

L03_77C1:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:77E3, 03:781D
  77C1  219fc0         LD HL,C09F            ; adresse de _OP3
  77C4  af             XOR A                 
  77C5  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  77C8  cd0e36         CALL 360E             ; _ABS_MOV10B
  77CB  c9             RET                   

L03_77CC:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:6346, 03:6430, 03:6560, 03:65A5
  77CC  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  77CF  cd4522         CALL 2245             
  77D2  cd1235         CALL 3512             
  77D5  cde177         CALL 77E1             
  77D8  c5             PUSH BC               
  77D9  e5             PUSH HL               
  77DA  f5             PUSH AF               
  77DB  cdd121         CALL 21D1             
  77DE  f1             POP AF                
  77DF  1815           JR 77F6               

L03_77E1:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:77D5
  77E1  f5             PUSH AF               
  77E2  e5             PUSH HL               
  77E3  cdc177         CALL 77C1             
  77E6  1189c0         LD DE,C089            ; adresse de _OP1
  77E9  3a9fc0         LD A,(C09F)           ; _OP3
  77EC  e61f           AND 1F                
  77EE  3a8cc0         LD A,(C08C)           ; _OP1M
  77F1  2025           JR NZ,7818            
L03_77F3:      ; vient de 03:7826
  77F3  cdfa77         CALL 77FA             
L03_77F6:      ; vient de 03:77DF, 03:781B
  77F6  e1             POP HL                
  77F7  c1             POP BC                
  77F8  78             LD A,B                
  77F9  c9             RET                   

L03_77FA:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:77F3, 03:7818
  77FA  b7             OR A                  
  77FB  2005           JR NZ,7802            
  77FD  21a2c0         LD HL,C0A2            ; adresse de _OP3M
  7800  be             CP (HL)               
  7801  c8             RET Z                 
L03_7802:      ; vient de 03:77FB
  7802  219fc0         LD HL,C09F            ; adresse de _OP3
  7805  7e             LD A,(HL)             
  7806  e69f           AND 9F                
  7808  47             LD B,A                
  7809  1a             LD A,(DE)             
  780A  e69f           AND 9F                
  780C  b8             CP B                  
  780D  c0             RET NZ                
  780E  0609           LD B,09               
L03_7810:      ; vient de 03:7815
  7810  13             INC DE                
  7811  23             INC HL                
  7812  1a             LD A,(DE)             
  7813  be             CP (HL)               
  7814  c0             RET NZ                
  7815  10f9           DJNZ 7810             
  7817  c9             RET                   

L03_7818:      ; vient de 03:77F1
  7818  cdfa77         CALL 77FA             
  781B  20d9           JR NZ,77F6            
  781D  cdc177         CALL 77C1             
  7820  3a97c0         LD A,(C097)           ; _OP2M
  7823  1194c0         LD DE,C094            ; adresse de _OP2
  7826  18cb           JR 77F3               

L03_7828:      ; fonction 09h de la page 03h : cherche la fin de l'expression (fin d'instruction ou parenthèse fermante de trop) sans bouger ; vient de 03:4381, 03:46C7, 03:4870, 03:52D6
  7828  06ff           LD B,FF               
  782A  1802           JR 782E               

L03_782C:      ; fonction 12h de la page 03h : cherche la fin de l'argument (virgule, ∠, parenthèse fermante de trop, fin d'instruction) sans bouger ; 6 références
  782C  0600           LD B,00               
L03_782E:      ; vient de 03:782A
  782E  cdb07b         CALL 7BB0             
  7831  f5             PUSH AF               
  7832  e5             PUSH HL               
  7833  110000         LD DE,0000            
  7836  c5             PUSH BC               
L03_7837:      ; vient de 03:7848, 03:784B, 03:7874, 03:789C, 03:78E9
  7837  d5             PUSH DE               
  7838  cd8377         CALL 7783             
  783B  ca1a79         JP Z,791A             
  783E  cd6e5a         CALL 5A6E             
  7841  fe10           CP 10                 
  7843  2008           JR NZ,784D            
  7845  d1             POP DE                
  7846  7b             LD A,E                
  7847  b7             OR A                  
  7848  20ed           JR NZ,7837            
  784A  14             INC D                 
  784B  18ea           JR 7837               

L03_784D:      ; vient de 03:7843
  784D  fe44           CP 44                 
  784F  2819           JR Z,786A             
  7851  fee0           CP E0                 
  7853  2815           JR Z,786A             
  7855  fe2d           CP 2D                 
  7857  2811           JR Z,786A             
  7859  feff           CP FF                 
  785B  280d           JR Z,786A             
  785D  fee1           CP E1                 
  785F  2015           JR NZ,7876            
  7861  cde218         CALL 18E2             ; _inc_ptr_bde
  7864  cde218         CALL 18E2             ; _inc_ptr_bde
  7867  cd6e5a         CALL 5A6E             
L03_786A:      ; vient de 03:784F, 03:7853, 03:7857, 03:785B, 03:7871
  786A  cdbf76         CALL 76BF             
  786D  da1f79         JP C,791F             
  7870  b7             OR A                  
  7871  20f7           JR NZ,786A            
  7873  d1             POP DE                
  7874  18c1           JR 7837               

L03_7876:      ; vient de 03:785F
  7876  fe3f           CP 3F                 
  7878  2009           JR NZ,7883            
  787A  e1             POP HL                
  787B  e3             EX (SP),HL            
  787C  cb14           RL H                  
  787E  da0e5b         JP C,5B0E             
  7881  e3             EX (SP),HL            
  7882  e5             PUSH HL               
L03_7883:      ; vient de 03:7878
  7883  fe32           CP 32                 
  7885  282f           JR Z,78B6             
  7887  fe33           CP 33                 
  7889  3839           JR C,78C4             
  788B  fe3b           CP 3B                 
  788D  300f           JR NC,789E            
  788F  d632           SUB 32                
  7891  6f             LD L,A                
L03_7892:      ; vient de 03:78A9, 03:78C0
  7892  78             LD A,B                
  7893  2600           LD H,00               
  7895  19             ADD HL,DE             
  7896  ce00           ADC A,00              
  7898  cd2743         CALL 4327             
L03_789B:      ; vient de 03:78AE, 03:78B4, 03:78C2
  789B  d1             POP DE                
L03_789C:      ; vient de 03:78CB
  789C  1899           JR 7837               

L03_789E:      ; vient de 03:788D
  789E  fe8e           CP 8E                 
  78A0  200e           JR NZ,78B0            
  78A2  cd8377         CALL 7783             
  78A5  2e00           LD L,00               
  78A7  fe32           CP 32                 
  78A9  20e7           JR NZ,7892            
  78AB  cdc91b         CALL 1BC9             
  78AE  18eb           JR 789B               

L03_78B0:      ; vient de 03:78A0
  78B0  fe3d           CP 3D                 
  78B2  2802           JR Z,78B6             
  78B4  30e5           JR NC,789B            
L03_78B6:      ; vient de 03:7885, 03:78B2
  78B6  f5             PUSH AF               
  78B7  cdbf76         CALL 76BF             
  78BA  385d           JR C,7919             
  78BC  6f             LD L,A                
  78BD  f1             POP AF                
  78BE  fe3d           CP 3D                 
  78C0  20d0           JR NZ,7892            
  78C2  18d7           JR 789B               

L03_78C4:      ; vient de 03:7889
  78C4  d1             POP DE                
  78C5  fe11           CP 11                 
  78C7  2008           JR NZ,78D1            
  78C9  7b             LD A,E                
  78CA  b7             OR A                  
  78CB  20cf           JR NZ,789C            
  78CD  15             DEC D                 
  78CE  faf678         JP M,78F6             
L03_78D1:      ; vient de 03:78C7
  78D1  fe0c           CP 0C                 
  78D3  2804           JR Z,78D9             
  78D5  fe0e           CP 0E                 
  78D7  2003           JR NZ,78DC            
L03_78D9:      ; vient de 03:78D3
  78D9  1c             INC E                 
  78DA  180d           JR 78E9               

L03_78DC:      ; vient de 03:78D7
  78DC  fe0d           CP 0D                 
  78DE  2804           JR Z,78E4             
  78E0  fe0f           CP 0F                 
  78E2  2017           JR NZ,78FB            
L03_78E4:      ; vient de 03:78DE
  78E4  7b             LD A,E                
  78E5  b7             OR A                  
  78E6  2801           JR Z,78E9             
  78E8  1d             DEC E                 
L03_78E9:      ; 6 références
  78E9  c33778         JP 7837               

L03_78EC:      ; vient de 03:7903
  78EC  fe2e           CP 2E                 
  78EE  20f9           JR NZ,78E9            
  78F0  7a             LD A,D                
  78F1  b3             OR E                  
  78F2  3e2e           LD A,2E               
  78F4  20f3           JR NZ,78E9            
L03_78F6:      ; vient de 03:78CE
  78F6  cd2279         CALL 7922             
  78F9  1821           JR 791C               

L03_78FB:      ; vient de 03:78E2
  78FB  e1             POP HL                
  78FC  e5             PUSH HL               
  78FD  cb14           RL H                  
  78FF  38e8           JR C,78E9             
  7901  fe2f           CP 2F                 
  7903  20e7           JR NZ,78EC            
  7905  7a             LD A,D                
  7906  b3             OR E                  
  7907  20e0           JR NZ,78E9            
  7909  cd2279         CALL 7922             
L03_790C:      ; vient de 03:791D
  790C  e1             POP HL                
  790D  e1             POP HL                
  790E  221cce         LD (CE1C),HL          
  7911  e1             POP HL                
  7912  6f             LD L,A                
  7913  7c             LD A,H                
  7914  321bce         LD (CE1B),A           
  7917  7d             LD A,L                
  7918  c9             RET                   

L03_7919:      ; vient de 03:78BA
  7919  f1             POP AF                
L03_791A:      ; vient de 03:783B
  791A  e1             POP HL                
  791B  af             XOR A                 
L03_791C:      ; vient de 03:78F9, 03:7920
  791C  37             SCF                   
  791D  18ed           JR 790C               

L03_791F:      ; vient de 03:786D
  791F  e1             POP HL                
  7920  18fa           JR 791C               

L03_7922:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:78F6, 03:7909
  7922  f5             PUSH AF               
  7923  cdb07b         CALL 7BB0             
  7926  eb             EX DE,HL              
  7927  47             LD B,A                
  7928  f1             POP AF                
  7929  c9             RET                   

L03_792A:      ; fonction 14h de la page 03h : parcourt l'équation : crée les variables absentes, marque les autres (bit 7), suit les équations citées (bit 6) ; vient de 03:59B2
  792A  cdcc00         CALL 00CC             
  792D  cdac31         CALL 31AC             
  7930  cdb231         CALL 31B2             
  7933  210000         LD HL,0000            
  7936  22c0c0         LD (C0C0),HL          ; _OP6
  7939  22c1c0         LD (C0C1),HL          ; _OP6EXPM
L03_793C:      ; vient de 03:79E1
  793C  cdca76         CALL 76CA             
  793F  110000         LD DE,0000            
  7942  3019           JR NC,795D            
L03_7944:      ; vient de 03:795B
  7944  2ac1c0         LD HL,(C0C1)          ; _OP6EXPM
  7947  7c             LD A,H                
  7948  b5             OR L                  
  7949  c8             RET Z                 
  794A  2b             DEC HL                
  794B  22c1c0         LD (C0C1),HL          ; _OP6EXPM
  794E  cd7121         CALL 2171             
  7951  c5             PUSH BC               
  7952  cdb559         CALL 59B5             
  7955  d1             POP DE                
L03_7956:      ; vient de 03:796A, 03:798E, 03:7A1B
  7956  d5             PUSH DE               
  7957  cdbf76         CALL 76BF             
  795A  d1             POP DE                
  795B  38e7           JR C,7944             
L03_795D:      ; vient de 03:7942
  795D  fe10           CP 10                 
  795F  2808           JR Z,7969             
  7961  fe0c           CP 0C                 
  7963  2804           JR Z,7969             
  7965  fe0e           CP 0E                 
  7967  2003           JR NZ,796C            
L03_7969:      ; vient de 03:795F, 03:7963
  7969  13             INC DE                
  796A  18ea           JR 7956               

L03_796C:      ; vient de 03:7967
  796C  fe44           CP 44                 
  796E  2815           JR Z,7985             
  7970  fee0           CP E0                 
  7972  2811           JR Z,7985             
  7974  fe2d           CP 2D                 
  7976  280d           JR Z,7985             
  7978  fee1           CP E1                 
  797A  2014           JR NZ,7990            
  797C  cdb07b         CALL 7BB0             
  797F  cd5c55         CALL 555C             
  7982  cd2743         CALL 4327             
L03_7985:      ; vient de 03:796E, 03:7972, 03:7976, 03:798C
  7985  d5             PUSH DE               
  7986  cdbf76         CALL 76BF             
  7989  d1             POP DE                
  798A  d8             RET C                 
  798B  b7             OR A                  
  798C  20f7           JR NZ,7985            
  798E  18c6           JR 7956               

L03_7990:      ; vient de 03:797A
  7990  feff           CP FF                 
  7992  caa40e         JP Z,0EA4             
  7995  fe32           CP 32                 
  7997  da127a         JP C,7A12             
  799A  fe3e           CP 3E                 
  799C  305a           JR NC,79F8            
  799E  d5             PUSH DE               
  799F  f5             PUSH AF               
  79A0  cd5f77         CALL 775F             
  79A3  f1             POP AF                
  79A4  fe3d           CP 3D                 
  79A6  2865           JR Z,7A0D             
  79A8  f5             PUSH AF               
  79A9  fe3c           CP 3C                 
  79AB  cc6a7a         CALL Z,7A6A           
  79AE  d7             RST 10                
  79AF  da557a         JP C,7A55             
  79B2  e61f           AND 1F                
  79B4  fe08           CP 08                 
  79B6  282c           JR Z,79E4             
  79B8  fe09           CP 09                 
  79BA  2828           JR Z,79E4             
  79BC  fe0d           CP 0D                 
  79BE  3805           JR C,79C5             
  79C0  fe13           CP 13                 
  79C2  dab00e         JP C,0EB0             
L03_79C5:      ; vient de 03:79BE
  79C5  cd4c17         CALL 174C             
  79C8  201d           JR NZ,79E7            
  79CA  f1             POP AF                
  79CB  3e0a           LD A,0A               
  79CD  cb76           BIT 6,(HL)            
  79CF  2024           JR NZ,79F5            
  79D1  cbf6           SET 6,(HL)            
  79D3  cd135a         CALL 5A13             
  79D6  c1             POP BC                
  79D7  cd4421         CALL 2144             
  79DA  2ac1c0         LD HL,(C0C1)          ; _OP6EXPM
  79DD  23             INC HL                
  79DE  22c1c0         LD (C0C1),HL          ; _OP6EXPM
  79E1  c33c79         JP 793C               

L03_79E4:      ; vient de 03:79B6, 03:79BA
  79E4  f1             POP AF                
  79E5  180e           JR 79F5               

L03_79E7:      ; vient de 03:79C8
  79E7  f1             POP AF                
  79E8  fe3c           CP 3C                 
  79EA  2809           JR Z,79F5             
  79EC  cb7e           BIT 7,(HL)            
  79EE  2005           JR NZ,79F5            
  79F0  cbfe           SET 7,(HL)            
  79F2  cd357b         CALL 7B35             
L03_79F5:      ; 6 références
  79F5  d1             POP DE                
  79F6  1823           JR 7A1B               

L03_79F8:      ; vient de 03:799C
  79F8  fe3f           CP 3F                 
  79FA  202c           JR NZ,7A28            
  79FC  2ac1c0         LD HL,(C0C1)          ; _OP6EXPM
  79FF  7c             LD A,H                
  7A00  b5             OR L                  
  7A01  2018           JR NZ,7A1B            
  7A03  7a             LD A,D                
  7A04  b3             OR E                  
  7A05  2014           JR NZ,7A1B            
  7A07  3c             INC A                 
  7A08  32c0c0         LD (C0C0),A           ; _OP6
  7A0B  180e           JR 7A1B               

L03_7A0D:      ; vient de 03:79A6
  7A0D  cd777a         CALL 7A77             
  7A10  18e3           JR 79F5               

L03_7A12:      ; vient de 03:7997
  7A12  fe11           CP 11                 
  7A14  2008           JR NZ,7A1E            
L03_7A16:      ; vient de 03:7A20, 03:7A24
  7A16  7a             LD A,D                
  7A17  b3             OR E                  
  7A18  2801           JR Z,7A1B             
  7A1A  1b             DEC DE                
L03_7A1B:      ; 9 références
  7A1B  c35679         JP 7956               

L03_7A1E:      ; vient de 03:7A14
  7A1E  fe0d           CP 0D                 
  7A20  28f4           JR Z,7A16             
  7A22  fe0f           CP 0F                 
  7A24  28f0           JR Z,7A16             
  7A26  18f3           JR 7A1B               

L03_7A28:      ; vient de 03:79FA
  7A28  fe8e           CP 8E                 
  7A2A  2013           JR NZ,7A3F            
  7A2C  d5             PUSH DE               
  7A2D  cd8377         CALL 7783             
  7A30  fe32           CP 32                 
  7A32  2005           JR NZ,7A39            
  7A34  cdc91b         CALL 1BC9             
  7A37  1803           JR 7A3C               

L03_7A39:      ; vient de 03:7A32
  7A39  cdbf76         CALL 76BF             
L03_7A3C:      ; vient de 03:7A37
  7A3C  d1             POP DE                
  7A3D  18dc           JR 7A1B               

L03_7A3F:      ; vient de 03:7A2A
  7A3F  fed7           CP D7                 
  7A41  2831           JR Z,7A74             
  7A43  fe6e           CP 6E                 
  7A45  282d           JR Z,7A74             
  7A47  fe3e           CP 3E                 
  7A49  20d0           JR NZ,7A1B            
  7A4B  d5             PUSH DE               
  7A4C  cd207b         CALL 7B20             
  7A4F  cd207b         CALL 7B20             
  7A52  d1             POP DE                
  7A53  18c6           JR 7A1B               

L03_7A55:      ; vient de 03:79AF
  7A55  f1             POP AF                
  7A56  fe3b           CP 3B                 
  7A58  cac00e         JP Z,0EC0             
  7A5B  dc607a         CALL C,7A60           
  7A5E  1895           JR 79F5               

L03_7A60:      ; solveur : crée comme réel une variable absente de l'équation ; vient de 03:7A5B
  7A60  cdc01e         CALL 1EC0             ; _CREATEREAL
  7A63  3e95           LD A,95               
  7A65  77             LD (HL),A             
  7A66  cdb831         CALL 31B8             
  7A69  c9             RET                   

L03_7A6A:      ; vient de 03:5DB1, 03:79AB
  7A6A  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  7A6D  fe41           CP 41                 
  7A6F  2803           JR Z,7A74             
  7A71  fe66           CP 66                 
  7A73  c0             RET NZ                
L03_7A74:      ; 15 références
  7A74  c3d50e         JP 0ED5               

L03_7A77:      ; vient de 03:5DF9, 03:7A0D
  7A77  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  7A7A  fdcb034e       BIT 1,(IY+3)          ; graphflags
  7A7E  281f           JR Z,7A9F             
  7A80  cd0201         CALL 0102             
  7A83  281a           JR Z,7A9F             
  7A85  fdcb1a56       BIT 2,(IY+26)         
  7A89  2014           JR NZ,7A9F            
  7A8B  fe08           CP 08                 
  7A8D  28e5           JR Z,7A74             
  7A8F  fe09           CP 09                 
  7A91  28e1           JR Z,7A74             
  7A93  fe0a           CP 0A                 
  7A95  28dd           JR Z,7A74             
  7A97  fe0e           CP 0E                 
  7A99  28d9           JR Z,7A74             
  7A9B  fe20           CP 20                 
  7A9D  28d5           JR Z,7A74             
L03_7A9F:      ; vient de 03:7A7E, 03:7A83, 03:7A89
  7A9F  fe04           CP 04                 
  7AA1  28d1           JR Z,7A74             
  7AA3  fe05           CP 05                 
  7AA5  28cd           JR Z,7A74             
  7AA7  fe1b           CP 1B                 
  7AA9  28c9           JR Z,7A74             
  7AAB  fe1a           CP 1A                 
  7AAD  28c5           JR Z,7A74             
  7AAF  c9             RET                   

L03_7AB0:      ; contrôle des noms dans une équation : QIn refusé (INVALID), solution hors des axes du champ (FLD-ORDER) ; vient de 03:5E3E, 03:6938
  7AB0  cdc019         CALL 19C0             
  7AB3  c8             RET Z                 
  7AB4  cd1300         CALL 0013             
  7AB7  c0             RET NZ                
L03_7AB8:      ; vient de 00:32A2
  7AB8  cd0201         CALL 0102             
  7ABB  2836           JR Z,7AF3             
  7ABD  cd887c         CALL 7C88             
  7AC0  2808           JR Z,7ACA             
  7AC2  cd727c         CALL 7C72             
  7AC5  cad50e         JP Z,0ED5             
  7AC8  1829           JR 7AF3               

L03_7ACA:      ; vient de 03:7AC0
  7ACA  e5             PUSH HL               
  7ACB  c5             PUSH BC               
  7ACC  d630           SUB 30                
  7ACE  fdcb1a5e       BIT 3,(IY+26)         
  7AD2  280b           JR Z,7ADF             
  7AD4  f610           OR 10                 
  7AD6  21efc7         LD HL,C7EF            
  7AD9  be             CP (HL)               
L03_7ADA:      ; vient de 03:7AEF
  7ADA  c2880e         JP NZ,0E88            
  7ADD  1812           JR 7AF1               

L03_7ADF:      ; vient de 03:7AD2
  7ADF  fdcb1a66       BIT 4,(IY+26)         
  7AE3  280c           JR Z,7AF1             
  7AE5  f610           OR 10                 
  7AE7  21f0c7         LD HL,C7F0            
  7AEA  010200         LD BC,0002            
  7AED  edb1           CPIR                  
  7AEF  20e9           JR NZ,7ADA            
L03_7AF1:      ; vient de 03:7ADD, 03:7AE3
  7AF1  c1             POP BC                
  7AF2  e1             POP HL                
L03_7AF3:      ; vient de 03:7ABB, 03:7AC8
  7AF3  ed5b8ac0       LD DE,(C08A)          ; _OP1EXPM
  7AF7  cdf300         CALL 00F3             
  7AFA  2017           JR NZ,7B13            
  7AFC  210178         LD HL,7801            
  7AFF  b7             OR A                  
  7B00  ed52           SBC HL,DE             
  7B02  ca747a         JP Z,7A74             
  7B05  cdf800         CALL 00F8             
  7B08  2809           JR Z,7B13             
  7B0A  210172         LD HL,7201            
  7B0D  b7             OR A                  
  7B0E  ed52           SBC HL,DE             
  7B10  ca747a         JP Z,7A74             
L03_7B13:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:5E50, 03:7AFA, 03:7B08
  7B13  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  7B16  110179         LD DE,7901            
  7B19  b7             OR A                  
  7B1A  ed52           SBC HL,DE             
  7B1C  c0             RET NZ                
  7B1D  c3747a         JP 7A74               

L03_7B20:      ; vient de 03:7A4C, 03:7A4F
  7B20  cde276         CALL 76E2             
  7B23  d8             RET C                 
  7B24  fe33           CP 33                 
  7B26  d8             RET C                 
  7B27  fe3b           CP 3B                 
  7B29  d0             RET NC                
  7B2A  d632           SUB 32                
  7B2C  6f             LD L,A                
  7B2D  af             XOR A                 
  7B2E  67             LD H,A                
  7B2F  19             ADD HL,DE             
  7B30  80             ADD A,B               
  7B31  cd2743         CALL 4327             
  7B34  c9             RET                   

L03_7B35:      ; solveur : descend au bas de la table des symboles l'entrée de la variable (HL) ; vient de 03:79F2
  7B35  229fc0         LD (C09F),HL          ; _OP3
  7B38  2b             DEC HL                
  7B39  2b             DEC HL                
  7B3A  2b             DEC HL                
  7B3B  2b             DEC HL                
  7B3C  2b             DEC HL                
  7B3D  7e             LD A,(HL)             
  7B3E  c606           ADD A,06              
  7B40  4f             LD C,A                
  7B41  0600           LD B,00               
  7B43  c5             PUSH BC               
  7B44  11b4c0         LD DE,C0B4            ; adresse de _OP4EXT
  7B47  2a9fc0         LD HL,(C09F)          ; _OP3
  7B4A  edb8           LDDR                  
  7B4C  13             INC DE                
  7B4D  d5             PUSH DE               
  7B4E  23             INC HL                
  7B4F  ed5b98d2       LD DE,(D298)          
  7B53  13             INC DE                
  7B54  d5             PUSH DE               
  7B55  b7             OR A                  
  7B56  ed52           SBC HL,DE             
  7B58  280a           JR Z,7B64             
  7B5A  44             LD B,H                
  7B5B  4d             LD C,L                
  7B5C  19             ADD HL,DE             
  7B5D  2b             DEC HL                
  7B5E  ed5b9fc0       LD DE,(C09F)          ; _OP3
  7B62  edb8           LDDR                  
L03_7B64:      ; vient de 03:7B58
  7B64  d1             POP DE                
  7B65  e1             POP HL                
  7B66  c1             POP BC                
  7B67  edb0           LDIR                  
  7B69  c9             RET                   

L03_7B6A:      ; vient de 03:6285, 03:677D
  7B6A  210341         LD HL,4103            
  7B6D  228ac0         LD (C08A),HL          ; _OP1EXPM
  7B70  216e73         LD HL,736E            
  7B73  228cc0         LD (C08C),HL          ; _OP1M
  7B76  c9             RET                   

L03_7B77:      ; 8 références
  7B77  2ae6c9         LD HL,(C9E6)          
  7B7A  7c             LD A,H                
  7B7B  b5             OR L                  
  7B7C  c9             RET                   

L03_7B7D:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:5F71, 03:5FB7, 03:5FE6, 03:6005
  7B7D  2ae2c9         LD HL,(C9E2)          
  7B80  cd0d22         CALL 220D             
  7B83  118100         LD DE,0081            
  7B86  b7             OR A                  
  7B87  ed52           SBC HL,DE             
  7B89  7e             LD A,(HL)             
  7B8A  47             LD B,A                
  7B8B  04             INC B                 
  7B8C  118ac0         LD DE,C08A            ; adresse de _OP1EXPM
L03_7B8F:      ; vient de 03:7B94
  7B8F  1a             LD A,(DE)             
  7B90  be             CP (HL)               
  7B91  c0             RET NZ                
  7B92  23             INC HL                
  7B93  13             INC DE                
  7B94  10f9           DJNZ 7B8F             
  7B96  c9             RET                   

L03_7B97:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:6CEB, 03:6D0C
  7B97  fdcb0086       RES 0,(IY+0)          ; trigflags
  7B9B  e601           AND 01                
  7B9D  c4fb16         CALL NZ,16FB          
  7BA0  d7             RST 10                
  7BA1  eb             EX DE,HL              
  7BA2  78             LD A,B                
  7BA3  cd943d         CALL 3D94             
  7BA6  eb             EX DE,HL              
  7BA7  22c0c0         LD (C0C0),HL          ; _OP6
  7BAA  cdd838         CALL 38D8             
  7BAD  c34022         JP 2240               

L03_7BB0:      ; charge la position courante dans le programme (CE1Bh, CE1Ch) ; 18 références
  7BB0  3a1bce         LD A,(CE1B)           
  7BB3  2a1cce         LD HL,(CE1C)          
  7BB6  c9             RET                   

L03_7BB7:      ; rend dans A et HL les trois octets rangés en CE18h ; vient de 03:49A3, 03:49FB, 03:57E2, 03:57F4
  7BB7  3a18ce         LD A,(CE18)           
  7BBA  2a19ce         LD HL,(CE19)          
  7BBD  c9             RET                   

L03_7BBE:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:5F82, 03:64BE
  7BBE  fe04           CP 04                 
  7BC0  c8             RET Z                 
  7BC1  fe05           CP 05                 
  7BC3  c9             RET                   

L03_7BC4:      ; détache et supprime l'équation attachée à une variable ; vient de 00:32A8, 03:64D3, 03:6524, 03:6FD8
  7BC4  cd2b5e         CALL 5E2B             
  7BC7  cdb71a         CALL 1AB7             
  7BCA  b7             OR A                  
  7BCB  c8             RET Z                 
  7BCC  fdcb176e       BIT 5,(IY+23)         
  7BD0  2011           JR NZ,7BE3            
  7BD2  0600           LD B,00               
  7BD4  70             LD (HL),B             
  7BD5  f5             PUSH AF               
  7BD6  cda63d         CALL 3DA6             
  7BD9  d7             RST 10                
  7BDA  d40520         CALL NC,2005          ; _delvar
  7BDD  f1             POP AF                
  7BDE  cded24         CALL 24ED             
  7BE1  ae             XOR (HL)              
  7BE2  77             LD (HL),A             
L03_7BE3:      ; vient de 03:7BD0
  7BE3  c3df10         JP 10DF               ; _OP4TOOP1

L03_7BE6:      ; utilisée seulement par la commande ClrLsts ; vient de 03:64DF
  7BE6  df             RST 18                
  7BE7  cd8511         CALL 1185             ; _OP4TOOP6
  7BEA  cd237c         CALL 7C23             
  7BED  cda63d         CALL 3DA6             
  7BF0  cdcf62         CALL 62CF             
  7BF3  cd2b5e         CALL 5E2B             
  7BF6  360a           LD (HL),0A            
  7BF8  3a8cc0         LD A,(C08C)           ; _OP1M
  7BFB  f5             PUSH AF               
  7BFC  cded24         CALL 24ED             
  7BFF  b6             OR (HL)               
  7C00  77             LD (HL),A             
  7C01  cd3622         CALL 2236             
  7C04  f1             POP AF                
  7C05  f5             PUSH AF               
  7C06  cda63d         CALL 3DA6             
  7C09  3e0a           LD A,0A               
  7C0B  3289c0         LD (C089),A           ; _OP1
  7C0E  d7             RST 10                
  7C0F  cd3431         CALL 3134             
  7C12  cdc221         CALL 21C2             
  7C15  cdda10         CALL 10DA             ; _OP6TOOP1
  7C18  d7             RST 10                
  7C19  f1             POP AF                
  7C1A  e5             PUSH HL               
  7C1B  f5             PUSH AF               
  7C1C  cdb71a         CALL 1AB7             
  7C1F  f1             POP AF                
  7C20  77             LD (HL),A             
  7C21  e1             POP HL                
  7C22  c9             RET                   

L03_7C23:      ; cherche le premier numéro libre d'équation attachée (tableau CF8Bh) ; vient de 03:7BEA
  7C23  218bcf         LD HL,CF8B            
  7C26  0e00           LD C,00               
L03_7C28:      ; vient de 03:7C36
  7C28  7e             LD A,(HL)             
  7C29  0608           LD B,08               
L03_7C2B:      ; vient de 03:7C33
  7C2B  cb1f           RR A                  
  7C2D  3009           JR NC,7C38            
  7C2F  0c             INC C                 
  7C30  cac40e         JP Z,0EC4             
  7C33  10f6           DJNZ 7C2B             
  7C35  23             INC HL                
  7C36  18f0           JR 7C28               

L03_7C38:      ; vient de 03:7C2D
  7C38  79             LD A,C                
  7C39  c9             RET                   

L03_7C3A:      ; vient de 03:64EA
  7C3A  cb76           BIT 6,(HL)            
  7C3C  c4cc00         CALL NZ,00CC          
  7C3F  cdb71a         CALL 1AB7             
  7C42  f1             POP AF                
  7C43  77             LD (HL),A             
L03_7C44:      ; vient de 03:64D6
  7C44  cddb21         CALL 21DB             
  7C47  cd6c16         CALL 166C             
  7C4A  2003           JR NZ,7C4F            
  7C4C  d7             RST 10                
  7C4D  cbbe           RES 7,(HL)            
L03_7C4F:      ; vient de 03:7C4A
  7C4F  3e0c           LD A,0C               
  7C51  3289c0         LD (C089),A           ; _OP1
  7C54  c9             RET                   

L03_7C55:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; 7 références
  7C55  fe82           CP 82                 
  7C57  d8             RET C                 
  7C58  fe88           CP 88                 
  7C5A  3f             CCF                   
  7C5B  d0             RET NC                
  7C5C  fe88           CP 88                 
  7C5E  d8             RET C                 
  7C5F  fe8b           CP 8B                 
  7C61  3f             CCF                   
  7C62  c9             RET                   

L03_7C63:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh) ; vient de 03:6A1F, 03:6B5B, 03:6B79
  7C63  fedd           CP DD                 
  7C65  d8             RET C                 
  7C66  fee0           CP E0                 
  7C68  3f             CCF                   
  7C69  c9             RET                   

L03_7C6A:      ; vient de 03:4893
  7C6A  fdcb1776       BIT 6,(IY+23)         
  7C6E  cad50e         JP Z,0ED5             
  7C71  c9             RET                   

L03_7C72:      ; vient de 00:32AE, 03:6571, 03:7AC2
  7C72  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  7C75  7d             LD A,L                
  7C76  fe03           CP 03                 
  7C78  c0             RET NZ                
  7C79  7c             LD A,H                
  7C7A  fe51           CP 51                 
  7C7C  c0             RET NZ                
  7C7D  3a8cc0         LD A,(C08C)           ; _OP1M
  7C80  fe49           CP 49                 
  7C82  c0             RET NZ                
  7C83  3a8dc0         LD A,(C08D)           ; _OP1+4
  7C86  180e           JR 7C96               

L03_7C88:      ; vient de 00:32B4, 03:7ABD
  7C88  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  7C8B  7d             LD A,L                
  7C8C  fe02           CP 02                 
  7C8E  c0             RET NZ                
  7C8F  7c             LD A,H                
  7C90  fe51           CP 51                 
  7C92  c0             RET NZ                
  7C93  3a8cc0         LD A,(C08C)           ; _OP1M
L03_7C96:      ; vient de 03:7C86
  7C96  fe31           CP 31                 
  7C98  d8             RET C                 
  7C99  fe3a           CP 3A                 
  7C9B  3002           JR NC,7C9F            
  7C9D  bf             CP A                  
  7C9E  c9             RET                   

L03_7C9F:      ; vient de 03:7C9B
  7C9F  f601           OR 01                 
  7CA1  c9             RET                   

; table de pointeurs vers du code
  7CA2  dw 421Dh        ; fonction 00h : L03_421D
  7CA4  dw 7607h        ; fonction 01h : L03_7607
  7CA6  dw 7616h        ; fonction 02h : L03_7616
  7CA8  dw 7620h        ; fonction 03h : L03_7620
  7CAA  dw 7675h        ; fonction 04h : L03_7675
  7CAC  dw 76CAh        ; fonction 05h : L03_76CA
  7CAE  dw 76E2h        ; fonction 06h : L03_76E2
  7CB0  dw 7710h        ; fonction 07h : L03_7710
  7CB2  dw 7759h        ; fonction 08h : L03_7759
  7CB4  dw 7828h        ; fonction 09h : L03_7828
  7CB6  dw 7E57h        ; fonction 0Ah : L03_7E57
  7CB8  dw 7E6Ch        ; fonction 0Bh : L03_7E6C
  7CBA  dw 7E80h        ; fonction 0Ch : L03_7E80
  7CBC  dw 7E86h        ; fonction 0Dh : L03_7E86
  7CBE  dw 7ED9h        ; fonction 0Eh : L03_7ED9
  7CC0  dw 7F04h        ; fonction 0Fh : L03_7F04
  7CC2  dw 7F4Ch        ; fonction 10h : L03_7F4C
  7CC4  dw 7F5Ah        ; fonction 11h : L03_7F5A
  7CC6  dw 782Ch        ; fonction 12h : L03_782C
  7CC8  dw 59AFh        ; fonction 13h : L03_59AF
  7CCA  dw 792Ah        ; fonction 14h : L03_792A

L03_7CCC:      ; appel d'une fonction numérotée de la page 03h (entrée système 5714h) ; vient de 00:32BA
  7CCC  e5             PUSH HL               
  7CCD  21a27c         LD HL,7CA2            
  7CD0  c3e51b         JP 1BE5               

L03_7CD3:      ; installe le contexte 03:7CFBh : réponse à `Input` ou `InpSt` pendant un programme ; vient de 00:3F92
  7CD3  21fb7c         LD HL,7CFB            
  7CD6  cddc07         CALL 07DC             
  7CD9  cd063b         CALL 3B06             
  7CDC  cd717e         CALL 7E71             
  7CDF  d7             RST 10                
  7CE0  3006           JR NC,7CE8            
  7CE2  210000         LD HL,0000            
  7CE5  cd791f         CALL 1F79             ; _CREATEEQU
L03_7CE8:      ; vient de 03:7CE0
  7CE8  2275d0         LD (D075),HL          
  7CEB  360a           LD (HL),0A            
  7CED  cd6230         CALL 3062             
  7CF0  fdcb09c6       SET 0,(IY+9)          ; onflags
  7CF4  2124c3         LD HL,C324            
  7CF7  cdd03d         CALL 3DD0             ; _puts
  7CFA  c9             RET                   

; descripteur de contexte : 6 routines puis 1 octet
  7CFB  dw 7D08h        ; L03_7D08
  7CFD  dw 7DF1h        ; L03_7DF1
  7CFF  dw 7DDAh        ; L03_7DDA
  7D01  dw 7DF5h        ; L03_7DF5
  7D03  dw 7DF8h        ; L03_7DF8
  7D05  dw 7E1Dh        ; L03_7E1D
  7D07  db 0Fh

L03_7D08:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh)
  7D08  fe06           CP 06                 
  7D0A  2053           JR NZ,7D5F            
  7D0C  97             SUB A                 
  7D0D  3206c0         LD (C006),A           
  7D10  cd6830         CALL 3068             
  7D13  cdee00         CALL 00EE             
  7D16  202a           JR NZ,7D42            
  7D18  cd6e30         CALL 306E             
  7D1B  c8             RET Z                 
  7D1C  cd5902         CALL 0259             
  7D1F  cd9e3c         CALL 3C9E             ; _newline
  7D22  fdcb094e       BIT 1,(IY+9)          ; onflags
  7D26  281a           JR Z,7D42             
  7D28  cd7430         CALL 3074             
  7D2B  cd7a30         CALL 307A             
  7D2E  cdc80e         CALL 0EC8             
  7D31  cd717e         CALL 7E71             
  7D34  21587d         LD HL,7D58            
  7D37  cd410f         CALL 0F41             
  7D3A  cd1458         CALL 5814             
  7D3D  cd670f         CALL 0F67             
  7D40  1812           JR 7D54               

L03_7D42:      ; vient de 03:7D16, 03:7D26
  7D42  cd7a30         CALL 307A             
  7D45  3e0c           LD A,0C               
  7D47  2a75d0         LD HL,(D075)          
  7D4A  cd2522         CALL 2225             ; _RAM_PAGE_7
  7D4D  77             LD (HL),A             
  7D4E  cd717e         CALL 7E71             
  7D51  3289c0         LD (C089),A           ; _OP1
L03_7D54:      ; vient de 03:7D40
  7D54  e1             POP HL                
  7D55  e1             POP HL                
  7D56  e1             POP HL                
  7D57  c9             RET                   

L03_7D58:      ; reprise après une erreur, filet posé en 03:7D34
  7D58  21610a         LD HL,0A61            
  7D5B  cdc105         CALL 05C1             
  7D5E  c9             RET                   

L03_7D5F:      ; vient de 03:7D0A
  7D5F  fe02           CP 02                 
  7D61  ca8030         JP Z,3080             
  7D64  fe01           CP 01                 
  7D66  ca8630         JP Z,3086             
  7D69  fe03           CP 03                 
  7D6B  ca8c30         JP Z,308C             
  7D6E  fe04           CP 04                 
  7D70  ca9230         JP Z,3092             
  7D73  fe87           CP 87                 
  7D75  ca9830         JP Z,3098             
  7D78  fe88           CP 88                 
  7D7A  ca9e30         JP Z,309E             
  7D7D  fe0a           CP 0A                 
  7D7F  caa430         JP Z,30A4             
  7D82  fe09           CP 09                 
  7D84  200a           JR NZ,7D90            
  7D86  fdcb05a6       RES 4,(IY+5)          ; textflags
  7D8A  cdaa30         CALL 30AA             
  7D8D  c3b030         JP 30B0               

L03_7D90:      ; vient de 03:7D84
  7D90  fe08           CP 08                 
  7D92  2026           JR NZ,7DBA            
  7D94  cd6e30         CALL 306E             
  7D97  200b           JR NZ,7DA4            
L03_7D99:      ; vient de 03:7DAF
  7D99  cd803c         CALL 3C80             
  7D9C  2124c3         LD HL,C324            
  7D9F  cdd03d         CALL 3DD0             ; _puts
  7DA2  1810           JR 7DB4               

L03_7DA4:      ; vient de 03:7D97
  7DA4  fdcb0596       RES 2,(IY+5)          ; textScrolled (textflags)
  7DA8  cdb630         CALL 30B6             
  7DAB  fdcb0556       BIT 2,(IY+5)          ; textScrolled (textflags)
  7DAF  20e8           JR NZ,7D99            
  7DB1  cdc23c         CALL 3CC2             
L03_7DB4:      ; vient de 03:7DA2
  7DB4  cdbc30         CALL 30BC             
  7DB7  c35902         JP 0259               

L03_7DBA:      ; vient de 03:7D92
  7DBA  fe17           CP 17                 
  7DBC  cac230         JP Z,30C2             
  7DBF  fe16           CP 16                 
  7DC1  c8             RET Z                 
  7DC2  79             LD A,C                
  7DC3  b7             OR A                  
  7DC4  c8             RET Z                 
  7DC5  fe22           CP 22                 
  7DC7  200b           JR NZ,7DD4            
  7DC9  fdcb0e7e       BIT 7,(IY+14)         
  7DCD  2005           JR NZ,7DD4            
  7DCF  fdcb094e       BIT 1,(IY+9)          ; onflags
  7DD3  c8             RET Z                 
L03_7DD4:      ; vient de 03:7DC7, 03:7DCD
  7DD4  cdc830         CALL 30C8             
  7DD7  c3ce30         JP 30CE               

L03_7DDA:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh)
  7DDA  fdcb0986       RES 0,(IY+9)          ; onflags
  7DDE  2a53d0         LD HL,(D053)          
  7DE1  220fc0         LD (C00F),HL          ; _curRow
  7DE4  cd6830         CALL 3068             
  7DE7  cd7a30         CALL 307A             
  7DEA  3a10c0         LD A,(C010)           ; _curCol
  7DED  b7             OR A                  
  7DEE  c49e3c         CALL NZ,3C9E          ; _newline
L03_7DF1:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh)
  7DF1  cdee3a         CALL 3AEE             
  7DF4  c9             RET                   

L03_7DF5:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh)
  7DF5  c3003b         JP 3B00               

L03_7DF8:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh)
  7DF8  cd803c         CALL 3C80             
  7DFB  cd717e         CALL 7E71             
  7DFE  cdd430         CALL 30D4             
  7E01  21177e         LD HL,7E17            
  7E04  cd410f         CALL 0F41             
  7E07  cdda30         CALL 30DA             
  7E0A  cd670f         CALL 0F67             
  7E0D  2124c3         LD HL,C324            
  7E10  cdd03d         CALL 3DD0             ; _puts
  7E13  cde030         CALL 30E0             
  7E16  c9             RET                   

L03_7E17:      ; reprise après une erreur, filet posé en 03:7E01
  7E17  cd7a30         CALL 307A             
  7E1A  c3cd0e         JP 0ECD               

L03_7E1D:      ; partie de l'écran réponse à `Input` ou `InpSt` pendant un programme (contexte 03:7CFBh)
  7E1D  d2ca3a         JP NC,3ACA            
  7E20  cd123b         CALL 3B12             
  7E23  c3b030         JP 30B0               

L03_7E26:      ; vient de 03:478B
  7E26  213f00         LD HL,003F            
  7E29  2224c3         LD (C324),HL          
  7E2C  c9             RET                   

L03_7E2D:      ; vient de 03:4786
  7E2D  d7             RST 10                
  7E2E  eb             EX DE,HL              
  7E2F  78             LD A,B                
  7E30  cd943d         CALL 3D94             
  7E33  f5             PUSH AF               
  7E34  e5             PUSH HL               
  7E35  211500         LD HL,0015            
  7E38  cd0701         CALL 0107             
  7E3B  3801           JR C,7E3E             
  7E3D  eb             EX DE,HL              
L03_7E3E:      ; vient de 03:7E3B
  7E3E  af             XOR A                 
  7E3F  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  7E42  e1             POP HL                
  7E43  f1             POP AF                
  7E44  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  7E47  af             XOR A                 
  7E48  2124c3         LD HL,C324            
  7E4B  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  7E4E  cd643d         CALL 3D64             ; _mm_ldir
  7E51  2a96c3         LD HL,(C396)          
  7E54  3600           LD (HL),00            
  7E56  c9             RET                   

L03_7E57:      ; fonction 0Ah de la page 03h ; Prompt : copie le nom rangé dans OP1 en C324h et l'écrit suivi de « =? » (texte 7E69h), puis 24B8h ; vient de 03:4841
  7E57  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  7E5A  0600           LD B,00               
  7E5C  4e             LD C,(HL)             
  7E5D  23             INC HL                
  7E5E  1124c3         LD DE,C324            
  7E61  edb0           LDIR                  
L03_7E63:      ; vient de 03:7E6F
  7E63  21697e         LD HL,7E69            
  7E66  c3b824         JP 24B8               

  7E69  db 3Dh,3Fh,00h

L03_7E6C:      ; fonction 0Bh de la page 03h ; variante de 7E57h appelée par Prompt après 30E6h ; vient de 03:4849
  7E6C  cde630         CALL 30E6             
  7E6F  18f2           JR 7E63               

L03_7E71:      ; vient de 03:7CDC, 03:7D31, 03:7D4E, 03:7DFB, 03:7E78
  7E71  21012b         LD HL,2B01            
  7E74  228ac0         LD (C08A),HL          ; _OP1EXPM
  7E77  c9             RET                   

L03_7E78:      ; vient de 00:3320, 03:481C
  7E78  cd717e         CALL 7E71             
  7E7B  d7             RST 10                
  7E7C  d40520         CALL NC,2005          ; _delvar
  7E7F  c9             RET                   

L03_7E80:      ; fonction 0Ch de la page 03h : saisie d'une chaîne (exemple de Texas Instruments) ; attend la réponse à Input (écran 15h) ; vient de 03:47A1
  7E80  fdcb098e       RES 1,(IY+9)          ; onflags
  7E84  1804           JR 7E8A               

L03_7E86:      ; fonction 0Dh de la page 03h ; attend la réponse à InpSt (écran 15h) ; vient de 03:47FC
  7E86  fdcb09ce       SET 1,(IY+9)          ; onflags
L03_7E8A:      ; vient de 03:7E84
  7E8A  3a0fce         LD A,(CE0F)           
  7E8D  f5             PUSH AF               
  7E8E  21630b         LD HL,0B63            
  7E91  cdc105         CALL 05C1             
  7E94  cd8502         CALL 0285             
  7E97  fdcb00ee       SET 5,(IY+0)          ; trigflags
  7E9B  df             RST 18                
  7E9C  cd963e         CALL 3E96             
  7E9F  cdc23c         CALL 3CC2             
  7EA2  214c09         LD HL,094C            
  7EA5  cdc105         CALL 05C1             
  7EA8  f1             POP AF                
  7EA9  320fce         LD (CE0F),A           
  7EAC  c3b621         JP 21B6               

L03_7EAF:      ; utilisée seulement par la commande ClLCD ; vient de 03:496A
  7EAF  cd963e         CALL 3E96             
  7EB2  cd803c         CALL 3C80             
  7EB5  fdcb0296       RES 2,(IY+2)          ; plotdisp (plotflags/grfmodeflags)
  7EB9  fdcb00ee       SET 5,(IY+0)          ; trigflags
  7EBD  c9             RET                   

L03_7EBE:      ; vient de 00:3E2A, 03:4865, 03:7EDD, 03:7F08, 03:7F5B
  7EBE  fdcb0256       BIT 2,(IY+2)          ; plotdisp (plotflags/grfmodeflags)
  7EC2  c8             RET Z                 
  7EC3  97             SUB A                 
  7EC4  3255c5         LD (C555),A           
  7EC7  fdcb0dae       RES 5,(IY+13)         ; appflags
  7ECB  fdcb0286       RES 0,(IY+2)          ; plotflags/grfmodeflags
  7ECF  cd963e         CALL 3E96             
  7ED2  cdfa3a         CALL 3AFA             
  7ED5  cd063b         CALL 3B06             
  7ED8  c9             RET                   

L03_7ED9:      ; fonction 0Eh de la page 03h ; Disp d'une valeur : OP1 écrit comme un résultat (07:47B7h) ; vient de 03:487C
  7ED9  fdcb00ee       SET 5,(IY+0)          ; trigflags
  7EDD  cdbe7e         CALL 7EBE             
  7EE0  cdec30         CALL 30EC             
  7EE3  cdf230         CALL 30F2             
  7EE6  c9             RET                   

L03_7EE7:      ; Pause sans argument : attend ENTER, puis efface C006h et rétablit le numéro d'écran ; vient de 00:3338, 03:4963
  7EE7  cd4c7f         CALL 7F4C             
L03_7EEA:      ; vient de 03:7EF4
  7EEA  cd4e3e         CALL 3E4E             ; _getkey
  7EED  cdee00         CALL 00EE             
  7EF0  2004           JR NZ,7EF6            
  7EF2  fe06           CP 06                 
  7EF4  20f4           JR NZ,7EEA            
L03_7EF6:      ; vient de 03:7EF0, 03:7F4A
  7EF6  97             SUB A                 
  7EF7  3206c0         LD (C006),A           
  7EFA  3ef0           LD A,F0               
  7EFC  3288c0         LD (C088),A           
  7EFF  f1             POP AF                
  7F00  32b4c1         LD (C1B4),A           
  7F03  c9             RET                   

L03_7F04:      ; fonction 0Fh de la page 03h ; Pause avec une valeur : l'écrit, puis attend ENTER ; les flèches font défiler l'affichage ; vient de 03:4958
  7F04  fdcb00ee       SET 5,(IY+0)          ; trigflags
  7F08  cdbe7e         CALL 7EBE             
  7F0B  cdec30         CALL 30EC             
  7F0E  cd4c7f         CALL 7F4C             
L03_7F11:      ; vient de 03:7F26, 03:7F2F, 03:7F38, 03:7F41, 03:7F45
  7F11  cd4e3e         CALL 3E4E             ; _getkey
  7F14  cdee00         CALL 00EE             
  7F17  202e           JR NZ,7F47            
  7F19  fdcb015e       BIT 3,(IY+1)          
  7F1D  2824           JR Z,7F43             
  7F1F  fe01           CP 01                 
  7F21  2005           JR NZ,7F28            
  7F23  cdf830         CALL 30F8             
  7F26  18e9           JR 7F11               

L03_7F28:      ; vient de 03:7F21
  7F28  fe02           CP 02                 
  7F2A  2005           JR NZ,7F31            
  7F2C  cdfe30         CALL 30FE             
  7F2F  18e0           JR 7F11               

L03_7F31:      ; vient de 03:7F2A
  7F31  fe03           CP 03                 
  7F33  2005           JR NZ,7F3A            
  7F35  cd0431         CALL 3104             
  7F38  18d7           JR 7F11               

L03_7F3A:      ; vient de 03:7F33
  7F3A  fe04           CP 04                 
  7F3C  2005           JR NZ,7F43            
  7F3E  cd0a31         CALL 310A             
  7F41  18ce           JR 7F11               

L03_7F43:      ; vient de 03:7F1D, 03:7F3C
  7F43  fe06           CP 06                 
  7F45  20ca           JR NZ,7F11            
L03_7F47:      ; vient de 03:7F17
  7F47  cdf230         CALL 30F2             
  7F4A  18aa           JR 7EF6               

L03_7F4C:      ; fonction 10h de la page 03h ; met de côté le numéro d'écran (C1B4h remis à 0, ancien numéro rendu sur la pile) et le motif AAh de l'indicateur d'activité ; vient de 03:48B8, 03:4E0A, 03:7EE7, 03:7F0E
  7F4C  21b4c1         LD HL,C1B4            
  7F4F  7e             LD A,(HL)             
  7F50  3600           LD (HL),00            
  7F52  67             LD H,A                
  7F53  e3             EX (SP),HL            
  7F54  3eaa           LD A,AA               
  7F56  3288c0         LD (C088),A           
  7F59  e9             JP (HL)               

L03_7F5A:      ; fonction 11h de la page 03h ; Outpt( : colonne 1 à 21 et ligne 1 à D13Eh, sinon erreur DOMAIN ; place le curseur et écrit la valeur ; vient de 03:52CD
  7F5A  e5             PUSH HL               
  7F5B  cdbe7e         CALL 7EBE             
  7F5E  e1             POP HL                
  7F5F  7c             LD A,H                
  7F60  3d             DEC A                 
  7F61  fa9c0e         JP M,0E9C             
  7F64  fe15           CP 15                 
  7F66  f29c0e         JP P,0E9C             
  7F69  67             LD H,A                
  7F6A  3a3ed1         LD A,(D13E)           
  7F6D  47             LD B,A                
  7F6E  7d             LD A,L                
  7F6F  3d             DEC A                 
  7F70  fa9c0e         JP M,0E9C             
  7F73  b8             CP B                  
  7F74  f29c0e         JP P,0E9C             
  7F77  6f             LD L,A                
  7F78  ed5b0fc0       LD DE,(C00F)          ; _curRow
  7F7C  d5             PUSH DE               
  7F7D  220fc0         LD (C00F),HL          ; _curRow
  7F80  21e77f         LD HL,7FE7            
  7F83  cd410f         CALL 0F41             
  7F86  cd1031         CALL 3110             
  7F89  1124c3         LD DE,C324            
  7F8C  cd9a11         CALL 119A             ; _MOVFROP1
  7F8F  23             INC HL                
  7F90  cd2611         CALL 1126             ; _MOV10B
  7F93  1124c3         LD DE,C324            
  7F96  0600           LD B,00               
  7F98  1a             LD A,(DE)             
  7F99  e61f           AND 1F                
  7F9B  280d           JR Z,7FAA             
  7F9D  fe01           CP 01                 
  7F9F  2809           JR Z,7FAA             
  7FA1  fe08           CP 08                 
  7FA3  2805           JR Z,7FAA             
  7FA5  fe09           CP 09                 
  7FA7  2801           JR Z,7FAA             
  7FA9  d7             RST 10                
L03_7FAA:      ; vient de 03:7F9B, 03:7F9F, 03:7FA3, 03:7FA7
  7FAA  cd1631         CALL 3116             
  7FAD  dac40e         JP C,0EC4             
  7FB0  cd670f         CALL 0F67             
  7FB3  fdcb0d96       RES 2,(IY+13)         ; appAutoScroll (appflags)
  7FB7  3a5cd0         LD A,(D05C)           
  7FBA  2a5dd0         LD HL,(D05D)          
  7FBD  ed5b7fc3       LD DE,(C37F)          
L03_7FC1:      ; vient de 03:7FD8
  7FC1  cd0701         CALL 0107             
  7FC4  2814           JR Z,7FDA             
  7FC6  f5             PUSH AF               
  7FC7  e5             PUSH HL               
  7FC8  cd211c         CALL 1C21             ; _GETB_AHL
  7FCB  cdb63f         CALL 3FB6             ; _putc
  7FCE  e1             POP HL                
  7FCF  f1             POP AF                
  7FD0  cdce18         CALL 18CE             ; _inc_ptr_ahl
  7FD3  47             LD B,A                
  7FD4  cda43c         CALL 3CA4             
  7FD7  78             LD A,B                
  7FD8  38e7           JR C,7FC1             
L03_7FDA:      ; vient de 03:7FC4
  7FDA  fdcb0dd6       SET 2,(IY+13)         ; appAutoScroll (appflags)
  7FDE  e1             POP HL                
  7FDF  220fc0         LD (C00F),HL          ; _curRow
  7FE2  fdcb00ae       RES 5,(IY+0)          ; trigflags
  7FE6  c9             RET                   

L03_7FE7:      ; reprise après une erreur, filet posé en 03:7F80
  7FE7  e1             POP HL                
  7FE8  220fc0         LD (C00F),HL          ; _curRow
  7FEB  c3160f         JP 0F16               

  7FEE  ds 18, FFh            ; remplissage

