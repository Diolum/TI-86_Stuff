; TI-86, ROM prototype 1.6 avec chargeur flash : page 09 (fichier 24000 a 27FFF)
; adresses CPU : 4000h à 7FFFh quand le port 5 vaut 09h
; code atteint par le parcours, code non atteint (marqué), et données typées : chaque octet de la page est classé

L09_4000:      ; envoie l'en-tête d'une variable : paquet 06h de 12 octets (taille, type, longueur du nom, nom) ; vient de 09:49BF, 09:534C
  4000  3e06           LD A,06               
L09_4002:      ; fonction 00h de la page 09h ; envoie l'en-tête d'une variable : DE = taille, nom copié depuis OP1 en C348h, commande dans A ; vient de 09:52C2
  4002  ed5346c3       LD (C346),DE          
  4006  1148c3         LD DE,C348            
  4009  2189c0         LD HL,C089            ; adresse de _OP1
  400C  cd2611         CALL 1126             ; _MOV10B
  400F  210c00         LD HL,000C            
  4012  1802           JR 4016               

L09_4014:      ; vient de 09:4651, 09:478B, 09:482B
  4014  3e06           LD A,06               
L09_4016:      ; fonction 01h de la page 09h ; envoie un paquet dont les données sont rangées à partir de C346h ; vient de 09:4012, 09:5226, 09:532D
  4016  1146c3         LD DE,C346            
  4019  0600           LD B,00               
  401B  eb             EX DE,HL              
  401C  181a           JR 4038               

L09_401E:      ; envoie un refus 36h d'un octet : la raison passée dans A ; 6 références
  401E  110100         LD DE,0001            
L09_4021:      ; fonction 02h de la page 09h ; envoie un refus 36h, raison dans A, longueur fixée par l'appelant
  4021  2145c3         LD HL,C345            
  4024  77             LD (HL),A             
  4025  0600           LD B,00               
  4027  3e36           LD A,36               
  4029  180d           JR 4038               

L09_402B:      ; fonction 03h de la page 09h : envoie l'écran par le link ; envoie un accusé de réception puis les 1024 octets de l'écran ; accusé de réception, puis les 1 024 octets de l'écran (commande 15h) ; vient de 09:483E, 09:4911
  402B  cdd641         CALL 41D6             
  402E  110004         LD DE,0400            
  4031  2100fc         LD HL,FC00            
L09_4034:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:46AD
  4034  0600           LD B,00               
L09_4036:      ; fonction 04h de la page 09h ; envoie un paquet de données (commande 15h) : DE = longueur, HL = adresse ; 6 références
  4036  3e15           LD A,15               
L09_4038:      ; fonction 05h de la page 09h ; envoie un paquet : A = commande, HL = données, DE = longueur ; envoie un paquet : appareil, commande A, longueur DE, données à partir de HL avec somme de contrôle en C341h, puis la somme ; vient de 09:401C, 09:4029, 09:4908
  4038  f5             PUSH AF               
  4039  78             LD A,B                
  403A  cda238         CALL 38A2             
  403D  f1             POP AF                
  403E  ed533fc3       LD (C33F),DE          
  4042  67             LD H,A                
  4043  fdcb12d6       SET 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
  4047  cdf052         CALL 52F0             
  404A  223dc3         LD (C33D),HL          
L09_404D:      ; fonction 06h de la page 09h : envoie C33Fh octets lus à l'adresse absolue A:HL, puis leur somme de contrôle (C341h), et attend l'accusé
  404D  cdc440         CALL 40C4             
  4050  ed5b3fc3       LD DE,(C33F)          
  4054  cd3e2d         CALL 2D3E             
  4057  010000         LD BC,0000            
  405A  ed4341c3       LD (C341),BC          
  405E  1823           JR 4083               

L09_4060:      ; vient de 09:4086
  4060  cd2117         CALL 1721             
  4063  f1             POP AF                
  4064  f5             PUSH AF               
  4065  e5             PUSH HL               
  4066  d5             PUSH DE               
  4067  cd8018         CALL 1880             ; _load_ram_ahl
  406A  4e             LD C,(HL)             
  406B  0600           LD B,00               
  406D  eb             EX DE,HL              
  406E  2a41c3         LD HL,(C341)          
  4071  09             ADD HL,BC             
  4072  2241c3         LD (C341),HL          
  4075  eb             EX DE,HL              
  4076  cdf440         CALL 40F4             
  4079  d1             POP DE                
  407A  1b             DEC DE                
  407B  e1             POP HL                
  407C  f1             POP AF                
  407D  010100         LD BC,0001            
  4080  09             ADD HL,BC             
  4081  ce00           ADC A,00              
L09_4083:      ; vient de 09:405E
  4083  f5             PUSH AF               
  4084  7a             LD A,D                
  4085  b3             OR E                  
  4086  20d8           JR NZ,4060            
  4088  f1             POP AF                
  4089  f3             DI                    
  408A  2a41c3         LD HL,(C341)          
  408D  7d             LD A,L                
  408E  e5             PUSH HL               
  408F  cdf340         CALL 40F3             
  4092  f1             POP AF                
  4093  cdf340         CALL 40F3             
L09_4096:      ; fonction 07h de la page 09h ; lit l'en-tête de la réponse ; erreur de liaison si ce n'est pas un accusé de réception 56h ; vient de 09:40C2
  4096  cded41         CALL 41ED             
  4099  cdf541         CALL 41F5             
  409C  fb             EI                    
  409D  3a3ec3         LD A,(C33E)           
  40A0  f5             PUSH AF               
  40A1  3a3dc3         LD A,(C33D)           
  40A4  cde441         CALL 41E4             
  40A7  47             LD B,A                
  40A8  f1             POP AF                
  40A9  fe56           CP 56                 
  40AB  c8             RET Z                 
L09_40AC:      ; vient de 09:40D6
  40AC  c3130f         JP 0F13               

L09_40AF:      ; envoie une fin de transmission 92h et attend l'accusé ; vient de 09:47F9, 09:52EC, 09:535A
  40AF  2692           LD H,92               
  40B1  1802           JR 40B5               

L09_40B3:      ; envoie un accord 09h et attend l'accusé ; vient de 09:437B, 09:4528, 09:5261
  40B3  2609           LD H,09               
L09_40B5:      ; fonction 08h de la page 09h ; envoie un paquet sans données (commande H) et attend l'accusé ; vient de 09:40B1, 09:41D1
  40B5  fdcb12d6       SET 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
  40B9  cdf052         CALL 52F0             
  40BC  223dc3         LD (C33D),HL          
  40BF  cdc440         CALL 40C4             
  40C2  18d2           JR 4096               

L09_40C4:      ; fonction 09h de la page 09h ; attend que les deux fils du link soient au repos, 250 essais au plus ; vient de 09:404D, 09:40BF, 09:41E1
  40C4  21fa00         LD HL,00FA            
L09_40C7:      ; vient de 09:40CA
  40C7  2b             DEC HL                
  40C8  7c             LD A,H                
  40C9  b5             OR L                  
  40CA  20fb           JR NZ,40C7            
  40CC  3ec0           LD A,C0               
  40CE  d307           OUT (07),A            ; écriture port 7 : port link
  40D0  db07           IN A,(07)             ; lecture port 7 : port link
  40D2  e603           AND 03                
  40D4  fe03           CP 03                 
  40D6  20d4           JR NZ,40AC            
  40D8  210000         LD HL,0000            
  40DB  2241c3         LD (C341),HL          
  40DE  3a3dc3         LD A,(C33D)           
  40E1  cdf340         CALL 40F3             
  40E4  3a3ec3         LD A,(C33E)           
  40E7  cdf340         CALL 40F3             
  40EA  3a3fc3         LD A,(C33F)           
  40ED  cdf340         CALL 40F3             
  40F0  3a40c3         LD A,(C340)           
L09_40F3:      ; fonction 0Ah de la page 09h ; envoie sur le link l'octet A, bit par bit ; vient de 09:408F, 09:4093, 09:40E1, 09:40E7, 09:40ED
  40F3  4f             LD C,A                
L09_40F4:      ; fonction 0Bh de la page 09h ; envoie sur le link l'octet C, bit par bit ; vient de 09:4076
  40F4  0608           LD B,08               
L09_40F6:      ; vient de 09:4132
  40F6  11ffff         LD DE,FFFF            
  40F9  cb19           RR C                  
  40FB  3005           JR NC,4102            
  40FD  3ee8           LD A,E8               
  40FF  c30441         JP 4104               

L09_4102:      ; vient de 09:40FB
  4102  3ed4           LD A,D4               
L09_4104:      ; vient de 09:40FF
  4104  d307           OUT (07),A            ; écriture port 7 : port link
L09_4106:      ; vient de 09:4117
  4106  db07           IN A,(07)             ; lecture port 7 : port link
  4108  e603           AND 03                
  410A  ca1d41         JP Z,411D             
  410D  db07           IN A,(07)             ; lecture port 7 : port link
  410F  e603           AND 03                
  4111  ca1d41         JP Z,411D             
  4114  1b             DEC DE                
  4115  7a             LD A,D                
  4116  b3             OR E                  
  4117  c20641         JP NZ,4106            
L09_411A:      ; vient de 09:4127, 09:4152, 09:415A
  411A  c3130f         JP 0F13               

L09_411D:      ; vient de 09:410A, 09:4111
  411D  3ec0           LD A,C0               
  411F  d307           OUT (07),A            ; écriture port 7 : port link
  4121  11ffff         LD DE,FFFF            
L09_4124:      ; vient de 09:412F
  4124  1b             DEC DE                
  4125  7a             LD A,D                
  4126  b3             OR E                  
  4127  28f1           JR Z,411A             
  4129  db07           IN A,(07)             ; lecture port 7 : port link
  412B  e603           AND 03                
  412D  fe03           CP 03                 
  412F  c22441         JP NZ,4124            
  4132  10c2           DJNZ 40F6             
  4134  c9             RET                   

L09_4135:      ; fonction 0Ch de la page 09h ; reçoit les données du paquet en cours dans le tampon C346h, avec la somme de contrôle ; 6 références
  4135  2146c3         LD HL,C346            
  4138  af             XOR A                 
  4139  cda238         CALL 38A2             
  413C  1827           JR 4165               

L09_413E:      ; fonction 0Dh de la page 09h ; reçoit un paquet de données directement dans la variable (adresse absolue), après contrôle de la commande 15h et de la longueur ; 6 références
  413E  fdcb12d6       SET 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
  4142  cda238         CALL 38A2             
  4145  c5             PUSH BC               
  4146  cdf541         CALL 41F5             
  4149  c1             POP BC                
  414A  21d7c0         LD HL,C0D7            
  414D  3a3ec3         LD A,(C33E)           
  4150  fe15           CP 15                 
  4152  20c6           JR NZ,411A            
  4154  2a3fc3         LD HL,(C33F)          
  4157  b7             OR A                  
  4158  ed42           SBC HL,BC             
  415A  20be           JR NZ,411A            
  415C  1807           JR 4165               

L09_415E:      ; vient de 09:465F, 09:4799, 09:5234
  415E  2145c3         LD HL,C345            
  4161  af             XOR A                 
  4162  cda238         CALL 38A2             
L09_4165:      ; vient de 09:413C, 09:415C, 09:48F5
  4165  ed4b3fc3       LD BC,(C33F)          
  4169  110000         LD DE,0000            
  416C  ed5341c3       LD (C341),DE          
  4170  79             LD A,C                
  4171  b0             OR B                  
  4172  283b           JR Z,41AF             
  4174  cd3e2d         CALL 2D3E             
  4177  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
L09_417A:      ; vient de 09:41AC
  417A  cd2117         CALL 1721             
  417D  2803           JR Z,4182             
L09_417F:      ; vient de 09:41D4
  417F  c3130f         JP 0F13               

L09_4182:      ; vient de 09:417D
  4182  c5             PUSH BC               
  4183  cd5542         CALL 4255             
  4186  3a95c3         LD A,(C395)           ; _ABS_DEST_ADDR
  4189  2a96c3         LD HL,(C396)          
  418C  cd8018         CALL 1880             ; _load_ram_ahl
  418F  71             LD (HL),C             
  4190  3a95c3         LD A,(C395)           ; _ABS_DEST_ADDR
  4193  2a96c3         LD HL,(C396)          
  4196  cdce18         CALL 18CE             ; _inc_ptr_ahl
  4199  3295c3         LD (C395),A           ; _ABS_DEST_ADDR
  419C  2296c3         LD (C396),HL          
  419F  0600           LD B,00               
  41A1  2a41c3         LD HL,(C341)          
  41A4  09             ADD HL,BC             
  41A5  2241c3         LD (C341),HL          
  41A8  c1             POP BC                
  41A9  0b             DEC BC                
  41AA  78             LD A,B                
  41AB  b1             OR C                  
  41AC  c27a41         JP NZ,417A            
L09_41AF:      ; fonction 0Eh de la page 09h : reçoit la somme de contrôle et la compare à C341h : accusé si elle est juste, sinon refus 5Ah puis erreur ; vient de 09:4172
  41AF  cd5542         CALL 4255             
  41B2  f5             PUSH AF               
  41B3  cd5542         CALL 4255             
  41B6  47             LD B,A                
  41B7  f1             POP AF                
  41B8  4f             LD C,A                
  41B9  113201         LD DE,0132            
L09_41BC:      ; vient de 09:41C1
  41BC  7a             LD A,D                
  41BD  b3             OR E                  
  41BE  2803           JR Z,41C3             
  41C0  1b             DEC DE                
  41C1  18f9           JR 41BC               

L09_41C3:      ; vient de 09:41BE
  41C3  2a41c3         LD HL,(C341)          
  41C6  b7             OR A                  
  41C7  ed42           SBC HL,BC             
  41C9  280b           JR Z,41D6             
  41CB  2a3fc3         LD HL,(C33F)          
  41CE  e5             PUSH HL               
  41CF  265a           LD H,5A               
  41D1  cdb540         CALL 40B5             
L09_41D4:      ; vient de 09:4226
  41D4  18a9           JR 417F               

L09_41D6:      ; envoie un accusé de réception ; 11 références
  41D6  cded41         CALL 41ED             
  41D9  cdf052         CALL 52F0             
  41DC  2656           LD H,56               
  41DE  223dc3         LD (C33D),HL          
  41E1  cdc440         CALL 40C4             
L09_41E4:      ; copie 9 octets de C352h vers C33Dh ; vient de 09:40A4, 09:4A3E
  41E4  2152c3         LD HL,C352            
  41E7  113dc3         LD DE,C33D            
L09_41EA:      ; vient de 09:41F3
  41EA  c32811         JP 1128               ; _MOV18

L09_41ED:      ; copie 9 octets de C33Dh vers C352h ; vient de 09:4096, 09:41D6, 09:4A31
  41ED  213dc3         LD HL,C33D            
  41F0  1152c3         LD DE,C352            
  41F3  18f5           JR 41EA               

L09_41F5:      ; fonction 10h de la page 09h ; reçoit l'en-tête d'un paquet : octet d'appareil en C33Dh, commande en C33Eh, longueur en C33Fh ; vient de 09:4099, 09:4146, 09:4A34
  41F5  cd5542         CALL 4255             
L09_41F8:      ; fonction 11h de la page 09h ; reçoit un en-tête de paquet : appareil en C33Dh, commande en C33Eh, longueur en C33Fh ; vient de 09:48CE, 09:5178
  41F8  323dc3         LD (C33D),A           
  41FB  cd5542         CALL 4255             
  41FE  323ec3         LD (C33E),A           
  4201  fe68           CP 68                 
  4203  2823           JR Z,4228             
  4205  fe47           CP 47                 
  4207  281f           JR Z,4228             
  4209  fe74           CP 74                 
  420B  281b           JR Z,4228             
  420D  3a3dc3         LD A,(C33D)           
  4210  fe85           CP 85                 
  4212  2814           JR Z,4228             
  4214  fe05           CP 05                 
  4216  2810           JR Z,4228             
  4218  fe15           CP 15                 
  421A  280c           JR Z,4228             
  421C  fe86           CP 86                 
  421E  2808           JR Z,4228             
L09_4220:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh)
  4220  fe06           CP 06                 
  4222  2804           JR Z,4228             
  4224  fe16           CP 16                 
  4226  20ac           JR NZ,41D4            
L09_4228:      ; 8 références
  4228  cd5542         CALL 4255             
  422B  323fc3         LD (C33F),A           
  422E  cd5542         CALL 4255             
  4231  3240c3         LD (C340),A           
  4234  c9             RET                   

L09_4235:      ; fonction 12h de la page 09h ; attend une activité sur la liaison, puis reçoit un octet ; vient de 09:5175
  4235  cd6e3c         CALL 3C6E             
  4238  fdcb08de       SET 3,(IY+8)          
L09_423C:      ; fonction 13h de la page 09h ; attend qu'un fil du link quitte le repos, en dormant (HALT) entre deux lectures du port 7 ; vient de 09:516D
  423C  cd4448         CALL 4844             
L09_423F:      ; vient de 09:424B
  423F  cd2117         CALL 1721             
  4242  cd9401         CALL 0194             
  4245  db07           IN A,(07)             ; lecture port 7 : port link
  4247  e603           AND 03                
  4249  fe03           CP 03                 
  424B  28f2           JR Z,423F             
L09_424D:      ; fonction 14h de la page 09h ; reçoit un octet en montrant l'indicateur d'activité ; vient de 09:489C
  424D  fdcb12d6       SET 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
  4251  0608           LD B,08               
  4253  1826           JR 427B               

L09_4255:      ; fonction 15h de la page 09h ; reçoit un octet sur le link ; l'erreur 37 « LINK » est levée si rien n'arrive ; 7 références
  4255  0608           LD B,08               
L09_4257:      ; vient de 09:42AB
  4257  11ffff         LD DE,FFFF            
  425A  1816           JR 4272               

L09_425C:      ; vient de 09:4275
  425C  db07           IN A,(07)             ; lecture port 7 : port link
  425E  e603           AND 03                
  4260  2865           JR Z,42C7             
  4262  fe03           CP 03                 
  4264  c27b42         JP NZ,427B            
  4267  db07           IN A,(07)             ; lecture port 7 : port link
  4269  e603           AND 03                
  426B  285a           JR Z,42C7             
  426D  fe03           CP 03                 
  426F  c27b42         JP NZ,427B            
L09_4272:      ; vient de 09:425A
  4272  1b             DEC DE                
  4273  7a             LD A,D                
  4274  b3             OR E                  
  4275  c25c42         JP NZ,425C            
  4278  c3110f         JP 0F11               

L09_427B:      ; vient de 09:4253, 09:4264, 09:426F
  427B  d602           SUB 02                
  427D  d2af42         JP NC,42AF            
  4280  3ed4           LD A,D4               
  4282  d307           OUT (07),A            ; écriture port 7 : port link
  4284  cb19           RR C                  
  4286  11ffff         LD DE,FFFF            
L09_4289:      ; vient de 09:4295
  4289  db07           IN A,(07)             ; lecture port 7 : port link
  428B  e603           AND 03                
  428D  fe02           CP 02                 
  428F  ca9a42         JP Z,429A             
  4292  1b             DEC DE                
  4293  7a             LD A,D                
  4294  b3             OR E                  
  4295  c28942         JP NZ,4289            
  4298  182d           JR 42C7               

L09_429A:      ; vient de 09:428F, 09:42BE
  429A  3ec0           LD A,C0               
  429C  d307           OUT (07),A            ; écriture port 7 : port link
  429E  1604           LD D,04               
L09_42A0:      ; vient de 09:42A9
  42A0  15             DEC D                 
  42A1  2808           JR Z,42AB             
  42A3  db07           IN A,(07)             ; lecture port 7 : port link
  42A5  e603           AND 03                
  42A7  fe03           CP 03                 
  42A9  20f5           JR NZ,42A0            
L09_42AB:      ; vient de 09:42A1
  42AB  10aa           DJNZ 4257             
  42AD  79             LD A,C                
  42AE  c9             RET                   

L09_42AF:      ; vient de 09:427D
  42AF  3ee8           LD A,E8               
  42B1  d307           OUT (07),A            ; écriture port 7 : port link
  42B3  cb19           RR C                  
  42B5  11ffff         LD DE,FFFF            
L09_42B8:      ; vient de 09:42C4
  42B8  db07           IN A,(07)             ; lecture port 7 : port link
  42BA  e603           AND 03                
  42BC  fe01           CP 01                 
  42BE  ca9a42         JP Z,429A             
  42C1  1b             DEC DE                
  42C2  7a             LD A,D                
  42C3  b3             OR E                  
  42C4  c2b842         JP NZ,42B8            
L09_42C7:      ; vient de 09:4260, 09:426B, 09:4298
  42C7  1844           JR 430D               

L09_42C9:      ; vient de 09:430B, 09:4B6B
  42C9  21ee50         LD HL,50EE            
  42CC  cd410f         CALL 0F41             
  42CF  fdcb12d6       SET 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
  42D3  fdcb15b6       RES 6,(IY+21)         
  42D7  fdcb1946       BIT 0,(IY+25)         
  42DB  2804           JR Z,42E1             
  42DD  fdcb15f6       SET 6,(IY+21)         
L09_42E1:      ; vient de 09:42DB
  42E1  3e10           LD A,10               
  42E3  323bc3         LD (C33B),A           
  42E6  cd884a         CALL 4A88             
  42E9  fdcb0dce       SET 1,(IY+13)         ; appTextSave (appflags)
  42ED  cd803c         CALL 3C80             
  42F0  219d4d         LD HL,4D9D            
  42F3  cd184e         CALL 4E18             
  42F6  af             XOR A                 
  42F7  32d7c0         LD (C0D7),A           
  42FA  cd7251         CALL 5172             
  42FD  fe06           CP 06                 
  42FF  280f           JR Z,4310             
  4301  fe68           CP 68                 
  4303  2008           JR NZ,430D            
  4305  cdd641         CALL 41D6             
  4308  cd670f         CALL 0F67             
  430B  18bc           JR 42C9               

L09_430D:      ; vient de 09:42C7, 09:4303, 09:4332
  430D  c3130f         JP 0F13               

L09_4310:      ; vient de 09:42FF
  4310  3a3dc3         LD A,(C33D)           
  4313  fe85           CP 85                 
  4315  2808           JR Z,431F             
  4317  fe05           CP 05                 
  4319  2804           JR Z,431F             
  431B  fe15           CP 15                 
  431D  2004           JR NZ,4323            
L09_431F:      ; vient de 09:4315, 09:4319
  431F  fdcb15f6       SET 6,(IY+21)         
L09_4323:      ; vient de 09:431D
  4323  cd3541         CALL 4135             
  4326  3a48c3         LD A,(C348)           
  4329  fe1d           CP 1D                 
  432B  c2c043         JP NZ,43C0            
  432E  fdcb1576       BIT 6,(IY+21)         
  4332  20d9           JR NZ,430D            
  4334  cd670f         CALL 0F67             
L09_4337:      ; réception d'une sauvegarde complète : WARNING, menu 60h, quatre blocs écrits à leur place ; vient de 09:4A2B
  4337  cd4448         CALL 4844             
  433A  22a5c0         LD (C0A5),HL          ; _OP3+6
  433D  2a46c3         LD HL,(C346)          
  4340  229fc0         LD (C09F),HL          ; _OP3
  4343  2a49c3         LD HL,(C349)          
  4346  22a1c0         LD (C0A1),HL          ; _OP3EXPL
  4349  2a4bc3         LD HL,(C34B)          
  434C  22a3c0         LD (C0A3),HL          ; _OP3+4
  434F  ed5b4dc3       LD DE,(C34D)          
  4353  ed53a5c0       LD (C0A5),DE          ; _OP3+6
  4357  3e13           LD A,13               
  4359  323bc3         LD (C33B),A           
  435C  3e60           LD A,60               
  435E  cd504b         CALL 4B50             
  4361  21b34d         LD HL,4DB3            
  4364  cd184e         CALL 4E18             
  4367  110101         LD DE,0101            
  436A  c3264e         JP 4E26               

  436D  db C3h,13h,0Fh

L09_4370:      ; vient de 09:4BA3
  4370  21ee50         LD HL,50EE            
  4373  cd410f         CALL 0F41             
  4376  3e14           LD A,14               
  4378  323bc3         LD (C33B),A           
  437B  cdb340         CALL 40B3             
  437E  21d7c0         LD HL,C0D7            
  4381  cbce           SET 1,(HL)            
  4383  ed4b9fc0       LD BC,(C09F)          ; _OP3
  4387  af             XOR A                 
  4388  21e5c3         LD HL,C3E5            
  438B  cd3e41         CALL 413E             
  438E  ed4ba1c0       LD BC,(C0A1)          ; _OP3EXPL
  4392  3e01           LD A,01               
  4394  210040         LD HL,4000            
  4397  cd3e41         CALL 413E             
  439A  ed4ba3c0       LD BC,(C0A3)          ; _OP3+4
  439E  78             LD A,B                
  439F  b1             OR C                  
  43A0  2808           JR Z,43AA             
  43A2  21ff3f         LD HL,3FFF            
  43A5  3e02           LD A,02               
  43A7  cd3e41         CALL 413E             
L09_43AA:      ; vient de 09:43A0
  43AA  3e02           LD A,02               
  43AC  21ffbf         LD HL,BFFF            
  43AF  ed4ba5c0       LD BC,(C0A5)          ; _OP3+6
  43B3  b7             OR A                  
  43B4  ed42           SBC HL,BC             
  43B6  23             INC HL                
  43B7  cd3e41         CALL 413E             
  43BA  cdde3b         CALL 3BDE             
  43BD  c3d946         JP 46D9               

L09_43C0:      ; vient de 09:432B, 09:4573
  43C0  cd670f         CALL 0F67             
  43C3  fdcb12d6       SET 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
  43C7  3e11           LD A,11               
  43C9  213bc3         LD HL,C33B            
  43CC  be             CP (HL)               
  43CD  2811           JR Z,43E0             
  43CF  77             LD (HL),A             
  43D0  2101ff         LD HL,FF01            
  43D3  22efc1         LD (C1EF),HL          
  43D6  cd803c         CALL 3C80             
  43D9  cdbc3c         CALL 3CBC             
  43DC  af             XOR A                 
  43DD  32d7c0         LD (C0D7),A           
L09_43E0:      ; fonction 16h de la page 09h ; trie l'en-tête reçu selon le type : variable (4425h), réglages de fenêtre 17h à 1Ah, mémoire de zoom 1Bh (43FDh), au-delà erreur de liaison ; vient de 09:43CD, 09:4A2E, 09:524C
  43E0  2148c3         LD HL,C348            
  43E3  e7             RST 20                
  43E4  cdd10f         CALL 0FD1             
  43E7  fe17           CP 17                 
  43E9  383a           JR C,4425             
  43EB  fe1b           CP 1B                 
  43ED  280e           JR Z,43FD             
  43EF  d2110f         JP NC,0F11            
  43F2  cd7f51         CALL 517F             
  43F5  47             LD B,A                
  43F6  fd7e02         LD A,(IY+2)           
  43F9  a0             AND B                 
  43FA  c4c500         CALL NZ,00C5          
L09_43FD:      ; vient de 09:43ED
  43FD  cdd10f         CALL 0FD1             
  4400  cd4e51         CALL 514E             
  4403  cbfe           SET 7,(HL)            
  4405  d617           SUB 17                
  4407  cd0f4f         CALL 4F0F             
  440A  22a7c0         LD (C0A7),HL          ; _OP3+8
  440D  e5             PUSH HL               
  440E  21ca50         LD HL,50CA            
  4411  cd410f         CALL 0F41             
  4414  cd7e10         CALL 107E             ; _OP1TOOP4
  4417  ed4b46c3       LD BC,(C346)          
  441B  c5             PUSH BC               
  441C  0600           LD B,00               
  441E  ed5ba7c0       LD DE,(C0A7)          ; _OP3+8
  4422  c31b45         JP 451B               

L09_4425:      ; réception : nom déjà pris, DUPLICATE NAME et menu 61h (écrasé sans question en liaison silencieuse) ; vient de 09:43E9
  4425  32a7c0         LD (C0A7),A           ; _OP3+8
  4428  d7             RST 10                
  4429  3871           JR C,449C             
  442B  3aa7c0         LD A,(C0A7)           ; _OP3+8
  442E  3289c0         LD (C089),A           ; _OP1
  4431  2a46c3         LD HL,(C346)          
  4434  229fc0         LD (C09F),HL          ; _OP3
  4437  cd4f22         CALL 224F             
  443A  cd7e10         CALL 107E             ; _OP1TOOP4
  443D  3a3bc3         LD A,(C33B)           
  4440  fe15           CP 15                 
  4442  2815           JR Z,4459             
  4444  cd4448         CALL 4844             
  4447  0602           LD B,02               
  4449  3e27           LD A,27               
  444B  1661           LD D,61               
  444D  cd9e50         CALL 509E             
  4450  010f00         LD BC,000F            
  4453  21f54d         LD HL,4DF5            
  4456  c3f244         JP 44F2               

