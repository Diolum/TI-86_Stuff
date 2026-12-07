; TI-86, ROM prototype 1.6 avec chargeur flash : page 0F (fichier 3C000 a 3FFFF)
; adresses CPU : 4000h à 7FFFh quand le port 5 vaut 0Fh
; code atteint par le parcours, code non atteint (marqué), et données typées : chaque octet de la page est classé

L0F_4000:      ; chargeur flash : attente, en-tête, CTS, données, écriture, fin ; vient de 00:184F
  4000  f3             DI                    
  4001  ed73fcc0       LD (C0FC),SP          
  4005  cda545         CALL 45A5             
  4008  3eff           LD A,FF               
  400A  32f8c0         LD (C0F8),A           
  400D  3e10           LD A,10               
  400F  3270c4         LD (C470),A           
  4012  cda545         CALL 45A5             
  4015  212243         LD HL,4322            
  4018  cd4043         CALL 4340             
  401B  af             XOR A                 
  401C  32d5c0         LD (C0D5),A           
  401F  cd1843         CALL 4318             
  4022  212a43         LD HL,432A            
  4025  cd4043         CALL 4340             
  4028  1803           JR 402D               

L0F_402A:      ; vient de 0F:40A9
  402A  cd1843         CALL 4318             
L0F_402D:      ; vient de 0F:4028
  402D  fe06           CP 06                 
  402F  2818           JR Z,4049             
  4031  fe92           CP 92                 
  4033  2077           JR NZ,40AC            
  4035  cd3742         CALL 4237             
  4038  cda545         CALL 45A5             
  403B  213443         LD HL,4334            
  403E  cd4043         CALL 4340             
  4041  cd2441         CALL 4124             
  4044  3e00           LD A,00               
  4046  d306           OUT (06),A            ; écriture port 6 : page en 8000h
  4048  c7             RST 00                
L0F_4049:      ; vient de 0F:402F
  4049  2a74c4         LD HL,(C474)          
  404C  110a00         LD DE,000A            
  404F  b7             OR A                  
  4050  ed52           SBC HL,DE             
  4052  2058           JR NZ,40AC            
  4054  cdc041         CALL 41C0             
  4057  3a7fc4         LD A,(C47F)           
  405A  fe16           CP 16                 
  405C  2051           JR NZ,40AF            
  405E  2a81c4         LD HL,(C481)          
  4061  22fac0         LD (C0FA),HL          
  4064  3a83c4         LD A,(C483)           
  4067  32f9c0         LD (C0F9),A           ; _textShadow
  406A  cd3641         CALL 4136             
  406D  cd1843         CALL 4318             
  4070  fe15           CP 15                 
  4072  2038           JR NZ,40AC            
  4074  2a74c4         LD HL,(C474)          
  4077  110101         LD DE,0101            
  407A  b7             OR A                  
  407B  ed52           SBC HL,DE             
  407D  302d           JR NC,40AC            
  407F  21fec0         LD HL,C0FE            
  4082  22e3c0         LD (C0E3),HL          
  4085  cdeb41         CALL 41EB             
  4088  21f8c0         LD HL,C0F8            
  408B  3af9c0         LD A,(C0F9)           ; _textShadow
  408E  be             CP (HL)               
  408F  2806           JR Z,4097             
  4091  77             LD (HL),A             
  4092  3e2e           LD A,2E               
  4094  cd9f44         CALL 449F             
L0F_4097:      ; vient de 0F:408F
  4097  ed5bfac0       LD DE,(C0FA)          
  409B  21fec0         LD HL,C0FE            
  409E  3af9c0         LD A,(C0F9)           ; _textShadow
  40A1  4f             LD C,A                
  40A2  dd218743       LD IX,4387            
  40A6  cd6c43         CALL 436C             
  40A9  c32a40         JP 402A               

L0F_40AC:      ; vient de 0F:4033, 0F:4052, 0F:4072, 0F:407D
  40AC  cd3742         CALL 4237             
L0F_40AF:      ; vient de 0F:405C
  40AF  3e01           LD A,01               
  40B1  cdb740         CALL 40B7             
  40B4  c30d41         JP 410D               

L0F_40B7:      ; envoie le refus 36h avec la raison A ; vient de 0F:40B1
  40B7  110100         LD DE,0001            
  40BA  217ac4         LD HL,C47A            
  40BD  77             LD (HL),A             
  40BE  3e36           LD A,36               
  40C0  22e3c0         LD (C0E3),HL          
  40C3  ed5374c4       LD (C474),DE          
  40C7  67             LD H,A                
  40C8  2e85           LD L,85               
  40CA  2272c4         LD (C472),HL          
  40CD  cd4f41         CALL 414F             
  40D0  ed5b74c4       LD DE,(C474)          
  40D4  2ae3c0         LD HL,(C0E3)          
  40D7  010000         LD BC,0000            
  40DA  ed4376c4       LD (C476),BC          
  40DE  1808           JR 40E8               

L0F_40E0:      ; vient de 0F:40EA
  40E0  d5             PUSH DE               
  40E1  4e             LD C,(HL)             
  40E2  cd4241         CALL 4142             
  40E5  d1             POP DE                
  40E6  1b             DEC DE                
  40E7  23             INC HL                
L0F_40E8:      ; vient de 0F:40DE
  40E8  7a             LD A,D                
  40E9  b3             OR E                  
  40EA  20f4           JR NZ,40E0            
  40EC  2a76c4         LD HL,(C476)          
  40EF  7d             LD A,L                
  40F0  e5             PUSH HL               
  40F1  cd7e41         CALL 417E             
  40F4  f1             POP AF                
  40F5  cd7e41         CALL 417E             
L0F_40F8:      ; vient de 0F:4140
  40F8  cd4c42         CALL 424C             
  40FB  cd5442         CALL 4254             
  40FE  3a73c4         LD A,(C473)           
  4101  f5             PUSH AF               
  4102  3a72c4         LD A,(C472)           
  4105  cd4342         CALL 4243             
  4108  47             LD B,A                
  4109  f1             POP AF                
  410A  fe56           CP 56                 
  410C  c8             RET Z                 
L0F_410D:      ; erreur : pile du départ, ERROR!, pause, puis RET sans retour propre ; 7 références
  410D  ed7bfcc0       LD SP,(C0FC)          
  4111  213943         LD HL,4339            
  4114  cd5243         CALL 4352             
  4117  210100         LD HL,0001            
  411A  220dc0         LD (C00D),HL          
  411D  cd4943         CALL 4349             
  4120  cd2441         CALL 4124             
  4123  c9             RET                   

L0F_4124:      ; pause de 65 535 tours ; vient de 0F:4041, 0F:4120
  4124  01ffff         LD BC,FFFF            
L0F_4127:      ; vient de 0F:412F
  4127  00             NOP                   
  4128  00             NOP                   
  4129  00             NOP                   
  412A  00             NOP                   
  412B  00             NOP                   
  412C  0b             DEC BC                
  412D  79             LD A,C                
  412E  b0             OR B                  
  412F  20f6           JR NZ,4127            
  4131  c9             RET                   

  4132  2692           LD H,92               
  4134  1802           JR 4138               

L0F_4136:      ; envoie CTS (85 09) et attend l'accusé ; vient de 0F:406A
  4136  2609           LD H,09               
L0F_4138:      ; vient de 0F:4134, 0F:4232
  4138  2e85           LD L,85               
  413A  2272c4         LD (C472),HL          
  413D  cd4f41         CALL 414F             
  4140  18b6           JR 40F8               

L0F_4142:      ; envoie un octet de données en l'ajoutant à la somme ; vient de 0F:40E2
  4142  0600           LD B,00               
  4144  eb             EX DE,HL              
  4145  2a76c4         LD HL,(C476)          
  4148  09             ADD HL,BC             
  4149  2276c4         LD (C476),HL          
  414C  eb             EX DE,HL              
  414D  1830           JR 417F               

L0F_414F:      ; envoie l'en-tête C472h à C475h, après 250 tours et un test des fils au repos ; vient de 0F:40CD, 0F:413D, 0F:4240
  414F  21fa00         LD HL,00FA            
L0F_4152:      ; vient de 0F:4155
  4152  2b             DEC HL                
  4153  7c             LD A,H                
  4154  b5             OR L                  
  4155  20fb           JR NZ,4152            
  4157  3ec0           LD A,C0               
  4159  d307           OUT (07),A            ; écriture port 7 : port link
  415B  db07           IN A,(07)             ; lecture port 7 : port link
  415D  e603           AND 03                
  415F  fe03           CP 03                 
  4161  20aa           JR NZ,410D            
  4163  210000         LD HL,0000            
  4166  2276c4         LD (C476),HL          
  4169  3a72c4         LD A,(C472)           
  416C  cd7e41         CALL 417E             
  416F  3a73c4         LD A,(C473)           
  4172  cd7e41         CALL 417E             
  4175  3a74c4         LD A,(C474)           
  4178  cd7e41         CALL 417E             
  417B  3a75c4         LD A,(C475)           
L0F_417E:      ; envoie l'octet A, bit de poids faible d'abord ; vient de 0F:40F1, 0F:40F5, 0F:416C, 0F:4172, 0F:4178
  417E  4f             LD C,A                
L0F_417F:      ; vient de 0F:414D
  417F  0608           LD B,08               