L09_4459:      ; fonction 17h de la page 09h ; réception : remplace une variable existante (l'ancienne est supprimée) ; vient de 09:4442, 09:4CA2
  4459  cd5423         CALL 2354             
  445C  d7             RST 10                
  445D  eb             EX DE,HL              
  445E  cd0021         CALL 2100             
  4461  2a9fc0         LD HL,(C09F)          ; _OP3
  4464  2246c3         LD (C346),HL          
  4467  ed52           SBC HL,DE             
  4469  380c           JR C,4477             
  446B  280a           JR Z,4477             
  446D  cda51d         CALL 1DA5             
  4470  3005           JR NC,4477            
  4472  cdf321         CALL 21F3             
  4475  185c           JR 44D3               

L09_4477:      ; vient de 09:4469, 09:446B, 09:4470
  4477  cddf16         CALL 16DF             
  447A  2009           JR NZ,4485            
  447C  cd8710         CALL 1087             ; _OP2TOOP4
  447F  cd9f19         CALL 199F             
  4482  cd9010         CALL 1090             ; _OP4TOOP2
L09_4485:      ; vient de 09:447A
  4485  cd1e11         CALL 111E             ; _OP2TOOP1
  4488  cdec16         CALL 16EC             
  448B  cd0520         CALL 2005             ; _delvar
  448E  cdd10f         CALL 0FD1             
  4491  fe12           CP 12                 
  4493  ccfe57         CALL Z,57FE           
  4496  cddb21         CALL 21DB             
  4499  af             XOR A                 
  449A  1803           JR 449F               

L09_449C:      ; fonction 18h de la page 09h : réception : place, puis création ; une équation xt ou yt absente fait d'abord créer sa compagne vide ; vient de 09:4429, 09:4CF7
  449C  cd0e1b         CALL 1B0E             
L09_449F:      ; vient de 09:449A
  449F  2a46c3         LD HL,(C346)          
  44A2  302a           JR NC,44CE            
  44A4  3a8cc0         LD A,(C08C)           ; _OP1M
  44A7  fe74           CP 74                 
  44A9  2023           JR NZ,44CE            
  44AB  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  44AE  c608           ADD A,08              
  44B0  5f             LD E,A                
  44B1  1600           LD D,00               
  44B3  19             ADD HL,DE             
  44B4  cd571e         CALL 1E57             
  44B7  381a           JR C,44D3             
  44B9  cdee51         CALL 51EE             
  44BC  210000         LD HL,0000            
  44BF  cd791f         CALL 1F79             ; _CREATEEQU
  44C2  cddf10         CALL 10DF             ; _OP4TOOP1
  44C5  cdee51         CALL 51EE             
  44C8  ed4b46c3       LD BC,(C346)          
  44CC  182d           JR 44FB               

L09_44CE:      ; vient de 09:44A2, 09:44A9
  44CE  cd571e         CALL 1E57             
  44D1  3028           JR NC,44FB            
L09_44D3:      ; réception : MEMORY FULL et menu 63h ; refus 36h de raison 03h en liaison silencieuse ; vient de 09:4475, 09:44B7
  44D3  cd4448         CALL 4844             
  44D6  cd7e10         CALL 107E             ; _OP1TOOP4
  44D9  3a3bc3         LD A,(C33B)           
  44DC  fe15           CP 15                 
  44DE  3e03           LD A,03               
  44E0  cc1e40         CALL Z,401E           
  44E3  3e25           LD A,25               
  44E5  0603           LD B,03               
  44E7  1663           LD D,63               
  44E9  cd9e50         CALL 509E             
  44EC  010c00         LD BC,000C            
  44EF  21d64d         LD HL,4DD6            
L09_44F2:      ; vient de 09:4456
  44F2  cd2c4e         CALL 4E2C             
  44F5  cd923c         CALL 3C92             
  44F8  c3954f         JP 4F95               

L09_44FB:      ; réception : crée la variable, envoie l'accord 09h, reçoit les données ; vient de 09:44CC, 09:44D1
  44FB  ed43a7c0       LD (C0A7),BC          ; _OP3+8
  44FF  c5             PUSH BC               
  4500  21ca50         LD HL,50CA            
  4503  cd410f         CALL 0F41             
  4506  fdcb12d6       SET 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
  450A  ed4ba7c0       LD BC,(C0A7)          ; _OP3+8
  450E  c5             PUSH BC               
  450F  cd831e         CALL 1E83             
  4512  3a3bc3         LD A,(C33B)           
  4515  fe15           CP 15                 
  4517  2802           JR Z,451B             
  4519  cbfe           SET 7,(HL)            
L09_451B:      ; vient de 09:4422, 09:4517
  451B  c5             PUSH BC               
  451C  d5             PUSH DE               
  451D  cddf10         CALL 10DF             ; _OP4TOOP1
  4520  cd7f4f         CALL 4F7F             
  4523  21d7c0         LD HL,C0D7            
  4526  cbce           SET 1,(HL)            
  4528  cdb340         CALL 40B3             
  452B  e1             POP HL                
  452C  f1             POP AF                
  452D  c1             POP BC                
  452E  cd3e41         CALL 413E             
  4531  cd884f         CALL 4F88             
  4534  cd0e1b         CALL 1B0E             
  4537  3010           JR NC,4549            
  4539  d7             RST 10                
  453A  368a           LD (HL),8A            
  453C  2283d2         LD (D283),HL          
  453F  f5             PUSH AF               
  4540  78             LD A,B                
  4541  eb             EX DE,HL              
  4542  cd1c37         CALL 371C             
  4545  e1             POP HL                
  4546  cd6c32         CALL 326C             
L09_4549:      ; vient de 09:4537
  4549  21d7c0         LD HL,C0D7            
  454C  cb8e           RES 1,(HL)            
  454E  3a3bc3         LD A,(C33B)           
  4551  fe15           CP 15                 
  4553  c4d24e         CALL NZ,4ED2          
  4556  cd670f         CALL 0F67             
  4559  c1             POP BC                
  455A  3a3bc3         LD A,(C33B)           
  455D  fe15           CP 15                 
  455F  c8             RET Z                 
L09_4560:      ; vient de 09:4BCB
  4560  21ee50         LD HL,50EE            
  4563  cd410f         CALL 0F41             
  4566  cd7251         CALL 5172             
  4569  fe06           CP 06                 
  456B  2009           JR NZ,4576            
  456D  cd3541         CALL 4135             
  4570  3a48c3         LD A,(C348)           
  4573  c3c043         JP 43C0               

L09_4576:      ; vient de 09:456B
  4576  fe92           CP 92                 
  4578  c20246         JP NZ,4602            
  457B  cdd641         CALL 41D6             
  457E  cd670f         CALL 0F67             
L09_4581:      ; vient de 09:4BF5
  4581  fdcb15b6       RES 6,(IY+21)         
  4585  fdcb1946       BIT 0,(IY+25)         
  4589  2804           JR Z,458F             
  458B  fdcb15f6       SET 6,(IY+21)         
L09_458F:      ; vient de 09:4589
  458F  cd4448         CALL 4844             
  4592  3ad7c0         LD A,(C0D7)           
  4595  cb67           BIT 4,A               
  4597  cae047         JP Z,47E0             
  459A  cb6f           BIT 5,A               
  459C  caff47         JP Z,47FF             
  459F  fdcb12d6       SET 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
  45A3  af             XOR A                 
  45A4  32d7c0         LD (C0D7),A           
  45A7  cd884f         CALL 4F88             
  45AA  cdd10f         CALL 0FD1             
  45AD  fe17           CP 17                 
  45AF  3a0fc0         LD A,(C00F)           ; _curRow
  45B2  47             LD B,A                
  45B3  3006           JR NC,45BB            
  45B5  3eff           LD A,FF               
  45B7  328bc0         LD (C08B),A           ; _OP1EXPL
  45BA  04             INC B                 
L09_45BB:      ; vient de 09:45B3, 09:45CF
  45BB  c5             PUSH BC               
L09_45BC:      ; vient de 09:45C9
  45BC  cd0d5d         CALL 5D0D             
  45BF  3006           JR NC,45C7            
  45C1  c1             POP BC                
  45C2  cd884f         CALL 4F88             
  45C5  180a           JR 45D1               

L09_45C7:      ; vient de 09:45BF
  45C7  cb7e           BIT 7,(HL)            
  45C9  28f1           JR Z,45BC             
  45CB  cd9e4f         CALL 4F9E             
  45CE  c1             POP BC                
  45CF  10ea           DJNZ 45BB             
L09_45D1:      ; vient de 09:45C5
  45D1  cdee3d         CALL 3DEE             ; _clrScrn
  45D4  cdbc3c         CALL 3CBC             
  45D7  1803           JR 45DC               

L09_45D9:      ; vient de 09:45EF
  45D9  cd923c         CALL 3C92             
L09_45DC:      ; vient de 09:45D7
  45DC  cd9e4f         CALL 4F9E             
  45DF  cddf4e         CALL 4EDF             
  45E2  cd884f         CALL 4F88             
L09_45E5:      ; vient de 09:45ED
  45E5  cdd05c         CALL 5CD0             
  45E8  daff47         JP C,47FF             
  45EB  cb7e           BIT 7,(HL)            
  45ED  28f6           JR Z,45E5             
  45EF  18e8           JR 45D9               

L09_45F1:      ; vient de 09:4C01, 09:4D02
  45F1  3e5f           LD A,5F               
  45F3  cd504b         CALL 4B50             
  45F6  110001         LD DE,0100            
  45F9  cd264e         CALL 4E26             
  45FC  3e05           LD A,05               
  45FE  323bc3         LD (C33B),A           
  4601  c9             RET                   

L09_4602:      ; vient de 09:4578, 09:465D, 09:4672
  4602  c3130f         JP 0F13               

L09_4605:      ; envoi d'une sauvegarde complète : en-tête de 9 octets (type 1Dh), quatre blocs de mémoire ; vient de 09:4718
  4605  21ee50         LD HL,50EE            
  4608  cd410f         CALL 0F41             
  460B  fdcb12d6       SET 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
  460F  3e1d           LD A,1D               
  4611  3248c3         LD (C348),A           
  4614  218c36         LD HL,368C            
  4617  2246c3         LD (C346),HL          
  461A  110040         LD DE,4000            
  461D  0601           LD B,01               
  461F  cd0819         CALL 1908             
  4622  b7             OR A                  
  4623  ed52           SBC HL,DE             
  4625  98             SBC A,B               
  4626  b7             OR A                  
  4627  110000         LD DE,0000            
  462A  2805           JR Z,4631             
  462C  eb             EX DE,HL              
  462D  13             INC DE                
  462E  21ffff         LD HL,FFFF            
L09_4631:      ; vient de 09:462A
  4631  2249c3         LD (C349),HL          
  4634  ed534bc3       LD (C34B),DE          
  4638  229fc0         LD (C09F),HL          ; _OP3
  463B  ed53a1c0       LD (C0A1),DE          ; _OP3EXPL
  463F  21ffbf         LD HL,BFFF            
  4642  ed5b9bd2       LD DE,(D29B)          
  4646  ed52           SBC HL,DE             
  4648  224dc3         LD (C34D),HL          
  464B  22a3c0         LD (C0A3),HL          ; _OP3+4
  464E  210900         LD HL,0009            
  4651  cd1440         CALL 4014             
  4654  cd7251         CALL 5172             
  4657  fe09           CP 09                 
  4659  2844           JR Z,469F             
  465B  fe36           CP 36                 
  465D  20a3           JR NZ,4602            
  465F  cd5e41         CALL 415E             
  4662  cd670f         CALL 0F67             
  4665  cd4448         CALL 4844             
  4668  3a45c3         LD A,(C345)           
  466B  fe01           CP 01                 
  466D  ca164b         JP Z,4B16             
  4670  fe03           CP 03                 
  4672  208e           JR NZ,4602            
  4674  3e28           LD A,28               
  4676  0604           LD B,04               
L09_4678:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh)
  4678  1662           LD D,62               
  467A  cd9e50         CALL 509E             
  467D  010c00         LD BC,000C            
  4680  21d64d         LD HL,4DD6            
  4683  cd2c4e         CALL 4E2C             
  4686  110300         LD DE,0003            
  4689  21044e         LD HL,4E04            
  468C  011500         LD BC,0015            
  468F  cd2c4e         CALL 4E2C             
  4692  210307         LD HL,0703            
  4695  220fc0         LD (C00F),HL          ; _curRow
  4698  2a46c3         LD HL,(C346)          
  469B  cd0a3d         CALL 3D0A             
  469E  c9             RET                   

L09_469F:      ; vient de 09:4659
  469F  cdd641         CALL 41D6             
  46A2  3e02           LD A,02               
  46A4  32d7c0         LD (C0D7),A           
  46A7  21e5c3         LD HL,C3E5            
  46AA  118c36         LD DE,368C            
  46AD  cd3440         CALL 4034             
  46B0  0601           LD B,01               
  46B2  210040         LD HL,4000            
  46B5  ed5b9fc0       LD DE,(C09F)          ; _OP3
  46B9  cd3640         CALL 4036             
  46BC  ed5ba1c0       LD DE,(C0A1)          ; _OP3EXPL
  46C0  7b             LD A,E                
  46C1  b2             OR D                  
  46C2  2808           JR Z,46CC             
  46C4  0602           LD B,02               
  46C6  21ff3f         LD HL,3FFF            
  46C9  cd3640         CALL 4036             
L09_46CC:      ; vient de 09:46C2
  46CC  2a9bd2         LD HL,(D29B)          
  46CF  23             INC HL                
  46D0  0602           LD B,02               
  46D2  ed5ba3c0       LD DE,(C0A3)          ; _OP3+4
  46D6  cd3640         CALL 4036             
L09_46D9:      ; vient de 09:43BD
  46D9  cd670f         CALL 0F67             
  46DC  cd4448         CALL 4844             
  46DF  cd164b         CALL 4B16             
  46E2  21bb4d         LD HL,4DBB            
  46E5  e7             RST 20                
  46E6  21ab4d         LD HL,4DAB            
  46E9  118fc0         LD DE,C08F            ; adresse de _OP1+6
  46EC  cd2611         CALL 1126             ; _MOV10B
  46EF  cd194e         CALL 4E19             
L09_46F2:      ; fonction 19h de la page 09h : écrit Done une ligne plus bas, à partir de la colonne 17 (07:4889h), puis remonte le curseur de deux lignes ; vient de 09:47F0, 09:4810
  46F2  cd923c         CALL 3C92             
  46F5  cd322a         CALL 2A32             
  46F8  cd8c3c         CALL 3C8C             
  46FB  cd8c3c         CALL 3C8C             
  46FE  c9             RET                   

L09_46FF:      ; vient de 09:4B94
  46FF  fdcb15b6       RES 6,(IY+21)         
  4703  fdcb1946       BIT 0,(IY+25)         
  4707  2804           JR Z,470D             
  4709  fdcb15f6       SET 6,(IY+21)         
L09_470D:      ; vient de 09:4707
  470D  2101ff         LD HL,FF01            
  4710  22efc1         LD (C1EF),HL          
  4713  3a3bc3         LD A,(C33B)           
  4716  fe05           CP 05                 
  4718  ca0546         JP Z,4605             
  471B  3e08           LD A,08               
  471D  323bc3         LD (C33B),A           
  4720  3e5c           LD A,5C               
  4722  cd504b         CALL 4B50             
  4725  cdbc3c         CALL 3CBC             
  4728  af             XOR A                 
  4729  32d7c0         LD (C0D7),A           
  472C  3e12           LD A,12               
  472E  3289c0         LD (C089),A           ; _OP1
  4731  210100         LD HL,0001            
  4734  228ac0         LD (C08A),HL          ; _OP1EXPM
L09_4737:      ; XMIT : passe en revue les variables (fonction 1Ah) et envoie celles que SELCT a marquées (bit 7) ; vient de 09:473F, 09:47D3
  4737  cdd05c         CALL 5CD0             
  473A  dad647         JP C,47D6             
  473D  cb7e           BIT 7,(HL)            
  473F  28f6           JR Z,4737             
  4741  22a7c0         LD (C0A7),HL          ; _OP3+8
  4744  21e350         LD HL,50E3            
  4747  cd410f         CALL 0F41             
  474A  fdcb12d6       SET 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
  474E  2aa7c0         LD HL,(C0A7)          ; _OP3+8
  4751  e5             PUSH HL               
  4752  cd9e4f         CALL 4F9E             
  4755  cdd24e         CALL 4ED2             
  4758  e1             POP HL                
  4759  cdd10f         CALL 0FD1             
  475C  d617           SUB 17                
  475E  3805           JR C,4765             
  4760  cd0f4f         CALL 4F0F             
  4763  180b           JR 4770               

L09_4765:      ; vient de 09:475E
  4765  cd2522         CALL 2225             ; _RAM_PAGE_7
  4768  2b             DEC HL                
  4769  5e             LD E,(HL)             
  476A  2b             DEC HL                
  476B  56             LD D,(HL)             
  476C  2b             DEC HL                
  476D  46             LD B,(HL)             
  476E  2b             DEC HL                
  476F  eb             EX DE,HL              
L09_4770:      ; vient de 09:4763
  4770  c5             PUSH BC               
  4771  e5             PUSH HL               
  4772  cdd10f         CALL 0FD1             
  4775  cd0021         CALL 2100             
  4778  d5             PUSH DE               
  4779  ed5346c3       LD (C346),DE          
  477D  1148c3         LD DE,C348            
  4780  cd9a11         CALL 119A             ; _MOVFROP1
  4783  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  4786  c604           ADD A,04              
  4788  2600           LD H,00               
  478A  6f             LD L,A                
  478B  cd1440         CALL 4014             
  478E  cd7251         CALL 5172             
  4791  fe09           CP 09                 
  4793  2831           JR Z,47C6             
  4795  fe36           CP 36                 
  4797  202a           JR NZ,47C3            
  4799  cd5e41         CALL 415E             
  479C  f1             POP AF                
  479D  f1             POP AF                
  479E  f1             POP AF                
  479F  3a45c3         LD A,(C345)           
  47A2  fe01           CP 01                 
  47A4  2019           JR NZ,47BF            
  47A6  cd670f         CALL 0F67             
  47A9  cd4448         CALL 4844             
L09_47AC:      ; vient de 09:47B4
  47AC  cdd05c         CALL 5CD0             
  47AF  dab647         JP C,47B6             
  47B2  cbbe           RES 7,(HL)            
  47B4  18f6           JR 47AC               

L09_47B6:      ; vient de 09:47AF
  47B6  3ad7c0         LD A,(C0D7)           
  47B9  e610           AND 10                
  47BB  2042           JR NZ,47FF            
  47BD  1821           JR 47E0               

L09_47BF:      ; vient de 09:47A4
  47BF  fe02           CP 02                 
  47C1  280d           JR Z,47D0             
L09_47C3:      ; vient de 09:4797, 09:4831, 09:4835, 09:483C
  47C3  c3130f         JP 0F13               

L09_47C6:      ; vient de 09:4793
  47C6  cdd641         CALL 41D6             
  47C9  d1             POP DE                
  47CA  e1             POP HL                
  47CB  c1             POP BC                
  47CC  cd3640         CALL 4036             
  47CF  fb             EI                    
L09_47D0:      ; vient de 09:47C1
  47D0  cd670f         CALL 0F67             
  47D3  c33747         JP 4737               

L09_47D6:      ; vient de 09:473A
  47D6  cd4448         CALL 4844             
  47D9  3ad7c0         LD A,(C0D7)           
  47DC  e610           AND 10                
  47DE  2013           JR NZ,47F3            
L09_47E0:      ; vient de 09:4597, 09:47BD
  47E0  af             XOR A                 
  47E1  32d7c0         LD (C0D7),A           
  47E4  cd574d         CALL 4D57             
  47E7  3e5c           LD A,5C               
  47E9  cd5c4b         CALL 4B5C             
  47EC  fdcb1986       RES 0,(IY+25)         
  47F0  c3f246         JP 46F2               

L09_47F3:      ; vient de 09:47DE
  47F3  21ee50         LD HL,50EE            
  47F6  cd410f         CALL 0F41             
  47F9  cdaf40         CALL 40AF             
  47FC  cd670f         CALL 0F67             
L09_47FF:      ; vient de 09:459C, 09:45E8, 09:47BB
  47FF  cd4448         CALL 4844             
  4802  3e02           LD A,02               
  4804  323bc3         LD (C33B),A           
  4807  3e5c           LD A,5C               
  4809  cd5c4b         CALL 4B5C             
  480C  fdcb1986       RES 0,(IY+25)         
  4810  cdf246         CALL 46F2             
  4813  cd3950         CALL 5039             
  4816  c9             RET                   

L09_4817:      ; vient de 00:29F6
  4817  214448         LD HL,4844            
  481A  cd410f         CALL 0F41             
  481D  210004         LD HL,0400            
  4820  2246c3         LD (C346),HL          
  4823  3e15           LD A,15               
  4825  3248c3         LD (C348),A           
  4828  210300         LD HL,0003            
  482B  cd1440         CALL 4014             
  482E  78             LD A,B                
  482F  fe85           CP 85                 
  4831  2890           JR Z,47C3             
  4833  fe86           CP 86                 
  4835  288c           JR Z,47C3             
  4837  cd7251         CALL 5172             
  483A  fe09           CP 09                 
  483C  2085           JR NZ,47C3            
  483E  cd2b40         CALL 402B             
  4841  cd670f         CALL 0F67             
L09_4844:      ; reprise après une erreur, filet posé en 09:4817 ; 19 références
  4844  fdcb1296       RES 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
L09_4848:      ; vient de 09:4865
  4848  fb             EI                    
  4849  c9             RET                   

L09_484A:      ; reprise après une erreur, filets posés en 09:520D, 09:5282 ; vient de 09:5256
  484A  f1             POP AF                
  484B  cb57           BIT 2,A               
  484D  2804           JR Z,4853             
  484F  fdcb0cd6       SET 2,(IY+12)         ; curAble (curflags)
L09_4853:      ; vient de 09:484D
  4853  18ef           JR 4844               

L09_4855:      ; vient de 00:29FC
  4855  fdcb15b6       RES 6,(IY+21)         
  4859  2146c3         LD HL,C346            
  485C  77             LD (HL),A             
  485D  010f00         LD BC,000F            
L09_4860:      ; vient de 09:486A
  4860  db07           IN A,(07)             ; lecture port 7 : port link
  4862  e603           AND 03                
  4864  be             CP (HL)               
  4865  20e1           JR NZ,4848            
  4867  0b             DEC BC                
  4868  79             LD A,C                
  4869  b0             OR B                  
  486A  20f4           JR NZ,4860            
  486C  cd9b01         CALL 019B             
  486F  3a3cc3         LD A,(C33C)           
  4872  f5             PUSH AF               
  4873  3a3bc3         LD A,(C33B)           
  4876  f5             PUSH AF               
  4877  3ad7c0         LD A,(C0D7)           
  487A  f5             PUSH AF               
  487B  11d5d2         LD DE,D2D5            
  487E  cd9a11         CALL 119A             ; _MOVFROP1
  4881  3e07           LD A,07               
  4883  323bc3         LD (C33B),A           
  4886  fd7e0c         LD A,(IY+12)          
  4889  f5             PUSH AF               
  488A  fdcb0c96       RES 2,(IY+12)         ; curAble (curflags)
  488E  21544a         LD HL,4A54            
  4891  cd410f         CALL 0F41             
  4894  fdcb12d6       SET 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
  4898  f3             DI                    
  4899  3a46c3         LD A,(C346)           
  489C  cd4d42         CALL 424D             
  489F  f5             PUSH AF               
  48A0  fdcb2366       BIT 4,(IY+35)         
  48A4  2827           JR Z,48CD             
  48A6  3ac6d3         LD A,(D3C6)           
  48A9  21c7d3         LD HL,D3C7            
  48AC  96             SUB (HL)              
  48AD  21eed3         LD HL,D3EE            
  48B0  96             SUB (HL)              
  48B1  2116d4         LD HL,D416            
  48B4  96             SUB (HL)              
  48B5  213ed4         LD HL,D43E            
  48B8  96             SUB (HL)              
  48B9  2166d4         LD HL,D466            
  48BC  96             SUB (HL)              
  48BD  218ed4         LD HL,D48E            
  48C0  96             SUB (HL)              
  48C1  200a           JR NZ,48CD            
  48C3  f1             POP AF                
  48C4  cdc7d3         CALL D3C7             
  48C7  1805           JR 48CE               

  48C9  db FDh,CBh,23h,A6h

L09_48CD:      ; vient de 09:48A4, 09:48C1
  48CD  f1             POP AF                
L09_48CE:      ; vient de 09:48C7
  48CE  cdf841         CALL 41F8             
  48D1  fb             EI                    
  48D2  3a3ec3         LD A,(C33E)           
  48D5  fe68           CP 68                 
  48D7  2005           JR NZ,48DE            
  48D9  cdd641         CALL 41D6             
  48DC  186f           JR 494D               

L09_48DE:      ; liaison silencieuse 47h : range les 32 octets reçus en C35Ch ; vient de 09:48D7
  48DE  fe47           CP 47                 
  48E0  2018           JR NZ,48FA            
  48E2  af             XOR A                 
  48E3  215cc3         LD HL,C35C            
  48E6  cda238         CALL 38A2             
  48E9  2a3fc3         LD HL,(C33F)          
  48EC  112000         LD DE,0020            
  48EF  cd0701         CALL 0107             
  48F2  c2130f         JP NZ,0F13            
  48F5  cd6541         CALL 4165             
  48F8  1853           JR 494D               

L09_48FA:      ; liaison silencieuse 74h : renvoie les 32 octets de C35Ch dans un paquet 47h ; vient de 09:48E0
  48FA  fe74           CP 74                 
  48FC  200f           JR NZ,490D            
  48FE  3e47           LD A,47               
  4900  0600           LD B,00               
  4902  215cc3         LD HL,C35C            
  4905  112000         LD DE,0020            
  4908  cd3840         CALL 4038             
  490B  1840           JR 494D               

L09_490D:      ; vient de 09:48FC
  490D  fe6d           CP 6D                 
  490F  2005           JR NZ,4916            
  4911  cd2b40         CALL 402B             
  4914  1837           JR 494D               

L09_4916:      ; vient de 09:490F
  4916  fea2           CP A2                 
  4918  2036           JR NZ,4950            
  491A  cd3541         CALL 4135             
  491D  2148c3         LD HL,C348            
  4920  7e             LD A,(HL)             
  4921  e61f           AND 1F                
  4923  fe15           CP 15                 
  4925  ca1253         JP Z,5312             
  4928  e7             RST 20                
  4929  3e0a           LD A,0A               
  492B  323bc3         LD (C33B),A           
  492E  cdd10f         CALL 0FD1             
  4931  fe1e           CP 1E                 
  4933  2813           JR Z,4948             
  4935  fe1d           CP 1D                 
  4937  ca0f53         JP Z,530F             
  493A  d617           SUB 17                
  493C  380a           JR C,4948             
  493E  cd0f4f         CALL 4F0F             
  4941  3e06           LD A,06               
  4943  cd9c52         CALL 529C             
  4946  1805           JR 494D               

L09_4948:      ; vient de 09:4933, 09:493C
  4948  3e06           LD A,06               
  494A  cda252         CALL 52A2             
L09_494D:      ; 6 références
  494D  c3514a         JP 4A51               

L09_4950:      ; vient de 09:4918
  4950  fe87           CP 87                 
  4952  2028           JR NZ,497C            
  4954  cdd641         CALL 41D6             
  4957  3a3fc3         LD A,(C33F)           
  495A  3205c0         LD (C005),A           
  495D  3a40c3         LD A,(C340)           
  4960  b7             OR A                  
  4961  2810           JR Z,4973             
  4963  47             LD B,A                
  4964  3a05c0         LD A,(C005)           
  4967  3207c0         LD (C007),A           
  496A  78             LD A,B                
  496B  3205c0         LD (C005),A           
  496E  3a07c0         LD A,(C007)           
  4971  1803           JR 4976               

L09_4973:      ; vient de 09:4961
  4973  3207c0         LD (C007),A           
L09_4976:      ; vient de 09:4971
  4976  fdcb15fe       SET 7,(IY+21)         
  497A  18d1           JR 494D               

L09_497C:      ; liaison silencieuse B7h : envoie un élément d'une liste (numéro) ou d'une matrice (colonne, ligne) ; vient de 09:4952
  497C  feb7           CP B7                 
  497E  2077           JR NZ,49F7            
  4980  cd3541         CALL 4135             
  4983  2148c3         LD HL,C348            
  4986  e7             RST 20                
  4987  d7             RST 10                
  4988  3868           JR C,49F2             
  498A  c5             PUSH BC               
  498B  d5             PUSH DE               
  498C  eb             EX DE,HL              
  498D  78             LD A,B                
  498E  cd943d         CALL 3D94             
  4991  eb             EX DE,HL              
  4992  ed5b46c3       LD DE,(C346)          
  4996  3a89c0         LD A,(C089)           ; _OP1
  4999  e61e           AND 1E                
  499B  47             LD B,A                
  499C  3a48c3         LD A,(C348)           
  499F  e61e           AND 1E                
  49A1  b8             CP B                  
  49A2  204e           JR NZ,49F2            
  49A4  fe04           CP 04                 
  49A6  2039           JR NZ,49E1            
  49A8  ed52           SBC HL,DE             
  49AA  3846           JR C,49F2             
  49AC  eb             EX DE,HL              
  49AD  d1             POP DE                
  49AE  f1             POP AF                
  49AF  cd9c38         CALL 389C             
L09_49B2:      ; vient de 09:49F0
  49B2  110a00         LD DE,000A            
  49B5  3a89c0         LD A,(C089)           ; _OP1
  49B8  cb47           BIT 0,A               
  49BA  2803           JR Z,49BF             
  49BC  111500         LD DE,0015            
L09_49BF:      ; vient de 09:49BA
  49BF  cd0040         CALL 4000             
  49C2  cd7251         CALL 5172             
  49C5  fe09           CP 09                 
  49C7  c2130f         JP NZ,0F13            
  49CA  cdd641         CALL 41D6             
  49CD  2189c0         LD HL,C089            ; adresse de _OP1
  49D0  0600           LD B,00               
  49D2  110a00         LD DE,000A            
  49D5  cb46           BIT 0,(HL)            
  49D7  2803           JR Z,49DC             
  49D9  111500         LD DE,0015            
L09_49DC:      ; vient de 09:49D7
  49DC  cd3640         CALL 4036             
  49DF  1870           JR 4A51               

L09_49E1:      ; vient de 09:49A6
  49E1  7c             LD A,H                
  49E2  92             SUB D                 
  49E3  380d           JR C,49F2             
  49E5  7d             LD A,L                
  49E6  bb             CP E                  
  49E7  3809           JR C,49F2             
  49E9  42             LD B,D                
  49EA  4b             LD C,E                
  49EB  d1             POP DE                
  49EC  f1             POP AF                
  49ED  cdf236         CALL 36F2             
  49F0  18c0           JR 49B2               

L09_49F2:      ; vient de 09:4988, 09:49A2, 09:49AA, 09:49E3, 09:49E7
  49F2  3e01           LD A,01               
  49F4  cd1e40         CALL 401E             
L09_49F7:      ; vient de 09:497E
  49F7  fec9           CP C9                 
  49F9  2056           JR NZ,4A51            
  49FB  cd3541         CALL 4135             
  49FE  3a3dc3         LD A,(C33D)           
  4A01  fe06           CP 06                 
  4A03  2807           JR Z,4A0C             
  4A05  fe16           CP 16                 
  4A07  2803           JR Z,4A0C             
  4A09  c3160f         JP 0F16               

L09_4A0C:      ; vient de 09:4A03, 09:4A07
  4A0C  3a48c3         LD A,(C348)           
  4A0F  fe15           CP 15                 
  4A11  2832           JR Z,4A45             
  4A13  f5             PUSH AF               
  4A14  cdfa52         CALL 52FA             
  4A17  f1             POP AF                
  4A18  216e05         LD HL,056E            
  4A1B  cd410f         CALL 0F41             
  4A1E  f5             PUSH AF               
  4A1F  3e15           LD A,15               
  4A21  323bc3         LD (C33B),A           
  4A24  fdcb12d6       SET 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
  4A28  f1             POP AF                
  4A29  fe1d           CP 1D                 
  4A2B  ca3743         JP Z,4337             
  4A2E  cde043         CALL 43E0             
  4A31  cded41         CALL 41ED             
  4A34  cdf541         CALL 41F5             
  4A37  3a3ec3         LD A,(C33E)           
  4A3A  f5             PUSH AF               
  4A3B  3a3dc3         LD A,(C33D)           
  4A3E  cde441         CALL 41E4             
  4A41  47             LD B,A                
  4A42  f1             POP AF                
  4A43  fe92           CP 92                 
L09_4A45:      ; vient de 09:4A11
  4A45  c2160f         JP NZ,0F16            
  4A48  cd670f         CALL 0F67             
  4A4B  cd4448         CALL 4844             
  4A4E  c36e05         JP 056E               

L09_4A51:      ; vient de 09:494D, 09:49DF, 09:49F9
  4A51  cd670f         CALL 0F67             
L09_4A54:      ; reprise après une erreur, filet posé en 09:488E
  4A54  21d5d2         LD HL,D2D5            
  4A57  cd8d11         CALL 118D             ; _MOV10TOOP1
  4A5A  f1             POP AF                
  4A5B  cb57           BIT 2,A               
  4A5D  2804           JR Z,4A63             
  4A5F  fdcb0cd6       SET 2,(IY+12)         ; curAble (curflags)
L09_4A63:      ; vient de 09:4A5D
  4A63  f1             POP AF                
  4A64  32d7c0         LD (C0D7),A           
  4A67  f1             POP AF                
  4A68  323bc3         LD (C33B),A           
  4A6B  f1             POP AF                
  4A6C  323cc3         LD (C33C),A           
  4A6F  fdcb08de       SET 3,(IY+8)          
  4A73  c34448         JP 4844               

L09_4A76:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:4B8C
  4A76  3a3ac3         LD A,(C33A)           
  4A79  fe17           CP 17                 
  4A7B  200d           JR NZ,4A8A            
L09_4A7D:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:4A8C
  4A7D  21f3c0         LD HL,C0F3            
  4A80  0605           LD B,05               
L09_4A82:      ; vient de 09:4A85
  4A82  cbbe           RES 7,(HL)            
  4A84  23             INC HL                
  4A85  10fb           DJNZ 4A82             
  4A87  c9             RET                   

L09_4A88:      ; vient de 00:31B2, 09:42E6, 09:4B1D, 09:4D19, 09:4D8A
  4A88  3e1f           LD A,1F               
L09_4A8A:      ; vient de 09:4A7B
  4A8A  fe1f           CP 1F                 
  4A8C  cc7d4a         CALL Z,4A7D           
  4A8F  21ffbf         LD HL,BFFF            
  4A92  cd2522         CALL 2225             ; _RAM_PAGE_7
  4A95  1600           LD D,00               
L09_4A97:      ; vient de 09:4ABC
  4A97  ed4b98d2       LD BC,(D298)          
  4A9B  b7             OR A                  
  4A9C  ed42           SBC HL,BC             
  4A9E  d8             RET C                 
  4A9F  c8             RET Z                 
  4AA0  09             ADD HL,BC             
  4AA1  47             LD B,A                
  4AA2  fe1f           CP 1F                 
  4AA4  2809           JR Z,4AAF             
  4AA6  7e             LD A,(HL)             
  4AA7  e61f           AND 1F                
  4AA9  cdb02a         CALL 2AB0             
  4AAC  b8             CP B                  
  4AAD  2002           JR NZ,4AB1            
L09_4AAF:      ; vient de 09:4AA4
  4AAF  cbbe           RES 7,(HL)            
L09_4AB1:      ; vient de 09:4AAD
  4AB1  2b             DEC HL                
  4AB2  2b             DEC HL                
  4AB3  2b             DEC HL                
  4AB4  2b             DEC HL                
  4AB5  2b             DEC HL                
  4AB6  5e             LD E,(HL)             
  4AB7  1c             INC E                 
  4AB8  b7             OR A                  
  4AB9  ed52           SBC HL,DE             
  4ABB  78             LD A,B                
  4ABC  18d9           JR 4A97               

L09_4ABE:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:4B83
  4ABE  3a3ac3         LD A,(C33A)           
  4AC1  fe17           CP 17                 
  4AC3  200b           JR NZ,4AD0            
L09_4AC5:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:4AD2
  4AC5  21f3c0         LD HL,C0F3            
  4AC8  0605           LD B,05               
L09_4ACA:      ; vient de 09:4ACD
  4ACA  cbfe           SET 7,(HL)            
  4ACC  23             INC HL                
  4ACD  10fb           DJNZ 4ACA             
  4ACF  c9             RET                   

L09_4AD0:      ; vient de 09:4AC3
  4AD0  fe1f           CP 1F                 
  4AD2  ccc54a         CALL Z,4AC5           
  4AD5  21ffbf         LD HL,BFFF            
  4AD8  cd2522         CALL 2225             ; _RAM_PAGE_7
  4ADB  1600           LD D,00               
L09_4ADD:      ; vient de 09:4B04
  4ADD  ed4b98d2       LD BC,(D298)          
  4AE1  b7             OR A                  
  4AE2  ed42           SBC HL,BC             
  4AE4  3820           JR C,4B06             
  4AE6  281e           JR Z,4B06             
  4AE8  09             ADD HL,BC             
  4AE9  47             LD B,A                
  4AEA  fe1f           CP 1F                 
  4AEC  2809           JR Z,4AF7             
  4AEE  7e             LD A,(HL)             
  4AEF  e61f           AND 1F                
  4AF1  cdb02a         CALL 2AB0             
  4AF4  b8             CP B                  
  4AF5  2002           JR NZ,4AF9            
L09_4AF7:      ; vient de 09:4AEC
  4AF7  cbfe           SET 7,(HL)            
L09_4AF9:      ; vient de 09:4AF5
  4AF9  2b             DEC HL                
  4AFA  2b             DEC HL                
  4AFB  2b             DEC HL                
  4AFC  2b             DEC HL                
  4AFD  2b             DEC HL                
  4AFE  5e             LD E,(HL)             
  4AFF  1c             INC E                 
  4B00  b7             OR A                  
  4B01  ed52           SBC HL,DE             
  4B03  78             LD A,B                
  4B04  18d7           JR 4ADD               

L09_4B06:      ; vient de 09:4AE4, 09:4AE6
  4B06  cd8916         CALL 1689             
  4B09  d7             RST 10                
  4B0A  3802           JR C,4B0E             
  4B0C  cbbe           RES 7,(HL)            
L09_4B0E:      ; vient de 09:4B0A
  4B0E  cd9a3d         CALL 3D9A             
  4B11  d7             RST 10                
  4B12  d8             RET C                 
  4B13  cbbe           RES 7,(HL)            
  4B15  c9             RET                   

L09_4B16:      ; installe le contexte 09:4D5Dh : écran LINK (touche kLinkIO) ; vient de 00:3F8C, 09:466D, 09:46DF, 09:4C10, 09:4C89
  4B16  fdcb1986       RES 0,(IY+25)         
  4B1A  cd574d         CALL 4D57             
  4B1D  cd884a         CALL 4A88             
  4B20  fdcb0dce       SET 1,(IY+13)         ; appTextSave (appflags)
  4B24  fdcb0ce6       SET 4,(IY+12)         ; curLock (curflags)
  4B28  cd9750         CALL 5097             
  4B2B  af             XOR A                 
  4B2C  323dd1         LD (D13D),A           
  4B2F  215d4d         LD HL,4D5D            
  4B32  cddc07         CALL 07DC             
  4B35  3e5c           LD A,5C               
  4B37  cd504b         CALL 4B50             
  4B3A  c34448         JP 4844               

L09_4B3D:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh)
  4B3D  fea3           CP A3                 
  4B3F  201e           JR NZ,4B5F            
L09_4B41:      ; vient de 09:4B67
  4B41  3e03           LD A,03               
  4B43  323bc3         LD (C33B),A           
  4B46  3e5d           LD A,5D               
  4B48  fdcb1946       BIT 0,(IY+25)         
  4B4C  2802           JR Z,4B50             
  4B4E  3e8a           LD A,8A               
L09_4B50:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; 7 références
  4B50  f5             PUSH AF               
  4B51  cdee3d         CALL 3DEE             ; _clrScrn
L09_4B54:      ; vient de 09:4B5D
  4B54  cd963e         CALL 3E96             
  4B57  f1             POP AF                
  4B58  cd7a3c         CALL 3C7A             
  4B5B  c9             RET                   

L09_4B5C:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:47E9, 09:4809, 09:50C3
  4B5C  f5             PUSH AF               
  4B5D  18f5           JR 4B54               

L09_4B5F:      ; vient de 09:4B3F
  4B5F  fecf           CP CF                 
  4B61  2006           JR NZ,4B69            
  4B63  fdcb19c6       SET 0,(IY+25)         
  4B67  18d8           JR 4B41               

L09_4B69:      ; vient de 09:4B61
  4B69  fea0           CP A0                 
  4B6B  cac942         JP Z,42C9             
  4B6E  fea2           CP A2                 
  4B70  200d           JR NZ,4B7F            
  4B72  cd884f         CALL 4F88             
  4B75  cd4651         CALL 5146             
  4B78  7e             LD A,(HL)             
  4B79  ee80           XOR 80                
  4B7B  77             LD (HL),A             
  4B7C  c33950         JP 5039               

L09_4B7F:      ; vient de 09:4B70
  4B7F  fe8a           CP 8A                 
  4B81  2005           JR NZ,4B88            
  4B83  cdbe4a         CALL 4ABE             
  4B86  1807           JR 4B8F               

L09_4B88:      ; vient de 09:4B81
  4B88  fe89           CP 89                 
  4B8A  2006           JR NZ,4B92            
  4B8C  cd764a         CALL 4A76             
L09_4B8F:      ; vient de 09:4B86
  4B8F  c38c4c         JP 4C8C               

L09_4B92:      ; vient de 09:4B8A
  4B92  febf           CP BF                 
  4B94  caff46         JP Z,46FF             
  4B97  fe04           CP 04                 
  4B99  ca7c4e         JP Z,4E7C             
  4B9C  fe03           CP 03                 
  4B9E  ca404e         JP Z,4E40             
  4BA1  fe90           CP 90                 
  4BA3  ca7043         JP Z,4370             
  4BA6  fec1           CP C1                 
  4BA8  2007           JR NZ,4BB1            
  4BAA  3a3cc3         LD A,(C33C)           
  4BAD  b7             OR A                  
  4BAE  2860           JR Z,4C10             
  4BB0  c9             RET                   

L09_4BB1:      ; vient de 09:4BA8
  4BB1  fea4           CP A4                 
  4BB3  2019           JR NZ,4BCE            
  4BB5  cd9050         CALL 5090             
  4BB8  fe02           CP 02                 
  4BBA  ccf321         CALL Z,21F3           
  4BBD  21ee50         LD HL,50EE            
  4BC0  cd410f         CALL 0F41             
  4BC3  3e02           LD A,02               
  4BC5  cd1e40         CALL 401E             
  4BC8  cd670f         CALL 0F67             
  4BCB  c36045         JP 4560               

L09_4BCE:      ; vient de 09:4BB3
  4BCE  febe           CP BE                 
  4BD0  c29b4c         JP NZ,4C9B            
  4BD3  3a3bc3         LD A,(C33B)           
  4BD6  fe13           CP 13                 
  4BD8  2008           JR NZ,4BE2            
  4BDA  cd574d         CALL 4D57             
  4BDD  cdd051         CALL 51D0             
  4BE0  182e           JR 4C10               

L09_4BE2:      ; vient de 09:4BD8
  4BE2  cd9050         CALL 5090             
  4BE5  fe02           CP 02                 
  4BE7  2005           JR NZ,4BEE            
  4BE9  cdf321         CALL 21F3             
  4BEC  1804           JR 4BF2               

L09_4BEE:      ; vient de 09:4BE7
  4BEE  fe03           CP 03                 
  4BF0  2006           JR NZ,4BF8            
L09_4BF2:      ; vient de 09:4BEC
  4BF2  cdd051         CALL 51D0             
L09_4BF5:      ; vient de 09:4C27, 09:4C84
  4BF5  c38145         JP 4581               

L09_4BF8:      ; vient de 09:4BF0
  4BF8  fe04           CP 04                 
  4BFA  2814           JR Z,4C10             
  4BFC  3a3bc3         LD A,(C33B)           
  4BFF  fe05           CP 05                 
  4C01  caf145         JP Z,45F1             
  4C04  21d7c0         LD HL,C0D7            
  4C07  fe14           CP 14                 
  4C09  2008           JR NZ,4C13            
  4C0B  cb4e           BIT 1,(HL)            
  4C0D  c2330d         JP NZ,0D33            
L09_4C10:      ; vient de 09:4BAE, 09:4BE0, 09:4BFA
  4C10  c3164b         JP 4B16               

L09_4C13:      ; vient de 09:4C09
  4C13  fe11           CP 11                 
  4C15  c2874c         JP NZ,4C87            
  4C18  cd884f         CALL 4F88             
L09_4C1B:      ; vient de 09:4C22
  4C1B  cd0d5d         CALL 5D0D             
  4C1E  3864           JR C,4C84             
  4C20  cb7e           BIT 7,(HL)            
  4C22  28f7           JR Z,4C1B             
  4C24  cd9e4f         CALL 4F9E             
  4C27  18cc           JR 4BF5               

L09_4C29:      ; vient de 09:50E0
  4C29  cdd10f         CALL 0FD1             
  4C2C  fe17           CP 17                 
  4C2E  381a           JR C,4C4A             
  4C30  fe1b           CP 1B                 
  4C32  2004           JR NZ,4C38            
  4C34  cd902f         CALL 2F90             
  4C37  c9             RET                   

L09_4C38:      ; vient de 09:4C32
  4C38  fd4602         LD B,(IY+2)           
  4C3B  c5             PUSH BC               
  4C3C  cd7f51         CALL 517F             
  4C3F  cd9351         CALL 5193             
  4C42  cd7a33         CALL 337A             
  4C45  f1             POP AF                
  4C46  cd9351         CALL 5193             
  4C49  c9             RET                   

L09_4C4A:      ; vient de 09:4C2E
  4C4A  cd0e1b         CALL 1B0E             
  4C4D  3e01           LD A,01               
  4C4F  3005           JR NC,4C56            
  4C51  3a8cc0         LD A,(C08C)           ; _OP1M
  4C54  d674           SUB 74                
L09_4C56:      ; vient de 09:4C4F
  4C56  b7             OR A                  
  4C57  f5             PUSH AF               
  4C58  d7             RST 10                
  4C59  e5             PUSH HL               
  4C5A  eb             EX DE,HL              
  4C5B  78             LD A,B                
  4C5C  ed5b7ad2       LD DE,(D27A)          
  4C60  1b             DEC DE                
  4C61  1b             DEC DE                
  4C62  f5             PUSH AF               
  4C63  e5             PUSH HL               
  4C64  cd523d         CALL 3D52             
  4C67  d1             POP DE                
  4C68  c1             POP BC                
  4C69  e1             POP HL                
  4C6A  f1             POP AF                
  4C6B  2004           JR NZ,4C71            
  4C6D  cddf51         CALL 51DF             
  4C70  c9             RET                   

L09_4C71:      ; vient de 09:4C6B
  4C71  3e0a           LD A,0A               
  4C73  cd0920         CALL 2009             
  4C76  cddf16         CALL 16DF             
  4C79  c0             RET NZ                
  4C7A  cd1e11         CALL 111E             ; _OP2TOOP1
  4C7D  210000         LD HL,0000            
  4C80  cd181f         CALL 1F18             ; _CREATERLIST
  4C83  c9             RET                   

L09_4C84:      ; vient de 09:4C1E
  4C84  c3f54b         JP 4BF5               

L09_4C87:      ; vient de 09:4C15
  4C87  fe08           CP 08                 
  4C89  c3164b         JP 4B16               

L09_4C8C:      ; vient de 09:4B8F
  4C8C  3a3ac3         LD A,(C33A)           
  4C8F  fe1f           CP 1F                 
  4C91  2005           JR NZ,4C98            
  4C93  3e12           LD A,12               
  4C95  32eec1         LD (C1EE),A           
L09_4C98:      ; vient de 09:4C91
  4C98  c31c4d         JP 4D1C               

L09_4C9B:      ; vient de 09:4BD0
  4C9B  fe9d           CP 9D                 
  4C9D  2006           JR NZ,4CA5            
  4C9F  cd9050         CALL 5090             
  4CA2  c35944         JP 4459               

L09_4CA5:      ; vient de 09:4C9D
  4CA5  fea1           CP A1                 
  4CA7  2051           JR NZ,4CFA            
L09_4CA9:      ; vient de 09:4CB8
  4CA9  21d7c0         LD HL,C0D7            
  4CAC  cbee           SET 5,(HL)            
  4CAE  c3642b         JP 2B64               

L09_4CB1:      ; reprise après une erreur, filet posé en 09:4CCD
  4CB1  e1             POP HL                
  4CB2  229fc0         LD (C09F),HL          ; _OP3
L09_4CB5:      ; vient de 09:4CC7
  4CB5  cdb82e         CALL 2EB8             
  4CB8  18ef           JR 4CA9               

L09_4CBA:      ; vient de 00:2B46
  4CBA  fdcb0ce6       SET 4,(IY+12)         ; curLock (curflags)
  4CBE  3804           JR C,4CC4             
  4CC0  cdb82e         CALL 2EB8             
  4CC3  c9             RET                   

L09_4CC4:      ; vient de 09:4CBE
  4CC4  cd3b1c         CALL 1C3B             ; _FINDSYM
  4CC7  30ec           JR NC,4CB5            
  4CC9  2a9fc0         LD HL,(C09F)          ; _OP3
  4CCC  e5             PUSH HL               
  4CCD  21b14c         LD HL,4CB1            
  4CD0  cd410f         CALL 0F41             
  4CD3  cd4f23         CALL 234F             
  4CD6  3a94c0         LD A,(C094)           ; _OP2
  4CD9  e61f           AND 1F                
  4CDB  cda62e         CALL 2EA6             
  4CDE  cdb82e         CALL 2EB8             
  4CE1  cd670f         CALL 0F67             
  4CE4  cdc106         CALL 06C1             
  4CE7  e1             POP HL                
  4CE8  2246c3         LD (C346),HL          
  4CEB  cd9050         CALL 5090             
  4CEE  cdd621         CALL 21D6             
  4CF1  3a94c0         LD A,(C094)           ; _OP2
  4CF4  3289c0         LD (C089),A           ; _OP1
  4CF7  c39c44         JP 449C               

L09_4CFA:      ; vient de 09:4CA7
  4CFA  febe           CP BE                 
  4CFC  d0             RET NC                
  4CFD  d6af           SUB AF                
  4CFF  d8             RET C                 
  4D00  fe01           CP 01                 
  4D02  caf145         JP Z,45F1             
  4D05  4f             LD C,A                
  4D06  0600           LD B,00               
  4D08  218e4d         LD HL,4D8E            
  4D0B  09             ADD HL,BC             
  4D0C  7e             LD A,(HL)             
  4D0D  323ac3         LD (C33A),A           
  4D10  fe1f           CP 1F                 
  4D12  2002           JR NZ,4D16            
  4D14  3e12           LD A,12               
L09_4D16:      ; vient de 09:4D12
  4D16  32eec1         LD (C1EE),A           
  4D19  c4884a         CALL NZ,4A88          
L09_4D1C:      ; vient de 09:4C98
  4D1C  3a3ac3         LD A,(C33A)           
  4D1F  fe17           CP 17                 
  4D21  2005           JR NZ,4D28            
  4D23  3e16           LD A,16               
  4D25  32eec1         LD (C1EE),A           
L09_4D28:      ; vient de 09:4D21
  4D28  3e5e           LD A,5E               
  4D2A  cd504b         CALL 4B50             
  4D2D  3e04           LD A,04               
  4D2F  323bc3         LD (C33B),A           
  4D32  cd5c4f         CALL 4F5C             
  4D35  cdac4f         CALL 4FAC             
  4D38  c23250         JP NZ,5032            
  4D3B  3e5d           LD A,5D               
  4D3D  fdcb1946       BIT 0,(IY+25)         
  4D41  2802           JR Z,4D45             
  4D43  3e8a           LD A,8A               
L09_4D45:      ; vient de 09:4D41
  4D45  cd504b         CALL 4B50             
  4D48  cd574d         CALL 4D57             
  4D4B  011500         LD BC,0015            
  4D4E  21c14d         LD HL,4DC1            
  4D51  110000         LD DE,0000            
  4D54  c32c4e         JP 4E2C               

L09_4D57:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:47E4, 09:4B1A, 09:4BDA, 09:4D48
  4D57  3e01           LD A,01               
  4D59  323bc3         LD (C33B),A           
  4D5C  c9             RET                   

; descripteur de contexte : 6 routines puis 1 octet
  4D5D  dw 4B3Dh        ; L09_4B3D
  4D5F  dw 4D6Ah        ; L09_4D6A
  4D61  dw 4D6Ah        ; L09_4D6A
  4D63  dw 4D6Ah        ; L09_4D6A
  4D65  dw 4B16h        ; L09_4B16
  4D67  dw 4D8Dh        ; L09_4D8D
  4D69  db 12h

L09_4D6A:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh)
  4D6A  21d7c0         LD HL,C0D7            
  4D6D  3a3bc3         LD A,(C33B)           
  4D70  fe14           CP 14                 
  4D72  2005           JR NZ,4D79            
  4D74  cb4e           BIT 1,(HL)            
  4D76  c2330d         JP NZ,0D33            
L09_4D79:      ; vient de 09:4D72
  4D79  3a8dd2         LD A,(D28D)           
  4D7C  328bd2         LD (D28B),A           
  4D7F  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  4D83  af             XOR A                 
  4D84  323bc3         LD (C33B),A           
  4D87  cd4448         CALL 4844             
  4D8A  c3884a         JP 4A88               

L09_4D8D:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh)
  4D8D  c9             RET                   

  4D8E  db 1Fh,00h,08h,01h,0Ah,0Dh,04h,06h,11h,12h,17h,00h,00h,0Ch,02h

  4D9D  db "Waiting",0

  4DA5  db "Memory Backup",0

  4DB3  db "WARNING",0

  4DBB  db "SYSTEMNO VARS OF THIS TYPE",0

  4DD6  db "MEMORY FULL",0

  4DE2  db "TRANSMISSION ERROR",0

  4DF5  db "DUPLICATE NAME",0

  4E04  db "DELETE        BYTES",0

L09_4E18:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:42F3, 09:4364
  4E18  e7             RST 20                
L09_4E19:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:46EF
  4E19  210001         LD HL,0100            
  4E1C  220fc0         LD (C00F),HL          ; _curRow
L09_4E1F:      ; vient de 09:4E35
  4E1F  2189c0         LD HL,C089            ; adresse de _OP1
  4E22  cdd03d         CALL 3DD0             ; _puts
  4E25  c9             RET                   

L09_4E26:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:436A, 09:45F9
  4E26  21a54d         LD HL,4DA5            
  4E29  010e00         LD BC,000E            
L09_4E2C:      ; vient de 09:44F2, 09:4683, 09:468F, 09:4D54, 09:5105
  4E2C  ed530fc0       LD (C00F),DE          ; _curRow
  4E30  1189c0         LD DE,C089            ; adresse de _OP1
  4E33  edb0           LDIR                  
  4E35  18e8           JR 4E1F               

L09_4E37:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:4E40, 09:4E7C
  4E37  3a3bc3         LD A,(C33B)           
  4E3A  fe04           CP 04                 
  4E3C  c8             RET Z                 
  4E3D  fe02           CP 02                 
  4E3F  c9             RET                   

L09_4E40:      ; vient de 09:4B9E
  4E40  cd374e         CALL 4E37             
  4E43  c0             RET NZ                
  4E44  cdac4f         CALL 4FAC             
  4E47  c8             RET Z                 
  4E48  cd6e4e         CALL 4E6E             
  4E4B  200f           JR NZ,4E5C            
L09_4E4D:      ; vient de 09:4E55
  4E4D  cd0d5d         CALL 5D0D             
  4E50  da7f4f         JP C,4F7F             
  4E53  cb7e           BIT 7,(HL)            
  4E55  28f6           JR Z,4E4D             
  4E57  cd9e4f         CALL 4F9E             
  4E5A  1806           JR 4E62               