L0F_4181:      ; vient de 0F:41BD
  4181  11ffff         LD DE,FFFF            
  4184  cb19           RR C                  
  4186  3005           JR NC,418D            
  4188  3ee8           LD A,E8               
  418A  c38f41         JP 418F               

L0F_418D:      ; vient de 0F:4186
  418D  3ed4           LD A,D4               
L0F_418F:      ; vient de 0F:418A
  418F  d307           OUT (07),A            ; écriture port 7 : port link
L0F_4191:      ; vient de 0F:41A2
  4191  db07           IN A,(07)             ; lecture port 7 : port link
  4193  e603           AND 03                
  4195  caa841         JP Z,41A8             
  4198  db07           IN A,(07)             ; lecture port 7 : port link
  419A  e603           AND 03                
  419C  caa841         JP Z,41A8             
  419F  1b             DEC DE                
  41A0  7a             LD A,D                
  41A1  b3             OR E                  
  41A2  c29141         JP NZ,4191            
L0F_41A5:      ; vient de 0F:41B2, 0F:41D9, 0F:41E1
  41A5  c30d41         JP 410D               

L0F_41A8:      ; vient de 0F:4195, 0F:419C
  41A8  3ec0           LD A,C0               
  41AA  d307           OUT (07),A            ; écriture port 7 : port link
  41AC  11ffff         LD DE,FFFF            
L0F_41AF:      ; vient de 0F:41BA
  41AF  1b             DEC DE                
  41B0  7a             LD A,D                
  41B1  b3             OR E                  
  41B2  28f1           JR Z,41A5             
  41B4  db07           IN A,(07)             ; lecture port 7 : port link
  41B6  e603           AND 03                
  41B8  fe03           CP 03                 
  41BA  c2af41         JP NZ,41AF            
  41BD  10c2           DJNZ 4181             
  41BF  c9             RET                   

L0F_41C0:      ; reçoit les 10 octets de l'en-tête en C47Bh ; vient de 0F:4054
  41C0  217bc4         LD HL,C47B            
  41C3  22e3c0         LD (C0E3),HL          
  41C6  1823           JR 41EB               

  41C8  ed53e3c0       LD (C0E3),DE          
  41CC  c5             PUSH BC               
  41CD  cd5442         CALL 4254             
  41D0  c1             POP BC                
  41D1  21d5c0         LD HL,C0D5            
  41D4  3a73c4         LD A,(C473)           
  41D7  fe15           CP 15                 
  41D9  20ca           JR NZ,41A5            
  41DB  2a74c4         LD HL,(C474)          
  41DE  b7             OR A                  
  41DF  ed42           SBC HL,BC             
  41E1  20c2           JR NZ,41A5            
  41E3  1806           JR 41EB               

  41E5  db 21h,7Ah,C4h,22h,E3h,C0h

L0F_41EB:      ; reçoit C474h octets et leur somme ; ERR (5Ah) si elle est fausse, sinon accusé ; vient de 0F:4085, 0F:41C6, 0F:41E3
  41EB  ed4b74c4       LD BC,(C474)          
  41EF  110000         LD DE,0000            
  41F2  ed5376c4       LD (C476),DE          
  41F6  79             LD A,C                
  41F7  b0             OR B                  
  41F8  2820           JR Z,421A             
  41FA  2ae3c0         LD HL,(C0E3)          
L0F_41FD:      ; vient de 0F:4217
  41FD  1803           JR 4202               

L0F_41FF:      ; vient de 0F:4235
  41FF  c30d41         JP 410D               

L0F_4202:      ; vient de 0F:41FD
  4202  c5             PUSH BC               
  4203  cda342         CALL 42A3             
  4206  77             LD (HL),A             
  4207  23             INC HL                
  4208  eb             EX DE,HL              
  4209  0600           LD B,00               
  420B  2a76c4         LD HL,(C476)          
  420E  09             ADD HL,BC             
  420F  2276c4         LD (C476),HL          
  4212  eb             EX DE,HL              
  4213  c1             POP BC                
  4214  0b             DEC BC                
  4215  78             LD A,B                
  4216  b1             OR C                  
  4217  c2fd41         JP NZ,41FD            
L0F_421A:      ; vient de 0F:41F8
  421A  cda342         CALL 42A3             
  421D  f5             PUSH AF               
  421E  cda342         CALL 42A3             
  4221  47             LD B,A                
  4222  f1             POP AF                
  4223  4f             LD C,A                
  4224  2a76c4         LD HL,(C476)          
  4227  b7             OR A                  
  4228  ed42           SBC HL,BC             
  422A  280b           JR Z,4237             
  422C  2a74c4         LD HL,(C474)          
  422F  e5             PUSH HL               
  4230  265a           LD H,5A               
  4232  cd3841         CALL 4138             
L0F_4235:      ; vient de 0F:4268
  4235  18c8           JR 41FF               

L0F_4237:      ; envoie l'accusé (85 56) avec la longueur du dernier paquet ; vient de 0F:4035, 0F:40AC, 0F:422A
  4237  cd4c42         CALL 424C             
  423A  218556         LD HL,5685            
  423D  2272c4         LD (C472),HL          
  4240  cd4f41         CALL 414F             
L0F_4243:      ; remet l'en-tête gardé en C487h ; vient de 0F:4105
  4243  2187c4         LD HL,C487            
  4246  1172c4         LD DE,C472            
L0F_4249:      ; vient de 0F:4252
  4249  c35943         JP 4359               

L0F_424C:      ; garde l'en-tête C472h en C487h ; vient de 0F:40F8, 0F:4237
  424C  2172c4         LD HL,C472            
  424F  1187c4         LD DE,C487            
  4252  18f5           JR 4249               

L0F_4254:      ; reçoit un en-tête : identifiant 85h, 05h, 15h ou 09h, commande, longueur ; vient de 0F:40FB, 0F:41CD
  4254  cda342         CALL 42A3             
L0F_4257:      ; vient de 0F:431B
  4257  3272c4         LD (C472),A           
  425A  fe85           CP 85                 
  425C  280c           JR Z,426A             
  425E  fe05           CP 05                 
  4260  2808           JR Z,426A             
  4262  fe15           CP 15                 
  4264  2804           JR Z,426A             
  4266  fe09           CP 09                 
  4268  20cb           JR NZ,4235            
L0F_426A:      ; vient de 0F:425C, 0F:4260, 0F:4264
  426A  cda342         CALL 42A3             
  426D  3273c4         LD (C473),A           
  4270  cda342         CALL 42A3             
  4273  3274c4         LD (C474),A           
  4276  cda342         CALL 42A3             
  4279  3275c4         LD (C475),A           
  427C  c9             RET                   

L0F_427D:      ; attend le premier bit d'un paquet, environ une minute et demie ; vient de 0F:4318
  427D  013c00         LD BC,003C            
  4280  11ffff         LD DE,FFFF            
L0F_4283:      ; vient de 0F:429D
  4283  c5             PUSH BC               
  4284  d5             PUSH DE               
  4285  cd5043         CALL 4350             
  4288  d1             POP DE                
  4289  c1             POP BC                
  428A  1b             DEC DE                
  428B  7b             LD A,E                
  428C  b2             OR D                  
  428D  2008           JR NZ,4297            
  428F  0b             DEC BC                
  4290  79             LD A,C                
  4291  b0             OR B                  
  4292  2003           JR NZ,4297            
  4294  c30d41         JP 410D               

L0F_4297:      ; vient de 0F:428D, 0F:4292
  4297  db07           IN A,(07)             ; lecture port 7 : port link
  4299  e603           AND 03                
  429B  fe03           CP 03                 
  429D  28e4           JR Z,4283             
  429F  0608           LD B,08               
  42A1  1826           JR 42C9               

L0F_42A3:      ; reçoit un octet, bit de poids faible d'abord ; 7 références
  42A3  0608           LD B,08               
L0F_42A5:      ; vient de 0F:42F9
  42A5  11ffff         LD DE,FFFF            
  42A8  1816           JR 42C0               

L0F_42AA:      ; vient de 0F:42C3
  42AA  db07           IN A,(07)             ; lecture port 7 : port link
  42AC  e603           AND 03                
  42AE  2865           JR Z,4315             
  42B0  fe03           CP 03                 
  42B2  c2c942         JP NZ,42C9            
  42B5  db07           IN A,(07)             ; lecture port 7 : port link
  42B7  e603           AND 03                
  42B9  285a           JR Z,4315             
  42BB  fe03           CP 03                 
  42BD  c2c942         JP NZ,42C9            
L0F_42C0:      ; vient de 0F:42A8
  42C0  1b             DEC DE                
  42C1  7a             LD A,D                
  42C2  b3             OR E                  
  42C3  c2aa42         JP NZ,42AA            
  42C6  c30d41         JP 410D               

L0F_42C9:      ; vient de 0F:42A1, 0F:42B2, 0F:42BD
  42C9  d602           SUB 02                
  42CB  d2fd42         JP NC,42FD            
  42CE  3ed4           LD A,D4               
  42D0  d307           OUT (07),A            ; écriture port 7 : port link
  42D2  cb19           RR C                  
  42D4  11ffff         LD DE,FFFF            
L0F_42D7:      ; vient de 0F:42E3
  42D7  db07           IN A,(07)             ; lecture port 7 : port link
  42D9  e603           AND 03                
  42DB  fe02           CP 02                 
  42DD  cae842         JP Z,42E8             
  42E0  1b             DEC DE                
  42E1  7a             LD A,D                
  42E2  b3             OR E                  
  42E3  c2d742         JP NZ,42D7            
  42E6  182d           JR 4315               