L09_4E5C:      ; vient de 09:4E4B
  4E5C  cde94f         CALL 4FE9             
  4E5F  ca7f4f         JP Z,4F7F             
L09_4E62:      ; vient de 09:4E5A
  4E62  cdaa4e         CALL 4EAA             
  4E65  cd8c3c         CALL 3C8C             
  4E68  fcdf4e         CALL M,4EDF           
  4E6B  c33950         JP 5039               

L09_4E6E:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:4E48, 09:4E84
  4E6E  cd8d4f         CALL 4F8D             
  4E71  3a3bc3         LD A,(C33B)           
  4E74  fe02           CP 02                 
  4E76  c0             RET NZ                
  4E77  cddf10         CALL 10DF             ; _OP4TOOP1
  4E7A  af             XOR A                 
  4E7B  c9             RET                   

L09_4E7C:      ; vient de 09:4B99
  4E7C  cd374e         CALL 4E37             
  4E7F  c0             RET NZ                
  4E80  cdac4f         CALL 4FAC             
  4E83  c8             RET Z                 
  4E84  cd6e4e         CALL 4E6E             
  4E87  200f           JR NZ,4E98            
L09_4E89:      ; vient de 09:4E91
  4E89  cdd05c         CALL 5CD0             
  4E8C  da7f4f         JP C,4F7F             
  4E8F  cb7e           BIT 7,(HL)            
  4E91  28f6           JR Z,4E89             
  4E93  cd9e4f         CALL 4F9E             
  4E96  1806           JR 4E9E               

L09_4E98:      ; vient de 09:4E87
  4E98  cda34f         CALL 4FA3             
  4E9B  ca7f4f         JP Z,4F7F             
L09_4E9E:      ; vient de 09:4E96
  4E9E  cdaa4e         CALL 4EAA             
  4EA1  cd923c         CALL 3C92             
  4EA4  d4df4e         CALL NC,4EDF          
  4EA7  c33950         JP 5039               

L09_4EAA:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:4E62, 09:4E9E
  4EAA  af             XOR A                 
  4EAB  3210c0         LD (C010),A           ; _curCol
  4EAE  3e20           LD A,20               
  4EB0  cdc83c         CALL 3CC8             ; _putmap
  4EB3  cddf10         CALL 10DF             ; _OP4TOOP1
L09_4EB6:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:4F6F
  4EB6  3ed0           LD A,D0               
L09_4EB8:      ; vient de 09:5047
  4EB8  f5             PUSH AF               
  4EB9  3a3bc3         LD A,(C33B)           
  4EBC  fe04           CP 04                 
  4EBE  2802           JR Z,4EC2             
L09_4EC0:      ; vient de 09:4EC7
  4EC0  f1             POP AF                
  4EC1  c9             RET                   

L09_4EC2:      ; vient de 09:4EBE
  4EC2  cd4651         CALL 5146             
  4EC5  cb7e           BIT 7,(HL)            
  4EC7  28f7           JR Z,4EC0             
  4EC9  af             XOR A                 
  4ECA  3210c0         LD (C010),A           ; _curCol
  4ECD  f1             POP AF                
  4ECE  cdc83c         CALL 3CC8             ; _putmap
  4ED1  c9             RET                   

L09_4ED2:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:4553, 09:4755
  4ED2  21d7c0         LD HL,C0D7            
  4ED5  7e             LD A,(HL)             
  4ED6  cbe6           SET 4,(HL)            
  4ED8  cb67           BIT 4,A               
  4EDA  2803           JR Z,4EDF             
  4EDC  cd923c         CALL 3C92             
L09_4EDF:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; 6 références
  4EDF  af             XOR A                 
  4EE0  3210c0         LD (C010),A           ; _curCol
  4EE3  3e20           LD A,20               
  4EE5  cdb63f         CALL 3FB6             ; _putc
  4EE8  21eec1         LD HL,C1EE            
  4EEB  7e             LD A,(HL)             
  4EEC  d617           SUB 17                
  4EEE  302d           JR NC,4F1D            
  4EF0  23             INC HL                
L09_4EF1:      ; vient de 09:4F29
  4EF1  cd943a         CALL 3A94             ; _putps
  4EF4  cdb63c         CALL 3CB6             
  4EF7  3e0c           LD A,0C               
L09_4EF9:      ; fonction 21h de la page 09h : écrit à la colonne A le nom du type rangé en C1EEh (PRGM pour 12h), colonne de droite des listes d'envoi
  4EF9  3210c0         LD (C010),A           ; _curCol
  4EFC  3aeec1         LD A,(C1EE)           
  4EFF  cdb02a         CALL 2AB0             
  4F02  cd2b4f         CALL 4F2B             
  4F05  cd9411         CALL 1194             ; _MOV10TOOP2
  4F08  2194c0         LD HL,C094            ; adresse de _OP2
  4F0B  cdd03d         CALL 3DD0             ; _puts
  4F0E  c9             RET                   

L09_4F0F:      ; vient de 09:4407, 09:4760, 09:493E
  4F0F  211d51         LD HL,511D            
L09_4F12:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:4F20
  4F12  87             ADD A,A               
L09_4F13:      ; vient de 09:4F3E
  4F13  1600           LD D,00               
  4F15  42             LD B,D                
  4F16  5f             LD E,A                
  4F17  19             ADD HL,DE             
  4F18  5e             LD E,(HL)             
  4F19  23             INC HL                
  4F1A  56             LD D,(HL)             
  4F1B  eb             EX DE,HL              
  4F1C  c9             RET                   

L09_4F1D:      ; vient de 09:4EEE
  4F1D  211351         LD HL,5113            
  4F20  cd124f         CALL 4F12             
  4F23  cd9411         CALL 1194             ; _MOV10TOOP2
  4F26  2194c0         LD HL,C094            ; adresse de _OP2
  4F29  18c6           JR 4EF1               

L09_4F2B:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:4F02
  4F2B  217f50         LD HL,507F            
  4F2E  e61f           AND 1F                
  4F30  c8             RET Z                 
  4F31  215e50         LD HL,505E            
  4F34  fe0a           CP 0A                 
  4F36  c8             RET Z                 
  4F37  3007           JR NC,4F40            
  4F39  e61e           AND 1E                
  4F3B  214a50         LD HL,504A            
  4F3E  18d3           JR 4F13               

L09_4F40:      ; vient de 09:4F37
  4F40  218450         LD HL,5084            
  4F43  fe0c           CP 0C                 
  4F45  c8             RET Z                 
  4F46  216250         LD HL,5062            
  4F49  fe0d           CP 0D                 
  4F4B  c8             RET Z                 
  4F4C  217150         LD HL,5071            
  4F4F  fe11           CP 11                 
  4F51  c8             RET Z                 
  4F52  217550         LD HL,5075            
  4F55  fe12           CP 12                 
  4F57  c8             RET Z                 
  4F58  217a50         LD HL,507A            
  4F5B  c9             RET                   

L09_4F5C:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:4D32
  4F5C  210140         LD HL,4001            
  4F5F  22efc1         LD (C1EF),HL          
  4F62  cdbc3c         CALL 3CBC             
  4F65  cda34f         CALL 4FA3             
  4F68  c8             RET Z                 
  4F69  cd8d4f         CALL 4F8D             
L09_4F6C:      ; vient de 09:4F7D
  4F6C  cddf4e         CALL 4EDF             
  4F6F  cdb64e         CALL 4EB6             
  4F72  cd9e3c         CALL 3C9E             ; _newline
  4F75  cda43c         CALL 3CA4             
  4F78  3005           JR NC,4F7F            
  4F7A  cda34f         CALL 4FA3             
  4F7D  20ed           JR NZ,4F6C            
L09_4F7F:      ; copie 10 octets de OP4 vers C1EEh ; 7 références
  4F7F  21aac0         LD HL,C0AA            ; adresse de _OP4
L09_4F82:      ; vient de 09:4FA1
  4F82  11eec1         LD DE,C1EE            
L09_4F85:      ; vient de 09:4F93
  4F85  c32611         JP 1126               ; _MOV10B

L09_4F88:      ; copie 10 octets de C1EEh vers OP1 ; 11 références
  4F88  1189c0         LD DE,C089            ; adresse de _OP1
  4F8B  1803           JR 4F90               

L09_4F8D:      ; copie 10 octets de C1EEh vers OP4 ; vient de 09:4E6E, 09:4F69, 09:510D
  4F8D  11aac0         LD DE,C0AA            ; adresse de _OP4
L09_4F90:      ; vient de 09:4F8B
  4F90  21eec1         LD HL,C1EE            
  4F93  18f0           JR 4F85               

L09_4F95:      ; vient de 09:44F8, 09:5110
  4F95  cd884f         CALL 4F88             
  4F98  cd7f4f         CALL 4F7F             
  4F9B  cddf4e         CALL 4EDF             
L09_4F9E:      ; copie 10 octets de OP1 vers C1EEh ; 8 références
  4F9E  2189c0         LD HL,C089            ; adresse de _OP1
  4FA1  18df           JR 4F82               

L09_4FA3:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:4E98, 09:4F65, 09:4F7A
  4FA3  cd884f         CALL 4F88             
  4FA6  cdb14f         CALL 4FB1             
  4FA9  cd9e4f         CALL 4F9E             
L09_4FAC:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:4D35, 09:4E44, 09:4E80, 09:5032
  4FAC  3af0c1         LD A,(C1F0)           
  4FAF  3c             INC A                 
  4FB0  c9             RET                   

L09_4FB1:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:4FA6
  4FB1  3a3ac3         LD A,(C33A)           
  4FB4  fe1f           CP 1F                 
  4FB6  200b           JR NZ,4FC3            
L09_4FB8:      ; vient de 09:4FC1
  4FB8  cdd05c         CALL 5CD0             
  4FBB  3822           JR C,4FDF             
  4FBD  cd5651         CALL 5156             
  4FC0  c0             RET NZ                
  4FC1  18f5           JR 4FB8               

L09_4FC3:      ; vient de 09:4FB6
  4FC3  fe17           CP 17                 
  4FC5  200a           JR NZ,4FD1            
  4FC7  cdd10f         CALL 0FD1             
  4FCA  fe1b           CP 1B                 
  4FCC  2811           JR Z,4FDF             
  4FCE  3c             INC A                 
  4FCF  1845           JR 5016               

L09_4FD1:      ; vient de 09:4FC5, 09:4FDD
  4FD1  af             XOR A                 
  4FD2  fe01           CP 01                 
  4FD4  cdc63b         CALL 3BC6             
  4FD7  3806           JR C,4FDF             
  4FD9  cd5651         CALL 5156             
  4FDC  c0             RET NZ                
  4FDD  18f2           JR 4FD1               

L09_4FDF:      ; vient de 09:4FBB, 09:4FCC, 09:4FD7
  4FDF  cd884f         CALL 4F88             
  4FE2  2101ff         LD HL,FF01            
  4FE5  228ac0         LD (C08A),HL          ; _OP1EXPM
  4FE8  c9             RET                   

L09_4FE9:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:4E5C
  4FE9  cd884f         CALL 4F88             
  4FEC  cdf84f         CALL 4FF8             
  4FEF  cd9e4f         CALL 4F9E             
  4FF2  3af0c1         LD A,(C1F0)           
  4FF5  fe40           CP 40                 
  4FF7  c9             RET                   

L09_4FF8:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:4FEC
  4FF8  3a3ac3         LD A,(C33A)           
  4FFB  fe1f           CP 1F                 
  4FFD  200b           JR NZ,500A            
L09_4FFF:      ; vient de 09:5008
  4FFF  cd0d5d         CALL 5D0D             
  5002  382a           JR C,502E             
  5004  cd5651         CALL 5156             
  5007  c0             RET NZ                
  5008  18f5           JR 4FFF               

L09_500A:      ; vient de 09:4FFD
  500A  fe17           CP 17                 
  500C  2012           JR NZ,5020            
  500E  cdd10f         CALL 0FD1             
  5011  fe17           CP 17                 
  5013  2819           JR Z,502E             
  5015  3d             DEC A                 
L09_5016:      ; vient de 09:4FCF
  5016  3289c0         LD (C089),A           ; _OP1
  5019  210100         LD HL,0001            
  501C  228ac0         LD (C08A),HL          ; _OP1EXPM
  501F  c9             RET                   

L09_5020:      ; vient de 09:500C, 09:502C
  5020  af             XOR A                 
  5021  fe01           CP 01                 
  5023  cdf02c         CALL 2CF0             
  5026  3806           JR C,502E             
  5028  cd5651         CALL 5156             
  502B  c0             RET NZ                
  502C  18f2           JR 5020               

L09_502E:      ; vient de 09:5002, 09:5013, 09:5026
  502E  cdaa16         CALL 16AA             
  5031  c9             RET                   

L09_5032:      ; vient de 09:4D38
  5032  cdac4f         CALL 4FAC             
  5035  c8             RET Z                 
  5036  cdbc3c         CALL 3CBC             
L09_5039:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:4813, 09:4B7C, 09:4E6B, 09:4EA7
  5039  af             XOR A                 
  503A  3210c0         LD (C010),A           ; _curCol
  503D  3e05           LD A,05               
  503F  cdc83c         CALL 3CC8             ; _putmap
  5042  cd884f         CALL 4F88             
  5045  3ed7           LD A,D7               
  5047  c3b84e         JP 4EB8               

  504A  db 59h,50h,8Ah

  504D  db "PfPkPTPCONS",0

  5059  db "CPLX",0

  505E  db 45h,51h,55h,00h,47h,44h,42h,00h

  5066  db "LIST",0

  506B  db "MATRX",0

  5071  db 50h,49h,43h,00h

  5075  db "PRGM",0

  507A  db "WIND",0

  507F  db "REAL",0

  5084  db "STRNG",0

  508A  db "VECTR",0

L09_5090:      ; vient de 09:4BB5, 09:4BE2, 09:4C9F, 09:4CEB
  5090  cd063b         CALL 3B06             
  5093  fdcb0dce       SET 1,(IY+13)         ; appTextSave (appflags)
L09_5097:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:4B28
  5097  213cc3         LD HL,C33C            
  509A  7e             LD A,(HL)             
  509B  3600           LD (HL),00            
  509D  c9             RET                   

L09_509E:      ; vient de 09:444D, 09:44E9, 09:467A, 09:50FC
  509E  3281c3         LD (C381),A           
  50A1  3a3bc3         LD A,(C33B)           
  50A4  fe15           CP 15                 
  50A6  ca160f         JP Z,0F16             
  50A9  fe0a           CP 0A                 
  50AB  ca4448         JP Z,4844             
  50AE  fe0b           CP 0B                 
  50B0  ca4448         JP Z,4844             
  50B3  78             LD A,B                
  50B4  323cc3         LD (C33C),A           
  50B7  d5             PUSH DE               
  50B8  fdcb0d8e       RES 1,(IY+13)         ; appTextSave (appflags)
  50BC  cdfa3a         CALL 3AFA             
  50BF  cdbe64         CALL 64BE             
  50C2  f1             POP AF                
  50C3  cd5c4b         CALL 4B5C             
  50C6  110100         LD DE,0001            
  50C9  c9             RET                   

L09_50CA:      ; reprise après une erreur, filets posés en 09:440E, 09:4500
  50CA  e1             POP HL                
  50CB  227ad2         LD (D27A),HL          
  50CE  3a3bc3         LD A,(C33B)           
  50D1  fe15           CP 15                 
  50D3  2804           JR Z,50D9             
  50D5  fe11           CP 11                 
  50D7  200a           JR NZ,50E3            
L09_50D9:      ; vient de 09:50D3
  50D9  21d7c0         LD HL,C0D7            
  50DC  cb4e           BIT 1,(HL)            
  50DE  2803           JR Z,50E3             
  50E0  cd294c         CALL 4C29             
L09_50E3:      ; reprise après une erreur, filet posé en 09:4744 ; vient de 09:50D7, 09:50DE
  50E3  3a3bc3         LD A,(C33B)           
  50E6  fe15           CP 15                 
  50E8  ca160f         JP Z,0F16             
  50EB  37             SCF                   
  50EC  1801           JR 50EF               

L09_50EE:      ; reprise après une erreur, filets posés en 09:4560, 09:4BBD, 09:4370, 09:47F3, 09:4605, 09:42C9
  50EE  af             XOR A                 
L09_50EF:      ; vient de 09:50EC
  50EF  f5             PUSH AF               
  50F0  cdaf51         CALL 51AF             
  50F3  cd4448         CALL 4844             
  50F6  0601           LD B,01               
  50F8  1662           LD D,62               
  50FA  3e26           LD A,26               
  50FC  cd9e50         CALL 509E             
  50FF  011300         LD BC,0013            
  5102  21e24d         LD HL,4DE2            
  5105  cd2c4e         CALL 4E2C             
  5108  cd923c         CALL 3C92             
  510B  f1             POP AF                
  510C  d0             RET NC                
  510D  cd8d4f         CALL 4F8D             
  5110  c3954f         JP 4F95               

  5113  db "'Q-Q2Q9Q@Qe"

  511E  db C6h,C2h,C6h,1Fh,C7h,7Ch,C7h,86h,C5h,04h

  5128  db "Func",0

  512D  db 03h,50h,6Fh,6Ch,00h,05h

  5133  db "Param",0

  5139  db 05h

  513A  db "DifEq",0

  5140  db 04h

  5141  db "ZRCL",0

L09_5146:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:4B75, 09:4EC2
  5146  cdd10f         CALL 0FD1             
  5149  fe17           CP 17                 
  514B  da3b1c         JP C,1C3B             ; _FINDSYM
L09_514E:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:4400
  514E  21dcc0         LD HL,C0DC            
  5151  5f             LD E,A                
  5152  1600           LD D,00               
  5154  19             ADD HL,DE             
  5155  c9             RET                   

L09_5156:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:4FBD, 09:4FD9, 09:5004, 09:5028
  5156  cf             RST 08                
  5157  cd8916         CALL 1689             
  515A  cdba3b         CALL 3BBA             
  515D  c8             RET Z                 
  515E  cd9a3d         CALL 3D9A             
  5161  cdba3b         CALL 3BBA             
  5164  f5             PUSH AF               
  5165  cd1e11         CALL 111E             ; _OP2TOOP1
  5168  f1             POP AF                
  5169  c9             RET                   

L09_516A:      ; fonction 1Eh de la page 09h ; comme 5172h, sans les préparatifs de 4235h ; vient de 09:522D
  516A  cd9b01         CALL 019B             
  516D  cd3c42         CALL 423C             
  5170  1806           JR 5178               

L09_5172:      ; fonction 1Dh de la page 09h ; attend une activité, reçoit l'en-tête d'un paquet et rend la commande dans A ; 7 références
  5172  cd9b01         CALL 019B             
  5175  cd3542         CALL 4235             
L09_5178:      ; vient de 09:5170
  5178  cdf841         CALL 41F8             
  517B  3a3ec3         LD A,(C33E)           
  517E  c9             RET                   

L09_517F:      ; vient de 09:43F2, 09:4C3C
  517F  0610           LD B,10               
  5181  fe17           CP 17                 
  5183  280c           JR Z,5191             
  5185  fe19           CP 19                 
  5187  3806           JR C,518F             
  5189  2802           JR Z,518D             
  518B  cb20           SLA B                 
L09_518D:      ; vient de 09:5189
  518D  cb20           SLA B                 
L09_518F:      ; vient de 09:5187
  518F  cb20           SLA B                 
L09_5191:      ; vient de 09:5183
  5191  78             LD A,B                
  5192  c9             RET                   

L09_5193:      ; vient de 09:4C3F, 09:4C46
  5193  e6f0           AND F0                
  5195  fe20           CP 20                 
  5197  3004           JR NC,519D            
  5199  cd3c3b         CALL 3B3C             
  519C  c9             RET                   

L09_519D:      ; vient de 09:5197
  519D  2004           JR NZ,51A3            
  519F  cd423b         CALL 3B42             
  51A2  c9             RET                   

L09_51A3:      ; vient de 09:519D
  51A3  fe40           CP 40                 
  51A5  2004           JR NZ,51AB            
  51A7  cd483b         CALL 3B48             
  51AA  c9             RET                   

L09_51AB:      ; vient de 09:51A5
  51AB  cd4e3b         CALL 3B4E             
  51AE  c9             RET                   

L09_51AF:      ; vient de 09:50F0
  51AF  fdcb12d6       SET 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
  51B3  3efc           LD A,FC               
  51B5  d307           OUT (07),A            ; écriture port 7 : port link
  51B7  21ffff         LD HL,FFFF            
L09_51BA:      ; vient de 09:51C6
  51BA  3e04           LD A,04               
L09_51BC:      ; vient de 09:51C1
  51BC  00             NOP                   
  51BD  00             NOP                   
  51BE  00             NOP                   
  51BF  00             NOP                   
  51C0  3d             DEC A                 
  51C1  20f9           JR NZ,51BC            
  51C3  2b             DEC HL                
  51C4  7c             LD A,H                
  51C5  b5             OR L                  
  51C6  20f2           JR NZ,51BA            
  51C8  3ec0           LD A,C0               
  51CA  d307           OUT (07),A            ; écriture port 7 : port link
  51CC  cd4448         CALL 4844             
  51CF  c9             RET                   

L09_51D0:      ; partie de l'écran écran LINK (touche kLinkIO) (contexte 09:4D5Dh) ; vient de 09:4BDD, 09:4BF2
  51D0  21de51         LD HL,51DE            
  51D3  cd410f         CALL 0F41             
  51D6  3e01           LD A,01               
  51D8  cd1e40         CALL 401E             
  51DB  cd670f         CALL 0F67             
L09_51DE:      ; reprise après une erreur, filet posé en 09:51D0
  51DE  c9             RET                   

L09_51DF:      ; vient de 09:4C6D
  51DF  cd0520         CALL 2005             ; _delvar
  51E2  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  51E5  ee01           XOR 01                
  51E7  328bc0         LD (C08B),A           ; _OP1EXPL
  51EA  d7             RST 10                
  51EB  cd0520         CALL 2005             ; _delvar
L09_51EE:      ; échange x et y dans la première lettre du nom (OP1) : xt et yt ; vient de 09:44B9, 09:44C5
  51EE  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  51F1  ee01           XOR 01                
  51F3  328bc0         LD (C08B),A           ; _OP1EXPL
  51F6  c9             RET                   

L09_51F7:      ; vient de 00:3482
  51F7  3e15           LD A,15               
  51F9  323bc3         LD (C33B),A           
L09_51FC:      ; vient de 00:3494
  51FC  1148c3         LD DE,C348            
  51FF  2189c0         LD HL,C089            ; adresse de _OP1
  5202  cd2611         CALL 1126             ; _MOV10B
  5205  fd7e0c         LD A,(IY+12)          
  5208  f5             PUSH AF               
  5209  fdcb0c96       RES 2,(IY+12)         ; curAble (curflags)
  520D  214a48         LD HL,484A            
  5210  cd410f         CALL 0F41             
  5213  3a3bc3         LD A,(C33B)           
  5216  fe15           CP 15                 
  5218  3ea2           LD A,A2               
  521A  2802           JR Z,521E             
  521C  3eb7           LD A,B7               
L09_521E:      ; vient de 09:521A
  521E  fdcb12d6       SET 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
  5222  fb             EI                    
  5223  210c00         LD HL,000C            
  5226  cd1640         CALL 4016             
  5229  fdcb12d6       SET 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
  522D  cd6a51         CALL 516A             
  5230  fe36           CP 36                 
  5232  2006           JR NZ,523A            
  5234  cd5e41         CALL 415E             
L09_5237:      ; vient de 09:5240
  5237  c3130f         JP 0F13               

L09_523A:      ; vient de 09:5232
  523A  fdcb12d6       SET 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
  523E  fe06           CP 06                 
  5240  20f5           JR NZ,5237            
  5242  cd3541         CALL 4135             
L09_5245:
  5245  3a3bc3         LD A,(C33B)           
  5248  fe15           CP 15                 
  524A  200d           JR NZ,5259            
  524C  cde043         CALL 43E0             
  524F  fdcb12d6       SET 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
L09_5253:      ; vient de 09:5278, 09:529A
  5253  cd670f         CALL 0F67             
  5256  c34a48         JP 484A               

L09_5259:      ; vient de 09:524A
  5259  cdeb0f         CALL 0FEB             
  525C  3eff           LD A,FF               
  525E  329ec0         LD (C09E),A           ; _OP2EXT
  5261  cdb340         CALL 40B3             
  5264  3e00           LD A,00               
  5266  2189c0         LD HL,C089            ; adresse de _OP1
  5269  ed4b46c3       LD BC,(C346)          
  526D  fdcb12d6       SET 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
  5271  cd3e41         CALL 413E             
  5274  af             XOR A                 
  5275  329ec0         LD (C09E),A           ; _OP2EXT
  5278  18d9           JR 5253               

L09_527A:      ; vient de 00:333E
  527A  fd7e0c         LD A,(IY+12)          
  527D  f5             PUSH AF               
  527E  fdcb0c96       RES 2,(IY+12)         ; curAble (curflags)
  5282  214a48         LD HL,484A            
  5285  cd410f         CALL 0F41             
  5288  3e0b           LD A,0B               
  528A  323bc3         LD (C33B),A           
  528D  3ec9           LD A,C9               
  528F  fdcb12d6       SET 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
  5293  fdcb15f6       SET 6,(IY+21)         
  5297  cda252         CALL 52A2             
  529A  18b7           JR 5253               

L09_529C:      ; vient de 09:4943
  529C  f5             PUSH AF               
  529D  3a89c0         LD A,(C089)           ; _OP1
  52A0  1815           JR 52B7               

L09_52A2:      ; fonction 1Ch de la page 09h ; cherche la variable nommée dans OP1 ; si elle manque, refus 36h de raison 01h ; vient de 09:494A, 09:5297
  52A2  f5             PUSH AF               
  52A3  d7             RST 10                
  52A4  3007           JR NC,52AD            
L09_52A6:      ; vient de 09:52B1
  52A6  f1             POP AF                
  52A7  3e01           LD A,01               
  52A9  cd1e40         CALL 401E             
  52AC  c9             RET                   

L09_52AD:      ; vient de 09:52A4
  52AD  e61f           AND 1F                
  52AF  fe15           CP 15                 
  52B1  28f3           JR Z,52A6             
  52B3  3289c0         LD (C089),A           ; _OP1
  52B6  eb             EX DE,HL              
L09_52B7:      ; vient de 09:52A0
  52B7  c5             PUSH BC               
  52B8  e5             PUSH HL               
  52B9  cd0021         CALL 2100             
  52BC  e1             POP HL                
  52BD  c1             POP BC                
  52BE  f1             POP AF                
  52BF  c5             PUSH BC               
  52C0  e5             PUSH HL               
  52C1  d5             PUSH DE               
  52C2  cd0240         CALL 4002             
  52C5  3a3bc3         LD A,(C33B)           
  52C8  fe0a           CP 0A                 
  52CA  280a           JR Z,52D6             
  52CC  78             LD A,B                
  52CD  fe85           CP 85                 
L09_52CF:      ; vient de 09:52D4
  52CF  ca130f         JP Z,0F13             
  52D2  fe86           CP 86                 
  52D4  28f9           JR Z,52CF             
L09_52D6:      ; vient de 09:52CA
  52D6  cd7251         CALL 5172             
  52D9  fe09           CP 09                 
  52DB  c2130f         JP NZ,0F13            
  52DE  cdd641         CALL 41D6             
  52E1  d1             POP DE                
  52E2  e1             POP HL                
  52E3  c1             POP BC                
  52E4  cd3640         CALL 4036             
  52E7  3a3bc3         LD A,(C33B)           
  52EA  fe0b           CP 0B                 
  52EC  caaf40         JP Z,40AF             
  52EF  c9             RET                   

L09_52F0:      ; choisit l'identifiant de machine, 86h ou 85h ; octet d'appareil à envoyer : 86h, ou 85h si le bit 6 de (IY+21) est mis ; vient de 09:4047, 09:40B9, 09:41D9
  52F0  2e85           LD L,85               
  52F2  fdcb1576       BIT 6,(IY+21)         
  52F6  c0             RET NZ                
  52F7  2e86           LD L,86               
  52F9  c9             RET                   

L09_52FA:      ; fonction 20h de la page 09h ; fin d'une session de liaison : écran effacé si besoin, sortie de l'écran courant ; vient de 09:4A14, 09:5312
  52FA  21eec3         LD HL,C3EE            
  52FD  cb56           BIT 2,(HL)            
  52FF  cb96           RES 2,(HL)            
  5301  c4ee3d         CALL NZ,3DEE          ; _clrScrn
  5304  cd5a3e         CALL 3E5A             
  5307  fdcb01e6       SET 4,(IY+1)          
  530B  cdbb06         CALL 06BB             
  530E  c9             RET                   

L09_530F:      ; vient de 09:4937
  530F  c3160f         JP 0F16               

L09_5312:      ; fonction 1Fh de la page 09h ; liste des variables (demande A2h de type 15h) : envoie d'abord la mémoire libre, 3 octets dans un paquet de données ; vient de 09:4925
  5312  cdfa52         CALL 52FA             
  5315  216e05         LD HL,056E            
  5318  cd410f         CALL 0F41             
  531B  fdcb12d6       SET 2,(IY+18)         ; indicOnly (indicflags/shiftflags)
  531F  cdf81b         CALL 1BF8             
  5322  3246c3         LD (C346),A           
  5325  2247c3         LD (C347),HL          
  5328  3e15           LD A,15               
  532A  210300         LD HL,0003            
  532D  cd1640         CALL 4016             
  5330  21ffbf         LD HL,BFFF            
L09_5333:      ; vient de 09:5358
  5333  cd2522         CALL 2225             ; _RAM_PAGE_7
  5336  2b             DEC HL                
  5337  2b             DEC HL                
  5338  2b             DEC HL                
  5339  2b             DEC HL                
  533A  2b             DEC HL                
  533B  cdaa2a         CALL 2AAA             
  533E  3810           JR C,5350             
  5340  e5             PUSH HL               
L09_5341:
  5341  cd1e11         CALL 111E             ; _OP2TOOP1
  5344  d7             RST 10                
  5345  cdd10f         CALL 0FD1             
  5348  eb             EX DE,HL              
  5349  cd0021         CALL 2100             
  534C  cd0040         CALL 4000             
  534F  e1             POP HL                
L09_5350:      ; vient de 09:533E
  5350  ed5b98d2       LD DE,(D298)          
  5354  13             INC DE                
  5355  cd0701         CALL 0107             
  5358  30d9           JR NC,5333            
  535A  cdaf40         CALL 40AF             
  535D  c3160f         JP 0F16               

L09_5360:      ; vient de 00:3E06
  5360  cd295f         CALL 5F29             
  5363  2009           JR NZ,536E            
  5365  cd803c         CALL 3C80             
  5368  fdcb019e       RES 3,(IY+1)          
  536C  1806           JR 5374               

L09_536E:      ; vient de 09:5363
  536E  cdd161         CALL 61D1             
  5371  cdc23c         CALL 3CC2             
L09_5374:      ; vient de 09:536C
  5374  cd3e5f         CALL 5F3E             
  5377  fdcb0cee       SET 5,(IY+12)         ; curflags
  537B  cd363e         CALL 3E36             ; _runindicoff
  537E  21e053         LD HL,53E0            
  5381  110100         LD DE,0001            
  5384  cdac53         CALL 53AC             
  5387  110200         LD DE,0002            
  538A  cdac53         CALL 53AC             
  538D  110400         LD DE,0004            
  5390  cdac53         CALL 53AC             
  5393  110500         LD DE,0005            
  5396  cdac53         CALL 53AC             
  5399  110600         LD DE,0006            
  539C  ed530fc0       LD (C00F),DE          ; _curRow
  53A0  cdb053         CALL 53B0             
  53A3  cdbc3c         CALL 3CBC             
  53A6  cd3c3e         CALL 3E3C             
  53A9  c3510d         JP 0D51               

L09_53AC:      ; vient de 09:5384, 09:538A, 09:5390, 09:5396
  53AC  ed530fc0       LD (C00F),DE          ; _curRow
L09_53B0:      ; vient de 09:53A0
  53B0  c5             PUSH BC               
  53B1  f5             PUSH AF               
  53B2  3a3ed1         LD A,(D13E)           
  53B5  47             LD B,A                
L09_53B6:      ; vient de 09:53C3
  53B6  7e             LD A,(HL)             
  53B7  23             INC HL                
  53B8  b7             OR A                  
  53B9  37             SCF                   
  53BA  2809           JR Z,53C5             
  53BC  cdb63f         CALL 3FB6             ; _putc
  53BF  3a0fc0         LD A,(C00F)           ; _curRow
  53C2  b8             CP B                  
  53C3  38f1           JR C,53B6             
L09_53C5:      ; vient de 09:53BA
  53C5  c1             POP BC                
  53C6  78             LD A,B                
  53C7  c1             POP BC                
  53C8  c9             RET                   

L09_53C9:      ; vient de 00:3E00
  53C9  cdee3d         CALL 3DEE             ; _clrScrn
  53CC  fdcb09a6       RES 4,(IY+9)          ; onInterrupt (onflags)
  53D0  fdcb09de       SET 3,(IY+9)          ; onRunning (onflags)
  53D4  cd9b01         CALL 019B             
  53D7  fdcb08d6       SET 2,(IY+8)          
  53DB  fdcb0dce       SET 1,(IY+13)         ; appTextSave (appflags)
  53DF  c9             RET                   

  53E0  db "Your batteries",0

  53EF  db "are low.",0

  53F8  db "Recommend",0

; Fin d'un message : « change of », « batteries. »
  5402  db "change of",00h,"batteries.",00h,00h

L09_5418:      ; appel d'une fonction numérotée de la page 09h (entrée système 571Ch) ; vient de 00:2A02
  5418  e5             PUSH HL               
  5419  211f54         LD HL,541F            
  541C  c3e51b         JP 1BE5               

; table de pointeurs vers du code
  541F  dw 4002h        ; fonction 00h : L09_4002
  5421  dw 4016h        ; fonction 01h : L09_4016
  5423  dw 4021h        ; fonction 02h : L09_4021
  5425  dw 402Bh        ; fonction 03h : L09_402B
  5427  dw 4036h        ; fonction 04h : L09_4036
  5429  dw 4038h        ; fonction 05h : L09_4038
  542B  dw 404Dh        ; fonction 06h : L09_404D
  542D  dw 4096h        ; fonction 07h : L09_4096
  542F  dw 40B5h        ; fonction 08h : L09_40B5
  5431  dw 40C4h        ; fonction 09h : L09_40C4
  5433  dw 40F3h        ; fonction 0Ah : L09_40F3
  5435  dw 40F4h        ; fonction 0Bh : L09_40F4
  5437  dw 4135h        ; fonction 0Ch : L09_4135
  5439  dw 413Eh        ; fonction 0Dh : L09_413E
  543B  dw 41AFh        ; fonction 0Eh : L09_41AF
  543D  dw 41D6h        ; fonction 0Fh : L09_41D6
  543F  dw 41F5h        ; fonction 10h : L09_41F5
  5441  dw 41F8h        ; fonction 11h : L09_41F8
  5443  dw 4235h        ; fonction 12h : L09_4235
  5445  dw 423Ch        ; fonction 13h : L09_423C
  5447  dw 424Dh        ; fonction 14h : L09_424D
  5449  dw 4255h        ; fonction 15h : L09_4255
  544B  dw 43E0h        ; fonction 16h : L09_43E0
  544D  dw 4459h        ; fonction 17h : L09_4459
  544F  dw 449Ch        ; fonction 18h : L09_449C
  5451  dw 46F2h        ; fonction 19h : L09_46F2
  5453  dw 5CD0h        ; fonction 1Ah : L09_5CD0
  5455  dw 5D0Dh        ; fonction 1Bh : L09_5D0D
  5457  dw 52A2h        ; fonction 1Ch : L09_52A2
  5459  dw 5172h        ; fonction 1Dh : L09_5172
  545B  dw 516Ah        ; fonction 1Eh : L09_516A
  545D  dw 5312h        ; fonction 1Fh : L09_5312
  545F  dw 52FAh        ; fonction 20h : L09_52FA
  5461  dw 4EF9h        ; fonction 21h : L09_4EF9
  5463  dw 64BEh        ; fonction 22h : L09_64BE
  5465  dw 57FEh        ; fonction 23h : L09_57FE

L09_5467:      ; installe le contexte 09:54A8h : liste des variables (VARS, CATALOG, MEM DELET) ; vient de 00:3EDE
  5467  fdcb08be       RES 7,(IY+8)          
  546B  cb7b           BIT 7,E               
  546D  2804           JR Z,5473             
  546F  fdcb08fe       SET 7,(IY+8)          
L09_5473:      ; vient de 09:546D, 09:54BE
  5473  119cc2         LD DE,C29C            
  5476  cd9a11         CALL 119A             ; _MOVFROP1
  5479  21a854         LD HL,54A8            
  547C  cddc07         CALL 07DC             
L09_547F:      ; vient de 09:54C5
  547F  3e3e           LD A,3E               
  5481  21a627         LD HL,27A6            
  5484  fdcb087e       BIT 7,(IY+8)          
  5488  2805           JR Z,548F             
  548A  3e40           LD A,40               
  548C  216f25         LD HL,256F            
L09_548F:      ; vient de 09:5488
  548F  f5             PUSH AF               
  5490  cd743c         CALL 3C74             
  5493  f1             POP AF                
  5494  cdf63b         CALL 3BF6             
  5497  cd803c         CALL 3C80             
  549A  3e0f           LD A,0F               
  549C  32c4d1         LD (D1C4),A           
  549F  fdcb0ce6       SET 4,(IY+12)         ; curLock (curflags)
  54A3  97             SUB A                 
  54A4  32efc1         LD (C1EF),A           
  54A7  c9             RET                   

; descripteur de contexte : 6 routines puis 1 octet
  54A8  dw 54B5h        ; L09_54B5
  54AA  dw 5769h        ; L09_5769
  54AC  dw 5754h        ; L09_5754
  54AE  dw 5769h        ; L09_5769
  54B0  dw 5769h        ; L09_5769
  54B2  dw 576Ah        ; L09_576A
  54B4  db 08h

L09_54B5:      ; partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h)
  54B5  fe07           CP 07                 
  54B7  200a           JR NZ,54C3            
  54B9  3a3ed1         LD A,(D13E)           
  54BC  fe07           CP 07                 
  54BE  28b3           JR Z,5473             
  54C0  c32f07         JP 072F               

L09_54C3:      ; vient de 09:54B7
  54C3  fec1           CP C1                 
  54C5  28b8           JR Z,547F             
  54C7  fe93           CP 93                 
  54C9  203c           JR NZ,5507            
  54CB  3e08           LD A,08               
  54CD  32c3d1         LD (D1C3),A           
  54D0  21c4d1         LD HL,D1C4            
  54D3  cb7e           BIT 7,(HL)            
  54D5  202a           JR NZ,5501            
  54D7  cb76           BIT 6,(HL)            
  54D9  2811           JR Z,54EC             
  54DB  cbb6           RES 6,(HL)            
  54DD  cbfe           SET 7,(HL)            
  54DF  cd663e         CALL 3E66             
  54E2  ddcb02b6       RES 6,(IX+2)          
  54E6  ddcb02fe       SET 7,(IX+2)          
  54EA  183e           JR 552A               

L09_54EC:      ; vient de 09:54D9
  54EC  3e0f           LD A,0F               
  54EE  77             LD (HL),A             
  54EF  cbfe           SET 7,(HL)            
L09_54F1:      ; vient de 09:5544
  54F1  cd8a3e         CALL 3E8A             
  54F4  3e7b           LD A,7B               
  54F6  cd7a3c         CALL 3C7A             
  54F9  fdcb0de6       SET 4,(IY+13)         ; appflags
  54FD  fdcb0d9e       RES 3,(IY+13)         ; appflags
L09_5501:      ; vient de 09:54D5, 09:5515
  5501  3e09           LD A,09               
  5503  32c3d1         LD (D1C3),A           
  5506  c9             RET                   

L09_5507:      ; vient de 09:54C9
  5507  fe8b           CP 8B                 
  5509  203b           JR NZ,5546            
  550B  3e08           LD A,08               
  550D  32c3d1         LD (D1C3),A           
  5510  21c4d1         LD HL,D1C4            
  5513  cb76           BIT 6,(HL)            
  5515  20ea           JR NZ,5501            
  5517  cb7e           BIT 7,(HL)            
  5519  2824           JR Z,553F             
  551B  cbbe           RES 7,(HL)            
  551D  cbf6           SET 6,(HL)            
  551F  cd663e         CALL 3E66             
  5522  ddcb02be       RES 7,(IX+2)          
  5526  ddcb02f6       SET 6,(IX+2)          
L09_552A:      ; vient de 09:54EA
  552A  3e09           LD A,09               
  552C  32c3d1         LD (D1C3),A           
  552F  2a0dc2         LD HL,(C20D)          
  5532  11fcff         LD DE,FFFC            
  5535  19             ADD HL,DE             
  5536  2b             DEC HL                
  5537  3afec1         LD A,(C1FE)           
  553A  77             LD (HL),A             
  553B  cdaa3c         CALL 3CAA             
  553E  c9             RET                   

L09_553F:      ; vient de 09:5519
  553F  3e0f           LD A,0F               
  5541  77             LD (HL),A             
  5542  cbf6           SET 6,(HL)            
  5544  18ab           JR 54F1               

L09_5546:      ; vient de 09:5509
  5546  fec2           CP C2                 
  5548  3877           JR C,55C1             
  554A  fecc           CP CC                 
  554C  3073           JR NC,55C1            
L09_554E:      ; partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h)
  554E  4f             LD C,A                
  554F  3af0c1         LD A,(C1F0)           
  5552  feff           CP FF                 
  5554  79             LD A,C                
  5555  c8             RET Z                 
  5556  010000         LD BC,0000            
  5559  21c4d1         LD HL,D1C4            
  555C  cb76           BIT 6,(HL)            
  555E  2048           JR NZ,55A8            
  5560  cb7e           BIT 7,(HL)            
  5562  c8             RET Z                 
  5563  e5             PUSH HL               
  5564  f5             PUSH AF               
  5565  cd4f59         CALL 594F             
  5568  cd8c5a         CALL 5A8C             
  556B  f1             POP AF                
  556C  e1             POP HL                
  556D  018bc0         LD BC,C08B            ; adresse de _OP1EXPL
  5570  23             INC HL                
  5571  fec7           CP C7                 
  5573  3802           JR C,5577             
  5575  d605           SUB 05                
L09_5577:      ; vient de 09:5573
  5577  d6c2           SUB C2                
  5579  dd8602         ADD A,(IX+2)          
  557C  e60f           AND 0F                
  557E  c5             PUSH BC               
  557F  4f             LD C,A                
  5580  87             ADD A,A               
  5581  cdbc55         CALL 55BC             
  5584  87             ADD A,A               
  5585  87             ADD A,A               
  5586  81             ADD A,C               
  5587  81             ADD A,C               
  5588  c1             POP BC                
  5589  e5             PUSH HL               
  558A  5f             LD E,A                
  558B  1600           LD D,00               
  558D  21e3d1         LD HL,D1E3            
  5590  19             ADD HL,DE             
  5591  e5             PUSH HL               
  5592  3e00           LD A,00               
  5594  77             LD (HL),A             
  5595  23             INC HL                
  5596  50             LD D,B                
  5597  59             LD E,C                
  5598  eb             EX DE,HL              
  5599  0e09           LD C,09               
  559B  0600           LD B,00               
  559D  edb0           LDIR                  
  559F  c1             POP BC                
  55A0  e1             POP HL                
L09_55A1:      ; vient de 09:55BA
  55A1  71             LD (HL),C             
  55A2  23             INC HL                
  55A3  70             LD (HL),B             
  55A4  cd903e         CALL 3E90             
  55A7  c9             RET                   

L09_55A8:      ; vient de 09:555E
  55A8  23             INC HL                
  55A9  fec7           CP C7                 
  55AB  3802           JR C,55AF             
  55AD  d605           SUB 05                
L09_55AF:      ; vient de 09:55AB
  55AF  d6c2           SUB C2                
  55B1  dd8602         ADD A,(IX+2)          
  55B4  e60f           AND 0F                
  55B6  87             ADD A,A               
  55B7  cdbc55         CALL 55BC             
  55BA  18e5           JR 55A1               

L09_55BC:      ; partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) ; vient de 09:5581, 09:55B7, 09:5A91
  55BC  5f             LD E,A                
  55BD  1600           LD D,00               
  55BF  19             ADD HL,DE             
  55C0  c9             RET                   

L09_55C1:      ; vient de 09:5548, 09:554C
  55C1  fedd           CP DD                 
  55C3  2007           JR NZ,55CC            
  55C5  fdcb0dfe       SET 7,(IY+13)         ; appflags
  55C9  c32c3f         JP 3F2C               

L09_55CC:      ; vient de 09:55C3
  55CC  feaf           CP AF                 
  55CE  386f           JR C,563F             
  55D0  febe           CP BE                 
  55D2  306b           JR NC,563F            
  55D4  fdcb087e       BIT 7,(IY+8)          
  55D8  2004           JR NZ,55DE            
  55DA  fdcb0dfe       SET 7,(IY+13)         ; appflags
L09_55DE:      ; vient de 09:55D8
  55DE  d6af           SUB AF                
  55E0  87             ADD A,A               
  55E1  5f             LD E,A                
  55E2  1600           LD D,00               
  55E4  210009         LD HL,0900            
  55E7  fdcb087e       BIT 7,(IY+8)          
  55EB  2804           JR Z,55F1             
  55ED  2606           LD H,06               
  55EF  180a           JR 55FB               

L09_55F1:      ; vient de 09:55EB
  55F1  e5             PUSH HL               
  55F2  d5             PUSH DE               
  55F3  219c27         LD HL,279C            
  55F6  cd743c         CALL 3C74             
  55F9  d1             POP DE                
  55FA  e1             POP HL                
L09_55FB:      ; vient de 09:55EF
  55FB  220fc0         LD (C00F),HL          ; _curRow
  55FE  cd0d01         CALL 010D             
  5601  21b25c         LD HL,5CB2            
  5604  19             ADD HL,DE             
  5605  cd3300         CALL 0033             
  5608  cdd03d         CALL 3DD0             ; _puts
  560B  21945c         LD HL,5C94            
  560E  19             ADD HL,DE             
  560F  7e             LD A,(HL)             
  5610  e61f           AND 1F                
  5612  32eec1         LD (C1EE),A           
  5615  7e             LD A,(HL)             
  5616  e6c0           AND C0                
  5618  17             RLA                   
  5619  3e00           LD A,00               
  561B  3002           JR NC,561F            
  561D  3e01           LD A,01               
L09_561F:      ; vient de 09:561B
  561F  f5             PUSH AF               
  5620  23             INC HL                
  5621  7e             LD A,(HL)             
  5622  32fac1         LD (C1FA),A           
  5625  e1             POP HL                
  5626  22f8c1         LD (C1F8),HL          
  5629  3e3f           LD A,3F               
  562B  fdcb087e       BIT 7,(IY+8)          
  562F  2802           JR Z,5633             
  5631  3e84           LD A,84               
L09_5633:      ; vient de 09:562F
  5633  cdf63b         CALL 3BF6             
  5636  cd2a59         CALL 592A             
  5639  cd715a         CALL 5A71             
  563C  c36b02         JP 026B               

L09_563F:      ; vient de 09:55CE, 09:55D2
  563F  fe08           CP 08                 
  5641  2006           JR NZ,5649            
L09_5643:      ; vient de 09:565D, 09:5669
  5643  cd963e         CALL 3E96             
  5646  c32f07         JP 072F               

L09_5649:      ; vient de 09:5641
  5649  47             LD B,A                
  564A  3aefc1         LD A,(C1EF)           
  564D  b7             OR A                  
  564E  c8             RET Z                 
  564F  78             LD A,B                
  5650  fe06           CP 06                 
  5652  2037           JR NZ,568B            
  5654  fdcb087e       BIT 7,(IY+8)          
  5658  2011           JR NZ,566B            
  565A  cdd259         CALL 59D2             
  565D  28e4           JR Z,5643             
  565F  21efc1         LD HL,C1EF            
  5662  cd9758         CALL 5897             
  5665  fdcb10e6       SET 4,(IY+16)         
  5669  18d8           JR 5643               

L09_566B:      ; vient de 09:5658
  566B  cdd259         CALL 59D2             
  566E  c8             RET Z                 
  566F  cd4f59         CALL 594F             
  5672  cdb057         CALL 57B0             
  5675  c0             RET NZ                
  5676  2a0fc0         LD HL,(C00F)          ; _curRow
  5679  e5             PUSH HL               
  567A  cd3359         CALL 5933             
  567D  e1             POP HL                
  567E  220fc0         LD (C00F),HL          ; _curRow
  5681  cdd259         CALL 59D2             
  5684  201c           JR NZ,56A2            
  5686  cdc23c         CALL 3CC2             
  5689  1808           JR 5693               

L09_568B:      ; vient de 09:5652
  568B  fe03           CP 03                 
  568D  2016           JR NZ,56A5            
  568F  cdd259         CALL 59D2             
  5692  c8             RET Z                 
L09_5693:      ; vient de 09:5689, 09:574E
  5693  cdf059         CALL 59F0             
  5696  ca6a59         JP Z,596A             
  5699  cd825a         CALL 5A82             
  569C  cd8c3c         CALL 3C8C             
  569F  dca158         CALL C,58A1           
L09_56A2:      ; vient de 09:5684, 09:56BC
  56A2  c3785a         JP 5A78               

L09_56A5:      ; vient de 09:568D
  56A5  fe04           CP 04                 
  56A7  2015           JR NZ,56BE            
  56A9  cdd259         CALL 59D2             
  56AC  c8             RET Z                 
  56AD  cd6a59         CALL 596A             
  56B0  caf059         JP Z,59F0             
  56B3  cd825a         CALL 5A82             
  56B6  cd923c         CALL 3C92             
  56B9  d4a158         CALL NC,58A1          
  56BC  18e4           JR 56A2               

L09_56BE:      ; vient de 09:56A7
  56BE  fe9f           CP 9F                 
  56C0  2032           JR NZ,56F4            
  56C2  cdd259         CALL 59D2             
  56C5  c8             RET Z                 
L09_56C6:      ; vient de 09:56F2
  56C6  cd5859         CALL 5958             
  56C9  cdf059         CALL 59F0             
  56CC  ca6159         JP Z,5961             
  56CF  cd825a         CALL 5A82             
  56D2  cd983c         CALL 3C98             
  56D5  3a0fc0         LD A,(C00F)           ; _curRow
  56D8  b7             OR A                  
  56D9  2014           JR NZ,56EF            
  56DB  3a3ed1         LD A,(D13E)           
  56DE  3d             DEC A                 
  56DF  47             LD B,A                
L09_56E0:      ; vient de 09:56E7
  56E0  c5             PUSH BC               
  56E1  cdf059         CALL 59F0             
  56E4  c1             POP BC                
  56E5  2802           JR Z,56E9             
  56E7  10f7           DJNZ 56E0             
L09_56E9:      ; vient de 09:56E5
  56E9  cd3059         CALL 5930             
  56EC  c3715a         JP 5A71               

L09_56EF:      ; vient de 09:56D9
  56EF  cd785a         CALL 5A78             
  56F2  18d2           JR 56C6               

L09_56F4:      ; vient de 09:56C0
  56F4  fe9e           CP 9E                 
  56F6  2026           JR NZ,571E            
  56F8  cdd259         CALL 59D2             
  56FB  c8             RET Z                 
L09_56FC:      ; vient de 09:571C
  56FC  cd5859         CALL 5958             
  56FF  cd6a59         CALL 596A             
  5702  ca6159         JP Z,5961             
  5705  cd825a         CALL 5A82             
  5708  cd9e3c         CALL 3C9E             ; _newline
  570B  cda43c         CALL 3CA4             
  570E  3809           JR C,5719             
  5710  cd6159         CALL 5961             
  5713  cd3059         CALL 5930             
  5716  c3715a         JP 5A71               

L09_5719:      ; vient de 09:570E
  5719  cd785a         CALL 5A78             
  571C  18de           JR 56FC               

L09_571E:      ; vient de 09:56F6
  571E  cd7502         CALL 0275             
  5721  2105c0         LD HL,C005            
  5724  be             CP (HL)               
  5725  c0             RET NZ                
  5726  79             LD A,C                
  5727  215401         LD HL,0154            
  572A  cdf024         CALL 24F0             
  572D  c8             RET Z                 
  572E  79             LD A,C                
  572F  fe41           CP 41                 
  5731  d8             RET C                 
  5732  3d             DEC A                 
  5733  21efc1         LD HL,C1EF            
  5736  3608           LD (HL),08            
  5738  23             INC HL                
  5739  77             LD (HL),A             
  573A  23             INC HL                
  573B  0607           LD B,07               
L09_573D:      ; vient de 09:5740
  573D  36ff           LD (HL),FF            
  573F  23             INC HL                
  5740  10fb           DJNZ 573D             
  5742  cd803c         CALL 3C80             
  5745  cd3059         CALL 5930             
  5748  cdbc3c         CALL 3CBC             
  574B  cdd259         CALL 59D2             
  574E  ca9356         JP Z,5693             
  5751  c3785a         JP 5A78               

L09_5754:      ; partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h)
  5754  fdcb1196       RES 2,(IY+17)         
  5758  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  575C  fdcb12be       RES 7,(IY+18)         ; indicflags/shiftflags
  5760  219cc2         LD HL,C29C            
  5763  3e0f           LD A,0F               
  5765  32c4d1         LD (D1C4),A           
  5768  e7             RST 20                
L09_5769:      ; partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h)
  5769  c9             RET                   

L09_576A:      ; partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h)
  576A  f5             PUSH AF               
  576B  21efc1         LD HL,C1EF            
  576E  7e             LD A,(HL)             
  576F  b7             OR A                  
  5770  2002           JR NZ,5774            
  5772  f1             POP AF                
  5773  c9             RET                   

L09_5774:      ; vient de 09:5770
  5774  f1             POP AF                
  5775  d2ca3a         JP NC,3ACA            
  5778  3e0f           LD A,0F               
  577A  32c4d1         LD (D1C4),A           
  577D  11b6c0         LD DE,C0B6            ; adresse de _OP5EXPM
  5780  cd2811         CALL 1128             ; _MOV18
  5783  2a0fc0         LD HL,(C00F)          ; _curRow
  5786  e5             PUSH HL               
  5787  cd923c         CALL 3C92             
  578A  cd3359         CALL 5933             
  578D  e1             POP HL                
  578E  220fc0         LD (C00F),HL          ; _curRow
  5791  21b6c0         LD HL,C0B6            ; adresse de _OP5EXPM
  5794  11efc1         LD DE,C1EF            
  5797  c32811         JP 1128               ; _MOV18

L09_579A:      ; vient de 00:32E4
  579A  d7             RST 10                
  579B  d8             RET C                 
  579C  e61f           AND 1F                
  579E  fe12           CP 12                 
  57A0  cab00e         JP Z,0EB0             
  57A3  cd0e1b         CALL 1B0E             
  57A6  3008           JR NC,57B0            
  57A8  3a8cc0         LD A,(C08C)           ; _OP1M
  57AB  fe74           CP 74                 
  57AD  cad50e         JP Z,0ED5             
L09_57B0:      ; partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) ; vient de 09:5672, 09:57A6
  57B0  11985a         LD DE,5A98            
  57B3  cdda59         CALL 59DA             
  57B6  200c           JR NZ,57C4            
  57B8  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  57BB  fe66           CP 66                 
  57BD  c0             RET NZ                
  57BE  3a8cc0         LD A,(C08C)           ; _OP1M
  57C1  fe6e           CP 6E                 
  57C3  c0             RET NZ                
L09_57C4:      ; vient de 09:57B6
  57C4  cd0e1b         CALL 1B0E             
  57C7  3017           JR NC,57E0            
  57C9  2a8bc0         LD HL,(C08B)          ; _OP1EXPL
  57CC  7c             LD A,H                
  57CD  fe74           CP 74                 
  57CF  200f           JR NZ,57E0            
  57D1  7d             LD A,L                
  57D2  fe79           CP 79                 
  57D4  c8             RET Z                 
  57D5  cde557         CALL 57E5             
  57D8  cd4f59         CALL 594F             
  57DB  3e79           LD A,79               
  57DD  328bc0         LD (C08B),A           ; _OP1EXPL
L09_57E0:      ; vient de 09:57C7, 09:57CF
  57E0  cde557         CALL 57E5             
  57E3  af             XOR A                 
  57E4  c9             RET                   