L0F_42E8:      ; vient de 0F:42DD, 0F:430C
  42E8  3ec0           LD A,C0               
  42EA  d307           OUT (07),A            ; écriture port 7 : port link
  42EC  1604           LD D,04               
L0F_42EE:      ; vient de 0F:42F7
  42EE  15             DEC D                 
  42EF  2808           JR Z,42F9             
  42F1  db07           IN A,(07)             ; lecture port 7 : port link
  42F3  e603           AND 03                
  42F5  fe03           CP 03                 
  42F7  20f5           JR NZ,42EE            
L0F_42F9:      ; vient de 0F:42EF
  42F9  10aa           DJNZ 42A5             
  42FB  79             LD A,C                
  42FC  c9             RET                   

L0F_42FD:      ; vient de 0F:42CB
  42FD  3ee8           LD A,E8               
  42FF  d307           OUT (07),A            ; écriture port 7 : port link
  4301  cb19           RR C                  
  4303  11ffff         LD DE,FFFF            
L0F_4306:      ; vient de 0F:4312
  4306  db07           IN A,(07)             ; lecture port 7 : port link
  4308  e603           AND 03                
  430A  fe01           CP 01                 
  430C  cae842         JP Z,42E8             
  430F  1b             DEC DE                
  4310  7a             LD A,D                
  4311  b3             OR E                  
  4312  c20643         JP NZ,4306            
L0F_4315:      ; vient de 0F:42AE, 0F:42B9, 0F:42E6
  4315  c30d41         JP 410D               

L0F_4318:      ; attend et lit un en-tête ; commande dans A ; vient de 0F:401F, 0F:402A, 0F:406D
  4318  cd7d42         CALL 427D             
  431B  cd5742         CALL 4257             
  431E  3a73c4         LD A,(C473)           
  4321  c9             RET                   

  4322  db "Waiting",0

  432A  db "Receiving",0

  4334  db "Done",0

  4339  db "ERROR!",0

L0F_4340:      ; écrit un message en tête de ligne 0 ; vient de 0F:4018, 0F:4025, 0F:403E
  4340  cd5243         CALL 4352             
  4343  210000         LD HL,0000            
  4346  220dc0         LD (C00D),HL          
L0F_4349:      ; écrit une chaîne terminée par un octet nul ; avec HL = C087h ; vient de 0F:411D
  4349  2187c0         LD HL,C087            
  434C  cdc744         CALL 44C7             
  434F  c9             RET                   

L0F_4350:      ; place d'un test de touche : XOR A, RET ; vient de 0F:4285
  4350  af             XOR A                 
  4351  c9             RET                   

L0F_4352:      ; copie un message de 11 octets en C087h ; vient de 0F:4114, 0F:4340
  4352  1187c0         LD DE,C087            
  4355  eda0           LDI                   
  4357  eda0           LDI                   
L0F_4359:      ; vient de 0F:4249
  4359  eda0           LDI                   
  435B  eda0           LDI                   
  435D  eda0           LDI                   
  435F  eda0           LDI                   
  4361  eda0           LDI                   
  4363  eda0           LDI                   
  4365  eda0           LDI                   
  4367  eda0           LDI                   
  4369  eda0           LDI                   
  436B  c9             RET                   

L0F_436C:      ; copie en C087h la routine d'écriture et l'exécute ; vient de 0F:40A6
  436C  c5             PUSH BC               
  436D  d5             PUSH DE               
  436E  e5             PUSH HL               
  436F  dde5           PUSH IX               
  4371  e1             POP HL                
  4372  4e             LD C,(HL)             
  4373  23             INC HL                
  4374  46             LD B,(HL)             
  4375  23             INC HL                
  4376  1187c0         LD DE,C087            
  4379  d5             PUSH DE               
  437A  edb0           LDIR                  
  437C  dde1           POP IX                
  437E  e1             POP HL                
  437F  d1             POP DE                
  4380  c1             POP BC                
  4381  cd8543         CALL 4385             
  4384  c9             RET                   

L0F_4385:      ; vient de 0F:4381
  4385  dde9           JP (IX)               

  4387  db 4Fh,00h,DDh,21h,00h,01h,DBh,05h,E6h,0Fh,F5h,79h,F6h,C0h,D3h,05h
  4397  db 3Eh,16h,D3h,04h,01h,00h,01h,EDh,B0h,1Bh,01h,4Ch,04h,2Bh,1Ah,EDh
  43A7  db A1h,28h,04h,79h,B0h,20h,F6h,13h,23h,DDh,E5h,C1h,05h,C5h,DDh,E1h
  43B7  db 38h,02h,20h,E0h,79h,B7h,28h,08h,DDh,21h,00h,01h,06h,00h,18h

  43C6  d7             RST 10                
  43C7  012807         LD BC,0728            
L0F_43CA:      ; vient de 0F:43CD ; non atteint par le parcours
  43CA  0b             DEC BC                
  43CB  79             LD A,C                
  43CC  b0             OR B                  
  43CD  20fb           JR NZ,43CA            
  43CF  f1             POP AF                
  43D0  d305           OUT (05),A            ; écriture port 5 : page en 4000h
  43D2  3e56           LD A,56               
  43D4  d304           OUT (04),A            ; écriture port 4 : alimentation et horloge
  43D6  ed45           RETN                  

L0F_43D8:      ; dessine un caractère de 6 points de large ; vient de 0F:44B7, 0F:4559
  43D8  f5             PUSH AF               
  43D9  c5             PUSH BC               
  43DA  d5             PUSH DE               
  43DB  e5             PUSH HL               
  43DC  dde5           PUSH IX               
  43DE  b7             OR A                  
  43DF  2804           JR Z,43E5             
  43E1  fee8           CP E8                 
  43E3  3802           JR C,43E7             
L0F_43E5:      ; vient de 0F:43DF
  43E5  3ed0           LD A,D0               
L0F_43E7:      ; vient de 0F:43E3
  43E7  11b445         LD DE,45B4            
  43EA  cd8345         CALL 4583             
  43ED  e5             PUSH HL               
  43EE  dde1           POP IX                
  43F0  2a0cc0         LD HL,(C00C)          
  43F3  2e00           LD L,00               
  43F5  cb3c           SRL H                 
  43F7  cb1d           RR L                  
  43F9  3a0ec0         LD A,(C00E)           
  43FC  47             LD B,A                
  43FD  e6fc           AND FC                
  43FF  0f             RRCA                  
  4400  5f             LD E,A                
  4401  0f             RRCA                  
  4402  83             ADD A,E               
  4403  85             ADD A,L               
  4404  6f             LD L,A                
  4405  1100fc         LD DE,FC00            
  4408  19             ADD HL,DE             
  4409  78             LD A,B                
  440A  0608           LD B,08               
  440C  111000         LD DE,0010            
  440F  e603           AND 03                
  4411  2812           JR Z,4425             
  4413  3d             DEC A                 
  4414  282e           JR Z,4444             
  4416  3d             DEC A                 
  4417  284d           JR Z,4466             
  4419  23             INC HL                
  441A  23             INC HL                
L0F_441B:      ; vient de 0F:4421
  441B  7e             LD A,(HL)             
  441C  cd8c44         CALL 448C             
  441F  77             LD (HL),A             
  4420  19             ADD HL,DE             
  4421  10f8           DJNZ 441B             
  4423  1860           JR 4485               

L0F_4425:      ; vient de 0F:4411
  4425  0e00           LD C,00               
  4427  3a0ec0         LD A,(C00E)           
  442A  fe14           CP 14                 
  442C  2002           JR NZ,4430            
  442E  cbc1           SET 0,C               
L0F_4430:      ; vient de 0F:442C, 0F:4440
  4430  7e             LD A,(HL)             
  4431  0f             RRCA                  
  4432  0f             RRCA                  
  4433  cd8c44         CALL 448C             
  4436  07             RLCA                  
  4437  07             RLCA                  
  4438  cb41           BIT 0,C               
  443A  2802           JR Z,443E             
  443C  e6fd           AND FD                
L0F_443E:      ; vient de 0F:443A
  443E  77             LD (HL),A             
  443F  19             ADD HL,DE             
  4440  10ee           DJNZ 4430             
  4442  1841           JR 4485               

L0F_4444:      ; vient de 0F:4414, 0F:4462
  4444  c5             PUSH BC               
  4445  cd8c44         CALL 448C             
  4448  0f             RRCA                  
  4449  0f             RRCA                  
  444A  0f             RRCA                  
  444B  0f             RRCA                  
  444C  4f             LD C,A                
  444D  e603           AND 03                
  444F  47             LD B,A                
  4450  7e             LD A,(HL)             
  4451  e6fc           AND FC                
  4453  b0             OR B                  
  4454  77             LD (HL),A             
  4455  23             INC HL                
  4456  79             LD A,C                
  4457  e6f0           AND F0                
  4459  47             LD B,A                
  445A  7e             LD A,(HL)             
  445B  e60f           AND 0F                
  445D  b0             OR B                  
  445E  77             LD (HL),A             
  445F  2b             DEC HL                
  4460  c1             POP BC                
  4461  19             ADD HL,DE             
  4462  10e0           DJNZ 4444             
  4464  181f           JR 4485               

L0F_4466:      ; vient de 0F:4417
  4466  23             INC HL                