L09_57E5:      ; partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) ; vient de 09:57D5, 09:57E0
  57E5  d7             RST 10                
  57E6  e620           AND 20                
  57E8  c4e600         CALL NZ,00E6          
  57EB  cd0520         CALL 2005             ; _delvar
  57EE  cdd10f         CALL 0FD1             
  57F1  e61e           AND 1E                
  57F3  fe04           CP 04                 
  57F5  f5             PUSH AF               
  57F6  ccea29         CALL Z,29EA           
  57F9  f1             POP AF                
  57FA  c8             RET Z                 
  57FB  fe12           CP 12                 
  57FD  c0             RET NZ                
L09_57FE:      ; fonction 23h de la page 09h ; le programme d'une application a disparu : zone vidée, applications restantes réinstallées ; vient de 09:4493
  57FE  21fdd6         LD HL,D6FD            
  5801  cd9058         CALL 5890             
  5804  2004           JR NZ,580A            
  5806  af             XOR A                 
  5807  32fdd6         LD (D6FD),A           
L09_580A:      ; vient de 09:5804
  580A  21d8d6         LD HL,D6D8            
  580D  cd9058         CALL 5890             
  5810  280f           JR Z,5821             
  5812  21e1d6         LD HL,D6E1            
  5815  cd9058         CALL 5890             
  5818  2807           JR Z,5821             
  581A  21ead6         LD HL,D6EA            
  581D  cd9058         CALL 5890             
  5820  c0             RET NZ                
L09_5821:      ; vient de 09:5810, 09:5818
  5821  cd9c22         CALL 229C             
  5824  cd8d22         CALL 228D             
  5827  21e9d6         LD HL,D6E9            
  582A  ed5b26d7       LD DE,(D726)          
  582E  cd5b58         CALL 585B             
  5831  21e0d6         LD HL,D6E0            
  5834  ed5b24d7       LD DE,(D724)          
  5838  cd5b58         CALL 585B             
  583B  21d7d6         LD HL,D6D7            
  583E  ed5b22d7       LD DE,(D722)          
  5842  cd5b58         CALL 585B             
  5845  cd000e         CALL 0E00             
  5848  cd7358         CALL 5873             
  584B  cd7358         CALL 5873             
  584E  cd7358         CALL 5873             
  5851  cdcc21         CALL 21CC             
  5854  cdd121         CALL 21D1             
  5857  cde321         CALL 21E3             
  585A  c9             RET                   

L09_585B:      ; appelle pour un emplacement la routine désignée par le dernier mot du second descripteur (D722h + 2 × emplacement) ; vient de 09:582E, 09:5838, 09:5842
  585B  ed5394c0       LD (C094),DE          ; _OP2
  585F  e7             RST 20                
  5860  cd4f22         CALL 224F             
  5863  218f58         LD HL,588F            
  5866  cd410f         CALL 0F41             
  5869  2a94c0         LD HL,(C094)          ; _OP2
  586C  cdf029         CALL 29F0             
  586F  cd670f         CALL 0F67             
  5872  c9             RET                   

L09_5873:      ; vient de 09:5848, 09:584B, 09:584E
  5873  cddb21         CALL 21DB             
  5876  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  5879  b7             OR A                  
  587A  c8             RET Z                 
  587B  218f58         LD HL,588F            
  587E  cd410f         CALL 0F41             
  5881  fdcb0fe6       SET 4,(IY+15)         
  5885  fdcb1f96       RES 2,(IY+31)         
  5889  cdcc32         CALL 32CC             
  588C  cd670f         CALL 0F67             
L09_588F:      ; reprise après une erreur, filets posés en 09:587B, 09:5863
  588F  c9             RET                   

L09_5890:      ; vient de 09:5801, 09:580D, 09:5815, 09:581D
  5890  118ac0         LD DE,C08A            ; adresse de _OP1EXPM
  5893  cdc724         CALL 24C7             
  5896  c9             RET                   

L09_5897:      ; vient de 09:5662, 09:63D9
  5897  46             LD B,(HL)             
  5898  23             INC HL                
L09_5899:      ; vient de 09:589E
  5899  7e             LD A,(HL)             
  589A  23             INC HL                
  589B  cddb04         CALL 04DB             
  589E  10f9           DJNZ 5899             
  58A0  c9             RET                   

L09_58A1:      ; partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) ; vient de 09:569F, 09:56B9, 09:593A
  58A1  97             SUB A                 
  58A2  3210c0         LD (C010),A           ; _curCol
  58A5  3e20           LD A,20               
  58A7  cdb63f         CALL 3FB6             ; _putc
  58AA  21efc1         LD HL,C1EF            
  58AD  cd943a         CALL 3A94             ; _putps
  58B0  cdb63c         CALL 3CB6             
  58B3  fdcb087e       BIT 7,(IY+8)          
  58B7  2822           JR Z,58DB             
  58B9  3e0a           LD A,0A               
  58BB  3210c0         LD (C010),A           ; _curCol
  58BE  cd4f59         CALL 594F             
  58C1  d7             RST 10                
  58C2  f5             PUSH AF               
  58C3  2b             DEC HL                
  58C4  2b             DEC HL                
  58C5  2b             DEC HL                
  58C6  2b             DEC HL                
  58C7  2b             DEC HL                
  58C8  7e             LD A,(HL)             
  58C9  eb             EX DE,HL              
  58CA  c606           ADD A,06              
  58CC  5f             LD E,A                
  58CD  f1             POP AF                
  58CE  1600           LD D,00               
  58D0  d5             PUSH DE               
  58D1  cd0021         CALL 2100             
  58D4  eb             EX DE,HL              
  58D5  c1             POP BC                
  58D6  09             ADD HL,BC             
  58D7  af             XOR A                 
  58D8  cd0a3d         CALL 3D0A             
L09_58DB:      ; vient de 09:58B7
  58DB  cd4f59         CALL 594F             
  58DE  d7             RST 10                
  58DF  d8             RET C                 
  58E0  2a0fc0         LD HL,(C00F)          ; _curRow
  58E3  2610           LD H,10               
  58E5  220fc0         LD (C00F),HL          ; _curRow
  58E8  e5             PUSH HL               
  58E9  e61f           AND 1F                
  58EB  6f             LD L,A                
  58EC  2600           LD H,00               
  58EE  29             ADD HL,HL             
  58EF  110059         LD DE,5900            
  58F2  19             ADD HL,DE             
  58F3  cd3300         CALL 0033             
  58F6  7d             LD A,L                
  58F7  b4             OR H                  
  58F8  c4d03d         CALL NZ,3DD0          ; _puts
  58FB  e1             POP HL                
  58FC  220fc0         LD (C00F),HL          ; _curRow
  58FF  c9             RET                   

  5900  db 9Fh,26h,5Dh,25h,C4h,27h,C4h,27h,FAh,25h,FAh,25h,1Dh,26h,1Dh

  590F  db "&O%O%"

  5914  db A9h,25h,00h,00h,65h,27h,D5h,25h,D5h,25h,D5h,25h,D5h

  5921  db "%m&x&",0

  5927  db 00h,00h,00h

L09_592A:      ; partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) ; vient de 09:5636
  592A  210140         LD HL,4001            
  592D  22efc1         LD (C1EF),HL          
L09_5930:      ; partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) ; vient de 09:56E9, 09:5713, 09:5745
  5930  cdbc3c         CALL 3CBC             
L09_5933:      ; partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) ; vient de 09:567A, 09:578A
  5933  cd6a59         CALL 596A             
  5936  c8             RET Z                 
  5937  cd5859         CALL 5958             
L09_593A:      ; vient de 09:5948
  593A  cda158         CALL 58A1             
  593D  cd9e3c         CALL 3C9E             ; _newline
  5940  cda43c         CALL 3CA4             
  5943  301c           JR NC,5961            
  5945  cd6a59         CALL 596A             
  5948  20f0           JR NZ,593A            
  594A  cdc23c         CALL 3CC2             
  594D  1812           JR 5961               

L09_594F:      ; copie 10 octets de C1EEh vers OP1 ; 7 références
  594F  21eec1         LD HL,C1EE            
  5952  1189c0         LD DE,C089            ; adresse de _OP1
  5955  c32611         JP 1126               ; _MOV10B

L09_5958:      ; copie 9 octets de C1EFh vers OP4+1 ; vient de 09:56C6, 09:56FC, 09:5937
  5958  21efc1         LD HL,C1EF            
  595B  11abc0         LD DE,C0AB            ; adresse de _OP4EXPM
  595E  c32811         JP 1128               ; _MOV18

L09_5961:      ; copie 9 octets de OP4+1 vers C1EFh ; vient de 09:56CC, 09:5702, 09:5710, 09:5943, 09:594D
  5961  21abc0         LD HL,C0AB            ; adresse de _OP4EXPM
  5964  11efc1         LD DE,C1EF            
  5967  c32811         JP 1128               ; _MOV18

L09_596A:      ; partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) ; vient de 09:5696, 09:56AD, 09:56FF, 09:5933, 09:5945
  596A  cdd259         CALL 59D2             
  596D  c8             RET Z                 
  596E  cd4f59         CALL 594F             
L09_5971:      ; vient de 09:598C, 09:599D
  5971  3aeec1         LD A,(C1EE)           
  5974  3289c0         LD (C089),A           ; _OP1
  5977  fe1f           CP 1F                 
  5979  2813           JR Z,598E             
  597B  2af8c1         LD HL,(C1F8)          
  597E  e5             PUSH HL               
  597F  f1             POP AF                
  5980  cdc63b         CALL 3BC6             
  5983  3809           JR C,598E             
  5985  7e             LD A,(HL)             
  5986  e61f           AND 1F                
  5988  fe15           CP 15                 
  598A  2008           JR NZ,5994            
  598C  18e3           JR 5971               

L09_598E:      ; vient de 09:5979, 09:5983
  598E  2101ff         LD HL,FF01            
  5991  228ac0         LD (C08A),HL          ; _OP1EXPM
L09_5994:      ; vient de 09:598A
  5994  cdd759         CALL 59D7             
  5997  2006           JR NZ,599F            
  5999  21fac1         LD HL,C1FA            
  599C  a6             AND (HL)              
  599D  28d2           JR Z,5971             
L09_599F:      ; vient de 09:5997
  599F  3afac1         LD A,(C1FA)           
  59A2  4f             LD C,A                
  59A3  cd655a         CALL 5A65             
L09_59A6:      ; vient de 09:59BF
  59A6  21efc1         LD HL,C1EF            
  59A9  cdc724         CALL 24C7             
  59AC  3009           JR NC,59B7            
  59AE  1b             DEC DE                
  59AF  1a             LD A,(DE)             
  59B0  13             INC DE                
  59B1  a1             AND C                 
  59B2  2803           JR Z,59B7             
  59B4  eb             EX DE,HL              
  59B5  180a           JR 59C1               

L09_59B7:      ; vient de 09:59AC, 09:59B2
  59B7  1a             LD A,(DE)             
  59B8  3c             INC A                 
  59B9  3c             INC A                 
  59BA  6f             LD L,A                
  59BB  2600           LD H,00               
  59BD  19             ADD HL,DE             
  59BE  eb             EX DE,HL              
  59BF  18e5           JR 59A6               

L09_59C1:      ; vient de 09:59B5
  59C1  118ac0         LD DE,C08A            ; adresse de _OP1EXPM
  59C4  cdc724         CALL 24C7             
  59C7  3803           JR C,59CC             
  59C9  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
L09_59CC:      ; vient de 09:59C7
  59CC  11efc1         LD DE,C1EF            
  59CF  cd2811         CALL 1128             ; _MOV18
L09_59D2:      ; partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) ; 10 références
  59D2  3af0c1         LD A,(C1F0)           
  59D5  3c             INC A                 
  59D6  c9             RET                   

L09_59D7:      ; partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) ; vient de 09:5994, 09:5A1C
  59D7  cd655a         CALL 5A65             
L09_59DA:      ; partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) ; vient de 09:57B3, 09:59EB
  59DA  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  59DD  cdc724         CALL 24C7             
  59E0  280b           JR Z,59ED             
  59E2  d8             RET C                 
  59E3  1a             LD A,(DE)             
  59E4  3c             INC A                 
  59E5  3c             INC A                 
  59E6  6f             LD L,A                
  59E7  2600           LD H,00               
  59E9  19             ADD HL,DE             
  59EA  eb             EX DE,HL              
  59EB  18ed           JR 59DA               

L09_59ED:      ; vient de 09:59E0
  59ED  1b             DEC DE                
  59EE  1a             LD A,(DE)             
  59EF  c9             RET                   

L09_59F0:      ; partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) ; vient de 09:5693, 09:56B0, 09:56C9, 09:56E1
  59F0  cd5f5a         CALL 5A5F             
  59F3  c8             RET Z                 
  59F4  cd4f59         CALL 594F             
L09_59F7:      ; vient de 09:5A10, 09:5A25
  59F7  3aeec1         LD A,(C1EE)           
  59FA  3289c0         LD (C089),A           ; _OP1
  59FD  fe1f           CP 1F                 
  59FF  2818           JR Z,5A19             
  5A01  2af8c1         LD HL,(C1F8)          
  5A04  e5             PUSH HL               
  5A05  f1             POP AF                
  5A06  cdf02c         CALL 2CF0             
  5A09  380e           JR C,5A19             
  5A0B  7e             LD A,(HL)             
  5A0C  e61f           AND 1F                
  5A0E  fe15           CP 15                 
  5A10  28e5           JR Z,59F7             
  5A12  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  5A15  fe41           CP 41                 
  5A17  3003           JR NC,5A1C            
L09_5A19:      ; vient de 09:59FF, 09:5A09
  5A19  cdaa16         CALL 16AA             
L09_5A1C:      ; vient de 09:5A17
  5A1C  cdd759         CALL 59D7             
  5A1F  2006           JR NZ,5A27            
  5A21  21fac1         LD HL,C1FA            
  5A24  a6             AND (HL)              
  5A25  28d0           JR Z,59F7             
L09_5A27:      ; vient de 09:5A1F
  5A27  3afac1         LD A,(C1FA)           
  5A2A  4f             LD C,A                
  5A2B  cd655a         CALL 5A65             
  5A2E  eb             EX DE,HL              
  5A2F  22b5c0         LD (C0B5),HL          ; _OP5
L09_5A32:      ; vient de 09:5A49
  5A32  11efc1         LD DE,C1EF            
  5A35  cdc724         CALL 24C7             
  5A38  3011           JR NC,5A4B            
  5A3A  2b             DEC HL                
  5A3B  7e             LD A,(HL)             
  5A3C  23             INC HL                
  5A3D  a1             AND C                 
  5A3E  2803           JR Z,5A43             
  5A40  22b5c0         LD (C0B5),HL          ; _OP5
L09_5A43:      ; vient de 09:5A3E
  5A43  5e             LD E,(HL)             
  5A44  1c             INC E                 
  5A45  1c             INC E                 
  5A46  1600           LD D,00               
  5A48  19             ADD HL,DE             
  5A49  18e7           JR 5A32               

L09_5A4B:      ; vient de 09:5A38
  5A4B  2ab5c0         LD HL,(C0B5)          ; _OP5
  5A4E  118ac0         LD DE,C08A            ; adresse de _OP1EXPM
  5A51  cdc724         CALL 24C7             
  5A54  3003           JR NC,5A59            
  5A56  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
L09_5A59:      ; vient de 09:5A54
  5A59  11efc1         LD DE,C1EF            
  5A5C  cd2811         CALL 1128             ; _MOV18
L09_5A5F:      ; partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) ; vient de 09:59F0
  5A5F  3af0c1         LD A,(C1F0)           
  5A62  fe40           CP 40                 
  5A64  c9             RET                   

L09_5A65:      ; partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) ; vient de 09:59A3, 09:59D7, 09:5A2B
  5A65  11985a         LD DE,5A98            
  5A68  fdcb087e       BIT 7,(IY+8)          
  5A6C  c8             RET Z                 
  5A6D  118f5c         LD DE,5C8F            
  5A70  c9             RET                   

L09_5A71:      ; partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) ; vient de 09:5639, 09:56EC, 09:5716
  5A71  cdd259         CALL 59D2             
  5A74  c8             RET Z                 
  5A75  cdbc3c         CALL 3CBC             
L09_5A78:      ; partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) ; vient de 09:56A2, 09:56EF, 09:5719, 09:5751
  5A78  97             SUB A                 
  5A79  3210c0         LD (C010),A           ; _curCol
  5A7C  3e05           LD A,05               
  5A7E  cdc83c         CALL 3CC8             ; _putmap
  5A81  c9             RET                   

L09_5A82:      ; partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) ; vient de 09:5699, 09:56B3, 09:56CF, 09:5705
  5A82  97             SUB A                 
  5A83  3210c0         LD (C010),A           ; _curCol
  5A86  3e20           LD A,20               
  5A88  cdc83c         CALL 3CC8             ; _putmap
  5A8B  c9             RET                   

L09_5A8C:      ; partie de l'écran liste des variables (VARS, CATALOG, MEM DELET) (contexte 09:54A8h) ; vient de 09:5568
  5A8C  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  5A8F  7e             LD A,(HL)             
  5A90  23             INC HL                
  5A91  cdbc55         CALL 55BC             
  5A94  af             XOR A                 
  5A95  77             LD (HL),A             
  5A96  c9             RET                   

  5A97  db FFh,01h,40h,04h,03h,41h,6Eh,73h,04h,02h,43h,63h,01h,05h

  5AA5  db "EStep"

  5AAA  db 04h,02h,47h,63h,04h,02h,4Dh,65h,02h,03h,4Dh,65h,64h,04h,02h,4Dh
  5ABA  db 6Eh,04h,02h,4Dh,70h,04h,02h,4Eh,61h,02h,05h

  5AC5  db "PRegC"

  5ACA  db 02h,05h

  5ACC  db "Qrtl1"

  5AD1  db 02h,05h

  5AD3  db "Qrtl3"

  5AD8  db 04h,02h,52h,63h,02h,05h

  5ADE  db "RegEq"

  5AE3  db 02h,02h,53h,78h,02h,02h,53h,79h,04h,08h

  5AED  db "TblStart"

  5AF5  db 02h,01h,61h,02h,01h,62h,04h,01h,63h,02h,04h

  5B00  db "corr"

  5B04  db 04h,05h

  5B06  db "dTime"

  5B0B  db 01h,06h

  5B0D  db "difTol"

  5B13  db 04h,01h,65h,04h,02h,65h,63h,02h,05h

  5B1C  db "fStat"

  5B21  db 01h,06h

  5B23  db "fldRes"

  5B29  db 04h,08h

  5B2B  db "fnIntErr"

  5B33  db 04h,01h,67h,04h,01h,68h,04h,01h,6Bh,04h,05h

  5B3E  db "lower"

  5B43  db 02h,04h

  5B45  db "maxX"

  5B49  db 02h,04h

  5B4B  db "maxY"

  5B4F  db 02h,04h

  5B51  db "minX"

  5B55  db 02h,04h

  5B57  db "minY"

  5B5B  db 02h,01h,6Eh,01h,04h

  5B60  db "tMax"

  5B64  db 01h,04h

  5B66  db "tMin"

  5B6A  db 01h,05h

  5B6C  db "tPlot"

  5B71  db 01h,05h

  5B73  db "tStep"

  5B78  db 04h,03h,74h,6Fh,6Ch,02h,06h

  5B7F  db "tolMet"

  5B85  db 04h,01h,75h,04h,05h

  5B8A  db "upper"

; table de pointeurs vers du code
  5B8F  dw 0504h        ; L00_0504
  5B91  dw 4678h        ; L09_4678
  5B93  dw 6361h        ; L09_6361
  5B95  dw 0174h        ; L00_0174

  5B97  db 04h

  5B98  db "xMax"

  5B9C  db 01h,04h

  5B9E  db "xMin"

  5BA2  db 01h,04h

  5BA4  db "xRes"

  5BA8  db 01h,04h

  5BAA  db "xScl"

  5BAE  db 02h,05h

  5BB0  db "xStat"

  5BB5  db 04h,05h

  5BB7  db "yFact"

  5BBC  db 01h,04h

  5BBE  db "yMax"

  5BC2  db 01h,04h

  5BC4  db "yMin"

  5BC8  db 01h,04h

  5BCA  db "yScl"

  5BCE  db 02h,05h

  5BD0  db "yStat"

  5BD5  db 01h,05h

  5BD7  db "ztMax"

  5BDC  db 01h,05h

  5BDE  db "ztMin"

  5BE3  db 01h,06h

  5BE5  db "ztPlot"

  5BEB  db 01h,06h

  5BED  db "ztStep"

  5BF3  db 01h,05h

  5BF5  db "zxMax"

  5BFA  db 01h,05h

  5BFC  db "zxMin"

  5C01  db 01h,05h

  5C03  db "zxRes"

  5C08  db 01h,05h

  5C0A  db "zxScl"

  5C0F  db 01h,05h

  5C11  db "zyMax"

  5C16  db 01h,05h

  5C18  db "zyMin"

  5C1D  db 01h,05h

  5C1F  db "zyScl"

  5C24  db 01h,05h,7Ah,C1h,4Dh,61h,78h,01h,05h,7Ah,C1h,4Dh,69h,6Eh,01h,06h
  5C34  db 7Ah,C1h

  5C36  db "Step"

  5C3A  db 04h,04h,BEh,54h,62h,6Ch,01h,02h,BEh,78h,01h,02h,BEh,79h,04h,01h
  5C4A  db BFh,04h,02h,C0h,30h,01h,04h,C1h,4Dh,61h,78h,01h,04h,C1h,4Dh,69h
  5C5A  db 6Eh,01h,05h,C1h

  5C5E  db "Step"

  5C62  db 04h,02h,C3h,30h,02h,02h,C6h,78h,02h,03h,C6h,78h,12h,02h,03h,C6h
  5C72  db 78h,79h,02h,02h,C6h,79h,02h,03h,C6h,79h,12h,02h,02h,C7h,78h,02h
  5C82  db 02h,C7h,79h,02h,01h,CBh,02h,01h,CCh,FFh,01h,FFh,FFh,01h,40h,FFh
  5C92  db 01h,FFh,C0h,07h,00h,00h,48h,80h,01h,80h,0Ah,80h,4Dh,80h,44h,80h
  5CA2  db 46h,80h,11h,80h,12h,80h,1Fh,01h,00h,80h,1Fh,02h,0Ch,80h,42h,80h
  5CB2  db 1Fh,25h,00h,00h

  5CB6  db "O%]%"

  5CBA  db A9h,25h,D5h,25h,FAh,25h,1Dh

  5CC1  db "&m&x&"

  5CC6  db 93h,26h,9Fh

  5CC9  db "&V'e'"

  5CCE  db C4h,27h

L09_5CD0:      ; fonction 1Ah de la page 09h : variable suivante dans l'ordre de XMIT : par familles de types, puis par ordre alphabétique ; retenue à la fin ; 6 références
  5CD0  3a89c0         LD A,(C089)           ; _OP1
  5CD3  fe16           CP 16                 
  5CD5  3810           JR C,5CE7             
  5CD7  fe1b           CP 1B                 
  5CD9  2829           JR Z,5D04             
  5CDB  3c             INC A                 
L09_5CDC:      ; vient de 09:5D17
  5CDC  3289c0         LD (C089),A           ; _OP1
  5CDF  21dcc0         LD HL,C0DC            
  5CE2  5f             LD E,A                
  5CE3  1600           LD D,00               
  5CE5  19             ADD HL,DE             
  5CE6  c9             RET                   

L09_5CE7:      ; vient de 09:5CD5
  5CE7  f5             PUSH AF               
  5CE8  af             XOR A                 
  5CE9  d601           SUB 01                
  5CEB  3e00           LD A,00               
  5CED  cdc63b         CALL 3BC6             
  5CF0  3019           JR NC,5D0B            
  5CF2  f1             POP AF                
  5CF3  cd3f5d         CALL 5D3F             
  5CF6  d8             RET C                 
  5CF7  3289c0         LD (C089),A           ; _OP1
  5CFA  c0             RET NZ                
L09_5CFB:      ; vient de 09:5D09
  5CFB  2600           LD H,00               
  5CFD  2e01           LD L,01               
  5CFF  228ac0         LD (C08A),HL          ; _OP1EXPM
  5D02  18cc           JR 5CD0               

L09_5D04:      ; vient de 09:5CD9
  5D04  3e0c           LD A,0C               
  5D06  3289c0         LD (C089),A           ; _OP1
  5D09  18f0           JR 5CFB               

L09_5D0B:      ; vient de 09:5CF0, 09:5D23
  5D0B  c1             POP BC                
  5D0C  c9             RET                   

L09_5D0D:      ; fonction 1Bh de la page 09h : variable précédente dans l'ordre de XMIT ; retenue au début ; vient de 09:45BC, 09:4C1B, 09:4E4D, 09:4FFF, 09:5D36
  5D0D  3a89c0         LD A,(C089)           ; _OP1
  5D10  fe17           CP 17                 
  5D12  3806           JR C,5D1A             
  5D14  2822           JR Z,5D38             
  5D16  3d             DEC A                 
  5D17  c3dc5c         JP 5CDC               

L09_5D1A:      ; vient de 09:5D12
  5D1A  f5             PUSH AF               
  5D1B  af             XOR A                 
  5D1C  c601           ADD A,01              
  5D1E  3e00           LD A,00               
  5D20  cdf02c         CALL 2CF0             
  5D23  d20b5d         JP NC,5D0B            
  5D26  f1             POP AF                
  5D27  cd885d         CALL 5D88             
  5D2A  d8             RET C                 
  5D2B  3289c0         LD (C089),A           ; _OP1
  5D2E  c0             RET NZ                
L09_5D2F:      ; vient de 09:5D3D
  5D2F  26f0           LD H,F0               
  5D31  2e01           LD L,01               
  5D33  228ac0         LD (C08A),HL          ; _OP1EXPM
  5D36  18d5           JR 5D0D               

L09_5D38:      ; vient de 09:5D14
  5D38  3e11           LD A,11               
  5D3A  3289c0         LD (C089),A           ; _OP1
  5D3D  18f0           JR 5D2F               

L09_5D3F:      ; famille qui suit A dans l'ordre de XMIT ; retenue après les chaînes ; vient de 09:5CF3
  5D3F  fe0c           CP 0C                 
  5D41  37             SCF                   
  5D42  c8             RET Z                 
  5D43  fe11           CP 11                 
  5D45  2007           JR NZ,5D4E            
  5D47  21f3c0         LD HL,C0F3            
  5D4A  3e17           LD A,17               
  5D4C  b7             OR A                  
  5D4D  c9             RET                   

L09_5D4E:      ; vient de 09:5D45
  5D4E  fe0a           CP 0A                 
  5D50  2820           JR Z,5D72             
  5D52  fe00           CP 00                 
  5D54  2003           JR NZ,5D59            
  5D56  3e01           LD A,01               
  5D58  c9             RET                   

L09_5D59:      ; vient de 09:5D54
  5D59  fe01           CP 01                 
  5D5B  2003           JR NZ,5D60            
  5D5D  3e0a           LD A,0A               
  5D5F  c9             RET                   

L09_5D60:      ; vient de 09:5D5B
  5D60  fe12           CP 12                 
  5D62  2003           JR NZ,5D67            
  5D64  3e06           LD A,06               
  5D66  c9             RET                   

L09_5D67:      ; vient de 09:5D62
  5D67  cdb02a         CALL 2AB0             
  5D6A  fe04           CP 04                 
  5D6C  2804           JR Z,5D72             
  5D6E  fe02           CP 02                 
  5D70  2004           JR NZ,5D76            
L09_5D72:      ; vient de 09:5D50, 09:5D6C
  5D72  d602           SUB 02                
  5D74  bf             CP A                  
  5D75  c9             RET                   

L09_5D76:      ; vient de 09:5D70
  5D76  fe06           CP 06                 
  5D78  2003           JR NZ,5D7D            
  5D7A  3e0d           LD A,0D               
  5D7C  c9             RET                   

L09_5D7D:      ; vient de 09:5D78
  5D7D  fe0d           CP 0D                 
  5D7F  2003           JR NZ,5D84            
  5D81  3e04           LD A,04               
  5D83  c9             RET                   

L09_5D84:      ; vient de 09:5D7F
  5D84  af             XOR A                 
  5D85  3e11           LD A,11               
  5D87  c9             RET                   

L09_5D88:      ; famille qui précède A dans l'ordre de XMIT ; retenue avant les programmes ; vient de 09:5D27
  5D88  fe12           CP 12                 
  5D8A  37             SCF                   
  5D8B  c8             RET Z                 
  5D8C  fe0c           CP 0C                 
  5D8E  2007           JR NZ,5D97            
  5D90  21f7c0         LD HL,C0F7            
  5D93  3e1b           LD A,1B               
  5D95  b7             OR A                  
  5D96  c9             RET                   

L09_5D97:      ; vient de 09:5D8E
  5D97  fe0a           CP 0A                 
  5D99  2003           JR NZ,5D9E            
  5D9B  3e01           LD A,01               
  5D9D  c9             RET                   

L09_5D9E:      ; vient de 09:5D99
  5D9E  fe00           CP 00                 
  5DA0  2819           JR Z,5DBB             
  5DA2  fe01           CP 01                 
  5DA4  2003           JR NZ,5DA9            
  5DA6  3e00           LD A,00               
  5DA8  c9             RET                   

L09_5DA9:      ; vient de 09:5DA4
  5DA9  fe11           CP 11                 
  5DAB  2003           JR NZ,5DB0            
  5DAD  3e08           LD A,08               
  5DAF  c9             RET                   

L09_5DB0:      ; vient de 09:5DAB
  5DB0  cdb02a         CALL 2AB0             
  5DB3  fe02           CP 02                 
  5DB5  2804           JR Z,5DBB             
  5DB7  fe08           CP 08                 
  5DB9  2004           JR NZ,5DBF            
L09_5DBB:      ; vient de 09:5DA0, 09:5DB5
  5DBB  c602           ADD A,02              
  5DBD  bf             CP A                  
  5DBE  c9             RET                   

L09_5DBF:      ; vient de 09:5DB9
  5DBF  fe04           CP 04                 
  5DC1  2003           JR NZ,5DC6            
  5DC3  3e0d           LD A,0D               
  5DC5  c9             RET                   

L09_5DC6:      ; vient de 09:5DC1
  5DC6  fe0d           CP 0D                 
  5DC8  2003           JR NZ,5DCD            
  5DCA  3e06           LD A,06               
  5DCC  c9             RET                   

L09_5DCD:      ; vient de 09:5DC8
  5DCD  af             XOR A                 
  5DCE  3e12           LD A,12               
  5DD0  c9             RET                   

L09_5DD1:      ; recule le curseur d'un caractère dans le tampon ; vient de 00:3A82, 09:5F7D, 09:61D1
  5DD1  cd2d5f         CALL 5F2D             
  5DD4  c8             RET Z                 
  5DD5  cdd718         CALL 18D7             ; _dec_ptr_ahl
  5DD8  cd382d         CALL 2D38             
  5DDB  cd211c         CALL 1C21             ; _GETB_AHL
  5DDE  c5             PUSH BC               
  5DDF  4f             LD C,A                
  5DE0  cdfe62         CALL 62FE             
  5DE3  cdd718         CALL 18D7             ; _dec_ptr_ahl
  5DE6  cd9a2b         CALL 2B9A             
  5DE9  cd8018         CALL 1880             ; _load_ram_ahl
  5DEC  71             LD (HL),C             
  5DED  f601           OR 01                 
  5DEF  79             LD A,C                
  5DF0  c1             POP BC                
  5DF1  c9             RET                   

L09_5DF2:      ; avance le curseur d'un caractère dans le tampon ; vient de 00:2C06, 09:5F99, 09:600F, 09:60B9, 09:61DA
  5DF2  cd885e         CALL 5E88             
  5DF5  c8             RET Z                 
  5DF6  cdd718         CALL 18D7             ; _dec_ptr_ahl
  5DF9  cd211c         CALL 1C21             ; _GETB_AHL
  5DFC  c5             PUSH BC               
  5DFD  4f             LD C,A                
  5DFE  cd1363         CALL 6313             
  5E01  cd0c5e         CALL 5E0C             
  5E04  79             LD A,C                
  5E05  c1             POP BC                
  5E06  c9             RET                   

L09_5E07:      ; insère le caractère A au curseur du tampon d'édition ; Z s'il n'y a plus de place ; vient de 00:2C00, 09:6024, 09:60BF, 09:60FE
  5E07  4f             LD C,A                
  5E08  cd175f         CALL 5F17             
  5E0B  c8             RET Z                 
L09_5E0C:      ; vient de 09:5E01, 09:5E7F
  5E0C  cdce18         CALL 18CE             ; _inc_ptr_ahl
  5E0F  cd382d         CALL 2D38             
  5E12  cdd718         CALL 18D7             ; _dec_ptr_ahl
  5E15  cd8018         CALL 1880             ; _load_ram_ahl
  5E18  71             LD (HL),C             
  5E19  c9             RET                   

L09_5E1A:      ; vient de 00:2D26
  5E1A  c5             PUSH BC               
  5E1B  d5             PUSH DE               
  5E1C  e5             PUSH HL               
  5E1D  f5             PUSH AF               
  5E1E  3a7ec3         LD A,(C37E)           
  5E21  2a7fc3         LD HL,(C37F)          
  5E24  ed5b60d0       LD DE,(D060)          
  5E28  cd0701         CALL 0107             
  5E2B  2811           JR Z,5E3E             
  5E2D  cdce18         CALL 18CE             ; _inc_ptr_ahl
  5E30  cd6b5e         CALL 5E6B             
  5E33  cdd718         CALL 18D7             ; _dec_ptr_ahl
  5E36  d1             POP DE                
  5E37  cd8018         CALL 1880             ; _load_ram_ahl
  5E3A  72             LD (HL),D             
  5E3B  bf             CP A                  
  5E3C  1802           JR 5E40               

L09_5E3E:      ; vient de 09:5E2B
  5E3E  d1             POP DE                
  5E3F  37             SCF                   
L09_5E40:      ; vient de 09:5E3C
  5E40  e1             POP HL                
  5E41  d1             POP DE                
  5E42  c1             POP BC                
  5E43  c9             RET                   

L09_5E44:      ; vient de 00:2ABC
  5E44  3a7ec3         LD A,(C37E)           
  5E47  2a7fc3         LD HL,(C37F)          
L09_5E4A:      ; vient de 09:5E66
  5E4A  f5             PUSH AF               
  5E4B  ed5b60d0       LD DE,(D060)          
  5E4F  cd0701         CALL 0107             
  5E52  2814           JR Z,5E68             
  5E54  0a             LD A,(BC)             
  5E55  03             INC BC                
  5E56  b7             OR A                  
  5E57  2810           JR Z,5E69             
  5E59  57             LD D,A                
  5E5A  f1             POP AF                
  5E5B  f5             PUSH AF               
  5E5C  e5             PUSH HL               
  5E5D  cd8018         CALL 1880             ; _load_ram_ahl
  5E60  72             LD (HL),D             
  5E61  e1             POP HL                
  5E62  f1             POP AF                
  5E63  cdce18         CALL 18CE             ; _inc_ptr_ahl
  5E66  18e2           JR 5E4A               

L09_5E68:      ; vient de 09:5E52
  5E68  37             SCF                   
L09_5E69:      ; vient de 09:5E57
  5E69  d1             POP DE                
  5E6A  7a             LD A,D                
L09_5E6B:      ; vient de 09:5E30
  5E6B  227fc3         LD (C37F),HL          
  5E6E  327ec3         LD (C37E),A           
  5E71  c9             RET                   

L09_5E72:      ; remplace par A le caractère qui suit le curseur ; vient de 00:2BFA, 09:60E4
  5E72  4f             LD C,A                
  5E73  cd0c63         CALL 630C             
  5E76  47             LD B,A                
  5E77  eb             EX DE,HL              
  5E78  cd1363         CALL 6313             
  5E7B  cd261c         CALL 1C26             
  5E7E  c8             RET Z                 
  5E7F  cd0c5e         CALL 5E0C             
  5E82  cd885e         CALL 5E88             
  5E85  f601           OR 01                 
  5E87  c9             RET                   

L09_5E88:      ; efface le caractère qui suit le curseur (D05Fh avance) ; vient de 00:30AA, 09:5DF2, 09:5E82, 09:629C
  5E88  cdfe62         CALL 62FE             
  5E8B  ed5b63d0       LD DE,(D063)          
  5E8F  cd0701         CALL 0107             
  5E92  c8             RET Z                 
  5E93  cdce18         CALL 18CE             ; _inc_ptr_ahl
  5E96  cd9a2b         CALL 2B9A             
  5E99  feff           CP FF                 
  5E9B  c9             RET                   

L09_5E9C:      ; lit le caractère qui suit le curseur ; Z en fin de texte ; 7 références
  5E9C  cdfe62         CALL 62FE             
  5E9F  ed5b63d0       LD DE,(D063)          
  5EA3  cd0701         CALL 0107             
  5EA6  c8             RET Z                 
  5EA7  cd211c         CALL 1C21             ; _GETB_AHL
  5EAA  67             LD H,A                
  5EAB  f601           OR 01                 
  5EAD  7c             LD A,H                
  5EAE  c9             RET                   

L09_5EAF:      ; porte le curseur à la fin du tampon ; vient de 00:2BA0, 09:629F, 09:62D4
  5EAF  cd325f         CALL 5F32             
  5EB2  b7             OR A                  
  5EB3  ed52           SBC HL,DE             
  5EB5  c8             RET Z                 
  5EB6  af             XOR A                 
  5EB7  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  5EBA  cd1363         CALL 6313             
L09_5EBD:      ; vient de 09:621F
  5EBD  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  5EC0  cdfe62         CALL 62FE             
  5EC3  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  5EC6  cd643d         CALL 3D64             ; _mm_ldir
  5EC9  cd1235         CALL 3512             
  5ECC  cd9a2b         CALL 2B9A             
  5ECF  cdfc35         CALL 35FC             
  5ED2  cd382d         CALL 2D38             
  5ED5  c9             RET                   

L09_5ED6:      ; ouvre l'édition de la variable nommée dans OP1, curseur après son texte ; vient de 00:30D4, 09:61E6
  5ED6  d7             RST 10                
L09_5ED7:      ; vient de 00:29D2, 09:6291
  5ED7  cd2262         CALL 6222             
  5EDA  cdec36         CALL 36EC             
  5EDD  cd7a62         CALL 627A             
L09_5EE0:      ; ramène le curseur au début du tampon ; vient de 00:2BDC, 09:6004, 09:62B9
  5EE0  2a5dd0         LD HL,(D05D)          
  5EE3  ed5b5ad0       LD DE,(D05A)          
  5EE7  b7             OR A                  
  5EE8  ed52           SBC HL,DE             
  5EEA  c8             RET Z                 
  5EEB  af             XOR A                 
  5EEC  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  5EEF  cd1363         CALL 6313             
  5EF2  cdd718         CALL 18D7             ; _dec_ptr_ahl
  5EF5  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  5EF8  cdfe62         CALL 62FE             
  5EFB  cdd718         CALL 18D7             ; _dec_ptr_ahl
  5EFE  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  5F01  cd403d         CALL 3D40             ; _mm_lddr
  5F04  cd1235         CALL 3512             
  5F07  cdce18         CALL 18CE             ; _inc_ptr_ahl
  5F0A  cd382d         CALL 2D38             
  5F0D  cdfc35         CALL 35FC             
  5F10  cdce18         CALL 18CE             ; _inc_ptr_ahl
  5F13  cd9a2b         CALL 2B9A             
  5F16  c9             RET                   

L09_5F17:      ; Z si le trou du tampon est plein ; vient de 00:3C56, 09:5E08
  5F17  cdfe62         CALL 62FE             
  5F1A  c5             PUSH BC               
  5F1B  cd205f         CALL 5F20             
  5F1E  c1             POP BC                
  5F1F  c9             RET                   

L09_5F20:      ; vient de 09:5F1B, 09:5F30
  5F20  eb             EX DE,HL              
  5F21  47             LD B,A                
  5F22  cd1363         CALL 6313             
  5F25  cd261c         CALL 1C26             
  5F28  c9             RET                   

L09_5F29:      ; Z si le tampon d'édition est vide ; vient de 00:306E, 09:5360
  5F29  cd325f         CALL 5F32             
  5F2C  c0             RET NZ                
L09_5F2D:      ; Z si le curseur est au début du tampon ; vient de 00:3E7E, 09:5DD1, 09:5F60, 09:6040, 09:605E
  5F2D  cd0563         CALL 6305             
  5F30  18ee           JR 5F20               

L09_5F32:      ; Z si le curseur est à la fin du tampon ; vient de 00:3C5C, 09:5EAF, 09:5F29, 09:60F8
  5F32  cdfe62         CALL 62FE             
  5F35  eb             EX DE,HL              
  5F36  47             LD B,A                
  5F37  cd0c63         CALL 630C             
  5F3A  cd261c         CALL 1C26             
  5F3D  c9             RET                   

L09_5F3E:      ; vide le tampon d'édition ; vient de 00:30BC, 09:5374, 09:6202
  5F3E  f5             PUSH AF               
  5F3F  cd0563         CALL 6305             
  5F42  cd382d         CALL 2D38             
  5F45  cd0c63         CALL 630C             
  5F48  cd9a2b         CALL 2B9A             
  5F4B  f1             POP AF                
  5F4C  c9             RET                   

L09_5F4D:      ; touche début de ligne : recule jusqu'après le D6h précédent ; vient de 00:3098
  5F4D  fdcb0596       RES 2,(IY+5)          ; textScrolled (textflags)
L09_5F51:      ; vient de 09:5F63
  5F51  cd765f         CALL 5F76             
  5F54  cd1363         CALL 6313             
  5F57  cdd718         CALL 18D7             ; _dec_ptr_ahl
  5F5A  cd211c         CALL 1C21             ; _GETB_AHL
  5F5D  fed6           CP D6                 
  5F5F  c8             RET Z                 
  5F60  cd2d5f         CALL 5F2D             
  5F63  20ec           JR NZ,5F51            
  5F65  c9             RET                   

L09_5F66:      ; touche fin de ligne : avance jusqu'au D6h suivant ; vient de 00:309E
  5F66  fdcb0596       RES 2,(IY+5)          ; textScrolled (textflags)
L09_5F6A:      ; vient de 09:5F73
  5F6A  cd925f         CALL 5F92             
  5F6D  cd9c5e         CALL 5E9C             
  5F70  c8             RET Z                 
  5F71  fed6           CP D6                 
  5F73  20f5           JR NZ,5F6A            
  5F75  c9             RET                   

L09_5F76:      ; touche gauche : recule d'un caractère dans le tampon et à l'écran ; vient de 00:2BE2, 00:3080, 09:5F51, 09:5FAC
  5F76  c5             PUSH BC               
  5F77  d5             PUSH DE               
  5F78  e5             PUSH HL               
  5F79  fdcb05a6       RES 4,(IY+5)          ; textflags
  5F7D  cdd15d         CALL 5DD1             
  5F80  281d           JR Z,5F9F             
  5F82  fdcb0596       RES 2,(IY+5)          ; textScrolled (textflags)
  5F86  cd8e3a         CALL 3A8E             
  5F89  fdcb0556       BIT 2,(IY+5)          ; textScrolled (textflags)
  5F8D  c41261         CALL NZ,6112          
  5F90  180d           JR 5F9F               

L09_5F92:      ; touche droite : avance d'un caractère dans le tampon et à l'écran ; vient de 00:2BE8, 00:3086, 09:5F6A, 09:5FE3
  5F92  c5             PUSH BC               
  5F93  d5             PUSH DE               
  5F94  e5             PUSH HL               
  5F95  fdcb05a6       RES 4,(IY+5)          ; textflags
  5F99  cdf25d         CALL 5DF2             
  5F9C  c4e960         CALL NZ,60E9          
L09_5F9F:      ; vient de 09:5F80, 09:5F90
  5F9F  e1             POP HL                
  5FA0  d1             POP DE                
  5FA1  c1             POP BC                
  5FA2  c9             RET                   

L09_5FA3:      ; touche haut : recule jusqu'à la même colonne de la ligne d'écran précédente ; vient de 00:2B82, 00:308C
  5FA3  fdcb0596       RES 2,(IY+5)          ; textScrolled (textflags)
  5FA7  ed4b0fc0       LD BC,(C00F)          ; _curRow
  5FAB  04             INC B                 
L09_5FAC:      ; vient de 09:5FD7
  5FAC  cd765f         CALL 5F76             
  5FAF  3a0fc0         LD A,(C00F)           ; _curRow
  5FB2  b9             CP C                  
  5FB3  3807           JR C,5FBC             
  5FB5  fdcb0556       BIT 2,(IY+5)          ; textScrolled (textflags)
  5FB9  2812           JR Z,5FCD             
  5FBB  0c             INC C                 
L09_5FBC:      ; vient de 09:5FB3
  5FBC  3a10c0         LD A,(C010)           ; _curCol
  5FBF  b8             CP B                  
  5FC0  d8             RET C                 
  5FC1  cd1363         CALL 6313             
  5FC4  cdd718         CALL 18D7             ; _dec_ptr_ahl
  5FC7  cd211c         CALL 1C21             ; _GETB_AHL
  5FCA  fed6           CP D6                 
  5FCC  c8             RET Z                 
L09_5FCD:      ; vient de 09:5FB9
  5FCD  2a5dd0         LD HL,(D05D)          
  5FD0  ed5b5ad0       LD DE,(D05A)          
  5FD4  cd0701         CALL 0107             
  5FD7  20d3           JR NZ,5FAC            
  5FD9  c9             RET                   

L09_5FDA:      ; touche bas : avance jusqu'à la même colonne de la ligne d'écran suivante ; vient de 00:2B88, 00:3092
  5FDA  fdcb0596       RES 2,(IY+5)          ; textScrolled (textflags)
  5FDE  ed4b0fc0       LD BC,(C00F)          ; _curRow
  5FE2  0c             INC C                 
L09_5FE3:      ; vient de 09:6001
  5FE3  cd925f         CALL 5F92             
  5FE6  3a0fc0         LD A,(C00F)           ; _curRow
  5FE9  b9             CP C                  
  5FEA  3007           JR NC,5FF3            
  5FEC  fdcb0556       BIT 2,(IY+5)          ; textScrolled (textflags)
  5FF0  280c           JR Z,5FFE             
  5FF2  0d             DEC C                 
L09_5FF3:      ; vient de 09:5FEA
  5FF3  3a10c0         LD A,(C010)           ; _curCol
  5FF6  b8             CP B                  
  5FF7  d0             RET NC                
  5FF8  cd9c5e         CALL 5E9C             
  5FFB  fed6           CP D6                 
  5FFD  c8             RET Z                 
L09_5FFE:      ; vient de 09:5FF0
  5FFE  cd9c5e         CALL 5E9C             
  6001  20e0           JR NZ,5FE3            
  6003  c9             RET                   

L09_6004:      ; vient de 00:30E0
  6004  cde05e         CALL 5EE0             
  6007  ed4b84c3       LD BC,(C384)          
L09_600B:      ; vient de 09:6018
  600B  79             LD A,C                
  600C  b0             OR B                  
  600D  280b           JR Z,601A             
  600F  cdf25d         CALL 5DF2             
  6012  2806           JR Z,601A             
  6014  cdb63f         CALL 3FB6             ; _putc
  6017  0b             DEC BC                
  6018  18f1           JR 600B               

L09_601A:      ; vient de 09:600D, 09:6012
  601A  c36061         JP 6160               

L09_601D:      ; insère au curseur une chaîne terminée par 0, en l'affichant ; vient de 00:29D8
  601D  f5             PUSH AF               
L09_601E:      ; vient de 09:602E
  601E  7e             LD A,(HL)             
  601F  23             INC HL                
  6020  b7             OR A                  
  6021  280d           JR Z,6030             
  6023  e5             PUSH HL               
  6024  cd075e         CALL 5E07             
  6027  e1             POP HL                
  6028  2806           JR Z,6030             
  602A  79             LD A,C                
  602B  cdb63f         CALL 3FB6             ; _putc
  602E  18ee           JR 601E               

L09_6030:      ; vient de 09:6021, 09:6028
  6030  f1             POP AF                
  6031  c9             RET                   

L09_6032:      ; NZ si le caractère avant le curseur termine un nom ou un nombre et que le texte inséré demande un espace ; vient de 00:2BF4, 09:60AA
  6032  21f5c3         LD HL,C3F5            
  6035  cb66           BIT 4,(HL)            
  6037  c8             RET Z                 
  6038  cb5e           BIT 3,(HL)            
  603A  2813           JR Z,604F             
  603C  fdcb10a6       RES 4,(IY+16)         
  6040  cd2d5f         CALL 5F2D             
  6043  c8             RET Z                 
  6044  cdd718         CALL 18D7             ; _dec_ptr_ahl
  6047  cd211c         CALL 1C21             ; _GETB_AHL
  604A  fe05           CP 05                 
  604C  201a           JR NZ,6068            
  604E  c9             RET                   

L09_604F:      ; vient de 09:603A
  604F  cba6           RES 4,(HL)            
  6051  cb6e           BIT 5,(HL)            
  6053  2009           JR NZ,605E            
  6055  cb76           BIT 6,(HL)            
  6057  2805           JR Z,605E             
  6059  cbb6           RES 6,(HL)            
  605B  cbee           SET 5,(HL)            
  605D  c9             RET                   

L09_605E:      ; vient de 09:6053, 09:6057
  605E  cd2d5f         CALL 5F2D             
  6061  c8             RET Z                 
  6062  cdd718         CALL 18D7             ; _dec_ptr_ahl
  6065  cd211c         CALL 1C21             ; _GETB_AHL
L09_6068:      ; vient de 09:604C
  6068  fe01           CP 01                 
  606A  383b           JR C,60A7             
  606C  fe04           CP 04                 
  606E  d8             RET C                 
  606F  fe0a           CP 0A                 
  6071  3834           JR C,60A7             
  6073  fe10           CP 10                 
  6075  d8             RET C                 
  6076  fe30           CP 30                 
  6078  382d           JR C,60A7             
  607A  fe3a           CP 3A                 
  607C  d8             RET C                 
  607D  fe41           CP 41                 
  607F  3826           JR C,60A7             
  6081  fe5b           CP 5B                 
  6083  d8             RET C                 
  6084  fe61           CP 61                 
  6086  381f           JR C,60A7             
  6088  fe7b           CP 7B                 
  608A  d8             RET C                 
  608B  fe8a           CP 8A                 
  608D  3818           JR C,60A7             
  608F  feb5           CP B5                 
  6091  d8             RET C                 
  6092  febb           CP BB                 
  6094  3811           JR C,60A7             
  6096  fec4           CP C4                 
  6098  d8             RET C                 
  6099  fec5           CP C5                 
  609B  380a           JR C,60A7             
  609D  fecb           CP CB                 
  609F  d8             RET C                 
  60A0  fed3           CP D3                 
  60A2  3803           JR C,60A7             
  60A4  fed6           CP D6                 
  60A6  d8             RET C                 
L09_60A7:      ; 9 références
  60A7  97             SUB A                 
  60A8  c9             RET                   

L09_60A9:      ; insère un espace avant un mot qui suivrait un nom ou un nombre ; vient de 00:30C8
  60A9  f5             PUSH AF               
  60AA  cd3260         CALL 6032             
  60AD  2822           JR Z,60D1             
  60AF  0e20           LD C,20               
  60B1  cd9c5e         CALL 5E9C             
  60B4  2808           JR Z,60BE             
  60B6  b9             CP C                  
  60B7  2005           JR NZ,60BE            
  60B9  cdf25d         CALL 5DF2             
  60BC  180f           JR 60CD               

L09_60BE:      ; vient de 09:60B4, 09:60B7
  60BE  79             LD A,C                
  60BF  cd075e         CALL 5E07             
  60C2  280d           JR Z,60D1             
  60C4  79             LD A,C                
  60C5  cdb63f         CALL 3FB6             ; _putc
  60C8  cd6061         CALL 6160             
  60CB  f1             POP AF                
  60CC  c9             RET                   

L09_60CD:      ; vient de 09:60BC
  60CD  79             LD A,C                
  60CE  cdb63f         CALL 3FB6             ; _putc
L09_60D1:      ; vient de 09:60AD, 09:60C2
  60D1  f1             POP AF                
  60D2  c9             RET                   

L09_60D3:      ; frappe le caractère A : insertion (avec les caractères en attente) ou remplacement, puis affichage ; vient de 00:2B94, 00:30CE
  60D3  4f             LD C,A                
  60D4  fdcb0566       BIT 4,(IY+5)          ; textflags
  60D8  201d           JR NZ,60F7            
  60DA  cd9c5e         CALL 5E9C             
  60DD  2804           JR Z,60E3             
  60DF  fed6           CP D6                 
  60E1  2814           JR Z,60F7             
L09_60E3:      ; vient de 09:60DD
  60E3  79             LD A,C                
  60E4  cd725e         CALL 5E72             
  60E7  c8             RET Z                 
  60E8  79             LD A,C                
L09_60E9:      ; vient de 09:5F9C
  60E9  fdcb0596       RES 2,(IY+5)          ; textScrolled (textflags)
  60ED  cdb63f         CALL 3FB6             ; _putc
  60F0  fdcb0556       BIT 2,(IY+5)          ; textScrolled (textflags)
  60F4  206a           JR NZ,6160            
  60F6  c9             RET                   

L09_60F7:      ; vient de 09:60D8, 09:60E1
  60F7  c5             PUSH BC               
  60F8  cd325f         CALL 5F32             
  60FB  c1             POP BC                
  60FC  f5             PUSH AF               
L09_60FD:      ; vient de 09:610A
  60FD  79             LD A,C                
  60FE  cd075e         CALL 5E07             
  6101  280d           JR Z,6110             
  6103  79             LD A,C                
  6104  cdb63f         CALL 3FB6             ; _putc
  6107  cdb104         CALL 04B1             
  610A  38f1           JR C,60FD             
  610C  f1             POP AF                
  610D  2051           JR NZ,6160            
  610F  c9             RET                   

L09_6110:      ; vient de 09:6101
  6110  f1             POP AF                
  6111  c9             RET                   

L09_6112:      ; vient de 09:5F8D
  6112  2a0fc0         LD HL,(C00F)          ; _curRow
  6115  e5             PUSH HL               
  6116  ed5b5ad0       LD DE,(D05A)          
  611A  3af2c3         LD A,(C3F2)           
  611D  f5             PUSH AF               
  611E  fdcb0d96       RES 2,(IY+13)         ; appAutoScroll (appflags)
  6122  cd1363         CALL 6313             
  6125  f5             PUSH AF               
L09_6126:      ; vient de 09:6154
  6126  cd0701         CALL 0107             
  6129  201c           JR NZ,6147            
  612B  97             SUB A                 
  612C  3210c0         LD (C010),A           ; _curCol
  612F  3ab4c1         LD A,(C1B4)           
  6132  fe08           CP 08                 
  6134  2005           JR NZ,613B            
  6136  cd0d01         CALL 010D             
  6139  181b           JR 6156               

L09_613B:      ; vient de 09:6134
  613B  fe15           CP 15                 
  613D  2017           JR NZ,6156            
  613F  2124c3         LD HL,C324            
  6142  cdd03d         CALL 3DD0             ; _puts
  6145  180f           JR 6156               

L09_6147:      ; vient de 09:6129
  6147  f1             POP AF                
  6148  cdd718         CALL 18D7             ; _dec_ptr_ahl
  614B  f5             PUSH AF               
  614C  e5             PUSH HL               
  614D  cd211c         CALL 1C21             ; _GETB_AHL
  6150  cd8e3a         CALL 3A8E             
  6153  e1             POP HL                
  6154  38d0           JR C,6126             
L09_6156:      ; vient de 09:6139, 09:613D, 09:6145, 09:6198
  6156  f1             POP AF                
  6157  d1             POP DE                
  6158  fd720d         LD (IY+13),D          
  615B  e1             POP HL                
  615C  220fc0         LD (C00F),HL          ; _curRow
  615F  c9             RET                   

L09_6160:      ; réécrit à l'écran le texte qui suit le curseur, puis efface la fin de la zone de texte ; vient de 00:30B0, 09:601A, 09:60C8, 09:60F4, 09:610D
  6160  2a0fc0         LD HL,(C00F)          ; _curRow
  6163  e5             PUSH HL               
  6164  3a3ed1         LD A,(D13E)           
  6167  4f             LD C,A                
  6168  cdfe62         CALL 62FE             
  616B  ed5b63d0       LD DE,(D063)          
  616F  47             LD B,A                
  6170  3af2c3         LD A,(C3F2)           
  6173  f5             PUSH AF               
  6174  fdcb0d96       RES 2,(IY+13)         ; appAutoScroll (appflags)
  6178  78             LD A,B                