L0F_4467:      ; vient de 0F:4483
  4467  c5             PUSH BC               
  4468  cd8c44         CALL 448C             
  446B  0f             RRCA                  
  446C  0f             RRCA                  
  446D  4f             LD C,A                
  446E  e60f           AND 0F                
  4470  47             LD B,A                
  4471  7e             LD A,(HL)             
  4472  e6f0           AND F0                
  4474  b0             OR B                  
  4475  77             LD (HL),A             
  4476  23             INC HL                
  4477  79             LD A,C                
  4478  e6c0           AND C0                
  447A  47             LD B,A                
  447B  7e             LD A,(HL)             
  447C  e63f           AND 3F                
  447E  b0             OR B                  
  447F  77             LD (HL),A             
  4480  2b             DEC HL                
  4481  c1             POP BC                
  4482  19             ADD HL,DE             
  4483  10e2           DJNZ 4467             
L0F_4485:      ; vient de 0F:4423, 0F:4442, 0F:4464, 0F:4520
  4485  dde1           POP IX                
L0F_4487:      ; vient de 0F:4560
  4487  e1             POP HL                
  4488  d1             POP DE                
  4489  c1             POP BC                
  448A  f1             POP AF                
  448B  c9             RET                   

L0F_448C:      ; fond une ligne du caractère avec l'écran, inverse si demandé ; vient de 0F:441C, 0F:4433, 0F:4445, 0F:4468
  448C  e6c0           AND C0                
  448E  05             DEC B                 
  448F  2805           JR Z,4496             
  4491  ddb600         OR (IX+0)             
  4494  dd23           INC IX                
L0F_4496:      ; vient de 0F:448F
  4496  04             INC B                 
  4497  fdcb055e       BIT 3,(IY+5)          ; textInverse (textflags)
  449B  c8             RET Z                 
  449C  ee3f           XOR 3F                
  449E  c9             RET                   

L0F_449F:      ; écrit un caractère ; D6h passe à la ligne ; vient de 0F:4094, 0F:44D3, 0F:4554
  449F  f5             PUSH AF               
  44A0  e5             PUSH HL               
  44A1  fed6           CP D6                 
  44A3  2012           JR NZ,44B7            
  44A5  cd4045         CALL 4540             
  44A8  cde044         CALL 44E0             
  44AB  3ab1d0         LD A,(D0B1)           
  44AE  6f             LD L,A                
  44AF  3a0dc0         LD A,(C00D)           
  44B2  bd             CP L                  
  44B3  300f           JR NC,44C4            
  44B5  3e3a           LD A,3A               
L0F_44B7:      ; vient de 0F:44A3
  44B7  cdd843         CALL 43D8             
  44BA  210ec0         LD HL,C00E            
  44BD  34             INC (HL)              
  44BE  7e             LD A,(HL)             
  44BF  fe15           CP 15                 
  44C1  d4e044         CALL NC,44E0          
L0F_44C4:      ; vient de 0F:44B3
  44C4  e1             POP HL                
  44C5  f1             POP AF                
  44C6  c9             RET                   

L0F_44C7:      ; écrit une chaîne terminée par un octet nul ; vient de 0F:434C
  44C7  c5             PUSH BC               
  44C8  f5             PUSH AF               
  44C9  3ab1d0         LD A,(D0B1)           
  44CC  47             LD B,A                
L0F_44CD:      ; vient de 0F:44DA
  44CD  7e             LD A,(HL)             
  44CE  23             INC HL                
  44CF  b7             OR A                  
  44D0  37             SCF                   
  44D1  2809           JR Z,44DC             
  44D3  cd9f44         CALL 449F             
  44D6  3a0dc0         LD A,(C00D)           
  44D9  b8             CP B                  
  44DA  38f1           JR C,44CD             
L0F_44DC:      ; vient de 0F:44D1
  44DC  c1             POP BC                
  44DD  78             LD A,B                
  44DE  c1             POP BC                
  44DF  c9             RET                   

L0F_44E0:      ; passe à la ligne, avec défilement en bas de la fenêtre ; vient de 0F:44A8, 0F:44C1, 0F:4576
  44E0  f5             PUSH AF               
  44E1  c5             PUSH BC               
  44E2  d5             PUSH DE               
  44E3  e5             PUSH HL               
  44E4  dde5           PUSH IX               
  44E6  97             SUB A                 
  44E7  320ec0         LD (C00E),A           
  44EA  210dc0         LD HL,C00D            
  44ED  dd21b0d0       LD IX,D0B0            
  44F1  7e             LD A,(HL)             
  44F2  3c             INC A                 
  44F3  ddbe01         CP (IX+1)             
  44F6  3827           JR C,451F             
  44F8  fdcb05d6       SET 2,(IY+5)          ; textScrolled (textflags)
  44FC  dd6600         LD H,(IX+0)           
  44FF  2e00           LD L,00               
  4501  cb3c           SRL H                 
  4503  cb1d           RR L                  
  4505  1100fc         LD DE,FC00            
  4508  19             ADD HL,DE             
  4509  54             LD D,H                
  450A  5d             LD E,L                
  450B  018000         LD BC,0080            
  450E  09             ADD HL,BC             
  450F  cd2345         CALL 4523             
  4512  edb0           LDIR                  
  4514  62             LD H,D                
  4515  6b             LD L,E                
  4516  13             INC DE                
  4517  71             LD (HL),C             
  4518  017f00         LD BC,007F            
  451B  edb0           LDIR                  
  451D  1801           JR 4520               

L0F_451F:      ; vient de 0F:44F6
  451F  77             LD (HL),A             
L0F_4520:      ; vient de 0F:451D
  4520  c38544         JP 4485               

L0F_4523:      ; vient de 0F:450F
  4523  dd7e01         LD A,(IX+1)           
  4526  dd9600         SUB (IX+0)            
  4529  3d             DEC A                 
  452A  47             LD B,A                
  452B  0e00           LD C,00               
  452D  cb38           SRL B                 
  452F  cb19           RR C                  
  4531  c9             RET                   

L0F_4532:      ; met à zéro l'écran FC00h à FFFFh ; vient de 0F:45B7
  4532  01ff03         LD BC,03FF            
  4535  1101fc         LD DE,FC01            
  4538  2100fc         LD HL,FC00            
  453B  3600           LD (HL),00            
  453D  edb0           LDIR                  
  453F  c9             RET                   

L0F_4540:      ; complète la ligne par des espaces ; vient de 0F:44A5, 0F:4570
  4540  f5             PUSH AF               
  4541  c5             PUSH BC               
  4542  d5             PUSH DE               
  4543  e5             PUSH HL               
  4544  3a0ec0         LD A,(C00E)           
  4547  f5             PUSH AF               
  4548  d615           SUB 15                
  454A  3010           JR NC,455C            
  454C  ed44           NEG                   
  454E  47             LD B,A                
  454F  3e20           LD A,20               
  4551  05             DEC B                 
  4552  2805           JR Z,4559             
L0F_4554:      ; vient de 0F:4557
  4554  cd9f44         CALL 449F             
  4557  10fb           DJNZ 4554             
L0F_4559:      ; vient de 0F:4552
  4559  cdd843         CALL 43D8             
L0F_455C:      ; vient de 0F:454A
  455C  f1             POP AF                
  455D  320ec0         LD (C00E),A           
  4560  c38744         JP 4487               

  4563  f5             PUSH AF               
  4564  e5             PUSH HL               
  4565  2a0dc0         LD HL,(C00D)          
  4568  e5             PUSH HL               
  4569  7d             LD A,L                
  456A  21b1d0         LD HL,D0B1            
  456D  96             SUB (HL)              
  456E  280b           JR Z,457B             
L0F_4570:      ; vient de 0F:4579 ; non atteint par le parcours
  4570  cd4045         CALL 4540             
  4573  3c             INC A                 
  4574  2805           JR Z,457B             
  4576  cde044         CALL 44E0             
  4579  18f5           JR 4570               

L0F_457B:      ; vient de 0F:456E, 0F:4574 ; non atteint par le parcours
  457B  e1             POP HL                
  457C  220dc0         LD (C00D),HL          
  457F  e1             POP HL                
  4580  f1             POP AF                
  4581  c9             RET                   

  4582  db 00h

L0F_4583:      ; adresse du caractère A dans la police : DE + 7 × A ; vient de 0F:43EA
  4583  d5             PUSH DE               
  4584  6f             LD L,A                
  4585  2600           LD H,00               
  4587  54             LD D,H                
  4588  5d             LD E,L                
  4589  29             ADD HL,HL             
  458A  29             ADD HL,HL             
  458B  19             ADD HL,DE             
  458C  19             ADD HL,DE             
  458D  19             ADD HL,DE             
  458E  d1             POP DE                
  458F  19             ADD HL,DE             
  4590  c9             RET                   

  4591  db 47h,87h,87h,80h,87h,87h,80h,C9h,3Eh,7Ch,D3h,00h,3Eh,08h,D3h,03h
  45A1  db 3Eh,0Fh,D3h,02h

L0F_45A5:      ; vide l'écran et limite le texte aux lignes 1 à 5 ; vient de 0F:4005, 0F:4012, 0F:4038
  45A5  3e01           LD A,01               
  45A7  32b0d0         LD (D0B0),A           
  45AA  3e00           LD A,00               
  45AC  320dc0         LD (C00D),A           
  45AF  320ec0         LD (C00E),A           
  45B2  3e06           LD A,06               
  45B4  32b1d0         LD (D0B1),A           
  45B7  cd3245         CALL 4532             
  45BA  c9             RET                   