L09_6179:      ; vient de 09:6191
  6179  f5             PUSH AF               
  617A  e5             PUSH HL               
  617B  cd0701         CALL 0107             
  617E  2813           JR Z,6193             
  6180  cd211c         CALL 1C21             ; _GETB_AHL
  6183  cdb63f         CALL 3FB6             ; _putc
  6186  3a0fc0         LD A,(C00F)           ; _curRow
  6189  b9             CP C                  
  618A  300b           JR NC,6197            
  618C  e1             POP HL                
  618D  f1             POP AF                
  618E  cdce18         CALL 18CE             ; _inc_ptr_ahl
  6191  18e6           JR 6179               

L09_6193:      ; vient de 09:617E
  6193  cdc23c         CALL 3CC2             
  6196  37             SCF                   
L09_6197:      ; vient de 09:618A
  6197  d1             POP DE                
  6198  18bc           JR 6156               

L09_619A:      ; vient de 00:2B5E
  619A  3a10c0         LD A,(C010)           ; _curCol
  619D  f5             PUSH AF               
  619E  ed5b63d0       LD DE,(D063)          
  61A2  cdfe62         CALL 62FE             
L09_61A5:      ; vient de 09:61C0
  61A5  f5             PUSH AF               
  61A6  e5             PUSH HL               
  61A7  cd0701         CALL 0107             
  61AA  281b           JR Z,61C7             
  61AC  cd211c         CALL 1C21             ; _GETB_AHL
  61AF  67             LD H,A                
  61B0  3a10c0         LD A,(C010)           ; _curCol
  61B3  fe14           CP 14                 
  61B5  280b           JR Z,61C2             
  61B7  7c             LD A,H                
  61B8  cdb63f         CALL 3FB6             ; _putc
  61BB  e1             POP HL                
  61BC  f1             POP AF                
  61BD  cdce18         CALL 18CE             ; _inc_ptr_ahl
  61C0  18e3           JR 61A5               

L09_61C2:      ; vient de 09:61B5
  61C2  cdc83c         CALL 3CC8             ; _putmap
  61C5  1803           JR 61CA               

L09_61C7:      ; vient de 09:61AA
  61C7  cdb63c         CALL 3CB6             
L09_61CA:      ; vient de 09:61C5
  61CA  e1             POP HL                
  61CB  f1             POP AF                
  61CC  f1             POP AF                
  61CD  3210c0         LD (C010),A           ; _curCol
  61D0  c9             RET                   

L09_61D1:      ; recule jusqu'au début du tampon en reculant à l'écran ; vient de 00:30B6, 09:536E, 09:61D8, 09:61FC
  61D1  cdd15d         CALL 5DD1             
  61D4  c8             RET Z                 
  61D5  cd8e3a         CALL 3A8E             
  61D8  18f7           JR 61D1               

L09_61DA:      ; avance jusqu'à la fin du tampon en affichant le texte ; vient de 00:3068, 09:61E1
  61DA  cdf25d         CALL 5DF2             
  61DD  c8             RET Z                 
  61DE  cdb63f         CALL 3FB6             ; _putc
  61E1  18f7           JR 61DA               

L09_61E3:      ; ouvre la ligne de saisie ! de l'écran de calcul et remet le curseur à la position D057h ; vient de 00:29DE
  61E3  cda016         CALL 16A0             
  61E6  cdd65e         CALL 5ED6             
  61E9  cd0c63         CALL 630C             
  61EC  cd3a62         CALL 623A             
  61EF  3024           JR NC,6215            
  61F1  2a60d0         LD HL,(D060)          
  61F4  cd0701         CALL 0107             
  61F7  281c           JR Z,6215             
  61F9  cd1562         CALL 6215             
  61FC  cdd161         CALL 61D1             
  61FF  cdc23c         CALL 3CC2             
  6202  cd3e5f         CALL 5F3E             
  6205  fdcb0cee       SET 5,(IY+12)         ; curflags
  6209  cd5902         CALL 0259             
  620C  cd0563         CALL 6305             
  620F  cd7a62         CALL 627A             
  6212  c3cd0e         JP 0ECD               

L09_6215:      ; vient de 09:61EF, 09:61F7, 09:61F9
  6215  2a57d0         LD HL,(D057)          
  6218  af             XOR A                 
  6219  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  621C  cd0563         CALL 6305             
  621F  c3bd5e         JP 5EBD               

L09_6222:      ; prépare l'édition d'une variable : mémoire libre prêtée, début du tampon en D059h ; vient de 09:5ED7, 09:6277
  6222  78             LD A,B                
  6223  cd9e2a         CALL 2A9E             
  6226  fdcb01d6       SET 2,(IY+1)          
  622A  cdf836         CALL 36F8             
  622D  cdce18         CALL 18CE             ; _inc_ptr_ahl
  6230  cdce18         CALL 18CE             ; _inc_ptr_ahl
L09_6233:      ; range A et HL, trois octets, en D059h ; vient de 00:2D32
  6233  3259d0         LD (D059),A           
  6236  225ad0         LD (D05A),HL          
  6239  c9             RET                   

L09_623A:      ; fixe la fin du trou et du texte d'une édition qui s'ouvre ; vient de 09:61EC, 09:627D
  623A  eb             EX DE,HL              
  623B  47             LD B,A                
  623C  cdd436         CALL 36D4             
  623F  cdd718         CALL 18D7             ; _dec_ptr_ahl
  6242  cdd718         CALL 18D7             ; _dec_ptr_ahl
  6245  cd261c         CALL 1C26             
  6248  d8             RET C                 
  6249  c5             PUSH BC               
  624A  d5             PUSH DE               
  624B  f5             PUSH AF               
  624C  e5             PUSH HL               
  624D  eb             EX DE,HL              
  624E  f5             PUSH AF               
  624F  cd0563         CALL 6305             
  6252  eb             EX DE,HL              
  6253  47             LD B,A                
  6254  f1             POP AF                
  6255  b7             OR A                  
  6256  ed52           SBC HL,DE             
  6258  98             SBC A,B               
  6259  119cff         LD DE,FF9C            
  625C  b7             OR A                  
  625D  200a           JR NZ,6269            
  625F  ed52           SBC HL,DE             
  6261  3006           JR NC,6269            
  6263  e1             POP HL                
  6264  f1             POP AF                
L09_6265:      ; vient de 09:6274
  6265  d1             POP DE                
  6266  c1             POP BC                
  6267  b7             OR A                  
  6268  c9             RET                   

L09_6269:      ; vient de 09:625D, 09:6261
  6269  cdef18         CALL 18EF             ; _dec_ptr_dbe
  626C  cd0563         CALL 6305             
  626F  19             ADD HL,DE             
  6270  ce00           ADC A,00              
  6272  d1             POP DE                
  6273  d1             POP DE                
  6274  18ef           JR 6265               

L09_6276:      ; ouvre l'édition de la variable nommée dans OP1, ligne vide ; vient de 00:29E4
  6276  d7             RST 10                
L09_6277:      ; vient de 00:3062
  6277  cd2262         CALL 6222             
L09_627A:      ; vient de 09:5EDD, 09:620F
  627A  cd382d         CALL 2D38             
  627D  cd3a62         CALL 623A             
  6280  3004           JR NC,6286            
  6282  eb             EX DE,HL              
  6283  48             LD C,B                
  6284  47             LD B,A                
  6285  79             LD A,C                
L09_6286:      ; vient de 09:6280, 09:62A8
  6286  cd9a2b         CALL 2B9A             
L09_6289:      ; range A et HL, trois octets, en D062h ; vient de 00:2BA6
  6289  3262d0         LD (D062),A           
  628C  2263d0         LD (D063),HL          
  628F  c9             RET                   

  6290  db C9h

L09_6291:      ; ouvre un programme dans l'éditeur : texte gardé (00h retiré) ou jetons reconvertis en texte ; type 15h pendant l'édition ; vient de 00:2B7C
  6291  cdd75e         CALL 5ED7             
  6294  cd9c5e         CALL 5E9C             
  6297  2823           JR Z,62BC             
  6299  b7             OR A                  
  629A  2011           JR NZ,62AD            
  629C  cd885e         CALL 5E88             
  629F  cdaf5e         CALL 5EAF             
  62A2  cd0c63         CALL 630C             
  62A5  cdd718         CALL 18D7             ; _dec_ptr_ahl
  62A8  cd8662         CALL 6286             
  62AB  180c           JR 62B9               

L09_62AD:      ; vient de 09:629A
  62AD  21c962         LD HL,62C9            
  62B0  cd410f         CALL 0F41             
  62B3  cdda30         CALL 30DA             
  62B6  cd670f         CALL 0F67             
L09_62B9:      ; vient de 09:62AB
  62B9  cde05e         CALL 5EE0             
L09_62BC:      ; vient de 09:6297
  62BC  cd2522         CALL 2225             ; _RAM_PAGE_7
  62BF  2a76d0         LD HL,(D076)          
  62C2  7e             LD A,(HL)             
  62C3  e6e0           AND E0                
  62C5  f615           OR 15                 
  62C7  77             LD (HL),A             
  62C8  c9             RET                   

L09_62C9:      ; reprise après une erreur, filet posé en 09:62AD
  62C9  cdcf62         CALL 62CF             
  62CC  c3cd0e         JP 0ECD               

L09_62CF:      ; ferme l'édition : la variable reprend la taille de son texte ; vient de 00:307A, 09:62C9
  62CF  fdcb0156       BIT 2,(IY+1)          
  62D3  c8             RET Z                 
  62D4  cdaf5e         CALL 5EAF             
  62D7  cd0563         CALL 6305             
  62DA  eb             EX DE,HL              
  62DB  47             LD B,A                
  62DC  cd1363         CALL 6313             
  62DF  cdda36         CALL 36DA             
  62E2  b7             OR A                  
  62E3  ed52           SBC HL,DE             
  62E5  98             SBC A,B               
  62E6  eb             EX DE,HL              
  62E7  cdf836         CALL 36F8             
  62EA  cd523d         CALL 3D52             
  62ED  cda42a         CALL 2AA4             
  62F0  fdcb0196       RES 2,(IY+1)          
  62F4  c9             RET                   

L09_62F5:      ; touche INS : bascule le mode insertion (bit 4 de (IY+5)) ; vient de 00:2BEE, 00:30A4
  62F5  3aeac3         LD A,(C3EA)           
  62F8  ee10           XOR 10                
  62FA  32eac3         LD (C3EA),A           
  62FD  c9             RET                   

L09_62FE:      ; rend dans A et HL les trois octets rangés en D05Fh ; 9 références
  62FE  3a5fd0         LD A,(D05F)           
  6301  2a60d0         LD HL,(D060)          
  6304  c9             RET                   

L09_6305:      ; rend dans A et HL les trois octets rangés en D059h ; 7 références
  6305  3a59d0         LD A,(D059)           
  6308  2a5ad0         LD HL,(D05A)          
  630B  c9             RET                   

L09_630C:      ; rend dans A et HL les trois octets rangés en D062h ; vient de 09:5E73, 09:5F37, 09:5F45, 09:61E9, 09:62A2
  630C  3a62d0         LD A,(D062)           
  630F  2a63d0         LD HL,(D063)          
  6312  c9             RET                   

L09_6313:      ; rend dans A et HL les trois octets rangés en D05Ch ; 9 références
  6313  3a5cd0         LD A,(D05C)           
  6316  2a5dd0         LD HL,(D05D)          
  6319  c9             RET                   

L09_631A:      ; installe le contexte 09:638Dh : message d'erreur (GOTO, QUIT) ; vient de 00:3F38
  631A  fdcb1da6       RES 4,(IY+29)         
  631E  218d63         LD HL,638D            
  6321  cddc07         CALL 07DC             
  6324  fdcb01e6       SET 4,(IY+1)          
  6328  cdbe64         CALL 64BE             
  632B  cdf81b         CALL 1BF8             
  632E  116400         LD DE,0064            
  6331  cd0701         CALL 0107             
  6334  3831           JR C,6367             
  6336  3a81c3         LD A,(C381)           
  6339  17             RLA                   
  633A  302b           JR NC,6367            
  633C  cd2964         CALL 6429             
  633F  200b           JR NZ,634C            
  6341  2abdc1         LD HL,(C1BD)          
  6344  11400f         LD DE,0F40            
  6347  cd0701         CALL 0107             
  634A  281b           JR Z,6367             
L09_634C:      ; vient de 09:633F
  634C  cd2300         CALL 0023             
  634F  2812           JR Z,6363             
  6351  210ece         LD HL,CE0E            
  6354  e7             RST 20                
  6355  d7             RST 10                
  6356  380b           JR C,6363             
  6358  e61f           AND 1F                
  635A  fe12           CP 12                 
  635C  2005           JR NZ,6363            
  635E  cd621b         CALL 1B62             
L09_6361:      ; partie de l'écran message d'erreur (GOTO, QUIT) (contexte 09:638Dh)
  6361  2804           JR Z,6367             
L09_6363:      ; vient de 09:634F, 09:6356, 09:635C
  6363  3e50           LD A,50               
  6365  1802           JR 6369               

L09_6367:      ; vient de 09:6334, 09:633A, 09:634A, 09:6361
  6367  3e51           LD A,51               
L09_6369:      ; vient de 09:6365
  6369  cd7a3c         CALL 3C7A             
  636C  cd7e2f         CALL 2F7E             
  636F  3ac2c1         LD A,(C1C2)           
  6372  fe15           CP 15                 
  6374  2808           JR Z,637E             
  6376  fe02           CP 02                 
  6378  2804           JR Z,637E             
  637A  fe03           CP 03                 
  637C  2008           JR NZ,6386            
L09_637E:      ; vient de 09:6374, 09:6378
  637E  ed5b95d2       LD DE,(D295)          
  6382  cd7c34         CALL 347C             
  6385  c9             RET                   

L09_6386:      ; vient de 09:637C
  6386  fdcb0cb6       RES 6,(IY+12)         ; curflags
  638A  c3881d         JP 1D88               

; descripteur de contexte : 6 routines puis 1 octet
  638D  dw 639Ah        ; L09_639A
  638F  dw 650Fh        ; L09_650F
  6391  dw 650Fh        ; L09_650F
  6393  dw 650Fh        ; L09_650F
  6395  dw 650Fh        ; L09_650F
  6397  dw 650Fh        ; L09_650F
  6399  db 90h

L09_639A:      ; partie de l'écran message d'erreur (GOTO, QUIT) (contexte 09:638Dh)
  639A  fe08           CP 08                 
  639C  2802           JR Z,63A0             
  639E  fe07           CP 07                 
L09_63A0:      ; vient de 09:639C
  63A0  ca7705         JP Z,0577             
  63A3  fe98           CP 98                 
  63A5  c0             RET NZ                
  63A6  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  63AA  cd2300         CALL 0023             
  63AD  2867           JR Z,6416             
  63AF  cdaa10         CALL 10AA             ; _OP1TOOP3
  63B2  210ece         LD HL,CE0E            
  63B5  e7             RST 20                
  63B6  d7             RST 10                
  63B7  cde910         CALL 10E9             ; _OP3TOOP1
  63BA  385a           JR C,6416             
  63BC  e61f           AND 1F                
  63BE  47             LD B,A                
  63BF  3a10ce         LD A,(CE10)           
  63C2  4f             LD C,A                
  63C3  fe3f           CP 3F                 
  63C5  78             LD A,B                
  63C6  281a           JR Z,63E2             
  63C8  79             LD A,C                
  63C9  fe41           CP 41                 
  63CB  78             LD A,B                
  63CC  3848           JR C,6416             
  63CE  fe12           CP 12                 
  63D0  2010           JR NZ,63E2            
  63D2  fdcb01a6       RES 4,(IY+1)          
  63D6  210fce         LD HL,CE0F            
  63D9  cd9758         CALL 5897             
  63DC  21a809         LD HL,09A8            
  63DF  c3c105         JP 05C1               

L09_63E2:      ; vient de 09:63C6, 09:63D0
  63E2  cd4c17         CALL 174C             
  63E5  202f           JR NZ,6416            
  63E7  cd2705         CALL 0527             
  63EA  3a0fce         LD A,(CE0F)           
  63ED  f5             PUSH AF               
  63EE  cdd806         CALL 06D8             
  63F1  f1             POP AF                
  63F2  320fce         LD (CE0F),A           
  63F5  ed7bd6c1       LD SP,(C1D6)          
  63F9  cda005         CALL 05A0             
  63FC  cd963e         CALL 3E96             
  63FF  3e01           LD A,01               
  6401  32b4c1         LD (C1B4),A           
  6404  fdcb088e       RES 1,(IY+8)          
  6408  fdcb0cfe       SET 7,(IY+12)         ; curflags
  640C  fdcb0cb6       RES 6,(IY+12)         ; curflags
  6410  cdae3e         CALL 3EAE             
  6413  c38502         JP 0285               

L09_6416:      ; vient de 09:63AD, 09:63BA, 09:63CC, 09:63E5
  6416  fdcb01a6       RES 4,(IY+1)          
  641A  cd963e         CALL 3E96             
  641D  cd2705         CALL 0527             
  6420  cd903e         CALL 3E90             
  6423  cdfc06         CALL 06FC             
  6426  c32b00         JP 002B               

L09_6429:      ; partie de l'écran message d'erreur (GOTO, QUIT) (contexte 09:638Dh) ; vient de 09:633C
  6429  cd2300         CALL 0023             
  642C  c8             RET Z                 
  642D  cdaa10         CALL 10AA             ; _OP1TOOP3
  6430  210ece         LD HL,CE0E            
  6433  e7             RST 20                
  6434  2a1cce         LD HL,(CE1C)          
  6437  ed5b19ce       LD DE,(CE19)          
  643B  b7             OR A                  
  643C  ed52           SBC HL,DE             
L09_643E:      ; vient de 09:6474
  643E  2284c3         LD (C384),HL          
  6441  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  6444  fe24           CP 24                 
  6446  2035           JR NZ,647D            
  6448  d7             RST 10                
  6449  eb             EX DE,HL              
  644A  78             LD A,B                
  644B  cdce18         CALL 18CE             ; _inc_ptr_ahl
  644E  cdce18         CALL 18CE             ; _inc_ptr_ahl
  6451  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6454  cd211c         CALL 1C21             ; _GETB_AHL
  6457  b7             OR A                  
  6458  281c           JR Z,6476             
  645A  3c             INC A                 
  645B  6f             LD L,A                
  645C  af             XOR A                 
  645D  67             LD H,A                
  645E  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  6461  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  6464  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  6467  cd643d         CALL 3D64             ; _mm_ldir
  646A  cd1235         CALL 3512             
  646D  cd943d         CALL 3D94             
  6470  2a84c3         LD HL,(C384)          
  6473  19             ADD HL,DE             
  6474  18c8           JR 643E               

L09_6476:      ; vient de 09:6458
  6476  cde910         CALL 10E9             ; _OP3TOOP1
  6479  cd2b00         CALL 002B             
  647C  c9             RET                   

L09_647D:      ; vient de 09:6446
  647D  110ece         LD DE,CE0E            
  6480  cd9a11         CALL 119A             ; _MOVFROP1
  6483  d7             RST 10                
  6484  cd7717         CALL 1777             
  6487  ed5b84c3       LD DE,(C384)          
  648B  cd1f65         CALL 651F             
  648E  2284c3         LD (C384),HL          
  6491  cde910         CALL 10E9             ; _OP3TOOP1
  6494  97             SUB A                 
  6495  3c             INC A                 
  6496  c9             RET                   

L09_6497:      ; vient de 00:3EC0
  6497  fdcb0a56       BIT 2,(IY+10)         ; fmtflags
  649B  200b           JR NZ,64A8            
  649D  fdcb0a5e       BIT 3,(IY+10)         ; fmtflags
  64A1  2005           JR NZ,64A8            
  64A3  fdcb0a66       BIT 4,(IY+10)         ; fmtflags
  64A7  c8             RET Z                 
L09_64A8:      ; vient de 09:649B, 09:64A1
  64A8  3e08           LD A,08               
L09_64AA:      ; vient de 09:64BC
  64AA  211d07         LD HL,071D            
  64AD  22a9c1         LD (C1A9),HL          
  64B0  22abc1         LD (C1AB),HL          
  64B3  c3130f         JP 0F13               

L09_64B6:      ; vient de 00:3EBA
  64B6  cda51d         CALL 1DA5             
  64B9  d0             RET NC                
  64BA  3e0f           LD A,0F               
  64BC  18ec           JR 64AA               

L09_64BE:      ; fonction 22h de la page 09h ; affiche l'écran d'erreur : efface l'écran, écrit le titre, puis le numéro et le message ; vient de 09:50BF, 09:6328
  64BE  fdcb0ce6       SET 4,(IY+12)         ; curLock (curflags)
  64C2  cdca3d         CALL 3DCA             ; _clrLCD
  64C5  2a0fc0         LD HL,(C00F)          ; _curRow
  64C8  e5             PUSH HL               
  64C9  210000         LD HL,0000            
  64CC  220fc0         LD (C00F),HL          ; _curRow
  64CF  21b325         LD HL,25B3            
  64D2  cdd03d         CALL 3DD0             ; _puts
  64D5  3a81c3         LD A,(C381)           
  64D8  cd1065         CALL 6510             
  64DB  2110c0         LD HL,C010            ; adresse de _curCol
  64DE  34             INC (HL)              
  64DF  3a81c3         LD A,(C381)           
  64E2  e67f           AND 7F                
  64E4  fe25           CP 25                 
  64E6  380b           JR C,64F3             
  64E8  fe29           CP 29                 
  64EA  3805           JR C,64F1             
  64EC  210567         LD HL,6705            
  64EF  180e           JR 64FF               

L09_64F1:      ; vient de 09:64EA
  64F1  3e25           LD A,25               
L09_64F3:      ; vient de 09:64E6
  64F3  3d             DEC A                 
  64F4  87             ADD A,A               
  64F5  6f             LD L,A                
  64F6  2600           LD H,00               
  64F8  116465         LD DE,6564            
  64FB  19             ADD HL,DE             
  64FC  cd3300         CALL 0033             
L09_64FF:      ; vient de 09:64EF
  64FF  119cc2         LD DE,C29C            
  6502  cdb824         CALL 24B8             
  6505  219cc2         LD HL,C29C            
  6508  cdd03d         CALL 3DD0             ; _puts
  650B  e1             POP HL                
  650C  220fc0         LD (C00F),HL          ; _curRow
L09_650F:
  650F  c9             RET                   

L09_6510:      ; affiche le numéro de l'erreur en décimal ; vient de 00:2B4C, 09:64D8
  6510  e67f           AND 7F                
  6512  cdc02f         CALL 2FC0             
  6515  cd1965         CALL 6519             
  6518  78             LD A,B                
L09_6519:      ; vient de 09:6515
  6519  c630           ADD A,30              
  651B  cdb63f         CALL 3FB6             ; _putc
  651E  c9             RET                   

L09_651F:      ; partie de l'écran message d'erreur (GOTO, QUIT) (contexte 09:638Dh) ; vient de 09:648B
  651F  dde5           PUSH IX               
  6521  dd210000       LD IX,0000            
  6525  dd39           ADD IX,SP             
  6527  e5             PUSH HL               
  6528  d5             PUSH DE               
  6529  cdce18         CALL 18CE             ; _inc_ptr_ahl
  652C  cdce18         CALL 18CE             ; _inc_ptr_ahl
  652F  dd36fe00       LD (IX-2),00          
  6533  dd36ff00       LD (IX-1),00          
  6537  e5             PUSH HL               
  6538  19             ADD HL,DE             
  6539  e3             EX (SP),HL            
  653A  fdcb138e       RES 1,(IY+19)         
L09_653E:      ; vient de 09:6557
  653E  d1             POP DE                
  653F  cd0701         CALL 0107             
  6542  3015           JR NC,6559            
  6544  d5             PUSH DE               
  6545  cd262a         CALL 2A26             
  6548  e5             PUSH HL               
  6549  dd6efe         LD L,(IX-2)           
  654C  dd66ff         LD H,(IX-1)           
  654F  09             ADD HL,BC             
  6550  dd75fe         LD (IX-2),L           
  6553  dd74ff         LD (IX-1),H           
  6556  e1             POP HL                
  6557  18e5           JR 653E               

L09_6559:      ; vient de 09:6542
  6559  dd6efe         LD L,(IX-2)           
  655C  dd66ff         LD H,(IX-1)           
  655F  ddf9           LD SP,IX              
  6561  dde1           POP IX                
  6563  c9             RET                   

; Adresse du message de chaque erreur, par numéro (01h à 26h)
  6564  dw 65B0h        ; 01h OVERFLOW
  6566  dw 65B9h        ; 02h DIV BY ZERO
  6568  dw 65C5h        ; 03h SINGULAR MAT
  656A  dw 65D2h        ; 04h DOMAIN
  656C  dw 65D9h        ; 05h INCREMENT
  656E  dw 65E3h        ; 06h BREAK
  6570  dw 65E9h        ; 07h SYNTAX
  6572  dw 65F0h        ; 08h NUMBER BASE
  6574  dw 65FCh        ; 09h MODE
  6576  dw 6601h        ; 0Ah DATA TYPE
  6578  dw 660Bh        ; 0Bh ARGUMENT
  657A  dw 6614h        ; 0Ch DIM MISMATCH
  657C  dw 6621h        ; 0Dh DIMENSION
  657E  dw 662Bh        ; 0Eh UNDEFINED
  6580  dw 6635h        ; 0Fh MEMORY
  6582  dw 663Ch        ; 10h RESERVED
  6584  dw 6645h        ; 11h INVALID
  6586  dw 664Dh        ; 12h ILLEGAL NEST
  6588  dw 665Ah        ; 13h BOUND
  658A  dw 6660h        ; 14h GRAPH WINDOW
  658C  dw 666Dh        ; 15h ZOOM
  658E  dw 6672h        ; 16h LABEL
  6590  dw 6678h        ; 17h STAT
  6592  dw 667Dh        ; 18h CONVERSION
  6594  dw 6688h        ; 19h SOLVER
  6596  dw 668Fh        ; 1Ah SINGULARITY
  6598  dw 669Bh        ; 1Bh NO SIGN CHNG
  659A  dw 66A8h        ; 1Ch ITERATIONS
  659C  dw 66B3h        ; 1Dh BAD GUESS
  659E  dw 66BDh        ; 1Eh DIF EQ SETUP
  65A0  dw 66CAh        ; 1Fh DIF EQ MATH
  65A2  dw 66D6h        ; 20h POLY
  65A4  dw 66DBh        ; 21h TOL NOT MET
  65A6  dw 66E7h        ; 22h STAT PLOT
  65A8  dw 66F1h        ; 23h AXES
  65AA  dw 66F6h        ; 24h FLD-ORDER
  65AC  dw 6700h        ; 25h LINK
  65AE  dw 6705h        ; 26h ?

  65B0  db "OVERFLOW",0

  65B9  db "DIV BY ZERO",0

  65C5  db "SINGULAR MAT",0

  65D2  db "DOMAIN",0

  65D9  db "INCREMENT",0

  65E3  db "BREAK",0

  65E9  db "SYNTAX",0

; table de pointeurs vers du code
  65F0  dw 554Eh        ; L09_554E
  65F2  dw 424Dh        ; L09_424D
  65F4  dw 5245h        ; L09_5245
  65F6  dw 4220h        ; L09_4220
  65F8  dw 5341h        ; L09_5341

  65FA  db 45h,00h

  65FC  db "MODE",0

  6601  db "DATA TYPE",0

  660B  db "ARGUMENT",0

  6614  db "DIM MISMATCH",0

  6621  db "DIMENSION",0

  662B  db "UNDEFINED",0

  6635  db "MEMORY",0

  663C  db "RESERVED",0

  6645  db "INVALID",0

  664D  db "ILLEGAL NEST",0

  665A  db "BOUND",0

  6660  db "GRAPH WINDOW",0

  666D  db "ZOOM",0

  6672  db "LABEL",0

  6678  db "STAT",0

  667D  db "CONVERSION",0

  6688  db "SOLVER",0

  668F  db "SINGULARITY",0

  669B  db "NO SIGN CHNG",0

  66A8  db "ITERATIONS",0

  66B3  db "BAD GUESS",0

  66BD  db "DIF EQ SETUP",0

  66CA  db "DIF EQ MATH",0

  66D6  db "POLY",0

  66DB  db "TOL NOT MET",0

  66E7  db "STAT PLOT",0

  66F1  db "AXES",0

  66F6  db "FLD-ORDER",0

  6700  db "LINK",0

  6705  db 3Fh,00h

  6707  ds 6393, FFh            ; remplissage