; Grande police, copie du chargeur flash : caractères 01h à EBh, 7 octets par caractère
  45BB  db 18h,18h,1Eh,19h,19h,19h,1Eh   ; 01h ᵇ  ##.../##.../####./##..#/##..#/##..#/####.
  45C2  db 00h,00h,0Eh,19h,19h,19h,0Eh   ; 02h ᵒ  ...../...../.###./##..#/##..#/##..#/.###.
  45C9  db 03h,03h,0Fh,13h,13h,13h,0Fh   ; 03h ᵈ  ...##/...##/.####/#..##/#..##/#..##/.####
  45D0  db 18h,18h,1Eh,19h,19h,19h,19h   ; 04h ʰ  ##.../##.../####./##..#/##..#/##..#/##..#
  45D7  db 00h,08h,0Ch,0Eh,0Ch,08h,00h   ; 05h ►  ...../.#.../.##../.###./.##../.#.../.....
  45DE  db 04h,0Eh,1Fh,0Eh,0Eh,00h,00h   ; 06h ⬆  ..#../.###./#####/.###./.###./...../.....
  45E5  db 00h,00h,0Eh,0Eh,1Fh,0Eh,04h   ; 07h ⬇  ...../...../.###./.###./#####/.###./..#..
  45EC  db 02h,05h,04h,04h,04h,14h,08h   ; 08h ∫  ...#./..#.#/..#../..#../..#../#.#../.#...
  45F3  db 00h,11h,0Ah,04h,0Ah,11h,00h   ; 09h ×  ...../#...#/.#.#./..#../.#.#./#...#/.....
  45FA  db 0Eh,19h,19h,1Fh,19h,19h,19h   ; 0Ah A  .###./##..#/##..#/#####/##..#/##..#/##..#
  4601  db 1Eh,19h,19h,1Eh,19h,19h,1Eh   ; 0Bh B  ####./##..#/##..#/####./##..#/##..#/####.
  4608  db 0Eh,19h,18h,18h,18h,19h,0Eh   ; 0Ch C  .###./##..#/##.../##.../##.../##..#/.###.
  460F  db 1Eh,19h,19h,19h,19h,19h,1Eh   ; 0Dh D  ####./##..#/##..#/##..#/##..#/##..#/####.
  4616  db 1Fh,18h,18h,1Eh,18h,18h,1Fh   ; 0Eh E  #####/##.../##.../####./##.../##.../#####
  461D  db 1Fh,18h,18h,1Eh,18h,18h,18h   ; 0Fh F  #####/##.../##.../####./##.../##.../##...
  4624  db 07h,04h,04h,04h,14h,0Ch,04h   ; 10h √  ..###/..#../..#../..#../#.#../.##../..#..
  462B  db 03h,01h,19h,01h,01h,00h,00h   ; 11h ⁻¹  ...##/....#/##..#/....#/....#/...../.....
  4632  db 0Ch,02h,04h,08h,0Eh,00h,00h   ; 12h ²  .##../...#./..#../.#.../.###./...../.....
  4639  db 00h,00h,01h,02h,04h,08h,1Fh   ; 13h ∠  ...../...../....#/...#./..#../.#.../#####
  4640  db 0Ch,12h,12h,0Ch,00h,00h,00h   ; 14h °  .##../#..#./#..#./.##../...../...../.....
  4647  db 16h,18h,10h,10h,00h,00h,00h   ; 15h ʳ  #.##./##.../#..../#..../...../...../.....
  464E  db 0Eh,04h,04h,04h,04h,00h,00h   ; 16h ᵀ  .###./..#../..#../..#../..#../...../.....
  4655  db 01h,06h,18h,06h,01h,00h,1Fh   ; 17h ≤  ....#/..##./##.../..##./....#/...../#####
  465C  db 02h,02h,1Fh,04h,1Fh,08h,08h   ; 18h ≠  ...#./...#./#####/..#../#####/.#.../.#...
  4663  db 10h,0Ch,03h,0Ch,10h,00h,1Fh   ; 19h ≥  #..../.##../...##/.##../#..../...../#####
  466A  db 00h,00h,07h,00h,00h,00h,00h   ; 1Ah ⁻  ...../...../..###/...../...../...../.....
  4671  db 00h,00h,0Fh,08h,0Eh,08h,0Fh   ; 1Bh ᴇ  ...../...../.####/.#.../.###./.#.../.####
  4678  db 00h,04h,02h,1Fh,02h,04h,00h   ; 1Ch →  ...../..#../...#./#####/...#./..#../.....
  467F  db 00h,00h,17h,15h,15h,15h,17h   ; 1Dh ₁₀  ...../...../#.###/#.#.#/#.#.#/#.#.#/#.###
  4686  db 04h,0Eh,15h,04h,04h,04h,04h   ; 1Eh ↑  ..#../.###./#.#.#/..#../..#../..#../..#..
  468D  db 04h,04h,04h,04h,15h,0Eh,04h   ; 1Fh ↓  ..#../..#../..#../..#../#.#.#/.###./..#..
  4694  db 00h,00h,00h,00h,00h,00h,00h   ; 20h espace  ...../...../...../...../...../...../.....
  469B  db 04h,04h,04h,04h,00h,04h,04h   ; 21h !  ..#../..#../..#../..#../...../..#../..#..
  46A2  db 0Ah,0Ah,0Ah,00h,00h,00h,00h   ; 22h "  .#.#./.#.#./.#.#./...../...../...../.....
  46A9  db 0Ah,0Ah,1Fh,0Ah,1Fh,0Ah,0Ah   ; 23h #  .#.#./.#.#./#####/.#.#./#####/.#.#./.#.#.
  46B0  db 04h,0Fh,14h,0Eh,05h,1Eh,04h   ; 24h $  ..#../.####/#.#../.###./..#.#/####./..#..
  46B7  db 18h,19h,02h,04h,08h,13h,03h   ; 25h %  ##.../##..#/...#./..#../.#.../#..##/...##
  46BE  db 08h,14h,14h,08h,15h,12h,0Dh   ; 26h &  .#.../#.#../#.#../.#.../#.#.#/#..#./.##.#
  46C5  db 04h,04h,04h,00h,00h,00h,00h   ; 27h '  ..#../..#../..#../...../...../...../.....
  46CC  db 02h,04h,08h,08h,08h,04h,02h   ; 28h (  ...#./..#../.#.../.#.../.#.../..#../...#.
  46D3  db 08h,04h,02h,02h,02h,04h,08h   ; 29h )  .#.../..#../...#./...#./...#./..#../.#...
  46DA  db 00h,04h,15h,0Eh,15h,04h,00h   ; 2Ah *  ...../..#../#.#.#/.###./#.#.#/..#../.....
  46E1  db 00h,04h,04h,1Fh,04h,04h,00h   ; 2Bh +  ...../..#../..#../#####/..#../..#../.....
  46E8  db 00h,00h,00h,00h,0Ch,04h,08h   ; 2Ch ,  ...../...../...../...../.##../..#../.#...
  46EF  db 00h,00h,00h,1Fh,00h,00h,00h   ; 2Dh -  ...../...../...../#####/...../...../.....
  46F6  db 00h,00h,00h,00h,00h,0Ch,0Ch   ; 2Eh .  ...../...../...../...../...../.##../.##..
  46FD  db 00h,01h,02h,04h,08h,10h,00h   ; 2Fh /  ...../....#/...#./..#../.#.../#..../.....
  4704  db 0Eh,11h,13h,15h,19h,11h,0Eh   ; 30h 0  .###./#...#/#..##/#.#.#/##..#/#...#/.###.
  470B  db 04h,0Ch,04h,04h,04h,04h,0Eh   ; 31h 1  ..#../.##../..#../..#../..#../..#../.###.
  4712  db 0Eh,11h,01h,02h,04h,08h,1Fh   ; 32h 2  .###./#...#/....#/...#./..#../.#.../#####
  4719  db 1Fh,02h,04h,02h,01h,11h,0Eh   ; 33h 3  #####/...#./..#../...#./....#/#...#/.###.
  4720  db 02h,06h,0Ah,12h,1Fh,02h,02h   ; 34h 4  ...#./..##./.#.#./#..#./#####/...#./...#.
  4727  db 1Fh,10h,1Eh,01h,01h,11h,0Eh   ; 35h 5  #####/#..../####./....#/....#/#...#/.###.
  472E  db 06h,08h,10h,1Eh,11h,11h,0Eh   ; 36h 6  ..##./.#.../#..../####./#...#/#...#/.###.
  4735  db 1Fh,01h,02h,04h,08h,08h,08h   ; 37h 7  #####/....#/...#./..#../.#.../.#.../.#...
  473C  db 0Eh,11h,11h,0Eh,11h,11h,0Eh   ; 38h 8  .###./#...#/#...#/.###./#...#/#...#/.###.
  4743  db 0Eh,11h,11h,0Fh,01h,02h,0Ch   ; 39h 9  .###./#...#/#...#/.####/....#/...#./.##..
  474A  db 00h,0Ch,0Ch,00h,0Ch,0Ch,00h   ; 3Ah :  ...../.##../.##../...../.##../.##../.....
  4751  db 00h,0Ch,0Ch,00h,0Ch,04h,08h   ; 3Bh ;  ...../.##../.##../...../.##../..#../.#...
  4758  db 02h,04h,08h,10h,08h,04h,02h   ; 3Ch <  ...#./..#../.#.../#..../.#.../..#../...#.
  475F  db 00h,00h,1Fh,00h,1Fh,00h,00h   ; 3Dh =  ...../...../#####/...../#####/...../.....
  4766  db 08h,04h,02h,01h,02h,04h,08h   ; 3Eh >  .#.../..#../...#./....#/...#./..#../.#...
  476D  db 0Eh,11h,01h,02h,04h,00h,04h   ; 3Fh ?  .###./#...#/....#/...#./..#../...../..#..
  4774  db 0Eh,11h,15h,17h,14h,10h,0Fh   ; 40h @  .###./#...#/#.#.#/#.###/#.#../#..../.####
  477B  db 0Eh,11h,11h,1Fh,11h,11h,11h   ; 41h A  .###./#...#/#...#/#####/#...#/#...#/#...#
  4782  db 1Eh,11h,11h,1Eh,11h,11h,1Eh   ; 42h B  ####./#...#/#...#/####./#...#/#...#/####.
  4789  db 0Eh,11h,10h,10h,10h,11h,0Eh   ; 43h C  .###./#...#/#..../#..../#..../#...#/.###.
  4790  db 1Eh,11h,11h,11h,11h,11h,1Eh   ; 44h D  ####./#...#/#...#/#...#/#...#/#...#/####.
  4797  db 1Fh,10h,10h,1Eh,10h,10h,1Fh   ; 45h E  #####/#..../#..../####./#..../#..../#####
  479E  db 1Fh,10h,10h,1Eh,10h,10h,10h   ; 46h F  #####/#..../#..../####./#..../#..../#....
  47A5  db 0Eh,11h,10h,17h,11h,11h,0Fh   ; 47h G  .###./#...#/#..../#.###/#...#/#...#/.####
  47AC  db 11h,11h,11h,1Fh,11h,11h,11h   ; 48h H  #...#/#...#/#...#/#####/#...#/#...#/#...#
  47B3  db 0Eh,04h,04h,04h,04h,04h,0Eh   ; 49h I  .###./..#../..#../..#../..#../..#../.###.
  47BA  db 07h,02h,02h,02h,02h,12h,0Ch   ; 4Ah J  ..###/...#./...#./...#./...#./#..#./.##..
  47C1  db 11h,12h,14h,18h,14h,12h,11h   ; 4Bh K  #...#/#..#./#.#../##.../#.#../#..#./#...#
  47C8  db 10h,10h,10h,10h,10h,10h,1Fh   ; 4Ch L  #..../#..../#..../#..../#..../#..../#####
  47CF  db 11h,1Bh,15h,15h,11h,11h,11h   ; 4Dh M  #...#/##.##/#.#.#/#.#.#/#...#/#...#/#...#
  47D6  db 11h,11h,19h,15h,13h,11h,11h   ; 4Eh N  #...#/#...#/##..#/#.#.#/#..##/#...#/#...#
  47DD  db 0Eh,11h,11h,11h,11h,11h,0Eh   ; 4Fh O  .###./#...#/#...#/#...#/#...#/#...#/.###.
  47E4  db 1Eh,11h,11h,1Eh,10h,10h,10h   ; 50h P  ####./#...#/#...#/####./#..../#..../#....
  47EB  db 0Eh,11h,11h,11h,15h,12h,0Dh   ; 51h Q  .###./#...#/#...#/#...#/#.#.#/#..#./.##.#
  47F2  db 1Eh,11h,11h,1Eh,14h,12h,11h   ; 52h R  ####./#...#/#...#/####./#.#../#..#./#...#
  47F9  db 0Fh,10h,10h,0Eh,01h,01h,1Eh   ; 53h S  .####/#..../#..../.###./....#/....#/####.
  4800  db 1Fh,04h,04h,04h,04h,04h,04h   ; 54h T  #####/..#../..#../..#../..#../..#../..#..
  4807  db 11h,11h,11h,11h,11h,11h,0Eh   ; 55h U  #...#/#...#/#...#/#...#/#...#/#...#/.###.
  480E  db 11h,11h,11h,11h,11h,0Ah,04h   ; 56h V  #...#/#...#/#...#/#...#/#...#/.#.#./..#..
  4815  db 11h,11h,11h,15h,15h,15h,0Ah   ; 57h W  #...#/#...#/#...#/#.#.#/#.#.#/#.#.#/.#.#.
  481C  db 11h,11h,0Ah,04h,0Ah,11h,11h   ; 58h X  #...#/#...#/.#.#./..#../.#.#./#...#/#...#
  4823  db 11h,11h,11h,0Ah,04h,04h,04h   ; 59h Y  #...#/#...#/#...#/.#.#./..#../..#../..#..
  482A  db 1Fh,01h,02h,04h,08h,10h,1Fh   ; 5Ah Z  #####/....#/...#./..#../.#.../#..../#####
  4831  db 06h,04h,04h,04h,04h,04h,06h   ; 5Bh [  ..##./..#../..#../..#../..#../..#../..##.
  4838  db 00h,10h,08h,04h,02h,01h,00h   ; 5Ch \  ...../#..../.#.../..#../...#./....#/.....
  483F  db 0Ch,04h,04h,04h,04h,04h,0Ch   ; 5Dh ]  .##../..#../..#../..#../..#../..#../.##..
  4846  db 04h,0Ah,11h,00h,00h,00h,00h   ; 5Eh ^  ..#../.#.#./#...#/...../...../...../.....
  484D  db 00h,00h,00h,00h,00h,00h,1Fh   ; 5Fh _  ...../...../...../...../...../...../#####
  4854  db 04h,04h,02h,00h,00h,00h,00h   ; 60h `  ..#../..#../...#./...../...../...../.....
  485B  db 00h,00h,0Eh,01h,0Fh,11h,0Fh   ; 61h a  ...../...../.###./....#/.####/#...#/.####
  4862  db 10h,10h,16h,19h,11h,11h,1Eh   ; 62h b  #..../#..../#.##./##..#/#...#/#...#/####.
  4869  db 00h,00h,0Eh,10h,10h,11h,0Eh   ; 63h c  ...../...../.###./#..../#..../#...#/.###.
  4870  db 01h,01h,0Dh,13h,11h,11h,0Fh   ; 64h d  ....#/....#/.##.#/#..##/#...#/#...#/.####
  4877  db 00h,00h,0Eh,11h,1Fh,10h,0Eh   ; 65h e  ...../...../.###./#...#/#####/#..../.###.
  487E  db 06h,09h,08h,1Ch,08h,08h,08h   ; 66h f  ..##./.#..#/.#.../###../.#.../.#.../.#...
  4885  db 00h,0Fh,11h,11h,0Fh,01h,0Eh   ; 67h g  ...../.####/#...#/#...#/.####/....#/.###.
  488C  db 10h,10h,16h,19h,11h,11h,11h   ; 68h h  #..../#..../#.##./##..#/#...#/#...#/#...#
  4893  db 04h,00h,0Ch,04h,04h,04h,0Eh   ; 69h i  ..#../...../.##../..#../..#../..#../.###.
  489A  db 02h,00h,06h,02h,02h,12h,0Ch   ; 6Ah j  ...#./...../..##./...#./...#./#..#./.##..
  48A1  db 08h,08h,09h,0Ah,0Ch,0Ah,09h   ; 6Bh k  .#.../.#.../.#..#/.#.#./.##../.#.#./.#..#
  48A8  db 0Ch,04h,04h,04h,04h,04h,0Eh   ; 6Ch l  .##../..#../..#../..#../..#../..#../.###.
  48AF  db 00h,00h,1Ah,15h,15h,11h,11h   ; 6Dh m  ...../...../##.#./#.#.#/#.#.#/#...#/#...#
  48B6  db 00h,00h,16h,19h,11h,11h,11h   ; 6Eh n  ...../...../#.##./##..#/#...#/#...#/#...#
  48BD  db 00h,00h,0Eh,11h,11h,11h,0Eh   ; 6Fh o  ...../...../.###./#...#/#...#/#...#/.###.
  48C4  db 00h,00h,1Eh,11h,1Eh,10h,10h   ; 70h p  ...../...../####./#...#/####./#..../#....
  48CB  db 00h,00h,0Dh,13h,0Fh,01h,01h   ; 71h q  ...../...../.##.#/#..##/.####/....#/....#
  48D2  db 00h,00h,16h,19h,10h,10h,10h   ; 72h r  ...../...../#.##./##..#/#..../#..../#....
  48D9  db 00h,00h,0Eh,10h,0Eh,01h,1Eh   ; 73h s  ...../...../.###./#..../.###./....#/####.
  48E0  db 08h,08h,1Ch,08h,08h,09h,06h   ; 74h t  .#.../.#.../###../.#.../.#.../.#..#/..##.
  48E7  db 00h,00h,11h,11h,11h,13h,0Dh   ; 75h u  ...../...../#...#/#...#/#...#/#..##/.##.#
  48EE  db 00h,00h,11h,11h,11h,0Ah,04h   ; 76h v  ...../...../#...#/#...#/#...#/.#.#./..#..
  48F5  db 00h,00h,11h,11h,15h,15h,0Ah   ; 77h w  ...../...../#...#/#...#/#.#.#/#.#.#/.#.#.
  48FC  db 00h,00h,11h,0Ah,04h,0Ah,11h   ; 78h x  ...../...../#...#/.#.#./..#../.#.#./#...#
  4903  db 00h,00h,11h,11h,0Fh,01h,0Eh   ; 79h y  ...../...../#...#/#...#/.####/....#/.###.
  490A  db 00h,00h,1Fh,02h,04h,08h,1Fh   ; 7Ah z  ...../...../#####/...#./..#../.#.../#####
  4911  db 03h,04h,04h,08h,04h,04h,03h   ; 7Bh {  ...##/..#../..#../.#.../..#../..#../...##
  4918  db 04h,04h,04h,04h,04h,04h,04h   ; 7Ch |  ..#../..#../..#../..#../..#../..#../..#..
  491F  db 18h,04h,04h,02h,04h,04h,18h   ; 7Dh }  ##.../..#../..#../...#./..#../..#../##...
  4926  db 00h,08h,15h,02h,00h,00h,00h   ; 7Eh ~  ...../.#.../#.#.#/...#./...../...../.....
  492D  db 1Fh,1Fh,11h,1Fh,11h,1Fh,1Fh   ; 7Fh =  #####/#####/#...#/#####/#...#/#####/#####
  4934  db 00h,00h,0Eh,0Ah,0Ah,0Ah,0Eh   ; 80h ₀  ...../...../.###./.#.#./.#.#./.#.#./.###.
  493B  db 00h,00h,04h,0Ch,04h,04h,04h   ; 81h ₁  ...../...../..#../.##../..#../..#../..#..
  4942  db 00h,00h,0Ch,02h,04h,08h,0Eh   ; 82h ₂  ...../...../.##../...#./..#../.#.../.###.
  4949  db 00h,00h,0Ch,02h,04h,02h,0Ch   ; 83h ₃  ...../...../.##../...#./..#../...#./.##..
  4950  db 00h,00h,08h,0Ah,0Eh,02h,02h   ; 84h ₄  ...../...../.#.../.#.#./.###./...#./...#.
  4957  db 00h,00h,0Eh,08h,0Ch,02h,0Ch   ; 85h ₅  ...../...../.###./.#.../.##../...#./.##..
  495E  db 00h,00h,06h,08h,0Eh,0Ah,0Eh   ; 86h ₆  ...../...../..##./.#.../.###./.#.#./.###.
  4965  db 00h,00h,0Eh,02h,04h,08h,08h   ; 87h ₇  ...../...../.###./...#./..#../.#.../.#...
  496C  db 00h,00h,0Eh,0Ah,0Eh,0Ah,0Eh   ; 88h ₈  ...../...../.###./.#.#./.###./.#.#./.###.
  4973  db 00h,00h,0Eh,0Ah,0Eh,02h,0Ch   ; 89h ₉  ...../...../.###./.#.#./.###./...#./.##..
  497A  db 02h,04h,0Eh,11h,11h,1Fh,11h   ; 8Ah Á  ...#./..#../.###./#...#/#...#/#####/#...#
  4981  db 08h,04h,0Eh,11h,11h,1Fh,11h   ; 8Bh À  .#.../..#../.###./#...#/#...#/#####/#...#
  4988  db 04h,0Ah,00h,0Eh,11h,1Fh,11h   ; 8Ch Â  ..#../.#.#./...../.###./#...#/#####/#...#
  498F  db 0Ah,00h,0Eh,11h,11h,1Fh,11h   ; 8Dh Ä  .#.#./...../.###./#...#/#...#/#####/#...#
  4996  db 02h,04h,0Eh,01h,0Fh,11h,0Fh   ; 8Eh á  ...#./..#../.###./....#/.####/#...#/.####
  499D  db 08h,04h,0Eh,01h,0Fh,11h,0Fh   ; 8Fh à  .#.../..#../.###./....#/.####/#...#/.####
  49A4  db 04h,0Ah,0Eh,01h,0Fh,11h,0Fh   ; 90h â  ..#../.#.#./.###./....#/.####/#...#/.####
  49AB  db 0Ah,00h,0Eh,01h,0Fh,11h,0Fh   ; 91h ä  .#.#./...../.###./....#/.####/#...#/.####
  49B2  db 02h,04h,1Fh,10h,1Eh,10h,1Fh   ; 92h É  ...#./..#../#####/#..../####./#..../#####
  49B9  db 08h,04h,1Fh,10h,1Eh,10h,1Fh   ; 93h È  .#.../..#../#####/#..../####./#..../#####
  49C0  db 04h,0Ah,1Fh,10h,1Eh,10h,1Fh   ; 94h Ê  ..#../.#.#./#####/#..../####./#..../#####
  49C7  db 0Ah,00h,1Fh,10h,1Eh,10h,1Fh   ; 95h Ë  .#.#./...../#####/#..../####./#..../#####
  49CE  db 02h,04h,0Eh,11h,1Fh,10h,0Eh   ; 96h é  ...#./..#../.###./#...#/#####/#..../.###.
  49D5  db 08h,04h,0Eh,11h,1Fh,10h,0Eh   ; 97h è  .#.../..#../.###./#...#/#####/#..../.###.
  49DC  db 04h,0Ah,0Eh,11h,1Fh,10h,0Eh   ; 98h ê  ..#../.#.#./.###./#...#/#####/#..../.###.
  49E3  db 0Ah,00h,0Eh,11h,1Fh,10h,0Eh   ; 99h ë  .#.#./...../.###./#...#/#####/#..../.###.
  49EA  db 02h,04h,0Eh,04h,04h,04h,0Eh   ; 9Ah Í  ...#./..#../.###./..#../..#../..#../.###.
  49F1  db 08h,04h,0Eh,04h,04h,04h,0Eh   ; 9Bh Ì  .#.../..#../.###./..#../..#../..#../.###.
  49F8  db 04h,0Ah,0Eh,04h,04h,04h,0Eh   ; 9Ch Î  ..#../.#.#./.###./..#../..#../..#../.###.
  49FF  db 0Ah,00h,0Eh,04h,04h,04h,0Eh   ; 9Dh Ï  .#.#./...../.###./..#../..#../..#../.###.
  4A06  db 02h,04h,00h,0Ch,04h,04h,0Eh   ; 9Eh í  ...#./..#../...../.##../..#../..#../.###.
  4A0D  db 08h,04h,00h,0Ch,04h,04h,0Eh   ; 9Fh ì  .#.../..#../...../.##../..#../..#../.###.
  4A14  db 04h,0Ah,00h,0Ch,04h,04h,0Eh   ; A0h î  ..#../.#.#./...../.##../..#../..#../.###.
  4A1B  db 0Ah,00h,00h,0Ch,04h,04h,0Eh   ; A1h ï  .#.#./...../...../.##../..#../..#../.###.
  4A22  db 02h,04h,0Eh,11h,11h,11h,0Eh   ; A2h Ó  ...#./..#../.###./#...#/#...#/#...#/.###.
  4A29  db 08h,04h,0Eh,11h,11h,11h,0Eh   ; A3h Ò  .#.../..#../.###./#...#/#...#/#...#/.###.
  4A30  db 04h,0Ah,0Eh,11h,11h,11h,0Eh   ; A4h Ô  ..#../.#.#./.###./#...#/#...#/#...#/.###.
  4A37  db 0Ah,00h,0Eh,11h,11h,11h,0Eh   ; A5h Ö  .#.#./...../.###./#...#/#...#/#...#/.###.
  4A3E  db 02h,04h,00h,0Eh,11h,11h,0Eh   ; A6h ó  ...#./..#../...../.###./#...#/#...#/.###.
  4A45  db 08h,04h,00h,0Eh,11h,11h,0Eh   ; A7h ò  .#.../..#../...../.###./#...#/#...#/.###.
  4A4C  db 04h,0Ah,00h,0Eh,11h,11h,0Eh   ; A8h ô  ..#../.#.#./...../.###./#...#/#...#/.###.
  4A53  db 0Ah,00h,00h,0Eh,11h,11h,0Eh   ; A9h ö  .#.#./...../...../.###./#...#/#...#/.###.
  4A5A  db 02h,04h,11h,11h,11h,11h,0Eh   ; AAh Ú  ...#./..#../#...#/#...#/#...#/#...#/.###.
  4A61  db 08h,04h,11h,11h,11h,11h,0Eh   ; ABh Ù  .#.../..#../#...#/#...#/#...#/#...#/.###.
  4A68  db 04h,0Ah,00h,11h,11h,11h,0Eh   ; ACh Û  ..#../.#.#./...../#...#/#...#/#...#/.###.
  4A6F  db 0Ah,00h,11h,11h,11h,11h,0Eh   ; ADh Ü  .#.#./...../#...#/#...#/#...#/#...#/.###.
  4A76  db 02h,04h,11h,11h,11h,13h,0Dh   ; AEh ú  ...#./..#../#...#/#...#/#...#/#..##/.##.#
  4A7D  db 08h,04h,11h,11h,11h,13h,0Dh   ; AFh ù  .#.../..#../#...#/#...#/#...#/#..##/.##.#
  4A84  db 04h,0Ah,00h,11h,11h,13h,0Dh   ; B0h û  ..#../.#.#./...../#...#/#...#/#..##/.##.#
  4A8B  db 0Ah,00h,11h,11h,11h,13h,0Dh   ; B1h ü  .#.#./...../#...#/#...#/#...#/#..##/.##.#
  4A92  db 0Eh,11h,10h,11h,0Eh,04h,1Ch   ; B2h Ç  .###./#...#/#..../#...#/.###./..#../###..
  4A99  db 00h,00h,0Eh,10h,11h,0Eh,1Ch   ; B3h ç  ...../...../.###./#..../#...#/.###./###..
  4AA0  db 05h,0Ah,11h,19h,15h,13h,11h   ; B4h Ñ  ..#.#/.#.#./#...#/##..#/#.#.#/#..##/#...#
  4AA7  db 05h,0Ah,00h,16h,19h,11h,11h   ; B5h ñ  ..#.#/.#.#./...../#.##./##..#/#...#/#...#
  4AAE  db 01h,02h,04h,00h,00h,00h,00h   ; B6h ´  ....#/...#./..#../...../...../...../.....
  4AB5  db 10h,08h,04h,00h,00h,00h,00h   ; B7h `  #..../.#.../..#../...../...../...../.....
  4ABC  db 00h,0Ah,00h,00h,00h,00h,00h   ; B8h ¨  ...../.#.#./...../...../...../...../.....
  4AC3  db 04h,00h,04h,08h,10h,11h,0Eh   ; B9h ¿  ..#../...../..#../.#.../#..../#...#/.###.
  4ACA  db 04h,04h,00h,04h,04h,04h,04h   ; BAh ¡  ..#../..#../...../..#../..#../..#../..#..
  4AD1  db 00h,00h,0Dh,12h,12h,12h,0Dh   ; BBh α  ...../...../.##.#/#..#./#..#./#..#./.##.#
  4AD8  db 06h,09h,09h,0Eh,09h,09h,16h   ; BCh β  ..##./.#..#/.#..#/.###./.#..#/.#..#/#.##.
  4ADF  db 00h,00h,09h,15h,02h,02h,02h   ; BDh γ  ...../...../.#..#/#.#.#/...#./...#./...#.
  4AE6  db 00h,00h,00h,04h,0Ah,11h,1Fh   ; BEh Δ  ...../...../...../..#../.#.#./#...#/#####
  4AED  db 06h,08h,04h,02h,0Fh,11h,0Eh   ; BFh δ  ..##./.#.../..#../...#./.####/#...#/.###.
  4AF4  db 00h,00h,0Eh,10h,1Eh,10h,0Eh   ; C0h ε  ...../...../.###./#..../####./#..../.###.
  4AFB  db 06h,09h,11h,1Fh,11h,12h,0Ch   ; C1h θ  ..##./.#..#/#...#/#####/#...#/#..#./.##..
  4B02  db 00h,08h,04h,02h,06h,09h,11h   ; C2h λ  ...../.#.../..#../...#./..##./.#..#/#...#
  4B09  db 00h,00h,12h,12h,12h,1Dh,10h   ; C3h μ  ...../...../#..#./#..#./#..#./###.#/#....
  4B10  db 00h,00h,1Fh,0Ah,0Ah,0Ah,13h   ; C4h π  ...../...../#####/.#.#./.#.#./.#.#./#..##
  4B17  db 00h,06h,09h,09h,0Eh,08h,10h   ; C5h ρ  ...../..##./.#..#/.#..#/.###./.#.../#....
  4B1E  db 1Fh,08h,04h,02h,04h,08h,1Fh   ; C6h Σ  #####/.#.../..#../...#./..#../.#.../#####
  4B25  db 00h,00h,0Fh,12h,12h,12h,0Ch   ; C7h σ  ...../...../.####/#..#./#..#./#..#./.##..
  4B2C  db 00h,00h,0Fh,14h,04h,05h,02h   ; C8h τ  ...../...../.####/#.#../..#../..#.#/...#.
  4B33  db 04h,04h,0Eh,15h,0Eh,04h,04h   ; C9h φ  ..#../..#../.###./#.#.#/.###./..#../..#..
  4B3A  db 0Eh,11h,11h,11h,0Ah,0Ah,1Bh   ; CAh Ω  .###./#...#/#...#/#...#/.#.#./.#.#./##.##
  4B41  db 1Fh,00h,11h,0Ah,04h,0Ah,11h   ; CBh x̄  #####/...../#...#/.#.#./..#../.#.#./#...#
  4B48  db 1Fh,00h,11h,11h,0Fh,01h,0Eh   ; CCh ȳ  #####/...../#...#/#...#/.####/....#/.###.
  4B4F  db 05h,02h,05h,00h,00h,00h,00h   ; CDh ˣ  ..#.#/...#./..#.#/...../...../...../.....
  4B56  db 00h,00h,00h,00h,00h,00h,15h   ; CEh …  ...../...../...../...../...../...../#.#.#
  4B5D  db 00h,02h,06h,0Eh,06h,02h,00h   ; CFh ◄  ...../...#./..##./.###./..##./...#./.....
  4B64  db 00h,00h,1Ch,1Ch,1Ch,00h,00h   ; D0h ■  ...../...../###../###../###../...../.....
  4B6B  db 02h,02h,02h,04h,08h,08h,08h   ; D1h ⁄  ...#./...#./...#./..#../.#.../.#.../.#...
  4B72  db 00h,00h,00h,0Eh,00h,00h,00h   ; D2h -  ...../...../...../.###./...../...../.....
  4B79  db 0Eh,02h,0Eh,08h,0Eh,00h,00h   ; D3h ²  .###./...#./.###./.#.../.###./...../.....
  4B80  db 0Eh,0Ah,0Eh,00h,00h,00h,00h   ; D4h °  .###./.#.#./.###./...../...../...../.....
  4B87  db 0Eh,02h,0Eh,02h,0Eh,00h,00h   ; D5h ³  .###./...#./.###./...#./.###./...../.....
  4B8E  db 00h,00h,00h,00h,00h,00h,00h   ; D6h ↵  ...../...../...../...../...../...../.....
  4B95  db 00h,08h,1Ch,1Eh,1Ch,08h,00h   ; D7h ▶  ...../.#.../###../####./###../.#.../.....
  4B9C  db 00h,00h,08h,04h,02h,01h,00h   ; D8h <D8>  ...../...../.#.../..#../...#./....#/.....
  4BA3  db 18h,1Ch,0Eh,07h,03h,01h,00h   ; D9h <D9>  ##.../###../.###./..###/...##/....#/.....
  4BAA  db 1Fh,0Fh,07h,03h,01h,00h,00h   ; DAh <DA>  #####/.####/..###/...##/....#/...../.....
  4BB1  db 00h,00h,10h,18h,1Ch,1Eh,1Fh   ; DBh <DB>  ...../...../#..../##.../###../####./#####
  4BB8  db 00h,02h,05h,1Dh,05h,02h,00h   ; DCh <DC>  ...../...#./..#.#/###.#/..#.#/...#./.....
  4BBF  db 00h,04h,0Ah,0Ah,0Ah,04h,00h   ; DDh <DD>  ...../..#../.#.#./.#.#./.#.#./..#../.....
  4BC6  db 00h,10h,00h,04h,00h,01h,00h   ; DEh <DE>  ...../#..../...../..#../...../....#/.....
  4BCD  db 1Fh,1Fh,1Fh,1Fh,1Fh,1Fh,1Fh   ; DFh <DF>  #####/#####/#####/#####/#####/#####/#####
  4BD4  db 1Fh,1Bh,11h,0Ah,1Bh,1Bh,1Bh   ; E0h <E0>  #####/##.##/#...#/.#.#./##.##/##.##/##.##
  4BDB  db 1Fh,1Bh,15h,11h,15h,15h,1Fh   ; E1h <E1>  #####/##.##/#.#.#/#...#/#.#.#/#.#.#/#####
  4BE2  db 1Fh,1Bh,1Dh,19h,15h,19h,1Fh   ; E2h <E2>  #####/##.##/###.#/##..#/#.#.#/##..#/#####
  4BE9  db 00h,00h,00h,00h,00h,00h,1Fh   ; E3h <E3>  ...../...../...../...../...../...../#####
  4BF0  db 04h,0Eh,15h,04h,04h,00h,1Fh   ; E4h <E4>  ..#../.###./#.#.#/..#../..#../...../#####
  4BF7  db 04h,0Ah,0Eh,0Ah,0Ah,00h,1Fh   ; E5h <E5>  ..#../.#.#./.###./.#.#./.#.#./...../#####
  4BFE  db 04h,02h,06h,0Ah,06h,00h,1Fh   ; E6h <E6>  ..#../...#./..##./.#.#./..##./...../#####
  4C05  db 15h,0Ah,15h,0Ah,15h,0Ah,15h   ; E7h <E7>  #.#.#/.#.#./#.#.#/.#.#./#.#.#/.#.#./#.#.#
  4C0C  db 00h,00h,00h,0Eh,0Ah,0Eh,00h   ; E8h <E8>  ...../...../...../.###./.#.#./.###./.....
  4C13  db 00h,00h,00h,04h,0Eh,04h,00h   ; E9h <E9>  ...../...../...../..#../.###./..#../.....
  4C1A  db 00h,00h,00h,00h,04h,00h,00h   ; EAh <EA>  ...../...../...../...../..#../...../.....
  4C21  db 05h,08h,0Ah,0Eh,02h,02h,00h   ; EBh <EB>  ..#.#/.#.../.#.#./.###./...#./...#./.....
  4C28  db 00h   ; fin de table, caractère incomplet

  4C29  ds 13270, FFh            ; remplissage

  7FFF  db 9Eh

